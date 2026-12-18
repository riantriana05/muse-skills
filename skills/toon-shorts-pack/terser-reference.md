# Terser reference (detail)

Full options reference for vendored Terser 5.51.2, condensed from upstream
(https://github.com/terser/terser). Everyday use: `engine/node_modules/terser/README.md`.
A bare option name means `=true` (`terser file.js -c toplevel,sequences=false`).

## CLI flags

- `-h, --help` usage (`--help options` for details); `-V, --version`.
- `-p, --parse`: `acorn`, `bare_returns` (top-level `return`; CommonJS/
  userscripts wrapped in an IIFE by the caller), `expression` (single
  expression, e.g. JSON), `spidermonkey` (SpiderMonkey AST JSON input).
- `-c, --compress [options]`, `-m, --mangle [options]` (e.g.
  `-m reserved=['$','require','exports']`; `toplevel`/`eval` default
  `false`), `-f, --format [options]` — sub-options are the compress/mangle/
  format options below. `--mangle-props [options]` has its own section.
- `-o, --output <file>`: default STDOUT; `ast`/`spidermonkey` writes that
  AST as JSON to STDOUT.
- `--comments [filter]`: `all`, `false`, or a RegExp like `/^!/`; default
  keeps license-style comments (see Keeping copyright notices). Not all
  comments survive compression.
- `--config-file <file>`: `minify()` options from JSON.
  `-d, --define <expr>[=value]`: constant globals. `--ecma <version>`:
  5, 2015, 2016, etc. `-e, --enclose [arg[:value]]`: embed in a big function.
- `--ie8` (= `ie8: true` for compress/mangle/format; default not IE-proof),
  `--safari10` (= `safari10: true` for mangle/format; default no workaround),
  `--keep-classnames`, `--keep-fnames`, `--module`, `--toplevel`: as the
  same-named `minify` options below.
- `--name-cache <file>`: mangled-name mappings file. `--timings`: run times
  on STDERR. `--wrap <name>`: embed in a big function exposing `exports`
  and `global`, named for e.g. browser inclusion.
- `--source-map [options]`: next section.

### CLI source maps

`--source-map --output output.js` also writes `output.js.map`. Options:
`base` (path to compute relative paths from input files), `content` (input
source map, or `inline`), `filename='<NAME>'` (map name), `includeSources`
(include source contents as `sourcesContent`), `root='<URL>'` (where
originals live), `url='<URL>'` (where the map lives; otherwise Terser
assumes `X-SourceMap` header use and omits `//# sourceMappingURL=`).

```
terser js/file1.js js/file2.js -o foo.min.js -c -m \
       --source-map "root='http://foo.com/src',url='foo.min.js.map'"
```

That writes `foo.min.js` and `foo.min.js.map`, referring to
`http://foo.com/src/js/file1.js` and `http://foo.com/src/js/file2.js`.

Composed maps: when compressing compiler output (e.g. CoffeeScript → JS),
pass `--source-map "content='/path/to/input/source.map'"`, or
`content=inline` if the input map is inline, to map back to the original.

### Mangling property names (`--mangle-props`)

**This will break your code** unless you know exactly what you are doing.
It is separate from variable mangling. Least dangerous form, mangling only
properties ending in `_` (internal methods):

```
terser example.js -c -m --mangle-props regex=/_$/
```

By default all properties are mangled except built-in DOM/core-JS ones
(`--mangle-props builtins` overrides that avoidance), which breaks code
unless you (1) control all the code being mangled, (2) avoid a module
bundler (bundlers call Terser per file, so mangled objects can't pass
between modules), and (3) avoid `defineProperty`/`hasOwnProperty`-style
string property references. `reserved=[foo_,bar_]` exempts names; options
combine, e.g. `regex=/_$/,reserved=[bar_]`. A regex can anchor either end
(`regex=/^_/` mangles leading-underscore names).

Across separate calls, `--name-cache filename.json` (start empty) keeps
mappings consistent; unnecessary in a single call.

`debug` mangles readably (`o.foo` → `o._$foo$_`); `debug=XYZ` sets a custom
suffix (`o._$foo$XYZ_`). Changing the suffix each compile (e.g. a random
number) simulates mangling changing with new properties and exposes
mistakes like writing mangled keys to storage.

## API

Browser loading exposes global `Terser.minify`: load
`https://cdn.jsdelivr.net/npm/source-map@0.7.3/dist/source-map.js` then
`https://cdn.jsdelivr.net/npm/terser/dist/bundle.min.js`.

`toplevel: true` also drops/mangles top-level names (an `add` used once may
inline away entirely). `nameCache: {}` is read/write: pass the same object
across `minify()` calls to cache mangled variable/property names, and
persist it with `JSON.stringify(options.nameCache)` / reload via
`JSON.parse(fs.readFileSync(...))` — e.g. with `mangle: { properties: true }`
across two output parts.

### Minify options

- `ecma` (default `undefined`): 5, 2015, 2016, …; overrides compress/format `ecma`.
- `enclose` (`false`): `true`, or `"args[:values]"` comma-separated.
- `parse` (`{}`): parse options below.
- `compress` (`{}`): `false` skips compression; object sets compress options.
- `mangle` (`true`): `false` skips name mangling; object sets mangle options.
  `mangle.properties` (`false`): object sets mangle-properties options.
- `module` (`false`): ES6 module; strict implied, top scope manglable;
  enables `toplevel` when compress/mangle on.
- `format` / `output` (`null`): format options; defaults optimize compression.
- `sourceMap` (`false`): object sets source-map options.
- `toplevel` (`false`): mangle top-level names, drop unused vars/functions.
- `nameCache` (`null`): `{}` or a previously used cache object (read/write).
- `ie8` (`false`), `safari10` (`false`: loop-scoping and `await` workarounds).
- `keep_classnames` (`undefined`): `true` or RegExp. If left `undefined` it
  takes the value of top-level `keep_fnames`.
- `keep_fnames` (`false`): `true` or RegExp; for `Function.prototype.name` code.

Structure: `{ parse, compress, mangle: { …, properties }, format, sourceMap,
ecma, enclose, keep_classnames, keep_fnames, ie8, module, nameCache,
safari10, toplevel }`.

### Source-map options (API)

The map is returned in `result.map`, not saved. `url` only sets
`//# sourceMappingURL=` in `result.code` (`"inline"` appends the map to the
code; omit it when using the `X-SourceMap` header). `filename` only sets the
map's `file` attribute. `root` sets sourceRoot. `content` takes an input
source map's content for compiled JS. `asObject: true` returns the map as a
raw object.

## Parse options

- `bare_returns` (`false`): support top-level `return`.
- `html5_comments` (`true`).
- `shebang` (`true`): support `#!command` first line.
- `spidermonkey` (`false`): accept a SpiderMonkey (Mozilla) AST.

## Compress options

- `defaults` (`true`): `false` disables most default transforms, to enable
  only a few.
- `arrows` (`true`): class/object methods → arrow expressions when shorter
  (`m(){return x}` → `m:()=>x`). For ES5 functions see `unsafe_arrows`.
- `arguments` (`false`): replace `arguments[index]` with parameter name.
- `booleans` (`true`): boolean-context optimizations (`!!a ? b : c → a ? b : c`).
- `booleans_as_integers` (`false`): booleans → 0/1; boolean comparisons use
  `==`/`!=` instead of `===`/`!==`.
- `collapse_vars` (`true`): collapse single-use non-constant variables,
  side effects permitting.
- `comparisons` (`true`): binary-node optimizations (e.g. `!(a <= b) → a > b`
  only with `unsafe_comps`; `a = !b && !c → a=!(b||c)`). Best with
  `lhs_constants`.
- `computed_props` (`true`): `{["computed"]: 1}` → `{computed: 1}`.
- `conditionals` (`true`): `if`/conditional-expression optimizations.
- `dead_code` (`true`): remove unreachable code.
- `directives` (`true`): remove redundant/non-standard directives.
- `drop_console` (`false`): `true` drops all `console.*`; array like
  `['log','info']` drops only those.
- `drop_debugger` (`true`): remove `debugger;`.
- `ecma` (`5`): 2015+ enables transforms to smaller ES6+ forms.
- `builtins_ecma` (`5`): which well-known globals exist; used by
  `builtins_pure` and `unsafe`, does nothing alone.
- `builtins_pure` (`false`): assume matched builtins (e.g. `Math.sin`,
  `unescape`) are pure and removable.
- `evaluate` (`true`): evaluate constant expressions.
- `expression` (`false`): preserve completion values from terminal
  statements without `return` (bookmarklets).
- `global_defs` (`{}`): conditional compilation, below.
- `hoist_funs` (`false`): hoist function declarations.
- `hoist_props` (`true`): hoist properties from constant object/array
  literals (`var o={p:1,q:2}; f(o.p,o.q)` → `f(1,2)`). Best with `mangle`,
  `passes` ≥ 2, and compress `toplevel`.
- `hoist_vars` (`false`): hoist `var` declarations (usually grows output).
- `if_return` (`true`): if/return and if/continue optimizations.
- `inline` (`true` = 3): 0/`false` off, 1 simple functions, 2 with
  arguments, 3 with arguments and variables.
- `join_vars` (`true`): join consecutive `var`/`let`/`const`.
- `keep_classnames` (`false`): `true`/RegExp; cf. mangle option.
- `keep_fargs` (`true`): keep unused function arguments (for `Function.length`).
- `keep_fnames` (`false`): `true`/RegExp; cf. mangle option.
- `keep_infinity` (`false`): don't compress `Infinity` to `1/0` (Chrome perf).
- `lhs_constants` (`true`): constants to the left of binary nodes
  (`foo == 42 → 42 == foo`).
- `loops` (`true`): optimize loops with statically known conditions.
- `module` (`false`): ES6 module; strict + `toplevel` implied.
- `negate_iife` (`true`): negate discarded-return IIFEs to avoid parens.
- `passes` (`1`): max compress runs; more can shrink further, costs time.
- `properties` (`true`): `foo["bar"] → foo.bar`.
- `pure_funcs` (`null`): array of names assumed side-effect-free, e.g.
  `['Math.floor']` lets an unused `var q = Math.floor(a/b)` drop entirely.
  Danger: does not check whether the name is redefined in scope; adds overhead.
- `pure_getters` (`"strict"`): `true` assumes property access has no side
  effects; `"strict"` only when the object certainly isn't null/undefined.
- `pure_new` (`false`): assume `new X()` never has side effects.
- `reduce_vars` (`true`): optimize variables assigned/used as constants.
- `reduce_funcs` (`true`): inline single-use functions; needs `reduce_vars`;
  disabling sometimes improves output performance.
- `sequences` (`true`): join statements with the comma operator. Integer =
  max consecutive sequences; `true` = limit 200; `false`/`0` disables;
  smallest length 2; `1` is grandfathered to mean `true` (200). If the
  default makes compression very slow, use 20 or less.
- `side_effects` (`true`): remove side-effect-free unused expressions.
- `switches` (`true`): de-duplicate/remove unreachable `switch` branches.
- `toplevel` (`false`): drop unreferenced top-level `"funcs"` and/or
  `"vars"`; `true` drops both.
- `top_retain` (`null`): exempt named top-level functions/variables from
  `unused` removal (array, comma-separated, RegExp, or function; implies
  `toplevel`).
- `typeofs` (`true`): `typeof foo == "undefined"` → `foo === void 0`; set
  `false` for IE10 and earlier.
- `unsafe` (`false`): unsafe transforms, below.
- `unsafe_arrows` (`false`): ES5 anonymous functions → arrows when `this`
  unused; unsafe if code relies on the function's `prototype`; needs
  compress `ecma` ≥ 2015.
- `unsafe_comps` (`false`): reverse `<`/`<=` to `>`/`>=`; unsafe with
  getter/`valueOf` operands (execution order) or `NaN` (always false);
  needs `comparisons` too.
- `unsafe_Function` (`false`): compress/mangle `Function(args, code)` when
  both are string literals.
- `unsafe_math` (`false`): `2 * x * 3` → `6 * x`; may lose float precision.
- `unsafe_symbols` (`false`): `Symbol("kDog")` → `Symbol()`.
- `unsafe_methods` (`false`): `{ m: function(){} }` → `{ m(){} }`; needs
  `ecma` ≥ 6; RegExp limits to matching keys; risk of "`<name>` is not a
  constructor" if code `new`s the former function.
- `unsafe_proto` (`false`): `Array.prototype.slice.call(a)` → `[].slice.call(a)`.
- `unsafe_regexp` (`false`): substitute variables with `RegExp` values as constants.
- `unsafe_undefined` (`false`): substitute `void 0` when a variable named
  `undefined` is in scope (it gets mangled to ~one character).
- `unused` (`true`): drop unreferenced functions/variables; simple direct
  assignments don't count as references unless `"keep_assign"`.

## Mangle options

- `eval` (`false`): mangle names visible where `eval`/`with` are used.
- `keep_classnames` (`false`), `keep_fnames` (`false`): `true`/RegExp; cf.
  compress options.
- `module` (`false`): ES6 module; implies `toplevel`, assumes strict mode.
- `nth_identifier` (internal frequency-weighted mangler): object with
  `get(n)` returning the nth most favored identifier; optional `reset()`,
  `sort()`, `consider(chars, delta)` for character-frequency analysis.
- `reserved` (`[]`): identifiers excluded from mangling, e.g. `["foo","bar"]`.
- `toplevel` (`false`): mangle top-level names.
- `safari10` (`false`): work around the Safari 10 loop-iterator bug
  ("Cannot declare a let variable twice", bugs.webkit.org/171041); cf.
  format option.

Example: `function funcName(firstLongName, anotherLongName) { … }` plus
`var globalVar;` minifies to `function funcName(a,n){}var globalVar;`;
`reserved: ['firstLongName']` keeps that name; `toplevel: true` gives
`function n(n,a){}var a;`.

### Mangle-properties options

- `builtins` (`false`): allow mangling builtin DOM properties; overriding
  is not recommended.
- `debug` (`false`): mangle keeping the original name visible; `""` enables,
  a non-empty string sets the suffix.
- `keep_quoted` (`false`): how quoted properties control mangling —
  `"strict"` (recommended): `obj.prop` is mangled and quoted names are not
  automatically reserved; `false`: `obj["prop"]` is mangled; `true`:
  `obj.prop` mangled unless `obj["prop"]` appears elsewhere, i.e. quoted
  use reserves the name everywhere.
- `nth_identifier`: as in mangle options.
- `regex` (`null`): RegExp literal or pattern string; only matching
  properties are mangled.
- `reserved` (`[]`): property names not to mangle.
- `undeclared` (`false`): mangle names accessed as properties of known
  top-level variables but never declared in the input (partial-project
  minification; terser issue #397).

## Format options

Formerly "output options".

- `ascii_only` (`false`): escape Unicode in strings/regexps (can invalidate
  directives with non-ASCII characters).
- `beautify` (`false`, deprecated): beautify output; legacy `-b` CLI flag
  defaults it true. Use prettier instead.
- `braces` (`false`): always brace `if`/`for`/`do`/`while`/`with` bodies.
- `comments` (`"some"`): keeps JSDoc comments with `@license`, `@copyright`,
  `@preserve`, or starting `!`; `true`/`"all"` keeps all, `false` omits,
  or a RegExp string (e.g. `/^!/`) or function.
- `ecma` (`5`): output standard version; 2015+ emits shorthand properties
  (`{a}` not `{a: a}`). Only affects output under the beautifier's control —
  `ecma: 5` does not convert modern input to ES5.
- `indent_level` (`4`); `indent_start` (`0`): prefix all lines by that many spaces.
- `inline_script` (`true`): escape HTML comments and the slash in `</script>`.
- `keep_numbers` (`false`): keep number literals as written (no `1000000` → `1e6`).
- `keep_quoted_props` (`false`): don't strip quotes from object-literal keys.
- `max_line_len` (`false`): maximum line length for minified code.
- `preamble` (`null`): string prepended literally (e.g. licensing comment);
  source map adjusts.
- `quote_keys` (`false`): quote all literal-object keys.
- `quote_style` (`0`): 0 prefers double, switching to single when the string
  has more double quotes (best for gzip); 1 always single; 2 always double;
  3 original.
- `preserve_annotations` (`false`): keep Terser annotations in output.
- `safari10` (`false`): Safari 10/11 `await` bug workaround
  (bugs.webkit.org/176685); cf. mangle option.
- `semicolons` (`true`): `false` uses newlines instead where possible —
  more readable, pre-gzip possibly smaller, post-gzip insignificantly larger.
- `shebang` (`true`): preserve `#!` preamble.
- `spidermonkey` (`false`): produce a SpiderMonkey AST.
- `webkit` (`false`): WebKit bug workarounds; PhantomJS users set `true`.
- `wrap_iife` (`false`): wrap IIFEs in parens (terser issue #640).
- `wrap_func_args` (`false`): wrap function expressions passed as arguments
  in parens (OptimizeJS).

## Miscellaneous

### Keeping copyright notices

Default `--comments` keeps comments starting with `!` and JSDoc-style ones
containing `@preserve`, `@copyright`, `@license`, or `@cc_on`;
`--comments all` keeps all, `--comments /^!/` keeps matches such as
`/*! Copyright Notice */`. A comment is lost if its node is discarded
(e.g. an uncalled inner function); attach copyright to top-level nodes.

### The `unsafe` compress option

Enables transforms that might break logic in contrived cases but suit most
code; assumes standard builtins are unaltered. Examples:
`new Array(1,2,3)`/`Array(1,2,3)` → `[1,2,3]`; `Array.from([1,2,3])` →
`[1,2,3]`; `new Object()` → `{}`; `String(exp)`/`exp.toString()` → `"" + exp`;
`new` discarded for `Object`/`RegExp`/`Function`/`Error`/`Array`;
`"foo bar".substr(4)` → `"bar"`.

### Conditional compilation

`--define DEBUG=false` declares a constant global (unless defined in
scope); with dead-code removal, `if (DEBUG) { … }` drops out. Nested
constants: `--define env.DEBUG=false`. Alternative: a `build/defines.js`
with `var DEBUG = false;` included first in the build — references evaluate
to the value and unreachable code drops; `const` declarations stay in the
build, while `var` + default `reduce_vars` suffices pre-ES6.

API form is compress `global_defs`. Prefix a key with `@` to parse the value
as an expression: `global_defs: { "@alert": "console.log" }` turns
`alert('hello')` into `console.log("hello")`; without `@` it becomes the
string literal `"console.log"("hello")`.

### Annotations

`/*@__INLINE__*/` force-inline a call; `/*@__NOINLINE__*/` prevent
inlining; `/*@__PURE__*/` mark a call pure/droppable;
`/*@__KEY__*/` mark a string literal as a property to mangle with property
mangling; `/*@__MANGLE_PROP__*/` opt an object property/class field into
mangling. `@` or `#` both work.

E.g. `const x = /*#__PURE__*/f()` drops the call if `x` is unused, and
`lookup(obj, /*@__KEY__*/ "prop")` mangles that string with the property.

### ESTree / SpiderMonkey AST and Acorn

Terser keeps its own AST but imports SpiderMonkey ASTs:
`acorn file.js | terser -p spidermonkey -m -c`; `spidermonkey` is also a
`minify` parse/format option. `-p acorn` (`require("acorn")`) parses faster
(~250ms vs ~380ms on 650K code) but conversion adds ~150ms, so it is
slightly slower overall than Terser's parser.

### Source-map debugging

Fast minify mode is in the README. Enable the debugger's "map scopes"
feature or variable values show `undefined`
(github.com/terser/terser/issues/1367).

### Compiler assumptions

- `.toString()`/`.valueOf()` have no side effects and aren't overridden on builtins.
- `undefined`, `NaN`, `Infinity` are not externally redefined.
- `arguments.callee`, `arguments.caller`, `Function.prototype.caller` unused.
- Nothing depends on `Function.prototype.toString()` or `Error.prototype.stack` contents.
- Plain-object property get/set has no other side effects (no `.watch()`/`Proxy`).
- Object properties can be added/removed/modified (no `defineProperty`,
  `defineProperties`, `freeze`, `preventExtensions`, `seal`).
- `document.all` is not `== null`.
- Assigning properties to a class has no side effects and doesn't throw.

### Build tools; replacing uglify-es under yarn

Adaptors: https://www.npmjs.com/browse/depended/terser. Swap buggy
`uglify-es` in nested deps via `package.json` `"resolutions":
{ "uglify-es": "npm:terser" }`, then `rm -rf node_modules yarn.lock && yarn`.

## Reporting issues

Provide a minimal reproducible example. `TERSER_DEBUG_DIR=/tmp/terser-log-dir
<command>` logs each `minify()` call's input and options (`npx cross-env`
if unsure how to set env vars). The CLI uses source-map-support for good
stacks; enable it in your own app too.
