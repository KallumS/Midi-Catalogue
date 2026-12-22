--[[
     mc_look.lua - the look: themes and fades. The same file in every script of the family.

     Themes are Kalibre's. The window is drawn in the first one's colours, and
     turn() gives the chosen theme's for each: a grey the theme's grey of the
     same step, the yellow the theme's accent, any other colour its own hue at
     the theme's brightness. In the first theme it does nothing.

     Fades: a button's change of colour takes a sixth of a second (ease()), and
     a gfx window's click fades what it changed (gfxBegin, gfxEnd).

     KT_HOST is a global set by a host that does both itself (Kalibre).
--]]

local M = { theme = 0, fades = true, golds = false }
M.HOST = rawget(_G, "KT_HOST") and true or false
M.NAMES = { "Midnight Yellow", "Violet Lime", "Crimson Night", "Obsidian", "Porcelain", "Cobalt Flare",
            "Emerald Glow", "Ember Gold", "Frostbite", "Copper Tide", "Plum Gold" }

-- The house greys' brightness, black to white, and each theme's grey at each,
-- its accent first.
local STEPS = { 0.000000, 0.006897, 0.012197, 0.015733, 0.020056, 0.050607,
                0.175588, 0.280544, 0.464918, 0.749921, 0.902940, 1.000000 }
local THEMES = {
  { accent = 0x9BFF5A, -- Violet Lime
    0x000000, 0x150D19, 0x201427, 0x25172D, 0x2C1C36, 0x463153,
    0x7C658B, 0x9786A2, 0xBBB6BF, 0xE1DEE2, 0xF4F3F4, 0xFFFFFF },
  { accent = 0xFF7E6E, -- Crimson Night
    0x000000, 0x1B0B0C, 0x291213, 0x301516, 0x39181A, 0x582D30,
    0x906063, 0xA58385, 0xC0B5B5, 0xE3DEDE, 0xF4F3F3, 0xFFFFFF },
  { accent = 0xC9B6FF, -- Obsidian
    0x000000, 0x080809, 0x0D0C0E, 0x0F0E11, 0x111114, 0x1D1C20,
    0x75737D, 0x929097, 0xB9B9BB, 0xE0E0E1, 0xF3F3F4, 0xFFFFFF },
  { accent = 0x7CC6FF, light = true, -- Porcelain
    0xFFFFFF, 0xFBFBFC, 0xF0F1F2, 0xEAEBEE, 0xE6E7EA, 0xC8CBD0,
    0x7E8590, 0x7A7E85, 0x434B56, 0x1E1E20, 0x0C0C0C, 0x000000 },
  { accent = 0xFF8A70, -- Cobalt Flare
    0x000000, 0x0B101B, 0x11182A, 0x141C31, 0x18213A, 0x2C3859,
    0x5F6D91, 0x828CA6, 0xB4B8C0, 0xDEDFE3, 0xF3F3F4, 0xFFFFFF },
  { accent = 0x6CFF8E, -- Emerald Glow
    0x000000, 0x0D1910, 0x142719, 0x172D1E, 0x1C3623, 0x31533B,
    0x658B6F, 0x86A28E, 0xBDC3BE, 0xDEE2E0, 0xF3F4F3, 0xFFFFFF },
  { accent = 0xFFCB45, -- Ember Gold
    0x000000, 0x1A0F0D, 0x271713, 0x2E1B17, 0x37201B, 0x543730,
    0x8C6B63, 0xA28B85, 0xBFB7B5, 0xE2DFDE, 0xF4F3F3, 0xFFFFFF },
  { accent = 0x8FF3FF, -- Frostbite
    0x000000, 0x0D161A, 0x132127, 0x17272E, 0x1B2E37, 0x304A54,
    0x63808C, 0x859AA2, 0xB5BCBF, 0xDEE1E2, 0xF3F4F4, 0xFFFFFF },
  { accent = 0xFFA04D, -- Copper Tide
    0x000000, 0x0C1A18, 0x122824, 0x15302B, 0x193833, 0x2E564F,
    0x618F86, 0x84A49E, 0xBEC5C4, 0xDEE3E2, 0xF3F4F4, 0xFFFFFF },
  { accent = 0xFFD166, -- Plum Gold
    0x000000, 0x180F16, 0x241622, 0x2B1A28, 0x331F2F, 0x4F364B,
    0x866982, 0x9E8A9B, 0xBDB7BC, 0xE2DFE1, 0xF4F3F4, 0xFFFFFF },
}

