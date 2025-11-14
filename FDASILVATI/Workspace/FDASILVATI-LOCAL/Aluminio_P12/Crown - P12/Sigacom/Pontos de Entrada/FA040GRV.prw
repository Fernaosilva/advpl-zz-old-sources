#include "rwmake.ch"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA040GRV ³ Autor ³ Jose Francisco                ³ Data ³ 04.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o arq. de divergencias.	          ³±±
±±³          ³ Na Inclusao de titulos Manual de NCC sera gerado no 	              ³±±
±±³          ³ arquivo SZD um registro de divergencia com o            	          ³±±
±±³          ³ campo ZD_DIVERG = 6 	                                              ³±±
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
±±³Michele     ³29/06/11³ 214687 |Gravação da database no campo ZD_DTVENC em vez  ³±±
±±³            ³        ³        |do campo ZD_DATA                                ³±±
±±³Fernando    ³07/11/12³ 256491 |Substituicao da funcao CUSUARIO por CUSERNAME   ³±±
±±³Cristiane   ³13/09/13³ 279979 |Gravar o grupo de aprovador no campo ZD_A_GAPR  ³±±
±±³Alex Borges ³29/07/14³ 301935 |Projeto SEA II, Enviar WF de aprovação de NCC   ³±± 
±±³            ³        ³        |de rebates.                                     ³±±
±±³Alex Borges ³27/10/14³ 301935 |Projeto SEA II, Criacao de parametro para grupo ³±± 
±±³            ³        ³        |de aprovacao de rebates.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Programador ³ Amanda Silva Data 15/08/2017	³Chamado 364984 | Motivo da Alteracao	alteração  ³±±
			                      campo  CUSUARIO e CUSERNAME para 25 tipo NCC          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA040GRV()

Local _cHist := M->E1_HIST+SPACE (250-LEN(M->E1_HIST))

_aArea    := GetArea()

DbSelectArea("SE1")
_aAreaSE1   := GetArea()

DbSelectArea("SZD")
_aAreaSZD   := GetArea()

If Inclui
	If GetNewPar("CE_CTRDNCC","N") == "S"
*--------------------------------------*                                                              
* J.Francisco em 22/06/10 *
*--------------------------------------*
		 If SE1->E1_TIPO $ "NCC" .and. !SE1->E1_PREFIXO$"REB,ACC"
*--------------------------------------*
			If RecLock("SZD",.t.)
				SZD->ZD_FILIAL  := xFilial("SZD")
				SZD->ZD_NUM     := SE1->E1_NUM
				SZD->ZD_SERIE   := SE1->E1_PREFIXO
				SZD->ZD_FORNECE := SE1->E1_CLIENTE
				SZD->ZD_LOJA    := SE1->E1_LOJA
				SZD->ZD_PARCELA := SE1->E1_PARCELA
				SZD->ZD_TIPO    := SE1->E1_TIPO
				SZD->ZD_NREDUZ  := SE1->E1_NOMCLI
				SZD->ZD_DIVERG  := "6"
				SZD->ZD_VALOR   := SE1->E1_VALOR
				//SZD->ZD_SOLICIT := SubStr(CUSUARIO,7,25) // CH 364984 15/08/17 
				SZD->ZD_SOLICIT := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12 // // CH 364984 15/08/17 				
				//SZD->ZD_DATA    := dDataBase
				SZD->ZD_DTVENC  := dDataBase         //29/06/2011 - Michele Silva
				//SZD->ZD_USUAR   := SubStr(CUSUARIO,7,25) // CH 364984 15/08/17 
				SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12 // CH 364984 15/08/17 
				SZD->ZD_SOLUCAO := ltrim(SE1->E1_HIST)
				//SZD->ZD_A_GAPR := "000001"  // Cristiane 13/09/2013 		
				SZD->ZD_A_GAPR := GETMV("CE_GRPREB")  //Alex Borges - 27/10/2014 - Chamado 301935		
				MsUnlock()
			Endif
			If RecLock("SE1",.F.)
				SE1->E1_A_DIVER  := "S"
				MsUnlock()
			Endif  
			U_COM46APR(1,"01",,,,,.F.) // Alex Borges 29/07/2014 - Chamado 301935
			ALERT("Foi gerada uma divergencia.")
		Endif
	Endif

Endif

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
				SZD->ZD_DATA    := dDataBase
				//SZD->ZD_USUAR   := SubStr(CUSUARIO,7,25) // CH 364984 15/08/17 
				SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12 // // CH 364984 15/08/17 
				SZD->ZD_SOLUCAO := ltrim(SE1->E1_HIST)
				MsUnlock()
			else
				RecLock("SZD",.t.)
				SZD->ZD_FILIAL  := xFilial("SZD")
				SZD->ZD_NUM     := SE1->E1_NUM
				SZD->ZD_SERIE   := SE1->E1_PREFIXO
				SZD->ZD_FORNECE := SE1>E1_CLIENTE
				SZD->ZD_LOJA    := SE1>E1_LOJA
				SZD->ZD_PARCELA := SE1>E1_PARCELA
				SZD->ZD_TIPO    := SE1>E1_TIPO
				SZD->ZD_NREDUZ  := SE1->E1_NOMCLI
				SZD->ZD_DIVERG  := "6"
				SZD->ZD_VALOR   := SE1->E1_VALOR
				//SZD->ZD_SOLICIT := SubStr(CUSUARIO,7,25) // CH 364984 15/08/17 
				SZD->ZD_SOLICIT := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12 // CH 364984 15/08/17 
				SZD->ZD_DATA    := dDataBase				//Manter...
				SZD->ZD_DTVENC  := dDataBase                //Michele - 28/06/11  (ZD_DATA)
				//SZD->ZD_USUAR   := SubStr(CUSUARIO,7,25)// CH 364984 15/08/17 
				SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12 // CH 364984 15/08/17 
				SZD->ZD_SOLUCAO := ltrim(SE1->E1_HIST)
				//SZD->ZD_A_GAPR := "000001"   // Cristiane 13/09/2013				
				SZD->ZD_A_GAPR := GETMV("CE_GRPREB")  //Alex Borges - 27/10/2014 - Chamado 301935
				MsUnlock()
			Endif
			If RecLock("SE1",.F.)
				SE1->E1_A_DIVER  := "S"
				MsUnlock()
			Endif
			ALERT("Foi gerada uma divergencia.")
			
		Endif
	Endif
Endif


DbSelectArea("SZD")
RestArea(_aAreaSZD)

DbSelectArea("SE1")
RestArea(_aAreaSE1)

RestArea(_aArea)

Return()
