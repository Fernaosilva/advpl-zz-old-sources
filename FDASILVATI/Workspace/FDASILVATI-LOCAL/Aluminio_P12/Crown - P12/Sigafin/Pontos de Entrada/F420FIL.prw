/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F420FIL   ºAutor  ³Luiz Cesar          º Data ³  14/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para filtragem de registros no FINA420    º±±
±±º          ³ Comunicacao Bancaria                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN - Neste ponto de entrada e' gerado temporariamente º±±
±±º          ³ titulos no SE2, como artificio para atender ao CNAB de     º±±
±±º          ³ movimentos gerados pelo SE5 (transferencias).              º±±
±±º          ³ Ao final do processo estes titulos sao excluidos, nao ha   º±±
±±º          ³ necessidade de MSEXECAUTO.                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³17/04/08³  Revisao da rotina e devida documentacao.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function F420FIL()

Local _cRet := "" 
Local _cArea := GetArea()
Local _cFornCrw := GetMV("CE_FORNALU")
Local _cPref := GETMV("CE_PREFTED")
Local _cxFilial := XFilial("SEA")

SEA->(dbsetorder(1))
SEA->(dbseek(_cxFilial+MV_PAR01,.t.))

/* Luiz Cesar - 17/04/08 - Revisao das condicoes */         
While !SEA->(eof()) .and. SEA->EA_FILIAL=_cxFilial .and. SEA->EA_NUMBOR<=MV_PAR02
   
   SE5->(dbsetorder(10)) 

   if SEA->EA_PREFIXO=_cPref .AND. SE5->(dbseek(xFilial("SE5")+SEA->EA_PREFIXO+SEA->EA_NUM)) 
                                                                                              
      SA2->(dbsetorder(1))
      SA2->(dbseek(xfilial("SA2")+_cFornCrw))
   
      if SE2->(Reclock("SE2",.T.))     
         SE2->E2_FILIAL   := xFilial("SE2")
         SE2->E2_NUMBOR   := SEA->EA_NUMBOR
         SE2->E2_NUM      := SEA->EA_NUM    
         SE2->E2_PREFIXO  := SEA->EA_PREFIXO
         SE2->E2_FORNECE  := SA2->A2_COD
         SE2->E2_NOMFOR   := SA2->A2_NREDUZ
         SE2->E2_VENCTO   := SEA->EA_DATABOR
         SE2->E2_VENCREA  := SEA->EA_DATABOR
         SE2->E2_EMIS1    := SEA->EA_DATABOR
         SE2->E2_EMISSAO  := SEA->EA_DATABOR
         SE2->E2_TIPO     := "NF"
         SE2->E2_PORTADO  := SEA->EA_PORTADO
         SE2->E2_NATUREZ  := "2"
         SE2->E2_BCOPAG   := SEA->EA_PORTADO
         SE2->E2_HIST     := "CNAB MOV. BANCARIO" 
         SE2->E2_LA       := "LA"
         SE2->E2_LOJA     := SA2->A2_LOJA
         SE2->E2_VLCRUZ   := SE5->E5_VALOR
         SE2->E2_VALOR    := SE5->E5_VALOR
         SE2->E2_SALDO    := SE5->E5_VALOR
         SE2->E2_ORIGEM   := "ALUFIN14"
         SE2->E2_DIRF     := "1"
      
         MsUnlock()
      endif
   
   endif
                                                                     
   SEA->(dbskip())               
end

RestArea(_cArea)
       
Return(_cRet)