#INCLUDE "JURA241.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA241
Tela de Lançamentos (entre Naturezas).

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA241()
Local oBrowse   := Nil
Local cLojaAuto :=  SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 ) // "Lançamentos"
oBrowse:SetAlias( "OHB" )
Iif(cLojaAuto == "1", JurBrwRev(oBrowse, "OHB", {"OHB_CLOJD"}), )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "OHB" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return Nil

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

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA241", 0, 2, 0, Nil } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA241", 0, 3, 0, Nil } ) // "Incluir"
aAdd( aRotina, { STR0004, "JA241Opc(4)"    , 0, 4, 0, Nil } ) // "Alterar"
aAdd( aRotina, { STR0005, "JA241Opc(5)"    , 0, 5, 0, Nil } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA241", 0, 8, 0, Nil } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241Opc
Verifica se a origem do lançamento é DIGITADA para permitir a 
alteração e exclusão de um lançamento.

@author Jorge Luis Branco Martins Junior
@since 01/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA241Opc( nOpc )

If OHB->OHB_ORIGEM == "5"
	FWExecView( STR0007, 'JURA241', nOpc,, { || .T. } ) //"Lançamentos"
Else
	MsgAlert(STR0047) // "Operação não permitida, pois o lançamento foi gerado a partir de outra rotina."
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Lançamentos

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil
Local oModel     := FWLoadModel( "JURA241" )
Local oStructOHB := FWFormStruct( 2, "OHB" )
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStructOHB:RemoveField("OHB_CPART")
oStructOHB:RemoveField("OHB_CPARTO")
oStructOHB:RemoveField("OHB_CPARTD")
oStructOHB:RemoveField("OHB_CDESPO")
oStructOHB:RemoveField("OHB_CDESPD")
oStructOHB:RemoveField("OHB_FILORI")
oStructOHB:RemoveField("OHB_CUSINC")
oStructOHB:RemoveField("OHB_CUSALT")
oStructOHB:RemoveField("OHB_ORIGEM")
oStructOHB:RemoveField("OHB_CMOEC")

If OHB->(ColumnPos("OHB_DURFAT")) > 0 // Proteção
	oStructOHB:RemoveField("OHB_DURFAT")
EndIf

If OHB->(ColumnPos("OHB_DURTEL")) > 0 // Proteção
	oStructOHB:RemoveField("OHB_DURTEL")
EndIf

If OHB->(ColumnPos("OHB_CRECEB")) > 0 // Proteção
	oStructOHB:RemoveField("OHB_CRECEB")
EndIf

If OHB->(ColumnPos("OHB_VLNAC")) > 0 // Proteção
	oStructOHB:RemoveField("OHB_VLNAC")
EndIf

If OHB->(ColumnPos("OHB_CPAGTO")) > 0 // Proteção
	oStructOHB:RemoveField("OHB_CPAGTO")
	oStructOHB:RemoveField("OHB_ITDES")
	oStructOHB:RemoveField("OHB_ITDPGT")
	oStructOHB:RemoveField("OHB_SE5SEQ")
EndIf

If(cLojaAuto == "1") // Loja Automática
	oStructOHB:RemoveField( "OHB_CLOJD" )
EndIf

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA241_VIEW", oStructOHB, "OHBMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA241_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Lançamentos"
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Lançamentos

@author bruno.ritter
@since 07/08/2017
@version 1.0

@obs OHBMASTER - Dados do Lançamentos
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := Nil
Local oStructOHB := FWFormStruct( 1, "OHB" )
Local oEvent     := JA241Event():New()

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA241", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "OHBMASTER", Nil, oStructOHB, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Lançamentos"
oModel:GetModel( "OHBMASTER" ):SetDescription( STR0009 ) // "Dados de Lançamentos"

oModel:InstallEvent("JA241Event", /*cOwner*/, oEvent)
oModel:SetVldActivate( { |oModel| J241VldACT( oModel ) } )
JurSetRules( oModel, 'OHBMASTER',, 'OHB' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J241VldACT(oModel)
Função de validação da ativação do modelo.

@author bruno.ritter
@since 14/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241VldACT(oModel)
Local lRet     := .T.
Local nOper    := oModel:GetOperation()

	If Empty(JURUSUARIO(__CUSERID)) .And.(;
		 nOper == MODEL_OPERATION_UPDATE .Or.;
		nOper == MODEL_OPERATION_INSERT .Or.;
		nOper == MODEL_OPERATION_DELETE)
		lRet := .F.
		JurMsgErro(STR0035,,STR0036) //"Não é possível executar alterações, pois o usuário não está vinculado a um participante." "Associe seu usuário a um participante para ter acesso a operação."
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241ClxCa()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCaso     := ""

	cClien := oModel:GetValue("OHBMASTER", "OHB_CCLID")
	cLoja  := oModel:GetValue("OHBMASTER", "OHB_CLOJD")
	cCaso  := oModel:GetValue("OHBMASTER", "OHB_CCASOD")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241WHEN
When dos campos da OHB - Lançamentos entre Naturezas

Centro de Custo Jurídico (cCCNatOrig || cCCNatDest)
1 - Escritório
2 - Escritório e Centro de Custos
3 - Profissional
4 - Tabela de Rateio
5 - Despesa Cliente
6 - Transitória de Pagamentos

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA241WHEN()
Local lRet       := .T.
Local cCampo     := Alltrim(StrTran(ReadVar(),'M->',''))
Local cMoedaO    := ""
Local cMoedaD    := ""
Local cNatOrig   := ""
Local cNatDest   := ""
Local oModel     := Nil

	//----------------------//
	//Grupo Natureza Origem //
	//----------------------//
	If cCampo $ 'OHB_CESCRO'
		lRet := JurWhNatCC("1", "OHBMASTER", "OHB_NATORI", "OHB_CESCRO", "OHB_CCUSTO", "OHB_SIGLAO", "OHB_CTRATO")

	ElseIf cCampo $ 'OHB_CCUSTO'
		lRet := JurWhNatCC("2", "OHBMASTER", "OHB_NATORI", "OHB_CESCRO", "OHB_CCUSTO", "OHB_SIGLAO", "OHB_CTRATO")

	ElseIf cCampo $ 'OHB_SIGLAO|OHB_CPARTO'
		lRet := JurWhNatCC("3", "OHBMASTER", "OHB_NATORI", "OHB_CESCRO", "OHB_CCUSTO", "OHB_SIGLAO", "OHB_CTRATO")

	ElseIf cCampo $ 'OHB_CTRATO'
		lRet := JurWhNatCC("4", "OHBMASTER", "OHB_NATORI", "OHB_CESCRO", "OHB_CCUSTO", "OHB_SIGLAO", "OHB_CTRATO")

	//----------------------//
	//Grupo Natureza Destino//
	//----------------------//
	ElseIf cCampo $ 'OHB_CESCRD'
		lRet := JurWhNatCC("1", "OHBMASTER", "OHB_NATDES", "OHB_CESCRD", "OHB_CCUSTD", "OHB_SIGLAD", "OHB_CTRATD")

	ElseIf cCampo $ 'OHB_CCUSTD'
		lRet := JurWhNatCC("2", "OHBMASTER", "OHB_NATDES", "OHB_CESCRD", "OHB_CCUSTD", "OHB_SIGLAD", "OHB_CTRATD")

	ElseIf cCampo $ 'OHB_SIGLAD|OHB_CPARTD'
		lRet := JurWhNatCC("3", "OHBMASTER", "OHB_NATDES", "OHB_CESCRD", "OHB_CCUSTD", "OHB_SIGLAD", "OHB_CTRATD")

	ElseIf cCampo $ 'OHB_CTRATD'
		lRet := JurWhNatCC("4", "OHBMASTER", "OHB_NATDES", "OHB_CESCRD", "OHB_CCUSTD", "OHB_SIGLAD", "OHB_CTRATD")

	//--------------//
	//Grupo Despesa //
	//--------------//
	ElseIf cCampo $ 'OHB_CCLID|OHB_CLOJD|OHB_QTDDSD|OHB_COBRAD|OHB_DTDESP|OHB_CTPDPD'
		lRet := JurWhNatCC("5", "OHBMASTER", "OHB_NATORI", , , , , "OHB_CCLID", "OHB_CLOJD", "OHB_CCASOD") .OR.;
				JurWhNatCC("5", "OHBMASTER", "OHB_NATDES", , , , , "OHB_CCLID", "OHB_CLOJD", "OHB_CCASOD")

	ElseIf cCampo $ 'OHB_CCASOD'
		lRet := JurWhNatCC("6", "OHBMASTER", "OHB_NATORI", , , , , "OHB_CCLID", "OHB_CLOJD", "OHB_CCASOD") .OR.;
				JurWhNatCC("6", "OHBMASTER", "OHB_NATDES", , , , , "OHB_CCLID", "OHB_CLOJD", "OHB_CCASOD")

	//----------------------//
	//Grupo Valor Lançamento//
	//----------------------//
	ElseIf cCampo $ 'OHB_COTAC'
		oModel     := FWModelActive()
		cNatOrig   := oModel:GetValue("OHBMASTER","OHB_NATORI")
		cNatDest   := oModel:GetValue("OHBMASTER","OHB_NATDES")
		cMoedaO := JurGetDados('SED', 1, xFilial('SED')+cNatOrig, 'ED_CMOEJUR')
		cMoedaD := JurGetDados('SED', 1, xFilial('SED')+cNatDest, 'ED_CMOEJUR')
		lRet    := !Empty(cMoedaO) .And. !Empty(cMoedaD) .And. cMoedaO != cMoedaD
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241DESC
Retorna a descrição do caso. Chamado pelo inicializador padrão dos campos
OHB_DCASOD e OHB_DCASOO.

@Param  - cCampo    Nome do campo para busca dos dados de Cliente e Loja

@Return - cRet      Descrição/Assunto do Caso

@author Cristina Cintra
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA241DESC(cCampo)
Local cRet     := ""
Default cCampo := ""

If !Empty(cCampo)
	If cCampo == 'OHB_DCASOD'
		cRet := POSICIONE('NVE', 1, xFilial('NVE') + OHB->OHB_CCLID + OHB->OHB_CLOJD + OHB->OHB_CCASOD, 'NVE_TITULO')
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241FCasF
Filtro Caso para tabela OHB

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241FCasF()
Local cRet      := "@#@#"
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCampo    := ReadVar()

If cCampo $ 'M->OHB_CCASOD'
	cClien := oModel:GetValue("OHBMASTER", "OHB_CCLID")
	cLoja  := oModel:GetValue("OHBMASTER", "OHB_CLOJD")
EndIf

cRet := "@# .T."
If !Empty(cClien)
	cRet += " .And. NVE->NVE_CCLIEN == '" + cClien + "'"
EndIf

If !Empty(cLoja)
	cRet += " .And. NVE->NVE_LCLIEN == '" + cLoja+ "'"
EndIf

cRet += "@#"

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241CTPDSP
Gatilho para preencher a descricao da despesa baseada no idioma do caso.
Campo que dispara esse gatilho: OHB_CTPDPD

@author bruno.ritter
@since 09/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241CTPDSP(lInicPadrao)
Local oModel  := Nil
Local cClient := ""
Local cLoja   := ""
Local cCaso   := ""
Local cIdio   := ""
Local cRet    := ""
Local cCodDsp := ""
Local cCampo  := ReadVar()

Default lInicPadrao := .F.

If cCampo $ 'M->OHB_DTPDPD'
	cClient  := OHB->OHB_CCLID
	cLoja    := OHB->OHB_CLOJD
	cCaso    := OHB->OHB_CCASOD
	cCodDsp  := OHB->OHB_CTPDPD
EndIf

cIdio := POSICIONE('NVE',1,xFilial('NVE')+ cClient + cLoja + cCaso,'NVE_CIDIO')

If !Empty(cIdio)
	cRet  := POSICIONE('NR4',3,xFilial("NR4") + cCodDsp + cIdio,'NR4_DESC')
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA241VldOb
Validação dos campos obrigatórios do Tudo Ok do model

Centro de Custo Jurídico (cCCNatOrig || cCCNatDest)
1 - Escritório
2 - Centro de Custos
3 - Profissional
4 - Tabela de Rateio
5 - Despesa Cliente
6 - Transitória de Pagamentos

@author bruno.ritter
@since 09/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA241VldOb(oModel)
Local lRet       := .T.
Local cSolucErro := ""
Local cCmpErrObr := ""
Local cNatOrig   := oModel:GetValue("OHBMASTER","OHB_NATORI")
Local cCCNatOrig := JurGetDados("SED", 1, xFilial("SED")+cNatOrig, "ED_CCJURI")
Local cNatDest   := oModel:GetValue("OHBMASTER","OHB_NATDES")
Local cCCNatDest := JurGetDados("SED", 1, xFilial("SED")+cNatDest, "ED_CCJURI")

If cCCNatOrig == "5" .Or. cCCNatDest == "5"
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_CCLID")) , cCmpErrObr += "'"+RetTitle("OHB_CCLID") +"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_CLOJD")) , cCmpErrObr += "'"+RetTitle("OHB_CLOJD") +"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_CCASOD")), cCmpErrObr += "'"+RetTitle("OHB_CCASOD")+"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_CTPDPD")), cCmpErrObr += "'"+RetTitle("OHB_CTPDPD")+"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_QTDDSD")), cCmpErrObr += "'"+RetTitle("OHB_QTDDSD")+"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_COBRAD")), cCmpErrObr += "'"+RetTitle("OHB_COBRAD")+"', ", )
	Iif(Empty(oModel:GetValue("OHBMASTER","OHB_DTDESP")), cCmpErrObr += "'"+RetTitle("OHB_DTDESP")+"', ", )

EndIf

If Empty(cCmpErrObr)
	If cCCNatOrig != "5"
		lRet := JurVldNCC(oModel, "OHBMASTER", "OHB_NATORI", "OHB_CESCRO", "OHB_CCUSTO", "OHB_CPARTO", "OHB_SIGLAO", "OHB_CTRATO")
	EndIf

	If lRet .And. cCCNatDest != "5"
		lRet := JurVldNCC(oModel, "OHBMASTER", "OHB_NATDES", "OHB_CESCRD", "OHB_CCUSTD", "OHB_CPARTD", "OHB_SIGLAD", "OHB_CTRATD")
	EndIf

Else
	lRet       := .F.
	cSolucErro := STR0019+CRLF//"Preencha o(s) campo(s) abaixo:"
	cSolucErro += SubStr(cCmpErrObr,1,Len(cCmpErrObr)-2)+"."
	JurMsgErro(STR0018,,cSolucErro) //"Existem campos obrigatórios que não foram preenchidos"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241MOEDA()
Consulta especifica de moeda do lançamento.

@author Luciano Pereira dos Santos
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241MOEDA()
Local lRet    := .T.
Local oModel  := FWModelActive()
Local aCampos := {'CTO_MOEDA','CTO_SIMB','CTO_DESC'}
Local cMoedaO := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATORI"), 'ED_CMOEJUR')
Local cMoedaD := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATDES"), 'ED_CMOEJUR')
Local cFiltro := "CTO->CTO_BLOQ=='2' .AND. (CTO->CTO_MOEDA=='"+cMoedaO+"' .OR. CTO->CTO_MOEDA=='"+cMoedaD+"')"

// Função genérica para consultas especificas
lRet := JURSXB("CTO","CTOOHB",aCampos,.T.,.F.,cFiltro)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241VLDMOE()
Validação para o cadastro de moeda do lançamento e cotação.

@author Luciano Pereira dos Santos
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241VLDMOE()
Local lRet    := .T.
Local oModel  := FWModelActive()
Local cCampo  := Alltrim(StrTran(ReadVar(),'M->',''))
Local cMoedaO := ''
Local cMoedaD := ''
Local cMoedaL := ''

If cCampo $ 'OHB_CMOELC'
	cMoedaL := oModel:GetValue("OHBMASTER","OHB_CMOELC")
ElseIf cCampo $ 'OHB_CMOEC'
	cMoedaL := oModel:GetValue("OHBMASTER","OHB_CMOEC")
EndIf

If !Empty(cMoedaL)
	cAtivo := JurGetDados('CTO', 1, xFilial('CTO')+cMoedaL, 'CTO_BLOQ')

	If Empty(cAtivo)
		lRet    := .F.
		JurMsgErro(STR0022,,STR0017) //#"O código de moeda não é valido." ##"Informe um código válido."
	EndIf

	If lRet .And. cAtivo != '2'
		lRet    := .F.
		JurMsgErro(STR0023,,STR0017) //#"O código de moeda esta inativo." ##"Informe um código válido."
	EndIf

	If lRet
		cMoedaO := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATORI"), 'ED_CMOEJUR')
		cMoedaD := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATDES"), 'ED_CMOEJUR')
		lRet    := cMoedaL $ cMoedaO+'|'+cMoedaD .Or. oModel:GetValue("OHBMASTER","OHB_ORIGEM") $ "1|2"

		If !lRet
			JurMsgErro(STR0022,,STR0024) //#"O código de moeda não é valido." ##"A moeda do lançamento deve ser a mesma utilizada na natureza de origem ou de destino."
		EndIf
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241MoeLac()
Rotina para verificar se a moeda/descrição do lançamento deve
ser alterada quando a natureza de destino for alterada.

@author Bruno Ritter
@since 22/12/2017
/*/
//-------------------------------------------------------------------
Function J241MoeLac()
Local cRet    := ""
Local oModel  := FWModelActive()
Local cMoedaL := oModel:GetValue("OHBMASTER","OHB_CMOELC")
Local cMoedaO := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATORI"), 'ED_CMOEJUR')
Local cMoedaD := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATDES"), 'ED_CMOEJUR')

cRet := Iif(cMoedaL == cMoedaO .Or. cMoedaL == cMoedaD, cMoedaL, cMoedaO)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241MoeCot()
Rotina para retornar a moeda da cotação.

@author Luciano Pereira dos Santos
@since 25/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241MoeCot()
Local cRet    := ''
Local oModel  := FWModelActive()
Local cMoedaN := SuperGetMv('MV_JMOENAC',,'01')
Local cMoedaL := oModel:GetValue("OHBMASTER","OHB_CMOELC")
Local cMoedaO := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATORI"), 'ED_CMOEJUR')
Local cMoedaD := JurGetDados('SED', 1, xFilial('SED')+oModel:GetValue("OHBMASTER","OHB_NATDES"), 'ED_CMOEJUR')

If !Empty(cMoedaL)
	If cMoedaL == cMoedaN
		If cMoedaL == cMoedaO .And. cMoedaO != cMoedaD
			cRet := cMoedaD
		ElseIf cMoedaL == cMoedaD .And. cMoedaO != cMoedaD
			cRet := cMoedaO
		EndIf

	ElseIf cMoedaL == cMoedaO
		If cMoedaO != cMoedaD
			cRet := cMoedaD
		EndIf

	ElseIf cMoedaL == cMoedaD
		If cMoedaO != cMoedaD
			cRet := cMoedaO
		EndIf
	EndIf
EndIf

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J241ConvNC()
Rotina para retornar o valor do lançamento na moeda nacional


@Return nRet Valor convertido na moeda nacional

@author Bruno Ritter
@since 30/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241ConvNC()
Local nRet      := 0
Local oModel    := FWModelActive()
Local cMoedaL   := oModel:GetValue("OHBMASTER","OHB_CMOELC")
Local nValorL   := oModel:GetValue("OHBMASTER","OHB_VALOR")
Local cMoedaC   := oModel:GetValue("OHBMASTER","OHB_CMOEC")
Local nValorC   := oModel:GetValue("OHBMASTER","OHB_VALORC")
Local dDataLanc := oModel:GetValue("OHBMASTER", "OHB_DTLANC")
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01' ) // Moeda Nacional
Local nDecimal  := TamSX3('OHB_VLNAC')[2]

Do Case
	Case cMoedaL== cMoedaNac
		nRet := nValorL

	Case cMoedaC == cMoedaNac
		nRet := nValorC

	Otherwise
		nRet := JA201FConv(cMoedaNac, cMoedaL, nValorL, "8", dDataLanc, , , , , , "2", nDecimal )[1]
EndCase

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241VlConv(cTipo)
Rotina para retornar o fator de conversão ou o valor convertido.

@Param cTipo Se '1' retona o fator; se '2' retorna o valor convertido.

@Return nRet Ver cTipo

@author Luciano Pereira dos Santos
@since 25/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241VlConv(cTipo)
Local nRet      := 0
Local oModel    := FWModelActive()
Local cMoedaL   := oModel:GetValue("OHBMASTER","OHB_CMOELC")
Local cMoedaC   := oModel:GetValue("OHBMASTER","OHB_CMOEC")
Local nValorL   := oModel:GetValue("OHBMASTER","OHB_VALOR")
Local dDataLanc := oModel:GetValue("OHBMASTER", "OHB_DTLANC")
Local nDecimal  := 0
Local nCotac    := 0

If cTipo == '1'
	nDecimal := TamSX3('OHB_COTAC')[2]
	nRet     := Val(cValToChar(DEC_RESCALE(JA201FConv(cMoedaC, cMoedaL, 10, '8', dDataLanc, , , , , , '2')[5],nDecimal,0)))
ElseIf cTipo == '2'
	nDecimal := TamSX3('OHB_VALORC')[2]
	If !Empty(cMoedaC) .and. cMoedaC != cMoedaL
		nCotac   := oModel:GetValue("OHBMASTER","OHB_COTAC")
		nRet     := Round(nValorL * nCotac, nDecimal)
	EndIf
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241Event()
Rotina para retornar o fator de conversão ou o valor convertido.

@Return lRet Retorna .T. se o evento for válido.

@author Luciano Pereira dos Santos
@since 28/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241Event()
Local lRet     := .T.
Local oModel   := FWModelActive()
Local cEvent   := oModel:GetValue("OHBMASTER","OHB_CEVENT")
Local cLanc    := JurGetDados('OHC', 1, xFilial('OHC')+cEvent, 'OHC_LANCAM')

If Empty(cLanc)
	lRet    := .F.
	JurMsgErro(STR0025,,STR0017) //#"O código do evento não é valido." ##"Informe um código válido."
EndIf

If lRet .And. cLanc != '1'
	lRet    := .F.
	JurMsgErro(STR0025,,STR0026) //#"O código do evento não é valido." ##"Informe um evento que permita a inclusão de lançamentos."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241AtuSal
Função para retorna os parâmetros da função AtuSldNat() que inclui valores no saldo das Naturezas (contas)

@param oModel   => Modelo
@param lEstorno => Se a operação será um estorno

@obs Importatne, essa função deve ser executada antes do commit para o estorno e Depois do commit para quando não for estorno

@Return Parâmetros AtuSldNat(
		cNatureza,; // 1 -> Codigo da natureza em que o saldo sera atualizado
		dData,;     // 2 -> Data em que o saldo deve ser atualizado
		cMoeda,;    // 3 -> Codigo da moeda do saldo
		cTipoSld,;  // 4 -> Tipo de saldo (1=Orcado, 2=Previsto, 3=Realizado)
		cCarteira,; // 5 -> Código da carteira (P=Pagar, R=Receber)
		nValor,;    // 6 -> Valor que atualizara o saldo na moeda do saldo
		nVlrCor,;   // 7 -> Valor que atualizara o saldo na moeda corrente
		cSinal,;    // 8 > Sinal para atualização "+" ou "-"
		cPeriodo,;  // 9 -> Saldo a ser atualizado (D = Diário, M = Mensal, NIL = Ambos (importante apenas no recalculo)
		cOrigem,;   // 10 -> Rotina de Origem do movimento de fluxo de caixa. Ex. FUNNAME()
		cAlias,;    // 11-> Alias onde ocorreu a movimentação de fluxo de caixa. Ex. SE2
		nRecno,;    // 12 -> Número do registro no alias onde ocorreu a movimentação de fluxo de caixa.
		nOpcRot,;   // 13 -> Opção de manipulação da rotina de origem da chamada da função AtuSldNat()
		cTipoDoc,;  // 14 -> Tipo do documento E5_TIPODOC
		nVlAbat)    // 15 -> Valor de abatimento E5_ABATI

@author bruno.ritter
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241AtuSal(oModel, lEstorno)
Local aArea      := GetArea()
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01')
Local cTpContO   := ""
Local cMoedaO    := ""
Local cTpContD   := ""
Local cMoedaD    := ""
Local cNatDespCl := JurBusNat("5") // Natureza cujo tipo é o 5-Despesa de Cliente

Local cNaturezaO := "" // Código da natureza de origem
Local cNaturezaD := "" // Código da natureza de destino

Local cCodLanc   := oModel:GetValue("OHBMASTER","OHB_CODIGO")
Local cMoedaLanc := "" // OHB_CMOELC
Local nValorLanc := 0  // OHB_VALOR
Local nValorCot  := 0  // OHB_VALORC
Local aRetNatO   := {} // Dados da Natureza de Origem
Local aRetNatD   := {} // Dados da Natureza de Destino

Local aRet       := {}
Local aRetVerAtu := {}
Local lAtuOrigem := .T.
Local lAtuDestin := .T.
Local lAtuSaldo  := .T.
Local dDataLan   := Nil
Local nRecno     := 0
Local nOper      := oModel:GetOperation()

Default lEstorno := .F.

If nOper == MODEL_OPERATION_UPDATE
	aRetVerAtu := J241VerAtu(oModel) // Verifica se deve atualizar o saldo quando for alteração
	lAtuOrigem := aRetVerAtu[1]
	lAtuDestin := aRetVerAtu[2]
	lAtuSaldo  := lAtuOrigem .Or. lAtuDestin
EndIf

If lAtuSaldo
	OHB->(DbSetOrder(1)) // OHB_FILIAL+OHB_CODIGO
	OHB->(DbSeek(xFilial("OHB") + cCodLanc))

	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_DELETE
		nRecno := OHB->(Recno()) // Em operação de insert, esse parâmetro tem que ser preenchido dentro da transação (InTTS)
	EndIf

	If lEstorno
		cNaturezaO := OHB->OHB_NATORI
		cNaturezaD := OHB->OHB_NATDES
		cMoedaLanc := OHB->OHB_CMOELC
		nValorLanc := OHB->OHB_VALOR
		dDataLan   := OHB->OHB_DTLANC
		nValorCot  := OHB->OHB_VALORC
	Else
		cNaturezaO := oModel:GetValue("OHBMASTER", "OHB_NATORI")
		cNaturezaD := oModel:GetValue("OHBMASTER", "OHB_NATDES")
		cMoedaLanc := oModel:GetValue("OHBMASTER", "OHB_CMOELC")
		nValorLanc := oModel:GetValue("OHBMASTER", "OHB_VALOR")
		dDataLan   := oModel:GetValue("OHBMASTER", "OHB_DTLANC")
		nValorCot  := oModel:GetValue("OHBMASTER", "OHB_VALORC")
	EndIf

	If lAtuSaldo
		aRetNatO   := JurGetDados("SED", 1, xFilial("SED") + cNaturezaO, {"ED_TPCOJR","ED_CMOEJUR","ED_BANCJUR"})
		aRetNatD   := JurGetDados("SED", 1, xFilial("SED") + cNaturezaD, {"ED_TPCOJR","ED_CMOEJUR","ED_BANCJUR"})

		If Len(aRetNatO) == 3 .And. Len(aRetNatD) == 3
			cTpContO   := aRetNatO[1]
			cMoedaO    := aRetNatO[2]
			cTpContD   := aRetNatD[1]
			cMoedaD    := aRetNatD[2]

			//Diferente de banco, pois o ExecAuto FINA100 atualiza a o saldo
			lAtuOrigem := aRetNatO[3] != "1" .Or. oModel:GetValue("OHBMASTER", "OHB_ORIGEM") != "5" //Se NÃO for banco ou NÃO for Digitada, Atualiza o saldo da natureza
			lAtuDestin := aRetNatD[3] != "1" .Or. oModel:GetValue("OHBMASTER", "OHB_ORIGEM") != "5" //Se NÃO for banco ou NÃO for Digitada, Atualiza o saldo da natureza

			aRet := J241Params(nOper, lEstorno, lAtuOrigem, cTpContO, cMoedaO, cNaturezaO, lAtuDestin, cTpContD, cMoedaD, cNaturezaD,;
					cMoedaLanc, cMoedaNac, nValorLanc, dDataLan, nValorCot, nRecno)
		EndIf

	EndIf
EndIf

RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241Params
Função para retorna os parâmetros da função AtuSldNat() que inclui valores no saldo das Naturezas (contas)

@param nOper      => Operação do modelo
@param lEstorno   => Se a operação será um estorno
@param lAtuO      => .T. - Atualiza origem
@param cTpContO   => Tipo conta natureza origem
@param cMoedaO    => Moeda natureza origem
@param cNatO      => Código natureza origem
@param lAtuD      => .T. - Atualiza destino
@param cTpContD   => Tipo conta Natureza destino
@param cMoedaD    => Moeda natureza destino
@param cNatD      => Código natureza destino
@param cMoedaLanc => Moeda do lançamento
@param cMoedaNac  => Moeda nacional
@param nValorLanc => Valor do lançamento
@param dDataLan   => Data do lançamento
@param nValorCot  => Valor Cotação
@param nRecno     => Recno tabela OHB

@obs Importatne, essa função deve ser executada antes do commit para o estorno e Depois do commit para quando não for estorno

@Return aRet[1] - Parametros para atualizar o saldo da natureza de origem
		aRet[1][1] cNatureza,; // 1 -> Codigo da natureza em que o saldo sera atualizado
		aRet[1][2] dData,;     // 2 -> Data em que o saldo deve ser atualizado
		aRet[1][3] cMoeda,;    // 3 -> Codigo da moeda do saldo
		aRet[1][4] cTipoSld,;  // 4 -> Tipo de saldo (1=Orcado, 2=Previsto, 3=Realizado)
		aRet[1][5] cCarteira,; // 5 -> Código da carteira (P=Pagar, R=Receber)
		aRet[1][6] nValor,;    // 6 -> Valor que atualizara o saldo na moeda do saldo
		aRet[1][7] nVlrCor,;   // 7 -> Valor que atualizara o saldo na moeda corrente
		aRet[1][8] cSinal,;    // 8 > Sinal para atualização "+" ou "-"
		aRet[1][9] cPeriodo,;  // 9 -> Saldo a ser atualizado (D = Diário, M = Mensal, NIL = Ambos (importante apenas no recalculo)
		aRet[1][10] cOrigem,;   // 10 -> Rotina de Origem do movimento de fluxo de caixa. Ex. FUNNAME()
		aRet[1][11] cAlias,;    // 11-> Alias onde ocorreu a movimentação de fluxo de caixa. Ex. SE2
		aRet[1][12] nRecno,;    // 12 -> Número do registro no alias onde ocorreu a movimentação de fluxo de caixa.
		aRet[1][13] nOpcRot,;   // 13 -> Opção de manipulação da rotina de origem da chamada da função AtuSldNat()
		aRet[1][14] cTipoDoc,;  // 14 -> Tipo do documento E5_TIPODOC
		aRet[1][15] nVlAbat)    // 15 -> Valor de abatimento E5_ABATI

		aRet[2] - Parametros para atualizar o saldo da natureza de destino
		Idem Origem

@author abner.oliveira
@since 08/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241Params(nOper, lEstorno, lAtuO, cTpContO, cMoedaO, cNatO, lAtuD, cTpContD, cMoedaD, cNatD, cMoedaLanc, cMoedaNac, nValorLanc, dDataLan, nValorCot, nRecno)
Local cSinal     := Iif(lEstorno, "-", "+") // ED_TPCOJR
Local cCarteiraO := "" // Se o parâmetro cSinal for "+", considerar R=Receber, caso contrário considerar P=Pagar
Local cCarteiraD := "" // Se o parâmetro cSinal for "+", considerar R=Receber, caso contrário considerar P=Pagar
Local nValorO    := 0  // Valor na moeda da natureza de Origem (Se atentar a conversão)
Local nValorD    := 0  // Valor na moeda da natureza de Destino (Se atentar a conversão)
Local nVlrCor    := 0  // Valor na moeda nacional
Local aRetParamO := ARRAY(15) // Parâmetros para a função AtuSldNat() da natureza de origem
Local aRetParamD := ARRAY(15) // Parâmetros para a função AtuSldNat() da natureza de Destino
Local oTpConta   := JURTPCONTA():New()
Local nDecimal   := TamSX3('E5_TXMOEDA')[2]

Default cMoedaO   := ''
Default cMoedaD   := ''
Default cTpContO  := ''
Default cTpContD  := ''

cCarteiraO := oTpConta:GetRecPag(cTpContO, "O")
cCarteiraD := oTpConta:GetRecPag(cTpContD, "D")

nVlrCor    := JA201FConv(cMoedaNac, cMoedaLanc, nValorLanc, "8", dDataLan, , , , , , "2", nDecimal )[1]
nValorO    := Iif(cMoedaO == cMoedaLanc, nValorLanc, nValorCot)
nValorD    := Iif(cMoedaD == cMoedaLanc, nValorLanc, nValorCot)

If lAtuO
	aRetParamO[1]  := cNatO
	aRetParamO[2]  := dDataLan
	aRetParamO[3]  := cMoedaO
	aRetParamO[4]  := "3" // TipoSld, 3 = Realizado
	aRetParamO[5]  := cCarteiraO
	aRetParamO[6]  := nValorO
	aRetParamO[7]  := nVlrCor
	aRetParamO[8]  := cSinal
	aRetParamO[9]  := Nil // Periodo, NIL = Ambos
	aRetParamO[10] := "JURA241" // Nome do fonte que originou a movimentação.
	aRetParamO[11] := "OHB" // Alias
	aRetParamO[12] := nRecno // Recno pegar dentro da transação quando for insert
	aRetParamO[13] := nOper // Número da operação realizada na tela de lançamentos(Inclusão/Alteração/Exclusão)
	aRetParamO[14] := Nil
	aRetParamO[15] := Nil
Else
	aRetParamO := {}
EndIf

If lAtuD
	aRetParamD[1]  := cNatD
	aRetParamD[2]  := dDataLan
	aRetParamD[3]  := cMoedaD
	aRetParamD[4]  := "3" // TipoSld, 3 = Realizado
	aRetParamD[5]  := cCarteiraD
	aRetParamD[6]  := nValorD
	aRetParamD[7]  := nVlrCor
	aRetParamD[8]  := cSinal
	aRetParamD[9]  := Nil // Periodo, NIL = Ambos
	aRetParamD[10] := "JURA241" //Nome do fonte que originou a movimentação.
	aRetParamD[11] := "OHB" // Alias
	aRetParamD[12] := nRecno // Recno pegar dentro da transação quando for insert
	aRetParamD[13] := nOper // Número da operação realizada na tela de lançamentos(Inclusão/Alteração/Exclusão)
	aRetParamD[14] := Nil
	aRetParamD[15] := Nil
Else
	aRetParamD := {}
EndIf

aRet := {aRetParamO, aRetParamD}

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241ExcAtu(aPar)
Função executar a função AtuSldNat() conforme os parâmetros gerados pelo método BeforeTTS da classe JA241CM

@param aPar => Parâmetros gerados pelo método BeforeTTS da classe JA241CM

@author bruno.ritter
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241ExcAtu(oModel, aPar)
Local aPNatO   := {}
Local aPNatD   := {}
Local nRecno   := 0
Local nModelOp := oModel:GetOperation()
Local cFilAtu  := cFilAnt
Local cFilOri  := oModel:GetValue("OHBMASTER","OHB_FILORI")

ProcRegua( 0 )
IncProc()
IncProc()
IncProc()

If !Empty(aPar) .And. Len(aPar) == 2
	aPNatO := aPar[1]
	aPNatD := aPar[2]

	If nModelOp == MODEL_OPERATION_INSERT
		OHB->(DbSetOrder(1)) // OHB_FILIAL+OHB_CODIGO
		If OHB->(DbSeek(xFilial("OHB")+oModel:GetValue("OHBMASTER","OHB_CODIGO")))
			nRecno :=  OHB->(Recno())
		EndIF
	EndIf

	If nModelOp != MODEL_OPERATION_INSERT .Or. !Empty(nRecno)
		cFilAnt := cFilOri

		If Len(aPNatO) == 15
			Iif (nModelOp == MODEL_OPERATION_INSERT, aPNatO[12] := nRecno, Nil)
			AtuSldNat( aPNatO[1] ,aPNatO[2] ,aPNatO[3] ,aPNatO[4] ,aPNatO[5] ,;
					aPNatO[6] ,aPNatO[7] ,aPNatO[8] ,aPNatO[9] ,aPNatO[10],;
					aPNatO[11],aPNatO[12],aPNatO[13],aPNatO[14],aPNatO[15])
		EndIf

		If Len(aPNatD) == 15
			Iif (nModelOp == MODEL_OPERATION_INSERT, aPNatD[12] := nRecno, Nil)
			AtuSldNat( aPNatD[1] ,aPNatD[2] ,aPNatD[3] ,aPNatD[4] ,aPNatD[5] ,;
					aPNatD[6] ,aPNatD[7] ,aPNatD[8] ,aPNatD[9] ,aPNatD[10],;
					aPNatD[11],aPNatD[12],aPNatD[13],aPNatD[14],aPNatD[15])
		EndIf

		cFilAnt := cFilAtu
	EndIf

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J241VerAtu(oModel)
Função para verificar se deve atualizar/estornar o saldo da natureza
em uma operação de alteração.

@author bruno.ritter
@since 25/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241VerAtu(oModel)
Local aArea      := GetArea()
Local lAtuOrigem := .T.
Local lAtuDestin := .T.
Local aRet       := {}

If oModel:GetOperation() == MODEL_OPERATION_UPDATE
	OHB->(DbSetOrder(1)) // OHB_FILIAL+OHB_CODIGO
	If OHB->(DbSeek(xFilial("OHB") + oModel:GetValue("OHBMASTER", "OHB_CODIGO")))
		lAtuOrigem := OHB->OHB_NATORI != oModel:GetValue("OHBMASTER", "OHB_NATORI")
		lAtuDestin := OHB->OHB_NATDES != oModel:GetValue("OHBMASTER", "OHB_NATDES")

		If OHB->OHB_DTLANC  != oModel:GetValue("OHBMASTER","OHB_DTLANC") .Or.;
			OHB->OHB_CMOELC != oModel:GetValue("OHBMASTER","OHB_CMOELC") .Or.;
			OHB->OHB_VALOR  != oModel:GetValue("OHBMASTER","OHB_VALOR") .Or.;
			OHB->OHB_VALORC != oModel:GetValue("OHBMASTER","OHB_VALORC")
			lAtuOrigem := .T.
			lAtuDestin := .T.
		EndIf
	EndIf
EndIf

aRet := {lAtuOrigem, lAtuDestin}
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241Saldo(cNatureza)
Rotina para retornar o saldo da natureza.

@Return nRet Saldo no valor da moeda da natureza.

@author Luciano Pereira dos Santos
@since 01/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241Saldo(cNatureza)
Local nRet       := 0
Local cFilOrig := FwFldGet('OHB_FILORI')

nRet := JurSalNat(cNatureza, cFilOrig)

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241ValNat(cCampo)
Função utilizada para validação no dicionário.
Verifica se a natureza de origem e destino são de despesa para cliente, o que não é permitido.

@param cCampo => Campo que originou a chamada.

@Return lRet Se a natureza é válida.

@author ricardo.neves/bruno.ritter
@since 06/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241ValNat(cCampo)
	Local lRet        := .T.
	Local cNatDes     := ''
	Local cNatOrig    := ''
	Local oModel      := Nil

	lRet := JurValNat(cCampo) // Valida se a natureza existe, se é analítica, não bloqueada, com a moeda preenchida

	If lRet
		oModel     := FWModelActive()
		cNatOrig   := oModel:GetValue('OHBMASTER','OHB_NATORI')
		cNatDes    := oModel:GetValue('OHBMASTER','OHB_NATDES')
		If cNatOrig == cNatDes
			If J241IsDesp(cNatOrig)
				JurMsgErro(STR0029,,STR0030) // "Natureza de despesa para cliente na origem e no destino." //"Selecione uma Natureza diferente na origem ou no destino."
				lRet := .F.
			EndIf
		EndIf
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241OpDesp(oModel, nOperDesp)
Valida e prepara a despesa para inclusão, alteração ou exclusão de lançamento de despesa para cliente

@param oModel    => Modelo ativo
@param nOperDesp => Operacao para a Despesa (1=INSERT;2=UPDATE;3=DELETE)

@Return oModelNVY Retorna o modelo preparado da NVY para

@author ricardo.neves/bruno.ritter
@since 06/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241OpDesp(oModel, nOperDesp)
	Local aAreaNVY   := NVY->(GetArea())
	Local oModelDesp := Nil
	Local oModelNVY  := Nil
	Local oModelOHB  := oModel:GetModel("OHBMASTER")
	Local aErro      := {}
	Local cTpNatOri  := ''
	Local cCobraOld  := ''

	NVY->(DbSetOrder(1)) // NVY_FILIAL+NVY_COD
	If nOperDesp == MODEL_OPERATION_INSERT .Or. NVY->(DbSeek(xFilial("NVY") + oModelOHB:GetValue("OHB_CDESPD")))
		oModelDesp := FWLoadModel("JURA049")
		oModelDesp:SetOperation(nOperDesp)
		oModelDesp:Activate()

		If nOperDesp != MODEL_OPERATION_DELETE
			oModelNVY := oModelDesp:GetModel("NVYMASTER")
			oModelNVY:SetValue("NVY_CCLIEN", oModelOHB:GetValue("OHB_CCLID "))
			oModelNVY:SetValue("NVY_CLOJA" , oModelOHB:GetValue("OHB_CLOJD "))
			oModelNVY:SetValue("NVY_CCASO" , oModelOHB:GetValue("OHB_CCASOD"))
			oModelNVY:SetValue("NVY_DATA"  , oModelOHB:GetValue("OHB_DTDESP"))
			oModelNVY:SetValue("NVY_SIGLA" , oModelOHB:GetValue("OHB_SIGLA"))
			oModelNVY:SetValue("NVY_CTPDSP", oModelOHB:GetValue("OHB_CTPDPD"))
			oModelNVY:SetValue("NVY_QTD"   , oModelOHB:GetValue("OHB_QTDDSD"))
			oModelNVY:SetValue("NVY_COBRAR", oModelOHB:GetValue("OHB_COBRAD"))
			oModelNVY:SetValue("NVY_DESCRI", oModelOHB:GetValue("OHB_HISTOR"))
			oModelNVY:SetValue("NVY_CMOEDA", oModelOHB:GetValue("OHB_CMOELC"))
			oModelNVY:SetValue("NVY_CLANC" , oModelOHB:GetValue("OHB_CODIGO"))

			If oModelOHB:GetValue("OHB_COBRAD") == "2" //Não cobrável
				If nOperDesp == MODEL_OPERATION_INSERT
					oModelNVY:SetValue("NVY_OBSCOB", I18n(STR0034,{JURUSUARIO(__CUSERID)})) // "Despesa gerada como não cobrável pela sigla do participante: '#1'."

				Else //MODEL_OPERATION_UPDATE
					cCobraOld := JurGetDados('OHB', 1, xFilial("OHB") + oModelOHB:GetValue('OHB_CODIGO'), 'OHB_COBRAD')
					If cCobraOld == "1" // Cobrável
						oModelNVY:SetValue("NVY_OBSCOB", I18n(STR0034,{JURUSUARIO(__CUSERID)})) // "Despesa gerada como não cobrável pela sigla do participante: '#1'."

					EndIf
				EndIf
			EndIf

			cTpNatOri := JurGetDados('SED', 1, xFilial('SED') + oModelOHB:GetValue("OHB_NATORI"), 'ED_CCJURI')
			If cTpNatOri == '5'
				oModelNVY:SetValue("NVY_VALOR" , oModelOHB:GetValue("OHB_VALOR ") * -1)
			Else
				oModelNVY:SetValue("NVY_VALOR" , oModelOHB:GetValue("OHB_VALOR "))
			EndIf
		EndIf

		If oModelDesp:HasErrorMessage()
			aErro := oModelDesp:GetErrorMessage()
			JurMsgErro(STR0031,,aErro[7]) //"Erro ao atualizar Despesa:"
			oModelDesp := Nil

		ElseIf !oModelDesp:VldData()
			aErro := oModelDesp:GetErrorMessage()
			JurMsgErro(STR0031,,aErro[7]) //"Erro ao atualizar Despesa:"
			oModelDesp := Nil
		EndIf
	EndIf

	RestArea(aAreaNVY)

Return oModelDesp

//-------------------------------------------------------------------
/*/{Protheus.doc} J241AcDesp(oModel)
Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Despesa e retorna qual operação será executada.
Quando a origem for 1-Contas a Pagar, o retorno deverá ser 0.

@param oModel     => Modelo ativo

@Return nOperDesp => A operação que é necessário para atualizar a Despesa vinculada, retorna 0 quando a despesa não deve ser atualizada

@author bruno.ritter/ricardo.neves
@since 07/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241AcDesp(oModel)
Local nOperDesp  := 0
Local nModelOp   := oModel:GetOperation()
Local oModelOHB  := oModel:GetModel("OHBMASTER")
Local dDespNew   := oModelOHB:GetValue("OHB_DTDESP") // Data da despesa do lançamento: sempre preenchido quando o lançamento tem uma natureza de despesa para cliente.
Local dDespOld   := CtoD('')

If !(oModelOHB:GetValue("OHB_ORIGEM") $ "1|2") // Se NÃO for Contas a Pagar | Contas a Receber
	If nModelOp == MODEL_OPERATION_INSERT .Or.  nModelOp == MODEL_OPERATION_DELETE
		If !Empty(dDespNew)
			nOperDesp := nModelOp
		EndIf
	
	Else //MODEL_OPERATION_UPDATE
		dDespOld := JurGetDados('OHB', 1, xFilial('OHB') + oModel:GetValue("OHBMASTER", "OHB_CODIGO"), 'OHB_DTDESP')
		If !Empty(dDespNew) .And. !Empty(dDespOld) //Se o lançamento era e continua sendo com despesa
			nOperDesp := MODEL_OPERATION_UPDATE
	
		ElseIf !Empty(dDespNew) //Se o lançamento NÃO era de Despesa e agora é de Despesa
			nOperDesp := MODEL_OPERATION_INSERT
	
		ElseIf !Empty(dDespOld) //Se o lançamento era de Despesa e agora NÃO é mais de Despesa
			nOperDesp := MODEL_OPERATION_DELETE
	
		EndIf
	EndIf
EndIf

Return nOperDesp

//-------------------------------------------------------------------
/*/{Protheus.doc} J241IsDesp(cCodNat)
Verifica se a natureza tem o centro de custo de despesa para cliente.

@param cCodNat     => Código da Natureza

@Return lIsDespesa => Se o centro de custo é despesa para cliente

@author bruno.ritter/ricardo.neves
@since 08/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241IsDesp(cCodNat)
	Local oModel     := FWModelActive()
	Local oModelOHB  := oModel:GetModel("OHBMASTER")
	Local lIsDespesa := .F.
	Local cTpNatOri  := ''
	Local cTpNatDes  := ''

	Default cCodNat  := ''

	If Empty(cCodNat)
		cTpNatOri  := JurGetDados('SED', 1, xFilial('SED') + oModelOHB:GetValue('OHB_NATORI'), 'ED_CCJURI')
		cTpNatDes  := JurGetDados('SED', 1, xFilial('SED') + oModelOHB:GetValue('OHB_NATDES'), 'ED_CCJURI')
		lIsDespesa := cTpNatOri == '5' .Or. cTpNatDes == '5'
	Else
		lIsDespesa := JurGetDados('SED', 1, xFilial('SED') + cCodNat, 'ED_CCJURI') == '5'
	EndIf

Return lIsDespesa

//-------------------------------------------------------------------
/*/{Protheus.doc} J241CMDesp(oModelDesp)
Efetua o commit da despesa.

@param oModelDesp     => Modelo da NVY(Despesa)

@author bruno.ritter/ricardo.neves
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J241CMDesp(oModelDesp)
	ProcRegua( 0 )
	IncProc()
	IncProc()
	IncProc()

	If !Empty(oModelDesp)
		oModelDesp:CommitData()
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J241IniCBD()
Função do gatilho das naturezas para preencher o valor padrão "cobrar despesa?".

@Return cOpcao => Opção do campo cobrar despesa

@author bruno.ritter/ricardo.neves
@since 12/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241IniCBD()
	Local cOpcao := ''

	If J241IsDesp()
		If  Empty(FwFldGet('OHB_COBRAD'))
			cOpcao := '1'
		Else
			cOpcao := FwFldGet('OHB_COBRAD')
		EndIF
	Else
		cOpcao := ''
	EndIf
Return cOpcao

//-------------------------------------------------------------------
/*/{Protheus.doc} J241VldHis(cHist)
Validação do historico padrão

@Param cHist  Código do histórico padrão

@author Cristina Cintra
@since 03/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241VldHis(cHist)
Local lRet   := .T.

lRet := ExistCpo('OHA', cHist, 1)

If lRet .And. M->OHB_ORIGEM == "5" 
	lRet := JAVLDCAMPO('OHBMASTER', 'OHB_CHISTP', 'OHA', 'OHA_LANCAM', '1')
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241VldMd(oModel)
Validação da moeda de natureza x a moeda do banco relacionado a natureza

@Param oModel  Modelo OHBMASTER

@author Bruno Ritter
@since 06/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA241VldMd(oModel)
Local lRet       := .T.
Local oModelOHB  := oModel:GetModel("OHBMASTER")
Local cNatOrig   := oModelOHB:GetValue("OHB_NATORI")
Local cNatDest   := oModelOHB:GetValue("OHB_NATDES")
Local aRetNatO   := JurGetDados('SED', 1, xFilial('SED')+cNatOrig, {"ED_CMOEJUR", "ED_BANCJUR", "ED_CBANCO", "ED_CAGENC", "ED_CCONTA"})
Local aRetNatD   := JurGetDados('SED', 1, xFilial('SED')+cNatDest, {"ED_CMOEJUR", "ED_BANCJUR", "ED_CBANCO", "ED_CAGENC", "ED_CCONTA"})
Local cNatMoedaO := aRetNatO[1]
Local cNatMoedaD := aRetNatD[1]
Local cNatBancO  := aRetNatO[2]
Local cNatBancD  := aRetNatD[2]
Local cBancoOrg  := aRetNatO[3]
Local cBancoDst  := aRetNatD[3]
Local cAgengOrg  := aRetNatO[4]
Local cAgengDst  := aRetNatD[4]
Local cContaOrg  := aRetNatO[5]
Local cContaDst  := aRetNatD[5]
Local nMoedBancO := 0
Local nMoedBancD := 0

	If cNatBancO == "1" //Banco = Sim
		nMoedBancO := JurGetDados("SA6", 1, xFilial("SA6")+ cBancoOrg + cAgengOrg + cContaOrg, "A6_MOEDA")
		If nMoedBancO != Val(cNatMoedaO)
			lRet := .F.
			JurMsgErro(STR0037,,i18n(STR0038,{cNatOrig})) //"A moeda da natureza está diferente da moeda banco",,"Verifique o cadastro da natureza '#1'."
		EndIf
	EndIf

	If lRet .And. cNatBancD == "1" //Banco = Sim
		nMoedBancD := JurGetDados("SA6", 1, xFilial("SA6")+ cBancoDst + cAgengDst + cContaDst, "A6_MOEDA")
		If nMoedBancD != Val(cNatMoedaD)
			lRet := .F.
			JurMsgErro(STR0037,,i18n(STR0038,{cNatDest})) //"A moeda da natureza está diferente da moeda banco",,"Verifique o cadastro da natureza '#1'."
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241GerMBc()
Função para Gerar o Movimento Bancário a Pagar e Receber no Botão Ok na rotina de Lançamento (Modulo Juridico) via Rotina Automática FINA100.

@Return

@author Eduardo Augusto
@since 18/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J241GerMBc(oModel, nOperation)
Local aSaveLines	:= FWSaveRows()
If nOperation == 3 // MODEL_OPERATION_INSERT  // Inclusão
	Processa( {|| J241PrcMov(oModel)}, STR0039, STR0040 )	// "Gravando..." #  "Incluindo Movimento Bancário"
ElseIf nOperation == 4 // MODEL_OPERATION_UPDATE // Alterção
	Processa( {|| J241PrcMov(oModel)}, STR0041, STR0042 )	// "Atualizando..." # "Atualizando Movimento Bancário"
ElseIf nOperation == 5 // MODEL_OPERATION_DELETE  // Exclusao
	Processa( {|| J241PrcMov(oModel)}, STR0043, STR0044 )	// "Excluindo..." # "Excluindo Movimento Bancário"
EndIf

FWRestRows( aSaveLines )
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J241PrcMov(oModel)
Rotina para aglutinar o processamento do movimento

@Return Nil      - P=Pagar, R=Receber

@author Luciano.pereira
@since 26/07/2017
/*/
//-------------------------------------------------------------------
Static Function J241PrcMov(oModel)
Local nModelOp   := oModel:GetOperation()
Local aRetNatO   := {}
Local aRetNatD   := {}
Local cBancoNatO := ""
Local cBancoNatD := ""
Local cMoedaNatO := ""
Local cMoedaNatD := ""
Local nVlrLancO  := 0
Local nVlrLancD  := 0
Local cNatOrig   := oModel:GetValue("OHBMASTER", "OHB_NATORI")
Local cNatDest   := oModel:GetValue("OHBMASTER", "OHB_NATDES")
Local cOHBCod    := oModel:GetValue("OHBMASTER", "OHB_CODIGO")
Local cMoedaOHB  := oModel:GetValue("OHBMASTER", "OHB_CMOELC")
Local nValOHB    := oModel:GetValue("OHBMASTER", "OHB_VALOR")
Local nValConv   := oModel:GetValue("OHBMASTER", "OHB_VALORC")
Local dDataLanc  := oModel:GetValue("OHBMASTER", "OHB_DTLANC")
Local nCotacOrg  := 0
Local nCotacDst  := 0
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01')
Local nDecimal   := TamSX3('E5_TXMOEDA')[2]
Local nCotacOHB  := oModel:GetValue("OHBMASTER", "OHB_COTAC")
Local aRetVerAtu := {}
Local lAtuOrigem := .T.
Local lAtuDestin := .T.
Local lAtuSaldo  := .T.
Local cExcNatExp := ""

	ProcRegua( 0 )
	IncProc()
	IncProc()
	IncProc()

	If nModelOp == MODEL_OPERATION_UPDATE
		aRetVerAtu := J241VerAtu(oModel) // Verifica se deve atualizar o saldo quando for alteração
		lAtuOrigem := aRetVerAtu[1]
		lAtuDestin := aRetVerAtu[2]
		lAtuSaldo  := lAtuOrigem .Or. lAtuDestin

		//Verifica se precisa excluir apenas uma natureza
		If !lAtuOrigem .Or. !lAtuDestin
			cExcNatExp := Iif(lAtuOrigem, OHB->OHB_NATORI, OHB->OHB_NATDES)
		EndIf
	EndIf

	If lAtuSaldo
		aRetNatO   := JurGetDados('SED', 1, xFilial('SED')+cNatOrig, {"ED_BANCJUR", "ED_CMOEJUR"})
		aRetNatD   := JurGetDados('SED', 1, xFilial('SED')+cNatDest, {"ED_BANCJUR", "ED_CMOEJUR"})

		If Len(aRetNatO) == 2
			cBancoNatO := aRetNatO[1]
			cMoedaNatO := aRetNatO[2]
		EndIf

		If Len(aRetNatD) == 2
			cBancoNatD := aRetNatD[1]
			cMoedaNatD := aRetNatD[2]
		EndIf

		// Valor de Origem
		If cMoedaNatO == cMoedaOHB
			nVlrLancO := nValOHB
			nCotacOrg := GetCotacD(cMoedaNatO, dDataLanc)
		Else
			nVlrLancO := nValConv
			nCotacOrg := JA201FConv(cMoedaNac, cMoedaNatO, Round(nValConv/nCotacOHB, 2), "8", dDataLanc, , , , , , "2", nDecimal )[2]
		EndIf
		
		// Valor de Destino
		If cMoedaNatD == cMoedaOHB
			nVlrLancD := nValOHB
			nCotacDst := GetCotacD(cMoedaNatD, dDataLanc)
		Else
			nVlrLancD := nValConv
			nCotacDst := JA201FConv(cMoedaNac, cMoedaNatD, Round(nValConv/nCotacOHB, 2), "8", dDataLanc, , , , , , "2", nDecimal )[2]
		EndIf

		If nModelOp == MODEL_OPERATION_UPDATE .Or. nModelOp == MODEL_OPERATION_DELETE
			//Exclui o movimento bancario
			JurExcMov(cOHBCod, "JURA241", cExcNatExp)
		EndIf

		If cBancoNatO == "1" .AND. lAtuOrigem .And. (nModelOp == MODEL_OPERATION_UPDATE .Or. nModelOp == MODEL_OPERATION_INSERT)
			// Inclui o movimento bancario para natureza de origem
			JurIncMov(cNatOrig, 'O', cOHBCod, cMoedaNatO, nVlrLancO, dDataLanc, nCotacOrg)
		EndIf

		If cBancoNatD == "1" .AND. lAtuDestin .And. (nModelOp == MODEL_OPERATION_UPDATE .Or. nModelOp == MODEL_OPERATION_INSERT)
			// Inclui o movimento bancario para natureza de destino
			JurIncMov(cNatDest, 'D', cOHBCod, cMoedaNatD, nVlrLancD, dDataLanc, nCotacDst)
		EndIf
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241Event
Classe interna implementando o FWModelEvent, para execução de função
durante o commit.

@author bruno.ritter
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA241Event FROM FWModelEvent
	Data aParExtSld //Parâmetros que serão usados para a função atulização de saldo no estorno
	Data aParAtuSld //Parâmetros que serão usados para a função atulização de saldo
	Data oModelDesp //Model para inclusão de Despesa

	Method New()
	Method ModelPosVld()
	Method BeforeTTS()
	Method InTTS()
	Method Destroy()
End Class

//-------------------------------------------------------------------
/*/ { Protheus.doc } New()
New FWModelEvent
/*/
//-------------------------------------------------------------------
Method New() Class JA241Event
	Self:aParExtSld := {}
	Self:aParAtuSld := {}
	Self:oModelDesp := Nil
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Model.

@author bruno.ritter
@since 07/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA241Event
Local lRet       := .T.
Local nOperDesp  := 0
Local lIntFinanc := SuperGetMV("MV_JURXFIN",,.F.) //Habilita a integracao entre os modulos SIGAFIN - Financeiro e SIGAPFS - Juridico
Local lOrigJu049 := FwIsInCallStack("J049RepLan") // Quando a origem da operação for da JURA049(Despesa)
Local oModelOHB  := oModel:GetModel("OHBMASTER")
Self:oModelDesp  := Nil

    //Validacao cliente/loja igual os parametros:MV_JURTS5 e MV_JURTS6 ou MV_JURTS9 e MV_JURTS10
	If lRet .And. (oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE)
		lRet := JurCliLVld(oModel, oModelOHB:GetValue('OHB_CCLID'), oModelOHB:GetValue('OHB_CLOJD'))
	EndIf

	//Validação dos campos obrigatórios
	If lRet .And. !(oModel:GetValue("OHBMASTER", "OHB_ORIGEM") $ "1|2") //Não for origem CP/CR
		lRet := JA241VldOb(oModel)
	EndIf

	// Validação Calendário contábil x Lançamentos
	If lRet 
		lRet := JA241VldCal(oModel)
	EndIf

	//Validação da moeda da natureza x Banco
	If lRet 
		lRet := JA241VldMd(oModel)
	EndIf

	If lRet .And. lIntFinanc .And. !lOrigJu049
		//Verifica se deve atualizar despesa e qual o tipo da atualização (INSERT, UPDATE ou DELETE)
		nOperDesp := J241AcDesp(oModel)
		If nOperDesp > 0
			//Gera e valida modelo para INSERT/UPDATE/DELETE da Despesa
			Self:oModelDesp := J241OpDesp(oModel, nOperDesp)
			lRet := !Empty(Self:oModelDesp)
		EndIf
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BeforeTTS
Método que é chamado pelo MVC quando ocorrer as ações do commit antes da transação.

@author bruno.ritter
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method BeforeTTS(oModel, cModelId) Class JA241Event
Local nModelOp   := oModel:GetOperation()
Local oModelOHB  := oModel:GetModel("OHBMASTER")
Local cNatOrig   := oModelOHB:GetValue("OHB_NATORI")
Local cNatDest   := oModelOHB:GetValue("OHB_NATDES")

	If !Empty(Self:oModelDesp) .And. nModelOp != MODEL_OPERATION_DELETE
		If Self:oModelDesp:GetOperation() == MODEL_OPERATION_DELETE
			oModelOHB:LoadValue("OHB_CDESPD", "")

		Else //INSERT/UPDATE
			oModelOHB:LoadValue("OHB_CDESPD", Self:oModelDesp:GetValue("NVYMASTER","NVY_COD"))

		EndIf
	EndIf

	If nModelOp == MODEL_OPERATION_INSERT
		oModelOHB:LoadValue("OHB_CUSINC", JURUSUARIO(__CUSERID))
		Self:aParAtuSld := J241AtuSal(oModel)

	ElseIf nModelOp == MODEL_OPERATION_UPDATE
		oModelOHB:LoadValue("OHB_DTALTE", Date())
		oModelOHB:LoadValue("OHB_CUSALT", JURUSUARIO(__CUSERID))
		Self:aParAtuSld := J241AtuSal(oModel)
		Self:aParExtSld := J241AtuSal(oModel, .T.)

	ElseIf nModelOp == MODEL_OPERATION_DELETE
		Self:aParExtSld := J241AtuSal(oModel, .T.)
	EndIf

	// Atualiza os saldos da conta bancária quando for um lançamento digitado
	If oModel:GetValue("OHBMASTER", "OHB_ORIGEM") == "5" //Digitada
		J241GerMBc(oModel,nModelOp)
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método que é chamado pelo MVC quando ocorrer as ações do commit Após as gravações porém
antes do final da transação
@author bruno.ritter
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method InTTS(oModel, cModelId) Class JA241Event
Local nModelOp   := oModel:GetOperation()


	If nModelOp == MODEL_OPERATION_INSERT
		Processa( {|| J241ExcAtu(oModel,Self:aParAtuSld)}, STR0027, STR0028)// "Gravando." "Atualizando saldos das naturezas..."

	ElseIf nModelOp == MODEL_OPERATION_UPDATE
		Processa( {||J241ExcAtu(oModel,Self:aParExtSld),;
				     J241ExcAtu(oModel,Self:aParAtuSld)}, STR0027, STR0028)// "Gravando." "Atualizando saldos das naturezas..."

	ElseIf nModelOp == MODEL_OPERATION_DELETE
		Processa( {||J241ExcAtu(oModel,Self:aParExtSld)}, STR0027, STR0028)// "Gravando." "Atualizando saldos das naturezas..."
	EndIf

	If !Empty(Self:oModelDesp)
		Processa( {||J241CMDesp(Self:oModelDesp)}, STR0027, STR0032)// "Gravando." "Atualizando Despesa..."
	EndIf

	JFILASINC(oModel:GetModel(), "OHB", "OHBMASTER", "OHB_CODIGO") // Grava na Fila de Sincronização

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Destrutor da classe

@author bruno.ritter
@since 24/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method Destroy() Class JA241Event

	Self:aParExtSld := Nil
	Self:aParExtSld := Nil
	Self:oModelDesp := Nil

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA241VldCal
Validação Calendário Contábil x Lançamentos

@param oModel Modelo de dados de lançamentos

@author Jorge Luis Branco Martins Junior
@since 02/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA241VldCal(oModel)
Local lRet      := .T.
Local lCalBlock := .T.
Local cFilAtu   := cFilAnt
Local nI        := 1
Local aStruct   := {}
Local oModelOHB := oModel:GetModel("OHBMASTER")
Local cCpoLiber := ""
Local cCampo    := ""
Local cTitulo   := ""
Local oStruct   := FWFormStruct( 2, "OHB" )
Local nOper		:= oModel:GETOPERATION()
Local nOHBQtdLn := 0

	cCpoLiber := "OHB_CESCRO|OHB_CCUSTO|OHB_SIGLAO|OHB_CPARTO|OHB_CTRATO|OHB_DCUSTO|OHB_SIGLAO|OHB_CPARTO|OHB_DPARTO|OHB_CTRATO|OHB_DTRATO|OHB_CESCRO|OHB_DESCRO|"+;
					"OHB_CESCRD|OHB_CCUSTD|OHB_SIGLAD|OHB_CPARTD|OHB_CTRATD|OHB_DCUSTD|OHB_SIGLAD|OHB_CPARTD|OHB_DPARTD|OHB_CTRATD|OHB_DTRATD|OHB_CESCRD|OHB_DESCRD|"+;
						"OHB_CCLID|OHB_CLOJD|OHB_DCLID|OHB_CCASOD|OHB_DCASOD|OHB_QTDDSD|OHB_CTPDPD|OHB_DTPDPD|OHB_COBRAD|OHB_DTDESP"
	
	cFilAnt := oModel:GetValue("OHBMASTER","OHB_FILORI")
	
	lCalBlock := CtbValiDt(,oModel:GetValue("OHBMASTER","OHB_DTINCL"),.F.,,,{"PFS001"},)
	
	If !(lCalBlock)
		aStruct := oStruct:GetFields()
		nQtdStruct := Len(aStruct)
		IF nOper == MODEL_OPERATION_DELETE 
			lRet := .F.
		Else
			For nI := 1 to nQtdStruct
				cCampo  := aStruct[nI][1]
				If (cCampo == "OHB_SIGLA") .And. oModelOHB:IsFieldUpdated(cCampo,nI)
					lRet := .F.
					cTitulo := I18n(STR0053, {aStruct[nI][MODEL_FIELD_IDFIELD]}) //# "O Calendário Contáil esta bloqueado e o campo '#1' não pode ser alterado." 
					Exit
				ELSE
					If !(cCampo $ cCpoLiber) .And. oModelOHB:IsFieldUpdated(cCampo,nI)
						lRet := .F.
						cTitulo := I18n(STR0053, {aStruct[nI][MODEL_FIELD_IDFIELD]}) //# "O Calendário Contáil esta bloqueado e o campo '#1' não pode ser alterado." 
						Exit
					EndIf
				ENDIf
			Next nI
		EndIf
	EndIf
	
	If !lRet
		JurMsgErro(Iif(empty(cTitulo),STR0045,cTitulo),,I18n(STR0046,{cFilAnt})) //"Calendário Contábil bloqueado." -- "Verifique o bloqueio do processo 'PFS001' no Calendário Contábil da filial '#1', para o período da data do lançamento." 
	EndIf
	
	cFilAnt := cFilAtu


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241LancCR()
Cria os lançamentos (OHB) na baixa dos títulos a receber.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  nSE5Recno, numerico, Recno do registro SE5
@param  nRegCmp  , numerico, Recno do Título que está sendo usado para compensar

@author Bruno Ritter
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241LancCR(nRecnoSE1, nRecnoSE5, nRegCmp)
Local aAreas     := { SE1->(GetArea()) , SE5->(GetArea()) , SEV->(GetArea()) , GetArea() }
Local cBcoLanc   := ""
Local cAgeLanc   := ""
Local cCtaLanc   := ""
Local cMoedaLanc := ""
Local cNatDest   := ""
Local cChaveSEV  := ""
Local cChaveSE1  := ""
Local cHistLanc  := ""
Local cMoedaNat  := ""
Local cNatSEV    := ""
Local cDtBaixa   := StoD("  /  /  ")
Local cNatTrans  := JurBusNat("8") // Natureza cujo tipo é o 8-Transitória de Recebimento
Local cNatDespCl := JurBusNat("5") // Natureza cujo tipo é o 5-Despesa de Cliente
Local cNatHon    := PadR( SuperGetMV( 'MV_JNATFAT',, '' ), TamSX3( 'ED_CODIGO'  )[1] )
Local cNatDes    := PadR( SuperGetMV( 'MV_JNDESPE',, '' ), TamSX3( 'ED_CODIGO'  )[1] )

Local nTxLanc    := 0
Local nValorSEV  := 0
Local nSomaImpos := 0
Local nValorLiq  := 0
Local nNat       := 0
Local nLanc      := 0
Local nVlHon     := 0
Local nVlDesp    := 0

Local aSetValue  := {}
Local aSetFields := {}
Local aModelLanc := {}
Local aNatTrans  := {} // Naturezas para Transitória de Recebimento {Natureza , Valor}
Local aTransNat  := {} // Transitória de Recebimento para Naturezas {Natureza , Valor, Sequencia SE5}
Local aNaturezas := {} // Todas as naturezas para validações
Local aReceita   := {}

Local lAplicaImp := .T.
Local lLancOk    := .T.

SE1->(DbGoto(nRecnoSE1))
SE5->(DbGoto(nRecnoSE5))

If SE1->E1_TIPO == MVRECANT .And. !Empty(SE5->E5_BANCO) // Baixa de RA
	lLancOk := J241EstorRA(nRecnoSE1, nRecnoSE5)

ElseIf SE5->E5_MOTBX == 'CNF' // Cancelamento de Fatura
	lLancOk := .T.

ElseIf SE1->E1_TIPO != MVRECANT
	cMoedaLanc := SE5->E5_MOEDA
	nValorLiq  := SE5->E5_VALOR
	cDtBaixa   := SE5->E5_DATA
	cHistLanc  := SE5->E5_HISTOR
	cSeqSE5    := SE5->E5_SEQ
	nTxLanc    := Iif(SE5->E5_TXMOEDA == 0 , RecMoeda(Date(), cMoedaLanc), SE5->E5_TXMOEDA)
	cChaveSE1  := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
	cSE1Pai    := cChaveSE1 + SE1->E1_CLIENTE + SE1->E1_LOJA

	If !Empty(SE5->E5_BANCO)
		cBcoLanc   := SE5->E5_BANCO
		cAgeLanc   := SE5->E5_AGENCIA
		cCtaLanc   := SE5->E5_CONTA
		cNatDest   := JurBusNat("", cBcoLanc, cAgeLanc, cCtaLanc)
	Else
		SE1->(DbGoto(nRegCmp))
		cNatDest := SE1->E1_NATUREZ

		SE1->(DbGoto(nRecnoSE1))
	EndIf

	Aadd(aTransNat, {cNatDest, nValorLiq, cSeqSE5})
	Aadd(aNaturezas, cNatDest )

	// Verificar os impostos
	If SE1->E1_SALDO == 0
		SE1->(DbsetOrder(28)) // E1_FILIAL, E1_TITPAI
		SE1->( DbSeek(cSE1Pai) )

		While !SE1->( EOF() ) .And. AllTrim(cSE1Pai) == AllTrim((SE1->E1_FILIAL + SE1->E1_TITPAI))
			If SE1->E1_TIPO $ MVIRABT+"|"+MVINABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVCSABT+"|"+MVISS // IRRF, INSS, COFINS, PIS, CSLL, ISS
				// Sequencia é fixa, pois no cancelamento da baixa a sequencia não importa,
				//  qualquer cancelamento de baixa, os impostos voltam ficar em aberto.
				Aadd(aTransNat, {SE1->E1_NATUREZ, SE1->E1_VALOR, "00"} )
				Aadd(aNaturezas, SE1->E1_NATUREZ )
				nSomaImpos += SE1->E1_VALOR
			EndIf
			SE1->(DbSkip())
		EndDo

		SE1->(DbGoto(nRecnoSE1))
	EndIf

	// Títulos gerados pelo PFS
	If !Empty(SE1->E1_JURFAT)
		aReceita := JGetReceit(cChaveSE1, cSeqSE5)

		If !Empty(aReceita) .And. Len(aReceita) == 1 .And. Len(aReceita[1]) == 2

			nVlHon  := aReceita[1][1] + nSomaImpos
			lAplicaImp := .F.
			nVlDesp := aReceita[1][2]

			If nVlHon > 0
				Aadd(aNatTrans, {cNatHon, nVlHon, cSeqSE5} ) // Honorários
				Aadd(aNaturezas, cNatHon )
			EndIf

			If nVlDesp > 0
				Aadd(aNatTrans, {cNatDespCl, nVlDesp, cSeqSE5} ) // Despesa
				Aadd(aNaturezas, cNatDespCl )
			EndIf
		Else

			lLancOk := .F.
		EndIf

	//Multi Naturezas
	ElseIf SE5->E5_MULTNAT == "1"
		cChaveSEV := xFilial('SEV')
		cChaveSEV += SE1->E1_PREFIXO
		cChaveSEV += SE1->E1_NUM
		cChaveSEV += SE1->E1_PARCELA
		cChaveSEV += SE1->E1_TIPO
		cChaveSEV += SE1->E1_CLIENTE
		cChaveSEV += SE1->E1_LOJA
		cChaveSEV += "R"
		cChaveSEV += "2"
		cChaveSEV += SE5->E5_SEQ

		SEV->(DbsetOrder(4)) //EV_FILIAL, EV_PREFIXO, EV_NUM, EV_PARCELA, EV_TIPO, EV_CLIFOR, EV_LOJA, EV_RECPAG, EV_IDENT, EV_SEQ, EV_NATUREZ
		SEV->(DbSeek(cChaveSEV))

		While !SEV->( EOF() ) .And. cChaveSEV == SEV->EV_FILIAL + SEV->EV_PREFIXO + SEV->EV_NUM + SEV->EV_PARCELA + SEV->EV_TIPO + SEV->EV_CLIFOR + SEV->EV_LOJA + SEV->EV_RECPAG + SEV->EV_IDENT + SEV->EV_SEQ

			// Aplica imposto na natureza de honorário
			If SEV->EV_NATUREZ == cNatHon
				nValorSEV  := SEV->EV_VALOR + nSomaImpos
				lAplicaImp := .F.
			Else
				nValorSEV := SEV->EV_VALOR
			EndIf

			If SEV->EV_NATUREZ == cNatDes
				cNatSEV  := cNatDespCl
			Else
				cNatSEV := SEV->EV_NATUREZ
			EndIf

			Aadd(aNatTrans, {cNatSEV, nValorSEV} )
			Aadd(aNaturezas, cNatSEV )
			SEV->(DbSkip())
		EndDo

	Else
		Aadd(aNatTrans, {SE5->E5_NATUREZ, SE5->E5_VALOR} )
		Aadd(aNaturezas, SE5->E5_NATUREZ )
	EndIf

	If lLancOk
		// Se não achou a natureza de honorário, aplica o imposto na primeira natureza.
		If lAplicaImp
			aNatTrans[1][2] += nSomaImpos
		EndIf

		// Validações na natureza
		For nNat := 1 To Len(aNaturezas)
			cMoedaNat := JurGetDados("SED", 1, xFilial("SED")+aNaturezas[nNat], "ED_CMOEJUR" )
			If Empty(cMoedaNat)
				JurMsgErro(i18n(STR0048, {aNaturezas[nNat], RetTitle("ED_CMOEJUR")}) , , STR0049) // "Natureza '#1' está com o campo '#2' vazio." , "Informe a moeda no cadastro da natureza para finalizar a baixa."
				lLancOk := .F.
				Exit
			EndIf
		Next nNat
	EndIf

	If lLancOk
		nNat := 1
		For nNat := 1 To Len(aNatTrans)
			aAdd(aSetValue, {"OHB_NATORI" , aNatTrans[nNat][1] })
			aAdd(aSetValue, {"OHB_NATDES" , cNatTrans          })
			aAdd(aSetValue, {"OHB_ORIGEM" , "2"                }) // 2=Contas a Receber
			aAdd(aSetValue, {"OHB_DTLANC" , cDtBaixa           })
			aAdd(aSetValue, {"OHB_CMOELC" , cMoedaLanc         })
			aAdd(aSetValue, {"OHB_VALOR"  , aNatTrans[nNat][2] })
			If nTxLanc > 0
				aAdd(aSetValue, {"OHB_COTAC", nTxLanc })
			EndIf
			aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc })
			aAdd(aSetValue, {"OHB_FILORI" , cFilAnt   })
			aAdd(aSetValue, {"OHB_CRECEB" , cChaveSE1 })
			aAdd(aSetValue, {"OHB_SE5SEQ" , cSeqSE5   })

			aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, AClone(aSetValue)})
			aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, AClone(aSetFields)))

			ASize(aSetValue,0)
			ASize(aSetFields,0)

			If aModelLanc[Len(aModelLanc)] == Nil
				lLancOk := .F.
				ASize(aModelLanc, 0)
				Exit
			EndIf
		Next nNat
	EndIf

	If lLancOk
		nNat := 1
		For nNat := 1 To Len(aTransNat)
			aAdd(aSetValue, {"OHB_NATORI" , cNatTrans          })
			aAdd(aSetValue, {"OHB_NATDES" , aTransNat[nNat][1] })
			aAdd(aSetValue, {"OHB_ORIGEM" , "2"                }) // 2=Contas a Receber
			aAdd(aSetValue, {"OHB_DTLANC" , cDtBaixa           })
			aAdd(aSetValue, {"OHB_CMOELC" , cMoedaLanc         })
			aAdd(aSetValue, {"OHB_VALOR"  , aTransNat[nNat][2] })
			If nTxLanc > 0
				aAdd(aSetValue, {"OHB_COTAC", nTxLanc })
			EndIf
			aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc })
			aAdd(aSetValue, {"OHB_FILORI" , cFilAnt   })
			aAdd(aSetValue, {"OHB_CRECEB" , cChaveSE1 })
			aAdd(aSetValue, {"OHB_SE5SEQ" , aTransNat[nNat][3] })

			aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, AClone(aSetValue)})
			aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, AClone(aSetFields)))

			ASize(aSetValue,0)
			ASize(aSetFields,0)

			If aModelLanc[Len(aModelLanc)] == Nil
				lLancOk := .F.
				ASize(aModelLanc, 0)
				Exit
			EndIf
		Next nNat
	EndIf

	// Integração SIGAPFS x SIGAFIN - Criação de Lançamentos (OHB) no momento da baixa
	If !Empty(aModelLanc) .And. lLancOk
		For nLanc := 1 To Len(aModelLanc)
			lLancOk := aModelLanc[nLanc]:CommitData()

			If !lLancOk
				Exit
			EndIf
		Next
	EndIf
