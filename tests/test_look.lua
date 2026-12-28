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
  { 1, 0x23272E, 0x2B163C }, { 1, 0x14171C, 0x170B20 }, { 1, 0xDDE1E7, 0xE1DEE3 },
  { 1, 0xA9AFBA, 0xB1A9BA }, { 1, 0x3A404A, 0x422B57 }, { 1, 0xFFF200, 0x9BFF59 },
  { 1, 0xD2483F, 0xC6382F },
  { 2, 0x23272E, 0x3F1317 }, { 2, 0x14171C, 0x210A0C }, { 2, 0xDDE1E7, 0xE4DDDE },
  { 2, 0xA9AFBA, 0xB9A8AB }, { 2, 0x3A404A, 0x59282D }, { 2, 0xFFF200, 0xFF7E6E },
  { 2, 0xD2483F, 0xC8382F },
  { 3, 0x23272E, 0x0F0D14 }, { 3, 0x14171C, 0x08060A }, { 3, 0xDDE1E7, 0xE0DFE2 },
  { 3, 0xA9AFBA, 0xAFADB6 }, { 3, 0x3A404A, 0x17161E }, { 3, 0xFFF200, 0xC9B5FF },
  { 3, 0xD2483F, 0xD03E35 },
  { 4, 0x23272E, 0xE8DCF2 }, { 4, 0x14171C, 0xF8F4FB }, { 4, 0xDDE1E7, 0x1F1A23 },
  { 4, 0xA9AFBA, 0x57446B }, { 4, 0x3A404A, 0xC9B9DD }, { 4, 0xFFF200, 0xC6006A },
  { 4, 0xD2483F, 0xD34D45 },
  { 5, 0x23272E, 0x12204C }, { 5, 0x14171C, 0x091129 }, { 5, 0xDDE1E7, 0xDDDFE4 },
  { 5, 0xA9AFBA, 0xA5ACBD }, { 5, 0x3A404A, 0x28396C }, { 5, 0xFFF200, 0xFF8A70 },
  { 5, 0xD2483F, 0xC7382F },
  { 6, 0x23272E, 0x163C1E }, { 6, 0x14171C, 0x0B2010 }, { 6, 0xDDE1E7, 0xDEE3DF },
  { 6, 0xA9AFBA, 0xB4C0B8 }, { 6, 0x3A404A, 0x2E593A }, { 6, 0xFFF200, 0x6CFF8E },
  { 6, 0xD2483F, 0xD9665F },
  { 7, 0x23272E, 0x3F2412 }, { 7, 0x14171C, 0x22130A }, { 7, 0xDDE1E7, 0xE4E0DD },
  { 7, 0xA9AFBA, 0xBAAFAA }, { 7, 0x3A404A, 0x5A3D2A }, { 7, 0xFFF200, 0xFFCB45 },
  { 7, 0xD2483F, 0xD45249 },
  { 8, 0x23272E, 0x0C333A }, { 8, 0x14171C, 0x061B1F }, { 8, 0xDDE1E7, 0xDCE3E4 },
  { 8, 0xA9AFBA, 0xA6BABE }, { 8, 0x3A404A, 0x1F4C55 }, { 8, 0xFFF200, 0x8FF3FF },
  { 8, 0xD2483F, 0xDB6B63 },
  { 9, 0x23272E, 0x124033 }, { 9, 0x14171C, 0x09221B }, { 9, 0xDDE1E7, 0xDDE4E2 },
  { 9, 0xA9AFBA, 0xB6C5C3 }, { 9, 0x3A404A, 0x2A5E52 }, { 9, 0xFFF200, 0xFFA04D },
  { 9, 0xD2483F, 0xDC6F68 },
  { 10, 0x23272E, 0x451936 }, { 10, 0x14171C, 0x240D1D }, { 10, 0xDDE1E7, 0xE3DEE1 },
  { 10, 0xA9AFBA, 0xB7A9B4 }, { 10, 0x3A404A, 0x623254 }, { 10, 0xFFF200, 0xFFD166 },
  { 10, 0xD2483F, 0xCF3A31 },
  { 11, 0x23272E, 0xC7BEA0 }, { 11, 0x14171C, 0xD2CBB3 }, { 11, 0xDDE1E7, 0x0D0C0A },
  { 11, 0xA9AFBA, 0x393429 }, { 11, 0x3A404A, 0xA0946A }, { 11, 0xFFF200, 0x615600 },
  { 11, 0xD2483F, 0xAD3129 },
  { 12, 0x23272E, 0x332F2C }, { 12, 0x14171C, 0x1F1D1B }, { 12, 0xDDE1E7, 0xE9E8E7 },
  { 12, 0xA9AFBA, 0xBEBAB9 }, { 12, 0x3A404A, 0x4D4946 }, { 12, 0xFFF200, 0xFF7A00 },
  { 12, 0xD2483F, 0xDE7973 },
  { 13, 0x23272E, 0x3D426B }, { 13, 0x14171C, 0x2A2E4A }, { 13, 0xDDE1E7, 0xF8F8F8 },
  { 13, 0xA9AFBA, 0xCECFDB }, { 13, 0x3A404A, 0x5C639A }, { 13, 0xFFF200, 0x77A0FF },
  { 13, 0xD2483F, 0xE0837C },
  { 14, 0x23272E, 0x344B43 }, { 14, 0x14171C, 0x273932 }, { 14, 0xDDE1E7, 0xFDFDFD },
  { 14, 0xA9AFBA, 0xCAD5D1 }, { 14, 0x3A404A, 0x52736A }, { 14, 0xFFF200, 0xB4F5A7 },
  { 14, 0xD2483F, 0xE0837D },
  { 15, 0x23272E, 0x0B192D }, { 15, 0x14171C, 0x07101D }, { 15, 0xDDE1E7, 0xDBE2EC },
  { 15, 0xA9AFBA, 0x99B2D7 }, { 15, 0x3A404A, 0x183154 }, { 15, 0xFFF200, 0x3CB8FF },
  { 15, 0xD2483F, 0xDA6961 },
  { 16, 0x23272E, 0xF3DBCD }, { 16, 0x14171C, 0xFAF0EA }, { 16, 0xDDE1E7, 0x231913 },
  { 16, 0xA9AFBA, 0x6B4027 }, { 16, 0x3A404A, 0xE0B39A }, { 16, 0xFFF200, 0xAB4600 },
  { 16, 0xD2483F, 0xD45048 },
  { 17, 0x23272E, 0xA8C1A4 }, { 17, 0x14171C, 0xB7CCB4 }, { 17, 0xDDE1E7, 0x090B09 },
  { 17, 0xA9AFBA, 0x263126 }, { 17, 0x3A404A, 0x70966F }, { 17, 0xFFF200, 0x2D5D00 },
  { 17, 0xD2483F, 0x9F2D25 },
  { 18, 0x23272E, 0x22425C }, { 18, 0x14171C, 0x193245 }, { 18, 0xDDE1E7, 0xEDEEEF },
  { 18, 0xA9AFBA, 0xBECCD7 }, { 18, 0x3A404A, 0x39658B }, { 18, 0xFFF200, 0x3FDCC8 },
  { 18, 0xD2483F, 0xE0837D },
  { 19, 0x23272E, 0xECE9D8 }, { 19, 0x14171C, 0xF8F7EF }, { 19, 0xDDE1E7, 0x14161C },
  { 19, 0xA9AFBA, 0x394B6E }, { 19, 0x3A404A, 0xB7B5A3 }, { 19, 0xFFF200, 0x337216 },
  { 19, 0xD2483F, 0xD5534A },
  { 20, 0x23272E, 0xC4D8EB }, { 20, 0x14171C, 0xEFF4F9 }, { 20, 0xDDE1E7, 0x10151A },
  { 20, 0xA9AFBA, 0x2B4560 }, { 20, 0x3A404A, 0x87ACD1 }, { 20, 0xFFF200, 0x0864C0 },
  { 20, 0xD2483F, 0xD03E34 },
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
ok(M.theme == 20, "a theme there isn't is the last there is")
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
ok(#items == 23 and items[1] == ">Theme" and items[4] == "!Crimson Night" and items[23] == "!Fades", "twenty-one themes and Fades, the ones in use ticked")
click = "Fades"
ok(M.menu(menu, "ctx") == true and M.fades == false, "Fades is turned off")
items, click = {}, nil
ok(M.menu(menu, "ctx", true) == false and #items == 22, "no Fades for a script with its own choice of movement")
M.fades = true
M.set(0)
ok(M.items():find("^||>Theme|!Midnight Yellow|") and M.items():find("|<Silver Lagoon|!Fades$"), "the same as text, for a gfx menu")
ok(M.took(7, 5) and M.theme == 2 and M.took(26, 5) and M.fades == false and not M.took(27, 5) and not M.took(4, 5), "and what was chosen")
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
