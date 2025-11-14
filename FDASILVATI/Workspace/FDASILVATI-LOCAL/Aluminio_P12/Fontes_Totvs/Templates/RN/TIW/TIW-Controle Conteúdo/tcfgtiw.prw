/*----------------------------------------------------------------------------*/
// Declara Includes, Comandos e Defines
#include "APWizard.ch"
#include "Protheus.ch"
#include "tbiconn.ch"


#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

// Posicoes do Array utilizado para a montagem do Tree
#Define ScPai        1
#Define ScCargo      2
#Define ScDesc       3
#Define ScResOpened  4
#Define ScResClosed  5
#Define SnNivel      6
#Define SaPergs      7
#Define SnRecnoLDR   8

#Define ScArqBefore '\VER710\TIW\TIWAPPLY.PRW'

// Posicoes do Array de Aceleradores
#Define SnTIW        1
#Define SnPais       2
#Define SnSegmen     3
#Define SnVersao     4
#Define SnGN         5
#Define SnModulo     6
#Define SnClasse     7
#Define SnAcelerador 8

#Define SnMaxNivel 8


// constantes utilizadas pela getdados
#define GD_INSERT	1
#define GD_UPDATE	2
#define GD_DELETE	4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTCfgTIW   บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Este programa fara a dos arquivos para Download.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TCfgTIW(cUsr)

Local	oWizard
Local	cText
Local	oPanel
Local	nI 			:= 0
Local	lRet		:= .F.
Local	cLicense	:= ""
Local	lAccept		:= .F.
Local	cTxRadio	:= ""

Private	lFuncIn		:= .F.

Private	oRadio1

Private cTecnico	:= ""
Private cNomeTec	:= ""
Private cMailTec	:= ""

// Valida o usuario pelo codigo do SenhaP
If Empty(cUsr)
	lFuncIn		:= .T.
	cUsr		:= AllTRim(Substr(cUsuario,7,15))
Else
	// Busca Informacoes do tecnico que esta baixando os Aceleradores
	If !( cUsr == "00000000" )
		aRet   := {}
		cArq   := '\DADOS\EMP00\SA9000'
		cAlias := 'SA9'
		nOrd   := 6
		cChave := '  ' + cUsr
		aRet   := TIWSeek(cArq,cAlias,nOrd,cChave,NIL)
		If aRet[1]
			nPos := AScan(aRet,{|x,y| Upper(AllTrim(x[1]))=="A9_TECNICO" },2 )
			cTecnico := aRet[nPos][2]
			nPos := AScan(aRet,{|x,y| Upper(AllTrim(x[1]))=="A9_NOME" },2 )
			cNomeTec := aRet[nPos][2]
			nPos := AScan(aRet,{|x,y| Upper(AllTrim(x[1]))=="A9_EMAIL" },2 )
			cMailTec := aRet[nPos][2]			
		Else
			MsgStop('Tecnico nใo autorizado!!!')
			Return
		EndIf
	Else
		Return
	EndIf
EndIf

DEFINE FONT oMyFont	 NAME 'Arial' SIZE 008,013 BOLD //WEIGHT -12 BOLD 
DEFINE FONT oFontSay SIZE 4,7 

Private oOk     := LoadBitMap(GetResources(), "LBOK")        	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo     := LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oNever  := LoadBitMap(GetResources(), "DISABLE")		// Bitmap utilizado no Lisbox  (Desabilitado)
Private aCoord  := {}
Private aTree   := {}
Private cUsrTIW := cUsr
Private aSelecao   := {}

cText  := 	'O Acelerador de Implanta็ใo Microsiga ้ uma ferramenta que foi desenvolvida ' + ; 
			'para diminuir o tempo de implanta็ใo do Advanced Protheus. ' + CHR(13) + ;
			'Atrav้s dele, voc๊ terแ acesso a bases de conhecimento, funcionalidades, ' + ;
			'programas, utilitแrios, documentos, fun็๕es, processos enfim, todas as ' + ; 
			'ferramentas necessแrias para diminuir o tempo, e garantir uma qualidade ' + ;
			'ainda maior na implanta็ใo do Advanced Protheus.' + CHR(13) + CHR(13) + ;
			'Este Wizard irแ guiแ-lo durante os pr๓ximos passos para que voc๊ possa obter maior ' + ;
			'proveito das informa็๕es aqui disponํveis.'


// Cria Objeto Wizard
DEFINE WIZARD oWizard TITLE 'Acelerador de Implanta็ใo Microsiga' ;
HEADER 'Wizard de configura็ใo do Acelerador' ;
MESSAGE 'Leia atentamente as instru็๕es a seguir' TEXT cText ;
NEXT {|| .T.} FINISH {|| .T.} PANEL ;
COORD {000,000,470,700}


// Painel de Licenca
CREATE PANEL oWizard HEADER 'AVISO IMPORTANTE' MESSAGE 'Leia atentamente as explica็๕es a seguir.';
BACK {|| .T.} NEXT {|| lAccept } FINISH {|| .T.} PANEL
oPanel := oWizard:GetPanel(2)
oSavFont := oPanel:oFont
oPanel:oFont := oMyFont
cLicense  := 'Aten็ใo !!!' + Chr(13) + Chr(10) + Chr(13) + Chr(10) + ;
				'O Objetivo maior do Template de Implanta็ใo ้ disponibilizar a toda equipe t้cnica da Microsiga um conjunto de ferramentas, bases de dados, documentos auxiliares etc... Para que sejam utilizados durante o processo de implanta็ใo, reduzindo as horas gastas com funcionalidades e trabalhos repetitivos que sใo necessแrios em toda implanta็ใo. '  + Chr(13) + Chr(10) + Chr(13) + Chr(10) + ;
				'Apesar do trabalho realizado internamente de anแlise, cria็ใo e valida็ใo de conte๚do, sabe-se que cada implanta็ใo que cada cliente possui caracterํsticas diferentes, mesmo sendo de segmentos iguais. Portanto, ้ muito importante que se fa็a uma valida็ใo completa do conte๚do instalado pelo TIW, verificando assim sua aplicabilidade e funcionalidades em cada utiliza็ใo. ' + Chr(13) + Chr(10) + Chr(13) + Chr(10) + ;
				'Estaremos trabalhando sempre com o objetivo de disponibilizar mais ferramentas e aumentar o conte๚do desta ferramenta, e para isto, contamos com o apoio de todos, enviando suas opini๕es e feedback para o e-mail: templates@microsiga.com.br '

oLicense := TMultiGet():New( 005, 005, { | u | If( PCount() == 0, cLicense, cLicense := u ) },;
     oPanel, 200, 200, , .T.,;
     , , , .T.,;
     , , , ,;
     , .T., ,;
     , ,;
     , )
oLicense:nHeight   := oPanel:nHeight - 60
oLicense:nWidth    := oPanel:nWidth  - 20
oLicense:lWordWrap := .T.

oAccept := TCheckBox():New( 000, 000, 'Aceito os termos acima',;
     { | u | If( PCount() == 0, lAccept, lAccept := u ) }, oPanel, 100, 015, ,;
     , , , , ,;
     , .T., , ,  )

oAccept:nTop  := oLicense:nHeight + 10
oAccept:nLeft := oLicense:nWidth  - 200
				 

// Painel de escolha Upload/Download

CREATE PANEL oWizard HEADER 'Escolha a op็ใo desejada' MESSAGE 'Escolha a op็ใo desejada.';
BACK {|| .T.} NEXT {|| Iif( _nOpcao==1, (nRet := TIWUpload(oWizard) , Iif( _nOpcao == 2, IIf(nRet==2,.T.,IIF(nRet==1,.F.,EVAL(oWizard:oCancel:bAction))) , (.F.) )),_nOpcao==2 ) } FINISH {|| .T.} PANEL
oPanel := oWizard:GetPanel(3)
oSavFont := oPanel:oFont
oPanel:oFont := oMyFont

oRadio1 := TRADMENU():Create(oPanel)
oRadio1:cName			:= "oRadio1"
oRadio1:cCaption		:= "oRadio1"
oRadio1:nLeft			:= 005
oRadio1:nTop			:= 005
oRadio1:nWidth			:= 185
oRadio1:nHeight			:= 51
oRadio1:lShowHint		:= .F.
oRadio1:lReadOnly		:= .F.
oRadio1:Align			:= 0
oRadio1:cVariable		:= "_nOpcao"
oRadio1:bSetGet			:= {|u| If(PCount()>0,_nOpcao:=u,_nOpcao) }
oRadio1:lVisibleControl	:= .T.
oRadio1:nOption			:= 0
oRadio1:aItems			:= {"UpLoad","Download"}

cTxRadio := "Escolha uma op็ใo."+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)
cTxRadio += "Na op็ใo, Up Load, serแ incluso um acelerador de responsabilidade do usuแrio, sendo que o mesmo poderแ "
cTxRadio += "ser adicionado na forma de um pacote (ZIP ou ARJ) ou devidamente documentado e de forma funcional, o que facilitaria "
cTxRadio += "o trabalho de analise e homologa็ใo do mesmo por nossa equipe. Lembrando que a matrํcula do analista que incluir "
cTxRadio += "acelerador ficara registrada em nosso sistema."+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)
cTxRadio += "Na op็ใo DownLoad, serแ permitido ao analista baixar um acelerador desde que o mesmo esteja disponํvel "
cTxRadio += "de acordo com os filtros estipulados como: Paํs, Versใo, Segmento e apenas Homologados. "
cTxRadio += "Alertamos que tamb้m nesta op็ใo serแ registrada a matrํcula e c๓digo do cliente onde o acelerador "
cTxRadio += "serแ utilizado."+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)
oTxRadio := TMultiGet():New( 005, 80, { | u | If( PCount() == 0, cTxRadio, cTxRadio := u ) },;
     oPanel, 200, 195, , .T.,;
     , , , .T.,;
     , , , ,;
     , .T., ,;
     , ,;
     , )
oTxRadio:nHeight   := oPanel:nHeight - 20
oTxRadio:nWidth    := (oPanel:nWidth)/2 + 160
oTxRadio:lReadOnly := .T.
oTxRadio:lWordWrap := .T.


// Painel de Dados do Projeto

CREATE PANEL oWizard HEADER 'Dados do Projeto' MESSAGE 'Informe as caracterํsticas do Projeto';
BACK {|| .T. } NEXT {|| TIWVldPrj(@oWizard)  } FINISH {|| .T.} EXEC {|| .T. } PANEL
oPanel := oWizard:GetPanel(4)

LDV->(DbSeek("||"))

// Monta Enchoice com os dados do Cliente/Projeto
RegToMemory('LDV')
lRefresh := .T.
oEnchPrj := MSMGet():New('LDV',,3,,,,,{0,0,(oPanel:nHeight/2)-1,(oPanel:nWidth/2)-1},,,,,,oPanel,,,,,,.T.,,,)

