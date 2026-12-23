INCLUDE "src/main/utils/hardware.inc"

SECTION "SpriteVariables", WRAM0

wLastOAMAddress:: dw
wSpritesUsed:: db
wHelperValue::db

SECTION "Sprites", ROM0

cursorSpriteData: INCBIN "src/generated/sprites/cursor.2bpp"
cursorSpriteDataEnd:

ClearAllSprites::
	; Start clearing oam
	xor a
  ld b, 160
  ld hl, STARTOF(OAM)

ClearOamLoop::
  ld [hli], a
  dec b
  jp nz, ClearOamLoop
  ret

CopyCursorSpriteTileDataIntoVram:
  ld de, cursorSpriteData
  ld hl, $8000
  ld bc, cursorSpriteDataEnd - cursorSpriteData
CopyCursorSpriteTileDataIntoVram_Loop:
  ld a, [de]
  ld [hli], a
  inc de
  dec bc
  ld a, b
  or a, c
  jp nz, CopyCursorSpriteTileDataIntoVram_Loop
  ret
