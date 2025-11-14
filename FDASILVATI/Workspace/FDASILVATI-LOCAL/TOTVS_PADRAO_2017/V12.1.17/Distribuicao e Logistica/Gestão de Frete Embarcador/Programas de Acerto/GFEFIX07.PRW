#INCLUDE "PROTHEUS.CH"

/*-------------------------------------------------------------------
{Protheus.doc} GFEFIX07

Atribui as datas de criação das negociações que estiverem em branco com a data de criação da tabela de frete.
Caso alguma tabela de frete não possuir data de criação, esta será alterada para 01/01/2013

@author Israel A. Possoli
@since 01/08/203
@version 1.0
-------------------------------------------------------------------*/
Function GFEFIX07()
	If MsgYesNo( "Este programa de acerto tem por objetivo atribuir todas as datas de criação das negociações que estiverem em branco com a data de criação da tabela de frete. Caso alguma tabela de frete não possuir data de criação, esta será alterada para 01/01/2013. " + CRLF + CRLF + "Deseja continuar?", "Frete Embarcador - Programa de Acerto - GFEFIX07")
		dbSelectArea("GVA")
		dbSetOrder(1)
		dbGoTop()
		While !GVA->( Eof() )
			If Empty(GVA->GVA_DTCRIA)
				RecLock("GVA", .F.)
				GVA->GVA_DTCRIA := StoD("20130101")
				GVA->GVA_HRCRIA := "00:00"
				MsUnLock("GVA")
			EndIf

			dbSelectArea("GV9")
			dbSetOrder(1)
			dbSeek(GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB)
			While !GV9->( Eof() ) .AND.             ;
				   GV9->GV9_FILIAL == GVA->GVA_FILIAL .AND. ;
				   GV9->GV9_CDEMIT == GVA->GVA_CDEMIT .AND. ;
				   GV9->GV9_NRTAB  == GVA->GVA_NRTAB

				If Empty(GV9->GV9_DTCRIA)
					RecLock("GV9", .F.)
					GV9->GV9_DTCRIA := GVA->GVA_DTCRIA
					GV9->GV9_HRCRIA := GVA->GVA_HRCRIA
					MsUnLock("GV9")
				EndIf

				GV9->( dbSkip() )
			EndDo

			GVA->( dbSkip() )
		EndDo

		Help( ,, 'HELP',, "Processo finalizado.", 1, 0)
	EndIf
Return