// Panel de Itens Selecionados
CREATE PANEL oWizard HEADER 'Itens Selecionados' MESSAGE 'Verifique se os itens selecionados estใo corretos';
BACK {|| nRet := ExpTIW(oWizard,,M->LDV_CODPAI,M->LDV_ATIVID,M->LDV_Versao,,,), IIf(nRet==1,.T.,IIF(nRet==2,.F.,EVAL(oWizard:oCancel:bAction))) } NEXT {|| If(CountFiles(oLbxSel) > 0,LbxRefresh(@oLbxSel,aSelecao),.F.) } FINISH {|| .T. } EXEC {|| .T. } PANEL
oPanel := oWizard:GetPanel(5)

// Busca caracteristicas dos campos do LDP para montar o ListBox
aCposSel:= {'LDP_CODIGO','LDP_CLASSE','LDP_DESCRI'}
aOpcao  := { {'Op็เo','cOpcao','@! ',30,,,,'C',,,'cOpcao'} }
aRet    := LocxHead("LDP",.T.,aCposSel,,aOpcao,,.F.)
aHead   := aRet[1]
aCab    := aRet[3]
aTam    := aRet[4]

aTam[3]:= 125

If Len(aSelecao) = 0
	AAdd(aSelecao,{0,"","","","",""})
EndIf

