; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013C4E: 013C4E-013CAE (traced: reached by the static sweep)

sub_013C4E:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013C68
		cmpi.w  #$0011,$0054(a0)
		bhi.s   loc_013C62
		andi.b  #$FB,$0001(a0)
loc_013C62:
		jsr     sub_013ED8(pc)
		rts
loc_013C68:
		ori.b   #$04,$0001(a0)
		move.w  #$0008,$0008(a0)
		movea.w $005C(a0),a1
		move.l  $0010(a1),d0
		sub.l   $0010(a0),d0
		bpl.s   loc_013C88
		move.w  #$000A,$0008(a0)
loc_013C88:
		move.w  $0008(a0),d0
		move.w  #$22EC,d1
		jsr     sub_0140CE(pc)
		andi.b  #$FB,$0001(a0)
		move.w  #$0010,$0054(a0)
		move.w  #$0002,$0056(a0)
		move.b  #$03,$005B(a0)
		rts
