#include "Protheus.ch"
#include "OMSA060.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"

#define VE_QTDCOL	 2

#define VE_CODVEI	 1
#define VE_RECNO 	 2

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OMSA060  ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 17.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nome Orig.³ DFATA06  ³                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de Veículos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revisao  ³ Cristiane Moreto - Conversao p/ Protheus ³ Data ³ 19.01.00 ³±±
±±³          ³ CISA060.                                 ³      ³          ³±±
±±³          ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Caio Murakami   - Conversao p/ MVC       ³ Data ³ 21.06.12 ³±±
±±³          ³        .                                 ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMSA060(aRotAuto, nOpcAuto, aItensAuto)
Local lTMSOPdg := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local aSetKey  := {}
Local aRotAdic := {}
Local aButtons := {}
Local lSetKey  := .F.
Local lContVei := GetMV('MV_CONTVEI',,.T.)
Local lRastre	:= AliasInDic("DAW") .And. nModulo == 43
Local cTMSRre := SuperGetMV('MV_TMSRRE' ,,"0")

Local aSubRot  := {}
Local oBrowse
Local oButton

If Type("Inclui") == "U"
	Inclui := .F.
EndIf
If Type("Altera") == "U"
	Altera := .F.
EndIf

Private aRotina   := MenuDef()
Private cCadastro := STR0001

//-- Ajusta os Help's.
AjustaHelp()

//-- Ajusta SX2.
AjustaSX2()

//-- Ajusta SX3.
AjustaSX3()

//-- AjustaSX7.
AjustaSX7()

If lTMSOPdg
	aSetKey  := {{VK_F12 , {|| Pergunte("OMS060",.T.)}}}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as perguntas selecionadas                            ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ MV_PAR01 - Atualiza dados com a Operadora?                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte('OMS060',.F.)
	lSetKey  := .T.
EndIf

If lSetKey
	TmsKeyOn(aSetKey)
EndIf

If aRotAuto == NIL
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( 'DA3' )
	oBrowse:SetDescription( OemToAnsi(STR0001) )
	oBrowse:Activate()
Else
	If IsInCallStack("IntegDef")
		//-- IntegDef não considera módulo, por isso a verificação deve ser feita apenas com AliasInDic("DAW")
		lRastre := AliasInDic("DAW")
	EndIf
	If lRastre .And. aItensAuto <> NIL .And. !Empty(aItensAuto) .And. !__lPyme
		FwMvcRotAuto(ModelDef(),"DA3",nOpcAuto,{{"OMSA060_DA3",aRotAuto},{"MdGridDAW", aItensAuto}},.T.,.T.)  //Chamada da rotina automatica através do MVC
	Else
		FwMvcRotAuto(ModelDef(),"DA3",nOpcAuto,{{"OMSA060_DA3",aRotAuto}},.T.,.T.)  //Chamada da rotina automatica através do MVC
	EndIf
EndIf

If lSetKey
	TmsKeyOff(aSetKey)
EndIf

Return

//-------------------------------------
/*	MenuDef
@author  	Caio Murakami
@since 		09/04/2012
@return 		aRotina    */
//-------------------------------------
Static Function MenuDef()
Local aRot    	:= {}
Local lContVei := GetMV('MV_CONTVEI',,.T.)
Local aSubRot  := {}
Local lTMSOPdg := SuperGetMV('MV_TMSOPDG',,'0') == '2'

aAdd( aRot, { STR0017  , 'PesqBrw'        , 0, 1, 0, .T. } ) //-- Pesquisar
aAdd( aRot, { STR0018  , 'VIEWDEF.OMSA060', 0, 2, 0, NIL } ) //-- Visualizar
aAdd( aRot, { STR0019  , 'VIEWDEF.OMSA060', 0, 3, 0, NIL } ) //-- Incluir
aAdd( aRot, { STR0020  , 'VIEWDEF.OMSA060', 0, 4, 0, NIL } ) //-- Alterar
aAdd( aRot, { STR0021  , 'VIEWDEF.OMSA060', 0, 5, 0, NIL } ) //-- Excluir
aAdd( aRot, { STR0022  , 'VIEWDEF.OMSA060', 0, 8, 0, NIL } ) //-- Imprimir
aAdd( aRot, { STR0023  , 'VIEWDEF.OMSA060', 0, 9, 0, NIL } ) //-- Copiar

If lTMSOPdg
	AAdd(aRot,{STR0003, "OMS060AtOp()",0 ,6}) // 'DadosXOperad.'
EndIf

If nModulo == 43 .And. !lContVei
	AAdd(aRot, { STR0010, aSubRot                          , 0, 1 } )
	AAdd(aRot, { STR0011, "TMSA146PVe( DA3->DA3_COD, .T. , '" +STR0001+"' )", 0, 2 } )
	AAdd( aSubRot, { STR0012, "OMS060Bloq('B')"                , 0, 1 } )
	AAdd( aSubRot, { STR0013, "OMS060Bloq('L')"                , 0, 2 } )
EndIf

//-- Ponto de Entrada OM060BRW - utilizado para adicionar items no Menu da mBrowse
If ExistBlock("OM060BRW")
	aRotPE := ExecBlock("OM060BRW",.F.,.F.)
	If ValType(aRotPE) == "A"
		AEval(aRotPE,{|x| aAdd(aRot,x)})
	EndIf
EndIf

Return aRot


//-------------------------------------
/*	Modelo de Dados
@author  	Leandro Paulino / Jefferson Tomaz
@version 	P10 R1.4
@build		7.00.101202A
@since 		04/04/2011
@return 		oModel Objeto do Modelo*/
//-------------------------------------
Static Function ModelDef()
Local oModel		:= Nil
Local oStructDA3	:= Nil
Local oStructDAW	:= Nil
Local oStructLBT	:= Nil
Local oStructDJ8 := Nil
Local lIntGFE		:= SuperGetMv('MV_INTGFE',,.F.)
Local lRastre		:= AliasInDic("DAW")
Local cTMSRre 	:= SuperGetMV('MV_TMSRRE' ,,"0")


oStructDA3 := FwFormStruct(1,"DA3")
oStructDAW := FwFormStruct(1,"DAW")
oStructLBT := FwFormStruct(1,"LBT",{|cCampo| AllTrim(cCampo)+"|" $ "LBT_NROCOM|LBT_CAPAC|LBT_NROLAC|"})
oStructDJ8 := FwFormStruct(1,"DJ8")

If lIntGfe

	oStructDA3:AddField( ;                      // Ord. Tipo Desc.
		"CGC Propri"                     , ;      // [01]  C   Titulo do campo
		"CGC Propri"                     , ;      // [02]  C   ToolTip do campo
		"DA3_CGCFOR"                     , ;      // [03]  C   Id do Field
		'C'                              , ;      // [04]  C   Tipo do campo
		14                               , ;      // [05]  N   Tamanho do campo
		0                                , ;      // [06]  N   Decimal do campo
		NIL                              , ;      // [07]  B   Code-block de validação do campo
		NIL                              , ;      // [08]  B   Code-block de validação When do campo
		NIL                              , ;      // [09]  A   Lista de valores permitido do campo
		NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
		FwBuildFeature( STRUCT_FEATURE_INIPAD,'IIF(!Inclui,Posicione("SA2",1,xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR,"A2_CGC"),"")' ), ;      // [11]  B   Code-block de inicializacao do campo
		NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
		NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
		.T.                              )        // [14]  L   Indica se o campo é virtual

	oStructDA3:AddTrigger( ;
		"DA3_LOJFOR", ;                                                    // [01] Id do campo de origem
		"DA3_CGCFOR" , ;                                                   // [02] Id do campo de destino
		{|| .T. }   , ;                                                    // [03] Bloco de codigo de validação da execução do gatilho
		&( ' { | oModel | Posicione("SA2",1,xFilial("SA2")+M->DA3_CODFOR+M->DA3_LOJFOR,"A2_CGC") } ' ) )   // [04] Bloco de codigo de execução do gatilho
