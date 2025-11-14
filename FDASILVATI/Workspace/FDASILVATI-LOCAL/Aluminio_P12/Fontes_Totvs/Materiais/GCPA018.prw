#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GCPA017.CH"
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA018
Programa configurador de licitacoes para a versão 11.9

@author Alex Egydio
@since 27/03/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPA018()
Local oBrowse 

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('CO0') 
oBrowse:SetCacheView(.F.)
oBrowse:DisableDetails()
oBrowse:SetDescription(STR0022)//"Regras de Licitações"   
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
			[n,5] Nivel de acesso
			[n,6] Habilita Menu Funcional

@author Alex Egydio
@since 27/03/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0001 ACTION "VIEWDEF.GCPA018"	OPERATION MODEL_OPERATION_VIEW		ACCESS 0 //"Visualizar"	
ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.GCPA018"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0 //"Incluir"		
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GCPA018"	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0 //"Alterar"		
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GCPA018"	OPERATION MODEL_OPERATION_DELETE	ACCESS 3 //"Excluir"
ADD OPTION aRotina TITLE STR0021 ACTION "GCP018CARGA()"		OPERATION MODEL_OPERATION_INSERT	ACCESS 0 //"Carregar regras"	

Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados

@author Alex Egydio
@since 27/03/2013
@version P11.90
/*/
//-------------------------------------------------------------------

Static Function ModelDef()

Local oModel	:= NIL
Local oStruCO0	:= FWFormStruct(1,'CO0')
Local oStruCP5	:= FWFormStruct(1,'CP5')
Local oStruCOZ	:= FWFormStruct(1,'COZ')
Local oStruCOD	:= FWFormStruct(1,'COD')
Local oStruCP0	:= FWFormStruct(1,'CP0')
Local oStruCP1	:= FWFormStruct(1,'CP1')
Local oStruCPK	:= FWFormStruct(1,'CPK')

oModel := MPFormModel():New('GCPA018',/*bPreValid*/,{|oModel| GCPA018Pos(oModel) },/*bCommit*/,/*bCancel*/)

