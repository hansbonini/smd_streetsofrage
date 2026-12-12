; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00568A: 00568A-0056E6 (confirmed: executed in the CDL runs)

sub_00568A:
		lea     ($FC04).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_005698
		lea     ($FC08).w,a1
loc_005698:
		move.w  $0054(a0),d0
		andi.w  #$F0F0,d0
		or.w    (a1),d0
		tst.b   ($FF2A).w
		bne.s   loc_0056E0
		move.w  ($FFC8).w,d7
		beq.s   loc_0056E0
		move.w  d0,d1
		andi.w  #$7070,d0
		andi.w  #$8F0F,d1
		cmpi.b  #$01,d7
		beq.s   loc_0056CE
		lsr.w   #$01,d0
		move.w  d0,d2
		andi.w  #$7070,d0
		andi.w  #$0808,d2
		lsl.w   #$03,d2
		bra.s   loc_0056DC
loc_0056CE:
		lsl.w   #$01,d0
		move.w  d0,d2
		andi.w  #$7070,d0
		andi.w  #$8080,d2
		lsr.w   #$03,d2
loc_0056DC:
		or.w    d2,d0
		or.w    d1,d0
loc_0056E0:
		move.w  d0,$0054(a0)
		rts
