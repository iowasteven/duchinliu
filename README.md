# My portfolio website

Live at <https://iowasteven.github.io/duchinliu/>. Built with Jekyll on the
[Academic Pages](https://github.com/academicpages/academicpages.github.io) template
(MIT license, itself a fork of Minimal Mistakes), hosted free on GitHub Pages.
The earlier hand-written version is kept in the repository's git history.

## Where things live

| To change...                     | Edit this file                          |
|----------------------------------|-----------------------------------------|
| Name, job title (`bio`), motto (`motto`), sidebar (location, LinkedIn, Scholar link), site title | `_config.yml` (top of file) |
| Email shown in the sidebar       | `email_reversed` in `_config.yml` - type your address **backwards** (`a@b.com` becomes `moc.b@a`). The page shows your address as plain text, but the HTML source only contains the reversed text, so scrapers that just read HTML do not get it |
| Top menu tabs                    | `_data/navigation.yml`                  |
| Footer (copyright + email)       | `_layouts/default.html` (bottom) and `_sass/layout/_footer.scss`; name and email come from `_config.yml` |
| Home page (About + CV)           | `_pages/about.md`                       |
| Research page (story: motivation → model → speed-up → validation → closed loop; publications) | `_pages/research.html` (text), `_sass/layout/_research.scss` (style); figures in `images/research/`, videos + posters in `files/research/` |
| A project                        | `_projects/NN-name.md` (one file each)  |
| A publication                    | `_publications/YYYY-MM-DD-name.md`      |
| Profile photo                    | replace `images/profile.jpg` (portrait 4:5, e.g. 640x800 px, head and shoulders; the sidebar shows it as a rounded rectangle) |
| Resume (PDF) and its button      | replace `files/Du-Chin_Liu_Resume.pdf` (keep the same file name); the button is at the bottom of `_pages/about.md`. Note: anything in the PDF (phone, email) is public |

## Editing without installing anything

1. Open the repository on GitHub and press the `.` key (or open the file and click the pencil icon).
2. Edit, then **Commit changes** to `main`.
3. The **Actions** tab shows the deploy; the site updates about 1-3 minutes later.

## Links and images

Because the site lives under `/duchinliu/`, a small plugin (`_plugins/root_relative_links.rb`) adds that
prefix automatically. So in Markdown you can simply write `/projects/`, `/images/figure.png` or
`/files/demo.mp4` (always starting with `/`). It covers `href`, `src` and `poster` attributes only.

## Adding a project

Copy `_projects/01-example-project.md`, rename it `02-your-project.md`, edit the text.
Pictures go in `images/`, short videos (`.mp4`, under ~50 MB) in `files/`, longer videos on
YouTube (paste the embed code). The example file contains the exact snippets.

## Publishing

Every push to `main` deploys automatically through `.github/workflows/jekyll.yml`
(repository **Settings -> Pages -> Source** must be **GitHub Actions**).

## Preview on your own computer (optional)

Needs Ruby and Node: `bundle install`, then
`npx uglify-js assets/js/plugins/jquery.greedy-navigation.js assets/js/_main.js assets/js/theme.js -c -m -o assets/js/main.min.js`,
then `bundle exec jekyll serve -l -H localhost`. Most people just edit on GitHub instead.