local floor, max, min, abs = math.floor, math.max, math.min, math.abs
local function limit(v) return max(0, min(1, v)) end
local function parts(c) return floor(c / 65536) % 256 / 255, floor(c / 256) % 256 / 255, c % 256 / 255 end
local function lin(v) return v <= 0.04045 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
local function lum(r, g, b) return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b) end

-- A colour's hue (0 to 6) and strength.
local function hue(r, g, b)
  local mx, mn = max(r, g, b), min(r, g, b)
  if mx == mn then return 0, 0 end
  local d = mx - mn
  local h = mx == r and (g - b) / d + (g < b and 6 or 0) or mx == g and (b - r) / d + 2 or (r - g) / d + 4
  return h, d / max(0.000001, 1 - abs(mx + mn - 1))
end

-- Red, green and blue (0 to 1) in the chosen theme.
function M.turn3(r, g, b)
  local t = not M.HOST and THEMES[M.theme]
  if not t then return r, g, b end
  r, g, b = limit(r), limit(g), limit(b)
  local y, i = lum(r, g, b), 1
  while i < 11 and y >= STEPS[i + 1] do i = i + 1 end
  local k = min(1, (y - STEPS[i]) / (STEPS[i + 1] - STEPS[i]))
  local lr, lg, lb = parts(t[i])
  local hr, hg, hb = parts(t[i + 1])
  local gr, gg, gb = lr + (hr - lr) * k, lg + (hg - lg) * k, lb + (hb - lb) * k
  local chroma = max(r, g, b) - min(r, g, b)
  if chroma <= 0.05 then return gr, gg, gb end

  local want = lum(lr, lg, lb) * (1 - k) + lum(hr, hg, hb) * k
  local h, s = hue(r, g, b)
  local d = abs(h - 0.949020)
  if d > 3 then d = 6 - d end
  if d < (M.golds and 0.06 or 0.48) and s >= 0.3 then   -- the family's yellows and oranges: the accent
    local ar, ag, ab = parts(t.accent)
    local ah, as = hue(ar, ag, ab)
    h, s = ah, s * as
    want = t.light and max(want, 0.13) or min(want, lum(ar, ag, ab))
  elseif M.golds and t.light and d < 0.36 and s >= 0.3 then
    want = 0.13 + want * 0.5   -- a gold kept gold: as dark as it was bright, it was nearly black
  end
  local cr, cg, cb = limit(abs(h - 3) - 1) - 0.5, limit(2 - abs(h - 2)) - 0.5, limit(2 - abs(h - 4)) - 0.5
  local lo, hi, m, c = 0, 1, 0, 0
  for _ = 1, 14 do
    m = (lo + hi) * 0.5
    c = (1 - abs(2 * m - 1)) * s
    if lum(limit(m + c * cr), limit(m + c * cg), limit(m + c * cb)) < want then lo = m else hi = m end
  end
  k = min(1, (chroma - 0.05) / 0.1)   -- a grey with a little colour is partly both
  return limit(gr + (m + c * cr - gr) * k), limit(gg + (m + c * cg - gg) * k), limit(gb + (m + c * cb - gb) * k)
end

-- The same for ReaImGui's 0xRRGGBBAA. A window draws the same few colours over
-- and over, so each is worked out once.
local made, count, madeFor = {}, 0, 0
function M.turn(col)
  if M.HOST or M.theme == 0 or type(col) ~= "number" then return col end
  if madeFor ~= M.theme or count > 4096 then made, count, madeFor = {}, 0, M.theme end
  local out = made[col]
  if not out then
    local a = col % 256
    local r, g, b = M.turn3(parts(floor(col / 256)))
    out = floor(r * 255 + 0.5) * 16777216 + floor(g * 255 + 0.5) * 65536 + floor(b * 255 + 0.5) * 256 + a
    made[col], count = out, count + 1
  end
  return out
end

