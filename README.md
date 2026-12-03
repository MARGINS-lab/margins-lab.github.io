# MARGINS lab website

Built with [Quarto](https://quarto.org). Every page is a plain-text `.qmd` file you can edit in RStudio.
Lab GitHub: <https://github.com/MARGINS-lab>

## Where things are

| What | File or folder |
|---|---|
| Site title, menu, footer, theme | `_quarto.yml` |
| Home page (logo, intro, latest news) | `index.qmd` |
| News items | `news/` (one file per item) |
| About us (group photo + team grid) | `about.qmd` |
| Team members | `team/` (one file per person, named `surname-firstname.qmd`) |
| Projects page | `projects.qmd` |
| Individual projects | `projects/` (card order is set in `projects.qmd`) |
| Outputs (all types) | `publications.yml` (layout in `outputs.qmd`) |
| Lab manual | `lab-manual.qmd` (+ PDF in `files/` later) |
| Logo | `images/logo-mark.svg` |
| Colours, fonts and style tweaks | `styles.scss` |
| The finished website (generated, do not edit) | `docs/` |

Look for `EDIT ME` comments in the files.

## Pictures

Placeholder photos are already in place. To use a real photo, **replace the placeholder file with your
photo, keeping exactly the same file name** (lowercase, `.jpg`):

| Picture | File to replace |
|---|---|
| Headshots | `images/team/surname-firstname.jpg` (e.g. `moreno-agostino-dario.jpg`) |
| Group photo | `images/group-photo.jpg` |
| YPAG photo | `images/projects/ypag.jpg` |
| Project logos/images (Projects page cards) | `images/projects/<project>.png`, e.g. `making-the-margins-visible.png` |

- **File type:** JPG for photos; PNG for project logos (keeps transparent backgrounds). If your photo is a PNG, either convert it or change `.jpg` to `.png` where the file is named
  (the `image:` line of the team file, or the picture line on the page).
- **Headshots:** roughly square, at least 600×600 pixels. The site crops them to fill the frame, keeping the top
  centre, so leave a little space above the head.
- **Wide photos:** around 1600 pixels across is plenty.
- **File size:** under about 500 KB. Phone photos (3–5 MB) should be shrunk first.
- New pictures for other pages go in `images/news/`, `images/projects/` or `images/`. Add them to a page with
  `![Caption](images/my-photo.jpg)` (or `../images/...` from a page inside a subfolder).
- The source files are public on GitHub, so only add photos people have agreed can go online.

## Adding a team member

1. Copy an existing file in `team/` and rename it `surname-firstname.qmd`. The file name sets the alphabetical order.
2. Put their headshot in `images/team/` as `surname-firstname.jpg` and update the `image:` line.
3. Edit the name, role (`subtitle`), short bio (`description`) and the longer bio at the bottom.
4. Edit the `links:` list. Each link has an `icon`, `text` and `href`. Icon names come from
   [Bootstrap Icons](https://icons.getbootstrap.com/), e.g. `building` (institutional profile),
   `mortarboard` (Google Scholar), `github`, `globe` (website), `linkedin`, `mastodon`,
   `person-vcard` (ORCID). Bluesky links need no icon line: the butterfly is added automatically. If an icon doesn't show, try another name: the text label still works.

## First-time setup

The repository is `margins-lab.github.io`, owned by the MARGINS-lab organisation on GitHub. It stays
private while collaborators review the site, and becomes public at launch.

1. Unzip this folder somewhere sensible (not inside OneDrive if you can avoid it).
2. Double-click `margins-lab.github.io.Rproj` to open it in RStudio.
3. In RStudio's **Build** tab, click **Render Website** (or run `quarto render` in the Terminal tab).
   The site opens in a preview window, and the finished files appear in `docs/`.
4. In **GitHub Desktop**: *File > Add local repository*, choose this folder, and accept the offer to
   create a repository. Then click **Publish repository**: name `margins-lab.github.io`,
   **Organization: MARGINS-lab**, and keep **"Keep this code private"** ticked.
5. On github.com, invite collaborators: repository **Settings > Collaborators and teams > Add people**.

## Reviewing the site (collaborators)

- **View it:** on the repository page, click **Code > Download ZIP**, unzip it and open `docs/index.html`
  in a browser (everything works except the search box). Or open the project in RStudio and click **Render Website**.
- **Suggest changes:** open an issue in the **Issues** tab, or open a file on github.com, click the pencil icon,
  edit, and choose **Propose changes** (this creates a pull request).
- Please don't edit the `docs/` folder: it is regenerated each time the site is rendered.

## Going public (launch)

1. On github.com: **Settings > General > Danger Zone > Change visibility > Public**.
2. **Settings > Pages**: **Deploy from a branch**, branch **main**, folder **/docs**, save.
   The site appears at <https://margins-lab.github.io/>.
3. In `_quarto.yml`, remove the `#` before the `site-url` line (and change it if you use your own domain),
   then render, commit and push.
4. Optional, any time later: add your own domain under **Settings > Pages > Custom domain**.

## Everyday updates

1. Edit or add files in RStudio.
2. **Render Website** and check the preview.
3. In GitHub Desktop: write a short summary, **Commit to main**, then **Push origin**.

## Adding outputs (publications.yml)

Every output (articles, preprints, protocols, reports, blogs/media/talks) is one entry in `publications.yml`.
Copy an existing entry and edit it:

```yaml
- title: "Title of the output"
  authors: "Surname AB, Moreno-Agostino D, Steare T"   # lab members are bolded automatically
  journal: "Journal name (or medRxiv, OSF, the outlet, the event...)"
  details: "12(3), 45–67"        # optional: volume(issue), pages or article number
  date: 2026-12-03               # publication or posting date (sets the order, newest first)
  type: article                  # article | preprint | protocol | report | media
  project: "Making the margins visible"   # optional: must match the project name exactly
  path: https://doi.org/10.xxxx/xxxxx     # link (DOI if there is one)
```

- `type` decides the section on the Outputs page.
- `project` also lists the output on that project's page. Use exactly: `Making the margins visible`,
  `Bridging Divides 2` or `CSMH Data Hub`. For more than one project, use a list:
  `project: ["Making the margins visible", "CSMH Data Hub"]`.
- When a preprint is published, change its `type` to `article` and update `journal`, `details`, `date` and `path`
  (or keep both entries if you want the preprint listed too).
- Names in bold are set in `_includes/publications.ejs` (the `labMembers` line). Add new members there,
  written exactly as in the `authors` field.
