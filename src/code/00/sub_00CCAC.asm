; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CCAC: 00CCAC-00CCE8 (confirmed: executed in the CDL runs)

sub_00CCAC:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CCE6
		move.w  #$0040,$0054(a0)
		moveq.l #$00,d0
		lea     (TextRowBlank).l,a1
		move.w  $0052(a0),d0
		moveq.l #$15,d1
		moveq.l #$00,d2
		jsr     sub_00BA02(pc)
		move.w  d0,$0050(a0)
		move.w  $0052(a0),d0
		addi.w  #$0100,d0
		cmpi.w  #$E012,d0
		bcs.s   loc_00CCE2
		move.w  #$C012,d0
loc_00CCE2:
		move.w  d0,$0052(a0)
loc_00CCE6:
		rts
