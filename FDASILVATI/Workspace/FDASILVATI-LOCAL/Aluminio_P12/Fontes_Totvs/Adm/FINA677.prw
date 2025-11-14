#Include 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#Include 'FWMVCDef.ch'
#Include 'FINA677.CH'

#DEFINE OPER_INCLUI		3
#DEFINE OPER_ALTERA		4
#DEFINE OPER_CONFER		7
#DEFINE OPER_LIBFIN		10
#DEFINE OPER_ESTFIN		11
#DEFINE OPER_FINMX		12

Static __nOper 			:= 0 // Operacao da rotina
Static __cProcPrinc  	:= "FINA677"
Static __lConfirmar     := .T.
Static __lConfReprova 	:= .F.
Static __lBTNEstornar	:= .F.
Static aUser			:= {}
Static lWhenItem		:= .F.
Static lWhenTot			:= .F.
Static lAuto			:= .F.
Static lEstorna			:= .F.


//-------------------------------------------------------------------
/*/{Protheus.doc} FINA677
Manutenção de prestação de contas de viagem

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FINA677()
Local oBrowse
Local lDefTop 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local lRet 		:= .T.

// Incluido por causa da rotina MSDOCUMENT, o MVC não precisa de nenhuma variável private
Private cCadastro	:= STR0001 //"Prestação de Contas"
Private aRotina		:= MenuDef()
Private cFiltro		:= ""

If !lDefTop
	Help("  ",1,"FIN677TOP",,STR0042,1,0) //"Função disponível apenas para ambientes TopConnect"
	Return
EndIf

ChkFile("FLF")
ChkFile("FLE")

//Valida e retorna filtro de visao do usuário do adiantamento de viagens
lRet := F677FilBrowse (@cFiltro)

If lRet
	SetKey (VK_F12,{|| pergunte("F677REC",.T.)})
	
	dbSelectArea('FLF')
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( 'FLF' )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetFilterDefault( cFiltro )

	//Legenda
	oBrowse:AddLegend( "FLF_STATUS == '1'", "GREEN"		, STR0002 ) //"Em aberto"
	oBrowse:AddLegend( "FLF_STATUS == '2'", "YELLOW"	, STR0003 ) //"Em conferência sem bloqueio"
	oBrowse:AddLegend( "FLF_STATUS == '3'", "ORANGE"	, STR0004 ) //"Em conferência com bloqueio"
	oBrowse:AddLegend( "FLF_STATUS == '4'", "PINK"		, STR0005 ) //"Em avaliação do gestor"
	oBrowse:AddLegend( "FLF_STATUS == '5'", "BLACK"		, STR0006 ) //"Reprovada"
	oBrowse:AddLegend( "FLF_STATUS == '6'", "BLUE"		, STR0007 ) //"Aprovada"
	oBrowse:AddLegend( "FLF_STATUS == '7'", "RED"		, STR0008 ) //"Em avaliação do financeiro"
	oBrowse:AddLegend( "FLF_STATUS == '8'", "BROWN"		, STR0009 ) //"Finalizada"
	oBrowse:AddLegend( "FLF_STATUS == '9'", "WHITE"		, STR0010 ) //"Faturada"

	oBrowse:Activate()
Endif

Return

/*/{Protheus.doc} MenuDef
Definição do Menu

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0011				ACTION 'VIEWDEF.FINA677'  		OPERATION 2 ACCESS 0  	//"Visualizar"
ADD OPTION aRotina TITLE STR0012				ACTION 'F677INCLUI'				OPERATION 3 ACCESS 0 	//"Prestação Avulsa"
ADD OPTION aRotina TITLE STR0013				ACTION 'F677ALTER'				OPERATION 4 ACCESS 0 	//"Alterar"
ADD OPTION aRotina TITLE STR0014				ACTION 'VIEWDEF.FINA677'			OPERATION 5 ACCESS 0  	//"Excluir"
ADD OPTION aRotina TITLE STR0015				ACTION 'F677ENVCON'				OPERATION 6 ACCESS 0 	//"Enc. p/ Confer."
ADD OPTION aRotina TITLE STR0016				ACTION 'F677CONFER'				OPERATION 7 ACCESS 0 	//"Conferir"
ADD OPTION aRotina TITLE STR0017				ACTION 'F677APROVA'				OPERATION 8 ACCESS 0  	//"Aprovação"
ADD OPTION aRotina TITLE STR0018				ACTION 'VIEWDEF.FINA677HIS'		OPERATION 2 ACCESS 0  	//"Hist. Aprovação"
ADD OPTION aRotina TITLE STR0019				ACTION 'F677LIBFIN'				OPERATION 10 ACCESS 0  	//"Liberar Financ."
ADD OPTION aRotina TITLE STR0020				ACTION 'F677ESTFIN'				OPERATION 11 ACCESS 0  	//"Estornar Lib."
ADD OPTION aRotina TITLE STR0021				ACTION 'F677FINMX'				OPERATION 12 ACCESS 0  	//"Conf. Moeda Extr."
ADD OPTION aRotina Title STR0102            	ACTION 'FN693AFAT'             	OPERATION  4 ACCESS 0   //"Faturar"
ADD OPTION aRotina Title STR0103            	ACTION 'FN693ADEL'             	OPERATION  5 ACCESS 0   //"Estornar Fatura"
ADD OPTION aRotina TITLE STR0122   			ACTION 'FINR677'              	OPERATION 13 ACCESS 0   //"Relatório"

Return aRotina



//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel := NIL
Local oStr1:= FWFormStruct(1,'FLF')
Local oStr2:= FWFormStruct(1,'FLE')
Local oStr3:= FWFormStruct(1,'FLD')
Local oStr4:= FWFormStruct(1,'FLF')


oModel := MPFormModel():New('FINA677',,{||F677TUDOOK()},{ |oModel| F677AGRVMD( oModel ) })
oModel:SetDescription(STR0001) //"Prestação de Contas"

oModel:addFields('FLFMASTER',,oStr1,,{||F677VALFLF()},)
oModel:addGrid('FLEDETAIL','FLFMASTER',oStr2,,{||F677LPOS()},,{||F677DETOK()})
oModel:addGrid('FLDDETAIL','FLFMASTER',oStr3,,,,,)
oModel:addGrid('AUXDETAIL','FLFMASTER',oStr4)

oModel:SetRelation('FLDDETAIL', { { 'FLD_FILIAL', 'FLF_FILIAL' }, { 'FLD_VIAGEM', 'FLF_VIAGEM' }, { 'FLD_PARTIC', 'FLF_PARTIC' } }, FLD->(IndexKey(1)) )
oModel:SetRelation('FLEDETAIL', { { 'FLE_FILIAL', 'xFilial("FLE")' }, { 'FLE_TIPO', 'FLF_TIPO' }, { 'FLE_PRESTA', 'FLF_PRESTA' }, { 'FLE_PARTIC', 'FLF_PARTIC' } }, FLE->(IndexKey(1)) )
oModel:SetRelation('AUXDETAIL', { { 'FLF_FILIAL', 'FLF_FILIAL' }, { 'FLF_TIPO', 'FLF_TIPO' }, { 'FLF_PRESTA', 'FLF_PRESTA' }, { 'FLF_PARTIC', 'FLF_PARTIC' } }, FLF->(IndexKey(1)) )

oModel:getModel('FLFMASTER'):SetDescription(STR0001) //"Prestação de Contas"
oModel:getModel('FLEDETAIL'):SetDescription('FLEDETAIL')
oModel:getModel('AUXDETAIL'):SetDescription('AUXDETAIL')
oModel:getModel('FLDDETAIL'):SetOnlyQuery(.T.)

oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLDDETAIL', 'FLD_VALAPR', 'ADIANT1', 'SUM', {|oModel| F677Moeda(oModel,'1',"FLD")}, /*bInitValue*/,STR0022+" "+STR0027  /*cTitle*/, /*bFormula*/) // "Adiantam."//"(R$)"
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'TOTAL1'  , 'SUM', {|oModel| F677Moeda(oModel,'1',"FLE")}, /*bInitValue*/,STR0023+" "+STR0027 /*cTitle*/, /*bFormula*/) //'Despesas (R$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_VALREE', 'VALREE1', 'SUM', {|oModel| F677Moeda(oModel,'1',"FLE")}, /*bInitValue*/,STR0024+" "+STR0027 /*cTitle*/, /*bFormula*/) //'Reembols. (R$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_DESCON', 'DESCON1', 'SUM', {|oModel| F677Desco(oModel,'1',"FLE")}, /*bInitValue*/,STR0025+" "+STR0027 /*cTitle*/, /*bFormula*/) //'Desconto (R$)'
//oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'SALDO1' , 'FORMULA',/*bCondicao*/, /*bInitValue*/,STR0026+" "+STR0027 /*cTitle*/, {|oModel| F677SALDO(oModel,'1')}) //'Saldo (R$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'AUXDETAIL', 'FLF_TDESP1', 'SALDO1', 'FORMULA', /*bCondition*/, /*bInitValue*/,STR0026+" "+STR0027 /*cTitle*/, {|oModel| F677SALDO(oModel,'1')} /*bFormula*/)


oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLDDETAIL', 'FLD_VALAPR', 'ADIANT2', 'SUM', {|oModel| F677Moeda(oModel,'2|9',"FLD")}, /*bInitValue*/,STR0022+" "+STR0028 /*cTitle*/, /*bFormula*/) //'Adiantam. (US$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'TOTAL2'  , 'SUM', {|oModel| F677Moeda(oModel,'2|9',"FLE")}, /*bInitValue*/,STR0023+" "+STR0028  /*cTitle*/, /*bFormula*/) //'Despesas (US$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_VALREE', 'VALREE2', 'SUM', {|oModel| F677Moeda(oModel,'2|9',"FLE")}, /*bInitValue*/,STR0024+" "+STR0028  /*cTitle*/, /*bFormula*/) //'Reembols. (US$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_DESCON', 'DESCON2', 'SUM', {|oModel| F677Desco(oModel,'2|9',"FLE")}, /*bInitValue*/,STR0025+" "+STR0028  /*cTitle*/, /*bFormula*/) //'Desconto (US$)'
//oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'SALDO2', 'FORMULA', /*bCondicao*/, /*bInitValue*/,STR0026+" "+STR0028  /*cTitle*/, {|oModel| F677SALDO(oModel,'2')}) //'Saldo (US$)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'AUXDETAIL', 'FLF_TDESP2', 'SALDO2', 'FORMULA', /*bCondicao*/, /*bInitValue*/,STR0026+" "+STR0028  /*cTitle*/, {|oModel| F677SALDO(oModel,'2')}) //'Saldo (US$)'

oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLDDETAIL', 'FLD_VALAPR', 'ADIANT3', 'SUM', {|oModel| F677Moeda(oModel,'3',"FLD")}, /*bInitValue*/,STR0022+" "+STR0029 /*cTitle*/, /*bFormula*/) //'Adiantam. (€)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'TOTAL3'  , 'SUM', {|oModel| F677Moeda(oModel,'3',"FLE")}, /*bInitValue*/,STR0023+" "+STR0029 /*cTitle*/, /*bFormula*/) //'Despesas (€)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_VALREE', 'VALREE3', 'SUM', {|oModel| F677Moeda(oModel,'3',"FLE")}, /*bInitValue*/,STR0024+" "+STR0029 /*cTitle*/, /*bFormula*/) //Reembols. (€)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_DESCON', 'DESCON3', 'SUM', {|oModel| F677Desco(oModel,'3',"FLE")}, /*bInitValue*/,STR0025+" "+STR0029 /*cTitle*/, /*bFormula*/) //'Desconto (€)'
//oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'FLEDETAIL', 'FLE_TOTAL', 'SALDO3', 'FORMULA', /*bCondicao*/, /*bInitValue*/,STR0026+" "+STR0029/*cTitle*/, {|oModel| F677SALDO(oModel,'3')}) //'Saldo (€)'
oModel:AddCalc( 'TOTAL', 'FLFMASTER', 'AUXDETAIL', 'FLF_TDESP3', 'SALDO3', 'FORMULA', /*bCondicao*/, /*bInitValue*/,STR0026+" "+STR0029/*cTitle*/, {|oModel| F677SALDO(oModel,'3')}) //'Saldo (€)'


