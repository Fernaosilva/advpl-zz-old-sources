STATIC lBA3
STATIC lBD6
STATIC cExpSQLBA3
STATIC cSQLBD6_1
STATIC cSQLBD6_2
STATIC cSQLBD6_3

STATIC cPerg     := "PLSBSD"
STATIC cFileLog  := "PLSLOGBS.LOG"
STATIC aCriticas := {}
STATIC lSEQPF    := .T.
STATIC lMatric   := .T.
STATIC lSituac   := .T.
STATIC lTipGui   := .T.
STATIC lModCob   := .T.
STATIC lTipUsr   := .T.
STATIC lOpeOri   := .T.
STATIC lCodPla   := .T.
STATIC lInterc    := .T.
STATIC lCodEsp    := .T.
STATIC lAnoMes    := .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSBASED   ³ Autor ³ Tulio Cesar          ³ Data ³ 20.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da base de dados do cliente em relacao ao ContasM³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBASED()
LOCAL   nOpca       := 0
LOCAL   aSays       := {}
LOCAL   aButtons    := {}
PRIVATE cCadastro   := "Consiste Integridade das PEGS"
PRIVATE lAbortPrint := .F.

CriaSX1() 

aAdd(aSays,"Este programa tem como procurar em toda a base de dados inconsistencias.")
aAdd(aSays,"")
   
aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch(cCadastro,aSays,aButtons)

If nOpca == 1                                                                  

   Pergunte(cPerg,.F.)
   
   lBA3       := mv_par01==1
   lBD6       := mv_par02==1
   cExpSQLBA3 := mv_par03
   cSQLBD6_1  := mv_par04
   cSQLBD6_2  := mv_par05
   cSQLBD6_3  := mv_par06
   
   FERASE(cFileLog)

   If lBA3
      MsAguarde({|| fProcBA3()}, "BA3 - Familias/Usuarios", "", .T.)
   Endif   

   If lBD6 .And. ! Interrupcao(lAbortPrint)
      MsAguarde({|| fProcBD6()}, "BD6 - Eventos do Processamento de Contas", "", .T.)
   Endif                                                                                                      

   If Len(aCriticas) > 0
      MsgStop("Processamento Concluido porem existem criticas que devem ser visualizadas em "+cFileLog+" no SIGAADV")
   Else   
      MsgStop("Processamento Concluido. Execute agora o programa de analise da base de dados PLSINTEG.")
   Endif   
Endif   

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fprocba3   ³ Autor ³ Tulio Cesar          ³ Data ³ 20.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento do BA3...                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProcBA3()
LOCAL cModCob := ""
LOCAL cTipUsr := ""
LOCAL nTotal  := 0                
LOCAL nCont   := 0
LOCAL cSQL    := "SELECT COUNT(*) AS TOTAL FROM "+RetSQLName("BA3")+" WHERE D_E_L_E_T_ = ' '"

PLSQuery(cSQL,"Trb")

nTotal := Trb->TOTAL

Trb->(DbCloseArea())
    
