#include 'Protheus.ch'
#Include 'fwmvcdef.ch'
#include 'GPEA925.CH'

Static	aEfd 		:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )	//Statics com carga devido ao acesso via outros modulos destas variaveis
Static lIntTAF		:= Iif( aEfd[4], ( SuperGetMv("MV_RHTAF",, .F.) == .T. ), ( .F. ) )  //Integracao com TAF 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ão    ³ GPEA925  ³ Autor ³ Emerson Campos                    ³ Data ³ 21/06/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Aviso Prévio (RFY)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA925()                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ FNC            ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson Camp³02/09/2013³00000012013/2013³Ajuste na apresentação da tela para acompa- ³±±
±±³            ³          ³          THFBYA³nhar o padrão do sistema                    ³±±
±±³Emerson Camp³11/11/2013³00000029415/2013³Ajuste na apresentação da data projetada do ³±±
±±³            ³          ³          TIA004³aviso para não inserir um dia a mais confor-³±±
±±³            ³          ³                ³me entendimento do documento do eSocial.    ³±±
±±³            ³          ³                ³Validar para que sempre os campos de data ou³±±
±±³            ³          ³                ³tipo de cancelamento estivam preenchidos.   ³±±
±±³Alessandro S³11/04/2014³00000009964/2014³Ajustes nas validacoes dos campos e adiciona³±±
±±³            ³          ³          TPEHH3³da integracao com TAF.                      ³±±
±±³            ³          ³                ³Adicionado tratamento para alteracao de data³±±
±±³            ³          ³                ³cancelamento do aviso previo.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  ³17/04/2014³00000010204/2014³Adicionado tratamento para verificar parame-³±±
±±³            ³          ³          TPETW7³tro MV_INTTAF (Integracao com TAF).         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro  ³06/05/2014³00000011794/2014³Adicionado tratamento para verificar data de³±±
±±³            ³          ³          TPHVST³cancelamento do aviso previo, nao podera ser³±±
±±³            ³          ³                ³posterior a data final do aviso..           ³±±
±±³Gustavo M.  ³01/06/2014³          TPHIYY³Alteracoes para o uso da funcao na tela cen-³±±
±±³            ³          ³                ³tralizadora.                                ³±±
±±³Mariana M   ³18/06/2015³          TSPVC6³Comentada as linhas que garantem integração ³±±
±±³            ³          ³                ³com o TAF pois ainda não esta homologada    ³±±
±±³Mariana M   ³27/07/2015³          TSSR46³Criado AcertSIX para que o sistema ajuste o ³±±
±±³            ³          ³                ³indice da tabela RFY para ficar com ordem 1 ³±±
±±³Claudinei S.³10/08/2015³TSUANR          ³Incluido novo controle para Aviso Previo Mis³±±
±±³Marcia      ³          ³                ³misto (Trabalhado e Indenizado).            ³±±
±±³            ³          ³                ³Retirado o controle Ajusta SIX para que nao ³±±
±±³            ³          ³                ³ocorre error log no oracle. O Ajusta foi    ³±±
±±³            ³          ³                ³incluido no uodate que sera obrigatorio     ³±±
±±³Gabriel A.  ³04/01/2016³TUCT15          ³Chamada da rotina de Aviso Prévio para o    ³±±
±±³            ³          ³                ³eSocial (Evento S-2250)                     ³±±
±±³Mariana M   ³16/05/2016³TUYN51		   ³Criado AjustSX3 para que o campo RFY_DIASAV ³±±
±±³            ³          ³                ³para que ele não seja obrigatório no preen- ³±±
±±³            ³          ³                ³chimento quando o tipo for 3				³±±
±±³Marcia Moura³08/09/2016³TVZVHZ          ³alteracao do evento, para que gere o codigo ³±±
±±³            ³          ³                ³unico ao inves da matricula                 ³±±
±±³Claudinei S.³02/03/2017³MRH-50          ³Incluido o tipo de aviso 5-Empregador Rural.³±±
±±³Marcia Moura³21/06/2017³DRHESOCP-114    ³Alteracao para a gravacao de dados no TAF   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEA925 (xAutoCab,xAutoItens,nOpcAuto)
Local cFiltraRh
Local oBrwSRA
Local xRetFilRh
Local cFil
Local cMat
Local oModelAuto
Local lRet			:= .T.
Local cFolMes 		:= GetMV("MV_FOLMES")

Private lGp925Auto  :=(xAutoCab<>NIl)
Private aAutoCab	:= {}
Private aAutoItens  := {}  

AjustSX3()