oModel:AddFields( 'CO0MASTER', /*cOwner*/, oStruCO0,/*bPreValid*/,/*bPosValid*/,/*Carga*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona Grids³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddGrid('CP5DETAIL' ,'CO0MASTER', oStruCP5,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('COZDETAIL' ,'CP5DETAIL', oStruCOZ,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CODDETAIL1','CO0MASTER', oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CODDETAIL2','CO0MASTER', oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CODDETAIL3','CO0MASTER', oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:addGrid('CP0DETAIL' ,'CP5DETAIL', oStruCP0,/*bLinePre*/,/*bLinePost*/,/*bPre*/,{|oModel|A018VlMod(oModel)}/*bPost*/,/*Carga*/)
oModel:addGrid('CP1DETAIL' ,'CP0DETAIL', oStruCP1,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CPKDETAIL' ,'CO0MASTER', oStruCPK,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta UniqueLine³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel('CP5DETAIL'	):SetUniqueLine( {"CP5_MODALI"} ) 
oModel:GetModel('COZDETAIL'	):SetUniqueLine( { "COZ_TIPO" } )
oModel:GetModel('CP0DETAIL'	):SetUniqueLine( { "CP0_ETAPA"} )
oModel:GetModel('CP1DETAIL'	):SetUniqueLine( { "CP1_CHECK"} )
oModel:GetModel("CODDETAIL1"):SetUniqueLine( {"COD_MODALI"} )
oModel:GetModel("CODDETAIL2"):SetUniqueLine( {"COD_MODALI"} )
oModel:GetModel("CODDETAIL3"):SetUniqueLine( {"COD_MODALI"} )
oModel:GetModel("CPKDETAIL"):SetUniqueLine( {"CPK_UFCAR"} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta relacao entre os grids³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetRelation( 'CP5DETAIL' , { { 'CP5_FILIAL', 'xFilial( "CP5" )' }, { 'CP5_REGRA', 'CO0_REGRA' } }, CP5->( IndexKey( 1 ) ) )
oModel:SetRelation( 'CODDETAIL1', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )
oModel:SetRelation( 'CODDETAIL2', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )
oModel:SetRelation( 'CODDETAIL3', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )
oModel:SetRelation( 'COZDETAIL' , { { 'COZ_FILIAL', 'FWXFilial("COZ")' }, { 'COZ_REGRA', 'CO0_REGRA' } , { 'COZ_MODALI', 'CP5_MODALI' } }, COZ->(IndexKey(1)) )
oModel:SetRelation( 'CP0DETAIL' , { { 'CP0_FILIAL', 'FWXFilial("CP0")' }, { 'CP0_REGRA', 'CO0_REGRA' } , { 'CP0_MODALI', 'CP5_MODALI' } }, CP0->(IndexKey(2)) )
oModel:SetRelation( 'CP1DETAIL' , { { 'CP1_FILIAL', 'FWXFilial("CP1")' }, { 'CP1_REGRA', 'CO0_REGRA' } , { 'CP1_MODALI', 'CP5_MODALI' }, { 'CP1_ETAPA', 'CP0_ETAPA' } }, CP1->(IndexKey(1)) )
oModel:SetRelation( 'CPKDETAIL' , { { 'CPK_FILIAL', 'xFilial( "CPK" )' }, { 'CPK_REGRA', 'CO0_REGRA' } }, CPK->( IndexKey( 1 ) ) )

oModel:GetModel( 'CODDETAIL3' ):SetOptional( .T. )
oModel:GetModel( 'CP1DETAIL' ):SetOptional( .T. )
oModel:SetPrimaryKey({"CO0_FILIAL","CO0_REGRA"})  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra os dados para Obras, Compras e Alienacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel('CODDETAIL1'):SetLoadFilter({{'COD_ESPECI',"'1'",MVC_LOADFILTER_EQUAL}})
oModel:GetModel('CODDETAIL2'):SetLoadFilter({{'COD_ESPECI',"'2'",MVC_LOADFILTER_EQUAL}})
oModel:GetModel('CODDETAIL3'):SetLoadFilter({{'COD_ESPECI',"'3'",MVC_LOADFILTER_EQUAL}})

//Bloquear Modelos
GCP018BMod(oModel,{'CP5DETAIL','CODDETAIL1','CODDETAIL2','CODDETAIL3','CPKDETAIL'},.T.)

//Bloquear deleção de linhas do modelo 
oModel:GetModel('COZDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('COZDETAIL'):SetNoInsertLine(.T.)

oModel:SetActivate({|oModel| GCPA018TCoz(oModel)})

Return oModel


//-------------------------------------------------------------------
/*{Protheus.doc} GCPA018Pos
Pós-validação do modelo
@author Raphael Augustos
@since 19/09/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Function GCPA018Pos(oModel)
Local lRet 	:= .T.
Local aTemp       := {}
Local nLine		:= 0
Local cTitle      := STR0029 //"Erro no fluxo da modalidade: "
 
Local nX 
Local oGrafo
Local oGridCP0
Local oGridCP5 	:= oModel:GetModel('CP5DETAIL')

If oModel:GetOperation()== MODEL_OPERATION_INSERT .Or. oModel:GetOperation()==MODEL_OPERATION_DELETE
	If oModel:GetValue("CO0MASTER","CO0_REGRA") $ "001|002|003|004|005|006|007|008|009|010|011|012|013|014|015|016|017|018|019|020"	
		lRet := .F.
		Help(' ', 1,'A017RANGE') //As regras de 001 a 020 são reservadas e de uso excluivo da Totvs. Não é permitido incluir ou excluir estas regras. 
	EndIf
EndIf

If lRet
	//-----------------------------------------
	// Valida o fluxo de todas as modalidades
	//-----------------------------------------
	nLine := oGridCP5:Getline()	
	For nX :=  1 To oGridCP5:Length()
		oGridCP5:GoLine(nX)
		oGridCP0 := oModel:GetModel( "CP0DETAIL" )
		aTemp := aClone(oGridCP0:aCols)
		oGrafo   := GCPGrafo():New(aTemp)
		//-------------------------------------------------------------------
		// Válida o fluxo de etapas - CP0 (CP0DETAIL)
		//-------------------------------------------------------------------
		oGrafo:nAtual 		:= GdFieldPos("CP0_ETAPA",oGridCP0:aHeader)	//Coluna das etapas
		oGrafo:nNext 		:= GdFieldPos("CP0_PROXIV",oGridCP0:aHeader)	//Coluna do verdadeiro
		oGrafo:nBack 		:= GdFieldPos("CP0_PROXIF",oGridCP0:aHeader)	//Coluna do falso
		oGrafo:cInicio 	:= "ED"												//Etapa inicial
		oGrafo:cMeio 		:= "PB"												//Etapa do meio
		oGrafo:cFim 	 	:= "FI"												//Etapa Final
		
		//--------------------------------------------------
		// Valida as etapas obrigatórios por modalidade
		//--------------------------------------------------
		Do Case
			Case oGridCP5:GetValue("CP5_MODALI") == "CC"
			 	oGrafo:aCDObrig 	:= {"ED","PB","JP","AD","FI"} 
			Case oGridCP5:GetValue("CP5_MODALI") == "CV"
				oGrafo:aCDObrig 	:= {"ED","PB","JP","AD","FI"}	
			Case oGridCP5:GetValue("CP5_MODALI") == "TP"
				oGrafo:aCDObrig 	:= {"ED","PB","JP","AD","FI"}
			Case oGridCP5:GetValue("CP5_MODALI") == "DL"
				oGrafo:aCDObrig 	:= {"ED","PB","JP","AD","FI"}
			Case oGridCP5:GetValue("CP5_MODALI") == "LL"
				oGrafo:aCDObrig 	:= {"ED","PB","JP","AD","FI"}	
		EndCase
		
		oGrafo:DelLine() // Deleta fisicamente as linhas deletadas  
		oGrafo:GeraGrafo()
		
		If Len(oGrafo:aErro) > 0
			lRet :=  .F.
			//-------------------------------------------------------------------
			// Exibe tela com os erros do fluxo de etapas
			//-------------------------------------------------------------------	
			oGrafo:LogGrafo(oGrafo:aErro ,cTitle + oGridCP5:GetValue("CP5_MODALI"))
			Exit
		EndIf	
	Next nX
	oGridCP5:GoLine(nLine)
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Interface do modelo de dados

@author Alex Egydio
@since 27/03/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oStruCO0	:= FWFormStruct(2,'CO0')
Local oStruCOZ	:= FWFormStruct(2, 'COZ')
Local oStruCP5	:= FWFormStruct(2, 'CP5')
Local oStruCOD	:= FWFormStruct(2,'COD', {|cCampo| !AllTrim(cCampo) $ "COD_ESPECI"} )
Local oStruCP0	:= FWFormStruct(2, 'CP0')
Local oStruCP1	:= FWFormStruct(2, 'CP1')
Local oStruCPK	:= FWFormStruct(2, 'CPK')
Local oModel	:= FWLoadModel("GCPA018")
Local oView 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o modelo da interface do formulário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:= FWFormView():New()
oView:SetModel( oModel )

oView:AddField( 'VIEW_CO0' , oStruCO0,	'CO0MASTER'	)
oView:AddGrid(	'VIEW_CP5' , oStruCP5,	'CP5DETAIL'	)
oView:AddGrid(	'VIEW_COD1', oStruCOD, 'CODDETAIL1' )
oView:AddGrid(	'VIEW_COD2', oStruCOD, 'CODDETAIL2' )
oView:AddGrid(  'VIEW_COD3', oStruCOD, 'CODDETAIL3' )
oView:AddGrid(	'VIEW_COZ' , oStruCOZ,	'COZDETAIL'	)
oView:AddGrid(	'VIEW_CPO' , oStruCP0,	'CP0DETAIL'	)
oView:AddGrid(	'VIEW_CP1' , oStruCP1,	'CP1DETAIL'	) 
oView:AddGrid(	'VIEW_CPK' , oStruCPK,	'CPKDETAIL'	)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria as 3 divisoes da interface³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateHorizontalBox( 'SUPERIOR',25 )
oView:CreateHorizontalBox( 'MEDIO',35    )			
oView:CreateHorizontalBox( 'INFERIOR',40 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a pasta e planilhas do Modelo de Licitacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateFolder( 'FLDMOD', 'MEDIO')
oView:AddSheet('FLDMOD','GRDMOD','Modalidades da Licitação')
oView:CreateHorizontalBox( 'MODAL', 100, /*owner*/, /*lUsePixel*/, 'FLDMOD', 'GRDMOD')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a pasta e planilhas do Sistema de Registro de Preços ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//oView:CreateFolder( 'FLDSRP', 'MEDIO')
oView:AddSheet('FLDMOD','GRDSRP','Sistema de Registro de preços')
oView:CreateHorizontalBox( 'SRP', 100, /*owner*/, /*lUsePixel*/, 'FLDMOD', 'GRDSRP')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Segunda pasta e demais planilhas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateFolder( 'FldGeral', 'INFERIOR')
oView:AddSheet('FldGeral','GRDTPO',STR0015) 	  		// "Tipo"
oView:AddSheet('FldGeral','GRDLMT',STR0018) 			// "Limites"
oView:AddSheet('FldGeral','GRDFLX',STR0019) 			// "Fluxo"

oView:CreateHorizontalBox( 'TIPO', 100, /*owner*/, /*lUsePixel*/, 'FldGeral', 'GRDTPO')
oView:CreateHorizontalBox( 'LIMT', 100, /*owner*/, /*lUsePixel*/, 'FldGeral', 'GRDLMT')
oView:CreateHorizontalBox( 'FLUX', 100, /*owner*/, /*lUsePixel*/, 'FldGeral', 'GRDFLX')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria folder dos Limites ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateFolder('FldLimit','LIMT')
oView:AddSheet('FldLimit' ,"GRDOBS"	,STR0005)				//"Obras e Servicos de Engenharia"
oView:AddSheet('FldLimit' ,"GRDCOM"	,STR0006)				//"Compras e Demais Serviços"
oView:AddSheet('FldLimit' ,"GRDBNS"	,STR0007)				// "Alienação de Bens"

oView:CreateHorizontalBox('OBRAS',100,,,'FldLimit',"GRDOBS")
oView:CreateHorizontalBox('COMPR',100,,,'FldLimit',"GRDCOM")
oView:CreateHorizontalBox('ALIEN',100,,,'FldLimit',"GRDBNS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria folder do Fluxo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateFolder( 'FldFluxo', 'FLUX')
oView:AddSheet('FldFluxo','GRDETP',STR0016)		// "Etapas"
oView:AddSheet('FldFluxo','GRDCHK',STR0017)		// "Check-List"
                   
oView:CreateVerticalBox( 'ETPESQ', 93, /*owner*/, /*lUsePixel*/, 'FldFluxo', 'GRDETP')
oView:CreateVerticalBox( 'ETPDDIR', 07, /*owner*/, /*lUsePixel*/, 'FldFluxo', 'GRDETP')
oView:CreateHorizontalBox( 'CHK' , 100, /*owner*/, /*lUsePixel*/, 'FldFluxo', 'GRDCHK')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relaciona o identificador (ID) da View com o "box" para exibição³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:SetOwnerView( 'VIEW_CO0'	, 'SUPERIOR')
oView:SetOwnerView( 'VIEW_CP5'	, 'MODAL'	)
oView:SetOwnerView( 'VIEW_COD1' , 'OBRAS'	)
oView:SetOwnerView( 'VIEW_COD2' , 'COMPR'	)
oView:SetOwnerView( 'VIEW_COD3' , 'ALIEN'	)
oView:SetOwnerView( 'VIEW_COZ'	, 'TIPO'	)
oView:SetOwnerView( 'VIEW_CPO'	, 'ETPESQ'	)
oView:SetOwnerView( 'VIEW_CP1'	, 'CHK'		)
oView:SetOwnerView( 'VIEW_CPK'	, 'SRP'		) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controles incrementais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddIncrementField("VIEW_CP5","CP5_ITEM")
oView:AddIncrementField("VIEW_COD1","COD_ITEM")
oView:AddIncrementField("VIEW_COD2","COD_ITEM")
oView:AddIncrementField("VIEW_COD3","COD_ITEM")
oView:AddIncrementField('VIEW_CPO' , 'CP0_ORDEM' ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adicona os botoes Acima, Abaixo, Inicio, Fim³
//³Para movimentar a ordem das etapas          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddOtherObject("OTHER_PANEL", {|oPanel| GCPGrdOrd( oPanel, oView, 'CP0DETAIL', 'CP0_ORDEM' )})
oView:SetOwnerView("OTHER_PANEL",'ETPDDIR')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Remove campos de amarracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStruCP5:RemoveField( "CP5_REGRA" )

oStruCOZ:RemoveField("COZ_MODALI")
oStruCOZ:RemoveField("COZ_REGRA")

oStruCOD:RemoveField("COD_REGRA")

oStruCP0:RemoveField("CP0_REGRA")
oStruCP0:RemoveField("CP0_MODALI")
oStruCP0:RemoveField("CP0_TIPO")

oStruCP1:RemoveField("CP1_REGRA")
oStruCP1:RemoveField("CP1_DESREG")
oStruCP1:RemoveField("CP1_DESESP")
oStruCP1:RemoveField("CP1_MODALI")
oStruCP1:RemoveField("CP1_DESMOD")
oStruCP1:RemoveField("CP1_TIPO")
oStruCP1:RemoveField("CP1_DESTIP")
oStruCP1:RemoveField("CP1_ETAPA")
oStruCP1:RemoveField("CP1_DESETA")

oStruCPK:RemoveField("CPK_REGRA")

oStruCP0:SetProperty('CP0_ORDEM', MVC_VIEW_CANCHANGE, .F.)//Bloqueia a edição do campo ORDEM
oStruCPK:SetProperty('CPK_ITEM', MVC_VIEW_CANCHANGE, .F.)//Bloqueia a edição do campo ITEM

oStruCOZ:SetProperty('*', MVC_VIEW_CANCHANGE, .F.)
oStruCOZ:SetProperty('COZ_USADO', MVC_VIEW_CANCHANGE, .T.)

oView:AddUserButton('Carregar etapas', 'CLIPS', {|oView|  GCP018Etap(oModel)})//'Regras da licitação'

Return oView    

//-------------------------------------------------------------------
/*{Protheus.doc} GCPA018Ini
Inicializador padrao executado pelo x3_relacao do campo COD_ESPECI

@author Alex Egydio
@since 27/03/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPA018Ini(oModel,cField,xConteudo)
Local cRet := "0"

If	oModel:GetId()=='CODDETAIL1'
	cRet:="1"
ElseIf oModel:GetId()=='CODDETAIL2'
	cRet:="2"
ElseIf oModel:GetId()=='CODDETAIL3'
	cRet:="3"
EndIf

Return(cRet)
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA018Lim
Valida os limites das modalidades conforme a Lei

@author Alex Egydio
@since 27/03/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPA018Lim(cRegra,cEspeci,cModali,nVlrEdt, lMostraHelp)
Local aAreaAnt 	:= GetArea()
Local aVldMdl   := {}
Local cAliasCOD := ""
Local cMsg    	:= "" 
Local lRet 		:= .T.
Local aRet    	:= {}
Local clei		:= ''
Local nVlrLim	:= 0

Default lMostraHelp := .T.
Default cModali := '' 

//--Valida se a modalidade é leilão e se o valor é maior que R$ 650.000,00
If cModali == "LL"
	DbSelectArea("COD")
	DbSetOrder(1)
	If COD->(dbSeek(xFilial('COD')+cRegra+cEspeci+'0004'))
		nVlrLim := COD->COD_FXINI 
		If nVlrEdt >= nVlrLim	
			MsgInfo(STR0031)//'Para o valor total informado utilize a Modalidade "CC" (Concorrência) com o campo Gera Docs. igual a 2=Venda, conforme Art. 17, § 6º, da Lei nº 8.666/93. '
			lRet := .F.
		EndIf
	EndIf
EndIf	
//--

DbSelectArea("CO0")
DbSetOrder(1)
If CO0->(DbSeek(xFilial("CO0")+cRegra))
	cLei := CO0->CO0_LEI
EndIf

//-- ATENCAO: Apenas as modalidades relacionadas no vetor aVldMdl serao limitadas
//-- 8.666
If    cLei=="1"
       aVldMdl:={"CV","TP","CC"}
//-- Sistema "S"
ElseIf cLei=="2"
       If    cEspeci<>"3"
             aVldMdl:={"CV","CC"}
       Else
             aVldMdl:={"CC","LL"}
       EndIf
EndIf 

If AScan(aVldMdl,cModali)>0 .Or. !lMostraHelp
       
	cAliasCOD := GetNextAlias()

    BeginSQL Alias cAliasCOD
       
    SELECT COD.COD_MODALI FROM %table:COD% COD
            
    	WHERE COD.COD_FILIAL = %xfilial:COD%
             AND COD.COD_REGRA = %exp:cRegra%
             AND COD.COD_ESPECI = %exp:cEspeci%
	         AND ((%exp:nVlrEdt% BETWEEN COD.COD_FXINI AND COD.COD_FXFIM)
	             
	         OR ((%exp:nVlrEdt% > COD.COD_FXINI AND COD.COD_FXFIM = '9999999999999.99'))	    
	         OR  (COD.COD_FXEXC>0 AND COD.COD_FXEXC = %exp:nVlrEdt%))  
             AND COD.%NotDel%
       ORDER BY %Order:COD%
                    
       EndSql


	If (cAliasCOD)->(!EOF()) .And. (cAliasCOD)->COD_MODALI # cModali
    	cMsg := STR0008 +cModali +" - " +AllTrim(Tabela("LF",cModali,.F.)) +STR0009 +CRLF       //"A modalidade "###" não é vãlido para o valor total desse edital."
        cMsg += STR0010 +CRLF //"Utilize uma das seguintes modalidades:"
        cMsg += (cAliasCOD)->COD_MODALI + " - " + AllTrim(Tabela("LF",(cAliasCOD)->COD_MODALI,.F.)) +CRLF
        cMsg += CRLF +STR0011 + Iif(cLei=="1",STR0012,STR0013)  //"Conforme "###"Lei 8.666 Art. 23 inciso I e II."###"Regulamento de Licitações e Contratos Art. 6 inciso I, II e III."
        If lMostraHelp                   
        	Help("",1,STR0014,,cMsg,4,1)//Atenção
            lRet := .F.
		Else
        	aRet := {(cAliasCOD)->COD_MODALI,cMsg}
        EndIf
    ElseIf !lMostraHelp 
    	aRet := {(cAliasCOD)->COD_MODALI,cMsg}
    EndIf
    (cAliasCOD)->(DbCloseArea())
EndIf
RestArea(aAreaAnt)
Return Iif(lMostraHelp,lRet,aRet)

/*{Protheus.doc} GCP018Carga
Efetua carga inicial nas tabelas CO0 e COD

@author Alex Egydio
@since 27/03/2013
@version P11.90
*/
Function GCP018Carga()

If MSGYESNO(STR0024,STR0014)
	Begin Transaction
		CO0->(DbSetOrder(1))
		If	CO0->( ! DbSeek(xFilial("CO0")+"001") )
			//-- Regras para Licitacoes (Header)
			RecLock("CO0",.T.)
			CO0->CO0_FILIAL:=xFilial("CO0")
			CO0->CO0_REGRA:="001"
			CO0->CO0_DSCRGR:='NORMAS GERAIS PARA LICITACOES E CONTRATOS 8.666/93'
			CO0->CO0_LEI:="1"
			MsUnLock()	
		EndIf		
		If	CO0->( ! DbSeek(xFilial("CO0")+"002") )
			//-- Regras para Licitacoes (Header)
			RecLock("CO0",.T.)
			CO0->CO0_FILIAL:=xFilial("CO0")
			CO0->CO0_REGRA:="002"
			CO0->CO0_DSCRGR:='REGULAMENTO DE LICITACOES E CONTRATOS "SISTEMA S"'
			CO0->CO0_LEI:="2"
			MsUnLock()
		EndIf
		If	CO0->( ! DbSeek(xFilial("CO0")+"003") )
			//-- Regras para Licitacoes (Header)
			RecLock("CO0",.T.)
			CO0->CO0_FILIAL:=xFilial("CO0")
			CO0->CO0_REGRA:="003"
			CO0->CO0_DSCRGR:='NORMAS GERAIS PARA PREGÃO 10.520/02'
			CO0->CO0_LEI:="3"
			MsUnLock()
		EndIf
		
		CO0->(DbGoTop())
	End Transaction
EndIf
		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP018Etap(oModel)
Função utlizada para gerar etapas e fluxo padrão

@author guilherme.pimentel
@param oModel Modelo de dados da Rotina 
@return Nil
@since 16/09/2013
@version P11
/*/
//-------------------------------------------------------------------

Function GCP018Etap(oModel)
Local oModali 	:= oModel:GetModel('CP5DETAIL')
Local oTipo 		:= oModel:GetModel('COZDETAIL')
Local oEtapas 	:= oModel:GetModel('CP0DETAIL')
Local oCheckList	:= oModel:GetModel('CP1DETAIL')
Local nX 			:= 1
Local lRet 		:= .T.
Local cAliasCOV 	:= ''
Local nLinha		:= 0	

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	Help(' ', 1,'A017DELETE')
Else	
 
	GCP018BMod(oModel,{'CPKDETAIL'},.F.)

	//-- Durante a carga das etapas o checklist esta sendo gravado no campo CP1_CHECK, portanto eh necessario primeiramente gravar as tabelas de checklist 
	//-- COV e COX chamando a funcao A120Import() 
	COV->(DbSetOrder(1))

	cAliasCOV := GetNextAlias()

	BeginSQL Alias cAliasCOV
       
	SELECT COUNT(COV.COV_CODIGO) CODIGO
             
	FROM %table:COV% COV
             
	WHERE  COV.COV_FILIAL = %xfilial:COV%
		And (COV.COV_CODIGO = 'ELA'
		or COV.COV_CODIGO = 'ANA'
		or COV.COV_CODIGO = 'PUB'
		or COV.COV_CODIGO = 'JUL'
		or COV.COV_CODIGO = 'HOM'
		or COV.COV_CODIGO = 'ADJ'
		or COV.COV_CODIGO = 'DIS')
                    
	EndSql

	If (cAliasCOV)->CODIGO < 7
		A120Import()
	EndIf

	oModali:GoLine(1)
	If !Empty(oModali:GetValue('CP5_MODALI'))
		Aviso(STR0014,STR0025,{"OK"},2)//"Atenção"//"Essa opção só esta disponivel quando a regra está vazia"                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
		lRet := .F.
	EndIf

	If lRet
		// Carregamento do SRP
		GCP018Carona(oModel)
	
		GCP018BMod(oModel,{'CP5DETAIL','CODDETAIL1','CODDETAIL2','CODDETAIL3', 'COZDETAIL'},.F.)
		//CONCORRENCIA, CONVITE E TOMADA DE PRECOS
		If oModel:GetValue('CO0MASTER','CO0_LEI') == '1'
	    	For nX := 1 to 3   
	       	//-- Concorrência para a regra 001
				If nX == 1
		        
					oModali:LoadValue("CP5_ITEM","001")
					oModali:SetValue("CP5_MODALI","CC")
					 
		        	oTipo:LoadValue("COZ_MODALI","CC")
		        	oTipo:LoadValue("COZ_TIPO","MT")
		        	oTipo:LoadValue("COZ_DESCRI","Melhor Técnica")
		        	oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(2)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","TP")
		       		oTipo:LoadValue("COZ_DESCRI","Técnica e Preço")
		       		oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(3)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","VZ")
		       		oTipo:LoadValue("COZ_DESCRI","Vazio")
		       		oTipo:LoadValue("COZ_USADO",.T.)
			    
				ElseIf nX == 2
					oModali:Addline()
					oModali:Goline(2)
					oModali:LoadValue("CP5_ITEM","002")
					oModali:SetValue("CP5_MODALI","CV")
			        
						oTipo:LoadValue("COZ_MODALI","CC")
						oTipo:LoadValue("COZ_TIPO","VZ")
						oTipo:LoadValue("COZ_DESCRI","Vazio")
						oTipo:LoadValue("COZ_USADO",.T.)
				Else
					oModali:Addline()
					oModali:Goline(3)
					oModali:LoadValue("CP5_ITEM","003")
					oModali:SetValue("CP5_MODALI","TP")
			        
			        	oTipo:LoadValue("COZ_MODALI","CC")
			        	oTipo:LoadValue("COZ_TIPO","MT")
			        	oTipo:LoadValue("COZ_DESCRI","Melhor Técnica")
			        	oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(2)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","TP")
		       		oTipo:LoadValue("COZ_DESCRI","Técnica e Preço")
		       		oTipo:LoadValue("COZ_USADO",.T.)
		       		
		       		oTipo:Addline()
		       		oTipo:Goline(3)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","RP")
		       		oTipo:LoadValue("COZ_DESCRI","Registro de Preço")
		       		oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(4)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","VZ")
		       		oTipo:LoadValue("COZ_DESCRI","Vazio")
		       		oTipo:LoadValue("COZ_USADO",.T.)
				EndIf
		       
		         //-- Etapa Análise do Edital
		         oEtapas:SetValue("CP0_ETAPA","ED")
		         //oEtapas:LoadValue("CP0_DESCTP","Elaboração do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","AN")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
				 oCheckList:SetValue("CP1_CHECK","ELA")
		
		         //-- Etapa Análise do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(2)
		         oEtapas:SetValue("CP0_ETAPA","AN")
		         //oEtapas:LoadValue("CP0_DESCTP","Análise do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018ANL()")
		         oEtapas:SetValue("CP0_PROXIV","PB")
		         oEtapas:SetValue("CP0_PROXIF","ED")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","ANA")
		         
		         //-- Etapa Publicação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(3)
		         oEtapas:SetValue("CP0_ETAPA","PB")
		         //oEtapas:LoadValue("CP0_DESCTP","Publicação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","AE")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","PUB")
		       
		         //-- Etapa de Abertura de Envelopes
		         oEtapas:Addline()
		         oEtapas:Goline(4)
		         oEtapas:SetValue("CP0_ETAPA","AE")
		         //oEtapas:LoadValue("CP0_DESCTP","Abertura dos Envelopes")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","HA")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:SetValue("CP0_ETPANT","PB")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
		         oEtapas:LoadValue("CP0_MODALI","CC")
		
		         //-- Etapa de Habilitacao
		         oEtapas:Addline()
		         oEtapas:Goline(5)
		         oEtapas:SetValue("CP0_ETAPA","HA")
		         //oEtapas:LoadValue("CP0_DESCTP","Habilitacao")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
		         oEtapas:SetValue("CP0_PROXIV","JP")
		         oEtapas:SetValue("CP0_PROXIF","RC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
		         oEtapas:LoadValue("CP0_MODALI","CC")
	
		         //-- Etapa de Julgamento das Propostas
		         oEtapas:Addline()
		         oEtapas:Goline(6)
		         oEtapas:SetValue("CP0_ETAPA","JP")
		         //oEtapas:LoadValue("CP0_DESCTP","Julgamento das Propostas")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
		         oEtapas:SetValue("CP0_PROXIV","HO")
		         oEtapas:SetValue("CP0_PROXIF","RC")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
				 oCheckList:SetValue("CP1_CHECK","JUL")
				//-- Necessario verificar o nx==1, pois somente para concorrencia o fluxo terá dois caminhos. 
				If	nX == 1
			         //-- Etapa de Homologação
			         oEtapas:Addline()
			         oEtapas:Goline(7)
			         oEtapas:SetValue("CP0_ETAPA","HO")
			         //oEtapas:LoadValue("CP0_DESCTP","Homologação")
			         oEtapas:LoadValue("CP0_CONDIC","GCP018Homl()")
			         oEtapas:SetValue("CP0_PROXIV","AD")
			         oEtapas:SetValue("CP0_PROXIF","AT")
			         oEtapas:LoadValue("CP0_MODALI","CC")
			         oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
			         oCheckList:SetValue("CP1_CHECK","HOM")
				Else
			         //-- Etapa de Homologação
			         oEtapas:Addline()
			         oEtapas:Goline(7)
			         oEtapas:SetValue("CP0_ETAPA","HO")
			         //oEtapas:LoadValue("CP0_DESCTP","Homologação")
			         oEtapas:LoadValue("CP0_CONDIC","")
			         oEtapas:SetValue("CP0_PROXIV","AD")
			         oEtapas:SetValue("CP0_PROXIF","")
			         oEtapas:LoadValue("CP0_MODALI","CC")
			         oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
			         oCheckList:SetValue("CP1_CHECK","HOM")
				EndIf
		
		         //-- Etapa de Adjudicação
		         oEtapas:Addline()
		         oEtapas:Goline(8)
		         oEtapas:SetValue("CP0_ETAPA","AD")
		         //oEtapas:LoadValue("CP0_DESCTP","Adjudicação")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
				 oCheckList:SetValue("CP1_CHECK","ADJ")
	
		         //-- Etapa Impugnação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(9)
		         oEtapas:SetValue("CP0_ETAPA","IM")
		         //oEtapas:LoadValue("CP0_DESCTP","Impugnação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Impu()")
		         oEtapas:SetValue("CP0_PROXIV","ED")
		         oEtapas:SetValue("CP0_PROXIF","HA")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
		         oEtapas:LoadValue("CP0_MODALI","CC")
		
		         //-- Etapa de Recurso do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(10)
		         oEtapas:SetValue("CP0_ETAPA","RC")
		         //oEtapas:LoadValue("CP0_DESCTP","Recursos do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Rec()")
		         oEtapas:SetValue("CP0_PROXIV","ED")
		         oEtapas:SetValue("CP0_PROXIF","FI")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(10, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Revogação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(11)
		         oEtapas:SetValue("CP0_ETAPA","RV")
		         //oEtapas:LoadValue("CP0_DESCTP","Revogação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Revog()")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","PB")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(11, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Anulação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(12)
		         oEtapas:SetValue("CP0_ETAPA","AL")
		         //oEtapas:LoadValue("CP0_DESCTP","Anulação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Anul()")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","PB")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(12, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Remanescente do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(13)
		         oEtapas:SetValue("CP0_ETAPA","RM")
		         //oEtapas:LoadValue("CP0_DESCTP","Remanescente do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Reman()")
		         oEtapas:SetValue("CP0_PROXIV","AD")
		         oEtapas:SetValue("CP0_PROXIF","FI")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(13, TamSx3("CP0_ORDEM")[1]))
	
				nLinha := 13
				If	nX == 1
			         //-- Etapa Ata de Registro de Preco
			         oEtapas:Addline()
			         oEtapas:Goline(++nLinha)
			         oEtapas:SetValue("CP0_ETAPA","AT")
			         //oEtapas:LoadValue("CP0_DESCTP","Ata de Registro de Preco")
			         oEtapas:LoadValue("CP0_CONDIC","")
			         oEtapas:SetValue("CP0_PROXIV","AA")
			         oEtapas:SetValue("CP0_PROXIF","")
			         oEtapas:LoadValue("CP0_MODALI","CC")
			         oEtapas:LoadValue("CP0_ORDEM",StrZero(nLinha, TamSx3("CP0_ORDEM")[1]))
		
			         //-- Etapa Assinatura da Ata de Registro de Preco
			         oEtapas:Addline()
			         oEtapas:Goline(++nLinha)
			         oEtapas:SetValue("CP0_ETAPA","AA")
			         //oEtapas:LoadValue("CP0_DESCTP","Assinatura da Ata")
			         oEtapas:LoadValue("CP0_CONDIC","")
			         oEtapas:SetValue("CP0_PROXIV","FI")
			         oEtapas:SetValue("CP0_PROXIF","")
			         oEtapas:LoadValue("CP0_MODALI","CC")
			         oEtapas:LoadValue("CP0_ORDEM",StrZero(nLinha, TamSx3("CP0_ORDEM")[1]))
			         oCheckList:SetValue("CP1_CHECK","ASA")
			         
				EndIf
		         //-- Etapa Final
		         oEtapas:Addline()
		         oEtapas:Goline(++nLinha)
		         oEtapas:SetValue("CP0_ETAPA","FI")
		         //oEtapas:LoadValue("CP0_DESCTP","Fim do Processo")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(nLinha, TamSx3("CP0_ORDEM")[1]))	    
		    Next nX
		    
		    oModali:Addline()
		    oModali:Goline(4)
		    oModali:LoadValue("CP5_ITEM","004")
		    oModali:SetValue("CP5_MODALI","DL")
		        
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","AA")
		    oTipo:LoadValue("COZ_DESCRI","Adesão a ata")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
		    oTipo:Addline()
		    oTipo:Goline(2)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DE")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa Emergencial")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
		    oTipo:Addline()
		    oTipo:Goline(3)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DR")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa Remanescente")
		    oTipo:LoadValue("COZ_USADO",.T.)
		    
		    oTipo:Addline()
		    oTipo:Goline(4)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DV")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa por Valor")
		    oTipo:LoadValue("COZ_USADO",.T.)
		    
		    //-- Etapa Inicial
		    oEtapas:SetValue("CP0_ETAPA","ED")
		    //oEtapas:LoadValue("CP0_DESCTP","Elaboração do Edital")
		    oEtapas:LoadValue("CP0_CONDIC","")
		    oEtapas:SetValue("CP0_PROXIV","AN")
		    oEtapas:SetValue("CP0_PROXIF","")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
			oCheckList:SetValue("CP1_CHECK","ELA")
		
		    //-- Etapa Análise do Edital
		    oEtapas:Addline()
		    oEtapas:Goline(2)
		    oEtapas:SetValue("CP0_ETAPA","AN")
		    //oEtapas:LoadValue("CP0_DESCTP","Análise do Edital")
		    oEtapas:LoadValue("CP0_CONDIC","GCP018ANL()")
		    oEtapas:SetValue("CP0_PROXIV","PB")
		    oEtapas:SetValue("CP0_PROXIF","ED")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
		    oCheckList:SetValue("CP1_CHECK","ANA")
	
			//-- Etapa Publicação do Edital
			oEtapas:Addline()
			oEtapas:Goline(3)
			oEtapas:SetValue("CP0_ETAPA","PB")
			//oEtapas:LoadValue("CP0_DESCTP","Publicação do Edital")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","AE")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
			//Adicionar Check-list Obrigatorios.
			oCheckList:SetValue("CP1_CHECK","PUB")
			// Check lists para os caso exclusivo de dispensa.
		    oCheckList:Addline()
		    oCheckList:GoLine(2)
		    oCheckList:SetValue("CP1_CHECK","DIS")
	
			//-- Etapa de Abertura de Envelopes
			oEtapas:Addline()
			oEtapas:Goline(4)
			oEtapas:SetValue("CP0_ETAPA","AE")
			//oEtapas:LoadValue("CP0_DESCTP","Abertura dos Envelopes")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","HA")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:SetValue("CP0_ETPANT","PB")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
			
			//-- Etapa de Habilitacao
			oEtapas:Addline()
			oEtapas:Goline(5)
			oEtapas:SetValue("CP0_ETAPA","HA")
			//oEtapas:LoadValue("CP0_DESCTP","Habilitacao")
			oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
			oEtapas:SetValue("CP0_PROXIV","JP")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
			
			//-- Etapa de Julgamento das Propostas
			oEtapas:Addline()
			oEtapas:Goline(6)
			oEtapas:SetValue("CP0_ETAPA","JP")
			oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
			oEtapas:SetValue("CP0_PROXIV","HO")
			oEtapas:SetValue("CP0_PROXIF","")
			oCheckList:SetValue("CP1_CHECK","JUL")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
				
	        //-- Etapa de Homologação
	        oEtapas:Addline()
	        oEtapas:Goline(7)
	        oEtapas:SetValue("CP0_ETAPA","HO")
	        //oEtapas:LoadValue("CP0_DESCTP","Homologação")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","AD")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oCheckList:SetValue("CP1_CHECK","HOM")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
		
	        //-- Etapa de Adjudicação
	        oEtapas:Addline()
	        oEtapas:Goline(8)
	        oEtapas:SetValue("CP0_ETAPA","AD")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","FI")
	        oEtapas:SetValue("CP0_PROXIF","")
			oCheckList:SetValue("CP1_CHECK","ADJ")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
	
		    //-- Etapa Final
		    oEtapas:Addline()
		    oEtapas:Goline(9)
		    oEtapas:SetValue("CP0_ETAPA","FI")
		    oEtapas:LoadValue("CP0_CONDIC","")
		    oEtapas:SetValue("CP0_PROXIV","")
		    oEtapas:SetValue("CP0_PROXIF","")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
			
			//Leilão
			oModali:Addline()
			oModali:Goline(5)
			oModali:LoadValue("CP5_ITEM","005")
			oModali:SetValue("CP5_MODALI","LL")
		        
			oTipo:LoadValue("COZ_MODALI","LL")	
			oTipo:LoadValue("COZ_TIPO","VZ")
			oTipo:LoadValue("COZ_DESCRI","Vazio")
			oTipo:LoadValue("COZ_USADO",.T.)
			
	 		//-- Etapa Análise do Edital
	       oEtapas:SetValue("CP0_ETAPA","ED")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","AN")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
	       oCheckList:SetValue("CP1_CHECK","ELA")
	
	       //-- Etapa Análise do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(2)
	       oEtapas:SetValue("CP0_ETAPA","AN")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","PB")
	       oEtapas:SetValue("CP0_PROXIF","ED")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
	       oCheckList:SetValue("CP1_CHECK","ANA")
	       
	       //-- Etapa Publicação do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(3)
	       oEtapas:SetValue("CP0_ETAPA","PB")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","AE")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:SetValue("CP0_ETPANT","AN")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
	       //Adicionar Check-list Obrigatorios.
	       oCheckList:SetValue("CP1_CHECK","PUB")
	
	       oEtapas:Addline()
	       oEtapas:Goline(4)
	       oEtapas:SetValue("CP0_ETAPA","AE")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","JP")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:SetValue("CP0_ETPANT","PB")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa de Julgamento das Propostas
	       oEtapas:Addline()
			oEtapas:Goline(5)
	       oEtapas:SetValue("CP0_ETAPA","JP")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
	       oEtapas:SetValue("CP0_PROXIV","HA")
	       oEtapas:SetValue("CP0_PROXIF","RC")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa de Habilitacao
	       oEtapas:Addline()
	       oEtapas:Goline(6)
	       oEtapas:SetValue("CP0_ETAPA","HA")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
	       oEtapas:SetValue("CP0_PROXIV","HO")
	       oEtapas:SetValue("CP0_PROXIF","RC")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa de Homologação
	       oEtapas:Addline()
	       oEtapas:Goline(7)
	       oEtapas:SetValue("CP0_ETAPA","HO")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","AD")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
	       oCheckList:SetValue("CP1_CHECK","HOM")
	
	       //-- Etapa de Adjudicação
	       oEtapas:Addline()
	       oEtapas:Goline(8)
	       oEtapas:SetValue("CP0_ETAPA","AD")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","FI")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
	       oCheckList:SetValue("CP1_CHECK","ADJ")
	
	       //-- Etapa Impugnação do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(9)
	       oEtapas:SetValue("CP0_ETAPA","IM")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Impu()")
	       oEtapas:SetValue("CP0_PROXIV","ED")
	       oEtapas:SetValue("CP0_PROXIF","HA")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa de Recurso do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(10)
	       oEtapas:SetValue("CP0_ETAPA","RC")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Rec()")
	       oEtapas:SetValue("CP0_PROXIV","ED")
	       oEtapas:SetValue("CP0_PROXIF","FI")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(10, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa Revogação do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(11)
	       oEtapas:SetValue("CP0_ETAPA","RV")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Revog()")
	       oEtapas:SetValue("CP0_PROXIV","FI")
	       oEtapas:SetValue("CP0_PROXIF","PB")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(11, TamSx3("CP0_ORDEM")[1]))
	
	       //-- Etapa Anulação do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(12)
	       oEtapas:SetValue("CP0_ETAPA","AL")
			oEtapas:LoadValue("CP0_CONDIC","GCP018Anul()")
	       oEtapas:SetValue("CP0_PROXIV","FI")
	       oEtapas:SetValue("CP0_PROXIF","PB")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(12, TamSx3("CP0_ORDEM")[1]))
	
		    //-- Etapa Remanescente do Edital
	       oEtapas:Addline()
	       oEtapas:Goline(13)
	       oEtapas:SetValue("CP0_ETAPA","RM")
	       oEtapas:LoadValue("CP0_CONDIC","GCP018Reman()")
	       oEtapas:SetValue("CP0_PROXIV","AD")
	       oEtapas:SetValue("CP0_PROXIF","FI")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(13, TamSx3("CP0_ORDEM")[1]))
		
		    //-- Etapa Final
	       oEtapas:Addline()
	       oEtapas:Goline(14)
	       oEtapas:SetValue("CP0_ETAPA","FI")
	       oEtapas:LoadValue("CP0_CONDIC","")
	       oEtapas:SetValue("CP0_PROXIV","")
	       oEtapas:SetValue("CP0_PROXIF","")
	       oEtapas:LoadValue("CP0_ORDEM",StrZero(14, TamSx3("CP0_ORDEM")[1]))
	
			oModali:Goline(1)
			A018Climit(oModel,'1')
			
		ElseIf oModel:GetValue('CO0MASTER','CO0_LEI') == '2'   
		    For nX := 1 to 2   
		        If nX == 1
			        oModali:LoadValue("CP5_ITEM","001")
			        oModali:SetValue("CP5_MODALI","CC")
			        
		        	oTipo:LoadValue("COZ_MODALI","CC")
		        	oTipo:LoadValue("COZ_TIPO","MT")
		        	oTipo:LoadValue("COZ_DESCRI","Melhor Técnica")
		        	oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(2)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","TP")
		       		oTipo:LoadValue("COZ_DESCRI","Técnica e Preço")
		       		oTipo:LoadValue("COZ_USADO",.T.)
		       
		       		oTipo:Addline()
		       		oTipo:Goline(3)
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","VZ")
		       		oTipo:LoadValue("COZ_DESCRI","Vazio")
		       		oTipo:LoadValue("COZ_USADO",.T.)
			    Else
			        oModali:Addline()
		       		oModali:Goline(2)
			        oModali:LoadValue("CP5_ITEM","002")
			        oModali:SetValue("CP5_MODALI","CV")
			        
		       		oTipo:LoadValue("COZ_MODALI","CC")
		       		oTipo:LoadValue("COZ_TIPO","VZ")
		       		oTipo:LoadValue("COZ_DESCRI","Vazio")
		       		oTipo:LoadValue("COZ_USADO",.T.)
			    EndIf
		       
		         //-- Etapa Análise do Edital
		         oEtapas:SetValue("CP0_ETAPA","ED")
		         //oEtapas:LoadValue("CP0_DESCTP","Elaboração do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","AN")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oCheckList:SetValue("CP1_CHECK","ELA")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Análise do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(2)
		         oEtapas:SetValue("CP0_ETAPA","AN")
		         //oEtapas:LoadValue("CP0_DESCTP","Análise do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018ANL()")
		         oEtapas:SetValue("CP0_PROXIV","PB")
		         oEtapas:SetValue("CP0_PROXIF","ED")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","ANA")	   
		       
		         //-- Etapa Publicação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(3)
		         oEtapas:SetValue("CP0_ETAPA","PB")
		         //oEtapas:LoadValue("CP0_DESCTP","Publicação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","AE")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
		         //Adicionar Check-list Obrigatorios.
		         oCheckList:SetValue("CP1_CHECK","PUB")	         
		       
		         //-- Etapa de Abertura de Envelopes
		         oEtapas:Addline()
		         oEtapas:Goline(4)
		         oEtapas:SetValue("CP0_ETAPA","AE")
		         //oEtapas:LoadValue("CP0_DESCTP","Abertura dos Envelopes")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","HA")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:SetValue("CP0_ETPANT","PB")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa de Habilitacao
		         oEtapas:Addline()
		         oEtapas:Goline(5)
		         oEtapas:SetValue("CP0_ETAPA","HA")
		         //oEtapas:LoadValue("CP0_DESCTP","Habilitacao")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
		         oEtapas:SetValue("CP0_PROXIV","JP")
		         oEtapas:SetValue("CP0_PROXIF","RC")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
	
		         //-- Etapa de Julgamento das Propostas
		         oEtapas:Addline()
		         oEtapas:Goline(6)
		         oEtapas:SetValue("CP0_ETAPA","JP")
		         //oEtapas:LoadValue("CP0_DESCTP","Julgamento das Propostas")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
		         oEtapas:SetValue("CP0_PROXIV","HO")
		         oEtapas:SetValue("CP0_PROXIF","RC")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","JUL")
		
		         //-- Etapa de Homologação
		         oEtapas:Addline()
		         oEtapas:Goline(7)
		         oEtapas:SetValue("CP0_ETAPA","HO")
		         //oEtapas:LoadValue("CP0_DESCTP","Homologação")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","AD")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","HOM")
		
		         //-- Etapa de Adjudicação
		         oEtapas:Addline()
		         oEtapas:Goline(8)
		         oEtapas:SetValue("CP0_ETAPA","AD")
		         //oEtapas:LoadValue("CP0_DESCTP","Adjudicação")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
		         oCheckList:SetValue("CP1_CHECK","ADJ")
			
		         //-- Etapa Impugnação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(9)
		         oEtapas:SetValue("CP0_ETAPA","IM")
		         //oEtapas:LoadValue("CP0_DESCTP","Impugnação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Impu()")
		         oEtapas:SetValue("CP0_PROXIV","ED")
		         oEtapas:SetValue("CP0_PROXIF","JP")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa de Recurso do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(10)
		         oEtapas:SetValue("CP0_ETAPA","RC")
		         //oEtapas:LoadValue("CP0_DESCTP","Recursos do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Rec()")
		         oEtapas:SetValue("CP0_PROXIV","ED")
		         oEtapas:SetValue("CP0_PROXIF","FI")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(10, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Revogação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(11)
		         oEtapas:SetValue("CP0_ETAPA","RV")
		         //oEtapas:LoadValue("CP0_DESCTP","Revogação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Revog()")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","PB")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(11, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Anulação do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(12)
		         oEtapas:SetValue("CP0_ETAPA","AL")
		         //oEtapas:LoadValue("CP0_DESCTP","Anulação do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Anul()")
		         oEtapas:SetValue("CP0_PROXIV","FI")
		         oEtapas:SetValue("CP0_PROXIF","PB")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(12, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Remanescente do Edital
		         oEtapas:Addline()
		         oEtapas:Goline(13)
		         oEtapas:SetValue("CP0_ETAPA","RM")
		         //oEtapas:LoadValue("CP0_DESCTP","Remanescente do Edital")
		         oEtapas:LoadValue("CP0_CONDIC","GCP018Reman()")
		         oEtapas:SetValue("CP0_PROXIV","AD")
		         oEtapas:SetValue("CP0_PROXIF","FI")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(13, TamSx3("CP0_ORDEM")[1]))
		
		         //-- Etapa Final
		         oEtapas:Addline()
		         oEtapas:Goline(14)
		         oEtapas:SetValue("CP0_ETAPA","FI")
		         //oEtapas:LoadValue("CP0_DESCTP","Fim do Processo")
		         oEtapas:LoadValue("CP0_CONDIC","")
		         oEtapas:SetValue("CP0_PROXIV","")
		         oEtapas:SetValue("CP0_PROXIF","")
		         oEtapas:LoadValue("CP0_MODALI","CC")
		         oEtapas:LoadValue("CP0_ORDEM",StrZero(14, TamSx3("CP0_ORDEM")[1]))	    
	
		    Next nX
		    
		    oModali:Addline()
		    oModali:Goline(4)
		    oModali:LoadValue("CP5_ITEM","003")
		    oModali:SetValue("CP5_MODALI","DL")
		        
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","AA")
		    oTipo:LoadValue("COZ_DESCRI","Adesão a ata")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
		    oTipo:Addline()
		    oTipo:Goline(2)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DE")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa Emergencial")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
		    oTipo:Addline()
		    oTipo:Goline(3)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DR")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa Remanescente")
		    oTipo:LoadValue("COZ_USADO",.T.)
		    
		    oTipo:Addline()
		    oTipo:Goline(4)
		    oTipo:LoadValue("COZ_MODALI","DL")
		    oTipo:LoadValue("COZ_TIPO","DV")
		    oTipo:LoadValue("COZ_DESCRI","Dispensa por Valor")
		    oTipo:LoadValue("COZ_USADO",.T.)
		    
		    //-- Etapa Inicial
		    oEtapas:SetValue("CP0_ETAPA","ED")
		    //oEtapas:LoadValue("CP0_DESCTP","Elaboração do Edital")
		    oEtapas:LoadValue("CP0_CONDIC","")
		    oEtapas:SetValue("CP0_PROXIV","AN")
		    oEtapas:SetValue("CP0_PROXIF","")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
		    oCheckList:SetValue("CP1_CHECK","ELA")
		
		    //-- Etapa Análise do Edital
		    oEtapas:Addline()
		    oEtapas:Goline(2)
		    oEtapas:SetValue("CP0_ETAPA","AN")
		    //oEtapas:LoadValue("CP0_DESCTP","Análise do Edital")
		    oEtapas:LoadValue("CP0_CONDIC","GCP018ANL()")
		    oEtapas:SetValue("CP0_PROXIV","PB")
		    oEtapas:SetValue("CP0_PROXIF","ED")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
		    oCheckList:SetValue("CP1_CHECK","ANA")
	
			//-- Etapa Publicação do Edital
			oEtapas:Addline()
			oEtapas:Goline(3)
			oEtapas:SetValue("CP0_ETAPA","PB")
			//oEtapas:LoadValue("CP0_DESCTP","Publicação do Edital")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","AE")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
			//Adicionar Check-list Obrigatorios.
			oCheckList:SetValue("CP1_CHECK","PUB")
	
			//-- Etapa de Abertura de Envelopes
			oEtapas:Addline()
			oEtapas:Goline(4)
			oEtapas:SetValue("CP0_ETAPA","AE")
			//oEtapas:LoadValue("CP0_DESCTP","Abertura dos Envelopes")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","HA")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:SetValue("CP0_ETPANT","PB")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
			
			//-- Etapa de Habilitacao
			oEtapas:Addline()
			oEtapas:Goline(5)
			oEtapas:SetValue("CP0_ETAPA","HA")
			//oEtapas:LoadValue("CP0_DESCTP","Habilitacao")
			oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
			oEtapas:SetValue("CP0_PROXIV","JP")
			oEtapas:SetValue("CP0_PROXIF","RC")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
			
			//-- Etapa de Julgamento das Propostas
			oEtapas:Addline()
			oEtapas:Goline(6)
			oEtapas:SetValue("CP0_ETAPA","JP")
			//oEtapas:LoadValue("CP0_DESCTP","Julgamento das Propostas")
			oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
			oEtapas:SetValue("CP0_PROXIV","HO")
			oEtapas:SetValue("CP0_PROXIF","RC")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
			oCheckList:SetValue("CP1_CHECK","JUL")
				
	        //-- Etapa de Homologação
	        oEtapas:Addline()
	        oEtapas:Goline(7)
	        oEtapas:SetValue("CP0_ETAPA","HO")
	        //oEtapas:LoadValue("CP0_DESCTP","Homologação")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","AD")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
	        oCheckList:SetValue("CP1_CHECK","HOM")
		
	        //-- Etapa de Adjudicação
	        oEtapas:Addline()
	        oEtapas:Goline(8)
	        oEtapas:SetValue("CP0_ETAPA","AD")
	        //oEtapas:LoadValue("CP0_DESCTP","Adjudicação")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","FI")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
	        oCheckList:SetValue("CP1_CHECK","ADJ")
	
	         //-- Etapa de Recurso do Edital
	         oEtapas:Addline()
	         oEtapas:Goline(9)
	         oEtapas:SetValue("CP0_ETAPA","RC")
	         //oEtapas:LoadValue("CP0_DESCTP","Recursos do Edital")
	         oEtapas:LoadValue("CP0_CONDIC","GCP018Rec()")
	         oEtapas:SetValue("CP0_PROXIV","ED")
	         oEtapas:SetValue("CP0_PROXIF","FI")
	         oEtapas:LoadValue("CP0_MODALI","CC")
	         oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
	
		    //-- Etapa Final
		    oEtapas:Addline()
		    oEtapas:Goline(10)
		    oEtapas:SetValue("CP0_ETAPA","FI")
		    //oEtapas:LoadValue("CP0_DESCTP","Fim do Processo")
		    oEtapas:LoadValue("CP0_CONDIC","")
		    oEtapas:SetValue("CP0_PROXIV","")
		    oEtapas:SetValue("CP0_PROXIF","")
		    oEtapas:LoadValue("CP0_ORDEM",StrZero(10, TamSx3("CP0_ORDEM")[1]))
	
			oModali:Goline(1)
			A018Climit(oModel,'2')
			
		ElseIf oModel:GetValue('CO0MASTER','CO0_LEI') == '3'
			//PREGAO
			
	 		oModali:LoadValue("CP5_ITEM","001")
			oModali:SetValue("CP5_MODALI","PG")
			        
		    oTipo:LoadValue("COZ_MODALI","PG")
		    oTipo:LoadValue("COZ_TIPO","PE")
		    oTipo:LoadValue("COZ_DESCRI","Pregão Eletrônico")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
	        oTipo:Addline()
		    oTipo:Goline(2)
		    oTipo:LoadValue("COZ_MODALI","PG")
		    oTipo:LoadValue("COZ_TIPO","PP")
		    oTipo:LoadValue("COZ_DESCRI","Pregão Presencial")
		    oTipo:LoadValue("COZ_USADO",.T.)
		       
	        //-- Etapa Análise do Edital
	        oEtapas:SetValue("CP0_ETAPA","ED")
	        //oEtapas:LoadValue("CP0_DESCTP","Elaboração do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","AN")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oCheckList:SetValue("CP1_CHECK","ELA")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(1, TamSx3("CP0_ORDEM")[1]))
	
	        //-- Etapa Análise do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(2)
	        oEtapas:SetValue("CP0_ETAPA","AN")
	        //oEtapas:LoadValue("CP0_DESCTP","Análise do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018ANL()")
	        oEtapas:SetValue("CP0_PROXIV","PB")
	        oEtapas:SetValue("CP0_PROXIF","ED")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(2, TamSx3("CP0_ORDEM")[1]))
	        oCheckList:SetValue("CP1_CHECK","ANA")
	       
	        //-- Etapa Publicação do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(3)
	        oEtapas:SetValue("CP0_ETAPA","PB")
	        //oEtapas:LoadValue("CP0_DESCTP","Publicação do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","AE")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(3, TamSx3("CP0_ORDEM")[1]))
	        //Adicionar Check-list Obrigatorios.
	        oCheckList:SetValue("CP1_CHECK","PUB")
	
	        oEtapas:Addline()
	        oEtapas:Goline(4)
	        oEtapas:SetValue("CP0_ETAPA","AE")
	        //oEtapas:LoadValue("CP0_DESCTP","Abertura dos Envelopes")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","JP")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:SetValue("CP0_ETPANT","PB")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(4, TamSx3("CP0_ORDEM")[1]))
	
	        //-- Etapa de Julgamento das Propostas
	        oEtapas:Addline()
	        oEtapas:Goline(5)
	        oEtapas:SetValue("CP0_ETAPA","JP")
	        //oEtapas:LoadValue("CP0_DESCTP","Julgamento das Propostas")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Julg()")
	        oEtapas:SetValue("CP0_PROXIV","HA")
	        oEtapas:SetValue("CP0_PROXIF","RC")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(5, TamSx3("CP0_ORDEM")[1]))
	
	        //-- Etapa de Habilitacao
	        oEtapas:Addline()
	        oEtapas:Goline(6)
	        oEtapas:SetValue("CP0_ETAPA","HA")
	        //oEtapas:LoadValue("CP0_DESCTP","Habilitacao")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Habi()")
	        oEtapas:SetValue("CP0_PROXIV","HO")
	        oEtapas:SetValue("CP0_PROXIF","RC")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(6, TamSx3("CP0_ORDEM")[1]))
	
	        //-- Etapa de Homologação
	        oEtapas:Addline()
	        oEtapas:Goline(7)
	        oEtapas:SetValue("CP0_ETAPA","HO")
	        //oEtapas:LoadValue("CP0_DESCTP","Homologação")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018HOML()")
	        oEtapas:SetValue("CP0_PROXIV","AD")
	        oEtapas:SetValue("CP0_PROXIF","AT")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(7, TamSx3("CP0_ORDEM")[1]))
	        oCheckList:SetValue("CP1_CHECK","HOM")
	
	        //-- Etapa de Adjudicação
	        oEtapas:Addline()
	        oEtapas:Goline(8)
	        oEtapas:SetValue("CP0_ETAPA","AD")
	        //oEtapas:LoadValue("CP0_DESCTP","Adjudicação")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","FI")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(8, TamSx3("CP0_ORDEM")[1]))
	        oCheckList:SetValue("CP1_CHECK","ADJ")
	
	        //-- Etapa Impugnação do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(9)
	        oEtapas:SetValue("CP0_ETAPA","IM")
	        //oEtapas:LoadValue("CP0_DESCTP","Impugnação do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Impu()")
	        oEtapas:SetValue("CP0_PROXIV","ED")
	        oEtapas:SetValue("CP0_PROXIF","JP")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(9, TamSx3("CP0_ORDEM")[1]))
		
	        //-- Etapa de Recurso do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(10)
	        oEtapas:SetValue("CP0_ETAPA","RC")
	        //oEtapas:LoadValue("CP0_DESCTP","Recursos do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Rec()")
	        oEtapas:SetValue("CP0_PROXIV","ED")
	        oEtapas:SetValue("CP0_PROXIF","FI")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(10, TamSx3("CP0_ORDEM")[1]))
		
	        //-- Etapa Revogação do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(11)
	        oEtapas:SetValue("CP0_ETAPA","RV")
	        //oEtapas:LoadValue("CP0_DESCTP","Revogação do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Revog()")
	        oEtapas:SetValue("CP0_PROXIV","FI")
	        oEtapas:SetValue("CP0_PROXIF","PB")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(11, TamSx3("CP0_ORDEM")[1]))
		
	        //-- Etapa Anulação do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(12)
	        oEtapas:SetValue("CP0_ETAPA","AL")
	        //oEtapas:LoadValue("CP0_DESCTP","Anulação do Edital")
		    oEtapas:LoadValue("CP0_CONDIC","GCP018Anul()")
	        oEtapas:SetValue("CP0_PROXIV","FI")
	        oEtapas:SetValue("CP0_PROXIF","PB")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(12, TamSx3("CP0_ORDEM")[1]))
		
		    //-- Etapa Remanescente do Edital
	        oEtapas:Addline()
	        oEtapas:Goline(13)
	        oEtapas:SetValue("CP0_ETAPA","RM")
	        //oEtapas:LoadValue("CP0_DESCTP","Remanescente do Edital")
	        oEtapas:LoadValue("CP0_CONDIC","GCP018Reman()")
	        oEtapas:SetValue("CP0_PROXIV","AD")
	        oEtapas:SetValue("CP0_PROXIF","FI")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(13, TamSx3("CP0_ORDEM")[1]))
		
			//-- Etapa Ata de Registro de Preco
			oEtapas:Addline()
			oEtapas:Goline(14)
			oEtapas:SetValue("CP0_ETAPA","AT")
			//oEtapas:LoadValue("CP0_DESCTP","Ata de Registro de Preco")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","AA")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:LoadValue("CP0_MODALI","CC")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(14, TamSx3("CP0_ORDEM")[1]))
			
			//-- Etapa Assinatura da Ata de Registro de Preco
			oEtapas:Addline()
			oEtapas:Goline(15)
			oEtapas:SetValue("CP0_ETAPA","AA")
			//oEtapas:LoadValue("CP0_DESCTP","Assinatura da Ata")
			oEtapas:LoadValue("CP0_CONDIC","")
			oEtapas:SetValue("CP0_PROXIV","FI")
			oEtapas:SetValue("CP0_PROXIF","")
			oEtapas:LoadValue("CP0_ORDEM",StrZero(15, TamSx3("CP0_ORDEM")[1]))
			oCheckList:SetValue("CP1_CHECK","ASA")
			
	        //-- Etapa Final
	        oEtapas:Addline()
	        oEtapas:Goline(16)
	        oEtapas:SetValue("CP0_ETAPA","FI")
	        //oEtapas:LoadValue("CP0_DESCTP","Fim do Processo")
	        oEtapas:LoadValue("CP0_CONDIC","")
	        oEtapas:SetValue("CP0_PROXIV","")
	        oEtapas:SetValue("CP0_PROXIF","")
	        oEtapas:LoadValue("CP0_ORDEM",StrZero(16, TamSx3("CP0_ORDEM")[1]))
	
			oModali:Goline(1)
			oTipo:Goline(1)
			oEtapas:Goline(1)
			A018Climit(oModel,'3')
		EndIf
	
	EndIf   
	
	GCP018BMod(oModel,{'CP5DETAIL','CODDETAIL1','CODDETAIL2','CODDETAIL3', 'COZDETAIL', 'CPKDETAIL'},.T.)
	
	//Desbloquear para edição
	oModel:GetModel('COZDETAIL'):SetNoUpdateLine(.F.)
EndIf	
Return lRet



Function GCP018ANL()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)

Function GCP018HABI()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)

Function GCP018IMPU()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"
If lRet
	RecLock("CO1",.F.)
	CO1->CO1_DTPUBL := CToD('')
	CO1->CO1_CNPUBL := ''
	MsUnLock()
EndIf

Return(lRet)


Function GCP018JULG()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)


Function GCP018HOML()
Local lRet := .T.

lRet := !(CO1->CO1_SRP=="1")

Return(lRet)


Function GCP018QUES()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)


Function GCP018REC()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)


Function GCP018REVOG()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)


Function GCP018ANUL()
Local lRet := .T.

lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"

Return(lRet)



Function GCP018REMAN()
Local lRet := .T.

If CO1->CO1_SRP == '1'
	lRet := .F.
Else 
	lRet := MsgYesNo(STR0032 +Posicione("SX5",1,xFilial("SX5")+'LE'+CP2->CP2_ETAPA,"X5_DESCRI"),STR0014)//'Deseja proseguir com a ' //"Atenção"
EndIf

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP018BLei()
Função when do campo e CO0_LEI, com finalidade de bloquear
alteração em caso de modalidades ja cadastradas.

@author alexandre.gimenez
@since 16/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function GCP018BLei()
Local lRet 		:= .T.
Local aSaveLines	:= FWSaveRows()
Local oModel 		:= FWModelActive() 
Local oModMod		:= oModel:getModel("CP5DETAIL")

lRet := oModMod:Length() == 1 .And. Empty(oModMod:GetValue("CP5_MODALI"))

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP018BMod()
Funcao para bloquear modelo de dados 

@author alexandre.gimenez
@since 16/10/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function GCP018BMod(oModel,aMod,cBlock)
local nX := 0

For nX := 1 to Len(aMod)
	oModel:GetModel(aMod[nX]):SetNoUpdateLine(cBlock)
	oModel:GetModel(aMod[nX]):SetNoInsertLine(cBlock)
	oModel:GetModel(aMod[nX]):SetNoDeleteLine(cBlock)
Next nX

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} A018Climit()
Função que da carga nos limites de de acordo com o lei

@author alexandre.gimenez
@since 16/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Static Function A018Climit(oModel,cLei)
Local lRet 		:= .T.
Local aSaveLines	:= FWSaveRows()
Local oModCOD1	:= oModel:GetModel('CODDETAIL1')
Local oModCOD2	:= oModel:GetModel('CODDETAIL2')
Local oModCOD3	:= oModel:GetModel('CODDETAIL3')

If cLei == '1'
	//Obras e Serviço de Engenharia
	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0001")
	oModCOD1:SetValue("COD_MODALI","DL")
	oModCOD1:LoadValue("COD_FXINI",0.01)
	oModCOD1:LoadValue("COD_FXFIM",15000)
	oModCOD1:LoadValue("COD_FXEXC",30000)

	oModCOD1:AddLine()
	oModCOD1:GoLine(2)

	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0002")
	oModCOD1:SetValue("COD_MODALI","CV")
	oModCOD1:LoadValue("COD_FXINI",15000.01)
	oModCOD1:LoadValue("COD_FXFIM",150000)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD1:AddLine()
	oModCOD1:GoLine(3)	

	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0003")
	oModCOD1:SetValue("COD_MODALI","TP")
	oModCOD1:LoadValue("COD_FXINI",150000.01)
	oModCOD1:LoadValue("COD_FXFIM",1500000)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD1:AddLine()
	oModCOD1:GoLine(4)
	
	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0004")
	oModCOD1:SetValue("COD_MODALI","CC")
	oModCOD1:LoadValue("COD_FXINI",1500000.01)
	oModCOD1:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD1:LoadValue("COD_FXEXC",0)
	
	//Compras e demais serviços
	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0001")
	oModCOD2:SetValue("COD_MODALI","DL")
	oModCOD2:LoadValue("COD_FXINI",0.01)
	oModCOD2:LoadValue("COD_FXFIM",8000)
	oModCOD2:LoadValue("COD_FXEXC",16000)

	oModCOD2:AddLine()
	oModCOD2:GoLine(2)

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0002")
	oModCOD2:SetValue("COD_MODALI","CV")
	oModCOD2:LoadValue("COD_FXINI",8000.01)
	oModCOD2:LoadValue("COD_FXFIM",80000)
	oModCOD2:LoadValue("COD_FXEXC",0)

	oModCOD2:AddLine()
	oModCOD2:GoLine(3)	

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0003")
	oModCOD2:SetValue("COD_MODALI","TP")
	oModCOD2:LoadValue("COD_FXINI",80000.01)
	oModCOD2:LoadValue("COD_FXFIM",650000)
	oModCOD2:LoadValue("COD_FXEXC",0)

	oModCOD2:AddLine()
	oModCOD2:GoLine(4)
	
	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0004")
	oModCOD2:SetValue("COD_MODALI","CC")
	oModCOD2:LoadValue("COD_FXINI",650000.01)
	oModCOD2:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD2:LoadValue("COD_FXEXC",0)
	
	oModCOD2:AddLine()
	oModCOD2:GoLine(5)
	
	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0005")
	oModCOD2:SetValue("COD_MODALI","LL")
	oModCOD2:LoadValue("COD_FXINI",0.01)
	oModCOD2:LoadValue("COD_FXFIM",650000.00)
	oModCOD2:LoadValue("COD_FXEXC",0)
	
ElseIf cLei == '2'

	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0001")
	oModCOD1:SetValue("COD_MODALI","DL")
	oModCOD1:LoadValue("COD_FXINI",0.01)
	oModCOD1:LoadValue("COD_FXFIM",79000)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD1:AddLine()
	oModCOD1:GoLine(2)

	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0002")
	oModCOD1:SetValue("COD_MODALI","CV")
	oModCOD1:LoadValue("COD_FXINI",79000.01)
	oModCOD1:LoadValue("COD_FXFIM",1179000)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD1:AddLine()
	oModCOD1:GoLine(3)	
	
	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0003")
	oModCOD1:SetValue("COD_MODALI","CC")
	oModCOD1:LoadValue("COD_FXINI",1179000.01)
	oModCOD1:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0001")
	oModCOD2:SetValue("COD_MODALI","DL")
	oModCOD2:LoadValue("COD_FXINI",0.01)
	oModCOD2:LoadValue("COD_FXFIM",44000)
	oModCOD2:LoadValue("COD_FXEXC",0)

	oModCOD2:AddLine()
	oModCOD2:GoLine(2)

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0002")
	oModCOD2:SetValue("COD_MODALI","CV")
	oModCOD2:LoadValue("COD_FXINI",44000.01)
	oModCOD2:LoadValue("COD_FXFIM",395000)
	oModCOD2:LoadValue("COD_FXEXC",0)

	oModCOD2:AddLine()
	oModCOD2:GoLine(3)	

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0003")
	oModCOD2:SetValue("COD_MODALI","CC")
	oModCOD2:LoadValue("COD_FXINI",395000.01)
	oModCOD2:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD2:LoadValue("COD_FXEXC",0)	

	oModCOD3:LoadValue("COD_ESPECI","3")
	oModCOD3:LoadValue("COD_ITEM","0001")
	oModCOD3:SetValue("COD_MODALI","DL")
	oModCOD3:LoadValue("COD_FXINI",0.01)
	oModCOD3:LoadValue("COD_FXFIM",44000)
	oModCOD3:LoadValue("COD_FXEXC",0)

	oModCOD3:AddLine()
	oModCOD3:GoLine(2)

	oModCOD3:LoadValue("COD_ESPECI","3")
	oModCOD3:LoadValue("COD_ITEM","0002")
	oModCOD3:SetValue("COD_MODALI","CC")
	oModCOD3:LoadValue("COD_FXINI",44000.01)
	oModCOD3:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD3:LoadValue("COD_FXEXC",0)

	oModCOD3:AddLine()
	oModCOD3:GoLine(3)	

	oModCOD3:LoadValue("COD_ESPECI","3")
	oModCOD3:LoadValue("COD_ITEM","0003")
	oModCOD3:SetValue("COD_MODALI","LL")
	oModCOD3:LoadValue("COD_FXINI",44000.01)
	oModCOD3:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD3:LoadValue("COD_FXEXC",0)	
	
ElseIf cLei == '3'

	oModCOD1:LoadValue("COD_ESPECI","1")
	oModCOD1:LoadValue("COD_ITEM","0001")
	oModCOD1:SetValue("COD_MODALI","PG")
	oModCOD1:LoadValue("COD_FXINI",0.01)
	oModCOD1:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD1:LoadValue("COD_FXEXC",0)

	oModCOD2:LoadValue("COD_ESPECI","2")
	oModCOD2:LoadValue("COD_ITEM","0001")
	oModCOD2:SetValue("COD_MODALI","PG")
	oModCOD2:LoadValue("COD_FXINI",0.01)
	oModCOD2:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD2:LoadValue("COD_FXEXC",0)	

	oModCOD3:LoadValue("COD_ESPECI","3")
	oModCOD3:LoadValue("COD_ITEM","0001")
	oModCOD3:SetValue("COD_MODALI","PG")
	oModCOD3:LoadValue("COD_FXINI",0.01)
	oModCOD3:LoadValue("COD_FXFIM",9999999999999.99)
	oModCOD3:LoadValue("COD_FXEXC",0)	
	
EndIf 

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} GCP018Carona(oModel)
Função utlizada para gerar regras relativas a aceitação de carona no SRP

@author José Eulálio
@param oModel Modelo de dados da Rotina 
@return Nil
@since 11/11/2013
@version P11
/*/
//-------------------------------------------------------------------

Function GCP018Carona(oModel)
Local oCarona 	:= oModel:GetModel('CPKDETAIL')
Local oModelCO0 	:= oModel:GetModel('CO0MASTER')
Local lRet 		:= .T.
Local aSaveLines	:= FWSaveRows()

oCarona:GoLine(1)
If lRet       
        //-- Carrega regras para Carona por Estados
        oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
        oCarona:LoadValue("CPK_ITEM","001")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art.1º, parágrafo 3, Decreto nº 5.967 de 30/12/2010")
        oCarona:LoadValue("CPK_UFCAR","AC")
        oCarona:LoadValue("CPK_CONDIC","Órgão ou entidade da Administração Pública Estadual")
       
       	oCarona:Addline()
       	oCarona:Goline(2)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","002")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 17, Decreto nº 3.744, de 9/10/2007")
        oCarona:LoadValue("CPK_UFCAR","AL")
        oCarona:LoadValue("CPK_CONDIC","Não poderão exceder, por órgão ou entidade (da Administração Pública Estadual - Decreto 4.163/2009), a 100% (cem por cento) dos quantitativos registrados na Ata de Registro de Preços, limitadas essas mesmas contratações às 05 (cinco) primeiras adesões solicitadas e autorizadas")
        
        oCarona:Addline()
       	oCarona:Goline(3)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","003")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 22, Decreto nº 7.892/2013")
        oCarona:LoadValue("CPK_UFCAR","AP")
        oCarona:LoadValue("CPK_CONDIC","Deverão consultar o órgão gerenciador da ata para manifestação sobre a possibilidade de adesão")
        
        oCarona:Addline()
       	oCarona:Goline(4)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","004")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 8º, parágrafo 1, Decreto n° 24.052, de 27/02/2005")
        oCarona:LoadValue("CPK_UFCAR","AM")
        oCarona:LoadValue("CPK_CONDIC","Deverão manifestar seu interesse junto ao órgão detentor da Ata")
        
        oCarona:Addline()
       	oCarona:Goline(5)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","005")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 22 do Decreto nº 7.892/2013")
        oCarona:LoadValue("CPK_UFCAR","BA")
        oCarona:LoadValue("CPK_CONDIC","Poderão, justificadamente, utilizar-se de registros cadastrais")
        
        oCarona:Addline()
       	oCarona:Goline(6)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","006")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 17, Decreto nº 28.087, de 10/01/2006")
        oCarona:LoadValue("CPK_UFCAR","CE")
        oCarona:LoadValue("CPK_CONDIC","Deverão manifestar seu interesse junto ao Órgão Gestor do Registro de Preços")
        //-----
        oCarona:Addline()
       	oCarona:Goline(7)
       	oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))
       	oCarona:LoadValue("CPK_ITEM","007")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 23 parágrafo 4 Decreto nº 34.509, de 10/07/2013 e TCE-DF - Processo nº 35.501/05")
        oCarona:LoadValue("CPK_UFCAR","DF")
        oCarona:LoadValue("CPK_CONDIC","Poderá ser utilizada por qualquer órgão ou entidade da administração pública não participante do registro, mediante anuência do órgão gerenciador")
        
        oCarona:Addline()
       	oCarona:Goline(8)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
		oCarona:LoadValue("CPK_ITEM","008")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 7º, parágrafo 12, Decreto nº 1790, de 24/01/2007")
        oCarona:LoadValue("CPK_UFCAR","ES")
        oCarona:LoadValue("CPK_CONDIC","Caberá ao órgão gerenciador da Ata autorizar a utilização da Ata de Registro de Preços por órgãos não participantes")
        
        oCarona:Addline()
       	oCarona:Goline(9)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","009")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 8º, parágrafo 3, Decreto Nº 7.437, de 06/09/2011")
        oCarona:LoadValue("CPK_UFCAR","GO")
        oCarona:LoadValue("CPK_CONDIC","Poderá ser utilizada por qualquer órgão ou entidade da Administração, que não tenha participado do certame licitatório, mediante prévia consulta ao órgão gerenciador")
        
        oCarona:Addline()
       	oCarona:Goline(10)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","010")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 8º Decreto nº 28.493, de 8/08/2012")
        oCarona:LoadValue("CPK_UFCAR","MA")
        oCarona:LoadValue("CPK_CONDIC","Deve ser dirigida ao órgão gerenciador, com indicação de seu interesse e da quantidade a ser contratada")
        
        oCarona:Addline()
       	oCarona:Goline(11)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","011")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 8º Decreto 44.787, de 18/04/2008")
        oCarona:LoadValue("CPK_UFCAR","MG")
        oCarona:LoadValue("CPK_CONDIC","Deve ser dirigida ao órgão gerenciador, com indicação de seu interesse e da quantidade a ser contratada")
        
        oCarona:Addline()
       	oCarona:Goline(12)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","012")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Lei Federal 8.666/93")
        oCarona:LoadValue("CPK_UFCAR","MS")
        oCarona:LoadValue("CPK_CONDIC","Deverão consultar o órgão gerenciador da ata para manifestação sobre a possibilidade de adesão")
        
        oCarona:Addline()
       	oCarona:Goline(13)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","013")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 22, Decreto nº 7.892/2013")
        oCarona:LoadValue("CPK_UFCAR","MT")
        oCarona:LoadValue("CPK_CONDIC","Poderão, justificadamente, utilizar-se de registros cadastrais")
        
        oCarona:Addline()
       	oCarona:Goline(14)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","014")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 22, Decreto nº 7.892/2013")
        oCarona:LoadValue("CPK_UFCAR","PA")
        oCarona:LoadValue("CPK_CONDIC","Poderão, justificadamente, utilizar-se de registros cadastrais")
        
        oCarona:Addline()
       	oCarona:Goline(15)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","015")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 12, Decreto nº 26.375, de 19/10/2005")
        oCarona:LoadValue("CPK_UFCAR","PB")
        oCarona:LoadValue("CPK_CONDIC","Poderá ainda ser utilizada por outros órgãos ou entidades integrantes da administração pública")
        
        oCarona:Addline()
       	oCarona:Goline(16)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","016")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 7º, Decreto nº 2.391, de 24/03/2008")
        oCarona:LoadValue("CPK_UFCAR","PR")
        oCarona:LoadValue("CPK_CONDIC","Não é possível à Câmara Municipal aderir a licitações realizadas pela Prefeitura porque, para isso, seria necessário existir previsão em lei nacional, emanada da União, nos termos do inciso XXVII do art. 22 da Constituição da República. (TCE-PR - Acórdão nº984/11). Os órgãos e entidades integrantes do Poder Judiciário e Legislativo Estadual, bem como o Tribunal de Contas, o Ministério Público Estadual e os Municípios do Estado do Paraná poderão utilizar o Sistema de Registro de Preços regulamentado por este Decreto ")
        
        oCarona:Addline()
       	oCarona:Goline(17)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","017")
        oCarona:LoadValue("CPK_CARONA","2")
        oCarona:LoadValue("CPK_LEICAR","TCE-PE - Decisão TC nº 0948/2010, proferida no Processo de Consulta TC nº 1002105-0")
        oCarona:LoadValue("CPK_UFCAR","PE")
        oCarona:LoadValue("CPK_CONDIC","não é possível a adesão, pelo município, à licitação realizada por outrem, tendo em vista não existir na Lei nº 8.666/1993 a previsão de tal hipótese de dispensa")
        
        oCarona:Addline()
       	oCarona:Goline(18)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","018")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 24, parágrafo 1, Decreto nº 11.319, de 13/02/2004")
        oCarona:LoadValue("CPK_UFCAR","PI")
        oCarona:LoadValue("CPK_CONDIC","Poderá ser utilizada por qualquer órgão ou ente da Administração que não tenha participado ou aderido ao certame licitatório, mediante prévia consulta ao órgão controlador")
        
        oCarona:Addline()
       	oCarona:Goline(19)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","019")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 17, Decreto nº 41.135, de 21/01/2008")
        oCarona:LoadValue("CPK_UFCAR","RJ")
        oCarona:LoadValue("CPK_CONDIC","A adesão a Registro de Preço efetuado por outros entes da Federação dependerá de prévia autorização emitida pela SEPLAG")
        
        oCarona:Addline()
       	oCarona:Goline(20)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","020")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 26 parágrafo 1, Decreto nº 21.008, de 12/01/09")
        oCarona:LoadValue("CPK_UFCAR","RN")
        oCarona:LoadValue("CPK_CONDIC","Pode ser utilizada por qualquer órgão ou entidade da Administração Pública, mediante prévia consula ao órgão gerenciador") 
        
        oCarona:Addline()
       	oCarona:Goline(21)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","021")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 2º, Decreto nº 45.375, de 04/12/2007")
        oCarona:LoadValue("CPK_UFCAR","RS")
        oCarona:LoadValue("CPK_CONDIC","Os Órgão e Entidades da Administração Pública Estadual que não tiverem participado do certame licitatório realizado por Órgãos e Entidades da União, Estados ou Municípios, poderão aderir à Ata de Registro de Preços vigente, mediante prévia consulta ao respectivo órgão gerenciador")
        
        oCarona:Addline()
       	oCarona:Goline(22)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","022")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Lei Federal 8.666/93")
        oCarona:LoadValue("CPK_UFCAR","RO")
        oCarona:LoadValue("CPK_CONDIC","Deverão consultar o órgão gerenciador da ata para manifestação sobre a possibilidade de adesão")
        
        oCarona:Addline()
       	oCarona:Goline(23)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","023")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 23, Decreto nº 16223-E, de 07/10/2013")
        oCarona:LoadValue("CPK_UFCAR","RR")
        oCarona:LoadValue("CPK_CONDIC","Poderá ser utilizada por qualquer órgão ou entidade da administração pública que não tenha participado do certame licitatório, mediante anuência do órgão gerenciador") 
        
        oCarona:Addline()
       	oCarona:Goline(24)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","024")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 103, Decreto nº 2.617, de 16/09/09 e TCE-SC - Prejulgado nº1.894")
        oCarona:LoadValue("CPK_UFCAR","SC")
        oCarona:LoadValue("CPK_CONDIC","É vedada a utilização da Ata de Registro de Preços por órgãos e entidades que não tenham participado do certame licitatório na condição de Unidades Participantes, ressalvado quando vinculado a Programa do Governo Federal, de abrangência nacional, de comprovado interesse público, nas áreas de assistência social, educação e saúde pública (TCE-SC - Prejulgado nº1.894)")
        
        oCarona:Addline()
       	oCarona:Goline(25)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","025")
        oCarona:LoadValue("CPK_CARONA","2")
        oCarona:LoadValue("CPK_LEICAR","Decreto nº 58.494, DE 29/10/2012")
        oCarona:LoadValue("CPK_UFCAR","SP")
        oCarona:LoadValue("CPK_CONDIC","Utilização de atas de registro de preços por outros órgãos ou entidades da Administração que não participaram do certame ('carona'). Artigos 15A e 15B do Decreto Estadual n.º 47.945, de 16 de julho de 2003, acrescentados pelo Decreto Estadual n.º 51.809, de 16 de maio de 2007, e parcialmente alterados pelo Decreto Estadual n.º 54.939, de 20 de outubro de 2009. Hipótese de dispensa de licitação não autorizada por lei")
        
        oCarona:Addline()
       	oCarona:Goline(26)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","026")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 10, Decreto n° 25.728, de 25/11/2008")
        oCarona:LoadValue("CPK_UFCAR","SE")
        oCarona:LoadValue("CPK_CONDIC","O Termo de Adesão do carona deve ser dirigido à Unidade Gerenciadora, com indicação de seu interesse e da quantidade estimada para conhecimento daquela unidade.")
        
         oCarona:Addline()
       	oCarona:Goline(27)
		oCarona:LoadValue("CPK_REGRA",oModelCO0:GetValue("CO0_REGRA"))       	
       	oCarona:LoadValue("CPK_ITEM","027")
        oCarona:LoadValue("CPK_CARONA","1")
        oCarona:LoadValue("CPK_LEICAR","Art. 12, parágrafo 3, Decreto nº 2.435, de 06/06/2005")
        oCarona:LoadValue("CPK_UFCAR","TO")
        oCarona:LoadValue("CPK_CONDIC","Pode ser utilizada por qualquer órgão ou entidade da administração que não tenha participado do certame licitatório, mediante previa consulta ao órgão gerenciador")
        
        FWRestRows( aSaveLines )      
        
               
        //Volta para a primeira linha na visualização
        oCarona:Goline(1)      	     	
    	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA018TCoz
