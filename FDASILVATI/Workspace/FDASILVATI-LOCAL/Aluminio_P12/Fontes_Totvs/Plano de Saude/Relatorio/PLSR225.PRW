#INCLUDE "Plsr225.ch"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR225 ³ Autor ³ Tulio Cesar            ³ Data ³ 23.08.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Titulos a Receber/Pagar                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR225()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³06.02.2001³      ³Guilherme    ³ Retirar os parametros: cMesDe,cAnoDe  ³±±±
±±³          ³      ³Brunoro      ³ cMesAte e cAnoAte                     ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define nome da funcao...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PLSR225()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nQtdLin     := 58
PRIVATE cNomeProg   := "PLSR225"
PRIVATE nCaracter   := 15
PRIVATE nColuna     := 00
PRIVATE nLimite     := 132 
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := STR0001 //"Posicao de Cobranca"
PRIVATE cDesc1      := STR0001 //"Posicao de Cobranca"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := Space(nLimite)
PRIVATE cAlias      := "SE1"
PRIVATE cPerg       := "PLR225"
PRIVATE cRel        := "PLSR225"
PRIVATE nLi         := 01
PRIVATE m_pag       := 1
PRIVATE aReturn     := { "Zebrado", 1,STR0002, 1, 1, 1, "",1 } //"Administracao"
PRIVATE lAbortPrint := .F.                                                                       
PRIVATE aOrdens     := {STR0003,STR0004,STR0005,STR0006,STR0007} //"Dia de Vencimento/Data de Baixa"###"Grupo/Empresa"###"Ano/Mes Base"###"Matricula Familia"###"Corretor"
PRIVATE lDicion     := .F.
PRIVATE lCompres    := .F.
PRIVATE lCrystal    := .F.
PRIVATE lFiltro     := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados dos parametros do relatorio...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nTipo       
PRIVATE nModelo
PRIVATE cGruDe
PRIVATE cGruAte
PRIVATE dBaiDe
PRIVATE dBaiAte
PRIVATE dVenDe
PRIVATE dVenAte
//PRIVATE cMesDe
//PRIVATE cAnoDe
//PRIVATE cMesAte
//PRIVATE cAnoAte
PRIVATE cBanDe
PRIVATE cBanAte
PRIVATE cNatDe
PRIVATE cNatAte               
PRIVATE nTipChv                                                               
PRIVATE lSalta           
PRIVATE nBloq 

fAjusSX1(cPerg) // Ajusta o Pergunte

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recebe parametros                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)            

nTipo   := mv_par01    
nModelo := mv_par02
cGruDe  := mv_par03
cGruAte := mv_par04
dBaiDe  := mv_par05
dBaiAte := mv_par06
dVenDe  := mv_par07
dVenAte := mv_par08
//cMesDe  := mv_par09
//cAnoDe  := mv_par10
//cMesAte := mv_par11
//cAnoAte := mv_par12
cNatDe  := mv_par09
cNatAte := mv_par10
nTipChv := mv_par11
lSalta  := IF(mv_par12=1,.T.,.F.)
nBloq   := mv_par13
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta cabecalho do relatorio de acordo com Tipo...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nTipo == 1 // Aberto
       If nModelo == 2
          If nTipChv == 1
             cCabec1 := STR0008 //"MATRICULA        NOME DO CLIENTE/TITULAR                          TELEFONE        VENCTO  VL TITULO      SALDO      JUROS      TOTAL"
          Else
             cCabec1 := STR0009 //"PRF NUM          NOME DO CLIENTE/TITULAR                           TELEFONE       VENCTOX  VL TITULO      SALDO      JUROS      TOTAL"
          Endif   
       Else
          cCabec1 := "                                                                                     VALOR LIQUIDO      SALDO      JUROS      TOTAL"
       Endif   
       cTitulo := cTitulo + STR0010+IF(nModelo==2,STR0011,STR0012)+")" //" - Em Aberto ("###"Analitico"###"Sintetico"
ElseIf nTipo == 2 //Recebidos
       If nModelo == 2
          If nTipChv == 1
             cCabec1 := STR0013          //"MATRICULA        NOME DO TITULAR              DATA VENCTO DT BAIXA NUM BANCO       VALOR      JUROS  DESCONTO      TOTAL"
          Else
             cCabec1 := STR0014 //"PRF NUM          NOME DO TITULAR              DATA VENCTO DT BAIXA NUM BANCO       VALOR      JUROS  DESCONTO      TOTAL"
          Endif   
       Else
          cCabec1 := STR0015 //"                                                                                   VALOR      JUROS  DESCONTO      TOTAL"
       Endif   
       cTitulo := cTitulo + STR0016+IF(nModelo==2,STR0011,STR0012)+")" //" - Recebidos ("###"Analitico"###"Sintetico"
