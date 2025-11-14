/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ HSNFAR01 ³ Autor ³ Wilson Keller         ³ Data ³ 11/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Ponto de Entrada para validar numero de fichas a ser imp.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Clientes Gestao Hospitalar                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                        

User Function HSNFAR01(nFicAte,nSrvDiv,nTerRes,nFicCCI,nEvoCli,nAnoEnf,nBalHid,;
                       nAutDoc,nFicPre,nCntPrv,nRecibo,nLauMed,nLauObs)
                                                                        
Store 0 to nFicAte,nSrvDiv,nTerRes,nFicCCI,nEvoCli,nAnoEnf
Store 0 to nBalHid,nAutDoc,nFicPre,nCntPrv,nRecibo,nLauMed,nLauObs 

If AllTrim(Upper(FunName()))=="HSPAHM01"
   If GAD->GAD_ATENDI = "0" // Internacao
      nTerRes := 2
   ElseIf GAD->GAD_ATENDI = "1" // Consulta
      nFicAte := 1
   Endif
Endif                                          

Return(nFicAte,nSrvDiv,nTerRes,nFicCCI,nEvoCli,nAnoEnf,nBalHid,;
        nAutDoc,nFicPre,nCntPrv,nRecibo,nLauMed,nLauObs)                       
