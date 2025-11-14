#INCLUDE "PROTHEUS.CH"
#INCLUDE "XMLXFUN.CH" 
#DEFINE CRLF CHR(13)+CHR(10)
  
Function PLSCARGRC
Local lChckEsp   := .F.
Local lChckRDA   := .F.
Local lChckLoc   := .F.	 
Local lChckEspL	 := .F.  
Local lChckProc	 := .F.  
Local lChckProcN := .F.  
Local aButtons   := {}
Local cTitulo 	 := "Geração de carga inicial"
Private aAlias := {}

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 150,400 PIXEL

oChckRDA 	 := TCheckBox():New(15,01,"RDA",,oDlg,100,210,,,,,,,,.T.,,,)
oChckRDA:bSetGet 	 := {|| lChckRDA}
oChckRDA:bLClicked := {|| lChckRDA := IIF(lChckRDA == .T.,!lChckRDA,.T.)}

oChckEsp   := TCheckBox():New(15,82,"Especialidades",,oDlg,100,210,,,,,,,,.T.,,,)
oChckEsp:bSetGet   := {|| lChckEsp}
oChckEsp:bLClicked := {|| lChckEsp := IIF(lChckEsp == .T.,!lChckEsp,.T.)}

oChckLoc 	 := TCheckBox():New(25,01,"Locais de Atendimento",,oDlg,100,210,,,,,,,,.T.,,,)
oChckLoc:bSetGet 	 := {|| lChckLoc}
oChckLoc:bLClicked := {|| lChckLoc := IIF(lChckLoc == .T.,!lChckLoc,.T.) }

oChckEspL  := TCheckBox():New(25,82,"Especialidades do Local",,oDlg,100,210,,,,,,,,.T.,,,)
oChckEspL:bSetGet 	:= {|| lChckEspL}
oChckEspL:bLClicked := {|| lChckEspL := IIF(lChckEspL == .T.,!lChckEspL,.T.) }

oChckProc  := TCheckBox():New(35,01,"Procedimentos",,oDlg,100,210,,,,,,,,.T.,,,)
oChckProc:bSetGet 	:= {|| lChckProc}
oChckProc:bLClicked := {|| lChckProc := IIF(lChckProc == .T.,!lChckProc,.T.) }

oChckProcN := TCheckBox():New(35,82,"Procedimentos não Autorizados",,oDlg,100,210,,,,,,,,.T.,,,)
oChckProcN:bSetGet   := {|| lChckProcN}
oChckProcN:bLClicked := {|| lChckProcN := IIF(lChckProcN == .T.,!lChckProcN,.T.) }  

