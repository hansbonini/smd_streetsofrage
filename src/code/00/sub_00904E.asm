; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00904E: 00904E-0090C8 (confirmed: executed in the CDL runs)

sub_00904E:
		btst.b  #$07,($FC05).w
		bne.s   loc_009078
		jsr     (sub_00B6DE).l
		cmpi.w  #$0006,($FF00).w
		beq.s   loc_009074
		tst.w   ($FF00).w
		beq.w   loc_0090AA
		move.w  #$FFE1,d7
		jsr     sub_01069E(pc)
loc_009074:
		jmp     loc_00AE8E(pc)
loc_009078:
		move.w  #$FFE1,d7
		jsr     sub_01069E(pc)
		cmpi.b  #$16,($FA30).w
		bge.s   loc_00909C
		jsr     (sub_00B818).l
		move.b  #$7F,($B800).w
		move.w  #$0008,($FF00).w
		rts
loc_00909C:
		move.w  #$0010,($FF00).w
		rts
loc_0090A4:
		jsr     (sub_00B818).l
loc_0090AA:
		move.w  #$0014,($FF00).w
		move.b  #$01,($FF2A).w
		move.l  #$00FF7000,($FF2C).w
		move.l  #$00FF8000,($FF30).w
		rts
