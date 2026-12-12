; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019570: 019570-0195D8 (confirmed: executed in the CDL runs)

sub_019570:
		bclr.b  #$00,($FA0D).w
		beq.s   loc_0195C0
		addq.w  #$0001,($FF04).w
		move.w  ($FF04).w,d0
		add.w   d0,d0
		lea     $001A(a1),a5
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_019596
		addi.w  #$000E,d0
		lea     $001E(a1),a5
loc_019596:
		move.w  data_0195D8(pc,d0.w),(a5)
		bpl.s   loc_0195AE
		subq.w  #$0001,($FF04).w
		move.b  #$01,($FA71).w
		move.w  #$0040,($FB0C).w
		bra.s   loc_0195C0
loc_0195AE:
		cmpi.w  #$0002,($FF02).w
		bne.s   loc_0195BA
		jsr     sub_019D08(pc)
loc_0195BA:
		jsr     sub_019646(pc)
		bsr.s   sub_0195F6
loc_0195C0:
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0195D0
		move.l  $0002(a1),$001E(a1)
		rts
loc_0195D0:
		move.l  $0002(a1),$001A(a1)
		rts