oModel:getModel('FLEDETAIL'):SetOptional(.T.)
oModel:getModel('FLDDETAIL'):SetOptional(.T.)
oModel:getModel('AUXDETAIL'):SetOptional(.T.)
oModel:getModel('FLDDETAIL'):SetNoInsertLine( .T. )
oModel:getModel('FLDDETAIL'):SetNoUpdateLine( .T. )
oModel:getModel('FLDDETAIL'):SetNoDeleteLine( .T. )
oModel:getModel('AUXDETAIL'):SetOnlyQuery(.T.)


If lAuto
	oStr1:SetProperty('*' , MODEL_FIELD_WHEN , {|| .T. } )
Else

	oStr3:AddField(STR0030,STR0030,"FLDSTATUS","C",16,0,{|| .T.},NIL,{},NIL,FwBuildFeature( STRUCT_FEATURE_INIPAD,"F667STATUS(FLD->FLD_STATUS)"),NIL,NIL,.T.) // "Status"

	If __nOper == OPER_CONFER
		oStr1:SetProperty( '*' , MODEL_FIELD_WHEN , {|| .F. } )
		oStr1:SetProperty('FLF_OBCONF' , MODEL_FIELD_WHEN , {|| .T. } )
		oStr1:SetProperty('FLF_FATCLI' , MODEL_FIELD_WHEN , {|| .T. } )
		oStr1:SetProperty('FLF_FATEMP' , MODEL_FIELD_WHEN , {|| .T. } )

		oStr2:SetProperty( '*' , MODEL_FIELD_WHEN , {|| .F. } )

		oStr2:SetProperty('FLE_DESCON' , MODEL_FIELD_WHEN , {|| .T. } )
		oStr2:SetProperty('FLE_DETDES' , MODEL_FIELD_WHEN , {|| .T. } )

		oModel:getModel('FLEDETAIL'):SetNoInsertLine( .T. )
		oModel:getModel('FLEDETAIL'):SetNoDeleteLine( .T. )

	Else
		oStr1:SetProperty('FLF_OBCONF' , MODEL_FIELD_WHEN , {|| .F. } )
		oStr2:SetProperty('FLE_DESCON' , MODEL_FIELD_WHEN , {|| .F. } )
		oStr2:SetProperty('FLE_DETDES' , MODEL_FIELD_WHEN , {|| .F. } )
		oStr2:SetProperty('FLE_ITEM' , MODEL_FIELD_WHEN , {|| lWhenItem } )
		oStr2:SetProperty('FLE_TOTAL' , MODEL_FIELD_WHEN , {|| F677When(oModel,'FLE_TOTAL') } )
		oStr2:SetProperty('FLE_TXCONV' , MODEL_FIELD_WHEN , {|| F677When(oModel,'FLE_TXCONV') } )
	EndIf


	oStr1:SetProperty( "FLF_PARTIC"  	, MODEL_FIELD_INIT, {|| aUser[1] }  )
	oStr2:AddTrigger( "FLE_QUANT"  	, "FLE_TOTAL"	  	, {|| .T. }  , {|| F677QUANT() }  )
	oStr2:AddTrigger( "FLE_MOEDA"  	, "FLE_TXCONV"	  	, {|| .T. }  , {|| 0 }  )
	oStr2:AddTrigger( "FLE_DESPES"  	, "FLE_VALUNI"	  	, {|| .T. }  , {|| F677VALUNI() }  )
	oStr2:AddTrigger( "FLE_DATA"  		, "FLE_VALUNI"	  	, {|| .T. }  , {|| F677VALUNI() }  )
EndIf

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel 		:= ModelDef()
Local oStr1		:= FWFormStruct(2, 'FLF')
Local oStr2		:= FWFormStruct(2, 'FLE')
Local oStr3		:= FWFormStruct(2, 'FLD')
Local oStr4		:= FWCalcStruct( oModel:GetModel('TOTAL') )
Local nOperation 	:= oModel:GetOperation()
Local aUserCft	:= {}	

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('FLFMASTER' , oStr1,'FLFMASTER' )
oView:AddGrid('FLEDETAIL' , oStr2,'FLEDETAIL')

oView:CreateHorizontalBox( 'BOXFORM1', 26)
oView:CreateHorizontalBox( 'DETAIL', 51)

oView:CreateFolder( 'FOLDER', 'DETAIL')
oView:AddSheet('FOLDER','DESPES',STR0023) // "Despesas"

oView:AddGrid('FLDDETAIL' , oStr3,'FLDDETAIL')
oView:AddSheet('FOLDER','ADIANT',STR0031)  //"Adiantamento"

oStr3:RemoveField( 'FLD_PARCEL' )
oStr3:RemoveField( 'FLD_TITULO' )
oStr3:RemoveField( 'FLD_TIPO' )
oStr3:RemoveField( 'FLD_PREFIX' )
oStr3:RemoveField( 'FLD_LOJA' )
oStr3:RemoveField( 'FLD_FORNEC' )
oStr3:RemoveField( 'FLD_OBSAPR' )
oStr3:RemoveField( 'FLD_NOMEAP' )
oStr3:RemoveField( 'FLD_APROV' )
oStr3:RemoveField( 'FLD_NOMESO' )
oStr3:RemoveField( 'FLD_SOLIC' )
oStr3:RemoveField( 'FLD_NOMEPA' )
oStr3:RemoveField( 'FLD_PARTIC' )
oStr3:RemoveField( 'FLD_ITEM' )
oStr3:RemoveField( 'FLD_STATUS' )

oStr3:AddField( 'FLDSTATUS','1',STR0030,STR0030,, 'Get',,,,.F.,,,,,,.T. ) // "Status"
oStr3:RemoveField( 'FLD_VIAGEM' )
oView:CreateHorizontalBox( 'BOXFORM10', 100,, , 'FOLDER', 'ADIANT')

oView:SetOwnerView('FLDDETAIL','BOXFORM10')
oView:SetViewProperty('FLDDETAIL' , 'ONLYVIEW' )
oView:EnableTitleView('FLDDETAIL' , STR0031)  //"Adiantamento"

oStr2:RemoveField( 'FLE_PARTIC' )
oStr2:RemoveField( 'FLE_PRESTA' )
oStr2:RemoveField( 'FLE_VALUNI' )
oStr2:RemoveField( 'FLE_TIPO' )

oView:CreateHorizontalBox( 'BOXFORM8', 100, /*owner*/, /*lUsePixel*/, 'FOLDER', 'DESPES')

oView:SetOwnerView('FLFMASTER','BOXFORM1')
oView:SetOwnerView('FLEDETAIL','BOXFORM8')

oView:EnableTitleView('FLFMASTER' , STR0001) // "Prestação de Contas"
oView:EnableTitleView('FLEDETAIL' , STR0023) // "Despesas"

oStr1:RemoveField('FLF_TDESP1')
oStr1:RemoveField('FLF_TVLRE1')
oStr1:RemoveField('FLF_TDESP2')
oStr1:RemoveField('FLF_TVLRE2')
oStr1:RemoveField('FLF_TDESP3')
oStr1:RemoveField('FLF_TVLRE3')
oStr1:RemoveField('FLF_TDESC1')
oStr1:RemoveField('FLF_TDESC2')
oStr1:RemoveField('FLF_TDESC3')
oStr1:RemoveField('FLF_TADIA1')
oStr1:RemoveField('FLF_TADIA2')
oStr1:RemoveField('FLF_TADIA3')

oView:AddIncrementField('FLEDETAIL', 'FLE_ITEM' )

oView:AddField('TOTALIZADOR', oStr4,'TOTAL')
oView:CreateHorizontalBox( 'TOTAL', 23,,.F.)
oView:CreateVerticalBox( 'BOXFORM9', 100, 'TOTAL')
oView:SetOwnerView('TOTALIZADOR','BOXFORM9')

oView:EnableTitleView('TOTALIZADOR' , STR0032) //"Totalizador"

If !lAuto
	oModel:SetVldActivate( {|oModel| F677AVLMod(oModel) } )
	oModel:SetActivate( {|oModel| F677LoadMod(oModel) } )
EndIf

oView:SetCloseOnOk({||.T.})

If  __nOper == OPER_CONFER
	oView:AddUserButton( STR0033, 'OK', {|oView| F677REPROVA(oView) } )	 // "Reprovar"
EndIf

If  __nOper == OPER_FINMX
	oView:AddUserButton( IIF(__lBTNEstornar,STR0098,STR0034), 'OK', {|oView|  F677CONFMX(oView) } )	 // "Confirmar"//"Estornar
EndIf

If  __nOper == OPER_ESTFIN
	oView:AddUserButton( STR0034, 'OK', {|oView|  F677CESTPG(oView) } )	// "Confirmar"
EndIf

If  __nOper == OPER_ALTERA .Or.  __nOper == OPER_INCLUI .Or.  __nOper == OPER_CONFER
	oView:AddUserButton(STR0100, 'OK', {|oView|  F677RECALC(oView) } )	// "Recalcula"
EndIf

If  __nOper == OPER_LIBFIN
	oView:AddUserButton( STR0084, 'OK', {|oView|  F677LibOK(oView,.F.) } )	// "Liberar Finaceiro"
	oView:AddUserButton( STR0115, 'OK', {|oView|  F677LibOK(oView,.T.) } )	// "Abonar"
EndIf

//Habilita opção para o substituto da prestação de contas alterar o viajante da avulsa
If __nOper == OPER_INCLUI
	If RD0->(FieldPos("RD0_USRPRE")) > 0
		oView:AddUserButton( "Alt. Viajante", 'OK', {|oView|  F677AltVjt(oView) } )	
	EndIf
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} F667FilBrowse
Filtro da Browse

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function F677FilBrowse (cFiltro)

Local cIdUser		:= __cUserId
Local cUsuarios	:= ""
Local cStatus		:= ""
Local cParticDe	:= PAD(" ", Len(FLF->FLF_PARTIC)) // Space(Len(SE1->E1_NATUREZ))
Local cParticAte	:= PAD("ZZ", Len(FLF->FLF_PARTIC)) // Space(Len(SE1->E1_NATUREZ))
Local nParCont	:= 0
Local nX			:= 0
Local nY			:= 0
Local lContinua 	:= .T.
Local lTodos		:= .F.
Local aPerguntas	:= {}
Local aUsers		:= {}
Local aUserCft	:= {}
Local aParam		:= {}
Local dDataIni	:= FirstDay(dDataBase)
Local dDataFim	:= LastDay(dDataBase)

DEFAULT cFiltro := ""

//Valida acesso do usuário
aUsers := FN683PARTI()

//Usuario sem qualquer acesso
If Alltrim(aUsers[1]) == "NO"
	Help("  ",1,"NO_ACCESSS_677",,STR0041,1,0) // "Usuário sem acesso para manipular adiantamentos de viagem."
	lContinua := .F.
ElseIf Alltrim(aUsers[1]) == "ALL"
	lTodos := .T.
