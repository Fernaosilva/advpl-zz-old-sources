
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
╠╠ЁFuncao    Ё PLSA308 Ё Autor Ё Tulio Cesar            Ё Data Ё 09.09.02 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Atendimento de exames Medicos                              Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSA308()                                                  Ё╠╠╠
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
Function PLSA308
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Definicao de variaveis...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cAlias     := "BBD"                                                    
LOCAL oBrw
LOCAL bAjustBrw  := {|| oBrw := GetObjBrow(), PLSA308Tel(dData,oBrw,cCodInt,cLocal,cCdAmbu,cDsAmbu) }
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

PRIVATE aRotina   := { { STRPL01   , "AxPesqui"   , 0 , K_Pesquisar  },;
                        { STRPL02  , "PLSA308MOV" , 0 , K_Visualizar },;
                        { "Lancar Exam" , "PLSA308MOV" , 0 , K_Atend      },;
                        { "Alterar"     , "PLSA308MOV" , 0 , K_Alterar    },;
                        { "Cancelar"    , "PLSA308MOV" , 0 , K_Cancelar   } }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o cabecalho da tela de atualizacoes                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCadastro := "Atendimento"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca parametros da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX1")

If ! Pergunte(cPerg,.T.)
   Return
Endif   

cCodInt  := mv_par01
cLocal   := mv_par02     
//cCodMed  := mv_par03
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o medico logado...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT BAU_CODIGO, R_E_C_N_O_ REG FROM "+RetSQLName("BAU")+" WHERE "
cSQL += "D_E_L_E_T_ = '' AND "
cSQL += "BAU_CODCFG = '"+RetCodUsr()+"'"
PLSQuery(cSQL,"Trb305")

If ! Trb305->(Eof())
   cCodLoja := Trb305->BAU_CODIGO
   nRcBAU   := Trb305->REG
Else
   MsgInfo("O Vinculo Rede de Atendimento X Usuario Configurador deve ser feito antes de entrar nesta opcao")
   Trb305->(DbCloseArea())
   Return
Endif                     
Trb305->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no medico...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAU->(DbSetOrder(1))
BAU->(DbGoTo(nRcBAU))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca em qual sala ele esta...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT BGF_CODIGO, BGF_NSALA, BGF_CDAMBU FROM "+BGF->(RetSQLName("BGF"))+" WHERE "
cSQL += "BGF_FILIAL = '"+xFilial("BGF")+"' AND "
cSQL += "D_E_L_E_T_ = '' AND "
cSQL += "BGF_CODLOJ = '"+cCodLoja+"' AND "
cSQL += "BGF_CODINT = '"+cCodInt+"' AND "
cSQL += "BGF_CODLOC = '"+cLocal+"' AND "
cSQL += "BGF_STATUS = '1'"

PLSQuery(cSQL,"Trb305")

Trb305->(DbGoTop())
If ! Trb305->(Eof())
   cSala   := Trb305->BGF_NSALA       
   cCdAmbu := Trb305->BGF_CDAMBU
   cDsambu := BSD->(Posicione("BSD",1,xFilial("BSD")+cCdAmbu,"BSD_DSAMBU"))
   cCodSala:= Trb305->BGF_CODIGO  
Endif
Trb305->(DbCloseArea())

If Empty(cSala)
   MsgInfo("Por favor, confira os parametros informados na entrada da rotina.")
   Return
Endif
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
BBD->(DbClearFilter())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA308MOV Ё Autor Ё Tulio Cesar         Ё Data Ё 08.01.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Movimentacao do atendimento de um medico a uma consulta    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSA308MOV(cAlias,nReg,nOpc)                               Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё PLSA308                                                    Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA308MOV(cAlias,nReg,nOpc)
Local I__f := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis locais...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL oDlg
LOCAL oFolder
LOCAL oEnc01
LOCAL oEnc02
LOCAL cAliasEnc := "BTH"
LOCAL nRegEnc   := 0          

LOCAL oSay                         
LOCAL nOpca   := 0                                           
LOCAL cHorIni := ""

