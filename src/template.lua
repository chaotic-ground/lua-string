local M = {}

-- Replace this module with the one thing your library does.
function M.greet(name)
  if type(name) ~= "string" or name == "" then
    error("name must be a non-empty string", 2)
  end
  return "Hello, " .. name .. "!"
end

return M