EndIf

ASize(aModelLanc, 0)
Aeval( aAreas , {|aArea| RestArea( aArea ) } )

Return lLancOk

//-------------------------------------------------------------------
/*/{Protheus.doc} J241EstorRA()
Utilizado na baixa do RA, para estorna o valor recebido debitando da conta do banco.

@author Bruno Ritter | Cris Cintra
@since 27/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241EstorRA(nRecnoSE1, nRecnoSE5)
Local aAreas     := { SE1->(GetArea()) , SE5->(GetArea()) , GetArea() }
Local cBcoLanc   := ""
Local cAgeLanc   := ""
Local cCtaLanc   := ""
Local cMoedaLanc := ""
Local cNatBanco  := ""
Local cChaveSE1  := ""
Local cHistLanc  := ""
Local cMoedaNat  := ""
Local cNatRA     := ""
Local cDtBaixa   := StoD("  /  /  ")
Local nTxLanc    := 0
Local nValor     := 0
Local nNat       := 0
Local aSetValue  := {}
Local aSetFields := {}
Local aNaturezas := {} // Todas as naturezas para validações
Local lLancOk    := .T.
Local oModelLanc := Nil

SE1->(DbGoto(nRecnoSE1))
SE5->(DbGoto(nRecnoSE5))

cMoedaLanc := SE5->E5_MOEDA
nValor     := SE5->E5_VALOR
cDtBaixa   := SE5->E5_DATA
cHistLanc  := SE5->E5_HISTOR
cSeqSE5    := SE5->E5_SEQ
nTxLanc    := Iif(SE5->E5_TXMOEDA == 0 , RecMoeda(Date(), cMoedaLanc), SE5->E5_TXMOEDA)
cChaveSE1  := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
cBcoLanc   := SE5->E5_BANCO
cAgeLanc   := SE5->E5_AGENCIA
cCtaLanc   := SE5->E5_CONTA
cNatBanco  := JurBusNat("", cBcoLanc, cAgeLanc, cCtaLanc)
cNatRA     := SE5->E5_NATUREZ

Aadd(aNaturezas, cNatBanco )
Aadd(aNaturezas, cNatRA    )

// Validações na natureza
For nNat := 1 To Len(aNaturezas)
	cMoedaNat := JurGetDados("SED", 1, xFilial("SED")+aNaturezas[nNat], "ED_CMOEJUR" )
	If Empty(cMoedaNat)
		JurMsgErro(i18n(STR0048, {aNaturezas[nNat], RetTitle("ED_CMOEJUR")}) , , STR0049) // "Natureza '#1' está com o campo '#2' vazio." , "Informe a moeda no cadastro da natureza para finalizar a baixa."
		lLancOk := .F.
		Exit
	EndIf
Next nNat

If lLancOk
	aAdd(aSetValue, {"OHB_NATORI" , cNatBanco   })
	aAdd(aSetValue, {"OHB_NATDES" , cNatRA      })
	aAdd(aSetValue, {"OHB_ORIGEM" , "2"         }) // 2=Contas a Receber
	aAdd(aSetValue, {"OHB_DTLANC" , cDtBaixa    })
	aAdd(aSetValue, {"OHB_CMOELC" , cMoedaLanc  })
	aAdd(aSetValue, {"OHB_VALOR"  , nValor      })
	If nTxLanc > 0
		aAdd(aSetValue, {"OHB_COTAC", nTxLanc })
	EndIf
	aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc })
	aAdd(aSetValue, {"OHB_FILORI" , cFilAnt   })
	aAdd(aSetValue, {"OHB_CRECEB" , cChaveSE1 })
	aAdd(aSetValue, {"OHB_SE5SEQ" , cSeqSE5   })

	aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
	oModelLanc := JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, aSetFields)

	lLancOk := !Empty(oModelLanc) .And. oModelLanc:CommitData()
EndIf

ASize(aSetValue,0)
ASize(aSetFields,0)
Aeval( aAreas , {|aArea| RestArea( aArea ) } )

Return lLancOk

//-------------------------------------------------------------------
/*/{Protheus.doc} J241DelLan()
Deleta Lançamentos gerados pelo contas a Receber/Pagar

