-- Print the four OSG diagrams as compact decision and route tables.
-- Read node labels from the Markdown so both editions use the same wording.
local function quote(s)
  assert(s, "Missing OSG diagram label")
  return '"' .. s:gsub('\\', '\\\\'):gsub('"', '\\"') .. '"'
end

function CodeBlock(el)
  if FORMAT ~= "typst" or not el.classes:includes("mermaid") then return end
  local src = el.text
  local function node(key)
    local label = src:match("%f[%w]" .. key .. "%[(.-)%]") or
                  src:match("%f[%w]" .. key .. "{(.-)}") or
                  src:match("%f[%w]" .. key .. "%(%[(.-)%]%)")
    assert(label, "Unknown diagram node: " .. key)
    return (label:gsub("</?i>", ""))
  end
  local rows = {}
  local function row(a, b)
    rows[#rows+1] = 'text(weight: 600, ' .. quote(a) .. '), ' .. quote(b) .. ','
  end
  local function step(key)
    local n, title = node(key):match("^(%d+)%. (.+)$")
    row(n, title)
  end
  local title, column
  if src:find("CycleEnd", 1, true) then
    title, column = "Turn cycle", "22%"
    for _, key in ipairs({"Announce","Submit","Adjudicate","Publish","Deliberate"}) do step(key) end
    row(node("CycleEnd"), "No → 1     /     Yes → " .. node("End"))
  elseif src:find("KeepHigh", 1, true) then
    title, column = node("Start") .. "  /  " .. node("Assess"), "23%"
    row("Strong", node("KeepHigh"))
    row("Weak", node("KeepLow"))
    for verdict, key in src:gmatch("Resolve%s*%-%->|([^|]+)|(%w+)") do row(verdict, node(key)) end
    row("All results", node("CheckRAT") .. ". " .. node("ApplyFriction"))
  elseif src:find("Step1", 1, true) then
    title, column = "Scenario design", "34%"
    for i = 1, 7 do
      local a, b = node("Step" .. i):match("^(.-)<br>(.+)$")
      row(a, b)
    end
  elseif src:find("classDef contested", 1, true) then
    title, column = "Corentine Peninsula  /  Connections", "33%"
    for key in src:gmatch("(%w+)%[[^\n]+%]:::") do
      local a, b = node(key):match("^(.-)<br>(.+)$")
      row(a, b)
    end
    for a, route, b in src:gmatch("(%w+)%s+%-%->|([^|]+)|%s*(%w+)") do
      row(a .. " → " .. b, route)
    end
    local targets = {}
    for to in src:gmatch("Meranto%s+%-%.%->|[^|]+|%s*(%w+)") do targets[#targets+1] = to end
    assert(#targets == 4, "Review Meranto connections for print")
    row("Meranto", "Financial agents → " .. table.concat(targets, ", "))
  else
    error("Provide a print layout for this Mermaid diagram")
  end
  return pandoc.RawBlock("typst", '#block(breakable: false, width: 100%)[#table(columns: (' ..
    column .. ', 1fr), table.header(table.cell(colspan: 2, ' .. quote(title) ..
    ')),\n' .. table.concat(rows, '\n') .. '\n)]')
end
