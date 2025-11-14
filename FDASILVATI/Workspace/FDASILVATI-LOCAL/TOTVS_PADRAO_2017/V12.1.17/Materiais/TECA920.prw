#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TECA920.CH"

Static cCampoDt		:= ""
Static cCampoHr		:= ""
Static cEvento		:= ""

Static	cRegiao		:= ""
Static	cPosto			:= ""
Static	cCliente		:= ""
Static	nEvento		:= ""
Static	dDtDe 			:= CTOD('')
Static	dDtAte	 		:= CTOD('')
Static	cHoraDe 		:= '00:00'
Static	cHoraAte	 	:= '00:00'
Static	nTimer		 	:= ""
Static cMostrar		:= ""

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA920

Cria o primeiro Browser que será utilizado para mostrar as marcações de check-in dos Atendentes não realizadas

@sample 	TECA920() 

@param	 	Nenhum
@author   	arthur.colado
@version  	V119 
@since    	09/10/2013 
@return	
/*/
//------------------------------------------------------------------------------

Function TECA920()

Return TECA760()
/*	Local oFWLayer 	:= Nil
	Local oAusente
	Local aSize		:= FWGetDialogSize( oMainWnd )
	Local oDlg			:= MsDialog():New( aSize[1], aSize[2], aSize[3], aSize[4], "", , , , , , , , oMainWnd, .T. )
	Local cAliasTmp 	:= GetNextAlias()
	Local bSubst		:= {|| }
	Local lExibe 		:= .T.
	Private oBrowse		:= NIL
	Private oTimer		:= NIL
	
	lExibe 				:= AT920Perg()
	
	If lExibe
		//--------------------------------
		// Configura o FWLayer
		//--------------------------------
		oFWLayer := FWLayer():New()
		oFWLayer:Init( oDlg, .F.)
		
		//--------------------------------
		// Cria colunas
		//--------------------------------
		oFWLayer:AddLine( 'Linha 1', 100, .F. )
		oFWLayer:AddCollumn("Coluna 1", 100, .F., 'Linha 1')
		
		//------------------------------------------
		// Associa objetos com os pedacos da tela
		//------------------------------------------
		oAusente			:= oFWLayer:GetColPanel( "Coluna 1", 'Linha 1' )
	
	
		oBrowse := FWFormBrowse():New()
		oBrowse:DisableDetails()
		oBrowse:SetDescription(STR0036 + cEvento)//"Check-In Não Realizado: "
		oBrowse:SetDataQuery(.T.)
		oBrowse:SetQuery(AT920Query(cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte, cMostrar) )
		oBrowse:AddStatusColumns( { || AT920Status((cAliasTmp)->AA1_CODTEC, cEvento, dDtDe, dDtAte, (cAliasTmp)->ABB_CODIGO) }, { || AT920Legen() } )
		oBrowse:SetColumns( AT920Colum(cCampoDt, cCampoHr) )
		oBrowse:SetAlias(cAliasTmp)
		oBrowse:SetOwner( oAusente )
		oBrowse:AddButton( STR0006, { || AT920Legen()},,2,, .F., 2 )
		oBrowse:AddButton( STR0031,{ || AT920Falta(), AT920Atualiza(oBrowse, cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte)},,2,, .F., 2 )
		oBrowse:AddButton( STR0010, { || At920Timer(.F., oTimer, .F.), AT920Browse2((cAliasTmp)->AA1_CODTEC, (cAliasTmp)->AA1_NOMTEC, (cAliasTmp)->ABB_CODIGO, cRegiao, cCliente, cPosto, dDtDe, dDtAte, cEvento ), At920Timer(.T., oTimer, .F.)},,2,, .F., 2 )
		oBrowse:AddButton( STR0019, { || AT920Subst(oBrowse:Alias()), AT920Perg(.F.),AT920Atualiza(oBrowse)},,4,, .F., 2 )
		oBrowse:AddButton( STR0020, { || If(AT920Perg(), MsgRun ( STR0021, STR0022, {|| AT920Atualiza(oBrowse, cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte)} ),NIL) },,4,, .F., 2 )
		oBrowse:AddButton( STR0011, { || oDlg:End() },,,, .F., 2 )
		oBrowse:AddButton( STR0034, { || At920Timer(.T., oTimer, .T.)},,2,, .F., 2 )
		oBrowse:AddButton( STR0035, { || At920Timer(.F., oTimer, .T.)},,2,, .F., 2 )
		
		DEFINE TIMER oTimer INTERVAL (nTimer) ACTION (AT920Atualiza(oBrowse, cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte)) OF oDlg
	
		At920Timer(.T., oTimer, .F.)
			
		oBrowse:Activate()
		oDlg:Activate( ,,,.T.,,, )


		
	EndIf
	
	Return*/

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Browse2

Constroi o Segundo Browser que será utilizado para mostrar marcações de Check-In dos atendentes fora do horário

@sample  