Else
	dbSelectArea("RD0")
	aAreaRD0 := RD0->(GetArea())
	RD0->(dbSetOrder(1))
	
	For nX := 1 to Len(aUsers)
		cUsuarios += Alltrim(aUsers[nX])+"|"
		
		//Valida se o usuário possui um substituto para a prestação de contas, e permite o acesso
		aUserCft := F677GetUPC(aUsers[nX])
		For nY := 1 to Len(aUserCft)	
			cUsuarios += Alltrim(aUserCft[nY]) +"|" //seta o participante do qual ele é substituto para a prestação de contas
		Next nY

	Next nX
Endif

If lContinua
	aPerguntas := { { 1, STR0035	, cParticDe  ,"@!",'.T.',"RD0",".T.",60, .F.},;
					{ 1, STR0036	, cParticAte ,"@!",'.T.',"RD0",".T.",60, .F.},;
					{ 1, STR0037 	, dDataIni   ,""  ,'.T.',""   ,".T.",50, .T.},;
					{ 1, STR0038	, dDataFim   ,""  ,'.T.',""   ,".T.",50, .T.},;
					{ 9, STR0030    , 100, 12 , .T. },;
					{ 5, STR0002	, .T., 100,, .T. },;
					{ 5, STR0003	, .T., 100,, .T. },;
					{ 5, STR0004	, .T., 100,, .T. },;
					{ 5, STR0005	, .T., 100,, .T. },;
					{ 5, STR0006	, .T., 100,, .T. },;
					{ 5, STR0007	, .T., 100,, .T. },;
					{ 5, STR0008	, .T., 100,, .T. },;
					{ 5, STR0009	, .T., 100,, .T. },;
					{ 5, STR0010    , .T., 100,, .T. }}

	lContinua := ParamBox( aPerguntas,STR0039+" - "+STR0001,aParam,{||.T.},,,,,,FunName(),.T.,.T.) //"Parâmetros"//"Prestação de Contas"

	//-----------------------------------------------------------
	// Garantindo que os valores do parambox estarão nas devidas variáveis MV_PARXX
	//-----------------------------------------------------------
	If lContinua
		For nParCont := 1 To Len(aParam)
			&("MV_PAR"+CVALTOCHAR(nParCont)) := aParam[nParCont]
		Next nParCont

		dDataIni	:= mv_par03
		dDataFim	:= mv_par04

		//Valida se selecionou algum Status para filtro
		//Caso contrário, sai da rotina
		If !mv_par06 .and. !mv_par07 .and.!mv_par08 .and.!mv_par09 .and.!mv_par10 .and.!mv_par11 .and.!mv_par12 .and. !mv_par13 .and. !mv_par14
			cFiltro := ""
			lContinua := .F.
		Endif
	Endif

Endif

If lContinua

	//Participantes De/Até
	//Usuario tem acesso irrestrito
	If lTodos
		cFiltro := "FLF_PARTIC >= '"+ cParticDe + "' .and. FLF_PARTIC <= '"+ cParticAte + "' .and. "
	Else
		cFiltro := "FLF_PARTIC $ '" + cUsuarios + "' .and. "
	Endif

	//Datas de inicio da viagem
	cFiltro += "DTOS(FLF_DTINI) >= '"+ DTOS(dDataIni) + "' .and. "
	cFiltro += "DTOS(FLF_DTINI) <= '"+ DTOS(dDataFim) + "' "

	/*/
		Status:
		1 = Em aberto
		2 = Em conferência
		3 = Com bloqueio
		4 = Em avaliação
		5 = Reprovada
		6 = Aprovada
		7 = Liberado pagto
		8 = Finalizada
		9 = Faturada
	/*/

	//Se não forem selecionados todos os status, avalio cada um deles
	If !(mv_par06 .and. mv_par07 .and. mv_par08 .and. mv_par09 .and. mv_par10 .and. mv_par11 .and. mv_par12 .and.  mv_par13 .and.  mv_par14)

		If mv_par06
			cStatus += "1|"
		Endif

		If mv_par07
			cStatus += "2|"
		Endif

		If mv_par08
			cStatus += "3|"
		Endif

		If mv_par09
			cStatus += "4|"
		Endif

		If mv_par10
			cStatus += "5|"
		Endif

		If mv_par11
			cStatus += "6|"
		Endif

		If mv_par12
			cStatus += "7|"
		Endif

		If mv_par13
			cStatus += "8|"
		Endif

		If mv_par14
			cStatus += "9|"
		Endif

		//Monta a expressao de filtro
		If !Empty(cStatus)
			If !Empty(cFiltro)
				cFiltro += " .and. "
			Endif
			cFiltro += "FLF_STATUS $ '"+ cStatus+"' "
		Endif
	Endif
Endif

Return lContinua


//-------------------------------------------------------------------
/*/{Protheus.doc} F677LoadMod
Carrega o Model

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function F677LoadMod(oModel)

Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local aSaveLines	:= {}
Local nX			:= 0

If __nOper == OPER_INCLUI
	If Empty(aUser)
		FINXUser(__cUserId,@aUser,.T.)
	Endif

	oModel:LoadValue('FLFMASTER','FLF_NOMEPA' , aUser[2] )

EndIf

If __nOper == OPER_ALTERA .And. lEstorna
	aSaveLines  := FWSaveRows()
	For nX := 1 To oModelFLE:Length()
		oModelFLE:GoLine( nX )
		If !oModelFLE:IsDeleted()
			oModelFLE:LoadValue('FLE_DESCON' , 0 )
			oModelFLE:LoadValue('FLE_DETDES' , "" )
   		Endif
   	Next
   	FWRestRows(aSaveLines)

	lEstorna := .F.

EndIf

If __nOper == OPER_CONFER
	oModel:LoadValue('FLFMASTER','FLF_OBCONF' , Space(TamSx3("FLF_PRESTA")[1]) )
EndIf

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} F667AVLMod
Inicializador do Model

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function  F677AVLMod(oModel)

Local lRet			:= .T.
Local nOperation 	:= oModel:GetOperation()
Local cUserConf 	:= ""
Local aAreaRD0 	:= {}

If  (__nOper == 0 .And. nOperation == MODEL_OPERATION_DELETE) .Or. __nOper == OPER_ALTERA;
	 .Or. __nOper == OPER_INCLUI .Or. __nOper == OPER_CONFER

	If Empty(aUser)
		lRet := FINXUser(__cUserId,@aUser,.T.)
	Endif

	If lRet .And. ((__nOper == 0 .And. nOperation == MODEL_OPERATION_DELETE) .Or. __nOper == OPER_ALTERA)
		dbSelectArea("RD0")
		If RD0->(FieldPos("RD0_USRPRE")) > 0
			RD0->(dbSetOrder(1))
			aAreaRD0 := RD0->(GetArea())
			
			If RD0->(dbSeek(xFilial("RD0")+FLF->FLF_PARTIC))	
				cUserConf := RD0->RD0_USRPRE //seta um usuário substituto para a prestação, caso o participante não faça a própria prestação de contas
			EndIf
	
			RD0->(RestArea(aAreaRD0))
		EndIf
		
		//Somente o viajante ou usuário substituto associado à ele podem efetuar a prestação de contas do participante
		If (aUser[1] <> FLF->FLF_PARTIC) .And. (Empty(cUserConf) .Or. (!Empty(cUserConf) .And. aUser[1] <> cUserConf))
			lRet := .F.
			Help(" ",1,"F677NOTPAR",,STR0043 ,1,0) // "Somente o proprio participante da prestação de contas pode realizar está operação."
		EndIf
	EndIf
EndIf

If lRet .And. ((nOperation == MODEL_OPERATION_DELETE  .AND. __nOper == 0) .AND. FLF->FLF_STATUS != "1")	//Status = Em aberto
	Help(" ",1,"F677ADTDEL",,STR0044 ,1,0) // "Não é possivel excluir prestação de contas com esse status."
	lRet := .F.
EndIf

If lRet .And. __nOper == OPER_ALTERA
	If  !(FLF->FLF_STATUS $ "1|4|5|6")	//Status = Em aberto, Em Avaliação, Reprovada, Aprovada
		Help(" ",1,"F677ADTDEL",,STR0045 ,1,0) // "Não é possivel alterar prestação de contas com esse status."
		lRet := .F.
	ElseIf FLF->FLF_STATUS $ "4|5|6"
		If MsgYesNo(STR0046) // "Esta operação irá estornar todo o processo de aprovações e a prestação voltará para o status em aberto. Deseja continuar?"
			lEstorna := .T.
		Else
			Help(" ",1,"F677NOALT",,STR0047 ,1,0) //"Alteração cancelada."
			lRet := .F.
		Endif
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} F677VALUNI
Pesquisa Valor Unitário no tipo de despesa

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677VALUNI()

Local aArea			:= GetArea()
Local oModel		:= FWModelActive()
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local cDespesa		:= oModelFLE:GetValue("FLE_DESPES")
Local dData			:= oModelFLE:GetValue("FLE_DATA")
Local nValUnit		:= 0
Local cAliasTrb		:= GetNextAlias()
Local cVazio		:= ''

DbSelectArea("FLS")
BeginSql Alias cAliasTrb
	SELECT FLS_VALUNI VALUNI
	FROM %table:FLS% FLS
  	WHERE FLS_FILIAL = %xFilial:FLS%
   		AND FLS_CODIGO = %exp:cDespesa%
   		AND FLS_DTINI <= %exp:dData%
   		AND (FLS_DTFIM >= %exp:dData% OR FLS_DTFIM = %exp:cVazio%)
   		AND FLS.%notDel%
EndSql

If (cAliasTrb)->(!Eof()) .And. (cAliasTrb)->VALUNI > 0
	nValUnit := (cAliasTrb)->VALUNI
EndIf

If ( Select(cAliasTrb) > 0 )
	DbSelectArea(cAliasTrb)
	DbCloseArea()
EndIf

RestArea(aArea)

Return nValUnit

/*/{Protheus.doc} F677QUANT
Validação da Moeda

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677Moeda(oModel,cMoeda,cTabela)

Local lRet 			:= .T.
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local oModelFLD		:= oModel:GetModel("FLDDETAIL")

If cTabela == "FLE"
	lRet := oModelFLE:GetValue("FLE_MOEDA") $ cMoeda
ElseIf cTabela == "FLD"
	lRet := oModelFLD:GetValue("FLD_MOEDA") $ cMoeda .And. oModelFLD:GetValue("FLD_STATUS") == "4"
EndIf

Return lRet



/*/{Protheus.doc} F677Desco
Condição para totalizador do desconto

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677Desco(oModel,cMoeda,cTabela)

Local lRet 			:= .F.

If !(__nOper == OPER_ALTERA)
	lRet := F677Moeda(oModel,cMoeda,cTabela)
EndIf

Return lRet


/*/{Protheus.doc} F677QUANT
Fornula do Saldo

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677SALDO(oModel,cMoeda)

Local nRet				:= 0
Local oModelTotal		:= oModel:GetModel("TOTAL")

If cMoeda == '1'
	nRet := oModelTotal:GetValue("VALREE1") - (oModelTotal:GetValue("ADIANT1") + oModelTotal:GetValue("DESCON1") )
ElseIf cMoeda == '2'
	nRet := oModelTotal:GetValue("VALREE2") - (oModelTotal:GetValue("ADIANT2") + oModelTotal:GetValue("DESCON2") )
ElseIf cMoeda == '3'
	nRet := oModelTotal:GetValue("VALREE3") - (oModelTotal:GetValue("ADIANT3") + oModelTotal:GetValue("DESCON3") )
EndIf

Return nRet


