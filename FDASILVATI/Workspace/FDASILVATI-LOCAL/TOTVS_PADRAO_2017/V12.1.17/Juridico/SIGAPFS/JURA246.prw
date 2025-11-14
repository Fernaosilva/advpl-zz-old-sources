#INCLUDE "JURA246.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA246
Itens de desdobramento

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA246(nOperacao)
Local lTransit := JurGetDados("SED", 1, xFilial("SED") + M->E2_NATUREZ, "ED_CCJURI") == "7" // Transitória de Pagamento

Default nOperacao := MODEL_OPERATION_UPDATE

If M->E2_NATUREZ == SE2->E2_NATUREZ

	If lTransit
		FWExecView( STR0003, 'JURA246', nOperacao, , { || .T. }, , , ) // "Itens de desdobramento"
	Else
		J246DIALOG(.F., nOperacao)
	EndIf

Else
	MsgAlert(STR0028) // "Houve alteração da Natureza. Confirme a alteração para preencher os detalhes/desdobramentos do título."
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Itens de desdobramento

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructSE2 := FWFormStruct( 1, "SE2" )
Local oStructFK7 := FWFormStruct( 1, "FK7" )
Local oEvent     := JA246Event():New()
Local oStructOHF := FWFormStruct( 1, "OHF" )
Local cChave     := ''

oStructSE2 := J246AddCpM(oStructSE2)