// Monta ListBox contendo os Itens Selecionados
oLbxSel := TwBrowse():New(000,000,000,000,,aCab,aTam,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

oLbxSel:nTop     := 001
oLbxSel:nHeight  := __DlgHeight(oPanel)*2
oLbxSel:nWidth   := __DlgWidth(oPanel)*2
oLbxSel:lColDrag := .T.
oLbxSel:nFreeze  := 1
oLbxSel:SetArray(aSelecao)
// Bloco a ser executado no duploclick no Listbox
bSel := {|| { IIf(oLbxSel:aArray[oLbxSel:nAt][1] > 0,oOk,IIf(oLbxSel:aArray[oLbxSel:nAt][1]<0,oNo,oNever)),oLbxSel:aArray[oLbxSel:nAt][2],oLbxSel:aArray[oLbxSel:nAt][3],oLbxSel:aArray[oLbxSel:nAt][4],oLbxSel:aArray[oLbxSel:nAt][5] } }
oLbxSel:bLine      := bSel
oLbxSel:bLDblClick :={ || ChgMarkLb(olBxSel,aSelecao,{|| .T. }) }

// Gera็ใo
CREATE PANEL oWizard HEADER 'Download' MESSAGE "Clique em 'Finalizar' para gerar e baixar o arquivo.";
BACK {|| .T. } NEXT {|| .T. } FINISH {|| PrepFiles(oLbxSel) } EXEC {|| PutMsgTxt("Clique em 'Finalizar' para gerar e baixar o arquivo.",.T.,.T.),.T. } PANEL
oPanel := oWizard:GetPanel(6)

cGera := ""
oGera := TMultiGet():New( 005, 005, { | u | If( PCount() == 0, cGera, cGera := u ) },;
     oPanel, 200, 200, , .T.,;
     , , , .T.,;
     , , , ,;
     , .T., ,;
     , ,;
     , )
oGera:oFont := oMyFont
oGera:nHeight   := oPanel:nHeight - 60
oGera:nWidth    := oPanel:nWidth  - 20
oGera:lWordWrap := .T.

DbSelectArea("SX2")

ACTIVATE WIZARD oWizard CENTER

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณExpTIW    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de navegacao pelos Aceleradores.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExpTIW(oWzd,nNivel,cPais,cSegmen,cVersao,cModulo,cClasse,cCodigo)
Local oDlgExp       := NIL
Local oBack         := NIL
Local oNext         := NIL
Local oCancel       := NIL
Local nRet          := 0
Local oExplorer		:= NIL
Local aHeadLDM		:= {}
Local aPanel        := Array(SnMaxNivel)
Local nTop          := 0
Local nLeft         := 0
// Bloco de codigo a ser executado pelos botoes.
// nRet eh a variavel que vai definir a acao no Wizard, no retorno.
Local bButtonAction := { |x| nRet := x, ;
						oDlgExp:ReadClientCoors(),;
						oWzd:oDlg:nTop      := oDlgExp:nTop, ;
						oWzd:oDlg:nLeft     := oDlgExp:nLeft, ;
						oWzd:oDlg:nWidth    := oDlgExp:nWidth, ;
						oWzd:oDlg:nHeight   := oDlgExp:nHeight, ;
						oWzd:oDlg:cTitle    := oDlgExp:cTitle, ;
						oWzd:oDlg:nStyle    := oDlgExp:nStyle, ;
						oWzd:oDlg:Show(), ;
						LbxRefresh(@oLbxSel,aSelecao),oDlgExp:End() }

Private aColsLDM	:= {}
Private aSayPerg    := {}
Private aGetPerg    := {}
Private aLbx        := Array(SnMaxNivel)

DEFAULT nNivel  := 5
DEFAULT cPais   := ""
DEFAULT cSegmen := ""
DEFAULT cVersao := ""
DEFAULT cModulo := ""
DEFAULT cClasse := ""
DEFAULT cCodigo := ""

// Pega informacoes dos acelecadores, pois o Explorer pode ser montado em varios niveis.
cPais   := Left(cPais   + Space(Len(LDR->LDR_PAIS))  , Len(LDR->LDR_PAIS))
cSegmen := Left(Left(cSegmen,2) + Space(Len(LDR->LDR_SEGMEN)), Len(LDR->LDR_SEGMEN))
cVersao := Left(cVersao + Space(Len(LDR->LDR_VERSAO)), Len(LDR->LDR_VERSAO))

DEFINE MSDIALOG oDlgExp FROM 000,000 TO 400,600 TITLE "" PIXEL

// Le informacoes da Dialog do Wizard, para poder criar a tela do Explorer com as Mesmas caracterํsticas.
oWzd:oDlg:ReadClientCoors()
oDlgExp:nTop     := oWzd:oDlg:nTop
oDlgExp:nLeft    := oWzd:oDlg:nLeft
oDlgExp:nWidth   := oWzd:oDlg:nWidth
oDlgExp:nHeight  := oWzd:oDlg:nHeight-60
oDlgExp:cTitle   := oWzd:oDlg:cTitle
oDlgExp:nStyle   := oWzd:oDlg:nStyle

nTop  := (oWzd:oMPanel[1]:nTop + oWzd:oMPanel[1]:nHeight + 12)/2
nLeft := (oWzd:oDlg:nWidth/2) - 180

@ nTop, -10 TO nTop + 1,oDlgExp:nWidth OF oDlgExp PIXEL

@ 000, 000 BUTTON oBack	PROMPT '<< &Voltar'		SIZE 040, 013 OF oDlgExp PIXEL
@ 000, 000 BUTTON oNext	PROMPT '&Avan็ar >>'	SIZE 040, 013 OF oDlgExp PIXEL
@ 000, 000 BUTTON oCancel PROMPT '&Cancelar'	SIZE 040, 013 OF oDlgExp PIXEL 

oBack:nTop     := oWzd:oBack:nTop
oBack:nLeft    := oWzd:oBack:nLeft
oBack:nStyle   := oWzd:oBack:nStyle
oBack:nWidth   := oWzd:oBack:nWidth
oBack:nHeight  := oWzd:oBack:nHeight
oBack:bAction  := {|| Eval(bButtonAction,1) }

oNext:nTop     := oWzd:oNext:nTop
oNext:nLeft    := oWzd:oNext:nLeft
oNext:nStyle   := oWzd:oNext:nStyle
oNext:nWidth   := oWzd:oNext:nWidth
oNext:nHeight  := oWzd:oNext:nHeight
oNext:bAction  := {|| Eval(bButtonAction,2) }

oCancel:nTop   := oWzd:oCancel:nTop
oCancel:nLeft  := oWzd:oCancel:nLeft
oCancel:nStyle := oWzd:oCancel:nStyle
oCancel:nWidth := oWzd:oCancel:nWidth
oCancel:nHeight:= oWzd:oCancel:nHeight
oCancel:bAction:= {|| Eval(bButtonAction,3) }

oExplorer:=MsExplorer():New("Explorer",50,1,000,000,,,,,,,,oDlgExp)
oExplorer:oTree:bValid := {|cPromAtu,cCargAtu,cPromFut,cCargFut| TIWTreeChange(@oExplorer,cCargFut,@aPanel,nNivel,@aLbx)}

oExplorer:DefaultBar()
oExplorer:AddSearchButton({|cSearch,lSCase,lSWord| ApSearch(cSearch,lSCase,lSWord)})

nPanel   := oExplorer:NewPanel()
oExplorer:AddButton(nPanel,"CARMAIS" , "Adicionar este item...", {|| CarAdd(@oExplorer,oExplorer:oTree:GetCargo() ) },,{|| RetNivel(oExplorer:oTree:GetCargo()) == 8 .And. !IsSelected( @oExplorer,oExplorer:oTree:GetCargo() ) })
oExplorer:AddButton(nPanel,"CARMENOS", "Remover este item...", {|| CarRemove(@oExplorer,oExplorer:oTree:GetCargo() ) },,{|| RetNivel(oExplorer:oTree:GetCargo()) == 8 .And. IsSelected( @oExplorer,oExplorer:oTree:GetCargo() ) })
oExplorer:AddButton(nPanel,"CARNEW"  , "Limpar sele็๕es...", {|| If(CarReset(),Processa({|| aTree := MontaNodes(cPais,cSegmen,cVersao,cModulo,cClasse,cCodigo) } ),),TIWTreeChange(@oExplorer,oExplorer:oTree:GetCargo(),@aPanel,nNivel,@aLbx) },,{|| .T. })
oExplorer:AddButton(nPanel,"CARSEE"  , "Visualizar itens selecionados...", {|| CarSee() },,{|| .T. })

oExplorer:aTButton[1][1]:Disable()
oExplorer:aTButton[1][2]:Disable()

// Verifica se o Array do Tree esta vazio, se sim, faz a carga.
If Empty(aTree)
	Processa({|| aTree := MontaNodes(cPais,cSegmen,cVersao,cModulo,cClasse,cCodigo) } )
EndIf

// Carrega o Tree com as informacoes dos Acelecadores
Processa( {|| ProcRegua(Len(aTree),"Atualizando Estrutura de Dados..."), CarregaTree(oExplorer:oTree,,nNivel) } )

// Cria Paineis para detalhes
For nI := nNivel To Len(aPanel)
	aPanel[nI] := oExplorer:GetPanel( oExplorer:NewPanel() )
	aPanel[nI]:Hide()
Next nI
//---------- TIW(Mostra lista de Paises) ---------------------
If nNivel <= SnTIW
	LoadLbx(@oExplorer,@aLbx[SnTIW],@aPanel[SnTIW],"aLbx[" + AllTrim(Str(SnTIW)) + "]",SnPais,'||')
EndIf

//---------- Paises(Mostra lista de Segmentos) ---------------------
If nNivel <= SnPais
	LoadLbx(@oExplorer,@aLbx[SnPais],@aPanel[SnPais],"aLbx[" + AllTrim(Str(SnPais)) + "]",SnSegmen,'||')
EndIf

//---------- Segmentos(Mostra lista de Versoes) ---------------------
If nNivel <= SnSegmen
	LoadLbx(@oExplorer,@aLbx[SnSegmen],@aPanel[SnSegmen],"aLbx[" + AllTrim(Str(SnSegmen)) + "]",SnVersao,'||')
EndIf

//---------- Versoes(Mostra lista de GN) ---------------------
If nNivel <= SnVersao
	LoadLbx(@oExplorer,@aLbx[SnVersao],@aPanel[SnVersao],"aLbx[" + AllTrim(Str(SnVersao)) + "]",SnGN,'||')
EndIf

//---------- Gestao de Negocio(Mostra lista de Modulos) ---------------------
If nNivel <= SnGN
//	LoadLbx(@oExplorer,@aLbx[SnGN],@aPanel[SnGN],"aLbx[" + AllTrim(Str(SnGN)) + "]",SnModulo,'||')
EndIf

//---------- Modulos(Processos/Perguntas) ---------------------
If nNivel <= SnModulo
	oSbxModulo  := TScrollBox():New(aPanel[SnModulo],,000,(aPanel[SnModulo]:nHeight/2)-1,(aPanel[SnModulo]:nWidth/2) - 1,.T.,.T.,.T.)
EndIf
//---------- Classes(Mostra lista de aceleradores) ---------------------
If nNivel <= SnClasse
	LoadLbx(@oExplorer,@aLbx[SnClasse],@aPanel[SnClasse],"aLbx[" + AllTrim(Str(SnClasse)) + "]",SnAcelerador,'||')
EndIf
//---------- Aceleradores ---------------------
If nNivel <= SnAcelerador
	INCLUI := .F.
	RegToMemory('LDP',.F.)
	oEnchAcelerador := MSMGet():New('LDP',LDP->(Recno()),1,,,,,{0,0,(aPanel[SnAcelerador]:nHeight/4)-1,(aPanel[SnAcelerador]:nWidth/2)-1},,,,,,aPanel[SnAcelerador],,,,,,.T.,,,)
	LoadItens(@aLbx[SnAcelerador],@aPanel[SnAcelerador],"aLbx[" + AllTrim(Str(SnAcelerador)) + "]",'||')
EndIf

oExplorer:Activate()
oDlgExp:nHeight+=60
oWzd:oDlg:Hide()
TIWTreeChange(@oExplorer,oExplorer:oTree:GetCargo(),@aPanel,nNivel,@aLbx)
oDlgExp:Activate()                                                      

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaTreeบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao Recursiva para carga do tree.                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CarregaTree(oTree,aNode,nNivel)
Local nI := 0
Local nPosFilho := 0

Default nNivel := 5
Default aNode := aTree[1]

// Busca o Node na Arvore
nPosFilho := AScan(aTree,{|x| ValType(x)=="A" .And. x[ScPai] == aNode[ScCargo] })

// Se nao encontrou filho, eh porque eh o ultimo nivel
If nPosFilho == 0
	If aNode[SnNivel] >= nNivel
		oTree:AddTreeItem(Left(aNode[ScDesc]+Space(55),55),"FOLDER5","FOLDER6",Left(aNode[ScCargo]+Space(55),55))
	EndIf
Else
	// Se encontrou filhos, cria como pai e executa a rotina nmovamente, para busca dos "Netos"
	If aNode[SnNivel] >= nNivel
		oTree:AddTree(Left(aNode[ScDesc]+Space(55),55),.T.,"FOLDER5","FOLDER6",,,Left(aNode[ScCargo]+Space(55),55))
	EndIf
	nI := nPosFilho
	// Repete procedimento para cada um dos filhos
	While nI<=Len(aTree) .And. aNode[ScCargo] == aTree[nI][ScPai]
		CarregaTree(oTree,aTree[nI],nNivel)
        nI++
	EndDo
	If aNode[SnNivel] >= nNivel
		oTree:EndTree()
	EndIf
EndIf
IncProc()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTreeChangeบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao disparada a cada vez que o usuario muda de posicao  บฑฑ
ฑฑบ          ณ no obejeto Tree. Essa funcao monta os paineis de acordo    บฑฑ
ฑฑบ          ณ com a nova selecao.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TIWTreeChange(oExplorer,cCargFut,aPanel,nNivel,aLbx)
Local nPos   := AScan(aTree,{|x| ValType(x)=="A" .And. Upper(AllTrim(x[ScCargo])) == Upper(AllTrim(cCargFut)) })
Local nPanel := 0
Local aPergs := {}
Local nTop   := 8

If nPos <= 0
	Return .F.
EndIf

nPanel := aTree[nPos][SnNivel]

If nPanel < nNivel
	Return .F.
EndIf

// Desabilita botoes CarMAis e CarMenos
oExplorer:aTButton[1][1]:Disable()
oExplorer:aTButton[1][2]:Disable()

Do Case 
	Case nPanel == SnTIW
		//---------- TIW(Mostra lista de Paises) ---------------------
		LoadLbx(@oExplorer,@aLbx[SnTIW],@aPanel[SnTIW],"aLbx[" + Alltrim(Str(SnTIW)) + "]",SnPais,aTree[nPos][ScCargo])
		aLbx[SnTIW]:Refresh()

	Case nPanel == SnPais
		//---------- Paises(Mostra lista de Segmentos) ---------------------
		LoadLbx(@oExplorer,@aLbx[SnPais],@aPanel[SnPais],"aLbx[" + AllTrim(Str(SnPais)) + "]",SnSegmen,aTree[nPos][ScCargo])
		aLbx[SnPais]:Refresh()

	Case nPanel == SnSegmen
		//---------- Segmentos(Mostra lista de Versoes) ---------------------
		LoadLbx(@oExplorer,@aLbx[SnSegmen],@aPanel[SnSegmen],"aLbx[" + AllTrim(Str(SnSegmen)) + "]",SnVersao,aTree[nPos][ScCargo])
		aLbx[SnSegmen]:Refresh()

	Case nPanel == SnVersao
		//---------- Versoes(Mostra lista de GN) ---------------------
		LoadLbx(@oExplorer,@aLbx[SnVersao],@aPanel[SnVersao],"aLbx[" + AllTrim(Str(SnVersao)) + "]",SnGN,aTree[nPos][ScCargo])
		aLbx[SnVersao]:Refresh()

	Case nPanel == SnGN
		//---------- Gestoes(Mostra lista de Modulos) ---------------------
//		LoadLbx(@oExplorer,@aLbx[SnGN],@aPanel[SnGN],"aLbx[" + AllTrim(Str(SnGN)) + "]",SnModulo,aTree[nPos][ScCargo])
//		aLbx[SnGN]:Refresh()

	Case nPanel == SnModulo
		aPergs     := RetPergs(aTree[nPos][ScCargo])
		For nI := 1 To Len(aPergs)
			// Monta perguntas dos processos parametrizaveis.
			If Len(aGetPerg) < nI
				oSay :=TSay():New( nTop+1, 8, {|| Space(Len(LDP->LDP_DESCRI)) } ,oSbxModulo,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
				oSay:oFont := oFontSay
				oGet:= TComboBox():New( nTop,185,,{'1=Nใo Utiliza','2=Utiliza'}, 60, 10, oSbxModulo,,,,,,.T.,,, .F.,)
				oGet:bChange := {|oGet| TiwChgPerg(oGet,@oExplorer) }
				oGet:oFont := oFontSay
				AAdd(aSayPerg,oSay)
				AAdd(aGetPerg,oGet)
			EndIf
			aSayPerg[nI]:cCaption := aPergs[nI][2][1]
			nSize := 0
			aGetPerg[nI]:aItems   := AClone(aPergs[nI][2][2])
			aGetPerg[nI]:cVariable:= "aTree[" + AllTrim(Str(aPergs[nI][1])) + "][" + AllTrim(Str(SaPergs)) + "][3]"
			aGetPerg[nI]:bSetGet := &("{ | u | If( PCount() == 0, " + aGetPerg[nI]:cVariable + "," + aGetPerg[nI]:cVariable + ":= u ) }")
			aGetPerg[nI]:CARGO := aPergs[nI][3]
			aGetPerg[nI]:Show()
			aSayPerg[nI]:Show()
			aGetPerg[nI]:Refresh()
			nTop+=12
		Next nI
		If Len(aGetPerg) > Len(aPergs)
			For nI := Len(aPergs)+1 to Len(aGetPerg)
				aSayPerg[nI]:Hide()
				aGetPerg[nI]:Hide()
			Next nI
		EndIf
				
	Case nPanel == SnClasse  // Classe
		LoadLbx(@oExplorer,@aLbx[SnClasse],@aPanel[SnClasse],"aLbx[" + AllTrim(Str(SnClasse)) + "]",SnAcelerador,aTree[nPos][ScCargo])
		aLbx[SnClasse]:Refresh()

	Case nPanel == SnAcelerador // Acelerador
		LDR->(DbGoto(aTree[nPos][SnRecnoLDR]))
		LDP->(DbSeek(xFilial() + LDR->LDR_CODIGO))
		INCLUI := .F.
		RegToMemory('LDP',.F.)
		oEnchAcelerador:Refresh()
		LoadItens(@aLbx[SnAcelerador],@aPanel[SnAcelerador],"aLbx[" + AllTrim(Str(SnAcelerador)) + "]",LDR->LDR_CODIGO)
		aLbx[SnAcelerador]:Refresh()
		nPosSel := AScan(aSelecao,{|x,y| x[2] == LDP->LDP_CODIGO} )
		If nPosSel > 0
			oExplorer:aTButton[1][1]:Disable()
			oExplorer:aTButton[1][2]:Enable()
		Else	
			oExplorer:aTButton[1][1]:Enable()
			oExplorer:aTButton[1][2]:Disable()
		EndIf
EndCase

AEval(aPanel, { |x,y| If(ValType(x)=="O",If(y == nPanel, x:Show(), x:Hide() ),) } )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetFilhos บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna todos os filhos de um determinado ponto do Tree    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetFilhos(cChave,nNivel)
Local nI := 0
Local nPosFilho := 0
Local aLin := {}

DEFAULT cChave := xFilial("LDR")

nPosFilho := AScan(aTree,{|x| ValType(x)=="A" .And. x[ScPai] == cChave })

If nPosFilho > 0
	nI := nPosFilho
	While nI <= Len(aTree) .And. aTree[nI][ScPai]==cChave
		If aTree[nI][SnNivel] == nNivel
			AAdd(aLin,{aTree[nI][ScDesc],aTree[nI][ScCargo]})
		EndIf
		nI++
	EndDo
EndIf
If Len(aLin) = 0
	aLin := {{Space(10),NIL}}
EndIf
Return AClone(aLin)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLoadItens บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega listbox, de acordo com o Nivel, com os seus filhos บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LoadItens(oLbx,oPanel,cNome,cCodigo)
Local aRet    := LocxHead("LDQ",.F.)
Local aHead   := aRet[1]
Local aCab    := aRet[3]
Local aTam    := aRet[4]
Local aLin    := {}
Local nI      := 0

If LDQ->(MSSeek(xFilial()+cCodigo))
	While !LDQ->(EOF()) .And. xFilial("LDQ")+cCodigo == LDQ->LDQ_FILIAL+LDQ->LDQ_CODIGO
		AAdd(aLin,Array(Len(aHead)+1))
		For nI := 1 To Len(aHead)
			If Trim(aHead[nI][10]) != "V"
				aLin[Len(aLin)][nI] := LDQ->( &( aHead[nI][2] ) )
			Else
				aLin[Len(aLin)][nI] := CriaVar(aHead[nI][2])
			EndIf
		Next nI
		aLin[Len(aLin)][nI] := .F.
		LDQ->(DbSkip())
	EndDo
EndIf

If Len(aLin) == 0
	AAdd(aLin,Array(Len(aHead)+1))
	For nI := 1 To Len(aHead)
		aLin[Len(aLin)][nI] := CriaVar(aHead[nI][2])
	Next nI
	aLin[Len(aLin)][nI] := .F.
EndIf

nTop	:= (__DlgHeight(oPanel) / 2) + 2
nLeft	:= 1
nBottom	:= __DlgHeight(oPanel)
nRight	:= __DlgWidth(oPanel)

//Se nใo for passada a GetDados, cria.
Default oLbx := MsNewGetDados():New(nTop,nLeft,nBottom,nRight,0,{|| .T. },,"",,,9999,,,,oPanel,aHead,aLin)
oLbx:aCols := AClone(aLin)
oLbx:oBrowse:Refresh()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaNodesบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Prepara os dados a serem exibidos no Tree                  บฑฑ
ฑฑบ          ณ cao.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MontaNodes(cPais,cSegmen,cVersao,cModulo,cClasse,cCodigo)
Local aNodes    := {}
Local aIndices  := {}
Local cFiltro   := ""
Local cSql      := ""
Local cAlias    := "LDR"
Local cAliasQry := cAlias + "QRY"
Local cOrdem    := ""
Local lAs400    := ( TcSrvType() = "AS/400" ) 
Local aCpoSelQ  := (cAlias)->(DbStruct())
Local cCpoSelQ  := ""
Local cIndex    := ""

Private aPais   := GetPais(cPais)
Private aSegmen := GetSegmen(cSegmen)
Private aVersao := GetVersao(cVersao)
Private aModulo := GetModulo(cModulo)
Private aClasse := GetClasse(cClasse)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta Filtro de acordo com os Parametros informados  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFiltro += " (LDR_FILIAL == '" + xFilial("LDR") + "')"
If !Empty(cPais)
	cFiltro += " .And. (LDR_PAIS == '" + cPais + "' .Or. LDR_PAIS == '" + Replicate("*",Len(LDR->LDR_PAIS)) + "')"
EndIf
If !Empty(cSegmen)
	cFiltro += " .And. (LDR_SEGMEN == '" + cSegmen + "' .Or. LDR_SEGMEN == '" + Replicate("*",Len(LDR->LDR_SEGMEN)) + "')"
EndIf
If !Empty(cVersao)
	cFiltro += " .And. (LDR_VERSAO == '" + cVersao + "' .Or. LDR_VERSAO == '" + Replicate("*",Len(LDR->LDR_VERSAO)) + "')"
EndIf
If !Empty(cModulo)
	cFiltro += " .And. (LDR_MODULO == '" + cModulo + "' .Or. LDR_MODULO == '" + Replicate("*",Len(LDR->LDR_MODULO)) + "')"
EndIf
If !Empty(cClasse)
	cFiltro += " .And. (LDR_CLASSE == '" + cClasse + "' .Or. LDR_CLASSE == '" + Replicate("*",Len(LDR->LDR_CLASSE)) + "')"
EndIf
If !Empty(cCodigo)
	cFiltro += " .And. (LDR_CODIGO == '" + cCodigo + "' .Or. LDR_CODIGO == '" + Replicate("*",Len(LDR->LDR_CODIGO)) + "')"
EndIf

If lFuncIn
	cFiltro += ' .And. Posicione("LDP",1,xFilial("LDP")+LDR_CODIGO,"LDP_STATUS") $ "34"'
Else
	cFiltro += ' .And. Posicione("LDP",1,xFilial("LDP")+LDR_CODIGO,"LDP_STATUS") $ "4"'
EndIf

(cAlias)->(DbSetOrder(1))
cOrdem := (cAlias)->(IndexKey())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta filtro no LDP.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

// Se a base for TOP, monta comando SELECT
#IFDEF TOP
	If ! lAs400

		For nCpoSelQ := 1 To Len(aCpoSelQ)
			cCpoSelQ += aCpoSelq[nCpoSelQ][1] + If(nCpoSelQ <> Len(aCpoSelQ), ", ", "")
		Next
		cCpoSelQ += If(Empty(cCpoSelQ), "", ", ") + cAlias + ".R_E_C_N_O_ RECNO"

		cFiltro := StrTran(cFiltro, ".", " ")
		dbSelectArea(cAlias)
		
		cSql := "SELECT " + cCpoSelQ + " FROM " +;
		        RetSqlName(cAlias) + " " + cAliasQry + " WHERE " +;
		        cFiltro + " AND " + cAliasQry + ".D_E_L_E_T_ <> '*'"
		        
		cSql += " ORDER BY "+ SqlOrder(cOrdem)
		cSql := ChangeQuery(cSql)

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), cAliasQry, .F., .T.)

		SX3->(DbSetOrder(2))
		For nCpoSelQ := 1 To Len(aCpoSelQ)
			If ValType(aCpoSelQ[nCpoSelQ]) = "A"
				If aCpoSelQ[nCpoSelQ][2] <> "C"
					TCSetField(cAliasQry, 	aCpoSelQ[nCpoSelQ][1], aCpoSelQ[nCpoSelQ][2],;
											aCpoSelQ[nCpoSelQ][3], aCpoSelQ[nCpoSelQ][4])
				Endif
			ElseIf SX3->(DbSeek(aCpoSelQ[nCpoSelQ])) .And. SX3->X3_TIPO <> "C"
				TCSetField(cAliasQry, 	SX3->X3_CAMPO, SX3->X3_TIPO,;
										SX3->X3_TAMANHO, SX3->X3_DECIMAL)
			Endif
		Next
		SX3->(DbSetOrder(nOrdSx3))
	Else
