// Stub — CopilotAgent is not registered; this module is never loaded at runtime.
module.exports = new Proxy({}, { get: (_, name) => typeof name === 'string' && name[0] === name[0].toUpperCase() ? class {} : () => ({}) });
