<!--
	FILENAME: README.md
	AUTHOR: Zachary Krepelka
	DATE: Friday, May 10th, 2024 at 4:54 PM
	ABOUT: a readme file for my dotfile repository
	ORIGIN: https://github.com/zachary-krepelka/dotfiles.git
	UPDATED: Thursday, December 17th, 2026 at 7:56 PM
-->

# Zachary's Dotfiles

![Lain Working on a Computer in Her Bedroom](./assets/lain.png "Courtesy of Imgur")

## Contents

- [Prelude](#prelude) because aesthetics
- [Introduction](#introduction) to dotfiles generally
- [Overview](#overview) of my dotfiles specifically
- [Usage](#usage) for myself
- [Reuse](#reuse) for others
- [History](#history) if you care

## Prelude

My bedroom has begun to resemble Lain Iwakura's with snaking wires out
the wazoo and glowing monitors galore.  The desks, shelves, and dressers
are lined with a collection of aftermarket computers [scrounged][1] from
connections, from garage sales, and from the expired scraps of my
university's IT department.  I have lovingly [named][2] each of these
computers in the same anthropomorphic [fashion][3] as a [car][4]
fanatic.  They are networked together in runs of [Ether][5]/[net][6]
cables which meet in droves at the backs of salvaged routers revitalized
with alternative firmware.  I even have a few enterprise-grade
networking switches, courtesy of a friend.  This evolving
space&mdash;now more of a homelab than a bedroom&mdash;has become the
meeting ground for routine [LAN parties][7] with family members on the
weekend.  All of this, simply because [*I love computers*][8].  To me,
they are a source of boundless fascination; no matter how deep you
drill, there are ever-deepening layers of abstraction.  A [lifetime][9]
is not enough to scratch the surface.

<!-- Heaven forbid I use an em-dash — they'll suspect me a witch!

     In Vim it's easy — just i_CTRL-K {-} {M}

     In html it's easier — just &mdash;

     I am a wizard, not a witch.

     Go hunt elsewhere. -->

My dotfiles are the very *heart and soul* of this network and the
*embodiment of myself* within it, one unifying software uptaking the
vessels of assorted hardware.  I call this place my home, and that's not
just wordplay.  Just as one would tenderly decorate the rooms within a
house, dotfiles give shape and form to the Unix programming environment.
They are an expression of the GNU/Linux user's tenure, for a
well-ornamented house is one which has long been lived in.  Our
environments should nurture and grow with us, so let's not leave our
homes as they came.  Remember, a hollow house is hardly a `$HOME`.

## Introduction

Here is a definition for the unacquainted (and an appeal to the CS
major's inner linguist):

#### Noun

[**dotfile**][10] (*plural* dotfiles)

1. (computing, Unix) A file or directory whose name begins with a dot
   (period or full stop), typically hidden from view and sometimes used
   to store configuration settings.
   - Example: The `ls` command ignores **dotfiles** by default.
2. (hacker culture) By extension, the practice of customizing a computer
   system with machine-readable configuration files, typically curated
   in a source code repository, tracked with a version control system,
   and uploaded to a software forge to showcase tailored workflows,
   aesthetic setups, and developer identity.
   - Example: Zachary does **dotfiles**.
   - Example: Let me know about any *mythical **dotfile** pulls* on the
     [discussion page][11].

#### Verb

**dotfile** (dotfiles, dotfiling, dotfiled)

1. (computing, Unix, slang) By extension of the verb form of the word
   *file*, to hide a directory or file from view by prefixing its name
   with a dot.
   - Example: I **dotfiled** the logs cluttering my home directory.
2. (hacker culture) To customize a computer system with machine-readable
   configuration files, or to commit code to a dotfile repository; to
   [rice][12]
   - Example: I'm going to **dotfile** this pipeline as a function in my
     bashrc since it turned out to be so useful.

These definitions were adapted from or inspired by entries in
Wiktionary, the Wikimedia's free dictionary project.  The second sense
of the noun is my rendition of the first which came from them.

## Overview

My dotfile repository hosts a variety of things.

- plain text configuration files and directories, of course
- documentation such as tutorials, notes, and lists
- custom utility scripts

These are organized into folders named `settings`, `docs`, and `scripts`
respectively.  To learn more about the directory structure, the reader
can issue the command `make tree` in the root of the cloned repository.
To learn more about the software I use and hence configure, see my
[software preferences document](./wiki/references/stack/software.md).

## Usage

I assume this isn't your first rodeo.  The ensuing discussion is framed
in the context that you have already been around the block and have seen
how other people do their dotfiles.  I explain the **why**, not just the
**how**.

### All at Once

As of yet, there is no magical, all-in-one `bootstrap` command,
`./install` script, or `curl | sh` wizardry.  The closest thing I have
to that is a `makefile` for running common tasks.  The user still has to
install packages and solve problems as the need arises while deploying
these dotfiles, typically to a newly installed system.  Modularity is a
core principle, and the makefile is just a thin orchestration layer.  To
get started, clone this repo into `~/.dotfiles`, change into that
directory, and type `make` to print a help message.  Continue reading to
understand what the message means.

### One at a Time

I use GNU Stow to manage my dotfiles.  Configuration files and
directories are **packaged** into units per program so they can be
administered on a discretionary, case-by-case basis.  For example, I
have independent packages for my shell `bash`, my editor `vim`, and my
multiplexer `tmux`.  Every package has a corresponding documentation
file under `docs/runbooks` which chronicles the life cycle of that
program above and beyond merely stowing it's package.  The burden is on
the user to follow the runbooks because

- a monolithic, all-encompassing installation script is unwieldy to
  maintain and fragile in different environments
  - it places the locus of control with the computer, not the user
    - you will forget how it works or what it does
    - others won't know without reading the source
- software requirements change
  - re-installation is an opportunity to cycle and reassess
  - stir up the dust or become dust
- the goal was never to solve software configuration once and for all
  - solutions to problems introduce new problems ad infinitum
  - automation from stem to stern removes the human element
  - the documentation *is* the automation
    - runbooks are human bootstrapping scripts

There are two types of configuration packages: system-wide and
user-specific.  From the Arch Wiki:

> It is important to remember that there are two different kinds of
> configurations on a GNU/Linux system.  System-wide configuration
> affects all users.  Since system-wide settings are generally located
> in the `/etc` directory, root privileges are required in order to
> alter them.  For example, to apply a Bash setting that affects all
> users, `/etc/bash.bashrc` should be modified.
>
> User-specific configuration affects only a single user.  Dotfiles are
> used for user-specific configuration.  For example, the file
> `~/.bashrc` is the user-specific configuration file.  The idea is that
> each user can define their own settings, such as aliases, functions
> and other interactive features like the prompt, without affecting
> other users' preferences.  ([source][13])

User-specific configuration packages are stored in the subdirectory
`settings/user-specific` and may be deployed selectively with the
following command issued from the root of this repository once cloned.

```bash
stow --dotfiles --dir settings/user-specific --target ~ [package]...
```

System-wide packages are stored in `settings/system-wide` and may be
deployed with

```bash
sudo stow --dotfiles --dir settings/system-wide --target / [package]...
```

To deploy all user-scoped configuration:

```bash
make usr_cfg
```

To deploy all system-scoped configuration:

```bash
sudo make sys_cfg
```

## Reuse

You probably won't want to use these yourself in their entirety.

> You can learn a lot by looking at how other people set up their
> dotfiles.  Because dotfiles can be highly personalized, [they are not]
> necessarily meant to be used "as-is" by others; still, they serve as a
> useful reference.  ([source][14])

If you skim any ideas or take any code snippets, I just ask that you
credit me where you can, for example, by linking this repo in a comment
as shown below or at large by dropping my GitHub handle in your dotfile
readme under a thanks section.  You may even go as far as to [permalink
the code snippet][15].

```vimscript
" courtesy of github.com/zachary-krepelka/dotfiles
function this_was_copy_and_pasted_verbatimly()
  " my non-trivial code here
endfunction
```

The phrase *inspired by* also comes to mind.

## History

My dotfiles are my own work written from scratch bit-by-bit over the
course of several years.  I began maintaining a private, offline dotfile
repo as early as 2022 during my freshmen year of college.  Five years
later going into 2027, I am ready to make my dotfiles public.  I will do
this not by changing the private repo's visibility but rather by
re-implementing my dotfiles from the ground up in a brand new, public
repo.  My rationale is that my private repo and its history contain

- confidential information
- old code which needs re-evaluated
- non-conventional, monolithic commits

I will be porting small units of functionality over from my private repo
in atomic, conventional commits as I rebuild my system on stronger
foundations while migrating to Arch Linux as a daily driver.

### Use of AI and the Work of Others

**TL;DR:** *No AI.*  The cringey walls of text in this readme are
unfortunately my own.  I never got the memo that creative writing is out
for the summer.  In general and in all seriousness, no code,
configuration, or documentation in this repository was generated by or
provided to an LLM.  I take pride in my work and in knowing that it's
the product of my own mind, so I would never push *anything* that is not
wholly my own to a personal GitHub repository.

```text
0rwx.com
^
```

In instances where non-trivial pieces of code are partially inspired by
or taken directly from the work of another human being, I will
explicitly note this in a source code comment and provide a URL to the
resource referenced (in a similar vein as shown [here](#reuse)).
In the absence of such a comment, non-trivial pieces of code should be
presumed as my own independent work.

[1]: https://en.wiktionary.org/wiki/one_man%27s_trash_is_another_man%27s_treasure
[2]: https://wiki.c2.com/?NamesGivenToComputers
[3]: https://tvtropes.org/pmwiki/pmwiki.php/Main/NamedPossession
[4]: https://tvtropes.org/pmwiki/pmwiki.php/Main/LadyVessel
[5]: https://en.wiktionary.org/wiki/ether#Noun
[6]: https://en.wiktionary.org/wiki/net#Noun
[7]: https://en.wikipedia.org/wiki/LAN_party
[8]: https://en.wikipedia.org/wiki/I_Love_My_Computer
[9]: https://www.norvig.com/21-days.html
[10]: https://en.wiktionary.org/wiki/dotfile
[11]: https://github.com/zachary-krepelka/dotfiles/discussions/categories/mythical-dotfile-pulls
[12]: https://en.wiktionary.org/wiki/rice#Verb
[13]: https://wiki.archlinux.org/title/Help:Reading#System-wide_versus_user-specific_configuration
[14]: https://dotfiles.github.io/inspiration
[15]: https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-a-permanent-link-to-a-code-snippet