EndIf

oModel:= MpFormModel():New("OMSA060",/*bPreValid*/,{|oModel| PosVldMdl(oModel) },{|oModel|CommitMdL(oModel)},/*Cancel*/)
oModel:AddFields("OMSA060_DA3",Nil,oStructDA3,/**/,/*bPosValid*/,/*Carga*/)

If lRastre .And. !__lPyme
	oModel:AddGrid('MdGridDAW','OMSA060_DA3', oStructDAW,,{|oModel|PosVldDAW(oModel)},/*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:SetRelation('MdGridDAW',{ {'DAW_FILIAL','xFilial("DAW")'},{'DAW_CODVEI','DA3_COD'} }, DAW->( IndexKey(1) ) )
	oModel:GetModel( 'MdGridDAW' ):SetOptional(.T.) //-- Permite grid sem dados
	oModel:GetModel( 'MdGridDAW' ):SetDescription(STR0024) //-- "Rastreadores"
EndIf

If HasTemplate("DCLEST") .And. AliasInDic("LBT")
	oModel:AddGrid("MdGridLBT","OMSA060_DA3", oStructLBT,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:SetRelation("MdGridLBT",{ {"LBT_FILIAL","xFilial('LBT')"},{"LBT_CODVEI","DA3_COD"} }, LBT->( IndexKey(1) ) )
	oModel:GetModel( "MdGridLBT" ):SetOptional(.T.) //-- Permite grid sem dados
	oModel:GetModel( "MdGridLBT" ):SetDescription("Compartimentos")
EndIf

If  cTMSRre <> "0"
	oModel:AddGrid('MdGridDJ8',"OMSA060_DA3", oStructDJ8,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/, /*bPosVal*/, /*BLoad*/  )
	oModel:SetRelation('MdGridDJ8',{ {'DJ8_FILIAL','xFilial("DJ8")'},{'DJ8_CODVEI','DA3_COD'} }, DJ8->( IndexKey(1) ) )
	oModel:GetModel( "MdGridDJ8" ):SetOptional(.T.) //-- Permite grid sem dados
	oModel:GetModel( 'MdGridDJ8' ):SetDescription(STR0037) //-- "Veiculos x Caracteristicas"
	oModel:GetModel( 'MdGridDJ8' ):SetUniqueLine( {"DJ8_CODCAR"} )
EndIf

oModel:SetDescription(STR0001) //-- Cadastro de veículos
oModel:GetModel("OMSA060_DA3"):SetDescription(STR0001)//-- Cadastro de veículos
oModel:SetPrimaryKey({"DA3_COD"})

Return ( oModel )

//-------------------------------------
/*	ViewDef
@author    	Caio Murakami
@return 		oView  View do Cadastro*/
//-------------------------------------

Static Function ViewDef()
Local oStruDA3  := FwFormStruct(2,'DA3')
Local oStruDAW  := FwFormStruct(2,'DAW')
Local oStruLBT  := FWFormStruct(2,"LBT",{|cCampo| AllTrim(cCampo)+"|" $ "LBT_NROCOM|LBT_CAPAC|LBT_NROLAC|"})
Local oStruDJ8  := FWFormStruct(2,"DJ8")
Local oModel    := FwLoadModel('OMSA060')
Local oView
Local nCount    := 0
Local lRastre   := AliasInDic("DAW") .And. nModulo == 43
Local cTitle    := ""
Local cResource := ""
Local bBloco
Local cTMSRre := SuperGetMV('MV_TMSRRE' ,,"0")

Local aButtons := {}

oStruDJ8:RemoveField ('DJ8_CODVEI')

//-- Ponto de Entrada OM060BUT - utilizado para incluir botoes especificos
If ExistBlock( "OM060BUT" )
	If Valtype( aUsrBut := Execblock( "OM060BUT", .F., .F. ) ) == "A"
		AEval( aUsrBut, { |x| AAdd( aButtons, x ) } )
	EndIf
EndIf

oView := FwFormView():New()

For nCount := 1 To Len(aButtons)
	cResource:= aButtons[nCount,1]
	bBloco   := aButtons[nCount,2]
	cTitle   := aButtons[nCount,3]
	oView:AddUserButton(cTitle,cResource,bBloco)
Next nCount

oView:SetModel(oModel)

If lRastre .And. !__lPyme .And. cTMSRre <> "0"

	oView:CreateHorizontalBox( "Field" , 060 )
	oView:CreateHorizontalBox( "FOLDER", 040 )
	
	oView:AddField('VwFieldDA3', oStruDA3 , 'OMSA060_DA3')
	oView:SetOwnerView('VwFieldDA3','Field')	
	oView:EnableTitleView('VwFieldDA3',STR0001) //-- Cadastro de veiculos

	oView:AddGrid( "VwGridDJ8", oStruDJ8, "MdGridDJ8" )
	oView:AddGrid( "VwGridDAW", oStruDAW, "MdGridDAW" )

	

	oView:CreateFolder( "PASTA", "FOLDER" )

	oView:AddSheet( "PASTA", "ABA01", STR0037 )  //Veiculo x Caracteristicas
	oView:AddSheet( "PASTA", "ABA02", STR0024 ) // Rastreadores

	oView:CreateHorizontalBox( "GridDJ8"  , 100,,,"PASTA","ABA01" )
	oView:CreateHorizontalBox( "GridDAW"  , 100,,,"PASTA","ABA02" )

	oView:SetOwnerView("VwGridDJ8", "GridDJ8" )
	oView:SetOwnerView("VwGridDAW", "GridDAW" )

	oView:AddIncrementView( "VwGridDJ8", "DJ8_ITEM" )
	oView:AddIncrementView( "VwGridDAW", "DAW_ITEM" )

ElseIf lRastre .And. !__lPyme

	oView:CreateHorizontalBox( 'Field', 070 )
	oView:CreateHorizontalBox( 'GRID' , 030 )
	
	oView:AddField('VwFieldDA3', oStruDA3 , 'OMSA060_DA3')
	oView:SetOwnerView('VwFieldDA3','Field')	
	oView:EnableTitleView('VwFieldDA3',STR0001) //-- Cadastro de veiculos

	oView:AddGrid( 'VwGridDAW', oStruDAW , 'MdGridDAW')

	oView:SetOwnerView('VwGridDAW','GRID')

	oView:AddIncrementField('VwGridDAW','DAW_ITEM')

	oView:EnableTitleView('VwGridDAW',STR0024) //-- Rastreadores

