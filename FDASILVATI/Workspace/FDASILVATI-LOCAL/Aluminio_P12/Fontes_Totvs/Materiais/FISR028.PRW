#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "FWCOMMAND.CH"
//-------------------------------------------------------------------
/*/ {Protheus.doc} FISR028
Relatorio Conferencia Estorno Credito PIS/COFINS IPI

@author Flavio Luiz Vicco
@since 19/02/2016
@version 11.80
/*/
//-------------------------------------------------------------------
Function FISR028()
Local oReport
Local cMsgX1	:= ""
Local lContinua	:= .T.

Private cAliasNF := ""
Private cArqRel  := ""

If TRepInUse(.F.) //Verifica se relatorios personalizaveis esta disponivel
	If FindFunction("RetNFOri")
		AjustaSX1()
		If Pergunte("FISR028",.T.)
			cMsgX1 := VldSx1()
			If Len(Alltrim(cMsgX1)) > 0
				MsgAlert(cMsgX1)
				lContinua := .F.
			EndIf
			If lContinua
				oReport:=ReportDef("FISR028")
				oReport:PrintDialog()
			EndIf
		EndIf
	Else
		Alert("Atualizar patch do programa SIGACUS.PRW !!!")
	EndIf
Else
	Alert("Rotina disponível apenas em TReport (Relatório Personalizável).")
EndIf

//Limpeza de arquivos temporarios
If Select("REL")>0
	REL->(DbCloseArea())
	FErase(cArqRel+GetDBExtension())
	FErase(cArqRel+IndexExt())
	(cAliasNF)->(DbCloseArea())
EndIf

Return

//+------------------------------------------------------------------
//! Rotina para montagem dos dados do relatório.
//+------------------------------------------------------------------
Static Function ReportPrint(oReport)
Local oRelat1 := oReport:Section(1)
Local oRelat2 := oReport:Section(2)

oRelat1:Print()
oRelat2:Print()

Return

//+------------------------------------------------------------------
//! Função para criação da estrutura do relatório.
//+------------------------------------------------------------------
Static Function ReportDef(cPerg)
Local cTitle  := "Listagem Conferência Estorno de Crédito de ICMS, PIS/Cofins e IPI."
Local cHelp   := "Listagem dos documentos fiscais isentos para conferencia do estorno do credito de ICMS, PIS/Cofins e IPI."
Local oReport
Local oSection1
Local oSection2

//Criacao da tabela temporaria utlizada no relatorio
SelRelR028()

oReport := TReport():New("FISR028",cTitle,cPerg,{|oReport|ReportPrint(oReport)},cHelp)
oReport:SetLandscape()
oReport:HideParamPage()
oReport:ParamReadOnly(.T.)
oReport:DisableOrientation()

oSection1 := TRSection():New(oReport,"Notas Fiscais Vendas",{"REL"})
TRCell():New(oSection1,"PRODUTO"  ,"REL"   ,"Produto"	,,TamSX3("FT_PRODUTO")[1])
TRCell():New(oSection1,"DESC"     ,"REL"   ,"Descric"	,,TamSX3("B1_DESC"   )[1],,{|| Posicione("SB1",1,xFilial("SB1")+REL->PRODUTO,"B1_DESC")})
TRCell():New(oSection1,"NFISCAL"  ,"REL"   ,"Not.Fis"	,,TamSX3("FT_NFISCAL")[1])
TRCell():New(oSection1,"SERIE"    ,"REL"   ,"Serie"		,,TamSX3("FT_SERIE"  )[1])
TRCell():New(oSection1,"CLIEFOR"  ,"REL"   ,"Cliente"	,,TamSX3("FT_CLIEFOR")[1])
TRCell():New(oSection1,"LOJA"     ,"REL"   ,"Loja"		,,TamSX3("FT_LOJA"   )[1])
TRCell():New(oSection1,"QUANT"    ,"REL"   ,"Qtd."		,PesqPict("SD1","D1_QUANT"),TamSx3("D1_QUANT")[1])