BA3->(DbSetOrder(1))
BA3->(DbGoTop())
While ! BA3->(Eof())

       MsProcTXT("Processando ..."+AllTrim(Str(nCont++))+" De "+AllTrim(Str(nTotal))+"  "+AllTrim(Str((nCont*100)/nTotal,3))+"% Concluido")
       ProcessMessages()
       
       cTipUsr := AllTrim(BA3->BA3_TIPOUS)

       BA1->(DbSetOrder(1))
       If ! BA1->(DbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
          aadd(aCriticas,{"Familia ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] sem usuario (BA1) vinculado"})      
          PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
          BA3->(DbSkip())
          Loop
       Endif
       
       If     BA3->BA3_TIPOUS == "1"
              If BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO) <> xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)
                 BI3->(DbSetOrder(1))
                 If ! BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
                    aadd(aCriticas,{"Produto da familia PF ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] invalido -> produto ["+BA3->BA3_CODPLA+"]"})      
                    PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
                    BA3->(DbSkip())
                    Loop
                 Endif   
              Endif
          
              cModCob := AllTrim(BI3->BI3_MODPAG)
       
       ElseIf BA3->BA3_TIPOUS == "2"
              If BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO+BT6_VERSAO) <> ;
                 xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)
                 BT6->(DbSetOrder(1))
                 If ! BT6->(MsSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)))
                    aadd(aCriticas,{"Produto da familia PJ ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] nao encontrado no subcontrato -> produto ["+BA3->BA3_CODPLA+"]"})                   
                    PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
                    BA3->(DbSkip())
                    Loop
                 EndIf   
              Endif             
              
              cModCob := AllTrim(BT6->BT6_MODPAG)
       Else
              BG9->(DbSetOrder(1))
              If BG9->(DbSeek(xFilial("BG9")+BA3->BA3_CODINT+BA3->BA3_CODEMP))
                 cTipUsr := AllTrim(BG9->BG9_TIPO)
              Else
                 aadd(aCriticas,{"Familia ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] sem grupo empresa vinculado"})                   
                 PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
                 BA3->(DbSkip())
                 Loop
              Endif      
      EndIf  
      
      If ( AllTrim(BA3->BA3_MODPAG) <> AllTrim(cModCob) .And. lModCob ) .Or. ;
         ( BA3->BA3_TIPOUS <> cTipUsr .And. lTipUsr )
         BA3->(RecLock("BA3",.F.))
         If lTipUsr
            BA3->BA3_TIPOUS := cTipUsr
         Endif                                      
         If lModCob
            BA3->BA3_MODPAG := cModCob
         Endif   
         BA3->(MsUnLock())
      Endif

      If ! BA3->BA3_TIPOUS $ "1,2"
         aadd(aCriticas,{"campo BA3_TIPOUS da familia ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] invalido ou em branco"})
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         BA3->(DbSkip())
         Loop
      Endif
      
      If ! AllTrim(BA3->BA3_MODPAG) $ "1,2,9"
         aadd(aCriticas,{"campo BA3_MODPAG da familia ["+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"] invalido ou em branco"})
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         BA3->(DbSkip())
         Loop
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif

      BA3->(DbSkip())
   EndDo

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fprocbd6   ³ Autor ³ Tulio Cesar          ³ Data ³ 20.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento do BD6...                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProcBD6()
LOCAL cPLSGEIN := GetNewPar("MV_PLSGEIN","0050")
LOCAL aGuias := {}
LOCAL nPos     
LOCAL cSEQPF := ""
LOCAL cMatric := ""
LOCAL cDigito := ""
LOCAL cSituac := ""
LOCAL cTipGui := ""
LOCAL cFase   := ""
LOCAL cModCob := ""
LOCAL cTipUsr := ""
LOCAL cOpeOri := ""
LOCAL cCodPla := ""
LOCAL cCodEsp := ""
LOCAL cTipPre := ""
LOCAL cAnoMes := ""
LOCAL lClaINS := BQC->(FieldPos("BQC_CLAINS")) > 0 .And. BD7->(FieldPos("BD7_CLAINS")) > 0
LOCAL nCont   := 0
LOCAL nTotal  := 0
LOCAL cSQL1   := "SELECT COUNT(*) AS TOTAL " 
LOCAL cSQL2   := "SELECT R_E_C_N_O_ AS REG "
LOCAL cSQL    := "FROM "+RetSQLName("BD6")+" WHERE BD6_FILIAL = '"+xFilial("BD6")+"' AND D_E_L_E_T_ = ' ' AND BD6_SITUAC <> '2'"

If ! Empty(cSQLBD6_1)
   cSQL += " AND "+cSQLBD6_1
Endif   

If ! Empty(cSQLBD6_2)
   cSQL += " AND "+cSQLBD6_2
Endif   

If ! Empty(cSQLBD6_3)
   cSQL += " AND "+cSQLBD6_3
Endif                       

PLSQuery(cSQL1+cSQL,"Trb")

nTotal := Trb->TOTAL

Trb->(DbCloseArea())

cSQL += " ORDER BY BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN"

PLSQuery(cSQL2+cSQL,"Trb")