/*/{Protheus.doc} F677QUANT
Validação da Quantidade

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677QUANT()

Local oModel		:= FWModelActive()
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local nQuant		:= oModelFLE:GetValue("FLE_QUANT")
Local nValUnit		:= oModelFLE:GetValue("FLE_VALUNI")
Local nTotal		:= 0

nTotal :=  nQuant * nValUnit
lWhenTot := .T.

Return nTotal


/*/{Protheus.doc} F677When
Definição do Modo de Edição dos campos

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677When(oModel, cCampo)

Local lRet 			:= .T.
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")

If cCampo == 'FLE_TOTAL'
	lRet :=  lWhenTot .Or. (oModelFLE:GetValue("FLE_VALUNI") <= 0)
	lWhenTot	:= .F.
ElseIf cCampo == 'FLE_TXCONV'
	lRet := oModelFLE:GetValue("FLE_MOEDA") == '9'
EndIf

Return lRet


/*/{Protheus.doc} F677LPOS
Pos Validação da linha de despesa

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677LPOS()

Local lRet 			:= .T.
Local oModel		:= FWModelActive()
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local oModelFLF		:= oModel:GetModel("FLFMASTER")
Local cMoeda		:= oModelFLE:GetValue("FLE_MOEDA")
Local nTxRet		:= oModelFLE:GetValue("FLE_TXCONV")
Local dData			:= oModelFLE:GetValue("FLE_DATA")
Local dDtIini		:= oModelFLF:GetValue("FLF_DTINI")
Local dDtFim		:= oModelFLF:GetValue("FLF_DTFIM")
Local oView 		:= FWViewActive()

//Valida Taxa de Conversão
If cMoeda == '9' .And. nTxRet <= 0
	Help(" ",1,"F677VLINTX",,STR0048 ,1,0) //"Informe a taxa de conversão para esta moeda."
	lRet := .F.
EndIf

If lRet .And. (dData < dDtIini .or. dData > dDtFim)
	Help(" ",1,"F677VLINDT",,STR0049,1,0) // "Informe a data das despesas dentro do período realizado."
	lRet := .F.
EndIf

If MV_PAR01 == 1
	F677RECALC(oView) //Recalcula valores na edição da linha
EndIf

Return lRet


/*/{Protheus.doc} F677VLDESC
Valida desconto

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677VLDESC()

Local lRet 			:= .T.
Local oModel		:= FWModelActive()
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local nDesconto		:= oModelFLE:GetValue("FLE_DESCON")
Local nReemb		:= oModelFLE:GetValue("FLE_VALREE")

//Valida Taxa de Conversão
If nDesconto > nReemb
	Help(" ",1,"F677VLDESC",,STR0050 ,1,0) //"Valor do desconto não pode ser maio do que o valor reembolsável da despesa."
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} F677VALFLF
Pos Validação da field (cabeçalho da prestação)

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677VALFLF()

Local lRet 			:= .T.
Local oModel		:= FWModelActive()
Local oModelFLF		:= oModel:GetModel("FLFMASTER")
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local dDtIini		:= oModelFLF:GetValue("FLF_DTINI")
Local dDtFim		:= oModelFLF:GetValue("FLF_DTFIM")
Local nFatCli		:= oModelFLF:GetValue("FLF_FATCLI")
Local nFatEmp		:= oModelFLF:GetValue("FLF_FATEMP")
Local dData 		:= cTod("  /  /  ")
Local dDataMax		:= cTod("  /  /  ")
Local dDataMin		:= cTod("31/12/49")
Local nX			:= 0
Local aSaveLines	:= {}

If lRet .And. (dDtIini > dDtFim)
	Help(" ",1,"F677VLINDT",,STR0051,1,0) //"Período inválido. Informe as datas de Saída e Chegada corretamente."
	lRet := .F.
EndIf

If !lAuto
	If lRet  .And. __nOper == OPER_ALTERA .Or. __nOper == OPER_INCLUI
			aSaveLines  := FWSaveRows()
			For nX := 1 To oModelFLE:Length()
				oModelFLE:GoLine( nX )
				If !oModelFLE:IsDeleted()
		   			dData 		:= oModelFLE:GetValue("FLE_DATA")
		   			dDataMax	:= Iif(dData > dDataMax, dData, dDataMax)
		   			dDataMin	:= Iif(dData < dDataMin, dData, dDataMin)
		   		Endif
		   	Next
		   	FWRestRows(aSaveLines)

			If (dDataMin < dDtIini) .Or. (dDataMax > dDtFim)
				lRet := .F.
				Help(" ",1,"F677VLPERI",,STR0052,1,0)	//"Período inválido. Existem despesas fora do periodo da prestação de contas."
			EndIf
	EndIf
EndIf

If lRet .And. (nFatCli + nFatEmp) <> 100
	Help(" ",1,"F677VFPER",,STR0053,1,0) //"A soma dos percentuas relativos ao faturamento deve ser 100%."
	lRet := .F.
EndIf

Return lRet


/*/{Protheus.doc} PolitaDespesa
Função que determina a Politica de Despesa
com base no tipo e grupo de despesa

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Static Function PoliDesp(oModelFLE, dDataTot, lSemPernoite)

Local aArea			:= GetArea()

Local cMoeda		:= oModelFLE:GetValue("FLE_MOEDA")
Local dData			:= oModelFLE:GetValue("FLE_DATA")
Local cDespesa		:= oModelFLE:GetValue("FLE_DESPES")
Local cGrupo		:= oModelFLE:GetValue("FLE_GRUPO")
Local nTotal		:= oModelFLE:GetValue("FLE_TOTAL")
Local nTxRet		:= oModelFLE:GetValue("FLE_TXCONV")
Local cAliasTrb		:= GetNextAlias()
Local aSaveLines  	:= {}
Local nX		  	:= 0
Local cTpLimit		:= ""
Local nValLimite	:= 0
Local nValReemb		:= 0
Local nTotalReemb	:= 0
Local nSaldo		:= 0
Local lGrupo 		:= !Empty(cGrupo)
Local cMoedaPer		:= cMoeda
Local cVazio		:= ''
Local dDataVig		:= ctod("  /  /  ")

If cMoeda == '9'
	cMoedaPer := '2|9'
	If nTxRet > 0
		nTotal := Round(nTotal / nTxRet,2)
	Else
		nTotal := 0
	EndIf
EndIf


/*	0 - Sem Limite
			1 - Diario
			2 - Total
			3 - Despesa
		*/
If lGrupo
	cTpLimit := GetAdvFVal("FLK","FLK_LIMITE",xFilial("FLK")+cGrupo,1,"")
	dDataVig := IIf(cTpLimit=="2",dDataTot,dData)
	If cTpLimit <> '0'
		DbSelectArea("FLT")
		BeginSql Alias cAliasTrb
			SELECT FLT_LIMITP LIMITP, FLT_LIMITS LIMITS, FLT_LIMM02 LIMM02, FLT_LIMM03 LIMM03
			FROM %table:FLT% FLT
		  	WHERE FLT_FILIAL = %xFilial:FLT%
		   		AND FLT_CODIGO = %exp:cGrupo%
		   		AND FLT_DTINI <= %exp:dDataVig%
		   		AND (FLT_DTFIM >= %exp:dDataVig% OR FLT_DTFIM = %exp:cVazio%)
		   		AND FLT.%notDel%
		EndSql
	EndIf
Else
	cTpLimit := GetAdvFVal("FLG","FLG_LIMITE",xFilial("FLG")+cDespesa,1,"")
	dDataVig := IIf(cTpLimit=="2",dDataTot,dData)
	If cTpLimit <> '0'
		DbSelectArea("FLS")
		BeginSql Alias cAliasTrb
			SELECT FLS_LIMITP LIMITP, FLS_LIMITS LIMITS, FLS_LIMM02 LIMM02, FLS_LIMM03 LIMM03
			FROM %table:FLS% FLS
		  	WHERE FLS_FILIAL = %xFilial:FLS%
		   		AND FLS_CODIGO = %exp:cDespesa%
		   		AND FLS_DTINI <= %exp:dDataVig%
		   		AND (FLS_DTFIM >= %exp:dDataVig% OR FLS_DTFIM = %exp:cVazio%)
		   		AND FLS.%notDel%
		EndSql
	EndIf
EndIf

If cTpLimit == '0' //Sem Limite
	nValReemb := nTotal
Else

	If (cAliasTrb)->(!Eof())
		If lSemPernoite
			nValLimite := (cAliasTrb)->LIMITP
		ElseIf cMoeda == '1'
			nValLimite	:= (cAliasTrb)->LIMITS
		ElseIf	cMoeda $ '2|9'
			nValLimite	:= (cAliasTrb)->LIMM02
		ElseIf cMoeda == '3'
			nValLimite	:= (cAliasTrb)->LIMM03
		EndIf

		If cTpLimit == '3' //Limite por despesa
			nValReemb := Iif(nTotal < nValLimite, nTotal, nValLimite)

		ElseIf cTpLimit == '2' //Limite Total por prestação
			nTotalReemb	:= 0
			aSaveLines  	:= FWSaveRows()
			For nX := 1 To oModelFLE:Length()
				oModelFLE:GoLine( nX )
				If !oModelFLE:IsDeleted()
					If oModelFLE:GetValue("FLE_MOEDA") $ cMoedaPer
						If lGrupo .And. oModelFLE:GetValue("FLE_GRUPO") == cGrupo
							nTotalReemb += oModelFLE:GetValue("FLE_VALREE")
						ElseIf oModelFLE:GetValue("FLE_DESPES") == cDespesa
							nTotalReemb += oModelFLE:GetValue("FLE_VALREE")
						EndIf
					Endif
		   		Endif
		   	Next
		   	FWRestRows(aSaveLines)

			nSaldo := nValLimite - nTotalReemb
			nValReemb := Iif(nTotal < nSaldo, nTotal, nSaldo)

		ElseIf cTpLimit == '1' //Limite por dia
			nTotalReemb	:= 0
			aSaveLines  := FWSaveRows()
			For nX := 1 To oModelFLE:Length()
				oModelFLE:GoLine( nX )
				If !oModelFLE:IsDeleted()
					If oModelFLE:GetValue("FLE_MOEDA") $ cMoedaPer .And. oModelFLE:GetValue("FLE_DATA") == dData
						If lGrupo .And. oModelFLE:GetValue("FLE_GRUPO") == cGrupo
							nTotalReemb += oModelFLE:GetValue("FLE_VALREE")
						ElseIf oModelFLE:GetValue("FLE_DESPES") == cDespesa
							nTotalReemb += oModelFLE:GetValue("FLE_VALREE")
						EndIf
					Endif
		   		Endif
		   	Next
		   	FWRestRows(aSaveLines)

			nSaldo := nValLimite - nTotalReemb
			nValReemb := Iif(nTotal < nSaldo, nTotal, nSaldo)
		EndIf
	EndIf
EndIf

nValReemb := IIF(nValReemb > 0, nValReemb, 0)

oModelFLE:SetValue("FLE_VALREE", nValReemb)
oModelFLE:SetValue("FLE_VALNRE", nTotal - nValReemb)

If ( Select(cAliasTrb) > 0 )
	DbSelectArea(cAliasTrb)
	DbCloseArea()
EndIf

RestArea(aArea)

Return


/*/{Protheus.doc} F677DETOK
Validação geral das despesas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677DETOK()

Local lRet			:= .T.
Local oView 		:= FWViewActive()

F677RECALC(oView)

Return lRet


/*/{Protheus.doc} F677AGRVMD
Função de gravação do modelo

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677AGRVMD(oModel)

