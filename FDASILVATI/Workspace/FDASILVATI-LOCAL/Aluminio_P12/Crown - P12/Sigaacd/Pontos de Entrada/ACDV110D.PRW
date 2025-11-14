#include "apvt100.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ACDV110D ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 30/09/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada no programa de consulta de etiquetas que  ³±±
±±³          ³ adiciona informacoes do HFI  							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Chamado 325957                                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³12/01/18³Chamado 362811. P12. Correção Error.log ao    ³±±
±±³               ³        ³consultar por código de produto               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ACDV110D()

Local _aAreaAnt := GetArea()
Local _aAreaCB0 := CB0->(GetArea())
Local _aRetorno := ParamIxb[1]
Local _aCopia   := ParamIxb[1]
Local _cCodEtiq := ""
Local _cLocaliz := ""
Local _cArea    := ""

If Len(_aRetorno) > 0 .AND. CBRetTipo(_aRetorno[1,2]) = "01" //Por Etiqueta //Alex Borges - 12/01/18 - Chamado 362811

	_cCodEtiq := Alltrim(_aRetorno[1,2])
	_cLocaliz := Alltrim(_aRetorno[6,2])
	_cArea    := Alltrim(_aRetorno[10,2])

	If _cLocaliz == "HFI"
		
		dbSelectArea("PA2")
		dbSetOrder(1)
		If dbSeek( xFilial("PA2") + _cCodEtiq )

			//Insere as informacoes do HFI exatamente apos a linha do endereco
			_aRetorno := {}
			For _nI:=1 To Len(_aCopia)
				If _nI = 7
					aadd( _aRetorno,{ "Motivo HFI" , Alltrim(PA2->PA2_CODMOT) + " - " + Alltrim(Tabela("44",Alltrim(PA2->PA2_CODMOT),.F.)) })
					aadd( _aRetorno,{ "Obs. HFI"   , Alltrim(PA2->PA2_OBS) })
				EndIf
				aadd( _aRetorno , { _aCopia[_nI,1] , _aCopia[_nI,2] })
			Next
			
		EndIf
	
	ElseIf _cLocaliz == "RETR" .AND. _cArea == "R"

		dbSelectArea("PA1")
		dbSetOrder(2)
		If dbSeek( xFilial("PA1") + _cCodEtiq )	

			dbSelectArea("CB0")
			dbSetOrder(11)
			If dbSeek( xFilial("CB0") + PA1->PA1_OP )	
			
				//Insere as informacoes do RETRABALHO exatamente apos a linha do endereco
				_aRetorno := {}
				For _nI:=1 To Len(_aCopia)
					If _nI = 7
						aadd( _aRetorno,{ "Etiq. Saida"  , Alltrim(CB0->CB0_CODETI) })
						aadd( _aRetorno,{ "OP Etq Saida" , Alltrim(PA1->PA1_OP) })						
					EndIf
					aadd( _aRetorno , { _aCopia[_nI,1] , _aCopia[_nI,2] })
				Next
			
		
			EndIf
		
		EndIf
	
	EndIf

EndIf

RestArea(_aAreaCB0)
RestArea(_aAreaAnt)

Return _aRetorno