@param	   Nenhum
@author   arthur.colado
@version  V119
@since    09/10/2013 
@return	
/*/
//------------------------------------------------------------------------------

Function AT920Browse2(cCodTec, cNomTec, cCodigo, cRegiao, cCliente, cPosto, dDtDe, dDtAte, cEvento)

	Local oFWLayer
	Local oMarcacao
	Local aSize		:= FWGetDialogSize( oMainWnd )
	Local oDialog 		:= MsDialog():New( aSize[1], aSize[2], aSize[3], aSize[4], "", , , , , , , , oMainWnd, .T. )
	Local cAliasTmp2 	:= GetNextAlias()
	Local bSubst		:= {|| }
	
	Private oBrowse2	:= Nil
			
	//--------------------------------
	// Configura o FWLayer
	//--------------------------------
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDialog, .F.)
		
	//--------------------------------
	// Cria colunas
	//--------------------------------
			
	oFWLayer:AddLine( 'Linha 2', 100, .F. )
	oFWLayer:AddCollumn("Coluna 1", 100, .F., 'Linha 2')
	
	//------------------------------------------
	// Associa objetos com os pedacos da tela
	//------------------------------------------
	
	oMarcacao := oFWLayer:GetColPanel( "Coluna 1", 'Linha 2' )
	
	oBrowse2 := FWFormBrowse():New()
	oBrowse2:DisableDetails()
	oBrowse2:SetDescription(STR0037 + cNomTec)//"Check-In Realizados: "
	oBrowse2:SetDataQuery(.T.)
	oBrowse2:SetQuery(AT920Qr2(cCodTec, cRegiao, cCliente, cPosto, dDtDe, dDtAte, cEvento))
	oBrowse2:AddStatusColumns( { || AT920Stat((cAliasTmp2)->TIM_STATUS) }, { || AT920Legen() } )
	oBrowse2:SetColumns( AT920Col2())
	oBrowse2:SetAlias(cAliasTmp2)
	oBrowse2:SetOwner( oMarcacao )
	oBrowse2:AddButton( STR0006, { || AT920Legen()},,2,, .F., 2 )
	oBrowse2:AddButton( STR0023,{ || AT920Manut(cCodigo)},,2,, .F., 2 )
	oBrowse2:AddButton( STR0007, { || AT920Loca(cAliasTmp2)},,2,, .F., 2 )
	oBrowse2:AddButton( STR0011, { || oDialog:End() },,,, .F., 2 )

	oBrowse2:Activate()
	oDialog:Activate( ,,,.T.,,, )
	
	Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Colum()

Define os campos que irão compor o browser, sendo que esses campos da tabela não
são configurados para exibição no browser

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	aColumns 
/*/
//------------------------------------------------------------------------------

Static Function AT920Colum(cCampoDt, cCampoHr)

	Local aColumns:= {}
	Local nI 		:= 1
	Local nJ 		:= 1
	Local aArea	:= GetArea()
	Local aAreaSX3:= SX3->(GetArea())
	Local aCampos := {}
	
	aAdd(aCampos, cCampoDt)
	aAdd(aCampos, cCampoHr)
	aAdd(aCampos, "AA1_CODTEC")
	aAdd(aCampos, "AA1_NOMTEC")
	aAdd(aCampos, "ABS_LOCAL")
	aAdd(aCampos, "ABS_DESCRI")
	aAdd(aCampos, "ABS_REGIAO")
	aAdd(aCampos, "AA1_FONE")
	
	DbSelectArea('SX3')
	SX3->( DbSetOrder(2) )
	
	For	nI:=1 To Len(aCampos)
	If ( SX3->( MsSeek( aCampos[nI] ) ) )
		
		AAdd( aColumns, FWBrwColumn():New() )
			
		If ( SX3->X3_TIPO == "D"  )
			aColumns[nJ]:SetData( &("{||STOD(" + aCampos[nI] + ")}") )
		Else
			aColumns[nJ]:SetData( &("{||" + aCampos[nI] + "}") )
		EndIf
		
		If aCampos[nI] == "ABB_DTINI" .OR. aCampos[nI] == "ABB_DTFIM"
			aColumns[nJ]:SetTitle( STR0038 )//"Data"
			aColumns[nJ]:SetData( &("{||STOD( DTREF )}") )
		ElseIF aCampos[nI] == "ABB_HRINI" .OR. aCampos[nI] == "ABB_HRFIM"
			aColumns[nJ]:SetTitle( STR0039 )//"Hora"
			aColumns[nJ]:SetData( &("{|| HRREF }") )
		Else
			aColumns[nJ]:SetTitle( X3Titulo() )
		EndIf
		aColumns[nJ]:SetSize( SX3->X3_TAMANHO )
		aColumns[nJ]:SetDecimal( SX3->X3_DECIMAL )
		aColumns[nJ]:SetPicture( SX3->X3_PICTURE )
		nJ++
	EndIf
Next nI
	
	
RestArea(aAreaSX3)
RestArea(aArea)
	
Return aColumns


//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Colum2()