oSection2 := TRSection():New(oReport,"Notas Fiscais Compras",{cAliasNF})
TRCell():New(oSection2,"D1_DOC"   ,cAliasNF,"Not.Fis"	,,TamSX3("D1_DOC"    )[1])
TRCell():New(oSection2,"D1_SERIE" ,cAliasNF,"Serie"		,,TamSX3("D1_SERIE"  )[1])
TRCell():New(oSection2,"PROD_PA"  ,cAliasNF,"Produto"	,,TamSX3("D1_COD"    )[1])
TRCell():New(oSection2,"DESC_PA"  ,cAliasNF,"Descric"	,,TamSX3("B1_DESC"   )[1],,{|| Posicione("SB1",1,xFilial("SB1")+(cAliasNF)->PROD_PA,"B1_DESC")})
TRCell():New(oSection2,"TIPO",cAliasNF,"Tipo"		,,6)
TRCell():New(oSection2,"PROD_COMP",cAliasNF,"Mat.Prima"	,,TamSX3("D1_COD"    )[1])
TRCell():New(oSection2,"DESC_COMP",cAliasNF,"Descric"	,,TamSX3("B1_DESC"   )[1],,{|| Posicione("SB1",1,xFilial("SB1")+(cAliasNF)->PROD_COMP,"B1_DESC")})
TRCell():New(oSection2,"QUANT"    ,cAliasNF,"Qtd.Uso"	,PesqPict("SD1","D1_QUANT" ),TamSx3("D1_QUANT" )[1])
TRCell():New(oSection2,"D1_VALICM",cAliasNF,"Vl.ICMS"	,PesqPict("SD1","D1_VALICM"),TamSx3("D1_VALICM")[1])
TRCell():New(oSection2,"D1_VALIPI",cAliasNF,"Vl.IPI."	,PesqPict("SD1","D1_VALIPI"),TamSx3("D1_VALIPI")[1])
TRCell():New(oSection2,"D1_VALIMP6",cAliasNF,"Vl.PIS"	,PesqPict("SD1","D1_VALIMP6"),TamSx3("D1_VALIMP6")[1])
TRCell():New(oSection2,"D1_VALIMP5",cAliasNF,"Vl.COF."	,PesqPict("SD1","D1_VALIMP5"),TamSx3("D1_VALIMP5")[1])

Return(oReport)

Static Function GetFil(aSelFil)
Local aAreaSM0	:= {}
Local aSM0		:= {}
Local nFil		:= 0

aAreaSM0 := SM0->(GetArea())
DbSelectArea("SM0")

//-------------------------------------------------------------------
//Irá preencher aSM0 somente com as filiais selecionadas pelo cliente
//-------------------------------------------------------------------
If Len(aSelFil)> 0
	SM0->(DbGoTop())
	If SM0->(MsSeek(cEmpAnt))
		Do While !SM0->(Eof())
			nFil := Ascan(aSelFil,{|x|AllTrim(x[2])==Alltrim(SM0->M0_CODFIL) .And. x[4] == SM0->M0_CGC})
			If nFil > 0 .And. aSelFil[nFil][1] .AND. cEmpAnt == SM0->M0_CODIGO
				Aadd(aSM0,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_FILIAL,SM0->M0_NOME,SM0->M0_CGC})
			EndIf
			SM0->(dbSkip())
		Enddo
	EndIf
	SM0->(RestArea(aAreaSM0))
EndIf

Return aSM0

//-------------------------------------------------------------------
//! Validacao datas (Pergunte)
//-------------------------------------------------------------------
Static Function VldSx1()
Local cMensagem	:= ""

If Empty(mv_par01) .Or. Empty(mv_par03)
	cMensagem	:= "É necessário informar data inicial."
ElseIf Empty(mv_par02) .Or. Empty(mv_par04)
	cMensagem	:= "É necessário informar data final."
ElseIf mv_par02 < mv_par01 .Or. mv_par04 < mv_par03
	cMensagem	:= "Data Final deverá ser maior que data inicial."
EndIf

Return cMensagem

//-------------------------------------------------------------------
//! Atualiza dicionario (Pergunte)
//-------------------------------------------------------------------
Static Function AjustaSX1()
Local aHelpPor := {}

