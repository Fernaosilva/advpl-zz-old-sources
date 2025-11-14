
Function PLSM210
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL cPerg     := "PLM210"
LOCAL cCadastro := "Revalozizacao dos valores a cobrar para guias pagas"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o sx1 sob demanda...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CRIASX1(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,"Revalozizacao dos valores a cobrar para guias pagas")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| MsAguarde({|| PLSM210Pro(cPerg)}, "", "Processando...", .T.),FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return


Function PLSM210Pro(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCodOpe
LOCAL cCodEmpDe
LOCAL cCodEmpAte
LOCAL cAno
LOCAL cMes
LOCAL aBd6s := {}
LOCAL nPos            
LOCAL cChaveGui
LOCAL cAlias
LOCAL aCriticas := {}                                              
LOCAL cLocalExec := "2" //processamento de contas...
LOCAL cTipGui
LOCAL nOrdBD7
LOCAL nRecBD7


LOCAL cSQL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados dos parametros...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

cCodOpe    := mv_par01
cCodEmpDe  := mv_par02
cCodEmpAte := mv_par03
cAno       := mv_par04
cMes       := mv_par05

BD7->(DbSetOrder(4))
BD7->(DbSeek(xFilial("BD7")+cCodOpe+cAno+cMes))

While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_ANOPAG+BD7_MESPAG) == xFilial("BD7")+cCodOpe+cAno+cMes

      If ! ( BD7->BD7_CODEMP >= cCodEmpDe .And. BD7->BD7_CODEMP <= cCodEmpAte )
         BD7->(DbSkip())
         Loop
      Endif   
      
      nOrdBD7 := BD7->(IndexOrd())
      nRecBD7 := BD7->(Recno())

      If Ascan(aBd6s,BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)) == 0
         aadd(aBd6s,BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN))

         BD6->(DbSetOrder(1))
         If BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)))

            MsProcTXT("Processando evento... "+BD6->(BD6_CODLDP+"-"+BD6_CODPEG+"-"+BD6_NUMERO+"-"+BD6_SEQUEN)+" ...")
            
            If Empty(BD6->BD6_TIPGUI)    
               If ! Empty(BD6->BD6_OPEINT)
                  cTipGui := "03"
               Else
                  cTipGui := "02"
               Endif   
            Else
               cTipGui := BD6->BD6_TIPGUI
            Endif
               
            BCL->(DbSetOrder(1))
            If BCL->(DbSeek(xFilial("BCL")+BD6->(BD6_CODOPE)+cTipGui))

               cAlias     := BCL->BCL_ALIAS
               cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
         
               If &(cAlias+"->"+cAlias+"_FASE") $ "3,4" .And. ;
                  &(cAlias+"->"+cAlias+"_SITUAC") == "1" .And. ;
                  ! PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
                               &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),;
                               &(cAlias+"->"+cAlias+"_SEQPF"))
               
                  PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,.T.,;
                             &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
                             BCL->BCL_ALIAS,cChaveGui,{},cLocalExec,{},.T.,.F.)

               Endif
            Else
               aadd(aCriticas,{"01","Tipo de Guia nao preenchido",BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)})
            Endif
         Else
            aadd(aCriticas,{"01","Evento nao encontrado",BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)})
         Endif
      Endif        

BD7->(DbSetOrder(nOrdBD7))
BD7->(DbGoTo(nRecBD7))

BD7->(DbSkip())
Enddo

If Len(aCriticas) > 0
   PLSCRIGEN(aCriticas,{ {"Codigo","@C",20} , {"Descricao do Erro","@C",200 } , {"Evento","@C",100 } },"Criticas do Processo.")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
                                                                                                                   


Static Function CRIASX1(cPerg)

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"01"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Operadora"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par01"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"02"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Grupo Empresa De"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par02"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"03"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "033"
   SX1->X1_PERGUNT := "Grupo Empresa Ate"
   SX1->X1_VARIAVL := "mv_ch3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par03"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"04"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "Ano"
   SX1->X1_VARIAVL := "mv_ch4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par04"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"05"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := "Mes"
   SX1->X1_VARIAVL := "mv_ch5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 02
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par05"
   SX1->(MsUnLock())  
Endif   


Return
