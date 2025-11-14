#include "PROTHEUS.CH"                                 
#include "dbTree.ch"
#include "CONSOP.ch"
                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCONSOP    บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tracker para o acompanhamento de Produ็ใo.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParโmetrosณ cOP - Utilizado para realizar a consulta atrav้s de um regiบฑฑ
ฑฑบstro posicionado.                                                      บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function CONSOP(cOP)
Local cPerg		:= STR0001	//"TRACKOP"
Local cOPIni	:= ""
Local cOPFim	:= ""
Local cDtIni	:= STR0002	//"20010101"
Local cDtFim	:= STR0003	//"20990101"

Private oDlg
Private oPanelE
Private oPanelC
Private oGDOP
Private oGDApont  
Private oTree
Private aHdOP	 := {}
Private aHdApont := {}
Private aCols1   := {}
Private aSize    := MsAdvSize()

Atuahd("SC2",.F.)
Atuahd("SH6",.F.)

If Empty(cOP)
	Pergunte(cPerg,.T.)
	cOPIni	:= MV_PAR01
	cOPFim	:= MV_PAR02
	cDtIni	:= DTOS(MV_PAR03)
	cDtFim	:= DTOS(MV_PAR04)
Else
	cOPIni	:= cOP
	cOPFim	:= cOP
Endif


DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0004/*":: Consulta de Ordens de Produ็ใo ::"*/) FROM aSize[07],0 TO aSize[06],aSize[05] PIXEL

	oPanelE :=TPanel():New( 000, 000,STR0005/*"Ordem de Produ็ใo"*/ ,oDlg, , , , , , 130,000, .F.,.T. )  
	oPanelE :Align:= CONTROL_ALIGN_LEFT
	oTree   := DbTree():New(000,000,000,000,oPanelE,{|| Clktree(@oTree)},,.T.)
	oTree :Align:= CONTROL_ALIGN_ALLCLIENT
    
	oPanelC :=TPanel():New( 000, 000, ,oDlg, , , , , , 010, 45, .F.,.T. )
	oPanelC :Align:= CONTROL_ALIGN_ALLCLIENT
	oGDOP := MsNewGetDados():New(0,0,0,0,,,,,,,999,,,,oPanelC,aHdOP,aCols1)
	oGDOP:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGDOP:Hide()
	
	oGDApont := MsNewGetDados():New(0,0,0,0,,,,,,,999,,,,oPanelC,aHdApont,aCols1)
	oGDApont:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGDApont:Hide()
	
	AtuTree(@oTree,cOPIni,cOPFim,cDtIni,cDtFim)
			
ACTIVATE DIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,)) CENTERED

Return                                                                                                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATUAHD    บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Aheaders.                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Atuahd(cAlias)
Local nX
Local aFields	 := {}

If cAlias == "SH6"
	aFields := {"H6_OP","H6_PRODUTO","B1_DESC","H6_RECURSO","H6_QTDPROD","H6_QTDPERD","H6_DATAINI","H6_HORAINI","H6_DATAFIN","H6_HORAFIN","H6_TEMPO"}
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
	  If SX3->(DbSeek(aFields[nX]))
	    Aadd(aHdApont, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
	                     SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,,,})
	  Endif
	Next nX
Else
	aFields := {"C2_NUM","C2_ITEM","C2_SEQUEN","C2_PRODUTO","B1_DESC","C2_QUANT","C2_EMISSAO"}
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
	  If SX3->(DbSeek(aFields[nX]))
	    Aadd(aHdOP, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
	                     SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,,,})
	  Endif
	Next nX
Endif


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuLst    บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Acols.                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AtuLst(cAlias,cOP,cSubItem)
Local cQuery
Local cNum	:= SubStr(cOP,1,6)
Local cItem	:= SubStr(cOP,7,2)
Local cSeq	:= SubStr(cOP,9,3)