#ENDIF

	cIndex := CriaTrab(nil,.f.)
	IndRegua(cAlias,cIndex,cOrdem,,cFiltro,"Filtrando Registros")
	nIndex := RetIndex(cAlias)
	#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
	#Endif
	dbSetOrder(nIndex+1)
	dbSelectArea(cAlias)
	dbGoTop()

#IFDEF TOP
	Endif
#Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia Montagem do array                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd(aNodes, {"", xFilial("LDR"), "TIW",,, 1,{}} )

If LDR->(EOF())
	Return aNodes
EndIf

ProcRegua(LDR->(RecCount()),"Selecionando Registros...")

While !LDR->(Eof())
cCargoSup  := xFilial("LDR")
IncProc()
//Chama funcao de carga dos paises, e esta chama todas as demais 
CarregaPais(LDR->LDR_PAIS,aNodes,cCargoSup)
LDR->(DbSkip())
EndDo
// Ordena o Array por nivel	
ASort(aNodes,,,{|x,y| x[ScPai]+x[ScCargo] < y[ScPai]+y[ScCargo] })  // Ordena  por chave

Return aNodes

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaPaiบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega os Paises                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaPais(cPais,aNodes,cCargoSup)
Local nI := 0
If !LDZ->(MsSeek(xFilial()+cPais)) .And. cPais!= Replicate("*",Len(LDR->LDR_PAIS))
	Return
EndIf	
If cPais == Replicate("*",Len(LDR->LDR_PAIS))
	For nI := 1 To Len(aPais)
		CarregaPais(aPais[nI][1],aNodes,cCargoSup)
	Next nI
Else
	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cPais }) == 0
		AAdd(aNodes, {cCargoSup, cCargoSup + cPais, LDZ->LDZ_DESCRI ,,,2,{}} )
	EndIf
	// Carrega Segmentos
	CarregaSegmen(LDR->LDR_SEGMEN,aNodes,cCargoSup + cPais)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSegmen    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega os Segmentos                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaSegmen(cSegmen,aNodes,cCargoSup)
Local nI := 0
If !LDN->(MsSeek(xFilial()+cSegmen)) .And. cSegmen != Replicate("*",Len(LDN->LDN_CODIGO))
	Return
EndIf
If cSegmen == Replicate("*",Len(LDN->LDN_CODIGO))
	For nI := 1 To Len(aSegmen)
		CarregaSegmen(aSegmen[nI][1],aNodes,cCargoSup)
	Next nI
Else
	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cSegmen }) == 0
		AAdd(aNodes, { cCargoSup, cCargoSup + cSegmen, LDN->LDN_DESCRI ,,, 3,{}} )
	EndIf
	// Carrega Versoes
	CarregaVersao(LDR->LDR_VERSAO,aNodes,cCargoSup + cSegmen)
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVersao    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega Versoes                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaVersao(cVersao,aNodes,cCargoSup)
Local nI := 0
If !LDO->(MsSeek(xFilial()+cVersao)) .And. cVersao != Replicate("*",Len(LDR->LDR_VERSAO))
	Return
EndIf
If cVersao == Replicate("*",Len(LDR->LDR_VERSAO))
	For nI := 1 To Len(aVersao)
		CarregaVersao(aVersao[nI][1],aNodes,cCargoSup)
	Next nI
