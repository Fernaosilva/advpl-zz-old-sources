#INCLUDE "JURA202B.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202B
Associacao de Time Sheet da Pré-Fatura.

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202B( )
Local aTemp       := {}
Local aFields     := {}
Local aOrder      := {}
Local aFldsFilt   := {}
Local aTmpFld     := {}
Local aTmpFilt    := {}
Local cLojaAuto   := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local bseek

Private oBrw202B  := Nil
Private TABLANC   := ''

aTemp       := J202Filtro('NUE')
oTmpTable   := aTemp[1]
aTmpFilt    := aTemp[2]
aOrder      := aTemp[3]
aTmpFld     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

If (cLojaAuto == "1")
	AEVAL(aTmpFld  , {|aX| Iif ("NUE_CLOJA " != aX[2],Aadd(aFields  ,aX),)})
	AEVAL(aTmpFilt , {|aX| Iif ("NUE_CLOJA " != aX[1],Aadd(aFldsFilt,aX),)})
Else
	aFields   := aTmpFld
	aFldsFilt := aTmpFilt
EndIf

oBrw202B := FWMarkBrowse():New()
oBrw202B:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw202B:SetAlias( TABLANC )
oBrw202B:SetTemporary( .T. )
oBrw202B:SetFields(aFields)

oBrw202B:oBrowse:SetDBFFilter(.T.)
oBrw202B:oBrowse:SetUseFilter()
//oBrw202B:oBrowse:SetSeek(,aOrder)
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw202B:oBrowse)}  //Realiza o ajuste da pesquisa para considerar o campo Filial
oBrw202B:oBrowse:SetIniWindow({||oBrw202B:oBrowse:oData:SetSeekAction(bseek)})
oBrw202B:oBrowse:SetSeek(.T.,aOrder)

oBrw202B:oBrowse:SetFieldFilter(aFldsFilt)
oBrw202B:oBrowse:bOnStartFilter := Nil

oBrw202B:SetMenuDef( 'JURA202B' )
oBrw202B:SetFieldMark( 'NUE_OK' )
JurSetLeg( oBrw202B, 'NUE' )
JurSetBSize( oBrw202B )
oBrw202B:Activate()

//Apaga a Tabela temporária
oTmpTable:Delete()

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

aAdd( aRotina, { STR0002, 'JA202BASS1( oBrw202B )', 0, 3, 0, NIL } ) //"Associar"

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

