<!--
	FILENAME: ARCHITECTURE.md
	AUTHOR: Zachary Krepelka
	DATE: Thursday, December 17th, 2026
	ABOUT: a description of how I do my dotfiles
	ORIGIN: https://github.com/zachary-krepelka/dotfiles.git
	UPDATED: Saturday, December 19th, 2026 at 11:22 PM
-->

# The Architecture of Zachary's Dotfiles

My dotfile repository is a [monorepo][1] storing three distinct sets of
deliverables.

1. `docs/` to read
2. `scripts/` to execute
3. `settings/` to symlink

But that's a slight simplification because there is some overlap between
these sets.  I show this in the following Venn diagram.  Note that each
region of the diagram corresponds to a folder in the directory
structure.

```mermaid
venn-beta
    set docs["docs/"]
      text "docs/wiki/"
    set scripts["scripts/"]
      text "scripts/kit/"
    set settings["settings/"]
    union docs,settings
      text "docs/runbooks/"
    union scripts,settings
      text "scripts/rig/"
```

When I say *deliverables*, I am actually referring to the outer regions
with no overlap.  With this in mind, here is the revised list of
distinct deliverables.  These constitute the three independent projects
comprising this monorepo.

1. `docs/wiki/` is a [digital garden][2] containing notes on a wide
   array of computing topics
2. `scripts/kit/` is a toolkit comprised of various utility scripts
3. `settings/` is a topically organized collection of configuration
   files

The overlapping regions are the *glue* between the *deliverables*.

- `docs/runbooks/` are documentation files for `settings/`
  - these document how to apply the settings and what they do
  - think *human bootstrapping scripts*
- `scripts/rig/` are setup scripts for `settings/`
  - these *automate* what the runbooks *instruct*
  - think installers, symlinkers, and bootstrappers

Notice there's no overlap between `docs/` and `scripts/`.  This is
because I *embed* documentation into the source code of my scripts using
a process described [here][3] and [here][4] so scripts can "carry their
documentation with them."  This makes it possible to `curl` or `wget` a
script from it's raw content URL and still have it's documentation
available, all without cloning the whole repo.

[1]: https://en.wikipedia.org/wiki/Monorepo
[2]: https://en.wiktionary.org/wiki/digital_garden
[3]: https://charlotte-ngs.github.io/2015/01/BashScriptPOD.html
[4]: http://bahut.alma.ch/2007/08/embedding-documentation-in-shell-script_16.html
