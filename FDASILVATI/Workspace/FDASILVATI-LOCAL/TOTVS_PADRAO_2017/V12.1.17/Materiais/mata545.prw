#INCLUDE "MATA545.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static aFreteP := {}
Static lDV9TIPCAR //-- TMS10R134 - Campo Modelo da Carga

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATA545   ºAutor  ³Vendas Clientes     º Data ³  31/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Pauta de Frete.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFAT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MATA545()

Local oMBrowse	:= Nil

Private aRotina := MenuDef()

If ValType(lDV9TIPCAR) == "U"
	lDV9TIPCAR := DV9->(ColumnPos("DV9_TIPCAR")) > 0
EndIf

dbSelectArea("DV9")
If lDV9TIPCAR
	dbSetOrder(2) //DV9_FILIAL+STR(DV9_KM,7,0)+DV9_TIPCAR
Else
	dbSetOrder(1) //DV9_FILIAL+DV9_TARIFA
EndIf

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("DV9")
oBrowse:SetMenuDef("MATA545")
oBrowse:SetDescription(STR0001) //"Cadastro de Pauta de Frete"
oBrowse:Activate()

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Vendas Clientes     º Data ³  31/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina usada para realizar manuetenção na tabela DV9.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA545                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE "Pesquisar"  ACTION "PesqBrw"         OPERATION 1 ACCESS 0
ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.MATA545" OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.MATA545" OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.MATA545" OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.MATA545" OPERATION 5 ACCESS 0
Return (aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ModelDef  ºAutor  ³Vendas Clientes     º Data ³  31/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o modelo de dados em MVC                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA545                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModelDef()

Local oModel := Nil
Local oStruDV91 := FWFormStruct( 1, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_KM|"} )
Local oStruDV92 := FWFormStruct( 1, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|"} )

If ValType(lDV9TIPCAR) == "U"
	lDV9TIPCAR := DV9->(ColumnPos("DV9_TIPCAR")) > 0
EndIf
If DV9->(ColumnPos("DV9_UF")) > 0
	oStruDV92 := FWFormStruct( 1, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|DV9_UF|DV9_FAIXAP|DV9_UFERMS|DV9_PERUFE|"} )
Else
	oStruDV92 := FWFormStruct( 1, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|"} )
EndIf


oModel:= MpFormModel():New("MATA545", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/, /*Cancel*/)
oModel:SetDescription(STR0001) //"Cadastro de Pauta de Frete"

If lDV9TIPCAR
	oModel:AddFields("DV9MASTER",/*cOwner*/,oStruDV91, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	If DV9->(ColumnPos("DV9_UF")) > 0
		oModel:SetPrimaryKey( { "DV9_FILIAL", "DV9_TARIFA", "STR(DV9_KM,7,0)", "DV9_TIPCAR" } )
	Else
		oModel:SetPrimaryKey( { "DV9_FILIAL", "DV9_TARIFA", "STR(DV9_KM,7,0)", "DV9_TIPCAR" } )
	EndIf
	oModel:AddGrid("DV9DETAIL","DV9MASTER"/*cOwner*/,oStruDV92, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	oModel:SetRelation("DV9DETAIL",{ {"DV9_FILIAL", "xFilial('DV9')"}, {"DV9_KM", "DV9_KM"} }, DV9->(IndexKey()) ) 
	If DV9->(ColumnPos("DV9_UF")) > 0
		oModel:GetModel("DV9DETAIL"):SetUniqueLine({"DV9_TIPCAR","DV9_UF","DV9_FAIXAP"})
	Else
		oModel:GetModel("DV9DETAIL"):SetUniqueLine({"DV9_TIPCAR"})
	EndIf
Else
	oModel:AddFields("DV9MASTER",/*cOwner*/,oStruDV92, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	oModel:SetPrimaryKey( { "DV9_FILIAL", "DV9_TARIFA" } )
EndIf
Return(oModel)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewDef   ºAutor  ³Vendas Clientes     º Data ³  31/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a interface para cadastro de Componentes em MVC.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA545                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewDef()
Local oView     := Nil
Local oModel    := FwLoadModel("MATA545")
Local oStruDV91 := FWFormStruct( 2, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_KM|"} )
Local oStruDV92 := FWFormStruct( 2, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|"} )

If ValType(lDV9TIPCAR) == "U"
	lDV9TIPCAR := DV9->(ColumnPos("DV9_TIPCAR")) > 0
EndIf
If DV9->(ColumnPos("DV9_UF")) > 0
	oStruDV92 := FWFormStruct( 2, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|DV9_UF|DV9_FAIXAP|DV9_UFERMS|DV9_PERUFE|"} )
Else
	oStruDV92 := FWFormStruct( 2, "DV9", {|cCampo| AllTrim(cCampo)+"|" $ "DV9_TARIFA|DV9_TIPCAR|DV9_DESCAR|DV9_VALOR|DV9_TIPVAL|DV9_ICBASE|DV9_PERCEN|DV9_CARGAE|"} )
EndIf

oView:= FWFormView():New()
oView:SetModel(oModel)

If lDV9TIPCAR
	oView:AddField( "VIEW_DV91", oStruDV91, "DV9MASTER")
	oView:AddGrid ( "VIEW_DV92", oStruDV92, "DV9DETAIL")

	oView:CreateHorizontalBox("CABECALHO", 10)
	oView:CreateHorizontalBox("GRID"	 , 90)

	oView:SetOwnerView("VIEW_DV91", "CABECALHO")
	oView:SetOwnerView("VIEW_DV92", "GRID"     )
Else
	oView:AddField( "VIEW_DV91", oStruDV92, "DV9MASTER")

	oView:CreateHorizontalBox("CABECALHO", 100)

	oView:SetOwnerView("VIEW_DV91", "CABECALHO")
EndIf
	oView:AddIncrementField( 'VIEW_DV92', 'DV9_TARIFA' )
Return(oView)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A545Vld   ³ Autor ³Vendas Clientes        ³ Data ³07/09/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta funcao valida o campo Informado                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGATMS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A545Vld()
Local aAreaAnt  := GetArea()
Local oModel    := FWModelActive()
Local oModelDV9 := oModel:GetModel("DV9DETAIL")
Local nOpc      := oModel:GetOperation()
Local cVar      := If(!(Type("__ReadVar")=="U"),__ReadVar,"")
Local lRet      := .T.
Local cTipCar   := ""
Local cDesCar   := ""
Local nTarifa   := 0

If ValType(lDV9TIPCAR) == "U"
	lDV9TIPCAR := DV9->(ColumnPos("DV9_TIPCAR")) > 0
EndIf

If cVar == "M->DV9_KM"
	If nOpc == MODEL_OPERATION_INSERT // Se for inclusao
		If lDV9TIPCAR
			DV9->(dbSetOrder(2)) //DV9_FILIAL+STR(DV9_KM,7,0)+DV9_TIPCAR
			If DV9->(dbSeek(xFilial("DV9")+STR(FwFldGet("DV9_KM"),7,0)))
				lRet := .F.
			EndIf
		EndIf
	EndIf
ElseIf cVar == "M->DV9_TARIFA"
	nTarifa := Val(M->DV9_TARIFA)
	If nTarifa == 0
		nTarifa := 1
	EndIf
	M->DV9_TARIFA := StrZero(nTarifa,Len(DV9->DV9_TARIFA))
	oModelDV9:SetValue("DV9_TARIFA", M->DV9_TARIFA)
ElseIf cVar == "M->DV9_TIPCAR"
	cTipCar   := oModelDV9:GetValue("DV9_TIPCAR")
	cDesCar := Posicione("DB0",1,xFilial("DB0")+cTipCar,"DB0_DESMOD")
	If DB0->(EOF())
		lRet := .F.
	Else
		M->DV9_DESCAR := cDesCar
		oModelDV9:SetValue("DV9_DESCAR", cDesCar)
	EndIf
EndIf
RestArea(aAreaAnt)
Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³a545FreteP³ Autor ³Vendas Clientes        ³ Data ³07/09/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta funcao efetua o calculo do frete pauta.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Modelo da Carga                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGATMS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function a545FreteP(cTipCar, cEstOri)
Local aArea    := GetArea()
Local cAliasDV9:= "DV9"
Local aStruDV9 := {}
Local cQuery   := ""
Local nScan    := 0
Local nY       := 0
Local lDV9_UF  := DV9->(ColumnPos("DV9_UF")) > 0
Local nTonela  := M->C5_PBRUTO
Local cMoeda   := SuperGetMv("MV_UFERMS",.F.," ")
Local nUFERMS  := 0
Local nUFERMSPauta := 0
Local nPercUFERMS  := 0
Local nKm          := M->C5_KM

Default cTipCar:= ""
Default cEstOri:= ""

If ValType(lDV9TIPCAR) == "U"
	lDV9TIPCAR := DV9->(ColumnPos("DV9_TIPCAR")) > 0
EndIf

If ValType(aFreteP) == "A"
	M->C5_VLR_FRT := 0 //-- Var.mem. valor base icms pauta de frete
	If M->C5_KM > 0
		If Empty(aFreteP)
			If lDV9TIPCAR
				DV9->(dbSetOrder(2)) //DV9_FILIAL+STR(DV9_KM,7,0)+DV9_TIPCAR
			Else
				DV9->(dbSetOrder(1)) //DV9_FILIAL+DV9_TARIFA
			EndIf
			aStruDV9 := DV9->(dbStruct())
			cAliasDV9:= GetNextAlias()
			cQuery := "SELECT DV9.*,DV9.R_E_C_N_O_ DV9RECNO "
			cQuery += "FROM "+RetSqlName("DV9")+" DV9 "
			cQuery += "WHERE DV9.DV9_FILIAL='"+xFilial("DV9")+"' AND "
			cQuery += "DV9.D_E_L_E_T_=' ' "
			If lDV9_UF
				cQuery += " AND DV9_KM >= '" + alltrim(str(nKm)) + "'"
				cQuery += " AND DV9_UF = '" + cEstOri + "'" 
				cQuery += " AND DV9_TIPCAR = '" + cTipCar + "' AND DV9_ICBASE = '2' AND DV9_FAIXAP >= " + alltrim(str(nTonela))   
				cQuery += " ORDER BY DV9_KM, DV9_FAIXAP "
			Else
				cQuery += "ORDER BY "+SqlOrder(DV9->(IndexKey()))
			EndIf
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDV9,.T.,.T.)
			For nY := 1 To Len(aStruDV9)
				If aStruDV9[nY][2] <> "C"
					TcSetField(cAliasDV9,aStruDV9[nY][1],aStruDV9[nY][2],aStruDV9[nY][3],aStruDV9[nY][4])
				EndIf
			Next nY
			If lDV9_UF
				While (cAliasDV9)->(!Eof())
					aAdd(aFreteP,{(cAliasDV9)->DV9_KM     , ;  //1
									(cAliasDV9)->DV9RECNO   , ;  //2
									(cAliasDV9)->DV9_VALOR  , ;  //3
									(cAliasDV9)->DV9_TIPVAL , ;  //4
									(cAliasDV9)->DV9_ICBASE , ;  //5
									(cAliasDV9)->DV9_PERCEN , ;  //6
									(cAliasDV9)->DV9_CARGAE , ;  //7
									(cAliasDV9)->DV9_TIPCAR , ;  //8
									(cAliasDV9)->DV9_UF     , ;  //9
									(cAliasDV9)->DV9_FAIXAP , ;  //10 Faixa de Peso para a Pauta de Frete
									(cAliasDV9)->DV9_UFERMS , ;  //11 Indica se ira calcular o UFERMS do Estado do MS
									(cAliasDV9)->DV9_PERUFE } )  //12 Percentual para calculo com base na tabela de pauta de frete fornecida pela secretaria de fazenda do estado
					(cAliasDV9)->(dbSkip())
				EndDo
			Else
				While (cAliasDV9)->(!Eof())
					aAdd(aFreteP,{(cAliasDV9)->DV9_KM     , ;
									(cAliasDV9)->DV9RECNO   , ;
									(cAliasDV9)->DV9_VALOR  , ;
									(cAliasDV9)->DV9_TIPVAL , ;
									(cAliasDV9)->DV9_ICBASE , ;
									(cAliasDV9)->DV9_PERCEN , ;
									(cAliasDV9)->DV9_CARGAE , ;
									(cAliasDV9)->DV9_TIPCAR } )
					(cAliasDV9)->(dbSkip())
				EndDo
			EndIf
			(cAliasDV9)->(dbCloseArea())
			dbSelectArea("DV9")
		EndIf
		If lDV9_UF
			nScan := Ascan(aFreteP,{|x| x[1] >= M->C5_KM .And. x[5] == "2" .And. x[8] == cTipCar .And. x[9] == cEstOri .And. x[10] >= nTonela})
			If nScan > 0
				If !Empty(cMoeda)
					dbSelectArea("SM2")
					SM2->(DbSetOrder(1))
					If SM2->(MsSeek(dtos(dDataBase)))
						nUFERMS :=	&('SM2->M2_MOEDA'+cMoeda) // Valor informado no cadastro de moeda, com base no site da SEFAZ do estado do MS
						If aFreteP[nScan][11] == '2'
							nPercUFERMS  := aFreteP[nScan][12]
							nUFERMSPauta := aFreteP[nScan][3]
							nUFERMSPauta := nUFERMSPauta * (nPercUFERMS / 100) * nUFERMS
						EndIf
					EndIf
				EndIf
			EndIf
		Else
			nScan := Ascan(aFreteP,{|x| x[1] >= M->C5_KM .And. x[5] == "2" .And. x[8] == cTipCar })		
		EndIf
		If nScan > 0
			If lDV9_UF
				If nUFERMSPauta <> 0
					M->C5_VLR_FRT := NoRound(						nUFERMSPauta ,TamSX3("C5_VLR_FRT")[2])
				Else
					M->C5_VLR_FRT := NoRound(						aFreteP[nScan][3] ,TamSX3("C5_VLR_FRT")[2])
				EndIf
			Else
				Do Case
					Case aFreteP[nScan][4] == "1"
						M->C5_VLR_FRT := NoRound((M->C5_PBRUTO/1000)*	aFreteP[nScan][3] ,TamSX3("C5_VLR_FRT")[2])
					Case aFreteP[nScan][4] == "1"
						M->C5_VLR_FRT := NoRound((M->C5_PBRUTO      *	aFreteP[nScan][3]),TamSX3("C5_VLR_FRT")[2])
					Case aFreteP[nScan][4] == "2"
						M->C5_VLR_FRT := NoRound(						aFreteP[nScan][3] ,TamSX3("C5_VLR_FRT")[2])
				EndCase
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return Nil
