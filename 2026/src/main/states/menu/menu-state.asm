INCLUDE "src/main/utils/hardware.inc"
INCLUDE "src/main/utils/macros/text-macros.inc"

SECTION "MenuState", ROM0

DayText::db "Day 01", 255

InitMenuState::
	call DrawMenu

	; Call our function that draws text onto background/window tiles
	ld de, $9822
	ld hl, DayText
	call DrawTextTilesLoop

	; Turn the LCD on
	ld a, LCDC_ON  | LCDC_BG_ON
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
