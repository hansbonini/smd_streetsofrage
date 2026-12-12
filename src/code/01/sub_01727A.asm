; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01727A: 01727A-0172B2 (traced: reached by the static sweep)

sub_01727A:
		subq.b  #$01,$007B(a0)
		beq.w   loc_0171F6
		jmp     sub_017AB8(pc)
loc_017286:
		move.b  #$0B,$007B(a0)
		move.w  #$FFF5,$0024(a0)
		move.w  #$0004,$0020(a0)
		move.l  $001C(a0),d0
		asr.l   #$03,d0
		neg.l   d0
		move.l  d0,$001C(a0)
		move.b  #$03,$0030(a0)
		moveq.l #$B7,d7
		jmp     (sub_01069E).l
