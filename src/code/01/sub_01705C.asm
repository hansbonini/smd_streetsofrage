; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01705C: 01705C-0170B8 (traced: reached by the static sweep)

sub_01705C:
		subq.b  #$01,$0078(a0)
		bne.s   loc_017088
		bclr.b  #$00,$006A(a0)
		bne.s   loc_01700E
		moveq.l #$01,d1
		swap    d1
		cmpi.w  #$0090,$0052(a0)
		bcs.s   loc_01707A
		move.w  #$8000,d1
loc_01707A:
		tst.b   $0060(a0)
		beq.s   loc_017032
		neg.l   d1
		bra.s   loc_017032
loc_017084:
		jsr     sub_017A6E(pc)
loc_017088:
		move.w  $0028(a0),d0
		move.w  #$0040,d1
		sub.w   d0,d1
		bpl.s   loc_01709C
		move.w  #$0200,d1
		sub.w   d0,d1
		bpl.s   loc_0170A0
loc_01709C:
		add.w   d1,$0010(a0)
loc_0170A0:
		moveq.l #$01,d1
		cmpi.w  #$0060,d0
		bmi.s   loc_0170B0
		cmpi.w  #$01E0,d0
		bmi.s   loc_0170B4
		moveq.l #$FF,d1
loc_0170B0:
		add.w   d1,$001C(a0)
loc_0170B4:
		jmp     sub_017AB8(pc)
