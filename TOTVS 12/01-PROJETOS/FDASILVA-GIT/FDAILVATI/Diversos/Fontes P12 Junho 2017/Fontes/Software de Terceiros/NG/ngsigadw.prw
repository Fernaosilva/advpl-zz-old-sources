#INCLUDE "NGSIGADW.ch"
#include "tbiconn.ch" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DwImpAEP  ³ Autor ³ Elisangela Costa      ³ Data ³ 28/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³User Function chamada no envento Ao Iniciar do cubo         ³±±
±±³          ³CB_APREFICPROD no SIGADW                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³SIGADW                                                      ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DwImpAEP() 
Local oRPC // armazena o objeto RPC
Local lRet // armazena o retorna da "user function"
Local dw_cConexSer 

dw_cConexSer := DWDSServer()
dw_nPosServ  := At(":",dw_cConexSer)

If dw_nPosServ > 0
   dw_cServidor := Substr(dw_cConexSer,1,(dw_nPosServ-1))
   dw_nPortaCon := Val(Substr(dw_cConexSer,(dw_nPosServ+1),Len(dw_cConexSer)))
Else
   dw_cServidor := dw_cConexSer 
   dw_nPortaCon := 1234
EndIf       

create rpcconn oRPC;
On server dw_cServidor; //servidor remoto
port dw_nPortaCon; //porta de conxecao do remote
environment DWDSEnvironment(); //ambiente do servidor remoto
empresa DWDSEmp(); // empresa servidor remoto
filial DWDSFil() // filial servidor remoto

conout("Conexao: "+dw_cConexSer)
conout("Servidor remoto: "+dw_cServidor)
conout("Porta de Conexao: "+Str(dw_nPortaCon,10))   
conout("Ambiente do Servidor: "+DWDSEnvironment())
conout("Empresa: "+DWDSEmp())
conout("Filial: "+DWDSFil())

If !(ValType(oRPC) == "O") // testa se a conexão foi estabelecida
   conout(STR0007) //"Erro de conexão"
   Return .f. // cancelar o processo de importação
Endif
callproc in oRPC Function "DWCUBOAP" result lRet// user function remota

If valType(lRet) != "L" // se o retorno nao for logico, e que
   //ocorreu um erro fatal na "user funcion" remota
   conout(STR0001) //"Erro na execução da user function remota"
   conout(STR0002) //"Verifique o log de console do servidor remoto"
   conout(STR0003) //"para maiores informações"
   lRet := .f. // aborta o processo de importação
Endif
return lRet // retorna para a importação
            // Se .T. a importação continua,
            // se .F. a importação será cancelada)
            
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DWCUBOAP  ³ Autor ³ Elisangela Costa      ³ Data ³ 28/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que faz a leitura e grava o arquivo temporario       ³±±
±±³          ³DWMNTAPE chamada pelo User Function DwImpAEP() para carregar³±±
±±³          ³dados para alimentar o cubo CB_APREFICPROD.                 ³±±
±±³          ³CB_APREFICPROD onde e aramazenado dados para montar as con- ³±±
±±³          ³sultas no SIGADW de apropriacao, eficiencia e produtividade ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³SIGADW                                                      ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                      
Function DWCUBOAP()

Local dw_nMesInic  := Month(dDataBase)
Local dw_nAnoInic  := Year(dDataBase)
Local dw_nMesFim   := Month(dDataBase)
Local dw_nAnoFim   := Year(dDataBase)
Local dw_PeriodIn  := dDataBase
Local dw_PerioFim  := dDataBase
Local dwAprEfiPro  := "DWMNTAPE"
Local dw_aARRCALE  := {}
Local dw_aQuantHo := {}
Local dw_cMvRH := AllTrim(GetMv("MV_NGMNTRH"))
Local cQuery    := ""
Private dw_aDBFTRB := {}, dw_aDBF2 := {}
Private dw_aARRCALE2 := {}

