#INCLUDE "PROTHEUS.CH"   
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA332A.CH"
#DEFINE CABECALHO "D12SERVIC/D12DESSER/D12_CARGA/D12_MAPSEP"#DEFINE GRID "D12_TAREFA/D12DESTAR/D12_ATIVID/D12_DESATI/D12_RECHUM/D12NOMREC/D12_DATINI/D12_HORINI/D12_DATFIM/D12_HORFIM/D12_PRODUT/D12_LOTECT/D12_NUMLOT/D12_NUMSER/D12_DOC/D12_SERIE/D12_CLIFOR/D12_LOJA/D12_QTDMOV/D12_QTDMO2/D12_LOCORI/D12_ENDORI/D12_LOCDES/D12_ENDDES"
#DEFINE WMSA332A01 "WMSA332A01"
#DEFINE WMSA332A02 "WMSA332A02"
#DEFINE WMSA332A03 "WMSA332A03"
#DEFINE WMSA332A04 "WMSA332A04"
#DEFINE WMSA332A05 "WMSA332A05"
#DEFINE WMSA332A06 "WMSA332A06"
#DEFINE WMSA332A07 "WMSA332A07"
#DEFINE WMSA332A08 "WMSA332A08"
#DEFINE WMSA332A09 "WMSA332A09"
#Define CLRF  CHR(13)+CHR(10)

// Esta função é só para o TDS reconhecer o fonte e poder gerar patch
Function WMSA332ADUMMY()
Return Nil
/*--------------------------------------------------------------------------------
---ModelDef
---Funcao generica MVC do model
---Felipe Machado de Oliveira - 11/02/2014
----------------------------------------------------------------------------------*/
Static Function ModelDef()
Local oStruD12 := FWFormStruct( 1, 'D12')
Local oStruGrid := FWFormStruct( 1, 'D12')
Local oModel := MPFormModel():New('WMSA332A',{|oModel| BeforeCMdl(oModel) },{|oModel| PosVal(oModel) },{|oModel| GravaDados(oModel)} )
Local aColsSX3 := {}
Local cOp332 := SubStr(cOpcao332,1,1)

	oStruD12:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	oStruGrid:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	
	If cOp332 == "6"
		oStruGrid:SetProperty("D12_ENDORI",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID, "StaticCall(WMSA332A,ValidField,A,B,C)" ))
		oStruGrid:SetProperty("D12_ENDDES",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID, "StaticCall(WMSA332A,ValidField,A,B,C)" ))
		
		oStruGrid:SetProperty("D12_ENDORI",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN, "StaticCall(WMSA332A,WhenField,A,B)" ))
		oStruGrid:SetProperty("D12_ENDDES",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN, "StaticCall(WMSA332A,WhenField,A,B)" ))
	EndIf
	oStruGrid:SetProperty("D12_RECHUM",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID, "Vazio() .Or. ExistCpo('DCD')" ))
	oStruGrid:AddTrigger("D12_RECHUM","D12NOMREC",{|| .T. },{|| Posicione('DCD',1,xFilial('DCD')+M->D12_RECHUM,'DCD_NOMFUN')  }  )
	
	// AddField
	// [01] C Titulo do campo
	// [02] C ToolTip do campo
	// [03] C identificador (ID) do Field
	// [04] C Tipo do campo
	// [05] N Tamanho do campo
	// [06] N Decimal do campo
	// [07] B Code-block de validação do campo
	// [08] B Code-block de validação When do campo
	// [09] A Lista de valores permitido do campo
	// [10] L Indica se o campo tem preenchimento obrigatório
	// [11] B Code-block de inicializacao do campo
	// [12] L Indica se trata de um campo chave
	// [13] L Indica se o campo pode receber valor em uma operação de update.
	// [14] L Indica se o campo é virtual
	buscarSX3('D12_SERVIC',,@aColsSX3)
	oStruD12:AddField(aColsSX3[1], aColsSX3[1],'D12SERVIC','C',aColsSX3[3],aColsSX3[4],NIL,{||.F.},NIL,NIL,{ || D12->D12_SERVIC},NIL,.F.,.T. )
	buscarSX3('D12_DESSER',,@aColsSX3)
	oStruD12:AddField(aColsSX3[1], aColsSX3[1],'D12DESSER','C',aColsSX3[3],aColsSX3[4],NIL,{||.F.},NIL,NIL,{ || Tabela('L4',D12->D12_SERVIC,.F.)},NIL,.F.,.T. )
	buscarSX3('D12_DESTAR',,@aColsSX3)
	oStruGrid:AddField(aColsSX3[1],aColsSX3[1],'D12DESTAR','C',aColsSX3[3],aColsSX3[4],NIL,{||.F.},NIL,NIL,{ || Tabela('L2',D12->D12_TAREFA,.F.) },NIL,.F.,.T. )
	buscarSX3('D12_NOMREC',,@aColsSX3)
	oStruGrid:AddField(aColsSX3[1],aColsSX3[1],'D12NOMREC','C',aColsSX3[3],aColsSX3[4],NIL,NIL    ,NIL,NIL,{ || Posicione('DCD',1,xFilial('DCD')+D12->D12_RECHUM,'D12_NOMREC')},NIL,.F.,.T. )
	oStruGrid:AddField(STR0004 ,STR0004 ,'D12_RECNO','C',9,0,NIL,NIL,NIL,NIL,NIL,NIL,.F.,.T.) // Registro ## Registro
	
	oModel:AddFields('D12MASTER',/*cOwner*/,oStruD12)
	oModel:GetModel('D12MASTER'):SetOnlyView()
	oModel:GetModel('D12MASTER'):SetPrimaryKey( { 'D12_FILIAL','D12_DOC','D12_CLIFOR','D12_LOJA','D12_CARGA' } )
	oModel:AddGrid('D12DETAIL','D12MASTER', oStruGrid,,,,,{|oModelGrid| LoadGrid(oModelGrid) })
	oModel:GetModel('D12DETAIL'):SetNoDeleteLine(.T.)
	oModel:GetModel('D12DETAIL'):SetNoInsertLine(.T.)
	oModel:SetActivate({|oModel| oModel:LoadValue('D12DETAIL', 'D12_STATUS', oModel:GetValue('D12DETAIL', 'D12_STATUS'))})
