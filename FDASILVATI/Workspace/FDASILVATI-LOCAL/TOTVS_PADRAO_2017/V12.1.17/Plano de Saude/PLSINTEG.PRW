STATIC __cFile := "plsbase.log"

#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSINTEG ³ Autor ³ Tulio                  ³ Data ³ 19.12.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Consiste integridade das PEGS                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSINTEG()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                                ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS  ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSINTEG

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
   Local   nOpca     := 0
   Local   aSays     := {}
   Local   aButtons  := {}
   Private cCadastro := "Consiste Integridade das PEGS"
   Private cPerg     := "PLSINT"
   
   Private cCodOpeDe
   Private cCodOpeAte
   Private cAnoMesDe
   Private cAnoMesAte
   Private cCodPegDe
   Private cCodPegAte
   Private cCodLDPDe
   Private cCodLDPAte
   Private cCodRDADe
   Private cCodRDAAte
   Private cTipGuiDe
   Private cTipGuiAte
   Private cSQLBD51
   Private cSQLBD52
   Private cSQLBD53
   Private cSQLBE41
   Private cSQLBE42
   Private cSQLBE43
   PRIVATE lAbortPrint := .F.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Ajusta perguntas                                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   CriaSX1() 

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atualiza parametros                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Pergunte(cPerg,.F.)

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta texto para janela de processamento                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aAdd(aSays,"Este programa tem como objetivo consistir a integridade das PEGS.")
   aAdd(aSays,"Mostra as criticas encontradas ao final do processamento.")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta botoes para janela de processamento                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
   aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
   aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exibe janela de processamento                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   FormBatch(cCadastro,aSays,aButtons)
   
   cCodOpeDe  := mv_par01
   cCodOpeAte := mv_par02
   cAnoMesDe  := mv_par03
   cAnoMesAte := mv_par04
   cCodPegDe  := mv_par05
   cCodPegAte := mv_par06
   cCodLDPDe  := mv_par07
   cCodLDPAte := mv_par08
   cCodRDADe  := mv_par09
   cCodRDAAte := mv_par10
   cTipGuiDe  := mv_par11
   cTipGuiAte := mv_par12
   cSQLBD51   := mv_par13
   cSQLBD52   := mv_par14
   cSQLBD53   := mv_par15
   cSQLBE41   := mv_par16
   cSQLBE42   := mv_par17
   cSQLBE43   := mv_par18
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Processa Consistencia da Integridade das PEG's                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpca == 1
      FERASE(__cFile)
      PLSLOGFIL("Loc.Dg.+Peg+Num.+Sq.+Und.  Descricao da Critica                               Proced.  Prd. Matricula Fam.   Contrato     Subcont.",__cFile)
      PLSLOGFIL("",__cFile)
 	  MsAguarde({|| PlsIntegProc()}, "", "Analise da integridade da base de dados...", .T.)
   EndIf
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Fim da funcao                                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³PlsIntegProc³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 19.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Consiste a Integridade das PEG's                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsIntegProc()

LOCAL aCriticas := {}
LOCAL aCritGui  := {}
Local cBD5Name  := RetSQLName("BD5")
Local cBE4Name  := RetSQLName("BE4")
LOCAL nQtd      := 0
LOCAL nTotal    := 0
LOCAL cSQL1     
LOCAL cSQL2
Local cSQL    
Local nFor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL1 := " SELECT R_E_C_N_O_ BD5_RECNO FROM " + cBD5Name 
cSQL2 := " SELECT COUNT(*) AS REG FROM " + cBD5Name 

cSQL := " WHERE BD5_FILIAL = '" + xFilial("BD5") + "' AND "
cSQL += "      (BD5_CODOPE >= '" + cCodOpeDe + "' AND "
cSQL += "       BD5_CODOPE <= '" + cCodOpeAte + "') AND "
cSQL += "      (BD5_ANOPAG+BD5_MESPAG >= '" + cAnoMesDe + "' AND "
cSQL += "       BD5_ANOPAG+BD5_MESPAG <= '" + cAnoMesAte + "') AND "
cSQL += "      (BD5_CODPEG >= '" + cCodPegDe + "' AND "
cSQL += "       BD5_CODPEG <= '" + cCodPegAte + "') AND "
cSQL += "      (BD5_CODLDP >= '" + cCodLDPDe + "' AND "
cSQL += "       BD5_CODLDP <= '" + cCodLDPAte + "') AND "
cSQL += "      (BD5_CODRDA >= '" + cCodRDADe + "' AND "
cSQL += "       BD5_CODRDA <= '" + cCodRDAAte + "') AND "
cSQL += "      (BD5_TIPGUI >= '" + cTipGuiDe + "' AND "
cSQL += "       BD5_TIPGUI <= '" + cTipGuiAte + "') AND "
cSQL += "       BD5_SITUAC <> '2' AND "
cSQL += "       "+cBD5Name+".D_E_L_E_T_ <> '*'"

