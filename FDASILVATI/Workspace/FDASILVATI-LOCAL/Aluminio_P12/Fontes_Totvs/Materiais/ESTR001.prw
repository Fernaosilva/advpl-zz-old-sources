#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'ESTR001.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTR001()
Relatorio de Contagem de inventario
@author jose.eulalio
@since 19/01/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTR001()
Local lEsta003	:= IsInCallStack("ESTA003")
Local cCodinv		:= mv_par01
Local cPlanil		:= mv_par02

If Pergunte("ESTR001" , !lEsta003)
	If !(Empty(mv_par01)) .And. !(Empty(mv_par02))
		oReport:= ReportDef()
		oReport:PrintDialog()
	Else
		Help( ,, 'EST001PAR',, "Selecione um Código de Inventário válido." , 1, 0 ) //"Selecione um Código de Inventário válido."
	EndIf
EndIf

If lEsta003
	oReport	:= ReportDef()
	mv_par01	:= cCodinv
	mv_par02	:= cPlanil
	oReport:PrintDialog()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef()
Relatorio de Contagem de inventario
@author jose.eulalio
@since 19/01/2016
@version 1.0
@return oReport
/*/
//-------------------------------------------------------------------
Static Function ReportDef()

Local cRelat	:= "ESTR001"

//			Criacao do componente de impressao
//			TReport():New(	Nome do relatorio	,
//								Titulo,
//								Pergunte,
//								Bloco de codigo que sera executado na confirmacao da impressao,
//								Descricao)  
oReport :=	TReport():New(	cRelat,;
								STR0001,; //"Relatório de Planilha de contagem de itens"
								cRelat,;
								{|oReport| ReportPrint(oReport)},;
								STR0001) //"Relatório de Planilha de contagem de itens"
oReport:ShowHeader()
oReport:HideParamPage()
oReport:SetDevice(1) 			// Arquivo
oReport:SetFile(cRelat)
oReport:SetLineHeight(75)
oReport:SetTotalInLine(.F.)
oReport:SetLeftMargin(5)

oReport:nFontBody := 9
oReport:cFontBody := "Arial"

oSection1:= TRSection():New(oReport,OemToAnsi(STR0001), {"IN4"})
oSection1:SetLineStyle()
oSection1:SetAutoSize(.T.)

TRCell():New(oSection1,"IN4_FILIAL" ,"IN4",STR0002	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Filial"
TRCell():New(oSection1,"IN4_CODINV" ,"IN4",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nro. Inventario"
TRCell():New(oSection1,"IN4_PLANIL" ,"IN4",STR0004	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Planilha"
TRCell():New(oSection1,"IN4_DTREF"  ,"IN4",STR0005  	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Referência"
TRCell():New(oSection1,"IN4_CODOPE"  ,"IN4","Operador"  	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Referência"
//TRCell():New(oSection1,"INE_CODCON" ,"INE",STR0006	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cod. Contagem"

oSection2:= TRSection():New(oSection1,"Itens",{"IN4","IN4","SB1"},)
oSection2:SetAutoSize(.T.)
                                                                           
TRCell():New(oSection2,"IN4_CODPRO"	,"IN4",STR0007	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cod. Prod"
TRCell():New(oSection2,"B1_DESC"		,"SB1",STR0008	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Desc.Prod"
TRCell():New(oSection2,"IN4_LOCAL"		,"IN4",STR0009	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Armazem"	
TRCell():New(oSection2,"IN4_LOTECT"	,"IN4",STR0010	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Lote
TRCell():New(oSection2,"IN4_NUMLOT"	,"IN4",STR0011	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Sub-lote
TRCell():New(oSection2,"IN4_LOCALI"	,"IN4",STR0012	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Endereço
TRCell():New(oSection2,"IN4_NUMSER" 	,"IN4",STR0013	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Num.Série
TRCell():New(oSection2,"cLinha1"		,"IN4",STR0014	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Qtd.Contada
TRCell():New(oSection2,"cLinha2"		,"IN4",STR0015	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Qtd.Batida"


oSection3:= TRSection():New(oSection1,STR0016,,) //"Itens não listados"
oSection3:SetAutoSize(.T.)

TRCell():New(oSection3,"IN4_CODPRO"	,"IN4",STR0007	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cod. Prod"
TRCell():New(oSection3,"B1_DESC"		,"SB1",STR0008	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Desc.Prod"
TRCell():New(oSection3,"IN4_LOCAL"		,"IN4",STR0009	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Armazem"	
TRCell():New(oSection3,"IN4_LOTECT"	,"IN4",STR0010	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Lote
TRCell():New(oSection3,"IN4_NUMLOT"	,"IN4",STR0011	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Sub-lote
TRCell():New(oSection3,"IN4_LOCALI"	,"IN4",STR0012	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Endereço
TRCell():New(oSection3,"IN4_NUMSER" 	,"IN4",STR0013	,/*Picture*/,	 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Num.Série
TRCell():New(oSection3,"cLinha1"		,"IN4",STR0014	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Qtd.Contada
TRCell():New(oSection3,"cLinha2"		,"IN4",STR0015	,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Qtd.Batida"


Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint()
Relatorio de Contagem de inventario
@author jose.eulalio
@since 19/01/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local cCodInv		:= MV_PAR01
Local cPlanil 	:= MV_PAR03
Local cQuebra		:= ""
Local cQryOpe		:= ""
Local cQryPlan		:= ""
Local cNextAlias	:= GetNextAlias()
Local dDtRefe 	:= MV_PAR02
Local nX			:= 0
Local oSection1	:= oReport:Section(1)
Local oSection2	:= oSection1:Section(1)
Local oSection3	:= oSection1:Section(2)
Local aDeAte		:= {}
Local lEsta003	:= IsInCallStack("ESTA003")

oSection2:BeginQuery()	

Pergunte("ESTR001OPE",!lEsta003)

If lEsta003
	aDeAte := EstxDeAte(AllTrim(MV_PAR003))
ElseIf !(Empty(MV_PAR01))
	aDeAte := EstxDeAte(AllTrim(MV_PAR01))
EndIf


cQuery := " SELECT	IN4_FILIAL, IN4_CODINV, IN4_DTREFE, "
cQuery += "	 		IN4_PLANIL, IN4_CODPRO, IN4_LOCAL,IN4_CODOPE, "
cQuery += " 			IN4_LOTECT, IN4_NUMLOT, IN4_LOCALI, IN4_NUMSER "
cQuery += " FROM " + RetSqlName("IN4")
cQuery += " WHERE		IN4_FILIAL =  '" + xFilial("IN4") + "' AND "
cQuery += "			IN4_CODINV =  '" + cCodInv + "' AND "
cQuery += "			IN4_DTREFE =  '" + DtoS(dDtRefe) + "' AND "
cQuery += "			IN4_PLANIL =  '" + cPlanil + "' AND "
cQuery += "			D_E_L_E_T_ = '' "

If Len(aDeAte) > 0

	cQuery += " 		AND ( "

	For nX := 1 To Len(aDeAte[1])
		
		If nX > 1
			cQuery += " OR " 
		EndIf
		
		cQuery += " IN4_CODOPE = '" + aDeAte[1][nX]  + "' "
		
	Next nX
	
	If Len(aDeAte) > 1
		For nX := 1 To Len(aDeAte[2])
			
			If nX > 1 .Or. !(Empty(aDeAte[1]))
				cQuery += " OR " 
			EndIf
			
			cQuery += " IN4_CODOPE BETWEEN '" + aDeAte[2][nX][1]  + "' AND '" + aDeAte[2][nX][2]  + "' " 
			
		Next nX
	EndIf
	
	cQuery += ") "
	
EndIf

cQuery += "   ORDER BY IN4_PLANIL, IN4_CODOPE,IN4_SEQUEN "

cQuery := ChangeQuery((cQuery))
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cNextAlias)


oSection2:EndQuery(/*Array com os parametros do tipo Range*/)

Count To nCount
(cNextAlias)->(dbGoTop())
oReport:SetMeter(nCount)

While !(cNextAlias)->(Eof())
	
	oReport:StartPage()
	
	If (cNextAlias)->(IN4_PLANIL,IN4_CODOPE) <> cQuebra
		//Cabeçalho
		oSection1:Init()
		cQryPlan := (cNextAlias)->(IN4_PLANIL)
		cQryOpe := (cNextAlias)->(IN4_CODOPE)
		cQuebra := (cNextAlias)->(IN4_PLANIL,IN4_CODOPE)
		oSection1:Cell("IN4_CODINV"):SetValue(cCodInv)
		oSection1:Cell("IN4_DTREF"):SetValue(MV_PAR02)
		oSection1:Cell("IN4_PLANIL"):SetValue(cQryPlan)
		oSection1:Cell("IN4_CODOPE"):SetValue(cQryOpe)
		oReport:SkipLine()
		oSection1:PrintLine()
		
		//Itens
		oReport:ThinLine()
		oReport:SkipLine()
		oReport:PrtCenter(STR0017) // "ITENS"
		
		oSection2:Init()
	EndIf

	Posicione("SB1", 1, xFilial("SB1") + (cNextAlias)->IN4_CODPRO, "B1_DESC")
	oSection2:Cell("cLinha1"):SetValue(Replicate("_",10))
	oSection2:Cell("cLinha2"):SetValue(Replicate("_",10))
	
	oReport:IncMeter()
	oSection2:PrintLine()
	//Cancelamento do relatório
	If oReport:Cancel()
		Exit
	EndIf	

	(cNextAlias)->(DbSkip())
	
	If (cNextAlias)->(IN4_PLANIL,IN4_CODOPE) <> cQuebra .Or. (cNextAlias)->(Eof())
	
		//"Itens não listados"
		oReport:ThinLine()
		oReport:SkipLine()
		oReport:PrtCenter(Upper("Itens não listados")) // "Itens não listados"
	
		oSection3:Init()
		For nX:= 1 to 10
	
			oSection3:Cell("IN4_CODPRO"	):SetValue(Replicate("_",TamSx3("IN4_CODPRO")[1]))
			oSection3:Cell("B1_DESC"		):SetValue(Replicate("_",TamSx3("B1_DESC")[1]))
			oSection3:Cell("IN4_LOCAL"	):SetValue(Replicate("_",TamSx3("IN4_LOCAL")[1]))
			oSection3:Cell("IN4_LOTECT"	):SetValue(Replicate("_",TamSx3("IN4_LOTECT")[1]))
			oSection3:Cell("IN4_NUMLOT"	):SetValue(Replicate("_",TamSx3("IN4_NUMLOT")[1]))
			oSection3:Cell("IN4_LOCALI"	):SetValue(Replicate("_",TamSx3("IN4_LOCALI")[1]))
			oSection3:Cell("IN4_NUMSER"	):SetValue(Replicate("_",TamSx3("IN4_NUMSER")[1]))
			oSection3:Cell("cLinha1"		):SetValue(Replicate("_",10))
			oSection3:Cell("cLinha2"		):SetValue(Replicate("_",10))
			
			oSection3:PrintLine()
			
			//Cancelamento do relatório
			If oReport:Cancel()
				Exit
			EndIf
			
		Next nX
	
		oReport:EndPage() // Finaliza a página
	
	EndIf

EndDo

oSection1:Finish()
oSection2:Finish()
oSection3:Finish()

(cNextAlias)->(DbGoTop())
If !(Empty((cNextAlias)->(IN4_CODINV))) .And. !lEsta003
	If MsgYesNo('Deseja iniciar estas contagens agora?','Iniciar Contagens')
		If !(Est03OK(cNextAlias))
			Help( ,, 'ESTR01NoCont',, "Ocorreu um erro no início das contagens. Confira na rotina Contagem do Inventário. " , 1, 0 ) //"Ocorreu um erro no início das contagens. Confira na rotina Contagem do Inventário. "
		EndIf
	EndIf
EndIf

Return
      


