; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A378: 00A378-00A3E8 (confirmed: executed in the CDL runs)

sub_00A378:
		movea.w $003E(a0),a1
		moveq.l #$00,d0
		move.b  $0050(a1),d0
		move.b  $00(a2,d0.w),d0
		adda.w  d0,a2
		move.b  $000A(a1),d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		adda.w  d0,a2
		moveq.l #$00,d0
		move.b  (a2)+,d0
		ext.w   d0
		move.w  $0010(a1),$0010(a0)
		move.w  $0018(a1),$0018(a0)
		btst.b  #$01,$0009(a0)
		beq.s   loc_00A3B0
		neg.w   d0
loc_00A3B0:
		add.w   d0,$0010(a0)
		move.b  (a2)+,d1
		ext.w   d1
		sub.w   d1,$0018(a0)
		movem.l a2,-(a7)
		jsr     sub_00AD2A(pc)
		movem.l (a7)+,a2
		tst.w   d6
		bne.s   loc_00A3D6
		movea.w $003E(a0),a1
		move.w  $0010(a1),$0010(a0)
loc_00A3D6:
		move.b  (a2),d0
		cmpi.b  #$99,d0
		beq.s   loc_00A3E4
		move.b  d0,$000A(a0)
		rts
loc_00A3E4:
		moveq.l #$FF,d0
		rts
