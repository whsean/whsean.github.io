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
| Research and collaborations | One Markdown file per topic under `_projects/` with `category: doctoral` or `category: collaboration` |
| Optional illustrated homepage section | Set `show_research_overview` to `true` in `_config.yml` to show only the doctoral projects. |
| News | Set `announcements.enabled` to `true` in `_pages/about.md` to show News. Items live in `_news/` and appear in ascending order. |
| Manuscripts with authors | `_bibliography/papers.bib` |
| Other work in progress and conference presentations | `_pages/publications.md` |
| Web CV | `_data/cv.yml` |
| Public PDF | `assets/pdf/sean-sun-cv.pdf` |
| Typography, colors, and layout | `assets/css/site.css` |

The web CV is a summary. Replace the PDF separately when your CV changes. The homepage and CV page share the file path in `_pages/cv.md`. Keep the application documents outside this directory.

The light and dark illustrations are AI-generated impressions of the Michigan campus. The two research diagrams are decorative sketches and contain no patient data. Source Sans 3 and Source Serif 4 are served locally with their SIL Open Font Licenses in `assets/fonts/`. The upstream al-folio license is in `LICENSE`.

## Publish when ready

1. In GitHub Desktop, choose **File → Add Local Repository** and select this `Website` folder. It already contains the Git repository. Keep the parent folder and personal documents separate.
2. Review the files under **Changes**, including the public PDF. Enter a summary such as `Initial academic website` and click **Commit to main**.
3. Click **Publish repository**. Select the personal account `whsean`, enter `whsean.github.io` as the repository name, and clear **Keep this code private** to publish the source publicly. Click **Publish Repository**.
4. On GitHub, open [Pages settings](https://github.com/whsean/whsean.github.io/settings/pages). Under **Build and deployment**, select **GitHub Actions** as the source.
5. Open [Publish website](https://github.com/whsean/whsean.github.io/actions/workflows/pages.yml) in **Actions**, select **Run workflow**, choose `main`, and run it. After deployment, check [the homepage](https://whsean.github.io/) and the link back to it in the downloadable CV.

For later updates, commit the changes, click **Push origin**, then repeat step 5. The workflow runs manually. See [GitHub’s Pages workflow guide](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages) for details.

For another static host, set `url` to the site origin and `baseurl` to the optional path prefix in `_config.yml`. Run `JEKYLL_ENV=production ./bin/site build` and deploy the contents of `_site/`.
