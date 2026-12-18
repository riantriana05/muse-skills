# minimizer-webpack-plugin reference (detail)

Detail for `engine/node_modules/terser-webpack-plugin/README.md` (the vendored
`minimizer-webpack-plugin`): full type signatures and per-minimizer example
configs. Everyday options and defaults are in that README; open this file when
writing a custom `minify` function, wiring a non-default minimizer, or typing
`minimizerOptions` in TypeScript. All examples assume
`const MinimizerPlugin = require("minimizer-webpack-plugin");` and sit under
`optimization: { minimize: true, minimizer: [...] }` unless shown otherwise.
`"..."` in a minimizer array keeps webpack's default Terser plugin for JS.

## Type signatures

```ts
type test = string | RegExp | (string | RegExp)[];      // same for include, exclude
type parallel = boolean | number;

type minifyFn = (
  input: Record<string, string>,
  sourceMap: import("@jridgewell/trace-mapping").SourceMapInput | undefined,
  minifyOptions: { module?: boolean; ecma?: import("terser").ECMA },
  extractComments: boolean | "all" | "some" | RegExp
    | ((astNode: any, comment: { value: string;
        type: "comment1" | "comment2" | "comment3" | "comment4";
        pos: number; line: number; col: number }) => boolean)
    | { condition?: boolean | "all" | "some" | RegExp
          | ((astNode: any, comment: /* as above */ any) => boolean);
        filename?: string | ((fileData: any) => string);
        banner?: string | boolean | ((commentsFile: string) => string) }
    | undefined,
) => Promise<{ code: string;
  map?: import("@jridgewell/trace-mapping").SourceMapInput;
  errors?: (string | Error)[]; warnings?: (string | Error)[];
  extractedComments?: string[] }>;
type minify = minifyFn | minifyFn[];

// minimizerOptions (Terser shape; other minimizers take their own options):
interface minimizerOptions {
  compress?: boolean | CompressOptions; ecma?: ECMA;
  enclose?: boolean | string; ie8?: boolean;
  keep_classnames?: boolean | RegExp; keep_fnames?: boolean | RegExp;
  mangle?: boolean | MangleOptions; module?: boolean; nameCache?: object;
  format?: FormatOptions; /** @deprecated */ output?: FormatOptions;
  parse?: ParseOptions; safari10?: boolean;
  sourceMap?: boolean | SourceMapOptions; toplevel?: boolean;
}
type options = minimizerOptions | minimizerOptions[]; // array pairs by index with minify[]

// extractComments: boolean | string | RegExp | ((astNode, comment) => boolean)
//   | { condition?, filename?, banner? }  (condition/filename/banner as above)
```

Terser example values: `ecma: undefined, parse: {}, compress: {},
mangle: true` (`mangle.properties` is `false` by default), `module: false,
output: null` (deprecated), `format: null, toplevel: false, nameCache: null,
ie8: false, keep_classnames: undefined, keep_fnames: false, safari10: false`.
Full Terser option docs: https://github.com/terser/terser#minify-options

## Custom `minify` function

It may be async; `minimizerOptions` arrives as the third argument.

```js
const minify = (input, sourceMap, minimizerOptions, extractsComments) => {
  const { map, code } = require("uglify-module") // or require('./path/to/uglify-module')
    .minify(input, { /* options; minimizerOptions.myCustomOption available */ });
  return { map, code, warnings: [], errors: [], extractedComments: [] };
};
// Regenerate fullhash/chunkhash when the implementation changes (not needed
// with only contenthash):
minify.getMinimizerVersion = () => {
  let packageJson;
  try { packageJson = require("uglify-module/package.json"); } catch (error) {}
  return packageJson && packageJson.version;
};
// Skip assets this minimizer cannot handle; returning undefined = accept.
minify.filter = (name) => /\.[cm]?js(\?.*)?$/i.test(name);

new MinimizerPlugin({ minimizerOptions: { myCustomOption: true }, minify });
```

Direct uglify-js variant:

