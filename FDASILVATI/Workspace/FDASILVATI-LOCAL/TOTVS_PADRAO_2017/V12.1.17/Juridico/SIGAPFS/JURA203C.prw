#INCLUDE "JURA203C.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203C
Selecionar parcelas fixas para a fila de geração de Fatura.

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203C( cCliente, cLoja, cContrato, cTipHon, cGrClien)
Local aTemp      := {}
Local aFields    := {}
Local aOrder     := {}
Local aFldsFilt  := {}
Local aIndEsp    := {}
Local aTmpFld    := {}
Local aTmpFilt   := {}
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local bseek	
Private oBrw203C := nil
Private TABLANC  := ''

//Inclusão de índice por cliente e loja
Aadd(aIndEsp, {Alltrim(RetTitle("NT1_CCLIEN")) + " + " + Alltrim(RetTitle("NT1_CLOJA"));
				, "NT1_CCLIEN+NT1_CLOJA";
				,( TAMSX3("NT1_CCLIEN")[1] + TAMSX3("NT1_CLOJA")[1] )})

aTemp       := J203Filtro('NT1', aIndEsp, cCliente, cLoja, cContrato, cTipHon, cGrClien)
oTmpTable   := aTemp[1]
aTmpFilt    := aTemp[2]
aOrder      := aTemp[3]
aTmpFld     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

If(cLojaAuto == "1")
	AEVAL(aTmpFld  , {|aX| Iif ("NT1_CLOJA " != aX[2],Aadd(aFields  ,aX),)})
	AEVAL(aTmpFilt , {|aX| Iif ("NT1_CLOJA " != aX[1],Aadd(aFldsFilt,aX),)})
Else
	aFields   := aTmpFld
	aFldsFilt := aTmpFilt
EndIf

oBrw203C := FWMarkBrowse():New()
oBrw203C:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw203C:SetAlias( TABLANC )
oBrw203C:SetTemporary( .T. )
oBrw203C:SetFields(aFields)
oBrw203C:oBrowse:SetDBFFilter(.T.)
oBrw203C:oBrowse:SetUseFilter()
//oBrw203C:oBrowse:SetSeek(,aOrder)
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw203C:oBrowse)}
oBrw203C:oBrowse:SetIniWindow({||oBrw203C:oBrowse:oData:SetSeekAction(bseek)})
oBrw203C:oBrowse:SetSeek(.T.,aOrder)


oBrw203C:oBrowse:SetFieldFilter(aFldsFilt)
oBrw203C:oBrowse:bOnStartFilter := Nil

oBrw203C:SetMenuDef( 'JURA203C' )
oBrw203C:SetFieldMark( 'NT1_OK' )
JurSetLeg( oBrw203C, 'NT1' )
JurSetBSize( oBrw203C )
oBrw203C:Activate()

//Apaga a Tabela temporária
oTmpTable:Delete()

Return NIL
//----------------------------------------------------
// Faz o Seek na tabela
// faz necessario aqui, trocar o seek digitado por
// um com filial, apos isso, restauramos ele para o
// usuario nao perceba a alteração
//----------------------------------------------------

Static Function MySeek(oSeek,oBrowse)
Local xValue  := ""
Local cIndex  := Indexkey()
Local nPosFil := AT("_FILIAL" ,cIndex)
Local cAlias
Local cSaveSeek := oSeek:cSeek
If nPosFil > 0
	cAlias := SubStr(cIndex,1,nPosFil-1)
	oSeek:cSeek := xFilial("NX0") +	oSeek:cSeek
Endif
xValue := oBrowse:oData:Seek(oSeek,oBrowse)
oSeek:cSeek := cSaveSeek
Return xValue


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

aAdd( aRotina, { STR0002, 'JA203CASS( oBrw203C )', 0, 3, 0, NIL } ) //"Associar"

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
Local oModel  := FWLoadModel( 'JURA203C' )
Local oStruct := FWFormStruct( 2, 'NT1' )