@author Bruno Ritter | Cris Cintra
@since 27/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241DelLan(nRecnoSE1, nRecnoSE5, cChaveSE1, nRecnoSE2)
Local lRet        := .T.
Local aModelLanc  := {}
Local aModelImp   := {}
Local cSeqSE5     := ""
Local nLanc       := 0
Local cChave      := ""
Local cCarteira   := ""

Default nRecnoSE1 := 0
Default nRecnoSE5 := 0
Default cChaveSE1 := ""
Default nRecnoSE2 := 0

Do Case
	Case !Empty(nRecnoSE1)
		SE1->(dbGoto(nRecnoSE1))
		cChave  := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
		cCarteira  := "R"

	Case !Empty(cChaveSE1)
		cChave  := cChaveSE1
		cCarteira  := "R"

	Case !Empty(nRecnoSE2)
		SE2->(dbGoto(nRecnoSE2))
		cChave := SE2->E2_FILIAL +"|"+ SE2->E2_PREFIXO +"|"+ SE2->E2_NUM +"|"+ SE2->E2_PARCELA +"|"+ SE2->E2_TIPO +"|"+ SE2->E2_FORNECE +"|"+ SE2->E2_LOJA
		cCarteira  := "P"
End Do

If !Empty(nRecnoSE5) // Deleta quando for cancelmento de baixa
	SE5->(dbGoto(nRecnoSE5)) // JDelLanc Usa o Sequencia da SE5 posicionada.
	cSeqSE5 := SE5->E5_SEQ
	JurDelLanc(cChave, @aModelImp, cCarteira, "00") // Deletado os impostos

