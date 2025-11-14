#include "rwmake.ch"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA040ALT ³ Autor ³ Jose Francisco                ³ Data ³ 04.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o arq. de divergencias.	          ³±±
±±³          ³ Na Alteracao de titulos de NCC quando existir                      ³±±
±±³          ³ registro no arquivo SZD altera a solucao                           ³±±
±±³          ³ e quando nao existir cria rergistro no SZD                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFin							                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³Chamado | Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³22/06/10³ 199252 |Não permite gerar divergencia com prefixo = REB ³±±
±±³            ³        ³        |e ACC                                           ³±±
±±³Michele     ³29/06/11³ 214687 |Alteração na gravação da database no campo      ³±±
±±³            ³        ³        |ZD_DTVENC em vez do campo ZD_DATA .             ³±±
±±³Fernando    ³07/11/12³ 256491 |Substituicao da funcao CUSUARIO por CUSERNAME   ³±±
±±³Cristiane   ³13/09/13³ 279979 |Gravar o grupo de aprovador no campo ZD_A_GAPR  ³±±
±±³Alex Borges ³01/10/14³ 306219 |Para NCC cujo a NF entrada seja Formulario propr.±±
±±³            ³        ³        |nao gera divergencia.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA040ALT()

_aArea    := GetArea()

DbSelectArea("SE1")
_aAreaSE1   := GetArea()

DbSelectArea("SZD")
_aAreaSZD   := GetArea()

If Altera
	If GetNewPar("CE_CTRDNCC","N") == "S"
*--------------------------------------*
* J.Francisco em 22/06/10 *
*--------------------------------------*
       If SE1->E1_TIPO $ "NCC" .and. !SE1->E1_PREFIXO$"REB,ACC"
*--------------------------------------*
 			DbSelectArea("SZD")
			DbSetOrder(3)
			If DbSeek(xFilial("SZD") + SE1->E1_NUM + SE1->E1_PREFIXO + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CLIENTE + SE1->E1_LOJA)
				RecLock("SZD",.f.)
				SZD->ZD_DTVENC  := dDataBase  //MICHELE - 29/06/11                
				//SZD->ZD_USUAR   := SubStr(CUSUARIO,7,10)
				SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,10)) //Fernando Avelar - CH 256491 - 07/11/12				
				SZD->ZD_SOLUCAO := ltrim(M->E1_HIST)
				MsUnlock()
			else
				//Alex Borges - 01/10/14 - Chamado 306219 
				lContinua := .T.
				
				//Identifica o documento de entrada - Alex Borges - 01/10/14 - Chamado 306219 
				dbSelectArea("SF1")
				dbSetOrder(1)
				If dbSeek(xFilial("SF1")+M->E1_NUM+M->E1_PREFIXO+M->E1_CLIENTE+M->E1_LOJA)
					If SF1->F1_TIPO == "D" .AND. SF1->F1_FORMUL = 'S' .AND. !EMPTY(SF1->F1_DUPL)
						// Caso for formulario próprio nao gera divergencia
						lContinua := .F.
					EndIf 
				EndIF
				
				If lContinua
					if !empty(M->E1_HIST)
						RecLock("SZD",.t.)
						SZD->ZD_FILIAL  := xFilial("SZD")
						SZD->ZD_NUM     := M->E1_NUM
						SZD->ZD_SERIE   := M->E1_PREFIXO
						SZD->ZD_FORNECE := M->E1_CLIENTE
						SZD->ZD_LOJA    := M->E1_LOJA
						SZD->ZD_PARCELA := M->E1_PARCELA
						SZD->ZD_TIPO    := M->E1_TIPO
						SZD->ZD_NREDUZ  := M->E1_NOMCLI
						SZD->ZD_DIVERG  := "6"
						SZD->ZD_VALOR   := M->E1_VALOR
	   					//SZD->ZD_SOLICIT := SubStr(CUSUARIO,7,10)
						SZD->ZD_SOLICIT := ALLTRIM(SUBSTR(CUSERNAME,1,10)) //Fernando Avelar - CH 256491 - 07/11/12
	   					SZD->ZD_DTVENC  := dDataBase   //MICHELE - 29/06/11
	   					//SZD->ZD_USUAR   := SubStr(CUSUARIO,7,10)
						SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,10)) //Fernando Avelar - CH 256491 - 07/11/12
	   					SZD->ZD_SOLUCAO := ltrim(M->E1_HIST)
						SZD->ZD_A_GAPR := "000001"// Cristiane 13/09/2013
						M->E1_A_DIVER  := "S"
						ALERT("Foi gerada uma divergencia.")
					EndIf
				Endif
			Endif
			
		Endif
	Endif
Endif


DbSelectArea("SZD")
RestArea(_aAreaSZD)

DbSelectArea("SE1")
RestArea(_aAreaSE1)

RestArea(_aArea)

Return(.T.)