Return oModel
/*--------------------------------------------------------------------------------
---ViewDef
---Funcao generica MVC do model
---Felipe Machado de Oliveira - 11/02/2014
----------------------------------------------------------------------------------*/
Static Function ViewDef()
Local oModel := FWLoadModel( 'WMSA332A' )
Local oStruD12 := FWFormStruct( 2, 'D12', { |cCampo| AllTrim( cCampo ) $ CABECALHO } ,/*lViewUsado*/ )
Local oStruGrid := FWFormStruct( 2, 'D12', { |cCampo| AllTrim( cCampo ) $ GRID } ,/*lViewUsado*/ )
Local oView := FWFormView():New()
Local aColsSX3 := {}
Local cOp332 := SubStr(cOpcao332,1,1)
	
	oStruGrid:SetProperty("*",MVC_VIEW_ORDEM,"ZZ")
	
	//AddField
	// [01] C Nome do Campo
	// [02] C Ordem
	// [03] C Titulo do campo
	// [04] C Descrição do campo
	// [05] A Array com Help
	// [06] C Tipo do campo
	// [07] C Picture
	// [08] B Bloco de Picture Var
	// [09] C Consulta F3
	// [10] L Indica se o campo é evitável
	// [11] C Pasta do campo
	// [12] C Agrupamento do campo
	// [13] A Lista de valores permitido do campo (Combo)
	// [14] N Tamanho Maximo da maior opção do combo
	// [15] C Inicializador de Browse
	// [16] L Indica se o campo é virtual
	// [17] C Picture Variável
	buscarSX3('D12_SERVIC',,@aColsSX3)
	oStruD12:AddField( 'D12SERVIC' ,'01',aColsSX3[1],aColsSX3[1],NIL,'C',aColsSX3[2],NIL,'',.F.,NIL,NIL,NIL,NIL,NIL,.T.,NIL)
	buscarSX3('D12_DESSER',,@aColsSX3)
	oStruD12:AddField( 'D12DESSER' ,'02',aColsSX3[1],aColsSX3[1],NIL,'C',aColsSX3[2],NIL,'',.F.,NIL,NIL,NIL,NIL,NIL,.T.,NIL)
	buscarSX3('D12_DESTAR',,@aColsSX3)
	oStruGrid:AddField( 'D12DESTAR','06',aColsSX3[1],aColsSX3[1],NIL,'C',aColsSX3[2],NIL,'',.F.,NIL,NIL,NIL,NIL,NIL,.T.,NIL)
	buscarSX3('D12_NOMREC',,@aColsSX3)
	oStruGrid:AddField( 'D12NOMREC','10',aColsSX3[1],aColsSX3[1],NIL,'C',aColsSX3[2],NIL,'',.F.,NIL,NIL,NIL,NIL,NIL,.T.,NIL)
	
	oStruGrid:SetProperty("*" ,MVC_VIEW_CANCHANGE,.F.)
	If cOp332 $ "4|5"
		oStruGrid:SetProperty("D12_DATINI",MVC_VIEW_CANCHANGE,.T.)
		oStruGrid:SetProperty("D12_HORINI",MVC_VIEW_CANCHANGE,.T.)	
		oStruGrid:SetProperty("D12_DATFIM",MVC_VIEW_CANCHANGE,.T.)
		oStruGrid:SetProperty("D12_HORFIM",MVC_VIEW_CANCHANGE,.T.)
		oStruGrid:SetProperty("D12_RECHUM",MVC_VIEW_CANCHANGE,.T.)
	ElseIf cOp332 == "6"
		oStruGrid:SetProperty("D12_ENDORI",MVC_VIEW_CANCHANGE,.T.)
		oStruGrid:SetProperty("D12_ENDDES",MVC_VIEW_CANCHANGE,.T.)
	EndIf
	
	If cOp332 == "6"
		oStruGrid:SetProperty("D12_LOCORI" ,MVC_VIEW_ORDEM,"01")
		oStruGrid:SetProperty("D12_ENDORI" ,MVC_VIEW_ORDEM,"02")
		oStruGrid:SetProperty("D12_LOCDES" ,MVC_VIEW_ORDEM,"03")
		oStruGrid:SetProperty("D12_ENDDES" ,MVC_VIEW_ORDEM,"04")
	EndIf
	oStruGrid:SetProperty("D12_TAREFA" ,MVC_VIEW_ORDEM,"05")
	oStruGrid:SetProperty("D12_ATIVID" ,MVC_VIEW_ORDEM,"07")
	oStruGrid:SetProperty("D12_DESATI" ,MVC_VIEW_ORDEM,"08")
	oStruGrid:SetProperty("D12_RECHUM" ,MVC_VIEW_ORDEM,"09")
	oStruGrid:SetProperty("D12_DATINI" ,MVC_VIEW_ORDEM,"11")
	oStruGrid:SetProperty("D12_HORINI" ,MVC_VIEW_ORDEM,"12")
	oStruGrid:SetProperty("D12_DATFIM" ,MVC_VIEW_ORDEM,"13")
	oStruGrid:SetProperty("D12_HORFIM" ,MVC_VIEW_ORDEM,"14")
	oStruGrid:SetProperty("D12_DOC"    ,MVC_VIEW_ORDEM,"15")
	oStruGrid:SetProperty("D12_SERIE"  ,MVC_VIEW_ORDEM,"16")
	oStruGrid:SetProperty("D12_CLIFOR" ,MVC_VIEW_ORDEM,"17")
	oStruGrid:SetProperty("D12_LOJA"   ,MVC_VIEW_ORDEM,"18")
	oStruGrid:SetProperty("D12_PRODUT" ,MVC_VIEW_ORDEM,"19")
	oStruGrid:SetProperty("D12_LOTECT" ,MVC_VIEW_ORDEM,"20")
	oStruGrid:SetProperty("D12_NUMLOT" ,MVC_VIEW_ORDEM,"21")
	oStruGrid:SetProperty("D12_NUMSER" ,MVC_VIEW_ORDEM,"22")
	oStruGrid:SetProperty("D12_QTDMOV" ,MVC_VIEW_ORDEM,"23")
	oStruGrid:SetProperty("D12_QTDMO2" ,MVC_VIEW_ORDEM,"24")
	If cOp332 != "6"
		oStruGrid:SetProperty("D12_LOCORI" ,MVC_VIEW_ORDEM,"25")
		oStruGrid:SetProperty("D12_ENDORI" ,MVC_VIEW_ORDEM,"26")
		oStruGrid:SetProperty("D12_LOCDES" ,MVC_VIEW_ORDEM,"27")
		oStruGrid:SetProperty("D12_ENDDES" ,MVC_VIEW_ORDEM,"28")
	EndIf
	
	oStruGrid:SetProperty("D12_RECHUM" ,MVC_VIEW_LOOKUP,"DCD")
	
	oView:SetModel( oModel )
	oView:AddField('VIEW_D12',oStruD12,'D12MASTER')
	oView:AddGrid('VIEW_GRID',oStruGrid,'D12DETAIL')
	oView:CreateHorizontalBox('FIELDSD12',20)
	oView:CreateHorizontalBox('GRIDD12',80)
	
	oView:SetOwnerView('VIEW_D12','FIELDSD12')
	oView:SetOwnerView('VIEW_GRID','GRIDD12')
	
	oView:SetCloseOnOk({||.T.})
