# Technology stack and dependencies

The repository has no package manifests or lockfiles. Its dependencies are GitHub Actions and hosted image services. Versions below come from `.github/workflows/scribe.yml` and `.github/dependabot.yml`.

## Content formats

| Item | Source |
| --- | --- |
| GitHub-flavoured Markdown with inline HTML (`<details>`) | `README.md`, `templates/README.tpl` |
| Go `text/template` syntax with markscribe functions | `templates/README.tpl` |
| SVG with CSS and SMIL animation | `assets/terminal.svg`, `assets/network.svg` |

## GitHub Actions

| Action | Declared version | Pinning | Used in |
| --- | --- | --- | --- |
| `actions/checkout` | `v4` | Major tag | `scribe.yml` |
| `muesli/readme-scribe` | `master` | Unpinned branch | `scribe.yml` |
| `stefanzweifel/git-auto-commit-action` | `v7` | Major tag | `scribe.yml` |

No resolved commit SHAs are recorded. `muesli/readme-scribe` runs the `fribbledom/markscribe` Docker image, whose template engine lacks some helpers listed in the markscribe README (for example `contains`). Dependabot (`.github/dependabot.yml`) checks the `github-actions` ecosystem daily.

## Secrets

| Secret | Purpose |
| --- | --- |
| `SCRIBE_TOKEN` | Personal token for the GitHub GraphQL queries in markscribe. Needs `read:user`, `repo:status`, and `public_repo`. |
| `GITHUB_TOKEN` | Built-in token used to commit `README.md`. |

## Hosted services (not version-pinned)

| Service | Used for |
| --- | --- |
| `img.shields.io` | Link, stack, public-repository, and workflow-status badges |
| `api.github.com` | Public repository count read by the shields.io dynamic badge |
| `readme-typing-svg.demolab.com` | Typing banner |
| `vanam.dev/rss.xml` | Blog post feed |
