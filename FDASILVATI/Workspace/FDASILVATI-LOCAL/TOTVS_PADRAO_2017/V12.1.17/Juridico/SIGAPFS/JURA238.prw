#INCLUDE "JURA238.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA238
Cadastro de Rateio

@author Jorge Luis Branco Martins Junior
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA238()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) //"Cadastro de Rateio"
oBrowse:SetAlias("OH6")
oBrowse:SetLocate()
JurSetLeg( oBrowse, "OH6" )
JurSetBSize( oBrowse )
oBrowse:Activate()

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
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Jorge Luis Branco Martins Junior
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0003, "J238VIEW(1)"    , 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0004, "J238VIEW(3)"    , 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0005, "J238VIEW(4)"    , 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0006, "J238VIEW(5)"    , 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { STR0007, "VIEWDEF.JURA238", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Rateio.

@author Jorge Luis Branco Martins Junior
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := FwLoadModel( "JURA238" )
Local oStructOH6 := Nil
Local oStructOH7 := Nil
Local oStructOH8 := Nil
Local oView      := Nil
Local cTipo      := Iif(!INCLUI, OH6->OH6_TIPO, '')
Local cCamposOH7 := "OH7_CODRAT|OH7_CODDET|OH7_CPARTI|"
Local cCamposOH8 := "OH8_CODRAT|OH8_CODDET|OH8_CPARTI|"

Do Case
	Case cTipo == '1' //Escritório
		cCamposOH7 += "OH7_CCCUST|OH7_DCCUST|OH7_SIGLA|OH7_DPARTI"
		cCamposOH8 += "OH8_CCCUST|OH8_DCCUST|OH8_SIGLA|OH8_DPARTI"
	Case cTipo == '2' //Centro de Custo
		cCamposOH7 += "OH7_SIGLA|OH7_DPARTI"
		cCamposOH8 += "OH8_SIGLA|OH8_DPARTI"
	Case cTipo == '3' //Participante
		cCamposOH7 += "OH7_CCCUST|OH7_DCCUST|OH7_CESCRI|OH7_DESCRI"
		cCamposOH8 += "OH8_CCCUST|OH8_DCCUST|OH8_CESCRI|OH8_DESCRI"
EndCase

oStructOH6 := FWFormStruct( 2, "OH6" )
oStructOH7 := FWFormStruct( 2, "OH7", {|x| !AllTrim(x) $ cCamposOH7}) // Bloco para remover os campos da estrutura conforme o tipo
oStructOH8 := FWFormStruct( 2, "OH8", {|x| !AllTrim(x) $ cCamposOH8}) // Bloco para remover os campos da estrutura conforme o tipo

JurSetAgrp( 'OH6',, oStructOH6 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0001 ) //"Cadastro de Rateio"

oView:AddField( "JURA238_OH6", oStructOH6, "OH6MASTER" )
oView:AddGrid(  "JURA238_OH7", oStructOH7, "OH7DETAIL" )
oView:AddGrid(  "JURA238_OH8", oStructOH8, "OH8DETAIL" )

oView:CreateHorizontalBox( "FORM_OH6", 10 )
oView:CreateHorizontalBox( "FORM_OH7", 45 )
oView:CreateHorizontalBox( "FORM_OH8", 45 )

oView:SetOwnerView( "OH6MASTER", "FORM_OH6" )
oView:SetOwnerView( "OH7DETAIL", "FORM_OH7" )
oView:SetOwnerView( "OH8DETAIL", "FORM_OH8" )

oView:AddIncrementField( "OH7DETAIL", "OH7_CODDET" )
oView:AddIncrementField( "OH8DETAIL", "OH8_CODDET" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

oView:EnableTitleView( "JURA238_OH7" )
oView:EnableTitleView( "JURA238_OH8" )

Return oView
	
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Rateio.

@author Jorge Luis Branco Martins Junior
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructOH6 := Nil
Local oStructOH7 := Nil
Local oStructOH8 := Nil
Local oModel     := Nil
Local oCommit    := JA238COMMIT():New()

oStructOH6 := FWFormStruct(1,"OH6")
oStructOH7 := FWFormStruct(1,"OH7")
oStructOH8 := FWFormStruct(1,"OH8")

oModel:= MpFormModel():New( "JURA238", /*Pre-Validacao*/, {|oModel| J238TOK(oModel)} /*Pos-Validacao*/, /*Commit*/ )
oModel:SetDescription( STR0001 ) //"Cadastro de Rateio"

oModel:AddFields( "OH6MASTER", /*cOwner*/, oStructOH6,/*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:GetModel( "OH6MASTER" ):SetDescription( STR0001 ) //"Cadastro de Rateio"

// OH7 - Localização 2º Nivel
oModel:AddGrid( "OH7DETAIL", "OH6MASTER" /*cOwner*/, oStructOH7, /*bLinePre*/,  {|oX| J238VLDOH7(oX)} /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "OH7DETAIL" ):SetDescription( STR0008 ) //"Detalhe do Rateio"
oModel:SetRelation( "OH7DETAIL", { { "OH7_FILIAL", "XFILIAL('OH7')" }, { "OH7_CODRAT", "OH6_CODIGO" } }, OH7->( IndexKey( 1 ) ) )

// OH8 - Localização 3º Nivel
oModel:AddGrid( "OH8DETAIL", "OH6MASTER" /*cOwner*/, oStructOH8, /*bLinePre*/, {|oX| J238VLDOH8(oX)} /*bLinePost*/,/*bPre*/, /*bPost*/, { |oGrid| LoadOH8(oGrid) } )
oModel:GetModel( "OH8DETAIL"  ):SetDescription( STR0009 ) //"Histórico do Detalhe do Rateio"
oModel:SetRelation( "OH8DETAIL", { { "OH8_FILIAL", "XFILIAL('OH8')" }, { "OH8_CODRAT", "OH6_CODIGO" } }, "OH8_FILIAL+OH8_CODRAT+OH8_AMINI" )

oModel:GetModel( "OH7DETAIL" ):SetUniqueLine( { "OH7_CESCRI", "OH7_CCCUST", "OH7_SIGLA" } )
oModel:GetModel( "OH8DETAIL" ):SetUniqueLine( { "OH8_AMINI", "OH8_CESCRI", "OH8_CCCUST", "OH8_SIGLA" } )

oModel:SetOptional( "OH8DETAIL" , .T. )

JurSetRules( oModel, 'OH6MASTER',, 'OH6' )
JurSetRules( oModel, 'OH7DETAIL',, 'OH7' )
JurSetRules( oModel, 'OH8DETAIL',, 'OH8' )

oModel:SetOnDemand()

oModel:InstallEvent("JA238COMMIT", /*cOwner*/, oCommit)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J238VLDOH7
Pós validação da linha do grid OH7 - Detalhe

@param oGrid Grid de detalhes a ser validado

@author Jorge Luis Branco Martins Junior
@since 27/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238VLDOH7(oGrid)
Local lRet := .T.
	
	//Validação do tipo de rateio preenchido no Detalhe
	Iif (lRet, lRet := J238VldTipo(oGrid, "OH7"), )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238VLDOH8
Pós validação da linha do grid OH8 - Histórico

@param oGrid Grid de histórico a ser validado

@author bruno.ritter
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238VLDOH8(oGrid)
Local lRet := .T.

	//Validação das datas Inicial e Final
	lRet := JHistValid(oGrid)

	//Validação do tipo de rateio preenchido no histórico
	Iif (lRet, lRet := J238VldTipo(oGrid, "OH8"), )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238VldTipo
Valida se linha atual do grid (OH7 - Detalhe ou OH8 - Histórico) 
está preenchida com o Tipo de Rateio correto.

@param oGrid Grid (Detalhes ou histórico) a ser validado
@param cTab  Tabela que faz referência ao Grid indicado

@author bruno.ritter
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238VldTipo(oGrid, cTab)
Local lRet       := .T.
Local oModel     := FwModelActive()
Local cTipoModel := oModel:GetValue("OH6MASTER", "OH6_TIPO")
Local lVzoEscrit := Empty(oGrid:GetValue(cTab + "_CESCRI"))
Local lVzoCCusto := Empty(oGrid:GetValue(cTab + "_CCCUST"))
Local lVzoPartic := Empty(oGrid:GetValue(cTab + "_SIGLA"))
Local cTitleEsc  := AllTrim(RetTitle(cTab + "_CESCRI"))
Local cTitleCus  := AllTrim(RetTitle(cTab + "_CCCUST"))
Local cTitlePar  := AllTrim(RetTitle(cTab + "_SIGLA"))

	If oGrid:IsUpdated() .And. !oGrid:IsDeleted()
		Do Case
			Case cTipoModel == "1" //Escritório
				If lVzoEscrit 
					lRet := .F.
					JurMsgErro( i18n(STR0013, {cTitleEsc}),,; //"O campo '#1' é obrigatório."
								i18n(STR0014, {cTitleEsc})) //"Informe um valor para o campo '#1'."
				EndIf

			Case cTipoModel == "2" //Centro de Custo
				If lVzoEscrit 
					lRet := .F.
					JurMsgErro( i18n(STR0013, {cTitleEsc}),,; //"O campo '#1' é obrigatório."
								i18n(STR0014, {cTitleEsc})) //"Informe um valor para o campo '#1'."
				EndIf

				If lRet .And. lVzoCCusto 
					lRet := .F.
					JurMsgErro( i18n(STR0013, {cTitleCus}),,; //"O campo '#1' é obrigatório."
								i18n(STR0014, {cTitleCus})) //"Informe um valor para o campo '#1'."
				EndIf

			Case cTipoModel == "3" //Participante
				If lVzoPartic 
					lRet := .F.
					JurMsgErro( i18n(STR0013, {cTitlePar}),,; //"O campo '#1' é obrigatório."
								i18n(STR0014, {cTitlePar})) //"Informe um valor para o campo '#1'."
				EndIf

		EndCase
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238PerOH8
Valida a soma dos percentuais por período na grid OH8 - Histórico.

@param oModel Modelo de Dados em que se encontra o grid OH8 - Histórico

@author bruno.ritter
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238PerOH8(oModel)
Local lRet      := .T.
Local aPeriodo  := {}
Local aPerIni   := {}
Local aPerFim   := {}
Local nI        := 0
Local nPos      := 0
Local nPosIni   := 0
Local nPosFim   := 0
Local nQtdPerio := 0
Local oGrid     := oModel:GetModel("OH8DETAIL")
Local nQtdLin   := oGrid:GetQtdLine()

	If oGrid:IsUpdated()
		For nI := 1 to nQtdLin
			If !oGrid:IsDeleted(nI) .And. !oGrid:IsEmpty(nI)

				// Valida se existem períodos com mesmo ano-mês inicial, porém com ano-mês final diferentes
				nPosIni := aScan( aPerIni, { |aX| aX[1] == oGrid:GetValue("OH8_AMINI", nI) })
				If nPosIni == 0
					aAdd(aPerIni, { oGrid:GetValue("OH8_AMINI", nI), oGrid:GetValue("OH8_AMFIM", nI), oGrid:GetValue("OH8_PERCEN", nI) } )
				ElseIf nPosIni > 0 .And. oGrid:GetValue("OH8_AMFIM", nI) <> aPerIni[nPosIni][2]
					lRet := .F.
					JurMsgErro( i18n( STR0018, { TRANSFORM(aPerIni[nPosIni][1], X3Picture( "OH8_AMINI" )),;
					                             TRANSFORM(aPerIni[nPosIni][2], X3Picture( "OH8_AMFIM" ))}),,; // "Existem períodos com o mesmo ano-mês inicial, porém com ano-mês final diferentes. Verifique o período de '#1' e '#2'."
					                  STR0020) // "Os períodos devem ter mesmo ano-mês inicial e final"
					Exit
				EndIf
				
				If lRet
					// Valida se existem períodos com mesmo ano-mês final, porém com ano-mês inicial diferentes
					nPosFim := aScan( aPerFim, { |aX| aX[1] == oGrid:GetValue("OH8_AMFIM", nI) })
					If nPosFim == 0
						aAdd(aPerFim, { oGrid:GetValue("OH8_AMINI", nI), oGrid:GetValue("OH8_AMFIM", nI), oGrid:GetValue("OH8_PERCEN", nI) } )
					EndIf
				EndIf

				If lRet
					// Monta o array com as porcentagens por período
					nPos := aScan( aPeriodo, { |aX| aX[1] == oGrid:GetValue("OH8_AMINI", nI) .And. aX[2] == oGrid:GetValue("OH8_AMFIM", nI) })
					If nPos == 0
						aAdd(aPeriodo, { oGrid:GetValue("OH8_AMINI", nI), oGrid:GetValue("OH8_AMFIM", nI), oGrid:GetValue("OH8_PERCEN", nI) } )
					Else
						aPeriodo[nPos][3] += oGrid:GetValue("OH8_PERCEN", nI)
					EndIf
				EndIf

			EndIf
		Next
	EndIf

	If lRet
		// Valida as porcentagens por período indicado
		nQtdPerio := Len(aPeriodo)
		For nI := 1 to nQtdPerio
			If aPeriodo[nI][3] != 100
				lRet := .F.
				JurMsgErro(i18n(STR0011,{TRANSFORM(aPeriodo[nI][1], X3Picture( "OH8_AMINI" )),TRANSFORM(aPeriodo[nI][2], X3Picture( "OH8_AMFIM" )) ,aPeriodo[nI][3]}),,;//"No Histórico do Rateio, o período de '#1' e '#2' está com a soma diferente de '#3%'."
								STR0012) // "A soma do período deve ser igual a 100%"
				Exit
			EndIf
		Next
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238PerOH7
Validar a soma dos percentuais no grid OH7 - Detalhe 

@param oModel Modelo de Dados em que se encontra o grid OH7 - Detalhe 

@author Jorge Luis Branco Martins Junior
@since 24/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238PerOH7(oModel)
Local lRet      := .T.
Local nTotal    := 0
Local oGrid     := oModel:GetModel("OH7DETAIL")
Local nQtdLine  := oGrid:GetQtdLine()
Local nFirstLin := 0
Local nI        := 0

	// Verifica o total de linhas deletadas, para validar o total do rateio somente se tiver ao menos uma linha nao deletada
	For nI := 1 To nQtdLine
		If !oGrid:IsDeleted(nI)
			nFirstLin := nI	// Localiza a primeira linha nao deletada
			Exit
		Endif
	Next

	// Soma total do Rateio, apenas se houver linhas validas digitadas
	If nFirstLin > 0
		For nI := 1 To nQtdLine
			If !oGrid:IsDeleted(nI)
				nTotal += oGrid:GetValue( "OH7_PERCEN", nI )
			Endif	
		Next	
		
		If nTotal <> 100
			lRet := .F.
			JurMsgErro( STR0010,, ; //"Total do Rateio deve ser igual a 100%"
			            STR0022 + STR0008 + ": " + Alltrim(RetTitle("OH7_PERCEN")) )  //"Verifique o preenchimento do seguinte campo na aba " + "Detalhe do Rateio" 
		Endif
	Endif	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238TOK(oModel)
Tudo ok do modelo

@param oModel Modelo de Dados

@author bruno.ritter
@since 21/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238TOK(oModel)
Local lRet      := .T.
Local nOpc      := oModel:GetOperation()
Local oModelOH8 := oModel:GetModel("OH8DETAIL")

If nOpc == OP_INCLUIR .Or. nOpc == OP_ALTERAR

	// Validação de lacunas de periodo e linhas duplicadas na tabela de histórico.
	lRet := JURPerHist( oModelOH8, .T., { "OH8_CESCRI", "OH8_CCCUST", "OH8_CPARTI" } )

	// Validação do percentual dos lançamentos do modelo de Detalhe OH7
	If lRet
		lRet := J238PerOH7(oModel)
	EndIf

	// Validação do percentual dos períodos lançados do modelo de Histórico OH8 e 
	// Verifica se o ano-mês final é maior ou igual a algum ano-mês final em outro registro, ou se ano-mês inicial é menor ou igual ao inicial
	If lRet
		lRet := J238PerOH8(oModel)
	EndIf

	// Criação dos novos registros de Histórico OH8
	// Manter sempre como última função a ser chamada
	If lRet
		lRet := J238HisOH8(oModel)
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J238HisOH8(oModel)
Rotinas de histórico para rateio

@param oModel Modelo de Dados

@author Jorge Luis Branco Martins Junior
@since 24/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J238HisOH8(oModel)
Local lRet      := .T.
Local oModelOH6 := oModel:GetModel("OH6MASTER")
Local oModelOH7 := oModel:GetModel("OH7DETAIL")
Local oModelOH8 := oModel:GetModel("OH8DETAIL")
Local cTipo     := oModelOH6:GetValue("OH6_TIPO")
Local nQtdOH7   := oModelOH7:Length()
Local nQtdOH8   := oModelOH8:Length()
Local nQtd      := nQtdOH7
Local nI        := 0
Local nY        := 0
Local nSucesso  := 0
Local nDelOH8   := 0
Local cAnoMes   := ""
Local lUsaHist  := SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
Local cCampo    := ""

// Verifica se as linhas do histórico estão deletadas
For nI := 1 to nQtdOH8
	oModelOH8:GoLine(nI)
	If oModelOH8:IsDeleted()
		nDelOH8 += 1
	EndIf
Next

If (nDelOH8 == nQtdOH8) ; // Todas as linhas estiverem deletadas
   .Or. (nQtdOH8 == 1 .And. Empty(oModelOH8:GetValue("OH8_AMINI", 1)) ) // Ou se não existirem registros
	cAnoMes := '190001' // O Ano Mês Inicial será 1900-01
EndIf

Do Case
	Case cTipo == '1'
		cCampo    := "_CESCRI"
	Case cTipo == '2'
		cCampo    := "_CCCUST"
	Case cTipo == '3'
		cCampo    := "_CPARTI"
EndCase

For nI := 1 to nQtdOH7
	oModelOH7:GoLine(nI)
	If !oModelOH7:IsDeleted()
		If JURHIST(oModel, "OH7DETAIL", "OH8DETAIL", ;
				{"OH7_CODDET","OH7_CESCRI","OH7_CCCUST","OH7_PERCEN", "OH7_SIGLA","OH7_CPARTI"}, ;
				{"OH8_CODDET","OH8_CESCRI","OH8_CCCUST","OH8_PERCEN", "OH8_SIGLA","OH8_CPARTI"}, ;
				cAnoMes, "OH7"+cCampo, "OH8"+cCampo)
			nSucesso += 1
		EndIf
	Else
		If oModelOH7:IsDeleted() .And. !lUsaHist
			For nY := 1 to nQtdOH8
				If oModelOH8:GetValue( "OH8_CPARTI", nY ) == oModelOH7:GetValue("OH7_CPARTI")
					oModelOH8:GoLine(nY)
					oModelOH8:DeleteLine()
				EndIf
			Next nY
		EndIf
		nQtd -= 1
	EndIf

Next

lRet := nSucesso == nQtd

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238LimpaTp
Limpa os campos do grid OH7 - Detalhe conforme a opção preenchida no 
Tipo de Rateio

@author Jorge Luis Branco Martins Junior
@since 27/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J238LimpaTp()
Local oModel     := FwModelActive()
Local oGrid      := oModel:GetModel("OH7DETAIL") // Detalhe
Local cTipo      := oModel:GetValue("OH6MASTER", "OH6_TIPO")
Local nLinAtu    := oGrid:GetLine()
Local nQtdLin    := oGrid:GetQtdLine()
Local aCampos    := {}
Local nI         := 0
Local nJ         := 0
Local lGridEmpty := oGrid:IsEmpty() // Indica se o Grid está vazio
Local lGridDel   := .T.             // Caso o grid não esteja vazio indica se o Grid está com todas as linhas deletadas

If !(lGridEmpty)
	For nI := 1 to nQtdLin
		If !oGrid:IsDeleted(nI) 
			lGridDel := .F. // Existem linhas não deletadas
			Exit
		EndIf
	Next

	oGrid:GoLine(nLinAtu)

EndIf

// O IsBlind está sendo usado para tratar quando for automação de testes, para que não exiba pergunta.
If !(lGridEmpty) .And. !(lGridDel) .And. ( IsBlind() .Or. ApMsgYesNo(STR0021) ) // "Devido a alteração do tipo de rateio, as informações indicadas na sessão 'Detalhe do Rateio' serão excluidas. Deseja continuar?"

	Do Case
		Case cTipo == "1" //Escritório
			aCampos := {"OH7_PERCEN","OH7_CCCUST","OH7_DCCUST","OH7_SIGLA","OH7_CPARTI","OH7_DPARTI"}
		Case cTipo == "2" //Centro de Custo
			aCampos := {"OH7_PERCEN","OH7_SIGLA","OH7_CPARTI","OH7_DPARTI"}
		Case cTipo == "3"  //Participante
			aCampos := {"OH7_PERCEN","OH7_CESCRI","OH7_DESCRI","OH7_CCCUST","OH7_DCCUST"}
	EndCase

	For nI := 1 to nQtdLin
		If !oGrid:IsEmpty(nI)
			oGrid:GoLine(nI)
			For nJ := 1 to Len(aCampos)
				oGrid:ClearField(aCampos[nJ])
			Next
			If !oGrid:IsDeleted()
				oGrid:DeleteLine()
			EndIf
		EndIf
	Next

	oGrid:GoLine(nLinAtu)

EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadOH8
Load dos dados da OH8 para possibilitar a ordenação também por data
decrescente na grid de Histórico

@Param  Grid da OH8

@author Jorge Luis Branco Martins Junior 
@since 04/08/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Static Function LoadOH8(oGrid)
Local aRet     := FormLoadGrid(oGrid)
Local aStruct  := {}
Local nFilial  := 0
Local nCodRat  := 0
Local nAnoMes  := 0

aStruct  := oGrid:oFormModelStruct:GetFields()

nFilial := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == 'OH8_FILIAL' } )
nCodRat := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == 'OH8_CODRAT' } )
nAnoMes := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == 'OH8_AMINI'  } )

