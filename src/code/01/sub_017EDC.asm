; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017EDC: 017EDC-017F06 (traced: reached by the static sweep)

sub_017EDC:
		moveq.l #$00,d0
		moveq.l #$00,d2
		move.b  (a0),d0
		subi.b  #$55,d0
		move.b  data_017F26(pc,d0.w),d1
		move.b  data_017F2A(pc,d0.w),d2
		move.w  ($FFC6).w,d0
		beq.s   loc_017F02
		cmpi.w  #$0002,d0
		bcs.s   sub_017F08
		beq.s   loc_017EFE
		addq.w  #$0005,d2
loc_017EFE:
		add.b   d1,d1
		bra.s   sub_017F08
loc_017F02:
		lsr.b   #$01,d1
		bra.s   sub_017F08
