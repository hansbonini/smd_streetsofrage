; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00256C: 00256C-0025B8 (confirmed: executed in the CDL runs)

sub_00256C:
		movea.w $004C(a0),a1
		moveq.l #$01,d0
		cmpi.b  #$02,$0050(a1)
		bne.s   loc_00257C
		moveq.l #$03,d0
loc_00257C:
		cmp.b   $000A(a1),d0
		bne.s   loc_002538
		andi.b  #$FE,$0030(a0)
		movea.w $004C(a0),a1
		move.w  $0010(a0),d0
		cmp.w   $0010(a1),d0
		bcc.s   loc_00259A
		addq.b  #$01,$0030(a0)
loc_00259A:
		move.w  #$0101,$007C(a0)
		jmp     sub_003496(pc)
loc_0025A4:
		clr.l   $0024(a0)
		moveq.l #$00,d0
		move.b  $007D(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
