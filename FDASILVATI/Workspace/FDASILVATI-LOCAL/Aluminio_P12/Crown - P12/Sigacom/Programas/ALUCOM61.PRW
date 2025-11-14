#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM61  ³ Autor ³ Alex Borges          ³ Data ³ 11/02/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa que reenvia WF de aprovação de pedido de compra para³±±
±±³          ³ o aprovador que esta pendente.                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamado 315190		                 						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM61()

cCRWPed  := SPACE(06)

//Felipe - 19/03/13 - Substituicao dos comandos de tela conforme include Protheus.CH
DEFINE MSDIALOG oDlg Title "PEDIDO DE COMPRA" from 00,00 TO 100,250 pixel
@ 012,010 Say "Pedido de Compra..: " Size 50,07 Of oDlg Pixel
@ 012,070 Msget cCRWPed F3("SC7") Size 20,07 of oDlg Pixel //VALID MONTAF3()
DEFINE SBUTTON FROM 035,080 TYPE 1 ACTION ReenvWF(cCRWPed) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER


Return                                                            


Static Function ReenvWF(cNumPc) 

_aAtuAnt  := GetArea()
_aSC1Ant  := SC1->(GetArea())
_aSC3Ant  := SC3->(GetArea())
_aSC7Ant  := SC7->(GetArea())
_aSCRAnt  := SCR->(GetArea())
_aSALAnt  := SAL->(GetArea())

cNivel    := ""
cCodApr   := ""
cUserApr  := "" 
lFecha    := .T.
_lContAlc := GetNewPar("CE_CONTALC",.T.)
_cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))

dbSelectArea("SC7")
dbSetOrder(1)
If dbSeek(xFilial("SC7")+cNumPc)
	cGrpApr  := SC7->C7_APROV
Else
	MsgInfo("Este pedido de compra não Existe!")
	Return
EndIf

If !_lContAlc 
	MsgInfo("O Controle de alçada esta desabilitado, portanto não será enviado WF.")
	Return
EndIf

If cGrpApr $ _cGrpSX6
	MsgInfo("O grupo de aprovação "+cGrpApr+" do pedido não envia WF.")
	Return		
EndIf

cQuery := " SELECT DISTINCT CR_NIVEL " 
cQuery += "   FROM " + RetSqlName("SCR") 
cQuery += "  WHERE CR_FILIAL = '" + xFilial("SCR") + "' " 
cQuery += "    AND CR_NUM = '"+cNumPc+"'
cQuery += "    AND CR_STATUS = '02'
cQuery += "    AND D_E_L_E_T_ <> '*'

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBSCR",.T.,.T.)
	
dbSelectArea("TRBSCR")
TRBSCR->(dbGoTop())
If TRBSCR->(!Eof())
	cNivel := TRBSCR->CR_NIVEL
EndIf
TRBSCR->(dbCloseArea())

If cNivel = '01'
	U_ALUCOM44(1,cNumPc,cGrpApr,3)
Else 
	If cNivel = '02'
		cQuery1 := " SELECT DISTINCT CR_LIBAPRO, CR_USERLIB " 
		cQuery1 += "   FROM " + RetSqlName("SCR") 
		cQuery1 += "  WHERE CR_FILIAL = '" + xFilial("SCR") + "' " 
		cQuery1 += "    AND CR_NUM = '"+cNumPc+"'
		cQuery1 += "    AND CR_STATUS = '03'
		cQuery1 += "    AND D_E_L_E_T_ <> '*'
		
		cQuery1 := ChangeQuery(cQuery1)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery1),"TRBSCR1",.T.,.T.)
			
		dbSelectArea("TRBSCR1")
		TRBSCR1->(dbGoTop())
		If TRBSCR1->(!Eof())
			cCodApr  := TRBSCR1->CR_LIBAPRO
			cUserApr := TRBSCR1->CR_USERLIB
		EndIf
		TRBSCR1->(dbCloseArea())

		//Reposiciona SC7
		RestArea(_aSC7Ant)
		
		If !Empty(cCodApr)
			U_ALUCOM44(2,cNumPc,cGrpApr ,, cCodApr,cUserApr)
		Else
			Alert("Não foi possivel identificar o aprovador N1 deste pedido.") 
			lFecha := .F.
		EndIf
	Else
		MsgInfo("Este Pedido não esta pendente para aprovação!")
		lFecha := .F.
	EndIf
EndIf              

If lFecha
	oDlg:End()
EndIf


RestArea(_aSC1Ant)
RestArea(_aSC3Ant)
RestArea(_aSC7Ant)
RestArea(_aSCRAnt)
RestArea(_aSALAnt)
RestArea(_aAtuAnt)

Return