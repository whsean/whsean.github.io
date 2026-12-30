# Sean Wei-Hsiang Sun

Personal academic website built with the [al-folio v1 starter](https://github.com/alshedivat/al-folio), Jekyll, and Jekyll Scholar. The al-folio core and CV plugins are pinned in `Gemfile`. The site keeps al-folio’s default layout, page and CV layouts, metadata, navigation behavior, footer, and compiled Tailwind stylesheet. Local Liquid templates customize the profile, bibliography, CV presentation, and navigation.

## Preview on this Mac

From the `Website` folder, run the following in Terminal.

```sh
./bin/site
```

Open [the local site](http://127.0.0.1:4000/). Jekyll rebuilds when you save most source files. Refresh the browser to see your edits. Restart the server after changing `_config.yml`. Press Control-C to stop.

To browse without a server, open `_preview/index.html` directly. This is a snapshot. Run `./bin/site offline` to refresh it after edits.

The helper uses a modern Ruby on your PATH, falls back to Homebrew Ruby on macOS, and keeps installed gems under `vendor/bundle`. On another machine, install Ruby 3.4 and Bundler before the first run. With Ruby already configured, the standard commands `bundle install` and `bundle exec jekyll serve` also work.

## Edit the site

| Content | File |
| --- | --- |
| Name, footer, and theme settings | `_config.yml` |
| Biography, affiliation, and illustration names | `_pages/about.md` |
| Email | `_data/socials.yml` |
| Research summaries and full descriptions | One Markdown file per topic under `_projects/` |
| News | One Markdown file per item under `_news/`. Lower order numbers appear first. |
| Manuscripts with authors | `_bibliography/papers.bib` |
| Other work in progress and conference presentations | `_pages/publications.md` |
| Web CV | `_data/cv.yml` |
| Public PDF | `assets/pdf/sean-sun-cv.pdf` |
| Typography, colors, and layout | `assets/css/site.css` |

The web CV is a summary. Replace the PDF separately when your CV changes. The homepage and CV page share the file path in `_pages/cv.md`. Keep the application documents outside this directory.

The light and dark illustrations are AI-generated impressions of the Michigan campus. The three research diagrams are decorative sketches and contain no patient data. Source Sans 3 and Source Serif 4 are served locally with their SIL Open Font Licenses in `assets/fonts/`. The upstream al-folio license is in `LICENSE`.

## Publish when ready

1. Review your email, CV, manuscript status, and the scheduled ENAR poster.
2. Push only the contents of this `Website` directory to your own GitHub repository. The repository root should contain `_config.yml`, `Gemfile`, and `.github/`. For a personal homepage the usual repository name is `USERNAME.github.io`.
3. In the repository settings, choose **Pages → Build and deployment → Source → GitHub Actions**.
4. In **Actions → Publish website**, select **Run workflow** on your default branch. The workflow takes the final URL and path from GitHub Pages, builds the site, and publishes only `_site/`. Use the same manual action for future releases.

The workflow does not publish on push. See [GitHub’s Pages workflow guide](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages) for details.

For another static host, set `url` to the site origin and `baseurl` to the optional path prefix in `_config.yml`. Run `JEKYLL_ENV=production ./bin/site build` and deploy the contents of `_site/`.