Aadd(dw_aDBFTRB,{"M0_CODIDO" ,"C",02,0})
Aadd(dw_aDBFTRB,{"M0_CODFIL" ,"C",02,0})
Aadd(dw_aDBFTRB,{"MES"       ,"C",02,0})
Aadd(dw_aDBFTRB,{"ANO"       ,"C",04,0})
Aadd(dw_aDBFTRB,{"QTDPREV"   ,"N",12,2})
Aadd(dw_aDBFTRB,{"QTDDISPO"  ,"N",12,2})
Aadd(dw_aDBFTRB,{"QTDREAL"   ,"N",12,2}) 

If TCCanOpen(dwAprEfiPro)
   cString := "DROP TABLE "+dwAprEfiPro
	TCSqlExec(cString)
EndIf

dbCreate(dwAprEfiPro,dw_aDBFTRB,"TOPCONN")
dbUseArea(.T.,"TOPCONN",dwAprEfiPro,"TRBZX",.F.)

dbCreateInd("DWMNTAPE","M0_CODIDO+M0_CODFIL+MES+ANO",{||M0_CODIDO+M0_CODFIL+MES+ANO})

dbClearIndex()
dbSetIndex("DWMNTAPE")

dw_nMesInic -= 3
If dw_nMesInic = 0
   dw_nMesInic := 12
   dw_nAnoInic -= 1
ElseIf dw_nMesInic < 0
   dw_nMesInic := 12 - (dw_nMesInic * -1)
   dw_nAnoInic -= 1
EndIf
dw_PeriodIn := CTOD("01"+"/"+StrZero(dw_nMesInic,2)+"/"+StrZero(dw_nAnoInic,4))

dw_nMesFim  := dw_nMesInic
dw_nAnoFim  := dw_nAnoInic

dw_nMesFim += 2
If dw_nMesFim > 12
   dw_nMesFim := dw_nMesFim - 12
   dw_nAnoFim += 1
EndIf
dw_PerioFim := CTOD("01"+"/"+StrZero(dw_nMesFim,2)+"/"+StrZero(dw_nAnoFim,4))
dw_PerioFim := CTOD(StrZero(F_ULTDIA(dw_PerioFim),2)+"/"+StrZero(dw_nMesFim,2)+"/"+StrZero(dw_nAnoFim,4))

