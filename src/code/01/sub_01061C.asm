; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01061C: 01061C-010690 (confirmed: executed in the CDL runs)

sub_01061C:
		move.w  #$0100,($00A11200).l
		move.w  #$0100,($00A11100).l
loc_01062C:
		btst.b  #$00,($00A11100).l
		bne.s   loc_01062C
		lea     (SoundDriver).l,a0
		lea     ($00FF7000).l,a1
		jsr     (sub_0085A2).l
		lea     ($00A00000).l,a1
		lea     ($00FF7000).l,a2
		move.w  #$1EC6,d2
loc_010658:
		move.b  (a2)+,(a1)+
		dbf     d2,loc_010658
		lea     ($00A01FF8).l,a1
		move.b  #$00,(a1)+
		move.b  #$80,(a1)+
		move.b  #(DacSamples>>16)&$FF,(a1)+
		move.b  #((DacSamples>>15)&1)<<7,(a1)+
		move.w  #$0000,($00A11200).l
		ror.b   #$08,d0
		move.w  #$0100,($00A11200).l
		move.w  #$0000,($00A11100).l
		rts
