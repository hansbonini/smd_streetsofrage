; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01703E: 01703E-01705C (traced: reached by the static sweep)

sub_01703E:
		subq.b  #$01,$0078(a0)
		bne.s   loc_017084
		bclr.b  #$00,$006A(a0)
		bne.s   loc_01700E
		jsr     sub_017B42(pc)
		cmpi.w  #$0014,$0050(a0)
		bcc.s   loc_0170C8
		moveq.l #$24,d0
		bra.s   loc_016FF0