JurSetAgrp( 'NT1',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA203C_VIEW', oStruct, 'NT1MASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA203C_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
oMarkUp:SetFieldMark( 'NT1_OK' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NT1MASTER - Dados de Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NT1' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA203C', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NT1MASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
oModel:GetModel( 'NT1MASTER' ):SetDescription( STR0005 ) //"Dados de Time Sheet da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203CASS
Inclui as parcelas de fixo selecionadas na fila de impressão de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203CASS(oBrw203C, lAutomato, cAutoMarca)
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaNT1   := NT1->(GetArea())
Local cMarca     := ''
Local cCmd       := ''
Local cCmd2      := ''
Local cCmd3      := ''
Local cQryRes    := GetNextAlias()
Local cQryRes2   := GetNextAlias()
Local cQryRes3   := GetNextAlias()
Local cFila      := 0
Local aResult    := {}
Local lOk        := .T.
Local lOkFat     := .T.
Local cMsg       := STR0009 //"Erro ao incluir a(s) Fatura(s) :"
Local nValorFix  := 0
Local nVlrCorri  := 0
Local aAreaNT0   := NT0->(GetArea())
Local oModel096  := Nil
Local cFilEsc    := ''
Local aSequen    := {}
Local aCliLojCas := {""}
Local dDtVenc    := CToD( '  /  /  ' )
Local cCond      := ""
Local cCndPgInt  := SuperGetMv('MV_JCPGINT')
Local cCndPgNac  := SuperGetMv('MV_JCPGNAC')
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,01)
Local cMemoErr   := ""
Local cParam     := ""
Local cCondVld   := ""
Local lTransact  := .T.
Local nSaveSX8   := GetSx8Len()  // guarda a quantidade de registro não confirmados antes da emissão
Local dTEmit     := CToD( '  /  /  ' )
Local aApagar    := {}
Local nI         := 0
Local cEscr      := ''
Local aRet       := {}
Local lRefDspFx  := SuperGetMv('MV_JRFDPFX',,"1") == "1"
Local aTemp      := {}
Local oTmpTable  := Nil
Local cTamMarca  := Space(TamSX3("NT1_OK")[1])
Local lVincTs    := SuperGetMv('MV_JVINCTS ',,.T.)
Local nViasCa    := SuperGetMv('MV_JVIASCA',,1)
Local nViasBo    := SuperGetMv('MV_JVIASBO',,1)
Local nViasRe    := SuperGetMv('MV_JVIASRE',,1)

Local lServReinf := (NXA->( FieldPos( "NXA_TPSERV" )) > 0 )

Default lAutomato  := .F.
Default cAutoMarca := ""
Default oBrw203C   := Nil

cMarca  := Iif(!lAutomato, oBrw203C:Mark(), cAutoMarca)
lInvert := Iif(!lAutomato, oBrw203C:IsInvert(), .F.)

aRet := JURA203G( 'FT', Date(), 'FATEMI'  )

If aRet[2] == .T.
	dTEmit := aRet[1]
Else
	lRet := aRet[2]
EndIf

If lRet

	If lAutomato
		aTemp     := J203Filtro('NT1', , , , , , , lAutomato)
		oTmpTable := aTemp[1]
		TABLANC   := oTmpTable:GetAlias()
	EndIf

	(TABLANC)->( dbSetOrder(1) )
	(TABLANC)->( dbGoTop() )
	While !(TABLANC)->( EOF() )
		If (TABLANC)->NT1_OK == Iif(!lInvert, cMarca, cTamMarca)
			aAdd(aSequen, (TABLANC)->NT1_SEQUEN)
		EndIf
		(TABLANC)->( dbSkip() )
	EndDo

	cCmd := " SELECT NT1.NT1_SEQUEN, NT1.NT1_PARC, NT1.NT1_DATAVE, NT1.NT1_VALORA, NT1.NT1_VALORB, "
	cCmd +=        " NT1.NT1_DATAIN, NT1.NT1_DATAFI, NT0.NT0_CCLIEN, NT0.NT0_CLOJA, NT0.NT0_COD, "
	cCmd +=        " NT0.NT0_CESCR, NT0.NT0_CMOE, NT0.NT0_CMOEF, NT1.R_E_C_N_O_ NT1RECNO, "
	cCmd +=        " NT0.NT0_TPCORR, NT0.NT0_DTBASE, NT0.NT0_PERCOR, NT0.NT0_CINDIC, NT0.NT0_CTPHON, NT1.NT1_CCONTR, "
	cCmd +=        " NT0.R_E_C_N_O_ NT0RECNO, NT0.NT0_CALFX, NT0.NT0_CGRPCL, NW3.NW3_CJCONT "
	cCmd +=   " FROM " + RetSqlName( 'NT1' ) + " NT1 "
	cCmd +=   " INNER JOIN " + RetSqlName( 'NT0' ) + " NT0 "
	cCmd +=   " ON (NT0.NT0_FILIAL = '" + xFilial("NT0") + "' "
	cCmd +=       " AND NT0.NT0_SIT = '2' "
	cCmd +=       " AND NT0.NT0_COD = NT1.NT1_CCONTR "
	cCmd +=       " AND NT0.D_E_L_E_T_ = ' ') "
	cCmd +=   " LEFT OUTER JOIN " + RetSqlName( 'NW3' ) + " NW3 "
	cCmd +=   " ON (NW3.NW3_FILIAL = '" + xFilial("NW3") + "' "
	cCmd +=       " AND NW3.NW3_CCONTR = NT1.NT1_CCONTR "
	cCmd +=       " AND NW3.D_E_L_E_T_ = ' ') "
	cCmd +=   " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") + "' "
	cCmd +=     " AND NT1.D_E_L_E_T_ = ' ' "
	cCmd +=     " AND NT1.NT1_SEQUEN IN ('" + AtoC(aSequen, "', '") + "') "
	cCmd +=     " AND NT1.NT1_SITUAC = '1' "

	cCmd := ChangeQuery(cCmd, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)

	oModel096 := FWLoadModel("JURA096")
	(cQryRes)->(dbgoTop())
	While !(cQryRes)->(EOF())

		If JUR96FAIXA((cQryRes)->NT0_CTPHON) //Verifica se é por faixa de faturamento - Quantidade de Casos (Fixo)
			oModel096:SetOperation(MODEL_OPERATION_UPDATE)
			NT0->(DBSeek(xFilial("NT0")+(cQryRes)->NT0_COD))
			oModel096:Activate()

			nValorCalc := J96CalcCDF(oModel096, (cQryRes)->NT1_SEQUEN)
			oModel096:DeActivate()
			//Grava na fila de sincronização
			J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
		EndIf

		(cQryRes)->(dbSkip())
	EndDo

	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())
		While !(cQryRes)->(EOF())
			lOkFat := .T.
			If JA203VLDIN( (cQryRes)->NT0_COD, (cQryRes)->NT1_SEQUEN, 'FX', cMarca )

				BEGIN TRANSACTION

					lTransact  := .T.
					nSaveSX8  := GetSx8Len()

					cCmd2 := " SELECT NX5.NX5_COD, NX5.R_E_C_N_O_  NX5RECNO "
					cCmd2 +=   " FROM "+ RetSqlName( 'NX5' ) + " NX5 "
					cCmd2 +=  " WHERE NX5.D_E_L_E_T_ = ' ' "
					cCmd2 +=    " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
					cCmd2 +=    " AND NX5.NX5_CODUSR <> '"+ __CUSERID +"'      "
					cCmd2 +=    " AND NX5.NX5_CFIXO = '" + (cQryRes)->NT1_SEQUEN + " ' "

					cCmd2 := ChangeQuery(cCmd2, .F.)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
					(cQryRes2)->(dbgoTop())

					While !(cQryRes2)->(EOF())

						NX6->( dbGoTop() )
						While NX6->( dbSeek( xFilial('NX6')+ (cQryRes2)->NX5_COD ) )
							RecLock("NX6", .F.)
							NX6->( dbdelete() )
							NX6->(MsUnlock())
							NX6->(DbCommit())
						EndDo

						While NX7->( dbSeek( xFilial('NX7')+(cQryRes2)->NX5_COD ) )
							RecLock("NX7", .F.)
							NX7->( dbdelete() )
							NX7->(MsUnlock())
							NX7->(DbCommit())
						EndDo

						NX5->( dbGoto( (cQryRes2)->NX5RECNO ) )
						RecLock("NX5", .F.)
						NX5->( dbDelete() )
						NX5->(MsUnlock())
						NX5->(DbCommit())

						(cQryRes2)->(dbSkip())
					EndDo
					(cQryRes2)->( dbCloseArea() )

					If IIf(Empty((cQryRes)->NT0_TPCORR), '1', (cQryRes)->NT0_TPCORR)  == '1'
						nValorFix := (cQryRes)->NT1_VALORB
						NT1->( dbGoto((cQryRes)->NT1RECNO) )
						RecLock("NT1", .F.)
						NT1->NT1_VALORA := nValorFix
						NT1->(MsUnlock())
						NT1->(DbCommit())
						//Grava na fila de sincronização
						J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
					Else

						nValorFix := (cQryRes)->NT1_VALORA
						IF (cQryRes)->NT0_TPCORR == "2" .And. !Empty((cQryRes)->NT0_CINDIC)
							nVlrCorri := JCorrIndic((cQryRes)->NT1_VALORB, ;
								(cQryRes)->NT0_DTBASE, ;
								(cQryRes)->NT1_DATAVE, ;
								(cQryRes)->NT0_PERCOR, ;
								(cQryRes)->NT0_CINDIC, ;
								"V")
							IF !nValorFix == Round(nVlrCorri, 2)
								If ApMsgYesNo(STR0010+(cQryRes)->NT1_CCONTR+STR0011) //"O valor da parcela do contrato "+NT1_CCONTR+
									//"não está atualizado. Deseja fazer a correção?"

									nValorFix := nVlrCorri

									NT1->( dbGoto((cQryRes)->NT1RECNO) )
									RecLock("NT1", .F.)
									NT1->NT1_VALORA := nVlrCorri
									NT1->NT1_DATAAT := Date()
									NT1->(MsUnlock())
									NT1->(DbCommit())
									//Grava na fila de sincronização
									J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")

								EndIF
							EndIF
						EndIf

					EndIf

					cFila   := JurGetNum('NX5', 'NX5_COD')

					RecLock("NX5", .T.)
					NX5->NX5_FILIAL := xFilial('NX5')
					NX5->NX5_COD    := cFila
					NX5->NX5_CPREFT := ''
					NX5->NX5_CFIXO  := (cQryRes)->NT1_SEQUEN
					NX5->NX5_CFATAD := ''
					NX5->NX5_CCLIEN := (cQryRes)->NT0_CCLIEN
					NX5->NX5_CLOJA  := (cQryRes)->NT0_CLOJA
					NX5->NX5_CCONTR := (cQryRes)->NT0_COD
					NX5->NX5_CJCONT := ''
					NX5->NX5_NPARC  := (cQryRes)->NT1_PARC
					NX5->NX5_DESCH  := 0
					NX5->NX5_CODUSR := __CUSERID
					NX5->NX5_FATADC := '2'
					NX5->NX5_VLFIXH := nValorFix
					NX5->NX5_VLFIXD := 0
					NX5->NX5_CESCR  := (cQryRes)->NT0_CESCR
					NX5->NX5_CMOEFT := (cQryRes)->NT0_CMOE
					NX5->NX5_DTLRES := ctod ('  /  /  ') //Data limite resp da minuta
					NX5->NX5_CALDIS := '1'
					NX5->NX5_TS     := Iif(lVincTs,'1','2')
					NX5->NX5_DES    := '2'
					NX5->NX5_TAB    := '2'
					NX5->NX5_FIXO   := '1'
					NX5->NX5_DSPFIX := '1' //Indica se as despesas são vinculadas as parcelas fixas na emissão direta pela fila, por padrão, Sim
					NX5->NX5_DREFIH := sTod( (cQryRes)->NT1_DATAIN )
					NX5->NX5_DREFFH := sTod( (cQryRes)->NT1_DATAFI )
					NX5->NX5_DREFID := IIf(lRefDspFx, sTod( (cQryRes)->NT1_DATAIN ), StoD('19000101'))
					NX5->NX5_DREFFD := IIf(lRefDspFx, sTod( (cQryRes)->NT1_DATAFI ), dDatabase)
					NX5->NX5_DREFIT := ctod ('  /  /  ')
					NX5->NX5_DREFFT := ctod ('  /  /  ')
					NX5->NX5_TEXFAT := ' '
					NX5->NX5_QVIAC  := nViasCa
					NX5->NX5_QVIAB  := nViasBo
					NX5->NX5_QVIAR  := nViasRe
					NX5->NX5_VLFATH := nValorFix
					NX5->NX5_VLFATD := 0
					NX5->NX5_PDESCH := 0
					NX5->NX5_CGRPCL := (cQryRes)->NT0_CGRPCL
					If lServReinf
						If Empty((cQryRes)->NW3_CJCONT)
							NX5->NX5_TPSERV := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT1_CCONTR, "NT0_TPSERV")
						Else
							NX5->NX5_TPSERV := JurGetDados("NW2", 1, xFilial("NW2") + (cQryRes)->NW3_CJCONT, "NW2_TPSERV")							
						EndIf
					EndIf

					NX5->(MsUnlock())
					NX5->(DbCommit())

					//Cotação dos Lançamentos
					JA203COTLC(cFila, lVincTs,  NX5->NX5_DES == '1', NX5->NX5_TAB == '1', ;
								(cQryRes)->NT0_COD, (cQryRes)->NT0_CCLIEN, (cQryRes)->NT0_CLOJA,;
								stod((cQryRes)->NT1_DATAIN), stod((cQryRes)->NT1_DATAFI), (cQryRes)->NT0_CMOE )

					cCmd2 := " SELECT NUT.NUT_CCONTR, NUT.NUT_CCLIEN, NUT.NUT_CLOJA, NUT.NUT_CCASO "
					cCmd2 += " FROM "+ RetSqlName( 'NUT' ) + " NUT "
					cCmd2 += " WHERE NUT.D_E_L_E_T_ = ' ' "
					cCmd2 +=   " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "
					cCmd2 +=   " AND NUT.NUT_CCONTR = '" + (cQryRes)->NT0_COD + "' "

					cCmd2 := ChangeQuery(cCmd2, .F.)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
					(cQryRes2)->(dbgoTop())

					While !(cQryRes2)->(EOF())
						IF !JurIN((cQryRes2)->NUT_CCLIEN+(cQryRes2)->NUT_CLOJA+(cQryRes2)->NUT_CCASO, aCliLojCas)
							RecLock("NX7", .T.)
							NX7->NX7_FILIAL := xFilial("NX7")
							NX7->NX7_CFILA  := cFila
							NX7->NX7_CCLIEN := (cQryRes2)->NUT_CCLIEN
							NX7->NX7_CLOJA  := (cQryRes2)->NUT_CLOJA
							NX7->NX7_CCASO  := (cQryRes2)->NUT_CCASO
							NX7->(MsUnlock())
							NX7->(DbCommit())

							aAdd(aCliLojCas, (cQryRes2)->NUT_CCLIEN+(cQryRes2)->NUT_CLOJA+(cQryRes2)->NUT_CCASO)
						EndIf
						(cQryRes2)->(dbSkip())
					EndDo
					(cQryRes2)->( dbCloseArea() )

					cCmd3 := " SELECT NXP.NXP_CLIPG, NXP.NXP_LOJAPG, NXP.NXP_PERCEN, NXP.NXP_DESPAD, NXP.NXP_CCONT, "+CRLF
					cCmd3 +=        " NXP.NXP_FPAGTO, NXP.NXP_CCDPGT, NXP.NXP_CBANCO, NXP.NXP_CAGENC, NXP.NXP_CCONTA, "+CRLF
					cCmd3 +=        " NXP.NXP_CMOE, NXP.NXP_CRELAT, NXP.NXP_CCARTA, NXP.NXP_CIDIO, NXP.NXP_CIDIO2 "+CRLF
					cCmd3 +=  " FROM "+ RetSqlName('NXP') + " NXP "+CRLF
					cCmd3 +=    " WHERE NXP.NXP_FILIAL = '" + xFilial("NXP") + "' "+CRLF
					If Empty((cQryRes)->NW3_CJCONT)
						cCmd3 +=    " AND NXP.NXP_CCONTR = '" + (cQryRes)->NT0_COD + "' "+CRLF
					Else
						cCmd3 +=    " AND NXP.NXP_CJCONT = '" + (cQryRes)->NW3_CJCONT + "' "+CRLF
					EndIf
					//Não inclui os pagadores já faturados
					cCmd3 +=    " AND NOT EXISTS ( SELECT NXA.R_E_C_N_O_ "+CRLF
					cCmd3 +=                      " FROM "+RetSqlname('NXA')+" NXA "+CRLF
					cCmd3 +=                      " LEFT OUTER JOIN "+RetSqlname('NUF')+" NUF " + CRLF
					cCmd3 +=                      " ON ( NUF.NUF_FILIAL = '" +xFilial("NUF")+"' " + CRLF
					cCmd3 +=                        " AND NXA.NXA_COD = NUF.NUF_CFATU " + CRLF
					cCmd3 +=                        " AND NXA.NXA_CESCR = NUF.NUF_CESCR " + CRLF
					cCmd3 +=                        " AND NUF.D_E_L_E_T_ = ' ') " + CRLF
					cCmd3 +=                      " WHERE NXA.NXA_FILIAL = '" +xFilial("NXA")+"' "+CRLF
					cCmd3 +=                        " AND NXA.NXA_CFIXO = '" + (cQryRes)->NT1_SEQUEN + "' "+CRLF
					cCmd3 +=                        " AND (NXA.NXA_SITUAC = '1' " + CRLF
					cCmd3 +=                         " OR (NXA_SITUAC = '2' AND NUF.NUF_SITUAC = '1' ) ) " + CRLF  //Fatura de Wo Ativo
					cCmd3 +=                        " AND NXA.NXA_TIPO = 'FT' "+CRLF
					cCmd3 +=                        " AND NXA.NXA_CLIPG = NXP.NXP_CLIPG "+CRLF
					cCmd3 +=                        " AND NXA.NXA_LOJPG = NXP.NXP_LOJAPG "+CRLF
					cCmd3 +=                        " AND NXA.D_E_L_E_T_ = ' ') "+CRLF
					cCmd3 +=    " AND NXP.D_E_L_E_T_ = ' ' "+CRLF

					cCmd3 := ChangeQuery(cCmd3, .F.)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd3),cQryRes3,.T.,.T.)

					nPercCnt := 0

					(cQryRes3)->(dbEVal( { || nPercCnt += (cQryRes3)->NXP_PERCEN} ,, { || !EOF() } ))
					(cQryRes3)->(dbgoTop())

					If nPercCnt > 0 //Não tem nenhum pagador sem fatura ativa para faturar
						cEscr   := JurGetDados('NT0',1,xFilial('NT0')+(cQryRes)->NT0_COD,'NT0_CESCR' )
						cFilEsc := JurGetDados('NS7',1,xFilial('NS7')+cEscr    ,'NS7_CFILIA' )

						nPercFat := J203CFTPAG((cQryRes)->NT1_SEQUEN, cFila) //Inclui os pagadores já faturados na fila

						nFator := nPercCnt/nPercFat //Fator de Ajuste do percentual dos pagadores em relação as faturas ativas

						If nFator != 1 //vai haver a correção dos percentuais
							cMemoErr += (STR0016 + (cQryRes)->NT0_COD +CRLF +; //### "Contrato: "
							STR0014 + (cQryRes)->NT1_SEQUEN + CRLF +; //### "Parcela de Fixo: "
							STR0018 + CRLF +; //### "Percentuais de rateio de pagadores com faturas ativas só poderão ser alterados se suas faturas forem canceladas."
							I18N(STR0019 , {alltrim(str(nPercFat)) }) + CRLF +; //### "Os percentuais dos pagadores foram ajustados proporcionalmente conforme o percentual de #1%, disponível para emitir. Verifique o rateio na fila de emissão."
							Replicate('-',85) + CRLF )
						EndIf

						While !(cQryRes3)->(EOF())

							If Empty((cQryRes3)->NXP_CCDPGT)
								If (cQryRes3)->NXP_CMOE == cMoedaNac
									cCond  := cCndPgNac
									cParam := 'MV_JCPGNAC'
								Else
									cCond  := cCndPgInt
									cParam := 'MV_JCPGINT'
								EndIf

								cCondVld := JurGetDados("SE4",1,Xfilial("SE4")+cCond,"E4_CODIGO")

								If Empty(cCondVld)
									cMemoErr +=  (STR0016 + (cQryRes)->NT0_COD    +CRLF +; //### "Contrato: "
													STR0014 + (cQryRes)->NT1_SEQUEN +CRLF +; //### "Parcela de Fixo: "
													STR0012 + cParam + STR0013 +CRLF +;      //### "A condição de pagamento usada no parametro "+ cParam + ### " não é válida!"
													Replicate('-',85) + CRLF )
									lTransact := .F.
								EndIf

							Else
								cCond := (cQryRes3)->NXP_CCDPGT
							EndIf

							dDtVenc := J203VENCLI(cCond, (cQryRes3)->NXP_CMOE, sTod( (cQryRes)->NT1_DATAVE ))

							RecLock("NXG", .T.)
							NXG->NXG_FILIAL := xFilial("NXG")
							NXG->NXG_COD    := JurGetNum('NXG', 'NXG_COD')
							NXG->NXG_CPREFT := ""
							NXG->NXG_CFIXO  := (cQryRes)->NT1_SEQUEN
							NXG->NXG_CFATAD := ""
							NXG->NXG_FILA   := cFila
							NXG->NXG_CLIPG  := (cQryRes3)->NXP_CLIPG
							NXG->NXG_LOJAPG := (cQryRes3)->NXP_LOJAPG
							NXG->NXG_PERCEN := (cQryRes3)->NXP_PERCEN / nFator
							NXG->NXG_DESPAD := (cQryRes3)->NXP_DESPAD
							NXG->NXG_CCONT  := (cQryRes3)->NXP_CCONT
							NXG->NXG_FPAGTO := (cQryRes3)->NXP_FPAGTO
							NXG->NXG_CCDPGT := (cQryRes3)->NXP_CCDPGT
							NXG->NXG_CBANCO := (cQryRes3)->NXP_CBANCO
							NXG->NXG_CAGENC := (cQryRes3)->NXP_CAGENC
							NXG->NXG_CCONTA := (cQryRes3)->NXP_CCONTA
							NXG->NXG_CMOE   := (cQryRes3)->NXP_CMOE
							NXG->NXG_CRELAT := (cQryRes3)->NXP_CRELAT
							NXG->NXG_CCARTA := (cQryRes3)->NXP_CCARTA
							NXG->NXG_CIDIO  := (cQryRes3)->NXP_CIDIO
							NXG->NXG_CIDIO2 := (cQryRes3)->NXP_CIDIO2
							NXG->NXG_DTVENC := dDtVenc
							NXG->NXG_CCDPGT := cCond

							NXG->(MsUnlock())
							NXG->(DbCommit())

							IF (cQryRes)->NT0_CMOE <> (cQryRes3)->NXP_CMOE	//Moeda das Despeas diferente da fatura
								aResult:= JA201FConv((cQryRes)->NT0_CMOE, (cQryRes3)->NXP_CMOE, nValorFix, "1", dTEmit, "", (cQryRes)->NT0_COD, cFilEsc )

								If Empty(aResult)
									lOkFat := .F.
									lOk := .F.
								Else
									If !(NX6->( dbSeek( xFilial('NX6') + cFila + (cQryRes3)->NXP_CMOE ) ))
										RecLock("NX6", .T.)
										NX6->NX6_FILIAL := xFilial('NX6')
										NX6->NX6_CFILA  := cFila
										NX6->NX6_CMOEDA := (cQryRes3)->NXP_CMOE
										NX6->NX6_COTAC1 := aResult[2]
										NX6->NX6_ORIGEM := "1" //Cotação com origem do pagador.
										NX6->(MsUnlock())
										NX6->(DbCommit())
									Endif

								EndIf
							EndIf

							(cQryRes3)->(dbSkip())
						EndDo
						(cQryRes3)->( dbCloseArea() )

						IF (cQryRes)->NT0_CMOE <> (cQryRes)->NT0_CMOEF	//Moeda das Despeas diferente da fatura
							aResult:= JA201FConv((cQryRes)->NT0_CMOE, (cQryRes)->NT0_CMOEF, nValorFix, "1", dTEmit, "", (cQryRes)->NT0_COD, cFilEsc )

							If Empty(aResult)
								lOkFat := .F.
								lOk := .F.
							Else
								If !(NX6->( dbSeek( xFilial('NX6') + cFila + (cQryRes)->NT0_CMOEF ) ))
									RecLock("NX6", .T.)
									NX6->NX6_FILIAL := xFilial('NX6')
									NX6->NX6_CFILA  := cFila
									NX6->NX6_CMOEDA := (cQryRes)->NT0_CMOEF
									NX6->NX6_COTAC1 := aResult[2]
									NX6->NX6_ORIGEM := "2" //Cotação com origem do lançamento.
									NX6->(MsUnlock())
									NX6->(DbCommit())

									RecLock("NX5", .F.)
									NX5->NX5_VLFIXH := aResult[1] // Converter NVV_CMOE1 na moeda da Fatura
									NX5->NX5_VLFATH := aResult[1] // Converter NVV_CMOE1 na moeda da Fatura
									NX5->(MsUnlock())
									NX5->(DbCommit())
								EndIf
							EndIf
						EndIf

						//Se ocorreu algum erro, exclui a pré e as cotações da fila
						if !lOkFat
							NX6->( dbGoTop() )
							While NX6->( dbSeek( xFilial('NX6')+cFila ) )
								RecLock("NX6", .F.)
								NX6->( dbdelete() )
								NX6->(MsUnlock())
								NX6->(DbCommit())
							EndDo
							While NX7->( dbSeek( xFilial('NX7')+cFila ) )
								RecLock("NX7", .F.)
								NX7->( dbdelete() )
								NX7->(MsUnlock())
								NX7->(DbCommit())
							EndDo
							RecLock("NX5", .F.)
							NX5->( dbdelete() )
							NX5->(MsUnlock())
							NX5->(DbCommit())
						Else
							aAdd(aApagar, (cQryRes)->NT1_SEQUEN)
						EndIF

					Else

						nPercFat := J203CFTPAG((cQryRes)->NT1_SEQUEN, cFila, .F.) //Verifica o percentual residual da parcela.

						cMemoErr += (STR0016 + (cQryRes)->NT0_COD +CRLF +; //### "Contrato: "
						STR0014 + (cQryRes)->NT1_SEQUEN + CRLF +; //### "Parcela de Fixo: "
						I18N(STR0017 , {alltrim(str(nPercFat)) }) + CRLF +; //### "Existe um percentual de #1% que pode ser faturado, mas não foi localizado nenhum pagador sem fatura ativa para emitir."
						STR0018 +CRLF +; //### "Percentuais de rateio de pagadores com faturas ativas só poderão ser alterados se suas faturas forem canceladas."
						Replicate('-',85) + CRLF )
						lTransact := .F.
					EndIf

					RestArea(aArea)
					If lTransact
						While GetSX8Len() > nSaveSX8
							ConfirmSX8()
						EndDo
					Else
						While (GetSx8Len() > nSaveSX8)  //Libera os registros usados na transação
							RollBackSX8()
						EndDo
						DisarmTransaction()
						Break
					EndIf

				END TRANSACTION

			EndIF //Validação
			(cQryRes)->(dbSkip())
		EndDo

		If !lOk
			cMsg += cMemoErr
		EndIf

		If !Empty(cMemoErr)
			JurErrLog(cMsg, STR0015) //"Fila de Emissão de Fatura"
		EndIf

		(cQryRes)->( dbCloseArea() )

		MSUnlockAll()

	EndIf

	For nI := 1 to len(aApagar)
		(TABLANC)->( dbGoTop() )
		(TABLANC)->(DBSetOrder(1) ) //NT1_FILIAL+NT1_SEQUEN
		If (TABLANC)->( dbSeek(xFilial("NT1")+ aApagar[nI] ) ) .And. (TABLANC)->NT1_OK == Iif(!lInvert, cMarca, cTamMarca)
			RecLock( TABLANC, .F. )
			(TABLANC)->( dbDelete() )
			(TABLANC)->(MsUnLock())
		EndIf
	Next nI

	If lAutomato
		oTmpTable:Delete()
	EndIf

