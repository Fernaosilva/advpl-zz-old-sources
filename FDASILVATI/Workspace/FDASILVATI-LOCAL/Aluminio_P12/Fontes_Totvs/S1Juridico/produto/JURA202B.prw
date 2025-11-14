#INCLUDE "JURA202B.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202B
Associacao de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202B( )
Private oBrw202B

oBrw202B := FWMarkBrowse():New()
oBrw202B:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw202B:SetAlias( 'NUE' )
oBrw202B:SetMenuDef( 'JURA202B' )
//If !Empty( cFiltro )
//oBrw202B:SetFilterDefault( "NUE_FILIAL == '" + xFilial( 'NUE' ) + "' .AND. NUE_CPREFT = '" + Space( TamSX3( 'NUE_CPREFT' )[1]) + "'" )
//EndIf
oBrw202B:SetFilterDefault( J202Filtro("NUE") )
oBrw202B:SetFieldMark( 'NUE_OK' )
JurSetLeg( oBrw202B, 'NUE' )
JurSetBSize( oBrw202B )
oBrw202B:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - SimplesmeNUE Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, 'JA202BASS( oBrw202B )', 0, 6, 0, NIL } ) //"Associar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA202B' )
Local oStruct := FWFormStruct( 2, 'NUE' )

JurSetAgrp( 'NUE',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA202B_VIEW', oStruct, 'NUEMASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA202B_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
oMarkUp:SetFieldMark( 'NUE_OK' )
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NUEMASTER - Dados do Time Sheet da Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NUE' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA202B', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NUEMASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
oModel:GetModel( 'NUEMASTER' ):SetDescription( STR0005 ) //"Dados de Time Sheet da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202BASS
Inclui os Time-Sheets marcados na pré-fatura selecionada

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202BASS( oBrw202B )
	Local cMarca := oBrw202B:Mark()
	Local cCmd   := ''
	Local cQryRes := GetNextAlias()
	Local lRet   := .T.
	Local nErro  := 0    
	Local cPreft := NX0->NX0_COD
	Local aArea     := GetArea()
	Local aAreaNX1  := NX1->(GetArea())
	Local aAreaNX8  := NX8->(GetArea())  
                                           
	IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2'))
		JurMsgErro( STR0009 ) //"Não é permitido associar time sheets nessa situação da Pré-Fatura"
		Return Nil
	EndIf

	//Vincula o lançamento à pré-fatura
	//Vincula os lançamentos à pré-fatura
	cCmd := " SELECT NUE_COD, R_E_C_N_O_ NUERECNO "
	cCmd += "   FROM "+ RetSqlName( 'NUE' ) + " NUE "
	cCmd += "  WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") + "' "
	cCmd += "    AND NUE.NUE_OK     = '" + cMarca + "' "
	cCmd += "    AND NUE.D_E_L_E_T_ = ' '"

	cCmd := ChangeQuery(cCmd, .F.)	

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())

		BEGIN TRANSACTION

			While !(cQryRes)->(EOF())
				NUE->( dbgoto( (cQryRes)->NUERECNO  ) )
				RecLock("NUE")
				NUE->NUE_CPREFT := cPreft
				If ExistBlock('JA202ITS')
					ExecBlock('JA202ITS',.F.,.F.,{cPreft} )
				EndIf
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
			//Ajusta as flags dos casos
			cCmd := "  SELECT NX1.NX1_CPREFT, NX1.NX1_CCONTR, NX1_CJCONT, NX1.NX1_CCLIEN,  "
			cCmd := "         NX1.NX1_CLOJA, NX1.NX1_CCASO, NX1.R_E_C_N_O_ NX1RECNO     "
			cCmd += "    FROM "+ RetSqlName( 'NX1' ) + " NX1                            "
			cCmd += "   WHERE NX1.D_E_L_E_T_ = ' '                                      "
			cCmd += "     AND NX1.NX1_FILIAL = '" + xFilial("NX1") + "'                 "
			cCmd += "     AND NX1.NX1_CPREFT = '" + cPreft + "'                         "
			cCmd += "     AND NX1.NX1_TS = '2'                                          "		
			cCmd += "     AND EXISTS ( SELECT NUE_COD FROM "+ RetSqlName( 'NUE' ) + " NUE "
			cCmd += "                   WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") + "' " 
			cCmd += "                     AND NUE.D_E_L_E_T_ = '  '                     "
			cCmd += "                     AND NUE.NUE_CPREFT = NX1.NX1_CPREFT           "
			cCmd += "                     AND NUE.NUE_CCLIEN = NX1.NX1_CCLIEN           "
			cCmd += "                     AND NUE.NUE_CLOJA  = NX1.NX1_CLOJA            "
			cCmd += "                     AND NUE.NUE_CCASO  = NX1.NX1_CCASO)           "
	
			cCmd := ChangeQuery(cCmd, .F.)	
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX1->( dbgoto( (cQryRes)->NX1RECNO  ) )
				RecLock("NX1")
				NX1->NX1_TS := '1'
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
					
			//Ajusta as flags dos contratos
			cCmd := " SELECT NX8.NX8_CPREFT, NX8.NX8_CCONTR, NX8_CJCONT, NX8.NX8_CCLIEN,     "
			cCmd += "        NX8.NX8_CLOJA, NX8.R_E_C_N_O_ NX8RECNO                          "
			cCmd += "		FROM " + RetSqlName( 'NX8' ) + "  NX8                                "
			cCmd += "	 WHERE NX8.NX8_FILIAL = '" + xFilial("NX8") + "'                       "
			cCmd += "	   AND NX8.D_E_L_E_T_ = ' '                                            "
			cCmd += "	   AND NX8.NX8_CPREFT = '" + cPreft + "'                               "
			cCmd += "	   AND NX8.NX8_TS = '2'                                                "
			cCmd += "	   AND EXISTS ( SELECT NX1.NX1_CPREFT, NX1.NX1_CCONTR, NX1_CJCONT,     "
			cCmd += "                        NX1.NX1_CCLIEN, NX1.NX1_CLOJA, NX1.NX1_CCASO,   "
			cCmd += "                        NX1.R_E_C_N_O_ NX1RECNO "                       "
			cCmd += "										FROM " + RetSqlName( 'NX1' ) + " NX1                 "
			cCmd += "								   WHERE NX1.NX1_FILIAL =  '" + xFilial("NX1") + "'      "
			cCmd += "								     AND NX1.D_E_L_E_T_ = ' '                            "
			cCmd += "								     AND NX1.NX1_CPREFT = NX8.NX8_CPREFT                 "
			cCmd += "								     AND NX1.NX1_CJCONT = NX8.NX8_CJCONT                 "
			cCmd += "										 AND NX1.NX1_CCONTR = NX8.NX8_CCONTR                 "
			cCmd += "										 AND NX1.NX1_CCLIEN = NX8.NX8_CCLIEN                 "
			cCmd += "										 AND NX1.NX1_CLOJA  = NX8.NX8_CLOJA                  "
			cCmd += "									   AND EXISTS ( SELECT NUE_COD FROM "+ RetSqlName( 'NUE' ) + " NUE "
			cCmd += "									                 WHERE NUE.NUE_FILIAL =  '" + xFilial("NUE") + "'"
			cCmd += "									                   AND NUE.D_E_L_E_T_ = '  '           "
			cCmd += "									                   AND NUE.NUE_CPREFT = NX1.NX1_CPREFT "
			cCmd += "									                   AND NUE.NUE_CCLIEN = NX1.NX1_CCLIEN "
			cCmd += "									                   AND NUE.NUE_CLOJA  = NX1.NX1_CLOJA  "
			cCmd += "									                   AND NUE.NUE_CCASO  = NX1.NX1_CCASO) "
			cCmd += "	              ) "
	
			cCmd := ChangeQuery(cCmd, .F.)	
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX8->( dbgoto( (cQryRes)->NX8RECNO  ) )
				RecLock("NX8")
				NX8->NX8_TS := '1'
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
			
			RecLock("NX0")
			NX0->NX0_TS     := '1'
			NX0->NX0_SITUAC := '3'
			msUnlock()
	
		END TRANSACTION		
	Else
		JurMsgErro(STR0008) // "Nenhum Lançamento Marcado"
	EndIf
	
	oBrw202B:GoTop()
	oBrw202B:Refresh( .T. )

	RestArea( aAreaNX8 )
	RestArea( aAreaNX1 )
	RestArea( aArea )
	
Return NIL