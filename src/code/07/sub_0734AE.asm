; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0734AE: 0734AE-0734D2 (confirmed: executed in the CDL runs)

sub_0734AE:
		moveq.l #$00,d0
		move.b  $000C(a3),d0
		cmpi.b  #$01,$00(a3,d0.w)
		bne.s   loc_0734CA
		addq.b  #$01,$000C(a3)
		jsr     sub_07347E(pc)
		adda.l  d1,a4
		bclr.b  #$05,(a3)
loc_0734CA:
		adda.l  #$00000002,a4
		rts