EndIf

If !lAutomato
	oBrw203C:Refresh( .T. )
	oBrw203C:GoTop()
EndIf

RestArea(aAreaNT0)
RestArea(aAreaNT1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203CFTPAG()
Rotina para recompor os pagadores de faturas multipayers da

@Param	cCodPre  Fatura de Pré-fatura a ser analisada
@Param	cTipo	FT - Fatura , MF - Minuta de fatura, MP - Minuta de Pré-fatura
@Param	cFixo	Fatura de Fixo à ser analisada
@Param	cFatAd	Fatura de fatura adicional à ser analisada

@return  lRet   - .T. se existir faturas; .F. se não existir faturas

@author Luciano Pereira dos Santos
@since 26/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CFTPAG(cFixo, cFila, lGrava)
Local aArea    := GetArea()
Local aAreaNXG := NXG->(GetArea())
Local aPagFat  := {}
Local nI       := 0
Local nPerFat  := 100

Default lGrava := .T.

If !Empty(cFixo)
	cQuery := " SELECT NXA.NXA_CESCR, NXA.NXA_COD, NXA.NXA_PERFAT, (NXA.NXA_VLDSCP*100/NXA.NXA_VLFATH) NXA_DESPAD, "+CRLF
	cQuery +=        " NXA.NXA_CLIPG, NXA.NXA_LOJPG, NXA.NXA_CCONT, NXA.NXA_FPAGTO, NXA.NXA_CCDPGT, NXA.NXA_CBANCO, "+CRLF
	cQuery +=        " NXA.NXA_CAGENC, NXA.NXA_CCONTA, NXA.NXA_CMOEDA, NXA.NXA_TPREL, NXA.NXA_CCARTA, NXA.NXA_CIDIO, "+CRLF
	cQuery +=        " NXA.NXA_CIDIO2, NXA.NXA_DTVENC "+CRLF
	cQuery +=     " FROM "+RetSqlname('NXA')+" NXA "+CRLF
	cQuery +=     " LEFT OUTER JOIN "+RetSqlname('NUF')+" NUF " + CRLF
	cQuery +=     " ON ( NUF.NUF_FILIAL = '" +xFilial("NUF")+"' " + CRLF
	cQuery +=            " AND NXA.NXA_COD = NUF.NUF_CFATU " + CRLF
	cQuery +=            " AND NXA.NXA_CESCR = NUF.NUF_CESCR " + CRLF
	cQuery +=            " AND NUF.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=     " WHERE NXA.NXA_FILIAL = '" +xFilial("NXA")+"' "+CRLF
	cQuery +=         " AND NXA.NXA_CFIXO = '" + cFixo + "' "+CRLF
	cQuery +=         " AND (NXA.NXA_SITUAC = '1' " + CRLF
	cQuery +=          " OR (NXA_SITUAC = '2' AND NUF.NUF_SITUAC = '1' ) ) " + CRLF  //Fatura de Wo Ativo
	cQuery +=         " AND NXA.NXA_TIPO = 'FT' "+CRLF
	cQuery +=         " AND NXA.D_E_L_E_T_ = ' ' "+CRLF

	aPagFat := JurSQL(cQuery,{'NXA_CESCR', 'NXA_COD', 'NXA_PERFAT', 'NXA_DESPAD',;
									'NXA_CLIPG', 'NXA_LOJPG', 'NXA_CCONT' , 'NXA_FPAGTO' , 'NXA_CCDPGT', 'NXA_CBANCO' ,;
									'NXA_CAGENC', 'NXA_CCONTA', 'NXA_CMOEDA', 'NXA_TPREL' , 'NXA_CCARTA' , 'NXA_CIDIO' ,;
									'NXA_CIDIO2', 'NXA_DTVENC' })

	For nI := 1 To Len(aPagFat)
		If lGrava
			RecLock("NXG", .T.)
			NXG->NXG_FILIAL := xFilial("NXG")
			NXG->NXG_COD    := JurGetNum('NXG', 'NXG_COD')
			NXG->NXG_CFIXO  := cFixo
			NXG->NXG_FILA   := cFila
			NXG->NXG_CESCR  := aPagFat[nI][1]
			NXG->NXG_CFATUR := aPagFat[nI][2]
			NXG->NXG_PERCEN := aPagFat[nI][3]
			NXG->NXG_DESPAD := aPagFat[nI][4]
			NXG->NXG_CLIPG  := aPagFat[nI][5]
			NXG->NXG_LOJAPG := aPagFat[nI][6]
			NXG->NXG_CCONT  := aPagFat[nI][7]
			NXG->NXG_FPAGTO := aPagFat[nI][8]
			NXG->NXG_CCDPGT := aPagFat[nI][9]
			NXG->NXG_CBANCO := aPagFat[nI][10]
			NXG->NXG_CAGENC := aPagFat[nI][11]
			NXG->NXG_CCONTA := aPagFat[nI][12]
			NXG->NXG_CMOE   := aPagFat[nI][13]
			NXG->NXG_CRELAT := aPagFat[nI][14]
			NXG->NXG_CCARTA := aPagFat[nI][15]
			NXG->NXG_CIDIO  := aPagFat[nI][16]
			NXG->NXG_CIDIO2 := aPagFat[nI][17]
			NXG->NXG_DTVENC := StoD(aPagFat[nI][18])
			NXG->(MsUnlock())
			NXG->(DbCommit())
		EndIf
		nPerFat -= aPagFat[nI][3]

	Next nI

EndIf

RestArea(aAreaNXG)
RestArea( aArea )

Return nPerFat

