
Function PLSM210
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL cPerg     := "PLM210"
LOCAL cCadastro := "Revalozizacao dos valores a cobrar para guias pagas"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aSays,"Revalozizacao dos valores a cobrar para guias pagas")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| MsAguarde({|| PLSM210Pro(cPerg)}, "", "Processando...", .T.),FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch( cCadastro, aSays, aButtons,, 160 )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return


Function PLSM210Pro(cPerg)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca dados dos parametros...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina principal...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return