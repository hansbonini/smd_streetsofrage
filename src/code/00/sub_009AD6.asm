; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009AD6: 009AD6-009B36 (confirmed: executed in the CDL runs)

sub_009AD6:
		bset.b  #$01,$0031(a0)
		bne.s   loc_009B12
		bclr.b  #$02,$0001(a0)
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		jsr     sub_0095CE(pc)
		moveq.l #$04,d0
		jsr     sub_00969E(pc)
		move.b  #$01,$000A(a0)
		move.w  #$000A,$001C(a0)
		move.b  #$0A,$0050(a0)
		btst.b  #$01,$0009(a0)
		bne.s   loc_009B12
		neg.l   $001C(a0)
loc_009B12:
		jsr     sub_009F56(pc)
		subq.b  #$01,$0050(a0)
		beq.s   loc_009B1E
		rts
loc_009B1E:
		move.w  #$0002,d0
		tst.w   $001C(a0)
		bmi.s   loc_009B2A
		neg.w   d0
loc_009B2A:
		add.w   d0,$001C(a0)
		move.b  #$00,$004A(a0)
		rts