Local oModelTotal		:= oModel:GetModel("TOTAL")
Local aGravaTot			:= {}
Local nX				:= 0
Local lOK				:= .T.
Local lAprov := .F.
Local lAproViagem := GetMV("MV_RESAPRT") == '1'
Local cPartic 	:= FLF->FLF_PARTIC

//Realiza a gravação do Modelo
FWFormCommit( oModel )

dbSelectArea('FLJ')
dbSelectArea('RD0')

If __nOper == OPER_ALTERA .Or. __nOper == OPER_INCLUI

	aAdd(aGravaTot,{'TOTAL1','FLF_TDESP1'})
	aAdd(aGravaTot,{'VALREE1','FLF_TVLRE1'})

	aAdd(aGravaTot,{'TOTAL2','FLF_TDESP2'})
	aAdd(aGravaTot,{'VALREE2','FLF_TVLRE2'})

	aAdd(aGravaTot,{'TOTAL3','FLF_TDESP3'})
	aAdd(aGravaTot,{'VALREE3','FLF_TVLRE3'})

	aAdd(aGravaTot,{'DESCON1','FLF_TDESC1'})
	aAdd(aGravaTot,{'DESCON2','FLF_TDESC2'})
	aAdd(aGravaTot,{'DESCON3','FLF_TDESC3'})

	aAdd(aGravaTot,{'ADIANT1','FLF_TADIA1'})
	aAdd(aGravaTot,{'ADIANT2','FLF_TADIA2'})
	aAdd(aGravaTot,{'ADIANT3','FLF_TADIA3'})

	Begin Transaction

	If !Empty(FLF->FLF_CONFER)
		//Apagar hierarquia de aprovação
		lOK := F677EXCAPR(FLF->FLF_TIPO, FLF->FLF_PRESTA, FLF->FLF_PARTIC)
	EndIf

	If lOK
		//Estorna Prestação de contas
		If __nOper == OPER_ALTERA
			dbSelectArea("FLD")
			FLD->(DbSetOrder(1))
			FLD->(DbSeek(xFilial("FLD")+FLF->FLF_VIAGEM+FLF->FLF_PARTIC))
			While FLD->(!Eof()) .And. xFilial("FLD")+FLF->(FLF_VIAGEM+FLF_PARTIC) == FLD->(FLD_FILIAL+FLD_VIAGEM+FLD_PARTIC)
				RecLock("FLD",.F.)
				FLD->FLD_ENCERR := "2"
				FLD->(MsUnlock())
				FLD->(DbSkip())
			EndDo
		EndIf

		RecLock("FLF",.F.)
		FLF->FLF_STATUS		:= "1"
		FLF->FLF_CONFER		:= ""
		FLF->FLF_DTCONF		:= CToD("  /  /  ")
		FLF->FLF_ITEM	 	:= ""
		For nX := 1 To Len(aGravaTot)
			FLF->(&(aGravaTot[nX][2])) := oModelTotal:GetValue(aGravaTot[nX][1])
		Next

	EndIf

	End Transaction

	If lOK
		F677ENVCON()
	EndIf
Endif

If __nOper == OPER_CONFER

	//Valida se o usuário pode aprovar a própria viagem
	If lAproViagem
		//Busca aprovadores na FLJ.
		FLJ->(dbSeek( xFilial('FLJ') +  FLF->FLF_VIAGEM + FLF->FLF_ITEM))
		While FLJ->FLJ_FILIAL + FLJ->FLJ_VIAGEM + FLJ->FLJ_ITEM == xFilial('FLJ') +  FLF->FLF_VIAGEM + FLF->FLF_ITEM .AND. !lAprov
			
			If cPartic == FLJ->FLJ_PARTIC
				lAprov := .T.
			EndIf
			FLJ->(dbSkip())
			
		EndDo
		If !lAprov
			//Busca na RD0 se o participante é aprovador dele mesmo.
			RD0->(dbSeek( xFilial('RD0') + cPartic))
			lAprov := cPartic == RD0->RD0_APROPC .OR. cPartic == RD0->RD0_APSUBS 
		EndIf
	EndIf
	
	If !__lConfReprova
		lOK := F677GERAPR(FLF->FLF_TIPO, FLF->FLF_PRESTA, FLF->FLF_PARTIC, FLF->FLF_VIAGEM)
	EndIf

	If lOK
		aAdd(aGravaTot,{'DESCON1','FLF_TDESC1'})
		aAdd(aGravaTot,{'DESCON2','FLF_TDESC2'})
		aAdd(aGravaTot,{'DESCON3','FLF_TDESC3'})

		RecLock("FLF",.F.)
		FLF->FLF_CONFER := aUser[1]
		FLF->FLF_DTCONF	:= dDatabase
		If lAprov
			If oModelTotal:GetValue('SALDO1') = 0
				FLF->FLF_STATUS := Iif(__lConfReprova,"5","8") //Finalizado. Aprovador dele mesmo e não existe mais saldo.
			Else
				FLF->FLF_STATUS := Iif(__lConfReprova,"5","6") //Aprovado.			
			EndIf
		Else
			FLF->FLF_STATUS := IIF(__lConfReprova,"5","4")	
		EndIf	
		
		For nX := 1 To Len(aGravaTot)
			FLF->(&(aGravaTot[nX][2])) := oModelTotal:GetValue(aGravaTot[nX][1])
		Next
		FLF->(MsUnlock())

		If __lConfReprova
			F677MsgMail(3,FLF->FLF_CONFER,)
		EndIf
	EndIf
EndIf

If lAuto
	RecLock("FLF",.F.)
	FLF->FLF_STATUS	:= "1"
	FLF->(MsUnlock())
EndIf

Return .T.

/*/{Protheus.doc} F677ENVCON
Rotina para encaminhar prestação para conferencia

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677ENVCON()

Local lRet			:= .T.
Local aArea			:= GetArea()
Local cStatus		:= "2"
Local dDiasAtraso	:= SuperGetmv("MV_RESDATR",,1)
Local lComDesp		:= .F.
Local lComAdiant	:= .F.
Local nTotAdM1		:= 0
Local nTotAdM2		:= 0
Local nTotAdM3		:= 0


If FLF->FLF_STATUS <> "1"
	lRet := .F.
	Help(" ",1,"F677NOENV",,STR0054,1,0) //"Não é possivel enviar prestação de contas para conferência com esse status. Operação permitida apenas para prestações em aberto."
EndIf


If lRet .And.  MsgYesNo(STR0055+CRLF+CRLF+STR0056) // "Deseja concluir a digitação das despesas e disponibiliza-la para conferência?"// "Obs.: Após confirmar este encaminhamento, não será mais possível alterar a prestação de contas."

	FLF->(MsRLock())

	If lRet .And. FLF->FLF_TIPO == '1'
		dbSelectArea("FLD")
		FLD->(DbSetOrder(1))
		FLD->(DbSeek(xFilial("FLD")+FLF->FLF_VIAGEM+FLF->FLF_PARTIC))
		While FLD->(!Eof()) .And. xFilial("FLD")+FLF->(FLF_VIAGEM+FLF_PARTIC) == FLD->(FLD_FILIAL+FLD_VIAGEM+FLD_PARTIC)
			If FLD->FLD_STATUS $ "2|3"
				lRet := .F.
				Help(" ",1,"F677COMADI",,STR0057,1,0) //"Não é possivel enviar prestação de contas para conferência, pois existem adiantamentos pendentes de pagamento."
				Exit
			ElseIf FLD->FLD_STATUS $ "4"
				lComAdiant 	:= .T.
			EndIf
			FLD->(DbSkip())
		EndDo
	EndIf

	If lRet
		dbSelectArea("FLE")
		FLE->(DbSetOrder(1))
		If FLE->(DbSeek(xFilial("FLE")+FLF->(FLF_TIPO+FLF_PRESTA+FLF_PARTIC)))
			lComDesp := .T.
		EndIf

		If !lComDesp
		 	If MsgYesNo(STR0058) //"Prestação de contas não possui despesas. Deseja confirmar o fechamento mesmo assim?"
				/* Sem despesa e com adiantamento é gravada como Aprovada (6)
			   Sem despesa e sem adiantamento já é finalizada (8)
			*/
				cStatus := Iif(lComAdiant,"6","8")
			Else
				lRet := .F.
			EndIf
		Else
			If lRet .And. (FLF->FLF_DTFIM + dDiasAtraso) < dDatabase
				Help(" ",1,"F677ATRASO",,STR0059+AllTrim(Str(dDiasAtraso))+STR0060+CRLF+STR0061,1,0) //"A prestação de contas será disponibilizada para conferência com bloqueio, pois foi finalizada com mais de "//" dias de atraso" // "Se preferir, entre em contato com o Depto. de Viagens para maiores informações"
					cStatus := "3"
			EndIf
		EndIf
	EndIf

	If lRet

		Begin Transaction

		If FLF->FLF_TIPO == '1'
			dbSelectArea("FLD")
			FLD->(DbSetOrder(1))
			FLD->(DbSeek(xFilial("FLD")+FLF->FLF_VIAGEM+FLF->FLF_PARTIC))
			While FLD->(!Eof()) .And. xFilial("FLD")+FLF->FLF_VIAGEM+FLF->FLF_PARTIC == FLD->(FLD_FILIAL+FLD_VIAGEM+FLD_PARTIC)
				If FLD->FLD_STATUS $ "2|3"
					DisarmTransaction()
					Help(" ",1,"F677COMADI",,STR0057,1,0) // "Não é possivel enviar prestação de contas para conferência, pois existem adiantamentos pendentes de pagamento."
					Exit
				ElseIf FLD->FLD_STATUS == "4"
					nTotAdM1 += IIF(FLD->FLD_MOEDA == "1",FLD->FLD_VALAPR, 0 )
					nTotAdM2 += IIF(FLD->FLD_MOEDA == "2",FLD->FLD_VALAPR, 0 )
					nTotAdM3 += IIF(FLD->FLD_MOEDA == "3",FLD->FLD_VALAPR, 0 )
				EndIf
				RecLock("FLD",.F.)
				FLD->FLD_ENCERR := "1"
				FLD->(MsUnlock())
				FLD->(DbSkip())
			EndDo
		EndIf

		RecLock("FLF",.F.)
		FLF->FLF_STATUS := cStatus
		FLF->FLF_TADIA1	:= nTotAdM1
		FLF->FLF_TADIA2	:= nTotAdM2
		FLF->FLF_TADIA3	:= nTotAdM3
		FLF->(MsUnlock())

		End Transaction

		If FLF->FLF_STATUS == "8"
			F677MsgMail(5,,)
		EndIf

	EndIf

	FLF->(MsRUnlock())

EndIf

RestArea(aArea)

Return

/*/{Protheus.doc} F677ENVCON
Validação geral do modelo

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677TUDOOK()

Local lRet			:= .T.
Local oModel		:= FWModelActive()
Local oModelFLF		:= oModel:GetModel("FLFMASTER")
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local cTipoP		:= oModelFLF:GetValue("FLF_TIPO")
Local lTem			:= .F.
Local aSaveLines  	:= {}
Local nX		  	:= 0


If lRet .And. (__nOper == OPER_ALTERA .Or. __nOper == OPER_INCLUI)
	If cTipoP == '2'
		aSaveLines  := FWSaveRows()
		For nX := 1 To oModelFLE:Length()
			oModelFLE:GoLine( nX )
			If !oModelFLE:IsDeleted() .And. !Empty(oModelFLE:GetValue("FLE_DESPES"))
	   			lTem := .T.
	   			Exit
	   		Endif
	   	Next
	   	FWRestRows(aSaveLines)

		If !lTem
			lRet := .F.
			Help(" ",1,"F677NODESP",,STR0062,1,0) //"Não é possivel gravar prestação de contas avulsa sem despesa."
		EndIf
	EndIf
EndIf

Return lRet



/*/{Protheus.doc} F677CONFER
Rotina de Conferência da prestação de contas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677CONFER()

