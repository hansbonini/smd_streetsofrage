; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0730BA: 0730BA-073102 (confirmed: executed in the CDL runs)

sub_0730BA:
		movea.l a3,a6
		move.b  $0001(a3),d0
		bmi.s   loc_0730C8
		subq.b  #$02,d0
		lsl.b   #$02,d0
		bra.s   loc_0730CC
loc_0730C8:
		lsr.b   #$03,d0
		addq.b  #$04,d0
loc_0730CC:
		andi.w  #$00FF,d0
		lea     (SoundMusicSlots).l,a4
		movea.l $00(a4,d0.w),a1
		bclr.b  #$00,(a1)
		bset.b  #$01,(a1)
		movea.l a1,a3
		move.b  $000B(a3),d0
		movea.l ($00FFF014).l,a0
		jsr     sub_07367E(pc)
		move.b  $0014(a3),d1
		move.b  #$B4,d0
		jsr     sub_07326E(pc)
		movea.l a6,a3
		rts
