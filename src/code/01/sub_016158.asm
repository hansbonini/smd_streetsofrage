; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016158: 016158-01619E (traced: reached by the static sweep)

sub_016158:
		btst.b  #$00,($FF18).w
		beq.s   loc_016168
		move.b  ($B830).w,d0
		jsr     sub_0162A4(pc)
loc_016168:
		btst.b  #$01,($FF18).w
		beq.s   loc_016178
		move.b  ($B8B0).w,d0
		jsr     sub_0162A4(pc)
loc_016178:
		jsr     sub_016234(pc)
		cmpi.b  #$13,$000A(a0)
		beq.s   loc_016186
		rts
loc_016186:
		btst.b  #$01,$0009(a0)
		beq.s   loc_016196
		subq.w  #$0008,$0010(a0)
		jmp     loc_017AAE(pc)
loc_016196:
		addq.w  #$0008,$0010(a0)
		jmp     loc_017AAE(pc)