Local aArea         := GetArea()
Local cTitulo       := ""
Local cPrograma     := ""
Local nOperation    := 0
Local lRet          := .T.
Local aEnableButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0091},{.T.,STR0090},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Fechar"
Local bOk				:= {||}

If lRet .And. !(FLF->FLF_STATUS $ '2/3' )
	Help(" ",1,"F677CONF",,STR0063 ,1,0) // "Não é possivel conferir prestação com esse status."
	lRet := .F.
EndIf

//Validação de usuário para liberar a conferencia da prestação de contas
If lRet .And. ExistBlock("F677VLDCF")
	lRet := ExecBlock("F677VLDCF",.F.,.F.)
EndIf

If lRet
	FLF->(MsRLock())

	SaveInter() // Salva variaveis publicas
	pergunte("F677REC",.F.)

	__nOper      	:= OPER_CONFER
	cTitulo      	:= STR0101
	cPrograma    	:= 'FINA677'
	nOperation   	:= MODEL_OPERATION_UPDATE
	__lConfReprova 	:= .F.
	bOk          	:= {|| lRet := MsgYesNo(STR0064) }  // "Confirma a aprovação da conferência da Prestação de Contas? "
	nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,bOk , /*nPercReducao*/, aEnableButtons, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
	__nOper      	:= 0

	RestInter() // Restaura variaveis publicas
	Set Key VK_F12 To

	FLF->(MsRUnlock())
EndIf

RestArea(aArea)
Return

/*/{Protheus.doc} F677REPROVA
Rotina de Reprovação da conferencia da prestação de contas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677REPROVA(oView)

Local lRet	:= .F.

If MsgYesNo(STR0065) //"Confirma a reprovação da conferência da Prestação de Contas? "

	__lConfReprova := .T.
	oView:ButtonOKAction(.T.)
EndIf

Return lRet


/*/{Protheus.doc} F677CONFMX
Rotina de Confirmação da prestação de contas no financeiro das moedas estrangeiras

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677CONFMX(oView)

Local lRet			:= .F.
Local lMoedLocal	:= .F.

If __lBTNEstornar
	If MsgYesNo(STR0099) //"Confirma o acerto financeiro da prestação de contas em moeda estrangeria?"

		RecLock("FLF",.F.)
		FLF->FLF_STATMX	:= " "
		FLF->FLF_STATUS := "7"
		FLF->(MsUnlock())

		oView:ButtonCancelAction()
	EndIf

Else
	If MsgYesNo(STR0066) //"Confirma o acerto financeiro da prestação de contas em moeda estrangeria?"

		lMoedLocal	:= (FLF->FLF_TVLRE1 - (FLF->FLF_TADIA1 + FLF->FLF_TDESC1)) > 0

		RecLock("FLF",.F.)
		FLF->FLF_STATMX	:= "1"
		If !lMoedLocal .Or. (lMoedLocal .And. !Empty(FLF->FLF_DTBAIX)) //Se não tem moeda local ou se já ta pago
			FLF->FLF_STATUS := "8"
		EndIf
		FLF->(MsUnlock())

		If FLF->FLF_STATUS == "8"
			F677MsgMail(5,,)
		EndIf

		oView:ButtonCancelAction()
	EndIf
EndIf


Return lRet



/*/{Protheus.doc} F677EXCAPR
Rotina de exclusão da hierarquia de aprovação

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677EXCAPR(cTpPrest, cPresta, cPartic)

Local aArea		:= GetArea()
Local lRet 		:= .T.

Default cTpPrest	:= ""
Default cPresta		:= ""
Default cPartic		:= ""

If !Empty(cTpPrest) .And.  !Empty(cPresta) .And. !Empty(cPartic)

	DbSelectArea("FLN")
	FLN->(DbSetOrder(1))
	FLN->(DbSeek(xFilial("FLN")+cTpPrest+cPresta+cPartic))
	While FLN->(!Eof()) .And. xFilial("FLN")+cTpPrest+cPresta+cPartic == FLN->(FLN_FILIAL+FLN_TIPO+FLN_PRESTA+FLN_PARTIC)
		RecLock("FLN",.F.)
		FLN->(DbDelete())
		FLN->(MsUnlock())
		FLN->(DbSkip())
	EndDo

Else
	lRet 		:= .F.
	Help(" ",1,"FINA677PAR",,STR0067,1,0) // "Parâmetros inválidos."
EndIf

RestArea(aArea)

Return lRet


/*/{Protheus.doc} F677GERAPR
Rotina de geração da hierarquia de aprovação

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677GERAPR(cTpPrest, cPresta, cPartic, cViagem)

Local aArea			:= GetArea()
Local cPedido 		:= ""
Local lRet 			:= .T.
Local cSeq			:= 0
Local cAliasTrb1	:= GetNextAlias()
Local cAliasTrb2	:= GetNextAlias()

Default cTpPrest	:= ""
Default cPresta	:= ""
Default cPartic	:= ""
Default cViagem	:= ""

If !Empty(cTpPrest) .And.  !Empty(cPresta) .And. !Empty(cPartic)

	DbSelectArea("FLN")
	FLN->(DbSetOrder(1))
	If FLN->(!DbSeek(xFilial("FLN")+cTpPrest+cPresta+cPartic))

		If cTpPrest == '1'

			If !Empty(cViagem)

				DbSelectArea("FL6")
				DbSelectArea("FLU")
				//Cria tabela com Participantes e seus Pedido
				BeginSql Alias cAliasTrb1
					SELECT FL6_VIAGEM, FL6_ITEM, FL6_EXTRA1, FLU_PARTIC
					FROM %table:FL6% FL6
					INNER JOIN %table:FLU% FLU
					ON FL6.FL6_FILIAL = FLU.FLU_FILIAL
					AND FL6.FL6_VIAGEM = FLU.FLU_VIAGEM
					AND FL6.FL6_ITEM = FLU.FLU_ITEM
					AND FLU.FLU_PARTIC = %exp:cPartic%
					AND FLU.%notDel%
				   WHERE FL6_FILIAL = %xFilial:FL6%
				   			AND FL6_VIAGEM = %exp:cViagem%
				   			AND FL6.%notDel%
					ORDER BY FL6_VIAGEM, FL6_ITEM
				EndSql

				//Pesquisa pedido que solicitou adiantamento ou o primeiro pedido
				If (cAliasTrb1)->(!Eof())
					cPedido := (cAliasTrb1)->FL6_ITEM
					While (cAliasTrb1)->(!Eof())
						If (cAliasTrb1)->FL6_EXTRA1 == '1'
							cPedido := (cAliasTrb1)->FL6_ITEM
							Exit
						EndIf
						(cAliasTrb1)->(DbSkip())
					EndDo
				EndIf

				If !Empty(cPedido)

					//Vincula prestação ao Pedido
					DbSelectArea("FLF")
					FLF->(DbSetOrder(1))
					If FLF->(DbSeek(xFilial("FLF")+cTpPrest+cPresta+cPartic))
						RecLock("FLF",.F.)
							FLF_ITEM	:= cPedido
						FLF->(MsUnLock())
					EndIf

					DbSelectArea("FLJ")
					DbSelectArea("RD0")
					BeginSql Alias cAliasTrb2
						SELECT FLJ_PARTIC, RD0_NOME, FLJ_SUBITM
						FROM %table:FLJ% FLJ
						INNER JOIN %table:RD0% RD0
						ON FLJ.FLJ_PARTIC = RD0.RD0_CODIGO
						AND  RD0.%notDel%
					   WHERE FLJ_FILIAL = %xFilial:FLJ%
					   			AND FLJ_VIAGEM = %exp:cViagem%
					   			AND FLJ_ITEM =  %exp:cPedido%
					   			AND FLJ.%notDel%
					   	ORDER BY FLJ_SUBITM DESC
					EndSql

					If (cAliasTrb2)->(!Eof())
						cSeq := '1'
						While (cAliasTrb2)->(!Eof())
							RecLock("FLN",.T.)
								FLN_FILIAL	:= xFilial("FLN")
								FLN_TIPO	:= cTpPrest
								FLN_PRESTA	:= cPresta
								FLN_PARTIC	:= cPartic
								FLN_SEQ		:= cSeq
								FLN_TPAPR	:= "1"
								FLN_APROV	:= (cAliasTrb2)->FLJ_PARTIC
								FLN_NOMEAP	:= (cAliasTrb2)->RD0_NOME
								FLN_STATUS	:= IIf(cSeq == "1","1","0")
							FLN->(MsUnLock())

							If cSeq == "1"
								F677MsgMail(1,,)
							EndIf

							cSeq := Soma1(cSeq,1)
							(cAliasTrb2)->(DbSkip())
						EndDo
					Else
						lRet := .F.
						Help(" ",1,"FINA677APR",,STR0068,1,0) // "Pedido sem aprovadores."
					EndIf
				Else
					lRet := .F.
					Help(" ",1,"FINA677PED",,STR0069,1,0) // "Viagem sem pedido para este participante."
				EndIf
			Else
				lRet := .F.
				Help(" ",1,"FINA677VGM",,STR0070,1,0) // "Código da viagem inválido."
			EndIf

		ElseIf cTpPrest == '2'
			//Pegar o aprovador da RD0
			DbSelectArea("RD0")
			RD0->(DbSetOrder(1))
			If RD0->(DbSeek(xFilial("RD0")+cPartic)) .And. !Empty(RD0->RD0_APROPC)
				RecLock("FLN",.T.)
					FLN_FILIAL	:= xFilial("FLN")
					FLN_TIPO	:= cTpPrest
					FLN_PRESTA	:= cPresta
					FLN_PARTIC	:= cPartic
					FLN_SEQ		:= "1"
					FLN_TPAPR	:= "1"
					FLN_APROV	:= RD0->RD0_APROPC
					FLN_NOMEAP	:= RD0->RD0_NOME
					FLN_STATUS	:= "1"
				FLN->(MsUnLock())

				F677MsgMail(1,,)

			Else
				lRet := .F. //Participante não tem aprovador cadastrado.
				Help(" ",1,"FINA677SEM",,STR0071,1,0) //Participante não tem aprovador cadastrado.
			EndIf
		EndIF
	Else
		lRet := .F.
		Help(" ",1,"FINA677JA",,STR0072,1,0) //Aprovações já geradas.
	EndIf
Else
	lRet := .F.
	Help(" ",1,"FINA677PAR",,STR0067,1,0) //Parâmetros inválidos.
EndIf

If Select(cAliasTrb1) > 0
	(cAliasTrb1)->(DbCloseArea())
EndIf

If Select(cAliasTrb2) > 0
	(cAliasTrb2)->(DbCloseArea())
EndIf

RestArea(aArea)

Return lRet


