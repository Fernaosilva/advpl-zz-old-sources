#include 'Protheus.ch'
#Include 'fwmvcdef.ch'
#include 'GPEA926.CH'

Static cEFDAviso
Static aEfd          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ão    ³ GPEA926  ³ Autor ³ Emerson Campos                    ³ Data ³ 05/09/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Sucessão de Vínculos (RFZ)                  					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA926()                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ FNC            ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson Camp³05/09/2013³00000013600/2013³Desenvolvimento inicial da rotina relativa  ³±±
±±³            ³          ³          THFBYS³ao Cadastro de Sucessão de Vínculos (RFZ)   ³±±
±±³Emerson Camp³16/09/2013³00000013600/2013³Ajustes nas validações e inserir condição p/³±±
±±³            ³          ³          THFBYS³não aceitar cnpj zerado                     ³±±
±±³Emerson Camp³09/11/2014³00000031069/2013³Ajustes a string STR0024 para que o texto   ³±±
±±³            ³          ³          TIBQI1³seja 3-Admissão por sucessão, incorporação, ³±± 
±±³            ³          ³                ³cisão ou fusão               		        ³±±
±±³Glaucia M.  ³04/04/2014³00000009920/2014³Inclusao de novo campo para contemplar      ³±±
±±³            ³          ³          TPEEA4³Sucessao de Vinculo admissao de trabalhador ³±± 
±±³            ³          ³                ³com categ. Dirigente Sindical.              ³±±
±±³Glaucia M.  ³24/07/2014³          TPWTSE³Uso do evento bCommit para integracao TAF   ³±±               
±±³            ³          ³                ³no evento S-2200.  Ajuste no Commit Model.  ³±±   
±±³Marcia Moura³09/09/2014³          TPHIYY³Correcoes para a tela centralizadora  dados ³±± 
±±³Marcia Moura³26/05/2015³	         TRVNM7³Adapatacao eSocial leiaute 2.0              ³±±
±±³Mariana M   ³27/07/2015³          TSSR46³Criado AcertSIX para que o sistema ajuste o ³±±
±±³            ³          ³		           ³indice da tabela RFZ para ficar com ordem 1 ³±±
±±³Christiane V³21/08/2015³          TSV574³Exclusão da função AcertSIX.                ³±±
±±³Christiane V³08/12/2015³          TTTTA0³Geração do registro de Admissão S-2200      ³±±
±±³Marcia Moura³23/06/2016³          TVKVQ0 ³Geracao do registro S2200 leiaute 2.2.3    ³±±
±±³Marcia Moura³26/08/2016³          TVMRZU ³Tratamento para o Novo Status da TafGetStat³±±
±±³            ³          ³                 ³-1, que significa registro não encontrado  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEA926 (xAutoCab,xAutoItens,nOpcAuto)
Local cFiltraRh
Local oBrwSRA
Local xRetFilRh
Local cFil
Local cMat
Local oModelAuto
Local lRet			:= .T.

Private cCpf		:= ""
Private cCateg		:= ""

Private lGp926Auto  :=(xAutoCab<>NIl)
Private aAutoCab	:= {}
Private aAutoItens  := {}
Private lIntTaf 	:= SuperGetMv("MV_RHTAF",, .F.) == .T. //Integracao com TAF

cEFDAviso	:= If(cPaisLoc == 'BRA' .AND. Findfunction("fEFDAviso"), fEFDAviso(), "0")			//Se nao encontrar este parametro apenas emitira alertas
aEfd		:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando Filtro de BROWSE                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//--Seta e Carrega os Mnemonicos.
SetMnemonicos(NIL,NIL,.T.)
	
