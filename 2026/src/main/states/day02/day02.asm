INCLUDE "src/main/utils/hardware.inc"

SECTION "Day02", ROM0

InitDay02::
  ld a, LCDC_ON  | LCDC_BG_ON | LCDC_OBJ_ON
	ld [rLCDC], a

  ret

UpdateDay02::
  call WaitForOneVBlank
  jp UpdateDay02
