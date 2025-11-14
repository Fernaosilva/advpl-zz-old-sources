
#INCLUDE "Plsa805.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA805 Ё Autor Ё Tulio Cesar            Ё Data Ё 04.01.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Autorizacao de uma forma mais simples somente para consultaЁ╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSA805()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA805
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis PRIVATE...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := STR0004 //"Autorizacao de Consultas"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereca a funcao de BROWSE...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BE2->(DbSetOrder(1))
BE2->(DbGoTop())
BE2->(mBrowse(06,01,22,75,"BE2"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLA805MOV Ё Autor Ё Tulio Cesar          Ё Data Ё 04.01.00 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Programa de Movimentacao da Autorizacao de consultas...    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLA805Mov(cAlias,nReg,nOpc)
LOCAL aOldArea := GetArea()
LOCAL aRet     := {}
LOCAL nInd     := 1
LOCAL cCampBE2 := ""
LOCAL cCampBE1 := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caso seja alteracao exibe mensagem...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc == K_Alterar
   MsgInfo(STR0005) //"Nao se pode alterar uma autorizacao. Consulte o Administrador do Sistema"
   Return
ElseIf nOpc == K_Excluir 
   cCodUsr := RetCodUsr()
   cGroup  := GrpRetName(cCodUsr)
   If AllTrim(Upper(cGroup)) <> STRPL10
      MsgInfo(STR0006) //"Somente usuarios Administradores pode excluir uma autorizacao"
      Return
   Endif   
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva area antiga...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aOldArea := GetArea()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Enchoice...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nOpcA := 0                                                           
PRIVATE nOpcx := nOpc
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da EnchoiceBar                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aButtons  := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Enchoice                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE oEncAut
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da TPLSBRW...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oBrwAut
PRIVATE aHeader  := {}
PRIVATE aCols    := {}
PRIVATE aColsTrab
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Logicos genericos...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE lInclui := (nOpcx == K_Incluir)
PRIVATE lVisual := (nOpcx == K_Visualizar)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Dialogo Principal...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oDlg
PRIVATE cCodPad := "01"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Genericos...                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nColAut
PRIVATE nItensSIM := 0
PRIVATE nItensNAO := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava chave da autorizacao...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cChave   := BE2->(BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT)
PRIVATE nRecno   := BE2->(Recno())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta campos especificos...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCampos := "BE1_USUARI,BE1_MATANT,BE1_NOMUSR,BE1_DATPRO,BE1_CODCRE,BE1_NOMCRE,BE1_CODLOC"
cCampos += ",BE1_DESLOC,BE1_ENDLOC,BE1_SIGRES,BE1_CRRESP,BE1_NOMRES,BE1_SIGLA,BE1_REGSOL,BE1_NOMSOL,BE1_USUOPE"
cCampos += ",BE1_NUMAUT,BE1_ANOAUT,BE1_MESAUT,BE1_ESTSOL,BE1_CODESP,BE1_DESESP"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada para inclusao de outros campos para serem exibidos      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PL805CPO")
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Exemplo de retorno : {BE1_ESTSOL}                                        Ё
   //Ё                      {BE1_CODFFF}                                        Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   aRet    := ExecBlock("PL805CPO",.T.,.T.)
   For nInd := 1 To Len(aRet)
       cCampos += ","+aRet[nInd,1]
   Next
Endif

aCampos := {}

SX3->(DbSetOrder(1))
If SX3->(DbSeek("BE1"))
   While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == "BE1"
         If AllTrim(SX3->X3_CAMPO) $ cCampos
            aadd(aCampos,SX3->X3_CAMPO)
         Endif   
   SX3->(DbSkip())
   Enddo
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define botoes do EnchoiceBar                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Inclui
   aadd(aButtons,{"S4WB004N"    ,{|| A090Limpa("BE1",oEncAut,oBrwAut,"BE2") },STR0007}                  ) //"Limpar Tela - <F5>"
   SetKey(VK_F5,{|a,b| A090Limpa("BE1",oEncAut,oBrwAut,"BE2") })
Endif   

aadd(aButtons,{"SALARIOS" ,{|| PLPOSFIN(M->BE1_USUARI,.T.,.T.) },STR0008}           )  //"Posicao Financeira - <F6>"
SetKey(VK_F6,{|a,b| PLPOSFIN(M->BE1_USUARI,.T.,.T.) })

//aadd(aButtons,{"RELATORIO",{|| PLHISMOV(M->BE1_USUARI) },STR0009}     ) //"Historico de Movimentacao - <F7>"
//SetKey(VK_F7,{|a,b| PLHISMOV(M->BE1_USUARI) })

aadd(aButtons,{"EDIT"      ,{|| Pergunte("PLA805",.T.),cCodPad := mv_par01 }, STR0021} ) //"Altera Codigo da Tabela Padrao Saude - <F8>"
SetKey(VK_F8,{|a,b| Pergunte("PLA805",.T.),cCodPad := mv_par01 })

aadd(aButtons,{"POSCLI"      ,{|| (M->BE1_USUARI) },STR0010}                  ) //"Alterar Dados do Titular/Preposto - <F8>"
SetKey(VK_F9,{|a,b| PLAltCli(M->BE1_USUARI) })

aadd(aButtons,{"GROUP"      ,{|| PLSA530() },STR0011}                  ) //"Solicitantes - <F9>"
SetKey(VK_F10,{|a,b| PLSA530() })

aadd(aButtons,{"PLNPROP"     ,{|| PlValCob() },STR0012}                  ) //"Composicao de Cobranca"
SetKey(VK_F11,{|a,b| PlValCob() })

aadd(aButtons,{"POSCLI",{|| aVet := PLSSol(), M->BE1_SIGLCR := aVet[1], M->BE1_REGSOL := aVet[2], M->BE1_NOMSOL := aVet[3]  },"Pesquisar Solicitante por Nome"})
SetKey(VK_F12,{|| aVet := PLSSol(), M->BE1_SIGLCR := aVet[1], M->BE1_REGSOL := aVet[2], M->BE1_NOMSOL := aVet[3]  })
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta M->XXX_Campo de acordo com a opcao escolhida...                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lInclui
   BE1->(RegToMemory("BE1",.T.))
Else
   BE1->(RegToMemory("BE1",.F.))
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no registro selecionado...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BE2->(DbGoTo(nRecno))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Dialog...                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Enchoice e GetDados...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oEncAut := MSMGET():New("BE1",BE1->(Recno()),nOpcx,,,,aCampos,{015,001,190,355},aCampos,,,,,oDlg,,,.F.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa Dialog...                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg ON INIT Eval({ || PlInitCols(aCols,aHeader,oBrwAut), EnchoiceBar(oDlg,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. PLA90Resp(M->BE1_CODCRE,M->BE1_SIGRES,M->BE1_CRRESP) .And. PL805Con() ,oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()},.F.,aButtons) })      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizacao dos dados se necessario...                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == K_OK
   If nOpcx == K_Incluir
 	   Begin Transaction         
   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Neste ponto gravo dados fixos.                                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      M->BE1_NUMAUT := PLNUMAUT(M->BE1_ANOAUT,M->BE1_MESAUT)
      M->BE1_HORFIN := Time()
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava dados utilizando rotina generica...                                Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA1->(DbSetOrder(2))
      
      If ! BA1->(DbSeek(xFilial("BA1")+M->BE1_USUARI))
         Help("",1,"PL805BA1")
      Endif
      BE2->(RecLock("BE2",.T.))
      BE2->BE2_FILIAL := xFilial("BE2")
      BE2->BE2_DATPRO := M->BE1_DATPRO
      BE2->BE2_CODCRE := M->BE1_CODCRE
      BE2->BE2_CODLOC := M->BE1_CODLOC
      BE2->BE2_CODESP := M->BE1_CODESP
      BE2->BE2_USUOPE := PLRETOPE()
      BE2->BE2_DTDIGI := Date()
      BE2->BE2_HORINI := M->BE1_HORINI
      BE2->BE2_HORFIN := Time()
      BE2->BE2_SEGTOT := "00"
      BE2->BE2_NUMCON := BA1->BA1_NUMCON
      BE2->BE2_CODINT := BA1->BA1_CODINT
      BE2->BE2_CODEMP := BA1->BA1_CODEMP
      BE2->BE2_MATRIC := BA1->BA1_MATRIC
      BE2->BE2_TIPREG := BA1->BA1_TIPREG
      BE2->BE2_MATUSU := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
      BE2->BE2_ANOAUT := M->BE1_ANOAUT
      BE2->BE2_MESAUT := M->BE1_MESAUT
      BE2->BE2_NUMAUT := M->BE1_NUMAUT      
      BE2->BE2_POSPAG := "N"          
      BE2->BE2_ESTSOL := M->BE1_ESTSOL
      BE2->BE2_SIGLA  := M->BE1_SIGLA
      BE2->BE2_REGSOL := M->BE1_REGSOL
      BE2->BE2_SIGRES := M->BE1_SIGRES
      BE2->BE2_CRRESP := M->BE1_CRRESP
      BE2->BE2_CODPAD := cCodPad
      BE2->BE2_CODPRO := "00010014"
      BE2->BE2_QTDREF := 1
      BE2->BE2_STACRI := "00"
      BE2->BE2_CODLIB := "00"

      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava os campos que foram criados pelo ponto de entrada ...              Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nInd := 1
      SX3->(DbSetOrder(2))
      For nInd := 1 To Len(aRet)
          cCampBE2  := "BE2->BE2_"+Subs(aRet[nInd,1],5,6)
          cCampBE1  := "M->BE1_"+Subs(aRet[nInd,1],5,6)     

          If SX3->(DbSeek(aRet[nInd,1]))
             If SX3->X3_CONTEXT <> "V"
                &cCampBE2 := &cCampBE1
             Endif
          Endif
                        
      Next
      
      BE2->(MsUnLock())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe tela com os dados do autorizacao...                                Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpcx == K_Incluir
         A805Final()
      Endif
      
 	   End Transaction
   Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desativa Sets Keys...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SET KEY VK_F5 TO
SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura area antiga...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea(aOldArea)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё A805Final Ё Autor Ё Tulio Cesar          Ё Data Ё 20.04.00 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Exibir dados da autorizacao/liberacao efetuada             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function A805Final()
LOCAL cNomUser
LOCAL cSIM
LOCAL nNAO
LOCAL cNomCre
LOCAL oDlg

LOCAL oFontNum
LOCAL oFontAutor                                    
LOCAL oFontTit
LOCAL oSay
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define fontes utilizadas somente nesta funcao...                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra Resumo da Autorizacao...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE STR0013+M->BE1_SEGTOT+STR0014 FROM 009,000 TO 024,070 OF GetWndDefault() //"Dados da Autorizacao - Tempo Percorrido "###" Segundo(s)"

cNomUser := TransForm(M->BE1_USUARI,PesqPict("BE1","BE1_USUARI"))+STR0015+M->BE1_NOMUSR //" - "
cNomCre  := AllTrim(M->BE1_CODCRE)+STR0015+M->BE1_NOMCRE //" - "

SButton():New(097, 005, 1, {|| oDlg:End() },,.T.)
         
@ 007,005 SAY oSay PROMPT STR0016  SIZE 220,010 OF oDlg PIXEL FONT oFontNum //"Autorizacao Numero   "
@ 006,095 SAY oSay PROMPT M->BE1_ANOAUT+STR0017+M->BE1_MESAUT+"-"+AllTrim(Str(Val(M->BE1_NUMAUT))) SIZE 220,010 OF oDlg PIXEL FONT oFontAutor COLOR CLR_HRED //"."

@ 025,005 SAY oSay PROMPT STR0018  SIZE 220,010 OF oDlg PIXEL FONT AdvFont //"Usuario              "
@ 025,065 MSGET cNomUser                           SIZE 205,010 OF oDlg PIXEL FONT oFontTit COLOR CLR_HBLUE

@ 043,005 SAY oSay PROMPT STR0019  SIZE 220,010 OF oDlg PIXEL FONT AdvFont //"Credenciado          "
@ 043,065 MSGET cNomCre                            SIZE 205,010 OF oDlg PIXEL FONT oFontTit COLOR CLR_HBLUE

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLVLDCON  Ё Autor Ё Tulio Cesar          Ё Data Ё 04.01.01 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validar se o usuario pode realizar a consulta.             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function PL805Con()
   
//lRet := PL090Aut("00010014",1,M->BE1_USUARI,M->BE1_CODLOC,M->BE1_CODORD,M->BE1_CODCRE,M->BE1_LOJA,nil,.F.,M->BE1_DATPRO,M->BE1_CRRESP,M->BE1_SIGRES)

//If ! lRet
//   MsgStop(STR0020) //"Nao autorizado."   
//Else
//   lRet := PLSVLDPRO(M->BE1_CODESP,cCodPad,"00010014",M->BE1_CODLOC,Subs(M->BE1_USUARI,1,4),M->BE1_CODCRE)
//Endif


Return(lRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁMenuDef   Ё Autor Ё Darcio R. Sporl       Ё Data Ё08/01/2007Ё╠╠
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
╠╠Ё          Ё		1 - Pesquisa e Posiciona em um Banco de Dados           Ё╠╠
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
Private aRotina := {	{ STR0001	,'AxPesqui' ,  0, K_Pesquisar  , 0, .F.},; //"Pesquisar"
											{ STR0002	,'PLA805Mov',  0, K_Visualizar , 0, Nil},; //"Visualizar"
											{ STR0003	,'PLA805Mov',  0, K_Incluir    , 0, Nil} } //"Incluir"
Return(aRotina)                                                  