ElseIf HasTemplate("DCLEST") .And. AliasInDic("LBT")

	oView:CreateHorizontalBox( 'Field', 070 )
	oView:CreateHorizontalBox( "GRID" , 030 )
	
	oView:AddField('VwFieldDA3', oStruDA3 , 'OMSA060_DA3')
	oView:SetOwnerView('VwFieldDA3','Field')	
	oView:EnableTitleView('VwFieldDA3',STR0001) //-- Cadastro de veiculos

	oView:AddGrid( "VwGridLBT", oStruLBT , "MdGridLBT")

	oView:SetOwnerView("VwGridLBT","GRID")

	oView:AddIncrementField("VwGridLBT","LBT_NROCOM")

	oView:EnableTitleView("VwGridLBT","Compartimentos")

ElseIf cTMSRre <> "0"

	oView:CreateHorizontalBox( 'Field', 070 )
	oView:CreateHorizontalBox( 'GRID' , 030 )

	oView:AddField('VwFieldDA3', oStruDA3 , 'OMSA060_DA3')
	oView:SetOwnerView('VwFieldDA3','Field')	
	oView:EnableTitleView('VwFieldDA3',STR0001) //-- Cadastro de veiculos
	
	oView:AddGrid( 'VwGridDJ8', oStruDJ8 , 'MdGridDJ8')

	oView:SetOwnerView('VwGridDJ8','GRID')

	oView:AddIncrementView( "VwGridDJ8", "DJ8_ITEM" )

	oView:EnableTitleView('VwGridDJ8',STR0037) // "Veiculos x Caracteristicas"

Else
	oView:CreateHorizontalBox( "Field"	, 100 )
	
	oView:AddField('VwFieldDA3', oStruDA3 , 'OMSA060_DA3')
	oView:SetOwnerView('VwFieldDA3','Field')	
	oView:EnableTitleView('VwFieldDA3',STR0001) //-- Cadastro de veiculos
EndIf


Return oView

//-------------------------------------
/*PosVldMdl - Pos valid do Model
Validações da antiga TudoOk

@author  	Caio Murakami
@since 		08/02/2013
@return 		lRet 							*/
//-------------------------------------

Static Function PosVldMdl(oModel)

Local lRet   		:=.T.
Local cItem  	 	:= ""
Local aArea   		:= GetArea()
Local aAreaDA3		:= DA3->( GetArea())
Local aAreaDAK  	:= DAK->(GetArea())
Local aAreaSC5		:= SC5->(GetArea())
Local nPHist  		:= 0
Local nOperation	:= oModel:GetOperation()
Local lContVei 	 := .F.
Local cQuery    	:= ''
Local cAliasTRB 	:= ''
Local lMntTms   	:= (GetMV('MV_NGMNTMS',,'N') == 'S') //Ativa integracao TMS X MNT
Local cWhile    	:= ""
Local cComp     	:= ""
Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")

If nOperation <> 5

	If !Empty(M->DA3_CODFOR+M->DA3_LOJFOR)//nModulo == 43 .Or. nModulo == 39
		If !ExistCpo("SA2",M->DA3_CODFOR+M->DA3_LOJFOR,1)
			Help("",1,"OMSA06011")
			lRet := .F.
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Integracao com o Modulo de Transporte (TMS)                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If IntTms()
		If Empty(M->DA3_PLACA)
			Help(" ",1,"OMSA06001") // Campo Placa deve ser Preenchido !!!
			lRet := .F.
		EndIf
	EndIf

	If nModulo == 43 .and. IntTMS() .And. lRet
		If Empty(M->DA3_FROVEI)
			lRet := .F.
			Help(" ",1,"OMSA06012")  //-- Preenchimento do campo Frota, obrigatório para o módulo SIGATMS.
		ElseIf Empty(M->DA3_CODFOR)
			lRet := .F.
			Help(" ",1,"OMSA06013") //-- Preenchimento do campo Codigo do Proprietario obrigatório para o módulo SIGATMS
		ElseIf Empty(M->DA3_LOJFOR)
			lRet := .F.
			Help(" ",1,"OMSA06014") //-- Preenchimento do campo Loja do Proprietario obrigatório para o módulo SIGATMS.
		EndIf
	EndIf

	If lRet
		If ExistBlock( "OM060VLD" )
			lRet := ExecBlock( "OM060VLD", .F., .F. )
		EndIf
	EndIf

