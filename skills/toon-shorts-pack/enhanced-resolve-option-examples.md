# enhanced-resolve — option examples

Detail for `engine/node_modules/enhanced-resolve/README.md`. Small snippets for the non-obvious resolver options; all options are passed to `resolve.create({ ... })` or `ResolverFactory.createResolver({ ... })`. Open this when configuring a specific option (alias, extensionAlias, tsconfig, unsafeCache, the experimental packageMap, and the rest).

## Option examples

**`alias`** — rewrite matching requests to a target path, module, or to `false` to ignore them. Accepts an object or an array of entries (array form lets you specify ordering / `onlyModule`).

```js
const options = {
	alias: {
		"@": path.resolve(__dirname, "src"), // @/utils → src/utils
		lodash$: "lodash-es", // exact "lodash", not "lodash/foo"
		"ignored-module": false, // short-circuit to an empty module
	},
};
```

**`aliasFields`** — read alias maps from fields in `package.json`. The `browser` field is the common case:

```js
const options = { aliasFields: ["browser"] };
```

**`extensionAlias`** — maps one request extension to a list of candidate extensions. Useful for TypeScript ESM where imports are written with `.js` but the source is `.ts`. Applies both to direct requests (e.g. `./foo.js`) and to paths produced by the package.json `imports` field (e.g. `#foo` → `./foo.js` → `./foo.ts`). By default it does **not** apply to paths produced by the `exports` field (to stay aligned with Node.js, which does not substitute extensions on package-exported paths) — see `extensionAliasForExports` below to opt in:

```js
const options = {
	extensionAlias: {
		".js": [".ts", ".js"],
		".mjs": [".mts", ".mjs"],
	},
};
```

**`extensionAliasForExports`** — when `true`, also apply `extensionAlias` to paths resolved through the package.json `exports` field. Off by default to match Node.js. Turn it on if you want full alignment with TypeScript's resolver for packages that ship `.ts` sources alongside the compiled `.js` files they list in `exports` (e.g. monorepo source packages, or the `eslint-import-resolver-typescript` use case):

```js
const options = {
	extensionAlias: { ".js": [".ts", ".js"] },
	extensionAliasForExports: true,
};
```

**`conditionNames` + `exportsFields`** — pick which conditions to match in the `exports` field of `package.json`:

```js
const options = {
	conditionNames: ["import", "node", "default"],
	exportsFields: ["exports"],
};
```

**`extensions`** — extensions to try for extensionless requests, in order:

```js
const options = { extensions: [".ts", ".tsx", ".js", ".json"] };
```

**`fallback`** — same shape as `alias`, but only consulted when the primary resolve fails. Handy for polyfills:

```js
const options = {
	fallback: {
		crypto: require.resolve("crypto-browserify"),
		stream: false,
	},
};
```

**`modules`** — where to look for bare-module requests. Entries can be folder names (searched hierarchically up the tree) or absolute paths (searched directly):

```js
const options = { modules: [path.resolve(__dirname, "src"), "node_modules"] };
```

**`mainFields` / `mainFiles`** — fields in `package.json` to try for a package entry point, and filenames to try inside a directory:

```js
const options = {
	mainFields: ["browser", "module", "main"],
	mainFiles: ["index"],
};
```

**`roots` + `preferAbsolute`** — resolve server-relative URLs (starting with `/`) against one or more root directories. With `preferAbsolute: true`, absolute-path resolution is tried before the roots are consulted.

```js
const options = {
	roots: [path.resolve(__dirname, "public")],
	preferAbsolute: false,
};
```

**`restrictions`** — reject results that don't satisfy at least one restriction. Accepts strings (path prefixes) or `RegExp`s:

```js
const options = {
	restrictions: [path.resolve(__dirname, "src"), /\.(js|ts)$/],
};
```

**`tsconfig`** — apply TypeScript `paths` / `baseUrl` mappings. Either pass `true` to load `./tsconfig.json`, a path string, or a configuration object:

```js
const options = {
	tsconfig: {
		configFile: path.resolve(__dirname, "tsconfig.json"),
		references: "auto", // honor project references declared in tsconfig
	},
};
```