If cAlias == "SH6"

	cQuery := " Select *  " 
	CQuery += " From "+RetSqlName("SH6")+"  SH6 "
	CQuery += " Inner Join "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SH6.H6_PRODUTO "	
	CQuery += " Where H6_Filial = '"+xFilial(cAlias)+"' And "
	CQuery += " H6_OP='"+cOP+"' AND "
	CQuery += " H6_OPERAC='"+SubStr(cSubItem,1,2)+"' AND "
	CQuery += " SH6.D_E_L_E_T_ = '' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"TempSH6",.T.,.T.)
	TCSetField("TempSH6","H6_DATAINI","D",8,0)
	TCSetField("TempSH6","H6_DATAFIN","D",8,0)
	While TempSH6->(!EOF())
		Aadd(aCols1,{TempSH6->H6_OP,TempSH6->H6_PRODUTO,TempSH6->B1_DESC,TempSH6->H6_RECURSO,(TempSH6->H6_QTDPROD),(TempSH6->H6_QTDPERD),TempSH6->H6_DATAINI,TempSH6->H6_HORAINI,TempSH6->H6_DATAFIN,TempSH6->H6_HORAFIN,TempSH6->H6_TEMPO,.F.})
		TempSH6->(dbSkip())
	Enddo
		
	TempSH6->(dbCloseArea())           
Else
	cQuery := " Select *  " 
	CQuery += " From "+RetSqlName("SC2")+" SC2 "
	CQuery += " Inner Join "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SC2.C2_PRODUTO " 
	CQuery += " Where C2_Filial = '"+xFilial(cAlias)+"' And "
	CQuery += " C2_NUM = '"+cNum+"' And "
	CQuery += " C2_ITEM = '"+cItem+"' And "	
	cQuery += " C2_SEQUEN = '"+cSeq+"' And "
	CQuery += " SC2.D_E_L_E_T_ = '' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"TempSC2",.T.,.T.)
	TCSetField("TempSC2","C2_EMISSAO","D",8,0)
	
	While TempSC2->(!EOF())
		Aadd(aCols1,{TempSC2->C2_NUM,TempSC2->C2_ITEM,TempSC2->C2_SEQUEN,TempSC2->C2_PRODUTO,TempSC2->B1_DESC,(TempSC2->C2_QUANT),TempSC2->C2_EMISSAO,.F.})
		TempSC2->(dbSkip())
	Enddo
	TempSC2->(dbCloseArea())
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuTree   บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o DBTree.                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AtuTree(oTree,cOPIni,cOPFim,cDtIni,cDtFim)
Local cBmp1 	:= STR0006	//"PMSEDT3" 
Local nNivel1	:= 0
Local nNivel2	:= 0
Local aInfo		:= {}
Local cNumi		:= SubStr(cOPIni,1,6)
Local cItemi	:= SubStr(cOPIni,7,2)
Local cSeqi		:= SubStr(cOPIni,9,3)
Local cNumf		:= SubStr(cOPFim,1,6)
Local cItemf	:= SubStr(cOPFim,7,2)
Local cSeqf		:= SubStr(cOPFim,9,3)

oTree:Reset()

If Select("SC2Temp") > 0
	DbSelectArea("SC2Temp")
	DbCloseArea()
Endif 
 
cQuery := " Select *  " 
CQuery += " From "+RetSqlName("SC2")+" SC2 "
CQuery += " Where SC2.D_E_L_E_T_='' AND "
CQuery += " SC2.C2_FILIAL = '"+xFilial("SC2")+"' AND "
CQuery += " C2_NUM >= '"+cNumi+"' And "
CQuery += " C2_ITEM >= '"+cItemi+"' And "	
cQuery += " C2_SEQUEN >= '"+cSeqi+"' And "
CQuery += " C2_NUM <= '"+cNumf+"' And "
CQuery += " C2_ITEM <= '"+cItemf+"' And "	
cQuery += " C2_SEQUEN <= '"+cSeqf+"' And "
CQuery += " SC2.C2_EMISSAO >='"+cDtIni+"' AND "
CQuery += " SC2.C2_EMISSAO <='"+cDtFim+"' "
DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"SC2Temp",.T.,.T.)

