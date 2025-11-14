#INCLUDE "PROTHEUS.CH"
#INCLUDE "XMLXFUN.CH" 
#INCLUDE "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlEsp  บAutor  ณYves		           บ Data ณ  01/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente as especialidades 				บฑฑ
ฑฑบ          ณ existentes no PLS.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function PlsXmlEsp(aEspecs,lCarIni,lEnd,lCancel)	
Local nCont          
Local nXmlStatus 
Local nAux		 := 1   
Local cModelo    := ""	
Local cAcao      := "" 	      
Local oXml 	     := Nil   
Local aPodeNil   := {} 
Private cLog 	 := "" 	
SET DATE FORMAT TO "YYYY-MM-DD"

If Len(aEspecs) == 0
	Return
EndIf

cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
cModelo += "<speciality>"	
cModelo += "	<header>"
cModelo += "		<service>speciality</service>"
cModelo += "		<version>1.0</version>"
cModelo += "		<companyuid>0</companyuid>"
cModelo += "		<companyb2b>0</companyb2b>"
cModelo += "		<systemuserb2b>1</systemuserb2b>"
cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
cModelo += "		<action></action>"
cModelo += "	</header>"
cModelo += "	<data>" 
cModelo += "  	<specialitylist>"
cModelo += "      <specialityitem>"
cModelo += "   			<code></code>"                       
cModelo += "				<description></description>"
cModelo += "				<insurancecompany></insurancecompany>"
cModelo += "			</specialityitem>"
cModelo += "  	</specialitylist>"
cModelo +=  "	</data>"
cModelo += "</speciality>"
	
CREATE oXml XMLSTRING cModelo;
SETASARRAY _speciality:_data:_specialitylist:_specialityitem
nXmlStatus := XMLError()	  

cLog += "Gerando os arquivos Xml de especialidade"  + CRLF
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de especialidade") , 0, 0, {})
	
ProcRegua(Len(aEspecs))

If ( nXmlStatus == XERROR_SUCCESS )							
	For nCont := 1 To Len(aEspecs)
		SET DATE FORMAT TO "YYYY-MM-DD"
		If Val(aEspecs[nCont][4]) == 3
			cAcao := "create"
		ElseIf Val(aEspecs[nCont][4]) == 4 
			cAcao := "update"
		ElseIf Val(aEspecs[nCont][4]) == 5 
			cAcao := "remove"	
		EndIf       
		                    
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณdefinindo a a็ใo do arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		oXml:_speciality:_header:_action:Text := cAcao									
		If nAux > 1				
			ADDNODE oXml:_speciality:_data:_specialitylist:_specialityitem;
				 NODE "_specialityitem" ON oXml
		EndIf 
		cLog += "Operadora: "			 + aEspecs[nCont][3] +;
		 				" Especialidade: " + aEspecs[nCont][2] + CRLF  
		 				
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora: "			 + aEspecs[nCont][3] +;
		 				" Especialidade: " + aEspecs[nCont][2]) , 0, 0, {}) 				
		 					
		IncProc("Operadora: "			 + aEspecs[nCont][3] +;
		 				" Especialidade: " + aEspecs[nCont][2])			  				
		oXml:_speciality:_data:_specialitylist:_specialityitem[nAux]:_code:Text 		    :=  aEspecs[nCont][1]//BAQ->BAQ_CODESPE
		oXml:_speciality:_data:_specialitylist:_specialityitem[nAux]:_description:Text 		:=  aEspecs[nCont][2]//BAQ->BAQ_DESCRI
		oXml:_speciality:_data:_specialitylist:_specialityitem[nAux]:_insurancecompany:Text :=  aEspecs[nCont][3]//BAQ->BAQ_CODINT									
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQubrando o arquivo quando atingir 50 registros.		 ณ
		//ณA variแvel nCont auxilia na quebra do arquivo e o     ณ
		//ณobjeto oXml ้ recriado para ser passado novas 		 ณ
		//ณinforma็๕es para a rotina GravaArq					 ณ 	
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		If nAux == 50 .And. lCarIni
			GravaArq(oXml,"E",aPodeNil,0)
			oXml := Nil
			CREATE oXml XMLSTRING cModelo;
			SETASARRAY _speciality:_data:_specialitylist:_specialityitem
			nAux := 0	 
			cLog := "Continua็ใo de gera็ใo de especialidades" + CRLF 	
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Continua็ใo de gera็ใo de especialidades") , 0, 0, {})
		EndIf
		nAux++ 
		If lEnd
			MsgStop("Processo terminado pelo usuแrio")
			lCancel := .T.
			DISARMTRANSACTION() 		
        	Exit 
	    Endif	                                                 
	    
	    BEGIN TRANSACTION
			ControlInt("BAQ",1,xFilial("BAQ") + aEspecs[nCont][3] + aEspecs[nCont][1],"S",aEspecs[nCont][4])  
		END TRANSACTION	

		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
		//ณse nใo for carga incial grava apenas um registro por arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
		ENDDOC*/
		If !lCarIni
			GravaArq(oXml,"E",aPodeNil,Val(aEspecs[nCont][4])) 		
		EndIf  
	Next nCont  
	If nCont > Len(aEspecs)
		nCont -= 1
	EndIf
	If lCarIni 
		GravaArq(oXml,"E",aPodeNil,0) 		
	EndIf	
EndIf
Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlRDA  บAutor  ณYves				 บ Data ณ  01/13/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente as RDA existentes no PLS. บฑฑ
ฑฑบ          ณ     														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PlsXmlRDA(aRDA,lCarIni,lEnd,lCancel)	
Local nCont,nContOp   
Local nXmlStatus 
Local cModelo  := ""
Local cAcao		 := ""       
Local oXml 	   := Nil
Local aPodeNil := {} 
Private cLog	 := ""
SET DATE FORMAT TO "YYYY-MM-DD"

If Len(aRDA) == 0
	Return
EndIf	

/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray que cont้m os elementos vazios que devem ser ณ
//ณexcluํdos quando nใo houverem informa็๕es.         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
aPodeNil 	 := {"accountnumber","accountagency","accountdigit","accountagency",;
							 "accountBank","sex","birthday","issnumber","inssnumber",;
							 "directorname","directorlicense","directorlicensetype",;
							 "directorlicenseuf","cracronym","crnumber","crstate","cr",;
							 "crlist","effectivedatestart","effectivedateend"}	 									 

cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
cModelo += "<providerdata>"	
cModelo += "	<header>"
cModelo += "		<service>providerdata</service>"
cModelo += "		<version>1.0</version>"
cModelo += "		<companyuid>0</companyuid>"
cModelo += "		<companyb2b>0</companyb2b>"
cModelo += "		<systemuserb2b>1</systemuserb2b>"
cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
cModelo += "		<action></action>"
cModelo += "	</header>"
cModelo += "	<data>" 
cModelo += "  	<providercreationdate></providercreationdate>"
cModelo += "   	<providercode></providercode>"                       
cModelo += "		<legalname></legalname>"
cModelo += "		<shortname></shortname>"
cModelo += "		<providertypecode></providertypecode>"	
cModelo += "		<blockreleases></blockreleases>"
cModelo += "		<blockautogenerated></blockautogenerated>"
cModelo += "		<inssnumber></inssnumber>"
cModelo += "		<releaseprovider></releaseprovider>"
cModelo += "		<includedonportal></includedonportal>"	
cModelo += "		<paychargedvalue></paychargedvalue>"		
cModelo += "		<receiptcontrol></receiptcontrol>"			
cModelo += "		<cardpasswordprinted></cardpasswordprinted>" 
cModelo += "		<crlist>"			
cModelo += "			<cr>
cModelo += "				<cracronym></cracronym>"
cModelo += " 				<crnumber></crnumber>"
cModelo += "				<crstate></crstate>"
cModelo += "			</cr>
cModelo += "		</crlist>"					
cModelo += "		<accountnumber></accountnumber>"					
cModelo += "		<accountdigit></accountdigit>"					
cModelo += "		<accountagency></accountagency>"					
cModelo += "		<accountBank></accountBank>"
cModelo += "		<sex></sex>"										
cModelo += "		<birthday></birthday>"										
cModelo += "		<cgccpf></cgccpf>"										
cModelo += "		<providertype></providertype>"										
cModelo += "		<civilianstatus></civilianstatus>"											
cModelo += "		<issnumber></issnumber>"											
cModelo += "		<handlespsoplan></handlespsoplan>"											
cModelo += "		<providersituation></providersituation>"																						
cModelo += "		<directorname></directorname>"	
cModelo += "		<directorlicense></directorlicense>"	
cModelo += "		<directorlicensetype></directorlicensetype>"	
cModelo += "		<directorlicenseuf></directorlicenseuf>"	
cModelo += "		<insurancecompanylist>"	
cModelo += "			<insurancecompany>"   
cModelo += "				<insurancecompanycode></insurancecompanycode>"
cModelo += "				<effectivedatestart></effectivedatestart>"
cModelo += "				<effectivedateend></effectivedateend>"
cModelo += "				<status></status>"
cModelo += "			</insurancecompany>"	
cModelo += "		</insurancecompanylist>"
cModelo +=  "	</data>"
cModelo += "</providerdata>"	

cLog += "Gerando os arquivos Xml de RDA"  + CRLF
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de RDA") , 0, 0, {})
Sleep(100) 	
ProcRegua(Len(aRDA))	                            
For nCont := 1 To Len(aRDA)
	SET DATE FORMAT TO "YYYY-MM-DD"
	oXml := Nil        
	CREATE oXml XMLSTRING cModelo;
	SETASARRAY _providerdata:_data:_insurancecompanylist:_insurancecompany,;
			   _providerdata:_data:_crlist:_cr
	nXmlStatus := XMLError()	  
	If ( nXmlStatus == XERROR_SUCCESS )	
		If Val(aRDA[nCont][24]) == 3
			cAcao := "create"
		ElseIf Val(aRDA[nCont][24]) == 4
			cAcao := "update"
		ElseIf Val(aRDA[nCont][24]) == 5
			cAcao := "remove"	
		EndIf  
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณdefinindo a a็ใo do arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		oXml:_providerdata:_header:_action:Text := cAcao
							
		SET DATE FORMAT TO "YYYY-MM-DD"			
		cLog += "RDA: " + aRDA[nCont][2] + CRLF			 				
		IncProc("RDA: " + aRDA[nCont][2])	
		Sleep(100)	 
				 
		oXml:_providerdata:_data:_providercreationdate:Text := DTOC(aRDA[nCont][1])//BAU->BAU_DTINCL
		oXml:_providerdata:_data:_providercode:Text 		 		:= AllTrim(GetB2BRDA(aRDA[nCont][2],"",@cLog,"G",.T.))//BAU->BAU_CODIGO
		oXml:_providerdata:_data:_legalname:Text 					 	:= aRDA[nCont][3]//BAU->BAU_NOME
		oXml:_providerdata:_data:_shortname:Text 					 	:= aRDA[nCont][4]//BAU->BAU_NFANTA/BAU->BAU_NREDUZ
		oXml:_providerdata:_data:_providertypecode:Text 	 	:= aRDA[nCont][5]//BAU->BAU_COPCRE
		oXml:_providerdata:_data:_blockreleases:Text 			 	:= "N"
		oXml:_providerdata:_data:_blockautogenerated:Text  	:= "N"
		oXml:_providerdata:_data:_inssnumber:Text 				 	:= aRDA[nCont][6]//BAU->BAU_INSS
	 	oXml:_providerdata:_data:_releaseprovider:Text 		 	:= "N"
		oXml:_providerdata:_data:_includedonportal:Text 	 	:= "N"
		oXml:_providerdata:_data:_paychargedvalue:Text 		 	:= "N"
		oXml:_providerdata:_data:_receiptcontrol:Text 		 	:= "N"
		oXml:_providerdata:_data:_cardpasswordprinted:Text 	:= "N"
         
		If Len(aRDA[nCont][7]) > 0
			oXml:_providerdata:_data:_crlist:_cr[1]:_cracronym:Text := aRDA[nCont][7][1,1]//BAU->BAU_SIGLCR
			oXml:_providerdata:_data:_crlist:_cr[1]:_crnumber:Text  := aRDA[nCont][7][1,2]//BAU->BAU_CONREG
			oXml:_providerdata:_data:_crlist:_cr[1]:_crstate:Text   := aRDA[nCont][7][1,3]//BAU->BAU_ESTCR
		EndIf	                                                                                   
		If Len(aRDA[nCont][7]) > 1
			ADDNODE oXml:_providerdata:_data:_crlist:_cr;
				 NODE "_cr" ON oXml
			oXml:_providerdata:_data:_crlist:_cr[2]:_cracronym:Text := aRDA[nCont][7][2,1]//BAU->BAU_SIGCR2
			oXml:_providerdata:_data:_crlist:_cr[2]:_crnumber:Text  := aRDA[nCont][7][2,2]//BAU->BAU_CONRE2
			oXml:_providerdata:_data:_crlist:_cr[2]:_crstate:Text   := aRDA[nCont][7][2,3]//BAU->BAU_ESTCR2
		EndIf	                                                                      
		
		oXml:_providerdata:_data:_accountnumber:Text 			 	:= aRDA[nCont][8]//SA2->A2_NUMCON
		oXml:_providerdata:_data:_accountdigit:Text 			 	:= aRDA[nCont][9]//SA6->A6_DVCTA
		oXml:_providerdata:_data:_accountagency:Text 			 	:= aRDA[nCont][10]//SA2->A2_AGENCIA
		oXml:_providerdata:_data:_accountBank:Text 				 	:= aRDA[nCont][11]//SA2->A2_BANCO
		oXml:_providerdata:_data:_sex:Text 								 	:= aRDA[nCont][12]//BAU->BAU_SEXO
		oXml:_providerdata:_data:_birthday:Text 					 	:= aRDA[nCont][13]//BAU->BAU_NASFUN
		oXml:_providerdata:_data:_cgccpf:Text 						 	:= aRDA[nCont][14]//BAU->BAU_CPFCGC
		oXml:_providerdata:_data:_providertype:Text			   	:= aRDA[nCont][15] //BAU->BAU_TIPPRE    
		oXml:_providerdata:_data:_civilianstatus:Text 		 	:= aRDA[nCont][16]//BAU->BAU_ESTCIV
		oXml:_providerdata:_data:_issnumber:Text 					 	:= aRDA[nCont][17] //BAU->BAU_ISS
		oXml:_providerdata:_data:_handlespsoplan:Text 		 	:= "N"  
		oXml:_providerdata:_data:_providersituation:Text 	 	:= aRDA[nCont][18]//BAU->BAU_CODBLO conforme bloqueio/desbloqueio da RDA
		oXml:_providerdata:_data:_directorname:Text 			 	:= aRDA[nCont][19]//BAU->BAU_DIRTEC
		oXml:_providerdata:_data:_directorlicense:Text 		 	:= aRDA[nCont][20]//BAU->BAU_DIRREG
		oXml:_providerdata:_data:_directorlicensetype:Text 	:= aRDA[nCont][21]//BAU->BAU_SIGDIR
		oXml:_providerdata:_data:_directorlicenseuf:Text 	 	:= aRDA[nCont][22]//BAU->BAU_UFCDIR
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdicionando as operadoras da RDAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		
		For nContOp := 1 To Len(aRDA[nCont][23]) 
			cLog += "Operadora: " + aRDA[nCont][23][nContOp][1] + CRLF +;
							" RDA: " + aRDA[nCont][2] + CRLF

			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora: " + aRDA[nCont][23][nContOp][1] +;
							" RDA: " + aRDA[nCont][2]) , 0, 0, {})				
							
			IncProc("Operadora: " + aRDA[nCont][23][nContOp][1] + CRLF +;
							" RDA: " + aRDA[nCont][2]) 
			Sleep(100)     
			If nContOp > 1
				ADDNODE oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany;
				 NODE "_insurancecompany" ON oXml
			EndIf
			SET DATE FORMAT TO "YYYY-MM-DD"
			oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nContOp]:_insurancecompanycode:Text := aRDA[nCont][23][nContOp][1]//BAW->BAW_CODINT
			oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nContOp]:_effectivedatestart:Text := IIF(Empty(aRDA[nCont][23][nContOp][2]),"",DTOC(aRDA[nCont][23][nContOp][2]))//BAW->BAW_VIGINI
			oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nContOp]:_effectivedateend:Text := IIF(Empty(aRDA[nCont][23][nContOp][3]),"",DTOC(aRDA[nCont][23][nContOp][3]))//BAW->BAW_VIGFIN				
			oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nContOp]:_status:Text := aRDA[nCont][23][nContOp][4]//StatusOpe
		    If lEnd
				MsgStop("Processo terminado pelo usuแrio")
				lCancel := .T.
				DISARMTRANSACTION() 		
	      	Exit 
		  	Endif	
			ControlInt("BAW",1,xFilial("BAW") + aRDA[nCont][2] + aRDA[nCont][23][nContOp][1],"S",aRDA[nCont][24])
		Next nContOp
		
	EndIf
	/*BEGINDOC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
	//ณPara a RDA ้ sempre gerado um registro por arquivo			ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
 	ENDDOC*/
    GravaArq(oXml,"R",aPodeNil,IIF(lCarIni,0,Val(aRDA[nCont][24])))	 
 
	If lEnd
		MsgStop("Processo terminado pelo usuแrio")
		lCancel := .T.
		DISARMTRANSACTION() 		
    	Exit 
  	Endif					
	ControlInt("BAU",1,xFilial("BAU") + aRDA[nCont][2],"S",aRDA[nCont][24])
