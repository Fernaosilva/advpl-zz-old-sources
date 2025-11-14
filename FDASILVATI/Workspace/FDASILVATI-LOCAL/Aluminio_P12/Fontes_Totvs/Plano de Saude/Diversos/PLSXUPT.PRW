/*/ 
Pls,

Houve em um momento um erro na distribuicao do cadastro de tipo de
participacao do servico.

Onde deveria estar 0 (zero) estava O (de orelha).

Favor rodar o updates abaixo

UPDATE BWT010 SET BWT_CODPAR = '0' WHERE BWT_CODPAR = 'O'
UPDATE BKC010 SET BKC_CODPAR = '0' WHERE BKC_CODPAR = 'O'
UPDATE BD7010 SET BD7_CODTPA = '0' WHERE BD7_CODTPA = 'O'

Tulio


UPDATE BD3010 SET BD3_RDMAKE = 'PLSRETPA' WHERE BD3_CODIGO = 'PAP'




/*/ 





// verificar pack quando utilizar DELETADO.DBF
#INCLUDE "PLSXUPT.ch"
//#include "color.ch"
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "tbiconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSXUPT  ³ Autor ³ Tulio Cesar/Angelo    ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza dicionarios do sistema                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSUPDT()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³ Este programa eh uma copia do HSPDATU, do modulo Gestao    ³±±
±±³          ³ Hospitalar, com algumas melhorias, mais o antigo PLSXUPT   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSXUPT()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDlg
Local aUpdDic        := {STR0002, STR0001}
Local oUpdDic
Local cUpdDic        := Space(1) //"Nao"###"Sim"
Local aChkStr        := {STR0001, STR0002}
Local oChkStr
Local cChkStr        := Space(1) //"Nao"###"Sim"
Local oUpdCam
Local nOpca          := 0                     

Private cEnvSrv        := GetEnvServer()
Private cLocalFiles    := Upper(GetPvProfString(cEnvSrv, "LocalFiles", "ADS", GetADV97()))
Private cRpoDb         := Upper(GetPvProfString(cEnvSrv, "RpoDb"     , "DBF", GetADV97()))

Private cRelease     := "10/02/2006"
Private cDataBase    := AllTrim(TCGetDB())
Private cDirPls      := "\SIGAADV\PLSSX\"+Space(40)
Private lUpdDic
Private lChkStr
Private cTitulo      := OemToAnsi(STR0003)
Private cUpdCam      := "X1_PRESEL,X1_CNT01,"
        cUpdCam      += "X2_PATH,X2_ARQUIVO,X2_MODO,X2_DELET,X2_TTS,"
        cUpdCam      += "X3_ARQUIVO, X3_ORDEM" + space(100)
//        cUpdCam      += "X3_ARQUIVO, X3_ORDEM, X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_USADO, X3_NIVEL, X3_RESERV, X3_BROWSE, X3_VLDUSER" + space(100)
Private cTopDataBase := GetPvProfString(cEnvSrv, "TopDatabase", "MSSQL7"   , GetADV97())
Private cTopServer   := GetPvProfString(cEnvSrv, "TopServer"  , "LOCALHOST", GetADV97())
Private cTopAlias    := GetPvProfString(cEnvSrv, "TopAlias"   , "ORFEU"    , GetADV97())
Private cTopConType  := GetPvProfString(cEnvSrv, "TopConType" , "TCPIP"    , GetADV97())
Private cDad_Path    := "\DADOSADV\"+Space(40)
PRIVATE aCritica     := {} // utilizado no checkstru
PRIVATE lCritico     := .F. // utilizado no checkstru
PRIVATE lTudoOk      := .T.
PRIVATE cArqLog      := "PLS"+substr(dtos(date()),7,2)+substr(dtos(date()),5,2)+substr(dtos(date()),1,4)+;
                                   substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".LOG"

Public __CRDDx := "", __CRDDBase := "", cFOpened := "", cArqTab := "", __TTSInUse := .F., __TTSPush := {}, __cLogSiga := "NNNNN"
Public nModulo := 51
 
If     cLocalFiles == "ADS"
       __CRDDx := "DBFCDXTTS"
ElseIf cLocalFiles == "CTRRE" 
       __CRDDx := "CTRRECDX"
ElseIf cLocalFiles == "BTRIEVE"
       __CRDDx := "BTVCDX"            
ElseIf cLocalFiles == "TOP"
       __CRDDx := "TOPCONN"
Else
       __CRDDx := "DBFCDX"
EndIf
 
If     cRpoDB == "DBF"
       __CRDDBase := "DBFCDXTTS"
ElseIf cRpoDB == "CTRRE" 
       __CRDDBase := "CTRRECDX"
ElseIf cRpoDB == "BTRIEVE"
       __CRDDBase := "BTVCDX"            
ElseIf cRpoDB == "TOP"
       __CRDDBase := "TOPCONN"
Else
       __CRDDBase := "DBFCDX"
EndIf
 
Set Deleted On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dialogo                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cTitulo From 08, 00 to 32, 52 //of oMainWnd

@ 017, 004 SAY OemToAnsi(STR0004 + cEnvSrv)                              OF oDlg PIXEL COLOR CLR_RED //"Ambiente    "
@ 027, 004 SAY OemToAnsi(STR0005 + cLocalFiles)                          OF oDlg PIXEL COLOR CLR_RED //"Local Files "
@ 037, 004 SAY OemToAnsi("Rpo DB      " + cRpoDb)                               OF oDlg PIXEL COLOR CLR_RED

@ 024, 155 BUTTON oBtn3 PROMPT "Ajuda"        SIZE 50,15 ACTION UPT_Ajuda() OF oDlg PIXEL

