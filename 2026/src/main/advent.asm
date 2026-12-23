INCLUDE "src/main/utils/hardware.inc"
INCLUDE "src/main/utils/background.inc"
INCLUDE "src/main/utils/interrupts.inc"
INCLUDE "src/main/utils/vblank.inc"
INCLUDE "src/main/utils/text.inc"

SECTION "GameVariables", WRAM0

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

	; Turn the LCD on
	ld a, LCDC_ON | LCDC_BG_ON
	ld [rLCDC], a

	; During the first (blank) frame, initialize display registers
	ld a, %11100100
	ld [rBGP], a


NextGameState::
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

Done:
  jp Done

	; call ClearAllSprites

; 	; Initiate the next state
; 	ld a, [wGameState]
; 	cp 2 ; 2 = Gameplay
; 	call z, InitGameplayState
; 	ld a, [wGameState]
; 	cp 1 ; 1 = Story
; 	call z, InitStoryState
; 	ld a, [wGameState]
; 	and a ; 0 = Menu
; 	call z, InitTitleScreenState
;
; 	; Update the next state
; 	ld a, [wGameState]
; 	cp 2 ; 2 = Gameplay
; 	jp z, UpdateGameplayState
; 	cp 1 ; 1 = Story
; 	jp z, UpdateStoryState
; 	jp UpdateTitleScreenState