Next nCont
Return Nil       
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlLocบAutor  ณYves			           บ Data ณ  01/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente aos locais de atendimento บฑฑ
ฑฑบ          ณ da RDA.								                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/             
Function PlsXmlLoc(aLocais,lCarIni,lEnd,lCancel)	
Local nCont
Local nXmlStatus 
Local nAux		 := 1
Local cModelo  := "" 
Local cAcao    := ""
Local oXml 	   := Nil 
Local aPodeNil := {}
Private cLog   := ""
  
If Len(aLocais) == 0
	Return
EndIf
  
/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray que cont้m os elementos vazios que devem ser ณ
//ณexcluํdos quando nใo houverem informa็๕es.         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
  aPodeNil := {"providercreationdate","phone1","phonebranch1","areacode",;
    					 "fax","email","correspondenceaddress","addressnum","complement",;
  						 "zipcode","district","cnes"}  
  SET DATE FORMAT TO "YYYY-MM-DD"  
  
cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
cModelo += "<provideraddress>"	
cModelo += "	<header>"
cModelo += "		<service>provideraddress</service>"
cModelo += "		<version>1.0</version>"
cModelo += "		<companyuid>0</companyuid>"
cModelo += "		<companyb2b>0</companyb2b>"
cModelo += "		<systemuserb2b>1</systemuserb2b>"
cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
cModelo += "		<action></action>"
cModelo += "	</header>"
cModelo += "	<data>" 
cModelo += "  	<provideraddresslist>"
cModelo += "			<provideraddressitem>"
cModelo += "   			<providercreationdate></providercreationdate>"                       
cModelo += "				<providercode></providercode>"
cModelo += "				<addresstype></addresstype>" 
cModelo += "				<phone1></phone1>"
cModelo += "				<areacode></areacode>"
cModelo += "				<fax></fax>"
cModelo += "				<email></email>"
cModelo += "				<correspondenceaddress></correspondenceaddress>"
cModelo += "				<addressnum></addressnum>"
cModelo += "				<complement></complement>"	
cModelo += "				<zipcode></zipcode>"	
cModelo += "				<district></district>"
cModelo += "				<includedonbooklet></includedonbooklet>"	
cModelo += "				<requiresappointment></requiresappointment>"		
cModelo += "				<workson24hoursshift></workson24hoursshift>"
cModelo += "				<hasmaternity></hasmaternity>"			
cModelo += "				<hasemergency></hasemergency>"			
cModelo += "				<address></address>"
cModelo += "				<insurancecompany></insurancecompany>"
cModelo += "				<addresslocalityuid></addresslocalityuid>
cModelo += "				<addressb2buid></addressb2buid>		
cModelo += "				<cnes></cnes>" 
cModelo += "				<citycode></citycode>"
cModelo += "			</provideraddressitem>"
cModelo += "  	</provideraddresslist>"
cModelo += "	</data>"
cModelo += "</provideraddress>"

CREATE oXml XMLSTRING cModelo;
SETASARRAY _provideraddress:_data:_provideraddresslist:_provideraddressitem
  nXmlStatus := XMLError()	

cLog += "Gerando os arquivos Xml de RDA"  + CRLF	
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de RDA") , 0, 0, {})
Sleep(100)

