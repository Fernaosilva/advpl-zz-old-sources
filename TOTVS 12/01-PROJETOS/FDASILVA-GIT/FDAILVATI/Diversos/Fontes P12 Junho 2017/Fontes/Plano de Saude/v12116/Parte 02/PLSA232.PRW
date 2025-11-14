
#include "PLSMGER.CH"   
#include "COLORS.CH"
#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA232 ³ Autor ³ Tulio Cesar            ³ Data ³ 15.06.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Reprocessamento dos valores de u.s (UTV)                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSA232()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³21.06.2003³ 7.10 ³ Tulio Cesar ³ Novos conceitos                       ³±±±                             
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function xxxPLSA232 //A verdadeira PLSA232 foi escrita no final deste fonte
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCodOpe
LOCAL cAno
LOCAL cMes 
LOCAL _cNiveis
LOCAL cTiposPre
LOCAL cUnds
LOCAL cRDADe
LOCAL cRDAAte                                                 
LOCAL cMsg

CRIASX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca parametros da opcao e confirma operacao...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte("PLS232",.T.) .And. MsgYesNo("Confirma o Reprocessamento dos valores a serem pagos as RDAS ?")
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Le parametros...                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cCodOpe  := mv_par01
   cAno     := mv_par02
   cMes     := mv_par03
   _cNiveis := mv_par04                                                    
   cTiposPre:= mv_par05
   cUnds    := mv_par06
   cRDADe   := mv_par07
   cRDAAte  := mv_par08
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Executa funcao de processamento...                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsAguarde({|| Processa(cCodOpe,cAno,cMes,_cNiveis,cTiposPre,cUnds,cRDADe,cRDAAte) }, "", "Processando...", .T.)     
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ Processa ³ Autor ³ Tulio Cesar           ³ Data ³ 15.06.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Processamento da rotina                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Processa(cCodOpe,cAno,cMes,_cNiveis,cTiposPre,cUnds,cRDADe,cRDAAte)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nNewUS   
LOCAL nVlrAnt   := 0
LOCAL nGuiasAlt := 0
LOCAL nVlrNov   := 0
LOCAL nNewVlrPag
LOCAL cSeqQueb
LOCAL aDados    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca U.S atualizada...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BFM->(DBSetOrder(1))
If BFM->(DBSeek(xFilial("BFM")+cCodOpe+cAno+cMes)) .And. BFM->BFM_VALRDA > 0
   nNewUS := BFM->BFM_VALRDA
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Leitura de todas as guias...                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BD7->(DbSetOrder(4))
   If BD7->(DbSeek(xFilial("BD7")+cCodOpe+cAno+cMes))
      cSeqQueb := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
      While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_ANOPAG+BD7_MESPAG) == xFilial("BD7")+cCodOpe+cAno+cMes
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Acumula totais e bypassa registros nao validos...                   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            BAU->(DbSetOrder(1))
            BAU->(DbSeek(xFilial("BAU")+BD7->BD7_CODRDA))
            
            If ( BD7->BD7_SITUAC == "1" ) .And. ;
               ( BD7->BD7_FASE == "3" ) .And. ;
               ( BD7->BD7_CODRDA >= cRdaDe .And. BD7->BD7_CODRDA <= cRDAAte ) .And. ;                 
               ( BD7->BD7_ALIAUS $ _cNiveis .Or. Empty(_cNiveis) ) .And. ;
               ( BD7->BD7_UNITDE $ cUnds .Or. Empty(cUnds) ) .And. ;               
               ( BD7->BD7_BLOPAG <> "1" ) .And. ;
               ( BAU->BAU_TIPPRE $ cTiposPre .Or. Empty(cTiposPre) )
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Efetua o calculo ja com o novo valor...                             ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV) <> ;
                  BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV)
                  BD6->(DbSetOrder(1))
                  BD6->(DbSeek(xFilial()+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)))
                  
                  BA3->(DbSetOrder(1))
                  BA3->(DbSeek(xFilial("BA3")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
               Endif                     
               
               //Subcontrato X Tipo de Prestador X U.s
               BMF->(DbSetOrder(1))
               If BMF->(FieldPos("BMF_CONRMS")) > 0 .And. ;
                  BMF->(DbSeek(xFilial("BGM")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB+;
                                                     BAU->BAU_TIPPRE))) .And. BMF->BMF_CONRMS == "0"
                  BD7->(DbSkip())
                  Loop
               Endif                                      

               //Produto X Tipo de Prestador X Procedimento X U.s
               BME->(DbSetOrder(1))
               If BME->(FieldPos("BME_CONRMS")) > 0 .And. ;
                  BME->(DbSeek(xFilial("BGM")+BD6->(BD6_CODOPE+BA3->(BA3_CODPLA+BA3_VERSAO)+BAU->BAU_TIPPRE+BD6_CODPAD+BD6_CODPRO+BD6_NIVEL))) .And. BME->BME_CONRMS == "0"
                  BD7->(DbSkip())
                  Loop
               Endif                                      

               //Produto X Tipo de Prestador X U.s
               BMD->(DbSetOrder(1))
               If BMD->(FieldPos("BMD_CONRMS")) > 0 .And. ;
                  BMD->(DbSeek(xFilial("BGM")+BD6->(BD6_CODOPE+BA3->(BA3_CODPLA+BA3_VERSAO)+BAU->BAU_TIPPRE))) .And. BMD->BMD_CONRMS == "0"
                  BD7->(DbSkip())
                  Loop
               Endif                                      

               nVlrAnt += BD7->BD7_VLRPAG
               nGuiasAlt ++
                  
               nNewVlrPag := ( ( nNewUS * BD7->BD7_REFTDE ) * BD6->BD6_QTDPRO ) * ( BD7->BD7_FATMUL )
                  
               If BD7->BD7_DSCCLI > 0
                  nNewVlrPag := (nNewVlrPag*BD7->BD7_DSCCLI)/100
               Endif
                  
               If BD7->BD7_ACCCLI > 0
                  nNewVlrPag := nNewVlrPag+((nNewVlrPag*BD7->BD7_ACCCLI)/100)
               Endif
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Atualiza a guia com o novo valor...                                 ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               BD7->(RecLock("BD7",.F.))
               BD7->BD7_VLRPAG := nNewVlrPag
               BD7->BD7_COEFUT := nNewUS
               BD7->(MsUnLock())
               nVlrNov += BD7->BD7_VLRPAG
            Endif   
                                                                                
      BD7->(DbSkip())
      
      If cSeqQueb <> BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
         PLSTOTGUI(cSeqQueb) 
         cSeqQueb := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
      Endif
      
      Enddo   
   Endif   
Else
   Help("",1,"PLSA232HL1")
Endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata exibicao de helps...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nGuiasAlt == 0 
   Help("",1,"PLSA232HL2")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe totais...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nGuiasAlt > 0
   aadd(aDados,{"Antigo Valor",nVlrAnt})
   aadd(aDados,{"Guias Atualizadas",nGuiasAlt})
   aadd(aDados,{"Novo Valor",nVlrNov})
   
   PLSCRIGEN(aDados,{ {"Titulo","@C",70} , {"Valor","@E 999,999,999.99",200 } },"Resumo do Processamento")
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

Static Function CRIASX1()

SX1->(DbSetOrder(1))
If ! SX1->(DbSeek("PLS23205"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLS232"
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := "Tipos de Prestador"
   SX1->X1_VARIAVL := "mv_ch5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 50
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par05"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(DbSeek("PLS23206"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLS232"
   SX1->X1_ORDEM   := "06"
   SX1->X1_PERGUNT := "Unidades"
   SX1->X1_VARIAVL := "mv_ch6"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 50
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par06"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(DbSeek("PLS23207"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLS232"
   SX1->X1_ORDEM   := "07"
   SX1->X1_PERGUNT := "RDA De?"
   SX1->X1_VARIAVL := "mv_ch7"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par07"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(DbSeek("PLS23208"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLS232"
   SX1->X1_ORDEM   := "08"
   SX1->X1_PERGUNT := "RDA Ate?"
   SX1->X1_VARIAVL := "mv_ch8"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par08"
   SX1->(MsUnLock())  
Endif   

Return
                                                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTIPPRE  ³ Autor ³ Daher		      ³ Data ³ 01.10.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ exibe niveis de valor. de us				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTIPNIV(cRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oshowesp
LOCAL cSQL
LOCAL ashowesp  := {}
LOCAL nInd
LOCAL i 		:= 1
LOCAL aOrdensNiv:= {}                                                                                  
LOCAL _cFilX2   := SX2->(DbFilter())                                                        

DbSelectArea("SX2")               
SX2->(DbClearFilter())
DbSetOrder(1) 

aOrdensNiv := { "BGI","BGH","BE9","BBI","BC0","BCK","BC6","BC5","BAX","BB8","BS9","BMG","BMF","BBM","BAQ","BME","BMD",;
				"BS0","BMC","BMB","BFM" }    
				
while i <= len(aOrdensNiv)                      
	if SX2->(dbSeek(aOrdensNiv[i]))
		if aOrdensNiv[i] $ cRet
			aadd(ashowesp,{aOrdensNiv[i],SX2->X2_NOME,,.T.})
		else
			aadd(ashowesp,{aOrdensNiv[i],SX2->X2_NOME,,.F.})
		endif
	endif
	i++
enddo
         
cRet := ""

	DEFINE MSDIALOG oDlg TITLE "Niveis de Valorização de US"  FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
     
	@ 020,012 SAY oSay PROMPT "Selecione:" SIZE 050,010 OF oDlg PIXEL COLOR CLR_HBLUE

	oshowesp := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	oshowesp:AddColumn(TcColumn():New(" ",{ || IF(ashowesp[oshowesp:nAt,4],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },"@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     
    oshowesp:AddColumn(TcColumn():New("Prioridade",{ || AllTrim(Str(oshowesp:nAt))+"a." },"@C",nil,nil,nil,30,.F.,.F.,nil,nil,nil,.F.,nil))     
	oshowesp:AddColumn(TcColumn():New("Nivel",{ || OemToAnsi(ashowesp[oshowesp:nAt,1]) },"@!",nil,nil,nil,30,.F.,.F.,nil,nil,nil,.F.,nil))     
	oshowesp:AddColumn(TcColumn():New("Descricao",{ || OemToAnsi(ashowesp[oshowesp:nAt,2]) },"@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     
	oshowesp:bLDblClick := { || (ashowesp[oshowesp:nAt,4] := IF(ashowesp[oshowesp:nAt,4],.F.,.T.)) }
	oshowesp:SetArray(ashowesp)  

	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == 1
        
   For nInd := 1 To Len(ashowesp)
       If ashowesp[nInd,4]
          cRet += ashowesp[nInd,1]+","
       Endif 
   Next

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cRet,len(cRet),1) == ","
	cRet := subs(cRet,1,len(cRet)-1)
endif
  
DbSelectArea("SX2")             
Set Filter To &_cFilX2

Return(cRet)        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSUNIDAD³ Autor ³ daher			        ³ Data ³ 15.06.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ exibe f3                                                   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSUNIDAD(cRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oshowesp
LOCAL cSQL
LOCAL ashowesp  := {}
LOCAL nInd
LOCAL i 		:= 1
LOCAL cChave    := ""                                                                                  
                       
cRet := alltrim(cRet) 

BD3->( dbSetorder(01) )
BD3->(dbGoTop()) 
            
while !BD3->(EOF())
	if !( BD3->(BD3_UNIDAD) $ cChave )
		if alltrim(BD3->BD3_UNIDAD) $ cRet
			aadd(ashowesp,{BD3->BD3_UNIDAD,,,.T.})
		else 
			aadd(ashowesp,{BD3->BD3_UNIDAD,,,.F.})
		endif
	endif
	cChave += BD3->BD3_UNIDAD + ","
	BD3->(DbSkip())
enddo

	cRet := ""

	DEFINE MSDIALOG oDlg TITLE "Unidades"  FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault() 

	@ 020,012 SAY oSay PROMPT "Selecione:" SIZE 050,010 OF oDlg PIXEL COLOR CLR_HBLUE

	oshowesp := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	oshowesp:AddColumn(TcColumn():New(" ",{ || IF(ashowesp[oshowesp:nAt,4],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },"@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     
	oshowesp:AddColumn(TcColumn():New("Unidade",{ || OemToAnsi(ashowesp[oshowesp:nAt,1]) },"@!",nil,nil,nil,30,.F.,.F.,nil,nil,nil,.F.,nil))     
	oshowesp:bLDblClick := { || (ashowesp[oshowesp:nAt,4] := IF(ashowesp[oshowesp:nAt,4],.F.,.T.)) }
	oshowesp:SetArray(ashowesp)  

	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == 1
        
   For nInd := 1 To Len(ashowesp)
       If ashowesp[nInd,4] .AND. !(ashowesp[nInd,1] $ cRet) 
          cRet += ashowesp[nInd,1]+","
       Endif 
   Next

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cRet,len(cRet),1) == ","
	cRet := subs(cRet,1,len(cRet)-1)
endif

Return(cRet)



Function PLSA232

cMsg := "Esta opcao foi desabilitada em funcao de que a antiga rotina mudanca/retorno de fase por lote e agora "
cMsg += "reprocessamento de guias ter sido reformulada para atender as necessidades que esta rotina fazia antes. "
cMsg += "O sistema vai executar a nova rotina automaticamente."

Aviso( "Atencao!!!", ;
       cMsg,;
       { "Ok" }, 2 ) 	                                                                    

PLSA475() //funcao reprocessamento de guias


Return       



//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCHGPRT
Retorna em F3 selecionável (grid checkbox os graus de parentescos)

@author Renan Martins
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLSCHGPRT(cDado,cCampo)
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL cSQL
LOCAL aCritica  := {}
LOCAL nInd                     
Local nIteMar
Local cBak := cDado
Local lRet := .F.

DEFAULT cCampo  := ""
                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ coloca virgula no comeco (caso tenha inicializador padrao)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDado  := AllTrim(cDado)   
if subs(cDado,len(cDado),1) != "," .AND. cDado != ""
	cDado += ","
endif

cSQL := "SELECT BRP_CODIGO, BRP_DESCRI FROM " + RetSQLName("BRP")+" WHERE "
cSQL += "BRP_FILIAL = '"+xFilial("BRP") + "' AND D_E_L_E_T_ = '' ORDER BY BRP_FILIAL, BRP_DESCRI"

PLSQuery(cSQL,"TrbBRP")

While ! TRBBRP->(Eof())
	aadd(aCritica,{TRBBRP->BRP_CODIGO,TRBBRP->BRP_DESCRI,If(Alltrim(TRBBRP->BRP_CODIGO)$cDado,.T.,.F.)})
	TRBBRP->(DbSkip())
Enddo

TRBBRP->(DbCloseArea())
DbSelectArea("BRP")


DEFINE MSDIALOG oDlg TITLE "Escolha de Parentesco" FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault() //"Escolha de Parentesco"

@ 020,012 SAY oSay PROMPT "Selecione o parentesco" SIZE 100,010 OF oDlg PIXEL COLOR CLR_BLACK //"Selecione o parentesco""

oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

oCritica:AddColumn(TcColumn():New("Código",{ || OemToAnsi(aCritica[oCritica:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:AddColumn(TcColumn():New("Descrição",{ || OemToAnsi(aCritica[oCritica:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:SetArray(aCritica)         
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := Eval( { || nIteMar := 0, aEval(aCritica, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 90 .Or. aCritica[oCritica:nAt, 3],IF(aCritica[oCritica:nAt,3],.F.,.T.),.F.) })}

ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == K_OK
                  
   cDado := ""
   For nInd := 1 To Len(aCritica)
       If aCritica[nInd,3]
          cDado += aCritica[nInd,1]+","
       Endif 
   Next

Endif
                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cDado,len(cDado),1) == ","
	cDado := subs(cDado,1,len(cDado)-1)
endif                

if !empty(cCampo)
	cCampo  := "M->"+cCampo
	&cCampo := cDado 
endif

if ! empty(cDado)
	lRet := .T.
endif

Return(lRet)