dbSelectArea("ST1")
dbSetOrder(01)
dbSeek(xFilial("ST1"))
While !Eof() .And.  ST1->T1_FILIAL = xfilial("ST1")

   dw_DtPar01  := dw_PeriodIn
   dw_DtPar02  := dw_PerioFim

   If AllTrim(GetMv("MV_NGMNTRH")) $ "SX"
      dbSelectArea("SRA")
      dbSetorder(01)
      If dbSeek(xFilial("SRA")+ST1->T1_CODFUNC)
         If !Empty(SRA->RA_DEMISSA)
            If SRA->RA_DEMISSA < dw_DtPar01
               dbSelectArea("ST1")
               dbSkip()
               Loop
            EndIf
            If SRA->RA_DEMISSA >= dw_DtPar01 .And. SRA->RA_DEMISSA <= dw_DtPar02
               dw_DtPar02  := SRA->RA_DEMISSA
            EndIf
         EndIf
      EndIf
   EndIf

   dw_dDtatu := dw_DtPar01

   //Trata o calendario flutuante
	If AllTrim(GetMv("MV_NGFLUT")) == "S"
	   dbSelectArea("TP4")
	   dbSetOrder(1)
	   If dbSeek(xFilial("TP4")+ST1->T1_EQUIPE)
		   While dw_dDtatu <= dw_DtPar02
			   dbSelectArea("TP6")
	  	   	dbSetOrder(1)
		  	   If dbSeek(xFilial("TP6")+TP4->TP4_CODIGO+DTOS(dw_dDtatu))
				   While !Eof() .And. TP6->TP6_FILIAL == xFilial("TP6") .And. TP6->TP6_EQUIPE == TP4->TP4_CODIGO
					   While dw_dDtatu >= TP6->TP6_DTINI .And. dw_dDtatu <= TP6->TP6_DTFIM .And. dw_dDtatu <= dw_DtPar02

			            nPOS := ASCAN(dw_aARRCALE,{|x| x[1] == TP6->TP6_CALEND})

                     If nPOS = 0
					         aDIAMAN := NG_H7(TP6->TP6_CALEND)
            		  	   Aadd(dw_aARRCALE,{TP6->TP6_CALEND,aDIAMAN})
            			Else
							   aDIAMAN := dw_aARRCALE[nPOS][2]
            			EndIf

						   If !Empty(aDIAMAN)

						      nSEM := If(DOW(dw_dDtatu) == 1, 7, DOW(dw_dDtatu)-1)

						      dw_cMes := StrZero(Month(dw_dDtatu),2)
							   dw_cAno  := StrZero(Year(dw_dDtatu),4)

							   If HtoM(aDIAMAN[nSEM][03]) > 0
						         dbSelectArea("TRBZX")
							      If !dbSeek(cEmpAnt+xFilial("TP6")+dw_cMes	+dw_cAno)
							         RecLock("TRBZX",.T.)
                              TRBZX->M0_CODIDO := cEmpAnt
                              TRBZX->M0_CODFIL := xFilial("TP6")
                              TRBZX->MES       := dw_cMes
                              TRBZX->ANO       := dw_cAno
                              TRBZX->QTDPREV   := 0
                              TRBZX->QTDREAL   := 0
                              TRBZX->QTDDISPO  := HtoM(aDIAMAN[nSEM][03]) / 60
                              MsUnlock("TRBZX")
                           Else
                              RecLock("TRBZX",.F.)
  					               TRBZX->QTDDISPO  += HtoM(aDIAMAN[nSEM][03]) / 60
				                  MsUnlock("TRBZX")
  					            EndIf
  					         EndIf
  					      Else
						      If Empty(aDIAMAN)
 		                     CONOUT(STR0004+TP6->TP6_CALEND+" "+STR0005+" "+ST1->T1_CODFUNC+" "+STR0006) //"Calendario/Turno "###"do funcionario"###"nao cadastrado."
		                  EndIf
						   EndIf
                     dw_dDtatu := dw_dDtatu + 1
  					   End
					   dbSelectArea("TP6")
					   dbSkip()
					End
				EndIf
			   dw_dDtatu := dw_dDtatu + 1
			End
		EndIf
   Else

      dw_nQtdHora := 0
      dw_nMesCal  := dw_nMesInic
      dw_nAnoCal  := dw_nAnoInic
      dw_dDataIn  := CTOD("01"+"/"+StrZero(dw_nMesCal,2)+"/"+StrZero(dw_nAnoCal,4))
      dw_dDataFi  := CTOD(StrZero(F_ULTDIA(dw_dDataIn),2)+"/"+StrZero(dw_nMesCal,2)+"/"+StrZero(dw_nAnoCal,4))
      nPOS := ASCAN(dw_aARRCALE2,{|x| x[1]+[2]+[3] == ST1->T1_TURNO+StrZero(dw_nMesCal,2)+StrZero(dw_nAnoCal,4)})

      If nPOS = 0
	      dw_nQtdHora := NGCALENHORA(dw_dDataIn,"00:00",dw_dDataFi,"23:59",ST1->T1_TURNO)
	      dw_aTipoHr  := NGRETHORDDH(dw_nQtdHora)
	      dw_nQtdHora := dw_aTipoHr[2]
         Aadd(dw_aARRCALE2,{ST1->T1_TURNO,StrZero(dw_nMesCal,2),StrZero(dw_nAnoCal,4),dw_nQtdHora})
      Else
	      dw_nQtdHora := dw_aARRCALE2[nPOS][4]
      EndIf

      If dw_nQtdHora > 0
			dbSelectArea("TRBZX")
		   If !dbSeek(cEmpAnt+xFilial("ST1")+StrZero(dw_nMesCal,2)+StrZero(dw_nAnoCal,4))
  			   RecLock("TRBZX",.T.)
            TRBZX->M0_CODIDO := cEmpAnt
            TRBZX->M0_CODFIL := xFilial("ST1")
            TRBZX->MES       := StrZero(dw_nMesCal,2)
            TRBZX->ANO       := StrZero(dw_nAnoCal,4)
            TRBZX->QTDPREV   := 0
            TRBZX->QTDREAL   := 0
            TRBZX->QTDDISPO  := dw_nQtdHora
            MsUnlock("TRBZX")
         Else
            RecLock("TRBZX",.F.)
  			   TRBZX->QTDDISPO  += dw_nQtdHora
  			   MsUnlock("TRBZX")
  			EndIf
  	   EndIf

      dw_nCont := 1
      While dw_nCont <= 2

         dw_nMesCal += 1
         If dw_nMesCal > 12
            dw_nMesCal := 1
            dw_nAnoCal += 1
         EndIf

         dw_dDataIn  := CTOD("01"+"/"+StrZero(dw_nMesCal,2)+"/"+StrZero(dw_nAnoCal,4))
         dw_dDataFi  := CTOD(StrZero(F_ULTDIA(dw_dDataIn),2)+"/"+StrZero(dw_nMesCal,2)+"/"+StrZero(dw_nAnoCal,4))
         nPOS := ASCAN(dw_aARRCALE2,{|x| x[1]+[2]+[3] == ST1->T1_TURNO+StrZero(dw_nMesCal,2)+StrZero(dw_nAnoCal,4)})

         If nPOS = 0
	         dw_nQtdHora := NGCALENHORA(dw_dDataIn,"00:00",dw_dDataFi,"23:59",ST1->T1_TURNO)
	         dw_aTipoHr  := NGRETHORDDH(dw_nQtdHora)
	         dw_nQtdHora := dw_aTipoHr[2]
	         Aadd(dw_aARRCALE2,{ST1->T1_TURNO,StrZero(dw_nMesCal,2),StrZero(dw_nAnoCal,4),dw_nQtdHora})
         Else
	         dw_nQtdHora := dw_aARRCALE2[nPOS][4]
         EndIf

         If dw_nQtdHora > 0
			   dbSelectArea("TRBZX")
			   If !dbSeek(cEmpAnt+xFilial("ST1")+StrZero(dw_nMesCal,2)+StrZero(dw_nAnoCal,4))
		  	      RecLock("TRBZX",.T.)
		         TRBZX->M0_CODIDO := cEmpAnt
		         TRBZX->M0_CODFIL := xFilial("ST1")
		         TRBZX->MES       := StrZero(dw_nMesCal,2)
		         TRBZX->ANO       := StrZero(dw_nAnoCal,4)
		         TRBZX->QTDPREV   := 0
		         TRBZX->QTDREAL   := 0
		         TRBZX->QTDDISPO  := dw_nQtdHora
		         MsUnlock("TRBZX")
		      Else
 		         RecLock("TRBZX",.F.)
		  		   TRBZX->QTDDISPO  += dw_nQtdHora
		  		   MsUnlock("TRBZX")
		  		EndIf
  	      EndIf
  	      dw_nCont += 1 
      End
   EndIf
   dbSelectarea("ST1")
   dbSkip()     