Else

	DbSelectArea("DA8")
	DbSetOrder(2)
	If DbSeek(xFilial("DA8")+DA3->DA3_COD)
		lRet := .F.
		Help(" ",1,"DS0600611",,DA8->DA8_COD,05,24) //"Veículo utilizado em Rotas de Entregas, exclusão não permitida.        Roteiro de Entregas:"
	EndIf

	If IntTms() .And. lMntTms
		If lRet
			DbSelectArea("STF")
			STF->(DbSetOrder(1))
			If !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STF")+AllTrim(DA3->DA3_CODBEM))
				Help(" ",1,"OMSA06004") //"Existe ordem de servico para o bem, nao e permitido a exclusao"
				lRet := .F.
			EndIf
		EndIf

		If lRet
			DbSelectArea("STJ")
			STJ->(DbSetOrder(2))
			If !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STJ")+ "B" +AllTrim(DA3->DA3_CODBEM))
				Help(" ",1,"OMSA06004") //"Existe ordem de servico para o bem, nao e permitido a exclusao"
				lRet := .F.
			ElseIf lRet .And. !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STJ")+ "L" +AllTrim(DA3->DA3_CODBEM))
				Help(" ",1,"OMSA06004") //"Existe ordem de servico para o bem, nao e permitido a exclusao"
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		If ExistBlock( "OM060DEL" )
			lRet := ExecBlock( "OM060DEL", .F., .F. )
		EndIf
	EndIf

	If lRet
		DbSelectArea("DAE")
		DAE->(DbSetOrder(1))
		DAE->(DbGoTop())
		While !Eof()
			If	xFilial("DAE") == DAE->DAE_FILIAL .And.;
				DA3->DA3_COD   == DAE->DAE_CODVEI
				Help(" ",1,"OMSA06006") //"O veiculo esta em uso no cadastro de regras, nao pode ser excluido.
				lRet := .F.
				Exit
			EndIf
			DAE->(DbSkip())
		EndDo
	EndIf

	//-- Nao permite a exclusao do veiculo quando o mesmo esta amarrado a uma montagem de cargas.
	If	lRet
		DbSelectArea("DAK")
		DAK->(DbSetOrder(1))
	#IFDEF TOP
		cAliasTRB:=GetNextAlias()
		cQuery := " SELECT DAK_FILIAL "
		cQuery += " FROM "+RetSqlName("DAK")+" WHERE"
		If	!Empty(xFilial("DA3"))
			cQuery += " DAK_FILIAL = '"+xFilial("DAK")+"' AND"
		EndIf
		cQuery += " DAK_CAMINH = '"+DA3->DA3_COD+"' AND"
		cQuery += " D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTRB,.F.,.T.)
		If (cAliasTRB)->(!Eof())
			Help(" ",1,"OMSA06007") //-- O veiculo esta em uso no Cadastro de Montagem de Carga,exclusao nao permitida.
			lRet := .F.
		EndIf
		(cAliasTRB)->(dbCloseArea())
	#ELSE
		cWhile := (If(Empty(xFilial("DA3")),"","DAK_FILIAL+" ))+"DAK_CAMINH"
		cComp  := (If(Empty(xFilial("DA3")),"",xFilial("DAK")))+DA3->DA3_COD
		DAK->(DbGoTop())
		While DAK->(!Eof())
			If	DAK->(&cWhile == cComp)
				Help(" ",1,"OMSA06007") //-- O veiculo esta em uso no Cadastro de Montagem de Carga,exclusao nao permitida.
				lRet := .F.
				Exit
			EndIf
			DAK->(DbSkip())
		EndDo
	#ENDIF
	EndIf

	If lRet
		DbSelectArea("SC5")
		SC5->(DbSetOrder(1))
		cAliasTRB:=GetNextAlias()
		cQuery := " SELECT C5_FILIAL "
		cQuery += " FROM "+RetSqlName("SC5")+" WHERE"
		cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND"
		cQuery += " C5_VEICULO = '"+DA3->DA3_COD+"' AND"
		cQuery += " D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTRB,.F.,.T.)
		If (cAliasTRB)->(!Eof())
			Help(" ",1,"OMSA06015") //-- O veiculo esta em uso no Cadastro de Pedido de Venda,exclusao nao permitida.
			lRet := .F.
		EndIf
		(cAliasTRB)->(dbCloseArea())
	EndIf

	If	lRet .And. IntTms() //-- Integracao com o TMS
		lContVei := GetMV('MV_CONTVEI',,.T.) //-- Verifica se o sistema controla veiculo/motorista
		//--Verifica se o veiculo esta relacionado a uma viagem antes de excluir
		#IFDEF TOP
			cAliasTRB:=GetNextAlias()
			cQuery := " SELECT DTR_FILORI, DTR_VIAGEM "
			cQuery += "  FROM "+RetSqlName("DTR")
			cQuery += " WHERE DTR_FILIAL = '"+xFilial("DTR")+"'"
			cQuery += "   AND ( DTR_CODVEI = '" + DA3->DA3_COD + "'"
			cQuery += "      OR DTR_CODRB1 = '" + DA3->DA3_COD + "'"
			cQuery += "      OR DTR_CODRB2 = '" + DA3->DA3_COD + "' ) "
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTRB,.F.,.T.)
			If (cAliasTRB)->(!Eof())
				MsgAlert(STR0007+AllTrim(DA3->DA3_COD)+STR0008+(cAliasTRB)->DTR_FILORI+"-"+(cAliasTRB)->DTR_VIAGEM) //"O Veiculo "###" nao pode ser excluido pois esta sendo utilizado na Viagem "
				lRet := .F.
			EndIf
			(cAliasTRB)->(dbCloseArea())
		#ENDIF
		If lRet .And. lContVei
			DTU->(DbSetOrder(2))
			If DTU->(MsSeek(xFilial("DTU")+DA3->DA3_COD))
				MsgAlert(STR0007+AllTrim(DA3->DA3_COD)+STR0009+DTU->DTU_NUMENT) //"O Veiculo "###" nao pode ser excluido pois esta sendo utilizado no Movimento de Veiculos "
				lRet := .F.
			EndIf
		EndIf
	EndIf

	//Altera a categoria do bem para nao integrado ao TMS.
	If IntTms() .And. lMntTms .And. lRet
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9")+DA3->DA3_CODBEM)
			RecLock("ST9",.F.)
			ST9->T9_CATBEM := "4"
			ST9->T9_CODTMS := Space(Len(ST9->T9_CODTMS))
			MsUnlock("ST9")
		EndIf
	EndIf
	DbSelectArea("DA8")
	DbSetOrder(1)

	RestArea( aAreaDA3 )
	RestArea( aArea )


EndIf

//Integração Protheus com SIGAGFE
If lRet .And. lIntGFE == .T. .And. cIntGFE2 $ "1S"
	If !InterGU8(nOperation,.F.,oModel)
		lRet := .F.
	EndIf

EndIf

RestArea( aAreaDAK )
RestArea(aAreaDA3)
RestArea(aArea   )
Return( lRet )

//-------------------------------------
/*	PosVldDAW()
Pós Valid do grid
Valida se o modelo possui mais de 2 rastreadores vinculados

@author  	Caio Murakami
@since 		21/05/2012
@return 		lRet
 */
//-------------------------------------
Static Function PosVldDAW(oModel)
Local lRet 		:= .T.
Local lVeiRas  := .F.

Local aSaveLine:=	FWSaveRows()
Local aArea		:= GetArea()

Local nCount	:= 0
Local nX			:= 0

Local oModelDA3:= oModel:GetModel('OMSA060_DA3')

For nCount := 1 To oModel:Length()
	oModel:GoLine(nCount)
	If !oModel:IsDeleted()
		If !OMS060Fabr()
			lRet := .F.
			Exit
		EndIf
		If oModel:GetValue("DAW_MSBLQL") == '2'
			lVeiRas := .T.
		EndIf
		nX ++
	EndIf
Next nCount

If nX > 2
	lRet := .F.
	Help(" ",,'OMSA06010') //--Não é permitido mais de 2 rastreadores por veículo
EndIf

If lRet .And. lVeiRas
 	oModelDA3:SetValue('OMSA060_DA3','DA3_VEIRAS','1')
Else
	If !lVeiRas
		oModelDA3:SetValue('OMSA060_DA3','DA3_VEIRAS','2')
	EndIf
EndIf

FWRestRows( aSaveLine )
RestArea(aArea)
Return lRet

//-------------------------------------
/*CommitMdL - Gravação manual do Model
Complemento da gravação

@author  	Caio Murakami
@since 		08/02/2013
@return 		lRet 							*/
//-------------------------------------

Static Function CommitMdL(oModel)

Local aArea   := GetArea()
Local lRet    := .T.
Local nOpc
Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")

//-- Obtem operacao que o Model esta realizando
nOpc := oModel:GetOperation()

Begin Transaction
If FwFormCommit(oModel)
	//-- Ponto de Entrada apos a gravacao dos dados
	If ExistBlock("OS060GRV")
		ExecBlock("OS060GRV",.F.,.F.,{nOpc})
	EndIf

	//Integração Protheus com SIGAGFE
	If lRet .And. lIntGFE == .T. .And. cIntGFE2 $ "1S"
		If !InterGU8(nOpc,.T.,oModel)
			lRet := .F.
		EndIf
	EndIf
EndIf
End Transaction

RestArea(aArea)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A060Vld   ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³ 22.02.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Geral                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060Vld()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function A060Vld(nOpc)

Local lRet     :=.T.
Local cCampo   := ReadVar()
Local aArea	   := GetArea()
Local lMntTms  := (GetMV('MV_NGMNTMS',,'N') == 'S') //Ativa integracao TMS X MNT
Local lContVei := GetMV('MV_CONTVEI',,.T.) //-- Verifica se o sistema controla veiculo/motorista
Default nOpc   := 3

If cCampo == "M->DA3_CODFOR"
	If !Empty(M->DA3_CODFOR) .And. !Empty(M->DA3_LOJFOR)
		SA2->(DbSetOrder(1))
		If SA2->(MsSeek(xFilial("SA2")+M->DA3_CODFOR+M->DA3_LOJFOR))
			If SA2->A2_MSBLQL == "1"
				HELP(" ",1,"REGBLOQ")
				lRet := .F.
			EndIf
		Else
			HELP(" ",1,"REGNOIS")
			lRet := .F.
		EndIf
	EndIf
