#INCLUDE "JURA203E.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203E
Selecionar parcelas de êxito para incluir na fila de geração de Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203E( )
Private oBrw203E

oBrw203E := FWMarkBrowse():New()
oBrw203E:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw203E:SetAlias( 'NUI' )
oBrw203E:SetMenuDef( 'JURA203E' )
//If !Empty( cFiltro )
//oBrw203E:SetFilterDefault( "NUI_FILIAL == '" + xFilial( 'NUI' ) + "' .AND. NUI_CPREFT = '" + Space( TamSX3( 'NUI_CPREFT' )[1]) + "'" )
//EndIf
oBrw203E:SetFilterDefault( J203Filtro("NUI") )
oBrw203E:SetFieldMark( 'NUI_OK' )
JurSetLeg( oBrw203E, 'NUI' )
JurSetBSize( oBrw203E )
oBrw203E:Activate()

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
2 - Simplesmete Mostra os Campos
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

aAdd( aRotina, { STR0002, 'JA203EASS( oBrw203E )', 0, 6, 0, NIL } ) //"Associar"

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
Local oModel  := FWLoadModel( 'JURA203E' )
Local oStruct := FWFormStruct( 2, 'NUI' )

JurSetAgrp( 'NUI',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA203E_VIEW', oStruct, 'NUIMASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA203E_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
oMarkUp:SetFieldMark( 'NUI_OK' )
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NUIMASTER - Dados de Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NUI' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA203E', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NUIMASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
oModel:GetModel( 'NUIMASTER' ):SetDescription( STR0005 ) //"Dados de Time Sheet da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203EASS
Inclui as as parcelas de êxito na fila de impressão de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203EASS( oBrw203E )
Local lRet       := .T.
Local aArea      := GetArea()
Local cMarca     := oBrw203E:Mark()
Local cCmd       := ''
Local cCmd2      := ''
Local cQryRes    := GetNextAlias()
Local cQryRes2   := GetNextAlias()
Local cFila      := 0
Local aResult    := {}
Local lOk        := .T.
Local lOkFat     := .T.
Local cMsg       := STR0009
Local cGrpVen							//Codigo do grupo de clientes

Local aSequen    := {}
Local aCliLojCas := {""}
Local nViasCa    := SuperGetMv('MV_JVIASCA',,1)
Local nViasBo    := SuperGetMv('MV_JVIASBO',,1)
Local nViasRe    := SuperGetMv('MV_JVIASRE',,1)
Local lVincTs    := SuperGetMv('MV_JVINCTS ',,.T.)

	NUI->( dbGoTop() )
	While !NUI->( EOF() )                             	
		If oMark:IsMark(cMarca)
			aAdd(aSequen, NUI->NUI_COD)
		EndIf
		
		NUI->( dbSkip() )
	End
	
	cCmd := "  SELECT NUI.NUI_COD,    NUI.NUI_CCLIEN, NUI.NUI_CLOJA, NUI.NUI_NUMCAS, NUI.NUI_PARC, "
	cCmd += "         NUI.NUI_DTVENC, NUI.NUI_CMOEDA, NUI.NUI_VALOR, NUI.NUI_DESC,   NUT.NUT_CCONTR, "
	cCmd += "         NT0.NT0_CESCR,  NT0.NT0_CMOE, NUI.R_E_C_N_O_ NUIRECNO   "
	cCmd += "    FROM "+ RetSqlName( 'NUI' ) + " NUI, "+ RetSqlName( 'NUT' ) + " NUT , "+ RetSqlName( 'NT0' ) + " NT0"
	cCmd += "   WHERE NUI.NUI_FILIAL =  '" + xFilial("NUI") + "' "
	cCmd += "     AND NUT.NUT_FILIAL =  '" + xFilial("NUT") + "' "
	cCmd += "     AND NT0.NT0_FILIAL =  '" + xFilial("NT0") + "' "
	cCmd += "     AND NUI.NUI_CCLIEN = NUT.NUT_CCLIEN "
	cCmd += "     AND NUI_CLOJA      = NUT.NUT_CLOJA  "
	cCmd += "     AND NUI_NUMCAS     = NUT.NUT_CCASO  "
	cCmd += "     AND NUT.NUT_CCONTR = NT0.NT0_COD    "
//	cCmd += "     AND NUI.NUI_OK     = '" + cMarca + "' "
	cCmd += "     AND NUI.NUI_COD    IN ('" + AtoC(aSequen, "', '") + "') "
	cCmd += "     AND NUI.NUI_SITUAC  = '1'           "
	cCmd += "     AND NUI.D_E_L_E_T_ = ' '            "
	cCmd += "     AND NUT.D_E_L_E_T_ = ' '            "
	cCmd += "     AND NT0.D_E_L_E_T_ = ' '            "
	cCmd += "     AND NOT EXISTS (SELECT NW3.NW3_CCONTR "
	cCmd += "                       FROM  "+ RetSqlName( 'NW3' ) + "  NW3     "
	cCmd += "                      WHERE NW3.NW3_CCONTR = NUT.NUT_CCONTR "
	cCmd += "	                       AND NW3.D_E_L_E_T_ = ' '             "
	cCmd += "                        AND NW3.NW3_FILIAL = '" + xFilial("NW3") + "' "
	cCmd += "                     ) "
	cCmd += "     AND NUT.NUT_CCONTR =  ( SELECT MIN(NUT1.NUT_CCONTR)   "
	cCmd += "                               FROM  "+ RetSqlName( 'NUT' ) + "  NUT1                 "
	cCmd += "                              WHERE NUT1.D_E_L_E_T_ = ' '        "
	cCmd += "                                AND NUT1.NUT_FILIAL = '" + xFilial("NUT") + "' "
	cCmd += "                                AND NUT1.NUT_CCLIEN = NUI.NUI_CCLIEN "
	cCmd += "                                AND NUT1.NUT_CLOJA  = NUI.NUI_CLOJA  "
	cCmd += "                                AND NUT1.NUT_CCASO  = NUI.NUI_NUMCAS "
	cCmd += "                            ) "
	cCmd += "    AND NOT EXISTS (SELECT NX5.NX5_CEXITO "
	cCmd += "                      FROM  "+ RetSqlName( 'NX5' ) + "  NX5 "
	cCmd += "                     WHERE NX5.D_E_L_E_T_ = ' ' "
	cCmd += "	                      AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
	cCmd += "	                      AND NX5.NX5_CEXITO = NUI.NUI_COD "
	cCmd += "								  	   AND NX5.NX5_CODUSR = '"+ __CUSERID +"' "
	cCmd += "                   ) "


	cCmd := ChangeQuery(cCmd, .F.)	

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())                             
		While !(cQryRes)->(EOF())

			If JA203VLDIN( (cQryRes)->NUT_CCONTR, (cQryRes)->NUI_COD, 'EX', cMarca )

				BEGIN TRANSACTION
			
					cCmd2 := " SELECT NX5.NX5_COD, NX5.R_E_C_N_O_  NX5RECNO     " 
					cCmd2 += "   FROM "+ RetSqlName( 'NX5' ) + " NX5            "
					cCmd2 += "  WHERE NX5.D_E_L_E_T_ = ' '                       "
					cCmd2 += "    AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
					cCmd2 += "    AND NX5.NX5_CODUSR <> '"+ __CUSERID +"'      "
					cCmd2 += "    AND NX5.NX5_CEXITO  =  '" + (cQryRes)->NUI_COD + " ' "
					
					cCmd2 := ChangeQuery(cCmd2, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)		
					(cQryRes2)->(dbgoTop())
	
					While !(cQryRes2)->(EOF())

						NX6->( dbGoTop() )
						While NX6->( dbSeek( xFilial('NX6')+ (cQryRes2)->NX5_COD ) )
							RecLock("NX6", .F.)
							NX6->( dbdelete() )
							msUnlock('NX6')
						End
			        	
						While NX7->( dbSeek( xFilial('NX7')+(cQryRes2)->NX5_COD ) )
							RecLock("NX7", .F.)
							NX7->( dbdelete() )
							msUnlock('NX7')
						End
			
						NX5->( DBGoTo( (cQryRes2)->NX5RECNO ) )
						RecLock('NX5',.F.)
						NX5->( DBDelete(  ) )
						MsUnLock('NX5')

						(cQryRes2)->(dbSkip())
					End
					(cQryRes2)->( dbCloseArea() )
				                                            
					//Busca o codigo do grupo de clientes
					cGrpVen := JurGetDados( "SA1", 1 , xFilial("SA1") + (cQryRes)->NUI_CCLIEN + (cQryRes)->NUI_CLOJA, "A1_GRPVEN" )

					lOkFat := .T.
					cFila := JurGetNum('NX5', 'NX5_COD')	
					RecLock("NX5", .T.)
					
					NX5->NX5_FILIAL := xFilial('NX5')
					NX5->NX5_COD    := cFila
					NX5->NX5_CPREFT := ''
					NX5->NX5_CFIXO  := ''
					NX5->NX5_CFATAD := ''
					NX5->NX5_CEXITO := (cQryRes)->NUI_COD
					NX5->NX5_CCLIEN := (cQryRes)->NUI_CCLIEN 
					NX5->NX5_CLOJA  := (cQryRes)->NUI_CLOJA 
					NX5->NX5_CCONTR := (cQryRes)->NUT_CCONTR
					NX5->NX5_CJCONT := ''
					NX5->NX5_NPARC  := (cQryRes)->NUI_PARC
					NX5->NX5_DESCH  := 0
					NX5->NX5_CODUSR := __CUSERID
					NX5->NX5_EXITO  := '1'
					NX5->NX5_FATADC := '2'
					NX5->NX5_VLFIXH := 0 //(cQryRes)->NUI_VALOR
					NX5->NX5_VLFIXD := 0
					NX5->NX5_CESCR  := (cQryRes)->NT0_CESCR
					NX5->NX5_CMOEFT := (cQryRes)->NT0_CMOE
					NX5->NX5_DTLRES := ctod ('  /  /  ')
					NX5->NX5_CALDIS := '1'
					NX5->NX5_TS     := '2'
					NX5->NX5_DES    := '2'
					NX5->NX5_TAB    := '2'
					NX5->NX5_FIXO   := '2'
					NX5->NX5_DREFIH := CToD( '01/01/1900' )
					NX5->NX5_DREFFH := msDate()
					NX5->NX5_DREFID := CToD( '01/01/1900' )
					NX5->NX5_DREFFD := msDate()
					NX5->NX5_DREFIT := CToD( '01/01/1900' )
					NX5->NX5_DREFFT := msDate()
					NX5->NX5_TEXFAT := ' '
					NX5->NX5_QVIAC  := nViasCa
					NX5->NX5_QVIAB  := nViasBo
					NX5->NX5_QVIAR  := nViasRe
					NX5->NX5_VLFATH := (cQryRes)->NUI_VALOR
					NX5->NX5_VLFATD := 0
					NX5->NX5_PDESCH := 0
					NX5->NX5_CGRPCL	:= cGrpVen	
					
					msUnlock()

					IF !JurIN((cQryRes)->NUI_CCLIEN+(cQryRes)->NUI_CLOJA+(cQryRes)->NUI_NUMCAS, aCliLojCas)
						RecLock("NX7", .T.)
						NX7->NX7_CFILA  := cFila
						NX7->NX7_CCLIEN := (cQryRes)->NUI_CCLIEN
						NX7->NX7_CLOJA  := (cQryRes)->NUI_CLOJA
						NX7->NX7_CCASO  := (cQryRes)->NUI_NUMCAS
						msUnlock()
						aAdd(aCliLojCas, (cQryRes)->NUI_CCLIEN+(cQryRes)->NUI_CLOJA+(cQryRes)->NUI_NUMCAS)
					EndIf
					
					IF (cQryRes)->NT0_CMOE <> (cQryRes)->NUI_CMOEDA	//Moeda do contrato / da parcela
						aResult:= JA201FConv((cQryRes)->NT0_CMOE, (cQryRes)->NUI_CMOEDA, (cQryRes)->NUI_VALOR, "1", Date(), "", (cQryRes)->NUT_CCONTR, cFilAnt )
						/*
						aResult:= TCSPEXEC( xProcedures( 'JUR201F' )       ,;
											cFilAnt                                  ,;
											AllTrim( SuperGetMv('MV_JMOENAC',,'01') ),;
											AllTrim( (cQryRes)->NT0_CMOE )           ,;
											AllTrim( (cQryRes)->NUI_CMOEDA )         ,;
											(cQryRes)->NUI_VALOR                     ,;
											AllTrim( '1' )                           ,;
											AllTrim( DToS( Date() ) )                ,;
											' '                                      ,;
											AllTrim( (cQryRes)->NUT_CCONTR )         ,;
											0 )
		                */
							If Empty(aResult)
								lOkFat := .F.
								lOk := .F.
							else
								RecLock("NX6", .T.) 
								NX6_FILIAL := xFilial('NX6')
								NX6_CFILA  := cFila
								NX6_CMOEDA := (cQryRes)->NUI_CMOEDA
								NX6_COTAC1 := aResult[2]
