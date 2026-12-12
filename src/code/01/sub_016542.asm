; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016542: 016542-016564 (traced: reached by the static sweep)

sub_016542:
		moveq.l #$00,d7
		move.b  (a0),d7
		subi.b  #$55,d7
		move.b  data_016564(pc,d7.w),d7
		lea     ($FF0C).w,a6
		cmpi.w  #$B800,$0070(a0)
		beq.s   loc_01655E
		lea     $0008(a6),a6
loc_01655E:
		jmp     (sub_010DA6).l
