#include "PROTHEUS.CH"
#include "PLSA140.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140 ³ Autor ³ Tulio Cesar          ³ Data ³ 13.07.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedir a tabela que deseja ver...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := OemtoAnsi(STR0011) //"Selecione a Tabela de Honorarios"
PRIVATE _cCodPad  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao de browse dos dados...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BF8->(DbSetOrder (1))
BF8->(dbGoTop())
BF8->(mBrowse(06,01,22,75,"BF8",nil,nil,nil,nil,2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA140CHA³ Autor ³ Tulio Cesar         ³ Data ³ 13.07.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ TDE - Tabela Dinamica de Eventos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Tulio Cesar³03.02.00³XXXXXX³ Inclusao de rotina de gravacao generica. ³±±
±±³ Tulio Cesar³03.02.00³XXXXXX³ Inicializador padrao de campos virtuais. ³±±
±±³ Tulio Cesar³30.08.01³XXXXXX³ Alteracoes para a versao 6.10            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140CHA()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis PRIVATE...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := { { OemtoAnsi(STR0004) ,'AxPesqui'    , 0 , K_Pesquisar  },; //'Pesquisar'
                        { OemtoAnsi(STR0005) ,'PLSA140MOV'  , 0 , K_Visualizar },; //'Visualizar'
                        { OemtoAnsi(STR0006) ,'PLSA140MOV'  , 0 , K_Incluir    },; //'Incluir'
                        { OemtoAnsi(STR0007) ,'PLSA140MOV'  , 0 , K_Alterar    },; //'Alterar'
                        { OemtoAnsi(STR0008) ,'PLSA140MOV'  , 0 , K_Excluir    } } //'Excluir'

PRIVATE cCadastro := BA8->(AllTrim(PLSRetTit("BA8"))+" [ "+AllTrim(BF8->BF8_DESCM)+" ] ")
PRIVATE cAlias    := "BA8"
PRIVATE cCodTab   := BF8->(BF8_CODINT+BF8_CODIGO)
PRIVATE cFiltro
PRIVATE lTemDig   := .F.
PRIVATE nTamCod   := PLSA140Tam()
_cCodPad  := BF8->BF8_CODPAD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a chamada de acordo com tipo...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "@BA8_FILIAL = '"+xFilial("BA8")+"' AND BA8_CODTAB = '"+cCodTab+"' AND D_E_L_E_T_ = ' '"
BA8->(DbSetOrder(4))
DbSelectArea("BA8")
SET FILTER TO &cFiltro
BA8->(MsSeek(xFilial("BA8")))

BA8->(mBrowse(ndLinIni,ndColIni,ndLinFin,ndColFin,cAlias,,,,,,,,,,,  ))
BA8->(DbClearFilter())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140MOV ³ Autor ³ Tulio Cesar       ³ Data ³ 13.07.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao da TDE.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA140()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140MOV(cAlias,nReg,nOpc)
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis LOCAL...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpcA      := 0
LOCAL nRecBA8  	 := BA8->(Recno())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oDlg
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE aVetTrab := {}
PRIVATE aChave
PRIVATE oEnchoice
PRIVATE oGet
PRIVATE bOK      := {|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. PLSA140DEL(nOpc) .And. PLSA140ESP(M->BA8_CODPAD,nOpc,M->BA8_CODTAB,M->BA8_CODPRO,oBrwHon),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
PRIVATE bCancel  := {||oDlg:End()}
PRIVATE oFolder
PRIVATE aCols    := {}
PRIVATE aHeader  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de Honorarios                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oBrwHon
PRIVATE aCabHon  := {}
PRIVATE aDadHon  := {}
PRIVATE aTrbHon  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do folder de procedimentos relacionados...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oBrwBDY
PRIVATE aCabBDY  := {}
PRIVATE aDadBDY  := {}
PRIVATE aTrbBDY  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta dicionario de dados                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a construcao do Dialogo com usuario...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Val(GetVersao(.F.)) >= 12 //Valida versão 12
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 003.2,010.3 TO 040,100.3 OF GetWndDefault()
Else
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
   Copy "BA8" TO Memory Blank
Else
   Copy "BA8" TO Memory
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta folder                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->BA8_ESPTPD == "0"
   	if Val(GetVersao(.F.)) >= 12 //Valida versão 12
		@ 135,001 FOLDER oFolder SIZE 355,197 OF oDlg PIXEL PROMPTS	 PLSRetTit("BD4"), OemtoAnsi(STR0013) //"Procedimentos Relacionados na Tabela Padrao"
	Else
		@ 102,001 FOLDER oFolder SIZE 355,197 OF oDlg PIXEL PROMPTS	 PLSRetTit("BD4"), OemtoAnsi(STR0013) //"Procedimentos Relacionados na Tabela Padrao"
	Endif
Else
   if Val(GetVersao(.F.)) >= 12 //Valida versão 12
		@ 135,001 FOLDER oFolder SIZE 355,197 OF oDlg PIXEL PROMPTS	 PLSRetTit("BD4")
	Else
		@ 102,001 FOLDER oFolder SIZE 355,197 OF oDlg PIXEL PROMPTS	 PLSRetTit("BD4")
	Endif
Endif

if Val(GetVersao(.F.)) >= 12 //Valida versão 12
	oEnchoice := MSMGET():New(cAlias,nReg,nOpc,,,,,{035,001,125,355},,,,,,oDlg,,,.F.)
Else
	oEnchoice := MSMGET():New(cAlias,nReg,nOpc,,,,,{015,001,100,355},,,,,,oDlg,,,.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta get do folder de Honorarios                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BD4" TO aCabHon For .T.

If nOpc == K_Incluir
   Store COLS Blank "BD4" TO aDadHon FROM aCabHon
Else
   BD4->(DbSetOrder(1))
   If BD4->(MsSeek(xFilial("BD4")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)))
      Store COLS "BD4" TO aDadHon FROM aCabHon VETTRAB aTrbHon While BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == BA8->(BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)
   Else
      Store COLS Blank "BD4" TO aDadHon FROM aCabHon
   EndIf
EndIf

oBrwHon := TPLSBrw():New(003,003,350,080,nil,oFolder:aDialogs[1],nil,,nil,nil,nil,.T.,nil,.T.,nil,aCabHon,aDadHon,.F.,"BD4",nOpc,"Honorarios",nil,nil,nil,aTrbHon,"PLSA140VIT()")
oBrwHon:oBrowse:oBrowse:bWhen := { || M->BA8_ANASIN == "1" } 
oBrwHon:bAfterAdd := { || Pl140VlLinha(oBrwHon,nOpc) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta get do folder de procedimentos relacionados...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->BA8_ESPTPD == "0"
   Store Header "BDY" TO aCabBDY For .T.

   If nOpc == K_Incluir
      Store COLS Blank "BDY" TO aDadBDY FROM aCabBDY
   Else
      BDY->(DbSetOrder(1))
      If BDY->(MsSeek(xFilial("BDY")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)))
         Store COLS "BDY" TO aDadBDY FROM aCabBDY VETTRAB aTrbBDY While BDY->(BDY_FILIAL+BDY_CODTAB+BDY_CDPADP+BDY_CODPRO) == BA8->(BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)
      Else
         Store COLS Blank "BDY" TO aDadBDY FROM aCabBDY
      EndIf
   EndIf

   oBrwBDY := TPLSBrw():New(003,003,350,080,nil,oFolder:aDialogs[2],nil,,nil,nil,nil,.T.,nil,.T.,nil,aCabBDY,aDadBDY,.F.,"BDY",nOpc,"Procedimentos Relacionados na Tabela Padrao",nil,nil,nil,aTrbBDY)
   oBrwBDY:oBrowse:oBrowse:bWhen := { || .T. }
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para atualizacoes...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Trata a exclusao nao podendo haver modificacoes...                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .Or. ;
      ( nOpc == K_Excluir .And. PLSA140EXC(M->BA8_CODTAB,M->BA8_CODPRO) )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Atualiza Enchoice...                                                     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      PLUPTENC("BA8",nOpc)

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Atualiza GetDados Honorario...                                           ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aChave := { {"BD4_CODPRO",M->BA8_CODPRO}, {"BD4_CODTAB",M->BA8_CODTAB}, {"BD4_CDPADP",M->BA8_CDPADP} }
      oBrwHon:Grava(aChave)

      If M->BA8_ESPTPD == "0"
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Atualiza GetDados Procedimentos relacionados...                          ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aChave := { {"BDY_CODPRO",M->BA8_CODPRO}, {"BDY_CODTAB",M->BA8_CODTAB}, {"BDY_CDPADP",M->BA8_CDPADP} }
         oBrwBDY:Grava(aChave)
      Endif
   Endif
EndIf

If nOpc == K_OK
	BF8->(MsSeek(xFilial("BF8")+BA8->BA8_CODTAB))
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz filtro...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("cFiltro") == "C"
		DbSelectArea("BA8")
		SET FILTER TO &cFiltro
	Endif
	BA8->(DbGoTo(nRecBA8))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140TAB ³ Autor ³ Tulio Cesar          ³ Data ³ 29.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta mascara virtualmente. Utilizado no campo BA8_CODPRO     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140Tab(cTipo,cCodTabPro,cOri)
LOCAL   cMascara   := "@R "
LOCAL   cRet
DEFAULT cCodTabPro := IF(cTipo=="B",BA8->BA8_CODTAB,M->BA8_CODTAB)
DEFAULT cOri       := "G"

BF8->(DbClearFilter())
BF8->(DbSetOrder(1))
If ! BF8->(MsSeek(xFilial("BF8")+cCodTabPro))
   If cOri == "G"
      cRet := "@!"+"%C"
   Else
      cRet := "@!"
   Endif
   Return(cRet)
Endif

While ! BF8->(Eof()) .And. BF8->(BF8_FILIAL+BF8_CODINT+BF8_CODIGO) == xFilial("BF8")+cCodTabPro
      cMascara += Replicate("!",Val(BF8->BF8_DIGITO))+BF8->BF8_SEPARA
BF8->(DbSkip())
Enddo

If cOri == "G"
   cRet := cMascara+"%C"
Else
   cRet := cMascara
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLS1400Del ³ Autor ³ Angelo Sperandio    ³ Data ³ 14.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de exclusao de registro na TDE                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140Del(nOpc)

LOCAL lRet		:= .T.
LOCAL aChaves 	:= {}
LOCAL nRecBA8   := BA8->(Recno())
LOCAL nOrdBA8   := BA8->(IndexOrd())
LOCAL bRest		:= { || BA8->(DbSetOrder(nOrdBA8)), BA8->(DbGoto(nRecBA8)) }
LOCAL cCodPad   := BA8->BA8_CODPAD
LOCAL cCodPro   := BA8->BA8_CODPRO 
LOCAL cCodOpe	:= PLSINTPAD()
If  nOpc # K_Excluir
	Return .T.
Endif

aadd(aChaves,{"BAA","BAA_FILIAL",xFilial("BAA"),"BAA_CODPAD",BA8->BA8_CODPAD,"BAA_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BAQ","BAQ_FILIAL",xFilial("BAQ"),"BAQ_CODPAD",BA8->BA8_CODPAD,"BAQ_CODPSA",BA8->BA8_CODPRO})    
aadd(aChaves,{"BB2","BB2_FILIAL",xFilial("BB2"),"BB2_CODPAD",BA8->BA8_CODPAD,"BB2_CODPSA",BA8->BA8_CODPRO})    
aadd(aChaves,{"BB9","BB9_FILIAL",xFilial("BB9"),"BB9_CODOPC",BA8->BA8_CODPRO}) 
aadd(aChaves,{"BBM","BBM_FILIAL",xFilial("BBM"),"BBM_CODPAD",BA8->BA8_CODPAD,"BBM_CODPSA",BA8->BA8_CODPRO})   
aadd(aChaves,{"BBN","BBN_FILIAL",xFilial("BBN"),"BBN_CODPAD",BA8->BA8_CODPAD,"BBN_CODPSA",BA8->BA8_CODPRO})  
aadd(aChaves,{"BC0","BC0_FILIAL",xFilial("BC0"),"BC0_CODPAD",BA8->BA8_CODPAD,"BC0_CODOPC",BA8->BA8_CODPRO})   
aadd(aChaves,{"BC6","BC6_FILIAL",xFilial("BC6"),"BC6_CODPAD",BA8->BA8_CODPAD,"BC6_CODPRO",BA8->BA8_CODPRO})  
aadd(aChaves,{"BD6","BD6_FILIAL",xFilial("BD6"),"BD6_CODOPE",cCodOpe,"BD6_CODPAD",BA8->BA8_CODPAD,"BD6_CODPRO",BA8->BA8_CODPRO})    
//aadd(aChaves,{"BD7","BD7_FILIAL",xFilial("BAA"),"BD7_CODPRO",BA8->BA8_CODPRO,"BD7_CODPAD",BA8->BA8_CODPAD})  se chequei na BD6 nao preciso checar em mais nenhuma tabela de movimentação    
aadd(aChaves,{"BDI","BDI_FILIAL",xFilial("BDI"),"BDI_CODPAD",BA8->BA8_CODPAD,"BDI_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BDJ","BDJ_FILIAL",xFilial("BDJ"),"BDJ_CODPAD",BA8->BA8_CODPAD,"BDJ_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BDN","BDN_FILIAL",xFilial("BDN"),"BDN_CODPAD",BA8->BA8_CODPAD,"BDN_CODOPC",BA8->BA8_CODPRO})      
aadd(aChaves,{"BDS","BDS_FILIAL",xFilial("BDS"),"BDS_CODPAD",BA8->BA8_CODPAD,"BDS_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BDU","BDU_FILIAL",xFilial("BDU"),"BDU_CODPAD",BA8->BA8_CODPAD,"BDU_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BDX","BDX_FILIAL",xFilial("BDX"),"BDX_CODPAD",BA8->BA8_CODPAD,"BDX_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BDY","BDY_FILIAL",xFilial("BDY"),"BDY_CDTBPD",BA8->BA8_CODPAD,"BDY_CODPRO",BA8->BA8_CODPRO})         
//aadd(aChaves,{"BE2","BE2_CODPRO",BA8->BA8_CODPRO,"BE2_CODPAD",BA8->BA8_CODPAD}) se chequei na BD6 nao preciso checar em mais nenhuma tabela de movimentação
aadd(aChaves,{"BE6","BE6_FILIAL",xFilial("BE6"),"BE6_CODPAD",BA8->BA8_CODPAD,"BE6_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BE9","BE9_FILIAL",xFilial("BE9"),"BE9_CODPAD",BA8->BA8_CODPAD,"BE9_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BEF","BEF_FILIAL",xFilial("BEF"),"BEF_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BEH","BEH_FILIAL",xFilial("BEH"),"BEH_CODPAD",BA8->BA8_CODPAD,"BEH_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BEI","BEI_FILIAL",xFilial("BEI"),"BEI_CODPAD",BA8->BA8_CODPAD,"BEI_CODPRO",BA8->BA8_CODPRO})     
//aadd(aChaves,{"BEJ","BEJ_CODPRO",BA8->BA8_CODPRO,"BEJ_CODPAD",BA8->BA8_CODPAD}) se chequei na BD6 nao preciso checar em mais nenhuma tabela de movimentação
aadd(aChaves,{"BFA","BFA_FILIAL",xFilial("BFA"),"BFA_CODPAD",BA8->BA8_CODPAD,"BFA_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BFD","BFD_FILIAL",xFilial("BFD"),"BFD_CODPAD",BA8->BA8_CODPAD,"BFD_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BFG","BFG_FILIAL",xFilial("BFG"),"BFG_CODPAD",BA8->BA8_CODPAD,"BFG_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BFP","BFP_FILIAL",xFilial("BFP"),"BFP_CODPAD",BA8->BA8_CODPAD,"BFP_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BG8","BG8_FILIAL",xFilial("BG8"),"BG8_CODPAD",BA8->BA8_CODPAD,"BG8_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BGD","BGD_FILIAL",xFilial("BGD"),"BGD_CODPAD",BA8->BA8_CODPAD,"BGD_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BGI","BGI_FILIAL",xFilial("BGI"),"BGI_CODPAD",BA8->BA8_CODPAD,"BGI_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BHD","BHD_FILIAL",xFilial("BHD"),"BHD_CODPAD",BA8->BA8_CODPAD,"BHD_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BHE","BHE_FILIAL",xFilial("BHE"),"BHE_CODPAD",BA8->BA8_CODPAD,"BHE_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BHK","BHK_FILIAL",xFilial("BHK"),"BHK_CODPAD",BA8->BA8_CODPAD,"BHK_CODPSA",BA8->BA8_CODPRO})    
aadd(aChaves,{"BI4","BI4_FILIAL",xFilial("BI4"),"BI4_CODPAD",BA8->BA8_CODPAD,"BI4_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BJ4","BJ4_FILIAL",xFilial("BJ4"),"BJ4_CODPAD",BA8->BA8_CODPAD,"BJ4_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BKB","BKB_FILIAL",xFilial("BKB"),"BKB_CODPAD",BA8->BA8_CODPAD,"BKB_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BKE","BKE_FILIAL",xFilial("BKE"),"BKE_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BKI","BKI_FILIAL",xFilial("BKI"),"BKI_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLD","BLD_FILIAL",xFilial("BLD"),"BLD_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLE","BLE_FILIAL",xFilial("BLE"),"BLE_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLE","BLE_FILIAL",xFilial("BLE"),"BLE_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLF","BLF_FILIAL",xFilial("BLF"),"BLF_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLF","BLF_FILIAL",xFilial("BLF"),"BLF_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLG","BLG_FILIAL",xFilial("BLG"),"BLG_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLH","BLH_FILIAL",xFilial("BLH"),"BLH_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLI","BLI_FILIAL",xFilial("BLI"),"BLI_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLK","BLK_FILIAL",xFilial("BLK"),"BLK_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLN","BLN_FILIAL",xFilial("BLN"),"BLN_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLN","BLN_FILIAL",xFilial("BLN"),"BLN_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLO","BLO_FILIAL",xFilial("BLO"),"BLO_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLO","BLO_FILIAL",xFilial("BLO"),"BLO_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLQ","BLQ_FILIAL",xFilial("BLQ"),"BLQ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BLQ","BLQ_FILIAL",xFilial("BLQ"),"BLQ_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLT","BLT_FILIAL",xFilial("BLT"),"BLT_CODPAD",BA8->BA8_CODPAD,"BLT_CODPSA",BA8->BA8_CODPRO})             
aadd(aChaves,{"BLU","BLU_FILIAL",xFilial("BLU"),"BLU_CODPAD",BA8->BA8_CODPAD,"BLU_CODPSA",BA8->BA8_CODPRO})       
aadd(aChaves,{"BLW","BLW_FILIAL",xFilial("BLW"),"BLW_CODPAD",BA8->BA8_CODPAD,"BLW_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLX","BLX_FILIAL",xFilial("BLX"),"BLX_CODPAD",BA8->BA8_CODPAD,"BLX_CODPSA",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLY","BLY_FILIAL",xFilial("BLY"),"BLY_CODPAD",BA8->BA8_CODPAD,"BLY_CODPRO",BA8->BA8_CODPRO})     
aadd(aChaves,{"BLY","BLY_FILIAL",xFilial("BLY"),"BLY_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BLZ","BLZ_FILIAL",xFilial("BLZ"),"BLZ_CODPAD",BA8->BA8_CODPAD,"BLZ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BMC","BMC_FILIAL",xFilial("BMC"),"BMC_CODPAD",BA8->BA8_CODPAD,"BMC_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BME","BME_FILIAL",xFilial("BME"),"BME_CODPAD",BA8->BA8_CODPAD,"BME_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BMG","BMG_FILIAL",xFilial("BMG"),"BMG_CODPAD",BA8->BA8_CODPAD,"BMG_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BMI","BMI_FILIAL",xFilial("BMI"),"BMI_CODPAD",BA8->BA8_CODPAD,"BMI_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BMM","BMM_FILIAL",xFilial("BMM"),"BMM_CODPAD",BA8->BA8_CODPAD,"BMM_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BMQ","BMQ_FILIAL",xFilial("BMQ"),"BMQ_CODPAD",BA8->BA8_CODPAD,"BMQ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BMT","BMT_FILIAL",xFilial("BMT"),"BMT_CODPAD",BA8->BA8_CODPAD,"BMT_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BMY","BMY_FILIAL",xFilial("BMY"),"BMY_CODPAD",BA8->BA8_CODPAD,"BMY_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BQJ","BQJ_FILIAL",xFilial("BQJ"),"BQJ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BQK","BQK_FILIAL",xFilial("BQK"),"BQK_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BQM","BQM_FILIAL",xFilial("BQM"),"BQM_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BQM","BQM_FILIAL",xFilial("BQM"),"BQM_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BQN","BQN_FILIAL",xFilial("BQN"),"BQN_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BQN","BQN_FILIAL",xFilial("BQN"),"BQN_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BQO","BQO_FILIAL",xFilial("BQO"),"BQO_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BQO","BQO_FILIAL",xFilial("BQO"),"BQO_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BQV","BQV_FILIAL",xFilial("BQV"),"BQV_CODPAD",BA8->BA8_CODPAD,"BQV_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BSM","BSM_FILIAL",xFilial("BSM"),"BSM_CODPAD",BA8->BA8_CODPAD,"BSM_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BSU","BSU_FILIAL",xFilial("BSU"),"BSU_CODPAD",BA8->BA8_CODPAD,"BSU_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BSZ","BSZ_FILIAL",xFilial("BSZ"),"BSZ_CODPAD",BA8->BA8_CODPAD,"BSZ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BT8","BT8_FILIAL",xFilial("BT8"),"BT8_CODPAD",BA8->BA8_CODPAD,"BT8_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BTC","BTC_FILIAL",xFilial("BTC"),"BTC_CODPAD",BA8->BA8_CODPAD,"BTC_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BTW","BTW_FILIAL",xFilial("BTW"),"BTW_CODPAD",BA8->BA8_CODPAD,"BTW_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BV3","BV3_FILIAL",xFilial("BV3"),"BV3_CODPAD",BA8->BA8_CODPAD,"BV3_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BV4","BV4_FILIAL",xFilial("BV4"),"BV4_CODPAD",BA8->BA8_CODPAD,"BV4_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BV5","BV5_FILIAL",xFilial("BV5"),"BV5_CODPAD",BA8->BA8_CODPAD,"BV5_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BV6","BV6_FILIAL",xFilial("BV6"),"BV6_CODPAD",BA8->BA8_CODPAD,"BV6_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BV7","BV7_FILIAL",xFilial("BV7"),"BV7_CODPAD",BA8->BA8_CODPAD,"BV7_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BV8","BV8_FILIAL",xFilial("BV8"),"BV8_CODPAD",BA8->BA8_CODPAD,"BV8_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BVE","BVE_FILIAL",xFilial("BVE"),"BVE_CODPAD",BA8->BA8_CODPAD,"BVE_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BVF","BVF_FILIAL",xFilial("BVF"),"BVF_CODPAD",BA8->BA8_CODPAD,"BVF_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BVH","BVH_FILIAL",xFilial("BVH"),"BVH_CODPAD",BA8->BA8_CODPAD,"BVH_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BVM","BVM_FILIAL",xFilial("BVM"),"BVM_CODPAD",BA8->BA8_CODPAD,"BVM_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BVX","BVX_FILIAL",xFilial("BVX"),"BVX_CODPAD",BA8->BA8_CODPAD,"BVX_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BW3","BW3_FILIAL",xFilial("BW3"),"BW3_CODPAD",BA8->BA8_CODPAD,"BW3_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BWC","BWC_FILIAL",xFilial("BWC"),"BWC_CODPAD",BA8->BA8_CODPAD,"BWC_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BWF","BWF_FILIAL",xFilial("BWF"),"BWF_CODPAD",BA8->BA8_CODPAD,"BWF_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BWM","BWM_FILIAL",xFilial("BWM"),"BWM_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BWM","BWM_FILIAL",xFilial("BWM"),"BWM_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BXF","BXF_FILIAL",xFilial("BXF"),"BXF_CODPAD",BA8->BA8_CODPAD,"BXF_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BYQ","BYQ_FILIAL",xFilial("BYQ"),"BYQ_CODPAD",BA8->BA8_CODPAD,"BYQ_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BYY","BYY_FILIAL",xFilial("BYY"),"BYY_CODPAD",BA8->BA8_CODPAD,"BYY_CODPRO",BA8->BA8_CODPRO})
aadd(aChaves,{"BZB","BZB_FILIAL",xFilial("BZB"),"BZB_CODOPC",BA8->BA8_CODPRO})
aadd(aChaves,{"BZL","BZL_FILIAL",xFilial("BZL"),"BZL_CODPAD",BA8->BA8_CODPAD,"BZL_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZM","BZM_FILIAL",xFilial("BZM"),"BZM_CODPAD",BA8->BA8_CODPAD,"BZM_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZQ","BZQ_FILIAL",xFilial("BZQ"),"BZQ_CODPAD",BA8->BA8_CODPAD,"BZQ_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZR","BZR_FILIAL",xFilial("BZR"),"BZR_CODPAD",BA8->BA8_CODPAD,"BZR_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZS","BZS_FILIAL",xFilial("BZS"),"BZS_CODPAD",BA8->BA8_CODPAD,"BZS_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZT","BZT_FILIAL",xFilial("BZT"),"BZT_CODPAD",BA8->BA8_CODPAD,"BZT_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZU","BZU_FILIAL",xFilial("BZU"),"BZU_CODPAD",BA8->BA8_CODPAD,"BZU_CODPSA",BA8->BA8_CODPRO})
aadd(aChaves,{"BZV","BZV_FILIAL",xFilial("BZV"),"BZV_CODPAD",BA8->BA8_CODPAD,"BZV_CODPSA",BA8->BA8_CODPRO})
//aadd(aChaves,{"BR8","BR8_CODPSA",BA8->BA8_CODPRO,"BR8_CODPAD",BA8->BA8_CODPAD})  

BA8->(DbClearFilter())
BA8->(DbSetOrder(3))
If BA8->(MsSeek(xFilial("BA8")+cCodPad+cCodPro))
	  cCodPad := BA8->BA8_CODPAD
	  cCodPro := BA8->BA8_CODPRO
      BA8->(DbSkip())
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se existe mais de 1 na tab din eventos pode excluir...                   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If BA8->(BA8_FILIAL+BA8_CODPAD+BA8_CODPRO) == xFilial("BA8")+cCodPad+cCodPro
         lRet := .T.
      Else
         lRet := PLSCHKDEL(aChaves)
      Endif
Endif
If Type("cFiltro") == "C"
	BA8->(DbSetFilter({||&cFiltro},cFiltro))
Endif
Eval(bRest)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140EXC ³ Autor ³ Tulio Cesar          ³ Data ³ 29.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tratamento para exclusao de uma TDE.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140EXC(cCodTab,cCodPro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lRet := .T.
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140ESP ³ Autor ³ Tulio Cesar          ³ Data ³ 29.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o espelhamento para a tabela padrao de saude.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140ESP(cCodPad,nOpc,cCodTab,cCodPro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lRet     := .T.
LOCAL cDado
LOCAL nReg     := 0
LOCAL lExcEsp
LOCAL nInd
LOCAL cCampo
LOCAL nRecBA8  := BA8->(Recno())
LOCAL lInclui  := (nOpc == K_Incluir)
LOCAL lNovo    := lInclui
LOCAL nPos
LOCAL nRegBA8  := 0
LOCAL nOpcP	   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for visualizacao sai...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Visualizar
   Return(.T.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente se nao for de empresa ou Espelhar for sim...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BF8->(DbSetOrder(1))
If ! BF8->(MsSeek(xFilial("BF8")+cCodTab))
   QOUT("PLS - verifique Integridade Arquivo BF8")
   Return(.F.)
Endif

If BF8->BF8_ESPTPD <> "1" //.Or. ! Empty(BF8->BF8_CODEMP)
   Return(.T.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata a exclusao da TDE...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA8->(DbClearFilter())

If nOpc == K_Excluir
   BA8->(DbSetOrder(3))
   If BA8->(MsSeek(xFilial("BA8")+cCodPad+cCodPro))
      BA8->(DbSkip())
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se existe mais de 1 na tab din eventos nao exclui...                     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If BA8->(BA8_FILIAL+BA8_CODPAD+BA8_CODPRO) == xFilial("BA8")+cCodPad+cCodPro
         lExcEsp := .F.
      Else
         lExcEsp := .T.
      Endif
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BA8 no registro original...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA8->( dbGoto(nRecBA8) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Espelhamento Tabela Padrao Saude...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> K_Incluir
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ E um processo diferente de inclusao devo posicionar na tab padrao...     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BR8->(DbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao achei algo esta errado...                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BR8->(Found())
	/*
		QOUT("PLS - verifique Integridade arquivo BR8 PLSA140")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desfaz filtro...                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("cFiltro") == "C"
			DbSelectArea("BA8")
			SET FILTER TO &cFiltro
		Endif
		BA8->(DbGoTo(nRecBA8))
		Return(.F.)
	*/
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alteração feita pelo Bops 00000119336                                    ³
		//³ Está sendo feita uma verificação e correção da base, caso não seja       ³
		//³ localizado o registro da TDE na Tabela Padrão.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgAlert(STR0017)//"Existe um problema de Integridade e o registro na Tabela Padrão vai ser recriado"
		//BA8->( RecLock("BA8") )
		//	BA8->(DbDelete())
		//BA8->( MsUnlock() )
		lExcEsp := .F.
     	lNovo := .T.
   	    //BR8->(RecLock("BR8",lNovo))
   	    //BR8->BR8_FILIAL := xFilial("BR8") //filial e padrao
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se achei aloco o registro...                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BR8->(RecLock("BR8",.F.))
		lNovo := .F.
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ E um processo diferente de inclusao devo posicionar na tab padrao...     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BR8->(DbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))

	lNovo := lInclui .And. !BR8->(Found())

Endif
BR8->(RecLock("BR8",lNovo))
BR8->BR8_FILIAL := xFilial("BR8") //filial e padrao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao dos atributos definidos no BR7 (para ficar aberto)...           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nOpc == K_Incluir .Or. nOpc == K_Alterar
       BR7->(DbSetOrder(1))
       BR7->(MsSeek(xFilial("BR7")))

	   IF nOpc == K_Incluir
           nOpcP := 3
       Else
           nOpcP := 4
       Endif

       While ! BR7->(Eof())
             If lNovo .And. BR7->BR7_PROCESS $ "1,3"
                cDado  := &("M->"+AllTrim(BR7->BR7_FLDTDE))
                cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                &cCampo := cDado
             Else
                If     BR7->BR7_PROCES == "3"
                       cDado  := &("M->"+AllTrim(BR7->BR7_FLDTDE))
                       cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                       &cCampo := cDado
                ElseIf BR7->BR7_PROCES == "2" .And. ( nOpc == K_Excluir .Or. nOpc == K_Alterar )
                       cDado  := &("M->"+AllTrim(BR7->BR7_FLDTDE))
                       cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                       &cCampo := cDado
                ElseIf BR7->BR7_PROCES == "1" .And. nOpc == K_Incluir .And. lNovo
                       cDado  := &("M->"+AllTrim(BR7->BR7_FLDTDE))
                       cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                       &cCampo := cDado
                Endif
             Endif
       BR7->(DbSkip())
       Enddo

       If lInclui
          BR8->BR8_BENUTL := "0"
          BR8->BR8_TPPROC := BF8->BF8_TPPROC
       Endif

ElseIf nOpc == K_Excluir .And. lExcEsp
       nOpcP := 5
	   BR8->(DbDelete())
Endif

BR8->(MsUnLock())

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Integração PLS x GRC 	   ³
//³Chamando a geração do XML...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
if GetNewPar("MV_PLINGRC",.F.)
  If nOpcP > 0
    SET DELETED OFF
    ControlInt("BR8",3,BR8->BR8_FILIAL + BR8->BR8_CODPSA + BR8->BR8_CODPAD,"N",str(nOpcP))
    SET DELETED ON
  EndIf
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desfaz filtro...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("cFiltro") == "C"
   DbSelectArea("BA8")
   SET FILTER TO &cFiltro
Endif
BA8->(DbGoTo(nRecBA8))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140TB  ³ Autor ³ Tulio Cesar          ³ Data ³ 29.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta mascara virtualmente. Utilizado no campo BR8_CODPRO     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140Tb(cTipo,cCodTabPro,cOri)
LOCAL   cMascara   := "@R "
LOCAL   cRet
LOCAL   nRecBF8    := BF8->(Recno())
DEFAULT cCodTabPro := IF(cTipo=="B",BR8->BR8_CODPAD,BR8->BR8_CODPSA)
DEFAULT cOri       := "G"

BF8->(DbClearFilter())

BF8->(DbSetOrder(1))
If ! BF8->(MsSeek(xFilial("BF8")+cCodTabPro))
   If cOri == "G"
      cRet := "@!"+"%C"
   Else
      cRet := "@!"
   Endif
   Return(cRet)
Endif

While ! BF8->(Eof()) .And. BF8->(BF8_FILIAL+BF8_CODINT+BF8_CODIGO) == xFilial("BF8")+cCodTabPro
      cMascara += Replicate("!",Val(BF8->BF8_DIGITO))+BF8->BF8_SEPARA
BF8->(DbSkip())
Enddo

BF8->(DbGoTo(nRecBF8))

If cOri == "G"
   cRet := cMascara+"%C"
Else
   cRet := cMascara
Endif

Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140EMP ³ Autor ³ Michele Tatagiba     ³ Data ³ 17.05.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a Tabela de Honorario selecionada e uma tabela    ³±±
±±³          ³ de empresa.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140EMP()
LOCAL lRet := .T.

BF8->(DBSetOrder(1))
If BF8->(MsSeek(xFilial("BF8")+M->BA8_CODTAB))
   //If !Empty(BF8->BF8_CODEMP)
   //   lRet := .T.
   //Endif
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140PRO ³ Autor ³ Tulio Cesar          ³ Data ³ 17.05.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o codigo do procedimento da TDE                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA140PRO()
//LOCAL lRet := ExistChav("BA8",M->BA8_CODTAB+M->BA8_CODPRO,1)
LOCAL lRet := ExistChav("BA8",M->BA8_CODTAB+M->BA8_CDPADP+M->BA8_CODPRO,1)
LOCAL cChar:= ""
LOCAL nInd

If ! lRet
   Return(lRet)
Endif

If Len(AllTrim(M->BA8_CODPRO)) <> nTamCod
   MsgInfo(OemtoAnsi(STR0014)) //"Tamanho do Codigo Maior ou Menor que o parametrizado na estrutura"
   Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se todos os caracteres sao numeros                              ³
//³ Apenas caso o tipo de tabela tenha digito verificador                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lTemDig
    For nInd := 1 To Len(M->BA8_CODPRO)
        cChar := Substr(M->BA8_CODPRO,nInd,1)
        If isAlpha(cChar)
           Help(" ", 1, "ONLYNUM")
           Return(.F.)
        Endif
    Next
    M->BA8_CODPRO := Subs(M->BA8_CODPRO,1,nTamCod)+Modulo11(M->BA8_CODPRO)
Endif

lRet := ExistChav("BA8",M->BA8_CODTAB+M->BA8_CDPADP+M->BA8_CODPRO,1)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA140TAM ³ Autor ³ Tulio Cesar          ³ Data ³ 17.05.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o codigo do procedimento da TDE                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA140Tam()
LOCAL nTam := 0
LOCAL nReg := BR4->(Recno())
LOCAL nOrd := BR4->(IndexOrd())

BR4->(DbSetOrder(1))
If BR4->(MsSeek(xFilial("BR4")+BF8->BF8_CODPAD))
   While ! BR4->(Eof()) .And. BR4->(BR4_FILIAL+BR4_CODPAD) == xFilial("BR4")+BF8->BF8_CODPAD
         If BR4->BR4_DIGVER $ "0, "
            nTam    += Val(BR4->BR4_DIGITO)
         Else
            lTemDig := .T.
         Endif
   BR4->(DbSkip())
   Enddo
Endif

BR4->(DbGoTo(nReg))
BR4->(DbSetOrder(nOrd))

Return(nTam)



Function PLSA140VIT()
LOCAL lRet := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa composicao na seguinte regra...                                    ³
//³                                                                          ³
//³ Unidade parametrizada 1 ou '' - Calculada  ->   Ref deve ser maior que 0 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD3->(DbSetOrder(1))
If BD3->(MsSeek(xFilial("BD3")+M->BD4_CODIGO))
   If     BD3->BD3_TIPVAL $ "1, " .And. M->BD4_VALREF == 0
          SX3->(DbSetOrder(2))
          SX3->(MsSeek("BD4_VALREF"))
          MsgInfo(OemtoAnsi(STR0015) + AllTrim(X3TITULO()) + OemtoAnsi(STR0016)) //"Para este lancamento o campo " " deve ser maior que zero"
          lRet := .F.
   Endif
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ OemtoAnsi(STR0004)	,'AxPesqui'		, 0 , K_Pesquisar	, 0, .F.},; //'Pesquisar'
						{ OemtoAnsi(STR0012)		,'PLSA140CHA'	, 0 , K_Incluir 	, 0, Nil}}//"Selecionar"
						
If PLSALIASEXI("BO1")						
	aAdd( aRotina, {STR0022,	'PLSAEVEXP(BF8->BF8_CODINT,BF8->BF8_CODIGO,BF8->BF8_CODPAD)' , 0, K_Incluir, 0, NIL } ) //"Exportar Excel"
	aAdd( aRotina, {STR0023,	'PLSAEVIMP'														 , 0, K_Incluir, 0, NIL } ) //"Importar Excel"
	aAdd( aRotina, {STR0024,'PLSAEV01(BF8->BF8_CODINT,BF8->BF8_CODIGO,BF8->BF8_CODPAD)'	 , 0, K_Incluir, 0, NIL } ) //"Reajuste Manual"
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PL140VldVi ³ Autor ³ Microsiga          ³ Data ³ 29/06/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Verifica se a vigencia informada e inferior a data final de ³±±
±±³           ³ uma vigencia ja informada.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL140VldVi(dData,cUnidade,cOpe)
Local lRet       := .T.
Local nCont      := 0
Local nPosUnid   := 0
Local nPosVigIni := 0
Local nPosVigFim := 0
Default dData    := ""
Default cUnidade := ""
Default cOpe     := ""

If Empty(cUnidade)
    MsgInfo(STR0018)//"Informe a Unidade de Medida"
    lRet := .F.
    Return(lRet)
EndIf

If cOpe == "I" .And. !Empty(dData) .And. !Empty(M->BD4_VIGFIM) .And. dData > M->BD4_VIGFIM
    MsgInfo(STR0020)//"A data da Vigência Início informada é superior a data da Vigência Fim"
    lRet := .F.
    Return(lRet)
ElseIf cOpe == "F" .And. !Empty(M->BD4_VIGINI) .And. !Empty(dData) .And. dData < M->BD4_VIGINI
    MsgInfo(STR0021)//"A data da Vigência Fim informada é inferior a data da Vigência Início"
    lRet := .F.
    Return(lRet)
EndIf

nPosUnid   := Ascan(oBrwHon:aHeader,{|x| x[2] == "BD4_CODIGO"})
nPosVigIni := Ascan(oBrwHon:aHeader,{|x| x[2] == "BD4_VIGINI"})
nPosVigFim := Ascan(oBrwHon:aHeader,{|x| x[2] == "BD4_VIGFIM"})

For nCont := 1 To Len(oBrwHon:aCols)
    If oBrwHon:lInAddLine
        If Alltrim(oBrwHon:aCols[nCont][nPosUnid]) == Alltrim(cUnidade) .And. ;
        dData >= oBrwHon:aCols[nCont][nPosVigIni] .And. ;
        dData <= oBrwHon:aCols[nCont][nPosVigFim] .And. ;
        !oBrwHon:aCols[nCont][Len(oBrwHon:aHeader)+1]
            MsgInfo(STR0019)//"A data informada está entre um intervalo de vigências já utilizado"
            lRet := .F.
            Exit
        EndIf
    Else
        If oBrwHon:Linha() <> nCont .And. ;
        Alltrim(oBrwHon:aCols[nCont][nPosUnid]) == Alltrim(cUnidade) .And. ;
        dData >= oBrwHon:aCols[nCont][nPosVigIni] .And. ;
        dData <= oBrwHon:aCols[nCont][nPosVigFim] .And. ;
        !oBrwHon:aCols[nCont][Len(oBrwHon:aHeader)+1]
            MsgInfo(STR0019)//"A data informada está entre um intervalo de vigências já utilizado"
            lRet := .F.
            Exit
        EndIf
    EndIf
Next

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ AjustaSXB  ³ Autor ³ Microsiga          ³ Data ³ 29/06/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Ajusta SX3                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BD4_VIGINI")) .And. Alltrim(SX3->X3_VALID) <> 'PL140VldVi(M->BD4_VIGINI,M->BD4_CODIGO,"I")'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'PL140VldVi(M->BD4_VIGINI,M->BD4_CODIGO,"I")'
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("BD4_VIGFIM")) .And. Alltrim(SX3->X3_VALID) <> 'PL140VldVi(M->BD4_VIGFIM,M->BD4_CODIGO,"F")'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'PL140VldVi(M->BD4_VIGFIM,M->BD4_CODIGO,"F")'
	SX3->(MsUnlock())
EndIf

Return


STATIC FUNCTION Pl140VlLinha(oBrwHon,nOpc)

Local nCodProc:=GdFieldPos("BD4_CODPRO",oBrwHon:AHEADER)
Local nCodTabe:=GdFieldPos("BD4_CODTAB",oBrwHon:AHEADER)
Local nCodPads:=GdFieldPos("BD4_CDPADP",oBrwHon:AHEADER)
Local nUnMed  :=GdFieldPos("BD4_CODIGO",oBrwHon:AHEADER)
Local nDtVigIni:=GdFieldPos("BD4_VIGINI",oBrwHon:AHEADER)
Local nDtVigFim:=GdFieldPos("BD4_VIGFIM",oBrwHon:AHEADER)




Local cCodProc	:=""
Local cCodTabe	:=""
Local cCodPads	:=""
Local cUnMed  	:=""
Local lRet		:=.T.
Local i			:=0    
Local nExite	:=0
Local cDtVigIni	:=""
Local cDtVigFim	:=""



If nCodProc > 0 .and. (nOpc == K_Incluir .or. nOpc ==K_Alterar) 
		For i:=1 to Len(oBrwHon:ACOLS)
        	If !Empty(oBrwHon:ACOLS[i,nCodProc])
        	   cCodProc:=oBrwHon:ACOLS[i,nCodProc]
        	   cCodTabe:=oBrwHon:ACOLS[i,nCodTabe]
        	   cCodPads:=oBrwHon:ACOLS[i,nCodPads]
        	Else 
        	   If Empty(cCodProc)     // Tratamento para que seja preenchido esse campos para que na hora da gravação não grave em branco assim não exibindo no browse                      
        	   		cCodProc:= M->BA8_CODPRO
        	   		cCodTabe:= M->BA8_CODTAB
        	   		cCodPads:= M->BA8_CDPADP 
        	   Endif		   

       	   		oBrwHon:ACOLS[i,nCodProc]:= cCodProc
       	   		oBrwHon:ACOLS[i,nCodTabe]:= cCodTabe
       	   		oBrwHon:ACOLS[i,nCodPads]:= cCodPads    
        	   
        	   cUnMed		:=oBrwHon:ACOLS[i,nUnMed]
        	   cDtVigIni	:=oBrwHon:ACOLS[i,nDtVigIni]
			   cDtVigFim	:=oBrwHon:ACOLS[i,nDtVigFim]
        	Endif
		
		Next i
		
		
		For i:=1 to Len(oBrwHon:ACOLS)
        	If Empty(oBrwHon:ACOLS[i,nCodProc])
        	   oBrwHon:ACOLS[i,nCodProc]:= cCodProc
        	   oBrwHon:ACOLS[i,nCodTabe]:= cCodTabe
        	   oBrwHon:ACOLS[i,nCodPads]:= cCodPads
        	Endif
        	
        	If oBrwHon:ACOLS[i,nUnMed] == cUnMed  .and. oBrwHon:ACOLS[i,nDtVigIni]>=cDtVigIni .and.  oBrwHon:ACOLS[i,nDtVigFim] <=cDtVigFim
        		nExite++      
        		If nExite >1
        		    MsgStop("Unidade de medida já existente","Atenção")
				    lRet:=.f.
					nSize := Len(oBrwHon:aCols)
					aDel(oBrwHon:aCols,I)
					aSize(oBrwHon:aCols,nSize-1)
				Endif	
        	Endif
		Next i
Endif	


oBrwHon:Refresh()


Return  lRet