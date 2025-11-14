
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "COLORS.CH"

#define K_Atend     6
#define K_Cancelar  5
#define K_Legenda   7
#define K_Parametro 8
#define _nBytes 20

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA309 Ё Autor Ё Tulio Cesar            Ё Data Ё 09.09.02 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Cadastro de Procedimentos                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSA309()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Agenda Medica                                              Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA309
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Definicao de variaveis...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cAlias     := "BBD"                                                    
LOCAL oBrw
LOCAL bAjustBrw  := {|| oBrw := GetObjBrow(), PLSA309Tel(dData,oBrw,cCodInt,cLocal,cCdAmbu,cDsAmbu) }
LOCAL cPerg      := "PLA305"
LOCAL cCodLoja
LOCAL cLocal
LOCAL cCodInt
LOCAL cDsambu
LOCAL cSQL
LOCAL oSay
LOCAL _cFil305                                                                
LOCAL nRcBAU
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta opcoes da rotina...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cSala
PRIVATE cCdAmbu
PRIVATE cCodSala
PRIVATE dData     := MsDate()
PRIVATE aCdCores  := { { 'BR_AMARELO' ,'Encaixe'  },;
                        { 'BR_CINZA'   ,'Agendado'  },;
                        { 'BR_AZUL'    ,'Atendido'  },;
                        { 'BR_VERDE'   ,'Espera'    } }

PRIVATE aCores    := { { 'BBD_STATUS = "1" .And. BBD_ENCAIX = "1"',aCdCores[1,1] },;
                        { 'BBD_STATUS = "1"',aCdCores[2,1] },;
                        { 'BBD_STATUS = "4"',aCdCores[3,1] },;
                        { 'BBD_STATUS = "5"',aCdCores[4,1] } }

PRIVATE aRotina   := MenuDef()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o cabecalho da tela de atualizacoes                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCadastro := "Lancamento de Procedimento"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca parametros da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX1")

If ! Pergunte(cPerg,.T.)
   Return
Endif   

cCodInt  := mv_par01
cLocal   := mv_par02     
cCodMed  := Retcodusr()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o medico logado...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT BAU_CODIGO, R_E_C_N_O_ REG FROM "+RetSQLName("BAU")+" WHERE "
cSQL += "D_E_L_E_T_ = '' AND "
cSQL += "BAU_CODCFG = '"+cCodMed+"'"
PLSQuery(cSQL,"Trb309")

If ! Trb309->(Eof())
   cCodLoja := Trb309->BAU_CODIGO
   nRcBAU   := Trb309->REG
Else
   MsgInfo("O Vinculo Rede de Atendimento X Usuario Configurador deve ser feito antes de entrar nesta opcao")
   Trb309->(DbCloseArea())
   Return
Endif                     
Trb309->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no medico...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAU->(DbSetOrder(1))
BAU->(DbGoTo(nRcBAU))

PLSQuery(cSQL,"Trb309")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro padrao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
_cFil305 := "BBD_FILIAL = '"+xFilial("BBD")+"' .And. "
_cFil305 += "BBD_CODIGO = '"+Subs(cCodLoja,1,6)+"' .And. "
_cFil305 += "dtos(BBD_DATA) = '"+dtos(dData)+"' .And. "
_cFil305 += "BBD_LOCAL = '"+Subs(cLocal,1,3)+"' "

BBD->(DbSetFilter({||&_cFil305},_cFil305))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama mBrowse padrao...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BBD->(DbSetOrder(1))
BBD->(DbSeek(xFilial(cAlias)))

BBD->(mBrowse(006,001,022,075,cAlias, , , , , K_Atend, aCores, , , ,bAjustBrw))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera filtro antes de sair da rotina...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Trb309->(DbCloseArea())
BBD->(DbClearFilter())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA309MOV Ё Autor Ё Tulio Cesar         Ё Data Ё 08.01.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Movimentacao do atendimento de um medico a uma consulta    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSA309MOV(cAlias,nReg,nOpc)                               Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё PLSA309                                                    Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA309MOV(cAlias,nReg,nOpc, lMode, dLocData)
Local I__f := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis locais...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL oDlg
LOCAL oFolder
LOCAL oEnc01
LOCAL oEnc02
LOCAL cAliasEnc := "BTT"
LOCAL nRegEnc   := 0          
LOCAL oSay                         
LOCAL nOpca   := 0                                           
LOCAL cHorIni := ""
LOCAL bOK     := { || nOpca := 1,If((Obrigatorio(aGets,aTela)),oDlg:End(),(nOpca:=3,.F.))}
LOCAL bCanc   := {|| If(MsgYesNo(__cMsgAban),(nOpca := 0, oDlg:End()),.F.) }
LOCAL cPrefFil:= "PLSA315"          
LOCAL cFileI

