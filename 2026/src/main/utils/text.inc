INCLUDE "src/main/utils/memory.inc"
INCLUDE "src/main/utils/macros/text-macros.inc"

SECTION "Text", ROM0

textFontTileData: INCBIN "src/generated/backgrounds/text-font.2bpp"
textFontTileDataEnd:

LoadTextFontIntoVRAM::
	; Copy the tile data
	ld de, textFontTileData ; de contains the address where data will be copied from;
	ld hl, $9000 ; hl contains the address where data will be copied to;
	ld bc, textFontTileDataEnd - textFontTileData ; bc contains how many bytes we have to copy.
  jp CopyDEintoMemoryAtHL

DrawTextTilesLoop::
  ; Check for the end of string character 255
  ld a, [hl]
  cp 255
  ret z

  ; Write the current character (in hl) to the address
  ; on the tilemap (in de)
  ld a, [hl]
  ld [de], a

  inc hl
  inc de

  ; move to the next character and next background tile
  jp DrawTextTilesLoop