Else
	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cVersao }) == 0
		AAdd(aNodes, { cCargoSup, cCargoSup + cVersao, LDO->LDO_DESCRI ,,, 4,{}} )
	EndIf
	// Carrega Modulos
	CarregaModulo(LDR->LDR_MODULO,aNodes,cCargoSup + cVersao)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณModulo    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega os Modulos                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaModulo(cModulo,aNodes,cCargoSup)
Local nI     := 0
Local nPosGN := 0
Local aGN    := {}

If !LDL->(MsSeek(xFilial()+cModulo)) .And. cModulo != Replicate("*",Len(LDR->LDR_MODULO))
	Return
EndIf
If cModulo == Replicate("*",Len(LDR->LDR_MODULO))
	For nI := 1 To Len(aModulo)
		CarregaModulo(aModulo[nI][1],aNodes,cCargoSup)
	Next nI
Else

	nPosGN := AScan(aGN,{|x,y| x[1] == LDL->LDL_CODIGN })
	If nPosGN == 0
		If LDS->(MsSeek(xFilial()+LDL->LDL_CODIGN))
			AAdd(aGN,{LDS->LDS_CODIGO,LDS->LDS_DESCRI})
			nPosGN := Len(aGN)
		EndIf
	EndIf
	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+aGN[nPosGN][1] }) == 0
		AAdd(aNodes, { cCargoSup, cCargoSup + aGN[nPosGN][1], aGN[nPosGN][2] ,,, 5,{}} )
	EndIf

	cCargoSup += aGN[nPosGN][1]

	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cModulo }) == 0
		AAdd(aNodes, { cCargoSup, cCargoSup + cModulo, LDL->LDL_DESCRI ,,, 6,{}} )
	EndIf
	//Carrega as classes
	CarregaClasse(LDR->LDR_CLASSE,aNodes,cCargoSup + cModulo)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaPaiบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega as Classes                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaClasse(cClasse,aNodes,cCargoSup)
Local nI := 0
Local nNivel    := 0
If !LDT->(MsSeek(xFilial()+cClasse)) .And. cClasse != Replicate("*",Len(LDR->LDR_CLASSE))
	Return
EndIf

If cClasse == Replicate("*",Len(LDR->LDR_CLASSE))
	For nI := 1 To Len(aVersao)
		CarregaClasse(aVersao[nI][1],aNodes,cCargoSup)
	Next nI
Else
	If LDT->LDT_PERGUN == "1"
		nNivel := -1
	Else
		nNivel := 7
	EndIf
	If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cClasse }) == 0
		AAdd(aNodes, { cCargoSup, cCargoSup + cClasse, LDT->LDT_DESCRI ,,, nNivel,{} } )
	EndIf
	// Carrega os Aceleradores
	CarregaCodigo(LDR->LDR_CODIGO,aNodes,cCargoSup + cClasse)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaPaiบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega os Aceleradores                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaCodigo(cCodigo,aNodes,cCargoSup)
Local nNivel    := 0
Local aResp     := {}
Local aPergs    := {}
If !LDP->(MsSeek(xFilial()+cCodigo))
	Return
EndIf
If LDT->LDT_PERGUN == "1"
	If LDX->(MSSeek(xFilial()+LDR->LDR_CODIGO))
		While !LDX->(EOF()) .And. xFilial("LDX")+LDR->LDR_CODIGO == LDX->LDX_FILIAL+LDX->LDX_CODIGO
			AAdd(aResp,LDX->LDX_SEQUEN + '=' + LDX->LDX_DESCRI)
			LDX->(DbSkip())
		EndDo
	Else
		AAdd(aResp,"1=NAO")
		AAdd(aResp,"2=SIM")
	EndIf
	aPergs := {LDP->LDP_DESCRI,aResp,"1"}
	nNivel := -1
Else
	aPergs := {}
	nNivel := 8
EndIf
If AScan(aNodes,{|x,y| x[ScCargo]==cCargoSup+cCodigo }) == 0
	AAdd(aNodes, { cCargoSup, cCargoSup + cCodigo, LDP->LDP_DESCRI ,,, nNivel,aPergs,Recno() } )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetPais   บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os Paises validos                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetPais(cPais)
Local aRet    := {}
Local cChave  := xFilial("LDZ")

Default cPais := ""

cChave += cPais

LDZ->(DbSeek(cChave))
While !LDZ->(EOF()) .And. cChave == Left(LDZ->LDZ_FILIAL+LDZ->LDZ_CODIGO,Len(cChave))
	AAdd(aRet,{LDZ->LDZ_CODIGO,LDZ->LDZ_DESCRI})
	LDZ->(DbSkip())
EndDo

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetSegmen บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os Segmentos Validos                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetSegmen(cSegmen)
Local aRet    := {}
Local cChave  := xFilial("LDN")

Default cSegmen := ""

cChave += cSegmen

LDN->(DbSeek(cChave))
While !LDN->(EOF()) .And. cChave == Left(LDN->LDN_FILIAL+LDN->LDN_CODIGO,Len(cChave))
	AAdd(aRet,{LDN->LDN_CODIGO,LDN->LDN_CODIGO})
	LDN->(DbSkip())
EndDo

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetVersao บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Versoes Validas                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetVersao(cVersao)
Local aRet    := {}
Local cChave  := xFilial("LDO")

Default cVersao := ""

cChave += cVersao

LDO->(DbSeek(cChave))
While !LDO->(EOF()) .And. cChave == Left(LDO->LDO_FILIAL+LDO->LDO_CODIGO,Len(cChave))
	AAdd(aRet,{LDO->LDO_CODIGO,LDO->LDO_DESCRI})
	LDO->(DbSkip())
EndDo

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetModulo บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os Modulos Validos                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetModulo(cModulo)
Local aRet    := {}
Local cChave  := xFilial("LDL")

Default cModulo := ""

cChave += cModulo

LDL->(DbSeek(cChave))
While !LDL->(EOF()) .And. cChave == Left(LDL->LDL_FILIAL+LDL->LDL_CODIGO,Len(cChave))
	AAdd(aRet,{LDL->LDL_CODIGO,LDL->LDL_DESCRI})
	LDL->(DbSkip())
EndDo

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetClasse บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna as Classes Validos                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetClasse(cClasse)
Local aRet    := {}
Local cChave  := xFilial("LDT")

Default cClasse := ""

cChave += cClasse

LDT->(DbSeek(cChave))
While !LDT->(EOF()) .And. cChave == Left(LDT->LDT_FILIAL+LDT->LDT_CODIGO,Len(cChave))
	AAdd(aRet,{LDT->LDT_CODIGO,LDT->LDT_DESCRI})
	LDT->(DbSkip())
EndDo

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetPergs  บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna as perguntas de um Acelerador                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetPergs(cCargo)
Local aRet := {}
Local nI   := 0
Local nPos := AScan(aTree,{|x| Left(x[ScPai],Len(cCargo))==cCargo })
If nPos > 0
	nI := nPos
	While nI <= Len(aTree) .And. Left(aTree[nI][ScPai],Len(cCargo))==cCargo
		If Len(aTree[nI][SaPergs]) > 0
			AAdd(aRet,{nI,aTree[nI][SaPergs],aTree[nI][ScCargo]})
		EndIf
		nI++
	EndDo
EndIf
Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWVldCli บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida e atualiza dados do Cliente                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TIWVldCli()
Local aCostumer := RPCSeek()
Local nI

If !aCostumer[1]
	MsgStop(aCostumer[2])
	Return .F.
EndIf

For nI := 2 To Len(aCostumer)
	If Left(aCostumer[nI][1],3) == "LDV" 
		cCampo := "M->" + aCostumer[nI][1]
	Else
		cCampo := Left("M->LDV_" + Substr(aCostumer[nI][1],4),13)
	EndIf
	&(cCampo) := aCostumer[nI][2]
	
Next nI

If !Empty(M->LDV_RTEC)
	aRet   := {}
	cArq   := '\DADOS\EMP00\SA9000'
	cAlias := 'SA9'
	nOrd   := 1
	cChave := '  ' + M->LDV_RTEC
	aRet   := TIWSeek(cArq,cAlias,nOrd,cChave,NIL)
	If aRet[1]
		nPos := AScan(aRet,{|x,y| Upper(AllTrim(x[1]))=="A9_NOME" },2 )
		M->LDV_NOMGAR := aRet[nPos][2]
		nPos := AScan(aRet,{|x,y| Upper(AllTrim(x[1]))=="A9_EMAIL" },2 )
		M->LDV_EMAIL := aRet[nPos][2]
	EndIf
	M->LDV_TECNIC := cTecnico
	M->LDV_NOMTEC := cNomeTec
	If EmptY(M->LDV_VERSAO)
		M->LDV_VERSAO := "4"  // 7.10
	EndIf
	If EmptY(M->LDV_CODPAI)
		M->LDV_CODPAI := "BRA"
	EndIf
	M->LDV_PAISDE := Posicione('LDZ',1,xFilial('LDZ')+M->LDV_CODPAI,"LDZ_DESCRI")
	M->LDV_DESSEG := Posicione('LDN',1,xFilial('LDN')+LEFT(M->LDV_ATIVID,2),"LDN_DESCRI")
	M->LDV_VERDES := Posicione('LDO',1,xFilial('LDO')+M->LDV_VERSAO,"LDO_DESCRI")
EndIf

oEnchPrj:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLoadLbx   บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega ListBox com os dados de acordo com o Nivel         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LoadLbx(oExp,oLbx,oPanel,cNome,nNivel,cChave)
Local aCab    := {'Descricao'}
Local aTam    := {150}
Local aLinLbx    := {}
Local nI      := 0