Define os campos que irão compor o browser, sendo que esses campos do Banco de dados não
são configurados para exibição no browser

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	aColumns 
/*/
//------------------------------------------------------------------------------

Static Function AT920Col2()

	Local aColumns:= {}
	Local nI 		:= 1
	Local nJ 		:= 1
	Local aArea	:= GetArea()
	Local aAreaSX3:= SX3->(GetArea())
	Local aCampos := {}
	
	aAdd(aCampos, "TIM_DATA")
	aAdd(aCampos, "TIM_HORA")
	aAdd(aCampos, "TIM_EVENTO")
	aAdd(aCampos, "AA1_CODTEC")
	aAdd(aCampos, "AA1_NOMTEC")
	aAdd(aCampos, "ABS_LOCAL")
	aAdd(aCampos, "ABS_DESCRI")
	aAdd(aCampos, "TIM_MOTIVO")
	aAdd(aCampos, "ABS_REGIAO")
	
	DbSelectArea('SX3')
	SX3->( DbSetOrder(2) )
	
	For	nI:=1 To Len(aCampos)
	If ( SX3->( MsSeek( aCampos[nI] ) ) )
		
		AAdd( aColumns, FWBrwColumn():New() )
			
		If ( SX3->X3_TIPO == "D"  )
			aColumns[nJ]:SetData( &("{||SToD(" + aCampos[nI] + ")}") )
		Else
			aColumns[nJ]:SetData( &("{||" + aCampos[nI] + "}") )
		EndIf
		
		If aCampos[nI] == "ABB_DTINI" .OR. aCampos[nI] == "ABB_DTFIM"
			aColumns[nJ]:SetTitle( "Data" )
		ElseIF aCampos[nI] == "ABB_HRINI" .OR. aCampos[nI] == "ABB_HRFIM"
			aColumns[nJ]:SetTitle( "Hora" )
		Else
			aColumns[nJ]:SetTitle( X3Titulo() )
		EndIf
		aColumns[nJ]:SetSize( SX3->X3_TAMANHO )
		aColumns[nJ]:SetDecimal( SX3->X3_DECIMAL )
		aColumns[nJ]:SetPicture( SX3->X3_PICTURE )
		nJ++
	EndIf
Next nI
	
RestArea(aAreaSX3)
RestArea(aArea)
	
Return aColumns

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Legen

Bloco de código que define a cor da legenda

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	Nil
/*/
//------------------------------------------------------------------------------

Static Function AT920Legen()
	Local oLegenda  :=  FWLegend():New()

	oLegenda:Add( '', 'BR_VERDE'   , STR0003 )		//"Check-In realizado"
	oLegenda:Add( '', 'BR_AMARELO' , STR0004 )		//"Atraso"
	oLegenda:Add( '', 'BR_VERMELHO', STR0005 )		//"Ausente"
	oLegenda:Add( '', 'BR_CINZA', STR0024 )		//"Marcação Inconsistente"
	
	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()

	Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Status

Define a cor da legenda que deve ser visualizada baseada na regra

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	cStatus
/*/
//------------------------------------------------------------------------------

Static Function AT920Status(cCodTec, cEvento, dDtDe, dDtAte, cCodAbb)
		
	Local cStatus 		:= ""
	Local cAliasSQL 	:= GetNextAlias()
	Default cCodtec	:= ""
	Default cEvento	:= ""
	Default dDtDe		:= ""
	Default dDtAte		:= ""
	
	BeginSql alias cAliasSQL
		SELECT		TIM.TIM_STATUS
		FROM %table:TIM% TIM
		WHERE
		TIM.TIM_CODTEC	=	%exp:cCodTec%
		AND		TIM.TIM_DATA		>=	%exp:dDtDe%
		AND		TIM.TIM_DATA		<=	%exp:dDtAte%
		AND		TIM.TIM_EVENTO	=	%exp:cEvento%
		AND		
		(
			(TIM.TIM_Status	=	'2' 	OR	  	TIM.TIM_Status	=	'3')
			OR
			(TIM.TIM_STATUS	=	'1'		AND		TIM.TIM_CODABB	=	%exp:cCodAbb%)
		)			
		AND		TIM.%notDel%
	EndSql
	
	If (cAliasSQL)->( !Eof() )
		If (cAliasSQL)->TIM_STATUS == '1'
			cStatus := "BR_VERDE"
		Else
			cStatus := "BR_AMARELO"
		EndIf
	Else
		cStatus := "BR_VERMELHO"
	EndIf
		
	(cAliasSQL)->(DbCloseArea())
			
	Return cStatus

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Stat

Define a cor da legenda que deve ser visualizada baseada na regra

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	cStatus2
/*/
//------------------------------------------------------------------------------

Static Function AT920Stat(cAlias2)

	Local cValor2		:= cAlias2//->TIM_STATUS
	Local cStatus2 	:= ""
		
	If cValor2 == "1"
		cStatus2 := "BR_VERDE"
					
	ElseIf cValor2 == "2"
		cStatus2 := "BR_AMARELO"
			 		
	ElseIf cValor2 == "3"
		cStatus2 := "BR_CINZA"
				
	EndIf

	Return cStatus2

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Query

