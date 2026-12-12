; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007AA4: 007AA4-007ADE (traced: reached by the static sweep)

sub_007AA4:
		move.w  $0010(a0),d0
		subi.w  #$0030,d0
		move.w  d0,d1
		addi.w  #$0090,d1
		lea     ($B800).w,a1
		cmp.w   $0010(a1),d0
		bcc.s   loc_007AC2
		cmp.w   $0010(a1),d1
		bcc.s   loc_007AD2
loc_007AC2:
		lea     ($B880).w,a1
		cmp.w   $0010(a1),d0
		bcc.s   loc_007ADC
		cmp.w   $0010(a1),d1
		bcs.s   loc_007ADC
loc_007AD2:
		addq.b  #$01,$0030(a0)
		move.b  #$0B,$0057(a0)
loc_007ADC:
		rts
