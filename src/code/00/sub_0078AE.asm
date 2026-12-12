; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0078AE: 0078AE-00791A (confirmed: executed in the CDL runs)

sub_0078AE:
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a4)+
		ori.l   #$80008000,-$0004(a4)
		move.l  $04(a6,d0.w),$00(a4,d1.w)
		ori.l   #$80008000,$00(a4,d1.w)
		move.l  $00(a6,d0.w),(a4)+
		ori.l   #$80008000,-$0004(a4)
		move.l  $04(a6,d0.w),$00(a4,d1.w)
		ori.l   #$80008000,$00(a4,d1.w)
		move.l  $00(a6,d0.w),(a4)+
		ori.l   #$80008000,-$0004(a4)
		move.l  $04(a6,d0.w),$00(a4,d1.w)
		ori.l   #$80008000,$00(a4,d1.w)
		move.l  $00(a6,d0.w),(a4)+
		ori.l   #$80008000,-$0004(a4)
		move.l  $04(a6,d0.w),$00(a4,d1.w)
		ori.l   #$80008000,$00(a4,d1.w)
		rts