/*/{Protheus.doc} F677GerPC
Gera Prestação de Contas.
@author William Matos Gundim Junior
@param oModel Objeto com os dados necessarios.
@since  01/11/2013
@version 11.90
/*/
Function F677GerPC(oModelVgm)
Local aArea	  	:= GetArea()
Local oModel 	:= Nil
Local nCount 	:= 1
Local cPartic 	:= ''
Local cLog     	:= ''
Local cNome   	:= ''
Local cViagem 	:= oModelVgm:GetValue('FL5MASTER','FL5_VIAGEM')
Local dEmissao 	:= oModelVgm:GetValue('FL6DETAIL','FL6_DTEMIS')
Local dDataIni 	:= oModelVgm:GetValue('FL5MASTER','FL5_DTINI')
Local dDataFim 	:= oModelVgm:GetValue('FL5MASTER','FL5_DTFIM')
Local cNacion  	:= oModelVgm:GetValue('FL5MASTER','FL5_NACION')
Local cMotivo  	:= If (AllTrim(oModelVgm:GetValue('FL6DETAIL','FL6_MOTIVO')) <> '',oModelVgm:GetValue('FL6DETAIL','FL6_MOTIVO'),STR0073+" "+STR0001)
Local cCliente 	:= oModelVgm:GetValue('FL5MASTER','FL5_CLIENT')
Local cLoja    	:= oModelVgm:GetValue('FL5MASTER','FL5_LOJA')
Local cCC      	:= oModelVgm:GetValue('FLHDETAIL','FLH_CC')
Local cItem		:= oModelVgm:GetValue('FL6DETAIL','FL6_ITEM')
Local nPerCli	:= 0
Local nPerEmp	:= 0

lAuto      := .T.

DbSelectArea('FLF')
oModel := FWLoadModel('FINA677')
oModel:SetOperation(3) //Inclusão
oModel:Activate()

oModelFLF := oModel:GetModel('FLFMASTER')
oModelVgm := oModelVgm:GetModel('FLUDETAIL') // Passageiros.

For nCount := 1 To oModelVgm:Length()
	oModelVgm:GoLine(nCount)
	cPartic := oModelVgm:GetValue('FLU_PARTIC')
	cNome   := oModelVgm:GetValue('FLU_NOME')

	FLF->(DbSetOrder(2)) // FLF_FILIAL + FLF_VIAGEM + FLF_PARTIC
	If !DbSeek(xFilial('FLF') + cViagem + cPartic)

		nPerCli	:= FN693PClie(cViagem, cItem)
		nPerEmp	:= 100 - nPerCli

		//Gera os valores.
		oModelFLF:SetValue('FLF_FILIAL'	,xFilial('FLF'))
		oModelFLF:SetValue('FLF_TIPO'	,'1')               // 1 - Viagem | 2 - Avulsas
		oModelFLF:SetValue('FLF_PRESTA'	,cViagem)
		oModelFLF:SetValue('FLF_VIAGEM'	,cViagem)
		oModelFLF:SetValue('FLF_PARTIC'	,cPartic)
		oModelFLF:SetValue('FLF_NOMEPA'	,cNome)
		oModelFLF:SetValue('FLF_EMISSA'	,dEmissao)
		oModelFLF:SetValue('FLF_DTINI'	,dDataIni)
		oModelFLF:SetValue('FLF_DTFIM'	,dDataFim)
		oModelFLF:SetValue('FLF_NACION'	,cNacion)        // 1 -FINA677 Nacional | 2 - Internacional
		oModelFLF:SetValue('FLF_MOTIVO'	,cMotivo)
		oModelFLF:SetValue('FLF_CLIENT'	,cCliente)
		oModelFLF:SetValue('FLF_LOJA'  	,cLoja)
		oModelFLF:SetValue('FLF_FATCLI'	,nPerCli)
		oModelFLF:SetValue('FLF_FATEMP'	,nPerEmp)
		oModelFLF:SetValue('FLF_CC'    	,cCC)

		//oModel := oModel:GetModel('FINA667')
		If !oModel:VldData()
			cLog := 'F667Contas' + cValToChar(oModel:GetErrorMessage()[4]) + ' - ' + cValToChar(oModel:GetErrorMessage()[6]);
					 + ' - ' + cValToChar(oModel:GetErrorMessage()[8])
		Else
			oModel:CommitData()
			oModel:DeActivate()
			oModel:= Nil
			oModel:= FWLoadModel('FINA677')
			oModel:SetOperation(3) //Inclusão
			oModel:Activate()
			oModelFLF := oModel:GetModel('FLFMASTER')
		EndIf
		//
	EndIf
Next

oModelVgm := Nil
oModel:DeActivate()
oModel:Destroy()
oModel:=Nil	
RestArea(aArea)

lAuto      := .F.

Return	cLog


/*/{Protheus.doc} F677FECHA
Rotina para fechamento da prestação nas moedas 2 e 3

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677FINMX()

Local lRet				:= .T.
Local aArea				:= GetArea()
Local lOutraMoed		:= (FLF->FLF_TVLRE2 - (FLF->FLF_TADIA2 + FLF->FLF_TDESC2)) > 0 .Or. (FLF->FLF_TVLRE3 - (FLF->FLF_TADIA3 + FLF->FLF_TDESC3)) > 0
Local cTitulo       	:= ""
Local cPrograma     	:= ""
Local nOperation    	:= 0
Local aEnableButtons 	:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0090},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Fechar"

If !(FLF->FLF_STATUS $ "7|8")
	lRet := .F.
	Help(" ",1,"F677NOFECH",,STR0074,1,0) // "Não é possivel finalizar prestação de contas com esse status."
EndIf

If lRet .And. !lOutraMoed
	lRet := .F.
	Help(" ",1,"F677NOFECH",,STR0075,1,0) //"Esta operação é permitida apenas para prestação com saldo em moeda extrangeira."
EndIf

If FLF->FLF_STATUS == "8" .And. !Empty(FLF->FLF_TITULO) .And. FLF->FLF_ABONO <> "1"
	lRet := .F.
	Help(" ",1,"F677NOFECH",,STR0074,1,0) //"Esta operação é permitida apenas para prestação com saldo em moeda extrangeira."
EndIF

If lRet .And. FLF->FLF_STATMX == "1"
	__lBTNEstornar := .T.
EndIf

If lRet
	FLF->(MsRLock())
	__nOper      	:= OPER_FINMX
	cTitulo      	:= STR0077	 // "Conf. Prestação Moeda Extr."
	cPrograma    	:= 'FINA677'
	nOperation   	:= MODEL_OPERATION_VIEW
	nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. },/*bOk*/ , /*nPercReducao*/, aEnableButtons, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
	__nOper      	:= 0
	FLF->(MsRUnlock())
EndIf

__lBTNEstornar := .F.

RestArea(aArea)

Return


 //-------------------------------------------------------------------
/*/{Protheus.doc} FINA667NEW
Obtem o próximo item para o participante de uma determinada prestação

@author jose domingos

@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FINA677NEW(cTipo)

Local aArea		:= GetArea()
Local cNewItem	:= STRZERO(1,TamSx3("FLF_PRESTA")[1])
Local cAliasTrb	:= GetNextAlias()

Default cTipo	:= ""

If !Empty(cTipo)
	DbSelectArea("FLF")
	BeginSql Alias cAliasTrb
		SELECT MAX(FLF_PRESTA) PRESTA
		FROM %table:FLF% FLF
		WHERE FLF_FILIAL =  %xFilial:FLF%
 			AND FLF_TIPO = %exp:cTipo%
			AND FLF.%notDel%
	EndSql

	If (cAliasTrb)->(!Eof())
		If cTipo == "1"
			cNewItem := Soma1(Alltrim((cAliasTrb)->PRESTA))
		Else
			cNewItem := GETSXENUM("FLF","FLF_PRESTA",,1)
		EndIf
	EndIf

	(cAliasTrb)->(DbCloseArea())
EndIf

RestArea(aArea)

Return cNewItem



/*/{Protheus.doc} F677FECHA
Rotina para fechamento da prestação nas moedas 2 e 3

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677ESTFIN()

Local lRet				:= .T.
Local aArea				:= GetArea()
Local lOutraMoed		:= (FLF->FLF_TVLRE2 - (FLF->FLF_TADIA2 + FLF->FLF_TDESC2)) > 0 .Or. (FLF->FLF_TVLRE3 - (FLF->FLF_TADIA3 + FLF->FLF_TDESC3)) > 0
Local lMoedLocal		:= (FLF->FLF_TVLRE1 - (FLF->FLF_TADIA1 + FLF->FLF_TDESC1)) > 0
Local cTitulo       	:= ""
Local cPrograma     	:= ""
Local nOperation    	:= 0
Local aEnableButtons 	:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0090},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Fechar"

If !FLF->FLF_STATUS $ "7|8"
	lRet := .F.
	Help(" ",1,"F677NOESTF",,STR0078,1,0) //"Não é possivel estornar a liberação para o financeiro de prestação de contas com esse status."
ElseIf FLF->FLF_STATUS == "8" .And. FLF->FLF_ABONO <> "1"
	lRet := .F.
	Help(" ",1,"F677NOESTF",,STR0079,1,0) //"Não é possivel estornar a liberação para o financeiro desta prestação de contas."
ElseIf FLF->FLF_STATUS == "8" .And. FLF->FLF_ABONO == "1" .And. lOutraMoed .And. FLF->FLF_STATMX == "1"
	lRet := .F.
	Help(" ",1,"F677NOESTF",,STR0078+" "+STR0080,1,0) //"Verifique a confirmação da prestação em moeda extrangeria."
EndIf

If lRet
	FLF->(MsRLock())
	__nOper      	:= OPER_ESTFIN
	cTitulo      	:= STR0081 // "Estorno da liberação ao financeiro"
	cPrograma    	:= 'FINA677'
	nOperation   	:= MODEL_OPERATION_VIEW
	nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. },/*bOk*/ , /*nPercReducao*/, aEnableButtons, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
	__nOper      	:= 0
	FLF->(MsRUnlock())
EndIf

RestArea(aArea)

Return


/*/{Protheus.doc} F677CESTPG
Rotina de Confirmação da prestação de contas no financeiro das moedas extrangeiras

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677CESTPG(oView)

Local lRet			:= .F.
Local lOk			:= .T.
Local cMsg			:= ""
Local nOpcao		:= 2 //Estorno
Local lAbono		:= .F.

If !Empty(FLF->FLF_TITULO)
	cMsg := STR0082 // "Atenção: Este processo fará a exclusão dos títulos gerados no financeiro. "
EndIf

If MsgYesNo(cMsg+STR0083) // "Confirma o estorno da liberação ao financeiro da prestação de contas?"

	If !Empty(FLF->FLF_TITULO)

		If  FLF->FLF_ABONO == "1"
			lAbono := .T.
		EndIf

		If FLF->FLF_RECPAG == "R"
			lOk := FN677TCR(nOpcao, 0 , lAbono)
		Else
			lOk := FN677TCP(nOpcao, 0 , lAbono)
		EndIf
	EndIf

	If lOk
		RecLock("FLF",.F.)
		FLF->FLF_STATUS := "6"
		FLF->(MsUnlock())
	EndIF

	oView:ButtonCancelAction(.T.)

EndIf

Return lRet


/*/{Protheus.doc} F677RECALC
Recalcula valores das despesas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677RECALC(oView)

Local lRet			:= .T.
Local oModel		:= FWModelActive()
Local oModelFLF		:= oModel:GetModel("FLFMASTER")
Local oModelFLE		:= oModel:GetModel("FLEDETAIL")
Local oModelAUX		:= oModel:GetModel("AUXDETAIL")
Local dDtIini		:= oModelFLF:GetValue("FLF_DTINI")
Local dDtFim		:= oModelFLF:GetValue("FLF_DTFIM")
Local aSaveLines  	:= {}
Local aGrid			:= {}
Local nX		  	:= 0
Local cItem 		:= StrZero(1,TamSx3("FLE_ITEM")[1])