@ 050, 004 SAY OemToAnsi(STR0006)     OF oDlg PIXEL COLOR CLR_BLUE //"Informe o diretório do dicionário Padrão do PLS"
@ 057, 004 SAY OemToAnsi("Ex.: \SIGAADV\PLSSX\")                                        OF oDlg PIXEL COLOR CLR_RED
@ 064, 004 MSGET oDirPls VAR cDirPls PICTURE "@!" SIZE 150,04                   OF oDlg PIXEL COLOR CLR_BLUE
@ 061, 155 BUTTON oBtn1 PROMPT "Dir Sxs PLS" SIZE 50,15 ACTION UPT_RetDir(@cDirPls) OF oDlg PIXEL

@ 080, 004 SAY OemToAnsi(STR0007)              OF oDlg PIXEL COLOR CLR_BLUE //"Informe o diretório dos Dados do Ap710"
@ 087, 004 SAY OemToAnsi("Ex.: \DADOSADV\")                                     OF oDlg PIXEL COLOR CLR_RED
@ 094, 004 MSGET oDirDad VAR cDad_Path PICTURE "@!" SIZE 150,04                 OF oDlg PIXEL COLOR CLR_BLUE
@ 091, 155 BUTTON oBtn2 PROMPT "Dir DADOSADV" SIZE 50,15 ACTION UPT_RetDir(@cDad_Path) OF oDlg PIXEL

@ 110, 004 SAY OemToAnsi(STR0026)     OF oDlg PIXEL COLOR CLR_BLUE //"Campos que NAO serao tratados:"
@ 117, 004 SAY OemToAnsi("Ex.: X3_ORDEM,X3_VLDUSER")                                        OF oDlg PIXEL COLOR CLR_RED
@ 124, 004 MSGET oUpdCam VAR cUpdCam PICTURE "@!" SIZE 150,04                   OF oDlg PIXEL COLOR CLR_BLUE

@ 143, 004 SAY OemToAnsi(STR0008)                                OF oDlg PIXEL COLOR CLR_BLUE //"Atualiza Dicionarios ?"
@ 141, 060 MSCOMBOBOX oUpdDic VAR cUpdDic SIZE 44,9 OF oDlg COLOR CLR_BLACK ITEMS aUpdDic PIXEL

@ 160, 004 SAY OemToAnsi("Atualiza Estrutura ?")                                OF oDlg PIXEL COLOR CLR_BLUE //"Atualiza Dicionarios ?"
@ 158, 060 MSCOMBOBOX oChkStr VAR cChkStr SIZE 44,9 OF oDlg COLOR CLR_BLACK ITEMS aChkStr PIXEL

@ 155, 140 SAY OemToAnsi("Release de " + cRelease)                              OF oDlg PIXEL COLOR CLR_RED

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpca := 1,IF(UPT_VerDir(cDirPls  , "Dic. do HSP") .And. ;
	                                                                           UPT_VerDir(cDad_Path, "DadosAdv"   ), oDlg:End(), .F.)},{|| nOpca := 0, oDlg:End()})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa comparacao/conferencia                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1 .And. MsgYesNo(STR0009) //"Confirma processamento ?"
    lUpdDic := IIf(SubStr(cUpdDic, 1, 1) == "S", .T., .F.)
    lChkStr := IIf(SubStr(cChkStr, 1, 1) == "S", .T., .F.)
    UPT_SelEmp()
    If  ! lTudoOk
        MsgStop("Houve erro no processamento. Sera necessario restaurar os backup's.")
    Else
        If  lUpdDic
            cMsg := "Processamento finalizado. Os dicionarios foram atualizados."+chr(13)+chr(13)
            cMsg += "Para concluir o processo, efetue os seguintes procedimentos:"+chr(13)+chr(13)
            cMsg += "   - Apague os indices do diretorio SIGAADV"+chr(13)+chr(13)
            cMsg += "   - Apague os indices das tabelas no banco de dados"+chr(13)+chr(13)
            cMsg += "   - Reinicie o TopConnect"+chr(13)
            MsgStop(cMsg)
        Else
            MsgStop(STR0027) //"Processamento finalizado, remova os indices do SigaAdv e DadosAdv !!!"
        Endif
    Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_SelEmp                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona a empresa a ser processada                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UPT_SelEmp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg                           
LOCAL cMsg01
LOCAL cMsg02
LOCAL cMsg03                       
LOCAL cVerSel  := ""
LOCAL _cEmp
LOCAL _cFil
LOCAL aEmp     := {}
LOCAL aOpc
PRIVATE nModulo := 33
PRIVATE oMemo
PRIVATE cMemo  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta vetor com empresas                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Use SIGAMAT.EMP New ALIAS Emp
While ! Emp->(Eof())
      aadd(aEmp,{EMP->M0_CODIGO,EMP->M0_CODFIL,EMP->M0_FILIAL,EMP->M0_NOME})
Emp->(DbSkip())
Enddo
Emp->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe dialogo para selecionar empresa                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOpc := PLSCRIGEN(aEmp,{ {"Codigo","@C",40} , {"Empresa","@C",40 } , {"Filial","@C",40 },  {"Nome","@C",40 } },"Selecione a Empresa/Filial",,,,,,,,,,,.F.)

If ! aOpc[1]
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa ambiente para a empresa selecionada                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cEmp := aEmp[aOpc[2],1]
_cFil := aEmp[aOpc[2],2]
RpcSetEnv ( _cEmp, _cFil )       
//RpcSetEnv ( _cEmp, _cFil, "", "","","", {} )       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa comparacao para a empresa selecionada                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Processa({|| FS_UpdDic(cDirPls, oDlg, lUpdDic)})
msAguarde({|| UPT_UpdDic(oDlg, lUpdDic)}, "Atualizando", "", .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_UpdDic                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza dicionarios                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UPT_UpdDic(oDlg, lUpdDic)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nCon    := 0, nArq := 0, nField := 0, cChave := "", cLinha := "", nSpace := 0, cSx3Atu := "", cEmp := "@@"
Local cArqUpd := "", lDifSx3 := .F., aSx3Cops := {}
Local aSX3    := {}
Local aDic := {{"SIX", "INDICE + ORDEM"                         , {|| INDICE + ORDEM}                         }, ;
                {"SX1", "X1_GRUPO + X1_ORDEM"                    , {|| X1_GRUPO + X1_ORDEM}                    }, ;
                {"SX2", "X2_CHAVE"                               , {|| X2_CHAVE}                               }, ;
                {"SX3", "X3_CAMPO"                               , {|| X3_CAMPO}                               }, ;
                {"SX7", "X7_CAMPO + X7_SEQUENC"                  , {|| X7_CAMPO + X7_SEQUENC}                  }, ;
                {"SXA", "XA_ALIAS + XA_ORDEM"                    , {|| XA_ALIAS + XA_ORDEM}                    }, ;
                {"SXB", "XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA", {|| XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA}}}

// SXB esta comentado porque tem tratamento especifico no release de 28/12/04
// apaga e appenda determinados alias conforme array logo abaixo

                
Private nHandle := 0
Private cVarAtu := "", cVarPad := "", cArqPad := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos a serem forcados na atualizacao do SX3                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSX3,{"BBD_OBSERV","X3_TIPO"})
aadd(aSX3,{"BBD_OBSFRC","X3_TIPO"})
aadd(aSX3,{"B1C_VLSLFN","X3_TAMANHO"})
aadd(aSX3,{"B1C_VLSLIN","X3_TAMANHO"})
aadd(aSX3,{"BD5_QTDEVE","X3_TAMANHO"})
aadd(aSX3,{"BE4_QTDEVE","X3_TAMANHO"})
aadd(aSX3,{"BK2_CODINT","X3_TAMANHO"})
aadd(aSX3,{"BBD_OBSERV","X3_TAMANHO"})
aadd(aSX3,{"BBD_OBSFRC","X3_TAMANHO"})
aadd(aSX3,{"BD6_CHVNIV","X3_TAMANHO"})
aadd(aSX3,{"BDE_SUBATE","X3_TAMANHO"})
aadd(aSX3,{"BDE_SUBDE" ,"X3_TAMANHO"})
aadd(aSX3,{"BE2_CHVNIV","X3_TAMANHO"})
aadd(aSX3,{"BGF_OBS1"  ,"X3_TAMANHO"})
aadd(aSX3,{"BGF_OBS2"  ,"X3_TAMANHO"})
aadd(aSX3,{"BGF_OBS3"  ,"X3_TAMANHO"})
aadd(aSX3,{"BSS_CODLOC","X3_TAMANHO"})
aadd(aSX3,{"BSU_CODGUI","X3_TAMANHO"})
aadd(aSX3,{"BSU_CODLOC","X3_TAMANHO"}) 
aadd(aSX3,{"B1C_VALOR" ,"X3_DECIMAL"})
aadd(aSX3,{"B1C_VLSLFN","X3_DECIMAL"})
aadd(aSX3,{"B1C_VLSLIN","X3_DECIMAL"})
aadd(aSX3,{"BK2_VALOR" ,"X3_DECIMAL"})
aadd(aSX3,{"BA1_LOCCOB","X3_USADO"})
aadd(aSX3,{"BVY_DESCRI","X3_USADO"})
aadd(aSX3,{"BEY_TIPO"  ,"X3_RESERV"})
aadd(aSX3,{"BVY_DESCRI","X3_RESERV"})
aadd(aSX3,{"BD6_BLOCPA","X3_BROWSE"})
aadd(aSX3,{"BD6_BLOPAG","X3_BROWSE"})
aadd(aSX3,{"BS0_CODPRO","X3_BROWSE"})
aadd(aSX3,{"BXA_NOMUSR","X3_BROWSE"})
aadd(aSX3,{"BD5_DATPRO","X3_VLDUSER"})
aadd(aSX3,{"BD5_USUARI","X3_VLDUSER"})
 