If nFilial > 0 .And. nCodRat > 0 .And. nAnoMes > 0
	aSort( aRet,,, { |aX,aY| aX[2][nFilial]+(aX[2][nCodRat])+aX[2][nAnoMes] > aY[2][nFilial]+(aY[2][nCodRat])+aY[2][nAnoMes] } )
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J238View
Executa a view do cadastro de Rateio.

@Param nOper Operação do modelo 4 - alteração, 5 - exclusão

@author Abner Fogaça de Oliveira
@since 29/08/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J238View( nOpc )
Local cOperac := ''

If nOpc == 1
	cOperac := STR0003 // "Visualizar"
ElseIf nOpc == 3
	cOperac := STR0004 // "Incluir"
ElseIf nOpc == 4
	cOperac := STR0005 // "Alterar"
ElseIf nOpc == 5
	cOperac := STR0006 // "Excluir"
EndIf
	
FWExecView( cOperac, 'JURA238', nOpc )

Return NIL

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA238COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Abner Fogaça de Oliveira
@since 18/01/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA238COMMIT FROM FWModelEvent
    Method New()
    Method InTTS()
End Class

Method New() Class JA238COMMIT
Return

Method InTTS(oModel, cModelId) Class JA238COMMIT
	JFILASINC(oModel:GetModel(), "OH6", "OH6MASTER", "OH6_CODIGO")
Return