End 

dbSelectArea("STL")
dbSetOrder(06)
dbSeek(xFilial("STL")+DTOS(dw_PeriodIn),.T.)
While !Eof() .And. STL->TL_FILIAL = xfilial("STL") .And. STL->TL_DTINICI <= dw_PerioFim
                                      
   If STL->TL_TIPOREG == "M"  
      
      dw_aQuantHo := NGTQUATINS(STL->TL_CODIGO,"M",STL->TL_USACALE,STL->TL_QUANTID,STL->TL_TIPOHOR,;
	                             STL->TL_DTINICI,STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE)
	                             
	   dw_cMesSTL := Strzero(Month(STL->TL_DTINICI),2)
	   dw_cAnoSTL := Strzero(Year(STL->TL_DTINICI),4) 
	   If dw_aQuantHo[1] > 0
		   dbSelectArea("TRBZX")
			If !dbSeek(cEmpAnt+ STL->TL_FILIAL+dw_cMesSTL+dw_cAnoSTL)			         
	         RecLock("TRBZX",.T.) 
            TRBZX->M0_CODIDO := cEmpAnt
			   TRBZX->M0_CODFIL := STL->TL_FILIAL
			   TRBZX->MES       := dw_cMesSTL
			   TRBZX->ANO       := dw_cAnoSTL
			   If Alltrim(STL->TL_SEQRELA) = "0"  
			      TRBZX->QTDPREV := dw_aQuantHo[1]
			      TRBZX->QTDREAL := 0
			   Else   
			      TRBZX->QTDREAL := dw_aQuantHo[1]
			      TRBZX->QTDPREV := 0
			   EndIf    
			   TRBZX->QTDDISPO := 0  
			   MsUnlock("TRBZX")
			Else                
	         RecLock("TRBZX",.F.) 
            If Alltrim(STL->TL_SEQRELA) = "0"  
			      TRBZX->QTDPREV += dw_aQuantHo[1]
			   Else   
			      TRBZX->QTDREAL += dw_aQuantHo[1]
			   EndIf             
			   MsUnlock("TRBZX")
			EndIf
	   EndIf      
   EndIf         
   dbSelectArea("STL")
   dbSkip()
