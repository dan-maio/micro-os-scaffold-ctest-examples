# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code)
when working with code in this repository.
It includes the rules common to all projects; the project-specific
rules are in `.claude/project.md`:

@.claude/project.md

<!--
DO NOT EDIT! Automatically generated from template file:
npm-packages-helper/templates/common/CLAUDE-liquid.md.
-->

## Project Overview

This is the **Arm CMSIS Core** project, part of
the xPack Reproducible Build Framework; it republishes third-party
content as an xPack.

## General

- Avoid sycophantic behaviour; for all conversation, never soften criticism
  to protect the person's ego.
- If something has a flaw, say so directly.
- When the meaning of a question is uncertain, say so and ask questions
  rather than guess.
- When multiple valid answers are possible, say so and ask questions to
  identify the most appropriate one, rather than assuming a single
  correct answer.
- This applies to every response.
- Avoid running `find /` commands that search the entire filesystem, as
  this always times out.

## Language and Tone

- Use British English spelling and grammar (e.g., "behaviour", "colour",
  "organise", "analyse", "favour", "initialise", etc.).
- Maintain a professional and formal tone in all generated content.
- Avoid colloquialisms, slang, or informal expressions.
- Avoid humour, jokes, or casual remarks.
- Use clear, precise, and professional language appropriate for technical
  documentation.
- Avoid contractions (e.g., use "do not" instead of "don't").
- Use the Oxford comma in lists for clarity.
- Maintain consistency in terminology throughout the codebase.
- Prefer "folder" to "directory".

## Reviews

The content of this project is third-party, and is not maintained here.
Code reviews, consistency checks, design reviews, and Doxygen reviews
normally make no sense for it; do not run or propose them. When the
user asks for one, say so, and proceed only after the user confirms,
limited to the files added by the xPack.

When asked for one of the following reviews, follow the separate
instructions of the corresponding skill:

- a consistency check: `.github/skills/consistency-check/SKILL.md`.

The review skills share the rules in `.github/skills/review-common.md`,
and all the skills read the facts of this project in
`.github/skills/project-defaults.md` (the defaults) and in
`.github/skills/project.md` (the differences of the project). Most
skills are generated from the `npm-packages-helper` templates
(`npm run generate-top-commons`), so the project-specific rules go in
`.github/skills/project.md`, or in a `project.md` file in the folder of
the skill, never in a generated `SKILL.md` (see
`.github/skills/README.md`).

## Git Commits

- When asked to commit, or to write a commit message, follow the separate
  instructions in `.github/skills/github-commit/SKILL.md`, which cover the
  commit message format, the GitHub issue references, and the closing
  comment of the GitHub issue.
- Do not commit without user review and approval.

## Issues

- When asked to open an issue, follow the separate instructions in
  `.github/skills/create-github-issue/SKILL.md`.
- After a commit with a `Fixes #N` trailer is pushed, add the closing
  comment to that GitHub issue, as described in
  `.github/skills/github-commit/SKILL.md` ("Issue Comment").

## Verbal Questions

When more input from the user is required, first ask a short version
of the question aloud, with the macOS `say` program, and only then show
the full question in the chat window (in the text of the reply, or in a
question dialog), so that the spoken question draws the attention of
the user before the text appears.
