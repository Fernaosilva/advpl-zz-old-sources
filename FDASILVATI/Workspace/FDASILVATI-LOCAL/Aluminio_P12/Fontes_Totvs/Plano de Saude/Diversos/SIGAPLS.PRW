#IFDEF PROTHEUS
	#define cVerAdv  "99"
	#define cResAdv  "ADVB"
#ELSE
	#define cVerAdv	"99"
	#define cResAdv	"ADVA"
#ENDIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SIGAPLS   ºAutor  ³Microsiga           º Data ³  02/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#include "sigapls.ch"
#include "PROTHEUS.ch"
#include "Siga.ch"

#define TAB   Chr( 9 )
#define SRCPAINT	 15597702	// 0xEE0086
#define SRCAND 	  8913094

 Function SIGAPLS(cInternet)
*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³Definir variaves de memoria 														³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oIco, oBar, oFont, oUserBar
Local oAni, oLogo

PUBLIC oMainWnd
PUBLIC lLeft := .F.

PRIVATE  _NomeExec := "SIGAPLS.EXE"
PRIVATE oShortList

PRIVATE aAmbientes:={}							// Ambientes do Usuario
PRIVATE uSigaADV:=.F.                  // Provisoria !!!!

PRIVATE __cOpePad
PRIVATE __cLisOpe

PRIVATE nCampos := 200				// Numero de campos no help
	calc		 := .F.					// Calculadora ja/nao ativa
	agen		 := .F.					// Agenda ja/ano ativa
	help		 := .F.					// Help ja/nao ativo
	lInUtil	 := .F.
	f_ASK 	 := "askfor"         // Nome da rotina de perguntas p/MENUH
	dDataBase := MsDate()				// Data padrao do sistema
	Have_a_Mouse := .F.				// Se existe um mouse instalado
   cArqTel := "SIGAPLS.SCR"      // Nome do arquivo de telas
	cArqHlp := "SIGAADV.HLP"      // Nome do arquivo de HELP
   cArqMnu := "SIGAPLS.MNU"      // Nome do arquivo de Menu
	cArqPsw := "SIGAMAT.PSW"      // Nome do arquivo de senhas
	cArqEmp := "SIGAMAT.EMP"      // Nome do arquivo de Empresas/Filiais
   cArqRel := "SIGAPLS.REL"      // Nome do arquivo de Relatorios
	cArqAlca:= "SIGAMAT.ALC"      // Nome do arquivo de Alcadas
	cAcesso := Replicate("S",128) // Nivel de Acesso (SENHA)
	cEmpAut := ""                 // Empresas Autorizadas
	cEmpAnt := ""
	cNumEmp := ""
	cFilAnt := ""
	cArqTab := ""
	cMestra := ""
	cSenha  := ""
	cFOPENed:= ""                 // Arquivos Abertos
	cFuncao := "GetEmpr"
	MouseRet:= ""                 //mudado Retorno do Mouse
	aMenus  := aEmpresas:={}
	tInicio := TIME() 				// Hora de Inicio
	D_String:= "ACRM"             // Letras para selecao do menu
	nOpc0   := 1
	cVersao := GetVersao()
	cNomEmp := SPACE(15)
	cNomFil := SPACE(15)
	nCodEmp := 1
   nModulo := 33                 // Codigo do Modulo Especifico (Plano de Saude)
	nPosMnu := 0
   cModulo := "PLS"              // Prefixo do modulo
	cUsuario:= ""
	cNivel  := 9
	lTes	  := .T. 					// para cadastro do Tes

PRIVATE MV_RELT,MV_CENT,MV_MILHAR,MV_SIMB1,MV_SIMB2,MV_SIMB3,MV_SIMB4,MV_SIMB5

PRIVATE AdvFont
PRIVATE AcBrowse
PRIVATE a_FILES[0]
PRIVATE nOpt01:=nOpt02:=nOpt03:=nOpt04:=1
PRIVATE aTrigger := {}				// para controle de gatilhos
PRIVATE __cInterNet := Nil
PRIVATE VALOR := 0				// para uso em rdmake
PRIVATE __cBinder := Nil,__cTerminal := nil

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³Chamada para Binder																	³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Valtype(cInternet) == "C"
	If Subs(cInternet,1,2)=='*-'
		__cBinder := cInternet
		xc := Subs(__cBinder,17,15)
		xcUsuario := ''
		For xy:=1 to Len( xc )
			xcUsuario += If( Subs(xc,xy,1) == '|' , ' ' , Subs(xc,xy,1) )
		Next xy
		//If DiskChange( Subs(AllTrim(Subs(__cBinder, 34)),1,2) )
			//nResult := DIRCHANGE( AllTrim(Subs(__cBinder, 34)) )
		//Endif
		__cInternet := nil
	Endif
Endif

IF ValType(cInterNet) == "C"
	IF ".TMP"$Upper(cInterNet)
		__cInterNet := cInterNet
		//lChDir(GetInternet("WORK"))
	Endif
Endif

SetsDefault()

IF __cInternet == Nil .and. Empty(__cBinder)
   Splash( OemToAnsi(STR0001),OemToAnsi(cVersao) )    //"Plano de Saude"
Endif

#IFDEF DEBUG
	 Public nDebug := MSFCREATE("DEBUG.TXT",0)
#ENDIF

