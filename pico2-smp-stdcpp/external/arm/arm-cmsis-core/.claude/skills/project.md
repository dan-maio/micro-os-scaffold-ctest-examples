# Project Facts for the Skills — Arm CMSIS Core

This file is owned by the project; it was created once from the
template `npm-packages-helper/templates/first-time/.claude/skills/project-liquid.md`, and it is never regenerated.

The skills in `.github/skills/` read the facts of the project from
`.github/skills/project-defaults.md` (generated, with the defaults for
the organisation and the project) and from this file. Add below, under
the same heading, only what differs from the default: the text of a
heading extends the default, or overrides it where the two disagree (a
heading that says "None", or "Not applicable", removes the default). A
heading that is absent keeps the default. The headings are: Tests,
Probes, Generated Files, Files Not to Commit, Review Documents,
Breaking Changes, Documentation Updates, and Paths (see
`.github/skills/README.md`).

A skill folder may also have its own `project.md`, for the rules of that
skill only; it takes precedence over this file.

## Files Not to Review

**Code reviews, consistency checks, design reviews, and Doxygen
reviews normally make no sense for this package.**

Do not run or propose them. When the user asks for one, say that it
normally makes no sense here, and proceed only after the user confirms;
then limit the scope to the files added by the xPack (listed below),
report no findings against the third-party files, and state the
exclusion in the report. Do not reformat, rename, restyle, or document
the third-party files.

Third-party, never reviewed:

- `CMSIS/`, `Device/`, and the other files of the Arm distribution

Added by the xPack:

- `CMakeLists.txt`, `package.json`, `xcdl-package.jsonc`
- the READMEs and `CHANGELOG-XPACK.md`

## Tests

None for the package; it is exercised by the projects that use it.
