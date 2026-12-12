; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000CC0: 000CC0-000D70 (confirmed: executed in the CDL runs)

sub_000CC0:
		movea.l ($FC14).w,a2
		move.w  (a2)+,d5
		bmi.w   loc_000D5A
loc_000CCA:
		jsr     sub_000E46(pc)
		bne.w   loc_000D66
		move.b  (a2)+,d0
		move.b  $0004(a2),d3
		andi.w  #$0003,d3
		cmp.b   ($FB5B).w,d3
		bhi.s   loc_000D60
		bclr.l  #$07,d0
		beq.s   loc_000CF0
		cmpi.b  #$03,($FF38).w
		bne.s   loc_000D60
loc_000CF0:
		move.b  d0,$0000(a1)
		move.b  (a2)+,$0040(a1)
		move.b  (a2)+,$0041(a1)
		move.b  (a2)+,$0049(a1)
		move.w  ($FB12).w,d0
		move.b  (a2)+,d0
		move.w  d0,$0010(a1)
		move.b  (a2)+,$0015(a1)
		movea.w a1,a0
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_000D1E
		bset.b  #$04,$0001(a0)
loc_000D1E:
		move.w  #$0088,d6
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_000D38
		movem.l d2,-(a7)
		jsr     (sub_00AD2A).l
		movem.l (a7)+,d2
loc_000D38:
		move.w  d6,$0018(a1)
		move.b  $0000(a1),d1
		subi.b  #$20,d1
		bmi.s   loc_000D56
		cmpi.b  #$0B,d1
		bcc.s   loc_000D56
		bset.b  #$03,$0001(a1)
		addq.w  #$0001,($FB1E).w
loc_000D56:
		dbf     d5,loc_000CCA
loc_000D5A:
		move.l  a2,($FC14).w
		rts
loc_000D60:
		lea     $0005(a2),a2
		bra.s   loc_000D56
loc_000D66:
		move.l  d3,d3
		move.l  d2,d2
		move.l  d1,d1
		jmp     (sub_000200).w
