; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015BE8: 015BE8-015C18 (traced: reached by the static sweep)

sub_015BE8:
		tst.b   $0077(a0)
		bne.s   loc_015BF0
loc_015BEE:
		rts
loc_015BF0:
		cmpi.w  #$0090,$0050(a0)
		bcc.s   loc_015BEE
		move.w  $0028(a0),d0
		cmpi.w  #$0080,d0
		ble.s   loc_015BEE
		cmpi.w  #$01C0,d0
		bge.s   loc_015BEE
		clr.b   $0078(a0)
		move.b  #$03,$0067(a0)
		moveq.l #$40,d0
		jmp     loc_015884(pc)
