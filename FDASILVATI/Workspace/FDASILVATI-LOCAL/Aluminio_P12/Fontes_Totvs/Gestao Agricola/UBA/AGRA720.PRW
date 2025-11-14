#INCLUDE "AGRA720.ch"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "FWMVCDEF.ch"

/**-------------------------------------------------------------------------------------
{Protheus.doc} AGRA720
Cadastro de reservas do contrato

@param: Nil
@author: Ricardo Tomasi
@since: 11/10/2012
@Uso: UBA
-------------------------------------------------------------------------------------**/
Function AGRA720()
	Local oBrowse 	:= Nil

	Private cSafraCTR := ""
	private aFardos	  := {}
	private aLivres	  := {}

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "DXP" )
	oBrowse:SetDescription( STR0001 ) //"Reservas"
	oBrowse:DisableDetails()
	oBrowse:Activate()

Return

/**-------------------------------------------------------------------------------------
{Protheus.doc} ModelDef
Retorna o modelo de Dados da rotina

@param: Nil
@author: Ricardo Tomasi
@since: 11/10/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function ModelDef()
	Local oModel	:= Nil
	Local oStruDXP 	:= FwFormStruct( 1, "DXP" ) // Cadastro de Reservas
	Local oStruDXQ 	:= FwFormStruct( 1, "DXQ" ) // Itens das Reservas

	//-----------------------------
	// Instancia o modelo de dados
	//-----------------------------
	oModel := MpFormModel():New( "AGRA720",/*bPre*/ ,/*bPost*/ ,/*bCommit*/ { | x | GrvModelo( x ) }, /*bCancel*/{ | x | CanModelo( x ) })
	oModel:SetDescription( STR0002 ) //"Modelo de Dados do Cadastro de Reserva"

	// Adiciona a field no modelo de dados
	oModel:AddFields( "DXPMASTER", , oStruDXP )
	oModel:GetModel( "DXPMASTER" ):SetDescription( STR0003 ) //"Dados da Reserva"
		
	//------------------------------------
	// Adciona a grid no modelo de dados
	//------------------------------------
	oModel:AddGrid( "DXQDETAIL", "DXPMASTER", oStruDXQ,{|a, b, c, d, e, f| PreLinha(a, b, c, d, e, f) }, {|x| PosLinha( x ) } )
	oModel:GetModel( "DXQDETAIL" ):SetDescription( STR0004 ) //"Dados do Item da Reserva"

	//------------------
	// adiciona calculo 
	//------------------
	oModel:AddCalc( 'AGRA720CALC' ,"DXPMASTER" ,"DXQDETAIL", 'DXQ_QUANT'  ,'TOTFDI'  , 'SUM',,,STR0005 ) //'Total de Fardos'
	oModel:AddCalc( 'AGRA720CALC' ,"DXPMASTER" ,"DXQDETAIL", 'DXQ_SLDISP' ,'TOTDISP' , 'SUM',,,STR0006 ) //'Total Disponivel'
	oModel:AddCalc( 'AGRA720CALC' ,"DXPMASTER" ,"DXQDETAIL", 'DXQ_PSBRUT' ,'TOTBRUTO', 'SUM',,,STR0007 ) //'Peso Bruto Total'
	oModel:AddCalc( 'AGRA720CALC' ,"DXPMASTER" ,"DXQDETAIL", 'DXQ_PSLIQU' ,'TOTLIQU' , 'SUM',,,STR0008 ) //'Peso liquido Total'

	//------------------------------------
	// Faz o relacionamento Field x Grid
	//------------------------------------
	oModel:SetRelation( "DXQDETAIL", { { "DXQ_FILIAL", "xFilial('DXQ')" }, { "DXQ_CODRES", "DXP_CODIGO" } }, DXQ->( IndexKey( 1 ) ) )

	//------------------
	// Seta linha unica
	//------------------
	oModel:GetModel( "DXQDETAIL" ):SetUniqueLine( { 'DXQ_BLOCO' } )
	oModel:GetModel( "DXQDETAIL" ):SetOptional( .t. )

	//------------------------------------
	// Seta validação na ativação do model
	//------------------------------------
	oModel:SetVldActivate( { | oModel | A720VLDACT(oModel) } )

	//------------------------------------
	// Validação Após Ativar do model
	//------------------------------------
	oModel:SetActivate( { | oModel | A720ACTIVE(oModel) } )

Return( oModel )

