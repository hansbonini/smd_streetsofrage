; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017120: 017120-017132 (traced: reached by the static sweep)

sub_017120:
		subq.b  #$01,$0078(a0)
		bne.w   loc_017088
		addq.b  #$01,$0067(a0)
		moveq.l #$34,d0
		jmp     sub_01588A(pc)