function M.set(n) M.theme = max(0, min(#THEMES, floor(tonumber(n) or 0))) end

-- What is kept between runs, as one line of text.
function M.text() return ("theme=%d;fades=%d"):format(M.theme, M.fades and 1 or 0) end
function M.read(line)
  line = tostring(line or "")
  M.set(line:match("theme=(%d+)"))
  M.fades = line:match("fades=(%d)") ~= "0"
end

------------------------------------------------------------------------------
-- ReaImGui windows
------------------------------------------------------------------------------

-- Where each drawing call takes its colours: the first, and how many.
local COLOURS = {
  PushStyleColor = { 3, 1 }, TextColored = { 2, 1 },
  DrawList_AddLine = { 6, 1 }, DrawList_AddRect = { 6, 1 }, DrawList_AddRectFilled = { 6, 1 },
  DrawList_AddRectFilledMultiColor = { 6, 4 }, DrawList_AddQuad = { 10, 1 }, DrawList_AddQuadFilled = { 10, 1 },
  DrawList_AddTriangle = { 8, 1 }, DrawList_AddTriangleFilled = { 8, 1 }, DrawList_AddCircle = { 5, 1 },
  DrawList_AddCircleFilled = { 5, 1 }, DrawList_AddPolyline = { 3, 1 }, DrawList_AddConvexPolyFilled = { 3, 1 },
  DrawList_AddConcavePolyFilled = { 3, 1 }, DrawList_AddText = { 4, 1 }, DrawList_AddTextEx = { 6, 1 },
  DrawList_PathStroke = { 2, 1 }, DrawList_PathFillConvex = { 2, 1 }, DrawList_PathFillConcave = { 2, 1 },
}

-- ReaImGui with every colour turned on its way to the window.
function M.dress(raw)
  if M.HOST then return raw end
  local dressed = {}
  for name, at in pairs(COLOURS) do
    local first, last = at[1], at[1] + at[2] - 1
    dressed[name] = function(...)
      if M.theme == 0 then return raw[name](...) end
      local n, v = select("#", ...), { ... }
      for i = first, last do v[i] = M.turn(v[i]) end
      return raw[name](table.unpack(v, 1, n))
    end
  end
  return setmetatable(dressed, { __index = raw })
end

-- The View menu's Theme and, unless the script has a choice of its own, Fades.
-- True when one was clicked. Nothing in a host that has its own.
function M.menu(ImGui, ctx, own)
  if M.HOST then return false end
  local hit = false
  ImGui.Separator(ctx)
  if ImGui.BeginMenu(ctx, "Theme") then
    for i, name in ipairs(M.NAMES) do
      if ImGui.MenuItem(ctx, name, nil, M.theme == i - 1) then M.set(i - 1); hit = true end
    end
    ImGui.EndMenu(ctx)
  end
  if not own and ImGui.MenuItem(ctx, "Fades", nil, M.fades) then M.fades = not M.fades; hit = true end
  return hit
end

local FADE = 0.16
local function clock() return reaper.time_precise() end
local function soft(k) return k * k * (3 - 2 * k) end

-- `col`, or on its way there from what `key` last had. A key not drawn for a
-- quarter of a second starts afresh: something new is simply there.
local eased, tidied = {}, 0
function M.ease(key, col)
  if M.HOST or not M.fades then return col end
  local now = clock()
  local e = eased[key]
  if not e or now - e.seen > 0.25 then
    e = { from = col, to = col, at = now - FADE, shown = col }
    eased[key] = e
  end
  e.seen = now
  if e.to ~= col then e.from, e.to, e.at = e.shown, col, now end
  local k = soft(limit((now - e.at) / FADE))
  if k >= 1 then e.shown = col
  else
    k = floor(k * 16 + 0.5) / 16   -- in steps, so few colours are made
    local out, place = 0, 1
    local x, y = e.from, e.to
    for _ = 1, 4 do
      local p, q = x % 256, y % 256
      out, place = out + floor(p + (q - p) * k + 0.5) * place, place * 256
      x, y = floor(x / 256), floor(y / 256)
    end
    e.shown = out
  end
  if now - tidied > 5 then
    tidied = now
    for name, one in pairs(eased) do if now - one.seen > 1 then eased[name] = nil end end
  end
  return e.shown
end

-- A button's colours, pushed (three to pop): its own when it's on, else the
-- family's greys. On and off fade; a press shows at once.
function M.button(ImGui, ctx, label, rest, over, held)
  rest, over, held = rest or 0xA9AFBAFF, over or 0xC0C6CFFF, held or 0x8F96A2FF
  if M.fades and not M.HOST then
    -- by its place on screen too: two rows may have a button of one name
    local x, y = ImGui.GetCursorScreenPos(ctx)
    local key = ("%s %d %d"):format(label, floor(x), floor(y))
    rest, over = M.ease(key, rest), M.ease(key .. " over", over)
  end
  ImGui.PushStyleColor(ctx, ImGui.Col_Button, rest)
  ImGui.PushStyleColor(ctx, ImGui.Col_ButtonHovered, over)
  ImGui.PushStyleColor(ctx, ImGui.Col_ButtonActive, held)
end

------------------------------------------------------------------------------
-- gfx windows
------------------------------------------------------------------------------

local WAS, SHOWN = 126, 127   -- images
local f = { down = 0 }

local function can() return not M.HOST and M.fades and gfx.blit and gfx.setimgdim and true or false end
local function copy(from, to)
  local x, y, a, d, m = gfx.x, gfx.y, gfx.a, gfx.dest, gfx.mode
  gfx.setimgdim(to, gfx.w, gfx.h)
  gfx.dest, gfx.x, gfx.y, gfx.a = to, 0, 0, 1
  gfx.mode = 6   -- every pixel as it is
  gfx.blit(from, 1, 0)
  gfx.x, gfx.y, gfx.a, gfx.dest, gfx.mode = x, y, a, d, m
end

-- First in a frame: a press or a release heard.
function M.gfxBegin()
  local down = gfx.mouse_cap % 4
  if down ~= f.down then
    if down ~= 0 then f.x, f.y, f.drag = gfx.mouse_x, gfx.mouse_y, false end
    if not f.drag and f.kept and f.w == gfx.w and f.h == gfx.h and can() then
      copy(SHOWN, WAS)
      f.going, f.new = true, true
    end
    f.down = down
  end
  if down ~= 0 and not f.drag and abs(gfx.mouse_x - f.x) + abs(gfx.mouse_y - f.y) >= 4 * max(1, gfx.ext_retina or 1) then
    f.drag, f.going = true, false
  end
end

-- Last in a frame: what was shown, going; then what is shown, kept while the
-- pointer is over the window.
function M.gfxEnd()
  if f.w ~= gfx.w or f.h ~= gfx.h then f.going = false end
  if f.going then
    if f.new then f.new, f.at = false, clock() end   -- from now: a menu may have been open since
    local k = 1 - (clock() - f.at) / FADE
    if k <= 0 then f.going = false
    else
      local x, y, a, m = gfx.x, gfx.y, gfx.a, gfx.mode
      gfx.a, gfx.x, gfx.y, gfx.mode = soft(k), 0, 0, 6
      gfx.blit(WAS, 1, 0)
      gfx.x, gfx.y, gfx.a, gfx.mode = x, y, a, m
    end
  end
  f.w, f.h = gfx.w, gfx.h
  f.kept = can() and (f.down ~= 0 or (gfx.mouse_x >= 0 and gfx.mouse_y >= 0 and gfx.mouse_x < gfx.w and gfx.mouse_y < gfx.h))
  if f.kept then copy(-1, SHOWN) end
end

-- The choice as items at the end of a gfx menu, and what was chosen, given the
-- number of the first.
function M.items()
  if M.HOST then return "" end
  local out = { "||>Theme" }
  for i, name in ipairs(M.NAMES) do
    out[#out + 1] = "|" .. (M.theme == i - 1 and "!" or "") .. (i == #M.NAMES and "<" or "") .. name
  end
  return table.concat(out) .. (M.fades and "|!Fades" or "|Fades")
end
function M.took(pick, first)
  if M.HOST or pick < first or pick > first + #M.NAMES then return false end
  if pick == first + #M.NAMES then M.fades = not M.fades else M.set(pick - first) end
  return true
end

return M