AADD(aButtons,{"OK",{||ProcCancel(lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)},"Cancelar carga inicial"})

ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| CARGAGRC(lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)},{||oDlg:End()},,@aButtons)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CARGAGRC  ºAutor  ³Yves			           º Data ³  01/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa responsável pela geração de arquivos XML para     º±±
±±º          ³ carga inicial no GRC				  															º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Static Function CARGAGRC(lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)	
Local aAux := {}  
Local nCont:= 0        
Local lProcessa  := .T.
Private oProcess := Nil
Private lCancel	 := .F.
If GetNewPar("MV_PLINGRC",.F.)
	If !lChckEsp .And. !lChckRDA .And. !lChckLoc .And. !lChckEspL .And. !lChckProc .And. !lChckProcN
		MsgStop("Nenhum tipo de arquivo foi selecionado!")
	Else
		If ExistDir("\Integracao\GRC\Entrada")			
			If MsgYesNo("Deseja realmente gerar arquivos para carga inicial ?")
				/*BEGINDOC
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ\¿
				//³Chamadas das rotinas para geração dos arquivos XML 															³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ\Ù
				ENDDOC*/ 
				
				If lChckEsp 
					If !ExistCarga("E")
						Processa({|lEnd|PlsXmlEsp(ArrEsp(.T.),.T.,@lEnd,@lCancel)},"Gerando os arquivos Xml de Especialidades", ;
												"Realizando a leitura dos registros...",.T.)
					Else
						MsgStop("Arquivos para carga inicial de Especialidades já foram gerados!")							
						lCancel  := .T.
					EndIf	
				EndIf							
						 
				If lChckRDA 
					If !ExistCarga("R")									
	 					Processa({|lEnd|PlsXmlRDA(ArrRDA(.T.),.T.,@lEnd,@lCancel)},"Gerando os arquivos Xml de RDA", ;
						             "Realizando a leitura dos registros...",.T.)  
					Else
						MsgStop("Arquivos para carga inicial de RDA já foram gerados!")													          
						lCancel  := .T.
					EndIf	
				EndIf							          
      			
      			If lChckLoc	
      				If !ExistCarga("LA")
	      				If !ExistCarga("R")  
	      					MsgInfo("Necessário realizar a carga inicial de RDA antes de Locais de Atendimento")
		      				lCancel  := .T.
		      			Else
						    Processa({|lEnd|PlsXmlLoc(ArrLoc(.T.),.T.,@lEnd,@lCancel)},"Gerando os arquivos Xml de locais de atendimento da RDA", ;
									         "Realizando a leitura dos registros...",.T.)	
						EndIf	         
					Else
					    MsgStop("Arquivos para carga inicial de Locais de Atendimento já foram gerados!")													          						         
						lCancel  := .T.							
					EndIf	
				EndIf							         
						 
				If lChckEspL 
					If !ExistCarga("ER")
						If !ExistCarga("LA")  	
							MsgInfo("Necessário realizar a carga inicial de Locais de Atendimento antes de Especialidades do Local")
							lCancel  := .T.
						ElseIf !ExistCarga("E")
							MsgInfo("Necessário realizar a carga inicial de Especialidades antes de Especialidades do Local")
							lCancel  := .T.
						Else						
							Processa({|lEnd|PlsXmlEspL(ArrEspLoc(.T.),.T.,@lEnd,@lCancel)},"Gerando os arquivos Xml de Especialidade da RDA", ;
										"Realizando a leitura dos registros...",.T.)
						EndIf		 	   	 
					Else
						MsgStop("Arquivos para carga inicial de Especialidades do Local já foram gerados!")													          						         							 	   	 
						lCancel  := .T.	
					EndIf											
				EndIf								 	   	 
						 
				If lChckProc 
					If !ExistCarga("P")   
						oProcess := Nil                  
						oProcess := MsNewProcess():New({|lEnd|PlsXmlProc(ArrProcs(.T.),.T.,@oProcess,@lEnd,@lCancel)},;
													"Gerando os arquivos Xml de procedimentos","Realizando a leitura dos registros...",.T.)								 	   	 
						oProcess:Activate()       
					Else
						MsgStop("Arquivos para carga inicial de Procedimentos já foram gerados!")
						lCancel  := .T.						
					EndIf	
				EndIf
						
				If lChckProcN 
					If !ExistCarga("PN") 
						If !ExistCarga("P") 
							MsgInfo("Necessário realizar a carga inicial de Procedimentos antes de Procedimentos não Autorizados")	
							lCancel  := .T.
						ElseIf !ExistCarga("ER")
							MsgInfo("Necessário realizar a carga inicial de Especialidades do Local antes de Procedimentos não Autorizados")	
							lCancel  := .T.
						Else
							oProcess := Nil                               
							oProcess := MsNewProcess():New({|lEnd|PlsXmlPrNA(ArrProcNAu(.T.),.T.,@lEnd,@lCancel)},;
										"Gerando os arquivos Xml de procedimentos não autorizados à RDA","Realizando a leitura dos registros...",.T.)								 	   	 
							oProcess:Activate()    
						EndIf	
					Else
						MsgStop("Arquivos para carga inicial de Procedimentos não autorizados já foram gerados!")						
						lCancel  := .T.
					EndIf												
				EndIf	
				 
				If !lCancel				 	   	 
					MsgInfo("Geração de carga inicial concluída! Verifique o histórico de transações para maiores informações. ")			 										
				EndIf
			Else
				return	
			EndIf//MsgYesNo					
		Else
			MsgStop("Estrutura de diretório de entrada não encontrada." + CRLF +;
							"Sem essa estrutura não é possível realizar a geração dos arquivos.")	
		EndIf//ExistDir	  
	EndIf	
Else
	MsgStop("Parâmetro referente a integração com o GRC não está ativo (MV_PLINGRC com valor .F.).")			 				
EndIf
Return Nil                                                                   

  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExistCarga  ºAutor  ³Yves		           º Data ³  01/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se já existe uma carga inicial gerada 						º±±
±±º          ³ 																														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExistCarga(cTpArq) 
Local cTipo := IIF(Len(cTpArq) == 1,cTpArq + " ",cTpArq)
BIZ->(DbSetOrder(2))
BIZ->(MsSeek(xFilial("BIZ") + cTipo + "S"))   		
Return BIZ->(Found())


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcCancel ºAutor  ³Yves		           º Data ³  03/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que faz a chamada da rotina que faz o cancelamento	º±±
±±º          ³ da carga incial                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProcCancel(lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)
	Processa( {|lEnd| CanCarIni(@lEnd,lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)}, "Cancelando carga inicial","Cancelando...", .T. ) 
Return Nil
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CanCarIni ºAutor  ³Yves				         º Data ³  03/19/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina responsável por realizar o cancelamento da geração daº±±
±±º          ³ carga incial já realizada                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CanCarIni(lEnd,lChckEsp,lChckRDA,lChckLoc,lChckEspL,lChckProc,lChckProcN)
Local nCont	   := 0
Local lCancela := .F.
Local cTpArq 	 := ""
Local aAlias   := {} 