/**-------------------------------------------------------------------------------------
{Protheus.doc} ViewDef
Retorna a View (tela) da rotina

@param: Nil
@author: Ricardo Tomasi
@since: 11/09/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function ViewDef()
	Local oStruDXP 	:= FwFormStruct( 2, "DXP" ) // Cadastro de Reservas
	Local oStruDXQ 	:= FWFormStruct( 2, "DXQ", {|cCampo| !(AllTRim(cCampo) $ "DXQ_CODCTP|DXQ_SAFRA|DXQ_CODRES" )} )
	Local oModel	:= FwLoadModel( "AGRA720" )
	Local oView		:= FwFormView():New() // Instancia o modelo de dados

	//Remove FIELDS
	//oStruDXQ:RemoveField("DXQ_CODCTP")
	//oStruDXQ:RemoveField("DXQ_SAFRA")
	//oStruDXQ:RemoveField('DXQ_CODRES') 
	
	
	oView:SetModel( oModel )
	oCalc := FWCalcStruct( oModel:GetModel( 'AGRA720CALC') ) // Instacia FwCalEstruct

	//-------------------------
	// Adciona a field na view
	//-------------------------
	oView:AddField( "VIEW_DXP" , oStruDXP, "DXPMASTER" )
	oView:AddGrid(  "VIEW_DXQ" , oStruDXQ, "DXQDETAIL" )
	oView:AddField( 'VIEW_CALC', oCalc   , 'AGRA720CALC' )  

	oView:AddIncrementField( 'VIEW_DXQ', 'DXQ_ITEM' ) // seta campo incremental

	//------------------------------------------------
	// Cria box para parte superior e inferior da tela
	//------------------------------------------------
	oView:CreateHorizontalBox( "SUP", 30 )
	oView:CreateHorizontalBox( "MED", 60 )
	oView:CreateHorizontalBox( "RDP", 10 )

	//------------
	// Seta owner
	//------------ 
	oView:SetOwnerView( "VIEW_DXP"	,"SUP" )
	oView:SetOwnerView( "VIEW_DXQ"	,"MED" )
	oView:SetOwnerView( "VIEW_CALC"	,"RDP" )

	//-----------------
	// Adiciona botões
	//-----------------
	oView:AddUserButton( STR0009, 'CLIPS', {| oView | IncFardos( oView ) } ) //"Selecionar Fardos"

Return( oView )

/**-------------------------------------------------------------------------------------
{Protheus.doc} MenuDef
Menu Padrao da Rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 11/09/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function MenuDef()
	Local aRotina := {}    

	aAdd( aRotina, { STR0010, 'PesqBrw'			, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0011, 'ViewDef.AGRA720'	, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0012, 'ViewDef.AGRA720'	, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0013, 'ViewDef.AGRA720'	, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0014, 'ViewDef.AGRA720'	, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0015, 'ViewDef.AGRA720'	, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0039, 'UBAR001'			, 0, 8, 0, Nil } ) //"Termo de Reserva"

Return( aRotina )

/**-------------------------------------------------------------------------------------
{Protheus.doc} CanModelo
Rotina após cancelamento da gravação do modelo de dados

@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function CanModelo( oModel )

	aFardos := {}
	aLivres := {}

Return( .T. )

/**-------------------------------------------------------------------------------------
{Protheus.doc} A720VLDACT
Valida a ativação do modelo de dados

@param: Nil
@author: Aecio Ferreira Gomes
@since: 28/12/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function A720VLDACT(oModel)
	Local lRet		:= .T.
	Local cQry		:= ""
	Local cAliasQry := ""

	If oModel:GetOperation() == 5

		cAliasQry := GetNextAlias()

		If Select(cAliasQry) > 0
			(cAliasQry)->(DbCloseArea())
		EndIf

		cQry := "SELECT DXO.DXO_NUMIE AS INSTEMB FROM "+ RetSqlName("DXO") + " DXO, "
		cQry += "WHERE DXO_FILIAL	= '"+xFilial("DXO")+"' "
		cQry += "AND DXO.DXO_CODRES	= '"+DXP->DXP_CODIGO+"' "
		cQry += "AND DXO.D_E_L_E_T_	= '' "
		cQry := ChangeQuery( cQry ) 

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If !Empty((cAliasQry)->INSTEMB)
			Help("Existem Reservas relacionadas as Instruções de Embarque: " + (cAliasQry)->INSTEMB,1,"AGR720DEL")
			lRet := .F.
		Endif

		(cAliasQry)->(DbCloseArea())
	Endif

Return(lRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} A720ACTIVE
Validação após ativação do modelos de dados

@param: oModel - Modelo de dados
@author: Aecio Ferreira Gomes
@since: 28/12/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function A720ACTIVE(oModel)

	//---------------------------------------------------
	// Carrega em um array os fardos vinculados a reserva
	//---------------------------------------------------
	LoadFardos(oModel)

Return

/**-------------------------------------------------------------------------------------
{Protheus.doc} PreLinha
Pré validação da Grid

@author Cleber Maldonado
@since 18/12/2012
@version 1.0
-------------------------------------------------------------------------------------**/
Static Function PreLinha(oMdGridDXQ, nLine, cAction, cField, xValueNew, xValueOld)
	Local lRet := .T.  

	DO CASE

		CASE cAction $ "DELETE"

		// Valida se existem fardos vinculados ao item da reserva
		If !(lRet := FwFldGet("DXQ_QUANT") == 0 )
			Help("Existem Fardos vinculados ao item da Reserva ",1,"AGR720DELIT")
		EndIf

	ENDCASE

Return lRet

