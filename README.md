# Compass Design Guide (CDG)

A read-only guide of UX and UI patterns, components and colors for Appian builders. All sample data is fictional.

Read a pattern and copy it into your own application with your own prefix. Do not call or change CDG objects from another application.
Start with [docs/BUILDER_NOTE.md](docs/BUILDER_NOTE.md).

It comes without support or warranty.

## What is here

| Folder | Contents |
|---|---|
| `interfaces/`, `expression-rules/` | Readable copies of the 23 interfaces and 6 rules |
| `releases/` | The export package with its database script and checksums |
| `docs/` | Builder note, design standard, object registry, references and lessons learned |
| `tools/` | Python checks for the interface files |
| `.claude/rules/` | SAIL and UX rules, readable on their own and usable by an AI assistant |

Record types, process models, constants and the site are only in the release package, not as separate files.

## Install in an environment

Importing the package into a second environment has not been tested yet. Try it in a development environment first.

1. Check that the target runs Appian 26.6 or later and has a data source named `jdbc/Appian`.
2. Run the `.sql` file once in that database. It creates the tables and sample rows. A second run stops on duplicate rows.
3. Sign in as a system administrator and **inspect** the `.zip` before importing. Stop if it reports errors.
4. Import, then add people to CDG Administrators, which arrives with no members. CDG Users contains CDG Administrators and the standard Designers group.
5. Open the site, check that the sample projects appear, and save one form.

Do not edit the package by hand. Saving a sample project writes the username of the person who is signed in into the sample data.

## License

[MIT](LICENSE)
