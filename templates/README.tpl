# Manav Mehta · vanam.dev

`manav@vanam.dev:~$ whoami`

![Infrastructure, operations, security, and automation](https://readme-typing-svg.demolab.com?font=Fira+Code&size=19&pause=1200&color=6EE7B7&background=090E17&width=560&lines=IT+infrastructure+%26+operations;Networking%2C+security%2C+and+automation;Self-hosting+and+developer+tools)

**Technical Manager — IT & Infrastructure** · Mumbai, India

I lead data center, telecom, and enterprise IT operations. My work spans networking, cloud platforms, security baselines, and automation. I care about the day-to-day work that makes systems reliable: clear runbooks, capacity planning, and changes teams can reproduce.

Away from production, I experiment with self-hosting and build tools I want to use.

[vanam.dev](https://vanam.dev) · [Selected work](https://vanam.dev/projects) · [Contact](https://vanam.dev/contact) · [LinkedIn](https://www.linkedin.com/in/vanam-san/)

## `~/projects`

![Terminal loop showing Manav’s focus, stack, and writing](assets/terminal.svg)

{{range recentRepos 4}}
- [{{slice .Name 10}}]({{.URL}}){{with .Description}} — {{.}}{{end}}
{{- end}}

## `~/writing`

**Technē Musings** covers infrastructure ownership, reliability, and lessons from working in IT.

{{range rss "https://vanam.dev/rss.xml" 5}}
- [{{.Title}}]({{.URL}})
{{- end}}

## `~/github`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/vanam-san/vanam-san/output/github-contribution-grid-snake-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/vanam-san/vanam-san/output/github-contribution-grid-snake.svg">
  <img alt="Animated snake eating the squares of vanam-san's GitHub contribution graph" src="https://raw.githubusercontent.com/vanam-san/vanam-san/output/github-contribution-grid-snake.svg">
</picture>

<details>
<summary>GitHub stats, languages, and streak</summary>

![GitHub stats](https://github-readme-stats.vercel.app/api?username=vanam-san&show_icons=true&theme=github_dark)
![Top languages](https://github-readme-stats.vercel.app/api/top-langs/?username=vanam-san&layout=compact&theme=github_dark)
![Contribution streak](https://streak-stats.demolab.com/?user=vanam-san&theme=github-dark-blue)

</details>

<details>
<summary>Latest releases</summary>

{{range recentReleases 3 -}}
- [{{$n := .Name}}{{if gt (len .Name) 10}}{{if eq (slice .Name 0 10) "vanam-san/"}}{{$n = slice .Name 10}}{{end}}{{end}}{{$n}} {{.LastRelease.TagName}}]({{.LastRelease.URL}})
{{end -}}

</details>

<details>
<summary>Recent pull requests</summary>

{{range recentPullRequests 3 -}}
- [{{.Title}}]({{.URL}}) on [{{.Repo.Name}}]({{.Repo.URL}})
{{end -}}

</details>
