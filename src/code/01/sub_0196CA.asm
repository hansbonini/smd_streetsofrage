; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0196CA: 0196CA-019758 (confirmed: executed in the CDL runs)

sub_0196CA:
		cmpi.w  #$0002,($FF02).w
		beq.w   sub_019758
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.w  #$8F20,(a6)
		move.l  #$93209400,(a6)
		move.w  #$9500,(a6)
		move.w  #$96A8,(a6)
		move.w  #$977F,(a6)
		move.l  #$74000083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$8F02,(a6)
		move.w  #$0000,($00A11100).l
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.w  #$8F20,(a6)
		move.l  #$93209400,(a6)
		move.w  #$9500,(a6)
		move.w  #$96AA,(a6)
		move.w  #$977F,(a6)
		move.l  #$74020083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$8F02,(a6)
		move.w  #$0000,($00A11100).l
		jmp     sub_0197D8(pc)
