User Function CargaIni
LOCAL cRdaDe
LOCAL cRdaAte

CRIASX1("Z_CRIREF")

If ! Pergunte("Z_CRIREF",.T.)
   Return
Endif

If ! MsgYesNo("Confirma a execução da criação de referencias?")  
   Return
Endif    

cRdaDe := mv_par01
cRdaAte:= mv_par02

Processa({|| CargaBD7(cRdaDe,cRdaAte) },"Processando Referencias","Processamento Subitens(BD7)",.F.)

Processa({|| CargaBD6(cRdaDe,cRdaAte) },"Processando Referencias","Processamento RETTAB",.F.)

MsgStop("Processamento concluido.")

Return

Static Function CargaBD7(cRdaDe,cRdaAte)
LOCAL cSQL
LOCAL nQtd := 0
LOCAL cTipo

cSQL := "SELECT DISTINCT BD7_CODRDA, BD7_CODLOC, BD7_CODESP, BD7_CODPAD, BD7_CODPRO, BD7_CODUNM, BD7_CODPLA, BD7_DATPRO, BD7_FATMUL, BD7_ANOPAG, "
cSQL += "BD7_MESPAG FROM "
cSQL += BD7->(RetSqlName("BD7"))+" WHERE " 
cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND " 
cSQL += "( BD7_CODRDA >= '"+cRdaDe+"' AND BD7_CODRDA <= '"+cRdaAte+"' ) AND "
cSQL += "BD7_CODUNM IN ('REA','UCO') AND "
cSQL += "BD7_FASE = '3' AND "
cSQL += "BD7_SITUAC = '1' AND "
cSQL += "BD7_BLOPAG <> '1' AND "
cSQL += "BD7_COEFUT > 0 AND "
cSQL += "BD7_VLRGLO = 0 AND "
cSQL += "BD7_PERHES = 0 AND "
cSQL += "D_E_L_E_T_ = ' ' "

PLSQuery(cSQL,"TrbAux")                                                    
                                                                                                              
While ! TrbAux->(Eof())
      If      TrbAux->BD7_CODUNM == "REA"
              cTipo := "RETREA"
      ElseIf  TrbAux->BD7_CODUNM == "UCO"
              cTipo := "RETUCO"

      Endif                       
      PLSReaVal(cTipo,TrbAux->BD7_CODRDA,TrbAux->BD7_CODLOC,TrbAux->BD7_CODESP,TrbAux->BD7_CODPAD,TrbAux->BD7_CODPRO,;
                TrbAux->BD7_CODUNM,.F.,TrbAux->BD7_ANOPAG,TrbAux->BD7_MESPAG,TrbAux->BD7_FATMUL,TrbAux->BD7_DATPRO,TrbAux->BD7_CODPLA)
      nQtd ++
      IncProc("Processando combinação de referencia BD7 UCO/REA/VMD"+StrZero(nQtd,8))
TrbAux->(DbSkip())

Enddo
TrbAux->(DbCloseArea())     



Return

Static Function CargaBD6(cRdaDe,cRdaAte)
LOCAL cSQL
LOCAL nQtd := 0

cSQL := "SELECT DISTINCT BD6_CODRDA, BD6_CODLOC, BD6_CODESP, BD6_CODPAD, BD6_CODPRO, BD6_CODPLA, BD6_DATPRO, BD6_FATMUL, BD6_ANOPAG, "
cSQL += "BD6_MESPAG FROM "
cSQL += BD6->(RetSqlName("BD6"))+" WHERE " 
cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND " 
cSQL += "( BD6_CODRDA >= '"+cRdaDe+"' AND BD6_CODRDA <= '"+cRdaAte+"' ) AND "
cSQL += "BD6_FASE = '3' AND "
cSQL += "BD6_SITUAC = '1' AND "
cSQL += "D_E_L_E_T_ = ' ' "

PLSQuery(cSQL,"TrbAux")                                                    
                                                                                                              
While ! TrbAux->(Eof())

      PLSReaVal("RETTAB",TrbAux->BD6_CODRDA,TrbAux->BD6_CODLOC,TrbAux->BD6_CODESP,TrbAux->BD6_CODPAD,TrbAux->BD6_CODPRO,;
                "",.F.,TrbAux->BD6_ANOPAG,TrbAux->BD6_MESPAG,TrbAux->BD6_FATMUL,TrbAux->BD6_DATPRO,TrbAux->BD6_CODPLA)

      PLSReaVal("RETTAB",TrbAux->BD6_CODRDA,TrbAux->BD6_CODLOC,TrbAux->BD6_CODESP,TrbAux->BD6_CODPAD,TrbAux->BD6_CODPRO,;
                "",.T.,TrbAux->BD6_ANOPAG,TrbAux->BD6_MESPAG,TrbAux->BD6_FATMUL,TrbAux->BD6_DATPRO,TrbAux->BD6_CODPLA)

      nQtd ++
      IncProc("Processando combinação de referencia RETTAB "+StrZero(nQtd,8))
      
TrbAux->(DbSkip())

Enddo
TrbAux->(DbCloseArea())     

Return

Static Function CRIASX1(cPerg)

If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"01"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Rda De"
   SX1->X1_PERSPA  := "Rda De"
   SX1->X1_PERENG  := "Rda De"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par01" 
   SX1->(MsUnLock())  
Endif

If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"02"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Rda De"
   SX1->X1_PERSPA  := "Rda De"
   SX1->X1_PERENG  := "Rda De"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par01" 
   SX1->(MsUnLock())  
Endif

Return

Function CadB5M()

AxCadastro("B5M", "Referencias de Valores no Proc. de Contas")

Return