ProcRegua(Len(aLocais))
If ( nXmlStatus == XERROR_SUCCESS )				
	For nCont := 1 To Len(aLocais) 
		SET DATE FORMAT TO "YYYY-MM-DD"
		If Val(aLocais[nCont][18]) == 3
			cAcao := "create"
		ElseIf Val(aLocais[nCont][18]) == 4
			cAcao := "update"
		ElseIf Val(aLocais[nCont][18]) == 5 
			cAcao := "remove"	
		EndIf     
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณdefinindo a a็ใo do arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		oXml:_provideraddress:_header:_action:Text := cAcao								
					   					
		If nAux > 1				
			ADDNODE oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem;
				 NODE "_provideraddressitem" ON oXml
		EndIf
        cLog += "Operadora: " + aLocais[nCont][13] + ;
    		 	" Local: " + aLocais[nCont][15] + ;
    			" RDA: " + aLocais[nCont][2] + CRLF
    					 
    	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora: " + aLocais[nCont][13] + ;
    		 			 " Local: " + aLocais[nCont][15] + ;
    					 " RDA: " + aLocais[nCont][2]) , 0, 0, {})
    					 
		IncProc("Operadora: " + aLocais[nCont][13] + ;
    		 	" Local: " + aLocais[nCont][15] + ;
    			" RDA: " + aLocais[nCont][2])
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_providercreationdate:Text; 
					:= DTOC(aLocais[nCont][1])//BAU->BAU_DTINCL
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_providercode:Text;
				  := AllTrim(GetB2BRDA(aLocais[nCont][2],"",@cLog,"G",.T.))//BAU->BAU_CODIGO
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_addresstype:Text;
					:= 2/*Comercial 1*/
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_phone1:Text;
					:= aLocais[nCont][3]//BB8->BB8_TEL
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_areacode:Text; 
				  := aLocais[nCont][4]//BB8->BB8_DDD
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_fax:Text; 
				  := aLocais[nCont][5]//BB8->BB8_FAX
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_email:Text; 
				  := aLocais[nCont][6]//BB8->BB8_EMAIL
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_correspondenceaddress:Text; 
				  := aLocais[nCont][7]//BB8->BB8_CORRES
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_addressnum:Text; 
				  := Substr(aLocais[nCont][8],1,5)//BB8->BB8_NR_END
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_complement:Text; 
				  := Substr(aLocais[nCont][9],1,20)//BB8->BB8_COMEND
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_zipcode:Text; 
				  := aLocais[nCont][10]//BB8->BB8_CEP
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_district:Text; 
				  := aLocais[nCont][11]//BB8->BB8_BAIRRO
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_includedonbooklet:Text; 
				  := "N"
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_requiresappointment:Text; 
				  := "N"
	  oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_workson24hoursshift:Text; 
				  := "N"
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_hasmaternity:Text; 
			 	  := "N"
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_hasemergency:Text; 
				  := "N"
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_address:Text; 
				  := aLocais[nCont][12]//BB8->BB8_END
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_insurancecompany:Text; 
				  := aLocais[nCont][13]//BB8->BB8_CODINT
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_addresslocalityuid:Text;		   
					:= aLocais[nCont][14]//BB8->BB8_LOCAL
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_addressb2buid:Text;
					:= AllTrim(GetB2BLoc(aLocais[nCont][2],aLocais[nCont][13],aLocais[nCont][15],,@cLog,"G",.T.))//BB8->BB8_CODLOC  
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_cnes:Text;
					:= Substr(aLocais[nCont][16],1,7)//BB8->BB8_CNES 
		oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem[nAux]:_citycode:Text;						
					:= aLocais[nCont][17]//BB8->BB8_CODMUN 
					
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQubrando o arquivo quando atingir 50 registros.			 ณ
		//ณA variแvel nCont auxilia na quebra do arquivo e o    ณ
		//ณobjeto oXml ้ recriado para ser passado novas 				 ณ
		//ณinforma็๕es para a rotina GravaArq										 ณ 	
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		If nCont == 50 .And. lCarIni
			GravaArq(oXml,"LA",aPodeNil,0)
			oXml := Nil
			CREATE oXml XMLSTRING cModelo;
			SETASARRAY _provideraddress:_data:_provideraddresslist:_provideraddressitem
			nAux := 0	 
			cLog := "Continua็ใo de gera็ใo de locais de atendimento da RDA" + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Continua็ใo de gera็ใo de locais de atendimento da RDA") , 0, 0, {})
		EndIf 
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
		//ณse nใo for carga incial grava apenas um registro por arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
		ENDDOC*/											 
		If !lCarIni
			GravaArq(oXml,"LA",aPodeNil,Val(aLocais[nCont][18])) 
			nAux := 0 
		EndIf			 					
		nAux ++  
		If lEnd
			MsgStop("Processo terminado pelo usuแrio")
			lCancel := .T.
			DISARMTRANSACTION() 		
      Exit 
	  Endif	
		ControlInt("BB8",1,xFilial("BB8") + aLocais[nCont][2] +;
										 aLocais[nCont][13] + aLocais[nCont][15] +;
										 aLocais[nCont][14],"S",aLocais[nCont][18])
	Next nCont
	If nCont > Len(aLocais)
		nCont -= 1
	EndIf
	If lCarIni
		GravaArq(oXml,"LA",aPodeNil,0)
	EndIf	
EndIf	
Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlEspLบAutor  ณYves			           บ Data ณ  01/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente as especialidades da RDA  บฑฑ
ฑฑบ          ณ no local de atendimento.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/             
Function PlsXmlEspL(aEspLoc,lCarIni,lEnd,lCancel)
Local nCont
Local nAux 		 := 1         
  Local cModelo  := "" 
  Local cAcao		 := ""
  Local oXml 		 := Nil  
  Local aPodeNil := {}
  Private cLog 	 := ""  
  SET DATE FORMAT TO "YYYY-MM-DD"           
  
If Len(aEspLoc) == 0
	Return