EndIf

If IntTms()
	If cCampo $ 'M->DA3_ATIVO'
		//verifica se o usuario esta tentando desativar o veiculo com ele em uso
		If M->DA3_ATIVO == StrZero(2,Len(DA3->DA3_ATIVO) ) .And. nOpc == 4
			If	lContVei
				DTU->( DbSetOrder(2) )
				If	DTU->( MsSeek( xFilial("DTU") + M->DA3_COD + StrZero(1,Len(DTU->DTU_STATUS) ) ) ) .Or. ;	//verifica se existe status aberto
					DTU->( MsSeek( xFilial("DTU") + M->DA3_COD + StrZero(2,Len(DTU->DTU_STATUS) ) ) ) .Or. ;	//verifica se existe status liberado
					DTU->( MsSeek( xFilial("DTU") + M->DA3_COD + StrZero(3,Len(DTU->DTU_STATUS) ) ) )			//verifica se existe status reservado
					lRet := .F.
					Help(" ",1,"OMSA06005") //"O veiculo esta em uso no movimento de veiculos, não pode ser desativado
				EndIf
			EndIf
			If lRet
				lRet := TmsEmViag(,,M->DA3_COD,1,.T.)
			EndIf
		EndIf
	EndIf

	If lRet .And. lMntTms
		DbSelectArea("SIX")
		SIX->(DbSetOrder(1))
		If SIX->(MsSeek('DA35')) .And. "DA3_CODBEM" $ SIX->CHAVE //Validar a existencia do indice 5, criado recentemente
			If cCampo $ 'M->DA3_CODBEM'
				DbSelectArea("DA3")
				DbSetOrder(5)
				If !Empty(M->DA3_CODBEM) .And. MsSeek(xFilial("DA3")+AllTrim(M->DA3_CODBEM))
					Help(" ",1,"OMSA06002") //"Codigo do Bem ja utilizado em outro veiculo"
					lRet := .F.
				EndIf
			EndIf
		Else
			Final(STR0002) //"Favor rodar o u_updtms49 para criacao do indice necessario para esta rotina"
			lRet := .F.
		EndIf
		If cCampo $ 'M->DA3_CODBEM'
			If lRet
				DbSelectArea("STF")
				DbSetOrder(1)
				If !Inclui .And. !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STF")+AllTrim(DA3->DA3_CODBEM))
					Help(" ",1,"OMSA06003") //"Existe ordem de servico para o bem, nao e permitido a alteracao"
					lRet := .F.
				EndIf
			EndIf
			If lRet
				DbSelectArea("STJ")
				DbSetOrder(2)
				If !Inclui .And. !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STJ")+ "B" +AllTrim(DA3->DA3_CODBEM))
					Help(" ",1,"OMSA06003") //"Existe ordem de servico para o bem, nao e permitido a alteracao"
					lRet := .F.
				ElseIf lRet .And. !Inclui .And. !Empty(DA3->DA3_CODBEM) .And. MsSeek(xFilial("STJ")+ "L" +AllTrim(DA3->DA3_CODBEM))
					Help(" ",1,"OMSA06003") //"Existe ordem de servico para o bem, nao e permitido a alteracao"
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS060AtOp ³ Autor ³ Vitor Raspa          ³ Data ³ 07.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os dados do Veiculo no Cadastro da Operadora      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMS060AtOp()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OMS060AtOp(lAxCad)
Local aCodigos   := {}
Local nOpcao     := 0
Local cTipVei    := ''
Local lProcess   := .T.
Local lTMSOPdg   := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local oDlg

Private cCodOpe  := CriaVar('DEG->DEG_CODOPE',.F.)
Private cNomOpe  := CriaVar('DEG->DEG_NOMOPE',.F.)

Default lAxCad   := .F.


If lAxCad .And. MV_PAR01 == 2
	lProcess := .F.
ElseIf (lAxCad .And. MV_PAR01 == 1) .Or. !lAxCad
	lProcess := .T.
EndIf

If lProcess .And. lTMSOPdg

	DEFINE MSDIALOG oDlg FROM 00,00 TO 090,350 PIXEL TITLE STR0004 //-- 'Atualiza Dados na Operadora'

	@ 011,005 SAY Posicione( 'SX3',2,'DEG_CODOPE','X3_TITULO') SIZE 100,15 COLOR CLR_HBLUE PIXEL
	@ 010,045 MSGET cCodOpe  F3 "DEG" PICTURE  PesqPict("DEG","DEG_CODOPE") SIZE 6,9  ;
				VALID TMSValField(,.T.,'DEG_NOMOPE') .And. TMSValField(,.F.,'cNomOpe') PIXEL
	@ 010,070 MSGET cNomOpe WHEN .F. SIZE 100,9 PIXEL
	DEFINE SBUTTON FROM 30,115 TYPE 1 OF oDlg ENABLE ACTION (nOpcao := 1,oDlg:End())
	DEFINE SBUTTON FROM 30,145 TYPE 2 OF oDlg ENABLE ACTION (nOpcao := 0,oDlg:End())

	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpcao == 1
		cTipVei := Posicione('DUT',1,xFilial('DUT') + DA3->DA3_TIPVEI, 'DUT_CATVEI')
		If cTipVei == '3' //-- Carreta
			AAdd( aCodigos, {'','','',DA3->DA3_COD} )
		Else
			AAdd( aCodigos, {'','',DA3->DA3_COD,''} )
		EndIf

		CursorWait()
		MsgRun( STR0005,; //-- Realizando comunicacao com a Operadora...
				STR0006,; //-- Aguarde
				{|| TMSAtualOp( cCodOpe, IF(cTipVei <> '3', '3', '4'), aCodigos, .T. ) } )
		CursorArrow()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS060BloqºAutor  ³Marcelo C. Coutinho º Data ³  19/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Bloqueio e Desbloqueio de veículos na Filial               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OMS060Bloq( cTpMov )

Local aArea     := GetArea()
Local	cAliasQry := GetNextAlias()
Local cQuery    := ""

If Posicione('DUT',1,xFilial('DUT')+DA3->DA3_TIPVEI,'DUT_CATVEI') == '3' //-- Carreta
	cQuery := " SELECT DTR_CODRB1 AS DTR_CODVEI FROM "
	cQuery += RetSqlName('DTR') + " DTR, "
	cQuery += RetSqlName('DTQ') + " DTQ  "
	cQuery += "	 WHERE DTR.DTR_FILIAL = '" + xFilial('DTR') + "'"
	cQuery += "	   AND DTR.DTR_CODRB1 = '" + DA3->DA3_COD   + "'"
	cQuery += "    AND DTR.D_E_L_E_T_ = ' ' "
	cQuery += "    AND DTQ.DTQ_FILIAL = '" + xFilial('DTQ') + "' "
	cQuery += "    AND DTQ.DTQ_FILORI = DTR_FILORI"
	cQuery += "    AND DTQ.DTQ_VIAGEM = DTR_VIAGEM"
	cQuery += "    AND DTQ.DTQ_STATUS NOT IN ( '3', '9' )"
	cQuery += "    AND DTQ.D_E_L_E_T_ = ' '"
	cQuery += "  UNION "
	cQuery += " SELECT DTR_CODRB2 AS DTR_CODVEI FROM "
	cQuery += RetSqlName('DTR') + " DTR, "
	cQuery += RetSqlName('DTQ') + " DTQ  "
	cQuery += "	 WHERE DTR.DTR_FILIAL = '" + xFilial('DTR') + "'"
	cQuery += "	   AND DTR.DTR_CODRB2 = '" + DA3->DA3_COD   + "'"
	cQuery += "    AND DTR.D_E_L_E_T_ = ' ' "
 	cQuery += "    AND DTQ.DTQ_FILIAL = '" + xFilial('DTQ') + "' "
	cQuery += "    AND DTQ.DTQ_FILORI = DTR_FILORI"
	cQuery += "    AND DTQ.DTQ_VIAGEM = DTR_VIAGEM"
	cQuery += "    AND DTQ.DTQ_STATUS NOT IN ( '3', '9' )"
	cQuery += "    AND DTQ.D_E_L_E_T_ = ' '"
