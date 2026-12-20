# lua-string

Small string helpers that Lua's standard library lacks: `split`, `trim`,
`starts_with`, plain-text `replace` and more. Separators and search strings are
plain text, so `.` or `%` need no escaping, and empty fields are kept.

Runs as is on Lua 5.1, 5.2, 5.3, 5.4 and LuaJIT. Use at your own risk.

## Example

```lua
local strings = require("strings")

strings.split("a,,b", ",")             --> { "a", "", "b" }
strings.split("1.2.3", ".", { max = 1 }) --> { "1", "2.3" }
strings.trim("  hello \n")             --> "hello"
strings.starts_with("init.lua", "init") --> true
strings.replace("a.b.c", ".", "/")     --> "a/b/c", 2
```

## API

Every function raises an error, pointing at the caller, when an argument has
the wrong type.

### `strings.split(s, sep[, opts])`

Splits `s` on every `sep` and returns the parts as a list. Empty parts are
kept, so `split("", ",")` is `{ "" }`. `sep` must not be empty.

- `opts.max`: split at most this many times; the rest stays in the last part.
- `opts.pattern`: when `true`, `sep` is a Lua pattern. A pattern that matches
  the empty string raises an error.

### `strings.trim(s)`, `strings.ltrim(s)`, `strings.rtrim(s)`

Remove whitespace (`%s`) from both ends, the start or the end of `s`.

### `strings.starts_with(s, prefix)`, `strings.ends_with(s, suffix)`

Return whether `s` begins with `prefix` or ends with `suffix`. An empty
`prefix` or `suffix` always matches.

### `strings.replace(s, old, new[, n])`

Replaces plain-text `old` with `new`, at most `n` times when `n` is given, and
returns the new string and the number of replacements. `old` must not be empty.

### `strings.escape_pattern(s)`

Escapes the magic characters `^$()%.[]*+-?` (and `\0`) so that the result, used
as a Lua pattern, matches `s` itself.

## Development

The project uses [Lux](https://lux.lumen-labs.org/).

```sh
lx test                      # run the tests on the default Lua
lx --lua-version 5.1 test    # or on a given version: 5.1, 5.2, 5.3, 5.4, jit
```

Code is formatted with [StyLua](https://github.com/JohnnyMorganz/StyLua) and linted with
[selene](https://github.com/Kampfkarren/selene) against the Lua 5.1 standard library. Run
`lefthook install` once after cloning to have both run on commit and the tests run on push.
Tool versions are pinned in `.tool-versions`, which updatecli keeps current.

## Releases

Merging to `main` with [Conventional Commits](https://www.conventionalcommits.org/)
titles lets release-please open a release pull request that bumps the version
in `lux.toml`.