oModel:= MPFormModel():New( "JURA246", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "SE2MASTER", NIL         /*cOwner*/, oStructSE2, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddFields( "FK7MASTER", "SE2MASTER" /*cOwner*/, oStructFK7, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid(  "OHFDETAIL", "FK7MASTER" /*cOwner*/, oStructOHF, {|oGrid, nLine, cAction, cCampo| J246PreOHF(oModel, nLine, cAction, cCampo)} /*Pre-Validacao*/, {|| J246PosOHF(oModel)} /*Pos-Validacao*/, /*bPre*/, /*bPost*/ )

oModel:GetModel( "SE2MASTER" ):SetDescription( STR0004 ) // "Título"
oModel:GetModel( "OHFDETAIL" ):SetDescription( STR0003 ) // "Itens de desdobramento"

cChave := '"'+SE2->E2_FILIAL+'|'+SE2->E2_PREFIXO+'|'+SE2->E2_NUM+'|'+SE2->E2_PARCELA+'|'+SE2->E2_TIPO+'|'+SE2->E2_FORNECE+'|'+SE2->E2_LOJA+'"'

oModel:SetRelation("FK7MASTER", {{"FK7_FILIAL", "E2_FILIAL" }, {"FK7_ALIAS", "'SE2'"}, {"FK7_CHAVE" , cChave }} , FK7->(IndexKey(2)))
oModel:SetRelation("OHFDETAIL", {{"OHF_FILIAL", "E2_FILIAL" }, {"OHF_IDDOC", "FK7_IDDOC"}}, OHF->(IndexKey(1)))

oStructSE2:SetProperty("E2_PREFIXO", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_NUM"    , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_PARCELA", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_TIPO"   , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__NATURE", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__VENCTO", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__VENCRE", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__CMOEDA", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__VALOR" , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__VLRLIQ", MODEL_FIELD_WHEN, {||.F.})

oModel:GetModel("OHFDETAIL"):SetUniqueLine( {"OHF_CITEM"} )

oModel:SetOptional( "OHFDETAIL", .T. )
oModel:GetModel( "OHFDETAIL" ):SetDelAllLine( .T. )

oModel:InstallEvent("JA246Event", /*cOwner*/, oEvent)

oModel:SetActivate( {|oModel| JIniValDes(oModel, "OHF")} ) // Preenche os valores dos campos de total e saldo do desdobramento ao abrir a tela
oModel:SetVldActivate( { |oModel| J246VldACT( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Itens de desdobramento

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil
Local cAddCpo    := "E2_PREFIXO|E2_NUM|E2_PARCELA|E2_TIPO|E2__NATURE|E2__DNATUR|E2__VENCTO|E2__VENCRE|E2__CMOEDA|E2__DMOEDA|E2__VALOR|E2__VLRLIQ|E2__TOTDES|E2__SLDDES"
Local aOrdemCpo  := STRTOKARR(cAddCpo, "|")
Local oModel     := FWLoadModel( "JURA246" )
Local oStructSE2 := FWFormStruct( 2, "SE2", {|cCampo| J246SE2Cpo(cCampo,cAddCpo)})
Local oStructOHF := FWFormStruct( 2, "OHF" )
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStructSE2 := J246AddCpV(oStructSE2)
oStructSE2 := J246SE2Ord(oStructSE2, aOrdemCpo)

oStructOHF:RemoveField("OHF_IDDOC")
oStructOHF:RemoveField("OHF_CPART")
oStructOHF:RemoveField("OHF_CPART2")
oStructOHF:RemoveField("OHF_DTINCL")
If (cLojaAuto == "1") // Loja Automática
	oStructOHF:RemoveField("OHF_CLOJA")
EndIf

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("JURA246_SE2", oStructSE2, "SE2MASTER")
oView:AddGrid("JURA246_OHF" , oStructOHF, "OHFDETAIL")

oView:SetViewProperty( 'JURA246_OHF', "ENABLEDGRIDDETAIL", { 50 } )

oView:CreateHorizontalBox("FORMFIELD", 30)
oView:CreateHorizontalBox("FORMGRID",  70)

oView:SetOwnerView("JURA246_SE2", "FORMFIELD")
oView:SetOwnerView("JURA246_OHF", "FORMGRID")

oView:EnableTitleView("JURA246_OHF")

oView:EnableControlBar( .T. )
oView:AddIncrementField( 'OHFDETAIL', 'OHF_CITEM' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} J246SE2Cpo(cCampo)
Função para selecionar os campos do Model da tabela SE2

@param cCampo campo da estrutura.

@Return .T. para campos que ope

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246SE2Cpo(cCampo,cAddCpo)
Local lRet     := .F.
Local cNomeCpo := AllTrim(cCampo)

If cNomeCpo $ cAddCpo
	lRet := .T.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246AddCpM(oStruct)
Inclui campos no model através da função AddField

@Param oStruct Estrutura a ser adicionadas os campos

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246AddCpM(oStruct)
Local aNat    := TamSx3('ED_DESCRIC')
Local aCMoe   := TamSx3('CTO_MOEDA')
Local aDMoe   := TamSx3('CTO_SIMB')
Local aVal    := TamSx3('E2_VALOR')
Local aCodNat := TamSx3('E2_NATUREZ')
Local aVencto := TamSx3('E2_VENCTO')

Local cTitNat    := GetSx3Cache( 'E2_NATUREZ', 'X3_TITULO' )
Local cDesNat    := GetSx3Cache( 'E2_NATUREZ', 'X3_DESCRIC')
Local cTitVencto := GetSx3Cache( 'E2_VENCTO' , 'X3_TITULO' )
Local cDesVencto := GetSx3Cache( 'E2_VENCTO' , 'X3_DESCRIC')
Local cTitVencRe := GetSx3Cache( 'E2_VENCREA', 'X3_TITULO' )
Local cDesVencRe := GetSx3Cache( 'E2_VENCREA', 'X3_DESCRIC')
Local cTitValor  := GetSx3Cache( 'E2_VALOR'  , 'X3_TITULO' )
Local cDesValor  := GetSx3Cache( 'E2_VALOR'  , 'X3_DESCRIC')

Local nValor    := M->E2_VALOR
Local dDtVencto := M->E2_VENCTO
Local dDtVencRe := M->E2_VENCREA
Local nVlrLiq   := 0

If VALTYPE(M->E2_VALOR)=="N"
	nVlrLiq   := M->E2_VALOR

	If VALTYPE(M->E2_IRRF)=="N" .And. VALTYPE(M->E2_ISS)=="N" .And. VALTYPE(M->E2_INSS)=="N" .And.;
	   VALTYPE(M->E2_PIS)=="N" .And. VALTYPE(M->E2_COFINS)=="N" .And. VALTYPE(M->E2_CSLL)=="N"

		nVlrLiq := nVlrLiq - (M->E2_IRRF + M->E2_ISS + M->E2_INSS + M->E2_PIS + M->E2_COFINS + M->E2_CSLL)
	EndIf
EndIf

                //Titulo   , Descricao , Campo       , Tipo do campo , Tamanho    , Decimal    ,  bValid,  bWhen   , Lista , lObrigat,  bInicializador                          , é chave, é editável , é virtual
oStruct:AddField(STR0005   , STR0006   , 'E2__VLRLIQ', aVal[3]       , aVal[1]    , aVal[2]    ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__VLRLIQ', nVlrLiq   )} ,        ,            , .T.       ) // 'Vlr. Líquido' - 'Valor líquido'
oStruct:AddField(STR0007   , STR0008   , 'E2__DNATUR', aNat[3]       , aNat[1]    , aNat[2]    ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__DNATUR'            )} ,        ,            , .T.       ) // 'Desc. Natureza' - 'Descrição Natureza'
oStruct:AddField(STR0009   , STR0009   , 'E2__TOTDES', aVal[3]       , aVal[1]    , aVal[2]    ,        ,  {||.T.} ,       ,         , {|| J246InitP('E2__TOTDES'            )} ,        ,            , .T.       ) // 'Total Desdobramento'
oStruct:AddField(STR0010   , STR0010   , 'E2__SLDDES', aVal[3]       , aVal[1]    , aVal[2]    ,        ,  {||.T.} ,       ,         , {|| J246InitP('E2__SLDDES'            )} ,        ,            , .T.       ) // 'Saldo Desdobramento'
oStruct:AddField(STR0011   , STR0012   , 'E2__CMOEDA', aCMoe[3]      , aCMoe[1]   , aCMoe[2]   ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__CMOEDA'            )} ,        ,            , .T.       ) // 'Cód. Moeda' - 'Código da Moeda'
oStruct:AddField(STR0013   , STR0014   , 'E2__DMOEDA', aDMoe[3]      , aDMoe[1]   , aDMoe[2]   ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__DMOEDA'            )} ,        ,            , .T.       ) // 'Símb. Moeda' - 'Símbolo da Moeda'
oStruct:AddField(cTitNat   , cDesNat   , 'E2__NATURE', aCodNat[3]    , aCodNat[1] , aCodNat[2] ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__NATURE'            )} ,        ,            , .T.       ) // 'Natureza'
oStruct:AddField(cTitVencto, cDesVencto, 'E2__VENCTO', aVencto[3]    , aVencto[1] , aVencto[2] ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__VENCTO', dDtVencto )} ,        ,            , .T.       ) // 'Vencimento'
oStruct:AddField(cTitVencRe, cDesVencRe, 'E2__VENCRE', aVencto[3]    , aVencto[1] , aVencto[2] ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__VENCRE', dDtVencRe )} ,        ,            , .T.       ) // 'Vencimento Real'
oStruct:AddField(cTitValor , cDesValor , 'E2__VALOR' , aVal[3]       , aVal[1]    , aVal[2]    ,        ,  {||.F.} ,       ,         , {|| J246InitP('E2__VALOR' , nValor    )} ,        ,            , .T.       ) // 'Valor Título'

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J246AddCpV(oStruct, nTipo)
Inclui campos no view através da função AddField

@Param oStruct Estrutura a ser adicionadas os campos

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246AddCpV(oStruct)
Local cPict := Alltrim(X3Picture('E2_VALOR'))

Local cTitNat    := GetSx3Cache( 'E2_NATUREZ', 'X3_TITULO' )
Local cDesNat    := GetSx3Cache( 'E2_NATUREZ', 'X3_DESCRIC')
Local cTitVencto := GetSx3Cache( 'E2_VENCTO' , 'X3_TITULO' )
Local cDesVencto := GetSx3Cache( 'E2_VENCTO' , 'X3_DESCRIC')
Local cTitVencRe := GetSx3Cache( 'E2_VENCREA', 'X3_TITULO' )
Local cDesVencRe := GetSx3Cache( 'E2_VENCREA', 'X3_DESCRIC')
Local cTitValor  := GetSx3Cache( 'E2_VALOR'  , 'X3_TITULO' )
Local cDesValor  := GetSx3Cache( 'E2_VALOR'  , 'X3_DESCRIC')

                 //Campo     , Ordem, Titulo    , Descricao , Help , Tipo do campo, Picture, PictVar,   F3,  When, Folder, Group, Lista Combo, Tam Max Combo, Inic. Browse, Virtual
oStruct:AddField('E2__VLRLIQ', 'ZZ' , STR0005   , STR0006   , {}   , 'GET'        ,cPict   ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Vlr. Líquido' - 'Valor líquido'
oStruct:AddField('E2__DNATUR', 'ZZ' , STR0007   , STR0008   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Desc. Natureza' - 'Descrição Natureza'
oStruct:AddField('E2__TOTDES', 'ZZ' , STR0009   , STR0009   , {}   , 'GET'        ,cPict   ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Total Desdobramento'
oStruct:AddField('E2__SLDDES', 'ZZ' , STR0010   , STR0010   , {}   , 'GET'        ,cPict   ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Saldo Desdobramento'
oStruct:AddField('E2__CMOEDA', 'ZZ' , STR0011   , STR0012   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Cód. Moeda' - 'Código da Moeda'
oStruct:AddField('E2__DMOEDA', 'ZZ' , STR0013   , STR0014   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Símb. Moeda' - 'Símbolo da Moeda'
oStruct:AddField('E2__NATURE', 'ZZ' , cTitNat   , cDesNat   , {}   , 'GET'        ,'!@'    ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Natureza'
oStruct:AddField('E2__VENCTO', 'ZZ' , cTitVencto, cDesVencto, {}   , 'GET'        ,'!@'    ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Vencimento'
oStruct:AddField('E2__VENCRE', 'ZZ' , cTitVencRe, cDesVencRe, {}   , 'GET'        ,'!@'    ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Vencimento Real'
oStruct:AddField('E2__VALOR' , 'ZZ' , cTitValor , cDesValor , {}   , 'GET'        ,cPict   ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Valor Título'

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J246SE2Ord(oStruct, aOrdemCpo)
Ajusta a ordem dos campos na view da SE2.

@Param oStruct     Estrutura da SE2
@Param aOrdemCpo  Array com os campos ordenados

@Param oStruct Estrutura a ser adicionadas os campos
@Param nTipo   1- para adição no Model; 2 - para adição an View

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246SE2Ord(oStruct, aOrdemCpo)
Local nI := 1

For nI := 1 to Len(aOrdemCpo)

	oStruct:SetProperty(aOrdemCpo[nI], MVC_VIEW_ORDEM, RetAsc(Str(nI),2,.T.) )

Next nI

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J246InitP(cCampo)
Inicializador padrão dos campos virtuais da SE2

@param cCampo  Nome do campo que terá o inicializador atribuído
@param xValor  Valor do inicializador padrão

@author Luciano Pereira dos Santos
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246InitP(cCampo, xValor)
Local xRet   := Nil

Default xValor := Nil

Do Case
	Case cCampo == 'E2__DNATUR'
		xRet := POSICIONE("SED", 1, XFILIAL("SED") + M->E2_NATUREZ, 'ED_DESCRIC ')

	Case cCampo == 'E2__CMOEDA'
		xRet := PADL(M->E2_MOEDA, TamSx3('CTO_MOEDA')[1],'0')

	Case cCampo == 'E2__DMOEDA'
		xRet := POSICIONE('CTO',1,xFilial('CTO')+ PADL(M->E2_MOEDA, TamSx3('CTO_MOEDA')[1],'0'), 'CTO_SIMB')

	Case cCampo == 'E2__TOTDES'
		xRet := 0

	Case cCampo == 'E2__SLDDES'
		xRet := 0

	Case cCampo == 'E2__NATURE'
		xRet := M->E2_NATUREZ

	Otherwise // E2__VLRLIQ | E2__VENCTO | E2__VENCRE | E2__VALOR
		xRet := xValor

End Case

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246OpDesp(oModel, nOperDesp)
Valida e prepara a despesa para inclusão, alteração ou exclusão.

@param oModel    => Modelo ativo
@param nOperDesp => Operacao para a Despesa (1=INSERT;2=UPDATE;3=DELETE)

@Return oModelNVY Retorna o modelo preparado da NVY para

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246OpDesp(oModel)
	Local aModelDesp := {}
	Local oModelSE2  := oModel:GetModel("SE2MASTER")
	Local oModelFK7  := oModel:GetModel("FK7MASTER")
	Local oModelOHF  := oModel:GetModel("OHFDETAIL")
	Local cCobraOld  := ""
	Local lOk        := .T.
	Local nLine      := 1
	Local nQtdOHF    := oModelOHF:GetQTDLine()
	Local nOperDesp  := 0
	Local nUltimoDp  := 0

	For nLine := 1 To nQtdOHF
		nOperDesp := J246AcDesp(oModel, nLine) // Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Despesa

		If nOperDesp != 0 //Não é necessário atualizar despesa.
			If nOperDesp == MODEL_OPERATION_UPDATE
				cCobraOld := JurGetDados('OHF', 1, xFilial("OHF") + oModelOHF:GetValue('OHF_IDDOC') + oModelOHF:GetValue('OHF_CITEM'), 'OHF_COBRA')
			Else
				cCobraOld := ""
			EndIf

			aAdd (aModelDesp, JA049GerDp(nOperDesp,;
								oModelOHF:GetValue("OHF_CDESP"  , nLine),;
								oModelOHF:GetValue("OHF_CCLIEN" , nLine),;
								oModelOHF:GetValue("OHF_CLOJA"  , nLine),;
								oModelOHF:GetValue("OHF_CCASO"  , nLine),;
								oModelOHF:GetValue("OHF_DTDESP" , nLine),;
								oModelOHF:GetValue("OHF_SIGLA"  , nLine),;
								oModelOHF:GetValue("OHF_CTPDSP" , nLine),;
								oModelOHF:GetValue("OHF_QTDDSP" , nLine),;
								oModelOHF:GetValue("OHF_COBRA"  , nLine),;
								oModelOHF:GetValue("OHF_HISTOR" , nLine),;
								oModelSE2:GetValue("E2__CMOEDA"),;
								oModelOHF:GetValue("OHF_VALOR"  , nLine),;
								cCobraOld,;
								,;
								oModelFK7:GetValue("FK7_CHAVE"),;
								oModelOHF:GetValue("OHF_CITEM"  , nLine)))

			nUltimoDp := Len(aModelDesp)
			If Empty(aModelDesp[nUltimoDp])
				lOk        := .F.
				aModelDesp := {}
				Exit
			ElseIf nOperDesp == MODEL_OPERATION_INSERT
				oModelOHF:GoLine(nLine)
				oModelOHF:SetValue("OHF_CDESP", aModelDesp[nUltimoDp]:GetValue("NVYMASTER","NVY_COD"))
			ElseIf nOperDesp == MODEL_OPERATION_DELETE
				oModelOHF:GoLine(nLine)
				oModelOHF:SetValue("OHF_CDESP", "")
			EndIf
		EndIf
	Next nLine

Return {lOk, aModelDesp}

//-------------------------------------------------------------------
/*/{Protheus.doc} J246AcDesp(oModel)
Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Despesa e retorna qual operação será executada

@param oModel     => Modelo ativo

@Return nOperDesp => A operação que é necessário para atualizar a Despesa vinculada, retorna 0 quando não existe atualização para ser realizada.

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246AcDesp(oModel, nLine)
Local nOperDesp  := 0
Local oModelOHF  := oModel:GetModel("OHFDETAIL")
Local lNatDspNew := JurGetDados('SED', 1, xFilial('SED') + oModelOHF:GetValue("OHF_CNATUR", nLine), 'ED_CCJURI') == "5"
Local cNatOld    := JurGetDados('OHF', 1, xFilial('OHF') + oModelOHF:GetValue("OHF_IDDOC", nLine) + oModelOHF:GetValue("OHF_CITEM", nLine), 'OHF_CNATUR')
Local lNatDspOld := JurGetDados('SED', 1, xFilial('SED') + cNatOld, 'ED_CCJURI') == "5"

	If oModelOHF:IsInserted(nLine)
		Iif(lNatDspNew, nOperDesp := MODEL_OPERATION_INSERT, )

	ElseIf oModelOHF:IsDeleted(nLine)
		If lNatDspNew .And. lNatDspOld
			nOperDesp := MODEL_OPERATION_DELETE
		EndIf

	ElseIf oModelOHF:IsUpdated(nLine)
		If lNatDspNew .And. lNatDspOld //Se o lançamento era e continua sendo com despesa
			nOperDesp := MODEL_OPERATION_UPDATE

		ElseIf lNatDspNew //Se o lançamento NÃO era de Despesa e agora é de Despesa
			nOperDesp := MODEL_OPERATION_INSERT

		ElseIf lNatDspOld //Se o lançamento era de Despesa e agora NÃO é mais de Despesa
			nOperDesp := MODEL_OPERATION_DELETE

		EndIf
	EndIf

Return nOperDesp

//-------------------------------------------------------------------
/*/{Protheus.doc} J246CMDesp(aModelDesp)
Efetua o commit nas despesas.

@param aModelDesp     => Array com os Modelos da NVY(Despesa)

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246CMDesp(aModelDesp)
Local nQtdDesp := Len(aModelDesp)
Local nDesp    := 1
	ProcRegua( nQtdDesp )

	For nDesp := 1 To nQtdDesp
		aModelDesp[nDesp]:CommitData()
		IncProc()
	Next nDesp

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA246WHEN
When dos campos da OHF - Desdobramento financeiro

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
Function JA246WHEN()
Local lRet     := .T.
Local cCampo   := Alltrim(StrTran(ReadVar(),'M->',''))
Local cModelo  := "OHFDETAIL"
Local cNatur   := "OHF_CNATUR"
Local cEscrit  := "OHF_CESCR"
Local cCusto   := "OHF_CCUSTO"
Local cSigla   := "OHF_SIGLA2"
Local cRateio  := "OHF_CRATEI"
Local cClient  := "OHF_CCLIEN"
Local cLoja    := "OHF_CLOJA"
Local cCaso    := "OHF_CCASO"

	// Grupo Natureza
	If cCampo $ 'OHF_CESCR'
		lRet := JurWhNatCC("1", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	ElseIf cCampo $ 'OHF_CCUSTO'
		lRet := JurWhNatCC("2", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)
		
	ElseIf cCampo $ 'OHF_SIGLA2|OHF_CPART2'
		lRet := JurWhNatCC("3", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	ElseIf cCampo $ 'OHF_CRATEI'
		lRet := JurWhNatCC("4", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	// Grupo Despesa
	ElseIf cCampo $ 'OHF_CCLIEN|OHF_CLOJA|OHF_QTDDSP|OHF_COBRA|OHF_DTDESP|OHF_CTPDSP'
		lRet := JurWhNatCC("5", cModelo, cNatur, , , , , cClient, cLoja, cCaso)
		
	ElseIf cCampo $ 'OHF_CCASO'
		lRet := JurWhNatCC("6", cModelo, cNatur, , , , , cClient, cLoja, cCaso)
		
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246IniCBD()
Função do gatilho das naturezas para preencher o valor padrão "cobrar despesa?".

@Return cOpcao => Opção do campo cobrar despesa

@author bruno.ritter/ricardo.neves
@since 12/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246IniCBD()
Local cOpcao := ''
Local cCobra := FwFldGet('OHF_COBRA')

If JurGetDados('SED', 1, xFilial('SED') + FwFldGet('OHF_CNATUR'), 'ED_CCJURI') == '5'
		cOpcao := '1'
EndIf

Return cOpcao

//-------------------------------------------------------------------
/*/{Protheus.doc} J246VldEscr(cEscrit)
Validação do campo de Escritório

@Param cEscrit  Código do escritório

@author Luciano Pereira dos Santos
@since 05/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246VldEscr(cEscrit)
Local lRet   := .T.

lRet := ExistCpo('NS7', cEscrit, 1) .And. JAVLDCAMPO('OHFDETAIL', 'OHF_CESCR' ,'NS7' ,'NS7_ATIVO', '1')

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA246DESC
Retorna a descrição do caso. Chamado pelo inicializador padrão dos campos

@Param  - cCampo    Nome do campo para busca dos dados de Cliente e Loja

@Return - cRet      Descrição/Assunto do Caso

@author bruno.ritter
@since 05/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA246DESC(cCampo)
Local cRet     := ""
Default cCampo := ""

If !Empty(cCampo)
	If cCampo == 'OHF_DCASO'
		cRet := POSICIONE('NVE', 1, xFilial('NVE') + OHF->OHF_CCLIEN + OHF->OHF_CLOJA + OHF->OHF_CCASO, 'NVE_TITULO')
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author bruno.ritter
@since 07/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246ClxCa()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCaso     := ""

cClien := oModel:GetValue("OHFDETAIL", "OHF_CCLIEN")
cLoja  := oModel:GetValue("OHFDETAIL", "OHF_CLOJA")
cCaso  := oModel:GetValue("OHFDETAIL", "OHF_CCASO")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246VldHis(cHist)
Validação do historico padrão

@Param cHist  Código do hitórico padrão

@author Luciano Pereira dos Santos
@since 05/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246VldHis(cHist)
Local lRet   := .T.

lRet := ExistCpo('OHA', cHist, 1) .And. JAVLDCAMPO('OHFDETAIL', 'OHF_CHISTP' ,'OHA' ,'OHA_CTAPAG', '1')

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246PosOHF
Pós validação do grid OHF

Centro de Custo Jurídico (cCCNatur || cCCNatDest)
1 - Escritório
2 - Centro de Custos
3 - Profissional
4 - Tabela de Rateio
5 - Despesa Cliente
6 - Transitória de Pagamentos

@author bruno.ritter
@since 06/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246PosOHF(oModel)
Local lRet      := .T.

	lRet := JurVldNCC(oModel, "OHFDETAIL", "OHF_CNATUR", "OHF_CESCR", "OHF_CCUSTO", "OHF_CPART2", "OHF_SIGLA2", "OHF_CRATEI", "OHF_CCLIEN", "OHF_CLOJA", "OHF_CCASO", "OHF_CTPDSP", "OHF_QTDDSP", "OHF_COBRA ", "OHF_DTDESP", "OHF_CPART ", "OHF_SIGLA ")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246VldCli()
Validacao cliente/loja igual os parametros: MV_JURTS5 e MV_JURTS6 ou 
MV_JURTS9 e MV_JURTS10

@Param oModel  Modelo de dados

@author Jorge Luis Branco Martins Junior
@since 06/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246VldCli(oModel)
Local lRet       := .T.
Local oModelOHF  := oModel:GetModel("OHFDETAIL")
Local nLine      := 1
Local nQtdOHF    := oModelOHF:GetQtdLine()

If (oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE)
	For nLine := 1 To nQtdOHF
		If !oModelOHF:IsDeleted(nLine)
			lRet := JurCliLVld(oModel, oModelOHF:GetValue('OHF_CCLIEN', nLine), oModelOHF:GetValue('OHF_CLOJA', nLine))
			If !lRet
	   			Exit
			EndIf   
		EndIf
	Next nLine	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246VldACT(oModel)
Função de validação da ativação do modelo.

@author bruno.ritter
@since 07/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246VldACT(oModel)
Local lRet     := .T.
Local nOper    := oModel:GetOperation()
Local aArea    := GetArea()

 	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_DELETE
		If Empty(JURUSUARIO(__CUSERID))
			lRet := .F.
			JurMsgErro(STR0019,,STR0020) //"Não é possível executar alterações, pois o usuário não está vinculado a um participante." "Associe seu usuário a um participante para ter acesso a operação.
		EndIf

		//Valida se o título está com o status Em Aberto
		If lRet .And. SE2->E2_SALDO != SE2->E2_VALOR
			lRet := .F.
			JurMsgErro(STR0021,,STR0022) // "A situação do título é diferente de aberto." "Para manipular os desdobramentos, o título deve estar com situação em aberto."
		EndIf
	EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246PreOHF()
Função de pré validação do modelo OHF

@author bruno.ritter
@since 11/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246PreOHF(oModel, nLine, cAction, cCampo)
Local lRet       := .T.
Local oModelOHF  := oModel:GetModel("OHFDETAIL")
Local cIdDoc     := ""
Local cNatur     := ""
Local cCCNaturez := ""
Local cBxTPosPag := ""

//Se o campo OHF_CNATUR foi alterado é porque inicialmente ele não era do tipo "6"
If "CANSETVALUE" != cAction .And. !oModelOHF:IsFieldUpdated("OHF_CNATUR", nLine)
	cNatur     := oModelOHF:GetValue("OHF_CNATUR")
	cCCNaturez := JurGetDados("SED", 1, xFilial("SED")+cNatur, "ED_CCJURI")

	If cCCNaturez == "6" //Transitória pós pagamento
		cIdDoc  := oModelOHF:GetValue("OHF_IDDOC")
		OHG->(DbSetOrder(1))
		If OHG->(DbSeek(xFilial("OHG")+cIdDoc))
			lRet       := .F.
			cBxTPosPag := JurInfBox("ED_CCJURI", "6" )
			JurMsgErro(i18n(STR0023,{cBxTPosPag});//"Quando já existe um desdobramento pós pagamento lançado no título, não é possível alterar um desdobranto cujo a natureza é do tipo '6 - #1'."
			,,STR0024) //"Verifique as o desdobramento pós pagamento lançado para esse título."
		EndIf
	EndIf
EndIf

If lRet
	lRet := JAtuValDes("OHF", oModel, nLine, cAction)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA246Event
Classe interna implementando o FWModelEvent, para execução de função
durante o commit.

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA246Event FROM FWModelEvent
	Data aModelDesp //Model para inclusão de Despesa

	Method New()
	Method ModelPosVld()
	Method InTTS()
	Method Destroy()
End Class

//-------------------------------------------------------------------
/*/ { Protheus.doc } New()
New FWModelEvent
/*/
//-------------------------------------------------------------------
Method New() Class JA246Event
	Self:aModelDesp := {}
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Model.

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA246Event
Local lRet       := .T.
Local lOrigJu049 := FwIsInCallStack("J049RepDsb") // Quando a origem da operação for da JURA049(Despesa)
Local aRetTemp   := {} // Recebe retorno da função J246OpDesp
Self:aModelDesp  := {}

	// Valida cliente e loja nos desdobramentos
	lRet := J246VldCli(oModel)

	If lRet .And. !lOrigJu049
		//Gera e valida modelo para INSERT/UPDATE/DELETE da Despesa
		aRetTemp := J246OpDesp(oModel)
		If lRet := aRetTemp[1]
			Self:aModelDesp := aRetTemp[2]
		EndIf
	EndIf
	
	// Validação Calendário contábil x Lançamentos
	If lRet 
		lRet := JA246VldCal(oModel)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método que é chamado pelo MVC quando ocorrer as ações do commit Após as gravações porém
antes do final da transação
@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method InTTS(oModel, cModelId) Class JA246Event

If !Empty(Self:aModelDesp)
	Processa ( {||J246CMDesp(Self:aModelDesp)}, STR0001, STR0002)// "Gravando." "Atualizando Despesa..."
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Destrutor da classe

@author bruno.ritter
@since 04/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method Destroy() Class JA246Event
	Self:aModelDesp := Nil
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J246DIALOG()
Monta a tela para o Desdobramento após a inclusão do título a pagar.

@param  lConfirma  Indica que a chamada foi feita na confirmação do título
@param  nOperacao  Operação realizada (1-Visualização / 4-Alteração)

@author Nivia Ferreira | Bruno Ritter
@since 09/02/18
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246DIALOG(lConfirma, nOperacao)
Local aArea       := GetArea()
Local lRet        := .T.
Local aSize       := {}
Local oLayer      := FWLayer():new()
Local oModel      := Nil
Local oModelOHF   := Nil
Local oMainColl   := Nil
Local oScroll     := Nil
Local oPanel      := Nil
Local nSaveRec    := SE2->(Recno())
Local nAltura     := 0
Local nSizeTela   := 0
Local nCoordPos   := 95
Local lScroll     := .F.
Local nValorSE2   := M->E2_VALOR
Local cNaturSE2   := M->E2_NATUREZ
Local cCCJuri     := JurGetDados("SED", 1, xFilial("SED") + cNaturSE2, "ED_CCJURI")
Local lCCJuriDef  := !Empty(cCCJuri) // Indica se a natureza tem Centro de Custo Jurídico definido
Local lVisualiza  := .F.

Private oDlg      := Nil
Private oCliOr    := Nil
Private oDesCli   := Nil
Private oLojaOr   := Nil
Private oLojaOrF3 := Nil
Private oCodNat   := Nil
Private oDesNat   := Nil
Private oVlTit    := Nil
Private oSiglSol  := Nil
Private oNomSigl  := Nil
Private oCodEsc   := Nil
Private oDesEsc   := Nil
Private oCodCc    := Nil
Private oDesCc    := Nil
Private oSigPart  := Nil
Private oDesPart  := Nil
Private oCodRate  := Nil
Private oDesRate  := Nil
Private oCasoOr   := Nil
Private oDesCas   := Nil
Private oCodDesp  := Nil
Private oDesDesp  := Nil
Private oQtdDes   := Nil
Private oDtDesp   := Nil
Private oCbDesp   := Nil
Private oCodHp    := Nil
Private oHistor   := Nil

Private cCliOr    := ""
Private cLojaOr   := ""

Default lConfirma := .F.
Default nOperacao := MODEL_OPERATION_UPDATE

lVisualiza := nOperacao == 1

If AliasInDic("OHF")
	oModel    := FWLoadModel("JURA246")
	cCliOr    := CriaVar('OHF_CCLIEN', .F.) // Filtro do F3 caso
	cLojaOr   := CriaVar('OHF_CLOJA',  .F.) // Filtro do F3 caso

	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()
	oModelOHF := oModel:GetModel("OHFDETAIL")

	Do Case
		Case Empty(cCCJuri) .Or. cCCJuri $ "5" // Não definido ou Despesa de Cliente
			nSizeTela := 740
			nScroll   := 340
		Case cCCJuri $ "1|3|4" // Escritório / Profissional / Tabela de Rateio
			nSizeTela := 560
			nScroll   := 250
		Case cCCJuri $ "2"     // Escritório e Centro de Custo
			nSizeTela := 620
			nScroll   := 280
	End Case

	// Retorna o tamanho da tela
	aSize   := MsAdvSize(.F.)
	nAltura := (aSize[6]*0.95) // Diminui 5% da altura.

	If nSizeTela > 0 .And. nSizeTela < nAltura
		nAltura := nSizeTela
		lScroll := .F.
	Else
		nScroll := 460
		lScroll := .T.
	EndIf

	DEFINE MSDIALOG oDlg TITLE STR0025 FROM 0,0 TO nAltura,545 PIXEL //"Detalhes do Contas a Pagar"

	// Cria objeto Scroll
	oScroll := TScrollArea():New(oDlg,01,01,365,545)
	oScroll:Align := CONTROL_ALIGN_ALLCLIENT

	// Cria painel
	@ 000,000 MSPANEL oPanel OF oScroll SIZE 290, nScroll

	oLayer:init(oPanel,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
	oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
	oMainColl := oLayer:GetColPanel( 'MainColl' )

	// Define objeto painel como filho do scroll
	oScroll:SetFrame( oPanel )

	//-----------------
	// "Cód Natureza" //
	oCodNat := TJurPnlCampo():New(005,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CNATUR")) ,("OHF_CNATUR"),{|| },{|| },,,,'SEDOHF')
	oCodNat:SetWhen({|| J246DlgVal(@oModel, "OHF_CNATUR", cNaturSE2, cCCJuri) .And. .F. })
	oCodNat:SetValue(cNaturSE2)


	// "Desc Naturez" //
	oDesNat := TJurPnlCampo():New(005,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DNATUR")) ,("ED_DESCRIC"),{|| },{|| },,,)
	oDesNat:SetWhen({||.F.})

	//-----------------
	// "Vl. Título." //
	oVlTit := TJurPnlCampo():New(035,015,90,022,oMainColl, STR0027 ,("OHF_SALDO"),{|| },{|| },,,) // "Vl. Título"
	oVlTit:SetWhen({|| J246DlgVal(@oModel, "OHF_VALOR", nValorSE2, cCCJuri) .And. .F. })
	oVlTit:SetValue(nValorSE2)

	//-----------------
	// "Sigla Solic." //
	oSiglSol := TJurPnlCampo():New(065,015,060,022,oMainColl, AllTrim(RetTitle("OHF_SIGLA")) ,("RD0_SIGLA"),{|| },{|| },,,,'RD0ATV')
	oSiglSol:SetValid({|| J246DlgVal(@oModel, "OHF_SIGLA", oSiglSol:GetValue(), cCCJuri)})
	oSiglSol:SetWhen({||oModelOHF:CanSetValue("OHF_SIGLA")})
	oSiglSol:Enable(!lVisualiza)

	// "Nome Solic" //
	oNomSigl := TJurPnlCampo():New(065,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DPART ")) ,("OHF_DPART "),{|| },{|| },,,,)
	oNomSigl:SetWhen({||.F.})

	//-----------------
	
	If cCCJuri $ "1|2" .Or. !lCCJuriDef // Escritório / Escritório - Centro de Custo / Não Definido

		// "Escritório  " //
		oCodEsc := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CESCR")) ,("OHF_CESCR"),{|| },{|| },,,,'NS7ATV')
		oCodEsc:SetValid({|| J246DlgVal(@oModel, "OHF_CESCR", oCodEsc:GetValue(), cCCJuri)})
		oCodEsc:SetWhen({||oModelOHF:CanSetValue("OHF_CESCR")})
		oCodEsc:Enable(!lVisualiza)

		// "Desc. Escrit" //
		oDesEsc := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DESCR")) ,("OHF_DESCR"),{|| },{|| },,,,)
		oDesEsc:SetWhen({||.F.})

		nCoordPos += 30

		//-----------------

		If cCCJuri == "2" .Or. !lCCJuriDef // Escritório - Centro de Custo / Não Definido

			// "Centro Custo" //
			oCodCc := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CCUSTO")) ,("OHF_CCUSTO"),{|| },{|| },,,,'CTTNS7')
			oCodCc:SetValid({||J246DlgVal(@oModel, "OHF_CCUSTO", oCodCc:GetValue(), cCCJuri)})
			oCodCc:SetWhen({||oModelOHF:CanSetValue("OHF_CCUSTO")})
			oCodCc:Enable(!lVisualiza)

			//"Desc C Custo" //
			oDesCc := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DCUSTO")) ,("OHF_DCUSTO"),{|| },{|| },,,,)
			oDesCc:SetWhen({||.F.})

			nCoordPos += 30

		EndIf
	
	EndIf

	//-----------------
	
	If cCCJuri == "3" .Or. !lCCJuriDef // Profissional / Não Definido
	
		// "Sigla Partic" //
		oSigPart := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_SIGLA2")) ,("RD0_SIGLA"),{|| },{|| },,,,'RD0ATV')
		oSigPart:SetValid({||J246DlgVal(@oModel, "OHF_SIGLA2", oSigPart:GetValue(), cCCJuri)})
		oSigPart:SetWhen({||oModelOHF:CanSetValue("OHF_SIGLA2")})
		oSigPart:Enable(!lVisualiza)

		// "Nome Part." //
		oDesPart := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DPART2")) ,("OHF_DPART2"),{|| },{|| },,,,)
		oDesPart:SetWhen({||.F.})

		nCoordPos += 30
	
	EndIf

	//-----------------
	
	If cCCJuri == "4" .Or. !lCCJuriDef // Tabela de Rateio / Não Definido
	
		// "Tab. Rateio " //
		oCodRate := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CRATEI")) ,("OH6_CODIGO"),{|| },{|| },,,,'OH6')
		oCodRate:SetValid({||J246DlgVal(@oModel, "OHF_CRATEI", oCodRate:GetValue(), cCCJuri)})
		oCodRate:SetWhen({||oModelOHF:CanSetValue("OHF_CRATEI")})
		oCodRate:Enable(!lVisualiza)

		// "Desc. Rateio" //
		oDesRate := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DRATEI")) ,("OHF_DRATEI"),{|| },{|| },,,,)
		oDesRate:SetWhen({||.F.})

		nCoordPos += 30

	EndIf

	//-----------------
	
	If cCCJuri == "5" // Despesa de Cliente
	
		// "Cód Cliente" //
		oCliOr := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CCLIEN")) ,("OHF_CCLIEN"),{|| },{|| },,,,'SA1NUH')
		oCliOr:SetValid({||J246DlgVal(@oModel, "OHF_CCLIEN", oCliOr:GetValue(), cCCJuri)})
		oCliOr:SetWhen({||oModelOHF:CanSetValue("OHF_CCLIEN")})
		oCliOr:Enable(!lVisualiza)
		oCliOr:SetChange({|| cCliOr  := oCliOr:GetValue(),;
		                     cLojaOr := oLojaOr:GetValue()})

		// "Loja do F3, usado pois a função de valid apaga a loja quando o preenchimento veio do F3" //
		oLojaOrF3 := TJurPnlCampo():New(nCoordPos,085,030,022,oMainColl, "" ,("OHF_CLOJA "),{|| },{|| },,,)
		oLojaOrF3:SetValid({||J246DlgVal(@oModel, "OHF_CLOJA", oLojaOrF3:GetValue(), cCCJuri)})
		oLojaOrF3:SetWhen({||oModelOHF:CanSetValue("OHF_CLOJA")})
		oLojaOrF3:SetChange({|| cCliOr := oCliOr:GetValue(),;
								cLojaOr:= oLojaOr:GetValue()})
		oLojaOrF3:Visible(.F.)

		// "Loja" //
		oLojaOr := TJurPnlCampo():New(nCoordPos,085,030,022,oMainColl, "" ,("OHF_CLOJA "),{|| },{|| },,,)
		oLojaOr:SetValid({||J246DlgVal(@oModel, "OHF_CLOJA", oLojaOr:GetValue(), cCCJuri)})
		oLojaOr:SetWhen({||oModelOHF:CanSetValue("OHF_CLOJA")})
		oLojaOr:Enable(!lVisualiza)
		oLojaOr:SetChange({|| cCliOr := oCliOr:GetValue(),;
							cLojaOr:= oLojaOr:GetValue()})

		// "NOME CLIENTE" //
		oDesCli := TJurPnlCampo():New(nCoordPos,115,140,022,oMainColl, AllTrim(RetTitle("OHF_DCLIEN")) ,("OHF_DCLIEN"),{|| },{|| },,,)
		oDesCli:SetWhen({||.F.})

		nCoordPos += 30

		//-----------------
		// "Código Caso" //
		oCasoOr := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CCASO")) ,("OHF_CCASO"),{|| },{|| },,,,'NVEORI')
		oCasoOr:SetValid({||J246DlgVal(@oModel, "OHF_CCASO", oCasoOr:GetValue(), cCCJuri)})
		oCasoOr:SetWhen({||oModelOHF:CanSetValue("OHF_CCASO")})
		oCasoOr:Enable(!lVisualiza)

		// "Desc. Caso" //
		oDesCas := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DCASO")) ,("OHF_DCASO"),{|| },{|| },,,)
		oDesCas:SetWhen({||.F.})

		nCoordPos += 30

		//-----------------
		// "Tipo Despesa" //
		oCodDesp := TJurPnlCampo():New(nCoordPos,015,060,022,oMainColl, AllTrim(RetTitle("OHF_CTPDSP")) ,("NRH_COD"),{|| },{|| },,,,'NRH')
		oCodDesp:SetValid({|| J246DlgVal(@oModel, "OHF_CTPDSP", oCodDesp:GetValue(), cCCJuri)})
		oCodDesp:SetWhen({|| oModelOHF:CanSetValue("OHF_CTPDSP") })
		oCodDesp:Enable(!lVisualiza)

		// "Desc Tp Desp" //
		oDesDesp := TJurPnlCampo():New(nCoordPos,085,170,022,oMainColl, AllTrim(RetTitle("OHF_DTPDSP")) ,("NRH_DESC"),{|| },{|| },,,,)
		oDesDesp:SetWhen({||.F.})

		nCoordPos += 30

		//-----------------
		// "Qtd despesa " //
		oQtdDes := TJurPnlCampo():New(nCoordPos,015,040,022,oMainColl, AllTrim(RetTitle("OHF_QTDDSP")) ,("OHF_QTDDSP"),{|| },{|| },,,,)
		oQtdDes:SetValid({|| J246DlgVal(@oModel, "OHF_QTDDSP", oQtdDes:GetValue(), cCCJuri)})
		oQtdDes:SetWhen({|| oModelOHF:CanSetValue("OHF_QTDDSP") })
		oQtdDes:Enable(!lVisualiza)

		// "Data Despesa" //
		oDtDesp := TJurPnlCampo():New(nCoordPos,085,060,022,oMainColl, AllTrim(RetTitle("OHF_DTDESP")) ,("OHF_DTDESP"),{|| },{|| },,,)
		oDtDesp:SetValid({|| J246DlgVal(@oModel, "OHF_DTDESP", oDtDesp:GetValue(), cCCJuri)})
		oDtDesp:SetWhen({|| oModelOHF:CanSetValue("OHF_DTDESP") })
		oDtDesp:Enable(!lVisualiza)

		//-----------------
		// "Cobrar Desp?" //
		oCbDesp := TJurPnlCampo():New(nCoordPos,155,060,025,oMainColl, AllTrim(RetTitle("OHF_COBRA")) ,("OHF_COBRA"),{|| },{|| },,,,)
		oCbDesp:SetValid({|| J246DlgVal(@oModel, "OHF_COBRA", oCbDesp:GetValue(), cCCJuri)})
		oCbDesp:SetWhen({|| oModelOHF:CanSetValue("OHF_COBRA") })
		oCbDesp:Enable(!lVisualiza)

		nCoordPos += 30

	EndIf

	// "Cód Hist Pad" //
	oCodHp := TJurPnlCampo():New(nCoordPos,015,080,022,oMainColl, AllTrim(RetTitle("OHF_CHISTP")) ,("OHF_CHISTP"),{|| },{|| },,,)
	oCodHp:SetValid({|| J246DlgVal(@oModel, "OHF_CHISTP", oCodHp:GetValue(), cCCJuri)})
	oCodHp:SetWhen({|| oModelOHF:CanSetValue("OHF_CHISTP") })
	oCodHp:Enable(!lVisualiza)

	nCoordPos += 30

	//-----------------
	// "Histórico   " //
	oHistor := TJurPnlCampo():New(nCoordPos,015,200,090,oMainColl, AllTrim(RetTitle("OHF_HISTOR")) ,("OHF_HISTOR"),{|| },{|| },,,,)
	oHistor:SetValid({|| J246DlgVal(@oModel, "OHF_HISTOR", oHistor:GetValue(), cCCJuri)}) 
	oHistor:SetWhen({|| oModelOHF:CanSetValue("OHF_HISTOR") })
	oHistor:Enable(!lVisualiza)

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar;
			(oDlg,;
			{|| IIf(J246Commit(@oModel),oDlg:End(),lRet := .F.)},;
			{|| IIf(lConfirma, J246DelOHF(), Nil), oDlg:End() },,; //"Sair"
			/*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

	oModel:DeActivate()
	SE2->(dbGoto(nSaveRec))
	
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246Commit()
Botão de ok da dialog, valida e inclui do Desdobramento.

@param oModel  Modelo de dados de Detalhes / Desdobramentos

@author Nivia Ferreira | Bruno Ritter
@since 15/02/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246Commit(oModel)
Local lRet     := .T.
Local aErro    := {}
Local aArea    := GetArea()

	If !(oModel:VldData() .And. oModel:CommitData())
		aErro := oModel:GetErrorMessage(.T.)
		Help("",1,"HELP",,aErro[6],1,,,,,,,{aErro[7]})
		lRet := .F.
	EndIf

	RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246DlgVal()
Valid dos campos da Dialog.
Valida os campos e preenheche os campos referente aos gatilhos da OHF

@param oModel    Modelo de dados de Detalhes / Desdobramentos
@param cCampo    Campo que será atualizado
@param cValue    Valor que será indicado no cCampo
@param cCCJuri   Centro de Custo Jurídico da natureza indicada no título

@author Nivia Ferreira | Bruno Ritter
@since 15/02/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246DlgVal(oModel, cCampo, cValue, cCCJuri)
Local aErro      := {}
Local lRet       := .T.
Local oModelOHF  := oModel:GetModel("OHFDETAIL")
Local lCCJuriDef := !Empty(cCCJuri) // Indica se a natureza tem Centro de Custo Jurídico definido

	lRet := oModelOHF:SetValue(cCampo, cValue)

	If lRet .And. cCCJuri == "5" .And. !Empty(oLojaOrF3:GetValue())
		lRet := oModelOHF:SetValue("OHF_CLOJA", oLojaOrF3:GetValue())
		oLojaOrF3:SetValue(CriaVar('OHF_CLOJA',  .F.))
	EndIf

	If lRet
		oCodNat:SetValue( oModelOHF:GetValue("OHF_CNATUR"))
		oDesNat:SetValue( oModelOHF:GetValue("OHF_DNATUR"))
		oSiglSol:SetValue(oModelOHF:GetValue("OHF_SIGLA "))
		oNomSigl:SetValue(oModelOHF:GetValue("OHF_DPART" ))
		If cCCJuri $ "1|2" .Or. !lCCJuriDef
			oCodEsc:SetValue( oModelOHF:GetValue("OHF_CESCR "))
			oDesEsc:SetValue( oModelOHF:GetValue("OHF_DESCR "))
			If cCCJuri == "2" .Or. !lCCJuriDef
				oCodCc:SetValue(  oModelOHF:GetValue("OHF_CCUSTO"))
				oDesCc:SetValue(  oModelOHF:GetValue("OHF_DCUSTO"))
			EndIf
		EndIf
		If cCCJuri == "3" .Or. !lCCJuriDef
			oSigPart:SetValue(oModelOHF:GetValue("OHF_SIGLA2"))
			oDesPart:SetValue(oModelOHF:GetValue("OHF_DPART2"))
		EndIf
		If cCCJuri == "4" .Or. !lCCJuriDef
			oCodRate:SetValue(oModelOHF:GetValue("OHF_CRATEI"))
			oDesRate:SetValue(oModelOHF:GetValue("OHF_DRATEI"))
		EndIf
		If cCCJuri == "5"
			oCliOr:SetValue(  oModelOHF:GetValue("OHF_CCLIEN"))
			oLojaOr:SetValue( oModelOHF:GetValue("OHF_CLOJA "))
			oDesCli:SetValue( oModelOHF:GetValue("OHF_DCLIEN"))
			oCasoOr:SetValue( oModelOHF:GetValue("OHF_CCASO "))
			oDesCas:SetValue( oModelOHF:GetValue("OHF_DCASO "))
			oCodDesp:SetValue(oModelOHF:GetValue("OHF_CTPDSP"))
			oDesDesp:SetValue(oModelOHF:GetValue("OHF_DTPDSP"))
			oQtdDes:SetValue( oModelOHF:GetValue("OHF_QTDDSP"))
			oDtDesp:SetValue( oModelOHF:GetValue("OHF_DTDESP"))
			oCbDesp:SetValue( oModelOHF:GetValue("OHF_COBRA "))
		EndIf
		oCodHp:SetValue(  oModelOHF:GetValue("OHF_CHISTP"))
		oHistor:SetValue( oModelOHF:GetValue("OHF_HISTOR"))
	Else
		aErro := oModel:GetErrorMessage(.T.)
		Help("",1,"HELP",,aErro[6],1,,,,,,,{aErro[7]}) 
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246AtuOHF()
Realiza a atualização dos detalhes / desdobramentos quando houver
alteração de natureza ou outros dados no título.

Uso no cadastro de título a pagar (FINA050 - SIGAFIN)

@param lInclui   Indica se a operação é inclusão
@param nRecno    Recno do título SE2

@author Jorge Martins / Cristina Cintra
@since 13/03/18
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246AtuOHF(lInclui, nRecno)
Local lRet         := .T.
Local lConfirma    := .T. // Indica que a chamada foi feita na confirmação do título
Local lAtuTransit  := .F. // Indica se a natureza atual é Transitória de Pagamento
Local lOldTransit  := .F. // Indica se a natureza antiga é Transitória de Pagamento
Local nOpc         := MODEL_OPERATION_UPDATE
Local cOldNatSE2   := IIf(Type('cOldNatPFS') <> 'U', cOldNatPFS, "")
Local cNatTrans    := AllTrim(JurBusNat("7")) // Natureza Transitória de Pagamento

Default nRecno := SE2->(Recno())

SE2->(dbGoto(nRecno))

lAtuTransit := AllTrim(SE2->E2_NATUREZ) == cNatTrans
lOldTransit := AllTrim(cOldNatSE2)      == cNatTrans

If !lInclui
	// Se não houve alteração de natureza
	If cOldNatSE2 == SE2->E2_NATUREZ
		J246AltOHF() // Altera os campos (ex. Valor) no detalhe / desdobramento
	
	// Se a natureza atual ou a anterior forem transitória de pagamento, excluí os registros de detalhes / desdobramento
	ElseIf lAtuTransit .Or. lOldTransit
		J246DelOHF()
	EndIf
EndIf

// Se ocorreu alteração de natureza abre a tela de detalhe / desdobramento para preenchimento
If cOldNatSE2 <> SE2->E2_NATUREZ
	If lAtuTransit
		FWExecView( STR0003, 'JURA246', nOpc, , { || .T. }, , , ) // "Itens de desdobramento"
	Else
		J246DIALOG(lConfirma, nOpc)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246DelOHF()
Realiza a exclusão dos detalhes / desdobramentos quando houver
alteração de natureza no título, ou quando for PA - "Pagamento Adiantado".

@author Jorge Martins / Cristina Cintra
@since 13/03/18
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246DelOHF(nSE2Recno)
Local oModel      := FWLoadModel("JURA246")
Local oModelOHF   := Nil
Local nQtdOHF     := 0
Local nLine       := 0
Local lRet        := .T.
Default nSE2Recno := 0

If nSE2Recno != 0
	SE2->(dbGoTo(nSE2Recno))
EndIf

	oModel:SetOperation( MODEL_OPERATION_UPDATE )
	oModel:Activate()
	oModelOHF := oModel:GetModel("OHFDETAIL")

	nQtdOHF := oModelOHF:GetQtdLine()
			
	For nLine := 1 To nQtdOHF
		oModelOHF:GoLine( nLine )
		oModelOHF:DeleteLine()
	Next

	lRet := J246Commit(oModel)

	oModel:DeActivate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246AltOHF()
Realiza as alterações nos detalhes / desdobramentos quando houver
alterações no título e não for necessário abrir a tela de
detalhes / desdobramentos.

@author Jorge Martins
@since 13/03/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J246AltOHF()
Local oModel    := FWLoadModel("JURA246")
Local oModelOHF := Nil
Local nQtdOHF   := 0
Local nLine     := 0
Local lRet      := .T.

	oModel:SetOperation( MODEL_OPERATION_UPDATE )
	oModel:Activate()
	oModelOHF := oModel:GetModel("OHFDETAIL")

	nQtdOHF := oModelOHF:GetQtdLine()

	// Atualiza o campo de valor somente se existir "1" detalhe / desdobramento
	If AllTrim(cOldNatPFS) == AllTrim(SE2->E2_NATUREZ) .And. nQtdOHF == 1
		oModelOHF:GoLine( 1 )
		
		If !Empty(oModelOHF:GetValue("OHF_CNATUR"))
			oModelOHF:SetValue("OHF_VALOR", SE2->E2_VALOR)

			lRet := J246Commit(oModel)
		EndIf
	EndIf

	oModel:DeActivate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA246VldCal
Validação Calendário Contábil x Lançamentos

@param oModel Modelo de dados de lançamentos

@author Anderson Carvalho
@since 05/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA246VldCal(oModel)
Local lRet      := .T.
Local lCalBlock := .T.
Local cFilAtu   := cFilAnt
Local nI        := 1
Local nLine     := 1
Local aStruct   := {}
Local oModelOHF := oModel:GetModel("OHFDETAIL")
Local cCpoLiber := ""
Local cCampo    := ""
Local cTitulo   := ""
Local oStruct   := FWFormStruct( 2, "OHF" )
Local nOHFQtdLn := 0

cCpoLiber := "OHF_CPART2|OHF_DPART2|"+;
				"OHF_CRATEI|OHF_DRATEI|"+;
					"OHF_CCLIEN|OHF_CLOJA|OHF_DCLIEN|OHF_CCASO|OHF_CRATEI|OHF_DRATEI|OHF_DCASO|OHF_CTPDSP|OHF_DTPDSP|OHF_QTDDSP|OHF_CCUSTO|OHF_DCUSTO|"+;
						"OHF_CESCR|OHF_DESCR|OHF_SIGLA2|OHF_CPART2|OHF_DPART2|OHF_COBRA|OHF_DTDESP"
						
cFilAnt := oModel:GetValue("SE2MASTER", "E2_FILIAL")

lCalBlock := CtbValiDt(,oModel:GetValue("OHFDETAIL", "OHF_DTINCL"),.F.,,,{"PFS001"},)

If !(lCalBlock)
	aStruct := oStruct:GetFields()
	nQtdStruct := Len(aStruct)
	nOHFQtdLn := oModelOHF:GetQtdLine()
		For nLine := 1 to nOHFQtdLn
			If oModelOHF:IsInserted(nLine) .OR. oModelOHF:IsDeleted(nLine)
				lRet := .F.
				Exit
			Else
				For nI := 1 to nQtdStruct
					cCampo  := aStruct[nI][1]
					If (cCampo == "OHF_SIGLA") .And. oModelOHF:IsFieldUpdated(cCampo, nLine)
						lRet := .F.
						cTitulo := I18n(STR0031, {aStruct[nI][MODEL_FIELD_IDFIELD]}) //# "O Calendário Contáil esta bloqueado e o campo '#1' não pode ser alterado." 
						Exit	
					Else
						If !(cCampo $ cCpoLiber) .And. oModelOHF:IsFieldUpdated(cCampo, nLine)
							lRet := .F.
							cTitulo := I18n(STR0031, {aStruct[nI][MODEL_FIELD_IDFIELD]}) //# "O Calendário Contáil esta bloqueado e o campo '#1' não pode ser alterado." 
							Exit
						EndIf
					EndIf
				Next nI
			EndIf
		Next nLine

EndIf

If !lRet
	JurMsgErro(Iif(empty(cTitulo),STR0029,cTitulo),,I18n(STR0030,{cFilAnt})) //"Calendário Contábil bloqueado." -- "Verifique o bloqueio do processo 'PFS001' no Calendário Contábil da filial '#1', para o período da data do lançamento." 
EndIf

cFilAnt := cFilAtu

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J246IncPA()
Inclui um desdobramento para o título de PA - Pagamento adiantado

@param nRecnoSE2    Recno do título SE2

@author Bruno Ritter
@since 26/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J246IncPA(nRecnoSE2)
Local lRet       := .T.
Local oModel     := FWLoadModel("JURA246")
Local oModelOHF  := Nil
Local cNatTranPg := JurBusNat("7")

	SE2->(DbGoTo(nRecnoSE2))
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()
	oModelOHF := oModel:GetModel("OHFDETAIL")

	oModelOHF:SetValue("OHF_CNATUR", cNatTranPg)
	oModelOHF:SetValue("OHF_VALOR" , SE2->E2_VALOR)
	oModelOHF:SetValue("OHF_HISTOR", STR0032) // "Inclusão de Pagamento Adiantado (PA)."

	lRet := J246Commit(oModel)

	oModel:DeActivate()

Return lRet