Else // Deleta quando for exclusão de título RA
	cSeqSE5 := SPACE(TamSX3("E5_SEQ")[1])
EndIf

lRet := JurDelLanc(cChave, @aModelLanc, cCarteira, cSeqSE5)

If !Empty(aModelLanc)
	For nLanc := 1 To Len(aModelLanc)
		lRet := aModelLanc[nLanc]:CommitData()

		If !lRet
			Exit
		EndIf
	Next
EndIf

If !Empty(aModelImp)
	nLanc := 1
	For nLanc := 1 To Len(aModelImp)
		lRet := aModelImp[nLanc]:CommitData()

		If !lRet
			Exit
		EndIf
	Next
EndIf

ASize(aModelLanc, 0)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J241InsAD()
Cria os lançamentos (OHB) na inclusão de RA e PA

@author Bruno Ritter
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241InsAD(nRecnoSE1, nRecnoSE2, nRecnoSE5)
Local aAreas     := { SE1->(GetArea()),  SE2->(GetArea()), SE5->(GetArea()), GetArea() }
Local cBcoLanc   := ""
Local cAgeLanc   := ""
Local cCtaLanc   := ""
Local cMoedaLanc := ""
Local cNatBanco  := ""
Local cChaveSE1  := ""
Local cChaveSE2  := ""
Local cHistLanc  := ""
Local cMoedaNat  := ""
Local cNatAdiant := ""
Local cDtLanc    := ""
Local nValor     := 0
Local nNat       := 0
Local aSetValue  := {}
Local aSetFields := {}
Local aNaturezas := {} // Todas as naturezas para validações
Local lLancOk    := .T.
Local oModelLanc := nil
Local lAdiantam  := .F.
Local cNatDest   := ""
Local cNatOrig   := ""
Local cOrigem    := ""
Local cNatTranPg := ""