lUpdDic := IIf(lUpdDic == Nil, .T., lUpdDic)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estabelece conexao com topconnect                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
 QOut("TopDataBase = " + cTopDataBase)
 QOut("TopServer   = " + cTopServer  )
 QOut("TopAlias    = " + cTopAlias   )
 QOut("TopConType  = " + cTopConType )
 TCConType(cTopConType)
 nCon := TCLink(cTopDataBase + "/" + cTopAlias, cTopServer)
 If  nCon < 0
     qOut(STR0014) //"Falha de conexão com o TOPConnect"
     MsgStop(STR0015) //"Falha de conexão TopConnect"
     Return(Nil)
 EndIf 
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia gravacao do log                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHandle := fCreate(cArqLog,0)                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa arquivo DELETADO.DBF                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDirPls    := AllTrim(cDirPls)
DbUseArea(.T., __CRDDx, cDirPls + "DELETADO.DBF", "UDICDEL", .F., .T.)
DbCreateIndex(cDirPls + "DELETADO", "DICIONARIO + CHAVE", {|| DICIONARIO + CHAVE})
cEmp := "@@"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa empresa corrente                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinha := "Atualizacao de Versao - release de " + cRelease + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "-> Inicio: " + dtoc(date()) + " - " + time() + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := replicate("-",80) + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "-> Parametros" + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Ambiente:              " + cEnvSrv     + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Local Files:           " + cLocalFiles + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Rpo DB:                " + cRpoDb      + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Diretorio Dicionarios: " + cDirPls     + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Diretorio de Dados:    " + cDad_Path   + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Campos NAO Tratados:   " + cUpdCam     + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Atualiza dicionarios:  " + if(lUpdDic,"SIM","NAO") + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Atualiza estrutura do banco de dados: " + if(lChkStr,"SIM","NAO") + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

cLinha := "   Empresa: " + SM0->M0_CODIGO + " " + AllTrim(SM0->M0_NOME) + "/" + AllTrim(SM0->M0_FILIAL) + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

ConOut('=> Inicio atualizacao de release ...')
ConOut('-> Inicio comparacao dicionarios ...')