Return oView
/*--------------------------------------------------------------------------------
---LoadGrid
---Carrega o modelo de dados
---Felipe Machado de Oliveira - 04/11/2015
----------------------------------------------------------------------------------*/
Static Function LoadGrid(oModelGrid)
Local oStructD12 := oModelGrid:GetStruct()
Local aCamposD12 := aClone(oStructD12:GetFields())
Local cQuery := ""
Local cAliasQry := GetNextAlias()
Local aLinhas := {}
Local nX := 0
Local nReg := 0
Local cHoraIni := SubStr(Time(),1,TamSX3("D12_HORINI")[1])
Local cHoraFim := SubStr(Time(),1,TamSX3("D12_HORFIM")[1])
Local cOp332 := SubStr(cOpcao332,1,1)
Local cAcao332 := SubStr(cOpcao332,2,1)
Local cRecHum := ""
	
	oMovimento:GoToD12(D12->(Recno()))	cQuery := "SELECT D12.D12_TAREFA," 	cQuery +=       " D12.D12_ATIVID,"
	cQuery +=       " D12.D12_RECHUM,"
	cQuery +=       " D12.D12_DATINI,"
	cQuery +=       " D12.D12_HORINI,"
	cQuery +=       " D12.D12_DATFIM,"
	cQuery +=       " D12.D12_HORFIM,"
	cQuery +=       " D12.D12_DOC,"
	cQuery +=       " D12.D12_SERIE,"
	cQuery +=       " D12.D12_CLIFOR,"
	cQuery +=       " D12.D12_LOJA,"
	cQuery +=       " D12.D12_PRODUT,"
	cQuery +=       " D12.D12_LOTECT,"
	cQuery +=       " D12.D12_NUMLOT,"
	cQuery +=       " D12.D12_NUMSER,"
	cQuery +=       " D12.D12_QTDMOV,"
	cQuery +=       " D12.D12_QTDMO2,"
	cQuery +=       " D12.D12_LOCORI,"
	cQuery +=       " D12.D12_ENDORI,"
	cQuery +=       " D12.D12_ENDORI,"
	cQuery +=       " D12.D12_LOCDES,"
	cQuery +=       " D12.D12_ENDDES,"
	cQuery +=       " D12.D12_STATUS,"
	cQuery +=       " D12.D12_QTDLID,"
	cQuery +=       " D12.D12_QTDLI2,"
	cQuery +=       " D12.D12_RADIOF,"
	cQuery +=       " D12.R_E_C_N_O_ D12_RECNO"
	cQuery +=  " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	If cAcao332 == "1"
		cQuery +=   " AND D12.R_E_C_N_O_ = "+Str(oMovimento:GetRecno())
	Else		cQuery +=   " AND D12.D12_SERVIC = '"+oMovimento:oMovServic:GetServico()+"'"
		// Avalia Status
		If cOp332 == "1"			cQuery +=   " AND D12.D12_STATUS IN ('3','4')"		ElseIf cOp332 == "2"
			cQuery +=   " AND D12.D12_STATUS IN ('2','3')"		ElseIf cOp332 $ "4|5"
			cQuery +=   " AND D12.D12_STATUS IN ('2','3','4')"
		EndIf
		If cAcao332 == "2"
			cQuery += " AND D12.D12_TAREFA = '"+oMovimento:oMovServic:GetTarefa()+"'"
			cQuery += " AND D12.D12_ORDTAR = '"+oMovimento:oMovServic:GetOrdem()+"'"
			cQuery += " AND D12.D12_PRODUT = '"+oMovimento:oMovPrdLot:GetProduto()+"'"
			cQuery += " AND D12.D12_IDDCF = '"+oMovimento:oOrdServ:GetIdDCF()+"'"
		EndIf
		If !Empty(oMovimento:GetMapSep())
			cQuery += " AND D12.D12_MAPSEP = '"+oMovimento:GetMapSep()+"'"				
		ElseIf !Empty(oMovimento:oOrdServ:GetCarga())
			cQuery += " AND D12.D12_CARGA = '"+oMovimento:oOrdServ:GetCarga()+"'"
		Else
			cQuery += " AND D12.D12_DOC = '"+oMovimento:oOrdServ:GetDocto()+"'"
			If oMovimento:oOrdServ:GetOrigem() <> "SC9"
				cQuery += " AND D12.D12_SERIE = '"+oMovimento:oOrdServ:GetSerie()+"'"
			EndIf
			cQuery += " AND D12.D12_CLIFOR = '"+oMovimento:oOrdServ:GetCliFor()+"'"
			cQuery += " AND D12.D12_LOJA = '"+oMovimento:oOrdServ:GetLoja()+"'"
		EndIf	EndIf	cQuery += " AND D_E_L_E_T_ = ' '"	cQuery += " ORDER BY D12.D12_ORDTAR, D12.D12_ORDATI"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .T., .T. )
	
	TCSetField(cAliasQry,"D12_DATINI", "D",8,0)	TCSetField(cAliasQry,"D12_DATFIM", "D",8,0)
		If (cAliasQry)->(Eof())		aAdd(aLinhas,{++nReg,Array(Len(aCamposD12))})
	Else
		Do While !(cAliasQry)->(Eof())
			
			aAdd(aLinhas,{++nReg,Array(Len(aCamposD12))})
			
			oMovimento:GoToD12((cAliasQry)->D12_RECNO)
			cRecHum := (cAliasQry)->D12_RECHUM
			
			For nX := 1 To Len(aCamposD12)
				If (cAliasQry)->(FieldPos(aCamposD12[nX][MODEL_FIELD_IDFIELD])) > 0
					aLinhas[nReg][2][nX] := (cAliasQry)->&(aCamposD12[nX][MODEL_FIELD_IDFIELD])
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_DESATI")
					aLinhas[nReg][2][nX] := Tabela("L3",(cAliasQry)->D12_ATIVID,.F.)
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12DESTAR")
					aLinhas[nReg][2][nX] := Tabela('L4',oMovimento:oMovServic:GetServico(),.F.)
				EndIf				
				If aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_STATUS")
					If cOp332 == "1"
						aLinhas[nReg][2][nX] := "2"					ElseIf cOp332 == "2"
						aLinhas[nReg][2][nX] := "4"
					ElseIf cOp332 $ "4|5"
						aLinhas[nReg][2][nX] := "1"
					EndIf				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_DATFIM")					If cOp332 == "2"						aLinhas[nReg][2][nX] := CtoD('  /  /  ')
					ElseIf cOp332 == "4"
						aLinhas[nReg][2][nX] := dDataBase
					ElseIf cOp332 == "5"
						aLinhas[nReg][2][nX] := IIf(!Empty(mv_par04),mv_par04,dDataBase)
					EndIf				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_HORFIM")
					If cOp332 == "2"						aLinhas[nReg][2][nX] := ""
					ElseIf cOp332 == "4"
						aLinhas[nReg][2][nX] := cHoraFim
					ElseIf cOp332 == "5"
						aLinhas[nReg][2][nX] := IIf(!Empty(StrTran(mv_par06,":")),mv_par06,cHoraFim)
					EndIf
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_RECHUM")
					If cOp332 == "2" .And. !lRecHum332
						cRecHum := ""
						If ExistBlock('WM330RHM')
							ExecBlock('WM330RHM',.F.,.F.,{ (cAliasQry)->D12_RECHUM })
						EndIf					ElseIf cOp332 == "4" .And. Empty(aLinhas[nReg][2][nX])
						cRecHum := __cUserId
					ElseIf cOp332 == "5"
						If !Empty(mv_par02)
							cRecHum := mv_par02
						EndIf
					EndIf
					aLinhas[nReg][2][nX] := cRecHum
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12NOMREC")
					aLinhas[nReg][2][nX] := Posicione('DCD',1,xFilial('DCD')+cRecHum,'DCD_NOMFUN')
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_QTDLID")
					If cOp332 == "2" .And. (oMovimento:oMovServic:ChkConfer() .And. !lConf332)
						aLinhas[nReg][2][nX] := 0
					ElseIf cOp332 $ "4|5"
						aLinhas[nReg][2][nX] := oMovimento:GetQtdMov()
					EndIf
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_QTDLI2")
					If cOp332 == "2" .And. ((oMovimento:oMovServic:ChkConfer() .And. !lConf332) .Or. (!oMovimento:oMovServic:ChkConfer() .And. !lRecHum332))
						aLinhas[nReg][2][nX] := 0
					ElseIf cOp332 $ "4|5"
						aLinhas[nReg][2][nX] := ConvUm(oMovimento:oMovPrdLot:GetProduto(),oMovimento:GetQtdMov(),0,2)
					EndIf
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_RADIOF")
					aLinhas[nReg][2][nX] := IIf(cOp332 $ "4|5","2",oMovimento:GetRadioF())
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_DATINI")
					If cOp332 == "4"
						aLinhas[nReg][2][nX] := dDataBase
					ElseIf cOp332 == "5"
						aLinhas[nReg][2][nX] := IIf(!Empty(mv_par03),mv_par03,dDataBase)
					EndIf
				ElseIf aCamposD12[nX][MODEL_FIELD_IDFIELD] $ ("D12_HORINI")
					If cOp332 == "4"
						aLinhas[nReg][2][nX] := cHoraIni
					ElseIf cOp332 == "5"
						aLinhas[nReg][2][nX] := IIf(!Empty(StrTran(mv_par05,":")),mv_par05,cHoraIni)
					EndIf
				EndIf
			Next nX			
			(cAliasQry)->(dbSkip())
		EndDo
	EndIf
	(cAliasQry)->(dbCloseArea())
	
