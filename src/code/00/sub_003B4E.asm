; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003B4E: 003B4E-003B74 (confirmed: executed in the CDL runs)

sub_003B4E:
		tst.l   $0020(a0)
		beq.s   sub_003B88
		cmpi.w  #$0006,($FF02).w
		beq.s   sub_003B88
		jsr     sub_00AD2A(pc)
		moveq.l #$F8,d1
		add.w   $0018(a0),d1
		cmp.w   d1,d6
		bcc.s   sub_003B88
		add.w   d7,d7
		move.w  jtbl_003B74(pc,d7.w),d7
		jmp     jtbl_003B74(pc,d7.w)
