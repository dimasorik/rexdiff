# Contributing

Thanks for helping with rexreview. Every change, including the maintainer's, goes
through a pull request: `master` accepts no direct pushes.

## Pull requests

1. Open an issue first for a feature or a large change, so we agree on it before you
   write it. A small fix can go straight to a pull request.
2. Fork the repository and branch from `master`.
3. Follow [.doc/dev.md](.doc/dev.md): run the checks it lists, and follow its rules.
4. Add or update tests for what you change. A bug fix comes with a test that fails
   without it.
5. Name the pull request like a commit: `fix(tui): keep the view on failed reloads`.
   It is squashed, and its title becomes the commit message.
6. CI must pass before the merge.

## Reports

- Bugs and features: open an issue with its template.
- Security problems: see [SECURITY.md](SECURITY.md). Do not open a public issue.

## Releases

`gh release create vX.Y.Z` runs the tests, builds the binaries and opens a pull
request that updates `Casks/rexreview.rb`. Merge it, and `brew upgrade` finds the new
version.

## Upstream

rexreview is a fork of [rexdiff](https://github.com/rednafi/rexdiff). A fix that
also applies to rexdiff is welcome there too.