End
  
dbSelectArea("STT")
dbSetOrder(05)
dbSeek(xFilial("STT")+DTOS(dw_PeriodIn),.T.)
While !Eof() .And. STT->TT_FILIAL = xfilial("STT") .And. STT->TT_DTINICI <= dw_PerioFim
                                      
   If STT->TT_TIPOREG == "M"   
      
      dw_aQuantHo := NGTQUATINS(STT->TT_CODIGO,"M",STT->TT_USACALE,STT->TT_QUANTID,STT->TT_TIPOHOR,;
	                             STT->TT_DTINICI,STT->TT_HOINICI,STT->TT_DTFIM,STT->TT_HOFIM,STT->TT_UNIDADE)
	        
	   dw_cMesSTT := Strzero(Month(STT->TT_DTINICI),2)
	   dw_cAnoSTT := Strzero(Year(STT->TT_DTINICI),4) 
	   If dw_aQuantHo[1] > 0
		   dbSelectArea("TRBZX")
			If !dbSeek(cEmpAnt+ STT->TT_FILIAL+dw_cMesSTT+dw_cAnoSTT)			         
	         RecLock("TRBZX",.T.) 
            TRBZX->M0_CODIDO := cEmpAnt
			   TRBZX->M0_CODFIL := STT->TT_FILIAL
			   TRBZX->MES       := dw_cMesSTT
			   TRBZX->ANO       := dw_cAnoSTT
			   If Alltrim(STT->TT_SEQRELA) = "0"  
			      TRBZX->QTDPREV := dw_aQuantHo[1]
			      TRBZX->QTDREAL := 0
			   Else   
			      TRBZX->QTDREAL := dw_aQuantHo[1]
			      TRBZX->QTDPREV := 0
			   EndIf    
			   TRBZX->QTDDISPO := 0
			   MsUnlock("TRBZX")
			Else                
	         RecLock("TRBZX",.F.) 
            If Alltrim(STT->TT_SEQRELA) = "0"  
			      TRBZX->QTDPREV += dw_aQuantHo[1]
			   Else   
			      TRBZX->QTDREAL += dw_aQuantHo[1]
			   EndIf 
			   MsUnlock("TRBZX")   
			EndIf
	   EndIf      
   EndIf         
   dbSelectArea("STT")
   dbSkip()
End
dbSelectArea("TRBZX")
dbCloseArea()

