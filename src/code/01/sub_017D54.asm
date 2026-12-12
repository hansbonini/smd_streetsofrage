; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017D54: 017D54-017D76 (traced: reached by the static sweep)

sub_017D54:
		bset.b  #$01,$0066(a0)
		bne.s   loc_017D84
		andi.b  #$03,$0066(a0)
		movea.w $0064(a0),a1
		move.w  #$000C,$0008(a0)
		lea     data_017D76(pc),a2
		jsr     sub_017DFA(pc)
		bra.s   loc_017D9E
