; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0053E0: 0053E0-005442 (confirmed: executed in the CDL runs)

sub_0053E0:
		tst.b   $0063(a0)
		beq.s   loc_0053F8
		clr.w   ($FF1C).w
		addq.b  #$01,$0030(a0)
		move.b  #$01,($FF25).w
		jmp     sub_00563E(pc)
loc_0053F8:
		subq.w  #$0001,($FF1C).w
		jsr     (sub_00B17E).l
		move.b  #$01,$0000(a0)
		move.b  ($FF1F).w,$0050(a0)
		bset.b  #$02,$0059(a0)
		bset.b  #$01,($FF18).w
sub_00541A:
		lea     ($FF26).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_005428
		lea     ($FF27).w,a1
loc_005428:
		clr.b   (a1)
		jsr     sub_00565C(pc)
		jmp     sub_001C44(pc)
loc_005432:
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		move.w  jtbl_005442(pc,d0.w),d0
		jmp     jtbl_005442(pc,d0.w)
