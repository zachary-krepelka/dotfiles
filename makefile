# FILENAME: makefile
# AUTHOR: Zachary Krepelka
# DATE: Saturday, May 11th, 2024
# ABOUT: a makefile for my dotfiles
# ORIGIN: https://github.com/zachary-krepelka/dotfiles.git
# UPDATED: Thursday, December 17th, 2026 at 8:02 PM

.PHONY: help
help: ## display this help message
	@printf 'Usage:\n  make [target]...\n\nTargets:\n'
	@sed -n '/ [#]# /{ s///; s/^/  /; p; }' $(MAKEFILE_LIST) | column -ts:
	@printf '\nExample:\n  sudo make {usr,sys}_cfg  # deploy everything\n'

# The above rule's recipe, particularly it's second line, is my rendition of the
# solution presented in the following Stack Overflow post.  I took some creative
# liberty to alter the original implementation, e.g., by circumventing
# self-matching with character-class escaping rather than by using a negated
# regex address.

# https://stackoverflow.com/questions/8889035/how-to-document-a-makefile

# For a fuller, more principled implementation that handles make rules with
# prerequisites, see my script makefile-documenter.awk at the url given below.
# It's currently floating around in an unrelated repo where I originally wrote
# it, but I may eventually move it into a shared utility repo.

# https://github.com/zachary-krepelka/tmux-bad-apple/blob/main/scripts/utils/makefile-documenter.awk

.PHONY: tree
tree: ## display documentation on each file and folder
	@eval "$$(dircolors -b)" && LS_COLORS+=:fi=33 LC_COLLATE=C \
		tree -CF --dirsfirst --infofile=docs/project.info | less -RS

# EXPLANATION OF SHELL COMMAND            (since this one is especially obscure)
#
# .                              +----------------------------------------------
# |-- CMD                        | SETUP STANDARD COLORS FOR LS AND TREE
# |   |                          |----------------------------------------------
# |   |-- BUILTIN           eval | evaluate
# |   `-- ARG                 "" | shell code
# |       `-- SUB            $() |   substituted from a code-generating command
# |           |-- BIN  dircolors |     to export LS_COLORS environment variable
# |           `-- OPT        -b  |     for Bourne-derivative shells
# |                              |----------------------------------------------
# |-- CMD                   (&&) | OUTPUT AN ASCII ART TREE LISTING
# |   |                          |----------------------------------------------
# |   |-- ENV  LS_COLORS+=:fi=33 | use standard colors except files are yellow
# |   |-- ENV       LC_COLLATE=C | use byte-order sorting (e.g., ABC before abc)
# |   |-- BIN               tree | with the Unix tree command
# |   |-- OPT                 -C | prevent color suppression when piped
# |   |-- OPT                 -F | emphasize file-folder distinction
# |   |-- OPT        --dirsfirst | list directories before files
# |   `-- OPT     --infofile=... | print documentation under each file & folder
# |                              |----------------------------------------------
# `-- CMD                    (|) | PAGE THE OUTPUT OF THE PREVIOUS COMMAND
#     |                          |----------------------------------------------
#     |-- BIN               less | using less
#     |-- OPT                 -R | interpret color codes (from tree -C)
#     `-- OPT                 -S | don't wrap lines (in small terminal windows)
#                                +----------------------------------------------
#
# NOTES AND RATIONALES
#
#  - The combination of LC_COLLATE=C and --dirsfirst makes tree list files and
#    directories in approximately the same order as the GitHub web interface
#    which is desired for consistency.
#
#  - Files are displayed in yellow to make them stand out from the --infofile
#    documentation which is displayed in white.  Yellow was chosen because it is
#    the only ANSI color which does not conflict with common color designations.
#
#      CODE  COLOR    DESIGNATION
#      31    red      compressed archives
#      32    green    executables
#      33    yellow   devices, sockets, fifos  (uncommon in everyday listings)
#      34    blue     directories
#      35    magenta  images and videos
#      36    cyan     symbolic links
#
# FURTHER READING
#
#  https://askubuntu.com/a/466203

.PHONY: usr_cfg
usr_cfg: ## deploy all user-scoped configuration
	@find settings/user-specific \
		-mindepth 1 -maxdepth 1 -type d -printf '%f\n' | \
			xargs stow --dotfiles -v -d settings/user-specific -t ~ -R

.PHONY: sys_cfg
sys_cfg: ## deploy all system-scoped configuration
	@find settings/system-wide \
		-mindepth 1 -maxdepth 1 -type d -printf '%f\n' | \
			xargs stow --dotfiles -v -d settings/system-wide -t / -R