Return aLinhas/*-----------------------------------------------------------------------------------PosVal---Pós validação do modelo de dados equivale ao TodoOk---Felipe Machado de Oliveira - 11/02/2014----------------------------------------------------------------------------------*/Static Function PosVal(oModel)
Local lRet       := .T.Local nI         := 0
Local oModelGrid := oModel:GetModel('D12DETAIL')
Local cOp332     := SubStr(cOpcao332,1,1)
Local lConsMov   := .F.
	If cOp332 $ "4|5"		
		For nI := 1 To oModelGrid:Length()
			oModelGrid:GoLine(nI)			If Empty(oModelGrid:GetValue("D12_RECHUM",nI))
				WmsMessage(WmsFmtMsg(STR0001,{{"[VAR01]",buscarSX3('D12_RECHUM')}}),WMSA332A01,5/*MSG_HELP*/) // O campo [VAR01] não foi preenchido!
				lRet := .F.				Exit			EndIf
			If oModelGrid:GetValue("D12_DATINI",nI) > dDatabase .Or. oModelGrid:GetValue("D12_DATFIM",nI) > dDatabase
				WmsMessage(STR0019,WMSA332A07,5/*MSG_HELP*/)// Data inicial e final não devem ser maiores que a data atual!
				lRet := .F.
				Exit
			EndIf
			If oModelGrid:GetValue("D12_DATINI",nI) > oModelGrid:GetValue("D12_DATFIM",nI)
				WmsMessage(STR0002,WMSA332A02,5/*MSG_HELP*/)// Data inicial deve ser menor que data final!				lRet := .F.
				Exit			EndIf			If oModelGrid:GetValue("D12_DATINI",nI) == oModelGrid:GetValue("D12_DATFIM",nI)
				If oModelGrid:GetValue("D12_HORINI",nI) > oModelGrid:GetValue("D12_HORFIM",nI)
					WmsMessage(STR0003,WMSA332A03,5/*MSG_HELP*/)// Data inicial deve ser menor que data final!
					lRet := .F.
					oModelGrid:GoLine(nI)
					Exit
				EndIf
			EndIf
			If oModelGrid:GetValue("D12_DATINI",nI) == dDatabase .And. oModelGrid:GetValue("D12_HORINI",nI) > Time() 
				WmsMessage(STR0020,WMSA332A08,5/*MSG_HELP*/)// Hora inicial não deve ser maior que a hora atual!
				lRet := .F.
				Exit
			EndIf
			If oModelGrid:GetValue("D12_DATFIM",nI) == dDatabase .And. oModelGrid:GetValue("D12_HORFIM",nI) > Time()
				WmsMessage(STR0021,WMSA332A09,5/*MSG_HELP*/)// Hora final não deve ser maior que a hora atual!
				lRet := .F.
				Exit
			EndIf
		Next nI
	ElseIf cOp332 == "6"
		For nI := 1 To oModelGrid:Length()
			oModelGrid:GoLine(nI)
			
			// Posiciona no movimento e chama o ChkEndDes ou ChkEndOri
			oMovimento:GoToD12(oModelGrid:GetValue("D12_RECNO"))
			oMovimento:SetQuant(oModelGrid:GetValue("D12_QTDMOV"))
			
			If (oMovimento:oMovServic:ChkRecebi(); // Endereçamento, Crossdocking
				.Or. oMovimento:oMovServic:ChkTransf()) // Transferencia // Desfragmentação(Transferencia)			
				lConsMov := oMovimento:oMovEndDes:GetEnder() == oModelGridGrid:GetValue("D12_ENDDES") 			
				oMovimento:oMovEndDes:SetEnder(oModelGridGrid:GetValue("D12_ENDDES"))
				lRet := oMovimento:ChkEndDes(lConsMov)
			ElseIf (oMovimento:oMovServic:ChkSepara(); // Apanhe
				.Or. oMovimento:oMovServic:ChkReabast()) // (Re)Abastecimento
				lConsMov := oMovimento:oMovEndOri:GetEnder() == oModelGridGrid:GetValue("D12_ENDORI") 	
				oMovimento:oMovEndOri:SetEnder(oModelGridGrid:GetValue("D12_ENDORI"))
				lRet := oMovimento:ChkEndOri(lConsMov)
			EndIf
			
			If !lRet
				oModel:GetModel():SetErrorMessage(,,oModelGrid:GetId(),'',WMSA332A04,oMovimento:GetErro(),"",'','')
			EndIf
		Next nI			
	EndIf
