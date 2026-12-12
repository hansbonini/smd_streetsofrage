; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0067B6: 0067B6-0067F2 (confirmed: executed in the CDL runs)

sub_0067B6:
		movea.l #SpriteMap_06F06E,a1
		jsr     sub_006A98(pc)
		bset.b  #$01,$0001(a0)
		move.w  ($E002).w,$0052(a0)
		move.w  #$00F0,d2
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0067DE
		moveq.l #$02,d0
		move.w  #$0028,d2
loc_0067DE:
		move.w  d2,$0010(a0)
		move.w  #$0071,$0014(a0)
		move.w  #$0000,$0018(a0)
		jmp     sub_00B196(pc)
