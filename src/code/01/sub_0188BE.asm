; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0188BE: 0188BE-0188EC (traced: reached by the static sweep)

sub_0188BE:
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0188EA
		cmpi.w  #$0014,($FB4C).w
		bcs.s   loc_0188EA
		cmpi.w  #$0052,($FB4C).w
		bcc.s   loc_0188EA
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		lea     jtbl_0188EC(pc),a1
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
loc_0188EA:
		rts