/**-------------------------------------------------------------------------------------
{Protheus.doc} PosLinha
Rotina para validaçao antes de iniciar o modelo de dados

@return:	.t. ou .f.	Verdadeiro (.t.) se deve carregar o modelo 
@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function PosLinha( oGrdDXQ )
	Local lRetorno	:= .t.
	Local nQtdFrd	:= oGrdDXQ:GetValue( "DXQ_QUANT" )

	If Empty( nQtdFrd )
		Help("Teste 1 ",1,"AGR720NFAR")
		lRetorno := .f. 
	EndIf

	If lRetorno

		cAliasQry := GetNextAlias()

		cQry := "SELECT SUM(DXQ_QUANT) AS TOTAL FROM "+ RetSqlName("DXQ") + " DXQ," + RetSqlName("DXP") + " DXP "
		cQry += "WHERE DXQ_FILIAL	= 	'"+xFilial("DXQ")+"' "
		cQry += "AND DXP_FILIAL		= 	'"+xFilial("DXP")+"' "
		cQry += "AND DXP_CODIGO 	= 	DXQ_CODRES "
		cQry += "AND DXQ_CODRES 	<>  '"+FwFldGet("DXP_CODIGO")+"' "
		cQry += "AND DXP_CODCTP 	=   '"+FwFldGet("DXP_CODCTP")+"' "
		cQry += "AND DXP_ITECTP 	=   '"+FwFldGet("DXP_ITECTP")+"' "
		cQry += "AND DXQ.D_E_L_E_T_	=	'' "
		cQry += "AND DXP.D_E_L_E_T_	= 	''"

		cQry := ChangeQuery( cQry ) 

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		ADB->(dbSetOrder(1)) //Contrato + Item
		If ADB->(dbSeek(xFilial("ADB")+FwFldGet("DXP_CODCTP")+FwFldGet("DXP_ITECTP")))
			If ((cAliasQry)->TOTAL + FwFldGet("DXQ_QUANT")) > ADB->ADB_QUANT
				Help("Item relacionado ao embarque",1,"AGR720QTD")
				lRetorno := .F.
			EndIf
		EndIf	
	EndIf

Return( lRetorno )

/**-------------------------------------------------------------------------------------
{Protheus.doc} LoadFardos()
Carrega em Array os fardos pertencentes a Reserva e os fardos pertencentes ao bloco 
informado no item da reserva que estão livres

@param: oMdGridDXQ - Modelo de dados da Grid
@author: Aecio Ferreira Gomes
@since: 12/04/2013
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function LoadFardos(oModel)
	Local oMdGridDXQ	:= oModel:GetModel("DXQDETAIL")
	Local aArea			:= GetArea()
	Local aRet			:= {}
	Local aSaveLines 	:= FWSaveRows()
	Local cReserv 		:= oModel:GetValue("DXPMASTER", "DXP_CODIGO")
	Local cSafra 		:= oModel:GetValue("DXPMASTER", "DXP_SAFRA")
	Local cBloco		:= ""
	Local cTipo 		:= ""
	Local lRet			:= .T.
	Local nX			:= 0

	//----------------------------------------
	// Carga dos fardos pertencentes a reserva
	//----------------------------------------
	For nX := 1 To oMdGridDXQ:Length()
		oMdGridDXQ:GoLine(nX)

		cBloco 	:= oMdGridDXQ:GetValue("DXQ_BLOCO")
		cTipo 	:= oMdGridDXQ:GetValue("DXQ_TIPO")

		// Carrega os fardos pertencentes ao bloco informando no item da reserva
		aRet := CarFardos(oModel, cReserv, cSafra, cBloco, cTipo , .T.)
		If Len(aRet) > 0
			aAdd( aFardos, aClone(aRet))
		EndIf

		// Carrega fardos livres pertencentes ao bloco informado no item da reserva
		aRet := CarFardos(oModel, cReserv, cSafra, cBloco, cTipo , .F.)
		If Len(aRet) > 0
			aAdd( aLivres, aClone(aRet))
		EndIf

	Next nX

	RestArea( aArea )
	FWRestRows( aSaveLines )
Return(lRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} IncFardos
Rotina de vinculo de fardos na reserva 

@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function IncFardos( oView )
	Local aArea		:= GetArea()
	Local oModel	:= FwModelActive() 
	Local oGrdDXQ	:= oModel:GetModel( "DXQDETAIL" )
	Local cCodRes 	:= FwFldGet( "DXP_CODIGO" )
	Local cCodSaf 	:= FwFldGet( "DXP_SAFRA" )
	Local cCodTip 	:= oGrdDXQ:GetValue( "DXQ_TIPO" )
	Local cCodBlq	:= oGrdDXQ:GetValue( "DXQ_BLOCO" )
	Local cItemRes  := oGrdDXQ:GetValue( "DXQ_ITEM" )

	If !Empty( cCodRes ) .And. !Empty( cCodBlq ) .And. !Empty( cCodTip )
		SelFardos( cCodRes, cCodSaf, cCodBlq, cCodTip, cItemRes )
	Else  
		Help("Bloco e tipo devem ser informados na reserva",1,"AGR720SBLQ")
	EndIf

	RestArea( aArea )    
Return

/**-------------------------------------------------------------------------------------
{Protheus.doc} CarFardos
Carrega os dados dos fardos em arrays para posteriormente apresentar nos Browsers

@return:	.t. ou .f.	Verdadeiro (.t.) se deve carregar o modelo 
@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function CarFardos(oModel, cReserv, cSafra, cBloco, cTipo, lReservados)
	Local oMdGridDXQ:= oModel:GetModel('DXQDETAIL')
	Local aArea		:= GetArea()
	Local aRecnos	:= {}
	Local aRet		:= {}
	Local cWhere    := "%%"
	Local lRet		:= .T.

	Default lReservados := .F.

	If lReservados
		lRet := aScan(aFardos, { |x| x[2]+x[1] == cBloco+oMdGridDXQ:GetValue("DXQ_ITEM") } ) == 0
		If lRet
			cWhere := "%DXI.DXI_CODRES = '" +cReserv +"' And "
			cWhere += "DXI.DXI_ITERES = '" +oMdGridDXQ:GetValue("DXQ_ITEM") +"' And%"
		EndIf	
	Else
		lRet := aScan(aLivres, { |x| x[1] == cBloco} ) == 0
		If 	lRet
			cWhere := "%DXI.DXI_CODRES = '' And%"
		EndIf	
	EndIf	

	If lRet
		BeginSql Alias 'QryDXI'
		Select
		DXI.*, R_E_C_N_O_ AS DXIRECNO
		From
		%table:DXI% DXI
		Where
		DXI.DXI_FILIAL = %xFilial:DXI% And
		DXI.DXI_SAFRA  = %exp:cSafra% And
		DXI.DXI_BLOCO  = %exp:cBloco% And
		DXI.DXI_CLACOM = %exp:cTipo% And
		%Exp:cWhere%
		DXI.%NotDel%
		Order By
		DXI.DXI_ETIQ
		EndSql     

		QryDXI->( dbGotop() )
		While QryDXI->( !Eof() )

			If lReservados
				aAdd( aRecnos, QryDXI->(DXIRECNO))
			Else                          
				aAdd( aRecnos, QryDXI->(DXIRECNO))
			EndIf	

			QryDXI->( dbSkip() )
		EndDo
		QryDXI->( dbCloseArea( ) )

		If Len( aRecnos ) > 0
			If lReservados
				aRet := {oMdGridDXQ:GetValue("DXQ_ITEM"), cBloco, aRecnos }
			Else	
				aRet := { cBloco, aRecnos }
			EndIf	
		EndIf
	EndIf

	RestArea( aArea )
Return( aClone(aRet) )

/**-------------------------------------------------------------------------------------
{Protheus.doc} SelFardos
Apresenta tela de seleção de fardos

@return:	
@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function SelFardos( cReserv, cSafra, cBloco, cTipo, nItem)
	Local oDlg		:= Nil
	Local oFwLayer	:= Nil
	Local oPnEsq 	:= Nil
	Local oPnCnt 	:= Nil
	Local oPnDir 	:= Nil
	Local oBrwEsq	:= Nil
	Local oBrwDir	:= Nil
	Local oSim		:= LoadBitmap( GetResources(), "CHECKED_15"   )
	Local oNao		:= LoadBitmap( GetResources(), "UNCHECKED_15" )
	Local oVet		:= LoadBitmap( GetResources(), "NOCHECKED_15" )
	Local oModel	:= FwModelActive()
	Local oView		:= FwViewActive()	
	Local oMdGridDXQ:= oModel:GetModel("DXQDETAIL")
	Local aArea		:= GetArea()
	Local aCords	:= FWGetDialogSize( oMainWnd )
	Local aRecnos	:= {}
	Local lRet		:= .T.
	Local nOpcX		:= 0
	Local nX		:= 0

	Static lMarcAllD := .T.
	Static lMarcAllE := .T.
	Static nSldDisp  := 0

	Private aItsEsq	:= {}
	Private aItsDir	:= {}

	//--------------------------------------------------------------------------------------------------------------------
	// Trava o registro do Bloco para impedir manutenção enquanto estiver sendo feito a seleção dos fardos para a reseerva
	//--------------------------------------------------------------------------------------------------------------------
	DXD->(dbSetOrder(1))
	If DXD->(dbSeek(xFilial("DXD")+cSafra+cBloco))
		lRet := DXD->(SoftLock("DXD") )
	EndIf

	If lRet                          
		nSldDisp := oMdGridDXQ:GetValue("DXQ_SLDISP")
		//--------------------------------------------------------------------------
		// Busca os fardos vinculados ao item da reserva para apresentar no browse
		//--------------------------------------------------------------------------
		If (nPos := aScan(aFardos, { |x| x[2]+x[1] == cBloco+nItem } ) ) > 0
			aRecnos := aClone(aTail( aFardos[nPos] ) )
		Else
			aRet := CarFardos(oModel, cReserv, cSafra, cBloco, cTipo , .T.)
			If Len(aRet) > 0	
				aAdd(aFardos, aClone(aRet))
				aRecnos := aClone( aTail(aRet) )
			EndIf	
		EndIf

		If Len(aRecnos) > 0
			For nX := 1 To Len(aRecnos)
				DXI->(dbGoto(aRecnos[nX]))
				aAdd( aItsDir, { "2", DXI->DXI_ETIQ, DXI->DXI_CODIGO, DXI->DXI_PSBRUT, DXI->DXI_PSLIQU, DXI->DXI_ROMSAI,DXI->(Recno()) } )
			Next nX
			aRecnos := {}
		EndIf

		//-------------------------------------------------
		// Busca os fardos livres para apresentar no browse
		//-------------------------------------------------
		If (nPos := aScan(aLivres, { |x| x[1] == cBloco} ) ) > 0
			aRecnos := aClone(aLivres[nPos,2])
		Else
			aRet := CarFardos(oModel, cReserv, cSafra, cBloco, cTipo , .F.)
			If Len(aRet) > 0	
				aAdd(aLivres, aClone(aRet))
				aRecnos := aClone(aRet[2])
			EndIf	
		EndIf

		If Len(aRecnos) > 0
			For nX := 1 To Len(aRecnos)
				DXI->(dbGoto(aRecnos[nX]))
				aAdd( aItsEsq, { "2", DXI->DXI_ETIQ, DXI->DXI_CODIGO, DXI->DXI_PSBRUT, DXI->DXI_PSLIQU, DXI->DXI_ROMSAI,DXI->(Recno()) } )
			Next nX
			aRecnos := {}
		EndIf	

		//- Coordenadas da area total da Dialog
		oSize:= FWDefSize():New(.F.)
		oSize:AddObject("DLG",100,100,.T.,.T.)    
		oSize:SetWindowSize(aCords)
		oSize:lProp 	:= .T.      
		oSize:aMargins := {0,0,0,0}      
		oSize:Process()

		oDlg := TDialog():New(  oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0016, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Seleção de Fardos"

		// Cria Panel 
		oPnl:= tPanel():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],,oDlg,,,,,,oSize:aPosObj[1,4],oSize:aPosObj[1,3])

		oFwLayer := FwLayer():New()
		oFwLayer:Init( oPnl, .F., .T. )


		oFWLayer:AddLine( "SUP", 20, .T. )
		oFWLayer:AddLine( "INF", 80, .F. )

		oFWLayer:AddCollumn( "UNI" , 100, .F., "SUP" )
		oFWLayer:AddCollumn( "ESQ" ,  45, .F., "INF" )
		oFWLayer:AddCollumn( "CNT" ,  10, .F., "INF" )
		oFWLayer:AddCollumn( "DIR" ,  45, .F., "INF" )

		oFWLayer:AddWindow( "UNI" , "PSP", STR0017 		, 100, .f., .t., {||}, "SUP" ) //"Bloco"
		oFWLayer:AddWindow( "ESQ" , "PNE", STR0018		, 100, .f., .t., {||}, "INF" ) //"Fardos Livres"
		oFWLayer:AddWindow( "CNT" , "PNC", STR0019 		, 100, .f., .t., {||}, "INF" ) //"Ações"
		oFWLayer:AddWindow( "DIR" , "PND", STR0020		, 100, .f., .t., {||}, "INF" ) //"Fardos Reservados"

		oPnSup := oFWLayer:GetWinPanel( "UNI", "PSP", "SUP" )
		oPnEsq := oFWLayer:GetWinPanel( "ESQ", "PNE", "INF" )
		oPnCnt := oFWLayer:GetWinPanel( "CNT", "PNC", "INF" )
		oPnDir := oFWLayer:GetWinPanel( "DIR", "PND", "INF" )

		oSizeSU := FwDefSize():New()
		oSizeSU:AddObject( "PE0", 100, 100, .t., .t. )    
		oSizeSU:SetWindowSize( { 0, 0, oPnSup:nHeight, oPnSup:nWidth } )
		oSizeSU:lProp 	:= .t.
		oSizeSU:aMargins := { 0, 0, 0, 0 }      
		oSizeSU:Process()

		tSay():New( oSizeSU:aPosObj[1,1]+5, oSizeSU:aPosObj[1,2]+10, {|| STR0021 } , oPnSup, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 9 ) //"Tipo"
		tGet():New( oSizeSU:aPosObj[1,1]+5, oSizeSU:aPosObj[1,2]+30, {|| cTipo } , oPnSup, 40, 9, ,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.t.,.F.,, cTipo,,,, )
		tSay():New( oSizeSU:aPosObj[1,1]+5, oSizeSU:aPosObj[1,2]+80 , {|| STR0017 } , oPnSup, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 020 ) //"Bloco"
		tGet():New( oSizeSU:aPosObj[1,1]+5, oSizeSU:aPosObj[1,2]+104, {|| cBloco } , oPnSup, 40, 9, ,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.t.,.F.,, cBloco,,,, )

		oSizeE0 := FwDefSize():New()
		oSizeE0:AddObject( "PE0", 100, 100, .t., .t. )    
		oSizeE0:SetWindowSize( { 0, 0, oPnEsq:nHeight, oPnEsq:nWidth } )
		oSizeE0:lProp 	:= .t.
		oSizeE0:aMargins := { 0, 0, 0, 0 }      
		oSizeE0:Process()

		oBrwEsq := TCBrowse():New( oSizeE0:aPosObj[1,1], oSizeE0:aPosObj[1,2], oSizeE0:aPosObj[1,3], oSizeE0:aPosObj[1,4], , , , oPnEsq, , , , {|| }, {|| }, , , , , , , .f., , .t., , .f., , , )
		oBrwEsq:AddColumn( TCColumn():New(""		, { || IIf( aItsEsq[oBrwEsq:nAt,1] == "1", oSim, IIf( aItsEsq[oBrwEsq:nAt,1] == "2", oNao, oVet ) ) },,,,"CENTER",,.t.,.t.,,,,.f., ) )
		oBrwEsq:AddColumn( TCColumn():New(STR0022 	, { || aItsEsq[oBrwEsq:nAt,2] }									, , , , "LEFT" 		, 100, .f., .t., , , , .f., ) ) //"Etiqueta"
		oBrwEsq:AddColumn( TCColumn():New(STR0023	, { || aItsEsq[oBrwEsq:nAt,3] }									, , , , "LEFT" 		, 050, .f., .t., , , , .f., ) ) //"Fardo"
		oBrwEsq:AddColumn( TCColumn():New(STR0024	, { || Transform( aItsEsq[oBrwEsq:nAt,4], "@E 999,999,999.99" ) }	, , , , "RIGHT"		, 050, .f., .t., , , , .f., ) ) //"Peso Liquido"
		oBrwEsq:AddColumn( TCColumn():New(STR0025	, { || Transform( aItsEsq[oBrwEsq:nAt,5], "@E 999,999,999.99" ) }	, , , , "RIGHT"		, 050, .f., .t., , , , .f., ) ) //"Peso Bruto"
		oBrwEsq:AddColumn( TCColumn():New(""		, { || "" }                     									, , , , "LEFT"		, 001, .f., .t., , , , .f., ) )
		oBrwEsq:SetArray( aItsEsq )
		oBrwEsq:bLDblClick 		:= {|| MarcaUm( oBrwEsq, aItsEsq, oBrwEsq:nAt, .F. )}
		oBrwEsq:bHeaderClick 	:= {|| MarcaTudo( oBrwEsq, aItsEsq, oBrwEsq:nAt, @lMarcAllE, .F. ) }
		oBrwEsq:Align := CONTROL_ALIGN_ALLCLIENT

		oSizeC0 := FwDefSize():New()
		oSizeC0:AddObject( "PC0", 100, 100, .t., .t. )    
		oSizeC0:SetWindowSize( { 0, 0, oPnCnt:nHeight, oPnCnt:nWidth } )
		oSizeC0:lProp 	:= .t.
		oSizeC0:aMargins := { 0, 3, 0, 3 }
		oSizeC0:Process()

		tButton():New( oSizeC0:aPosObj[1,1]+10, oSizeC0:aPosObj[1,2], ">>" , oPnCnt, {|| MovFardos( ">", oBrwEsq, oBrwDir ) }, oSizeC0:aPosObj[1,4], 15, , /**oFont*/, , .t., , STR0026 ) //"Vincular Marcados"
		tButton():New( oSizeC0:aPosObj[1,1]+30, oSizeC0:aPosObj[1,2], "<<" , oPnCnt, {|| MovFardos( "<", oBrwEsq, oBrwDir ) }, oSizeC0:aPosObj[1,4], 15, , /**oFont*/, , .t., , STR0027 ) //"Desvincular Marcados"
		tSay():New( oSizeC0:aPosObj[1,1]+100, oSizeC0:aPosObj[1,2], {|| STR0028 } , oPnCnt, , , , , , .t., CLR_BLACK, CLR_WHITE, oSizeC0:aPosObj[1,4], 9 ) //"Qtd. Reservada"
		TGet():New( oSizeC0:aPosObj[1,1]+110, oSizeC0:aPosObj[1,2], {|| Len( aItsDir )	}, oPnCnt, oSizeC0:aPosObj[1,4], 9, "@E 999"			, , 0, , , .f., , .t., , .F., , .F., .F., , .t., .F., , "tGet1", , , , , , , , )
		tSay():New( oSizeC0:aPosObj[1,1]+125, oSizeC0:aPosObj[1,2], {|| STR0024  	}, oPnCnt, , , , , , .t., CLR_BLACK, CLR_WHITE, oSizeC0:aPosObj[1,4], 9 ) //"Peso Liquido"
		TGet():New( oSizeC0:aPosObj[1,1]+135, oSizeC0:aPosObj[1,2], {|| SomaPeso( "L" )	}, oPnCnt, oSizeC0:aPosObj[1,4], 9, "@E 999,999.99"	, , 0, , , .f., , .t., , .F., , .F., .F., , .t., .F., , "tGet2", , , , , , , , )
		tSay():New( oSizeC0:aPosObj[1,1]+150, oSizeC0:aPosObj[1,2], {|| STR0025		} , oPnCnt, , , , , , .t., CLR_BLACK, CLR_WHITE, oSizeC0:aPosObj[1,2], 9 ) //"Peso Bruto"
		TGet():New( oSizeC0:aPosObj[1,1]+160, oSizeC0:aPosObj[1,2], {|| SomaPeso( "B" )	}, oPnCnt, oSizeC0:aPosObj[1,4], 9, "@E 999,999.99"	, , 0, , , .f., , .t., , .F., , .F., .F., , .t., .F., , "tGet3", , , , , , , , )

		oSizeD0 := FwDefSize():New()
		oSizeD0:AddObject( "PD0", 100, 100, .t., .t. )    
		oSizeD0:SetWindowSize( { 0, 0, oPnDir:nHeight, oPnDir:nWidth } )
		oSizeD0:lProp 	:= .t.
		oSizeD0:aMargins := { 0, 0, 0, 0 }      
		oSizeD0:Process()

		oBrwDir := TCBrowse():New( oSizeD0:aPosObj[1,1], oSizeD0:aPosObj[1,2], oSizeD0:aPosObj[1,3], oSizeD0:aPosObj[1,4], , , , oPnDir, , , , {|| }, {|| }, , , , , , , .f., , .t., , .f., , , )
		oBrwDir:AddColumn( TCColumn():New(""		, { || IIf( aItsDir[oBrwDir:nAt,1] == "1", oSim, IIf( aItsDir[oBrwDir:nAt,1] == "2", oNao, oVet ) ) },,,,"CENTER",,.t.,.t.,,,,.f., ) )
		oBrwDir:AddColumn( TCColumn():New(""		, { || A720LEGEND(oBrwDir)},,,,"CENTER",,.t.,.t.,,,,.f., ) )
		oBrwDir:AddColumn( TCColumn():New(STR0022	, { || aItsDir[oBrwDir:nAt,2] }										, , , , "LEFT" 		, 100, .f., .t., , , , .f., ) ) //"Etiqueta"
		oBrwDir:AddColumn( TCColumn():New(STR0023 	, { || aItsDir[oBrwDir:nAt,3] }										, , , , "LEFT" 		, 050, .f., .t., , , , .f., ) ) //"Fardo"
		oBrwDir:AddColumn( TCColumn():New(STR0025	, { || Transform( aItsDir[oBrwDir:nAt,4], "@E 999,999,999.99" ) }	, , , , "RIGHT"		, 050, .f., .t., , , , .f., ) ) //"Peso Bruto"
		oBrwDir:AddColumn( TCColumn():New(STR0024	, { || Transform( aItsDir[oBrwDir:nAt,5], "@E 999,999,999.99" ) }	, , , , "RIGHT"		, 050, .f., .t., , , , .f., ) ) //"Peso Liquido"
		oBrwDir:AddColumn( TCColumn():New(""		, { || "" }                     									, , , , "LEFT"		, 001, .f., .t., , , , .f., ) )
		oBrwDir:bLDblClick 		:= {|| If(oBrwDir:COLPOS == 2, Legenda(), MarcaUm( oBrwDir, aItsDir, oBrwDir:nAt, .T. )) }
		oBrwDir:bHeaderClick 	:= {|| MarcaTudo( oBrwDir, aItsDir, oBrwDir:nAt, @lMarcAllD, .T. ) }
		oBrwDir:Align := CONTROL_ALIGN_ALLCLIENT 
		oBrwDir:SetArray( aItsDir )

		oDlg:Activate( , , , .t., , , EnchoiceBar(oDlg, {|| nOpcX := 1, oDlg:End() } , {|| nOpcX := 0, oDlg:End() } ) )

		If nOpcX == 1
			nPos := aScan(aFardos, { |x| x[2] == cBloco } )

			//-----------------------------------------
			// Atualiza o array de fardos se vinculados
			//-----------------------------------------
			If nPos > 0
				aTail( aFardos[nPos] ) := {}
				For nX := 1 To Len(aItsDir)
					aAdd(aTail( aFardos[nPos] ), aTail(aItsDir[nX]) )
				Next nX
			Else
				aAdd(aFardos, { oMdGridDXQ:GetValue("DXQ_ITEM"), cBloco, {} } )
				For nX := 1 To Len(aItsDir)
					aAdd(aTail(aFardos)[3], aTail(aItsDir[nX]) )
				Next nX
			EndIf

			//-----------------------------------------
			// Atualiza o array de fardos livres
			//-----------------------------------------
			nPosL := aScan(aLivres, { |x| x[1]  == cBloco } )
			If nPosL > 0
				aLivres[nPosL,2] := {}
				For nX := 1 To Len(aItsEsq)
					aAdd(aLivres[nPosL,2], aTail(aItsEsq[nX]) )
				Next nX
			Else
				aAdd(aLivres, { cBloco, {} } )
				For nX := 1 To Len(aItsEsq)
					aAdd(aTail(aLivres)[2], aTail(aItsEsq[nX]) )
				Next nX
			EndIf

			//-----------------------------------------
			// Atualiza item da reserva
			//-----------------------------------------
			oMdGridDXQ:LoadValue("DXQ_QUANT" , Len( aItsDir ))
			oMdGridDXQ:LoadValue("DXQ_SLDISP", nSldDisp)
			oMdGridDXQ:LoadValue("DXQ_PSBRUT", SomaPeso( "B" ))
			oMdGridDXQ:LoadValue("DXQ_PSLIQU", SomaPeso( "L" ))

		EndIf

	EndIf	

	RestArea( aArea )