LOCAL bOK     := { || nOpca := 1,If((Obrigatorio(aGets,aTela)),oDlg:End(),(nOpca:=3,.F.))}
LOCAL bCanc   := {|| If(MsgYesNo(__cMsgAban),(nOpca := 0, oDlg:End()),.F.) }
LOCAL cPrefFil:= "PLSA315"          
LOCAL cFileI

LOCAL nHMsg


LOCAL aCabBTI := {}
LOCAL aDadBTI := {}
LOCAL aTrbBTI := {}
LOCAL aCpo01  := {}
LOCAL aCpo02  := {}
LOCAL nOrdBTH := BTH->(IndexOrd())
LOCAL nRecBTH := BTH->(Recno())


LOCAL aCabBPJ := {}
LOCAL aDadBPJ := {}
LOCAL aTrbBPJ := {}

PRIVATE cFileO

PRIVATE oBrwEvo
PRIVATE aCabEvo := {}
PRIVATE aDadEvo := {}
PRIVATE cCodPac := BBD->BBD_CODPAC
PRIVATE lEvol   := .F.

PRIVATE nOpcUpt := nOpc

PRIVATE oBrwBTI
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
                        { STRPL02  , "PLSA308MOV" , 0 , K_Visualizar },;
                        { STRPL04     , "PLSA308MOV" , 0 , K_Alterar    },;
                        { "Cancelar"    , "PLSA308MOV" , 0 , K_Cancelar   },;
                        { "Lancar Exam" , "PLSA308MOV" , 0 , K_Atend      },;
                        { "xxxxxxxxx"   , "PLSA308MOV" , 0 , 6 } }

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

//If nOpc == K_Atend .And. BBD->BBD_STATUS == "4" .And. nOpcUpt <> K_Alterar
//   MsgInfo("Atendimento ja realizado...")
//   Return
//Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё testa se existem registros no Browse...                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BBD->(Eof())
   Return
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё O paciente deve estar em espera...                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//If nOpc == K_Atend 
//  If ! ( (BBD->BBD_STATUS = "1" .And. BBD->BBD_ENCAIX = "1") .Or. (BBD->BBD_STATUS = "5") .Or. (BBD->BBD_STATUS = "4") ) .And. nOpcUpt <> K_Alterar
//      MsgInfo("O Paciente deve estar em espera para ser atendido pelo Medico")
//      Return
//   Endif   
//Endif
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
   aadd(aButtons,{"POSCLI",{ || PLSA308Grv(nOpc,M->BTH_CODATE)},"Gravar Dados"})
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no usuario...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
BA1->(DbSeek(xFilial("BA1")+BBD->BBD_CODPAC))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados da enchoice...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend .And. nOpcUpt <> K_Alterar
   Copy cAliasEnc To Memory Blank          
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Monta dados...                                                           Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If nOpc == K_Atend
      M->BTH_CODATE := PLSA308Num(dData)
   Endif   
   M->BTH_DATA   := dData
   M->BTH_HORINI := Time()
   M->BTH_CODPAC := BBD->BBD_CODPAC
   M->BTH_NOMPAC := BBD->BBD_NOME
   M->BTH_IDADE  := IF(!Empty(BA1->BA1_DATNAS),Calc_Idade(dData,BA1->BA1_DATNAS),0)
Else
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona no atendimento da consulta posicionada...                      Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BTH->(DbSetOrder(1))
   BTH->(DbSeek(xFilial("BTH")+BBD->(BBD_NUMATE)))

   Copy cAliasEnc To Memory
   nRegEnc := BTH->(Recno())
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados das Solicitacoes...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BTI" TO aCabBTI For .T.
If nOpc == K_Incluir
   Store COLS Blank "BTI" TO aDadBTI FROM aCabBTI
