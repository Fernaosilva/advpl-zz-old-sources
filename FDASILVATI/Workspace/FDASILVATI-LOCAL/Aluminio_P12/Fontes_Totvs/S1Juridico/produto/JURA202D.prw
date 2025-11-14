#INCLUDE "JURA202D.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202D
Associacao de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202D( cFiltro )
Private oBrw202D

oBrw202D := FWMarkBrowse():New()
oBrw202D:SetDescription( STR0001 ) //"Associação de Lanc.Trabalhado da Pré-Faturas"
oBrw202D:SetAlias( 'NV4' )
oBrw202D:SetMenuDef( 'JURA202D' )
//If !Empty( cFiltro )
oBrw202D:SetFilterDefault( J202Filtro("NV4") )
//EndIf
oBrw202D:SetFieldMark( 'NV4_OK')
JurSetLeg( oBrw202D, 'NV4' )
JurSetBSize( oBrw202D )
oBrw202D:Activate()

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
2 - SimplesmeNV4 Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro correNV4
5 - Remove o registro correNV4 do Banco de Dados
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

aAdd( aRotina, { STR0002, 'JA202DASS( oBrw202D )', 0, 6, 0, NIL } ) //"Associar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA202D' )
Local oStruct := FWFormStruct( 2, 'NV4' )