Else
	cQuery := " SELECT DTR_CODVEI AS DTR_CODVEI FROM "
	cQuery += RetSqlName('DTR') + " DTR, "
	cQuery += RetSqlName('DTQ') + " DTQ  "
	cQuery += "  WHERE DTR.DTR_FILIAL = '" + xFilial('DTR') + "' "
	cQuery += "    AND DTR.DTR_CODVEI = '" + DA3->DA3_COD   + "'"
	cQuery += "    AND DTR.D_E_L_E_T_ = ' '"
	cQuery += "    AND DTQ.DTQ_FILIAL = '" + xFilial('DTQ') + "' "
	cQuery += "    AND DTQ.DTQ_FILORI = DTR_FILORI"
	cQuery += "    AND DTQ.DTQ_VIAGEM = DTR_VIAGEM"
	cQuery += "    AND DTQ.DTQ_STATUS NOT IN ( '3', '9' )"
	cQuery += "    AND DTQ.D_E_L_E_T_ = ' '"
EndIf
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)

If (cAliasQry)->(Eof())

	If axVisual("DA3", DA3->(Recno()), 2 ) == 1

		RecLock('DA3', .F.)

		DA3->DA3_FILATU := cFilAnt
		DA3->DA3_STATUS := Iif( cTpMov == 'L', '2', '1' )

		MsUnLock()

		MsgAlert( STR0014 + Iif( cTpMov == 'L', STR0015, STR0016 ) )

	EndIf

Else

	MsgAlert( STR0027 + Chr(13)+Chr(13) + STR0028 )  //-- Opção Inválida + Veículo em viagem

EndIf

(cAliasQry)->(dbCloseArea())

RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma: ³AjustaHelpºAutor: ³David dos Santos    º Data:³ 08/06/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao:³ Ajusta os Help's.                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()
Local aHlpPor  := {}
Local aHlpIng  := {}
Local aHlpEsp  := {}

