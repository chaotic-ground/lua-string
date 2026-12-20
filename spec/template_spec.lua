local template = require("template")

describe("template.greet", function()
  it("greets by name", function()
    assert.are.equal("Hello, Lua!", template.greet("Lua"))
  end)

  it("rejects an empty name", function()
    assert.has_error(function()
      template.greet("")
    end)
  end)
end)
