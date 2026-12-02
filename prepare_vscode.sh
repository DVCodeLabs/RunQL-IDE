#!/usr/bin/env bash
# shellcheck disable=SC1091,2154

set -e

VERSIONS_REPOSITORY="${VERSIONS_REPOSITORY:-DVCodeLabs/versions}"
VERSIONS_BRANCH="${VERSIONS_BRANCH:-main}"

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  cp -rp src/insider/* vscode/
else
  cp -rp src/stable/* vscode/
fi

cp -f LICENSE vscode/LICENSE.txt

cd vscode || { echo "'vscode' dir not found"; exit 1; }

# rm -rf extensions/copilot

{ set +x; } 2>/dev/null

# {{{ product.json
cp product.json{,.bak}

setpath() {
  local jsonTmp
  { set +x; } 2>/dev/null
  jsonTmp=$( jq --arg 'value' "${3}" "setpath(path(.${2}); \$value)" "${1}.json" )
  echo "${jsonTmp}" > "${1}.json"
  set -x
}

setpath_json() {
  local jsonTmp
  { set +x; } 2>/dev/null
  jsonTmp=$( jq --argjson 'value' "${3}" "setpath(path(.${2}); \$value)" "${1}.json" )
  echo "${jsonTmp}" > "${1}.json"
  set -x
}

setpath "product" "checksumFailMoreInfoUrl" "https://go.microsoft.com/fwlink/?LinkId=828886"
setpath "product" "documentationUrl" "https://go.microsoft.com/fwlink/?LinkID=533484#vscode"
setpath_json "product" "extensionsGallery" '{"serviceUrl": "https://open-vsx.org/vscode/gallery", "itemUrl": "https://open-vsx.org/vscode/item", "latestUrlTemplate": "https://open-vsx.org/vscode/gallery/{publisher}/{name}/latest", "controlUrl": "https://raw.githubusercontent.com/EclipseFdn/publish-extensions/refs/heads/master/extension-control/extensions.json"}'

setpath "product" "introductoryVideosUrl" "https://go.microsoft.com/fwlink/?linkid=832146"
setpath "product" "keyboardShortcutsUrlLinux" "https://go.microsoft.com/fwlink/?linkid=832144"
setpath "product" "keyboardShortcutsUrlMac" "https://go.microsoft.com/fwlink/?linkid=832143"
setpath "product" "keyboardShortcutsUrlWin" "https://go.microsoft.com/fwlink/?linkid=832145"
setpath "product" "licenseUrl" "https://github.com/VSCodium/vscodium/blob/master/LICENSE"
setpath_json "product" "linkProtectionTrustedDomains" '["https://open-vsx.org"]'
setpath "product" "releaseNotesUrl" "https://go.microsoft.com/fwlink/?LinkID=533483#vscode"
setpath "product" "reportIssueUrl" "https://github.com/VSCodium/vscodium/issues/new"
setpath "product" "requestFeatureUrl" "https://go.microsoft.com/fwlink/?LinkID=533482"
setpath "product" "tipsAndTricksUrl" "https://go.microsoft.com/fwlink/?linkid=852118"
setpath "product" "twitterUrl" "https://go.microsoft.com/fwlink/?LinkID=533687"

if [[ "${DISABLE_UPDATE}" != "yes" ]]; then
  setpath "product" "updateUrl" "https://raw.githubusercontent.com/${VERSIONS_REPOSITORY}/refs/heads/${VERSIONS_BRANCH}"

  if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
    setpath "product" "downloadUrl" "https://github.com/${ASSETS_REPOSITORY}-insiders/releases"
  else
    setpath "product" "downloadUrl" "https://github.com/${ASSETS_REPOSITORY}/releases"
  fi

  # if [[ "${OS_NAME}" == "windows" ]]; then
  #   setpath_json "product" "win32VersionedUpdate" "true"
  # fi
fi

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  setpath "product" "nameShort" "VSCodium - Insiders"
  setpath "product" "nameLong" "VSCodium - Insiders"
  setpath "product" "applicationName" "codium-insiders"
  setpath "product" "dataFolderName" ".vscodium-insiders"
  setpath "product" "linuxIconName" "vscodium-insiders"
  setpath "product" "quality" "insider"
  setpath "product" "urlProtocol" "vscodium-insiders"
  setpath "product" "serverApplicationName" "codium-server-insiders"
  setpath "product" "serverDataFolderName" ".vscodium-server-insiders"
  setpath "product" "darwinBundleIdentifier" "com.vscodium.VSCodiumInsiders"
  setpath "product" "win32AppUserModelId" "VSCodium.VSCodiumInsiders"
  setpath "product" "win32DirName" "VSCodium Insiders"
  setpath "product" "win32MutexName" "vscodiuminsiders"
  setpath "product" "win32NameVersion" "VSCodium Insiders"
  setpath "product" "win32RegValueName" "VSCodiumInsiders"
  setpath "product" "win32ShellNameShort" "VSCodium Insiders"
  setpath "product" "win32AppId" "{{EF35BB36-FA7E-4BB9-B7DA-D1E09F2DA9C9}"
  setpath "product" "win32x64AppId" "{{B2E0DDB2-120E-4D34-9F7E-8C688FF839A2}"
  setpath "product" "win32arm64AppId" "{{44721278-64C6-4513-BC45-D48E07830599}"
  setpath "product" "win32UserAppId" "{{ED2E5618-3E7E-4888-BF3C-A6CCC84F586F}"
  setpath "product" "win32x64UserAppId" "{{20F79D0D-A9AC-4220-9A81-CE675FFB6B41}"
  setpath "product" "win32arm64UserAppId" "{{2E362F92-14EA-455A-9ABD-3E656BBBFE71}"
  setpath "product" "tunnelApplicationName" "codium-insiders-tunnel"
  setpath "product" "win32TunnelServiceMutex" "vscodiuminsiders-tunnelservice"
  setpath "product" "win32TunnelMutex" "vscodiuminsiders-tunnel"
  setpath "product" "win32ContextMenu.x64.clsid" "90AAD229-85FD-43A3-B82D-8598A88829CF"
  setpath "product" "win32ContextMenu.arm64.clsid" "7544C31C-BDBF-4DDF-B15E-F73A46D6723D"
else
  setpath "product" "nameShort" "VSCodium"
  setpath "product" "nameLong" "VSCodium"
  setpath "product" "applicationName" "codium"
  setpath "product" "linuxIconName" "vscodium"
  setpath "product" "quality" "stable"
  setpath "product" "urlProtocol" "vscodium"
  setpath "product" "serverApplicationName" "codium-server"
  setpath "product" "serverDataFolderName" ".vscodium-server"
  setpath "product" "darwinBundleIdentifier" "com.vscodium"
  setpath "product" "win32AppUserModelId" "VSCodium.VSCodium"
  setpath "product" "win32DirName" "VSCodium"
  setpath "product" "win32MutexName" "vscodium"
  setpath "product" "win32NameVersion" "VSCodium"
  setpath "product" "win32RegValueName" "VSCodium"
  setpath "product" "win32ShellNameShort" "VSCodium"
  setpath "product" "win32AppId" "{{763CBF88-25C6-4B10-952F-326AE657F16B}"
  setpath "product" "win32x64AppId" "{{88DA3577-054F-4CA1-8122-7D820494CFFB}"
  setpath "product" "win32arm64AppId" "{{67DEE444-3D04-4258-B92A-BC1F0FF2CAE4}"
  setpath "product" "win32UserAppId" "{{0FD05EB4-651E-4E78-A062-515204B47A3A}"
  setpath "product" "win32x64UserAppId" "{{2E1F05D1-C245-4562-81EE-28188DB6FD17}"
  setpath "product" "win32arm64UserAppId" "{{57FD70A5-1B8D-4875-9F40-C5553F094828}"
  setpath "product" "tunnelApplicationName" "codium-tunnel"
  setpath "product" "win32TunnelServiceMutex" "vscodium-tunnelservice"
  setpath "product" "win32TunnelMutex" "vscodium-tunnel"
  setpath "product" "win32ContextMenu.x64.clsid" "D910D5E6-B277-4F4A-BDC5-759A34EEE25D"
  setpath "product" "win32ContextMenu.arm64.clsid" "4852FC55-4A84-4EA1-9C86-D53BE3DF83C0"
fi

setpath_json "product" "tunnelApplicationConfig" '{}'

jsonTmp=$( jq -s '.[0] * .[1]' product.json ../product.json )
echo "${jsonTmp}" > product.json && unset jsonTmp

setpath "product" "webviewContentExternalBaseUrlTemplate" "https://{{uuid}}.vscode-cdn.net/${VSCODE_QUALITY}/${MS_COMMIT}/out/vs/workbench/contrib/webview/browser/pre/"

cat product.json
# }}}

# include common functions
. ../utils.sh

# {{{ apply patches

echo "APP_NAME=\"${APP_NAME}\""
echo "APP_NAME_LC=\"${APP_NAME_LC}\""
echo "ASSETS_REPOSITORY=\"${ASSETS_REPOSITORY}\""
echo "BINARY_NAME=\"${BINARY_NAME}\""
echo "GH_REPO_PATH=\"${GH_REPO_PATH}\""
echo "GLOBAL_DIRNAME=\"${GLOBAL_DIRNAME}\""
echo "ORG_NAME=\"${ORG_NAME}\""
echo "TUNNEL_APP_NAME=\"${TUNNEL_APP_NAME}\""

if [[ "${DISABLE_UPDATE}" == "yes" ]]; then
  mv ../patches/00-update-disable.patch.yet ../patches/00-update-disable.patch
fi

for file in ../patches/*.json; do
  if [[ -f "${file}" ]]; then
    apply_actions "${file}"
  fi
done

# Remove copilot/claude test files and build artifacts that would fail
# to compile after the source directories are removed by JSON actions.
# Named copilot/claude files:
find src/vs/platform/agentHost/test -name 'copilot*' -delete 2>/dev/null || true
find src/vs/platform/agentHost/test -name 'claude*' -delete 2>/dev/null || true
# Directories that are entirely copilot/claude:
rm -rf src/vs/platform/agentHost/test/node/claude 2>/dev/null || true
rm -rf src/vs/platform/agentHost/test/node/providerIntegration 2>/dev/null || true
rm -rf src/vs/platform/agentHost/test/node/localModelBridge 2>/dev/null || true
rm -rf src/vs/platform/agentHost/test/node/e2e 2>/dev/null || true
# Non-copilot-named files that import from the removed directories:
grep -rl "from '.*[/]copilot[/]\|from '.*[/]claude[/]\|from '\./copilotTestEvents" src/vs/platform/agentHost/test/ 2>/dev/null | xargs rm -f 2>/dev/null || true
# Build script that references copilot SDK internals:
rm -f build/lib/copilot.ts 2>/dev/null || true
# Remove copilot workspace entries (directories were removed by JSON actions)
# and allow @vscodium native package builds:
sed -i.bak -e '/extensions\/copilot/d' -e 's/strictDepBuilds: true/strictDepBuilds: false/' pnpm-workspace.yaml
rm -f pnpm-workspace.yaml.bak

for file in ../patches/*.patch; do
  if [[ -f "${file}" ]]; then
    apply_patch "${file}"
  fi
done

# Font patch fixup: git apply cannot match a hunk deep in editorTabsControl.ts
# (identical context bytes, unknown git apply bug), so we insert it via sed.
TAB=$'\t'
sed -i.bak "/protected readonly treeItemsTransfer = LocalSelectionTransfer.getInstance<DraggedTreeItemsIdentifier>();/a\\
${TAB}protected configurationService!: IConfigurationService;" \
  src/vs/workbench/browser/parts/editor/editorTabsControl.ts
rm -f src/vs/workbench/browser/parts/editor/editorTabsControl.ts.bak

# Font patch fixup: some import hunks fail to apply due to context drift in 1.148.0.
# Insert missing FONT imports after the copyright header (line 5 = blank after header).
add_font_import() {
  local fpath="$1" fimport="$2"
  if [ -f "$fpath" ] && ! grep -q "import.*FONT.*from.*font.js" "$fpath"; then
    sed -i.bak "5a\\
${fimport}" "$fpath"
    rm -f "${fpath}.bak"
  fi
}
add_font_import "src/vs/workbench/browser/parts/activitybar/activitybarPart.ts" \
  "import { FONT, getFontSize, updateActivityBarSize } from '../../../../base/common/font.js';"
add_font_import "src/vs/workbench/browser/parts/statusbar/statusbarPart.ts" \
  "import { FONT, getFontSize, updateStatusBarSize } from '../../../../base/common/font.js';"
add_font_import "src/vs/workbench/contrib/chat/browser/widget/chatContentParts/chatReferencesContentPart.ts" \
  "import { FONT } from '../../../../../../base/common/font.js';"
add_font_import "src/vs/workbench/contrib/extensions/browser/extensionsViewlet.ts" \
  "import { FONT } from '../../../../base/common/font.js';"
add_font_import "src/vs/workbench/contrib/scm/browser/scmViewPane.ts" \
  "import { FONT } from '../../../../base/common/font.js';"

# timelinePane.ts: the font patch removes `const ItemHeight = 22` and replaces
# one usage with FONT.sidebarSize22, but misses a second usage added in 1.148.0.
sed -i.bak 's/\/ ItemHeight)/\/ FONT.sidebarSize22)/' \
  src/vs/workbench/contrib/timeline/browser/timelinePane.ts
rm -f src/vs/workbench/contrib/timeline/browser/timelinePane.ts.bak

# Announcements patch fixup: GettingStartedIndexList<T> requires T.id in 1.148.0.
sed -i.bak '/^interface AnnouncementEntry {/,/^}/{
  /title: string;/i\
'"${TAB}"'id: string;
}' src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts
rm -f src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts.bak
# Generate id for fetched announcements:
sed -i.bak "s/await res.json() as AnnouncementEntry\[\]/((await res.json()) as Array<{title: string; url: string}>).map((a, i) => ({...a, id: \`announcement-\${i}\`}))/" \
  src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts
rm -f src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts.bak

# Remove unused FONT imports added by font patch to files with no FONT usage:
sed -i.bak "/import { FONT } from '\.\.\/\.\.\/\.\.\/common\/font\.js';/d" \
  src/vs/base/browser/ui/splitview/paneview.ts
rm -f src/vs/base/browser/ui/splitview/paneview.ts.bak
sed -i.bak "/import { FONT } from '\.\.\/\.\.\/\.\.\/\.\.\/\.\.\/\.\.\/base\/common\/font\.js';/d" \
  src/vs/workbench/contrib/chat/browser/widget/chatContentParts/chatChangesSummaryPart.ts
rm -f src/vs/workbench/contrib/chat/browser/widget/chatContentParts/chatChangesSummaryPart.ts.bak

# server-main.ts: remove copilot certificate CLI import and usage (module was deleted):
sed -i.bak '/copilotSandboxCertificateCli/d' src/server-main.ts
rm -f src/server-main.ts.bak
sed -i.bak '/runAgentHostCertificateCommand/d' src/server-main.ts
rm -f src/server-main.ts.bak

# sessions/filesView.ts: ExplorerDelegate changed from ITEM_HEIGHT to getHeight():
sed -i.bak 's/ExplorerDelegate\.ITEM_HEIGHT/ExplorerDelegate.getHeight()/' \
  src/vs/sessions/contrib/files/browser/filesView.ts
rm -f src/vs/sessions/contrib/files/browser/filesView.ts.bak

# agentHostAutomationCustomizations.ts: unused `parsed` variable after copilot removal:
sed -i.bak 's/const parsed = await parsePlugin/await parsePlugin/' \
  src/vs/platform/agentHost/node/agentHostAutomationCustomizations.ts
rm -f src/vs/platform/agentHost/node/agentHostAutomationCustomizations.ts.bak

# agentHostBootstrap.ts: fix import casing (FileSystem → Filesystem) for Linux:
sed -i.bak 's/inMemoryFileSystemProvider\.js/inMemoryFilesystemProvider.js/' \
  src/vs/platform/agentHost/node/agentHostBootstrap.ts
rm -f src/vs/platform/agentHost/node/agentHostBootstrap.ts.bak

# agentHostContributions.ts: remove unused IAgentHostResourceProviders import:
sed -i.bak "/import { IAgentHostResourceProviders } from '.\/agentHostResourceProviders\.js';/d" \
  src/vs/platform/agentHost/node/agentHostContributions.ts
rm -f src/vs/platform/agentHost/node/agentHostContributions.ts.bak

# localModelSetupChannel.ts: consent is ILocalModelConsent|undefined, not boolean:
sed -i.bak 's/this._provider.setUp(familyId, consent,/this._provider.setUp(familyId, !!consent,/' \
  src/vs/platform/agentHost/node/localModelSetupChannel.ts
rm -f src/vs/platform/agentHost/node/localModelSetupChannel.ts.bak
sed -i.bak 's/this._provider.update(familyId, consent,/this._provider.update(familyId, !!consent,/' \
  src/vs/platform/agentHost/node/localModelSetupChannel.ts
rm -f src/vs/platform/agentHost/node/localModelSetupChannel.ts.bak

# extensions/github/src/commands.ts: patch removed openOnGitHub registration but kept body:
TAB1=$'\t'
sed -i.bak "/getCommitLink(url, historyItemId)/i\\
${TAB1}disposables.add(vscode.commands.registerCommand('github.openOnGitHub', async (url: string, historyItemId: string) => {" \
  extensions/github/src/commands.ts
rm -f extensions/github/src/commands.ts.bak

# terminal-suggest: create codium/codium-insiders completion specs referenced by patch:
cat > extensions/terminal-suggest/src/completions/codium.ts << 'CODIUM_EOF'
import code, { commonOptions, extensionManagementOptions, troubleshootingOptions } from './code';

const codiumCompletionSpec: Fig.Spec = {
	...code,
	name: 'codium',
	description: 'VSCodium',
	options: [
		...commonOptions,
		...extensionManagementOptions('codium'),
		...troubleshootingOptions('codium'),
	],
};

export default codiumCompletionSpec;
CODIUM_EOF

cat > extensions/terminal-suggest/src/completions/codium-insiders.ts << 'CODIUM_EOF'
import code, { commonOptions, extensionManagementOptions, troubleshootingOptions } from './code';

const codiumInsidersCompletionSpec: Fig.Spec = {
	...code,
	name: 'codium-insiders',
	description: 'VSCodium Insiders',
	options: [
		...commonOptions,
		...extensionManagementOptions('codium-insiders'),
		...troubleshootingOptions('codium-insiders'),
	],
};

export default codiumInsidersCompletionSpec;
CODIUM_EOF

# gallery test files: our settings-gallery patch adds required itemUrl property:
for _gtest in \
  src/vs/platform/extensionManagement/test/common/extensionGalleryService.test.ts \
  src/vs/workbench/services/extensionManagement/test/electron-browser/extensionGalleryAccountService.test.ts \
  src/vs/workbench/services/extensionManagement/test/electron-browser/extensionGalleryManifestService.test.ts; do
  if [ -f "$_gtest" ]; then
    sed -i.bak "/nlsBaseUrl: ''/a\\
$(printf '\t\t\t\t\t')itemUrl: ''," "$_gtest"
    rm -f "${_gtest}.bak"
  fi
done

# runql-client: strip dependencies from package.json (node_modules ships pre-built):
if [ -f extensions/runql-client/package.json ]; then
  node -e "
    const p = require('./extensions/runql-client/package.json');
    delete p.dependencies;
    delete p.optionalDependencies;
    require('fs').writeFileSync('./extensions/runql-client/package.json', JSON.stringify(p, null, 2) + '\n');
  "
fi

# gulpfile.vscode.ts: patch 52 introduced gulp.task() calls but facade lacks .task():
sed -i.bak 's/gulp\.task(/task.task(/' build/gulpfile.vscode.ts
rm -f build/gulpfile.vscode.ts.bak

# agentHostServerMain.ts: remove mock agent block (mockAgent.ts was deleted):
TAB2=$'\t'
sed -i.bak "/options\.enableMockAgent/,/^${TAB2}}$/d" \
  src/vs/platform/agentHost/node/agentHostServerMain.ts
rm -f src/vs/platform/agentHost/node/agentHostServerMain.ts.bak

# Cascade cleanup: remove agentHost test files whose imports reference deleted modules.
# Runs after patches so it catches files modified by patch 52 that still have broken imports.
for _pass in 1 2 3; do
  _deleted=0
  while IFS= read -r _f; do
    _fdir=$(dirname "$_f")
    while IFS= read -r _rel; do
      _target=$(cd "$_fdir" && realpath -m "${_rel%.js}.ts" 2>/dev/null)
      if [ -n "$_target" ] && [ ! -f "$_target" ]; then
        rm -f "$_f"
        _deleted=$((_deleted + 1))
        break
      fi
    done < <(grep -oP "from '(\.\./|\./)[^']+" "$_f" 2>/dev/null | sed "s/^from '//")
  done < <(find src/vs/platform/agentHost/test/ -name '*.ts' 2>/dev/null)
  [ "$_deleted" -eq 0 ] && break
  echo "Cascade pass $_pass: removed $_deleted test files with broken imports"
done

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  for file in ../patches/insider/*.patch; do
    if [[ -f "${file}" ]]; then
      apply_patch "${file}"
    fi
  done
fi

if [[ -d "../patches/${OS_NAME}/" ]]; then
  for file in "../patches/${OS_NAME}/"*.patch; do
    if [[ -f "${file}" ]]; then
      apply_patch "${file}"
    fi
  done
fi

for file in ../patches/user/*.patch; do
  if [[ -f "${file}" ]]; then
    apply_patch "${file}"
  fi
done
# }}}

set -x

# {{{ install dependencies
export ELECTRON_SKIP_BINARY_DOWNLOAD=1
export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
export VSCODE_SKIP_NODE_VERSION_CHECK=1

if [[ "${OS_NAME}" == "linux" ]]; then
   if [[ "${npm_config_arch}" == "arm" ]]; then
    export npm_config_arm_version=7
  fi
elif [[ "${OS_NAME}" == "windows" ]]; then
  if [[ "${npm_config_arch}" == "arm" ]]; then
    export npm_config_arm_version=7
  fi
else
  if [[ "${CI_BUILD}" != "no" ]]; then
    clang++ --version
  fi
fi

npm_config_node_gyp="$(node -p "require('path').resolve(require('path').dirname(process.execPath), process.platform === 'win32' ? '' : '../lib', 'node_modules/npm/node_modules/node-gyp/bin/node-gyp.js')")" node build/npm/preinstall.ts

[[ -f .npmrc ]] && mv .npmrc .npmrc.bak
cp ../npmrc .npmrc

# Strip pnpm-only preinstall (already ran manually above) and install
# pnpm so postinstall.ts can run subdirectory installs
jq 'del(.scripts.preinstall)' package.json > package.json.tmp && mv package.json.tmp package.json
npm install -g "pnpm@$(node -p "JSON.parse(require('fs').readFileSync('package.json','utf8')).packageManager?.split('@')[1] || '12.16.0'")"
export pnpm_config_frozen_lockfile=false

for i in {1..5}; do # try 5 times
  if [[ "${CI_BUILD}" != "no" && "${OS_NAME}" == "osx" ]]; then
    CXX=clang++ pnpm install --no-frozen-lockfile && break
  else
    pnpm install --no-frozen-lockfile && break
  fi

  if [[ $i == 5 ]]; then
    echo "pnpm install failed too many times" >&2
    exit 1
  fi
  echo "pnpm install failed $i, trying again..."

  sleep $(( 15 * (i + 1)))
done

if [[ -f .npmrc.bak ]]; then mv .npmrc.bak .npmrc; else rm -f .npmrc; fi

# Install stub @microsoft/copilot-sdk package (the real package is not
# available from public registries).  The 52 patch removes CopilotAgent
# registration so the SDK is never loaded at runtime; this stub only
# satisfies TypeScript compilation.
if [[ -d "stubs/microsoft-copilot-sdk" ]]; then
  mkdir -p "node_modules/@microsoft/copilot-sdk"
  cp stubs/microsoft-copilot-sdk/* "node_modules/@microsoft/copilot-sdk/"
fi
if [[ -d "stubs/vscode-policy-watcher" ]]; then
  mkdir -p "node_modules/@vscode/policy-watcher"
  cp stubs/vscode-policy-watcher/* "node_modules/@vscode/policy-watcher/"
fi
# }}}

# package.json
cp package.json{,.bak}

setpath "package" "version" "${RELEASE_VERSION%-insider}"

replace 's|Microsoft Corporation|VSCodium|' package.json

cp resources/server/manifest.json{,.bak}

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  setpath "resources/server/manifest" "name" "VSCodium - Insiders"
  setpath "resources/server/manifest" "short_name" "VSCodium - Insiders"
else
  setpath "resources/server/manifest" "name" "VSCodium"
  setpath "resources/server/manifest" "short_name" "VSCodium"
fi

# announcements
replace "s|\\[\\/\\* BUILTIN_ANNOUNCEMENTS \\*\\/\\]|$( tr -d '\n' < ../announcements-builtin.json )|" src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts

../undo_telemetry.sh

replace 's|Microsoft Corporation|VSCodium|' build/lib/electron.ts
replace 's|([0-9]) Microsoft|\1 VSCodium|' build/lib/electron.ts

if [[ "${OS_NAME}" == "linux" ]]; then
  # microsoft adds their apt repo to sources
  # unless the app name is code-oss
  # as we are renaming the application to vscodium
  # we need to edit a line in the post install template
  if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
    sed -i "s/code-oss/codium-insiders/" resources/linux/debian/postinst.template
  else
    sed -i "s/code-oss/codium/" resources/linux/debian/postinst.template
  fi

  # fix the packages metadata
  # code.appdata.xml
  sed -i 's|Visual Studio Code|VSCodium|g' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/VSCodium/vscodium#download-install|' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com/home/home-screenshot-linux-lg.png|https://vscodium.com/img/vscodium.png|' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com|https://vscodium.com|' resources/linux/code.appdata.xml

  # control.template
  sed -i 's|Microsoft Corporation <vscode-linux@microsoft.com>|VSCodium Team https://github.com/VSCodium/vscodium/graphs/contributors|'  resources/linux/debian/control.template
  sed -i 's|Visual Studio Code|VSCodium|g' resources/linux/debian/control.template
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/VSCodium/vscodium#download-install|' resources/linux/debian/control.template
  sed -i 's|https://code.visualstudio.com|https://vscodium.com|' resources/linux/debian/control.template

  # code.spec.template
  sed -i 's|Microsoft Corporation|VSCodium Team|' resources/linux/rpm/code.spec.template
  sed -i 's|Visual Studio Code Team <vscode-linux@microsoft.com>|VSCodium Team https://github.com/VSCodium/vscodium/graphs/contributors|' resources/linux/rpm/code.spec.template
  sed -i 's|Visual Studio Code|VSCodium|' resources/linux/rpm/code.spec.template
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/VSCodium/vscodium#download-install|' resources/linux/rpm/code.spec.template
  sed -i 's|https://code.visualstudio.com|https://vscodium.com|' resources/linux/rpm/code.spec.template

  # snapcraft.yaml
  sed -i 's|Visual Studio Code|VSCodium|' resources/linux/rpm/code.spec.template
elif [[ "${OS_NAME}" == "windows" ]]; then
  # code.iss
  sed -i 's|https://code.visualstudio.com|https://vscodium.com|' build/win32/code.iss
  sed -i 's|Microsoft Corporation|VSCodium|' build/win32/code.iss
fi

cd ..