If ! Empty(cSQLBD51)
   cSQL += " AND "+cSQLBD51
Endif   

If ! Empty(cSQLBD52)
   cSQL += " AND "+cSQLBD52
Endif                      

If ! Empty(cSQLBD53)
   cSQL += " AND "+cSQLBD53
Endif   

PLSQuery(cSQL2+cSQL,"BD5QRY") // P contar...

nTotal := BD5QRY->REG

BD5QRY->(DbCloseArea())

cSQL += "ORDER BY BD5_FILIAL,BD5_CODOPE,BD5_CODLDP,BD5_CODPEG,BD5_NUMERO"

PLSQuery(cSQL1+cSQL,"BD5QRY") // P contar...

BD5QRY->(DbGoTop())
While ! BD5QRY->(Eof()) 

      BD5->(DbGoTo(BD5QRY->BD5_RECNO))

      BA3->(DbSetOrder(1))
      BA3->(DbSeek(xFilial("BA3")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC)))
      
      MsProcTXT("Processando BD5 ..."+AllTrim(Str(nQtd++))+" De "+AllTrim(Str(nTotal))+"  "+AllTrim(Str((nQtd*100)/nTotal,3))+"% Concluido")
      ProcessMessage()
      aCriticas := {}
      PLSAnaCM(nil,.T.,.F.,nil,BD5->BD5_ORIMOV,aCriticas)
      For nFor := 1 To Len(aCriticas)
          aadd(aCritGui,{BD5->(BD5_CODLDP+BD5_CODPEG+BD5_NUMERO),;
                         aCriticas[nFor,1,1],;
                         aCriticas[nFor,1,2],;
                         aCriticas[nFor,1,6],;
                         aCriticas[nFor,1,7],;
                         aCriticas[nFor,1,8],;
                         aCriticas[nFor,1,9],;
                         BA3->BA3_CODPLA,;
                         BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG),;
                         BD5->BD5_CONEMP+"-"+BD5->BD5_SUBCON})
         Descarrega(aCritGui)                         
      Next

      BD5QRY->(DbSkip())

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif

      
Enddo 

BD5QRY->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL1 := " SELECT R_E_C_N_O_ BE4_RECNO FROM " + cBE4Name 
cSQL2 := " SELECT COUNT(*) AS REG FROM " + cBE4Name 

cSQL := " WHERE BE4_FILIAL = '" + xFilial("BE4") + "' AND "
cSQL += "      (BE4_CODOPE >= '" + cCodOpeDe + "' AND "
cSQL += "       BE4_CODOPE <= '" + cCodOpeAte + "') AND "
cSQL += "      (BE4_ANOPAG+BE4_MESPAG >= '" + cAnoMesDe + "' AND "
cSQL += "       BE4_ANOPAG+BE4_MESPAG <= '" + cAnoMesAte + "') AND "
cSQL += "      (BE4_CODPEG >= '" + cCodPegDe + "' AND "
cSQL += "       BE4_CODPEG <= '" + cCodPegAte + "') AND "
cSQL += "      (BE4_CODLDP >= '" + cCodLDPDe + "' AND "
cSQL += "       BE4_CODLDP <= '" + cCodLDPAte + "') AND "
cSQL += "      (BE4_CODRDA >= '" + cCodRDADe + "' AND "
cSQL += "       BE4_CODRDA <= '" + cCodRDAAte + "') AND "
cSQL += "      (BE4_TIPGUI >= '" + cTipGuiDe + "' AND "
cSQL += "       BE4_TIPGUI <= '" + cTipGuiAte + "') AND "
cSQL += "       BE4_SITUAC <> '2' AND "
cSQL += "       "+cBE4Name +".D_E_L_E_T_ <> '*'"

If ! Empty(cSQLBE41)
   cSQL += " AND "+cSQLBE41
Endif   

If ! Empty(cSQLBE42)
   cSQL += " AND "+cSQLBE42
Endif                      

If ! Empty(cSQLBE43)
   cSQL += " AND "+cSQLBE43
Endif   

PLSQuery(cSQL2+cSQL,"BE4QRY") // P contar...

nTotal := BE4QRY->REG

BE4QRY->(DbCloseArea())

cSQL += "ORDER BY BE4_FILIAL,BE4_CODOPE,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO"

PLSQuery(cSQL1+cSQL,"BE4QRY") // P contar...

nQtd := 0