DEFINE FONT AdvFont NAME "MS Sans Serif" SIZE 0, -9

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³Endereca a rotina que faz diagnosticos											³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aOpt1[0],aOpt2[0],aOpt3[0],aOpt4[0]
PRIVATE aOpt1m[0],aOpt2m[0],aOpt3m[0],aOpt4m[0]

DEFINE ICON oIco RESOURCE "SIGAESP"

DEFINE WINDOW oMainWnd FROM 1, 1 TO 22, 75 ;
   TITLE OemToAnsi( STR0001+" Advanced Protheus " ) ;   //"Plano de Saude"
	ICON oIco
oMainWnd:SetMenu( MontaMenu(cArqMnu,.T.) )

oMainWnd:oFont := AdvFont
oMainWnd:nClrText := 0

MainToolBar(@oBar)

SET MESSAGE OF oMainWnd TO oEmToAnsi(cVersao)  NOINSET FONT oFont
DEFINE MSGITEM oMsgItem0 OF oMainWnd:oMsgBar PROMPT "FALAR" SIZE 50 ACTION (IF(!MSSpeak(),oMsgItem0:SetText("FALAR"),oMsgItem0:SetText("MUDO")))

#IFDEF PROTHEUS
	DEFINE MSGITEM oMsgItem1 OF oMainWnd:oMsgBar PROMPT dDataBase SIZE 100 ACTION ChangeDate()
	DEFINE MSGITEM oMsgItem2 OF oMainWnd:oMsgBar PROMPT Substr(cUsuario,1,6) SIZE 100  //ACTION GetNewPass(Substr(cUsuario,1,6),.T.)
	DEFINE MSGITEM oMsgItem3 OF oMainWnd:oMsgBar PROMPT "Microsiga / "+STR0002 SIZE 180  ACTION GetEmpr()
	DEFINE MSGITEM oMsgItem4 OF oMainWnd:oMsgBar PROMPT "Matriz" SIZE 180  ACTION GetAmb()
#ELSE
	DEFINE MSGITEM oMsgItem1 OF oMainWnd:oMsgBar PROMPT dDataBase SIZE 60 ACTION ChangeDate()
	DEFINE MSGITEM oMsgItem2 OF oMainWnd:oMsgBar PROMPT Substr(cUsuario,1,6) SIZE 100  //ACTION GetNewPass(Substr(cUsuario,1,6),.T.)
	DEFINE MSGITEM oMsgItem3 OF oMainWnd:oMsgBar PROMPT "Microsiga / "+STR0002 SIZE 150  ACTION GetEmpr()
#ENDIF

if !lLeft
  oAni := MSAniCreate( 0, 580, 60, 60, cResAdv,, .T., oMainWnd:oBar,{ |nRow,nCol,nKeyFlags| InterNetBrowser() },{ |nRow,nCol,nKeyFlags| oAni:AniPopUp() },,, .F.,, .T.,, .F., 21, 250,9,.F.)
else
  oAni := MSAniCreate( 0, 0, 180, 60,, "ADVC", .T., oMainWnd:oBar,,{ |nRow,nCol,nKeyFlags| (if(!oAni:Active,oAni:Activate(),oAni:DeActivate())) },,, .F.,, .T.,, .F., 11, 350,7,.F.)
  MSAniSetColor( oAni,CLR_WHITE,CLR_WHITE )
endif
MSAniGotop( oAni )
oMainWnd:SetColor(CLR_BLACK,CLR_WHITE)

oMainWnd:Cargo := oShortList

ACTIVATE WINDOW oMainWnd MAXIMIZED ;
			VALID  IIF(Abandona(),Final(STR0003),.F.);		//"T‚rmino Normal"
			ON INIT (ShowMsLogo(@oLogo),;
						MSAniActivate(oAni),; 
						Abertura(oMainWnd),;
                  AbrePLS(),;
						UserToolBar(@oUserBar),;
						MSAniUserDef( oAni,.t. ) ) ;
			ON RIGHT CLICK ShortCut(oShortList,oMainWnd,nRow,nCol)

RELEASE OBJECTS oFont, oShortList

SET RESOURCES TO

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ WriteDbg ³ Autor ³ Ary Medeiros			  ³ Data ³ 05/07/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao auxiliar para Depuracao 24 Horas						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGA24 - Compilar com /dDEBUG 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#IFDEF DEBUG
	 Function WriteDbg(cFunction,cValor)
	 FWrite(nDebug,cFunction+": "+cValor+CHR(13)+CHR(10))
	 Return nil
#ENDIF


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AbrePLS  ³ Autor ³ Ary Medeiros          ³ Data ³ 05/07/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao auxiliar														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AbrePLS()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis padroes do sistema										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MV_RELT	 := __RELDIR
MV_CENT	 := GetMV("MV_CENT")
MV_MILHAR := GetMV("MV_MILHAR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o simbolo das moedas 												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MV_SIMB1 := GetMV("MV_SIMB1")
MV_SIMB2 := GetMV("MV_SIMB2")
MV_SIMB3 := GetMV("MV_SIMB3")
MV_SIMB4 := GetMV("MV_SIMB4")
MV_SIMB5 := GetMV("MV_SIMB5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se lotes estao com validade vencida								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GETMV("MV_LOTVENC") == "N" .And. GETMV("MV_RASTRO") == "S"
	Processa({|lEnd| BloqData()},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) //"Verificando Data de Validade dos Lotes"###"Verificando Lotes com data de validade vencida ..."
EndIf
Return Nil