For nArq := 1 To Len(aDic)                                                               
    cLinha := " " + Chr(13) + Chr(10)
    fWrite(nHandle, cLinha, Len(cLinha))
    cLinha := replicate("-",80) + Chr(13) + Chr(10)
    fWrite(nHandle, cLinha, Len(cLinha))
    cLinha := " " + Chr(13) + Chr(10)
    fWrite(nHandle, cLinha, Len(cLinha))
    cLinha := "-> Analisando " + aDic[nArq, 1] + Chr(13) + Chr(10)
    fWrite(nHandle, cLinha, Len(cLinha))
    cLinha := " " + Chr(13) + Chr(10)
    fWrite(nHandle, cLinha, Len(cLinha))

    ConOut('Comparando estrutura do arquivo '+aDic[nArq, 1]+'...')

    DbSelectArea(aDic[nArq, 1])                             
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Se pediu para atualizar dicionarios, verifica se tem algo a deletar,     ³
    //³ conforme DELETADO.DBF                                                    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  lUpdDic 
        UPT_DelDic(aDic[nArq,1])
    EndIf 
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Indexa dicionario                                                        ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSetOrder(IIF(aDic[nArq, 1] == "SX3", 2, 1))
    aDic[nArq, 2] := IndexKey()
    aDic[nArq, 3] := {|| IndexKey()}

    DbUseArea(.T., __CRDDx, cDirPls + aDic[nArq, 1], aDic[nArq, 1] + "UDIC", .F., .F.)
    DbCreateIndex(cDirPls + aDic[nArq, 1], aDic[nArq, 2], aDic[nArq, 3])
      
    If  aDic[nArq, 1] == "SX3"
        cSx3Atu := "@@@"        
        lDifSx3 := .F.
    EndIf 

    While !Eof()
       If  aDic[nArq, 1] == "SX5"
           msProcTxt(STR0016 + SM0->M0_CODIGO + " Proc. " + aDic[nArq, 1] + " - " + UPT_RetVal(FieldName(2)) + " - " + UPT_RetVal(FieldName(3))) //"Empresa "
           ConOut(STR0016 + SM0->M0_CODIGO + " Proc. " + aDic[nArq, 1] + " - " + UPT_RetVal(FieldName(2)) + " - " + UPT_RetVal(FieldName(3))) //"Empresa "
       Else
           msProcTxt(STR0017 + SM0->M0_CODIGO + " Proc. " + aDic[nArq, 1] + " - " + UPT_RetVal(FieldName(1)) + " - " + UPT_RetVal(FieldName(2))) //"Empresa "
           ConOut(STR0017 + SM0->M0_CODIGO + " Proc. " + aDic[nArq, 1] + " - " + UPT_RetVal(FieldName(1)) + " - " + UPT_RetVal(FieldName(2))) //"Empresa "
       EndIf      

       If  aDic[nArq, 1] == "SX3" .And. cSx3Atu <> SX3UDIC->X3_ARQUIVO
           cSx3Atu := SX3UDIC->X3_ARQUIVO
           lDifSx3 := .F.
       EndIf  
        
       cChave := UPT_MChave(aDic[nArq, 2], aDic[nArq, 1], aDic[nArq, 1] + "UDIC") //&(aDic[nArq, 2])  
       DbSelectArea(aDic[nArq, 1])
       DbSetOrder(IIF(aDic[nArq, 1] == "SX3", 2, 1))
       MsSeek(cChave)
       
       If  ! Found() // Acerta dicionários
           If  aDic[nArq, 1] == "SX3"
               lDifSx3 := .T.
           EndIf 
           If  lUpdDic 
               RecLock(aDic[nArq, 1], .T.)
           EndIf 
           For nField := 1 To fCount()
               If  Type(aDic[nArq, 1] + "UDIC->" + FieldName(nField)) <> "U"
                   cVarAtu := aDic[nArq, 1] + "->" + FieldName(nField)
                   If     aDic[nArq, 1] == "SX2" .And. AllTrim(FieldName(nField)) == "X2_PATH"
                          cVarPad := "cDad_Path"
                   ElseIf aDic[nArq, 1] == "SX2" .And. AllTrim(FieldName(nField)) == "X2_ARQUIVO"
                          cArqPad := SubStr(&(aDic[nArq, 1] + "UDIC" + "->" + FieldName(nField)), 1, 3) + SM0->M0_CODIGO + "0"
                          cVarPad := "cArqPad"
                   Else
                          cVarPad := aDic[nArq, 1] + "UDIC" + "->" + FieldName(nField)
                   EndIf 
                   If  lUpdDic  
                       &(cVarAtu) := &(cVarPad)
                   EndIf 
               EndIf 
           Next   
           If  lUpdDic 
               MsUnLock()
           EndIf 
           cLinha := aDic[nArq, 1] + " - " + cChave + STR0018 + Chr(13) + Chr(10) //" Incluido"
           fWrite(nHandle, cLinha, Len(cLinha))
       Else // Verifica se o registro esta exatamente igual ao padrão, caso contrário acerta de acordo com o padrão
           If  aDic[nArq, 1] # "SX5" // Se for SX5 não altera os dados da tabela --- Jose Orfeu --- 21/01/2004
               For nField := 1 To fCount()                                              
                   If (! AllTrim(FieldName(nField)) $ cUpdCam) .or. ;
                      (aScan(aSX3,{|x| alltrim(x[1]) = AllTrim(cChave) .and. alltrim(x[2]) = AllTrim(FieldName(nField)) }) > 0)
                       If  Type(aDic[nArq, 1] + "UDIC->" + FieldName(nField)) <> "U"
                           If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
                               If  aDic[nArq, 1] == "SX1" .And. FieldName(nField) == "X1_PERGUNT"
                                   cVarAtu := alltrim(StrTran(Upper(&(aDic[nArq, 1] + "->" + FieldName(nField))), "?", " "))
                                   cVarPad := alltrim(StrTran(Upper(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField))), "?", " "))
                               Else 
                                   cVarAtu := alltrim(Upper(&(aDic[nArq, 1] + "->" + FieldName(nField))))
                                   cVarPad := alltrim(Upper(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField))))
                               EndIf 
                           Else                                                              
                               cVarAtu := &(aDic[nArq, 1] + "->" + FieldName(nField))
                               cVarPad := &(aDic[nArq, 1] + "UDIC->" + FieldName(nField))
                           EndIf 
        
                           If  ! (cVarAtu == cVarPad)
                               If  aDic[nArq, 1] == "SX3"
                                   lDifSx3 := .T.
                               EndIf 
                               cLinha := aDic[nArq, 1] + " - " + cChave + STR0019 + aDic[nArq, 1] + "->" + FieldName(nField) + STR0020 //" Campo "###" Alterado De "
                               nSpace := Len(cLinha) - 6
                               fWrite(nHandle, cLinha, Len(cLinha))
                               If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
                                   cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)
                               Else                                                    
                                   If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "D" 
                                       cLinha := DTOC(&(aDic[nArq, 1] + "->" + FieldName(nField))) + Chr(13) + Chr(10)
                                   Else       
                                       If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "N" 
                                           cLinha := AllTrim(Str(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)
                                       ELSE
                                           cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)   
                                       EndIf 
                                   EndIf
                               EndIf 
                               fWrite(nHandle, cLinha, Len(cLinha))
                               cLinha := Space(nSpace) + STR0021 //" Para "
                               fWrite(nHandle, cLinha, Len(cLinha))                    
                               If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
                                   cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)
                               Else 
                                   If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "D" 
                                       cLinha := DTOC(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField))) + Chr(13) + Chr(10)
                                   Else       
                                       If  Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "N" 
                                           cLinha := AllTrim(Str(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)
                                       ELSE
                                           cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)   
                                       EndIf 
                                   EndIf
                               EndIf 
                               fWrite(nHandle, cLinha, Len(cLinha))
                               If  lUpdDic 
                                   RecLock(aDic[nArq, 1], .F.)
                                   &(aDic[nArq, 1] + "->" + FieldName(nField)) := &(aDic[nArq, 1] + "UDIC->" + FieldName(nField))
                                   MsUnLock()
                               EndIf 
                           EndIf
                       EndIf 
                   EndIf 
               Next
           EndIf 
       EndIf                                      
    
       DbSelectArea(aDic[nArq, 1] + "UDIC")
       DbSkip()

       If  aDic[nArq, 1] == "SX3" .And. cSx3Atu <> SX3UDIC->X3_ARQUIVO .And. lDifSx3
           cSx3Atu := SX3UDIC->X3_ARQUIVO
           lDifSx3 := .F.
       EndIf
    End 
    DbCloseArea()
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SXB                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//UPT_VerSXB()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagens finais de processamento                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := "-> Fim: " + dtoc(date()) + " - " + time() + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := replicate("=",80) + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))

