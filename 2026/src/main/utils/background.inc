INCLUDE "src/main/utils/hardware.inc"

SECTION "Background", ROM0

ClearBackground::
	; Turn the LCD off
	xor a
	ld [rLCDC], a

	ld bc, 1024
	ld hl, $9800

ClearBackgroundLoop:
	xor a
	ld [hli], a

	dec bc
	ld a, b
	or c

	jp nz, ClearBackgroundLoop

	; Turn the LCD on
	ld a, LCDC_ON  | LCDC_BG_ON | LCDC_OBJ_ON
	ld [rLCDC], a

	ret
