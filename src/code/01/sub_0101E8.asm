; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0101E8: 0101E8-010244 (confirmed: executed in the CDL runs)

sub_0101E8:
		jsr     sub_0096EC(pc)
		ori.b   #$49,$0001(a0)
		moveq.l #$04,d7
		move.w  $0018(a0),d2
		subi.w  #$0012,d2
		moveq.l #$40,d4
loc_0101FE:
		jsr     (sub_000E46).l
		bne.s   sub_010244
		move.b  #$54,$0000(a1)
		ori.b   #$48,$0001(a1)
		jsr     sub_009328(pc)
		subi.w  #$0010,d2
		move.w  d2,$0018(a1)
		move.b  d7,$0040(a1)
		move.w  a0,$003E(a1)
		move.w  #$0100,$0030(a1)
		move.b  d4,$0050(a1)
		subi.b  #$10,d4
		dbf     d7,loc_0101FE
		move.b  #$40,$0050(a1)
		move.w  #$0300,$0030(a0)
