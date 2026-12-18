# webpack README reference (detail)

Upstream detail for the vendored `engine/node_modules/webpack/README.md`. Open this
only when you need the plugin/loader catalogue, contributing/support routes, core
team, or sponsor/thanks lists; for what webpack is and how to install it, the README
itself is enough.

## Plugins named upstream

- mini-css-extract-plugin — extracts CSS into separate files, one CSS file per JS
  file containing CSS. https://github.com/webpack-contrib/mini-css-extract-plugin
- compression-webpack-plugin — prepares compressed versions of assets to serve with
  Content-Encoding. https://github.com/webpack-contrib/compression-webpack-plugin
- html-webpack-plugin — simplifies creation of HTML files (`index.html`) to serve
  bundles. https://github.com/jantimon/html-webpack-plugin
- pug-plugin — renders Pug files to HTML, extracts JS and CSS from sources specified
  directly in Pug. https://github.com/webdiscus/pug-plugin

## Loaders named upstream

Writing your own loader: https://webpack.js.org/api/loaders/

Files:
- val-loader — executes code as a module and considers exports as JS code.
  https://github.com/webpack-contrib/val-loader

JSON:
- cson-loader — loads and transpiles a CSON file. https://github.com/awnist/cson-loader

Transpiling:
- babel-loader — loads ES2015+ code, transpiles to ES5 using Babel.
  https://github.com/babel/babel-loader
- ts-loader — loads TypeScript like JavaScript. https://github.com/TypeStrong/ts-loader
- coffee-loader — loads CoffeeScript like JavaScript.
  https://github.com/webpack-contrib/coffee-loader

Templating:
- html-loader — exports HTML as a string, requires references to static resources.
  https://github.com/webpack-contrib/html-loader
- pug-loader — loads Pug templates, returns a function.
  https://github.com/pugjs/pug-loader
- @webdiscus/pug-loader — compiles Pug to a function or HTML string; useful with Vue,
  React, Angular. https://github.com/webdiscus/pug-loader
- markdown-loader — compiles Markdown to HTML.
  https://github.com/peerigon/markdown-loader
- posthtml-loader — loads and transforms HTML using PostHTML.
  https://github.com/posthtml/posthtml-loader
- handlebars-loader — compiles Handlebars to HTML.
  https://github.com/pcardune/handlebars-loader

Styling:
- style-loader — adds a module's exports as style to the DOM.
  https://github.com/webpack-contrib/style-loader
- css-loader — loads a CSS file with resolved imports, returns CSS code.
  https://github.com/webpack-contrib/css-loader
- less-loader — loads and compiles a LESS file.
  https://github.com/webpack-contrib/less-loader
- sass-loader — loads and compiles a Sass/SCSS file.
  https://github.com/webpack-contrib/sass-loader
- stylus-loader — loads and compiles a Stylus file.
  https://github.com/shama/stylus-loader
- postcss-loader — loads and transforms a CSS/SSS file using PostCSS.
  https://github.com/postcss/postcss-loader

Frameworks:
- vue-loader — loads and compiles Vue components. https://github.com/vuejs/vue-loader
- polymer-webpack-loader — processes HTML & CSS with a preprocessor of choice and
  `require()`s Web Components like first-class modules.
  https://github.com/webpack-contrib/polymer-webpack-loader
- angular2-template-loader — loads and compiles Angular 2 components.
  https://github.com/TheLarkInn/angular2-template-loader
- riot webpack loader (riot-tag-loader) — Riot's official webpack loader.
  https://github.com/riot/webpack-loader
- svelte-loader — official Svelte loader. https://github.com/sveltejs/svelte-loader

## Contributing

The ecosystem spans the webpack organization (https://github.com/webpack) and
webpack-contrib (https://github.com/webpack-contrib), which houses loaders and
plugins. Start with https://github.com/webpack/webpack/blob/main/CONTRIBUTING.md
Contributions beyond code: documentation (https://github.com/webpack/webpack.js.org),
spelling/grammar and README fixes, unit or functional tests, triaging GitHub issues,
helping on #webpack / Gitter (https://gitter.im/webpack/webpack), blogging or
tutorials (https://github.com/webpack-contrib/awesome-webpack). The Medium
Contributor's Guide: https://medium.com/webpack/contributors-guide/home
If you create a loader or plugin, open-source it on npm following the `x-loader` /
`x-webpack-plugin` naming convention. Speaking about webpack: email webpack [at]
opencollective [dot] com.

## Support

- Docs and concepts: https://webpack.js.org/concepts/
- webpack 1 docs: old wiki https://github.com/webpack/docs/wiki/contents — deprecated,
  no longer supported.
- Gitter: https://gitter.im/webpack/webpack — Discord: https://discord.gg/5sxFZPdx2k
- StackOverflow with the webpack tag — include your webpack.config.js and relevant files.
- Twitter: @Webpack, or tweet #webpack with your question.
- Bugs and feature suggestions: GitHub issues on webpack/webpack.

## Core team (as listed upstream)

- Tobias Koppers (@sokra) — Core; founder of webpack.
- Johannes Ewald (@jhnns) — Loaders & Plugins; early adopter.
- Sean T. Larkin (@TheLarkInn) — Public Relations; founder of the core team.
- Kees Kluskens (@spacek33z) — Development; sponsor.

## Sponsoring

Most core team members and contributors do this work in their free time; donations via
https://opencollective.com/webpack let the core team work on webpack, thank large
contributors, support ecosystem projects (including ones voted most, a work in
progress upstream), and cover infrastructure and money-handling fees. Premium
partner: ag-grid. Pre-OpenCollective sponsors acknowledged upstream: Angular,
MoonMail, MONEI. Gold/Silver/Bronze sponsor and Backer lists live on OpenCollective.

## Special thanks (chronological, upstream)

- @google for Google Web Toolkit (GWT), which features similar code splitting.
- @medikoo for modules-webmake; webpack was born because its author wanted code
  splitting for modules-webmake (that issue is still open).
- @substack for browserify, a source of many ideas.
- @jrburke for require.js, likewise.
- @defunctzombie for the browser-field spec, which makes modules available to
  node.js, browserify and webpack.
- Every early webpack user who wrote issues or PRs; @shama, @jhnns and @sokra for
  maintaining the project; everyone who has written a loader.
