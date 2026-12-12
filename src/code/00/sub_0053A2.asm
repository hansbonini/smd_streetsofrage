; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0053A2: 0053A2-0053E0 (confirmed: executed in the CDL runs)

sub_0053A2:
		tst.b   $0063(a0)
		beq.s   loc_0053BA
		clr.w   ($FF1A).w
		addq.b  #$01,$0030(a0)
		move.b  #$01,($FF22).w
		jmp     sub_005620(pc)
loc_0053BA:
		subq.w  #$0001,($FF1A).w
		jsr     (sub_00B17E).l
		move.b  #$01,$0000(a0)
		move.b  ($FF1E).w,$0050(a0)
		bset.b  #$02,$0059(a0)
		bset.b  #$00,($FF18).w
		jmp     sub_00541A(pc)