Define a pesquisa de tabelas que se relacionam para exibição no Browser

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	cQuery
/*/
//------------------------------------------------------------------------------

Static Function AT920Query(cLRegiao, cLCliente, cLPosto, cLCampoDt, cLCampoHr, cLEvento, dLDtDe, dLDtAte, cLHoraDe, cLHoraAte, cLMostrar)
	
	Local cQuery := ""
	Default cLRegiao		:= cRegiao
	Default cLCliente		:= cCliente
	Default cLPosto		:= cPosto
	Default cLCampoDt		:= cCampoDt
	Default cLCampoHr		:= cCampoHr
	Default cLEvento		:= cEvento
	Default dLDtDe 		:= dDtDe
	Default dLDtAte	 	:= dDtAte
	Default cLHoraDe 		:= cHoraDe
	Default cLHoraAte	 	:= cHoraAte
	Default cLMostrar		:= cMostrar
	
	cQuery += " SELECT "
	cQuery += " AA1.AA1_CODTEC,"
	cQuery += " AA1.AA1_NOMTEC,"
	cQuery += " AA1.AA1_FONE,"
	cQuery += " ABB.ABB_FILIAL,"
	cQuery += " ABB.ABB_DTINI,"
	cQuery += " ABB.ABB_DTFIM,"
	cQuery += " ABB.ABB_HRINI,"
	cQuery += " ABB.ABB_HRFIM,"
	cQuery += " ABB."+cLCampoHr+" HRREF,"
	cQuery += " ABB."+cLCampoDt+" DTREF,"
	cQuery += " ABB.ABB_CODIGO,"
	cQuery += " ABS.ABS_LOCAL,"
	cQuery += " ABS.ABS_DESCRI,"
	cQuery += " ABS.ABS_REGIAO"
	cQuery += " FROM "+RetSqlName("ABB")+" ABB"
	cQuery += " LEFT JOIN "+RetSqlName("AA1")+" AA1"
	cQuery += " ON ABB.ABB_CODTEC = AA1.AA1_CODTEC"
	cQuery += " LEFT JOIN "+RetSqlName("ABS")+" ABS"
	cQuery += " ON ABB.ABB_LOCAL = ABS.ABS_LOCAL"	
	
	If cLMostrar == 2
	
		cQuery += " WHERE NOT EXISTS"
		cQuery += " (SELECT * FROM "+RetSqlName("TIM")+""
		cQuery += " TIM WHERE TIM.TIM_CODABB = ABB.ABB_CODIGO
		cQuery += " AND TIM.TIM_EVENTO = '"+cLEvento+"' )"
		cQuery += " AND ABB."+cLCampoDt+" >= "+dLDtDe+""
		
	Else	
	
		cQuery += " WHERE ABB."+cLCampoDt+" >= "+dLDtDe+""
	
	EndIf
	
	cQuery += " AND ABB."+cLCampoDt+" <= "+dLDtAte+""
	cQuery += " AND ABB."+cLCampoHr+" >= '"+cLHoraDe+"'"
	cQuery += " AND ABB."+cLCampoHr+" <= '"+cLHoraAte+"'"
	cQuery += " AND ABB.ABB_ATIVO = '1'"
	cQuery += " AND ABS.ABS_CHECK = '1'"
	cQuery += " "+cLRegiao
	cQuery += " "+cLCliente
	cQuery += " "+cLPosto
	cQuery += " AND ABB.D_E_L_E_T_ = ''"
	cQuery += " AND ABS.D_E_L_E_T_ = ''"
	cQuery += " AND AA1.D_E_L_E_T_ = ''"
	cQuery += " ORDER BY ABB."+cLCampoDt+", ABB."+cLCampoHr+""


	Return cQuery

//------------------------------------------------------------------------------
/*/{Protheus.doc}AT920Qr2


