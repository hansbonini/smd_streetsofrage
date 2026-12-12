; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0119AC: 0119AC-011A20 (confirmed: executed in the CDL runs)

sub_0119AC:
		tst.b   ($FF2A).w
		beq.w   loc_011A1E
		lea     (Kos_0389A0).l,a0
		lea     ($00FF7000).l,a1
		jsr     (sub_0085A2).l
		lea     ($00C00000).l,a2
		lea     data_011A20(pc),a3
		lea     ($00FF7000).l,a4
		move.l  #$54000003,($00C00004).l
loc_0119E0:
		moveq.l #$00,d0
		move.b  (a3)+,d0
		cmpi.b  #$FF,d0
		beq.s   loc_0119F6
		lsl.w   #$05,d0
		lea     $00(a4,d0.w),a1
		jsr     sub_0104C6(pc)
		bra.s   loc_0119E0
loc_0119F6:
		move.b  #$3E,($D100).w
		clr.b   ($FF1E).w
		move.b  #$02,($FF1F).w
		move.b  #$03,($FF20).w
		move.b  #$03,($FF23).w
		move.w  #$0384,($FB52).w
		ori.b   #$03,($FF18).w
loc_011A1E:
		rts