If !lChckEsp .And. !lChckRDA .And. !lChckLoc .And. !lChckEspL .And. !lChckProc .And. !lChckProcN
		MsgStop("Nenhum tipo de arquivo foi selecionado!")
Else		
	If lChckEsp 
		If ExistCarga("E")
			AADD(aAlias,{"BAQ","Especialidades","E"})
			lCancela := .T.
		Else
			MsgStop("Não existe carga inicial de Especialidades para ser cancelada!")
			lCancel  := .T.	
		EndIf	
	EndIf
	
	If lChckRDA 
		If ExistCarga("R")
			AADD(aAlias,{"BAU","RDA","R"})  
			AADD(aAlias,{"BAW","Operadoras da RDA",""})  
			lCancela := .T.
		Else
			MsgStop("Não existe carga inicial de RDA para ser cancelada!")
			lCancel  := .T.		
		EndIf	
	EndIf    
	
	If lChckLoc 
		If ExistCarga("LA")
			AADD(aAlias,{"BB8","Locais de Atendimento","LA"})     
			lCancela := .T. 
		Else
			MsgStop("Não existe carga inicial de Locais de Atendimento para ser cancelada!")
			lCancel  := .T.		
		EndIf	
	EndIf      
	
	If lChckEspL 
		If ExistCarga("ER")
			AADD(aAlias,{"BAX","Especialidades atendidas em um Local","ER"})   
			lCancela := .T. 
		Else
			MsgStop("Não existe carga inicial de Especialidades do Local para ser cancelada!")
			lCancel  := .T.		
		EndIf	
	EndIf 
	
	If lChckProc 
		If ExistCarga("P")
			AADD(aAlias,{"BR8","Procedimentos","P"})       
			lCancela := .T. 
		Else
			MsgStop("Não existe carga inicial de Procedimentos para ser cancelada!")
			lCancel  := .T.		
		EndIf	
	EndIf 
	
	If lChckProcN 
		If ExistCarga("PN")
			AADD(aAlias,{"BBN","Procedimentos não Autorizados","PN"}) 
			lCancela := .T.    
		Else
			MsgStop("Não existe carga inicial de Procedimentos não Autorizados para ser cancelada!")
			lCancel  := .T.		
		EndIf	
	EndIf 

	If Len(aAlias) > 0 .And. lCancela 
		If MsgYesNo("Deseja realmente cancelar carga inicial realizada?") 
			BEGIN TRANSACTION						
				For nCont := 1 To Len(aAlias)			
					If !(&(aAlias[nCont][1]))->(Used())
						&(aAlias[nCont][1])->(DbSelectArea(aAlias[nCont][1]))
					EndIf
					&(aAlias[nCont][1])->(DbSetOrder(1))
					&(aAlias[nCont][1])->(DbGoTop()) 
					ProcRegua(&(aAlias[nCont][1])->(RecCount()))
					While !&(aAlias[nCont][1])->(EOF()) 
						RecLock(aAlias[nCont][1],.F.)	
						&(aAlias[nCont][1] + "->" + aAlias[nCont][1] + "_AOINT") := ""
						&(aAlias[nCont][1] + "->" + aAlias[nCont][1] + "_ACAO" ) := ""
						&(aAlias[nCont][1] + "->" + aAlias[nCont][1] + "_DTINT") := ""
						IncProc("Cancelando carga de " + aAlias[nCont][2]) 
						If lEnd 
				      MsgInfo("Processo cancelado pelo usuário","Fim") 
				      DISARMTRANSACTION()
  			    	Exit  			    	 
				    Endif
				    &(aAlias[nCont][1])->(MsUnlock())
						&(aAlias[nCont][1])->(DbSkip())
					EndDo
					&(aAlias[nCont][1])->(DbCommit())
					&(aAlias[nCont][1])->(DbCloseArea())
											       
					BIZ->(DbSetOrder(2))				         
					cTpArq := IIF(Len(aAlias[nCont][3]) == 1,aAlias[nCont][3] + " ",aAlias[nCont][3])
					BIZ->(DbSetFilter({|| BIZ->BIZ_FILIAL == xFilial("BIZ") .And. BIZ->BIZ_TPARQ == cTpArq .And. BIZ->BIZ_CARINI == "S"},""))
					BIZ->(DbGoTop())
				  While !BIZ->(EOF())
						RecLock("BIZ",.F.)	
						BIZ->(DbDelete())    	
						BIZ->(MsUnlock())

						If lEnd 
					    MsgInfo("Processo cancelado pelo usuário","Fim") 
				      DISARMTRANSACTION()
	 			   		Exit  			    	 
					  Endif   	 			
						BIZ->(DbSkip())
					EndDo					
				Next nCont		                      					 											   
			END TRANSACTION
			IF AbreExcl("BIZ")
		    BIZ->(__DbPack())
			ENDIF  
		  BIZ->(DbCloseArea())	
			MsgInfo("Carga Inicial cancelada com sucesso!")
		EndIf		
	EndIf
EndIf		
Return