LOCAL nHMsg


LOCAL aCabBTW := {}
LOCAL aDadBTW := {}
LOCAL aTrbBTW := {}
LOCAL aCpo01  := {}
LOCAL aCpo02  := {}
LOCAL nOrdBTT := BTT->(IndexOrd())
LOCAL nRecBTT := BTT->(Recno())


LOCAL aCabBPJ := {}
LOCAL aDadBPJ := {}
LOCAL aTrbBPJ := {}

PRIVATE cFileO

PRIVATE oBrwEvo
PRIVATE aCabEvo := {}
PRIVATE aDadEvo := {}
PRIVATE lEvol   := .F.

PRIVATE nOpcUpt := nOpc

PRIVATE oBrwBTW
PRIVATE oBrwBPJ 

PRIVATE aTela   := {}
PRIVATE aGets   := {}
PRIVATE aCols   := {}
PRIVATE aHeader := {}                                                        
PRIVATE aButtons:= {}

PRIVATE oMemo01
PRIVATE cMemo01 := ""

PRIVATE oMemo02
PRIVATE cMemo02 := ""

PRIVATE oMemo03
PRIVATE cMemo03 := ""

PRIVATE oMemo04
PRIVATE cMemo04 := ""

PRIVATE oMemo05
PRIVATE cMemo05 := ""

PRIVATE oMemo06
PRIVATE cMemo06 := ""

PRIVATE oMemo07
PRIVATE cMemo07 := ""

PRIVATE oMemo08
PRIVATE cMemo08 := ""

PRIVATE aRotina   := { { STRPL01   , "AxPesqui"   , 0 , K_Pesquisar  },;
                        { STRPL02  , "PLSA309MOV" , 0 , K_Visualizar },;
                        { STRPL04     , "PLSA309MOV" , 0 , K_Alterar    },;
                        { "Cancelar"    , "PLSA309MOV" , 0 , K_Cancelar   },;
                        { "Lancar Proc" , "PLSA309MOV" , 0 , K_Atend      },;
                        { "xxxxxxxxx"   , "PLSA309MOV" , 0 , 6 } }

If Valtype(lMode) # "L"
	lMode := .T.
Endif

PRIVATE cCodPac := Iif( lMode, BBD->BBD_CODPAC, M->BBD_CODPAC )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Alterar .And. BBD->BBD_STATUS <> "4"
   MsgInfo("Nao e possivel lancar p/ um paciente em espera...")
   Return
Endif   

If nOpc <> K_Visualizar .And. nOpc <> K_Excluir
   nOpc := K_Atend
Endif   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё testa se existem registros no Browse...                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lMode
	If BBD->(Eof())
		Return
	Endif
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё testa se pode alterar...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc <> K_Atend .And. BBD->BBD_STATUS <> "4" .And. nOpc <> K_Visualizar
   MsgInfo("Nao e possivel lancar  ou visualizar sem realizar o atendimento")
   Return
Endif              
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta aButtons se for atendimento...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend .Or. nOpc == K_Alterar
   aadd(aButtons,{"POSCLI",{ || PLSA309Grv(nOpc,M->BTT_CODPAC)},"Gravar Dados"})
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no usuario...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
BA1->(DbSeek(xFilial("BA1")+Iif(lMode,BBD->BBD_CODPAC, M->BBD_CODPAC)))  

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se a rotina for chamada pelo botao, eu tenho que posicionar o BTT.       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
BTT->( dbSetorder(01) )
BTT->( dbSeek( xFilial("BTT")+Iif(lMode, BBD->BBD_CODPAC,M->BBD_CODPAC) ) )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados da enchoice...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
If nOpc == K_Atend .And. nOpcUpt <> K_Alterar
   Copy cAliasEnc To Memory Blank
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Monta dados...                                                           Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   M->BTT_DATA   := Iif( lMode, dData, dLocData)
   M->BTT_CODPAC := Iif( lMode, BBD->BBD_CODPAC, M->BBD_CODPAC )
   M->BTT_NOMPAC := Iif( lMode, BBD->BBD_NOME  , M->BBD_NOME   )
Else                                                           
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona no atendimento da consulta posicionada...                      Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BTT->(DbSetOrder(1))
   BTT->(DbSeek(xFilial("BTT")+Iif( lMode, BBD->(BBD_CODPAC), M->BBD_CODPAC) ))

   Copy cAliasEnc To Memory
   nRegEnc := BTT->(Recno())
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados das Solicitacoes...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BTW" TO aCabBTW For .T.
If nOpc == K_Incluir
   Store COLS Blank "BTW" TO aDadBTW FROM aCabBTW
