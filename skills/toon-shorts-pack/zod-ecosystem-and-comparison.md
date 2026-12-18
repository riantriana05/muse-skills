# Zod ecosystem, sponsors, and library comparison (upstream README detail)

Upstream's ecosystem lists, library comparison, and sponsors as of vendored Zod 3.22.3 — not verified current. Open this only when choosing a Zod-adjacent library or comparing validators; the API reference is in `engine/node_modules/zod/README.md`. Upstream invites additions via @colinhacks on Twitter or a GitHub Discussion on colinhacks/zod.

## Resources

- [Total TypeScript Zod Tutorial](https://www.totaltypescript.com/tutorials/zod) by @mattpocockuk
- [Fixing TypeScript's Blindspot: Runtime Typechecking](https://www.youtube.com/watch?v=rY_XqfSHock) by @jherr

## API libraries

- [tRPC](https://github.com/trpc/trpc) — end-to-end typesafe APIs without GraphQL
- [@anatine/zod-nestjs](https://github.com/anatine/zod-plugins/tree/main/packages/zod-nestjs) — Zod helpers for NestJS
- [zod-endpoints](https://github.com/flock-community/zod-endpoints) — contract-first typed endpoints, OpenAPI compatible
- [domain-functions](https://github.com/SeasonedSoftware/domain-functions/) — composable business logic, Zod-powered inference
- [@zodios/core](https://github.com/ecyrbe/zodios) — TypeScript API client, runtime + compile-time validation (axios)
- [express-zod-api](https://github.com/RobinTail/express-zod-api) — Express APIs with I/O schema validation and custom middlewares
- [tapiduck](https://github.com/sumukhbarve/monoduck/blob/main/src/tapiduck/README.md) — typesafe JSON APIs with Zod + Express
- [koa-zod-router](https://github.com/JakeFenley/koa-zod-router) — typesafe Koa routes with I/O validation

## Form integrations

- [conform](https://conform.guide/api/zod) — progressive-enhancement form validation for Remix/React Router
- [react-hook-form](https://github.com/react-hook-form/resolvers#zod) — first-party Zod resolver
- [zod-validation-error](https://github.com/causaly/zod-validation-error) — user-friendly messages from `ZodError`s
- [zod-formik-adapter](https://github.com/robertLichtnow/zod-formik-adapter) — Formik adapter
- [react-zorm](https://github.com/esamattis/react-zorm) — standalone `<form>` generation/validation for React
- [zodix](https://github.com/rileytomasek/zodix) — FormData/URLSearchParams utilities for Remix
- [remix-params-helper](https://github.com/kiliman/remix-params-helper) — URLSearchParams/FormData in Remix loaders/actions
- [formik-validator-zod](https://github.com/glazy/formik-validator-zod) — Formik validator library
- [zod-i18n-map](https://github.com/aiji42/zod-i18n) — translating Zod error messages
- [@modular-forms/solid](https://github.com/fabian-hiller/modular-forms) — SolidJS forms with Zod
- [houseform](https://github.com/crutchcorn/houseform/) — React forms with Zod
- [sveltekit-superforms](https://github.com/ciscoheat/sveltekit-superforms) — SvelteKit forms with Zod
- [mobx-zod-form](https://github.com/MonoidDev/mobx-zod-form) — data-first MobX + Zod forms
- [@vee-validate/zod](https://github.com/logaretm/vee-validate/tree/main/packages/zod) — Vue.js forms with Zod

## Zod to X

- [zod-to-ts](https://github.com/sachinraja/zod-to-ts) — TypeScript definitions from schemas
- [zod-to-json-schema](https://github.com/StefanTerdell/zod-to-json-schema) — JSON Schema from schemas
- [@anatine/zod-openapi](https://github.com/anatine/zod-plugins/tree/main/packages/zod-openapi) — OpenAPI v3.x `SchemaObject`
- [zod-fast-check](https://github.com/DavidTimms/zod-fast-check) — `fast-check` arbitraries
- [zod-dto](https://github.com/kbkk/abitia/tree/master/packages/zod-dto) — Nest.js DTOs
- [fastify-type-provider-zod](https://github.com/turkerdev/fastify-type-provider-zod) — Fastify type providers
- [zod-to-openapi](https://github.com/asteasolutions/zod-to-openapi) — full OpenAPI docs incl. endpoints/parameters
- [nestjs-graphql-zod](https://github.com/incetarik/nestjs-graphql-zod) — NestJS GraphQL model classes
- [zod-openapi](https://github.com/samchungy/zod-openapi) — full OpenAPI v3.x docs
- [fastify-zod-openapi](https://github.com/samchungy/fastify-zod-openapi) — Fastify type provider, validation, serialization, @fastify/swagger
- [typeschema](https://typeschema.com/) — universal schema-validation adapter

## X to Zod

- [ts-to-zod](https://github.com/fabien0102/ts-to-zod) — TypeScript definitions to schemas
- [@runtyping/zod](https://github.com/johngeorgewright/runtyping/tree/master/packages/zod) — from static types & JSON schema
- [json-schema-to-zod](https://github.com/StefanTerdell/json-schema-to-zod) — JSON Schema to schemas ([live demo](https://StefanTerdell.github.io/json-schema-to-zod-react/))
- [json-to-zod](https://github.com/rsinohara/json-to-zod) — JSON objects to schemas ([live demo](https://rsinohara.github.io/json-to-zod-react/))
- [graphql-codegen-typescript-validation-schema](https://github.com/Code-Hex/graphql-codegen-typescript-validation-schema) — GraphQL Code Generator plugin
- [zod-prisma](https://github.com/CarterGrimmeisen/zod-prisma) — from Prisma schema
- [Supervillain](https://github.com/Southclaws/supervillain) — from Go structs
- [prisma-zod-generator](https://github.com/omar-dulaimi/prisma-zod-generator) — from Prisma schema
- [prisma-trpc-generator](https://github.com/omar-dulaimi/prisma-trpc-generator) — tRPC routers + validation from Prisma
- [zod-prisma-types](https://github.com/chrishoermann/zod-prisma-types) — from Prisma models
- [quicktype](https://app.quicktype.io/) — JSON objects/schemas to Zod

## Mocking

- [@anatine/zod-mock](https://github.com/anatine/zod-plugins/tree/main/packages/zod-mock) — mock data via faker.js
- [zod-mocking](https://github.com/dipasqualew/zod-mocking) — mock data from schemas
- [zod-fixture](https://github.com/timdeschryver/zod-fixture) — deterministic test fixtures
- [zocker](https://zocker.sigrist.dev) — plausible mock data
- [zodock](https://github.com/ItMaga/zodock) — mock data from schemas

## Powered by Zod / utilities

- [freerstore](https://github.com/JacobWeisenburger/freerstore) — Firestore cost optimizer
- [slonik](https://github.com/gajus/slonik/tree/gajus/add-zod-validation-backwards-compatible#runtime-validation-and-static-type-inference) — Node.js Postgres client with Zod integration
- [soly](https://github.com/mdbetancourt/soly) — CLI applications with Zod
- [zod-xlsx](https://github.com/sidwebworks/zod-xlsx) — xlsx resource validator
- [znv](https://github.com/lostfictions/znv) — type-safe environment parsing
- [zod_utilz](https://github.com/JacobWeisenburger/zod_utilz) — framework-agnostic utilities

## Comparison (upstream claims, Zod 3 era)

- **Joi** (https://github.com/hapijs/joi) — no static type inference.
- **Yup** (https://github.com/jquense/yup) — full-featured, JS-first then TypeScript; casting/transforms; all object fields optional by default; upstream lists missing promise schemas, function schemas, union & intersection schemas.
- **io-ts** (https://github.com/gcanti/io-ts) — excellent, heavily inspired Zod's API; prioritizes functional purity, needs `fp-ts`; required/optional props need separate validators + intersection (Zod: one object with `.optional()`); supports codecs and branded types; upstream lists missing object methods (pick/omit/partial/deepPartial/merge/extend), nonempty arrays with proper typing, promise and function schemas.
- **Runtypes** (https://github.com/pelotom/runtypes) — good type inference, pattern matching over unions; upstream lists missing deepPartial/merge, nonempty-array typing, promise schemas, error customization.
- **Ow** (https://github.com/sindresorhus/ow) — function-input assertions with many highly specific types (e.g. `int32Array`); doesn't parse untyped data; Zod's answer is function schemas, which also validate return types.

## Sponsors listed upstream

Gold: Speakeasy (speakeasyapi.dev — SDKs, Terraform, docs), Glow Wallet (glow.app — Solana wallet), Deletype (deletype.com), Trigger.dev (automation for developers), Transloadit (file processing), Infisical (secret management), Whop (internet-products marketplace). Silver: Numeric, Marcato Partners, Interval, Seasoned Software, Bamboo Creative. Bronze: Brandon Bayer (@flybayer, Blitz.js), Jiří Brabec, Alex Johansson, Fungible Systems, Adaptable, Avana Wallet (Solana non-custodial wallet), Jason Lengstorf, Global Illumination, MasterBorn. Sponsorship via github.com/sponsors/colinhacks (Cup of Coffee tier for individuals, podium tiers for paid products).
