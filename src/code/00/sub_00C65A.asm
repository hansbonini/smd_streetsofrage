; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C65A: 00C65A-00C690 (confirmed: executed in the CDL runs)

sub_00C65A:
		moveq.l #$2B,d7
		moveq.l #$00,d1
		lea     ($00FF0000).l,a1
loc_00C664:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00C664
		move.b  #$01,($FA0E).w
		move.l  #$00FF1600,$0050(a0)
		move.w  #$00A0,$0054(a0)
		move.w  #$0006,$0056(a0)
		move.b  #$03,$0030(a0)
		rts
