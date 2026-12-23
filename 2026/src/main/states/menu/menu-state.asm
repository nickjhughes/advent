INCLUDE "src/main/utils/hardware.inc"
INCLUDE "src/main/utils/macros/text-macros.inc"

SECTION "MenuVariables", WRAM0

wSelectedDay::db

SECTION "MenuState", ROM0

DEF CURSOR_SPRITE equ $FE00
DEF MAX_DAY equ 1

Day01Text::db "Day 01", 255
Day02Text::db "Day 02", 255

InitMenuState::
	call DrawMenu

	xor a
	ld [wSelectedDay], a

	; Draw menu items
	ld de, $9822
	ld hl, Day01Text
	call DrawTextTilesLoop
	ld de, $9842
	ld hl, Day02Text
	call DrawTextTilesLoop

	; Set up cursor object
  ld hl, CURSOR_SPRITE
  ld a, 8 + 16
  ld [hli], a
  ld a, 8 + 8
  ld [hli], a
  xor a
  ld [hli], a
  ld [hli], a

	; Turn the LCD on
	ld a, LCDC_ON  | LCDC_BG_ON | LCDC_OBJ_ON
	ld [rLCDC], a

  ret

DrawMenu::
  ; no-op for now
  ret

UpdateMenuState::
  ; Move cursor up and down, pressing A selects day

  call WaitForOneVBlank

  call UpdateKeys

CheckUp:
  ld a, [wNewKeys]
  and a, PAD_UP
  jp z, CheckDown
PressedUp:
  ld a, [wSelectedDay]
  ; if a is 0, do nothing
  sub a, 0
  jp z, UpdateMenuState
  ; otherwise, decrement it and move the sprite
SelectPrevDay:
  ld a, [wSelectedDay]
  dec a
  ld [wSelectedDay], a

  ld hl, CURSOR_SPRITE
  ld a, [hl]
  sub a, 8
  ld [hl], a

  jp UpdateMenuState

CheckDown:
  ld a, [wNewKeys]
  and a, PAD_DOWN
  jp z, CheckA
PressedDown:
  ld a, [wSelectedDay]
  ; if a is MAX_DAY, do nothing
  sub a, MAX_DAY
  jp z, UpdateMenuState
  ; otherwise, increment it and move the sprite
SelectNextDay:
  ld a, [wSelectedDay]
  inc a
  ld [wSelectedDay], a

  ld hl, CURSOR_SPRITE
  ld a, [hl]
  add a, 8
  ld [hl], a

  jp UpdateMenuState

CheckA:
  ld a, [wNewKeys]
  and a, PAD_A
  jp z, UpdateMenuState
PressedA:
  ld a, [wSelectedDay]
  inc a ; state 0 = menu, 1+ are days
  ld [wAppState], a
  jp NextAppState