EndIf
  
  /*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray que cont้m os elementos vazios que devem ser ณ
//ณexcluํdos quando nใo houverem informa็๕es.         ณ  
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
  aPodeNil := {"providercreationdate","specialityblockdate"}

cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
cModelo += "<providerspeciality>"	
cModelo += "	<header>"
cModelo += "		<service>providerspeciality</service>"
cModelo += "		<version>1.0</version>"
cModelo += "		<companyuid>0</companyuid>"
cModelo += "		<companyb2b>0</companyb2b>"
cModelo += "		<systemuserb2b>1</systemuserb2b>"
cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
cModelo += "		<action></action>"
cModelo += "	</header>"
cModelo += "	<data>" 
cModelo += "  	<providerspecialitylist>" 
cModelo += "			<providerspecialityitem>"
cModelo += "   			<providercreationdate></providercreationdate>"                       
cModelo += "				<providercode></providercode>"
cModelo += "				<mainspeciality></mainspeciality>" 
cModelo += "				<registeredincrm></registeredincrm>"
cModelo += "				<specialitycode></specialitycode>"
cModelo += "				<addressb2buid></addressb2buid>" 
cModelo += "				<insurancecompany></insurancecompany>"
cModelo += "				<specialityblockdate></specialityblockdate>"
cModelo += "			</providerspecialityitem>"
cModelo += "  	</providerspecialitylist>"
cModelo +=  "	</data>"
cModelo += "</providerspeciality>"

CREATE oXml XMLSTRING cModelo;
SETASARRAY _providerspeciality:_data:_providerspecialitylist:_providerspecialityitem	
nXmlStatus := XMLError()
	
cLog += "Gerando os arquivos Xml de especialidades do local de atendimento"  + CRLF	
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de especialidades do local de atendimento") , 0, 0, {})
Sleep(100)

ProcRegua(Len(aEspLoc))	
nCont := 1 
If ( nXmlStatus == XERROR_SUCCESS )						
	For nCont := 1 To Len(aEspLoc)
		SET DATE FORMAT TO "YYYY-MM-DD"			
		If Val(aEspLoc[nCont][8]) == 3
			cAcao := "create"
		ElseIf Val(aEspLoc[nCont][8]) == 4
			cAcao := "update"
		ElseIf Val(aEspLoc[nCont][8]) == 5 
			cAcao := "remove"	
		EndIf                                              
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณdefinindo a a็ใo do arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		oXml:_providerspeciality:_header:_action:Text := cAcao
		
		If nAux > 1				
			ADDNODE oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem;
			NODE "_providerspecialityitem" ON oXml
		EndIf 
	  cLog += "RDA: " 					 + aEspLoc[nCont][2] + CRLF +;
	  				" Operadora: "		 + aEspLoc[nCont][6] + CRLF +;
	  				" Local: "				 + aEspLoc[nCont][5] + CRLF +;				
	   				" Especialidade: " + aEspLoc[nCont][4] + CRLF + CRLF

	   				
	   	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("RDA: " 					 + aEspLoc[nCont][2] + ;
	  				" Operadora: "		 + aEspLoc[nCont][6] + ;
	  				" Local: "				 + aEspLoc[nCont][5] + ;				
	   				" Especialidade: " + aEspLoc[nCont][4] ) , 0, 0, {})
	   				
	   				
		IncProc("RDA: " 					 + aEspLoc[nCont][2] + ;
	  				" Operadora: "		 + aEspLoc[nCont][6] + ;
	  				" Local: "				 + aEspLoc[nCont][5] + ;				
	   				" Especialidade: " + aEspLoc[nCont][4] )			 		    			
	   				
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_providercreationdate:Text; 
					:= IIF(Empty(aEspLoc[nCont][1]),"",DTOC(aEspLoc[nCont][1]))//BAU->BAU_DTINCL
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_providercode:Text;
				  :=  AllTrim(GetB2BRDA(aEspLoc[nCont][2],"",@cLog,"G"))//BAX->BAX_CODIGO
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_mainspeciality:Text;
					:= "N"/*MainSpeciality*/									
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_registeredincrm:Text;
					:= aEspLoc[nCont][3]//BAU->BAU_SIGLCR --> Possui CRM ?
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_specialitycode:Text; 
				  := aEspLoc[nCont][4]//BAX->BAX_CODESP 
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_addressb2buid:Text;
					:= AllTrim(GetB2BLoc(aEspLoc[nCont][2],aEspLoc[nCont][6],aEspLoc[nCont][5],,@cLog,"G",.T.))//aEspLoc[nCont][5]						
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_insurancecompany:Text;
					:= aEspLoc[nCont][6]//BAX->BAX_CODINT
		oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem[nAux]:_specialityblockdate:Text;
					:= IIF(Empty(aEspLoc[nCont][7]),"",DTOC(aEspLoc[nCont][7]))//BAX->BAX_DATBLO					  					  
		Sleep(100) 
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQubrando o arquivo quando atingir 50 registros.			 ณ
		//ณA variแvel nCont auxilia na quebra do arquivo e o     ณ
		//ณobjeto oXml ้ recriado para ser passado novas 				 ณ
		//ณinforma็๕es para a rotina GravaArq										 ณ 	
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		If nAux == 50 .And. lCarIni
			GravaArq(oXml,"ER",aPodeNil,0)
			oXml := Nil
			CREATE oXml XMLSTRING cModelo;
			SETASARRAY _providerspeciality:_data:_providerspecialitylist:_providerspecialityitem
			nAux := 0	 
			cLog := "Continua็ใo de gera็ใo de especialidades da RDA" + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Continua็ใo de gera็ใo de especialidades da RDA") , 0, 0, {})
		EndIf
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
		//ณse nใo for carga incial grava apenas um registro por arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
		ENDDOC*/
		If !lCarIni
			GravaArq(oXml,"ER",aPodeNil,Val(aEspLoc[nCont][8]))	
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤTฟ
			//ณZerando nAux para gerar um node por arquivo quando nใo for carga inicialณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤTู
			ENDDOC*/
			nAux := 0	
		EndIf		  			
		nAux ++  
		If lEnd
			MsgStop("Processo terminado pelo usuแrio")
			lCancel := .T.
			DISARMTRANSACTION() 		
      Exit 
	  Endif	
		ControlInt("BAX",2,xFilial("BAX") + aEspLoc[nCont][6] +;
										 aEspLoc[nCont][5] + aEspLoc[nCont][4] +;
										 aEspLoc[nCont][2],"S",aEspLoc[nCont][8]) 									
	Next nCont
	//DbCloseArea()
	If nCont > Len(aEspLoc)
		nCont -= 1
	EndIf       
	If lCarIni 
		GravaArq(oXml,"ER",aPodeNil,0)		
	EndIf		
EndIf
Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlProc  บAutor  ณYves		           บ Data ณ  03/08/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente aos procedimentos     	  บฑฑ
ฑฑบ          ณ existentes no PLS.                   					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function PlsXmlProc(aProcs,lCarIni,oProcess,lEnd,lCancel)	
Local nCont
Local nContProc          
Local nXmlStatus 
Local nAux		 := 1   
Local cModelo  := ""	
Local cAcao    := "" 	      
Local oXml 	   := Nil   
Local aPodeNil := {"exclusiondate"}
Private cLog 	 := "" 	
SET DATE FORMAT TO "YYYY-MM-DD"

If Len(aProcs) == 0
	Return
EndIf

  cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
  cModelo += "<medicalprocedure>"	
  cModelo += "	<header>"
  cModelo += "		<service>medicalprocedure</service>"
  cModelo += "		<version>1.0</version>"
  cModelo += "		<companyuid>0</companyuid>"
  cModelo += "		<companyb2b>0</companyb2b>"
  cModelo += "		<systemuserb2b>1</systemuserb2b>"
  cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
  cModelo += "		<action></action>"
  cModelo += "	</header>"
  cModelo += "	<data>" 
  cModelo += " 		<medicalproceduretable>"
  cModelo += "			<medicalproceduretableb2b></medicalproceduretableb2b>"
  cModelo += "			<id></id>"                                            
  cModelo += "			<description></description>"
  cModelo += " 		</medicalproceduretable>"  
  cModelo += "		<medicalprocedurelist>"
  cModelo += "			<medicalprocedureitem>"
  cModelo += "				<medicalprocedurecode>"
  cModelo += "					<medicalproceduretableb2b></medicalproceduretableb2b>"  	
  cModelo += "					<medicalprocedureid></medicalprocedureid>"  	
  cModelo += "					<description></description>"
  cModelo += "					<searchdescription></searchdescription>"
  cModelo += "					<subspecialityprocedureb2b></subspecialityprocedureb2b>"
  cModelo += "					<exclusiondate></exclusiondate>"
  cModelo += "				</medicalprocedurecode>"   
/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤใo,ฮ๔๐๒ฟ
//ณAs tags abaixo estใo com valores fixos, pois sใo informa็๕es irrelevantes para a integra็ใo, ณ
//ณmas que sใo obrigat๓rias no schema atual                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤใo,ฉ6P]dู
ENDDOC*/
  cModelo += "				<subspecialityprocedure>" 
  cModelo += "					<subspecialityprocedureb2b>1</subspecialityprocedureb2b>"
  cModelo += "          <specialityprocedureid>1</specialityprocedureid>"  	
  cModelo += "				</subspecialityprocedure>"
  cModelo += "        <specialityprocedure>"
  cModelo += "					<specialityprocedureid>1</specialityprocedureid>"
  cModelo += "     			<chapterprocedureid>1</chapterprocedureid>"
  cModelo += "        </specialityprocedure>"              
  cModelo += "				<chapterprocedure>"
  cModelo += "					<chapterprocedureid>1</chapterprocedureid>"
  cModelo += "				</chapterprocedure>" 
  cModelo += "			</medicalprocedureitem>"  
  cModelo += "		</medicalprocedurelist>"  
  cModelo +=  "	</data>"
  cModelo += "</medicalprocedure>"
	
CREATE oXml XMLSTRING cModelo;
SETASARRAY _medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem
nXmlStatus := XMLError()	  

