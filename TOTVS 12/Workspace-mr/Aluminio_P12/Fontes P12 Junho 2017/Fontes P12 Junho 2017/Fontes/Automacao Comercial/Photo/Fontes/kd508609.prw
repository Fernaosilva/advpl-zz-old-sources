/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KD508609  ºAutor  ³Fabio Fongaro       º Data ³  07/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conjunto de Funcoes para serem executadas apos o Migrador   º±±
±±º          ³do KRMS for executado.                                      º±±
±±º          ³KPA7SLK -> Migra os registros do PA7 para o novo SLK do     º±±
±±º          ³           padrao                                           º±±
±±º          ³KPA1PA5 -> Alimenta no novo PA1, os campos PA1_DTPREC e     º±±
±±º          ³           PA1_DTPROD de acordo com o historico do PA5      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KD508609

//Acerta PA7 p/ SLK
KPA7SLK()

//Acerta PA1 com PA5
KPA1PA5()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KPA7SLK   ºAutor  ³Fabio Fongaro       º Data ³  07/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³KPA7SLK -> Migra os registros do PA7 para o novo SLK do     º±±
±±º          ³           padrao                                           º±±
±±º          ³                                                            º±±
±±º          ³     LK_FILIAL = PA7_FILIAL                                 º±±
±±º          ³     LK_CODBAR = PA7_CODBAR                                 º±±
±±º          ³     LK_CODIGO = PA7_CODPRO                                 º±±
±±º          ³     LK_QUANT  = 1                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION KPA7SLK()
     LOCAL _nRecSMO := SM0->(RECNO())
     LOCAL _nOrdSM0 := SM0->(INDEXORD())
     LOCAL _cUltEmp := "XX"
     LOCAL _cArqPA7 := ""
     LOCAL _cArqSLK := ""      
     LOCAL _cArqSX2 := ""
     
     SM0->(DBGOTOP())
     WHILE !SM0->(EOF())
           IF _cUltEmp != SM0->M0_CODIGO
              _cUltEmp := SM0->M0_CODIGO
              
              // Abre o SX2 da Empresa encontrada
              _cArqSX2 := "SX2"+_cUltEmp+"0" 
              DBUSEAREA(.T.,,_cArqSX2,"SX2",.F.)
              IF !USED() .OR. NETERR() .OR. !SX2->(DBSEEK("PA7"))
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              _cArqPA7 := SX2->(ALLTRIM(X2_PATH)+ALLTRIM(SX2_ARQUIVO))
              IF !SX2->(DBSEEK("SLK"))
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              _cArqSLK := SX2->(ALLTRIM(X2_PATH)+ALLTRIM(SX2_ARQUIVO))
              
              DBUSEAREA(.T.,,_cArqPA7,"PA7",.F.)
              IF !USED() .OR. NETERR()
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              
              DBUSEAREA(.T.,,_cArqSLK,"SLK",.F.)
              IF !USED() .OR. NETERR()
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              PACK
              
              PA7->(DBGOTOP())
              WHILE !PA7->(EOF())
                    SLK->(DBAPPEND())
                    SLK->LK_FILIAL  := PA7->PA7_FILIAL
                    SLK->LK_CODBAR  := PA7->PA7_CODBAR
                    SLK->LK_CODIGO  := PA7->PA7_CODPRO
                    SLK->LK_QUANT   := 1
                    SLK->LK_USERLGI := FUNNAME()
                    PA7->(DBSKIP())             
              ENDDO
              
              PA7->(DBCLOSEAREA())
              SLK->(DBCLOSEAREA())
              SX2->(DBCLOSEAREA())
           ENDIF   
           SM0->(DBSKIP())
     ENDDO           
              
     SM0->(DBSETORDER(_nOrdSM0))
     SM0->(DBGOTO(_nRecSM0))

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KPA1PA5   ºAutor  ³Fabio Fongaro       º Data ³  07/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³KPA1PA5 -> Alimenta no novo PA1, os campos PA1_DTPREC e     º±±
±±º          ³           PA1_DTPROD de acordo com o historico do PA5      º±±
±±º          ³                                                            º±±
±±º          ³ PA1_DTPREC => Qdo PA5_STATUS = P                           º±±
±±º          ³                                                            º±±
±±º          ³ PA1_DTPROD => Qdo PA5_STATUS = D                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION KPA1PA5()
     LOCAL _nRecSMO := SM0->(RECNO())
     LOCAL _nOrdSM0 := SM0->(INDEXORD())
     LOCAL _cUltEmp := "XX"
     LOCAL _cArqPA1 := ""
     LOCAL _cArqPA5 := ""      
     LOCAL _cArqSX2 := ""
     
     SM0->(DBGOTOP())
     WHILE !SM0->(EOF())
           IF _cUltEmp != SM0->M0_CODIGO
              _cUltEmp := SM0->M0_CODIGO
              
              // Abre o SX2 da Empresa encontrada
              _cArqSX2 := "SX2"+_cUltEmp+"0" 
              DBUSEAREA(.T.,,_cArqSX2,"SX2",.F.)
              IF !USED() .OR. NETERR() .OR. !SX2->(DBSEEK("PA1"))
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              _cArqPA1 := SX2->(ALLTRIM(X2_PATH)+ALLTRIM(SX2_ARQUIVO))
              IF !SX2->(DBSEEK("PA5"))
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              _cArqSLK := SX2->(ALLTRIM(X2_PATH)+ALLTRIM(SX2_ARQUIVO))
              
              DBUSEAREA(.T.,,_cArqPA1,"PA1",.F.)
              IF !USED() .OR. NETERR()
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              
              DBUSEAREA(.T.,,_cArqPA5,"PA5",.F.)
              IF !USED() .OR. NETERR()
                 SM0->(DBSKIP())
                 LOOP
              ENDIF
              
              PA1->(DBSETORDER(1)) // PA1_FILIAL+PA1_ENVELO+PA1_CODCLI+PA1_LOJA
              PA5->(DBSETORDER(1)) // PA5_FILIAL+PA5_ENVELO+PA5_CLIENT+PA5_LOJA+DTOS(PA5_DATA)
              
              PA1->(DBGOTOP())
              WHILE !PA1->(EOF())
                    PA5->(DBSEEK( PA1->(PA1_FILIAL+PA1_ENVELO+PA1_CODCLI+PA1_LOJA) ))
                    WHILE !PA5->(EOF())                       .AND.;
                           PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND.;
                           PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND.;
                           PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND.;
                           PA5->PA5_LOJA   == PA1->PA1_LOJA   
                           
                           DO CASE
                              CASE PA5->PA5_STATUS == "P" // PRECIFICADO
                                   PA1->PA1_DTPREC := PA5->PA5_DATA
                              CASE PA5->PA5_STATUS == "D" // PRODUCAO
                                   PA1->PA1_DTPROD := PA5->PA5_DATA
                           ENDCASE
                           PA5->(DBSKIP())
                    ENDDO
                    PA1->(DBSKIP())
              ENDDO
              
              PA1->(DBCLOSEAREA())
              PA5->(DBCLOSEAREA())
              SX2->(DBCLOSEAREA())
           ENDIF   
           SM0->(DBSKIP())
     ENDDO           
              
     SM0->(DBSETORDER(_nOrdSM0))
     SM0->(DBGOTO(_nRecSM0))
RETURN