// PutSX1(cGrupo  ,cOrdem,cPergunt                ,cPerSpa,cPerEng,cVar    ,cTipo,nTamanho            ,nDecimal,nPresel,cGSC,cValid,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02 ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor)
// ----- MV_PAR01 -> Data Inicial
aHelpPor := {"Informe a data inicial das vendas " ,"para geracao do relatorio."   }
PutSx1("FISR028","01" ,"Data Inicial Vendas?"     ,""     ,""     ,"mv_cha","D"  ,8                 ,0       ,1      ,"G" ,""    ,""    ,""     ,""   ,"mv_par01",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR02 -> Data final
aHelpPor := {"Informe a data final das vendas "   ,"para geracao do relatorio."   }
PutSx1("FISR028","02" ,"Data final Vendas?"       ,""     ,""     ,"mv_chb","D"  ,8                 ,0       ,1      ,"G" ,""    ,""    ,""     ,""   ,"mv_par02",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR03 -> Data Inicial
aHelpPor := {"Informe a data inicial das compras ","para geracao do relatorio."   }
PutSx1("FISR028","03" ,"Data Inicial Compras?"    ,""     ,""     ,"mv_chc","D"  ,8                 ,0       ,1      ,"G" ,""    ,""    ,""     ,""   ,"mv_par03",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR04 -> Data final
aHelpPor := {"Informe a data final das compras "  ,"para geracao do relatorio."   }
PutSx1("FISR028","04" ,"Data final Compras?"      ,""     ,""     ,"mv_chd","D"  ,8                 ,0       ,1      ,"G" ,""    ,""    ,""     ,""   ,"mv_par04",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR05 -> CFOP Saidas
aHelpPor := {"Indique CFOP de saídas que serão " ,"listados. Obs. separados por" ,"virgula (,). Exemplo 5101,5102" }
PutSx1("FISR028","05" ,"CFOP saídas?"             ,""     ,""     ,"mv_che","C"  ,99                ,0       ,2      ,"G" ,""    ,""    ,""     ,""   ,"mv_par05",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR06 -> Seleciona Filiais
aHelpPor := {"Selecione as filiais desejadas. "   ,"Se Não apenas a filial corrente ", "será listada."}
PutSx1("FISR028","06" ,"Seleciona filiais?"       ,""     ,""     ,"mv_chf","N"  ,1                 ,0       ,2      ,"C" ,""    ,""    ,""     ,""   ,"mv_par06","Sim" ,"Si"    ,"Yes"   ,""    ,"Nao"  ,"No"    ,"No"    ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR07 -> CST ICMS Saidas
aHelpPor := {"Indique CST ICMS que serão " ,"listados. Obs. separados por" ,"virgula (,). Exemplo 40,41" }
PutSx1("FISR028","07" ,"CST ICMS saídas?"             ,""     ,""     ,"mv_chg","C"  ,99                ,0       ,2      ,"G" ,""    ,""    ,""     ,""   ,"mv_par07",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR08 -> CST IPI Saidas
aHelpPor := {"Indique CST IPI que serão " ,"listados. Obs. separados por" ,"virgula (,). Exemplo 52,53" }
PutSx1("FISR028","08" ,"CST IPI saídas?"             ,""     ,""     ,"mv_chh","C"  ,99                ,0       ,2      ,"G" ,""    ,""    ,""     ,""   ,"mv_par08",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)

// ----- MV_PAR09 -> CST PIS/COF Saidas
aHelpPor := {"Indique CST PIS/COF que serão " ,"listados. Obs. separados por" ,"virgula (,). Exemplo 07,08" }
PutSx1("FISR028","09" ,"CST PIS/COF saídas?"             ,""     ,""     ,"mv_chi","C"  ,99                ,0       ,2      ,"G" ,""    ,""    ,""     ,""   ,"mv_par09",""    ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor)



Return Nil

//-------------------------------------------------------------------
//! Montagem arquivo temporario de processamento das saidas
//-------------------------------------------------------------------
Static Function MontaTrb()
Local aCampos := {;
{"PRODUTO"	,"C",TamSX3("FT_PRODUTO")[1],0},;
{"DESC"		,"C",TamSX3("B1_DESC"   )[1],0},;
{"NFISCAL"	,"C",TamSX3("FT_NFISCAL")[1],0},;
{"SERIE"	,"C",TamSX3("FT_SERIE"  )[1],0},;
{"ITEM"		,"C",TamSX3("FT_ITEM"   )[1],0},;
{"CLIEFOR"	,"C",TamSX3("FT_CLIEFOR")[1],0},;
{"LOJA"		,"C",TamSX3("FT_LOJA"   )[1],0},;
{"QUANT"	,"N",TamSX3("FT_QUANT"  )[1],2} }

If Select("REL")>0
	REL->(DbCloseArea())
EndIf

cArqRel := CriaTrab(aCampos)
dbUseArea(.F.,, cArqRel, "REL", .F., .F. )
IndRegua("REL",cArqRel,"PRODUTO+NFISCAL+SERIE+ITEM+CLIEFOR+LOJA")

Return Nil

//-------------------------------------------------------------------
//! Processamento das vendas e das compras de materiais para producao
//-------------------------------------------------------------------
Static Function SelRelR028()
Local aAreaSM0	:= 	SM0->(GetArea())
Local nContFil	:= 	0
Local nX			:=	0
Local nPosAprod	:= 	0
Local nVlEstICM	:=	0 	
Local nVlEstIPI 	:=	0
Local nVlEstPIS	:=	0
Local nVlEstCOF	:=	0
Local nQuant		:= 	0
Local aSelFil		:= {}
Local aFil			:= {}
Local aLisFil   	:= {}
Local aProdutos 	:= {}
Local aProdComp	:= {}
Local cFilDe		:= ""
Local cFilAte		:= ""
Local bWhileSM0	:=	{||!SM0->(Eof()) .And. ((!1 ==MV_PAR02 .And. cEmpAnt==SM0->M0_CODIGO .And. FWGETCODFILIAL<=cFilAte) .Or. (1 ==MV_PAR02 .And. Len(aLisFil)>0 .And. cEmpAnt==SM0->M0_CODIGO))}
Local dDtIni		:= mv_par01
Local dDtFim		:= mv_par02
Local dDtIniCom	:= mv_par03
Local dDtFimCom	:= mv_par04
Local cCfSaid		:= StrTran(AllTrim(mv_par05),",","','")
Local cCstIcm		:= StrTran(AllTrim(mv_par07),",","','")
Local cCstIPI		:= StrTran(AllTrim(mv_par08),",","','")
Local cCstPC		:= StrTran(AllTrim(mv_par09),",","','")
Local aCpoSD1		:= {}// Campos da SD1 que serao listados no arquivo de trabalho
Local cWhere		:=	""
Local cQueryCST	:=	""
Local cTcGetDb	:= TcGetDb()

MontaTrb()

If mv_par06 == 1
	aSelFil := MatFilCalc( .T. )
Else
	aSelFil := {{.T.,cFilAnt,SM0->M0_FILIAL,SM0->M0_CGC,SM0->M0_INSC,SM0->M0_TEL}}
EndIf
aFil := GetFil(aSelFil)

If Len(aFil) ==0
	MsgAlert("Nenhuma filial foi selecionada, o processamento não será realizado.")
Else
	cAliasQry := GetNextAlias()
	If cTcGetDb == 'MSSQL'
		cQueryCST	+=  "% SUBSTRING(SFT.FT_CLASFIS,2,2) IN ('"+%Exp:cCstIcm%+"')%"
	Else
		cQueryCST	+=  "% SUBSTR(SFT.FT_CLASFIS,2,2) IN ('"+%Exp:cCstIcm%+"')%"
	EndIf
	For nContFil := 1 To Len(aFil)
		SM0->(MsSeek (aFil[nContFil][1]+aFil[nContFil][2], .T.))	//Pego a filial mais proxima
		cFilAnt := FWGETCODFILIAL
		BeginSql Alias cAliasQry
			COLUMN FT_ENTRADA AS DATE
			SELECT
				SFT.FT_PRODUTO,
				SFT.FT_NFISCAL,
				SFT.FT_SERIE,
				SFT.FT_ITEM,
				SFT.FT_CLIEFOR,
				SFT.FT_LOJA,
				SFT.FT_QUANT,
				SFT.FT_CLASFIS,
				SFT.FT_CTIPI,
				SFT.FT_CSTPIS,
				SFT.FT_CSTCOF
			FROM
				%table:SFT% SFT
			WHERE
				SFT.FT_FILIAL   = %xFilial:SFT% AND
				SFT.FT_DTCANC   = '        ' AND
				SFT.FT_ENTRADA >= %Exp:mv_par01% 	AND
				SFT.FT_ENTRADA <= %Exp:mv_par02% AND
				SFT.FT_CFOP    IN (%Exp:cCfSaid%) 	AND
				(%Exp:cQueryCST%	OR
				SFT.FT_CTIPI	 IN (%Exp:cCstIPI%)	OR
				SFT.FT_CSTPIS	 IN (%Exp:cCstPC%))	AND
				SFT.FT_TIPOMOV  = 'S' AND
				SFT.%NotDel%
			ORDER BY
				FT_PRODUTO,FT_NFISCAL,FT_SERIE,FT_ITEM,FT_CLIEFOR,FT_LOJA
		EndSql
		//--
		Do While !(cAliasQry)->(Eof())
			IF !REL->(MsSeek((cAliasQry)->(FT_PRODUTO+FT_NFISCAL+FT_SERIE+FT_ITEM+FT_CLIEFOR+FT_LOJA)))
					nPosAprod := aScan(aProdutos,{|x|x==(cAliasQry)->FT_PRODUTO})
				If nPosAprod == 0
					aAdd(aProdutos,(cAliasQry)->FT_PRODUTO)
					aAdd(aProdComp,{(cAliasQry)->FT_PRODUTO, (cAliasQry)->FT_QUANT, (cAliasQry)->FT_CLASFIS,(cAliasQry)->FT_CTIPI,(cAliasQry)->FT_CSTPIS})
				Else
					aProdComp[nPosAprod][2] += (cAliasQry)->FT_QUANT
				EndIf
				Reclock("REL",.T.)
				REL->PRODUTO	:= (cAliasQry)->FT_PRODUTO
				REL->NFISCAL	:= (cAliasQry)->FT_NFISCAL
				REL->SERIE		:= (cAliasQry)->FT_SERIE
				REL->ITEM		:= (cAliasQry)->FT_ITEM
				REL->CLIEFOR	:= (cAliasQry)->FT_CLIEFOR
				REL->LOJA		:= (cAliasQry)->FT_LOJA
				REL->QUANT		:= (cAliasQry)->FT_QUANT
				MsUnLock()
			EndIf			
			(cAliasQry)->(DbSkip())
		EndDo
		dbSelectArea(cAliasQry)
		dbCloseArea()
	Next nContFil
	RestArea (aAreaSM0)
	cFilAnt := FWGETCODFILIAL
	REL->(DbGotop())
	//--
	aCpoSD1 := {"D1_VALICM","D1_VALIPI","D1_VALIMP6","D1_VALIMP5"}
	cAliasNF := RetNFOri(dDtIni,dDtFim,dDtIniCom,dDtFimCom,aProdutos,aCpoSD1,.T.) 
	(cAliasNF)->(DbGotop())	
EndIf

	For nX := 1 to Len(aProdComp)
		(cAliasNF)->(DbGoTop())
		If (cAliasNF)->(DbSeek(aProdComp[nX][1])) .And. EmPty((cAliasNF)->PROD_COMP)
			Reclock(cAliasNF,.F.)
			
			If (cAliasNF)->PROD_PA == aProdComp[nX][1] .And. EmPty((cAliasNF)->PROD_COMP) 
					
					nVlEstICM 	:=	((cAliasNF)->D1_VALICM	/ 	(cAliasNF)->QUANT) * aProdComp[nX][2]
					nVlEstIPI 	:=	((cAliasNF)->D1_VALIPI	/	(cAliasNF)->QUANT) * aProdComp[nX][2]
					nVlEstPIS	:=	((cAliasNF)->D1_VALIMP6	/	(cAliasNF)->QUANT) * aProdComp[nX][2]
					nVlEstCOF	:=	((cAliasNF)->D1_VALIMP5	/	(cAliasNF)->QUANT) * aProdComp[nX][2]
				
					(cAliasNF)->QUANT			:=	aProdComp[nX][2]
					If SubStr(aProdComp[nX][3],2,2) $ cCstIcm .And. !Empty(cCstIcm)
						(cAliasNF)->D1_VALICM	:=	nVlEstICM
					Else
						(cAliasNF)->D1_VALICM 	:= 	0
					EndIf
					If aProdComp[nX][4] $ cCstIPI .And. !Empty(cCstIPI)
						(cAliasNF)->D1_VALIPI	:=	nVlEstIPI
					Else
						(cAliasNF)->D1_VALIPI	:=	0
					EndIf
					If aProdComp[nX][5]  $ cCstPC .And. !Empty(cCstPC)
						(cAliasNF)->D1_VALIMP6	:=	nVlEstPIS
						(cAliasNF)->D1_VALIMP5	:=	nVlEstCOF
					Else
						(cAliasNF)->D1_VALIMP6	:=	0
						(cAliasNF)->D1_VALIMP5	:=	0						
					EndIf
			(cAliasNF)->(MsUnLock())	
			EndIf			
		EndIf		
	Next
	
Return Nil