ElseIf nTipo == 3 // Todos
       If nModelo == 2
          If nTipChv == 1
             cCabec1 := STR0017          //"MATRICULA        NOME DO TITULAR              DATA VENCTO                                                                      VALOR"
          Else
             cCabec1 := STR0018 //"PRF NUM          NOME DO TITULAR              DATA VENCTO                                                                      VALOR"
          Endif   
       Else
             cCabec1 := STR0019 //"                                                                                                                               VALOR"
       Endif   
       cTitulo := cTitulo + STR0020+IF(nModelo==2,STR0011,STR0012)+")" //" - Todos ("###"Analitico"###"Sintetico"
Endif       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura Impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta RptStatus...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsAguarde( {|| RImp225() }  , STR0021 , "" , .T. ) //"Imprimindo..."
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera filtros...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(DbClearFilter())
SE1->(RetIndex("SE1"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ R225Imp ³ Autor ³ Tulio Cesar            ³ Data ³ 17.02.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relatorio de Titulos a Receber/Pagar                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define nome da funcao                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function RImp225()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do relatorio...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cLinha  := Space(00)
PRIVATE cFor
PRIVATE cOrdem 
PRIVATE cTrb    := CriaTrab(nil,.F.)
PRIVATE pMoeda    := "@E 9999999.99"
PRIVATE pMoedaTOT := "@E 9999999.99"  //Linha Acrescentada por Antonio de Padua 01/06/2001
PRIVATE nQtdTit := 0
PRIVATE nVlrTot := 0
PRIVATE nVlrTit := 0
PRIVATE nVlrDes := 0
PRIVATE nVlrMul := 0

PRIVATE nQtdTitGer := 0
PRIVATE nVlrTitulo := 0
PRIVATE nVlrTotGer := 0
PRIVATE nVlrTitGer := 0
PRIVATE nVlrDesGer := 0
PRIVATE nVlrMulGer := 0

PRIVATE cCondic
PRIVATE cTitQue 
PRIVATE cQuebra
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Expressao de filtro...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFor := "E1_FILIAL = '"+xFilial("SE1")+"'"

If     nTipo == 1 // Aberto
       cFor := cFor + " .And. E1_SALDO > 0"
       cFor := cFor + " .And. dtos(E1_VENCTO) >= '"+dtos(dVenDe)+"' .And. dtos(E1_VENCTO) <= '"+dtos(dVenAte)+"'"
ElseIf nTipo == 2 // Recebidos
       cFor := cFor + " .And. E1_SALDO = 0"
       cFor := cFor + " .And. dtos(E1_BAIXA) >=  '"+dtos(dBaiDe)+"' .And. dtos(E1_BAIXA) <=  '"+dtos(dBaiAte)+"'"
ElseIf nTipo == 3 // Todos
       cFor := cFor + " .And. dtos(E1_VENCTO) >= '"+dtos(dVenDe)+"' .And. dtos(E1_VENCTO) <= '"+dtos(dVenAte)+"'"
Endif

cFor := cFor + " .And. E1_CODEMP >=       '"+cGruDe+"'        .And. E1_CODEMP <=      '"+cGruAte+"'"
//cFor := cFor + " .And. E1_MESBASE >=      '"+cMesDe+"'       .And. E1_MESBASE <=       '"+cMesAte+"'"
//cFor := cFor + " .And. E1_ANOBASE >=      '"+cAnoDe+"'       .And. E1_ANOBASE <=       '"+cAnoAte+"'"
cFor := cFor + " .And. E1_NATUREZ >=      '"+cNatDe+"'       .And. E1_NATUREZ <=       '"+cNatAte+"'"

If ! Empty(aReturn[7])
   cFor := cFor + " .And. "+AllTrim(aReturn[7])
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta ordem default...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     aReturn[8] == 1
       If     nTipo == 1
              cOrdem  := "E1_FILIAL+dtos(E1_VENCTO)"
              cCondic := "E1_VENCTO"
              cTitQue := STR0022 //"DATA DE VENCIMENTO"
       ElseIf nTipo = 2
              cOrdem  := "E1_FILIAL+dtos(E1_BAIXA)"   
              cCondic := "E1_BAIXA"
              cTitQue := STR0023 //"DATA DE BAIXA"
       ElseIf nTipo == 3
              cOrdem  := "E1_FILIAL+dtos(E1_VENCTO)"
              cCondic := "E1_VENCTO"
              cTitQue := STR0022 //"DATA DE VENCIMENTO"
       Endif
ElseIf aReturn[8] == 2
       cOrdem  := "E1_FILIAL+E1_CODEMP"
       cCondic := "E1_CODEMP"
       cTitQue := STR0024 //"CODIGO DO GRUPO/EMPRESA"
ElseIf aReturn[8] == 3       
       cOrdem  := "E1_FILIAL+E1_ANOBASE+E1_MESBASE"        
       cCondic := "E1_ANOBASE+E1_MESBASE"
       cTitQue := STR0005 //"ANO/MES BASE"
ElseIf aReturn[8] == 4
       cOrdem  := "E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_ANOBASE+E1_MESBASE"        
       cCondic := "E1_CODINT+E1_CODEMP+E1_MATRIC"
       cTitQue := STR0025 //"MATRICULA DA FAMILIA"
ElseIf aReturn[8] == 5
       cOrdem  := "E1_FILIAL+E1_CODCOR+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_ANOBASE+E1_MESBASE"        
       cCondic := "E1_CODCOR"
       cTitQue := STR0007 //"CORRETOR"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta filtro de acordo com os grupos informados no parametro...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(IndRegua("SE1",cTrb,cOrdem,nil,cFor,nil,.T.))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicione no primeiro registro no arquivo de contratos...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existem registros selecionados...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE1->(Eof())
   Help("",1,"RECNO")
   Return
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho para o modelo Sintetico...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 1 .Or. ! lSalta
   nLi ++
   nLi := cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
   nLi ++                                     
Endif   

While ! SE1->(Eof())
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona na familia...                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BA3->(DbSetOrder(1))
      BA3->(DbSeek(xFilial("BA3")+SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
      
      If nBloq == 1
         If ! Empty(BA3->BA3_MOTBLO)
            SE1->(DbSkip())
            Loop
         Endif
      ElseIf nBloq == 2
         If Empty(BA3->BA3_MOTBLO)
            SE1->(DbSkip())
            Loop
         Endif
      Endif      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Testa quebras...                                                   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If cQuebra <> &cCondic
         cQuebra := &cCondic
         If    nModelo == 2 // Analitico
               R225Cab(.T.,lSalta,.T.)
         Else // Sintetico
               R225Cab(.T.,.F.,.T.)        
         Endif    
         nTitPar := 0
         nQtdTit := 0
         nVlrTot := 0
         nVlrTit := 0
         nVlrDes := 0
         nVlrMul := 0
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Incrementa a regua...                                              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      MsPROCTxt(STR0026+cTitQue+Space(01)+PLVALStr(&cCondic)) //"Imprimindo "
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Calcula dados do titulo atual...                                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If     nTipo == 1 // Aberto 
             nJuros  := 0
             nTitulo := SE1->E1_VALOR
             If dtos(dDataBase) > dtos(SE1->E1_VENCTO)
                IF     SE1->E1_VALJUR > 0
                       nJuros := SE1->E1_VALJUR
                ElseIf SE1->E1_PORCJUR > 0
                       nDias  := dDataBase-SE1->E1_VENCTO
                       If nDias > 0
                          nJuros := ((SE1->E1_SALDO*SE1->E1_PORCJUR)/100)*nDias
                       Else
                          nJuros := 0
                       Endif       
                Else
                       nJuros := 0       
                Endif   
             Endif   
             nSaldo := SE1->E1_SALDO
             nTotal := nJuros+nSaldo
      ElseIf nTipo == 2 //Recebidos           
             nValor  := SE1->E1_VALOR
             aValor  := PLVALBAI(nil,nil,.F.)
             nDesc   := aValor[1]
             nJuros  := aValor[2]
             nValBai := aValor[5]
      ElseIf nTipo == 3 //Todos
             nValor  := SE1->E1_VALOR
      Endif       
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona no cliente...                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      SA1->(DbSetOrder(1))
      SA1->(DbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona no titular...                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BA1->(DbSetOrder(2))
      BA1->(DbSeek(xFilial("BA1")+SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Imprime detalhe do relatorio...                                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cNomeCli := PadR(SA1->A1_NOME,Len(BA1->BA1_NOMUSR))

      If     nTipo == 1 // Aberto 
             cNomeTit := Subs(PLRETTIT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)),1,23)
             cNomeCli := Subs(SA1->A1_NOME,1,23)
             
             If cNomeCLi == cNomeTit
                cNomeCli := Subs(SA1->A1_NOME,1,36)
             Endif   
             
             cLinha  := IF(nTipChv=1,PLCONVMAT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)),TransForm(SE1->(E1_PREFIXO+E1_PARCELA+E1_NUM),"@R !!!.!!!!!!!"))+IF(nTipChv==1,Space(01),Space(04))+;
                         cNomeCli+;
                         If(cNomeCli<>cNomeTit," / "+cNomeTit,Space(13))+;
                         Subs(SA1->A1_TEL,1,13)+Space(01)+;
                         dtoc(SE1->E1_VENCTO)+Space(01)+;
                         TransForm(nTitulo,pMoeda)+Space(01)+;
                         TransForm(nSaldo,pMoeda)+Space(01)+;
                         TransForm(nJuros,pMoeda)+Space(01)+;
                         TransForm(nTotal,pMoeda)
      ElseIf nTipo == 2 //Recebidos           
             cLinha  := IF(nTipChv=1,PLCONVMAT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)),TransForm(SE1->(E1_PREFIXO+E1_PARCELA+E1_NUM),"@R !!!.!!!!!!!"))+IF(nTipChv==1,Space(01),Space(04))+;
                         cNomeCli+Space(02)+;//PLRETTIT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC))+Space(02)+; Auriemma solicitou mudar em 04/03/04 pauloc
                         dtoc(SE1->E1_VENCTO)+Space(01)+;
                         dtoc(SE1->E1_BAIXA)+Space(01)+;          
                         SE1->E1_NUMBCO+Space(01)+;
                         TransForm(nValor,pMoeda)+Space(01)+;
                         TransForm(nJuros,pMoeda)+;
                         TransForm(nDesc,pMoeda)+Space(01)+;                         
                         TransForm(nValBai,pMoeda)
      ElseIf nTipo == 3 //Todos
             cLinha  := IF(nTipChv=1,PLCONVMAT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)),;
             			    TransForm(SE1->(E1_PREFIXO+E1_PARCELA+E1_NUM),"@R !!!.!!!!!!!"))+;
             			    IF(nTipChv==1,Space(01),Space(04))+;
                         	cNomeCli+Space(02)+;//PLRETTIT(SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC))+Space(02)+;Auriemma solicitou mudar em 04/03/04 pauloc
	                        dtoc(SE1->E1_VENCTO)+Space(4)+;
    	                    TransForm(nValor,pMoeda)+Space(4)+;
    	                    TransForm(BA1->BA1_MATANT,"@R !!!!.!!!!.!!!!!!.!!-!")
      Endif       
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Imprime detalhe do relatorio para o modelo analitico...                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nModelo == 2
         nLi ++ ; @ nLi, nColuna pSay cLinha           
      Endif   
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Acumula totalizadores da ordem selecionada...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nQtdTit ++

      If     nTipo == 1
             nTitPar += nTitulo
             nVlrTit += nSaldo
             nVlrMul += nJuros
             nVlrTot += nTotal
      ElseIf nTipo == 2
             nVlrTot += nValBai
             nVlrTit += nValor
             nVlrDes += nDesc
             nVlrMul += nJuros
      ElseIf nTipo == 3
             nVlrTot += nValor
      Endif       
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Acumula totalizadores gerais...                                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nQtdTitGer ++

      If     nTipo == 1
             nVlrTitulo += nTitulo
             nVlrTitGer += nSaldo
             nVlrMulGer += nJuros
             nVlrTotGer += nTotal
      ElseIf nTipo == 2
             nVlrTotGer += nValBai
             nVlrTitGer += nValor
             nVlrDesGer += nDesc
             nVlrMulGer += nJuros
      ElseIf nTipo == 3
             nVlrTotGer += nValor
      Endif       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa proximo registro...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(DbSkip())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata quantidade de linhas...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLi > nQtdLin
   R225Cab(.F.,.T.,.T.)
