# Code-a-Girl — redesign foundation

This branch is a development version of the portfolio. It uses Jekyll, a static site generator compatible with GitHub Pages. The public site remains on main until the redesign is approved for release.

## Add a project

1. Copy `templates/project.md` to `_projects/your-project-name.md`. Use a lowercase, hyphen-separated filename; it becomes the page URL, so keep it stable.
2. Fill in the fields at the top and write the project body below the second `---`. Choose one category: Coding, Engineering, or Material.
3. If you have photos, upload them to `images/projects/your-project-name/` and set the matching `image` and `image_alt` fields. Optional gallery entries work the same way. The existing photographs retain their current paths.
4. Preview and commit. No manual changes to the project listings, homepage, category pages, or styling are needed.

A project is automatically included on the all-projects page and its category page. Setting `featured: true` also includes it on the homepage and Featured page. Project cards are sorted alphabetically. If a photo is not provided, the card uses a text-first design rather than a fake project photo, and the article is text-only.

### What the files do

- `_config.yml`: tells Jekyll to generate a page for each file in the projects collection.
- `_projects/`: your project content (one Markdown file per project).
- `_layouts/`: shared page structure, including the project detail and collection archive.
- `_includes/`: reusable components, especially the project card and navigation.
- `_data/project_categories.yml`: current categories and their paths. Adding a new project in an existing category never requires editing this file.
- `assets/css/foundation.css`: shared design tokens, typography, layouts, project cards and responsive styles.
- `templates/project.md`: a blank example, excluded from the generated website.

Markdown headings in the project body start at `##`, because the layout generates the page's H1 automatically. For photos use descriptive alternative text, and only publish images and details you have permission to share. This repository is public, including development-branch source, so keep private drafts and personal information off GitHub.

## Visual identity

The design combines a warm parchment (`#f7f2e7`) background, deep forest green (`#192e26` and `#243d32`), antique brass (`#a17b3e`), and a restrained plum (`#76556b`). Georgia gives the headings a literary/editorial feel; the body uses accessible system fonts without external font downloads. The CSS custom properties at the top of `assets/css/foundation.css` control the shared palette and fonts.

The homepage is an editorial two-column hero with a dark forest panel, followed by automatically generated selected project cards and an introduction. On small screens the layout stacks. The original project photographs remain genuine; `assets/images/workshop.webp` is a generated decorative illustration of an imagined workshop, not a photograph of Violet's workspace or work. Its caption makes that distinction clear.

## Preview and test

Install Ruby 3.1, Bundler, and the GitHub Pages gem's prerequisites. Check out the development branch and run:

```sh
bundle install
bundle exec jekyll serve --baseurl ""
```

Open http://localhost:4000 in your browser. The Gemfile uses the GitHub Pages gem to match its supported Jekyll environment. For a build-only check:

```sh
bundle exec jekyll build
bundle exec ruby scripts/check-build.rb
```

The check reads the project Markdown metadata and validates that every project has its generated page and links from the collection and correct category, that featured links are present where expected, and that image assets exist. To exercise the add-project workflow, copy the template into the collection, fill out an example, set featured to true, rebuild, and run the check; remove the example before committing.

Existing project page URLs and /home/ redirect to their new canonical pages. The original CSS and images remain in the repository; the new layouts use a separate stylesheet. Do not alter the Pages deployment source or CNAME while development is in progress.
