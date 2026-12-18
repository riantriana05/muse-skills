# Ajv v6 — extended detail

Extended examples and tables for the vendored Ajv 6.15.0 copy documented in `engine/node_modules/ajv/README.md`; everything here is v6 behaviour. Upstream FAQ, KEYWORDS.md, CUSTOM.md and COERCION.md (https://github.com/ajv-validator/ajv) carry the full texts this file summarises.

## Worked examples (long forms)

### $data: format taken from the property name

With `{ $data: true }`, `"additionalProperties": { "type": "string", "format": { "$data": "0#" } }` validates `{ "date-time": "1963-06-19T08:30:06.283185Z", email: "joe.bloggs@example.com" }` — each value must match the format named by its own key (`0#` is the relative JSON-pointer to the property name).

### $merge / $patch (ajv-merge-patch)

`require('ajv-merge-patch')(ajv)` adds `$merge` (JSON Merge Patch, RFC 7396) and `$patch` (JSON Patch, RFC 6902). Both take `source` and `with`; either may use absolute or relative `$ref` to schemas already added to the instance or fragments of the current schema. Example: merging `{type:"object", properties:{p:{type:"string"}}, additionalProperties:false}` with `{properties:{q:{type:"number"}}}` (or patching in `/properties/q`) yields the object schema with both `p` and `q`.

### Custom keyword: range / exclusiveRange

```javascript
ajv.addKeyword('range', {
  type: 'number',
  compile: function (sch, parentSchema) {
    var min = sch[0], max = sch[1];
    return parentSchema.exclusiveRange === true
      ? function (data) { return data > min && data < max; }
      : function (data) { return data >= min && data <= max; }
  }
});
var validate = ajv.compile({ "range": [2, 4], "exclusiveRange": true });
validate(2.01); // true    validate(2); // false
validate(3.99); // true    validate(4); // false
```

ajv-keywords defines typeof, instanceof, range and propertyNames keywords that serve as starting points for custom keywords.

### Asynchronous validation: idExists

```javascript
var ajv = new Ajv;
ajv.addKeyword('idExists', { async: true, type: 'number', validate: checkIdExists });
function checkIdExists(schema, data) {
  return knex(schema.table).select('id').where('id', data)
    .then(function (rows) { return !!rows.length; });
}
var schema = { "$async": true, "properties": {
  "userId": { "type": "integer", "idExists": { "table": "users" } },
  "postId": { "type": "integer", "idExists": { "table": "posts" } } } };
ajv.compile(schema)({ userId: 1, postId: 19 })
  .then(function (data) { /* valid */ })
  .catch(function (err) {
    if (!(err instanceof Ajv.ValidationError)) throw err;
    /* invalid: err.errors */
  });
```

In the browser, the ajv-async bundle loaded separately exposes `window.ajvAsync(ajv)`.

### Filtering: the oneOf pitfall in full

With `removeAdditional: true`, a schema `{type:"object", oneOf:[{properties:{foo:{type:"string"}}, required:["foo"], additionalProperties:false}, {properties:{bar:{type:"integer"}}, required:["bar"], additionalProperties:false}]}` passes `{foo:"abc"}` but fails `{bar:1}`: while the first `oneOf` branch runs, `bar` is an additional property there and is removed before the second branch sees it (issues #129, #134 — unexpected but correct). Refactor to hoist `properties`/`additionalProperties:false` to the top level and keep only `required` in each branch; that version is also faster.

### Defaults and coercion, second examples

- Defaults in `items` (array form): schema `{type:"array", items:[{type:"number"}, {type:"string", default:"foo"}]}` turns `[1]` into `[1, "foo"]` under `useDefaults: true`.
- Array coercion: under `coerceTypes: 'array'`, `{foo:"1", bar:["false"]}` against `{foo:{type:"array", items:{type:"number"}}, bar:{type:"boolean"}}` becomes `{foo:[1], bar:false}` — scalars wrap into one-element arrays and one-element arrays unwrap, as the schema requires.

### Error logging with a custom logger

Wrap another logger by delegating the methods you do not keep on console, e.g. `warn: function warn() { otherLogger.logWarn.apply(otherLogger, arguments); }` alongside `log: console.log.bind(console)`.

## Error `params` by keyword

- `maxItems`, `minItems`, `maxLength`, `minLength`, `maxProperties`, `minProperties`: `limit`.
- `additionalItems`: `limit` (max allowed items when `items` is an array and `additionalItems` is false).
- `additionalProperties`: `additionalProperty`.
- `dependencies`: `property`, `missingProperty` (first only), `deps` (comma-separated string), `depsCount`.
- `format`: `format`. `pattern`: `pattern`. `multipleOf`: `multipleOf`.
- `maximum`/`minimum`: `limit`, `exclusive` (from exclusiveMaximum/Minimum), `comparison` (`<`, `<=`, `>`, `>=`, data on the left).
- `required`: `missingProperty`. `propertyNames`: `propertyName`. `patternRequired` (ajv-keywords): `missingPattern`.
- `type`: `type` (string, possibly comma-separated list).
- `uniqueItems`: `i`, `j` (indices of the duplicates).
- `const`: `allowedValue`. `enum`: `allowedValues`.
- `$ref`: `ref` (referenced schema URI).
- `oneOf`: `passingSchemas` (indices of passing schemas, `null` if none pass).
- Custom keywords that do not create their own errors: `keyword` (the keyword name).

## Related packages

- ajv-async — configure async validation mode / nodent transpilation.
- ajv-bsontype — MongoDB bsonType formats.
- ajv-cli — command line interface (compile, migrate, validate, test).
- ajv-errors — custom error messages.
- ajv-i18n — internationalised error messages.
- ajv-istanbul — instrument generated code for schema test coverage.
- ajv-keywords — custom keywords (select, typeof, patternRequired, formatMaximum, …).
- ajv-merge-patch — `$merge` and `$patch` keywords.
- ajv-pack — compact standalone module exporting validation functions (used for CSP pre-compilation; has feature limitations).
- ajv-formats-draft2019 — draft-2019 formats not in Ajv v6 (`idn-hostname`, `idn-email`, `iri`, `iri-reference`, `duration`).

## Upstream project notes (v6 era)

- Tests: `npm install`, `git submodule update --init`, `npm test`. Validation functions are generated from doT templates in `lib/dot`, precompiled to `lib/dotjs` (`npm run build`; `npm run watch` recompiles on change), so doT is not a runtime dependency.
- Changes history: https://github.com/ajv-validator/ajv/releases (v6.0.0 and the then-beta v7 notes). The v7 line removed draft-04 support and split formats into ajv-formats — one more reason not to mix this README with the nested v8 copies.
- Code of conduct reports went to ajv.validator@gmail.com.
- Ajv joined the OpenJS Foundation and received a Mozilla MOSS grant (2020) funding draft-2019-09 and JSON Type Definition work.
