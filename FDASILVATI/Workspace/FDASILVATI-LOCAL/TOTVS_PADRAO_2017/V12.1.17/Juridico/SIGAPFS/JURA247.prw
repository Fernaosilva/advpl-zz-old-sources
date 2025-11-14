#INCLUDE "JURA247.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA247
Itens de desdobramento pós pagamento

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA247(nOperacao)
Default nOperacao := MODEL_OPERATION_UPDATE

FWExecView( STR0001, 'JURA247', nOperacao, , { || .T. }, , , ) // "Itens de desdobramento pós pagamento

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Itens de desdobramento pós pagamento

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructSE2 := FWFormStruct( 1, "SE2" )
Local oStructFK7 := FWFormStruct( 1, "FK7" )
Local oEvent     := JA247Event():New()
Local oStructOHG := FWFormStruct( 1, "OHG" )
Local oStructOHF := FWFormStruct( 1, "OHF" )
Local cChave     := ''

oStructSE2 := J247AddCpM(oStructSE2)

oModel:= MPFormModel():New( "JURA247", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "SE2MASTER", NIL         /*cOwner*/, oStructSE2, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddFields( "FK7MASTER", "SE2MASTER" /*cOwner*/, oStructFK7, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid(  "OHGDETAIL", "FK7MASTER" /*cOwner*/, oStructOHG, {|oGrid, nLine, cAction| JAtuValDes("OHG", oModel, nLine, cAction)} /*Pre-Validacao*/, {|| J247PosOHG(oModel)} /*Pos-Validacao*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid(  "OHFDETAIL", "FK7MASTER" /*cOwner*/, oStructOHF, /*Pre-Validacao*/, /*Pos-Validacao*/, /*bPre*/, /*bPost*/ )


oModel:GetModel( "SE2MASTER" ):SetDescription( STR0002 ) // "Título"
oModel:GetModel( "OHGDETAIL" ):SetDescription( STR0001 ) // "Itens de desdobramento pós pagamento"
oModel:GetModel( "OHFDETAIL" ):SetDescription( STR0028 ) // "Desdobramentos"

cChave := '"'+SE2->E2_FILIAL+'|'+SE2->E2_PREFIXO+'|'+SE2->E2_NUM+'|'+SE2->E2_PARCELA+'|'+SE2->E2_TIPO+'|'+SE2->E2_FORNECE+'|'+SE2->E2_LOJA+'"'

oModel:SetRelation("FK7MASTER", {{"FK7_FILIAL", "E2_FILIAL" }, {"FK7_ALIAS", "'SE2'"}, {"FK7_CHAVE" , cChave }} , FK7->(IndexKey(2)))
oModel:SetRelation("OHGDETAIL", {{"OHG_FILIAL", "E2_FILIAL" }, {"OHG_IDDOC", "FK7_IDDOC"}}, OHG->(IndexKey(1)))
oModel:SetRelation("OHFDETAIL", {{"OHF_FILIAL", "E2_FILIAL" }, {"OHF_IDDOC", "FK7_IDDOC"}}, OHF->(IndexKey(1)))

oStructSE2:SetProperty("E2_PREFIXO", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_NUM"    , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_PARCELA", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_TIPO"   , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_NATUREZ", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_VENCTO" , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_VENCREA", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__CMOEDA", MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2_VALOR"  , MODEL_FIELD_WHEN, {||.F.})
oStructSE2:SetProperty("E2__VLRLIQ", MODEL_FIELD_WHEN, {||.F.})

oModel:GetModel( "OHFDETAIL" ):SetOnlyQuery( .T. )
oModel:GetModel( "OHFDETAIL" ):SetNoDeleteLine( .T. )
oModel:GetModel( "OHFDETAIL" ):SetNoUpdateLine( .T. )
oModel:GetModel( "OHFDETAIL" ):SetNoInsertLine( .T. )
oModel:GetModel( "OHFDETAIL" ):SetOptional( .T. )

oModel:GetModel( "OHGDETAIL" ):SetUniqueLine( {"OHG_CITEM"} )
oModel:GetModel( "OHGDETAIL" ):SetOptional( .T. )
oModel:GetModel( "OHGDETAIL" ):SetDelAllLine( .T. )

oModel:InstallEvent("JA247Event", /*cOwner*/, oEvent)

oModel:SetActivate( {|oModel| JIniValDes(oModel, "OHG")} ) // Preenche os valores dos campos de total e saldo do desdobramento ao abrir a tela
oModel:SetVldActivate( { |oModel| J247VldACT( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Itens de desdobramento pós pagamento

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil
Local cAddCpo    := "E2_PREFIXO|E2_NUM|E2_PARCELA|E2_TIPO|E2_NATUREZ|E2__DNATUR|E2_VENCTO|E2_VENCREA|E2__CMOEDA|E2__DMOEDA|E2_VALOR|E2__VLRLIQ|E2__TOTDES|E2__SLDDES"
Local aOrdemCpo  := STRTOKARR(cAddCpo, "|")
Local oModel     := FWLoadModel( "JURA247" )
Local oStructSE2 := FWFormStruct( 2, "SE2", {|cCampo| J247SE2Cpo(cCampo,cAddCpo)})
Local oStructOHG := FWFormStruct( 2, "OHG" )
Local oStructOHF := FWFormStruct( 2, "OHF" )
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStructSE2 := J247AddCpV(oStructSE2)
oStructSE2 := J247SE2Ord(oStructSE2, aOrdemCpo)

oStructOHG:RemoveField("OHG_IDDOC")
oStructOHG:RemoveField("OHG_CPART")
oStructOHG:RemoveField("OHG_CPART2")
oStructOHG:RemoveField("OHG_DTINCL")
oStructOHF:RemoveField("OHF_IDDOC")
oStructOHF:RemoveField("OHF_CPART")
oStructOHF:RemoveField("OHF_CPART2")
oStructOHF:RemoveField("OHF_DTINCL")

If (cLojaAuto == "1") // Loja Automática
	oStructOHG:RemoveField("OHG_CLOJA")
	oStructOHF:RemoveField("OHF_CLOJA")
EndIf

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("JURA247_SE2", oStructSE2, "SE2MASTER")
oView:AddGrid("JURA247_OHG" , oStructOHG, "OHGDETAIL")
oView:AddGrid("JURA247_OHF" , oStructOHF, "OHFDETAIL")

oView:SetViewProperty( 'JURA247_OHG', "ENABLEDGRIDDETAIL", { 50 } )

oView:CreateHorizontalBox("FORMFIELD", 30)
oView:SetOwnerView("JURA247_SE2", "FORMFIELD")

oView:CreateHorizontalBox("FORMGRID",  70)

oView:CreateFolder('FOLDER_01',"FORMGRID")

oView:AddSheet( "FOLDER_01", "ABA_OHG", STR0027  ) //"Desdobramentos pós pagamento"
oView:AddSheet( "FOLDER_01", "ABA_OHF", STR0028  ) //"Desdobramentos"

oView:CreateHorizontalBox("FORMFOLDER_OHG",100,,,"FOLDER_01", "ABA_OHG")
oView:CreateHorizontalBox("FORMFOLDER_OHF",100,,,"FOLDER_01", "ABA_OHF")

oView:SetOwnerView("JURA247_OHG", "FORMFOLDER_OHG")
oView:SetOwnerView("JURA247_OHF", "FORMFOLDER_OHF")

oView:SetNoInsertLine( "JURA247_OHF" )
oView:SetNoDeleteLine( "JURA247_OHF" )
oView:SetNoUpdateLine( "JURA247_OHF" )

oView:EnableControlBar( .T. )
oView:AddIncrementField( 'OHGDETAIL', 'OHG_CITEM' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} J247SE2Cpo(cCampo)
Função para selecionar os campos do Model da tabela SE2

@param cCampo campo da estrutura.

@Return .T. para campos que ope

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247SE2Cpo(cCampo,cAddCpo)
Local lRet     := .F.
Local cNomeCpo := AllTrim(cCampo)

If cNomeCpo $ cAddCpo
	lRet := .T.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247AddCpM(oStruct)
Inclui campos no model através da função AddField

@Param oStruct Estrutura a ser adicionadas os campos

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247AddCpM(oStruct)
Local aNat  := TamSx3('ED_DESCRIC')
Local aCMoe := TamSx3('CTO_MOEDA')
Local aDMoe := TamSx3('CTO_SIMB')
Local aVal  := TamSx3('E2_VALOR')

				//Titulo, Descricao, Campo       , Tipo do campo , Tamanho  , Decimal ,  bValid,  bWhen   , Lista , lObrigat,  bInicializador              , é chave, é editável , é virtual
oStruct:AddField(STR0005, STR0006  , 'E2__VLRLIQ', aVal[3]       , aVal[1]  , aVal[2] ,        ,  {||.F.} ,       ,         , {|| J247InitP('E2__VLRLIQ')} ,        ,            , .T.       ) // 'Vlr. Líquido' - 'Valor líquido'
oStruct:AddField(STR0007, STR0008  , 'E2__DNATUR', aNat[3]       , aNat[1]  , aNat[2] ,        ,  {||.F.} ,       ,         , {|| J247InitP('E2__DNATUR')} ,        ,            , .T.       ) // 'Desc. Natureza' - 'Descrição Natureza'
oStruct:AddField(STR0009, STR0009  , 'E2__TOTDES', aVal[3]       , aVal[1]  , aVal[2] ,        ,  {||.T.} ,       ,         , {|| J247InitP('E2__TOTDES')} ,        ,            , .T.       ) // 'Total desdobramento'
oStruct:AddField(STR0010, STR0010  , 'E2__SLDDES', aVal[3]       , aVal[1]  , aVal[2] ,        ,  {||.T.} ,       ,         , {|| J247InitP('E2__SLDDES')} ,        ,            , .T.       ) // 'Saldo desdobramento'
oStruct:AddField(STR0011, STR0012  , 'E2__CMOEDA', aCMoe[3]      , aCMoe[1] , aCMoe[2],        ,  {||.F.} ,       ,         , {|| J247InitP('E2__CMOEDA')} ,        ,            , .T.       ) // 'Cód. Moeda' - 'Código da Moeda'
oStruct:AddField(STR0013, STR0014  , 'E2__DMOEDA', aDMoe[3]      , aDMoe[1] , aDMoe[2],        ,  {||.F.} ,       ,         , {|| J247InitP('E2__DMOEDA')} ,        ,            , .T.       ) // 'Símb. Moeda' - 'Símbolo da Moeda'

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J247AddCpV(oStruct)
Inclui campos no view através da função AddField

@Param oStruct Estrutura a ser adicionadas os campos

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247AddCpV(oStruct)
Local cPict := Alltrim(X3Picture('E2_VALOR'))

				//Campo     , Ordem , Titulo , Descricao , Help , Tipo do campo, Picture, PictVar,   F3,  When, Folder, Group, Lista Combo, Tam Max Combo, Inic. Browse, Virtual
oStruct:AddField('E2__VLRLIQ', 'ZZ' , STR0005, STR0006   , {}   , 'GET'        ,cPict   ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Vlr. Líquido' - 'Valor líquido'
oStruct:AddField('E2__DNATUR', 'ZZ' , STR0007, STR0008   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Desc. Natureza' - 'Descrição Natureza'
oStruct:AddField('E2__TOTDES', 'ZZ' , STR0009, STR0009   , {}   , 'GET'        ,cPict   ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Total desdobramento'
oStruct:AddField('E2__SLDDES', 'ZZ' , STR0010, STR0010   , {}   , 'GET'        ,cPict   ,        ,     ,   .F., '1'   ,      , {}         ,              ,             , .T.    ) // 'Saldo desdobramento'
oStruct:AddField('E2__CMOEDA', 'ZZ' , STR0011, STR0012   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Cód. Moeda' - 'Código da Moeda'
oStruct:AddField('E2__DMOEDA', 'ZZ' , STR0013, STR0014   , {}   , 'GET'        ,'!@'    ,        ,     ,   .T., '1'   ,      , {}         ,              ,             , .T.    ) // 'Símb. Moeda' - 'Símbolo da Moeda'

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J247SE2Ord(oStruct, aOrdemCpo)
Ajusta a ordem dos campos na view da SE2.

@Param oStruct     Estrutura da SE2
@Param aOrdemCpo  Array com os campos ordenados

@Param oStruct Estrutura a ser adicionadas os campos
@Param nTipo   1- para adição no Model; 2 - para adição an View

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247SE2Ord(oStruct, aOrdemCpo)
Local nI := 1

For nI := 1 to Len(aOrdemCpo)

	oStruct:SetProperty(aOrdemCpo[nI], MVC_VIEW_ORDEM, RetAsc(Str(nI),2,.T.) )

Next nI

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J247InitP(cCampo)
Inicializador padrão dos campos virtuais da SE2

@Param J247InitP  Array com os campos ordenados

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247InitP(cCampo)
Local xRet   := Nil

If cCampo == 'E2__DNATUR'
	xRet := POSICIONE("SED", 1, XFILIAL("SED") + SE2->E2_NATUREZ, 'ED_DESCRIC ')

ElseIf cCampo == 'E2__CMOEDA'
	xRet := PADL(SE2->E2_MOEDA, TamSx3('CTO_MOEDA')[1],'0')

ElseIf cCampo == 'E2__DMOEDA'
	xRet := POSICIONE('CTO',1,xFilial('CTO')+ PADL(SE2->E2_MOEDA, TamSx3('CTO_MOEDA')[1],'0'), 'CTO_SIMB')

ElseIf cCampo == 'E2__VLRLIQ'
	xRet := SE2->E2_VALOR - (SE2->E2_IRRF + SE2->E2_ISS + SE2->E2_INSS + SE2->E2_PIS + SE2->E2_COFINS + SE2->E2_CSLL )

ElseIf cCampo == 'E2__TOTDES'
	xRet := 0

ElseIf cCampo == 'E2__SLDDES'
	xRet := 0

EndIf

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA247Event
Classe interna implementando o FWModelEvent, para execução de função
durante o commit.

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA247Event FROM FWModelEvent
	Data aModelDesp //Model para inclusão de Despesa
	Data aModelLanc //Model para inclusão de Lançamento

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
Method New() Class JA247Event
	Self:aModelDesp := {}
	Self:aModelLanc := {}
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Model.

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA247Event
Local lRet       := .T.
Local lOrigJu049 := FwIsInCallStack("J049RepDsb") // Quando a origem da operação for da JURA049(Despesa)
Local aRetTemp   := {} // Recebe retorno da função J247OpDesp
Self:aModelDesp  := {}
Self:aModelLanc  := {}

	lRet := J247VldSld(oModel)

	If lRet .And. !lOrigJu049
		//Gera e valida modelo para INSERT/UPDATE/DELETE da Despesa
		aRetTemp := J247OpDesp(oModel)
		If lRet := aRetTemp[1]
			Self:aModelDesp := aRetTemp[2]
		EndIf

		If lRet .And. OHB->(ColumnPos("OHB_CPAGTO")) > 0 // Proteção
			aRetTemp := J247OpLanc(oModel)
			If lRet := aRetTemp[1]
				Self:aModelLanc := aRetTemp[2]
			EndIf
		EndIf

	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método que é chamado pelo MVC quando ocorrer as ações do commit Após as gravações porém
antes do final da transação

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Method InTTS(oModel, cModelId) Class JA247Event

If !Empty(Self:aModelDesp)
	Processa ( {||J247CMTAux(Self:aModelDesp)}, STR0003, STR0004)// "Gravando." "Atualizando Despesa..."
EndIf

If !Empty(Self:aModelLanc)
	Processa ( {||J247CMTAux(Self:aModelLanc)}, STR0003, STR0030)// "Gravando." "Atualizando Lançamentos..."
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
Method Destroy() Class JA247Event
Self:aModelDesp := Nil
Self:aModelLanc := Nil

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J247OpDesp(oModel, nOperDesp)
Valida e prepara a despesa para inclusão, alteração ou exclusão.

@param oModel    => Modelo ativo
@param nOperDesp => Operacao para a Despesa (1=INSERT;2=UPDATE;3=DELETE)

@Return oModelNVY Retorna o modelo preparado da NVY para

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247OpDesp(oModel)
	Local aModelDesp := {}
	Local oModelSE2  := oModel:GetModel("SE2MASTER")
	Local oModelFK7  := oModel:GetModel("FK7MASTER")
	Local oModelOHG  := oModel:GetModel("OHGDETAIL")
	Local cCobraOld  := ""
	Local lOk        := .T.
	Local nLine      := 1
	Local nQtdOHG    := oModelOHG:GetQTDLine()
	Local nOperDesp  := 0
	Local nUltimoDp  := 0

	For nLine := 1 To nQtdOHG
		nOperDesp := J247AcDesp(oModel, nLine) // Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Despesa

		If nOperDesp != 0 //Não é necessário atualizar despesa.
			If nOperDesp == MODEL_OPERATION_UPDATE
				cCobraOld := JurGetDados('OHG', 1, xFilial("OHG") + oModelOHG:GetValue('OHG_IDDOC') + oModelOHG:GetValue('OHG_CITEM'), 'OHG_COBRA')
			Else
				cCobraOld := ""
			EndIf

			aAdd (aModelDesp, JA049GerDp(nOperDesp,;
								oModelOHG:GetValue("OHG_CDESP"  , nLine),;
								oModelOHG:GetValue("OHG_CCLIEN" , nLine),;
								oModelOHG:GetValue("OHG_CLOJA"  , nLine),;
								oModelOHG:GetValue("OHG_CCASO"  , nLine),;
								oModelOHG:GetValue("OHG_DTDESP" , nLine),;
								oModelOHG:GetValue("OHG_SIGLA"  , nLine),;
								oModelOHG:GetValue("OHG_CTPDSP" , nLine),;
								oModelOHG:GetValue("OHG_QTDDSP" , nLine),;
								oModelOHG:GetValue("OHG_COBRA"  , nLine),;
								oModelOHG:GetValue("OHG_HISTOR" , nLine),;
								oModelSE2:GetValue("E2__CMOEDA"),;
								oModelOHG:GetValue("OHG_VALOR"  , nLine),;
								cCobraOld,;
								,;
								oModelFK7:GetValue("FK7_CHAVE"),;
								,;
								oModelOHG:GetValue("OHG_CITEM"  , nLine)))

			nUltimoDp := Len(aModelDesp)
			If Empty(aModelDesp[nUltimoDp])
				lOk        := .F.
				aModelDesp := {}
				Exit

			ElseIf nOperDesp == MODEL_OPERATION_INSERT
				oModelOHG:GoLine(nLine)
				oModelOHG:SetValue("OHG_CDESP", aModelDesp[nUltimoDp]:GetValue("NVYMASTER","NVY_COD"))

			ElseIf nOperDesp == MODEL_OPERATION_DELETE
				oModelOHG:GoLine(nLine)
				oModelOHG:SetValue("OHG_CDESP", "")

			EndIf
		EndIf
	Next nLine

Return {lOk, aModelDesp}

//-------------------------------------------------------------------
/*/{Protheus.doc} J247AcDesp(oModel)
Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Despesa e retorna qual operação será executada

@param oModel     => Modelo ativo

@Return nOperDesp => A operação que é necessário para atualizar a Despesa vinculada, retorna 0 quando não existe atualização para ser realizada.

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247AcDesp(oModel, nLine)
Local nOperDesp  := 0
Local oModelOHG  := oModel:GetModel("OHGDETAIL")
Local lNatDspNew := JurGetDados('SED', 1, xFilial('SED') + oModelOHG:GetValue("OHG_CNATUR", nLine), 'ED_CCJURI') == "5"
Local cNatOld    := JurGetDados('OHG', 1, xFilial('OHG') + oModelOHG:GetValue("OHG_IDDOC", nLine) + oModelOHG:GetValue("OHG_CITEM", nLine), 'OHG_CNATUR')
Local lNatDspOld := JurGetDados('SED', 1, xFilial('SED') + cNatOld, 'ED_CCJURI') == "5"

	If oModelOHG:IsInserted(nLine)
		Iif(lNatDspNew, nOperDesp := MODEL_OPERATION_INSERT, )

	ElseIf oModelOHG:IsDeleted(nLine)
		If lNatDspNew .And. lNatDspOld
			nOperDesp := MODEL_OPERATION_DELETE
		EndIf

	ElseIf oModelOHG:IsUpdated(nLine)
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
/*/{Protheus.doc} J247CMTAux(aModel)
Efetua o commit nas rotinas auxiliares.

@param aModel  => Array com os Modelos da rotina - Ex: NVY(Despesa)

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247CMTAux(aModel)
Local nQtd  := Len(aModel)
Local nItem := 1
	ProcRegua( nQtd )

	For nItem := 1 To nQtd
		aModel[nItem]:CommitData()
		IncProc()
	Next nItem

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA247WHEN
When dos campos da OHG - desdobramento pós pagamento financeiro

1 - Escritório
2 - Escritório e Centro de Custos
3 - Profissional
4 - Tabela de Rateio
5 - Despesa Cliente
6 - Transitória de Pagamentos

@author bruno.ritter
@since 10/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA247WHEN()
Local lRet     := .T.
Local cCampo   := Alltrim(StrTran(ReadVar(),'M->',''))
Local cModelo  := "OHGDETAIL"
Local cNatur   := "OHG_CNATUR"
Local cEscrit  := "OHG_CESCR"
Local cCusto   := "OHG_CCUSTO"
Local cSigla   := "OHG_SIGLA2"
Local cRateio  := "OHG_CRATEI"
Local cClient  := "OHG_CCLIEN"
Local cLoja    := "OHG_CLOJA"
Local cCaso    := "OHG_CCASO"

	//----------------//
	// Grupo Natureza //
	//----------------//
	If cCampo $ 'OHG_CESCR'
		lRet := JurWhNatCC("1", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	ElseIf cCampo $ 'OHG_CCUSTO'
		lRet := JurWhNatCC("2", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	ElseIf cCampo $ 'OHG_SIGLA2|OHG_CPART2'
		lRet := JurWhNatCC("3", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)

	ElseIf cCampo $ 'OHG_CRATEI'
		lRet := JurWhNatCC("4", cModelo, cNatur , cEscrit, cCusto, cSigla, cRateio)


	//---------------//
	// Grupo Despesa //
	//---------------//
	ElseIf cCampo $ 'OHG_CCLIEN|OHG_CLOJA|OHG_QTDDSP|OHG_COBRA|OHG_DTDESP|OHG_CTPDSP'
		lRet := JurWhNatCC("5", cModelo, cNatur, , , , , cClient, cLoja, cCaso)

	ElseIf cCampo $ 'OHG_CCASO'
		lRet := JurWhNatCC("6", cModelo, cNatur, , , , , cClient, cLoja, cCaso)

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247IniCBD()
Função do gatilho das naturezas para preencher o valor padrão "cobrar despesa?".

@Return cOpcao => Opção do campo cobrar despesa

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247IniCBD()
Local cOpcao := ''
Local cCobra := FwFldGet('OHG_COBRA')

If JurGetDados('SED', 1, xFilial('SED') + FwFldGet('OHG_CNATUR'), 'ED_CCJURI') == '5'
	cOpcao := '1'
EndIf

Return cOpcao

//-------------------------------------------------------------------
/*/{Protheus.doc} J247VldEscr(cEscrit)
Validação do campo de Escritório

@Param cEscrit  Código do escritório

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247VldEscr(cEscrit)
Local lRet   := .T.

lRet := ExistCpo('NS7', cEscrit, 1) .And. JAVLDCAMPO('OHGDETAIL', 'OHG_CESCR' ,'NS7' ,'NS7_ATIVO', '1')

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA247DESC
Retorna a descrição do caso. Chamado pelo inicializador padrão dos campos

@Param  - cCampo    Nome do campo para busca dos dados de Cliente e Loja

@Return - cRet      Descrição/Assunto do Caso

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA247DESC(cCampo)
Local cRet     := ""
Default cCampo := ""

If !Empty(cCampo)
	If cCampo == 'OHG_DCASO'
		cRet := POSICIONE('NVE', 1, xFilial('NVE') + OHG->OHG_CCLIEN + OHG->OHG_CLOJA + OHG->OHG_CCASO, 'NVE_TITULO')
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author bruno.ritter
@since 10/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247ClxCa()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCaso     := ""

cClien := oModel:GetValue("OHGDETAIL", "OHG_CCLIEN")
cLoja  := oModel:GetValue("OHGDETAIL", "OHG_CLOJA")
cCaso  := oModel:GetValue("OHGDETAIL", "OHG_CCASO")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247VldHis(cHist)
Validação do historico padrão

@Param cHist  Código do hitórico padrão

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247VldHis(cHist)
Local lRet   := .T.

lRet := ExistCpo('OHA', cHist, 1) .And. JAVLDCAMPO('OHGDETAIL', 'OHG_CHISTP' ,'OHA' ,'OHA_CTAPAG', '1')

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247PosOHG
Pós validação do grid OHG

Centro de Custo Jurídico (cCCNatur || cCCNatDest)
1 - Escritório
2 - Centro de Custos
3 - Profissional
4 - Tabela de Rateio
5 - Despesa Cliente
6 - Transitória de Pagamentos

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247PosOHG(oModel)
Local lRet       := .T.
	lRet := JurVldNCC(oModel, "OHGDETAIL", "OHG_CNATUR", "OHG_CESCR", "OHG_CCUSTO", "OHG_CPART2", "OHG_SIGLA2", "OHG_CRATEI", "OHG_CCLIEN", "OHG_CLOJA", "OHG_CCASO", "OHG_CTPDSP", "OHG_QTDDSP", "OHG_COBRA ", "OHG_DTDESP", "OHG_CPART ", "OHG_SIGLA ")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247VldSld()
Valida se o valor total dos desdobramentos é maior que o saldo

@Param oModel  Modelo de dados

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247VldSld(oModel)
Local lRet      := .T.
Local oModelSE2 := oModel:GetModel("SE2MASTER")
Local cValor    := ""
Local cFilSE2   := ""
Local cPrefixo  := ""
Local cNum      := ""
Local cParcela  := ""
Local cTipo     := ""
Local cFornece  := ""
Local cLoja     := ""
Local nValorDsd := 0

Local oModelOHG  := oModel:GetModel("OHGDETAIL")
Local nLine      := 1
Local nQtdOHG    := oModelOHG:GetQTDLine()


If oModelSE2:GetValue("E2__SLDDES") < 0
	cFilSE2   := oModelSE2:GetValue("E2_FILIAL")
	cPrefixo  := oModelSE2:GetValue("E2_PREFIXO")
	cNum      := oModelSE2:GetValue("E2_NUM")
	cParcela  := oModelSE2:GetValue("E2_PARCELA")
	cTipo     := oModelSE2:GetValue("E2_TIPO")
	cFornece  := oModelSE2:GetValue("E2_FORNECE")
	cLoja     := oModelSE2:GetValue("E2_LOJA")
	nValorDsd := JValDesPos(cFilSE2, cPrefixo, cNum, cParcela, cTipo, cFornece, cLoja)

	cValor := AllTrim(Transform(nValorDsd, (GetSx3Cache('E2_VALOR', 'X3_PICTURE') ) ) )

	lRet := .F.
	JurMsgErro(STR0017,,I18N(STR0018,{cValor})) // 'O valor total dos desdobramento não pode ser maior do que foi definido na natureza transitória pós pagamento.' - 'O valor máximo para o desdobramento é #1.'

EndIf

//Validacao cliente/loja igual os parametros:MV_JURTS5 e MV_JURTS6 ou MV_JURTS9 e MV_JURTS10
If lRet .And. (oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE)

	For nLine := 1 To nQtdOHG
		If !oModelOHG:IsDeleted(nLine)
			lRet := JurCliLVld(oModel, oModelOHG:GetValue('OHG_CCLIEN', nLine), oModelOHG:GetValue('OHG_CLOJA', nLine))
			If !lRet
	   			Exit
	   		EndIf
		EndIf
	Next nLine	
	
EndIf


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J247VldACT(oModel)
Função de validação da ativação do modelo.

@author bruno.ritter
@since 10/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J247VldACT(oModel)
Local lRet      := .T.
Local nOper     := oModel:GetOperation()
Local nSaldo    := 0
Local cFilSE2   := ""
Local cPrefixo  := ""
Local cNum      := ""
Local cParcela  := ""
Local cTipo     := ""
Local cFornece  := ""
Local cLoja     := ""
Local cChave    := ""
Local cIdDoc    := ""
Local lBxParc   := .F.
Local lDesdPos  := .F.

 	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_DELETE
		If Empty(JURUSUARIO(__CUSERID))
			lRet := .F.
			JurMsgErro(STR0019,,STR0020) //"Não é possível executar alterações, pois o usuário não está vinculado a um participante." "Associe seu usuário a um participante para ter acesso a operação."
		EndIf

		If lRet
			cFilSE2   := SE2->E2_FILIAL
			cPrefixo  := SE2->E2_PREFIXO
			cNum      := SE2->E2_NUM
			cParcela  := SE2->E2_PARCELA
			cTipo     := SE2->E2_TIPO
			cFornece  := SE2->E2_FORNECE
			cLoja     := SE2->E2_LOJA
			nSaldo    := JValDesPos(cFilSE2, cPrefixo, cNum, cParcela, cTipo, cFornece, cLoja)
			If nSaldo <= 0
				lRet := .F.
				JurMsgErro(STR0023,,STR0024) //#"Não existe saldo para ser desdobrado." ##"Verifique o(s) desdobramento(s) lançado(s) no título"
			EndIf
		EndIf

		If lRet
			//Valida se existe baixa.
			cChave := SE2->E2_FILIAL+'|'+SE2->E2_PREFIXO+'|'+SE2->E2_NUM+'|'+SE2->E2_PARCELA+'|'+SE2->E2_TIPO+'|'+SE2->E2_FORNECE+'|'+SE2->E2_LOJA
			cIdDoc := FINGRVFK7("SE2", cChave)
			lBxParc   := SE2->E2_SALDO != SE2->E2_VALOR
			OHG->(DbSetOrder(1)) //OHG_FILIAL + OHG_IDDOC + OHG_CITEM
			lDesdPos  := (OHG->(DbSeek( SE2->E2_FILIAL + cIdDoc)))

			If !lBxParc .And. !lDesdPos
				lRet := .F.
				JurMsgErro(STR0025,,STR0026) //#"Não existe baixa para o título com desdobramento transitório pós pagamento." ##"Realize uma baixa para habilitar o desdobramento pós pagamento"
			EndIf
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J247OpLanc()
Prepara o(s) lançamento(s) para inclusão, alteração ou exclusão.

@param oModel    => Modelo ativo

@Return oModelLanc Retorna o modelo preparado da OHB para commit

@author Jorge Martins
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247OpLanc(oModel)
	Local aModelLanc  := {}
	Local oModelOHG   := oModel:GetModel("OHGDETAIL")
	Local nQtdOHG     := oModelOHG:GetQtdLine()
	Local lRet        := .T.
	Local nLine       := 0
	Local nOperLanc   := 0
	Local nUltimoLanc := 0

	For nLine := 1 To nQtdOHG
		nOperLanc := J247OpcOHB(oModelOHG, nLine) // Operação que deve realizada no lançamento

		If nOperLanc != 0 // Não é necessário atualizar despesa.
		
			aAdd(aModelLanc, J247Lanc(oModel, nOperLanc, nLine) ) // Preenchimento dos campos de lançamentos (OHB)

			nUltimoLanc := Len(aModelLanc)
			If Empty(aModelLanc[nUltimoLanc])
				lRet       := .F.
				aModelLanc := {}
				Exit
			EndIf

		EndIf
	Next nLine

Return {lRet, aModelLanc}

//-------------------------------------------------------------------
/*/{Protheus.doc} J247OpcOHB()
Verifica se é necessário gerar um INSERT/UPDATE/DELETE de Lançamento 
e retorna qual operação será executada

@param oModelOHG     => Modelo ativo
@param nLine         => Linha posicionada

@Return nOpcLanc => A operação que é necessária para atualizar o lançamento vinculado, 
                    retorna 0 quando não existe atualização a ser realizada.

@author Jorge Martins
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247OpcOHB(oModelOHG, nLine)
Local nOpcLanc := 0

	If oModelOHG:IsInserted(nLine) // Foi inserida...
		If !oModelOHG:IsDeleted(nLine) // ... e não foi deletada
			nOpcLanc := MODEL_OPERATION_INSERT
		EndIf
	ElseIf oModelOHG:IsDeleted(nLine)
		nOpcLanc := MODEL_OPERATION_DELETE
	ElseIf oModelOHG:IsUpdated(nLine)
		nOpcLanc := MODEL_OPERATION_UPDATE
	EndIf

Return nOpcLanc

//-------------------------------------------------------------------
/*/{Protheus.doc} J247Lanc()
Valida e prepara o lançamento para inclusão, alteração ou exclusão.

@param oModel    => Modelo ativo
@param nOpc      => Operacao
@param nLine     => Linha posicionada

@Return oModelLanc Retorna o modelo preparado da OHB

@author Jorge Martins
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247Lanc(oModel, nOpc, nLine)
Local aAreaOHB   := OHB->(GetArea())
Local oModelSE2  := oModel:GetModel("SE2MASTER")
Local oModelOHG  := oModel:GetModel("OHGDETAIL")
Local oModelLanc := Nil
Local oModelOHB  := Nil
Local aErro      := {}
Local cNatOri    := "" // Código da natureza cujo C.C. Jurídico é Transitório pós pagamento

Local cChaveSE2  := oModelSE2:GetValue("E2_FILIAL" ) + '|' + ;
                    oModelSE2:GetValue("E2_PREFIXO") + '|' + ;
                    oModelSE2:GetValue("E2_NUM"    ) + '|' + ;
                    oModelSE2:GetValue("E2_PARCELA") + '|' + ;
                    oModelSE2:GetValue("E2_TIPO"   ) + '|' + ;
                    oModelSE2:GetValue("E2_FORNECE") + '|' + ;
                    oModelSE2:GetValue("E2_LOJA"   ) 

    If FindFunction("JurBusNat")
    	cNatOri := JurBusNat("6")
    Else
    	cNatOri := JurNatDesp()
    EndIf

	OHB->(DbSetOrder(1)) // OHB_FILIAL + OHB_CODIGO
	If nOpc == MODEL_OPERATION_INSERT .Or. OHB->(DbSeek(xFilial("OHB") + J247CodOHB(oModelOHG,nLine,cChaveSE2) ))
		oModelLanc := FWLoadModel("JURA241")
		oModelLanc:SetOperation(nOpc)
		oModelLanc:Activate()

		If nOpc != MODEL_OPERATION_DELETE
			oModelOHB := oModelLanc:GetModel("OHBMASTER")

			JurSetVal(oModelOHB, "OHB_NATORI" , cNatOri                                 )
			JurSetVal(oModelOHB, "OHB_NATDES" , oModelOHG:GetValue("OHG_CNATUR", nLine) )
			JurSetVal(oModelOHB, "OHB_CESCRD" , oModelOHG:GetValue("OHG_CESCR" , nLine) )
			JurSetVal(oModelOHB, "OHB_CCUSTD" , oModelOHG:GetValue("OHG_CCUSTO", nLine) )
			JurSetVal(oModelOHB, "OHB_SIGLAD" , oModelOHG:GetValue("OHG_SIGLA2", nLine) )
			JurSetVal(oModelOHB, "OHB_CTRATD" , oModelOHG:GetValue("OHG_CRATEI", nLine) )
			JurSetVal(oModelOHB, "OHB_CCLID"  , oModelOHG:GetValue("OHG_CCLIEN", nLine) )
			JurSetVal(oModelOHB, "OHB_CLOJD"  , oModelOHG:GetValue("OHG_CLOJA" , nLine) )
			JurSetVal(oModelOHB, "OHB_CCASOD" , oModelOHG:GetValue("OHG_CCASO" , nLine) )
			JurSetVal(oModelOHB, "OHB_CTPDPD" , oModelOHG:GetValue("OHG_CTPDSP", nLine) )
			JurSetVal(oModelOHB, "OHB_QTDDSD" , oModelOHG:GetValue("OHG_QTDDSP", nLine) )
			JurSetVal(oModelOHB, "OHB_COBRAD" , oModelOHG:GetValue("OHG_COBRA" , nLine) )
			JurSetVal(oModelOHB, "OHB_DTDESP" , oModelOHG:GetValue("OHG_DTDESP", nLine) )
			JurSetVal(oModelOHB, "OHB_ORIGEM" , "1"                                     )
			JurSetVal(oModelOHB, "OHB_SIGLA"  , oModelOHG:GetValue("OHG_SIGLA" , nLine) )
			JurSetVal(oModelOHB, "OHB_DTLANC" , Date()                                  )
			JurSetVal(oModelOHB, "OHB_CMOELC" , oModelSE2:GetValue("E2__CMOEDA")        )
			JurSetVal(oModelOHB, "OHB_VALOR"  , oModelOHG:GetValue("OHG_VALOR" , nLine) )
			JurSetVal(oModelOHB, "OHB_CHISTP" , oModelOHG:GetValue("OHG_CHISTP", nLine) )
			JurSetVal(oModelOHB, "OHB_HISTOR" , oModelOHG:GetValue("OHG_HISTOR", nLine) )
			JurSetVal(oModelOHB, "OHB_FILORI" , cFilAnt                                 )

			// Dados de vínculo do desdobramento com lançamento
			JurSetVal(oModelOHB, "OHB_ITDPGT" , oModelOHG:GetValue("OHG_CITEM" , nLine) )
			JurSetVal(oModelOHB, "OHB_CPAGTO" , cChaveSE2                               )

		EndIf

		If oModelLanc:HasErrorMessage()
			aErro := oModelLanc:GetErrorMessage()

			JurMsgErro(STR0029,,Alltrim(aErro[7])) // "Erro ao atualizar lançamento: "
			oModelLanc := Nil

		ElseIf !oModelLanc:VldData()
			aErro := oModelLanc:GetErrorMessage()

			JurMsgErro(STR0029,,Alltrim(aErro[7])) // "Erro ao atualizar lançamento: "
			oModelLanc := Nil
		EndIf
	EndIf

RestArea(aAreaOHB)

Return oModelLanc

//-------------------------------------------------------------------
/*/{Protheus.doc} J247CodOHB()
Retorna código do lançamento OHB vinculado ao desdobramento pós 
pagamento indicado

@param oModelOHG   => Modelo da tabela de desdobramento pós pagamento
@param nLine       => Linha posicionada no oModelOHG
@param cChaveSE2   => Chave do contas a pagar do desdobramento

@return cRet       => Código do Lançamento (OHB)

@author Jorge Martins
@since 22/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J247CodOHB(oModelOHG, nLine, cChaveSE2)
Local cRet      := ""
Local aSQL      := {}
Local cOHGItem  := oModelOHG:GetValue("OHG_CITEM", nLine)

cQuery := " SELECT OHB_CODIGO OHBCOD" + CRLF
cQuery += " FROM "+RetSqlName( "OHB" )+" OHB " + CRLF
cQuery +=        " WHERE OHB_FILIAL = '" + xFilial( "OHB" ) + "' " + CRLF
cQuery +=          " AND OHB_CPAGTO = '" + cChaveSE2        + "' " + CRLF
cQuery +=          " AND OHB_ITDPGT = '" + cOHGItem         + "' " + CRLF
cQuery +=          " AND D_E_L_E_T_ = ' ' "

aSQL := JurSQL(cQuery, {"OHBCOD"})

If !Empty(aSQL)
	cRet := aSQL[1][1]
EndIf

aSize(aSQL,0)

Return cRet