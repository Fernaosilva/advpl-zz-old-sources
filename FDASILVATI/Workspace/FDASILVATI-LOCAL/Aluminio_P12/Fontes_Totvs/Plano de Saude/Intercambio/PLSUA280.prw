#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "COLORS.CH"
#IFDEF TOP
       #include "TOPCONN.CH"
#ENDIF       

STATIC _nH
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSUA280Ё Autor Ё Antonio de Padua       Ё Data Ё 14.05.02 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Cadastro de Layout Modelo OffLine                          Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSUA280()                                                 Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus 5.08                                     Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUA280
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define opcoes da rotina...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aRotina  :=    { { STRPL01             , 'AxPesqui'   , 0 , K_Pesquisar  },; 
                          { STRPL02       , 'PLSUA280MOV' , 0 , K_Visualizar },;
       				      { STRPL03          , 'PLSUA280MOV' , 0 , K_Incluir    },;
   						  { STRPL04	       , 'PLSUA280MOV' , 0 , K_Alterar    },;
                          { STRPL05	       , 'PLSUA280MOV' , 0 , K_Excluir    }}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o cabecalho da tela de atualizacoes                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cAlias    := "BUU"
PRIVATE cCadastro := PLSRetTit(cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama mBrowse padrao...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BUU->(DbSetOrder(1))
BUU->(DbSeek(xFilial("BUU")))
BUU->(mBrowse(06,01,22,75,'BUU',,,20))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSUA280Mov Ё Autor Ё Antonio de Padua   Ё Data Ё 14.05.02 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Modulo de Manutencao dos Layouts PTU                      Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLSUA280Mov(cAlias,nReg,nOpc)                             Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSUA280                                                  Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUA280Mov(cAlias,nReg,nOpc)
Local I__f := 0

LOCAL cTitulo
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da EnchoiceBar...                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL bOK     := {|| nOpca := 1,If( PLSUA280OK(nOpc,M->BUU_CODIGO), ;
                      oDlgFolder:End(),nOpca:=2),If(nOpca==1,oDlgFolder:End(),.F.) }
LOCAL bCancel := {||oDlgFolder:End()}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Controle de lock de registro...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддд-дддддддддддддддддддддддды
LOCAL lLock   := .F.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis genericas...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nOpcx        := nOpc
PRIVATE nOpca        := 0
PRIVATE cChave       := Space(06)
PRIVATE nInd         := 0            
PRIVATE cCodLin      := Space(06)
PRIVATE bFilter                                

If nOpc <> K_Incluir
   cChave  := BUU->(BUU_CODIGO)
   cnChave := BUU->(BUU_CODIGO)+"1"
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da enchoice...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cAliasEnc    := "BUU"
PRIVATE nRegEnc      := nReg
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define folders...                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oDlgFolder
PRIVATE oFolder
PRIVATE oFldLinhas
PRIVATE oFldCampos
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define aCols e a aHeader...                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aCols        := {}
PRIVATE aHeader      := {}   

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Arquivos do Layout ...                                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oBrwArq
PRIVATE aCabArq := {}
PRIVATE aDadArq := {}
PRIVATE aTrbArq := {}

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Arquivos dos Parametros...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oBrwPar
PRIVATE aCabPar := {}
PRIVATE aDadPar := {}
PRIVATE aTrbPar := {}

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Linhas do Layout ...                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oBrwLin
PRIVATE aCabLin := {}
PRIVATE aDadLin := {}
PRIVATE aTrbLin := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Campos das Linhas...                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oBrwCam
PRIVATE aCabCam := {}
PRIVATE aDadCam := {}
PRIVATE aTrbCam := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta ,M->??? para enchoice...                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Incluir
   Copy cAliasEnc To Memory Blank
Else
   Copy cAliasEnc TO MEMORY
EndIf

n := 1

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a GetDados do Folder Arquivos                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BU7" TO aCabArq For .T.

If nOpcx == K_Incluir
   Store COLS Blank "BU7" TO aDadArq FROM aCabArq
Else
   BU7->(DbSetOrder(1))
   If ! BU7->(DbSeek(xFilial("BU7")+cnChave))
      Store COLS Blank "BU7" TO aDadArq FROM aCabArq
   Else
      Store COLS "BU7" TO aDadArq FROM aCabArq VETTRAB aTrbArq While xFilial("BU7")+cnChave == BU7->(BU7_FILIAL+BU7_CODLAY)+"1"
   Endif
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a GetDados do Folder Parametros                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BU8" TO aCabPar For .T.

If nOpcx == K_Incluir
   Store COLS Blank "BU8" TO aDadPar FROM aCabPar
Else
   BU8->(DbSetOrder(1))
   If ! BU8->(DbSeek(xFilial("BU8")+cChave))
      Store COLS Blank "BU8" TO aDadPar FROM aCabPar
   Else
      Store COLS "BU8" TO aDadPar FROM aCabPar VETTRAB aTrbPar While xFilial("BU8")+cChave == BU8->(BU8_FILIAL+BU8_CODLAY)
   Endif
Endif


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a GetDados do Folder Linhas                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BUV" TO aCabLin For .T.

If nOpcx == K_Incluir
   Store COLS Blank "BUV" TO aDadLin FROM aCabLin
Else
   BUV->(DbSetOrder(1))
   If ! BUV->(DbSeek(xFilial("BUV")+cChave))
      Store COLS Blank "BUV" TO aDadLin FROM aCabLin
   Else
      Store COLS "BUV" TO aDadLin FROM aCabLin VETTRAB aTrbLin While xFilial("BUV")+cChave == BUV->(BUV_FILIAL+BUV_CODLAY)
   Endif
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a GetDados do Folder Campos                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BUX" TO aCabCam For .T.

If nOpcx == K_Incluir
   Store COLS Blank "BUX" TO aDadCam FROM aCabCam
Else
   BUX->(DbSetOrder(1))
   If BUX->(DbSeek(xFilial("BUX")+cChave))
      Store COLS "BUX" TO aDadCam FROM aCabCam VETTRAB aTrbCam While xFilial("BUX")+cChave == BUX->(BUX_FILIAL+BUX_CODLAY)
   Else
      Store COLS Blank "BUX" TO aDadCam FROM aCabCam
   Endif
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetEnch("") 
DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Folder...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 @ 060,003 FOLDER oFldLinhas SIZE 350,130 OF oDlgFolder              PIXEL	PROMPTS	"Arquivos","Parametros","Linhas","Campos"

oFldLinhas:bChange := { || UA280Chg() }

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Enchoice dos Dados Gerais ...                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Zero(); MsMGet():New(cAliasEnc,nRegEnc,nOpc,,,,,{012,003,061,350},,,,,,oDlgFolder,,,.F.)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Browse dos Parametros                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oBrwPar            := TPLSBrw():New(004,005,350,125,nil  ,oFldLinhas:aDialogs[2],nil    , nil      ,nil    ,nil  , nil, .T.   ,nil  ,.T.   ,nil   ,aCabPar ,aDadPar    ,.F.      ,"BU8" ,nOpcx,"Parametros",,nil   ,nil,aTrbPar,,)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Browse das Linhas                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oBrwLin            := TPLSBrw():New(004,005,350,125,nil  ,oFldLinhas:aDialogs[3],nil    , nil      ,nil    ,nil  , nil, .T.   ,nil  ,.T.   ,nil   ,aCabLin ,aDadLin    ,.F.      ,"BUV" ,nOpcx,"Linhas",,nil   ,nil,aTrbLin,,)
oBrwLin:bLostFocus := {|| cCodLin := oBrwLin:aCols[oBrwLin:Linha(),oBrwLin:PlRetPos("BUV_CODLIN")]}
oBrwLin:bChange    := {|| Eval(oBrwLin:bLostFocus), ChangeBRW()} 
Eval(oBrwLin:bLostFocus)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Browse dos campos 											Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
bFilter          := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BUX_CODLIN",aHeader)]==cCodLin }
oBrwCam          := TPLSBrw():New(004,005,350,125,nil  ,oFldLinhas:aDialogs[4],nil    , nil       ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aCabCam   ,aDadCam ,.F.      ,"BUX" ,nOpcx,"Campos",nil,nil,nil,aTrbCam,,,bFilter)
oBrwCam:oPai     := oBrwLin
oBrwCam:aOrigem  := {"BUV_CODLIN"}
oBrwCam:aRelac   := {"BUX_CODLIN"}

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Browse dos Arquivos...                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//aCols   := aClone(aDadArq)
//aHeader := aClone(aCabArq)
oBrwArq            := TPLSBrw():New(004,005,350,125,nil  ,oFldLinhas:aDialogs[1],nil    , nil      ,nil    ,nil  , nil, .T.   ,nil  ,.T.   ,nil   ,aCabArq,aDadArq,.F.      ,"BU7" ,nOpcx,"Arquivos",,nil   ,nil,aTrbArq,,)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa o dialogo...                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar(oDlgFolder,bOK,bCancel,.F.,{})
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trata atualizacao dos dados...  
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == K_OK

   If nOpcx <> K_Visualizar
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Inicio da Transacao...                                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
      Begin Transaction

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Layout...                                                           Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      PLUPTENC("BUU",nOpc)

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Arquivos...                                                         Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {} 
      aadd(aChave,{"BU7_CODLAY",M->BUU_CODIGO})
      aadd(aChave,{"BU7_TIPOLT","1"})      
      oBrwArq:nOpcx := nOpc
      oBrwArq:Grava(aChave,.F.)

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Parametros...                                                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      if nOpcx == K_Excluir
         PLUParSX1(oBrwPar:aHeader,oBrwPar:aCols,M->BUU_CODIGO,2)
      Else
         PLUParSX1(oBrwPar:aHeader,oBrwPar:aCols,M->BUU_CODIGO,1)      
      endif                                                      
      
      aChave := {} 
      aadd(aChave,{"BU8_CODLAY",M->BUU_CODIGO})
      oBrwPar:Grava(aChave,.F.)
      
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Linhas...                                                           Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {} 
      aadd(aChave,{"BUV_CODLAY",M->BUU_CODIGO})
      oBrwLin:Grava(aChave,.F.)

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Campos....                                                          Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
      aChave := {} 
      aadd(aChave,{"BUX_CODLAY",M->BUU_CODIGO})
      oBrwCam:Grava(aChave,.F.)      

      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Libera Lock...                                                      Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If lLock
         BUU->(MsUnLock())
      Endif 
        
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fim do controle de semafaro iniciado em PLSUA280OK                   Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpcx == K_Incluir
         PLSFechaSem(_nH,"PLSUA280.SMF")
      Endif   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fim da Transacao...                                                 Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      End Transaction
   Endif   
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSUA280OK Ё Autor Ё Antonio de Padua    Ё Data Ё 14.05.02 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Verifica processo de atualizacao...                        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUA280OK(nOpc,cChave)     
LOCAL lRet    := Eval( { || oBrwLin:TudoOK() })

If lRet
   If nOpc == K_Incluir
//      lRet := MsgYesNo("Confirma a inclusao do contrato/familia")
      
      _nH := PLSAbreSem("PLSUA280.SMF")
   Endif   
Endif                   

If lRet
   PlsEndBrw()
Endif  

Return(lRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ     
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё A260CHG    Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.01 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Change do Folder...                                        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function UA280Chg()
If oFldLinhas:nOption == 4                                                   
   If Empty(oBrwLin:aCols[oBrwLin:Linha(),oBrwLin:PlRetPos("BUV_CODLIN")]) .And. !(oBrwLin:aCols[oBrwLin:Linha(),Len(oBrwLin:aHeader)+1])
      MsgInfo("Informe uma linha")
      oFldLinhas:SetOption(3)
      Return(.F.)
   Endif   
Endif

Return
                      

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё ChangeBrw  Ё Autor Ё Eduardo Motta       Ё Data Ё 16.10.01 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza as GETDADOS de acordo com a localidade            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ChangeBrw()
oBrwCam:ForceRefresh(oBrwLin)
Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Fun┤└o    ЁPLUParSX1 ╨ Autor Ё AP5 IDE            ╨ Data Ё  22/05/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descri┤└o Ё Verifica a existencia das perguntas criando-as caso seja   ╨╠╠
╠╠╨          Ё necessario (caso nao existam).                             ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Programa principal                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
Se nTipo == 1 
   Adiciono as Perguntas no X1
Se nTipo == 2
   Excluo as Perguntas no X1   
/*/

Static Function PLUParSX1(aheader,acols,cCodigo,nTipo)

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := "PLU" + Substr(cCodigo,4,3)
                      
For i:=1 to Len(oBrwPar:aCols)
   if  !oBrwPar:aCols[I,6]
      aAdd(aRegs,{cPerg,Substr(oBrwPar:aCols[I,1],2,2),Substr(oBrwPar:aCols[I,2],1,19)+;
       "?","","","mv_ch"+Substr(oBrwPar:aCols[I,1],3,1),oBrwPar:aCols[I,3],oBrwPar:aCols[I,4],;
      00,0,"G","","mv_par"+Substr(oBrwPar:aCols[I,1],2,2),"","","","","","","","","","","","","","","","","","","","","","","","",oBrwPar:aCols[I,5],""})
   Endif   
Next 


For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
        if AllTrim(oBrwPar:aCols[I,2]) > ""
           RecLock("SX1",.T.)
           For j:=1 to FCount()
             If j <= Len(aRegs[i])
                 FieldPut(j,aRegs[i,j])
             Endif
           Next
           MsUnlock()
        Endif   
    Else
       if nTipo == 2
          RecLock("SX1",.F.)
          dbDelete()
          MsUnlock()
       Else
          RecLock("SX1",.F.)
          For j:=3 to FCount()
              If j <= Len(aRegs[i])
                  FieldPut(j,aRegs[i,j])
              Endif
          Next
          MsUnlock()   
       endif        
    Endif
Next

dbSelectArea(_sAlias)

Return