While SC2Temp->(!EOF())
	nNivel1 += 1
	oTree:AddTree(SC2Temp->(C2_NUM+C2_ITEM+C2_SEQUEN)+Space(24),.T.,cBmp1,cBmp1,,,SC2Temp->(C2_NUM+C2_ITEM+C2_SEQUEN)) 
	If Select("SG2Temp") > 0
		DbSelectArea("SG2Temp")
		DbCloseArea()
	Endif 
	 
	cQuery := " Select *  " 
	CQuery += " From "+RetSqlName("SG2")+" SG2 "
	CQuery += " Where G2_PRODUTO = '"+SC2Temp->C2_PRODUTO+"' AND "
	CQuery += " G2_CODIGO = '"+SC2Temp->C2_ROTEIRO+"' AND "   
	CQuery += " G2_FILIAL = '"+xFilial("SG2")+"' AND "
	CQuery += " D_E_L_E_T_ ='' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"SG2Temp",.T.,.T.)
	
	While SG2Temp ->(!EOF())
   		aInfo := aClone(VerSit(SC2Temp->(C2_NUM+C2_ITEM+C2_SEQUEN),SG2Temp->G2_OPERAC,SC2Temp->C2_QUANT))
   		nNivel2 +=1
		oTree:AddTreeItem(SG2Temp->G2_OPERAC+' - '+Alltrim(SG2Temp->G2_DESCRI)+' - '+Alltrim(aInfo[1][2])+'/'+Alltrim(Transform(SC2Temp->C2_QUANT,Posicione("SX3", 2, "C2_QUANT","X3_PICTURE"))),aInfo[1][1],,SC2Temp->(C2_NUM+C2_ITEM+C2_SEQUEN)+'-'+SG2Temp->G2_OPERAC) 
		SG2Temp ->(DbSkip())
	Enddo
	SC2Temp ->(DbSkip())
    oTree:EndTree() 
	oTree:EndTree()
	nNivel2 :=1   
Enddo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVERSIT    บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica Status dos apontamentos.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerSit(cOp,cOperac,cQtd)
Local cImage
Local aRet	:={}

If Select("SH6Temp") > 0
	DbSelectArea("SH6Temp")
	DbCloseArea()
Endif 
	 
cQuery := " Select SUM(H6_QTDPROD) as Total  " 
CQuery += " From "+RetSqlName("SH6")+" SH6 "
CQuery += " Where H6_OP = '"+cOP+"' AND "
CQuery += " H6_OPERAC = '"+cOperac+"' AND "
CQuery += " D_E_L_E_T_ ='' "
DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"SH6Temp",.T.,.T.)

If SH6Temp ->(!EOF())
	If SH6Temp->Total < cQtd .And. SH6Temp->Total >0
		cImage := STR0007	//"PMSEDT2"
		Aadd(aRet,{cImage,Transform(SH6Temp->Total,Posicione("SX3", 2, "C2_QUANT","X3_PICTURE"))})	
	ElseIf SH6Temp->Total >= cQtd
		cImage := STR0006	//"PMSEDT3"
		Aadd(aRet,{cImage,Transform(SH6Temp->Total,Posicione("SX3", 2, "C2_QUANT","X3_PICTURE"))})		
	Else
		cImage := STR0008	//"PMSEDT1"
		Aadd(aRet,{cImage,Transform(0,Posicione("SX3", 2, "C2_QUANT","X3_PICTURE"))})
	Endif
Endif



Return aRet                                                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCLKTREE   บAutor  ณTotvs               บ Data ณ  11/29/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ A็ใo ao clicar na DBTree.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Clktree(oTree)

aCols1 := {}
oGDOP:ACOLS		:= {}
oGDApont:ACOLS	:= {}
IF oTree:Nivel()==1 
	AtuLst("SC2",oTree:GetCargo(),oTree:GetPrompt(.T.))
	oGDOP:ACOLS 	:= aClone(aCols1)	
	oGDOP:Refresh()
	oGDOP:ForceRefresh()
	oGDOP:Show()
	oGDApont:Hide()
Else	
	AtuLst("SH6",oTree:GetCargo(),oTree:GetPrompt(.T.))
	oGDApont:ACOLS 	:= aClone(aCols1)	
	oGDApont:Refresh()
	oGDApont:ForceRefresh()
	oGDApont:Show()
	oGDOP:Hide()
	
Endif


Return