JurSetAgrp( 'NV4',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA202D_VIEW', oStruct, 'NV4MASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA202D_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Lanc.Trabalhado da Pré-Fatura"
oMarkUp:SetFieldMark( 'NV4_OK' )
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NV4MASTER - Dados do Lanc.Trabalhado da Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NV4' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA202D', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NV4MASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Pré Fatura"
oModel:GetModel( 'NV4MASTER' ):SetDescription( STR0005 ) //"Dados de Lanc.Trabalhado da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202DASS
Inclui os Tabelados marcadas na pré-fatura selecionada
Inclui os Time-Sheets associadas aos lançamentos

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202DASS( oBrw202D )
	Local cMarca := oBrw202D:Mark()
	Local cCmd   := ''
	Local cQryRes := GetNextAlias()
	Local lRet   := .T.
	Local nErro  := 0    
	Local cPreft := NX0->NX0_COD
	Local aArea     := GetArea()
	Local aAreaNX1  := NX1->(GetArea())
	Local aAreaNX8  := NX8->(GetArea())  
                                           
	IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2'))
		JurMsgErro( STR0009 ) //"Não é permitido associar lanc. tabelado nessa situação da Pré-Fatura"
		Return Nil
	EndIf

	//Vincula o lançamento à pré-fatura
	cCmd := " SELECT NV4_COD, R_E_C_N_O_ NV4RECNO "
	cCmd += "   FROM "+ RetSqlName( 'NV4' ) + " NV4 "
	cCmd += "  WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") + "' "
	cCmd += "    AND NV4.NV4_OK     = '" + cMarca + "' "
	cCmd += "    AND NV4.D_E_L_E_T_ = ' '"

	cCmd := ChangeQuery(cCmd, .F.)	

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())

		BEGIN TRANSACTION

			While !(cQryRes)->(EOF())
				NV4->( dbgoto( (cQryRes)->NV4RECNO  ) )
				RecLock("NV4")
				NV4->NV4_CPREFT := cPreft
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )

			//Vincula os Time-Sheets associados ao Tabelado
			cCmd := "  SELECT NUE.NUE_COD, NUE.R_E_C_N_O_                               "
			cCmd += "    FROM "+ RetSqlName( 'NUE' ) + " NUE                            "
			cCmd += "   WHERE NUE.D_E_L_E_T_ = ''                                       "
			cCmd += "    AND NUE.NUE_FILIAL = '" + xFilial("NV4") + "'                  "
			cCmd += "    AND NUE.NUE_SITUAC = '1'                                       "
			cCmd += "    AND NUE.NUE_CPREFT = ''                                        "
			cCmd += "    AND EXISTS ( SELECT NV4.NV4_COD                                "
			cCmd += "  		              FROM "+ RetSqlName( 'NV4' ) + " NV4             "
			cCmd += "                   WHERE NV4.D_E_L_E_T_ = ''                       "
			cCmd += "                     AND NV4.NV4_FILIAL = '" + xFilial("NV4") + "' "
			cCmd += "                     AND NV4.NV4_CCLIEN = NUE.NUE_CCLIEN           "
			cCmd += "                     AND NV4.NV4_CLOJA  = NUE.NUE_CLOJA            "
			cCmd += "                     AND NV4.NV4_CCASO  = NUE.NUE_CCASO            "
			cCmd += "                     AND NV4.NV4_COD    = NUE.NUE_CLTAB            "
			cCmd += "                     AND NV4.NV4_CPREFT = '" + cPreft + "'         "
			cCmd += "                     AND NV4.NV4_OK     ='" + cMarca + "'          "
			cCmd += "               )                                                   "

			cCmd := ChangeQuery(cCmd, .F.)	
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())

			While !(cQryRes)->(EOF())
				NUE->( dbgoto( (cQryRes)->NUERECNO  ) )
				RecLock("NUE")
				NEU->NUE_CPREFT := cPreft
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
			cCmd += "     AND NX1.NX1_LANTAB = '2'                                        "		
			cCmd += "     AND EXISTS ( SELECT NV4_COD FROM "+ RetSqlName( 'NV4' ) + " NV4 "
			cCmd += "                   WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") + "' " 
			cCmd += "                     AND NV4.D_E_L_E_T_ = '  '                     "
			cCmd += "                     AND NV4.NV4_CPREFT = NX1.NX1_CPREFT           "
			cCmd += "                     AND NV4.NV4_CCLIEN = NX1.NX1_CCLIEN           "
			cCmd += "                     AND NV4.NV4_CLOJA  = NX1.NX1_CLOJA            "
			cCmd += "                     AND NV4.NV4_CCASO  = NX1.NX1_CCASO)           "
	
			cCmd := ChangeQuery(cCmd, .F.)	
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX1->( dbgoto( (cQryRes)->NX1RECNO  ) )
				RecLock("NX1")
				NX1->NX1_LANTAB := '1'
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
			cCmd += "	   AND NX8.NX8_LANTAB = '2'                                            "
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
			cCmd += "									   AND EXISTS ( SELECT NV4_COD FROM "+ RetSqlName( 'NV4' ) + " NV4         "
			cCmd += "									                 WHERE NV4.NV4_FILIAL =  '" + xFilial("NV4") + "'"
			cCmd += "									                   AND NV4.D_E_L_E_T_ = '  '           "
			cCmd += "									                   AND NV4.NV4_CPREFT = NX1.NX1_CPREFT "
			cCmd += "									                   AND NV4.NV4_CCLIEN = NX1.NX1_CCLIEN "
			cCmd += "									                   AND NV4.NV4_CLOJA  = NX1.NX1_CLOJA  "
			cCmd += "									                   AND NV4.NV4_CCASO  = NX1.NX1_CCASO) "
			cCmd += "	              ) "
	
			cCmd := ChangeQuery(cCmd, .F.)	
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
			(cQryRes)->(dbgoTop())
			While !(cQryRes)->(EOF())
				NX8->( dbgoto( (cQryRes)->NX8RECNO  ) )
				RecLock("NX8")
				NX8->NX8_LANTAB := '1'
				msUnlock()
				(cQryRes)->(dbSkip())
			End
			(cQryRes)->( dbcloseArea() )
			
			RecLock("NX0")
			NX0->NX0_LANTAB     := '1'
			NX0->NX0_SITUAC := '3'
			msUnlock()
	
		END TRANSACTION		
	Else
		JurMsgErro(STR0008 ) //"Nenhum Lançamento Marcado"
	EndIf
	
	oBrw202D:GoTop()
	oBrw202D:Refresh( .T. )

	RestArea( aAreaNX8 )
	RestArea( aAreaNX1 )
	RestArea( aArea )
	
Return NIL