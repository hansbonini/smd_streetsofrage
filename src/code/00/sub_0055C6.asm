; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0055C6: 0055C6-005620 (confirmed: executed in the CDL runs)

sub_0055C6:
		cmpa.w  #$B800,a0
		bne.s   loc_0055F6
		bclr.b  #$00,($FF18).w
		move.w  ($FF1A).w,d0
		bne.s   loc_0055E8
		jsr     (sub_00B17E).l
		move.b  #$01,($FF22).w
		jmp     sub_005620(pc)
loc_0055E8:
		lea     data_00550A(pc),a3
		move.b  #$08,$0030(a0)
		jmp     loc_0054B6(pc)
loc_0055F6:
		bclr.b  #$01,($FF18).w
		move.w  ($FF1C).w,d0
		bne.s   loc_005612
		jsr     (sub_00B17E).l
		move.b  #$01,($FF25).w
		jmp     sub_00563E(pc)
loc_005612:
		lea     data_00550A(pc),a3
		move.b  #$0D,$0030(a0)
		jmp     loc_005590(pc)
