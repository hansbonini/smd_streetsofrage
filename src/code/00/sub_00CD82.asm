; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CD82: 00CD82-00CDCA (confirmed: executed in the CDL runs)

sub_00CD82:
		ori.b   #$01,$0001(a0)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$67,$0000(a1)
		move.w  a1,$0050(a0)
		move.w  #$0015,$0054(a0)
		move.b  #$01,$0030(a0)
		move.w  #$FFB8,($E00E).w
		move.w  #$FFC0,($E10E).w
		move.w  #$0140,d0
		move.l  #$00DF0000,d1
		jsr     sub_00BA38(pc)
		moveq.l #$08,d0
		jsr     sub_00B736(pc)
		jmp     (sub_01053E).l
