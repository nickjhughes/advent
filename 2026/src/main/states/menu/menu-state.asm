INCLUDE "src/main/utils/hardware.inc"
INCLUDE "src/main/utils/macros/text-macros.inc"

SECTION "MenuState", ROM0

Day01Text::db "Day 01", 255

InitMenuState::
	call DrawMenu

	; Draw menu items
	ld de, $9822
	ld hl, Day01Text
	call DrawTextTilesLoop

	; Set up cursor object
  ld hl, STARTOF(OAM)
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

  jp UpdateMenuState

  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  ; Wait for A
  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  ; Save the passed value into the variable: mWaitKey
  ; The WaitForKeyFunction always checks against this variable
  ;ld a, PADF_A
  ;ld [mWaitKey], a

  ;call WaitForKeyFunction

  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  ;ld a, 1
  ;ld [wGameState],a
  ;jp NextGameState