Define a pesquisa de tabelas que se relacionam para exibição no 2º Browser

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	cQuery2
/*/
//------------------------------------------------------------------------------

Static Function AT920Qr2(cLCodTec, cLRegiao, cLCliente, cLPosto, dLDtDe, dLDtAte, cLEvento)
	
	Local cQuery2  := ""
	Default cLCodTec		:= cCodTec
	Default cLRegiao		:= cRegiao
	Default cLCliente		:= cCliente
	Default cLPosto		:= cPosto
	Default dLDtDe 		:= dDtDe
	Default dLDtAte	 	:= dDtAte
	Default cLEvento	 	:= cEvento
	
	If Empty(cLCodtec)
		Help( ,,"AT920Qr2",, STR0029, 1, 0 )//"Não Existem Dados Relacionados para Efetuar a Pesquisa de Forma Específica"  
		
		cQuery2 += " SELECT"
		cQuery2 += " AA1.AA1_CODTEC,"
		cQuery2 += " AA1.AA1_NOMTEC,"
		cQuery2 += " TIM.TIM_DATA,"
		cQuery2 += " TIM.TIM_HORA,"
		cQuery2 += " TIM.TIM_EVENTO,"
		cQuery2 += " ABS.ABS_LOCAL,"
		cQuery2 += " ABS.ABS_DESCRI,"
		cQuery2 += " ABS.ABS_REGIAO,"
		cQuery2 += " ABS.ABS_END,"
		cQuery2 += " ABS.ABS_MUNIC,"
		cQuery2 += " ABS.ABS_ESTADO,"
		cQuery2 += " TIM.TIM_STATUS,"
		cQuery2 += " TIM.TIM_GPS,"
		cQuery2 += " TIM.TIM_MOTIVO"
		cQuery2 += " FROM "+RetSqlName("TIM")+" TIM"
		cQuery2 += " LEFT JOIN "+RetSqlName("AA1")+" AA1"
		cQuery2 += " ON TIM.TIM_CODTEC = AA1.AA1_CODTEC"
		cQuery2 += " LEFT JOIN "+RetSqlName("ABS")+" ABS"
		cQuery2 += " ON TIM.TIM_LOCAL = ABS.ABS_LOCAL"
		cQuery2 += " WHERE TIM.TIM_DATA >= "+dLDtDe+""
		cQuery2 += " AND TIM.TIM_DATA <= "+dLDtAte+""
		cQuery2 += " "+cLRegiao
		cQuery2 += " "+cLCliente
		cQuery2 += " "+cLPosto
		cQuery2 += " AND TIM.D_E_L_E_T_ = ''"
		cQuery2 += " AND ABS.D_E_L_E_T_ = ''"
		cQuery2 += " AND AA1.D_E_L_E_T_ = ''"
		cQuery2 += " ORDER BY TIM.TIM_DATA, TIM.TIM_HORA"
			
	Else
		cQuery2 += " SELECT"
		cQuery2 += " AA1.AA1_CODTEC,"
		cQuery2 += " AA1.AA1_NOMTEC,"
		cQuery2 += " TIM.TIM_DATA,"
		cQuery2 += " TIM.TIM_HORA,"
		cQuery2 += " TIM.TIM_EVENTO,"
		cQuery2 += " ABS.ABS_LOCAL,"
		cQuery2 += " ABS.ABS_DESCRI,"
		cQuery2 += " ABS.ABS_REGIAO,"
		cQuery2 += " ABS.ABS_END,"
		cQuery2 += " ABS.ABS_MUNIC,"
		cQuery2 += " ABS.ABS_ESTADO,"
		cQuery2 += " TIM.TIM_STATUS,"
		cQuery2 += " TIM.TIM_GPS,"
		cQuery2 += " TIM.TIM_MOTIVO"
		cQuery2 += " FROM "+RetSqlName("TIM")+" TIM"
		cQuery2 += " LEFT JOIN "+RetSqlName("AA1")+" AA1"
		cQuery2 += " ON TIM.TIM_CODTEC = AA1.AA1_CODTEC"
		cQuery2 += " LEFT JOIN "+RetSqlName("ABS")+" ABS"
		cQuery2 += " ON TIM.TIM_LOCAL = ABS.ABS_LOCAL"
		cQuery2 += " WHERE TIM.TIM_CODTEC = '"+cLCodTec+"'"
		cQuery2 += " AND TIM.TIM_EVENTO = '"+cLEvento+"'"
		cQuery2 += " AND TIM.TIM_DATA >= "+dLDtDe+""
		cQuery2 += " AND TIM.TIM_DATA <= "+dLDtAte+""
		cQuery2 += " "+cLRegiao
		cQuery2 += " "+cLCliente
		cQuery2 += " "+cLPosto
		cQuery2 += " AND TIM.D_E_L_E_T_ = ''"
		cQuery2 += " AND ABS.D_E_L_E_T_ = ''"
		cQuery2 += " AND AA1.D_E_L_E_T_ = ''"
		cQuery2 += " ORDER BY TIM.TIM_DATA, TIM.TIM_HORA"
	
	EndIf

	Return cQuery2

//-----------------------------------------------------------------------------
/*/{Protheus.doc} AT920Subst

Apresenta tela para escolha de substituto e gera registro na manunteção da alocação do TECA550. 

@param   	cAlias
	