Return .T.   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DwImpMAn  ³ Autor ³ Elisangela Costa      ³ Data ³ 18/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³User Function chamada no envento Ao Iniciar da dimensao     ³±±
±±³          ³DM_MESANO do SIGADW                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³SIGADW                                                      ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DwImpMAn() 
Local oRPC // armazena o objeto RPC
Local lRet // armazena o retorna da "user function"
Local dw_cConexSer 

dw_cConexSer := DWDSServer()
dw_nPosServ  := At(":",dw_cConexSer)

If dw_nPosServ > 0
   dw_cServidor := Substr(dw_cConexSer,1,(dw_nPosServ-1))
   dw_nPortaCon := Val(Substr(dw_cConexSer,(dw_nPosServ+1),Len(dw_cConexSer)))
Else
   dw_cServidor := dw_cConexSer 
   dw_nPortaCon := 1234
EndIf       

create rpcconn oRPC;
On server dw_cServidor; //servidor remoto
port dw_nPortaCon; //porta de conxecao do remote
environment DWDSEnvironment(); //ambiente do servidor remoto
empresa DWDSEmp(); // empresa servidor remoto
filial DWDSFil() // filial servidor remoto

If !(ValType(oRPC) == "O") // testa se a conexão foi estabelecida
   conout(STR0007) //"Erro de conexão"
   Return .f. // cancelar o processo de importação
Endif
callproc in oRPC Function "DWMESANO" result lRet// user function remota

If valType(lRet) != "L" // se o retorno nao for logico, e que
   //ocorreu um erro fatal na "user funcion" remota
   conout(STR0001) //"Erro na execução da user function remota"
   conout(STR0002) //"Verifique o log de console do servidor remoto"
   conout(STR0003) //"para maiores informações"
   lRet := .f. // aborta o processo de importação
Endif
return lRet // retorna para a importação
            // Se .T. a importação continua,
            // se .F. a importação será cancelada)    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DWMESANO  ³ Autor ³ Elisangela Costa      ³ Data ³ 18/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que faz a leitura e grava o arquivo temporario       ³±±
±±³          ³DWMNTMA chamada pelo User Function DwImpMAn() para carregar ³±±
±±³          ³dados para alimentar a dimensao  DW_MESANO.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³SIGADW                                                      ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                      
Function DWMESANO()
            
Local dw_xy := 0
Local dw_nMesInic := Month(dDataBase)
Local dw_nAnoInic := Year(dDataBase)
Local cMesAno := "DWMNTMA"
Private dw_aDBFTRB := {}
Private aVETINR := {}

Aadd(dw_aDBFTRB,{"ANO" ,"C",04,0})
Aadd(dw_aDBFTRB,{"MES" ,"C",02,0})

If TCCanOpen(cMesAno)
   cString := "DROP TABLE "+ cMesAno
   TCSqlExec(cString)
EndIf

dbCreate(cMesAno,dw_aDBFTRB,"TOPCONN")
dbUseArea(.T.,"TOPCONN",cMesAno,"TRB",.F.)
dbCreateInd("DWMNTMA","ANO+MES",{||ANO+MES})

dbClearIndex()
dbSetIndex("DWMNTMA")

dw_nMesInic -= 3
If dw_nMesInic = 0
   dw_nMesInic := 12
   dw_nAnoInic -= 1
ElseIf dw_nMesInic < 0
   dw_nMesInic := 12 - (dw_nMesInic * -1)
   dw_nAnoInic -= 1
EndIf

dw_xy := 1
While dw_xy <= 3
   dw_xy += 1
   dbSelectArea("TRB")
   TRB->(DbAppend())
   TRB->MES := Strzero(dw_nMesInic,2)
   TRB->ANO := Strzero(dw_nAnoInic,4)
   dw_nMesInic += 1
   If dw_nMesInic > 12
      dw_nMesInic := 1
      dw_nAnoInic += 1
   EndIf
End
dbSelectArea("TRB")
dbCloseArea()

Return .T.