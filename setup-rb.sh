#!/bin/bash

set -euxo pipefail

has() {
	type "$1" > /dev/null 2>&1
}

setup_rbenv() {
	[[ -d "$HOME/.rbenv" ]] || git clone https://github.com/sstephenson/rbenv "$HOME/.rbenv"
	[[ -d "$HOME/.rbenv/plugins/ruby-build" ]] || git clone https://github.com/sstephenson/ruby-build.git "$HOME/.rbenv/plugins/ruby-build"

	export PATH="$HOME/.rbenv/bin:$PATH"
	eval "$(rbenv init -)"
}

setup_ruby() {
	has rbenv || setup_rbenv
}

setup_ruby
