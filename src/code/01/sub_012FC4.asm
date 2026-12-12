; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012FC4: 012FC4-012FD8 (traced: reached by the static sweep)

sub_012FC4:
		ori.b   #$40,$0001(a0)
		movea.l #SpriteMap_06FB5A,a1
		moveq.l #$00,d1
		jmp     (sub_00B1D6).l