@owner   	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	lRet
/*/
//-----------------------------------------------------------------------------
Function AT920Subst(cAlias)

	Local aCarga := {}
	Local aArea:=GetArea()
	Local aAreaABB := ABB->(GetArea())
	Local aAreaABR := ABR->(GetArea())
	Local cCodAtdSub := ""
	Local aErro := {}
	Local cAliasBkp := ""
	Local cAliasABB:=""
	Local aQry540 := {}
	Local cQryABB := ""
	Local lRet := .T.
	
	Local cMotivo :=  SuperGetMV("MV_ATMTCAN", , "")

	cMotivo := AllTrim(cMotivo)

	ABB->(DbSetOrder(1))//ABB_FILIAL+ABB_CODTEC+DTOS(ABB_DTINI)+ABB_HRINI+DTOS(ABB_DTFIM)+ABB_HRFIM	
	If ABB->(MsSeek( (cAlias)->ABB_FILIAL+(cAlias)->AA1_CODTEC+(cAlias)->ABB_DTINI+(cAlias)->ABB_HRINI+(cAlias)->ABB_DTFIM+(cAlias)->ABB_HRFIM))
		
		//Recupera contrato e Origem
		ABQ->(DbSetOrder(1))//ABQ_CONTRT+ABQ_ITEM+ABQ_ORIGEM
		If ABQ->(DbSeek(xFilial("ABQ")+ABB->ABB_IDCFAL))
	
			AAdd( aCarga, { ABB->ABB_CODTEC 										 	,;
						SubStr( ABB->ABB_IDCFAL, 1, TAMSX3( 'AAH_CONTRT' )[1] )	,;
			            ABB->ABB_CODIGO  					   							,;
			            DTOS(ABB->ABB_DTINI)												,;
			            ABB->ABB_HRINI	   											,;
			            DTOS(ABB->ABB_DTFIM)	   											,;
			            ABB->ABB_HRFIM		} )		
		

			If ( lRet := TECA560( aCarga, @cCodAtdSub, ABQ->ABQ_ORIGEM ) )//Apresenta tela para atendente substituto		
		
				cAliasABB := GetNextAlias()
				cAliasBkp := At550GtAls()		
			
				aQry540 := AT540ABBQry( ABB->ABB_CODTEC, ABB->ABB_CHAVE, ABB->ABB_DTINI, ABB->ABB_DTFIM, Nil , Nil, ABB->ABB_CODIGO, .T., ABB->ABB_ENTIDA )//Recupera cQuery para o model da TECA550
				
				If Len(aQry540) > 0 
					
					cQryABB := aQry540[1]
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryABB),cAliasABB)
													
					AT550StAls(cAliasABB)
					
					oModel		:= FWLoadModel( "TECA550" )	
					
					oModel:SetOperation(MODEL_OPERATION_INSERT)
					oModel:Activate()
					
					If !Empty(cCodAtdSub)		
					
						oModel:SetValue( 'ABRMASTER', 'ABR_MOTIVO', cMotivo)
						oModel:SetValue( 'ABRMASTER', 'ABR_CODSUB', cCodAtdSub)
						
						lRet := oModel:VldData()
						If ( lRet )											
							lRet := oModel:CommitData()
						Else
						
							aErro   := oModel:GetErrorMessage()						
							Help( ,, 'Help',, aErro[MODEL_MSGERR_MESSAGE], 1, 0 )		
										
						EndIf
						
					EndIf
					
					At550StAls(cAliasBkp)
				
				EndIf	
			
			EndIf
			
		EndIf
		
	EndIf
	
	RestArea(aAreaABB)
	RestArea(aAreaABR)
	RestArea(aArea)
	Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Loca

Verifica se a coluna GPS da tabela TIM está com valor, caso contem ele irá consultar através das Ações
Relacionadas e exibirá a Localização

@owner		arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//------------------------------------------------------------------------------

Static Function AT920Loca(cAlias)

	Local oDlog
	Local aSize		:= MsAdvSize()
	Local cUrl1		:= "https://maps.google.com"
	Local cUrl2		:= "https://maps.google.com"
	Local oFWLayer	:= Nil
	Local oPanel1		:= Nil
	Local oPanel2		:= Nil
	Local oTIBrowser	:= Nil
	Local nMyWidth	:= Nil
	Local nMyHeight	:= Nil
	Local oPanel3		:= Nil
	
	
	oMainWnd:CoorsUpdate()
	nMyWidth  := oMainWnd:nClientWidth - 10
	nMyHeight := oMainWnd:nClientHeight - 30
	
	DEFINE DIALOG oDlog TITLE STR0040 From aSize[7],00 To nMyHeight,nMyWidth PIXEL STYLE WS_DLGFRAME //"Posto X Marcação do Check-In"
	
	If !Empty((cAlias)->ABS_END) .OR. !Empty((cAlias)->ABS_MUNIC) .OR. !Empty((cAlias)->ABS_ESTADO)
		cUrl1 := cUrl1+"/maps?q="+(cAlias)->ABS_END+" - "+(cAlias)->ABS_MUNIC+" - "+(cAlias)->ABS_ESTADO
		cUrl1 := AllTrim(cUrl1)
	Else
		Help( " ", 1, "AT920Loca", , STR0008, 1, 0 )//"Campo com Localização Vazio" 
		cUrl1 := cUrl1+"/maps?q=Brasil"
	EndIf
	
	If !Empty((cAlias)->TIM_GPS)
		cUrl2 := cUrl2+"/maps?q="+(cAlias)->TIM_GPS
	Else
		Help( " ", 1, "AT920Loca", , STR0008, 1, 0 )//"Campo com Localização Vazio" 
		cUrl2 := cUrl2+"/maps?q=Brasil"
	EndIf
	
	//--------------------------------
	// Configura o FWLayer
	//--------------------------------
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlog, .F.)
		
	//--------------------------------
	// Cria colunas
	//--------------------------------
			
	oFWLayer:AddLine( 'Linha 1', 90, .F. )
	oFWLayer:AddCollumn("Coluna 1", 50, .F., 'Linha 1')
	oFWLayer:AddCollumn("Coluna 2", 50, .F., 'Linha 1')
	oFWLayer:AddLine( 'Linha 2', 10, .F. )
	oFWLayer:AddCollumn("Coluna 1", 100, .F., 'Linha 2')
	
	//------------------------------------------
	// Associa objetos com os pedacos da tela
	//------------------------------------------
	
	oPanel1 := oFWLayer:GetColPanel( "Coluna 1", 'Linha 1' )
	oPanel2 := oFWLayer:GetColPanel( "Coluna 2", 'Linha 1' )
	oPanel3 := oFWLayer:GetColPanel( "Coluna 1", 'Linha 2' )
	     
	oTIBrowser := TIBrowser():New(07,07,nMyHeight-220, nMyWidth-820,cUrl1, oPanel1)
	oTIBrowser:align := CONTROL_ALIGN_ALLCLIENT
	oTIBrowser:GoHome()
	TButton():New( 10, 10, "Sair", oPanel3,;
		{ || oDlog:End() },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
		
		
	oTIBrowser2 := TIBrowser():New(07,07,nMyHeight-220, nMyWidth-820,cUrl2, oPanel2)
	oTIBrowser2:align := CONTROL_ALIGN_ALLCLIENT
	oTIBrowser2:GoHome()
	                     
	ACTIVATE DIALOG oDlog CENTERED
 
	Return
//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Atualiza

Atualiza o primeiro Browser e objetos

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//------------------------------------------------------------------------------

Static Function AT920Atualiza(oBrowse, cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte)

	Local cAlias := oBrowse:Alias()
    
	If Select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf
  
	oBrowse:SetDataQuery(.T.)
	oBrowse:SetQuery(AT920Query(cRegiao, cCliente, cPosto, cCampoDt, cCampoHr, cEvento, dDtDe, dDtAte, cHoraDe, cHoraAte, cMostrar) )
	oBrowse:SetAlias(cAlias)
	oBrowse:Data():DeActivate()
		
	oBrowse:Data():Activate()
		//oBrowse:GoBottom()
	oBrowse:GoTo(1, .T.)
	oBrowse:Refresh(.T.)
               
	Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920RefBrow

Atualiza o segundo Browser e objetos

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//------------------------------------------------------------------------------

Static Function AT920RefBrow(cCodTec, cRegiao, cCliente, cPosto, dDtDe, dDtAte)

	Local cAlias := oBrowse2:Alias()
    
	If Select(cAlias) > 0
    
		(cAlias)->(dbCloseArea())
        
	EndIf
    
	oBrowse2:SetDataQuery(.T.)
	oBrowse2:SetQuery(AT920Qr2(cCodTec, cRegiao, cCliente, cPosto, dDtDe, dDtAte) )
	oBrowse2:SetAlias(cAlias)
	oBrowse2:Data():DeActivate()
		
	oBrowse2:Data():Activate()
	oBrowse2:GoBottom()
	oBrowse2:GoTo(1, .T.)
	oBrowse2:Refresh(.T.)
	
	Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT920Perg

Atualiza o Pergunte

@owner  	arthur.colado
@author  	arthur.colado
@version 	V119
@since   	09/10/2013 
@return 	lRet
/*/
//------------------------------------------------------------------------------                         
            