Return lRet

Static Function WhenField(oModel,cField)
Local aAreaD12 := D12->(GetArea())
Local lRet := .F.
Local oMdlForm := FWModelActive()
Local oServico := WMSDTCServicoTarefa():New()

	oServico:SetServico(oMdlForm:GetModel("D12MASTER"):GetValue("D12_SERVIC"))
	oServico:SetOrdem(oMdlForm:GetModel("D12MASTER"):GetValue("D12_ORDTAR"))
	oServico:LoadData()
	
	If !oServico:ChkConfer() // Caso serviço tenha operação de conferencia de entrada, conferencia de saida
		If cField == "D12_ENDORI"
			lRet := oServico:ChkSepara() .Or. oServico:ChkReabast()
		ElseIf cField == "D12_ENDDES"
			lRet := oServico:ChkRecebi() .Or. oServico:ChkTransf()
		EndIf
	EndIf
	oServico:Destroy()
	RestArea(aAreaD12)
Return lRet

Static Function ValidField(oModel,cField,xValue)
Local aAreaD12   := D12->(GetArea())
Local lRet       := .T.
Local lConsMov   := .F.    

	// Posiciona no movimento e chama o ChkEndDes ou ChkEndOri
	oMovimento:GoToD12(oModel:GetValue("D12_RECNO"))
	oMovimento:SetQuant(oModel:GetValue("D12_QTDMOV"))
	
	If cField == "D12_ENDORI"
		lConsMov := (oMovimento:oMovEndOri:GetEnder() == xValue)
		oMovimento:oMovEndOri:SetEnder(xValue)
		lRet := oMovimento:ChkEndOri(lConsMov)
	ElseIf cField == "D12_ENDDES"
		lConsMov := (oMovimento:oMovEndDes:GetEnder() == xValue)
		oMovimento:oMovEndDes:SetEnder(xValue)
		lRet := oMovimento:ChkEndDes(lConsMov)
	EndIf

	If !lRet
		oModel:GetModel():SetErrorMessage(,,oModel:GetId(),'',WMSA332A04,oMovimento:GetErro(),"",'','')
	EndIf
	
	RestArea(aAreaD12)
