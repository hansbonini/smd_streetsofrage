; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016C6E: 016C6E-016CF4 (traced: reached by the static sweep)

sub_016C6E:
		bset.b  #$00,$0001(a0)
		move.b  $000A(a1),d1
		cmpi.b  #$03,d1
		bcs.s   loc_016CAC
		cmpi.b  #$05,d1
		bcc.s   loc_016C88
		moveq.l #$24,d0
		bra.s   loc_016C96
loc_016C88:
		cmpi.b  #$0C,d1
		bcs.s   loc_016CAC
		cmpi.b  #$0E,d1
		bcc.s   loc_016CAC
		moveq.l #$28,d0
loc_016C96:
		bclr.b  #$00,$0001(a0)
		btst.b  #$01,$0009(a1)
		bne.s   loc_016CA8
		bset.l  #$01,d0
loc_016CA8:
		move.b  d0,$0009(a0)
loc_016CAC:
		move.w  $0010(a1),$0010(a0)
		move.w  $0014(a1),d0
		addq.w  #$0004,d0
		move.w  d0,$0014(a0)
		move.w  $0018(a1),$0018(a0)
		cmpi.b  #$03,$000A(a1)
		beq.s   loc_016CD4
		cmpi.b  #$0C,$000A(a1)
		beq.s   loc_016CD4
loc_016CD2:
		rts
loc_016CD4:
		cmpi.b  #$01,$000D(a1)
		bne.s   loc_016CD2
		moveq.l #$B4,d7
		jmp     (sub_01069E).l
loc_016CE4:
		jsr     sub_016AEC(pc)
		jsr     sub_016A1A(pc)
		lea     jtbl_016CF4(pc),a1
		jmp     loc_015848(pc)
