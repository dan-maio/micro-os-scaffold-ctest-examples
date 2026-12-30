# Defaults of the Project Facts — Arm CMSIS Core

<!--
DO NOT EDIT! Automatically generated from template file:
npm-packages-helper/templates/common/.github/skills/project-defaults-liquid.md;
put the project rules in .github/skills/project.md; see
.github/skills/README.md.
-->

The default values of the project facts that the skills read. The
headings are those of `.github/skills/project.md`; a heading that is
absent from `project.md` keeps the default below, and a heading that is
present extends it, or overrides it where the two disagree (a heading
that says "None", or "Not applicable", removes the default). Read this
file first, then `project.md`.

## Tests

- The project has no tests.

## Probes

Run `npm run compile`, so that `dist/` is current, and write an ES
module probe (`.mjs`) in the scratchpad folder, which imports the
absolute path of `dist/index.js`; run it with `node`.

## Generated Files

- The files with a `DO NOT EDIT!` header are generated from templates
  (named in the header) and are fixed in their templates.

## Files Not to Commit

- The `node_modules/` and `xpacks/` folders, the build folders, and
  the `.tgz` packages.

## Review Documents

- None yet; the review reports are written to `maintenance/docs/`.

## Breaking Changes

- The public API (the names exported by the
  package), the behaviour that the documentation describes, and the
  minimum supported toolchains.

## Documentation Updates

- The project has no website.

## Paths

- The paths in the reports and in the issues are relative to the
  repository root.
