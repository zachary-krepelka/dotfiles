<!--
	FILENAME: ROADMAP.md
	AUTHOR: Zachary Krepelka
	DATE: Sunday, December 13th, 2026
	ABOUT: a roadmap for my dotfiles
	ORIGIN: https://github.com/zachary-krepelka/dotfiles.git
	UPDATED: Monday, December 21st, 2026 at 4:41 PM
-->

# A Roadmap for Zachary's Dotfiles

`ROADMAP.md` is the big brother of `TODO.md`

## Cross-platform Use

I've planted myself firmly in the GNU/Linux ecosystem and plan to daily
drive Arch Linux as my end-game distro, so currently, my dotfiles are
tailored strictly towards that end.  Be that as it may, I want to
provision my dotfiles for cross-platform and cross-distribution use as a
matter of future planning because other environments are just a fact of
life.  Moreover, I want to do this simply without compromising on the
project's simplicity and core structure.  Here's my plan to do this.

I use GNU stow to manage my dotfiles.  Advantageously, GNU Stow itself
is fairly cross-platform.  It runs natively across Unix-like systems
including Linux, macOS, and BSD.  On Windows, the issue isn't
necessarily one of configuring Unix-like software within a Unix
sub-environment like WSL; the bigger hurdle is configuring
Windows-native and cross-platform software *within the Windows host file
system*.  Among other options, this is possible with stow using
[MSYS2][1] configured to use [native Windows symlinks][2].

Our issue is a different one.  With the eventual goal of automating
configuration deployment, we need a way to *programmatically*
distinguish which stow packages belong to different environments.  An
initial thought is to sort them into different directories like `linux`,
`macos`, `windows`, and `shared`, but this does not scale.  What do we
do when a package belongs to multiple (albeit not all) environments?
And what if we need to distinguish packages according to multiple
overlapping criteria?

Here's my solution to this problem, one which scales well, serves
diverse needs, and does not sacrifice on simplicity.

1. store stow packages in a flat or semi-flat directory structure
2. associate each stow package with a set of arbitrary tags
3. implement this pipeline: `query_all_stow_packages | filter_by_tags [TAG]... | deploy_stow_packages`

By arbitrary, I mean they can be specified to serve any need.
For example:

| Category                  | Tags in Category                                     |
| ------------------------- | ---------------------------------------------------- |
| Operating System          | `os:linux`, `os:mac`, `os:windows`, `os:agnostic`    |
| Distribution              | `distro:debian`, `distro:arch`, `distro:redhat`      |
| User Interface            | `ui:cli`, `ui:tui`, `ui:gui`                         |
| Linux Compatibility Layer | `lcl:wsl`, `lcl:cygwin`, `lcl:msys2`, `lcl:git-bash` |

This allows stow packages for varying environments to be stored commonly
without imposing complex directory structures.  In practice, we will
eventually *have to* write platform-specific code, but this pushes the
problem back a level so that it only concerns the pipeline itself, not
the organization and structure of our repository.  We may need separate
implementations of the pipeline across environments.

This concerns external deployment.  Internally, stow packages should be
implemented with cross-compatibility in mind where applicable, i.e., if
they configure cross-platform software.  As an example, the text editor
Vim runs natively on [a whole slew of operating systems][3], and it's
configuration language supports [OS detection and conditional
branching][4], which may be of use if your configuration contains code
which calls platform-dependent external system binaries.  Maintaining
separate stow packages like `vim-linux` and `vim-windows` should be
avoided as much as possible.

### Example

Suppose that package-tag associations are stored in newline-delimited
JSON, like this.[^2]

```jsonl
{ "bash": [ "os:linux" ] }
{ "powershell": [ "os:windows" ] }
```

[^2]: For now, we will ignore the fact that modern PowerShell is cross
    platform.

Consider the following directory structure, where `settings/system-wide`
and `settings/user-specific` are each flat lists of stow packages.

```text
settings/
|-- system-wide/
|   `-- ...
|-- user-specific/
|   |-- ...
|   |-- bash/
|   |   `-- dot-bashrc
|   |-- ...
|   |-- powershell/
|   |   `-- Documents/
|   |       `-- WindowsPowerShell/
|   |           `-- Microsoft.PowerShell_profile.ps1
|   `-- ...
`-- package-tag-associations.jsonl
```

Here's an example implementation of the pipeline for GNU/Linux.

```bash
filters='["os:linux"]'
target="$HOME"

find settings/user-specific -mindepth 1 -maxdepth 1 -type d -printf '%f\n' |
    jq -Rr --slurpfile assocs settings/package-tag-associations.jsonl --argjson filters "$filters" '
        . as $pack
        | $assocs[]
        | select(has($pack))[] as $tags
        | if all($filters[]; IN($tags[])) then
              $pack
          else
               empty
          end' |
    xargs stow --dotfiles -v -d settings/user-specific -t "$target" -R # or -D

    # Change 'all' to 'any' for OR instead of AND filtering
    # Could be handled with a command-line flag
```

As it happens, every binary in this pipeline is available on MSYS2, so
this is easily adapted for Windows by changing only the first two lines.

```bash
filters='["os:windows"]'
target="$(cygpath -u "$USERPROFILE")" # /c/Users/<user>
```

This could obviously be handled with an `if` statement and serve as the
basis for a bootstrapper.  For general application, variables may be
passed as command-line options and arguments.

[1]: https://www.msys2.org
[2]: https://www.msys2.org/docs/symlinks/#native-windows-symlinks
[3]: https://vimhelp.org/#sys-file-list
[4]: https://joshtronic.com/2024/07/14/vim-os-detection