Default nRecnoSE1 := 0
Default nRecnoSE2 := 0
Default nRecnoSE5 := 0

If nRecnoSE1 != 0
	SE1->(DbGoto(nRecnoSE1))
	cOrigem   := "2"
	lAdiantam := SE1->E1_TIPO == MVRECANT // Tipo = RA

	If lAdiantam
		cChaveSE1  := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO

		cBcoLanc   := SE1->E1_PORTADO
		cAgeLanc   := SE1->E1_AGEDEP
		cCtaLanc   := SE1->E1_CONTA
		cMoedaLanc := StrZero(SE1->E1_MOEDA,2)
		nValor     := SE1->E1_VALOR
		cDtLanc    := SE1->E1_EMISSAO
		cNatAdiant := SE1->E1_NATUREZ

		cHistLanc  := Iif(!Empty(SE1->E1_HIST), AllTrim(SE1->E1_HIST)+CRLF , "")
		cHistLanc  += STR0050+CRLF //"Inclusão de Recebimento Adiantado (RA)."
		cHistLanc  += RetTitle('E1_CLIENTE')+": "+SE1->E1_CLIENTE+CRLF
		cHistLanc  += RetTitle('E1_LOJA')+": "+SE1->E1_LOJA+CRLF
		cHistLanc  += STR0052+": "+cValToChar(Date()) //Data
	EndIf
