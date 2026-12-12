; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A56C: 00A56C-00A59C (confirmed: executed in the CDL runs)

sub_00A56C:
		move.w  $0010(a0),d2
		move.w  $0014(a0),d3
		asr.w   #$01,d3
		add.w   $0018(a0),d3
		btst.b  #$01,$0001(a0)
		bne.s   loc_00A59A
		addi.w  #$0080,d2
		addi.w  #$0080,d3
		sub.w   ($E002).w,d2
		sub.w   ($E00E).w,d3
		move.w  d2,$0028(a0)
		move.w  d3,$002C(a0)
loc_00A59A:
		rts
