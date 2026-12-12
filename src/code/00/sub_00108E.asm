; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00108E: 00108E-0010C4 (confirmed: executed in the CDL runs)

sub_00108E:
		cmpi.w  #$0010,($FB0E).w
		bcs.s   loc_0010B4
		cmpi.w  #$0028,($FB0E).w
		bcc.s   loc_0010B4
		btst.b  #$07,($FC05).w
		beq.s   loc_0010B4
		moveq.l #$E1,d7
		jsr     (sub_01069E).l
		move.w  #$0028,($FB0E).w
loc_0010B4:
		lea     jtbl_0010C4(pc),a1
		move.w  ($FB0E).w,d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
