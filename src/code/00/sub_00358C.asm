; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00358C: 00358C-0035D0 (confirmed: executed in the CDL runs)

sub_00358C:
		cmpi.w  #$01C0,$0018(a0)
		bcs.s   loc_0035CC
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0035C0
		tst.w   $0032(a0)
		bne.s   loc_0035AE
		jsr     (sub_0106DA).l
		jsr     sub_004E14(pc)
		bra.s   loc_0035B2
loc_0035AE:
		jsr     sub_003448(pc)
loc_0035B2:
		jsr     sub_002B48(pc)
		jsr     (sub_0106DA).l
		moveq.l #$FF,d7
		rts
loc_0035C0:
		move.b  #$01,($FA71).w
		move.w  #$0040,($FB0C).w
loc_0035CC:
		moveq.l #$00,d7
		rts