Return( )

/**-------------------------------------------------------------------------------------
{Protheus.doc} MovFardos
Responsavel pela transferencia dos registros entre os browsers

@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function MovFardos( cSeta, oBrwEsq, oBrwDir )
	Local oModel	:= FwModelActive() 
	Local oMdGridDXQ:= oModel:GetModel("DXQDETAIL")
	Local aArea		:= GetArea()
	Local aItsOrig 	:= {}
	Local aItsDest 	:= {}
	Local nX		:= 0 
	Local lRet		:= .T.
	Local nQtdMove  := 0
	Local nDisp		:= 0	

	If INCLUI .Or. ALTERA
		If cSeta == ">"
			aItsOrig 	:= aClone( aItsEsq )
			aItsDest 	:= aClone( aItsDir )
		EndIf
		If cSeta == "<"
			aItsOrig 	:= aClone( aItsDir )
			aItsDest 	:= aClone( aItsEsq )
		EndIf

		For nX := 1 to Len( aItsOrig )

			If nX > Len( aItsOrig )
				Exit
			EndIf

			If aItsOrig[ nX, 1 ] = "1"

				aAdd( aItsDest, aItsOrig[ nX ] )
				aItsDest[ Len( aItsDest ), 1 ] := "2"

				aDel( aItsOrig, nX )
				aSize( aItsOrig, Len( aItsOrig )-1 )
				nX--
			EndIf

		Next nX

		If !INCLUI

			DXQ->(dbSeek(xFilial("DXQ")+FwFldGet("DXP_CODIGO")+oMdGridDXQ:GetValue("DXQ_ITEM")))

			nQtdeAux := ABS(DXQ->DXQ_SLDISP - DXQ->DXQ_QUANT)		

			//-------------------------------------
			// Valida o saldo disponivel da reserva
			//-------------------------------------
			If cSeta == "<"
				If nQtdeAux > Len( aItsOrig )
					Help( , , STR0029, , STR0030, 1, 0 ) //"Atenção"###"A quantidade movimentada é superior a quantidade de fardos disponiveis"
					lRet := .F.
				Else
					nSldDisp := ( Len( aItsOrig ) - nQtdeAux ) 
				EndIf
			Else	                                      
				nSldDisp := ( Len( aItsDest ) - nQtdeAux )
			EndIf	
		Else
			If cSeta == "<"
				nSldDisp := Len( aItsOrig )
			Else                           
				nSldDisp := Len( aItsDest )
			EndIf	
		EndIf

		If lRet
			aItsOrig := ASort( aItsOrig, , , { | x, y | x[ 1 ] + x[ 2 ] < y[ 1 ] + y[ 2 ]})
			aItsDest := ASort( aItsDest, , , { | x, y | x[ 1 ] + x[ 2 ] < y[ 1 ] + y[ 2 ]})

			If cSeta == ">"
				aItsEsq := aClone( aItsOrig )
				aItsDir := aClone( aItsDest )
				lMarcAllE := .T.
				lMarcAllE := .T.
			EndIf

			If cSeta == "<"
				aItsEsq := aClone( aItsDest )
				aItsDir := aClone( aItsOrig )
				lMarcAllE := .T.
				lMarcAllE := .T.
			EndIf

			oBrwEsq:SetArray( aItsEsq )
			oBrwDir:SetArray( aItsDir )
			oBrwEsq:Refresh()
			oBrwDir:Refresh()
			RestArea(aArea)
		EndIf
	EndIf

	RestArea(aArea)
Return(lRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} MarcaUm
Marca/Desmarca Posicionado

@author: 	Aecio Ferreira Gomes
@since: 	10/12/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function MarcaUm( oBrwMrk, aItsMrk, nLinMrk, lDir)
	Local lMarca := .T.

	//Marca caso o fardo não tenha sido embarcado
	If lDir .And. !Empty(aItsMrk[ nLinMrk, 6 ])
		lMarca := .F.
	EndIf

	If lMarca

		DO CASE      

			CASE aItsMrk[ nLinMrk, 1 ] == "1"
			aItsMrk[ nLinMrk, 1 ] := "2"

			CASE aItsMrk[ nLinMrk, 1 ] == "2"
			aItsMrk[ nLinMrk, 1 ] := "1"

			OTHERWISE
			MsgInfo( STR0031, STR0032 ) //"Este fardo ja esta pertence a outra reservada"###"Selecão não permitida..."

		ENDCASE

	EndIf

	oBrwMrk:Refresh()
Return

/**-------------------------------------------------------------------------------------
{Protheus.doc} MarcaAll
Marca/Desmarca Todos

@author: 	Aecio Ferreira Gomes
@since: 	10/12/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function MarcaTudo( oBrwMrk, aItsMrk, nLinMrk, lMark, lDir )
	Local nX	:= 0

	Default lMark := .T.

	For nX := 1 to Len( aItsMrk )                 

		//Pula caso o Fardo ja tenha sido embarcado
		If lDir .And. !Empty(aItsMrk[ nX, 6 ])
			Loop
		EndIf	

		If aItsMrk[ nX, 1 ] $ "1|2"
			aItsMrk[ nX, 1 ] := If(lMark, "1", "2")
		EndIf
	Next nX

	oBrwMrk:Refresh()
	lMark := !lMark
Return( )

/**-------------------------------------------------------------------------------------
{Protheus.doc} SomaPeso
Rotina após cancelamento da gravação do modelo de dados

@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function SomaPeso( cTipo )
	Local nRet	:= 0
	Local nX	:= 0

	For nX := 1 to Len( aItsDir )

		If cTipo == "B"
			nRet += aItsDir[ nX, 4 ]
		EndIf
		If cTipo == "L"
			nRet += aItsDir[ nX, 5 ]
		EndIf

	Next nX

Return( nRet )

/**-------------------------------------------------------------------------------------
{Protheus.doc} GrvModelo
Rotina para gravação do modelo de dados

@author: 	Ricardo Tomasi
@since: 	11/09/2012
@Uso: 		AGRA720
-------------------------------------------------------------------------------------**/
Static Function GrvModelo( oModel )
	Local oMdGridDXQ:= oModel:GetModel("DXQDETAIL")
	Local aAreaAtu	:= GetArea()
	Local aRecnos	:= {}
	Local cCodRes	:= FwFldGet( "DXP_CODIGO" )
	Local cUpd		:= ""
	Local lRet		:= .T.
	Local nI		:= 0
	Local nX		:= 0

	BEGIN TRANSACTION
		If INCLUI .Or. ALTERA

			If Len(aFardos) > 0
				For nX := 1 To oMdGridDXQ:Length()
					oMdGridDXQ:GoLine(nX) 

					//Limpa relacionamento entre a reserva e o fardo
					dbSelectArea( "DXI" )
					DXI->(dbSetOrder(5))
					DXI->(dbSeek(xFilial("DXI")+cCodRes + oMdGridDXQ:GetValue("DXQ_ITEM")))
					While !Eof() .And. xFilial("DXI") = DXI->DXI_FILIAL ; 
					.And. cCodRes = DXI->DXI_CODRES ;
					.and. oMdGridDXQ:GetValue("DXQ_ITEM") == DXI->DXI_ITERES
						RecLock( "DXI", .F. )
						DXI->DXI_CODRES := ""
						DXI->DXI_ITERES := ""
						DXI->(MsUnLock())
						DXI->(dbGoTop())
						DXI->(dbSeek(xFilial("DXI")+cCodRes + oMdGridDXQ:GetValue("DXQ_ITEM")))

					End

					If oMdGridDXQ:IsDeleted()
						Loop
					EndIf

					dbSelectArea( "DXI" )
					dbSetOrder( 1 ) //Filial+ETIQUETA

					// Localiza os fardos vinculados ao item do contrato no array
					If (nPos := aScan(aFardos, { |x| x[2]+x[1] == oMdGridDXQ:GetValue("DXQ_BLOCO")+oMdGridDXQ:GetValue("DXQ_ITEM") } ) ) > 0
						aRecnos := aTail( aFardos[nPos] )
						For nI := 1 To Len(aRecnos)
							DXI->(dbGoto(aRecnos[nI]))
							RecLock( "DXI", .F. )
							DXI_CODRES := cCodRes
							DXI_ITERES := oMdGridDXQ:GetValue("DXQ_ITEM") // Item da reserva
							DXI->(MsUnLock())
						Next nI
					EndIf	
				Next nX
			EndIf
		Else                     
			//Limpa relacionamento entre a reserva e o fardo
			dbSelectArea( "DXI" )
			DXI->(dbSetOrder(5))
			DXI->(dbSeek(xFilial("DXI")+cCodRes))
			While( !DXI->(Eof()).And. xFilial("DXI") == DXI->DXI_FILIAL .And. cCodRes == DXI->DXI_CODRES)
				RecLock( "DXI", .F. )
				DXI->DXI_CODRES := ""
				DXI->DXI_ITERES := ""
				DXI->(MsUnLock())
				DXI->(dbSeek(xFilial("DXI")+cCodRes))
			End			
		EndIf

	END TRANSACTION()

	FWFormCommit( oModel )

	aFardos := {}
	aLivres := {}
	RestArea( aAreaAtu )
