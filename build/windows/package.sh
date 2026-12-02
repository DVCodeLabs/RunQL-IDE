#!/usr/bin/env bash
# shellcheck disable=SC1091

set -ex

if [[ "${CI_BUILD}" == "no" ]]; then
  exit 1
fi

tar -xzf ./vscode.tar.gz

./dev/set-vscode-release-version.sh

cd vscode || { echo "'vscode' dir not found"; exit 1; }

jq 'del(.scripts.preinstall)' package.json > package.json.tmp && mv package.json.tmp package.json
npm install -g "pnpm@$(node -p "JSON.parse(require('fs').readFileSync('package.json','utf8')).packageManager?.split('@')[1] || '12.16.0'")"
export pnpm_config_frozen_lockfile=false

for i in {1..5}; do # try 5 times
  npm install && break
  if [[ $i == 5 ]]; then
    echo "Npm install failed too many times" >&2
    exit 1
  fi
  echo "Npm install failed $i, trying again..."
done

node build/azure-pipelines/distro/mixin-npm.ts

# delete native files built in the `compile` step
find .build/extensions -type f -name '*.node' -print -delete

cd ..

if [[ -n "${RUNQL_CLIENT_VERSION}" ]] && [[ -n "${RUNQL_CLIENT_TARGET}" ]]; then
  ./dev/install-runql-client-release.sh "${RUNQL_CLIENT_VERSION}" "${RUNQL_CLIENT_TARGET}" vscode
fi

cd vscode || { echo "'vscode' dir not found"; exit 1; }

. ../build/windows/rtf/make.sh

# generate Group Policy definitions
npm run copy-policy-dto --prefix build
node build/lib/policies/policyGenerator.ts build/lib/policies/policyData.jsonc win32

npm run gulp "vscode-win32-${VSCODE_ARCH}-min-ci"

if [[ -n "${RUNQL_CLIENT_VERSION}" ]] && [[ -n "${RUNQL_CLIENT_TARGET}" ]] && [[ ! -f "../VSCode-win32-${VSCODE_ARCH}/resources/app/extensions/runql-client/package.json" ]]; then
  echo "Bundled RunQL client extension is missing from the Windows package" >&2
  exit 1
fi

. ../build_cli.sh

if [[ "${VSCODE_ARCH}" == "x64" ]]; then
  if [[ "${SHOULD_BUILD_REH}" != "no" ]]; then
    echo "Building REH"
    npm run gulp minify-vscode-reh
    npm run gulp "vscode-reh-win32-${VSCODE_ARCH}-min-ci"
  fi

  if [[ "${SHOULD_BUILD_REH_WEB}" != "no" ]]; then
    echo "Building REH-web"
    npm run gulp minify-vscode-reh-web
    npm run gulp "vscode-reh-web-win32-${VSCODE_ARCH}-min-ci"
  fi
fi

cd ..
