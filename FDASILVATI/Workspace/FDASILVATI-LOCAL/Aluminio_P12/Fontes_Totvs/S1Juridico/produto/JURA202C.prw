#INCLUDE "JURA202C.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202C
Associacao de Despesas da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202C( cFiltro )
Private oBrw202C

oBrw202C := FWMarkBrowse():New()
oBrw202C:SetDescription( STR0001 ) //"Associação de Despesas da Pré-Faturas"
oBrw202C:SetAlias( 'NVY' )
oBrw202C:SetMenuDef( 'JURA202C' )
//If !Empty( cFiltro )
oBrw202C:SetFilterDefault( J202Filtro("NVY") )
//EndIf
oBrw202C:SetFieldMark( 'NVY_OK' )
JurSetLeg( oBrw202C, 'NVY' )
JurSetBSize( oBrw202C )
oBrw202C:Activate()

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
2 - SimplesmeNVY Mostra os Campos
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

aAdd( aRotina, { STR0002, 'JA202CASS( oBrw202C )', 0, 6, 0, NIL } ) //"Associar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Despesas da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA202C' )
Local oStruct := FWFormStruct( 2, 'NVY' )

JurSetAgrp( 'NVY',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA202C_VIEW', oStruct, 'NVYMASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA202C_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Despesas da Pré-Fatura"
oMarkUp:SetFieldMark( 'NVY_OK' )
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Despesas da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NVYMASTER - Dados do Despesas da Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NVY' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA202C', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NVYMASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Despesas Pré-Fatura"
oModel:GetModel( 'NVYMASTER' ):SetDescription( STR0005 ) //"Dados de Despesas da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202CASS
Inclui as Despeas marcadas na pré-fatura selecionada

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202CASS( oBrw202C )
	Local cMarca := oBrw202C:Mark()
	Local cCmd   := ''
	Local cQryRes := GetNextAlias()
	Local lRet   := .T.
	Local nErro  := 0    
	Local cPreft := NX0->NX0_COD
	Local aArea     := GetArea()
	Local aAreaNX1  := NX1->(GetArea())
	Local aAreaNX8  := NX8->(GetArea())  
	
	IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2'))
		JurMsgErro( STR0009 ) //"Não é permitido associar despesa nessa situação da Pré-Fatura"
		Return Nil
	EndIf

	//Vincula o lançamento à pré-fatura
	cCmd := " SELECT NVY_COD, R_E_C_N_O_ NVYRECNO "
	cCmd += "   FROM "+ RetSqlName( 'NVY' ) + " NVY "
	cCmd += "  WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") + "' "
	cCmd += "    AND NVY.NVY_OK     = '" + cMarca + "' "
	cCmd += "    AND NVY.D_E_L_E_T_ = ' '"

	cCmd := ChangeQuery(cCmd, .F.)	

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())

		BEGIN TRANSACTION

			While !(cQryRes)->(EOF())
				NVY->( dbgoto( (cQryRes)->NVYRECNO  ) )
				RecLock("NVY")
				NVY->NVY_CPREFT := cPreft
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
			cCmd += "     AND NX1.NX1_DESP = '2'                                        "		
			cCmd += "     AND EXISTS ( SELECT NVY_COD FROM "+ RetSqlName( 'NVY' ) + " NVY "
			cCmd += "                   WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") + "' " 
			cCmd += "                     AND NVY.D_E_L_E_T_ = '  '                     "
			cCmd += "                     AND NVY.NVY_CPREFT = NX1.NX1_CPREFT           "
			cCmd += "                     AND NVY.NVY_CCLIEN = NX1.NX1_CCLIEN           "
			cCmd += "                     AND NVY.NVY_CLOJA  = NX1.NX1_CLOJA            "
			cCmd += "                     AND NVY.NVY_CCASO  = NX1.NX1_CCASO)           "
	
			cCmd := ChangeQuery(cCmd, .F.)	
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX1->( dbgoto( (cQryRes)->NX1RECNO  ) )
				RecLock("NX1")
				NX1->NX1_DESP := '1'
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
					
			//Ajusta as flags dos contratos
			cCmd := " SELECT NX8.NX8_CPREFT, NX8.NX8_CCONTR, NX8_CJCONT, NX8.NX8_CCLIEN,     "
			cCmd += "        NX8.NX8_CLOJA, NX8.R_E_C_N_O_ NX8RECNO                          "
			cCmd += "		FROM "+ RetSqlName( 'NX8' ) + "  NX8                                 "
			cCmd += "	 WHERE NX8.NX8_FILIAL = '" + xFilial("NX8") + "'                       "
			cCmd += "	   AND NX8.D_E_L_E_T_ = ' '                                            "
			cCmd += "	   AND NX8.NX8_CPREFT = '" + cPreft + "'                               "
			cCmd += "	   AND NX8.NX8_DESP = '2'                                              "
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
			cCmd += "									   AND EXISTS ( SELECT NVY_COD FROM "+ RetSqlName( 'NVY' ) + " NVY         "
			cCmd += "									                 WHERE NVY.NVY_FILIAL =  '" + xFilial("NVY") + "'"
			cCmd += "									                   AND NVY.D_E_L_E_T_ = '  '           "
			cCmd += "									                   AND NVY.NVY_CPREFT = NX1.NX1_CPREFT "
			cCmd += "									                   AND NVY.NVY_CCLIEN = NX1.NX1_CCLIEN "
			cCmd += "									                   AND NVY.NVY_CLOJA  = NX1.NX1_CLOJA  "
			cCmd += "									                   AND NVY.NVY_CCASO  = NX1.NX1_CCASO) "
			cCmd += "	              ) "
	
			cCmd := ChangeQuery(cCmd, .F.)	
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX8->( dbgoto( (cQryRes)->NX8RECNO  ) )
				RecLock("NX8")
				NX8->NX8_DESP := '1'
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
			
			RecLock("NX0")
			NX0->NX0_DESP     := '1'
			NX0->NX0_SITUAC := '3'
			msUnlock()
	
		END TRANSACTION		
	Else
		JurMsgErro(STR0008 ) //"Nenhum Lançamento Marcado"
	EndIf
	
	oBrw202C:GoTop()
	oBrw202C:Refresh( .T. )

	RestArea( aAreaNX8 )
	RestArea( aAreaNX1 )
	RestArea( aArea )
	
Return NIL