Else
   BTI->(DbSetOrder(1))
   If ! BTI->(DbSeek(xFilial("BTI")+BTH->BTH_CODATE))
      Store COLS Blank "BTI" TO aDadBTI FROM aCabBTI
   Else
      Store COLS "BTI" TO aDadBTI FROM aCabBTI VETTRAB aTrbBTI While BTI->(BTI_FILIAL+BTI_CODATE) == xFilial("BTI")+BTH->BTH_CODATE
   Endif
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no proximo horario...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend .And. BBD->BBD_STATUS == "4" .And. nOpcUpt <> K_Alterar
   BBD->(DbSkip())
   Return
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no usuario...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta file de entrada e saida (msg)...                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFileI := cPrefFil+BBD->(BBD_CODIGO)+"I.SMF"
cFileO := cPrefFil+BBD->(BBD_CODIGO)+"O.SMF"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados dos MEMO...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMemo01 := M->BTH_QUEPRI
cMemo02 := M->BTH_QUEDOE
cMemo03 := M->BTH_QUECLI
cMemo04 := M->BTH_QUIFAM
cMemo05 := M->BTH_DESREC   
cMemo06 := M->BTH_QUEEXA
cMemo07 := M->BTH_QUECON   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 000,000 TO ndLinFin,ndColFin
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define folder...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lEvol
   @ 018,004 FOLDER oFolder SIZE 390,240 OF oDlg       PIXEL PROMPTS  "Solicitacoes de Exames"
Else
   @ 018,004 FOLDER oFolder SIZE 390,240 OF oDlg       PIXEL PROMPTS  "Solicitacoes de Exames"
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define enchoice...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
STORE FIELD "BTH" TO aCpo01 FOR AllTrim(X3_CAMPO) $ "BTH_CODATE,BTH_CODPAC,BTH_NOMPAC"
                                
STORE FIELD "BTH" TO aCpo02 FOR AllTrim(X3_CAMPO) $ "BTH_DATRET,BTH_PESO,BTH_ALTURA,BTH_PREART,BTH_PRECAR,BTH_TEMPER,BTH_CID,BTH_DESCID,BTH_IDADE"

aSvaTela := {}
aTela    := {}
aGets    := {}
cVar     := "aSvaTela["+AllTrim(Str(Len(aSvaTela)+1))+"]"
aadd(aSvaTela,{})
oEnc01 := MsMGet():New(cAliasEnc ,nRegEnc ,K_Alterar,,,,aCpo01,{005,005,045,381},aCpo01,,,,,oFolder:aDialogs[1],,,.T.,cVar)       

//aSvaTela[len(aSvaTela)] = aClone(aTela)                                                                   //080
//aTela    := {}
//aGets    := {}
//cVar     := "aSvaTela["+AllTrim(Str(Len(aSvaTela)+1))+"]"
//aadd(aSvaTela,{})
//oEnc02 := MsMGet():New(cAliasEnc ,nRegEnc ,K_Alterar,,,,aCpo02,{160,005,225,381},aCpo02,,,,,oFolder:aDialogs[1],,,.F.,cVar)       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta browse com as solicitacoes de exames...                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oBrwBTI := TPLSBRW():New(045,005,381,220,nil  ,oFolder:aDialogs[1],nil    , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aCabBTI,aDadBTI,.F.,"BTI",K_Alterar,"Solicitacoes")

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
      PLSA308Grv(nOpc,M->BTH_CODATE)
      BBD->(DbSkip())
   ElseIf nOpc == K_Cancelar
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Inicio da transacao...                                                   Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      Begin Transaction
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Atualiza agenda como efetuada...                                         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      Copy "BBD" To Memory

      M->BBD_NUMATE := ""
      M->BBD_STATUS := "1"
      BBD->(PLUPTENC("BBD",K_Alterar))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Atualiza arquivo de consultas a partir de agendas medicas...             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BTH->(PLUPTENC("BTH",K_Excluir))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Excluia...                                                               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {} 
      aadd(aChave,{"BTI_CODATE",M->BTH_CODATE})
      oBrwBTI:Grava(aChave)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Excluia...                                                               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {} 
      aadd(aChave,{"BPJ_CODATE",M->BTH_CODATE})
      aadd(aChave,{"BPJ_CODPAC",M->BTH_CODPAC})
      oBrwBPJ:Grava(aChave)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Finaliza transacao...                                                    Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      End Transaction
   Endif 
Else
   If nOpc == K_Atend
      nHMsg := FCreate(cFileO)
      fWrite(nHMsg,cSala+M->BTH_CODPAC,_nBytes)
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
╠╠ЁFuncao    Ё PLSA308NUM Ё Autor Ё Tulio Cesar         Ё Data Ё 08.01.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Retorna o proximo numero...                                Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA308Num(dData)
LOCAL cAno := Subs(dtos(dData),1,4)
LOCAL cRet      
LOCAL nTam := 08