cLog += "Gerando os arquivos Xml de procedimentos"  + CRLF
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de procedimentos") , 0, 0, {})

If ( nXmlStatus == XERROR_SUCCESS )	
	If lCarIni		
		oProcess:SetRegua1(Len(aProcs))                   						
	EndIf	
	For nCont := 1 To Len(aProcs)
		SET DATE FORMAT TO "YYYY-MM-DD" 			
		
		If lCarIni .And. nCont == 1
			cLog += "Tabela: " + aProcs[nCont][2] + CRLF 
		    OemToAnsi("Tabela: " + aProcs[nCont][2] + CRLF)
			oProcess:IncRegua1("Tabela: " + aProcs[nCont][2])
			oProcess:SetRegua2(Len(aProcs[nCont][3]))
		EndIf	
		
		If lEnd
			MsgStop("Processo terminado pelo usuแrio")
			lCancel := .T.
			DISARMTRANSACTION() 		
      	Exit 
	  	Endif      
		
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava 1(um) arquivo para cada Tabela Padraoณ
		//ณna Carga Inicial                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤd"ู
		ENDDOC*/
		If lCarIni .And. nCont > 1
 			GravaArq(oXml,"P",aPodeNil,0) 
	 		oXml := Nil
			CREATE oXml XMLSTRING cModelo;
			SETASARRAY _medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem
			nAux := 1
			cLog := ""
			cLog += "Tabela: " + aProcs[nCont][2] + CRLF 
		    OemToAnsi("Tabela: " + aProcs[nCont][2] + CRLF)
		    
		    oProcess:IncRegua1("Tabela: " + aProcs[nCont][2])
			oProcess:SetRegua2(Len(aProcs[nCont][3]))
		EndIf    
		 
		For nContProc := 1 To Len(aProcs[nCont][3]) 
		   
		  	SET DATE FORMAT TO "YYYY-MM-DD"
			If Val(aProcs[nCont][3][nContProc][3]) == 3
				cAcao := "create"
	       	ElseIf Val(aProcs[nCont][3][nContProc][3]) == 4
				cAcao := "update"
			ElseIf Val(aProcs[nCont][3][nContProc][3]) == 5 
				cAcao := "remove"						                            
				oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_exclusiondate:Text ;
					:= DTOC(date())
		  	EndIf  
		
   		  	cLog += "Procedimento: "			+ aProcs[nCont][3][nContProc][2] + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procedimento: "			+ aProcs[nCont][3][nContProc][1] + CRLF) , 0, 0, {})	
			If lCarIni
				oProcess:IncRegua2("Procedimento: " + aProcs[nCont][3][nContProc][2] + CRLF)				
			EndIf	
					                          
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณdefinindo a a็ใo do arquivoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			oXml:_medicalprocedure:_header:_action:Text := cAcao									
			If nAux > 1				
				ADDNODE oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem;
					 NODE "_medicalprocedureitem" ON oXml
			Else
				oXml:_medicalprocedure:_data:_medicalproceduretable:_medicalproceduretableb2b:Text := aProcs[nCont][1]//BR4->BR4_CODPAD
				oXml:_medicalprocedure:_data:_medicalproceduretable:_Id:Text 					   := aProcs[nCont][1]//BR4->BR4_CODPAD
				oXml:_medicalprocedure:_data:_medicalproceduretable:_description:Text 			   := aProcs[nCont][2]//BR4->BR4_DESCRI
			EndIf
			
			//medicalprocedurecode
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_medicalproceduretableb2b:Text; 
				:= aProcs[nCont][1]//BR4->BR4_CODPAD
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_medicalprocedureid:Text;
				:= AllTrim(aProcs[nCont][3][nContProc][1]) //BR8->BR8_CODPSA
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_description:Text;
				:= PLSRetiraCaraterEspecial(aProcs[nCont][3][nContProc][2])//BR8->BR8_DESCRI
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_searchdescription:Text;
				:=  PLSRetiraCaraterEspecial(aProcs[nCont][3][nContProc][2])//BR8->BR8_DESCRI                      	
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_medicalprocedurecode:_subspecialityprocedureb2b:Text;
				:= "1" //fixo                  
			    
			//subspecialityprocedure
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_subspecialityprocedure:_subspecialityprocedureb2b:Text;
				:= "1"                                                                                               
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_subspecialityprocedure:_specialityprocedureid:Text;
				:= "1"
				
			//specialityprocedure						                                                                                                   
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_specialityprocedure:_specialityprocedureid:Text;
				:= "1"
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_specialityprocedure:_chapterprocedureid:Text;
				:= "1"
				
			//chapterprocedure					
			oXml:_medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem[nAux]:_chapterprocedure:_chapterprocedureid:Text;
				:= "1"
				     
			If lEnd
				MsgStop("Processo terminado pelo usuแrio")
				lCancel := .T.
				DISARMTRANSACTION() 		
	      		Exit 
		  	Endif
		    	 
		  	If !lCarIni
		    	SET DELETED OFF
		  	EndIf
			ControlInt("BR8",3,xFilial("BR8") + aProcs[nCont][3][nContProc][1] + aProcs[nCont][1],"S",aProcs[nCont][3][nContProc][3])
			SET DELETED ON
		 	/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQubrando o arquivo quando atingir 50 registros.			 ณ
			//ณA variแvel nCont auxilia na quebra do arquivo e o     ณ
			//ณobjeto oXml ้ recriado para ser passado novas 				 ณ
			//ณinforma็๕es para a rotina GravaArq										 ณ 	
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			If nAux == 50 .And. lCarIni
			  	GravaArq(oXml,"P",aPodeNil,0)
				oXml := Nil
				CREATE oXml XMLSTRING cModelo;
				SETASARRAY _medicalprocedure:_data:_medicalprocedurelist:_medicalprocedureitem
				nAux := 0	 
				cLog := "Continua็ใo de gera็ใo de procedimentos" + CRLF 	
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Continua็ใo de gera็ใo de procedimentos") , 0, 0, {})
			EndIf  
			                                                               
			/*BEGINDOC
	   		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
	   		//ณse nใo for carga incial grava apenas um registro por arquivoณ
	   		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
			ENDDOC*/
			If !lCarIni
		      GravaArq(oXml,"P",aPodeNil,Val(aProcs[nCont][3][nContProc][3])) 
 			  /*BEGINDOC
			  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤTฟ
			  //ณZerando nAux para gerar um node por arquivo quando nใo for carga inicialณ
			  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤTู
			  ENDDOC*/
			  nAux := 0
			EndIf
			nAux++  			
		Next nContProc 
	Next nCont  
	If nCont > Len(aProcs)
		nCont -= 1
	EndIf
	If lCarIni 
		GravaArq(oXml,"P",aPodeNil,0) 		
	EndIf	
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsXmlRDAP  บAutor  ณYves		           บ Data ณ  01/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera็ใo do arquivo XML referente aos procedimentos nใo   	บฑฑ
ฑฑบ          ณ autorizados a uma RDA existentes no PLS.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function PlsXmlPrNA(aProcsN,lCarIni,lEnd,lCancel)	
Local nCont
Local nContProc          
Local nXmlStatus 
Local nAux		 := 1	
Local nAuxProc := 1
Local cModelo  := ""	
Local cAcao    := "" 	      
Local oXml 	   := Nil   
Local aPodeNil := {} 
Private cLog 	 := "" 	
SET DATE FORMAT TO "YYYY-MM-DD"

