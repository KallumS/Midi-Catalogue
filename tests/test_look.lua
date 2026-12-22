--[[
  The look (mc_look.lua): the themes against Kalibre's own answers, the fades, the
  menus, and a host that does both itself. The same test in every script of the
  family.                                       lua5.4 tests/test_look.lua
]]
local HERE = (debug.getinfo(1, "S").source:match("^@(.*)[/\\]") or ".")
local FILE = HERE .. "/../reascripts/mc_look.lua"
local passed, failed = 0, 0
local function ok(good, what)
  if good then passed = passed + 1 else failed = failed + 1; print("FAIL  " .. what) end
end
local now = 100
reaper = { time_precise = function() return now end }
local M = dofile(FILE)

-- Kalibre's answers: theme, the colour drawn, the colour shown.
local KALIBRE = {
  { 1, 0x23272E, 0x2C1C36 }, { 1, 0x14171C, 0x180F1D }, { 1, 0xDDE1E7, 0xE1DEE2 },
  { 1, 0xA9AFBA, 0xB1ABB8 }, { 1, 0x3A404A, 0x433250 }, { 1, 0xFFF200, 0x9BFF59 },
  { 1, 0xD2483F, 0xCF3C32 },
  { 2, 0x23272E, 0x39181A }, { 2, 0x14171C, 0x1F0D0E }, { 2, 0xDDE1E7, 0xE3DEDE },
  { 2, 0xA9AFBA, 0xB7AAAC }, { 2, 0x3A404A, 0x532E32 }, { 2, 0xFFF200, 0xFF7E6E },
  { 2, 0xD2483F, 0xCE3A30 },
  { 3, 0x23272E, 0x111114 }, { 3, 0x14171C, 0x09090A }, { 3, 0xDDE1E7, 0xE0E0E1 },
  { 3, 0xA9AFBA, 0xAFB0B4 }, { 3, 0x3A404A, 0x1C1C20 }, { 3, 0xFFF200, 0xC9B5FF },
  { 3, 0xD2483F, 0xD2483E },
  { 4, 0x23272E, 0xE5E7EA }, { 4, 0x14171C, 0xF7F8F9 }, { 4, 0xDDE1E7, 0x1E1E20 },
  { 4, 0xA9AFBA, 0x4E555F }, { 4, 0x3A404A, 0xC7CBD0 }, { 4, 0xFFF200, 0x0067B5 },
  { 4, 0xD2483F, 0xD75E56 },
  { 5, 0x23272E, 0x18213A }, { 5, 0x14171C, 0x0C121F }, { 5, 0xDDE1E7, 0xDEDFE3 },
  { 5, 0xA9AFBA, 0xA9AEBA }, { 5, 0x3A404A, 0x2D3856 }, { 5, 0xFFF200, 0xFF8A70 },
  { 5, 0xD2483F, 0xCF3A31 },
  { 6, 0x23272E, 0x1C3623 }, { 6, 0x14171C, 0x0F1D12 }, { 6, 0xDDE1E7, 0xDEE2E0 },
  { 6, 0xA9AFBA, 0xB1BBB5 }, { 6, 0x3A404A, 0x33523E }, { 6, 0xFFF200, 0x6CFF8E },
  { 6, 0xD2483F, 0xD85F58 },
  { 7, 0x23272E, 0x37201B }, { 7, 0x14171C, 0x1D110E }, { 7, 0xDDE1E7, 0xE2DFDE },
  { 7, 0xA9AFBA, 0xB6ADAC }, { 7, 0x3A404A, 0x503833 }, { 7, 0xFFF200, 0xFFCB45 },
  { 7, 0xD2483F, 0xD1453C },
  { 8, 0x23272E, 0x1B2E37 }, { 8, 0x14171C, 0x0E191D }, { 8, 0xDDE1E7, 0xDEE1E2 },
  { 8, 0xA9AFBA, 0xAAB4B9 }, { 8, 0x3A404A, 0x324953 }, { 8, 0xFFF200, 0x8FF3FF },
  { 8, 0xD2483F, 0xD5544C },
  { 9, 0x23272E, 0x193833 }, { 9, 0x14171C, 0x0D1E1B }, { 9, 0xDDE1E7, 0xDEE3E2 },
  { 9, 0xA9AFBA, 0xB2BDBC }, { 9, 0x3A404A, 0x315550 }, { 9, 0xFFF200, 0xFFA04D },
  { 9, 0xD2483F, 0xD9665E },
  { 10, 0x23272E, 0x331F2F }, { 10, 0x14171C, 0x1B1119 }, { 10, 0xDDE1E7, 0xE2DFE1 },
  { 10, 0xA9AFBA, 0xB4ADB6 }, { 10, 0x3A404A, 0x4C374A }, { 10, 0xFFF200, 0xFFD166 },
  { 10, 0xD2483F, 0xD1443A },
}
for _, c in ipairs(KALIBRE) do
  M.set(c[1])
  local out, far = M.turn(c[2] * 256 + 0x80), 0
  for s = 8, 24, 8 do far = math.max(far, math.abs(out // 2 ^ s % 256 - (c[3] * 256) // 2 ^ s % 256)) end
  ok(far <= 2 and out % 256 == 0x80, ("%s: %06X is shown as %06X, not %08X"):format(M.NAMES[c[1] + 1], c[2], c[3], out))
end
M.set(0)
for _, c in ipairs(KALIBRE) do ok(M.turn(c[2] * 256 + 255) == c[2] * 256 + 255, "the first theme changes nothing") end
ok(M.turn(0x3D8EFF00) == 0x3D8EFF00, "nothing at all of a colour stays nothing at all")
M.golds = true
M.set(1)
local gold = M.turn(0xFFC83DFF)
ok(gold // 2 ^ 24 % 256 > gold // 2 ^ 16 % 256 and gold // 2 ^ 16 % 256 > gold // 2 ^ 8 % 256, "golds kept gold where a script asks for it")
M.golds = false

-- What's kept
M.set(4); M.fades = false
local kept = M.text()
M.set(0); M.fades = true
M.read(kept)
ok(M.theme == 4 and M.fades == false, "the theme and the fades come back")
M.read("")
ok(M.theme == 0 and M.fades == true, "nothing kept: the first theme, with fades")
M.read("theme=99;fades=1")
ok(M.theme == 10, "a theme there isn't is the last there is")
M.set(0)

-- Fades
ok(M.ease("a", 0xA9AFBAFF) == 0xA9AFBAFF, "a button first drawn is simply there")
now = now + 0.03
ok(M.ease("a", 0xFFF200FF) == 0xA9AFBAFF, "a change starts from what was shown")
now = now + 0.08
local half = M.ease("a", 0xFFF200FF)
ok(half ~= 0xA9AFBAFF and half ~= 0xFFF200FF and half % 256 == 255, "and is on its way")
now = now + 0.09
ok(M.ease("a", 0xFFF200FF) == 0xFFF200FF, "there within a fifth of a second")
now = now + 1
ok(M.ease("a", 0xA9AFBAFF) == 0xA9AFBAFF, "one not drawn for a while starts afresh")
M.fades = false
now = now + 0.03
ok(M.ease("a", 0xFFF200FF) == 0xFFF200FF, "with Fades off, at once")
M.fades = true

-- ReaImGui: every colour turned on its way, nothing else touched
local got
local raw = { PushStyleColor = function(...) got = { ... } end, DrawList_AddRectFilledMultiColor = function(...) got = { ... } end,
              Text = function(...) got = { ... } end, Col_Button = 21 }
local dressed = M.dress(raw)
M.set(4)
dressed.PushStyleColor("ctx", 21, 0x23272EFF)
ok(got[1] == "ctx" and got[2] == 21 and got[3] == M.turn(0x23272EFF) and got[3] ~= 0x23272EFF, "a pushed colour is turned")
dressed.DrawList_AddRectFilledMultiColor("dl", 1, 2, 3, 4, 0x23272EFF, 0xFFF200FF, 0, 0x14171C80)
ok(got[5] == 4 and got[6] == M.turn(0x23272EFF) and got[7] == M.turn(0xFFF200FF) and got[9] % 256 == 0x80, "all four of a blend's")
ok(dressed.Col_Button == 21 and dressed.Text == raw.Text, "the rest of ReaImGui is as it was")

-- The View menu
local items, click = {}, nil
local menu = { Separator = function() end, BeginMenu = function(_, l) items[#items + 1] = ">" .. l; return true end, EndMenu = function() end,
               MenuItem = function(_, l, _, on) items[#items + 1] = (on and "!" or "") .. l; return l == click end }
M.set(2); click = "Frostbite"
ok(M.menu(menu, "ctx") == true and M.theme == 8, "a theme is chosen from the menu")
ok(#items == 13 and items[1] == ">Theme" and items[4] == "!Crimson Night" and items[13] == "!Fades", "eleven themes and Fades, the ones in use ticked")
click = "Fades"
ok(M.menu(menu, "ctx") == true and M.fades == false, "Fades is turned off")
items, click = {}, nil
ok(M.menu(menu, "ctx", true) == false and #items == 12, "no Fades for a script with its own choice of movement")
M.fades = true
M.set(0)
ok(M.items():find("^||>Theme|!Midnight Yellow|") and M.items():find("|<Plum Gold|!Fades$"), "the same as text, for a gfx menu")
ok(M.took(7, 5) and M.theme == 2 and M.took(16, 5) and M.fades == false and not M.took(17, 5) and not M.took(4, 5), "and what was chosen")
M.fades = true

-- gfx windows: what was shown is laid over what is, and goes
local did = {}
gfx = { mouse_cap = 0, mouse_x = 10, mouse_y = 10, w = 100, h = 80, x = 3, y = 4, a = 0.5, r = 1, g = 1, b = 1, dest = -1, mode = 0, ext_retina = 1,
        setimgdim = function() end, blit = function(from) did[#did + 1] = { from = from, to = gfx.dest, a = gfx.a } end }
local function frame() did = {}; M.gfxBegin(); M.gfxEnd(); local over = {}
  for _, b in ipairs(did) do if b.to == -1 then over[#over + 1] = b.a end end
  return over end
ok(#frame() == 0, "nothing fades when nothing's clicked")
gfx.mouse_cap = 1
local first = frame()
ok(#first == 1 and first[1] == 1, "a press: what was shown, whole")
now = now + 0.08
local mid = frame()
ok(#mid == 1 and mid[1] > 0 and mid[1] < 1, "half gone")
now = now + 0.1
ok(#frame() == 0, "gone within a fifth of a second")
ok(gfx.x == 3 and gfx.y == 4 and gfx.a == 0.5 and gfx.dest == -1 and gfx.mode == 0, "the pen is where it was")
gfx.mouse_x = 40
frame(); gfx.mouse_cap = 0
ok(#frame() == 0, "a drag is never faded")
gfx.mouse_cap, gfx.w = 1, 120
ok(#frame() == 0, "nor a window just sized")
frame(); gfx.mouse_cap = 0; M.fades = false
ok(#frame() == 0, "nor anything with Fades off")
M.fades = true
frame(); gfx.blit = nil; gfx.mouse_cap = 1
ok(pcall(frame), "and a gfx without pictures is no trouble")

-- A host that does both itself
KT_HOST = true
local H = dofile(FILE)
H.set(4)
ok(H.turn(0x23272EFF) == 0x23272EFF and H.turn3(0.5, 0.5, 0.5) == 0.5 and H.dress(raw) == raw, "a host's own themes: nothing turned here")
items = {}
ok(H.menu(menu, "ctx") == false and #items == 0 and H.items() == "" and not H.took(1, 1), "and no choice of them")
now = now + 0.03; H.ease("b", 1); now = now + 0.03
ok(H.ease("b", 0xFFF200FF) == 0xFFF200FF, "nor fades")
KT_HOST = nil

print(failed == 0 and ("ok  (%d checks)"):format(passed) or ("%d of %d checks failed"):format(failed, passed + failed))
os.exit(failed == 0)