Else
   BTW->(DbSetOrder(1))
   If ! BTW->(DbSeek(xFilial("BTW")+BTT->BTT_CODPAC ))
      Store COLS Blank "BTW" TO aDadBTW FROM aCabBTW
   Else
      Store COLS "BTW" TO aDadBTW FROM aCabBTW VETTRAB aTrbBTW While BTW->(BTW_FILIAL+BTW_CODPAC) == xFilial("BTW")+BTT->BTT_CODPAC
   Endif
Endif                     
If lMode
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona no proximo horario...                                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nOpc == K_Atend .And. BBD->BBD_STATUS == "4" .And. nOpcUpt <> K_Alterar
		BBD->(DbSkip())
		Return
	Endif
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no usuario...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta file de entrada e saida (msg)...                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFileI := cPrefFil+Iif(lMode, BBD->(BBD_CODIGO), M->BBD_CODPAC)+"I.SMF"
cFileO := cPrefFil+Iif(lMode, BBD->(BBD_CODIGO), M->BBD_CODPAC)+"O.SMF"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 000,000 TO ndLinFin,ndColFin
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define folder...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lEvol
   @ 018,004 FOLDER oFolder SIZE 390,240 OF oDlg       PIXEL PROMPTS  "Solicitacoes de Procedimentos"
Else
   @ 018,004 FOLDER oFolder SIZE 390,240 OF oDlg       PIXEL PROMPTS  "Solicitacoes de Procedimentos"
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define enchoice...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
STORE FIELD "BTT" TO aCpo01 FOR AllTrim(X3_CAMPO) $ "BTT_CODPAC,BTT_NOMPAC"
                                
aSvaTela := {}
aTela    := {}
aGets    := {}
cVar     := "aSvaTela["+AllTrim(Str(Len(aSvaTela)+1))+"]"
aadd(aSvaTela,{})
oEnc01 := MsMGet():New(cAliasEnc ,nRegEnc ,nOpc,,,,aCpo01,{005,005,045,381},aCpo01,,,,,oFolder:aDialogs[1],,,.T.,cVar)

oBrwBTW := TPLSBRW():New(045,005,381,220,nil  ,oFolder:aDialogs[1],nil    , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBTW,aDadBTW,.F.,"BTW",K_Alterar,"Solicitacoes")

If nOpc == K_Atend
   nHMsg := FCreate(cFileI)
   FClose(nHMsg)
   FErase(cFileO)
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa o dialogo...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCanc,.F.,aButtons)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trata confirmacao...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == K_OK
	If nOpc == K_Atend .Or. nOpc == K_Alterar
		PLSA309Grv(nOpc,M->BTT_CODPAC)
		If lMode
			BBD->(DbSkip())
		Endif
	ElseIf nOpc == K_Cancelar
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicio da transacao...                                                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Begin Transaction
		If lMode
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza agenda como efetuada...                                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Copy "BBD" To Memory
			M->BBD_STATUS := "1"
			BBD->(PLUPTENC("BBD",K_Alterar))
		Endif
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza arquivo de consultas a partir de agendas medicas...             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BTT->(PLUPTENC("BTT",K_Excluir))
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Excluia...                                                               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aChave := {}
		aadd(aChave,{"BTW_CODPAC",M->BTT_CODPAC})
		oBrwBTW:Grava(aChave)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Finaliza transacao...                                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		End Transaction
	Endif
Else
	If nOpc == K_Atend
		nHMsg := FCreate(cFileO)
		fWrite(nHMsg,M->BTT_CODPAC,_nBytes)
		FClose(nHMsg)
	Endif
Endif   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA309TEL Ё Autor Ё Tulio Cesar         Ё Data Ё 08.01.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Abaixa posicao do mBrowse e exibe mensagens...             Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA309Tel(dData,oBrw,cCodInt,cLocal,cCdAmbu,cDsAmbu)
LOCAL cNomMed := AllTrim(X3COMBO("BAU_LEGEND",BAU->BAU_LEGEND))+". "+AllTrim(BAU->BAU_NOME)
LOCAL cDesLoc := Posicione("BD1",1,xFilial("BD1")+cCodInt+cLocal,"BD1_DESLOC")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Redefine o tamanho do mbrowse...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oBrw:nTop    := 95
oBrw:nBottom := oBrw:nBottom-oBrw:nTop
oBrw:nLeft   := oBrw:nLeft+018
oBrw:NRIGHT  := oBrw:NRIGHT-18
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta says informativos...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 005,055 Say oSay Prompt "PRESTADOR" Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 005,120 Say oSay Prompt cNomMed Size 150,008 PIXEL OF oBrw:OWND

