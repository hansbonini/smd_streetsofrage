; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BBEE: 00BBEE-00BC00 (traced: reached by the static sweep)

sub_00BBEE:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BBF8
		jmp     sub_012B02(pc)
loc_00BBF8:
		lea     jtbl_00BC00(pc),a1
		jmp     sub_012B3C(pc)