//								NX6_COTAC2 := aResult[3]
								msUnlock()						
								RecLock("NX5", .F.)			
								NX5->NX5_CMOEFT := (cQryRes)->NT0_CMOE // moeda da Fatura							
								NX5->NX5_VLFIXH := aResult[1] // Convertido na moeda da Fatura							
								NX5->NX5_VLFATH := aResult[1] // Convertido na moeda da Fatura							
								msUnlock()
							End
					EndIf			
	
					//Cotação dos Lançamentos
					JA203COTLC( cFila, lVincTs,  NX5->NX5_DES == '1', NX5->NX5_TAB == '1', ;
											(cQryRes)->NUT_CCONTR, (cQryRes)->NUI_CCLIEN, (cQryRes)->NUI_CLOJA, ;
											CToD( '01/01/1900' ), msDate(), (cQryRes)->NT0_CMOE )
	
					//Se ocorreu algum erro na cotação, exclui a pré da fila
	    		if !lOkFat
	    			cMsg := cMsg + (cQryRes)->NVV_COD + CRLF
						While NX6->( dbSeek( xFilial('NX6')+NX5->NX5_COD ) )
							RecLock("NX6",.F.)
							NX6->( dbdelete() )
							msUnlock()
						End

						While NX7->( dbSeek( xFilial('NX7')+NX5->NX5_COD ) )
							RecLock("NX7",.F.)
							NX7->( dbdelete() )
							msUnlock()
						End
						RecLock("NX5",.F.)
						NX5->( dbdelete() )
						msUnlock()
					EndIF
					
					//Limpa a Flag de Marcação
					NUI->( DBGoto( (cQryRes)->NUIRECNO ) )
					RecLock( 'NUI', .F. )
					NUI->NUI_OK := '' // Limpa flag de marcacao
					MsUnlock()					

		 		END TRANSACTION			
      EndIf
			(cQryRes)->(dbSkip())
		End

		(cQryRes)->( dbCloseArea() )
		
  	While GetSX8Len()>0 
			ConfirmSX8()
		End

	EndIf

    oBrw203E:SetFilterDefault( J203Filtro("NUI") )
	oBrw203E:Refresh( .T. )
	oBrw203E:GoTop()
	RestArea( aArea )
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203DTAEMI
Retorna o Contrato do Caso, se houver

@author David G. Fernandes
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203DTAEMI(  )
	Local dData := cTod('  /  /  ')

	dData := J203MDIAEM(NUI->NUI_CCLIEN,NUI->NUI_CLOJA,J203ECONTR(NUI->NUI_CCLIEN,NUI->NUI_CLOJA,NUI->NUI_NUMCAS))

Return  dData
//-------------------------------------------------------------------
/*/{Protheus.doc} J203ECONTR
Retorna o Contrato do Caso, se houver

@author David G. Fernandes
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203ECONTR( cClien, cLoja, cCaso )
	local cRet     := ''
	Local aArea   := GetArea()
	Local aAreaNUT := NUT->(GetArea())
	
	DbSelectArea('NUT')  
	NUT->( DBSetOrder(2) )
	if ( NUT->( DbSeek( xFilial('NUT')+cClien+cLoja+cCaso ) ) )
		cRet := NUT->NUT_CCONTR
	Else
		cRet := ''
	EndIf

	RestArea(aAreaNUT)
	RestArea(aArea)
	
Return cRet