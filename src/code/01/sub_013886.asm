; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013886: 013886-0138E8 (traced: reached by the static sweep)

sub_013886:
		cmpi.w  #$00B8,$0028(a0)
		bcs.s   loc_013898
		cmpi.w  #$0188,$0028(a0)
		bcc.s   loc_013898
		bra.s   loc_0138A0
loc_013898:
		move.l  #$00000000,$001C(a0)
loc_0138A0:
		cmpi.l  #$00000000,$0024(a0)
		bgt.s   loc_0138BC
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jsr     sub_013A7A(pc)
		jmp     (sub_00B20E).l
loc_0138BC:
		move.l  #$00000000,$001C(a0)
		move.l  #$00003000,$0062(a0)
		move.w  #$0018,d0
		move.w  #$23B6,d1
		jsr     sub_0140CE(pc)
		addq.b  #$01,$000A(a0)
		jsr     sub_014048(pc)
		move.b  #$02,$005B(a0)
		rts
