; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000C60: 000C60-000CC0 (confirmed: executed in the CDL runs)

sub_000C60:
		addq.w  #$0001,($FB1E).w
		move.b  (a2)+,$0000(a1)
		bclr.b  #$07,$0000(a1)
		move.b  (a2)+,$0040(a1)
		move.b  (a2)+,$0041(a1)
		move.b  (a2)+,$0049(a1)
		move.b  (a2)+,$0015(a1)
		movea.w a1,a0
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_000C8E
		bset.b  #$04,$0001(a0)
loc_000C8E:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_000C9C
		move.w  #$0088,d6
		bra.s   loc_000CA2
loc_000C9C:
		jsr     (sub_00AD2A).l
loc_000CA2:
		move.w  d6,$0018(a1)
		move.w  ($E002).w,d0
		tst.b   (a2)+
		bne.s   loc_000CB8
		addi.w  #$0148,d0
		move.w  d0,$0010(a1)
		bra.s   loc_000CBE
loc_000CB8:
		subq.w  #$0008,d0
		move.w  d0,$0010(a1)
loc_000CBE:
		rts