EndIf

If nRecnoSE2 != 0 .And. nRecnoSE5 != 0
	SE2->(DbGoto(nRecnoSE2))
	SE5->(DbGoto(nRecnoSE5))
	cOrigem    := "1"
	lAdiantam  := SE2->E2_TIPO $ MVPAGANT // Tipo = PA
	cNatTranPg := JurBusNat("7")

	If lAdiantam
		cChaveSE2  := SE2->E2_FILIAL +"|"+ SE2->E2_PREFIXO +"|"+ SE2->E2_NUM +"|"+ SE2->E2_PARCELA +"|"+ SE2->E2_TIPO +"|"+ SE2->E2_FORNECE +"|"+ SE2->E2_LOJA

		cBcoLanc   := SE5->E5_BANCO
		cAgeLanc   := SE5->E5_AGENCIA
		cCtaLanc   := SE5->E5_CONTA
		cMoedaLanc := SE5->E5_MOEDA
		nValor     := SE5->E5_VALOR
		cDtLanc    := SE5->E5_DATA
		cNatAdiant := cNatTranPg

		cHistLanc  := Iif(!Empty(SE5->E5_HISTOR), AllTrim(SE5->E5_HISTOR)+CRLF , "")
		cHistLanc  += STR0054+CRLF //"Inclusão de Pagamento Adiantado (PA)."
		cHistLanc  += Iif(!Empty(SE5->E5_BENEF), RetTitle('E5_BENEF')+": "+SE5->E5_BENEF+CRLF, "")
		cHistLanc  += RetTitle('E2_FORNECE')+": "+SE2->E2_FORNECE+CRLF
		cHistLanc  += RetTitle('E2_LOJA')+": "+SE2->E2_LOJA+CRLF
		cHistLanc  += STR0052+": "+cValToChar(Date()) //Data
	EndIf
