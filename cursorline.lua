local json = vim.json
local no_color = os.getenv("NO_COLOR") ~= nil
for line in io.lines() do
  local ok, item = pcall(json.decode, line)
  if ok and item then
    local enabled = item.enabled and "on" or "off"
    print((item.filetype or "*") .. "\t" .. enabled)
    if not no_color then vim.notify("cursorline " .. enabled) end
  end
end