# Project Rules — Arm CMSIS Core

This file is owned by the project; it was created from the template
`npm-packages-helper/templates/first-time/.claude/project-liquid.md`
and is never regenerated.

`CLAUDE.md` imports this file. Put here only the rules for this
project; the rules common to all projects are generated into
`CLAUDE.md` and are changed in the `npm-packages-helper` templates.
Where a rule here contradicts `CLAUDE.md`, the rule here applies.

## Third-party content

This package republishes the Arm CMSIS Core headers, third-party content
by Arm Limited, as an xPack. The content is not maintained here; a local
change makes the next update from upstream harder.

## Reviews

**Code reviews, consistency checks, design reviews, and Doxygen
reviews normally make no sense for this package.**

Do not run or propose them. When the user asks for one, say that it
normally makes no sense here, and proceed only after the user confirms;
then limit the scope to the files added by the xPack (listed below),
report no findings against the third-party files, and state the
exclusion in the report. Do not reformat, rename, restyle, or document
the third-party files.

This overrides the "Reviews" section of `CLAUDE.md`, and applies to all
the review skills present in `.claude/skills/`. The files of each kind
are listed under "Files Not to Review" in `.github/skills/project.md`.