aHlpPor := {"O veiculo esta em uso no "      ,"Cadastro de Regras,"           ,"exclusao nao permitida."}
aHlpIng := {"The vehicle is in use in the "  ,"Delivery Rules File,"          ,"it cannot be deleted."}
aHlpEsp := {"El vehiculo esta en uso en el " ,"Archivo de reglas de entrega," ,"borrado no permitido."}
PutHelp("POMSA06006" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"O veiculo esta em uso no "      ,"Cadastro de Montagem de Carga,"    ,"exclusao nao permitida."}
aHlpIng := {"The vehicle is in use in the "  ,"Registration Assembly Charge,"     ,"it cannot be deleted."}
aHlpEsp := {"El vehiculo esta en uso en el " ,"Registro de carga de la Asamblea," ,"borrado no permitido."}
PutHelp("POMSA06007" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"O proprietário selecionado "      ,"esta bloqueado."}
aHlpIng := {"The owner selected "  ,"is locked."  }
aHlpEsp := {"El dueño escogido este" ,"bloqueado." }
PutHelp("POMSA06011" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"Preenchimento do campo Frota, ","obrigatório para o módulo SIGATMS."}
aHlpIng := {"Completing the field Fleet, ","required for the module SIGATMS."  }
aHlpEsp := {"Finalización de la Flota de campo,"," necesario para los SIGATMS módulo." }
PutHelp("POMSA06012" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"Preenchimento do campo Codigo ","do Proprietario obrigatório para o ","módulo SIGATMS"}
aHlpIng := {"Completing the field Code of ","Proprietario required for the module"," SIGATMS"  }
aHlpEsp := {"Completar el código de campo ","del módulo Proprietario obligatoria ","para SIGATMS" }
PutHelp("POMSA06013" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"Preenchimento do campo Loja do"," Proprietario obrigatório para ","o módulo SIGATMS."}
aHlpIng := {"Completing the field Shop Owner,"," required for the module SIGATMS."  }
aHlpEsp := {"Completando el dueño de la tienda"," de campo, necesario para los"," SIGATMS módulo." }
PutHelp("POMSA06014" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := {"O veiculo esta em uso no "      ,"Cadastro de Pedido de Venda,"    ,"exclusao nao permitida."}
aHlpIng := {"The vehicle is in use in the "  ,"Registration Request for Sale,"     ,"it cannot be deleted."}
aHlpEsp := {"El vehiculo esta en uso en el " ,"Solicitud de Registro de Venta," ,"borrado no permitido."}
PutHelp("POMSA06015" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

//AjustaHelp - Autor: Allan Luiz Nogueira - Data: 19/10/2012//

aHlpPor := {"Informe o segmento do ",  "veículo, ou seja, ",  "a que grupo ele pertence.",  "Ex.: Químico."}
aHlpIng := {"Inform segment of the "," vehicle, or to which"," group it belongs to. "," Ex: Chemical." }
aHlpEsp := {"Informar segmento del "," vehículo, o el grupo"," al que pertenece. ","Ejemplo: Química." }
PutHelp("PDA3_TIPGRP" ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := {"Descrição do Tipo de Transporte."}
aHlpIng := {"Description of type Transport."}
aHlpEsp := {"Descripción del tipo de transporte."}
PutHelp("PDA3_DESTRA",aHlpPor,aHlpIng,aHlpEsp,.T.)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX7 ³ Autor ³ Allan Nogueira ³ Data ³ 14/01/13        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Gatilho                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7()
Local aArea := GetArea()

dbSelectArea("SX7")
dbSetOrder(1)
If SX7->(MsSeek("DA3_CODFAV"+"001"))
	RecLock('SX7',.F.)
	SX7->X7_CONDIC    := ''
	MsUnLock()
EndIf

If SX7->(MsSeek("DA3_CODFAV"+"002"))
	RecLock('SX7',.F.)
	SX7->X7_CONDIC    := ''
	MsUnLock()
EndIf

RestArea( aArea )
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX3 ºAutor  ³Allan Luiz Nogueira º Data ³  18/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste da tabela SX3.                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local aArea    := GetArea()
Local cReserv  := ""
Local cUsado   := ""
Local cObrig   := ""
Local cOrdem   := ""

DbSelectArea("SX3")
DbSetOrder(2)

//-- Ajuste para pesquisar fornecedor com chave completa - 'ExistCpo("SA2",M->DA3_CODFOR+M->DA3_LOJFOR,1)'
If SX3->(MsSeek("DA3_CODFOR") .And. X3_VALID <> "A060Vld()")
	RecLock('SX3',.F.)
	SX3->X3_VALID := "A060Vld()"
	MsUnLock()
EndIf

If SX3->(MsSeek("DA3_LOJFOR") .And. !("Iif(Empty(M->DA3_CODFOR),Vazio(),.F.) .Or. ExistCPO('SA2',M->DA3_CODFOR+M->DA3_LOJFOR,1)" $ X3_VALID))
	RecLock('SX3', .F.)
	SX3->X3_VALID := "Iif(Empty(M->DA3_CODFOR),Vazio(),.F.) .Or. ExistCPO('SA2',M->DA3_CODFOR+M->DA3_LOJFOR,1)"
	MsUnlock()
EndIf

If SX3->(MsSeek("DA3_MUNPLA"))
	cReserv := SX3->X3_RESERV
	If SX3->(MsSeek("DA3_FROVEI"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
	If SX3->(MsSeek("DA3_CODFOR"))
		cObrig := SX3->X3_OBRIGAT
		cUsado := SX3->X3_USADO
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
	If SX3->(MsSeek("DA3_LOJFOR"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
	If SX3->(MsSeek('DA3_QTDEIX'))
		RecLock("SX3",.F.)
		SX3->X3_OBRIGAT := cObrig
		SX3->X3_RESERV  := cReserv
		SX3->X3_USADO   := cUsado
		MsUnlock()
	EndIf
	If SX3->(MsSeek('DA3_FILBAS'))
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		SX3->X3_USADO   := cUsado
		MsUnlock()
	EndIf
EndIf

If SX3->(MsSeek("DA3_TIPTRA"))
	cOrdem := SX3->X3_ORDEM
	If IntTms() .Or. SX3->X3_TAMANHO == 1
		//-- Usado no SIGATMS
		RecLock('SX3',.F.)
		SX3->X3_OBRIGAT := cObrig
		SX3->X3_VALID   := 'TMSVALFIELD("M->DA3_TIPTRA",.T.,"DA3_DESTRA")'
		SX3->X3_F3      := "DLC"
		SX3->X3_CBOX    := ""
		MsUnLock()
	Else
		//-- Usado no Capa de Lote confome atualizador NFEP11R1
		RecLock('SX3',.F.)
		SX3->X3_OBRIGAT := cObrig
		SX3->X3_VALID   := ""
		SX3->X3_F3      := ""
		SX3->X3_CBOX    := "R=rodoviario;AE=Aereo;AQ=Aquaviario;F=Ferroviario;D=Dutoviario;O=Outro"
		MsUnLock()
	EndIf
	If SX3->(!MsSeek("DA3_DESTRA"))
		cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdem := RetAsc(Str(cOrdem),2,.T.)
		RecLock('SX3', .T.)
		SX3->X3_ARQUIVO := 'DA3'
		SX3->X3_ORDEM   := '55'
		SX3->X3_CAMPO   := 'DA3_DESTRA'
		SX3->X3_TIPO    := 'C'
		SX3->X3_TAMANHO := 30
		SX3->X3_DECIMAL := 0
		SX3->X3_TITULO  := 'Desc.Tip.Tra'
		SX3->X3_DESCRIC := 'Desc. Tipo de Transporte '
		SX3->X3_PICTURE := '@!'
		SX3->X3_USADO   := cUsado
		SX3->X3_RELACAO := 'TMSVALFIELD("M->DA3_TIPTRA",.F.,"DA3_DESTRA")'
		SX3->X3_NIVEL   := 0
		SX3->X3_VISUAL  := 'V'
		SX3->X3_CONTEXT := 'V'
		MsUnLock()
	EndIf
EndIf

If SX3->(MsSeek("DA3_CAPACN"))
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	If SX3->( MsSeek('DA3_RENAVA') )
		RecLock('SX3', .F.)
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
EndIf

If SX3->(MsSeek("DA3_CODGRU"))
	cReserv := SX3->X3_RESERV
	If SX3->(MsSeek("DA3_MARVEI"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf

	If SX3->(MsSeek("DA3_CORVEI"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf

	If SX3->(MsSeek("DA3_ANOMOD"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf

	If SX3->(MsSeek("DA3_ANOFAB"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
EndIf

If SX3->(MsSeek("DA3_ALTINT"))
	cReserv := SX3->X3_RESERV
	If SX3->(MsSeek("DA3_CHASSI"))
		RecLock('SX3',.F.)
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
EndIf

//-- Ajustes do campo virtual: conteudo correto do inic.padrao
If SX3->(MsSeek("DA3_NOMGRP") .And. !Empty(X3_VALID))
	RecLock('SX3',.F.)
	SX3->X3_VALID   := ""
	SX3->X3_RELACAO := "IIF(INCLUI,'',TABELA('LC',DA3->DA3_TIPGRP,.F.))"
	MsUnLock()
EndIf

If SX3->(MsSeek("DA3_NOMFAV")) .And. Alltrim(SX3->X3_RELACAO) = 'A020NomFav()'
	RecLock('SX3',.F.)
	SX3->X3_RELACAO := "If(Inclui,'',Posicione('SA2',1,xFilial('SA2')+DA3->DA3_CODFAV+DA3->DA3_LOJFAV,'A2_NOME'))"
	MsUnLock()
EndIf

//Não retirar correção para o módulo faturamento
If SX3->(MsSeek("DA4_STATUS"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO:= 'Iif(nModulo == 43,"1","2")'
	SX3->( MsUnlock() )
Endif

	If SX3->(MsSeek('DA3_TIPVEI')) .And. SX3->X3_USADO <> cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO   := cUsado
		MsUnlock()
	EndIf
	If SX3->(MsSeek('DA3_DESTIP')) .And. SX3->X3_USADO <> cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO   := cUsado
		MsUnlock()
	EndIf


//Libera a tabela DUT para todos os módulos
DbSelectArea("SX3")
DbSetOrder(1)
If SX3->(MsSeek("DUT"))
	If SX3->X3_USADO <> cUsado
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO = 'DUT'
			If SX3->X3_CAMPO <> 'DUT_FILIAL'
				RecLock('SX3', .F.)
				SX3->X3_USADO  := cUsado
				MsUnLock()
			EndIf
			SX3->(DbSkip())
		EndDo
	EndIf
EndIf
	
	
RestArea(aArea)
Return( Nil )
//-------------------------------------------------------------------
/*OMS060Fabr
Validacao se o fornecedor selecionado é um fabricante de rastreador

@author  Caio Murakami
@since   21/05/2012
@version 1.0
*/
//-------------------------------------------------------------------
Function OMS060Fabr()
Local lRet 		:= .T.
Local aSaveLine:=	FWSaveRows()
Local aArea		:= GetArea()
Local oModel   := FwModelActive()
Local cSegAtiv := SuperGetMv("MV_SATVGER",,"")

oModel := oModel:GetModel("MdGridDAW")

SA2->(dbSetOrder(1))
If SA2->( dbSeek( xFilial("SA2") + oModel:GetValue("DAW_CODRAS") + oModel:GetValue("DAW_LOJRAS")) )
   If SA2->A2_SATIV1 $ cSegAtiv
   	lRet := .T.
	Else
		lRet := .F.
		oModel:GetModel():SetErrorMessage(oModel:GetId(),"DAW_CODRAS",,,, STR0039) //"Fabricante escolhido nao é uma empresa  de rastreamento. As empresas de rastreamento devem ter o campo  Segmentacao de Ativid. 1  (A2_SATIV1)="Gerenciamento de risco"."	
	EndIf
ElseIf Empty(oModel:GetValue("DAW_CODRAS"))
	lRet := .F.
Else
	lRet := .F.
	oModel:GetModel():SetErrorMessage(oModel:GetId(),"DAW_CODRAS",,,, STR0040 + cSegAtiv) //-- Informar no cadastro de fornecedor de rastreamento, o campo  Segmento de Negócio com o conteúdo cSegAtiv
EndIf

FwRestRows( aSaveLine )
RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*IntegDef

@author  Caio Murakami
@since   19/06/2012
@version 1.0
*/
//-------------------------------------------------------------------

Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local aRet := {}

aRet := OMSI060( cXML , nTypeTrans , cTypeMessage )

Return aRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX2 ºAutor  ³Caio Murakami       º Data ³  01/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste da tabela SX2.                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX2()
Local aArea := GetArea()

dbSelectArea("SX2")
dbSetOrder(1)

If SX2->(FieldPos("X2_SYSOBJ")) > 0
	If SX2->(DbSeek("DA3")) .And. !'OMSA060' $ SX2->X2_SYSOBJ
		RecLock('SX2', .F.)
		SX2->X2_UNICO := 'DA3_FILIAL+DA3_COD'
		SX2->X2_SYSOBJ:= 'OMSA060'
		MsUnlock()
	EndIf
EndIf
RestArea(aArea)

Return Nil

//-----------------------------------------------------
/*/	Integra a tabela DA3(Protheus) com GU8(SIGAGFE) a cada registro novo
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Static Function InterGU8(nOperation,lCommit,oModel)
Local aAreaGU8 	:= GU3->( GetArea() )
Local lRet 		:=  .T.
Local oModelGU8 := FWLoadModel("GFEA046")
Local nTpOpSetad
Local cMsg
Local cPropri  	:= ''
Local lNumProp 	:= SuperGetMv("MV_EMITMP",.F.,"0") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
Local oModelDA3	:= oModelGU8:GetModel('OMSA060_DA3')	
Default oModel 	:= Nil
	
	dbSelectArea("GU8")
	GU8->( dbSetOrder(1) )
	GU8->( dbSeek( xFilial("GU8")+M->DA3_COD ) )
	If !GU8->( Eof() ) .And. GU8->GU8_FILIAL == xFilial("GU8");
						 .And. AllTrim(GU8->GU8_CDVEIC) == AllTrim(M->DA3_COD)

		oModelGU8:SetOperation( MODEL_OPERATION_UPDATE )
		nTpOpSetad := MODEL_OPERATION_UPDATE
	Else
		oModelGU8:SetOperation( MODEL_OPERATION_INSERT )
		nTpOpSetad := MODEL_OPERATION_INSERT
	EndIf

	oModelGU8:Activate()


	If nOperation <> MODEL_OPERATION_DELETE
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_UFPLAC', M->DA3_ESTPLA )

		If lNumProp
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CDPROP', Posicione('GU3',12,xFilial('GU3')+M->DA3_CODFOR+M->DA3_LOJFOR,'GU3_CDEMIT') )
		Else
			oModelGU8:LoadValue( 'GFEA046_GU8', 'GU8_CDPROP', oModel:GetValue('OMSA060_DA3','DA3_CGCFOR'))
		EndIf

		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_TPPROP', IIF(M->DA3_FROVEI == "1","2","1") )
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_ALTUR' , M->DA3_ALTEXT )
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_LARGUR', M->DA3_LAREXT )
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_COMPRI', M->DA3_COMEXT )
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_VOLUT' , M->DA3_VOLMAX )
		oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CARGUT', M->DA3_CAPACM )

		If GU8->(FieldPos('GU8_TARA')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_TARA', 	M->DA3_TARA )
		EndIf
		If GU8->(FieldPos('GU8_MMOD')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_MMOD',   M->DA3_DESC )
		EndIf
		If GU8->(FieldPos('GU8_ANOFAB')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_ANOFAB', M->DA3_ANOFAB )
		EndIf
		If GU8->(FieldPos('GU8_RENAVA')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_RENAVA', M->DA3_RENAVA )
		EndIf
		If GU8->(FieldPos('GU8_CIV')) > 0 .And. DA3->(FieldPos('DA3_CIV')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CIV',    M->DA3_CIV )
		EndIf
		If GU8->(FieldPos('GU8_CIPP')) > 0 .And. DA3->(FieldPos('DA3_CIPP')) > 0
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CIPP',   M->DA3_CIPP )
		EndIf

		If M->DA3_ATIVO == "2"
			oModelGU8:LoadValue( "GFEA046_GU8", "GU8_SIT"  , "2" )
			oModelGU8:SetValue( "GFEA046_GU8", "GU8_DSSIT", STR0034 ) //"Veículo Inativo"
		Else
			oModelGU8:LoadValue( "GFEA046_GU8", "GU8_SIT"  , "1" )
			oModelGU8:SetValue( "GFEA046_GU8", "GU8_DSSIT", STR0038 )
		EndIf

		If nTpOpSetad == MODEL_OPERATION_UPDATE
			If nOperation == MODEL_OPERATION_INSERT
				oModelGU8:LoadValue( "GFEA046_GU8", "GU8_SIT"  , "1" )
				oModelGU8:SetValue( "GFEA046_GU8", "GU8_DSSIT", STR0038 )
			EndIf
		Else
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_FILIAL', xFilial("DA3") )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CDVEIC', M->DA3_COD )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CDTPVC', M->DA3_TIPVEI )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_PLACA' , M->DA3_PLACA )
		EndIf

		If nTpOpSetad == MODEL_OPERATION_UPDATE
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_FILIAL', xFilial("DA3") )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CDVEIC', M->DA3_COD )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_CDTPVC', M->DA3_TIPVEI )
			oModelGU8:SetValue( 'GFEA046_GU8', 'GU8_PLACA' , M->DA3_PLACA )
		EndIf

	Else
		If nTpOpSetad <> MODEL_OPERATION_INSERT
			oModelGU8:LoadValue( "GFEA046_GU8", "GU8_SIT"  , "2" )
			oModelGU8:SetValue( "GFEA046_GU8", "GU8_DSSIT", STR0035 ) //"Excluído no ERP"
		EndIf
	EndIf

	If nOperation != MODEL_OPERATION_DELETE .Or. nTpOpSetad != MODEL_OPERATION_INSERT
		If oModelGU8:VldData()
			If lCommit
				oModelGU8:CommitData()
			EndIf
		Else
			lRet := .F.
			cMsg := STR0036+CRLF+CRLF+oModelGU8:GetErrorMessage()[6]//"Inconsistência com o Frete Embarcador (SIGAGFE)"##
		EndIf
	EndIf

	oModelGU8:Deactivate()

	If !lRet
		Help( ,, STR0033,,cMsg, 1, 0 ) //"Atenção"
	EndIf

	RestArea( aAreaGU8 )

Return lRet