If Len(aProcsN) == 0
	Return
EndIf

cModelo += '<?xml version="1.0" encoding="UTF-8"?>'
cModelo += "<prospectprocedure>"	
cModelo += "	<header>"
cModelo += "		<service>prospectprocedure</service>"
cModelo += "		<version>1.0</version>"
cModelo += "		<companyuid>0</companyuid>"
cModelo += "		<companyb2b>0</companyb2b>"
cModelo += "		<systemuserb2b>1</systemuserb2b>"
cModelo += "		<creationdate>" + DTOC(date()) + "</creationdate>"
cModelo += "		<action></action>"
cModelo += "	</header>"
cModelo += "	<data>" 
cModelo += "  	<providerprocedurelist>"
cModelo += "      <providerprocedureitem>"
cModelo += "   			<providercode></providercode>"                       
cModelo += "				<specialitycode></specialitycode>"
cModelo += "				<addressb2buid></addressb2buid>"
cModelo += " 				<insurancecompany></insurancecompany>"
cModelo += " 				<medicalprocedurelist>"
cModelo += "					<medicalprocedureitem>"
cModelo += "						<medicalproceduretableid></medicalproceduretableid>"
cModelo += "						<medicalprocedureid></medicalprocedureid>"
cModelo += "					</medicalprocedureitem>"
cModelo += "       	</medicalprocedurelist>"
cModelo += "			</providerprocedureitem>"
cModelo += "  	</providerprocedurelist>"
cModelo +=  "	</data>"
cModelo += "</prospectprocedure>"
	
	  

cLog += "Gerando os arquivos Xml de procedimentos nใo autorizados"  + CRLF
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gerando os arquivos Xml de procedimentos nใo autorizados") , 0, 0, {})
Sleep(100) 	
ProcRegua(Len(aProcsN))
Sleep(100) 	

For nCont := 1 To Len(aProcsN)
	oXml := Nil
	CREATE oXml XMLSTRING cModelo;
	SETASARRAY _prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem,;
 						 _prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_medicalprocedurelist:_medicalprocedureitem
	nXmlStatus := XMLError()
	If ( nXmlStatus == XERROR_SUCCESS )							
		nAux := 1
		SET DATE FORMAT TO "YYYY-MM-DD" 			
		
		If Val(aProcsN[nCont][6]) == 3
			cAcao := "create"
		ElseIf Val(aProcsN[nCont][6]) == 4
			cAcao := "update"
		ElseIf Val(aProcsN[nCont][6]) == 5 
			cAcao := "remove"	
		EndIf   
		                        
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณdefinindo a a็ใo do arquivoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		oXml:_prospectprocedure:_header:_action:Text := cAcao									
		If nAux > 1				
			ADDNODE oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem;
				 NODE "_providerprocedureitem" ON oXml
		EndIf  
			      
		If lCarIni	
			oProcess:SetRegua2(Len(aProcsN[nCont][5]))
		EndIf	
		nAuxProc := 1	
     	For nContProc := 1 To Len(aProcsN[nCont][5])      		
     		If nContProc > 1
     			ADDNODE oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_medicalprocedurelist:_medicalprocedureitem;
				 NODE "_medicalprocedureitem" ON oXml
			Else
				If lCarIni
					oProcess:SetRegua1(Len(aProcsN))                   
				EndIF	
				cLog += "RDA: "						+ aProcsN[nCont][1] + CRLF +; 
								"Operadora: "			+ aProcsN[nCont][2] + CRLF +;			
								"Local de Atend." + aProcsN[nCont][3] + CRLF +;
					 			"Especialidade: " + aProcsN[nCont][4] + CRLF

									 			 
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("RDA: "						+ aProcsN[nCont][1] +; 
												 " Operadora: "			+ aProcsN[nCont][2] +;			
												 " Local de Atend."  + aProcsN[nCont][3]+;
									 			 " Especialidade: "  + aProcsN[nCont][4]) , 0, 0, {})				 								  			
				If lCarIni										 			 
		 			oProcess:IncRegua1("RDA: "+aProcsN[nCont][1] + ; 
							 							 " Operadora: "			 + aProcsN[nCont][2] +;			
														 " Local de Atend."  + aProcsN[nCont][3] + ;
						 								 " Especialidade: "  + aProcsN[nCont][4] )	 
				EndIf							 								 
				oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_providercode:Text;
					:= AllTrim(GetB2BRDA(aProcsN[nCont][1],"",@cLog,"G",.T.)) //BBN->BBN_CODIGO
				oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_specialitycode:Text;
					:= aProcsN[nCont][4] //BBN->BBN_CODESP
				oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_addressb2buid:Text;
					:= AllTrim(GetB2BLoc(aProcsN[nCont][1],aProcsN[nCont][2],aProcsN[nCont][3],,@cLog,"G",.T.)) //BBN->BBN_CODLOC
				oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_insurancecompany:Text;	
					:= aProcsN[nCont][2] //BBN->BBN_CODINT
     		EndIf       
     		
     		
     		cLog += "Tabela: " 				+ aProcsN[nCont][5][nContProc][1] + CRLF +;			 				
			 				"Procedimento: "  + aProcsN[nCont][5][nContProc][2] + CRLF  
			 				
			 	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Tabela: " 			 + aProcsN[nCont][5][nContProc][1] + CRLF +;			 				
			 	  							 "Procedimento: "  + aProcsN[nCont][5][nContProc][2] + CRLF) , 0, 0, {})	
			If lCarIni				 								 
				oProcess:IncRegua2("RDA: "						+ aProcsN[nCont][1] + ; 
									 				 " Especialidade: " + aProcsN[nCont][4] + ;
									 				 " Procedimento: "  + aProcsN[nCont][5][nContProc][2] )			  
			EndIf										 				 
								 				 
			oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_medicalprocedurelist:_medicalprocedureitem[nAuxProc]:_medicalproceduretableid:Text;
				 :=  aProcsN[nCont][5][nContProc][1]//BBN->BBN_CODPAD
			oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem[nAux]:_medicalprocedurelist:_medicalprocedureitem[nAuxProc]:_medicalprocedureid:Text;
				 :=  AllTrim(aProcsN[nCont][5][nContProc][2])//BBN->BBN_CODPSA
		   
		  If lEnd
				MsgStop("Processo terminado pelo usuแrio")
				lCancel := .T.
				DISARMTRANSACTION() 		
	      Exit 
		  Endif	
		                                                                 
		  
 		  	ControlInt("BBN",1,xFilial("BBN") + aProcsN[nCont][1] + ; 
		  									 aProcsN[nCont][2] + aProcsN[nCont][3] + ;
								 				 aProcsN[nCont][4] + aProcsN[nCont][5][nContProc][1] + ;			 							 				
			 									 aProcsN[nCont][5][nContProc][2] + aProcsN[nCont][5][nContProc][3],;
			 				 					 "S",aProcsN[nCont][6])                                             
		 				 					 
			If nAuxProc == 50 .And. lCarIni
				GravaArq(oXml,"PN",aPodeNil,0)
				oXml := Nil
				CREATE oXml XMLSTRING cModelo;
				SETASARRAY _prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem,;
 									 _prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_medicalprocedurelist:_medicalprocedureitem
				nAuxProc := 0
				//zerando contador do node pai	
				nAux     := 0 
				cLog := "Continua็ใo de gera็ใo de procedimentos nใo autorizados" + CRLF 	
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Continua็ใo de gera็ใo de procedimentos nใo autorizados") , 0, 0, {}) 
			EndIf
			nAuxProc++				 				 					 					 
		Next nContProc

		GravaArq(oXml,"PN",aPodeNil,IIF(lCarIni,0,Val(aProcsN[nCont][6])))
	EndIf