```js
new MinimizerPlugin({
  minify: (file, sourceMap) => {
    const uglifyJsOptions = { /* https://github.com/mishoo/UglifyJS2#minify-options */ };
    if (sourceMap) uglifyJsOptions.sourceMap = { content: sourceMap };
    return require("uglify-js").minify(file, uglifyJsOptions);
  },
});
```

Array form (dispatch/chain semantics: see README `minify`):

```js
new MinimizerPlugin({
  minify: [MinimizerPlugin.terserMinify, MinimizerPlugin.swcMinify],
  minimizerOptions: [{ mangle: false }, {}], // terser, then swc
});

// One instance, one worker pool, JS+CSS+HTML+JSON (built-ins filter by
// extension; test defaults to JS only, so widen it):
new MinimizerPlugin({
  test: /\.(?:[cm]?js|css|html?|json)(\?.*)?$/i,
  minify: [MinimizerPlugin.terserMinify, MinimizerPlugin.cssnanoMinify,
           MinimizerPlugin.htmlMinifierTerser, MinimizerPlugin.jsonMinify],
});
```

## `extractComments` forms

```js
extractComments: true            // or false
extractComments: "all"           // or "some" (the default legal-comment regex)
extractComments: /@extract/i
extractComments: (astNode, comment) => /@extract/i.test(comment.value)
extractComments: {
  condition: /^\**!|@preserve|@license|@cc_on/i, // or true / "all" / "some" / fn
  // fileData: { filename, basename, query, hash }
  filename: (fileData) => `${fileData.filename}.LICENSE.txt${fileData.query}`,
  banner: (licenseFile) => `License information can be found in ${licenseFile}`,
}
```

Preserve legal comments while extracting them — extract all
`/^\**!|@preserve|@license|@cc_on/i`, preserve `/@license/i` in output:

```js
new MinimizerPlugin({
  minimizerOptions: { format: { comments: /@license/i } },
  extractComments: true,
});
```

## JavaScript minimizers

```js
// uglify-js (ES5; options https://github.com/mishoo/UglifyJS#minify-options)
new MinimizerPlugin({ minify: MinimizerPlugin.uglifyJsMinify, minimizerOptions: {} });

// @swc/core (options https://swc.rs/docs/config-js-minify)
new MinimizerPlugin({ minify: MinimizerPlugin.swcMinify, minimizerOptions: {} });

// esbuild (options https://esbuild.github.io/api/#minify)
// extractComments unsupported; legal comments always preserved.
// `minify: true` is default and overrides other minify* options; to disable
// e.g. identifiers use minimizerOptions:
// { minify: false, minifyWhitespace: true, minifyIdentifiers: false, minifySyntax: true }
new MinimizerPlugin({ minify: MinimizerPlugin.esbuildMinify, minimizerOptions: {} });
```

## JSON

```js
minimizer: [
  "...", // keep default Terser for JS
  new MinimizerPlugin({
    test: /\.json$/, // JSON from copy-webpack-plugin or asset modules
    minify: MinimizerPlugin.jsonMinify, // JSON.stringify; space/replacer options
    minimizerOptions: {},
  }),
]
```

## HTML

Assets typically come from copy-webpack-plugin, html-webpack-plugin, or asset
modules. Whitespace defaults differ: `@swc/html` removes/collapses only in
safe places (around `html`/`body`, inside `<head>`, between
`<meta>`/`<script>`/`<link>` etc.); `html-minifier-terser` always collapses
multiple whitespaces to one space, never removes entirely (configurable);
`@minify-html/node` — see https://github.com/wilsonzlin/minify-html#whitespace.
`swcMinifyHtml` vs `swcMinifyHtmlFragment` differ in error reporting: invalid
or broken syntax is reported at build time.