Static Function AT920Perg( lMostra )

	Local lRet				:= .T.
	Local cPerg 			:= "TEC920"
	
	DEFAULT lMostra := .T.
	
	If ( lRet := Pergunte(cPerg, lMostra) )
		
		cRegiao		:= MV_PAR01
		cPosto			:= MV_PAR02
		cCliente		:= MV_PAR03
		nEvento		:= MV_PAR04
		dDtDe 			:= MV_PAR05
		dDtAte	 		:= MV_PAR06
		cHoraDe 		:= MV_PAR07
		cHoraAte	 	:= MV_PAR08
		nTimer			:= MV_PAR09
		cMostrar		:= MV_PAR10
		
	
		If !Empty(cRegiao)
			cRegiao := "AND ABS.ABS_REGIAO = '"+cRegiao+"'"
		EndIf
		
		If !Empty(cPosto)
			cPosto := "AND ABS.ABS_LOCAL = '"+cPosto+"'"
		EndIf
		
		If !Empty(cCliente)
			cCliente := "AND ABS.ABS_CODIGO = '"+cCliente+"'"
		EndIf
			
	  
		If nEvento == 1
			cCampoDt := "ABB_DTINI"
			cCampoHr := "ABB_HRINI"
			cEvento  := "Entrada"
			
		ElseIf nEvento == 2
			cCampoDt := "ABB_DTFIM"
			cCampoHr := "ABB_HRFIM"
			cEvento  := "Saida"
		EndIf
	
		dDtDe 	:= DTOS(dDtDe)
		If dDtDe == ""
			dDtDe := DTOS(dDataBase)
		EndIf
	
		dDtAte := DTOS(dDtAte)
		If dDtAte == ""
			dDtAte := DTOS(dDataBase)
		EndIf
	
		If dDtDe > dDtAte
			Help( " ", 1, "TECA920", , STR0012, 1, 0 ) // "Você Selecionou um Período Contendo Datas Incorretas"
			lRet := .F.
		EndIf
	
		If Val(StrTran(cHoraDe,":",".")) > Val(StrTran(cHoraAte,":","."))
			Help( " ", 1, "TECA920", , STR0013, 1, 0 ) // "Você Selecionou um Período Contendo Horários Incorretos"
			lRet := .F.
			
		EndIf
		
		If nTimer == 0
			nTimer := 30		
		EndIf
		
		nTimer := nTimer * 1000
		
	EndIf

	Return lRet