Next nCont  
Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณGravaArq  บAutor  ณYves                บ Data ณ  01/09/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o controle da transa็ใo e o arquivo xml em disco.		 บฑฑ
ฑฑบ          ณ Necessแrio passar o objeto oXml gerado                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParโmetrosณ oXml - Objeto xml com as informa็๕es para gera็ใo do arquivoบฑฑ
ฑฑบ					 ณ cTpArq - Tipo de arquivo que se trata (E - Especialidades,  บฑฑ
ฑฑบ					 ณ					LA- Local de Atend., ER - Espec. do Prestador,     บฑฑ
ฑฑบ					 ณ					P - Prestador)																		 บฑฑ
ฑฑบ          ณ aPodeNil - Array com as tags que podem estar nulas e que 	 บฑฑ
ฑฑบ  				 ณ            nใo irใo no arquivo															 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaArq(oXml, cTpArq, aPodeNil,nOpc)   
Local nCont
Local nCodTran 	 := val(GetSXENum("BIZ","BIZ_COD"))     
Local lRetorno 	 := .F. 
Local cAux 		 := "" 
Local cDirSchema := ""
Local cMsgErro	 := ""
Local cNomeArq   := ""
Local cError	 := ""   
Local cWarning	 := ""
Local cAcao 	 := ""
Local oXmlAux    := Nil    
SET DATE FORMAT TO "DD/MM/YYYY"

If nOpc == 3 .Or. nOpc == 0//0 = carga inicial
	cAcao := "create"
ElseIf nOpc == 4
	cAcao := "update"
ElseIf nOpc == 5   
	cAcao := "remove"
EndIf	
      
oXmlAux := oXml	
SAVE oXmlAux XMLSTRING cAux 

/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤBฟ
//ณRetirando todos os elementos vazios do XMLณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤBู
ENDDOC*/
For nCont := 1 To Len(aPodeNil)
	cItem := "<"+aPodeNil[nCont]+">" + "</"+aPodeNil[nCont]+">"		
	cAux  := STRTRAN(cAux,cItem,"")
	cItem := ""
Next nCont

cAux := EncodeUTF8(STRTRAN(cAux,"&quot;",""))

Do Case
	Case cTpArq == "E"                                   
		cNomeArq   := STRZERO(nCodTran,8) + "-speciality-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\speciality.xsd"	
		cMsgErro   := "Arquivo XML de Especialidade nใo ้ compatํvel ao schema. "
	Case cTpArq == "ER"                                   
		cNomeArq   := STRZERO(nCodTran,8) + "-providerspeciality-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\providerspeciality.xsd"	
		cMsgErro   := "Arquivo XML de Especialidade da RDA nใo ้ compatํvel ao schema. "
	Case cTpArq == "LA"                                   
		cNomeArq   := STRZERO(nCodTran,8) + "-provideraddress-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\provideraddress.xsd"		             
		cMsgErro   := "Arquivo XML de Local de Atendimento nใo ้ compatํvel ao schema. "
    Case cTpArq == "R"                                   
	  cNomeArq   := STRZERO(nCodTran,8) + "-providerdata-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\providerdata.xsd"                   
		cMsgErro   := "Arquivo XML de RDA nใo ้ compatํvel ao schema. "
    Case cTpArq == "P"                                   
	  cNomeArq   := STRZERO(nCodTran,8) + "-medicalprocedure-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\medicalprocedure.xsd"                   
		cMsgErro   := "Arquivo XML de procedimentos nใo ้ compatํvel ao schema. "				
    Case cTpArq == "PN"                                   
	  cNomeArq   := STRZERO(nCodTran,8) + "-prospectprocedure-" + cAcao+ ".xml"
		cDirSchema := "\Integracao\Schemas\prospectprocedure.xsd"                   
		cMsgErro   := "Arquivo XML de procedimentos nใo autorizados nใo ้ compatํvel ao schema. "	
EndCase    
  cLog += "Gravando arquivo XML..." + CRLF
  FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Gravando arquivo XML...") , 0, 0, {})
 	Sleep(100) 	

/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidando XML gerado com o schemaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/

lRetorno := XmlSVldSch ( cAux, cDirSchema, @cError, @cWarning)
If lRetorno		
	nHandle := FCREATE("\Integracao\GRC\Entrada\" + cNomeArq)
	If nHandle = -1
	    FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Erro ao criar arquivo - ferror " + Str(Ferror()) , 0, 0, {})
	Else		   
	    FWrite(nHandle, cAux)
	    FClose(nHandle)
	EndIf
  cLog += "Arquivo " + cNomeArq + " gerado com sucesso" + CRLF 
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Arquivo " + cNomeArq + " gerado com sucesso") , 0, 0, {})
Else
  	cLog += "Erro ao gerar arquivo XMl: " + cMsgErro + CRLF + cError + CRLF + " " + cWarning + CRLF
  	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Erro ao gerar arquivo XMl: " + cMsgErro + CRLF + cError + CRLF + " " + cWarning) , 0, 0, {})
EndIf                                                                                                
  /*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInserindo na tabela de hist๓rico de transa็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
If !BIZ->(Used())		
	DbSelectArea("BIZ")
EndIf	 
BIZ->(DbSetOrder(1))
Reclock("BIZ", .T.)
BIZ->BIZ_FILIAL := xFilial("BIZ")
BIZ->BIZ_COD 	:= IIF(ValType(nCodTran) == "C",Val(nCodtran),nCodtran)
BIZ->BIZ_NOARQ 	:= cNomeArq
BIZ->BIZ_ACAO 	:= cAcao	
BIZ->BIZ_TPARQ	:= AllTrim(cTpArq)
BIZ->BIZ_DTTRAN := DTOC(Date())
BIZ->BIZ_HRTRAN := Time()
BIZ->BIZ_CONTEU := cAux
BIZ->BIZ_TXLOG	:= OemToAnsi(cLog)
BIZ->BIZ_OWNER 	:= "PLS"  
BIZ->BIZ_CARINI := IIF(nOpc == 0,"S","N")
BIZ->(MsUnlock())	  
ConfirmSX8()	   
BIZ->(DBCloseArea())
Return Nil\

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRetiraCaraterEspecial  บAutor ณHugo  บData ณ  19/12/13    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Retira os caracteres especiais da string para gera็ใo do    บฑฑ
ฑฑ				 arquivo XMl no padrใo UTF-8								     บฑฑ	
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParโmetro ณ cExp - String que serแ retirado os caracteres especiais.    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSRetiraCaraterEspecial(cExp)
cExp := StrTran(cExp,"ใ","a")
cExp := StrTran(cExp,"€", "")
cExp := StrTran(cExp,"ว", "")
cExp := StrTran(cExp,"ึ", "")
cExp := StrTran(cExp,"/", " ")
cExp := StrTran(cExp,CHR(129), "")
cExp := StrTran(cExp,CHR(143), "")
cExp := StrTran(cExp,CHR(141), "")
cExp := StrTran(cExp,CHR(144), "")
cExp := StrTran(cExp,CHR(157), "")

Return(cExp)