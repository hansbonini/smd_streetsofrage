; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00294E: 00294E-002972 (confirmed: executed in the CDL runs)

sub_00294E:
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		beq.s   loc_00296A
		moveq.l #$10,d0
		btst.b  #$01,$0009(a0)
		bne.s   loc_002966
		neg.w   d0
loc_002966:
		add.w   d0,$0010(a0)
loc_00296A:
		addi.w  #$FFF8,$0018(a0)
		rts