Return lRet
//-------------------------------------------------------------------//
//------------Força a modificação do model para o commit-------------//
//-------------------------------------------------------------------//
Static Function BeforeCMdl(oModel)
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oModel:LMODIFY := .T.
	EndIf
Return .T.
/*--------------------------------------------------------------------------------
---GravaDados
---Finalização das movimentações
---Felipe Machado de Oliveira - 11/02/2014----------------------------------------------------------------------------------*/
Static Function GravaDados(oModel)
Local oProcess := MsNewProcess():New( { || Finalizar(oModel,oProcess) }, STR0005, STR0006 + "...", .F. ) // Finalizando // Aguarde iniciar o processamento
	oProcess:Activate()
Return .T.

Static Function Finalizar(oModel,oProcess)
Local lRet       := .T.Local lLog       := .F.
Local oModelGrid := oModel:GetModel('D12DETAIL')
Local cOp332     := SubStr(cOpcao332,1,1)
Local cNomUsua   := ""
Local nTipoConv  := SuperGetMV('MV_TPCONVO', .F., 1) // 1=Por Atividade/2=Por Tarefa
Local nI         := 0
Local dDataFec   := DToS(WmsData())

	aMensagem := {}
	oProcess:SetRegua1( oModelGrid:Length() )
	For nI := 1 To oModelGrid:Length()
		Begin Transaction 
			lLog := .F.
			lRet := .T.
			oModelGrid:GoLine(nI)
			// Posiciona no D12
			oMovimento:GoToD12(oModelGrid:GetValue("D12_RECNO"))
			If oMovimento:LockD12()
				// Reiniciar/ Bloquear / Finalizar / Troca Endereço não considerar movimentos já finalizados ou cancelados para atualização
				If !oMovimento:GetStatus() $ '0|1'
					cNomUsua := UsrRetName(oMovimento:GetRecHum())
					If !oMovimento:oMovServic:ChkConfer() .And. oMovimento:GetStatus() == "3" .And. !Empty(cNomUsua) .And. WmsUsrRot(cNomUsua) // Valida se usuário da movimentação está na convocação ativa.
						oProcess:IncRegua2( WmsFmtMsg(STR0015 + "...",{{"[VAR01]",cNomUsua}})) // Atividade encontra-se em execução pelo usuário [VAR01].
						Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF +WmsFmtMsg(STR0015,{{"[VAR01]",cNomUsua}})) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].
						lRet := .F.
					EndIf
					If lRet
						oProcess:IncRegua1( WmsFmtMsg(STR0007 + "...",{{"[VAR01]",oMovimento:oOrdServ:GetDocto()}}) ) // Processando documento: [VAR01]
						oProcess:SetRegua2( 4 )
						oProcess:IncRegua2( WmsFmtMsg(STR0008 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Atualizando produto: [VAR01] quantidade: [VAR02]
						// Validações antes da atualização e finalização dos movimentos
						If cOp332 $ "4|5" .And. !oMovimento:ChkFinMov(aMensagem)
							lLog := .T.
							lRet := .F.
						EndIf
						
						// Valida se movimento possui dependencia
						If lRet .And. oMovimento:oOrdServ:ChkDepPend()
							Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF + oMovimento:oOrdServ:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].
							lRet := .F.
						EndIf
						If lRet .And. cOp332 $ "4|5|6" .And. !StaticCall(WMSV001,ChkExecAnt,oMovimento,nTipoConv,dDataFec) 
							Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF + STR0022) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05]. //Atividade anterior ainda não executada.
							lRet := .F.
						EndIf
						// Verifica se for conferência de expedição, se foi concluída a separação
						If lRet .And. oMovimento:oMovServic:ChkConfer() .And. StaticCall(WMSV001,HasPrdMov,.T.)
							If Self:oMovServic:ChkConfEnt()
								Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF + STR0023) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].//Endereçamento não está encerrado para permitir a conferência.						
							Else
								Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF + STR0024) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].//Separação não está encerrada para permitir a conferência. 
							EndIf 
							lRet := .F. 
						EndIf
						
						If lRet
							// Atualização do movimento
							oMovimento:SetLog('2')
							If cOp332 != "6"
								oMovimento:SetStatus(oModelGrid:GetValue("D12_STATUS"))
								oMovimento:SetPrAuto("2")
								oMovimento:SetDataIni(oModelGrid:GetValue("D12_DATINI"))
								oMovimento:SetHoraIni(oModelGrid:GetValue("D12_HORINI"))
								oMovimento:SetDataFim(oModelGrid:GetValue("D12_DATFIM"))
								oMovimento:SetHoraFim(oModelGrid:GetValue("D12_HORFIM"))
								oMovimento:SetRecHum(oModelGrid:GetValue("D12_RECHUM"))
								oMovimento:SetQtdLid(oModelGrid:GetValue("D12_QTDLID"))
								oMovimento:SetQtdLid2(oModelGrid:GetValue("D12_QTDLI2"))
								oMovimento:SetRadioF(oModelGrid:GetValue("D12_RADIOF"))
							EndIf
							oMovimento:UpdateD12(.F.)
							oProcess:IncRegua2( WmsFmtMsg(STR0009 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Confirmando produto: [VAR01] quantidade: [VAR02]
							// Confirmação e atualização do estoque
							Do Case
								Case cOp332 $ "1|2"									// Valida se quantidade para reiniciar não encontra-se em volume
									// Somente para processo de separação e ultima atividade	            									// Libera o endereco se estiver travado pelo recurso humano, ao reiniciar a tarefa/atividade ou no bloqueio
									oRegraConv:SetRecHum(oMovimento:GetRecHum())
									oRegraConv:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
									oRegraConv:LawLibTar()
									oProcess:IncRegua2( WmsFmtMsg(STR0010 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Liberando produto: [VAR01] quantidade: [VAR02]
							 	Case cOp332 $ "4|5"
							 		// Finalizar ou Apontar a movimentação
									If lRet .And. oMovimento:IsUltAtiv()
										If oMovimento:IsUpdEst()
											oProcess:IncRegua2( WmsFmtMsg(STR0011 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Registrando produto: [VAR01] quantidade: [VAR02]
											If oMovimento:oMovServic:ChkRecebi(); // Endereçamento, Cross Docking
												.Or. oMovimento:oMovServic:ChkTransf() // Transferencia // Desfragmentação(Transferencia)
												lRet := oMovimento:RecEnter()
											ElseIf oMovimento:oMovServic:ChkSepara(); // Apanhe
												.Or. oMovimento:oMovServic:ChkReabast() // (Re)Abastecimento
												lRet := oMovimento:RecExit()
											EndIf
										ElseIf oMovimento:oMovServic:ChkConfSai() // Conferência Saída
											oProcess:IncRegua2( WmsFmtMsg(STR0012 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Conferindo produto: [VAR01] quantidade: [VAR02]
											// Valida se toda a quantidade do produtos foi separa para permitir a finalização da atividade
											// de conferencia e a liberação do pedido de venda quando parametrizado para liberar na conferÊncia de saída
											If !oMovimento:HasPrdSep()
												Aadd(aMensagem, WmsFmtMsg(STR0017,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()+Iif(!Empty(oMovimento:oOrdServ:GetSerie()),"/"+AllTrim(oMovimento:oOrdServ:GetSerie()),'')},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",oMovimento:GetIdDCF()},{"[VAR04]",oMovimento:GetIdMovto()},{"[VAR05]",oMovimento:GetIdOpera()}}) + CLRF + "Conferência não será finalizada, separação não concluída!") // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].
												lRet := .F.
											EndIf
											If lRet .And. oMovimento:GetLibPed() == "2"
												lRet := WmsGrvConf()
											EndIf
										EndIf
									EndIf
								Case cOp332 == "6"
									oProcess:IncRegua2( WmsFmtMsg(STR0013 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Alterando produto: [VAR01] quantidade: [VAR02]
									// Alterar endereço dependendo do serviço
									If (oMovimento:oMovServic:ChkRecebi(); // Endereçamento, Crossdocking
										.Or. oMovimento:oMovServic:ChkTransf()); // Transferencia // Desfragmentação(Transferencia)
										.And. oMovimento:oMovEndDes:GetEnder() != oModelGrid:GetValue("D12_ENDDES")
										oMovimento:UpdEndDes(oModelGrid:GetValue("D12_ENDDES"))
									ElseIf (oMovimento:oMovServic:ChkSepara(); // Apanhe
										.Or. oMovimento:oMovServic:ChkReabast()); // (Re)Abastecimento
										.And. oMovimento:oMovEndOri:GetEnder() != oModelGrid:GetValue("D12_ENDORI")
										oMovimento:UpdEndOri(oModelGrid:GetValue("D12_ENDORI"))
									EndIf
							EndCase
						EndIf
					EndIf
					If !lRet
						oProcess:IncRegua2( WmsFmtMsg(STR0016 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Problema no produto: [VAR01] quantidade: [VAR02]
						Disarmtransaction()
					Else
						oProcess:IncRegua2( WmsFmtMsg(STR0014 + "...",{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",AllTrim(Str(oMovimento:GetQtdMov()))}}) ) // Finalizando produto: [VAR01] quantidade: [VAR02]
					EndIf
				EndIf
			EndIf
		End Transaction
		// Atualiza log
		If !lRet .And. lLog
			oMovimento:SetLog('1')
			oMovimento:SetStatus('2')
			oMovimento:UpdateD12(.F.)
		EndIf
		oMovimento:UnLockD12()
	Next nI
	If !Empty(oMovimento:aPrdMont)
		For nI := 1 To Len(oMovimento:aPrdMont)
			Aadd(aMensagem,WmsFmtMsg(STR0025+CLRF+STR0026,{{"[VAR01]",oMovimento:aPrdMont[nI][3]},{"[VAR02]",cValtoChar(oMovimento:aPrdMont[nI][1])},{"[VAR03]",oMovimento:aPrdMont[nI][2]},{"[VAR04]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR05]",oMovimento:oMovPrdLot:GetPrdOri()}})) // Realizada a montagem automática do produto [VAR01] de [VAR02] [VAR03]. Quantidades não multiplas do componente [VAR04] constam como saldo de produto [VAR05].
		Next nI
	EndIf
Return .T.

Function WMSA332AF4()
Local oView := FwViewActive()
Local oModel := oView:GetModel()
Local oModelGrd := oModel:GetModel("D12DETAIL")
Local cReadVar := ReadVar()
Local cFieldF4 := SubStr(cReadVar,4)
Local aAreaAnt

	If !Empty(cReadVar)
		If Upper(cFieldF4) $ "D12_ENDORI|D12_ENDDES"
			aAreaAnt := GetArea()
			F4Localiz(,,,"WMSA332A",oModelGrd:GetValue("D12_PRODUT"),If(Upper(cFieldF4)=="D12_ENDORI",oModelGrd:GetValue("D12_LOCORI"),oModelGrd:GetValue('D12_LOCDES')),oModelGrd:GetValue('D12_QTDMOV'),cReadVar)
			RestArea(aAreaAnt)
		EndIf
		oModelGrd:SetValue(cFieldF4,&(cReadVar))
		oView:GetModel():LMODIFY := .T.
		oView:LMODIFY := .T.
		oView:Refresh("VIEW_GRID")
	EndIf
Return Nil