Endif   

Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime totais da ultima quebra listada...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R225Cab(.T.,.F.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime totais...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi ++
If     nTipo == 1                                                     
       @ nLi, nColuna pSay STR0027+Str(nQtdTitGer,6)+STR0028+Space(49)+TransForm(nVlrTitulo,pMoedaTot)+Space(01)+TransForm(nVlrTitGer,pMoedaTot)+Space(01)+TransForm(nVlrMulGer,pMoedaTot)+Space(01)+TransForm(nVlrTotGer,pMoedaTot) //"TOTAL GERAL          "###" TITULOS(S)  "
ElseIf nTipo == 2
       @ nLi, nColuna pSay STR0027+Str(nQtdTitGer,6)+STR0028+Space(38)+TransForm(nVlrTitGer,pMoedaTot)+Space(01)+TransForm(nVlrMulGer,pMoedaTot)+TransForm(nVlrDesGer,pMoedaTot)+Space(01)+TransForm(nVlrTotGer,pMoedaTot) //"TOTAL GERAL          "###" TITULOS(S)  "
ElseIf nTipo == 3
       @ nLi, nColuna pSay STR0027+Str(nQtdTitGer,6)+STR0028+Space(82)+TransForm(nVlrTotGer,pMoedaTot) //"TOTAL GERAL          "###" TITULOS(S)  "
Endif     
nLi ++ ; @ nLi, nColuna pSay Replicate("-",nLimite)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime rodape...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Roda(0,Space(10))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera impressao                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5] == 1
    Set Printer To
    Ourspool(crel)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da impressao do relatorio...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ R225Cab ³ Autor ³ Tulio Cesar            ³ Data ³ 04.07.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Cabecalho do relatorio.                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R225Cab(lQuebra,lCabec,lTitQue)

