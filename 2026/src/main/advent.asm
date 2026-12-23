INCLUDE "src/main/utils/hardware.inc"
INCLUDE "src/main/utils/background.inc"
INCLUDE "src/main/utils/interrupts.inc"
INCLUDE "src/main/utils/vblank.inc"
INCLUDE "src/main/utils/sprites.inc"
INCLUDE "src/main/utils/text.inc"

SECTION "AppVariables", WRAM0

wCurKeys::db
wNewKeys::db
wAppState::db

SECTION "Header", ROM0[$100]

	jp EntryPoint
	ds $150 - @, 0 ; Make room for the header

EntryPoint:
	; Shut down audio circuitry
	xor a
	ld [rNR52], a

	; Default app state
	ld [wAppState], a ; a is already 0

	call WaitForOneVBlank

	; Turn the LCD off
	xor a
	ld [rLCDC], a

	; Load text font into VRAM
	call LoadTextFontIntoVRAM

	; Load cursor sprite into VRAM
	call CopyCursorSpriteTileDataIntoVram

	; Turn the LCD on
	ld a, LCDC_ON | LCDC_BG_ON | LCDC_OBJ_ON
	ld [rLCDC], a

	; During the first (blank) frame, initialize display registers
	ld a, %11100100
	ld [rBGP], a
	ld [rOBP0], a

NextAppState::
	; Do not turn the LCD off outside of VBlank
  call WaitForOneVBlank

	call ClearBackground

	; Turn the LCD off
	xor a
	ld [rLCDC], a

	ld [rSCX], a
	ld [rSCY], a
	ld [rWX], a
	ld [rWY], a

	call DisableInterrupts

	call ClearAllSprites

 	; Initiate the next state
 	ld a, [wAppState]
  cp 2
  call z, InitDay02
  ld a, [wAppState]
  cp 1
  call z, InitDay01
  ld a, [wAppState]
 	and a ; 0 = Menu
  call z, InitMenuState

	; Update the next state
	ld a, [wAppState]
	cp 2
	jp z, UpdateDay02
	cp 1
	jp z, UpdateDay01
	jp UpdateMenuState
