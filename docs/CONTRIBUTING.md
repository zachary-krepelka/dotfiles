<!--
	FILENAME: CONTRIBUTING.md
	AUTHOR: Zachary Krepelka
	DATE: Friday, December 11th, 2026
	ABOUT: contributing guidelines for my dotfile repo
	ORIGIN: https://github.com/zachary-krepelka/dotfiles.git
	UPDATED: Saturday, December 19th, 2026 at 4:15 PM
-->

# Contributing to Zachary's Dotfiles

I'm writing this more or less for myself right now to establish
conventions early on in the project's development.  My goal is to build
this repo on strong foundations from the beginning.
## Contents

- [Commit Message Guidelines](#commit-message-guidelines)
  - [Commit Message Header](#commit-message-header)
    - [Definition of a Breaking Change](#definition-of-a-breaking-change)
  - [Commit Message Body](#commit-message-body)
    - [Why Bodies Are Mandatory](#why-bodies-are-mandatory)
  - [Commit Message Footer](#commit-message-footer)
  - [Commit Message Types](#commit-message-types)
  - [Commit Message Scopes](#commit-message-scopes)
    - [`readme`](#scope-readme)
    - [`repo`](#scope-repo)
    - [`wiki`](#scope-wiki)
    - [`prefs`](#scope-prefs)
    - [`edc`](#scope-edc)
    - [`pkgs`](#scope-pkgs)
    - [`prg-`](#scope-prg-)
    - [`kit-`](#scope-kit-)
    - [`rig`](#scope-rig)
    - [`tree`](#scope-tree)
- [Coding Standards](#coding-standards)
- [Development Practices](#development-practices)

## Commit Message Guidelines

I follow the [conventional commit][1] specification which enforces a
strict set of rules.

> [!NOTE]
> Readers already familiar with conventional commits can skip to the
> section on [commit message scopes](#commit-message-scopes) which are
> unique to this project.  Also see my rationale on [why bodies are
> mandatory](#why-bodies-are-mandatory) and my [definition of a breaking
> change](#definition-of-a-breaking-change).

Each commit message consists of a header, body, and footer.

```text
<header>
              <--- blank line
<body>
              <--- blank line
[footer(s)]
```

The ensuing sections discuss the syntax of each part.

### Commit Message Header

The header is a single line with the following syntax. It must not
exceed 50 characters.

```text
<type>[(<scope>)][!]: <description>
  |        |      |       |
  |        |      |       |
  |        |      |       +---> Summary in present tense. Not capitalized. No period at the end.
  |        |      |
  |        |      +---> If the commit introduces a breaking change.
  |        |
  |        +---> Commit Scope: readme|repo|wiki|prefs|edc|pkgs|prg-*|kit-*|rig|tree
  |
  +---> Commit Type: docs|feat|fix|refactor|chore|style

KEY
  <>  required
  []  optional
  *   freeform
  |   one of a list
```

Examples:

 - `docs(readme): draft initial document`
 - `docs(repo): add contributing guidelines`

#### Definition of a Breaking Change

In the context of a dotfile repo, I define a breaking change as one
which requires intervention on other machines above and beyond just
pulling from a remote, e.g., modification to the structure of a GNU stow
package which requires restowing.  However, this would not include
deploying newly added stow packages.  A breaking change may also include
changes to keybinds which require me to retrain my muscle memory.

### Commit Message Body

The body is an explanation of the change along with relevant commentary.
It consists of paragraphs wrapped at 72 characters.  It may also include
ascii-art diagrams and the occasional markdown syntax.  Links to
referenced resources are encouraged, e.g., Stack Overflow posts or
GitHub repositories.  Really, whatever goes.  There is no need for
professional etiquette like brevity or formality.  State the obvious if
you feel like it.  Use slang words if they come naturally to your mind.
This is a personal repo after all.  But prioritize the *why* over the
*how*.

#### Why Bodies Are Mandatory

I want my dotfile repo's `git log` to read like a developer's diary.

> Most likely, as a developer, you will keep using and improving your
> dotfiles for your entire career.  Your dotfiles will most likely be
> the longest project you ever work on.  For this reason, it is
> worthwhile to organize your dotfiles project in a disciplined manner
> for maintainability and extensibility.  ([source][2])

For most personal projects, a body on every commit is overkill, but in
this repo, I require that every commit must have one.  I want a
version-control history that helps me understand decisions I made years
ago.

### Commit Message Footer

I haven't really found a reason to use these, but they exist, and I may
use them occasionally.  See the conventional commit spec for more
details.

### Commit Message Types

Refer to the conventional commit spec.  I excluded a few types from the
list in the above diagram since I don't really see myself using them.
These are `perf`, `test`, `build`, and `ci`.  I may use a `revert` when
it meaningfully shows trial and error, but I prefer to rewrite the
history to keep it clean.  A `git push --force-with-lease` is low stakes
on a personal repo with one contributor.  Ideally, all amendments to
commits are handled before pushing to remote, but this is not often the
case; I may make changes to a markdown file only after after seeing how
it renders on GitHub.

### Commit Message Scopes

I use these commit scopes, which are tailored to this project's structure.

| TYPE | SCOPE   | CHANGES                                  | SUBJECT                 |
| ---- | ------  | -------------------------------------    | ----------------------- |
| docs | readme  | `docs/README.md`                         | landing page            |
| docs | repo    | `docs/*.md`                              | [readme-adjacent][3]    |
| docs | wiki    | `docs/wiki/*`                            | [digital garden][4]     |
| docs | prefs   | `docs/wiki/references/stack/software.md` | software preferences    |
| docs | edc     | `docs/wiki/references/stack/hardware.md` | everyday carry          |
| docs | pkgs    | `docs/wiki/references/package-lists/*`   | package junkyard        |
| *    | prg-X   | `settings/*/X/`, `docs/runbooks/X.md`    | specific programs       |
| *    | kit-X   | `scripts/kit/*/X.sh`                     | utility scripts         |
| *    | rig     | `scripts/rig/*/X.sh`, `makefile`         | infrastructure          |
| *    | tree    | `*`, `docs/project.info`                 | project structure       |

We will discuss each scope individually, but first, a few general
remarks are in order.  As a prerequisite, reading the output of `make
tree` is required to understand the ensuing discussion.

**Narrow Scopes.**  As a general rule of thumb, scopes are allocated to
single files only when those files are high-traffic.

- The readme file will change every time the usage changes.
- The software preference and hardware catalog documents will change as
  I do over the prospective years to come.  My taste in software will
  evolve, and my possessions will change hands.

**Wide Scopes.**  My dotfile repository functions as a personal
monorepo; rather than maintaining personal configuration files and
utility scripts in separate repositories, I version control them both
here under `settings` and `scripts` respectively.  To complicate
matters, there are a multitude of programs to configure and scripts to
write, each with their own history.  To keep the repo-wide history
clean, we *namespace* sub-histories.

- commits concerning a particular program `X` are namespaced to the
  scope `prg-X`
  - a `feat|fix|refactor(prg-X)` changes code residing under
    `settings/*/X/`
  - a `docs(prg-X)` changes documentation residing under
    `docs/runbooks/X.md`
- commits concering a particular utility script `X.sh` are namespaced to
  the scope `kit-X`
  - a `feat|fix|refactor(kit-X)` changes code residing in
    `scripts/kit/*/X.sh`
  - a `docs(kit-X)` also changes the file `scripts/kit/*/X.sh`
    - note: documentation [resides within the script itself][5]

#### scope `readme`

A commit with the prefix `docs(readme)` is a change to the readme file.
The header's description should reference the section under which the
change occurs if applicable.

#### scope `repo`

A commit with the prefix `docs(repo)` is a change to a
[readme-adjacent][3] file or a [GitHub special][6] file.  These are
markdown files stored immediately under `docs`.

#### scope `wiki`

We distinguish between two kinds of documentation.

1. First-class documentation strictly concerns my dotfile repository and
   its mechanics, like the above `repo` scope.
2. Second-class documentation concerns any computing topic.

A commit with the prefix `docs(wiki)` is a change to any documentation
file concerning topics accessory to my dotfiles, i.e., second-class
documentation.  These are stored under `docs/wiki`.  The wiki is
organized according to the Diátaxis framework. The commit scope may be
suffixed with one of `1`, `2`, `3`, or `4` to incidate which quadrant of
the Diátaxis quantrant chart a commit pertains to.

1. `docs(wiki1)` changes a file in `docs/wiki/guides/`
2. `docs(wiki2)` changes a file in `docs/wiki/tutorials/`
3. `docs(wiki3)` changes a file in `docs/wiki/explanations/`
4. `docs(wiki4)` changes a file in `docs/wiki/references/`

This scope is superseded by the scopes `prefs`, `edc`, and `pkgs` which
may be viewed as sub scopes of `wiki4`.

#### scope `prefs`

A commit with the prefix `docs(prefs)` is a change to my software
preferences document.  Some things I may do include

- reorder software categories
- add/remove [category] category
- change [preference-in-category]
- rationalize [preference-in-category]
  - adds commentary justifying a software preference

#### scope `edc`

A commit with the prefix `docs(edc)` is a change to my hardware catalog
document.  The `edc` scope is a reference to the comp sci [e]very[d]ay
[c]arry trend online à la {youtube,github}.com/jvscholz.  It could also
mean [e]lectronic [d]evi[c]e.

#### scope `pkgs`

A `docs(pkgs)` commit adds or removes package identifiers to or from
files in `docs/wiki/references/package-lists/`.  This is a place for
comprehensive, top-level package identifier archiving to compliment my
non-comprehensive, one-per-category software preference document.  A
commit header description might read

- `add [package-identifier] to [package-manager]` with a commit body
  explaining how I discovered that package or
- `remove [package-identifier] from [package-manager]` with a commit
  body explaining why I no longer care about that package

I might also do something like `docs(pkgs): 2026-12 dump` for
accumulated additions across multiple package-list files on a
per-monthly basis.

#### scope `prg-*`

Commits to GNU stow packages, which configure *programs*, are namespaced
with the `prg-` prefix[^1].  For example, a `feat|fix|refactor(prg-vim)`
commit changes configuration in `settings/user-specific/vim/`, and a
`docs(prg-vim)` commit changes `docs/runbooks/vim.md`. In general, these
commits correspond to specific programs.  A GNU stow package need not
exist to document a program under `docs/runbooks`.  These commits should
constitute the majority of the repo's history.

[^1]: Unfortunately, this can lead to some long commit message prefixes,
    e.g., `refactor(prg-alacritty):`.

#### scope `kit-*`

Commits to custom utility scripts are namespaced with the `kit-` prefix.
For example,  a `feat(kit-dosomething)` commit adds a feature to a
utility script named `dosomething`.

#### scope `rig`

A commit scoped to `rig` has to do with the top-level makefile whose job
is to run common tasks.  When this repository inevitably moves away from
a makefile, the `rig` scope will denote any infrastructural script
pertaining to installation, deployment, bootstrapping, etc.

#### scope `tree`

The `tree` scope is reserved for major project restructuring.  A commit
with this scope alters the directory structure, e.g., by renaming or
moving a file or a directory.

The directory structure is documented in the file `docs/project.info`,
so changes to the directory structure will entail a change to this file.
While a `docs(tree)` could indicate restructuring of the documentation
directory, it may also only edit `project.info` to plan out prospective
or document retrospective changes to the directory structure.  Edits to
`project.info` documenting newly added files do not belong to this
scope.

## Coding Standards

- eight-space indents
- eighty columns or less
- tabs for indentation, spaces for alignment

## Development Practices

I try to embrace readme-driven development.  A `git shortlog` will show
that the first half-dozen or so initial commits to this repository
pertained to documentation. I spent almost a month planning out the core
project structure before making a single code commit.  Even the very
first feature pertained to documentation, i.e., `make tree`.

[1]: https://www.conventionalcommits.org
[2]: https://anishathalye.com/managing-your-dotfiles
[3]: https://en.wikipedia.org/wiki/README#Related
[4]: https://en.wiktionary.org/wiki/digital_garden
[5]: https://charlotte-ngs.github.io/2015/01/BashScriptPOD.html
[6]: https://github.com/joelparkerhenderson/github-special-files-and-paths
