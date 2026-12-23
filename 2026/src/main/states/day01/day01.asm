INCLUDE "src/main/utils/hardware.inc"

SECTION "Day01", ROM0

InitDay01::
  ld a, LCDC_ON  | LCDC_BG_ON | LCDC_OBJ_ON
	ld [rLCDC], a

  ret

UpdateDay01::
  call WaitForOneVBlank
  jp UpdateDay01
