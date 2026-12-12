; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0062DA: 0062DA-006312 (traced: reached by the static sweep)

sub_0062DA:
		cmpi.b  #$03,$0051(a0)
		bne.w   sub_005E2E
		moveq.l #$06,d0
		moveq.l #$30,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_0062F4
		moveq.l #$FA,d0
		moveq.l #$d0,d1
loc_0062F4:
		add.w   d1,$0010(a0)
		addi.w  #$0010,$0018(a0)
		move.w  d0,$001C(a0)
		move.w  #$FFFD,$0024(a0)
		move.b  #$02,$0030(a0)
		jmp     sub_0095CE(pc)
