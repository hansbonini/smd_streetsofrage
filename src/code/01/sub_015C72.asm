; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015C72: 015C72-015CE0 (traced: reached by the static sweep)

sub_015C72:
		cmpi.w  #$0040,$0050(a0)
		bcs.s   loc_015CA0
		move.w  $004C(a0),d1
		cmp.w   $0018(a1),d1
		bne.s   loc_015CAE
		cmpi.w  #$0070,$0050(a0)
		bcc.s   loc_015CAE
		tst.b   $0060(a0)
		beq.s   loc_015C9A
		tst.w   $001C(a1)
		bmi.s   loc_015CA0
		bra.s   loc_015CAE
loc_015C9A:
		tst.w   $001C(a1)
		bmi.s   loc_015CAE
loc_015CA0:
		tst.b   $0060(a0)
		beq.s   loc_015CB0
		btst.b  #$01,$0009(a1)
		beq.s   loc_015CB8
loc_015CAE:
		rts
loc_015CB0:
		btst.b  #$01,$0009(a1)
		beq.s   loc_015CAE
loc_015CB8:
		move.b  #$02,$0067(a0)
		clr.b   $0078(a0)
		move.l  #$FFF60000,$0024(a0)
		jsr     sub_017928(pc)
		jsr     sub_017AB8(pc)
		moveq.l #$a0,d7
		jsr     (sub_01069E).l
		moveq.l #$44,d0
		jmp     loc_015884(pc)