//-----------------------------------------------------------------------------
/*/{Protheus.doc} AT920Manut

Manutenção de marcação de Check-In

@param   	AT920Manut	
@owner   	arthur.colado
@author 	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//-----------------------------------------------------------------------------

Static Function AT920Manut(cCodigo)

	Local dDtataDe := CTOD("")
	Local cAliasManut	:= oBrowse2:Alias()
	Local aArea		:= GetArea()
	Local aSize		:= FWGetDialogSize( oMainWnd )
	Local oDialog		:= Nil

	DbSelectArea('TIM')
	TIM->(DbSetOrder(1))//TIM_FILIAL+TIM_CODTEC+TIM_DATA+TIM_HORA

	
	If TIM->(MsSeek(xFilial("TIM") + (cAliasManut)->AA1_CODTEC + (cAliasManut)->TIM_DATA + (cAliasManut)->TIM_HORA))
		
		If TIM-> TIM_STATUS != '1'
		
			If !Empty(cCodigo)
				
				If AT950ExecView(cCodigo)
				
					AT920RefBrow((cAliasManut)->AA1_CODTEC, cRegiao, cCliente, cPosto, dDtDe, dDtAte)
					
				EndIf
			Else
				Help( " ", 1, STR0023, , STR0030, 1, 0 )//"Não é Possível Ajusta Check-In Sem Referencia Inicial" 
				
			EndIf
		
		Else
			Help( " ", 1, STR0028, , STR0033, 1, 0 )//"O Check-In Selecionado Já Possui Presença Registrada"  
		EndIf
		
		
	EndIf
			
	RestArea(aArea)
	Return


//-----------------------------------------------------------------------------
/*/{Protheus.doc} AT920Falta

Atribuição de falta

@param   	AT920Falta	
@owner   	arthur.colado
@author 	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//-----------------------------------------------------------------------------

Static Function AT920Falta()

	Local cAliasManut	:= oBrowse:Alias()
	Local aArea		:= GetArea()
	Local lConfirm    := .F.
	Local cQryABB     := ''
	Local aQry540     := {}
	Local cAliasABB  := ''

	DbSelectArea('ABB')

	ABB->(DbSetOrder(1))//ABB_FILIAL+ABB_CODTEC+DTOS(ABB_DTINI)+ABB_HRINI+DTOS(ABB_DTFIM)+ABB_HRFIM
	
	If ABB->(DbSeek( (cAliasManut)->(ABB_FILIAL+AA1_CODTEC+ABB_DTINI+ABB_HRINI+ABB_DTFIM+ABB_HRFIM ) ) )
		
		aQry540 := AT540ABBQry( ABB->ABB_CODTEC, ABB->ABB_CHAVE, ABB->ABB_DTINI, ABB->ABB_DTFIM, Nil , Nil, ABB->ABB_CODIGO, .T., ABB->ABB_ENTIDA  )
				
		If Len(aQry540) > 0
			
			cQryABB := aQry540[1]
			cAliasABB := GetNextAlias()
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryABB),cAliasABB)
											
			lConfirm := ( AT550ExecView( cAliasABB, MODEL_OPERATION_INSERT, /*aAgendas*/ ) == 0 )
			
		EndIf
	EndIf

	RestArea(aArea)
	Return


//-----------------------------------------------------------------------------
/*/{Protheus.doc} At950Timer

Ativa ou Desativa o Timer

@param   	AT920Timer	
@owner   	arthur.colado
@author 	arthur.colado
@version 	V119
@since   	09/10/2013 
/*/
//-----------------------------------------------------------------------------


Static Function At920Timer(lAtivar, oTimer, lMensagem)

	If lAtivar == .T.
		oTimer:Activate()
		
		If lMensagem == .T.
			Help( " ", 1, STR0028, , STR0034, 1, 0 )//"Timer Ativado"
		EndIf
		
	Else

		oTimer:DeActivate()
		
		If lMensagem == .T.
			Help( " ", 1, STR0028, , STR0035, 1, 0 )//"Timer Desativado"
		EndIf
		
	EndIf
	
Return 