EndIf

If lAdiantam
	cNatBanco  := JurBusNat("", cBcoLanc, cAgeLanc, cCtaLanc)
	Aadd(aNaturezas, cNatAdiant)
	Aadd(aNaturezas, cNatBanco )

	// Validações na natureza
	For nNat := 1 To Len(aNaturezas)
		cMoedaNat := JurGetDados("SED", 1, xFilial("SED")+aNaturezas[nNat], "ED_CMOEJUR" )
		If Empty(cMoedaNat)
			JurMsgErro(i18n(STR0048, {aNaturezas[nNat], RetTitle("ED_CMOEJUR")}) , , STR0049) // "Natureza '#1' está com o campo '#2' vazio." , "Informe a moeda no cadastro da natureza para finalizar a baixa."
			lLancOk := .F.
			Exit
		EndIf
	Next nNat

	If lLancOk
		If cOrigem == "1"
			cNatOrig   := cNatBanco
			cNatDest   := cNatAdiant
		Else
			cNatOrig   := cNatAdiant
			cNatDest   := cNatBanco
		EndIf

		aAdd(aSetValue, {"OHB_NATORI" , cNatOrig   })
		aAdd(aSetValue, {"OHB_NATDES" , cNatDest   })
		aAdd(aSetValue, {"OHB_ORIGEM" , cOrigem    })
		aAdd(aSetValue, {"OHB_DTLANC" , cDtLanc    })
		aAdd(aSetValue, {"OHB_CMOELC" , cMoedaLanc })
		aAdd(aSetValue, {"OHB_VALOR"  , nValor     })
		aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc  })
		aAdd(aSetValue, {"OHB_FILORI" , cFilAnt    })
		If !Empty(cChaveSE1)
			aAdd(aSetValue, {"OHB_CRECEB" , cChaveSE1  })
		EndIf
		If !Empty(cChaveSE2)
			aAdd(aSetValue, {"OHB_CPAGTO" , cChaveSE2  })
		EndIf

		aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
		oModelLanc := JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, aSetFields)

		lLancOk := !Empty(oModelLanc) .And. oModelLanc:CommitData()
	EndIf

	ASize(aSetValue, 0)
	ASize(aSetFields, 0)
	oModelLanc := Nil