ConOut('-> Fim comparacao dicionarios')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se escolheu atualizacao do dicionario                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lUpdDic 
    If  lChkStr
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Compatibiliza SX3 x estrutura do banco                                   ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        ConOut('-> Inicio comparacao SX3 x Banco ...')
        PLSCHKST("B",.F.) // refaz estrutura de todas as tabelas do PLS 
        ConOut('-> Fim comparacao SX3 x Banco')
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Executa demais atualizacoes / queries                                    ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        ConOut('-> Incio atualizacao tabelas ...')
        UPT_Atualiza()
        ConOut('-> Fim atualizacao tabelas')
    Else
        cMsg := "Voce optou por nao atualizar a estrutura do banco de dados."+chr(13)+chr(13)
        cMsg += "Neste caso, voce precisa ainda fazer o seguinte:"+chr(13)+chr(13)
        cMsg += "   - Executar a rotina ChkStru"+chr(13)+chr(13)
        cMsg += "   - Executar as queries deste release"+chr(13)+chr(13)
        cMsg += "   - Reiniciar o TopConnect"+chr(13)
        MsgStop(cMsg)
    Endif
Endif
ConOut('=> Fim atualizacao de release')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivos                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fClose(nHandle)
#IFDEF TOP
 TCUnLink(nCon)
#ENDIF 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_RetVal                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna conteudo do campo                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_RetVal(cValor)

Local cRet := ""
If     Type(cValor) == "N"
       cRet := AllTrim(Str(&(cValor)))
ElseIf Type(cValor) == "D"
       cRet := DToC(&(cValor))
ElseIf Type(cValor) == "C"
       cRet := AllTrim(&(cValor))
Else
       cRet := '"Erro C - "' + '"' + Type(cValor) + '"'
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_MChave                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a chave                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_MChave(cChave, cAliasDes, cAliasOri)

Local rChave := "", nCpo := 0, cCpo := "", cCpoOri := "", cCpoDes := "", cChaveOri := ""
cChaveOri := cChave
While !Empty(AllTrim(cChaveOri))  
   If  At("+", cChaveOri) > 0
       cCpo := SubStr(cChaveOri, 1, At("+", cChaveOri) - 1)
   Else
       cCpo := SubStr(cChaveOri, 1)
   EndIf 
  
   cCpoOri := cAliasOri + "->" + AllTrim(cCpo)
   cCpoDes := cAliasDes + "->" + AllTrim(cCpo)
   rChave  += PadR(&(cCpoOri), Len(&cCpoDes))
  
   If  At("+", cChaveOri) > 0
       cChaveOri := SubStr(cChaveOri, At("+", cChaveOri) + 1)
   Else                                                   
       cChaveOri := ""
   EndIf 
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(rChave)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_DelDic                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Deleta registros do dicionario conforme DELETADO.DBF       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_DelDic(cDic)

Local cAliasOld := Alias(), nRecOld := RecNo(), cMacro := ""
 
DbSelectArea("UDICDEL")
DbSetOrder(1)
MsSeek(cDic) 
While !Eof() .And. cDic == UDICDEL->DICIONARIO
   cMacro := AllTrim(UDICDEL->COMPARA)
  
   DbSelectArea(cDic)
   If  cDic == "SX3"
       DbSetOrder(2)
   Else
       DbSetOrder(1)
   Endif
   MsSeek(AllTrim(UDICDEL->CHAVE))        
  
   While !Eof() .And. SubStr(&(cMacro), 1, Len(AllTrim(UDICDEL->CHAVE))) == AllTrim(UDICDEL->CHAVE)
  
      //MsgStop(&(cMacro))
      RecLock(cDic, .F.)
      DbDelete()
      MsUnLock()
  
      DbSkip()
   End
   
   DbSelectArea("UDICDEL")
   DbSkip()
End  
  
DbSelectArea(cAliasOld)     
// Pack    para fazer o pack, eh necessario abrir em modo exclusivo  ??? AGS
DbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_AceSxb4                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Acerta ordem tipo 4 das consultas SXB                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


Static Function UPT_AceSxb4() 

Local cXbAlias := "XXX", cXbColuna := "00", nDic := 1, aDicSxb := {"SXB", "SXBUDIC"}
Local cAliasOld := Alias(), aSxbCol := {}, nSxbCol := 1, nRecAtu := 0
           
For nDic := 1 To 2                       
    cXbAlias := "XXX"
    aSxbCol := {}
 
    DbSelectArea(aDicSxb[nDic])
    DbGoTop()   
              
//    ProcRegua(RecCount())
 
    While !Eof()            
  
//       IncProc("Verificando " + aDicSxb[nDic] + " -- " + &(aDicSxb[nDic] + "->XB_ALIAS") + " -- " + AllTrim(Str(nRecAtu++)) + "/" + AllTrim(Str(RecCount())))
  
       If  cXbAlias # &(aDicSxb[nDic] + "->XB_ALIAS")
           cXbColuna := "00"
           cXbAlias  := &(aDicSxb[nDic] + "->XB_ALIAS")
       EndIf 
    
       If  &(aDicSxb[nDic] + "->XB_TIPO") == "4" 
           cXBColuna := Soma1(cXbColuna, Len(&(aDicSxb[nDic] + "->XB_COLUNA")))
           If  &(aDicSxb[nDic] + "->XB_COLUNA") # cXbColuna               
               aAdd(aSxbCol, {&(aDicSxb[nDic] + "->XB_ALIAS"), &(aDicSxb[nDic] + "->XB_TIPO"), &(aDicSxb[nDic] + "->XB_SEQ"), &(aDicSxb[nDic] + "->XB_COLUNA"), cXbColuna})
           EndIf 
       EndIf
   
       DbSkip()
    End  
                       
//    ProcRegua(Len(aSxbCol))
  
    nRecAtu := 0
  
    For nSxbCol := 1 To Len(aSxbCol)
  
//        IncProc("Atualizando " + aDicSxb[nDic] + " -- " + &(aDicSxb[nDic] + "->XB_ALIAS") + " -- " + AllTrim(Str(nRecAtu++)) + "/" + AllTrim(Str(Len(aSxbCol))))
  
        If  MsSeek(aSxbCol[nSxbCol, 1] + aSxbCol[nSxbCol, 2] + aSxbCol[nSxbCol, 3] + aSxbCol[nSxbCol, 4])
            RecLock(aDicSxb[nDic], .F.)
            &(aDicSxb[nDic] + "->XB_COLUNA") := aSxbCol[nSxbCol, 5]
            MsUnLock()
        EndIf 
    Next