BTH->(DbSetOrder(1))
BTH->(DbSeek(xFilial("BTH")+cAno+Replicate("9",8),.T.))

BTH->(DbSkip(-1))

IF BTH->(BTH_FILIAL+Subs(BTH_CODATE,1,4)) == xFilial("BTH")+cAno
   cRet := Subs(BTH->BTH_CODATE,1,4)+StrZero(Val(Subs(BTH->BTH_CODATE,5,8))+1,nTam)
Else
   cRet := cAno+StrZero(1,nTam)
Endif       

Return(cRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA308TEL Ё Autor Ё Tulio Cesar         Ё Data Ё 08.01.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Abaixa posicao do mBrowse e exibe mensagens...             Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA308Tel(dData,oBrw,cCodInt,cLocal,cCdAmbu,cDsAmbu)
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
@ 005,055 Say oSay Prompt "PRESTADOR " Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 005,120 Say oSay Prompt cNomMed Size 150,008 PIXEL OF oBrw:OWND

@ 015,055 Say oSay Prompt "LOCAL DE ATENDIMENTO " Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 015,120 Say oSay Prompt cLocal+" - "+cDesLoc Size 150,008 PIXEL OF oBrw:OWND

@ 025,055 Say oSay Prompt "AMBULATORIO " Size 150,008 PIXEL OF oBrw:OWND COLOR CLR_HBLUE         
@ 025,120 Say oSay Prompt cCdAmbu+" - "+cDsAmbu Size 150,008 PIXEL OF oBrw:OWND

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
╠╠ЁFuncao    Ё PLSA308GRV Ё Autor Ё Tulio Cesar         Ё Data Ё 08.07.02 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Grava os dados sem a necessidade de se fechar a tela...    Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLSA308Grv(nOpc,cCodAte)
Local I__f := 0
LOCAL nH           
LOCAL aChave                                                                  
LOCAL lNovo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa se existe na base de dados...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BTH->(DbSetOrder(1))
lNovo := !BTH->(DbSeek(xFilial("BTH")+cCodAte))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Controle de numeracao igual...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend
   nH := PLSAbreSem("PLSA308.SMF")
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da transacao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Begin Transaction
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza agenda como efetuada...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Copy "BBD" To Memory

If nOpc == K_Atend .And. lNovo
   M->BBD_NUMATE := PLSA308Num(dData)
Endif   

M->BBD_STATUS := "4"
M->BBD_CODPAC := M->BTH_CODPAC
M->BBD_NOME   := M->BTH_NOMPAC
M->BBD_NSALA  := cSala
M->BBD_CDAMBU := cCdAmbu
M->BBD_CODSAL := cCodSala

BBD->(PLUPTENC("BBD",K_Alterar))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza mais uma consulta atendida para a sala aberta...                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BGF->(DbSetOrder(1))
If BGF->(DbSeek(xFilial("BGF")+cCodSala))
   BGF->(RecLock("BGF",.F.))
   BGF->BGF_NATEND := BGF->BGF_NATEND + 1
   BGF->(MsUnLock())
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza arquivo de consultas a partir de agendas medicas...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend
   M->BTH_CODATE := M->BBD_NUMATE
Endif

M->BTH_QUEPRI := cMemo01
M->BTH_QUEDOE := cMemo02
M->BTH_QUECLI := cMemo03
M->BTH_QUIFAM := cMemo04
M->BTH_DESREC := cMemo05
M->BTH_QUEEXA := cMemo06
M->BTH_QUECON := cMemo07
M->BTH_HORFIN := Time()
If lNovo
   BTH->(PLUPTENC("BTH",K_Incluir))
Else
   BTH->(PLUPTENC("BTH",K_Alterar))
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava solicitacoes...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aChave := {} 
aadd(aChave,{"BTI_CODATE",M->BTH_CODATE})
oBrwBTI:Grava(aChave)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza transacao...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
End Transaction

If nOpc == K_Atend
   nHMsg := FCreate(cFileO)
   fWrite(nHMsg,cSala+M->BTH_CODPAC,_nBytes)
   FClose(nHMsg)
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim controle numeracao...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Atend
   PLSFechaSem(nH,"PLSA308.SMF")
Endif          


Return