EndIf

Aeval( aAreas , {|aArea| RestArea( aArea ) } )
Return lLancOk

//-------------------------------------------------------------------
/*/{Protheus.doc} J241UpdRA()
Altera o lançamento (OHB) na alteração do RA

@author Bruno Ritter
@since 28/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J241UpdRA(nRecnoSE1)
Local aAreas     := { SE1->(GetArea()), GetArea() }
Local cHistLanc  := ""
Local aSetValue  := {}
Local aSetFields := {}
Local aSeek      := {}
Local aCpoSeek   := {}
Local aCodOHB    := {}
Local lLancOk    := .T.
Local oModelLanc := nil

SE1->(DbGoto(nRecnoSE1))
If SE1->E1_TIPO == MVRECANT // Tipo = RA
	cChaveSE1  := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO

	aAdd(aCpoSeek, {"OHB_SE5SEQ", SPACE(TamSX3("E5_SEQ")[1]) } )
	aAdd(aCpoSeek, {"OHB_CRECEB", cChaveSE1  } )

	aCodOHB := JGetInfOHB("OHB_CODIGO", aCpoSeek)

	If !Empty(aCodOHB) .And. Len(aCodOHB) == 1 .And. Len(aCodOHB[1]) == 1
		aAdd(aSeek, "OHB")
		aAdd(aSeek, 1)
		// Só pode existir um lançamento com vinculo ao título sem SE5SEQ,
		// pois é criado OHB com SE5SEQ vazio apenas na inclusão do RA
		aAdd(aSeek, xFilial("OHB") + aCodOHB[1][1])
	Else
		lLancOk := .F.
	EndIf

	If lLancOk
		cHistLanc  := Iif(!Empty(SE1->E1_HIST), SE1->E1_HIST+CRLF, "")
		cHistLanc  += STR0051+CRLF+CRLF // "Alteração de Recebimento Adiantado (RA)."
		cHistLanc  += AllTrim(RetTitle('A1_COD'))+": "+SE1->E1_CLIENTE+CRLF
		cHistLanc  += AllTrim(RetTitle('A1_LOJA'))+": "+SE1->E1_LOJA+CRLF
		cHistLanc  += STR0052+": "+cValToChar(Date()) //Data

		aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc  })
		aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
		oModelLanc := JurGrModel("JURA241", MODEL_OPERATION_UPDATE, aSeek, aSetFields)

		lLancOk := !Empty(oModelLanc) .And. oModelLanc:CommitData()
	EndIf

	ASize(aSetValue, 0)
	ASize(aSetFields, 0)
	oModelLanc := Nil
EndIf

Aeval( aAreas , {|aArea| RestArea( aArea ) } )
Return lLancOk

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetReceit()
Rotina para retorna o valor recebido em uma baixa de um CR

@author Bruno Ritter
@since 29/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JGetReceit(cChaveSE1, cSeqSE5)
Local cQuery := ""

cQuery := " SELECT "+CRLF
cQuery +=     " SUM(OHI.OHI_VLHCAS) HON, "+CRLF
cQuery +=     " SUM(OHI.OHI_VLDCAS) DESPESA "+CRLF
cQuery += " FROM " + RetSqlName("OHI") + " OHI "+CRLF
cQuery += " WHERE OHI.OHI_FILIAL = '" + xFilial("OHI") + "' "+CRLF
cQuery +=     " AND OHI_CHVTIT = '" + cChaveSE1 + "' "+CRLF
cQuery +=     " AND OHI_SE5SEQ = '" + cSeqSE5 + "' "+CRLF
cQuery +=     " AND OHI.D_E_L_E_T_ = ' ' "+CRLF
cQuery += " GROUP BY OHI.OHI_SE5SEQ "+CRLF

cQuery := ChangeQuery(cQuery)
aRet   := JurSQL(cQuery, {"HON", "DESPESA"})

Return aRet