```js
// html-minifier-terser (default HTML minimizer; options
// https://github.com/terser/html-minifier-terser#options-quick-reference)
new MinimizerPlugin({ test: /\.html(\?.*)?$/i,
  minify: MinimizerPlugin.htmlMinifierTerser,
  minimizerOptions: { collapseWhitespace: true, removeComments: true } });

// @swc/html, full documents (doctype + html/head/body); options
// https://github.com/swc-project/bindings/blob/main/packages/html/index.ts
new MinimizerPlugin({ test: /\.html(\?.*)?$/i,
  minify: MinimizerPlugin.swcMinifyHtml, minimizerOptions: {} });

// @swc/html, fragments (e.g. <template> content, injected partials)
new MinimizerPlugin({ test: /\.template\.html$/i,
  minify: MinimizerPlugin.swcMinifyHtmlFragment, minimizerOptions: {} });

// @minify-html/node; options https://github.com/wilsonzlin/minify-html#minification
new MinimizerPlugin({ test: /\.html(\?.*)?$/i,
  minify: MinimizerPlugin.minifyHtmlNode, minimizerOptions: {} });
```

(Each preceded by `"..."` to keep default Terser for JS, or stacked as
separate plugin instances per file type.)

## CSS

Assets typically come from mini-css-extract-plugin or asset modules.

```js
// cssnano (default; PostCSS plugin; options
// https://cssnano.github.io/cssnano/docs/config-file/)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.cssnanoMinify, minimizerOptions: { preset: "default" } });

// csso (options https://github.com/css/csso#minifysource-options)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.cssoMinify, minimizerOptions: {} });

// clean-css (options https://github.com/clean-css/clean-css#constructor-options)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.cleanCssMinify, minimizerOptions: {} });

// esbuild CSS loader (options https://esbuild.github.io/api/#transform-api)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.esbuildMinifyCss, minimizerOptions: {} });

// lightningcss (options https://lightningcss.dev/transpilation.html)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.lightningCssMinify, minimizerOptions: {} });

// @swc/css (options https://github.com/swc-project/bindings/blob/main/packages/css/index.ts)
new MinimizerPlugin({ test: /\.css(\?.*)?$/i,
  minify: MinimizerPlugin.swcMinifyCss, minimizerOptions: {} });
```

## TypeScript

Import and generic pairing per built-in minimizer:

```ts
import { type JsMinifyOptions as SwcOptions } from "@swc/core";
import { type MinifyOptions as SwcCssOptions } from "@swc/css";
import { type FragmentOptions as SwcHtmlFragmentOptions,
         type Options as SwcHtmlOptions } from "@swc/html";
import { type OptionsOutput as CleanCssOptions } from "clean-css";
import { type Options as CssnanoOptions } from "cssnano";
import { type CompressOptions as CssoOptions } from "csso";
import { type TransformOptions as EsbuildOptions } from "esbuild";
import { type Options as HtmlMinifierTerserOptions } from "html-minifier-terser";
import { type TransformOptions as LightningCssOptions } from "lightningcss";
import { type MinifyOptions as TerserOptions } from "terser";
import { type MinifyOptions as UglifyJSOptions } from "uglify-js";

// JS:    MinimizerPlugin<SwcOptions>      + swcMinify
//        MinimizerPlugin<UglifyJSOptions> + uglifyJsMinify
//        MinimizerPlugin<EsbuildOptions>  + esbuildMinify
//        MinimizerPlugin<TerserOptions>   + terserMinify
// HTML:  MinimizerPlugin<HtmlMinifierTerserOptions> + htmlMinifierTerser, test /\.html(\?.*)?$/i
//        MinimizerPlugin<SwcHtmlOptions>           + swcMinifyHtml,      test /\.html(\?.*)?$/i
//        MinimizerPlugin<SwcHtmlFragmentOptions>   + swcMinifyHtmlFragment, test /\.template\.html$/i
// CSS:   MinimizerPlugin<CssnanoOptions>      + cssnanoMinify
//        MinimizerPlugin<CssoOptions>         + cssoMinify
//        MinimizerPlugin<CleanCssOptions>     + cleanCssMinify
//        MinimizerPlugin<EsbuildOptions>      + esbuildMinifyCss
//        MinimizerPlugin<LightningCssOptions> + lightningCssMinify
//        MinimizerPlugin<SwcCssOptions>       + swcMinifyCss
//        (all CSS: test /\.css(\?.*)?$/i, minimizerOptions typed accordingly)
```
