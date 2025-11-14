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
Function JURA202C( )
Local aTemp       := {}
Local aFields     := {}
Local aOrder      := {}
Local aFldsFilt   := {}
Local aTmpFld     := {}
Local aTmpFilt    := {}
Local cLojaAuto   := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local bseek

Private oBrw202C  := nil
Private TABLANC   := ''

aTemp       := J202Filtro('NVY')
oTmpTable   := aTemp[1]
aTmpFilt    := aTemp[2]
aOrder      := aTemp[3]
aTmpFld     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

If(cLojaAuto == "1")
	AEVAL(aTmpFld  , {|aX| Iif ("NVY_CLOJA " != aX[2],Aadd(aFields  ,aX),)})
	AEVAL(aTmpFilt , {|aX| Iif ("NVY_CLOJA " != aX[1],Aadd(aFldsFilt,aX),)})
Else
	aFields   := aTmpFld
	aFldsFilt := aTmpFilt
EndIf

oBrw202C := FWMarkBrowse():New()
oBrw202C:SetDescription( STR0001 ) //"Associação de Despesas da Pré-Faturas"
oBrw202C:SetAlias( TABLANC )
oBrw202C:SetTemporary( .T. )
oBrw202C:SetFields(aFields)

oBrw202C:oBrowse:SetDBFFilter(.T.)
oBrw202C:oBrowse:SetUseFilter()
//oBrw202C:oBrowse:SetSeek(,aOrder)
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw202C:oBrowse)}
oBrw202C:oBrowse:SetIniWindow({||oBrw202C:oBrowse:oData:SetSeekAction(bseek)})
oBrw202C:oBrowse:SetSeek(.T.,aOrder)


oBrw202C:oBrowse:SetFieldFilter(aFldsFilt)
oBrw202C:oBrowse:bOnStartFilter := Nil

oBrw202C:SetMenuDef( 'JURA202C' )
oBrw202C:SetFieldMark( 'NVY_OK' )
JurSetLeg( oBrw202C, 'NVY' )
JurSetBSize( oBrw202C )
oBrw202C:Activate()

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
Local nPosFil := AT("_FILIAL" ,CINDEX)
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

aAdd( aRotina, { STR0002, 'JA202CASS( oBrw202C )', 0, 3, 0, NIL } ) //"Associar"
//aAdd( aRotina, { STR0011, 'J202CSair()'      , 0, 3, 0, NIL } )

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