If nQtdTit > 0 .And. lQuebra
   If nModelo == 2
      nLi ++
   Endif   

   nLi ++
   If     nTipo == 1
          @ nLi, nColuna pSay STR0029+Str(nQtdTit,6)+STR0028+Space(49)+TransForm(nTitPar,pMoedaTot)+Space(01)+TransForm(nVlrTit,pMoedaTot)+Space(01)+TransForm(nVlrMul,pMoedaTot)+Space(01)+TransForm(nVlrTot,pMoedaTot) //"TOTAL DA QUEBRA      "###" TITULOS(S)  "
   ElseIf nTipo == 2
          @ nLi, nColuna pSay STR0029+Str(nQtdTit,6)+STR0028+Space(38)+TransForm(nVlrTit,pMoedaTot)+Space(01)+TransForm(nVlrMul,pMoedaTot)+TransForm(nVlrDes,pMoedaTot)+Space(01)+TransForm(nVlrTot,pMoedaTot) //"TOTAL DA QUEBRA      "###" TITULOS(S)  "
   ElseIf nTipo == 3
          @ nLi, nColuna pSay STR0029+Str(nQtdTit,6)+STR0028+Space(82)+TransForm(nVlrTot,pMoedaTot) //"TOTAL DA QUEBRA      "###" TITULOS(S)  "
   Endif     
   nLi ++ ; @ nLi, nColuna pSay Replicate("-",nLimite)
Endif   

If lCabec
   nLi ++
   nLi := cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
   nLi ++                                     
Endif

If lTitQue   
   nLi ++
   @ nLi, nColuna pSay cTitQue+" - "+PLVALStr(&cCondic)
   nLi ++
Endif   

Return



Static Function PLCONVMAT(cMatric)
Return(Subs(cMatric,1,4)+"."+Subs(cMatric,5,4)+"-"+Subs(cMatric,9,6))


Static Function fAjusSX1(cPerg)

   SX1->(DbSetOrder(1))
   If SX1->(MsSeek(cPerg+"13"))
      If Empty(SX1->X1_DEF03)
         RecLock("SX1", .F.)
       	  SX1->X1_PERGUNT := "Listar Contratos ?"
          SX1->X1_DEF01   := "Ativos"
          SX1->X1_DEFSPA1 := ""
          SX1->X1_DEFENG1 := ""
          SX1->X1_DEF02   := "Bloqueados"
          SX1->X1_DEFSPA2 := ""
          SX1->X1_DEFENG2 := ""
          SX1->X1_DEF03   := "Ambos"
          SX1->X1_DEFSPA3 := ""
          SX1->X1_DEFENG3 := ""
         SX1->(MsUnlock())
      EndIf
   EndIf

Return