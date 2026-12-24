# Contributing to Aperto Bible

Thank you for your interest in contributing! This document explains how.

## License Notice

All texts in this repository are licensed under **Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0)**.

This means:
- **NoDerivatives** — You may not distribute modified versions. Contributions are incorporated into the official Aperto text and distributed under the same license.
- **Attribution** — Contributors are credited.

By submitting a pull request, you agree that your contribution will be licensed under CC BY-ND 4.0.

---

## Ways to Contribute

### 1. Fix a Translation Error

Found a mistake? Open a pull request.

1. Navigate to the file in the `texts/` directory
2. Click the edit button (pencil icon)
3. Make your correction
4. Add a clear commit message explaining what changed and why
5. Open a Pull Request

### 2. Improve a Footnote

Our footnotes are the heart of Aperto. To improve one:

- Edit the footnote directly in the USFM file
- Footnotes use this structure: `\f + \fr REF \fk CATEGORY \fq TERM \ft EXPLANATION\f*`
- Keep explanations concise (1-3 sentences)
- Cite sources where possible

### 3. Review a Chapter

Human review of German, English, and Polish is still under way. If you read one of these languages well, open an [issue](https://github.com/oratioandco/aperto-bible/issues) naming the chapter and what you found, or send a pull request with the fix.

### 4. Other Languages and More Chapters

The license does not allow third-party translations into other languages, and new chapters follow the project's translation method. Please contact us first through [Issues](https://github.com/oratioandco/aperto-bible/issues) or [translate.aperto.bible](https://translate.aperto.bible), so we can work together. Files follow the same layout and names as the existing chapters, for example `42LUK15_ab-en.usfm`.

## Translation Principles

See [STYLE-GUIDE.md](STYLE-GUIDE.md) for detailed translation guidelines.

**Core principles:**
- **Faithful, not literal** — Capture meaning, not just words
- **Readable aloud** — If it sounds awkward spoken, rework it
- **Honest about ambiguity** — When the original is unclear, say so in a footnote rather than forcing an interpretation
- **Cultural context** — Help modern readers understand the ancient world
- **No denominational bias** — Present the text, not a theological system

## USFM Formatting Rules

1. Every file starts with `\id`, `\usfm 3.0`, `\ide UTF-8`, and book headers
2. Chapters use `\c {number}`
3. Verses use `\v {number}`
4. Footnotes: `\f + \fr REF \fk CATEGORY \fq TERM \ft TEXT\f*`
5. Added words (not in original): `\add text\add*`
6. Words of Jesus: `\wj text\wj*` (for red-letter editions)
7. Section headings: `\s1 Title`
8. Paragraph breaks: `\p`
9. Poetry indentation: `\q1`, `\q2`

## Pull Request Guidelines

- **One chapter per PR** — Easier to review
- **Clear title** — e.g. "DE: Fix Luke 5:8 translation" or "PL: Fix Luke 15:20 wording"
- **Describe changes** — What changed and why
- **Reference issues** — If applicable, link to the issue number

## Code of Conduct

Be respectful. We're working on something that matters to people deeply. Disagreements about translation choices are expected — handle them with grace.

## Questions?

[Open an issue](https://github.com/oratioandco/aperto-bible/issues).