Private lCpoAvPr	:= SRG->( FieldPos("RG_DAVIND") # 0 )
                                                   
If !lCpoAvPr
 	Aviso( STR0036, STR0052 , { STR0051 } ) // "Atencao"## "Execute a opcao do compatibilizador referente a Criacao dos campos Aviso Previo Misto. Para mais informacoes, verifique respectivo Boletim Tecnico." ## "OK"   
	Return
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando Filtro de BROWSE                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//--Seta e Carrega os Mnemonicos.
SetMnemonicos(NIL,NIL,.T.)

If !lGp925Auto
	//Validacoes iniciais da rotina
	If Empty(cFolMes) 
		Help( , , 'HELP',"MV_FOLMES" , OemToAnsi( STR0036 ), 1, 0 ) //##"Inconsitência, não existe período em aberto."##Atencao
		lRet := .F. 
	EndIf
	
	If lRet
		oBrwSRA := FWmBrowse():New()
		oBrwSRA:SetAlias( 'SRA' )
		oBrwSRA:SetDescription(STR0006)	//"Cadastro de Aviso Prévio"
		
		oBrwSRA:AddLegend( "SRA->RA_SITFOLH==' '"	, "GREEN"	, OemToAnsi(STR0001)  )//"Situação Normal"  
		oBrwSRA:AddLegend( "SRA->RA_RESCRAI$'30/31'", "PINK"  	, OemToAnsi(STR0002)  )//"Transferido" 
		oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='D'"	, "RED"		, OemToAnsi(STR0003)  )//"Demitido"
		oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='A'"	, "YELLOW"  , OemToAnsi(STR0004)  )//"Afastado"
		oBrwSRA:AddLegend( "SRA->RA_SITFOLH=='F'"	, "BLUE"	, OemToAnsi(STR0005)  )//"Férias"     
							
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
	EndIf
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
	
	//Validacoes da rotina
	If Empty(cFolMes) 
		AutoGRLog(OemToAnsi(STR0038)) //##"Inconsitência, não existe período em aberto."
		AutoGRLog(Replicate("-",80))		 
		lRet := .F.
	EndIf
	
	If lIntTaf .AND. !fGP17VrTaf() //##Validacao se TAF esta instalado
		AutoGRLog(OemToAnsi(STR0039)) //##"Ambiente TAF desatualizado."
		AutoGRLog(Replicate("-",80))
		lRet := .F.				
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
	
	//Se passou por todas as validacoes efetua a carga
	If lRet	
		aRotina := MenuDef()
		
		//Executa rotina automatica SEM Interface
		lRet := FWMVCRotAuto(ModelDef(),"SRA",nOpcAuto,{{"SRAMASTER",aAutoCab},{"RFYDETAIL",aAutoItens}},.F.,.T.)
	EndIf			
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MenuDef     ³ Autor ³ Emerson Campos        ³ Data ³ 21/06/13 ³±±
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
ADD OPTION aRotina Title STR0010  Action 'VIEWDEF.GPEA925'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina Title STR0011  Action 'VIEWDEF.GPEA925' 	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina Title STR0012  Action 'VIEWDEF.GPEA925'  OPERATION 5 ACCESS 0 //"Excluir"
Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModelDef    ³ Autor ³ Emerson Campos      ³ Data ³ 21/06/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Modelo de dados e Regras de Preenchimento para o Cadastro de  ³±±
±±³          ³Fatos Relevantes do Funcionario (RFY)                         ³±±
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
Local oStruRFY 		:= FWFormStruct(1, 'RFY', /*bAvalCampo*/,/*lViewUsado*/)
Local oMdlRFY
Local aColsAux		:= {}
Local lResc := .F.

// Blocos de codigo do modelo
Local bLinePos		:= {|oModel| fGp925LinOk(oModel)}
Local bPosValid		:= {|| fGp925TdOk(aColsAux, lIntTaf) }
 
// Cria o objeto do Modelo de Dados
oMdlRFY := MPFormModel():New('GPEA925', /*bPreValid*/ , bPosValid, /*bCommit*/, /*bCancel*/)

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oMdlRFY:AddFields('SRAMASTER', /*cOwner*/, oStruSRA, /*bFldPreVal*/, /*bFldPosVal*/, /*bCarga*/)

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oMdlRFY:AddGrid( 'RFYDETAIL', 'SRAMASTER', oStruRFY, /*bLinePre*/, bLinePos, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	
// Faz relaciomaneto entre os compomentes do model
oMdlRFY:SetRelation('RFYDETAIL', {{'RFY_FILIAL', 'xFilial("RFY")'}, {'RFY_MAT', 'RA_MAT'}}, RFY->(IndexKey(1)))

//Define Chave Única
oMdlRFY:GetModel('RFYDETAIL'):SetUniqueLine({'RFY_MAT', 'RFY_DTASVP'})

//Permite grid sem dados
oMdlRFY:GetModel('RFYDETAIL'):SetOptional(.T.)

oMdlRFY:GetModel('SRAMASTER'):SetOnlyView(.T.)
oMdlRFY:GetModel('SRAMASTER'):SetOnlyQuery(.T.)


// Adiciona a descricao do Modelo de Dados
oMdlRFY:SetDescription(OemToAnsi(STR0006))  // "Cadastro de Aviso Prévio"

// Adiciona a descricao do Componente do Modelo de Dados
oMdlRFY:GetModel('SRAMASTER'):SetDescription(OemToAnsi(STR0013)) // "Funcionários"
oMdlRFY:GetModel('RFYDETAIL'):SetDescription(OemToAnsi(STR0014)) // "Aviso Prévio"
                                   
//
oStruRFY:SetProperty( 'RFY_DIASAV', MODEL_FIELD_WHEN, {|oMdl2| HabilitCpo('RFYDETAIL') } )
oStruRFY:SetProperty( 'RFY_DAVCUM', MODEL_FIELD_WHEN, {|oMdl2| HabilitCpo('RFYDETAIL') } )
//

oMdlRFY:SetVldActivate( { |oModel| Gp925VldFun(oMdlRFY, aColsAux, lIntTaf),cTpAviso := "", cFilAnt := SRA->RA_FILIAL,.T.})

Return oMdlRFY
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ViewDef     ³ Autor ³ Emerson Campos        ³ Data ³ 21/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizador de dados do Cadastro de Fatos Relevantes do     ³±±
±±³          ³ Funcionario (RFY)                                            ³±±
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
Local bAvalCampo 	:= {|cCampo| AllTrim(cCampo)+"|" $ "|RA_MAT|RA_NOME|RA_ADMISSA|"}
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel('GPEA925')
// Cria a estrutura a ser usada na View
Local oStruSRA := FWFormStruct(2, 'SRA', bAvalCampo)
Local oStruRFY := FWFormStruct(2, 'RFY')

// Cria o objeto de View
oView := FWFormView():New()
 
// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

// Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SRA', oStruSRA, 'SRAMASTER')

oStruSRA:SetNoFolder()

// Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid('VIEW_RFY', oStruRFY, 'RFYDETAIL')

oStruRFY:RemoveField("RFY_MAT")
 
// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox('SUPERIOR', 12)
oView:CreateHorizontalBox('INFERIOR', 88)

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView('VIEW_SRA', 'SUPERIOR')
oView:SetOwnerView('VIEW_RFY', 'INFERIOR')

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_SRA', OemToAnsi(STR0013)) // "Funcionário"
oView:EnableTitleView('VIEW_RFY', OemToAnsi(STR0014)) // "Aviso Prévio"
Return oView

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fPosValGp925³ Autor ³ Emerson Campos        ³ Data ³ 21/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao da linha do Cadastro de Aviso prévio           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fPosValGp925( oMdlRFY )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMdlRFY = Objeto do modelo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fGp925LinOk(oGrid)
Local lRet   		:= .T. 
Local oModel    	:= FWModelActive()
Local oMdlRFY 		:= oModel:GetModel( 'RFYDETAIL' )
Local nI			:= 0
Local nCont			:= 0
Local nPos			:= 0
Local cFolMes  	:= GetMV("MV_FOLMES")
Local nLine := oGrid:GetLine()
Local cTrabTaf := AllTrim(SRA->RA_CIC) + ";" + SRA->RA_CODUNIC
Local cChaveAvs := cTrabTaf + ";" + Dtos(oMdlRFY:GetValue("RFY_DTASVP"))
Private nULT_DIA    := 0
Private dFolMes := Stod( GETMV( "MV_FOLMES" ) + "01" )


nULT_DIA    := F_ULTDIA(dFolMes)
dFolMes := Stod( GETMV( "MV_FOLMES" ) + str(nULT_DIA,2))

//Para inserir uma nova linha e necessario que as demais tenha os campos de cancelamento preenchidos
For nI := 1 To oMdlRFY:Length()
	oMdlRFY:GoLine(nI) //Posiciona objeto na linha corrente

	If !oMdlRFY:IsDeleted() //Verifica se registro esta ativo	
		If !oMdlRFY:ACOLS[nI,len(oMdlRFY:ACOLS[nI])] .AND.; 
			Empty(oMdlRFY:GetValue( 'RFY_TPCAP' ) ).OR.;
			Empty(oMdlRFY:GetValue( 'RFY_DTCAP' ) )
			nCont++	
		EndIf				

				
		If !Empty(oMdlRFY:GetValue( 'RFY_TPCAP' )) .AND. Empty(oMdlRFY:GetValue( 'RFY_DTCAP' ) ) 
			lRet	:= .F. 
			Help( , , 'HELP', , OemToAnsi( STR0034 ), 1, 0 ) //"Se o campo 'Tp.Canc.Av.P' estiver preenchido o campo 'Dt.Cancel.AP' torna-se obrigatório!"
			Exit
		EndIf
		
		If Empty(oMdlRFY:GetValue( 'RFY_TPCAP' )) .AND. !Empty(oMdlRFY:GetValue( 'RFY_DTCAP' ) )
			lRet	:= .F. 
			Help( , , 'HELP', , OemToAnsi( STR0035 ), 1, 0 ) //"Se o campo 'Dt.Cancel.AP' estiver preenchido o campo 'Tp.Canc.Av.P' torna-se obrigatório!"
			Exit
		EndIf
		
	
		//Validacao data de inicio do aviso igual ao mes em aberto	
		If !ChkValDt(oMdlRFY:GetValue('RFY_DTASVP'), dDataBase, ">", OemToAnsi(STR0044), .T.) //##"Data de início do aviso prévio deve ser inferior ou igual a data base do sistema."
			lRet	:= .F. 		
			Exit
		EndIf		
		
		//Validacao data de inicio do aviso igual ao mes em aberto
		If MesAno(oMdlRFY:GetValue('RFY_DTASVP')) <> cFolMes .and. oMdlRFY:GetValue('RFY_TPAVIS' ) == "3"
			lRet	:= .F. 
			Help( , , 'HELP', , OemToAnsi(STR0043), 1, 0 ) //##"A data de início do aviso Prévio deve ser a mesma do período em aberto, verifique o parâmetro MV_FOLMES"
			Exit
		EndIf

							
	EndIf		
Next nI

oGrid:GoLine(nLine)

If lRet .AND. nCont > 1  
	lRet	:= .F.
	Help( , , 'HELP', , OemToAnsi( STR0032 ), 1, 0 )//"Já existe um aviseo prévio cadastrado para este funcionário, um novo aviso prévio só poderá ser inserido quando os demais estiverem com os campos de cancelamento preenchidos."	 	
EndIf

If lRet .And. lIntTaf
	If oMdlRFY:IsFieldUpdated("RFY_DTCAP") .And. TAFGetStat( "S-2250", cChaveAvs ) ==  '-1'
		lRet := .F.
		Help( , , 'help','Dt.Cancel.' , OemToAnsi( STR0059 ), 1, 0 ) //"Não é possível realizar o cancelamento do registro pois o evento ainda não foi enviado ao RET..."
	EndIf
	If !(oMdlRFY:IsFieldUpdated("RFY_DTCAP")) .And. dDataBase > (oMdlRFY:GetValue('RFY_DTASVP') + 10)
		lRet := .F.
		Help( , , 'help','Entrega A.P.' , OemToAnsi( STR0056 ), 1, 0 	) //"Atenção: O envio do registro de Aviso Prévio deve ser em até '10 dias' da sua comunicação!"
	EndIf
	
	If (oMdlRFY:IsFieldUpdated("RFY_DTCAP")) .And.;
		(oMdlRFY:IsFieldUpdated("RFY_DTASVP") .Or. oMdlRFY:IsFieldUpdated("RFY_DTPJAV") .Or. oMdlRFY:IsFieldUpdated("RFY_TPAVIS") .Or. oMdlRFY:IsFieldUpdated("RFY_OBSAV"))
		lRet := .F.
		Help( , , 'help','Canc. A.P.' , OemToAnsi( STR0060), 1, 0 ) //"Não é possível realizar o cancelamento concomitantemente a uma alteração. Realize primeiro a alteração para depois cancelar o registro."
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGp925TdOk  ³ Autor ³ Emerson Campos        ³ Data ³ 29/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo ao Cadastro de Aviso prévio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fPosValGp925( oMdlRFY )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMdlRFY = Objeto do modelo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fGp925TdOk(aColsAux, lIntTaf)

Local lRet 		:= .F.
Local oModel	:= FWModelActive()
Local oMdlRFY	:= oModel:GetModel("RFYDETAIL")
Local lResc := .F.
Local cTrabVincu	:= "101|102|103|104|105|106|107|301|302|303|304|306" //Trabalhador com vinculo
Local aErros := {}
Local aTitle := {}
Local cTrabTaf := AllTrim(SRA->RA_CIC) + ";" + SRA->RA_CODUNIC
Local cChaveAvs := cTrabTaf + ";" + Dtos(oMdlRFY:GetValue("RFY_DTASVP"))
Local cCPF1:= ""

Private aTpAlt := {.F.,.F.,.F.}
Private cStatus := ""
Private cStat1 := ""	

cCPF1 := AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC)

Aadd(aTitle, OemToAnsi(STR0053)) //Log de ocorrências no TAF

If !oModel:GetModel("RFYDETAIL"):IsInserted()
	lResc := fResc()
Endif

if !lResc
	lRet := .T.
Endif

//S2250
If lRet .And. lIntTaf .and. SRA->RA_CATEFD $ cTrabVincu

	cStatus := TAFGetStat( "S-2200", cCPF1)
	cStat1 := TAFGetStat( "S-2100", cCPF1)
	fStatusTAF(@aTpAlt,cStatus,cStat1)


	If aTpAlt[3] // existe o 2200 2100 na base do TAF
		If oModel:GetOperation() <> 5
			fInt2250(oModel:GetOperation(),@aErros,oMdlRFY)
			If (Len(aErros) > 0) .And. MsgYesNo(OemToAnsi(STR0054)) //Visualizar o Log?
				lRet := .F.
				fMakeLog({aErros}, aTitle, Nil, Nil, , OemToAnsi(STR0055) , "M", "P",, .F.) //"Log de Ocorrencias - TAF"
			EndIf
		else
			fInt2250(oModel:GetOperation(),@aErros,oMdlRFY)
			If (Len(aErros) > 0) .And. MsgYesNo(OemToAnsi(STR0054)) //Visualizar o Log?
				lRet := .F.
				fMakeLog({aErros}, aTitle, Nil, Nil, , OemToAnsi(STR0055) , "M", "P",, .F.) //"Log de Ocorrencias - TAF"
			EndIf
		endif
	Else
		lRet := .F.
   		Help( , , 'HELP',"Integ. TAF" , OemToAnsi( STR0058 ), 1, 0 ) //Não será possível enviar o Aviso Prévio para o TAF pois o registro de Admissão ou Carga Inicial deste funcionário não foi enviado ao RET...
	EndIf
EndIf
If lRet .And. lIntTaf .and.  (Len(aErros) <= 0)
	fEFDMsg()
EndIf

Return(lRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RFYDTASVPVLD  ³ Autor ³ Emerson Campos   ³ Data ³11/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validação da data aviso prévio                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function RFYDTASVPVLD()
Local lRet 			:= .T.
Local lOk			:= .T.
local lAltera 		:= .F.
Local oModel 		:= FWModelActive()
Local dDtInAvPr 
Local dDatadem  
Local nAnosCasa
Local nAuxAnosCasa
Local nDiasAv
Local nDiasCum     	:= 0
Local nDiasInd		:= 0             
Local cTpAviso 		:= ""

If !oModel:GetModel("RFYDETAIL"):IsInserted()
	lAltera 		:= .T.
EndIf

If lRet
	If !Empty(oModel:GetValue( 'RFYDETAIL', 'RFY_TPAVIS' ))  
		cTpAviso := oModel:GetValue( 'RFYDETAIL', 'RFY_TPAVIS' )
		If oModel:GetValue( 'RFYDETAIL', 'RFY_TPAVIS' ) <> "3"
			// Se calcula o numero de dias do Aviso Proporcional para Pedido Demissao 
			If oModel:GetValue( 'RFYDETAIL', 'RFY_TPAVIS' ) $ '3*4' .AND. Type("cAvPropPDem" ) <> "U" 
				If cAvPropPDem == "N" 
					lOk	:= .F.
				EndIf
			EndIf
				
			dDtInAvPr		:= oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' ) //DaySum( M->RFY_DTASVP , 1 )	//A contagem do prazo inicia-se a partir do dia seguinte ao da comunicação. 

			if (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" )) == 0			
				dDatadem		:= DaySum( dDtInAvPr , 30 )  
			else
				dDatadem		:= DaySum( dDtInAvPr , (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" )) )    
			Endif
			
			nAnosCasa 		:= fAnosCasa( dDataDem , SRA->RA_ADMISSA )
			nAuxAnosCasa	:= 0                         
			if oModel:GetValue( 'RFYDETAIL', 'RFY_DIASAV') == 0  // primeira vez
				nDiasAv	:= fComplAvP(dDtInAvPr,dDatadem,nAnosCasa,cTpAviso,1,"S")	//fComplAvP atende ao mnemonico "nAnoAviPro"
			Else
				nDiasAv := oModel:GetValue( 'RFYDETAIL', 'RFY_DIASAV') 
			Endif

			lRet := ChkValDt(dDtInAvPr,SRA->RA_ADMISSA,"<",STR0020+" "+dtoc(SRA->RA_ADMISSA),.T.)//"Data do aviso prévio deve ser  superior a data de admissão. Funcionário admitido em:"
			
			nDiasCum := oModel:GetValue( 'RFYDETAIL', 'RFY_DAVCUM') 

			if nDiasCum > nDiasAv
				lRet := .F.
			Endif
			
			 
			If lRet 
					nDiasCum := oModel:GetValue( 'RFYDETAIL', 'RFY_DAVCUM')                                
					if nAnosCasa == 0 .and. nAuxAnosCasa ==0 
						If nDiasCum == 0 .or. lAltera
							nDiasCum:= (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" ))
							if nDiasCum == 0
								nDiasCum := 30
							Endif
						Endif
                    Endif
					//Logica para gerar automaticamente os numeros de dias de aviso previo e data projetada 
					While nAnosCasa <> nAuxAnosCasa  
						If nDiasAv >= 30 .AND. nDiasAv <= 90
							If nDiasCum == 0
								nDiasCum:= (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" ))
								if nDiasCum == 0
									nDiasCum := 30
								Endif
							Endif
							nAuxAnosCasa	:= nAnosCasa
							dDatadem		:= DaySum( dDtInAvPr , nDiasAv )    
							if (fDesc( "RCE", SRA->RA_SINDICA, "RCE_PRJAVT" )) == "1"
								dDatadem		:= DaySum( dDtInAvPr , nDiasCum ) 
							endif
      
							if oModel:GetValue( 'RFYDETAIL', 'RFY_DIASAV') == 0 .or. lAltera// primeira vez
								If !lOk
									nDiasAv	:= fComplAvP(dDtInAvPr,dDatadem,nAnosCasa,cTpAviso,2,"S")	//fComplAvP atende ao mnemonico "nAnoAviPro"
	                            else
	                            	nDiasAv	:= fComplAvP(dDtInAvPr,dDatadem,nAnosCasa,cTpAviso,1,"S")	//fComplAvP atende ao mnemonico "nAnoAviPro"
	                            Endif
							Else
								nDiasAv := oModel:GetValue( 'RFYDETAIL', 'RFY_DIASAV') 
							Endif
							//If lOk
								nDiasInd		:= (nDiasAv - nDiasCum)
							//Endif
						EndIf
						If nDiasAv > 90 .Or. nDiasAv < 30
							Exit
						EndIf 
					EndDo		
					oModel:SetValue( 'RFYDETAIL', 'RFY_DAVIND', nDiasInd  )
					oModel:SetValue( 'RFYDETAIL', 'RFY_DAVCUM', nDiasCum  )
					
					oModel:SetValue( 'RFYDETAIL', 'RFY_DIASAV', nDiasAv   )     
					oModel:LoadValue( 'RFYDETAIL', 'RFY_DIASAV', nDiasAv   )
				
				If nDiasCum > 0
					oModel:SetValue( 'RFYDETAIL', 'RFY_DTPJAV', DaySum( dDtInAvPr , nDiasCum )  )
				Else
					oModel:SetValue( 'RFYDETAIL', 'RFY_DTPJAV', DaySum( dDtInAvPr , nDiasAv )  )
		        Endif
			Endif
		Else
			dDtInAvPr := oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' )	
    		oModel:LoadValue( 'RFYDETAIL', 'RFY_DTPJAV', dDtInAvPr)
    		oModel:LoadValue( 'RFYDETAIL', 'RFY_DTPJAV', M->RFY_DTASVP)
		EndIf					
	Else
		Help( , , 'HELP', , OemToAnsi(STR0023), 1, 0 )//"Selecione o tipo de Aviso Prévio (Tp.Av.Prev.)!"
		lRet := .F.                                                                                           		
	EndIf
EndIf

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RFYDIASAVVLD  ³ Autor ³ Emerson Campos   ³ Data ³11/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validação dos dias de aviso prévio		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function RFYDIASAVVLD()
Local lRet 			:= .T.
Local oModel 		:= FWModelActive()
Local dDataDesl		:= CtoD ("//")        
Local nDias := 0
If !Empty(oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' ))
	If oModel:GetValue( 'RFYDETAIL', 'RFY_TPAVIS' ) <> "3"
		oModel:SetValue( 'RFYDETAIL', 'RFY_DTPJAV', DaySum( DaySum(oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' ), 1) , M->RFY_DIASAV )  )   
	Else
		dDataDesl:= oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' )
		oModel:SetValue( 'RFYDETAIL', 'RFY_DTPJAV', dDataDesl )
	EndIf                                                              
	nDias := (oModel:GetValue( 'RFYDETAIL', 'RFY_DAVCUM' )) 
	oModel:LoadValue( 'RFYDETAIL', 'RFY_DAVIND', 0 )
	oModel:SetValue( 'RFYDETAIL', 'RFY_DAVIND', (M->RFY_DIASAV - oModel:GetValue( 'RFYDETAIL', 'RFY_DAVCUM' ))  )
EndIf                           

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RFYDTPJAVVLD  ³ Autor ³ Emerson Campos   ³ Data ³11/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validação da data de projeção do aviso prévio  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function RFYDTPJAVVLD()
Local lRet		:= .T.
Local oModel 	:= FWModelActive()
lRet :=  ChkValDt(M->RFY_DTPJAV,oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP') ,"<=",STR0024,.T.)//"A data projetada do aviso deve ser superior a data do aviso prévio."    

Return lRet  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fTpAvPrevBox()³ Autor ³ Emerson Campos   ³ Data ³10/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para disponibilizar uma lista de opcoes dos motivos ³±±
±±³          ³ de aviso prévio                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fTpAvPrevBox()
Local cTitulo           := OemToAnsi("Tp.Av.Prev.") // ""Tp.Av.Prev.""
Local MvPar             := &(ReadVar())
Local MvParDef          := "" 
Local MvStrRet          := ""
Local lRet              := .T. 
Local l1Elem            := .F.  
Local nGrupo            := 0
Local aArea             := GetArea()

Private aOcor := {}

VAR_IXB := MvPar

aOcor := {;			
			OemToAnsi(STR0016),;		//"1=Aviso prévio trabalhado dado pelo empregador ao empregado, que optou pela redução de duas horas diárias [capit do art. 488 da CLT]"
			OemToAnsi(STR0017),;		//"2=Aviso prévio trabalhado dado pelo empregador ao empregado, que optou pela redução de dias corridos [parágrafo único do art. 488 da CLT]"
			OemToAnsi(STR0018),;		//"3=prévio dado pelo empregado (pedido de demissão), dispensado de seu cumprimento"
			OemToAnsi(STR0019),;		//"4=Aviso prévio dado pelo empregado (pedido de demissão), não dispensado de seu cumprimento, sob pena de desconto, pelo empregador, dos salários correspondentes ao prazo respectivo (§2º do art. 487 da CLT)"			
			OemToAnsi(STR0064) ;		//"5=Aviso prévio trabalhado dado pelo empregador rural ao empregado, com redução de um dia por semana (art. 15 da Lei 5889/73)."
	          }

MvParDef := "12345"

If f_Opcoes(@MvPar,cTitulo,aOcor,MvParDef,,,l1Elem)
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
±±³Funcao    ³ RFYTPAVVLD()  ³ Autor ³ Emerson Campos   ³ Data ³10/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validar o tipo de aviso prévio em um intervalo ³±±
±±³          ³ entre 1 e 4                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function RFYTPAVVLD()
Local lRet 		:= .T. 
Local oModel 	:= FWModelActive()

If Empty(oModel:GetValue( 'RFYDETAIL', 'RFY_TPCAP' )) 

	If !Empty(oModel:GetValue( 'RFYDETAIL', 'RFY_DTASVP' ))
	   	oModel:LoadValue( 'RFYDETAIL', 'RFY_DTASVP', cTod("//") )
		oModel:LoadValue( 'RFYDETAIL', 'RFY_DIASAV', 0 )
		oModel:LoadValue( 'RFYDETAIL', 'RFY_DAVCUM', 0 )
		oModel:LoadValue( 'RFYDETAIL', 'RFY_DAVIND', 0 )
		oModel:LoadValue( 'RFYDETAIL', 'RFY_DTPJAV', cTod("//") )
	EndIf


	
	If !M->RFY_TPAVIS $ "1*2*3*4*5"
		Help( , , 'HELP', , OemToAnsi(STR0050), 1, 0 )//"Ja existe rescisao para o funcionario!"
		lRet := .F.
	EndIf
	
	
Else
	Help( , , 'HELP', , OemToAnsi(STR0033), 1, 0 )//"O Campo Tipo de Aviso Prévio não pode ser alterado!"
	lRet := .F.	
EndIf


Return lRet 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fTpAvPrevBox()³ Autor ³ Emerson Campos   ³ Data ³26/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para disponibilizar uma lista de opcoes dos motivos ³±±
±±³          ³ de aviso prévio                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fTpCAPBox()
Local cTitulo           := OemToAnsi("Tp.Canc.Av.P") // "Tp.Canc.Av.P"
Local MvPar             := &(ReadVar())
Local MvParDef          := "" 
Local MvStrRet          := ""
Local lRet              := .T. 
Local l1Elem            := .F.  
Local nGrupo            := 0
Local aArea             := GetArea()

Private aOcor := {}

VAR_IXB := MvPar

aOcor := {;			
			OemToAnsi(STR0027),;		//"1=Reconsideração prevista no artigo 489 da CLT;"
			OemToAnsi(STR0028),;		//"2-Determinação Judicial;" 
			OemToAnsi(STR0029),;		//"3=Cumprimento de norma legal;" 
			OemToAnsi(STR0030) ;		//"9=Outros;"
	          }

MvParDef := "1239"

If f_Opcoes(@MvPar,cTitulo,aOcor,MvParDef,,,l1Elem)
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
±±³Funcao    ³ fRfyTpCAPVld()³ Autor ³ Emerson Campos   ³ Data ³26/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para validar o tipo de cancelamento do aviso prévio ³±±
±±³          ³ em um intervalo entre 1 e 3 + 9                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fRfyTpCAPVld()
Local lRet 		:= .T. 
Local oModel 	:= FWModelActive()

If !M->RFY_TPCAP $ "1*2*3*9"
	Help( , , 'HELP', , OemToAnsi(STR0026), 1, 0 )//"O tipo de cancelamento do aviso prévio selecionado é inválido!"
	lRet := .F.
EndIf

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fRfyDtCAP     ³ Autor ³ Emerson Campos   ³ Data ³26/07/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função p validação da data do cancelamento do aviso prévio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function fRfyDtCAP()
Local lRet		:= .T.
Local oModel 	:= FWModelActive()
Local oMdlRFY 	:= oModel:GetModel( 'RFYDETAIL' )
Local nLineAtu	:= oMdlRFY:GetLine()
Local aArea := ""

If !Empty(M->RFY_DTCAP)
	oMdlRFY:GoLine(nLineAtu) //Posiciona na linha atual
	
	
	If M->RFY_DTCAP <= FwfldGet("RFY_DTASVP")
		Help( , , 'HELP', , OemToAnsi(STR0031), 1, 0 ) //##"A data do cancelamento do aviso prévio deve ser igual ou superior a data do aviso prévio." 			   
		lRet := .F.
	ElseIf M->RFY_DTCAP >= FwfldGet("RFY_DTPJAV")
		Help( , , 'HELP', , OemToAnsi(STR0049), 1, 0 ) //##"A data do cancelamento do aviso prévio deve ser inferior a data de término do aviso prévio." 			   
		lRet := .F.	
	Endif
EndIf

Return lRet                                             

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Gp925VldFun   ³ Autor ³ Alessandro Santos³ Data ³11/04/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao p validacao inicial do Aviso Previo.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA925                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Function Gp925VldFun(oMdlRFY, aColsAux, lIntTaf)
Local aArea			:= GetArea()
Local aAreaRFY		:= RFY->(GetArea())
Local oModel		:= oMdlRFY:GetModel('RFYDETAIL')
Local lRet 			:= .T.
Local cTrabVincu	:= "101|102|103|104|105|106|107|301|302|303|304|306" //Trabalhador com vinculo

default  aColsAux:= {}
RFY->(dbSetOrder(1))

If SRA->RA_SITFOLH == "D" .And. oMdlRFY:GetOperation() <> 1  
	Help( , , 'HELP', , OemToAnsi(STR0047)+" "+OemToAnsi(STR0040), 1, 0 ) //##"Funcionário está demitido"##"Assim esta rotina não poderá ser utilizada."
	lRet := .F.
EndIf


If lRet 
	//Limpa array
	aColsAux := {}
	
	//Busca todas informacoes no grid e adiciona no array auxiliar
	//Nao necessario verificar se linha esta deletada nesse momento
	If oModel:GetOperation() == 4 //Opcao de alteracao
		If RFY->(MsSeek(xFilial("RFY") + SRA->RA_MAT))
			While RFY->(!EOF())	 .And. RFY->(RFY_FILIAL + RFY_MAT) == SRA->(RA_FILIAL + RA_MAT)
				If !Empty(RFY->RFY_DTCAP) //Verifica se Data de cancelamento contem informacoes 
					//Alimenta array auxiliar
					aAdd(aColsAux, {RFY->RFY_FILIAL,; 
									RFY->RFY_MAT,;
									RFY->RFY_DTCAP}) 										
				EndIf
				
				RFY->(dbSkip())
			EndDo
		EndIf
	EndIf
EndIf
   

RestArea(aAreaRFY)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HabilitCpo    ºAutor ³Leandro Drumond  º Data ³  28/08/13   º±±
±±º          ³     Reutilizado por:³Claudinei Soares º Data ³  15/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³WHEN dos campos de dias da RFY			                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function HabilitCpo(cExtru)
Local lRet 		:= .F.
Local cMyCod  	:= ""
Local oMdl     	:= FWModelActive()
Local oMyMdl01  := oMdl:GetModel(cExtru)

cMyCod := oMyMdl01:GetValue('RFY_TPAVIS')

lRet:= If(cMyCod <> "3", .T., .F.)
 
Return lRet                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtaCpoInt     ºAutor ³Leandro Drumond  º Data ³  28/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializador padrao          			                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


Static Function CtaCpoInt()
local nTot
	nTot := RFY->RFY_DIASAV - RFY->RFY_DAVCUM
Return nTot



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fResc         ºAutor ³Marcia Moura     º Data ³  28/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³habilita para edicao      			                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fResc()
Local lRet 		:= .F.
Local aArea     := GetArea()

	dbSelectArea("SRG")
	IF SRG->( MsSeek( ( SRA->RA_FILIAL + SRA->RA_MAT ) ) )
		Help( , , 'HELP', , OemToAnsi(STR0050), 1, 0 )//"O tipo de aviso prévio selecionado é inválido!"
		lRet := .T.
	Endif
	RestArea( aArea )
 
Return lRet                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustSX3      ºAutor ³Mariana Moraes   º Data ³  16/05/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o campo RFY_DIASAV para que não seja obrigatório     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustSX3()

Local aSaveArea 	:= GetArea()
Local aAreaSX3		:= SX3->(GetArea())

dbSelectArea("SX3")
dbSetOrder(2)

If SX3->(dbSeek("RFY_DIASAV"))
	If SX3->X3_OBRIGAT <> " "
		RECLOCK( "SX3", .F.)
		SX3->X3_OBRIGAT := " "
		SX3->( MsUnlock() )
	EndIf
	If SX3->X3_RESERV <> "Æ€"
		RECLOCK( "SX3", .F.)
		SX3->X3_RESERV := "Æ€"
		SX3->( MsUnlock() )
	EndIf
EndIf

RestArea(aAreaSX3)
RestArea(aSaveArea)

Return