Validação para não inserir registro "Tipo Modalidade" no intervalo de 001 a 020
@author Taniel Balsanelli
@since 20/11/2013
@version P11.90
/*/
//-------------------------------------------------------------------

Function GCPA018TCoz(oModel)
Local lRet := .T.
Default oModel := FWModelActive()

If oModel:GetOperation() == MODEL_OPERATION_INSERT .And. ;
	FWFldGet('CO0_REGRA') $ "001|002|003|004|005|006|007|008|009|010|011|012|013|014|015|016|017|018|019|020"
	lRet := .F.
	Help("",1,STR0014,,STR0023,4,1) //"Atenção" //"As regras de 001 a 020 são reservadas e de uso excluivo da Totvs. Não é permitido incluir ou excluir estas regras." 
EndIf

If lRet
	oCO0Master := oModel:GetModel('CO0MASTER') 
	oCOZDetail := oModel:GetModel('COZDETAIL')
	  
	If oCO0Master:GetValue('CO0_REGRA') $ "001|002|003|004|005|006|007|008|009|010|011|012|013|014|015|016|017|018|019|020"
	 	oCOZDetail:SetNoInsertLine(.T.)
	 	oCOZDetail:SetNoDeleteLine(.T.)  
	Else  
		oCOZDetail:SetNoInsertLine(.F.)
		oCOZDetail:SetNoDeleteLine(.F.)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A018VlMod
Validação da linha das etapas

@author guilherme.pimentel
@param oModel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A018VlMod(oModel)
Local lRet := .T.
If !Empty(oModel:GetValue('CP0_CONDIC')) .And. Empty(oModel:GetValue('CP0_PROXIF'))
	lRet := .F.
	Help("",1,STR0014,,STR0028,4,1)//"Atenção"//"Quando há condição é necessário informar a próxima etapa caso o resultado seja falso" 
EndIf 
 
Return lRet
