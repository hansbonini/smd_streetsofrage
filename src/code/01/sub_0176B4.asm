; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0176B4: 0176B4-0176D6 (traced: reached by the static sweep)

sub_0176B4:
		subq.b  #$01,$0068(a0)
		bne.w   loc_017744
		moveq.l #$28,d0
		move.b  #$05,$0068(a0)
loc_0176C4:
		addq.b  #$01,$0067(a0)
		btst.b  #$01,$0009(a0)
		beq.s   loc_0176D2
		addq.w  #$0002,d0
loc_0176D2:
		jmp     loc_017A2E(pc)
