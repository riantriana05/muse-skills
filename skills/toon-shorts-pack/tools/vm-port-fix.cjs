// VM-local fix (added during install on Bos's VM, 2026-12-16):
// This VM's sandbox accepts TCP connections to 0.0.0.0 / :: on ANY port,
// so Remotion's port-availability probe thinks every port is taken and
// fails with "No available ports found". Redirecting those probes to the
// loopback addresses makes the check truthful again. Server binding is
// unaffected (bind uses listen(), not connect()).
// NOTE: mutate host in place; spreading the options object loses
// non-enumerable properties Node/ws rely on and breaks CDP connections.
// Usage: NODE_OPTIONS="--require /abs/path/tools/vm-port-fix.cjs" npx remotion ...
const net = require('net');
const origConnect = net.Socket.prototype.connect;

function fixHost(host) {
  if (host === '0.0.0.0') return '127.0.0.1';
  if (host === '::') return '::1';
  return host;
}

net.Socket.prototype.connect = function (...args) {
  // Node internally re-calls connect() with a single normalized-args array.
  const inner = args.length === 1 && Array.isArray(args[0]) ? args[0] : args;
  if (inner[0] && typeof inner[0] === 'object') {
    if (inner[0].host) inner[0].host = fixHost(inner[0].host);
  } else if (typeof inner[1] === 'string') {
    inner[1] = fixHost(inner[1]);
  }
  return origConnect.apply(this, args);
};