Next
 
DbSelectArea(cAliasOld)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Nil)
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_Ajuda                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta dialogo com orientacoes sobre esta rotina            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_Ajuda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dialogo                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 TITLE cTitulo From 00, 00 to 40, 70 //of oMainWnd

@ 017, 004 SAY OemToAnsi("Finalidade desta rotina:")                                                    OF oDlg1 PIXEL COLOR CLR_RED
@ 027, 004 SAY OemToAnsi("  Comparar os dicionarios padroes do sistema com os dicionarios instalados no cliente, emitir relatorio")     OF oDlg1 PIXEL COLOR CLR_BLUE
@ 037, 004 SAY OemToAnsi("  de log e efetuar a atualizacao dos dicionarios do cliente")                                                   OF oDlg1 PIXEL COLOR CLR_BLUE
@ 047, 004 SAY OemToAnsi("Procedimentos para executar esta rotina:")                                    OF oDlg1 PIXEL COLOR CLR_RED
@ 057, 004 SAY OemToAnsi("  - Retirar todos os usuarios do sistema")                                    OF oDlg1 PIXEL COLOR CLR_BLUE
@ 067, 004 SAY OemToAnsi("  - Fazer backup do diretorio SIGAADV e do banco de dados")                   OF oDlg1 PIXEL COLOR CLR_BLUE
@ 077, 004 SAY OemToAnsi("  - Salvar os dicionarios padroes do sistema em um diretorio especifico - exemplo: \SIGAADV\PLSSX\")     OF oDlg1 PIXEL COLOR CLR_BLUE
@ 087, 004 SAY OemToAnsi("  - Fazer um primeiro processamento desta rotina com opcao para NAO atualizar os dicionarios")         OF oDlg1 PIXEL COLOR CLR_BLUE
@ 097, 004 SAY OemToAnsi("  - Analisar o relatorio de log gerado (\SIGAADV\PLSddmmaaaaahhmmss.LOG)")    OF oDlg1 PIXEL COLOR CLR_BLUE
@ 107, 004 SAY OemToAnsi("  - Fazer um novo processamento desta rotina com opcao para atualizar os dicionarios")       OF oDlg1 PIXEL COLOR CLR_BLUE
@ 117, 004 SAY OemToAnsi("  - Analisar o relatorio de log gerado")                                      OF oDlg1 PIXEL COLOR CLR_BLUE
@ 127, 004 SAY OemToAnsi("Procedimentos executados pela rotina:")                                       OF oDlg1 PIXEL COLOR CLR_RED
@ 137, 004 SAY OemToAnsi("  - Compara os dicionarios padroes do sistema com os dicionarios do cliente") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 147, 004 SAY OemToAnsi("  - Emite relatorio de diferencas")                                           OF oDlg1 PIXEL COLOR CLR_BLUE
@ 157, 004 SAY OemToAnsi("  - Para cada registro do dicionario padrao, sera pesquisado o registro correspondente no dicionario")     OF oDlg1 PIXEL COLOR CLR_BLUE
@ 167, 004 SAY OemToAnsi("    do cliente, fazendo o seguinte tratamento:")  OF oDlg1 PIXEL COLOR CLR_BLUE
@ 177, 004 SAY OemToAnsi("      - Se encontrar: ira comparar, listar no relatorio de log e atualizar (caso informado para atualizar") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 187, 004 SAY OemToAnsi("         os dicionarios) cada campo do registro, exceto aqueles informados para NAO serem tratados")                          OF oDlg1 PIXEL COLOR CLR_BLUE
@ 197, 004 SAY OemToAnsi("      - Se nao encontrar: ira listar no relatorio de log e incluir (se informado para atualizar dicionario)") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 207, 004 SAY OemToAnsi("        todo o registro no dicionario do cliente")                          OF oDlg1 PIXEL COLOR CLR_BLUE
@ 217, 004 SAY OemToAnsi("  - Caso exista algum registro a ser excluido de algum dicionario do cliente, conforme conteudo do arquivo") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 227, 004 SAY OemToAnsi("    DELETADO.DBF, a rotina ira listar no relatorio de log e excluir do dicionario do cliente (se informado") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 237, 004 SAY OemToAnsi("     para atualizar dicionario)")                                           OF oDlg1 PIXEL COLOR CLR_BLUE
@ 247, 004 SAY OemToAnsi("  - Compatibiliza a estrutura do banco de dados com o dicionario de campos para as tabelas do PLS (B**)") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 257, 004 SAY OemToAnsi("  - Executa ajustes na base de dados relativas ao release") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 272, 004 SAY OemToAnsi("  obs: o parametro 'Atualiza estrutura' indica se a rotina devera compatibilizar as estruturas das tabelas") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 282, 004 SAY OemToAnsi("          do banco de dados com a estrutura do dicionario de campos (SX3)") OF oDlg1 PIXEL COLOR CLR_BLUE
@ 292, 004 SAY OemToAnsi("          se for informado NAO, a compatibilizacao devera ser feita posteriormente atraves da rotina 'ChkStru'") OF oDlg1 PIXEL COLOR CLR_BLUE
ACTIVATE MSDIALOG oDlg1 CENTERED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_Atualiza                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa atualizacoes especificas deste release             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_Atualiza()

//LOCAL cVersao   := Subs(cVerSel,1,3)
//LOCAL cCodOpe   := plsintpad()
LOCAL lRet      := .T.
LOCAL cCaminho  := cDirPls // GetSrvProfString("StartPath","SIGAADV") 
LOCAL aFiles    := {} // {"SX5COP.DBF","BJ2COP.DBF"}
LOCAL nFor

For nFor := 1 To Len(aFiles)
    If ! File(cCaminho+"\"+aFiles[nFor])
       MsgStop("Arquivo de atualizacao "+cCaminho+"\"+aFiles[nFor]+" nao encontrado ")
       lRet := .F.
    Endif   
Next              

If ! lRet
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Updates versao 27/06/2005                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ConOut('Executando query ...')
//Info("Atualizando novos campos com conteudos padroes...")
//cSQL := "UPDATE " + RetSQLName("BD3") + " SET BD3_RDMAKE = 'PLSRETCH' WHERE BD3_CODIGO = 'PPM'"
//TCSQLExec(cSQL)                                    
//cSQL := "UPDATE " + RetSQLName("BFQ") + " SET D_E_L_E_T_ = '*' WHERE BFQ_PROPRI = '1' AND "
//cSQL := "(BFQ_CODLAN = '05' OR BFQ_CODLAN = '06' OR BFQ_CODLAN = '08' OR BFQ_CODLAN = '12' OR "
//cSQL := " BFQ_CODLAN = '14' OR BFQ_CODLAN = '15' OR BFQ_CODLAN = '19' OR BFQ_CODLAN = '26') "
//TCSQLExec(cSQL)                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Updates versao 18/02/2005                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ConOut('Executando query ...')
//Info("Atualizando novos campos com conteudos padroes...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Updates versao 28/12/2004                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ConOut('Executando query ...')
//Info("Atualizando novos campos com conteudos padroes...")
//
//cSQL := "UPDATE " + RetSQLName("BD7") + " SET BD7_PROBD7 = '1' WHERE BD7_PROBD7 = ' '"
//TCSQLExec(cSQL)                                    
// 
//cSQL := "UPDATE " + RetSQLName("BD3") + " SET BD3_UNIDAD = 'CH' WHERE BD3_CODIGO = 'RCC'"
//TCSQLExec(cSQL)                                    
//
//cSQL := "UPDATE " + RetSQLName("BB2") + " SET BB2_CLACAR = BR8_CLACAR FROM " + RetSQLName("BB2") 
//cSQL += " INNER JOIN " + RetSQLName("BR8") + " ON BR8_CODPSA = BB2_CODPSA AND BB2_CLACAR = ''"
//CSQLExec(cSQL)                                    

//a funcao abaixo foi utilizada apenas na versao de 28/12/2004
//UPT_AtuBlo()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Updates versao 27/09/2004                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ConOut('Executando query ...')
//Info("Atualizando novos campos com conteudos padroes...")
//
//cSQL := "UPDATE " + RetSQLName("BDX") + " SET BDX_CODGLO = '035' WHERE BDX_CODGLO = '501'"
//TCSQLExec(cSQL)                                    
//
//cSQL := "DELETE FROM " + RetSQLName("BCT") + " WHERE D_E_L_E_T_ = ' ' AND BCT_PROPRI = '5' AND BCT_CODGLO = '01'"
//TCSQLExec(cSQL)                                    
//
//cSQL := "UPDATE " + RetSQLName("BCL") + " SET BCL_CODCOR = '04' WHERE D_E_L_E_T_ = ' ' AND BCL_TIPGUI = '03'"
//TCSQLExec(cSQL)                                    
//
//cSQL := "UPDATE " + RetSQLName("BCI") + " SET BCI_CODCOR = '04' WHERE D_E_L_E_T_ = ' ' AND BCI_TIPGUI = '03'"
//TCSQLExec(cSQL)                                    
//
//cSQL := "UPDATE " + RetSQLName("BHW") + " SET BHW_AMIND = BHW_ANOMES WHERE BHW_AMIND = '      '"
//TCSQLExec(cSQL)                                    
//
//cSQL := "UPDATE "+RetSQLName("BR8")+" SET BR8_QTDPER = '1' WHERE BR8010.D_E_L_E_T_ = ' ' AND "
//cSQL += "EXISTS "
//cSQL += "(SELECT * FROM " + RetSQLName("BL0") + " WHERE BL0_CODPAD = BR8_CODPAD AND BL0_CODPSA = BR8_CODPSA AND BL0010.D_E_L_E_T_ = ' ')"
//TCSQLExec(cSQL)                                    
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apends...                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//DbSelectArea("SX5")
//Append From SX5COP
//DbSelectArea("BJ2")
//Append FROM BJ2COP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Excluir indices no banco de dados...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ConOut('Excluindo indices no banco de dados...')
Info("Excluindo indices no banco de dados...")

If cDataBase == "ORACLE"
   cSQL := "DECLARE "
   cSQL += "sql_coman       varchar2(200);"
   cSQL += "CURSOR cur_indice IS "
   cSQL += "SELECT INDEX_NAME from user_indexes "
   cSQL += "WHERE index_name like 'B%' "
   cSQL += "and index_name not like '%RECNO%'; "
   cSQL += "BEGIN "
   cSQL += "  FOR indice_record IN cur_indice LOOP "
   cSQL += "    sql_coman := 'DROP INDEX ' || indice_record.index_name; "
   cSQL += "    EXECUTE IMMEDIATE sql_coman ; "
   cSQL += "  END LOOP; "
   cSQL += "END; "
Else   
   cSQL := "DECLARE @inc char(100) "
   cSQL += "DECLARE teste CURSOR FOR " 
   cSQL += "SELECT 'DROP INDEX [dbo].['+substring(name,1,6)+'].['+name+']' inc FROM sysindexes where SUBSTRING(name,1,1) IN ('B','S') and "
   cSQL += "not name like '%RECNO%'OPEN teste "
   cSQL += "FETCH NEXT FROM teste INTO @inc "
   cSQL += "WHILE @@FETCH_STATUS = 0 "
   cSQL += "BEGIN "
   cSQL += "    EXEC (@inc) "
   cSQL += "    FETCH NEXT FROM teste INTO @inc "
   cSQL += "END "
   cSQL += "CLOSE teste "
   cSQL += "DEALLOCATE teste "
Endif   
TCSQLExec(cSQL)   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forca uma finalizacao do protheus...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Info("  ")
Info("   ")
Info("Processamento finalizado com sucesso!!!")
//MsgInfo("Processamento finalizado com sucesso!!!")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_VerDic                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o diretorio existe                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_VerDir(cDir, cDescr)

Local lRet := lIsDir(cDir)

If  ! lRet
    MsgStop(OemToAnsi(STR0011 + cDescr + " " + AllTrim(cDir) + STR0012)) //"Diretório de "###", inválido"
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_RetDir                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Abre dialogo para escolher diretorio                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPT_RetDir(cDir, cDescr)

cDir := PADR(cGetFile(OemToAnsi(cDescr) + " | ",OemToAnsi(STR0013),,"",.F.,GETF_RETDIRECTORY), Len(cDir)) //"Selecione Diretório"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_VerSXB                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Apaga e importa SXB completo do PLS                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function UPT_VerSXB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagens                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := replicate("-",80) + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := "-> Analisando SXB" + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := "   obs: esta versao do atualizador ira substituir as perguntas abaixo relacionadas," + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := "        excluindo do SXB do cliente e importando do SXB de atualizacao" + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := "        caso tenha sido feita alguma alteracao no SXB do cliente (referente ao PLS), devera ser refeita" + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
cLinha := " " + Chr(13) + Chr(10)
fWrite(nHandle, cLinha, Len(cLinha))
ConOut('-> Apaga e appenda SXB ...')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena SXB                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbUseArea(.T., __CRDDx, cDirPls + "SXB", "SXBTRB", .F., .F.)
DbCreateIndex(cDirPls + "SXB", "XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA", {|| XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga SXB do sigaadv                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXBTRB->(dbGoTop())
While ! SXBTRB->(eof())

   If  lUpdDic 
       While .T.
          If  SXB->(MsSeek(SXBTRB->XB_ALIAS))
              SXB->(RecLock("SXB",.F.))
              SXB->(dbDelete())
              SXB->(msUnLock())
          Else
              Exit
          Endif   
       End
   Endif

   cLinha := "SXB - " + SXBTRB->XB_ALIAS + " Excluido" + Chr(13) + Chr(10)
   fWrite(nHandle, cLinha, Len(cLinha))

   cSXBAlias := SXBTRB->XB_ALIAS

   While ! SXBTRB->(eof()) .and. SXBTRB->XB_ALIAS == cSXBAlias
      SXBTRB->(dbSkip())
   End
End   
dbSelectArea("SXBTRB")
dbCloseArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Append SXB                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lUpdDic 
    cArquivo := alltrim(cDirPls)+"sxb.dbf"
    dbSelectArea("SXB")
    append from &cArquivo
Endif    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagens                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cLinha := " " + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := replicate("-",80) + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := " " + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := "-> Analisando SXB" + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := "   obs: esta versao do atualizador ira substituir as perguntas abaixo relacionadas," + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := "        excluindo do SXB do cliente e importando do SXB de atualizacao" + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//cLinha := " " + Chr(13) + Chr(10)
//fWrite(nHandle, cLinha, Len(cLinha))
//ConOut('-> Apaga e appenda SXB ...')
//aSXB := {"B2J","B3A","B3J","B64","B7A","B7E","B9E","BB3","BBH","BBJ","BBK","BDJ","BE0",;
//          "BE6","B6B","BGO","BG0","BH1","BH2","BKC","BKL","BKM","BKN","BM0","BMO","BMC",;
//          "BSW","BUB","BUX","BVX","BYK","BYL","BYM","BYT","BZR"}
//aSort(aSXB)          
//cArquivo := alltrim(cDirPls)+"sxb.dbf"
//dbSelectArea("SXB")
//For i := 1 to len(aSXB)
//   
//   cLinha := "SXB - " + aSXB[i] + " Excluido" + Chr(13) + Chr(10)
//   fWrite(nHandle, cLinha, Len(cLinha))
//
//   cLinha := "SXB - " + aSXB[i] + " Incluido" + Chr(13) + Chr(10)
//   fWrite(nHandle, cLinha, Len(cLinha))
//
//   If  lUpdDic 
//       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//       //³ Apaga alias do SXB                                                       ³
//       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//       While .T.
//          If  SXB->(MsSeek(aSXB[i]))
//              SXB->(RecLock("SXB",.F.))
//              SXB->(dbDelete())
//              SXB->(msUnLock())
//          Else
//              Exit
//          Endif
//       End
//       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//       //³ Appenda alias no SXB                                                     ³
//       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//       append from &cArquivo for XB_ALIAS = aSXB[i]
//   Endif
//
//Next    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPT_AtuBlo                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Apaga e importa SXB completo do PLS                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function UPT_AtuBlo()

LOCAL aBlqGen := {}
LOCAL cMotBlo := ''
LOCAL cConsid := ''
LOCAL nPos	  := 0 
LOCAL cNomBA3 := RetSqlName("BA3")
LOCAL cNomBA1 := RetSqlName("BA1")

// Carrega bloqueios...

BG1->( dbGotop() )
BG1->( dbEval({||aadd(aBlqGen, {BG1_CODBLO,BG1_BLOFAT,'F'})} ) ) // Familia

BG3->( dbGotop() )
BG3->( dbEval({||aadd(aBlqGen, {BG3_CODBLO,BG3_BLOFAT,'U'})} ) ) // Usuario

BQU->( dbGotop() )
BQU->( dbEval({||aadd(aBlqGen, {BQU_CODBLO,BQU_BLOFAT,'S'})} ) ) // Sub contrat

// Primeiro as familias...

cSql := "SELECT R_E_C_N_O_ REG, BA3_MOTBLO FROM "+cNomBA3+" WHERE BA3_FILIAL = '"+xFilial("BA3")+"' AND "
cSql += "BA3_MOTBLO <> ' ' AND D_E_L_E_T_ <> '*' ORDER BY BA3_MOTBLO "

PLSQUERY( cSql, "TRBA3" )

TRBA3->( dbGotop() )
While ! TRBA3->( Eof() )
                                                                                                 
	cMotBlo := TRBA3->BA3_MOTBLO
	nPos 	:= Ascan( aBlqGen, {|x| x[1] == TRBA3->BA3_MOTBLO .AND. x[3]== 'F' } )		                      
	
	While !TRBA3->( Eof() ) .and. TRBA3->BA3_MOTBLO == cMotBlo 
		If nPos > 0 
			BA3->( dbGoto(TRBA3->REG) )
			BA3->( RecLock("BA3", .F.) )
				BA3->BA3_BLOFAT := aBlqGen[nPos][2]
			BA3->( MsUnlock() )
		Endif
		
		TRBA3->( dbSkip() )
	Enddo
		
Enddo

TRBA3->( dbClosearea() )

// Depois os usuarios...

cSql := "SELECT R_E_C_N_O_ REG, BA1_MOTBLO, BA1_CONSID FROM "+cNomBA1+" WHERE BA1_FILIAL = '"+xFilial("BA1")+"' AND "
cSql += "BA1_MOTBLO <> ' ' AND D_E_L_E_T_ <> '*' ORDER BY BA1_MOTBLO, BA1_CONSID "

PLSQUERY( cSql, "TRBA1" )

TRBA1->( dbGotop() )
While ! TRBA1->( Eof() )
                                                                                                 
	cMotBlo := TRBA1->BA1_MOTBLO
	cConsid := TRBA1->BA1_CONSID
	nPos 	:= Ascan( aBlqGen, {|x| x[1]==TRBA1->BA1_MOTBLO .and. x[3] == TRBA1->BA1_CONSID} )		                      
	
	While !TRBA1->( Eof() ) .and. TRBA1->BA1_MOTBLO == cMotBlo .and. TRBA1->BA1_CONSID == cConsid
		If nPos > 0 
			BA1->( dbGoto(TRBA1->REG) )
			BA1->( RecLock("BA1", .F.) )
				BA1->BA1_BLOFAT := aBlqGen[nPos][2]
			BA1->( MsUnlock() )
		Endif
		
		TRBA1->( dbSkip() )
	Enddo
		
Enddo

TRBA1->( dbClosearea() )	


Return()
*/