BE4QRY->(DbGoTop())
While ! BE4QRY->(Eof()) 

      BE4->(DbGoTo(BE4QRY->BE4_RECNO))
      
      BA3->(DbSetOrder(1))
      BA3->(DbSeek(xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC)))

      MsProcTXT("Processando BE4 ..."+AllTrim(Str(nQtd++))+" De "+AllTrim(Str(nTotal))+"  "+AllTrim(Str((nQtd*100)/nTotal,3))+"% Concluido")
      ProcessMessage()

      aCriticas := {}
      PLSAnaCM(nil,.T.,.F.,nil,BE4->BE4_ORIMOV,aCriticas)
      For nFor := 1 To Len(aCriticas)
          aadd(aCritGui,{BE4->(BE4_CODLDP+BE4_CODPEG+BE4_NUMERO),;
                         aCriticas[nFor,1,1],;
                         aCriticas[nFor,1,2],;
                         aCriticas[nFor,1,6],;
                         aCriticas[nFor,1,7],;
                         aCriticas[nFor,1,8],;
                         aCriticas[nFor,1,9],;
                         BA3->BA3_CODPLA,;
                         BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),;
                         BE4->BE4_CONEMP+"-"+BE4->BE4_SUBCON})
                         
          Descarrega(aCritGui)
      Next

      BE4QRY->(DbSkip())

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      
Enddo 

BE4QRY->(DbCloseArea())

If Len(aCritGui) > 0
   MsgStop("Processamento concluido porem existem criticas que devem ser analisadas a partir do arquivo PLSBASE.LOG no SIGAADV (arquivo com 132 colunas)")
Else
   MsgStop("Nao existem criticas")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 19.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSX1()

   Local aRegs	:=	{}

   aAdd(aRegs,{cPerg,"01","Operadora De         ?","","","mv_ch1","C", 4,0,0,"G","","mv_par01",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","B89",""})
   aAdd(aRegs,{cPerg,"02","Operadora Ate        ?","","","mv_ch2","C", 4,0,0,"G","","mv_par02",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","B89",""})
   aAdd(aRegs,{cPerg,"03","Ano/Mes Pagto De     ?","","","mv_ch3","C", 6,0,0,"G","","mv_par03",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})
   aAdd(aRegs,{cPerg,"04","Ano/Mes Pagto Ate    ?","","","mv_ch4","C", 6,0,0,"G","","mv_par04",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","",""   ,""})
   aAdd(aRegs,{cPerg,"05","PEG De               ?","","","mv_ch5","C", 8,0,0,"G","","mv_par05",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAL",""})
   aAdd(aRegs,{cPerg,"06","PEG Ate              ?","","","mv_ch6","C", 8,0,0,"G","","mv_par06",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAL",""})
   aAdd(aRegs,{cPerg,"07","Local Digit De       ?","","","mv_ch7","C", 4,0,0,"G","","mv_par07",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAZ",""})
   aAdd(aRegs,{cPerg,"08","Local Digit Ate      ?","","","mv_ch8","C", 4,0,0,"G","","mv_par08",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAZ",""})
   aAdd(aRegs,{cPerg,"09","Rede Atend De        ?","","","mv_ch9","C", 6,0,0,"G","","mv_par09",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAU",""})
   aAdd(aRegs,{cPerg,"10","Rede Atend Ate       ?","","","mv_cha","C", 6,0,0,"G","","mv_par10",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BAU",""})
   aAdd(aRegs,{cPerg,"11","Tipo de Guia De      ?","","","mv_chb","C", 2,0,0,"G","","mv_par11",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BB2",""})
   aAdd(aRegs,{cPerg,"12","Tipo de Guia Ate     ?","","","mv_chc","C", 2,0,0,"G","","mv_par12",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","BB2",""})
   aAdd(aRegs,{cPerg,"13","Filtro SQL BD5 1     ?","","","mv_chd","C", 99,0,0,"G","","mv_par13",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   
   aAdd(aRegs,{cPerg,"14","Filtro SQL BD5 2     ?","","","mv_che","C", 99,0,0,"G","","mv_par14",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   
   aAdd(aRegs,{cPerg,"15","Filtro SQL BD5 3     ?","","","mv_chf","C", 99,0,0,"G","","mv_par15",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   
   aAdd(aRegs,{cPerg,"16","Filtro SQL BE4 1     ?","","","mv_chd","C", 99,0,0,"G","","mv_par16",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   
   aAdd(aRegs,{cPerg,"17","Filtro SQL BE4 2     ?","","","mv_che","C", 99,0,0,"G","","mv_par17",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   
   aAdd(aRegs,{cPerg,"18","Filtro SQL BE4 3     ?","","","mv_chf","C", 99,0,0,"G","","mv_par18",""       ,"","","","",""    ,"","","","","","","","","","","","","","","","","","","",""})   

   PlsVldPerg( aRegs )
    
Return



Static Function Descarrega(aCritGui)
LOCAL cLinha

cLinha := aCritGui[Len(aCritGui),1]+aCritGui[Len(aCritGui),6]+aCritGui[Len(aCritGui),7]+Space(01)+;
          aCritGui[Len(aCritGui),3]+Space(01)+aCritGui[Len(aCritGui),5]+Space(01)+;
          aCritGui[Len(aCritGui),8]+Space(01)+aCritGui[Len(aCritGui),9]+Space(01)+;
          aCritGui[Len(aCritGui),10]

PLSLOGFIL(cLinha,__cFile)

Return