If !lGp926Auto
	oBrwSRA := FWmBrowse():New()		
	oBrwSRA:SetAlias( 'SRA' )
	oBrwSRA:SetDescription(STR0001)	//"Cadastro de Sucessão de Vínculos"
	
	oBrwSRA:AddLegend( "SRA->RA_SITFOLH==' '"	, "GREEN"	, OemToAnsi(STR0002)  )//"Situação Normal"  
	oBrwSRA:AddLegend( "SRA->RA_RESCRAI$'30/31'", "PINK"  	, OemToAnsi(STR0003)  )//"Transferido" 
	oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='D'"	, "RED"		, OemToAnsi(STR0004)  )//"Demitido"
	oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='A'"	, "YELLOW"  , OemToAnsi(STR0005)  )//"Afastado"
	oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='F'"	, "BLUE"	, OemToAnsi(STR0006)  )//"Férias"     
						
	//Inicializa o filtro utilizando a funcao FilBrowse
	xRetFilRh := CHKRH(FunName(),"SRA","1")
	If ValType(xRetFilRh) == "L"
		cFiltraRh := if(xRetFilRh,".T.",".F.")
	Else
		cFiltraRh := xRetFilRh
	EndIf
	//Filtro padrao do Browse conforme tabela SRA (Funcionários)
	oBrwSRA:SetFilterDefault(cFiltraRh)
	
	oBrwSRA:DisableDetails()	
	oBrwSRA:Activate()
Else
	dbSelectArea("SRA")
	aAutoCab	:= xAutoCab
	aAutoItens 	:= xAutoItens
	
	If (nT := aScan(aAutoCab,{|x| UPPER(Alltrim(x[1]))=='RA_FILIAL'})) > 0
		cFil := aAutoCab[nT,2]
	Else
		cFil := xFilial("SRA")
	EndIf
	If (nT := aScan(aAutoCab,{|x| UPPER(Alltrim(x[1]))=='RA_MAT'})) > 0
		cMat := aAutoCab[nT,2]
	EndIf
	
	dbSelectArea('SRA')
	dbSetOrder(1)
	If !dbSeek(cFil+cMat)
		AutoGRLog(STR0007+" "+ Alias()+" "+Dtoc(MsDate())+' '+Time() ) // "Tabela "
		AutoGrLog("RA_FILIAL: "+cFil)
		AutoGrLog("RA_MAT: "+cMat)
		AutoGRLog(STR0008) // "Pesquisa não encontrada com os dados acima"   
		AutoGRLog(Replicate("-",80))
		lRet := .F.
	EndIf

	If lRet
		aRotina := MenuDef()
		
		//Executa rotina automatica SEM Interface
		lRet := FWMVCRotAuto(ModelDef(),"SRA",nOpcAuto,{{"SRAMASTER",aAutoCab},{"RFZDETAIL",aAutoItens}},.F.,.T.)
	Endif			
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    ³ Autor ³ Emerson Campos        ³ Data ³05/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu Funcional                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0009  Action 'PesqBrw'         	OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina Title STR0010  Action 'VIEWDEF.GPEA926'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina Title STR0011  Action 'VIEWDEF.GPEA926' 	OPERATION 4 ACCESS 0 //"Alterar"
Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModelDef    ³ Autor ³ Emerson Campos        ³ Data ³05/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Modelo de dados e Regras de Preenchimento para o Cadastro de  ³±±
±±³          ³Sucessão de Vínculos do Funcionario (RFZ)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ModelDef()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModelDef()
//Define os campos do SRA que serão apresentados na tela	
Local bAvalCampo 	:= {|cCampo| AllTrim(cCampo)+"|" $ "|RA_MAT|RA_NOME|RA_ADMISSA|"}
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSRA 		:= FWFormStruct(1, 'SRA', bAvalCampo,/*lViewUsado*/)
Local oStruRFZ 		:= FWFormStruct(1, 'RFZ', /*bAvalCampo*/,/*lViewUsado*/)
Local oMdlRFZ

// Blocos de codigo do modelo
Local bLinePos		:= {|| fGp926LinOk()}
Local bPosValid		:= {|| fGp926TdOk() }
Local bCommit		:= {|oMdlRFZ| f926Comm(oMdlRFZ)}
 