Return( lRet )

/**-------------------------------------------------------------------------------------
{Protheus.doc} AGR720WHEN()
Validação de edição dos campos

@param: Nil
@author: Aecio Ferreira Gomes
@since: 01/11/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Function AGR720WHEN()
	Local lRet 		:= .T.

	DO CASE 

		CASE ( "DXP_CLIENT" $ ReadVar() )
		lRet := Empty( M->DXP_SAFRA )

		CASE ( "DXP_LJCLI" $ ReadVar() )
		lRet := Empty( M->DXP_SAFRA )    

		CASE ( "DXP_SAFRA" $ ReadVar() )
		lRet := Empty( M->DXP_CODCTP )
				
	ENDCASE

Return(lRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} A720LEGEND()
Retorna a legenda do registro, Verde = Disponivel; Vemelho = Embarcado

@param: Nil
@author: Aecio Ferreira Gomes
@since: 01/11/2012
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function A720LEGEND(oBrwDir)
	Local oVerde	:= LoadBitmap( GetResources(), "br_verde_ocean" )
	Local oVermelho	:= LoadBitmap( GetResources(), "br_vermelho_ocean" )

Return( If(Empty(oBrwDir:AARRAY[oBrwDir:NAT][6]), oVerde, oVermelho) )

/**-------------------------------------------------------------------------------------
{Protheus.doc} Legenda()
Apresenta tela de legenda do registro
Verde 	= Fardo Pendente
Vermelho  = Fardo Embarcado

@param: Nil
@author: Aecio Ferreira Gomes
@since: 11/04/2013
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Static Function Legenda()
	Local aLeg	  := {}

	aAdd(aLeg,{"BR_VERDE"     ,STR0033 })    //"Fardo Pendente"
	aAdd(aLeg,{"BR_VERMELHO"  ,STR0034 })    //"Fardo Embarcado"

	BrwLegenda(STR0035,STR0036,aLeg) //"Legenda"###"Status"

Return

/**-------------------------------------------------------------------------------------
{Protheus.doc} AGRA720CPO()
Validação de campos

@param: Nil
@author: Aecio Ferreira Gomes
@since: 12/04/2013
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Function AGRA720CPO()
	Local aArea 		:= GetArea()
	Local lRet			:= .T.

	DO CASE

		CASE ( "DXP_CLIENT" $ Readvar() )
		// Valida se o registro informado existe na base de dados	
		lRet :=	Vazio() .Or. ExistCpo('SA1',FwFldGet("DXP_CLIENT")+IF( !Empty( FwFldGet("DXP_LJCLI") ), FwFldGet("DXP_LJCLI"), ''), 1)

		CASE ( "DXP_LJCLI" $ Readvar() )
		// Valida se o registro informado existe na base de dados	
		lRet :=	Vazio() .Or. ExistCpo('SA1',FwFldGet("DXP_CLIENT")+FwFldGet("DXP_LJCLI"), 1)

		CASE ( "DXP_SAFRA" $ Readvar() )
			// Valida se o registro informado existe na base de dados	
			lRet := Vazio() .Or. ExistCpo('NN1')
			cSafraCTR := FwFldGet('DXP_SAFRA')				
		CASE ( "DXP_CODCTP" $ Readvar() )
			// Valida se o registro informado existe na base de dados	
			lRet := Vazio() .Or. ExistCPO("ADB", FwFldGet("DXP_CODCTP")+IF( !Empty(FwFldGet("DXP_ITECTP") ), FwFldGet("DXP_ITECTP"), ''), 1)
	
			If !(lRet := Posicione("ADA", 1, xFilial("ADA")+ADB->ADB_NUMCTR, "ADA_SAFRA") == M->DXP_SAFRA)
				Help(,,STR0029,,STR0037, 1, 0 ) //"Atenção"###"A safra do contrato difere da safra informada na reserva"
			EndIf

		CASE ( "DXP_ITECTP" $ Readvar() )
		// Valida se o registro informado existe na base de dados	
		lRet := ExistCPO("ADB", FwFldGet("DXP_CODCTP")+FwFldGet("DXP_ITECTP") , 1)

		CASE ( "DXQ_BLOCO" $ Readvar() )
		// Valida se o registro informado existe na base de dados		                           
		lRet := Vazio() .Or. ExistCPO("DXD", M->DXP_SAFRA  + M->DXQ_BLOCO, 1)

	ENDCASE

	RestArea(aArea)
Return(lRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} AGRA720GQT()
Gatilha o saldo disponivel do bloco e vincula os fardos ao item da reserva

@param: Nil
@author: Aecio Ferreira Gomes
@since: 18/04/2013
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Function AGRA720GQT()
	Local oModel     := FwModelActive()
	Local oMdGridDXQ := oModel:GetModel("DXQDETAIL")
	Local aRet 		 := {}
	Local aRecnos	 := {}
	Local aArea		 := GetArea()
	Local cReserv	 := FwFldGet("DXP_CODIGO")
	Local cSafra	 := FwFldGet("DXP_SAFRA")
	Local cBloco	 := oMdGridDXQ:GetValue("DXQ_BLOCO")
	Local cTipo		 := oMdGridDXQ:GetValue("DXQ_TIPO")
	Local nRet		 := 0       
	Local nPsBrut	 := 0
	Local nPsLiqu	 := 0
	Local nX		 := 0

	nSldDisp := 0
	
	If Empty(cTipo)
		
		dbSelectArea("DXD")
		dbSetOrder(1)
		If dbSeek( xFilial("DXD") + cSafra + cBloco)
			cTipo := DXD->DXD_CLACOM			
		Endif
	Endif

	If !Empty(cBloco)

		//---------------------------------------------------
		// Busca os fardos disponivels pertencentes ao bloco
		//---------------------------------------------------
		If (nPos := aScan(aLivres, { |x| x[1] == cBloco } )) == 0
			aRet  := CarFardos(oModel, cReserv, cSafra, cBloco, cTipo , .F.)

			If Len(aRet) > 0
				aRecnos := aTail(aRet)
			Endif 

			// Adiciona no array de fardos livres o bloco.
			aAdd(aLivres, {cBloco,{}})
		Else 
			//----------------------------------
			// Retira os fardos do array livres 
			//----------------------------------
			If Len(aTail(aLivres[nPos])) > 0
				aRecnos := aClone( aTail( aLivres[nPos] ) )

				// Retira os fardos do array de livres para adicionar no array de vinculados
				aTail(aLivres[nPos]) := {}
			EndIf	
		EndIf

		//----------------------------------------------------------------------
		// Adiciona os fardos disponiveis no Array de fardos vinculados ao item
		//----------------------------------------------------------------------
		If Len(aRecnos) > 0
			If (nPos := aScan(aFardos, { |x| x[2]+x[1] == cBloco+oMdGridDXQ:GetValue("DXQ_ITEM") } ) ) == 0
				aAdd(aFardos, { oMdGridDXQ:GetValue("DXQ_ITEM"), cBloco, aClone(aRecnos) } )
			Else
				For nX := 1 To Len(aRecnos)
					aAdd(aTail(aFardos[nPos]), aRecnos[nX])
				Next nX	
			EndIf   

			//-------------------------------------
			// Verifica a posição do item no array
			//-------------------------------------
			nPos := aScan(aFardos, { |x| x[2]+x[1] == cBloco+oMdGridDXQ:GetValue("DXQ_ITEM") } )

			//--------------------------
			// Calcula os saldo do item
			//--------------------------
			If nPos > 0
				If !INCLUI
					DXQ->(dbSetOrder(1))
					If DXQ->(dbSeek(xFilial("DXQ")+FwFldGet("DXP_CODIGO")+oMdGridDXQ:GetValue("DXQ_ITEM") ) )
						// Se o bloco selecionado igual ao da base de dados
						If cBloco == DXQ->(DXQ_BLOCO)
							nSldDisp := ( Len(aTail( aFardos[nPos] ) ) - ABS(DXQ->DXQ_SLDISP - DXQ->DXQ_QUANT))
						Else 
							nSldDisp := Len(aTail( aFardos[nPos] ) )
							nRet := nSldDisp
						EndIf	
					Else
						nSldDisp := Len(aTail( aFardos[nPos] ) )
						nRet := nSldDisp
					EndIf
				Else	
					nSldDisp := Len(aTail( aFardos[nPos] ) )
					nRet  := nSldDisp
				EndIf

				//-----------------------------------------
				// Calcula o total de peso bruto e liquido
				//-----------------------------------------
				For nX := 1 To Len(aTail( aFardos[nPos] ) )
					DXI->(dbGoto(aTail( aFardos[nPos] )[nX]))
					nPsLiqu += DXI->DXI_PSLIQU
					nPsBrut += DXI->DXI_PSBRUT
				Next nX

			EndIf

		EndIf

	EndIf
	
	oMdGridDXQ:LoadValue("DXQ_TIPO"  , cTipo)
	oMdGridDXQ:SetValue("DXQ_SAFRA" , cSafra)
	oMdGridDXQ:SetValue("DXQ_SLDISP", nSldDisp)
	oMdGridDXQ:SetValue("DXQ_PSBRUT", nPsBrut)
	oMdGridDXQ:SetValue("DXQ_PSLIQU", nPsLiqu)

	RestArea(aArea)
Return (nRet)

/**-------------------------------------------------------------------------------------
{Protheus.doc} AGRA720FCP()
Filtro do contrato de parceria para a consulta padrão ADBDXP

@param: Nil
@author: Aecio Ferreira Gomes
@since: 30/04/2013
@Uso: AGRA720
-------------------------------------------------------------------------------------**/
Function AGRA720FCP()
	Local cAliasQry := ""
	Local aArea		:= GetArea()
	Local cfiltro	:= ""

	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(DbCloseArea())
	EndIf
	
	BeginSQL Alias cAliasQry
		Select * From %table:ADA% ADA
			Where ADA.ADA_FILIAL = %xFilial:ADA%
			  And ADA.D_E_L_E_T_ = ''
			  And ADA.ADA_CODCLI = %exp:M->DXP_CLIENT%
			  And ADA.ADA_LOJCLI = %exp:M->DXP_LJCLI%
			  And ADA.ADA_SAFRA  = %exp:M->DXP_SAFRA%
	EndSql
	
	dbSelectArea(cAliasQry)
	(cAliasQry)->( dbGoTop() )
	if (cAliasQry)->(!Eof())
		if  M->DXP_SAFRA = (cAliasQry)->ADA_SAFRA
			cfiltro := "@# ADB_CODCLI == '"+M->DXP_CLIENT+"'"+" .AND. ADB_LOJCLI =='"+M->DXP_LJCLI+"'"+" .AND. ADB_SAFRA =='"+M->DXP_SAFRA+"'@#"
		else
			cfiltro := '@#"1" <> "1"@#'
		endif
	else
		cfiltro := '@#"1" <> "1"@#'
	endif
	
	(cAliasQry)->(DbCloseArea())

	RestArea(aArea)
Return(cfiltro)


