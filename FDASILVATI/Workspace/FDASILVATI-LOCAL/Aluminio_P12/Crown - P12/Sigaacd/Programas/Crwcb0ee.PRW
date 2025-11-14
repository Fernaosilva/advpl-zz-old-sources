#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWCB0ee ³ Autor ³ Eduardo Arcieri       ³ Data ³17/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada para Brownse de Exclusao de etiquetas nao distribu-³±±
±±³          ³ idas                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPCP/SigaEST                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³19/07/06³ Permite exluir a etiqueta caso o SD3 esteja es- ³±±
±±³			   ³        ³ tornado (D3_ESTORNO = "S")		  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Crwcb0ee()

SetPrvt("NOPC,ODLG1")

nOpc   := MsgNoYes("Confirma exclusao?","Confirmacao")
_bFlag := .F.
_cFil  := xFilial("SD3")

If nOpc
	
	DbSelectArea("SD3")
	DbOrderNickName("D3ETIQ")
	If DbSeek(xFilial("SD3") + ALLTRIM(CB0->CB0_CODETI) )
		
		If SD3->D3_ESTORNO = "S"
			
			While !Eof() .AND. ALLTRIM(SD3->D3_ETIQ) = ALLTRIM(CB0->CB0_CODETI) .AND. _cFil = SD3->D3_FILIAL
				If SD3->D3_ESTORNO = "S"
					_bFlag := .T.
					DbSkip()
				Else
					_bFlag := .F.
					Alert("Etiqueta "+CB0->CB0_CODETI+" Ja foi distribuida e apontada na producao, nao pode ser excluida por esta rotina, use a rotina de Estorno de Distribuicao e Estorno de Producao.")
					Exit
				Endif
			End
			
			If _bFlag
				dbSelectArea("SC2")
				dbSetOrder(1)
				If dbSeek(xFilial("SC2")+CB0->CB0_OP)
					Do While .T.
						If Reclock("SC2",.F.)
							SC2->C2_CRWQIMP := SC2->C2_CRWQIMP - CB0->CB0_QTDE
							MsUnlock()
							Exit
						Endif
					Enddo
					dbSelectArea("CB0")
					Do While .T.
						If Reclock("CB0",.F.)
							Delete
							MsUnlock()
							Exit
						Endif
					Enddo
				Else
					Alert("OP no. "+CB0->CB0_OP+" Nao encontrada, Etiqueta nao pode ser excluida !")
				Endif
			EndIf
			
		Else
			Alert("Etiqueta "+CB0->CB0_CODETI+" Ja foi distribuida e apontada na producao, nao pode ser excluida por esta rotina, use a rotina de Estorno de Distribuicao e Estorno de Producao.")
		EndIf
		
	Else

		dbSelectArea("SC2")
		dbSetOrder(1)
		If dbSeek(xFilial("SC2")+CB0->CB0_OP)
			Do While .T.
				If Reclock("SC2",.F.)
					SC2->C2_CRWQIMP := SC2->C2_CRWQIMP - CB0->CB0_QTDE
					MsUnlock()
					Exit
				Endif
			Enddo
			dbSelectArea("CB0")
			Do While .T.
				If Reclock("CB0",.F.)
					Delete
					MsUnlock()
					Exit
				Endif
			Enddo
		Else
			Alert("OP no. "+CB0->CB0_OP+" Nao encontrada, Etiqueta nao pode ser excluida !")
		Endif

	Endif

Endif

Return