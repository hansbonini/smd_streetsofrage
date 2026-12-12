; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D948: 00D948-00D99A (confirmed: executed in the CDL runs)

sub_00D948:
		move.b  #$0B,$0030(a0)
		cmpi.b  #$20,$0000(a0)
		beq.s   loc_00D98A
loc_00D956:
		move.b  #$22,$0000(a0)
		clr.b   $0040(a0)
		move.b  #$03,$0030(a0)
loc_00D966:
		move.w  $006A(a0),d0
		beq.s   loc_00D986
		movea.w d0,a1
		move.b  #$02,$0051(a1)
		move.w  #$0000,$006A(a0)
		bclr.b  #$03,$0001(a1)
		bclr.b  #$03,$0048(a0)
loc_00D986:
		jmp     sub_00991A(pc)
loc_00D98A:
		tst.w   $0032(a0)
		bmi.s   loc_00D966
		cmpi.b  #$01,$0040(a0)
		beq.s   loc_00D986
		bra.s   loc_00D956