@ 015,055 Say oSay Prompt "LOCAL DE ATENDIMENTO " Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 015,120 Say oSay Prompt cLocal+" - "+cDesLoc Size 150,008 PIXEL OF oBrw:OWND

@ 035,055 Say oSay Prompt "DATA   " Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 035,120 Say oSay Prompt dtoc(dData)+" ("+PLSDIASEM(dData)+")"     Size 150,008 PIXEL OF oBrw:OWND

@ 005,273 BITMAP oBmp RESNAME "BR_AMARELO"   OF oBrw:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ 005,284 Say oSay PROMPT "Encaixe" SIZE 040,010 OF oBrw:OWND PIXEL

@ 005,313 BITMAP oBmp RESNAME "BR_CINZA"   OF oBrw:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ 005,324 Say oSay PROMPT "Agendado" SIZE 040,010 OF oBrw:OWND PIXEL

@ 020,313 BITMAP oBmp RESNAME "BR_VERDE" OF oBrw:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ 020,324 Say oSay PROMPT "Espera" SIZE 040,010 OF oBrw:OWND PIXEL

@ 020,273 BITMAP oBmp RESNAME "BR_AZUL" OF oBrw:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ 020,284 Say oSay PROMPT "Atendido" SIZE 040,010 OF oBrw:OWND PIXEL
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA309GRV Ё Autor Ё Tulio Cesar         Ё Data Ё 08.07.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Grava os dados sem a necessidade de se fechar a tela...    Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/                                      
Static Function PLSA309Grv(nOpc,cCodPAC)
LOCAL nH           
LOCAL aChave                                                                  
LOCAL lNovo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa se existe na base de dados...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BTT->(DbSetOrder(1))
lNovo := !BTT->(DbSeek(xFilial("BTT")+cCodPAC))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Controle de numeracao igual...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend
   nH := PLSAbreSem("PLSA309.SMF")
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da transacao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Begin Transaction   

If lNovo
   BTT->(PLUPTENC("BTT",K_Incluir))
Else
   BTT->(PLUPTENC("BTT",K_Alterar))
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava solicitacoes...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aChave := {} 
aadd(aChave,{"BTW_CODPAC",M->BTT_CODPAC})
oBrwBTW:Grava(aChave)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza transacao...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
End Transaction

If nOpc == K_Atend
   nHMsg := FCreate(cFileO)
   fWrite(nHMsg,M->BTT_CODPAC,_nBytes)
   FClose(nHMsg)
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim controle numeracao...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend
   PLSFechaSem(nH,"PLSA309.SMF")
Endif          


Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁMenuDef   Ё Autor Ё Darcio R. Sporl       Ё Data Ё04/01/2007Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Utilizacao de menu Funcional                               Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁArray com opcoes da rotina.                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁParametros do array a Rotina:                               Ё╠╠
╠╠Ё          Ё1. Nome a aparecer no cabecalho                             Ё╠╠
╠╠Ё          Ё2. Nome da Rotina associada                                 Ё╠╠
╠╠Ё          Ё3. Reservado                                                Ё╠╠
╠╠Ё          Ё4. Tipo de Transa┤└o a ser efetuada:                        Ё╠╠
╠╠Ё          Ё	  1 - Pesquisa e Posiciona em um Banco de Dados           Ё╠╠
╠╠Ё          Ё    2 - Simplesmente Mostra os Campos                       Ё╠╠
╠╠Ё          Ё    3 - Inclui registros no Bancos de Dados                 Ё╠╠
╠╠Ё          Ё    4 - Altera o registro corrente                          Ё╠╠
╠╠Ё          Ё    5 - Remove o registro corrente do Banco de Dados        Ё╠╠
╠╠Ё          Ё5. Nivel de acesso                                          Ё╠╠
╠╠Ё          Ё6. Habilita Menu Funcional                                  Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MenuDef()
Private aRotina := {	{ STRPL01   , "AxPesqui"   , 0 , K_Pesquisar	, 0, .F.},;
						{ STRPL02  , "PLSA309MOV" , 0 , K_Visualizar	, 0, Nil},;
						{ "Lancar Proc" , "PLSA309MOV" , 0 , K_Atend		, 0, Nil},;
						{ STRPL04     , "PLSA309MOV" , 0 , K_Alterar		, 0, Nil},;
						{ "Cancelar"    , "PLSA309MOV" , 0 , K_Cancelar		, 0, Nil} }
Return(aRotina)