Function JA202BASS1( oBrw202B )

	MsgRun(STR0010, ,{|| JA202BASS(oBrw202B) }) // "Associando..."

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202BASS
Inclui os Time-Sheets marcados na pré-fatura selecionada

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202BASS( oBrw202B )
Local cMarca    := oBrw202B:Mark()
Local lInverte  := oBrw202B:IsInvert()
Local cPreft    := NX0->NX0_COD
Local aArea     := GetArea()
Local aAreaNX1  := NX1->(GetArea())
Local aAreaNX8  := NX8->(GetArea())
Local nCount    := 0
Local aNX1RECNO := {}
Local cMoedaPf  := NX0->NX0_CMOEDA
Local dDtEmitPf := NX0->NX0_DTEMI
Local cContr    := NX0->NX0_CCONTR
Local nPDescH   := 0
Local cJContr   := NX0->NX0_CJCONT
Local cClien    := ""
Local cLoja     := ""
Local cCPART    := ""
Local aConvLanc := {}
Local nVTAXA1   := 0
Local nVTAXA2   := 0
Local nSomaVTs  := 0
Local cFiltTela := oBrw202B:FWFilter():GetExprADVPL()
Local aContr    := {}
Local nI        := 0
Local aAjustPf  := {}
Local cContAj   := ""
Local lRevisLD  := (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk
Local cPartAlt  := ""
Local aTS       := {}
Local cTS       := ""
Local lJ202Its  := ExistBlock('JA202ITS')

IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2') .OR. (NX0->NX0_SITUAC == 'D') .OR. (NX0->NX0_SITUAC == 'E'))
	JurMsgErro( STR0009 ) //"Não é permitido associar time sheets nessa situação da Pré-Fatura"
	Return Nil
EndIf

If !Empty(cFiltTela) // É necessário recolocar o filtro da tela, pois quando é acessado uma rotina por botão o browse remove os filtros!
	(TABLANC)->( dbClearFilter() )
	(TABLANC)->( dbSetFilter( IIf( !Empty( cFiltTela ) , &( ' { || ' + AllTrim( cFiltTela ) + ' } ' ) , '' ), cFiltTela ) )
EndIf

(TABLANC)->( dbSetOrder(1) )
(TABLANC)->( dbgotop() )

NUE->( dbSetOrder( 1 ) )

BEGIN TRANSACTION

	While !((TABLANC)->(EOF()))
		If (Iif(lInverte, (TABLANC)->NUE_OK != cMarca, (TABLANC)->NUE_OK == cMarca ) )

			If (NUE->( dbseek( (TABLANC)->NUE_FILIAL+(TABLANC)->NUE_COD ) ) )

				// Verifica cotação do Time-Sheets
				aConvLanc   := JA201FConv(cMoedaPf, NUE->NUE_CMOEDA, NUE->NUE_VALOR, "2", dDtEmitPf, "", cPreft )
				nVVALORTEMP := aConvLanc[1]
				nVTAXA1     := aConvLanc[2] // Moeda da condição (TS)
				nVTAXA2     := aConvLanc[3] // Moeda da pré

				nSomaVTs += nVVALORTEMP

				RecLock("NUE",.F.)
				NUE->NUE_CPREFT    := cPreft
				NUE->NUE_OK        := Iif(lInverte, cMarca, Space(TamSX3("NUE_OK")[1])) // Limpa a marca
				NUE->NUE_CMOED1    := cMoedaPf
				NUE->NUE_VALOR1    := nVVALORTEMP
				NUE->NUE_COTAC1    := nVTAXA1
				NUE->NUE_COTAC2    := nVTAXA2
				If NUE->(ColumnPos('NUE_COTAC')) > 0 //Proteção
					NUE->NUE_COTAC := JurCotac(nVTAXA1, nVTAXA2)
				EndIf
				NUE->NUE_ACAOLD    := ""
				
				If lJ202Its
					ExecBlock('JA202ITS',.F.,.F.,{cPreft} )
				EndIf
				NUE->(msUnlock())
				NUE->(DbCommit())

				NW0->(dbSetOrder(1)) //NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
				If !(NW0->( dbSeek( xFilial( 'NW0' ) + NUE->NUE_COD + "1"+ cPreft ) ))
					RecLock("NW0",.T.)
					NW0->NW0_FILIAL		:= xFilial("NW0")
					NW0->NW0_CTS		:= NUE->NUE_COD
					NW0->NW0_SITUAC		:= "1"
					NW0->NW0_PRECNF		:= cPreft
					NW0->NW0_CANC		:= "2"
					NW0->NW0_CODUSR		:= __cUserID
					NW0->NW0_CCLIEN		:= NUE->NUE_CCLIEN
					NW0->NW0_CLOJA		:= NUE->NUE_CLOJA
					NW0->NW0_CCASO		:= NUE->NUE_CCASO
					NW0->NW0_CPART1		:= NUE->NUE_CPART1
					NW0->NW0_TEMPOL		:= NUE->NUE_TEMPOL
					NW0->NW0_TEMPOR		:= NUE->NUE_TEMPOR
					NW0->NW0_VALORH		:= NUE->NUE_VALORH
					NW0->NW0_CMOEDA		:= NUE->NUE_CMOEDA
					NW0->NW0_DATATS		:= NUE->NUE_DATATS
					NW0->(MsUnlock())
					NW0->(DbCommit())
				Else
					RecLock("NW0",.F.)
					NW0->NW0_SITUAC		:= "1"
					NW0->NW0_CANC		:= "2"
					NW0->NW0_CODUSR		:= __cUserID
					NW0->NW0_CCLIEN		:= NUE->NUE_CCLIEN
					NW0->NW0_CLOJA		:= NUE->NUE_CLOJA
					NW0->NW0_CCASO		:= NUE->NUE_CCASO
					NW0->NW0_CPART1		:= NUE->NUE_CPART1
					NW0->NW0_TEMPOL		:= NUE->NUE_TEMPOL
					NW0->NW0_TEMPOR		:= NUE->NUE_TEMPOR
					NW0->NW0_VALORH		:= NUE->NUE_VALORH
					NW0->NW0_CMOEDA		:= NUE->NUE_CMOEDA
					NW0->NW0_DATATS		:= NUE->NUE_DATATS
					NW0->(MsUnlock())
					NW0->(DbCommit())
				EndIf

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NUE", xFilial("NUE") + (TABLANC)->NUE_COD, "4")
				EndIf

				nCount++

				//Ajusta os contratos
				If aScan( aContr, { | x | x[4] == NUE->(NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) } ) == 0

					If !Empty(aAjustPf := J202BCntPf(cPreft, cContr, cJContr, NUE->NUE_CCLIEN, NUE->NUE_CLOJA, NUE->NUE_CCASO))
						cClien  := aAjustPf[1]
						cloja   := aAjustPf[2]
						cContAj := aAjustPf[3]
					EndIf

					If aScan( aContr, { | x | x[3] == cContAj } ) == 0
						aAdd( aContr, {cClien, cloja, cContAj, NUE->(NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) } )
					EndIf

				EndIf


				If !Empty(cContAj)
					NX1->(dbSetOrder(1)) //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
					If !(NX1->( dbSeek( xFilial( 'NX1' )+NUE->(NUE_CPREFT+NUE_CCLIEN+NUE_CLOJA+cContAj+NUE_CCASO) ) ))

						nPDescH := JurGetDados("NVE", 1, xFilial("NVE") + NUE->(NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) , "NVE_DESPAD")
						cCPART  := JurGetDados("NVE", 1, xFilial("NVE") + NUE->(NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) , "NVE_CPART1")

						RecLock("NX1",.T.)
						NX1->NX1_FILIAL := xFilial("NX1")
						NX1->NX1_CPREFT := NUE->NUE_CPREFT
						NX1->NX1_CCONTR := cContAj
						NX1->NX1_CCLIEN := NUE->NUE_CCLIEN
						NX1->NX1_CLOJA  := NUE->NUE_CLOJA
						NX1->NX1_CCASO  := NUE->NUE_CCASO
						NX1->NX1_TS     := "1"
						NX1->NX1_DESP   := "2"
						NX1->NX1_VTS    := nSomaVTs
						NX1->NX1_LANTAB := "2"
						NX1->NX1_PDESCH := nPDescH
						NX1->NX1_CPART  := cCPART
						NX1->NX1_CMOETH := NUE->NUE_CMOEDA
						NX1->NX1_TSREV  := "2"
						NX1->NX1_DSPREV := "2"
						NX1->NX1_TABREV := "2"
						NX1->(MsUnlock())
						NX1->(DbCommit())
					Else
						If NX1->NX1_TS == "2"
							RecLock("NX1",.F.)
							NX1->NX1_TS    := "1"
							NX1->NX1_TSREV := "2"
							NX1->NX1_VTS   += nSomaVTs
							NX1->(MsUnlock())
							NX1->(DbCommit())
						EndIf
					EndIf
					
					If aScan( aNX1RECNO, { | x | x[1] == NX1->(RECNO()) } ) == 0
						aAdd( aNX1RECNO, {NX1->(RECNO())} )
					EndIf
					
				EndIf
			EndIf
			
			aAdd(aTS, NUE->NUE_COD)
			RecLock( TABLANC, .F. )
			(TABLANC)->( dbDelete() )
			(TABLANC)->(MsUnLock() )
			
		EndIf
		(TABLANC)->(dbSkip())
	EndDo

	If nCount > 0
		
		cPartAlt := JurUsuario(__CUSERID)

		//Ajusta os contratos
		NX8->(dbSetOrder(1)) //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
		For nI := 1 to Len(aContr)
			If NX8->( dbSeek( xFilial('NX8')+ cPreft +  aContr[nI][3] ))
				RecLock("NX8",.F.)
				NX8->NX8_TS := '1'
				NX8->(msUnlock())
				NX8->(DbCommit())
			Else
				RecLock("NX8",.T.)
				NX8->NX8_FILIAL	:= xFilial("NX8")
				NX8->NX8_CPREFT	:= cPreft
				NX8->NX8_CCLIEN	:= aContr[nI][1]
				NX8->NX8_CLOJA	:= aContr[nI][2]
				NX8->NX8_CCONTR	:= aContr[nI][3]
				NX8->NX8_CJCONT	:= cJContr
				NX8->NX8_TSREV	:= "2"
				NX8->NX8_DSPREV	:= "2"
				NX8->NX8_TABREV	:= "2"
				NX8->NX8_FIXO	:= "2"
				NX8->NX8_FATADC	:= "2"
				NX8->NX8_TS		:= "1"
				NX8->NX8_DESP	:= "2"
				NX8->NX8_LANTAB	:= "2"
				NX8->(MsUnlock())
				NX8->(DbCommit())
			EndIf
		Next nI
		
		RecLock("NX0",.F.)
		NX0->NX0_TS     := '1'
		NX0->NX0_SITUAC := '3'
		NX0->NX0_USRALT := cPartAlt
		NX0->NX0_DTALT	:= date()
		NX0->NX0_VTS	+= nSomaVTs
		NX0->(msUnlock())
		NX0->(DbCommit())
		
		//atualiza o desconto na pré-fatura
		J202ADDESC(aNX1RECNO,"NUE",cMoedaPf,dDtEmitPf)
		
		AEval(aTS, {|x| cTS += x + CRLF})
		J202HIST('99', cPreft, cPartAlt, STR0001+":" + CRLF + cTS, "7") //"Associação de Time Sheet da Pré-Fatura"

	EndIf
	
END TRANSACTION

If nCount == 0
	JurMsgErro(STR0008) // "Nenhum Lançamento Marcado"
EndIf

oBrw202B:GoTop()
oBrw202B:Refresh( .T. )

RestArea( aAreaNX8 )
RestArea( aAreaNX1 )
RestArea( aArea )

Return NIL



//-------------------------------------------------------------------
/*/{Protheus.doc} J202BCntPf
Verifica o contrato para incluir o registro do caso do lançamento.

@Param		cPreFat	Código da Pré-Fatura
@Param		cContr		Contrato da Pré-Fatura
@Param		cJContr	Junção de Contrado da Pré-Fatura
@Param		cClient	Cliente do lançamento
@Param		cLoja		Loja do lançamento
@Param		cCaso		Caso do lançamento
@Param		cTipo		Tipo do lançamento 
						"TS" - TimeSheet,
						"DP" - Despesas,
						"TB" - Tabelado

@Return	aRet		Array com as informaçoes do contrato 
						aRet[1] - Cliente do Contrato
						aRet[2] - Loja do Contrato
						aRet[3] - Código do Contrato
						aRet[4] - Caso do lançamento vinculado ao Contrato

@author Luciano Pereira dos Santos
@since 29/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202BCntPf(cPreFat, cContr, cJContr, cClient, cLoja, cCaso, cTipo)
Local aRet    := {}
Local cCmd    := ''
Local cQryRes := GetNextAlias()
Local lVincTS := SuperGetMv('MV_JVINCTS ',,.T.) //Vinc TS em contrato Fixo
Local aArea   := GetArea()

cCmd := " SELECT NT0.NT0_COD, NT0.NT0_CCLIEN, NT0.NT0_CLOJA "+CRLF
cCmd += " FROM " + RetSqlName('NUT') + " NUT, "+CRLF
cCmd +=      " " + RetSqlName('NT0') + " NT0, "+CRLF
cCmd +=      " " + RetSqlName('NRA') + " NRA  "+CRLF
cCmd +=      " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "+CRLF
cCmd +=        " AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "' "+CRLF
cCmd +=        " AND NRA.NRA_FILIAL = '" + xFilial("NRA") + "' "+CRLF
If !Empty(cContr)
	cCmd +=    " AND NUT.NUT_CCONTR = '" + cContr +"' "+CRLF
ElseIf !Empty(cJContr)
	cCmd +=    " AND NUT.NUT_CCONTR IN ( SELECT	NW3.NW3_CCONTR "+CRLF
	cCmd +=                              " FROM " + RetSqlName("NW3") + " NW3 "+CRLF
	cCmd +=                              " WHERE NW3.NW3_FILIAL = '" + xFilial("NW3") +"' "+CRLF
	cCmd +=                                " AND NW3.NW3_CJCONT = '" + cJContr +"' "+CRLF
	cCmd +=                                " AND NW3.D_E_L_E_T_ = ' ' "+CRLF
	cCmd +=                            ") "+CRLF
EndIf
cCmd +=       " AND NT0.NT0_COD = NUT.NUT_CCONTR "+CRLF
cCmd +=       " AND NT0.NT0_ATIVO  = '1' "+CRLF
cCmd +=       " AND NT0.NT0_CTPHON = NRA.NRA_COD "+CRLF

Do Case
Case cTipo == "TS"
cCmd +=       " AND NT0.NT0_ENCH   = '2' "+CRLF
cCmd +=       " AND (NRA.NRA_COBRAH = '1' "+CRLF
cCmd +=              " OR (NRA.NRA_COBRAF = '1' AND NT0.NT0_FIXEXC = '1') "+CRLF

If lVincTS
	cCmd +=           " OR (NRA.NRA_COBRAF = '1' AND EXISTS ( SELECT NT1.R_E_C_N_O_ " + CRLF
	cCmd +=                                            " FROM " +RetSqlName( 'NT1' )+ "  NT1 " + CRLF
	cCmd +=                                            " WHERE NT1.NT1_FILIAL = '"+ xFilial("NT1") +"' " + CRLF
	cCmd +=                                              " AND NT1.NT1_CCONTR = NT0.NT0_COD " + CRLF
	cCmd +=                                              " AND NT1.NT1_CPREFT = '"+cPreFat+"' " + CRLF
	cCmd +=                                              " AND NT1.D_E_L_E_T_ = ' ' ) ) "+CRLF
Endif

cCmd +=           " ) "+CRLF
Case cTipo == "DP"
	cCmd +=   " AND NT0.NT0_ENCD = '2' " + CRLF
	cCmd +=   " AND NT0.NT0_DESPES = '1' " + CRLF
Case cTipo == "TB"
	cCmd +=   " AND NT0.NT0_ENCT = '2' " + CRLF
	cCmd +=   " AND NT0.NT0_SERTAB = '1' " + CRLF
EndCase
cCmd +=       " AND NUT.NUT_CCLIEN = '" + cClient +"' "+CRLF
cCmd +=       " AND NUT.NUT_CLOJA  = '" + cLoja +"' "+CRLF
cCmd +=       " AND NUT.NUT_CCASO  = '" + cCaso +"' "+CRLF
cCmd +=       " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
cCmd +=       " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
cCmd +=       " AND NRA.D_E_L_E_T_ = ' ' "+CRLF

cCmd := ChangeQuery(cCmd, .F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)

If !(cQryRes)->(Eof())
	aRet :={(cQryRes)->NT0_CCLIEN, (cQryRes)->NT0_CLOJA, (cQryRes)->NT0_COD, cCaso }
EndIf

(cQryRes)->( dbcloseArea() )

RestArea( aArea )

Return aRet


