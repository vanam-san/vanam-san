# Architecture

This repository is the GitHub profile README for `vanam-san`. `templates/README.tpl` is the source of truth. Two scheduled GitHub Actions workflows keep the rendered output current.

```mermaid
flowchart LR
  subgraph repo["vanam-san/vanam-san (master)"]
    tpl["templates/README.tpl"]
    readme["README.md"]
    svg["assets/terminal.svg"]
    scribe[".github/workflows/scribe.yml<br/>every 3 h, on template push"]
    snakewf[".github/workflows/snake.yml<br/>daily 00:20 UTC"]
  end

  subgraph sources["Data sources"]
    rss["vanam.dev/rss.xml"]
    gql["GitHub GraphQL API<br/>recentRepos, recentReleases,<br/>recentPullRequests"]
    contrib["GitHub contribution calendar"]
  end

  output["output branch<br/>snake SVGs (light and dark)"]
  cards["Third-party image services<br/>typing SVG, stats, languages, streak"]
  profile["github.com/vanam-san<br/>profile page"]

  scribe -- "markscribe renders" --> tpl
  rss --> scribe
  gql -- "SCRIBE_TOKEN" --> scribe
  scribe -- "git-auto-commit" --> readme
  contrib --> snakewf
  snakewf -- "Platane/snk" --> output
  readme --> profile
  svg --> profile
  output -- "raw.githubusercontent.com" --> profile
  cards -- "loaded on view" --> profile
```

## Components

- **Template (`templates/README.tpl`)**: static profile copy plus markscribe expressions for blog posts, recent repositories, releases, and pull requests.
- **README workflow (`scribe.yml`)**: runs `muesli/readme-scribe` with the `SCRIBE_TOKEN` secret, writes `README.md`, and commits changes with `stefanzweifel/git-auto-commit-action`.
- **Snake workflow (`snake.yml`)**: runs `Platane/snk/svg-only` to draw light and dark contribution snakes and publishes them to the `output` branch with `crazy-max/ghaction-github-pages`.
- **Terminal animation (`assets/terminal.svg`)**: standalone CSS-animated SVG with a reduced-motion fallback.
- **External image services**: `readme-typing-svg.demolab.com`, `github-readme-stats.vercel.app`, and `streak-stats.demolab.com`, rendered by the viewer's browser through GitHub's image proxy.