// Cria o objeto do Modelo de Dados
oMdlRFZ := MPFormModel():New('GPEA926', /*bPreValid*/ , bPosValid, bCommit, /*bCancel*/)

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oMdlRFZ:AddFields('SRAMASTER', /*cOwner*/, oStruSRA, /*bFldPreVal*/, /*bFldPosVal*/, /*bCarga*/)

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oMdlRFZ:AddGrid( 'RFZDETAIL', 'SRAMASTER', oStruRFZ, /*bLinePre*/, bLinePos, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	
// Faz relaciomaneto entre os compomentes do model
oMdlRFZ:SetRelation('RFZDETAIL', {{'RFZ_FILIAL', 'xFilial("RFZ")'}, {'RFZ_MAT', 'RA_MAT'}}, RFZ->(IndexKey(1)))

//Define Chave Única
oMdlRFZ:GetModel('RFZDETAIL'):SetUniqueLine({'RFZ_MAT', 'RFZ_TPADM'})

//Permite grid sem dados
oMdlRFZ:GetModel('RFZDETAIL'):SetOptional(.T.)

oMdlRFZ:GetModel('SRAMASTER'):SetOnlyView(.T.)
oMdlRFZ:GetModel('SRAMASTER'):SetOnlyQuery(.T.)


// Adiciona a descricao do Modelo de Dados
oMdlRFZ:SetDescription(OemToAnsi(STR0001))  // "Cadastro de Sucessão de Vínculos"

// Adiciona a descricao do Componente do Modelo de Dados
oMdlRFZ:GetModel('SRAMASTER'):SetDescription(OemToAnsi(STR0013)) // "Funcionários"
oMdlRFZ:GetModel('RFZDETAIL'):SetDescription(OemToAnsi(STR0014)) // "Sucessão de Vínculos"

//Não permitir serem inseridas linhas na grid.
//oMdlRFZ:GetModel( 'RFZDETAIL' ):SetNoInsertLine( .T. )

Return oMdlRFZ	
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ViewDef     ³ Autor ³ Emerson Campos        ³ Data ³ 21/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizador de dados do Cadastro de Sucessão de Vínculos do ³±±
±±³          ³ Funcionario (RFZ)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ViewDef()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ViewDef()
Local oView
//Define os campos do SRA que serão apresentados na tela	
Local bAvalCampo 	:= {|cCampo| AllTrim(cCampo)+"|" $ "|RA_MAT|RA_NOME|RA_ADMISSA"}
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel('GPEA926')
// Cria a estrutura a ser usada na View
Local oStruSRA := FWFormStruct(2, 'SRA', bAvalCampo)
Local oStruRFZ := FWFormStruct(2, 'RFZ')

// Cria o objeto de View
oView := FWFormView():New()
 
// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

// Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SRA', oStruSRA, 'SRAMASTER')

oStruSRA:SetNoFolder()

// Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid('VIEW_RFZ', oStruRFZ, 'RFZDETAIL')

oStruRFZ:RemoveField("RFZ_MAT")
 
// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox('SUPERIOR', 12)
oView:CreateHorizontalBox('INFERIOR', 88)

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView('VIEW_SRA', 'SUPERIOR')
oView:SetOwnerView('VIEW_RFZ', 'INFERIOR')

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_SRA', OemToAnsi(STR0013)) // "Funcionário"
oView:EnableTitleView('VIEW_RFZ', OemToAnsi(STR0014)) // "Sucessão de Vínculos"

cCPF	:= cCPF := AllTrim(SRA->RA_CIC) + ";" + AllTrim(SRA->RA_MAT)
cCateg	:= SRA->RA_CATEFD

Return oView

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGp926LinOk ³ Autor ³ Emerson Campos        ³ Data ³05/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao da linha do Cadastro de Sucessão de Vínculos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGp926LinOk( )                                      			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMdlRFZ = Objeto do modelo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fGp926LinOk()
Local lRet   	:= .T. 
Local oModel    := FWModelActive()
Local oMdlRFZ 	:= oModel:GetModel( 'RFZDETAIL' )
Local nI		:= 0
Private	aHeader	:= oMdlRFZ:AHEADER
//Para inserir uma nova linha e necessario que as demais tenha os campos de cancelamento preenchidos

If cEFDAviso <> "2"
	For nI := 1 To oMdlRFZ:Length()
	    If Empty(oMdlRFZ:GetValue( 'RFZ_TPADM', nI ))
			Help( , , 'HELP', , OemToAnsi( STR0030 +" "+ STR0021 +" "+ STR0031 ), 1, 0 )//"O campo 'Tp.Admissão' é de preenchimento obrigatório!"
			If cEFDAviso == "1"
				lRet := .F.
			EndIf
	    EndIf
	    
	    If Empty(oMdlRFZ:GetValue( 'RFZ_INDADM', nI ))
	    	Help( , , 'HELP', , OemToAnsi( STR0030 +" "+ STR0032 +" "+ STR0031 ), 1, 0 )//"O campo 'Indic.Admiss' é de preenchimento obrigatório!"
			If cEFDAviso == "1"
				lRet := .F.
			EndIf
	    EndIf
	    
	    If Empty(oMdlRFZ:GetValue( 'RFZ_INDPEM', nI ))    	
	    	Help( , , 'HELP', , OemToAnsi( STR0030 +" "+ STR0033 +" "+ STR0031 ), 1, 0 )//"O campo 'Ind.Prim.Emp' é de preenchimento obrigatório!"
			If cEFDAviso == "1"
				lRet := .F.
			EndIf
	    EndIf 
	    
		IF ( lRet := SM0->( dbSeek( cEmpAnt + SRA->RA_FILIAL ) ) )
			IF !aEfd[3]		// leiaute 1.0 ou 1.1
				IF oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) $ "2*3"
					If SM0->M0_CGC == oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI )
						Help( , , 'HELP', , OemToAnsi(STR0017), 1, 0 )//"O CNPJ informado deve ser diferente do CNPJ da filial de cadastro do participante."
						//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf
					If lRet .AND. oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI ) == "00000000000000"
						Help( , , 'HELP', , OemToAnsi(STR0036), 1, 0 )//"O CNPJ informado não é válido!"//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf		
					If lRet
						//Valida se o CNPJ é válido
						lRet	:= CGC( oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI ) )
						If cEFDAviso == "0" .AND. !lRet
							lRet	:= .T.	
						EndIf
					EndIf
				ElseIf oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) == "4"
					If SM0->M0_CGC == oMdlRFZ:GetValue( 'RFZ_CNPJCE', nI )
						Help( , , 'HELP', , OemToAnsi(STR0017), 1, 0 )//"O CNPJ informado deve ser diferente do CNPJ da filial de cadastro do participante."    
						//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf
					If lRet .AND. oMdlRFZ:GetValue( 'RFZ_CNPJCE', nI ) == "00000000000000"
						Help( , , 'HELP', , OemToAnsi(STR0036), 1, 0 )//"O CNPJ informado não é válido!"
						//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf
					If lRet
						//Valida se o CNPJ é válido
						lRet	:= CGC( oMdlRFZ:GetValue( 'RFZ_CNPJCE', nI ) )
						If cEFDAviso == "0" .AND. !lRet
							lRet	:= .T.	
						EndIf
					EndIf
				EndIf  	
			else // versao 2.0 
				IF oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) $ "2*3*4"
					If SM0->M0_CGC == oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI )
						Help( , , 'HELP', , OemToAnsi(STR0017), 1, 0 )//"O CNPJ informado deve ser diferente do CNPJ da filial de cadastro do participante."
						//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf
					If lRet .AND. oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI ) == "00000000000000"
						Help( , , 'HELP', , OemToAnsi(STR0036), 1, 0 )//"O CNPJ informado não é válido!"//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
						If cEFDAviso == "1"
							lRet	:= .F.
						EndIf
					EndIf		
					If lRet
						//Valida se o CNPJ é válido
						lRet	:= CGC( oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI ) )
						If cEFDAviso == "0" .AND. !lRet
							lRet	:= .T.	
						EndIf
					EndIf
				Endif
			Endif
		EndIf
	
		If !oMdlRFZ:aCols[nI,len(oMdlRFZ:ACOLS[nI])] 
			if !aEfd[3] // leiautes 1.0 ou 1.1		
				If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) $ "1*2*3"
					oMdlRFZ:LoadValue('RFZ_CNPJCE', '' )
					oMdlRFZ:LoadValue('RFZ_MATCED', '' )
					oMdlRFZ:LoadValue('RFZ_DTADCE', Ctod("  /  /    ") )
					oMdlRFZ:LoadValue('RFZ_INFONU', '' )
					If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) <> "1" 			
						If Empty(oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_MATANT', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_DTADAN', nI ))
						   	//"Se for selecionado as opções 2 ou 3 em Tp.Admissão, os campos 'CNPJ Empresa', 'Mat. Anterior' e 'Dt.Admissão' são de preenchimento obrigatório!"  	 
							Help( , , 'HELP', , OemToAnsi( STR0034 ), 1, 0 )  
							lRet := .F.
						EndIf
					EndIf
				EndIf
				
				If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) $ "1*4"
					oMdlRFZ:LoadValue('RFZ_CNPJAN', '' )
					oMdlRFZ:LoadValue('RFZ_MATANT', '' )
					oMdlRFZ:LoadValue('RFZ_DTADAN', Ctod("  /  /    ") )
					oMdlRFZ:LoadValue('RFZ_OBSVAN', '' )
					If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) <> "1"			
						If Empty(oMdlRFZ:GetValue( 'RFZ_CNPJCE', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_MATCED', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_DTADCE', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_INFONU', nI ))
						   	//"Se for selecionado a opção 4 em Tp.Admissão, os campos 'CNPJ Emp.Ced','Mat.Func.Emp.','Dt.Adm.Emp.C' e 'Ônus Empr.Ce' são de preenchimento obrigatório!" 
							Help( , , 'HELP', , OemToAnsi( STR0035 ), 1, 0 ) 
							lRet := .F.
						EndIf
						If aEfd[3] .AND. lRet .AND. SRA->RA_CATEFD =='401' .AND. Empty(oMdlRFZ:GetValue( 'RFZ_CATODS', nI ))
							Help( , , 'HELP', , OemToAnsi(STR0038), 1, 0 )	//"A categoria atual do trabalhor é Dirigente Sindical, por isso o campo 'Categ Origem' deverá ser preenchido." 
							lRet := .F.
						EndIf	  
					EndIf
				EndIf 
			else
				If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) $ "1*2*3*4"
					If oMdlRFZ:GetValue( 'RFZ_TPADM', nI ) <> "1" 			
						If Empty(oMdlRFZ:GetValue( 'RFZ_CNPJAN', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_MATANT', nI )) .OR.;
							Empty(oMdlRFZ:GetValue( 'RFZ_DTADAN', nI ))
						   	//"Se for selecionado as opções 2 ou 3 em Tp.Admissão, os campos 'CNPJ Empresa', 'Mat. Anterior' e 'Dt.Admissão' são de preenchimento obrigatório!"  	 
							Help( , , 'HELP', , OemToAnsi( STR0041 ), 1, 0 )  
							lRet := .F.
						EndIf
					EndIf
				EndIf
			Endif
		EndIf
	Next nI
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGp926TdOk  ³ Autor ³ Emerson Campos        ³ Data ³05/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo ao Cad Sucessão de Vínculos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGp926TdOk( )                             			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMdlRFZ = Objeto do modelo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fGp926TdOk()
Return fGp926LinOk()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fTpDepBox() ³ Autor ³ Emerson Campos        ³ Data ³ 30/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tipo de dependente                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fTpDepBox()		                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpAdmBox()
Local cTitulo           := OemToAnsi(STR0021) // "Tp.Admissão" 
Local MvPar             := &(ReadVar())
Local MvParDef          := "" 
Local MvStrRet          := ""
Local lRet              := .T. 
Local l1Elem            := .F.  
Local nGrupo            := 0
Local aArea             := GetArea()

Private aOcor := {}

VAR_IXB := MvPar

if !aEfd[3]
	aOcor := {;			
				OemToAnsi(STR0022),;		//"1=Admissão;" 
				OemToAnsi(STR0023),;		//"2=Transferência de empresa do mesmo grupo econômico;" 
				OemToAnsi(STR0024),;		//"3=Admissão por sucessão, incorporação ou fusão;"
				OemToAnsi(STR0025) ;		//"4=Trabalhador cedido;" 
		          }                                        
Else
	aOcor := {;			
				OemToAnsi(STR0022),;		//"1=Admissão;" 
				OemToAnsi(STR0023),;		//"2=Transferência de empresa do mesmo grupo econômico;" 
				OemToAnsi(STR0039),;		//"3=Transferência da empresa consorciada ou de consórcio" 
				OemToAnsi(STR0040) ;		//"4=Transferência por motivo de sucessão, incorporação, cisão ou fusão" 
		          }                                        
Endif

MvParDef := "1234"
	
If f_Opcoes(@MvPar,cTitulo,aOcor,MvParDef,,,l1Elem,1)
      For nGrupo := 1 To Len(MvPar)
            If (SubStr(MvPar, nGrupo, 1) # "*")
                  MvStrRet += SubStr(mvpar, nGrupo, 1)
            Else
                  MvStrRet += Space(1)
            Endif
      Next nGrupo
      VAR_IXB := AllTrim(MvStrRet)
EndIf

RestArea(aArea)
Return(lRet) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fTpAdmVld()   ³ Autor ³ Emerson Campos   ³ Data ³05/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de validacao do campo RFZ_TPADM (Tp. Admissão       ³±±
±±³Descricao ³ Trabalhador)                                     	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fTpAdmVld()
Local lRet 		:= .T. 
Local oModel    := FWModelActive()
Local oMdlRFZ 	:= oModel:GetModel( 'RFZDETAIL' )

If !M->RFZ_TPADM $ "1*2*3*4"
	Help( , , 'HELP', , OemToAnsi(STR0026), 1, 0 )//"Selecione um tipo de admissão válido!" 
	lRet := .F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³fGP926CNPJ ºAutor  ³Emerson Campos      º Data ³  05/09/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Verifica se o campo CNPJ é um CNPJ válido no território     º±±
±±º         ³nacional e deverá ser diferente do CNPJ do cendente, ou seja,º±±
±±º         ³da filial a qual o funcionário está associado.               º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ GPEA926                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGP926CNPJ()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->( GetArea() )
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Obtem o CGC da Empresa de Origem							 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF ( lRet := SM0->( dbSeek( cEmpAnt + SRA->RA_FILIAL ) ) )
	If cEFDAviso <> "2"
		If ReadVar() == "M->RFZ_CNPJAN"	 
			If SM0->M0_CGC == M->RFZ_CNPJAN
				Help( , , 'HELP', , OemToAnsi(STR0017), 1, 0 )//"O CNPJ informado deve ser diferente do CNPJ da filial de cadastro do participante."
				//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
				If cEFDAviso == "1"
					lRet	:= .F.
				EndIf
			EndIf
			If lRet .AND. M->RFZ_CNPJAN == "00000000000000"
				Help( , , 'HELP', , OemToAnsi(STR0036), 1, 0 )//"O CNPJ informado não é válido!"//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
				If cEFDAviso == "1"
					lRet	:= .F.
				EndIf
			EndIf		
		ElseIf ReadVar() == "M->RFZ_CNPJCE" 
			If SM0->M0_CGC == M->RFZ_CNPJCE
				Help( , , 'HELP', , OemToAnsi(STR0017), 1, 0 )//"O CNPJ informado deve ser diferente do CNPJ da filial de cadastro do participante."    
				//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
				If cEFDAviso == "1"
					lRet	:= .F.
				EndIf
			EndIf
			If lRet .AND. M->RFZ_CNPJCE == "00000000000000"
				Help( , , 'HELP', , OemToAnsi(STR0036), 1, 0 )//"O CNPJ informado não é válido!"
				//-- Se tornar impeditivo o prosseguimento devido a presenca de inconsistencias
				If cEFDAviso == "1"
					lRet	:= .F.
				EndIf
			EndIf
		EndIf
	Endif
	If lRet
		If ReadVar() == "M->RFZ_CNPJAN" 
			//Valida se o CNPJ é válido
			lRet	:= CGC( M->RFZ_CNPJAN )
		ElseIf ReadVar() == "M->RFZ_CNPJCE"
			//Valida se o CNPJ é válido
			lRet	:= CGC( M->RFZ_CNPJCE )
		EndIf
	Endif  	
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura os Dados de Entrada								 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aAreaSM0 )
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³fGP926Edit ºAutor  ³Emerson Campos      º Data ³  20/08/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ When dos campos relativo ao eSocial					      º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ GPEA926                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGP926Edit()
Local lRet 		:= .F.
Local nPosTpAdm	:= GdFieldPos(	"RFZ_TPADM")

aEfd		:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )

If aEfd[3] .AND. ReadVar() $ "M->RFZ_CATODS" 
	If (aCols[n,nPosTpAdm] == "4" .AND.  (SRA->RA_CATEFD == '401'))
		lRet := .T.
	EndIf
ElseIf aCols[n,nPosTpAdm] $ "1*2*3*4"
	lRet 		:= .T.
	If aCols[n,nPosTpAdm] $ "1*4" .AND. ReadVar() $ "M->RFZ_CNPJAN*M->RFZ_MATANT*M->RFZ_DTADAN*M->RFZ_OBSVAN" 
		If aEfd[3] .And. aCols[n,nPosTpAdm] == "4"
			lRet := .T.
		Else 
			lRet := .F.
		Endif
	ElseIf aCols[n,nPosTpAdm] $ "1*2*3" .AND. ReadVar() $ "M->RFZ_CNPJCE*M->RFZ_MATCED*M->RFZ_DTADCE*M->RFZ_INFONU" 
		lRet := .F.
	EndIf
EndIf  

                               

Return lRet 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RFXDATAIVL    ³ Autor ³ Emerson Campos   ³ Data ³11/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validação da data inicial da estabilidade      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fDtAdAnVld(nOpc)
Local lRet 		:= .T.
Local oModel 	:= FWModelActive()

If nOpc == 1 
	lRet := ChkValDt(oModel:GetValue( 'RFZDETAIL', 'RFZ_DTADAN'),SRA->RA_ADMISSA,">",STR0027+" "+dtoc(SRA->RA_ADMISSA),.T.)//"A data de ínicio do vínculo trabalhista deve ser anterior a data de admissão do trabalhador. Funcionário admitido em:"
EndIf

If nOpc == 2 
	lRet := ChkValDt(oModel:GetValue( 'RFZDETAIL', 'RFZ_DTADCE'),SRA->RA_ADMISSA,">",STR0028+" "+dtoc(SRA->RA_ADMISSA),.T.)//"A data de admissão do trabalhador no empregador de origem(cedente) deve ser anterior a data de admissão do trabalhador. Funcionário admitido em:"
EndIf 
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ f926Comm      ³ Autor ³ Glaucia Messina  ³ Data ³05/07/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para integracao TAF evento S-2200                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA926                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function f926Comm(oModel)
Local aArea	:= GetArea()
Local lRet	:= .T.
Local cStatus := "" 
Local cTrabVincu	:= "101|102|103|104|105|106|301|302|303|306|309" //Trabalhador com vinculo

FWFormCommit(oModel)

If lIntTAF .AND. !(EMPTY(cCPF)) .AND. !(EMPTY(cCateg))
	if empty(SRA->RA_CODUNIC)
		MsgAlert(OemToAnsi(STR0042)) //Funcionario sem codigo unico gerado. Acessar o Cad. Funcionario ou Realizar Carga Inicial
		lRet := .F.
	Else	
	
		cStatus := TAFGetStat( "S-2200", AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC) )
		cStat1  := TAFGetStat( "S-2100", AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC) )
	
		If cCateg $ cTrabVincu
			If cStat1 <> "-1" // O REGISTRO 2100 foi emitido, sendo assim vamos gerar um retificador   
				fIntAdmiss("SRA",,,"S2100")
			else
				If cStatus  $ " |0|1|3"   //Não existe no TAF ou existe e ainda não foi transmitido
					fIntAdmiss("SRA",,1)
				ELSE
					MsgAlert(OemToAnsi(STR0043)) //Em transito
					lRet := .F.
				endif
			endif	
		Endif
	Endif
	
Endif

RestArea(aArea)
Return lRet