**`symlinks`** — resolve to the real path by following symlinks. Set to `false` to keep the symlinked path (common for monorepo / pnpm layouts where you want module identity tied to the workspace location):

```js
const options = { symlinks: false };
```

**`fullySpecified`** — require fully-specified requests (no extension inference, no `index` lookup) for non-internal requests. Matches Node.js ESM semantics:

```js
const options = { fullySpecified: true };
```

**`unsafeCache`** — pass an object to use as an in-memory cache of successful resolves. Set to `true` to let the resolver allocate its own:

```js
const options = {
	unsafeCache: {}, // or true
	cacheWithContext: false, // skip context in the cache key — faster, but only safe if context doesn't change the result
};
```

To observe whether a request was served from the cache, wrap the cache object in a `Proxy`. `UnsafeCachePlugin` reads entries with `cache[id]` (cache lookup) and writes them with `cache[id] = result` (cache store), so trapping `get` and `set` is enough to distinguish hits from misses:

```js
const cache = {};
const observedCache = new Proxy(cache, {
	get(target, name, receiver) {
		const hit = name in target;
		console.log(hit ? `[cache hit]  ${name}` : `[cache miss] ${name}`);
		return Reflect.get(target, name, receiver);
	},
	set(target, name, value, receiver) {
		console.log(`[cache set]  ${name}`);
		return Reflect.set(target, name, value, receiver);
	},
});

const resolver = ResolverFactory.createResolver({
	fileSystem: new CachedInputFileSystem(fs, 4000),
	extensions: [".js", ".json"],
	unsafeCache: observedCache,
});
```

The `name` argument is the cache id — a `JSON.stringify`'d object containing `type`, `context`, `path`, `query`, `fragment`, and `request` — so you can parse it to report on specific resolves. Only successful resolves go through the cache; failures never touch it.

**`fileSystem`** — any `fs`-compatible implementation. Usually `new CachedInputFileSystem(fs, 4000)`; can be a virtual filesystem (e.g. `memfs`) for testing:

```js
const options = { fileSystem: new CachedInputFileSystem(require("fs"), 4000) };
```

**`packageMap`** (**experimental**) — resolve bare specifiers through a [Node.js package map](https://nodejs.org/api/packages.html#package-maps) instead of walking `node_modules`. Each package entry declares where it lives and which package id every bare specifier of its own maps to:

```json
{
	"packages": {
		"app": {
			"url": "./packages/app",
			"dependencies": { "@acme/utils": "utils" }
		},
		"utils": { "url": "./packages/utils" }
	}
}
```

```js
const options = { packageMap: path.resolve("./package-map.json") };
// or, with the map already in memory:
const options2 = {
	packageMap: {
		// relative `url` values are resolved against this path
		configFile: path.resolve("./package-map.json"),
		packages: {/* ... */},
	},
};
```

The map is authoritative: when it is set, a bare specifier that the importing package does not declare is reported as unresolved rather than looked up in `node_modules`. Relative and absolute requests, and `node:` builtins, are unaffected.

Because a package map may point several package ids at the same `url` (the same sources used with different dependency tables), the importing package cannot always be derived from the file path alone. Pass the package id along to remove the ambiguity — it is available on every result as `packageId`:

```js
resolver({}, parent, specifier, {}, (err, result, request) => {
	// `request.packageId` is the package the request resolved into; pass it
	// back in as `context.packageId` for resolutions made from `result`.
	resolver({ packageId: request.packageId }, result, next, {}, callback);
});
```

Resolution fails with an error (rather than silently picking one) when the importing file lies outside every mapped package (`ERR_PACKAGE_MAP_EXTERNAL_FILE`) or when several package ids share its location and no package id was given (`ERR_PACKAGE_MAP_AMBIGUOUS_PACKAGE`).

> Package maps are stability 1 (experimental) in Node.js, where they are only reachable behind `--experimental-package-map`. This option tracks that specification and may change with it, including in a patch release.

**`plugins`** — additional plugin instances appended to the pipeline. See the Plugins section of `engine/node_modules/enhanced-resolve/README.md`:

```js
const options = {
	plugins: [new TsconfigPathsPlugin({ configFile: "./tsconfig.json" })],
};
```