While ! Trb->(Eof())
  
      BD6->(DbGoTo(Trb->REG))

      MsProcTXT("Processando ..."+AllTrim(Str(nCont++))+" De "+AllTrim(Str(nTotal))+"  "+AllTrim(Str((nCont*100)/nTotal,3))+"% Concluido")
      ProcessMessages()
      
      If ! BD6->BD6_ORIMOV $ "1,2"
         aadd(aCriticas,{"campo BD6_ORIMOV Invalido da guia ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"]"})      
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         Trb->(DbSkip())
         Loop
      Endif   

      nPos := Ascan(aGuias,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))
      
      If nPos == 0
         If BD6->BD6_ORIMOV == "1"
            BD5->(DbSetOrder(1))
            If BD5->(DbSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
               cSEQPF := BD5->BD5_SEQPF
               cMatric:= BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
               cDigito:= BD5->BD5_DIGITO
               cSituac:= BD5->BD5_SITUAC
               cTipGui:= BD5->BD5_TIPGUI
               cFase  := BD5->BD5_FASE
               cTipPre:= BD5->BD5_TIPPRE
               cAnoMes:= BD5->(BD5_ANOPAG+BD5_MESPAG)
               cCodEsp:= BD5->BD5_CODESP
               
               If BD5->BD5_FASE == "4" .Or. PLSVERCCBG(BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),BD6->BD6_ANOPAG,BD6->BD6_MESPAG,BD6->BD6_SEQPF)
                  Trb->(DbSkip())
                  Loop
               Endif   
            Else
               aadd(aCriticas,{"Evento ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"] sem cabecalho no BD5"})                     
               PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
               Trb->(DbSkip())
               Loop
            Endif
         Else
            BE4->(DbSetOrder(1))
            If BE4->(DbSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
               cSEQPF := BE4->BE4_SEQPF
               cMatric:= BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
               cDigito:= BE4->BE4_DIGITO
               cSituac:= BE4->BE4_SITUAC
               cTipGui:= BE4->BE4_TIPGUI
               cFase  := BE4->BE4_FASE
               cTipPre:= BE4->BE4_TIPPRE             
               cAnoMes:= BE4->(BE4_ANOPAG+BE4_MESPAG)
               cCodEsp:= BE4->BE4_CODESP

               If BE4->BE4_FASE == "4" .Or. PLSVERCCBG(BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),BD6->BD6_ANOPAG,BD6->BD6_MESPAG,BD6->BD6_SEQPF)
                  Trb->(DbSkip())
                  Loop
               Endif   
            Else
               aadd(aCriticas,{"Evento ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"] sem cabecalho no BE4"})                     
               PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
               Trb->(DbSkip())
               Loop
            Endif
         Endif   
         aadd(aGuias,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))
      Endif   

      If BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG) <> xFilial("BA3")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
         BA1->(DbSetOrder(2))
         If ! BA1->(MsSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
            aadd(aCriticas,{"Evento com usuario nao encontrado ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"] Usuario ["+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)+"] Ano/Mes ["+BD6->(BD6_ANOPAG+"/"+BD6_MESPAG)+"]"})                     
            PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
            Trb->(DbSkip())
            Loop
         Endif   
      EndIf

      If BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC) <> xFilial("BA3")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)
         BA3->(DbSetOrder(1))
         If ! BA3->(MsSeek(xFilial("BA3")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
            aadd(aCriticas,{"Evento com familia nao encontrado ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"]"})                     
            PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
            Trb->(DbSkip())
            Loop
         Endif
      Endif
      
      BA0->(DbSetOrder(1))
      If ! BA0->(DbSeek(xFilial("BA0")+BD6->BD6_OPEORI))
         cOpeOri := BA1->BA1_OPEORI
      Else
         cOpeOri := BD6->BD6_OPEORI
      Endif   

      BAQ->(DbSetOrder(1))
      If ! BAQ->(DbSeek(xFilial("BAQ")+BD6->BD6_OPEUSR+cCodEsp))
         aadd(aCriticas,{"CodESP invalido da guia ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)+"] CODESP ["+cCodEsp+"]"})                     
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         Trb->(DbSkip())
         Loop
      Endif   

      cModCob := AllTrim(BA3->BA3_MODPAG)
      cTipUsr := BA3->BA3_TIPOUS
      cInterc := If(BD6->BD6_CODEMP == cPLSGEIN,"1","0")
      cCodPla := BD6->BD6_CODPLA
      
      BI3->(DbSetOrder(1))
      If ! BI3->(DbSeek(xFilial("BI3")+BD6->BD6_OPEUSR+cCodPla))
         If ! Empty(BA1->BA1_CODPLA)
            cCodPla := BA1->BA1_CODPLA
         Else
            cCodPla := BA3->BA3_CODPLA
         Endif   
      Endif    
      
      BA0->(DbSetOrder(1))
      If ! BA0->(DbSeek(xFilial("BA0")+cOpeOri))
         aadd(aCriticas,{"Operadora origem do evento invalida ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"]"})                     
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         Trb->(DbSkip())
         Loop
      Endif

      BI3->(DbSetOrder(1))
      If ! BI3->(DbSeek(xFilial("BI3")+BD6->BD6_OPEUSR+cCodPla))
         aadd(aCriticas,{"Produto do evento invalida ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"]"})                     
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
         Trb->(DbSkip())
         Loop
      Endif   

      BCI->(DbSetOrder(1))
      If ! BCI->(DbSeek(xFilial("BCI")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG)))
         BCI->(RecLock("BCI",.T.)) 
         BCI->BCI_FILIAL := xFilial("BCI")
         BCI->BCI_CODOPE := BD6->BD6_CODOPE
         BCI->BCI_CODLDP := BD6->BD6_CODLDP
         BCI->BCI_CODPEG := BD6->BD6_CODPEG
         BCI->BCI_OPERDA := BD6->BD6_CODOPE
         BCI->BCI_CODRDA := BD6->BD6_CODRDA
         BCI->BCI_NOMRDA := BD6->BD6_NOMRDA
         BCI->BCI_TIPSER := GetNewPar("MV_PLSTPSP","01")
         BCI->BCI_TIPGUI := cTipGui
         BCI->BCI_DTDIGI := Date()

         BCL->(DbSetOrder(1))
         BCL->(MsSeek(xFilial("BCL")+BD6->BD6_CODOPE+cTipGui))
         BCI->BCI_VLRGUI := 0
         BCI->BCI_DATREC := dDataBase
         BCI->BCI_QTDEVD := 0
         BCI->BCI_QTDEVE := 0
         BCI->BCI_CODCOR := BCL->BCL_CODCOR
         BCI->BCI_FASE   := "1"
         BCI->BCI_SITUAC := "1"
         If BCI->( FieldPos("BCI_STTISS") ) > 0 .AND. BCI->BCI_STTISS < "2" 
				BCI->BCI_STTISS := "2" //Em análise
		  EndIf         
         BCI->BCI_STATUS := "1"
         BCI->BCI_MES    := BD6->BD6_MESPAG
         BCI->BCI_ANO    := BD6->BD6_ANOPAG
         BCI->BCI_TIPO   := "2" 
         If BCI->(FieldPos("BCI_TIPPRE")) > 0
         	BCI->BCI_TIPPRE := cTipPre
         endif
         BCI->(MsUnLock())
      Endif

      BD6->(RecLock("BD6", .F.))      

      If cSituac <> BD6->BD6_SITUAC .And. lSituac
         BD6->BD6_SITUAC := cSituac
      Endif     

      If cCodEsp <> BD6->BD6_CODESP .And. lCodESP
         BD6->BD6_CODESP := cCodEsp
      Endif     

      If cTipGui <> BD6->BD6_TIPGUI .And. lTipGui
         BD6->BD6_TIPGUI := cTipGui
      Endif     

      If cFase <> BD6->BD6_FASE .And. cFase $ "1,2" //Somente vou mudar a fase se a fase do cabecalho for 2 ou 1
         BD6->BD6_FASE := cFase
      Endif     

      If cSEQPF <> BD6->BD6_SEQPF .And. lSEQPF
         BD6->BD6_SEQPF := cSEQPF
      Endif     
      
      If cMatric <> BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) .And. lMatric
         BD6->BD6_OPEUSR := Subs(cMatric,1,4)
         BD6->BD6_CODEMP := Subs(cMatric,5,4)
         BD6->BD6_MATRIC := Subs(cMatric,9,6)
         BD6->BD6_TIPREG := Subs(cMatric,15,2)
      Endif     
      
      If BD6->BD6_DIGITO <> cDigito
         BD6->BD6_DIGITO := cDigito
      Endif   
      
      If cOpeOri <> BD6->BD6_OPEORI .And. lOpeOri
         BD6->BD6_OPEORI := cOpeOri
      Endif
      
      If BD6->BD6_CODPLA <> cCodPla .And. lCodPla
         BD6->BD6_CODPLA := cCodPla
      Endif
      
      If BD6->(BD6_ANOPAG+BD6_MESPAG) <> cAnoMes .And. lAnoMes
         BD6->BD6_ANOPAG := Subs(cAnoMes,1,4)
         BD6->BD6_MESPAG := Subs(cAnoMes,5,2)
      Endif

      If BD6->BD6_INTERC <> cInterc .And. lInterc
         BD6->BD6_INTERC := cInterc
      Endif   
      
      If BD6->BD6_MODCOB <> cModCob .And. lModCob
         BD6->BD6_MODCOB := cModCob
      Endif   
      
      If BD6->BD6_TIPUSR <> cTipUsr .And. lTipUsr
         BD6->BD6_TIPUSR := cTipUsr
      Endif   
      
      BD6->(MsUnLock())

      BD7->(DbSetOrder(1))
      If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
         While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+;
                                     BD7_SEQUEN) == ;
                                     xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+;
                                     BD6_SEQUEN)      
                                     
               BD7->(RecLock("BD7",.F.))

               If BD7->(BD7_ANOPAG+BD7_MESPAG) <> cAnoMes .And. lAnoMes
                  BD7->BD7_ANOPAG := Subs(cAnoMes,1,4)
                  BD7->BD7_MESPAG := Subs(cAnoMes,5,2)
               Endif


               If lCodPla
                  BD7->BD7_CODPLA := BD6->BD6_CODPLA
               Endif
               If lModCob   
                  BD7->BD7_MODCOB := BD6->BD6_MODCOB
               Endif
               If lTipUsr   
                  BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
               Endif
               If lInterc   
                  BD7->BD7_INTERC := BD6->BD6_INTERC
               Endif
               If lMatric
                  BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
                  BD7->BD7_CODEMP := BD6->BD6_CODEMP
                  BD7->BD7_MATRIC := BD6->BD6_MATRIC
                  BD7->BD7_TIPREG := BD6->BD6_TIPREG
               Endif
               If lSituac   
                  BD7->BD7_SITUAC := BD6->BD6_SITUAC
               Endif
               If lTipGui   
                  BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
               Endif   

               If cFase <> BD7->BD7_FASE .And. cFase $ "1,2" //Somente vou mudar a fase se a fase do cabecalho for 2 ou 1
                  BD7->BD7_FASE := cFase
               Endif     

               If lClaINS                     
               	  BQC->(DbSetOrder(1))
	              BQC->( MsSeek(xFilial("BQC")+BD6->(BD6_CODOPE + BD6_CODEMP + BD6_CONEMP + BD6_VERCON + BD6_SUBCON + BD6_VERSUB)) )
      	          If BQC->( Found() ) .AND. ! Empty( BQC->BQC_CLAINS )
     		         BD7->BD7_CLAINS := BQC->BQC_CLAINS
                  Endif
               Endif   

               BD7->(MsUnLock())
         BD7->(DbSkip())
         Enddo
      Else
         aadd(aCriticas,{"BD6 sem BD7 ["+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+"] Procedimento  ["+BD6->BD6_CODPRO+"]"})    
         PLSLOGFIL(aCriticas[Len(aCriticas),1],cFileLog)
      Endif   
      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif

      Trb->(DbSkip())
   EndDo
   Trb->(DbCloseArea())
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

   aadd(aRegs,{cPerg,"01","Atualiza Familia?"              		,"","","mv_ch1","N",1	,0,0,"C","","mv_par01","Sim"	,"","","","","Nao"        	,"","","","",""              	,"","","","",""       	,"","","","","","","","",""   	,""})
   aadd(aRegs,{cPerg,"02","Atualiza Eventos?"              		,"","","mv_ch2","N",1	,0,0,"C","","mv_par02","Sim"	,"","","","","Nao"        	,"","","","",""              	,"","","","",""       	,"","","","","","","","",""   	,""})
   aadd(aRegs,{cPerg,"03","Expressao SQL BA3"					,"","","mv_ch3","C",99,0,0,"G","","mv_par03",""				,"","","","",""					,"","","","",""					,"","","","",""	   		,"","","","","","","","",""	,""})
   aadd(aRegs,{cPerg,"04","Expressao SQL BD6 1"					,"","","mv_ch4","C",99,0,0,"G","","mv_par04",""				,"","","","",""					,"","","","",""					,"","","","",""	   		,"","","","","","","","",""	,""})
   aadd(aRegs,{cPerg,"05","Expressao SQL BD6 2"					,"","","mv_ch5","C",99,0,0,"G","","mv_par05",""				,"","","","",""					,"","","","",""					,"","","","",""	   		,"","","","","","","","",""	,""})
   aadd(aRegs,{cPerg,"06","Expressao SQL BD6 3"					,"","","mv_ch6","C",99,0,0,"G","","mv_par06",""				,"","","","",""					,"","","","",""					,"","","","",""	   		,"","","","","","","","",""	,""})
   PlsVldPerg( aRegs )
    
Return
