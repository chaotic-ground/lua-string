local M = {}

local function check(name, value, expected, position, optional)
  if optional and value == nil then
    return
  end
  if type(value) ~= expected then
    error(
      ("bad argument #%d to '%s' (%s expected, got %s)"):format(
        position,
        name,
        expected,
        type(value)
      ),
      3
    )
  end
end

local function check_count(name, value, position)
  if value ~= nil and (type(value) ~= "number" or value < 0 or value ~= math.floor(value)) then
    error(("bad argument #%d to '%s' (non-negative integer expected)"):format(position, name), 3)
  end
end

--- Split `s` on every `sep` and return the parts as a list, empty ones included.
-- `sep` is plain text unless `opts.pattern` is true. `opts.max` caps the number of splits.
function M.split(s, sep, opts)
  check("split", s, "string", 1)
  check("split", sep, "string", 2)
  check("split", opts, "table", 3, true)
  opts = opts or {}
  if sep == "" then
    error("bad argument #2 to 'split' (separator must not be empty)", 2)
  end
  local max = opts.max
  check_count("split", max, 3)
  local plain = not opts.pattern

  local parts = {}
  local start = 1
  while max == nil or #parts < max do
    local first, last = s:find(sep, start, plain)
    if not first then
      break
    end
    if last < first then
      error("bad argument #2 to 'split' (pattern matches the empty string)", 2)
    end
    parts[#parts + 1] = s:sub(start, first - 1)
    start = last + 1
  end
  parts[#parts + 1] = s:sub(start)
  return parts
end

--- Remove whitespace from both ends of `s`.
function M.trim(s)
  check("trim", s, "string", 1)
  return s:match("^%s*(.*%S)") or ""
end

--- Remove whitespace from the start of `s`.
function M.ltrim(s)
  check("ltrim", s, "string", 1)
  return (s:gsub("^%s+", ""))
end

--- Remove whitespace from the end of `s`.
function M.rtrim(s)
  check("rtrim", s, "string", 1)
  return s:match("^(.*%S)") or ""
end

--- Return whether `s` begins with `prefix`.
function M.starts_with(s, prefix)
  check("starts_with", s, "string", 1)
  check("starts_with", prefix, "string", 2)
  return s:sub(1, #prefix) == prefix
end

--- Return whether `s` ends with `suffix`.
function M.ends_with(s, suffix)
  check("ends_with", s, "string", 1)
  check("ends_with", suffix, "string", 2)
  return suffix == "" or s:sub(-#suffix) == suffix
end

--- Replace plain-text `old` with `new`, at most `n` times when given.
-- Return the new string and the number of replacements.
function M.replace(s, old, new, n)
  check("replace", s, "string", 1)
  check("replace", old, "string", 2)
  check("replace", new, "string", 3)
  check_count("replace", n, 4)
  if old == "" then
    error("bad argument #2 to 'replace' (string to replace must not be empty)", 2)
  end

  local out = {}
  local count = 0
  local start = 1
  while n == nil or count < n do
    local first, last = s:find(old, start, true)
    if not first then
      break
    end
    out[#out + 1] = s:sub(start, first - 1)
    out[#out + 1] = new
    count = count + 1
    start = last + 1
  end
  out[#out + 1] = s:sub(start)
  return table.concat(out), count
end

local escapes = { ["\0"] = "%z" }

--- Escape the magic characters of `s` so that it matches itself as a Lua pattern.
function M.escape_pattern(s)
  check("escape_pattern", s, "string", 1)
  return (
    s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?%z]", function(c)
      return escapes[c] or "%" .. c
    end)
  )
end

return M
