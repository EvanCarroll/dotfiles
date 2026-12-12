# Claude Code's temp files (session scratchpads, background task output) for anything started under
# ~/code/chattyness go to ~/code/chattyness/tmp/claude-<uid>/ instead of /tmp/claude-<uid>/ (a small tmpfs that
# fills up). Claude Code appends claude-<uid>/ itself. Elsewhere the variable is unset again, but only if this
# hook set it. Read when `claude` starts: a running session keeps the directory it started with.
_claude_tmpdir_root="$HOME/code/chattyness"
_claude_tmpdir_chpwd() {
	if [[ "$PWD" == "$_claude_tmpdir_root" || "$PWD" == "$_claude_tmpdir_root"/* ]]; then
		export CLAUDE_CODE_TMPDIR="$_claude_tmpdir_root/tmp"
	elif [[ "$CLAUDE_CODE_TMPDIR" == "$_claude_tmpdir_root/tmp" ]]; then
		unset CLAUDE_CODE_TMPDIR
	fi
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _claude_tmpdir_chpwd
_claude_tmpdir_chpwd
