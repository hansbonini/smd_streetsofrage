; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0177E2: 0177E2-01781E (traced: reached by the static sweep)

sub_0177E2:
		subq.b  #$01,$0079(a0)
		beq.s   loc_0177FE
		move.w  $0028(a0),d0
		bmi.s   loc_0177FE
		cmpi.w  #$0050,d0
		blt.s   loc_0177FE
		subi.w  #$01F0,d0
		bge.s   loc_0177FE
		jmp     sub_017AB8(pc)
loc_0177FE:
		clr.b   $0074(a0)
		clr.b   $0067(a0)
		move.b  #$01,$0030(a0)
		lea     (SpriteMap_02EF62).l,a1
		move.w  $0008(a0),d0
		andi.w  #$0002,d0
		jmp     loc_017A34(pc)
