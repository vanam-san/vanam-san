# Technology stack and dependencies

The repository has no package manifests or lockfiles. Its dependencies are GitHub Actions and hosted image services. Versions below come from `.github/workflows/*.yml` and `.github/dependabot.yml`.

## Content formats

| Item | Source |
| --- | --- |
| GitHub-flavoured Markdown with inline HTML (`<picture>`, `<details>`) | `README.md`, `templates/README.tpl` |
| Go `text/template` syntax with markscribe functions | `templates/README.tpl` |
| SVG with CSS animation | `assets/terminal.svg` |

## GitHub Actions

| Action | Declared version | Pinning | Used in |
| --- | --- | --- | --- |
| `actions/checkout` | `v4` | Major tag | `scribe.yml` |
| `muesli/readme-scribe` | `master` | Unpinned branch | `scribe.yml` |
| `stefanzweifel/git-auto-commit-action` | `v7` | Major tag | `scribe.yml` |
| `Platane/snk/svg-only` | `v3` | Major tag | `snake.yml` |
| `crazy-max/ghaction-github-pages` | `v4` | Major tag | `snake.yml` |

No resolved commit SHAs are recorded. Dependabot (`.github/dependabot.yml`) checks the `github-actions` ecosystem daily.

## Secrets

| Secret | Purpose |
| --- | --- |
| `SCRIBE_TOKEN` | Personal token for the GitHub GraphQL queries in markscribe. Needs `read:user`, `repo:status`, and `public_repo`. |
| `GITHUB_TOKEN` | Built-in token used to commit `README.md` and publish the `output` branch. |

## Hosted services (not version-pinned)

| Service | Used for |
| --- | --- |
| `readme-typing-svg.demolab.com` | Typing banner |
| `github-readme-stats.vercel.app` | Stats and top-languages cards |
| `streak-stats.demolab.com` | Contribution streak card |
| `vanam.dev/rss.xml` | Blog post feed |
| `raw.githubusercontent.com` | Serving the snake SVGs from the `output` branch |