If __nOper == OPER_ALTERA .Or. __nOper == OPER_INCLUI .Or. __nOper == OPER_CONFER
	If __nOper == OPER_ALTERA .Or. __nOper == OPER_INCLUI //Reordena os itens
		aSaveLines  := FWSaveRows()
		For nX := 1 To oModelFLE:Length()
			oModelFLE:GoLine( nX )
			aAdd(aGrid,{IIf(oModelFLE:IsDeleted(),"X","0")+dtos(oModelFLE:GetValue("FLE_DATA"))+oModelFLE:GetValue("FLE_ITEM"),nX})
			oModelFLE:SetValue("FLE_VALREE", 0 )
			oModelFLE:SetValue("FLE_VALNRE", 0 )
		Next

		aGrid := aSort(aGrid,,,{|x,y| x[1] < y[1] })
	EndIf

	lWhenItem := .T.
	For nX := 1 To Len(aGrid)
		oModelFLE:GoLine( aGrid[nX][2] )
		oModelFLE:SetValue("FLE_ITEM", cItem )
		PoliDesp(oModelFLE, dDtIini, dDtIini==dDtFim)
		cItem := Soma1(cItem)
	Next
	lWhenItem := .F.
	FWRestRows(aSaveLines)

	oModelAUX:SetValue("FLF_TDESP1",oModelAUX:GetValue("FLF_TDESP1") )
	oModelAUX:SetValue("FLF_TDESP2",oModelAUX:GetValue("FLF_TDESP2") )
	oModelAUX:SetValue("FLF_TDESP2",oModelAUX:GetValue("FLF_TDESP2") )

	oView:Refresh()
EndIf

Return lRet


/*/{Protheus.doc} F677ALTER
Rotina de Alteração da prestação de contas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677ALTER()

Local aArea         := GetArea()
Local cTitulo       := ""
Local cPrograma     := ""
Local nOperation    := 0
Local lRet          := .T.

SaveInter() // Salva variaveis publicas
pergunte("F677REC",.F.)

__nOper      	:= OPER_ALTERA
cTitulo      	:= STR0013
cPrograma    	:= 'FINA677'
nOperation   	:= MODEL_OPERATION_UPDATE
nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,/*bOk*/ , /*nPercReducao*/, /*aEnableButtons*/, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
__nOper      	:= 0

RestInter() // Restaura variaveis publicas
Set Key VK_F12 To


RestArea(aArea)

Return


/*/{Protheus.doc} F677ALTER
Rotina de Alteração da prestação de contas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677INCLUI()

Local cTitulo       	:= ""
Local cPrograma     	:= ""
Local nOperation    	:= 0
Local lRet          	:= .T.

SaveInter() // Salva variaveis publicas
pergunte("F677REC",.F.)

__nOper      	:= OPER_INCLUI
cTitulo      	:= STR0012
cPrograma    	:= 'FINA677'
nOperation   	:= MODEL_OPERATION_INSERT
nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,/*bOk*/ , /*nPercReducao*/, /*aEnableButtons*/, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
__nOper      	:= 0

RestInter() // Restaura variaveis publicas
Set Key VK_F12 To


Return


//-------------------------------------------------------------------
/*/{Protheus.doc} F667ESLIBPG
Estorno de liberação (Gestor) de adiantamento

@param nOpcao 	1= Gestor (Liberar solicitacao de adiantamento
				2= Paricipante (solicitacao de adiantamento negado - Gestor )
				3= Paricipante (adiantamento negado - Depto Viagens)
				4= Paricipante (pagamento de adiantamento aprovado)


@author Mauricio Pequim Jr
@since 29/10/2013
@version 11.90
/*/
//-------------------------------------------------------------------

Function F677MsgMail(nOpcao,cCodAprv,cRecPag)

Local nLayout		:= 2		//1=Adiantamento,2=Prestação de Contas
Local nInteressado	:= 1		//1=Participante, 2=Departamento de Viagem,  3=Aprovador
Local cMensagem		:= ""  		//Mensagem a ser enviada
Local cAssunto		:= ""		//Assunto do e-mail
Local cNomeGestor	:= ""
Local lEnviaEmail	:= (SuperGetMV("MV_RESAVIS",,"") == "1")	//Para enviar email, parâmetro MV_RESAVIS == "1"

DEFAULT nOpcao	  	:= 0
DEFAULT cCodAprv  	:= ""
DEFAULT cRecPag 	:= ""


If lEnviaEmail

	If nOpcao == 1	//Aviso ao Gestor sobre prestação pendente de aprovação

		nLayOut			:= 4

		cAssunto	:= STR0001+" - "+STR0017 		//"Prestação de Contas - Aprovação"
		cMensagem	:= STR0001 //"Prestação de contas "
		cMensagem	+= STR0112 //" está pendente de sua aprovação."

	ElseIf nOpcao == 2	//Aviso ao participante sobre prestação reprovada pelo gestor.

		cNomeGestor := GETADVFVAL("RD0","RD0_NOME",xFilial("RD0")+ cCodAprv ,1,"")+". "

		cAssunto	:= STR0001 + " - " + STR0006 	//"Prestação de Contas - Reprovada"
		cMensagem	:= STR0001 //"Prestação de contas " //" foi reprovada pelo Aprovador: "
		cMensagem	+= STR0104 + AllTrim(cNomeGestor)+STR0105 //". Por favor, entre em contato com o mesmo para maiores esclarecimentos. "

	ElseIf nOpcao == 3	//Aviso ao participante sobre prestação reprovada pelo Depto Viagens.

		cAssunto	:= STR0001+" - "+STR0006 		//"Prestação de Contas - Reprovada"
		cMensagem	:= STR0001+STR0106	//"Prestação de contas " //" foi reprovada na conferência pelo Departamento de Viagens."
		cMensagem	+= STR0105 //". Por favor, entre em contato com o mesmo para maiores esclarecimentos. "

	ElseIf nOpcao == 4	//Aviso ao participante sobre pagamento liberado

		cAssunto	:= STR0001+" - "+STR0107 		//"Prestação de Contas - Liberada ao Financeiro"
		cMensagem	:= STR0001+ STR0108//"Prestação de contas " //" foi liberada para acerto financeiro."
		If cRecPag == "P"
			cMensagem	+= STR0109 //" Aguarde o pagamento do valor pendente. "
		ElseIf cRecPag == "R"
			cMensagem	+= STR0110 //" A empresa aguarda a devolução do valor pendente. "
		EndIf

	ElseIf nOpcao == 5	//Aviso ao participante sobre prestação finalizada pelo Depto Viagens.

		cAssunto	:= STR0001+" - "+STR0009 		//"Prestação de Contas - Finalizada"
		cMensagem	:= STR0001+STR0111//"Prestação de contas " //" foi finalizada pelo Departamento de Viagens."

	Endif

	//Manda o email
	FNXRESMONTAEMAIL(nLayOut, nInteressado, cMensagem, cAssunto)

Endif

Return


/*/{Protheus.doc} F677CONFER
Rotina de Conferência da prestação de contas

@author Jose Domingos

@since 23/10/2013
@version 1.0
/*/
Function F677LIBFIN()

Local aArea         := GetArea()
Local cTitulo       := ""
Local cPrograma     := ""
Local nOperation    := 0
Local lRet          := .T.
Local aEnableButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0090},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Fechar"
Local bOk				:= {||}

If lRet .And. !(FLF->FLF_STATUS == '6' )
	Help(" ",1,"F677CONF",,STR0113,1,0) // "Não é possivel liberar financeiro de prestação com esse status."
	lRet := .F.
EndIf

If lRet
	FLF->(MsRLock())

	__nOper      	:= OPER_LIBFIN
	cTitulo      	:= STR0084
	cPrograma    	:= 'FINA677'
	nOperation   	:= MODEL_OPERATION_VIEW
	__lConfReprova 	:= .F.
	bOk          	:= {|| F677LibOK() }  // "Confirma a aprovação da conferência da Prestação de Contas? "
	nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,bOk , /*nPercReducao*/, aEnableButtons, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
	__nOper      	:= 0


	FLF->(MsRUnlock())
EndIf

RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} F677ApRp
Gera financeiro da prestação de contas

@author Jose Domingos Caldana Jr

@since 05/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function F677LibOK(oView,lAbono)

Local aArea 	:= GetArea()
Local lOk		:= .F.
Local lRet		:= .F.
Default lAbono	:= .F.


If lAbono
	lOk	:= MsgYesNo(STR0116)
Else
	lOk	:= MsgYesNo(STR0114)
EndIf

If lOk
	MsgRun( STR0085,, {|| F677PreLib(lAbono) } ) 		//"Processando liberação finaceiro..."
EndIf

oView:ButtonCancelAction(.T.)

RestArea(aArea)

Return lRet


/*/{Protheus.doc} F677AltVjt
Validação para substituto da prestação de contas.
@author William Matos
@since 05/10/2014
/*/
Function F677AltVjt(oView)

Local aUserCft		:= {}
Local aPerg			:= {}
Local aRet				:= {}
Local oModel			:= Nil
Local oModelFLF		:= Nil

//Valida se o usuário é susbtituto da prestação de contas de algum outro participante. Caso seja, ele poderá alterar o participante da prestação de contas

aAdd( aPerg,{1,"Participante",Space(TamSx3("RD0_CODIGO")[1]),"@!",;
												"Vazio() .Or. Existcpo('RD0')","RD0",;
												/**/,TamSx3("RD0_CODIGO")[1],.F.})

If ParamBox(aPerg,STR0126,@aRet)

	aUserCft := F677GetUPC(aUser[1])
	
	If aScan(aUserCft,{|x| x = MV_PAR01}) > 0 .Or. MV_PAR01 == aUser[1]
	
		oModel 	:= FWModelActive()
		oModelFLF 	:= oModel:GetModel('FLFMASTER')
		
		oModelFLF:SetValue('FLF_PARTIC'	,MV_PAR01)
		oModelFLF:SetValue('FLF_NOMEPA'	,Posicione("RD0",1,xFilial("RD0")+MV_PAR01,"RD0_NOME"))
		
		oView:Refresh()
		
	Else
		Help("  ",1,"FIN677PRE",,STR0125,1,0)	
	EndIf
				
EndIf

//Restaura o pergunte
Pergunte("F677REC",.F.)

Return


Function F677GetUPC(cUser)

Local cQryRD0	:= ""
Local aRet		:= {}

DEFAULT cUser	:= ""

If RD0->(FieldPos("RD0_USRPRE")) > 0
	cQryRD0 += "SELECT RD0_CODIGO"
	cQryRD0 += " FROM " + RetSqlName("RD0")  + " RD0"
	cQryRD0 += " WHERE RD0_FILIAL ='" + xFilial("RD0") + "' AND RD0.D_E_L_E_T_ = '' AND RD0_USRPRE = '" + cUser + "'"
	cQryRD0 += " ORDER BY RD0_CODIGO"		
	cQryRD0 := ChangeQuery(cQryRD0)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryRD0),"TEMP",.T.,.T.)
	dbSelectArea("TEMP")
	
	While !TEMP->(EOF())
		aAdd(aRet,TEMP->RD0_CODIGO)
		TEMP->(dbSkip())
	EndDo	

	TEMP->(dbCloseArea())
Endif

Return aRet

/*/{Protheus.doc} F677NomePa
Função executada pelo gatilho para retornar o nome do participante.
@author William Matos Gundim Jr.
@since 07/08/2014
/*/
Function F677NomePa()
Local cRet := ""
Local aArea := GetArea()

dbSelectArea('RD0')
If RD0->(dbSeek( xFilial("RD0") + M->FLF_PARTIC))
	cRet := RD0->RD0_NOME
EndIf

RestArea(aArea)
Return cRet