Function JA202CASS1( oBrw202C )

	MsgRun(STR0010, ,{|| JA202CASS(oBrw202C) }) // "Associando..."

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202CASS
Inclui as Despeas marcadas na pré-fatura selecionada

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202CASS( oBrw202C )
Local aArea      := GetArea()
Local aAreaNX1   := NX1->(GetArea())
Local aAreaNX8   := NX8->(GetArea())  
Local cMarca     := oBrw202C:Mark()
Local lInverte   := oBrw202C:IsInvert()
Local cPreft     := NX0->NX0_COD
Local nCount     := 0
Local cMoedaPf   := NX0->NX0_CMOEDA
Local dDtEmitPf  := NX0->NX0_DTEMI
Local cContr     := NX0->NX0_CCONTR
Local cJContr    := NX0->NX0_CJCONT
Local cClien     := ""
Local cLoja	     := ""
Local cCPART     := ""
Local aConvLanc  := {}
Local nVTAXA1    := 0
Local nVTAXA2    := 0
Local cFiltTela  := oBrw202C:FWFilter():GetExprADVPL()
Local aContr     := {}
Local nI         := 0
Local aAjustPf   := {}
Local cContAj    := ""
Local lRevisLD   := (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk
Local cPartAlt   := ""
Local aDP        := {}
Local cDP        := ""
Local lJA202IDP  := ExistBlock('JA202IDP')
	
	IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2') .OR. (NX0->NX0_SITUAC == 'D') .OR. (NX0->NX0_SITUAC == 'E'))
		JurMsgErro( STR0009 ) //"Não é permitido associar despesa nessa situação da Pré-Fatura"
		Return Nil
	EndIf

	If !Empty(cFiltTela) // É necessário recolocar o filtro da tela, pois quando é acessado uma rotina por botão o browse remove os filtros!
		(TABLANC)->( dbClearFilter() )
		(TABLANC)->( dbSetFilter( IIf( !Empty( cFiltTela ) , &( ' { || ' + AllTrim( cFiltTela ) + ' } ' ) , '' ), cFiltTela ) )
	EndIf

	(TABLANC)->( dbSetOrder(1) )
	(TABLANC)->( dbgotop() )

	NVY->( dbSetOrder( 1 ) )

	BEGIN TRANSACTION

		While !((TABLANC)->(EOF()))
			If (Iif(lInverte, (TABLANC)->NVY_OK != cMarca, (TABLANC)->NVY_OK == cMarca ) )

				If (NVY->( dbseek( (TABLANC)->NVY_FILIAL+(TABLANC)->NVY_COD ) ) )

					// Verifica cotação das Despesas
					aConvLanc := JA201FConv(cMoedaPf, NVY->NVY_CMOEDA, NVY->NVY_VALOR, "2", dDtEmitPf, "", cPreft )
					nVTAXA1   := aConvLanc[2] // Moeda da condição (DP)
					nVTAXA2   := aConvLanc[3] // Moeda da pré
					
					RecLock("NVY",.F.)
					NVY->NVY_CPREFT    := cPreft
					NVY->NVY_OK        := Iif(lInverte, cMarca, Space(TamSX3("NVY_OK")[1])) // Limpa a marca
					NVY->NVY_COTAC1    := nVTAXA1
					NVY->NVY_COTAC2    := nVTAXA2
					If NVY->(ColumnPos('NVY_COTAC')) > 0 //Proteção
						NVY->NVY_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					If lJA202IDP
						ExecBlock('JA202IDP',.F.,.F.,{cPreft} )
					EndIf

					NVY->(msUnlock())
					NVY->(DbCommit())

					NVZ->(dbSetOrder(1)) //NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC+NVZ_PRECNF+NVZ_CFATUR+NVZ_CESCR+NVZ_CWO
					If !(NVZ->( dbSeek( xFilial( 'NVZ' ) + NVY->NVY_COD+ "1"+ cPreft ) ))
						RecLock("NVZ",.T.)
						NVZ->NVZ_FILIAL    	:= xFilial("NVZ")
						NVZ->NVZ_CDESP		:= NVY->NVY_COD
						NVZ->NVZ_SITUAC		:= "1"
						NVZ->NVZ_PRECNF		:= cPreft
						NVZ->NVZ_CANC       := "2"
						NVZ->NVZ_CODUSR		:= __cUserID
						NVZ->NVZ_CCLIEN		:= NVY->NVY_CCLIEN
						NVZ->NVZ_CLOJA		:= NVY->NVY_CLOJA
						NVZ->NVZ_CCASO		:= NVY->NVY_CCASO
						NVZ->NVZ_DTDESP		:= NVY->NVY_DATA
						NVZ->NVZ_CTPDSP		:= NVY->NVY_CTPDSP
						NVZ->NVZ_CMOEDA		:= NVY->NVY_CMOEDA
						NVZ->NVZ_VALORD		:= NVY->NVY_VALOR
						NVZ->(MsUnlock())
						NVZ->(DbCommit())
					Else
						RecLock("NVZ",.F.)
						NVZ->NVZ_SITUAC		:= "1"
						NVZ->NVZ_CANC			:= "2"
						NVZ->NVZ_CODUSR		:= __cUserID
						NVZ->NVZ_CCLIEN		:= NVY->NVY_CCLIEN
						NVZ->NVZ_CLOJA		:= NVY->NVY_CLOJA
						NVZ->NVZ_CCASO		:= NVY->NVY_CCASO
						NVZ->NVZ_DTDESP		:= NVY->NVY_DATA
						NVZ->NVZ_CTPDSP		:= NVY->NVY_CTPDSP
						NVZ->NVZ_CMOEDA		:= NVY->NVY_CMOEDA
						NVZ->NVZ_VALORD		:= NVY->NVY_VALOR
						NVZ->(MsUnlock())
						NVZ->(DbCommit())
					EndIf

					//Grava na fila de sincronização a alteração
					If !lRevisLD
						J170GRAVA("NVY", xFilial("NVY") + (TABLANC)->NVY_COD, "4")
					EndIf

					nCount++

					//Ajusta os contratos
					If aScan( aContr, { | x | x[4] == NVY->(NVY_CCLIEN+NVY_CLOJA+NVY_CCASO) } ) == 0

						If !Empty(aAjustPf := J202BCntPf(cPreft, cContr, cJContr, NVY->NVY_CCLIEN, NVY->NVY_CLOJA, NVY->NVY_CCASO, "DP"))
							cClien  := aAjustPf[1]
							cloja   := aAjustPf[2]
							cContAj := aAjustPf[3]
						EndIf

						If aScan( aContr, { | x | x[3] == cContAj } ) == 0
							aAdd( aContr, {cClien, cloja, cContAj, NVY->(NVY_CCLIEN+NVY_CLOJA+NVY_CCASO) } )
						EndIf

					EndIf

					NX1->(dbSetOrder(1)) //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
					If !(NX1->( dbSeek( xFilial( 'NX1' )+NVY->(NVY_CPREFT+NVY_CCLIEN+NVY_CLOJA+cContAj+NVY_CCASO) ) ))

						cCPART	:= JurGetDados("NVE", 1, xFilial("NVE") + NVY->(NVY_CCLIEN+NVY_CLOJA+NVY_CCASO) , "NVE_CPART1")

						RecLock("NX1",.T.)
						NX1->NX1_FILIAL    	:= xFilial("NX1")
						NX1->NX1_CPREFT		:= NVY->NVY_CPREFT
						NX1->NX1_CCONTR		:= cContAj
						NX1->NX1_CCLIEN		:= NVY->NVY_CCLIEN
						NX1->NX1_CLOJA		:= NVY->NVY_CLOJA
						NX1->NX1_CCASO		:= NVY->NVY_CCASO
						NX1->NX1_TS			:= "2"
						NX1->NX1_DESP		:= "1"
						NX1->NX1_LANTAB		:= "2"
						NX1->NX1_CPART		:= cCPART
						NX1->NX1_TSREV		:= "2"
						NX1->NX1_DSPREV		:= "2"
						NX1->NX1_TABREV		:= "2"
						NX1->(MsUnlock())
						NX1->(DbCommit())

					Else
						If NX1->NX1_DESP == "2"
							RecLock("NX1",.F.)
							NX1->NX1_DESP	:= "1"
							NX1->NX1_DSPREV	:= "2"
							NX1->(MsUnlock())
							NX1->(DbCommit())
						EndIf
					EndIf
				EndIf

				aAdd(aDP, NVY->NVY_COD)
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
				NX8->NX8_DESP := '1'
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
				NX8->NX8_TS		:= "2"
				NX8->NX8_DESP	:= "1"
				NX8->NX8_LANTAB	:= "2"
				NX8->(MsUnlock())
				NX8->(DbCommit())
			EndIf
		Next nI

		RecLock("NX0",.F.)
		NX0->NX0_DESP   := '1'
		NX0->NX0_SITUAC := '3'
		NX0->NX0_USRALT	:= cPartAlt
		NX0->NX0_DTALT	:= date()
		NX0->(msUnlock())
		NX0->(DbCommit())

		AEval(aDP, {|x| cDP += x + CRLF})
		J202HIST('99', cPreft, cPartAlt, STR0001+":" + CRLF + cDP, "7") //"Associação de Despesas da Pré-Fatura"

	EndIf

	END TRANSACTION

	If nCount == 0
		JurMsgErro(STR0008) // "Nenhum Lançamento Marcado"
	EndIf

	oBrw202C:GoTop()
	oBrw202C:Refresh( .T. )

	RestArea( aAreaNX8 )
	RestArea( aAreaNX1 )
	RestArea( aArea )

Return NIL