Default oLbx := TwBrowse():New(000,000,000,000,,aCab,aTam,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

aLinLbx := AClone(RetFilhos(cChave,nNivel))

oLbx:nTop     := 001
oLbx:nHeight  := __DlgHeight(oPanel)*2
oLbx:nWidth   := __DlgWidth(oPanel)*2
oLbx:lColDrag := .T.
oLbx:nFreeze  := 1
oLbx:SetArray(aLinLbx)
oLbx:bLine:= &("{|| {" +  cNome  + ":aArray[" + cNome + ":nAt][1]} }")
oLbx:bLDblClick :=&("{ || oExp:oTree:TreeSeek(" +  cNome  + ":aArray[" + cNome + ":nAt][2]) }")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarAdd    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Adiciona um Acelerador no Carrinho.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarAdd(oExplorer,cCargo)
Local nPos     := AScan(aTree,{|x| ValType(x)=="A" .And. Upper(AllTrim(x[ScCargo])) == Upper(AllTrim(cCargo)) })
Local cDescOpc := ""
If nPos <= 0
	Return .F.
EndIf

If Len(aSelecao) = 1 .And. Empty(aSelecao[1][2])
	aSelecao := {}
EndIf

LDR->(DbGoto(aTree[nPos][SnRecnoLDR]))
LDP->(MsSeek(xFilial()+LDR->LDR_CODIGO))
LDT->(MsSeek(xFilial()+LDR->LDR_CLASSE))
If LDT->LDT_PERGUN == "1"
	If LDX->(MsSeek(xFilial()+LDR->LDR_CODIGO+aTree[nPos][SaPergs][3] ))
		cDescOpc := LDX->LDX_SEQUEN + "=" + LDX->LDX_DESCRI
	EndIf
EndIf

nPosSel := AScan(aSelecao,{|x,y| x[2] == LDP->LDP_CODIGO} )
If nPosSel > 0
	aSelecao[nPosSel] := {1,LDP->LDP_CODIGO, LDT->LDT_DESCRI, LDP->LDP_DESCRI,cDescOpc,aTree[nPos][ScCargo]}
Else	
	AAdd(aSelecao, {1,LDP->LDP_CODIGO, LDT->LDT_DESCRI, LDP->LDP_DESCRI,cDescOpc,aTree[nPos][ScCargo]} )
EndIf

ASort(aSelecao,,,{|x,y| x[2] < y[2] })

MsgInfo('O Item selecionado foi adicionado com sucesso.')

oExplorer:aTButton[1][1]:Disable()
oExplorer:aTButton[1][2]:Enable()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarRemove บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Remove um Acelerador do Carrinho.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarRemove(oExplorer,cCargo)
Local nPos     := AScan(aTree,{|x| ValType(x)=="A" .And. Upper(AllTrim(x[ScCargo])) == Upper(AllTrim(cCargo)) })
Local cDescOpc := ""
If nPos <= 0
	Return .F.
EndIf

LDR->(DbGoto(aTree[nPos][SnRecnoLDR]))
LDP->(MsSeek(xFilial()+LDR->LDR_CODIGO))
LDT->(MsSeek(xFilial()+LDR->LDR_CLASSE))
If LDT->LDT_PERGUN == "1"
	If LDX->(MsSeek(xFilial()+LDR->LDR_CODIGO+aTree[nPos][SaPergs][3] ))
		cDescOpc := LDX->LDX_DESCRI
	EndIf
EndIf

nPosSel := AScan(aSelecao,{|x,y| x[2] == LDP->LDP_CODIGO} )

If nPosSel > 0
	ADel(aSelecao,nPosSel)
	ASize(aSelecao,Len(aSelecao) -1)
EndIf
ASort(aSelecao,,,{|x,y| x[2] < y[2] })

MsgInfo('O Item selecionado foi removido com sucesso.')
oExplorer:aTButton[1][1]:Enable()
oExplorer:aTButton[1][2]:Disable()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarReset  บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Limpa o Carrinho                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CarReset()
Local lRet := .F.
If MsgYesNo('Essa op็ใo removerแ todos os itens selecionados at้ o momento, deseja continuar?')
	aSelecao := {}
	aTree    := {}
	lRet := .T.
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRPCSeek   บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca dados do Cliente no Servidor                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RPCSeek()
Local oSrv
Local cServer := GetSrvProfString("TIWServer","ERROR")
Local nPort := GetSrvProfString("TIWPort","ERROR")
Local cEnv := GetSrvProfString("TIWEnv","ERROR")
Local cCodigo := ""
Local cCNPJ   := ""
Local aCpos   := {}
Local aRet    := {.F.,""}

Local cArq    := "\DADOS\EMP00\SA1000"
Local cAlias  := "SA1"
Local nOrd    := 1
Local cChave  := ""

If AllTrim(ReadVar()) == "M->LDV_COD"
	cCodigo := M->LDV_COD
ElseIf AllTrim(ReadVar()) == "M->LDV_LOJA"
	cCodigo := M->LDV_COD+M->LDV_LOJA
ElseIf AllTrim(ReadVar()) == "M->LDV_CGC"
	cCNPJ   := M->LDV_CGC
Else
	Return .F.
EndIf

DbSelectArea('LDV')
If Empty(cCodigo)
	DbSetOrder(2)
	DbSeek(xFilial() + cCNPJ)
	cChave := "  " + cCNPJ
	nOrd := 3
Else
	DbSetOrder(1)
	DbSeek(xFilial() + cCodigo)
	cChave := "  " + cCodigo
	nOrd := 1
EndIf

If Found()
	aRet := {.T.}
	For ni := 1 To FCount()
		Aadd(aRet,{FieldName(ni),FieldGet(ni)})
	Next
	Return aRet
EndIf

//aCpos := LocxHead('LDV')[2]
//AEval(aCpos,{|x,y| aCpos[y] := "A1_" + Substr(x,5)  })

If cServer == "ERROR" .or. nPort == "ERROR" .or. cEnv == "ERROR"
	MsgStop("Configura็ใo invแlida")
Else
	nPort := Val(nPort)
	
	// Cria Conexใo com o Server
	CREATE RPCCONN oSrv ON SERVER cServer PORT nPort ENVIRONMENT cEnv EMPRESA "" FILIAL "" CLEAN
	
	If oSrv == NIL
		MsgStop("Nใo foi possํvel conectar no servidor")
	Else

		CALLPROC IN oSrv FUNCTION "P_TIWSeek" PARAMETERS cArq,cAlias,nOrd,cChave,aCpos RESULT aRet
		CLOSE RPCCONN oSrv
	EndIf
EndIf
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWVldPrj บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida Informacoes do Projeto.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWVldPrj(oWizard)
Local lRet := .F.
Local nRet := 0
Local nI := 0
lRet := Obrigatorio(oEnchPrj:aGets,oEnchPrj:aTela)
If lRet .And. !LDN->(MsSeek(xFilial() + Left(M->LDV_ATIVID,Len(LDN_CODIGO))))
	lRet := .F.
	MsgStop("O Segmento informado nใo foi encontrado!")
EndIf
If lRet .And. !LDO->(MsSeek(xFilial() + Left(M->LDV_VERSAO,Len(LDO_CODIGO))))
	lRet := .F.
	MsgStop("A Versใo informada nใo foi encontrada!")
EndIf
If lRet
	nRet := ExpTIW(oWizard,,M->LDV_CODPAI,M->LDV_ATIVID,M->LDV_VERSAO,,,)
	If nRet==1
		lRet := .F.
	ElseIf nRet==2
		lRet := .T.
	Else
		EVAL(oWizard:oCancel:bAction)
	EndIf
EndIf
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTiwChgPergบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Insere ou Remove o Processo do Carrinho                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function TiwChgPerg(oGetPerg,oExplorer)
If oGetPerg:nAt = 1
	CarRemove(@oExplorer,oGetPerg:Cargo)
Else
	CarAdd(@oExplorer,oGetPerg:Cargo)
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWReset  บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Reseta Arrays principais, para que sejam recarregados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TIWReset()
aTree    := {}
aSelecao := {}
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetNivel  บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Nivel para o Cargo informado.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetNivel(cCargo)
Local nPos   := AScan(aTree,{|x| ValType(x)=="A" .And. Upper(AllTrim(x[ScCargo])) == Upper(AllTrim(cCargo)) })
Local nNivel := 0

If nPos > 0
	nNivel := aTree[nPos][SnNivel]
EndIf

Return nNivel

Static Function CountFiles(oLbxSel)
Local nCount := 0
AEval(oLbxSel:aArray,{|x,y| If(x[1]==1,++nCount,) }) 

Return nCount

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrepFiles บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Prapara Arquivos para a geracao do TIW.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrepFiles(oLbxSel)
Local lRet      := .F.
Local aAcel     := {}
Local cFileDest := ""
Local cDirDest  := ""
Local cFile     := ""
Local cRoot     := GetSrvProfString("RootPath","")
//Local cRoot    := 'c:\Ap7'

AEval(oLbxSel:aArray,{|x,y| If( x[1] == 1, AAdd(aAcel,{x[2],Left(x[5],1)}), ) })

// Gera Arquivo TIW
cFile := BuildTpl(aAcel,cRoot)

lRet := ( !Empty(cFile) )

If !lRet
	PutMsgTxt('(ERRO)')
	MsgStop("Nใo foi possivel gerar arquivo para envio.")
Else
	PutMsgTxt('(OK)')
EndIf

// Copia para o Client
If lRet
	PutMsgTxt('Salvando Arquivo...',.T.)
	cDirDest := cGetFile("Arquivos TIW |*.TIW|",'Salvar Arquivo TIW',0,'C:\',.F.,GETF_LOCALFLOPPY+GETF_LOCALHARD)
	If Empty(cDirDest)
		PutMsgTxt('(Cancelado)')
		Return .F.
	EndIf
	cFileDest:= AllTrim(Substr(cDirDest,Rat("\",cDirDest)+1))
	cDirDest := Left(cDirDest,Rat("\",cDirDest))
	If RAt(".",cFileDest) == 0
		cFileDest += ".TIW"
	EndIf
	If Upper(AllTrim(cFileDest)) != Upper( AllTrim( Substr( cFile,Rat( "\",cFile )+1 ) ) )
		__Copyfile(cFile,Left(cFile, Rat( "\",cFile ) ) + AllTrim(cFileDest))
		FErase(cFile)
		cFile := Left(cFile, Rat( "\",cFile ) ) + AllTrim(cFileDest)
	EndIf
	If Empty(cFile) .Or. Empty(cFileDest) .Or. !CpyS2T(cFile,cDirDest,.T.)
		lRet := .F.
		PutMsgTxt('(ERRO)')
		MsgStop("Nใo foi possivel copiar arquivo.")
	Else
		
		If !TIWGrv(aAcel)
			TIWMail(,.T.)
	    EndIf
		
		PutMsgTxt('(Arquivo gerado com sucesso)')
		
		lRet := MsgYesNo('O Arquivo foi gerado com sucesso! Deseja finalizar o Wizard?')
		PutMsgTxt('',.F.,.T.)

	EndIf	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuildTpl  บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera o Pacote a ser exportado.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BuildTpl(aAceleradores,cRoot)
Local nRet     := 0
Local nI       := 0
Local cPath    := "\Gerar\" + cUsrTIW + "\"
Local cNameFile:= CriaTrab(nil,.f.)
Local cFile    := cPath + cNameFile
Local cName    := "TIW"
Local cBefore  := "P_TIWCFG"
Local cDuring  := "T_TIWEXEC"
Local cAfter   := ""
Local aData    := {}
Local aProj    := {}
Local aFolder  := {}

Local aProjTIW    := {}
Local aFolderTIW  := {}


Local aFilesTIW:= {}

Local aFuncoes := {}

Local cArqZip    := ""
Local cDir       := ""
Local cArq       := ""
Local cArqTIW    := ""
Local aArqTiw    := {}
Local aFiles     := {}
Local aDir       := {}
Local cArqPrj    := ""
Local cArqDuring := ""
Local cArqBefore := ""
Local aMZP       := {}

PutMsgTxt('Gerando Arquivo de Envio..',.T.,.T.)

//MakeDir(cRoot + cPath)
PutMsgTxt('.')
For nI := 1 to Len(aAceleradores)
	aFolder := {}
	aFolderTIW := {}
	LDP->(MsSeek(xFilial() + aAceleradores[nI][1] ))
	LDT->(MSSeek(xFilial() + LDP->LDP_CLASSE))
	If LDQ->(MSSeek(xFilial() + LDP->LDP_CODIGO))
		PutMsgTxt('....')
		cArqZip := "\ACELERADORES\tw"+AllTrim(LDP->LDP_CODIGO)+".MZP"
		cDir    := cPath + AllTrim(LDP->LDP_CODIGO) + "\"
		If !File(cArqZip) .Or. !MSDECOMP(  cArqZip, cDir)
			Return .F.
		EndIf
		AAdd(aDir,cDir)
		While !LDQ->(EOF()) .And. xFilial("LDR") + LDP->LDP_CODIGO == LDQ->LDQ_FILIAL + LDQ->LDQ_CODIGO

			LDM->(MsSeek(xFilial()+LDQ->LDQ_TIPO))

			nPosFolder := AScan(aFolder,{|x,y| x[1] == AllTrim(LDM->LDM_DESCRI) })
			If nPosFolder = 0
				AAdd(aFolder, { AllTrim(LDM->LDM_DESCRI), {} } )
				AAdd(aFolderTIW, { AllTrim(LDM->LDM_DESCRI), {} } )
				nPosFolder := Len(aFolder)
			EndIf

			If AllTrim(LDM->LDM_OPERAC) == "01" .Or. AllTrim(LDM->LDM_OPERAC) == "02"
				aAdd(aFolder[nPosFolder][2]   , {"T", cRoot + cDir + LDQ->LDQ_CONTEU,LDM->LDM_OPERAC } )
				aAdd(aFolderTIW[nPosFolder][2], {"T", cRoot + cDir + LDQ->LDQ_CONTEU,LDM->LDM_OPERAC,"tw"+AllTrim(LDP->LDP_CODIGO)+"\"+AllTrim(LDQ->LDQ_CONTEU)} )
			Else
				cArq := AllTrim(cDir + LDQ->LDQ_CONTEU)
				cArqTIW := cArq
				aArqTIW := {cArq,cArq}
				If AllTrim(LDM->LDM_OPERAC) == "03" .Or. AllTrim(LDM->LDM_OPERAC) == "05"
					If !Empty(LDQ->LDQ_FUNCAO)
						AAdd(aFuncoes,{AllTrim(LDQ->LDQ_FUNCAO),aAceleradores[nI][2]})
					EndIf
					cArq := ChangeFile(LDP->LDP_CODIGO,cArq)
					aArqTIW := AClone(ChgFileTIW(LDP->LDP_CODIGO,cArqTIW))
				EndIf
				aAdd(aFolder[nPosFolder][2], {"B", cRoot + cArq, LDM->LDM_OPERAC} )
				aAdd(aFolderTIW[nPosFolder][2], {"B", cRoot + aArqTiw[2], LDM->LDM_OPERAC,"tw"+AllTrim(LDP->LDP_CODIGO)+"\"+AllTrim(LDQ->LDQ_CONTEU)} )
			EndIf
			AAdd(aFiles,cDir + LDQ->LDQ_CONTEU)
			PutMsgTxt('.')
			LDQ->(DbSkip())
		EndDo
	EndIf
	AAdd(aMZP,"tw"+AllTrim(LDP->LDP_CODIGO)+".MZP")
	aAdd(aProj, {AllTrim(LDP->LDP_DESCRI), aFolder} )
	aAdd(aProjTIW, {AllTrim(LDP->LDP_DESCRI), aFolderTIW} )
Next nI
aFolder    := {}

cArqPrj    := TIWPutPrj(cDir,aProjTIW,aMZP)
cArqBefore := TIWPutBefore(cDir)
cArqDuring := TIWPutDuring(cDir,aFuncoes)

AAdd(aFilesTIW , { "T"                    , cRoot + cArqDuring } )
AAdd(aFilesTIW , { "T"                    , cRoot + cArqBefore } )
AAdd(aFilesTIW , { "B"                    , cRoot + cArqPrj    } )
For nI := 1 To Len(aMZP)
	AAdd(aFilesTIW , { "B"                    , cRoot + "\ACELERADORES\" + aMZP[nI]    } )
Next nI
AAdd(aFolder   , { "Arquivos de Controle" , aFilesTIW          } )
AAdd(aProj     , { "Controle TIW"         , aFolder            } )

AEval(aProj,{|x,y| AEval(x[2],{|a,b|  AEval(a[2], {|c,d| ASize(c,2) } ) } ) })

nRet := APGenTemplate(cRoot + cFile,cName,aProj,cBefore,cAfter)
aEval( aFiles, {|x,y| FErase(x)    } )
aEval( aDir,   {|x,y| DIRRemove(x) } )

Return If(nRet == 0, cFile , )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPutMsgTxt บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Campo de mensagens.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PutMsgTxt(cText,lNewLine,lReset)
Default lNewLine := .F.
Default lReset   := .F.
If lReset
	cGera := ""
EndIf
If lNewLine
	cGera += CHR(13)+CHR(10)
	cGera += CHR(13)+CHR(10)
EndIf
cGera += cText
oGera:Refresh()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIsSelectedบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se um acelerador esta selecionado                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IsSelected(oExplorer, cCargo)
Local nPos := AScan(aTree,{|x| ValType(x)=="A" .And. Upper(AllTrim(x[ScCargo])) == Upper(AllTrim(cCargo)) })
Local lRet := .F.
If nPos <= 0 .Or. Len(aTree[nPos]) < SnRecnoLDR .Or. Empty(aTree[nPos][SnRecnoLDR])
	Return .F.
EndIf
LDR->(DbGoto(aTree[nPos][SnRecnoLDR]))
LDP->(MsSeek(xFilial()+LDR->LDR_CODIGO))
nPosSel := AScan(aSelecao,{|x,y| x[2] == LDP->LDP_CODIGO} )
lRet := ( nPosSel > 0 )


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLbxRefreshบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza dados do ListBox                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LbxRefresh(oLbx,aSelecao)
If Len(aSelecao) = 0
	AAdd(aSelecao,{0,"","","","",""})
EndIf
oLbx:SetArray(aSelecao)
oLbx:bLine := bSel
oLbx:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarSee    บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Permite Visualizacao do carrinho.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarSee()
Local oDlgCar := NIL
Local oLbxCar := NIL

DEFINE MSDIALOG oDlgCar FROM 000,000 TO 300,400 TITLE "" PIXEL

If Len(aSelecao) = 0
	AAdd(aSelecao,{0,"","","","",""})
EndIf

oLbxCar := TwBrowse():New(000,000,000,000,,aCab,aTam,oDlgCar,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

oLbxCar:nTop     := 001
oLbxCar:nHeight  := __DlgHeight(oDlgCar)*2 - 1
oLbxCar:nWidth   := __DlgWidth(oDlgCar)*2
oLbxCar:lColDrag := .T.
oLbxCar:nFreeze  := 1
oLbxCar:SetArray(aSelecao)
oLbxCar:bLine      := { || { IIf(oLbxCar:aArray[oLbxCar:nAt][1] > 0,oOk,IIf(oLbxCar:aArray[oLbxCar:nAt][1]<0,oNo,oNever)),oLbxCar:aArray[oLbxCar:nAt][2],oLbxCar:aArray[oLbxCar:nAt][3],oLbxCar:aArray[oLbxCar:nAt][4],oLbxCar:aArray[oLbxCar:nAt][5] } }
oLbxCar:bLDblClick := { || ChgMarkLb(oLbxCar,aSelecao,{|| .T. }) }

ACTIVATE MSDIALOG oDlgCar CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChangeFileบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Arquivos DBF no Formato DTP                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChangeFile(cCodigo,cArquivo)
Local cAlias   := Substr(cArquivo, Rat("\",cArquivo)+1,3)
Local cArqDest := Left(cArquivo, Rat("\",cArquivo)) + cAlias + AllTrim(cCodigo) + ".DBF"
PutMsgTxt("Gerando Arquivo " + cAlias +".DTP....",.T.)
__CopyFile(cArquivo, cArqDest ) 
PutMsgTxt("...")
Dbf2Dtp(cArqDest,.T.)
PutMsgTxt("...")
FERASE(cArquivo)
PutMsgTxt("...")
cArqDest := Left(cArquivo, Rat("\",cArquivo)) + cAlias + AllTrim(cCodigo) + ".DTP"
PutMsgTxt("(OK)")
Return cArqDest

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChgFileTIWบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Nome Padronizado dos Arquivos DBF                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChgFileTIW(cCodigo,cArquivo)
Local cAlias   := Substr(cArquivo, Rat("\",cArquivo)+1,3)
Local cArqDest := Left(cArquivo, Rat("\",cArquivo)) + cAlias + AllTrim(cCodigo) + ".DBF"
Return {cArquivo,cArqDest}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWPutPrj บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Insere Arquivo de Configuracao no Projeto                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWPutPrj(cDir,aPrj,aMZP)
Local cFile := cDir + 'TIWPRJ.TXT'
Local nHdl  := fCreate( cFile )
Local nI := 0
Local nX := 0
Local nZ := 0
Local aLinhas := {}
Local aFolder := {}
Local aFiles  := {}

If Empty(M->LDV_TECNIC)
	AAdd(aLinhas,"KEY="+"999999999" )
Else
	AAdd(aLinhas,"KEY="+M->LDV_CGC )
EndIf
AAdd(aLinhas,"" )

For nI := 1 To Len(aMZP)
	AAdd(aLinhas,"MZP="+aMZP[nI] )
Next nI
AAdd(aLinhas,"" )

For nI := 1 To Len(aPrj)
	AAdd(aLinhas,"PROJECT="+aPrj[nI][1] )
	aFolder := AClone(aPrj[nI][2])
	For nX:= 1 To Len(aFolder)
		AAdd(aLinhas,"FOLDER="+aFolder[nX][1])
		aFiles := AClone(aFolder[nX][2])
		For nZ:= 1 To Len(aFiles)
			AAdd(aLinhas,"FILE=" + AllTrim(Substr(aFiles[nZ][2],Rat("\",aFiles[nZ][2])+1 )) + "|" + aFiles[nZ][3] + aFiles[nZ][4])
		Next nZ
	Next nX
Next nI

AEval(aLinhas,{|x,y| fWrite(nHdl,x+CRLF,Len(x)+2) })
//fWrite(nHdl,aLinhas[nI],Len(aLinhas[nI]))
fClose(nHdl)

Return ( cFile )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWPutBefoบAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Copia TIWAPPLY.PRW para TIWBefore.Prw e o insere no projetoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWPutBefore(cDir)
Local cFile := cDir + 'BEFORE.PRW'
__CopyFile(ScArqBefore,cFile)

Return ( cFile )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPutMsgTxt บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria a rotina que fara a copia dos arquivos no Client      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWPutDuring(cDir,aFuncoes)
Local cFile := cDir + 'DURING.PRW'
Local nHdl  := fCreate( cFile )
Local nI := 0
Local aLinhas := {}

AAdd(aLinhas, "Template Function TIWEXEC(aTplEmp,aTplFiles)" )
If !Empty(aFuncoes)
	AAdd(aLinhas, "// Este programa executa todos os programas de ajuste de base." )
	AAdd(aLinhas, "" )
	AAdd(aLinhas, "Local nI := 0" )
	AAdd(aLinhas, "Local bExecFun := {|| NIL }" )
	AAdd(aLinhas, "" )
	AAdd(aLinhas, "Private ParamIXB := NIL" )
	If Len(aFuncoes) > 0
		AAdd(aLinhas, "conout('Executando atualizacoes...')" )
		AAdd(aLinhas, "For ni := 1 To Len(aTplEmp)" )
		AAdd(aLinhas, "	RpcSetEnv (Subs(aTplEmp[ni],1,2),Subs(aTplEmp[ni],3,2))" )
		For nI := 1 To Len(aFuncoes)
			AAdd(aLinhas,"	ParamIXB := '" + aFuncoes[nI][2] + "'")
			AAdd(aLinhas,"	bExecFun := { || PutTplMessage(0,'Executando " + AllTrim(aFuncoes[nI][1]) + " .....'),U_" + AllTrim(aFuncoes[nI][1]) + "() } ")
			AAdd(aLinhas,"	Eval(bExecFun)")
		Next nI
		AAdd(aLinhas, "	RPCClearEnv(.T.)" )
		AAdd(aLinhas, "Next nI" )
	EndIf
EndIf
AAdd(aLinhas, "Return .T." )

AEval(aLinhas,{|x,y| fWrite(nHdl,x+CRLF,Len(x)+2) })
//fWrite(nHdl,aLinhas[nI],Len(aLinhas[nI]))
fClose(nHdl)

Return ( cFile )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWSeek   บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa seek na Base da Microsiga                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWSeek(cArq,cAlias,nOrd,cChave,aCpos)
Local oSrv
Local cServer := GetSrvProfString("TIWServer","ERROR")
Local nPort := GetSrvProfString("TIWPort","ERROR")
Local cEnv := GetSrvProfString("TIWEnv","ERROR")

If cServer == "ERROR" .or. nPort == "ERROR" .or. cEnv == "ERROR"
	MsgStop("Configura็ใo invแlida")
Else
	nPort := Val(nPort)
	
	CREATE RPCCONN oSrv ON SERVER cServer PORT nPort ENVIRONMENT cEnv EMPRESA "" FILIAL "" CLEAN
	
	If oSrv == NIL
		MsgStop("Nใo foi possํvel conectar ao servidor")
	Else

		CALLPROC IN oSrv FUNCTION "P_TIWSeek" PARAMETERS cArq,cAlias,nOrd,cChave,aCpos RESULT aRet
		CLOSE RPCCONN oSrv
	EndIf                                                                
	
EndIf
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWUpload บAutor  ณGuilherme C. Leal   บ Data ณ  06/21/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa Tela pata fazer o Upload                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGATIW                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TIWUpload(oWzd)
Local oDlgUpLoad	:= NIL
Local oBack         := NIL
Local oNext         := NIL
Local oCancel       := NIL
Local nRet          := 0
Local nAction       := 0
Local lOutButton    := .F.
Local bButtonAction := { |x| nRet := x, lOutButton := .T.,  ;
						oDlgUpLoad:ReadClientCoors(),;
						oWzd:oDlg:nTop      := oDlgUpLoad:nTop, ;
						oWzd:oDlg:nLeft     := oDlgUpLoad:nLeft, ;
						oWzd:oDlg:nWidth    := oDlgUpLoad:nWidth, ;
						oWzd:oDlg:nHeight   := oDlgUpLoad:nHeight, ;
						oWzd:oDlg:cTitle    := oDlgUpLoad:cTitle, ;
						oWzd:oDlg:nStyle    := oDlgUpLoad:nStyle, ;
						oWzd:oDlg:Show(), ;
						LbxRefresh(@oLbxSel,aSelecao),oDlgUpLoad:End() }


DEFINE MSDIALOG oDlgUpLoad FROM 000,000 TO 400,600 TITLE "" PIXEL

oWzd:oDlg:ReadClientCoors()
oDlgUpLoad:nTop     := oWzd:oDlg:nTop
oDlgUpLoad:nLeft    := oWzd:oDlg:nLeft
oDlgUpLoad:nWidth   := oWzd:oDlg:nWidth
oDlgUpLoad:nHeight  := oWzd:oDlg:nHeight-60
oDlgUpLoad:cTitle   := oWzd:oDlg:cTitle
oDlgUpLoad:nStyle   := oWzd:oDlg:nStyle

nTop  := (oWzd:oMPanel[1]:nTop + oWzd:oMPanel[1]:nHeight + 12)/2
nLeft := (oWzd:oDlg:nWidth/2) - 180

@ nTop, -10 TO nTop + 1,oDlgUpLoad:nWidth OF oDlgUpLoad PIXEL

@ 000, 000 BUTTON oBack	PROMPT '<< &Voltar'		SIZE 040, 013 OF oDlgUpLoad PIXEL
@ 000, 000 BUTTON oNext	PROMPT '&Avan็ar >>'	SIZE 040, 013 OF oDlgUpLoad PIXEL
@ 000, 000 BUTTON oCancel PROMPT '&Cancelar'	SIZE 040, 013 OF oDlgUpLoad PIXEL 

oBack:nTop     := oWzd:oBack:nTop
oBack:nLeft    := oWzd:oBack:nLeft
oBack:nStyle   := oWzd:oBack:nStyle
oBack:nWidth   := oWzd:oBack:nWidth
oBack:nHeight  := oWzd:oBack:nHeight
oBack:bAction  := {|| ( RollBackSX8(),lOk := .F.,oDlg:End() , Eval(bButtonAction,1) ) }
//oBack:bAction  := {|| Eval(bButtonAction,1) }

oNext:nTop     := oWzd:oNext:nTop
oNext:nLeft    := oWzd:oNext:nLeft
oNext:nStyle   := oWzd:oNext:nStyle
oNext:nWidth   := oWzd:oNext:nWidth
oNext:nHeight  := oWzd:oNext:nHeight
oNext:bAction  := {|| If( BotOk(3,0,GeraCampos("LDP"),AClone(oGDLDQ:aHeader),AClone(oGDLDQ:aCols)) ,Eval(bButtonAction,2), (.F.) ) }
//oNext:bAction  := {|| Eval(bButtonAction,2) }

oCancel:nTop   := oWzd:oCancel:nTop
oCancel:nLeft  := oWzd:oCancel:nLeft
oCancel:nStyle := oWzd:oCancel:nStyle
oCancel:nWidth := oWzd:oCancel:nWidth
oCancel:nHeight:= oWzd:oCancel:nHeight
oCancel:bAction:= {|| ( RollBackSX8(),lOk := .F.,oDlg:End() , Eval(bButtonAction,3) ) }

oGDLDQ := NIL
oGeten:=NIL
INCLUI := .T.
RegToMemory('LDP',.T.)
oDlgUpload:ReadClientCoors()
oDlgUpload:nHeight+=60
oWzd:oDlg:Hide()
nAction := U_TIWConteud('LDP',0,3,,{cTecnico,cNomeTec,cMailTec},@oDlgUpload)
oWzd:oDlg:Show()

If !lOutButton
	nRet := nAction
EndIf

//oDlgUpLoad:Activate()                                                      
If nRet == 4
	TIWUpload(oWzd)
EndIf	
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWGrv    บAutor  ณCarlos A. Gomes Jr. บ Data ณ  12/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava LDV e LDW                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - TIW                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function TIWGrv(aAcel)

Local	aCampos1	:= GeraCampos("LDV")
Local	aCampos2	:= {}
Local	cSequen		:= "000"
Local	ni			:= 1
Local	lRet		:= .F.

DbSelectArea("LDV")
DbSetOrder(1)
DbSeek(xFilial("LDV")+M->LDV_COD+M->LDV_LOJA)
Do While xFilial("LDV")+M->LDV_COD+M->LDV_LOJA == LDV->LDV_FILIAL+LDV->LDV_COD+LDV->LDV_LOJA
	cSequen	:= LDV->LDV_SEQUEN
	LDV->(DbSkip())
EndDo

cSequen:=Soma1(cSequen)

If RecLock("LDV",.T.)
	AEval(aCampos1,{|x,y| FieldPut(FieldPos(x[1]),x[2]) })
	LDV->LDV_FILIAL	:= xFilial("LDV")
	LDV->LDV_DTDOWN	:= dDataBase
	LDV->LDV_SEQUEN	:= cSequen
	If Empty(M->LDV_TECNIC)
		LDV->LDV_TECNIC	:= Substr(cUsuario,7,15)
		LDV->LDV_RTEC	:= "TIW"
		lRet			:= .T.
	EndIf
	MsUnlock()
EndIf

For ni:= 1 To Len(aAcel)
	DbSelectArea("LDW")
	If RecLock("LDW",.T.)
		aCampos2:=CriaCampos2(aAcel,ni,cSequen)
		AEval(aCampos2,{|x,y| FieldPut(FieldPos(x[1]),x[2]) })		
		MsUnlock()
	EndIf
Next
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaCamposบAutor  ณCarlos A. Gomes Jr. บ Data ณ  12/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta Campos do LDW                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - TIW                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaCampos2(aAcel,ni,cSequen)

Local aCampos2 := {}

aAdd( aCampos2, { 'LDW_FILIAL'	, xFilial("LDW")	} )
aAdd( aCampos2, { 'LDW_COD'		, M->LDV_COD		} )
aAdd( aCampos2, { 'LDW_LOJA'	, M->LDV_LOJA		} )
aAdd( aCampos2, { 'LDW_SEQUEN'	, cSequen			} )
aAdd( aCampos2, { 'LDW_CODACE'	, aAcel[ni,1]		} )

Return aCampos2