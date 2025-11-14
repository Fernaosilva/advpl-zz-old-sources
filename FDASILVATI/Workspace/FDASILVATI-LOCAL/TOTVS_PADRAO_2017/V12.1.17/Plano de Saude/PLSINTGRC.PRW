#INCLUDE "PROTHEUS.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#DEFINE CRLF 				CHR(13)+CHR(10)
#DEFINE DIRENT    	"\Integracao\PLS\Entrada\"  
#DEFINE DIRPROC   	"\Integracao\PLS\Processando\"
#DEFINE DIRSAIDA  	"\Integracao\PLS\Processado\"
#DEFINE DIRSCHESP 	"\Integracao\Schemas\speciality.xsd"
#DEFINE DIRSCHRDA 	"\Integracao\Schemas\providerdata.xsd"
#DEFINE DIRSCHLOC   "\Integracao\Schemas\provideraddress.xsd"
#DEFINE DIRSCHESRDA "\Integracao\Schemas\providerspeciality.xsd"
#DEFINE DIRSCHPRONA "\Integracao\Schemas\prospectprocedure.xsd"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINTGRC     บAutor  ณYves           		 บ Data ณ  01/18/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa responsแvel pela leitura dos arquivos XML e       บฑฑ
ฑฑบ          ณ persist๊ncia dos dados contidos nos mesmos                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSINTGRC(cEmp,cFil,cUsu,cPsw)                   

Local nCont := 0

Local aTables := {"BAQ","BA0","BAU","SA2","BB8","BD1","BID","BC9","BAX","BC4","BIZ","BBN"}           

Local aRDAC := Directory(DIRENT + "*-providerdata-create.xml")
Local aRDAU	:= Directory(DIRENT + "*-providerdata-update.xml")
Local aRDAR	:= Directory(DIRENT + "*-providerdata-remove.xml")

Local aLocAtendC := Directory(DIRENT + "*-provideraddress-create.xml")
Local aLocAtendU := Directory(DIRENT + "*-provideraddress-update.xml")
Local aLocAtendR := Directory(DIRENT + "*-provideraddress-remove.xml")
		
Local aEspecRDAC := Directory(DIRENT + "*-providerspeciality-create.xml")
Local aEspecRDAU := Directory(DIRENT + "*-providerspeciality-update.xml")
Local aEspecRDAR := Directory(DIRENT + "*-providerspeciality-remove.xml")                     

Local aProNAutC := Directory(DIRENT + "*-prospectprocedure-create.xml") 	
Local aProNAutU := Directory(DIRENT + "*-prospectprocedure-update.xml") 	
Local aProNAutR := Directory(DIRENT + "*-prospectprocedure-remove.xml") 	
                    	
Private cError	 := "" 
Private cWarning := "" 
Private cLog 	 := ""
Private oXml   	 := Nil 

RPCSetEnv(cEmp,cFil,cUsu,cPsw,"PLS", ,aTables, , , ,)
   
If GetNewPar("MV_PLINGRC",.F.)
	/*BEGINDOC                    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamadas das rotinas para leitura dos arquivos XML com 		ณ
	//ณa็ใo create																								ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ENDDOC*/
	
	For nCont := 1 To Len(aRDAC)
		BEGIN TRANSACTION
			LerRDA(aRDAC[nCont][1],3)
		END TRANSACTION
	Next nCont	
	
	For nCont := 1 To Len(aLocAtendC)
		BEGIN TRANSACTION
			LerLocAten(aLocAtendC[nCont][1],3)   
		END TRANSACTION	
	Next nCont	
	
	For nCont := 1 To Len(aEspecRDAC)
		BEGIN TRANSACTION
			LerEspRDA(aEspecRDAC[nCont][1],3)	
		END TRANSACTION	
	Next nCont
			
	For nCont := 1 To Len(aProNAutC)
		BEGIN TRANSACTION
			LerProcnAu(aProNAutC[nCont][1],3)	
		END TRANSACTION	
	Next nCont
		
	/*BEGINDOC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamadas das rotinas para leitura dos arquivos XML com 		ณ
	//ณa็ใo update																								ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ENDDOC*/

	For nCont := 1 To Len(aRDAU)
		BEGIN TRANSACTION
			LerRDA(aRDAU[nCont][1],4)
		END TRANSACTION	
	Next nCont	
			
	For nCont := 1 To Len(aLocAtendU)  
		BEGIN TRANSACTION
			LerLocAten(aLocAtendU[nCont][1],4)         
		END TRANSACTION	
	Next nCont	
			
	For nCont := 1 To Len(aEspecRDAU)
		BEGIN TRANSACTION
			LerEspRDA(aEspecRDAU[nCont][1],4)
		END TRANSACTION	
	Next nCont
			
	For nCont := 1 To Len(aProNAutU)
		BEGIN TRANSACTION
			LerProcNAu(aProNAutU[nCont][1],4)	
		END TRANSACTION	
	Next nCont 
			
	/*BEGINDOC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamadas das rotinas para leitura dos arquivos XML com 		ณ
	//ณa็ใo remove																								ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ENDDOC*/     
	
	For nCont := 1 To Len(aProNAutR)
		BEGIN TRANSACTION
			LerProcNAu(aProNAutR[nCont][1],5)	
		END TRANSACTION	
	Next nCont
	
	
	For nCont := 1 To Len(aEspecRDAR)
		BEGIN TRANSACTION
			LerEspRDA(aEspecRDAR[nCont][1],5)
		END TRANSACTION	
	Next nCont	
	
	For nCont := 1 To Len(aLocAtendR)  
		BEGIN TRANSACTION
			LerLocAten(aLocAtendR[nCont][1],5)
		END TRANSACTION	
	Next nCont	

	For nCont := 1 To Len(aRDAR)   
		BEGIN TRANSACTION
			LerRDA(aRDAR[nCont][1],5)
		END TRANSACTION	
	Next nCont	
	                                

	/*BEGINDOC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamada das rotinas que fazem a gera็ใo dos arquivos dosณ
	//ณregistros que ocorreram manuten็ใo                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ENDDOC*/				
	PlsXmlEsp(ArrEsp(.F.),.F.,.F.,.F.)
	PlsXmlProc(ArrProcs(.F.),.F.,.F.,.F.)	
	PlsXmlRDA(ArrRDA(.F.),.F.,.F.,.F.)	
	PlsXmlLoc(ArrLoc(.F.),.F.,.F.,.F.)	
	PlsXmlEspL(ArrEspLoc(.F.),.F.,.F.,.F.)		
	PlsXmlPrNA(ArrProcNAu(.F.),.F.,.F.,.F.)
    

Else
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Parโmetro referente a integra็ใo com o GRC nใo estแ ativo (MV_PLINGRC com valor .F.)." + CRLF +;
	   		 "Leitura dos arquivos XML de integra็ใo nใo serแ realizada.") , 0, 0, {})
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLerRDA บAutor  ณYves                   บ Data ณ  01/24/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsแvel por fazer a leitura do arquivo XML e    บฑฑ
ฑฑบ          ณ processแ-lo a partir da RDA contida no mesmo.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParametrosณ * aArq - Array contendo o nome dos arquivos contidos no 	  บฑฑ
ฑฑบ					 ณ diret๓rio de entrada.							  บฑฑ
ฑฑบ          ณ * nOpc - Opera็ใo que a rotina executarแ 				  บฑฑ
ฑฑบ          ณ (3 -Inclusใo / 4 - Altera็ใo / 5 - Exclusใo)				  บฑฑ  
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LerRDA(cNoArq,nOpc)  
Local nCont
Local nAux
Local nTpBlo
Local lRetorno := .F.
Local lGrvHis  := .F.
Local lErro    := .F.
Local cCodBlo  := ""   
Local cObs 		 := ""
Local cCdRda   := ""
Local cAcao	   := ""
Local cCodigo  := ""     
Local cCodInt  := "" 
Local cTpPessoa:= ""
Local cCalImp  := CriaVar("BAU_CALIMP",.T.)
Local cCalIRF  := CriaVar("BAU_CALIRF",.T.)
Local cForPgt  := CriaVar("BAU_FORPGT",.T.) 
Local cRecPro  := CriaVar("BAU_RECPRO",.T.)
Local nContCr  := 0 
Local nContOp  := 0 //N๚mero de operadoras no XML
Local nContSt  := 0 //N๚mero de operadoras Ativas 
Local nContBaw := 0 //N๚mero de Operadoras da RDA
Local aDadosSa2:= {}   
Local bCondBAH := {}  
Local bCondBA0 := {}  
Local bCondBIZ := {|| BIZ_FILIAL = xFilial("BIZ") .And. ;
					  BIZ_NOARQ = cNoArq .And. BIZ_ACAO <> "Erro"}
Local oError := ErrorBlock({|e| ErroInt(e)})
Local dDataIni
Local dDataFim 
Local cTipo  := "4"//Utilizado para tratamento de multi operadora
Local cRdaD  := GetMv("MV_PLRDAD") //RDA Descredenciada
Local cRdaI  := GetMv("MV_PLRDAI")  //RDA Inativa
Local cRdaA	 := GetMv("MV_PLRDAA") //RDA Ativa/Credenciada
SET DATE FORMAT TO "DD/MM/YYYY"
  
BEGIN SEQUENCE	 
 	If !BAU->(Used())                                        
		DbSelectArea("BAU")
	EndIf	
	BAU->(DbSetOrder(1))
	 
	If !BAW->(Used())
		DbSelectArea("BAW")
	EndIf	
	BAW->(DbSetOrder(1))
	                    
	If !SA2->(Used())
		DbSelectArea("SA2")
	EndIf	
	SA2->(DbSetOrder(1))
	
	If !BA0->(Used())
		DbSelectArea("BA0")
	EndIf	
	BA0->(DbSetOrder(1))
	
	If !BAG->(Used())
		DbSelectArea("BAG")
	EndIf	
	BAG->(DbSetOrder(1))

	oXml := Nil
	cLog := ""                 
	cLog += "Realizando a leitura do arquivo: " + cNoArq	+ "..." + CRLF
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Realizando a leitura do arquivo: " + cNoArq	+ "..." + CRLF) , 0, 0, {})
	lRetorno := XmlFVldSch(DIRENT + cNoArq, DIRSCHRDA, @cError, @cWarning)
	If lRetorno  			            
		oXml := XmlParserFile(DIRENT + cNoArq,"_",@cError,@cWarning)
		cCdRda := AllTrim(GetB2BRDA("",oXml:_providerdata:_data:_providercode:Text,@cLog,"I",lErro))
		
		If nOpc == 3 .Or. nOpc == 4
			If !BAU->(MsSeek(xFilial("BAU") + cCdRda))
				If nOpc == 4
					nOpc := 3
				EndIf
				cTipo := "3"
			EndIf
			
			If !BAG->(MsSeek(xFilial("BAG") + oXml:_providerdata:_data:_providertype:Text)) .And. cTipo <> "3" 
				cLog += "Classe de Rede " + oXml:_providerdata:_data:_providertype:Text + " nใo existe cadastrado em BAG - Classes da Rede de Atendimento" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Classe de Rede " + oXml:_providerdata:_data:_providertype:Text + " nใo existe cadastrado em BAG - Classes da Rede de Atendimento") , 0, 0, {})
				lErro := .T. 
			Else           
				If AllTrim(BAG->BAG_TIPPE)	== "A"                                         					
					/*BEGINDOC
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCaso o tipo de pessoa da Classe de Rede for ambas, verifica o tamanho do cgccpfณ
					//ณa fim de verificar se ้ pessoa fํsica u jurํdica                               ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					ENDDOC*/
				  cTpPessoa := IIF(Len(oXml:_providerdata:_data:_cgccpf:Text) > 11,"J","F")					
				Else
					cTpPessoa := BAG->BAG_TIPPE	
				EndIf	
			EndIf
			If !lErro .Or. cTipo == "3"	 
				If nOpc == 3 .And. cTipo == "3"
		 			cLog += "Inserindo a RDA " + oXml:_providerdata:_data:_legalname:Text + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Inserindo a RDA " + oXml:_providerdata:_data:_legalname:Text + CRLF) , 0, 0, {}) 				
					cAcao := "create"
					RecLock("BAU",.T.)	
					cCodigo  := CriaVar("BAU_CODIGO",.T.)
					BAU->BAU_CODIGO := cCodigo
					BAU->BAU_RECPRO := cRecPro
				Else               
					cAcao := "update"
					cLog += "Procurando a RDA " + oXml:_providerdata:_data:_providercode:Text +;
							  " para altera็ใo..." + CRLF
							  
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procurando a RDA " + oXml:_providerdata:_data:_providercode:Text +;
							  " para altera็ใo..." + CRLF) , 0, 0, {})		  
							  	              
				  RecLock("BAU",.F.)				
				EndIf
				
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณDados Cadastrais     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				BAU->BAU_FILIAL := xFilial("BAU")
				BAU->BAU_DTINCL := STOD(STRTRAN(oXml:_providerdata:_data:_providercreationdate:Text,"-","")) // retirando os tra็os para converter para data
				BAU->BAU_B2B	  := oXml:_providerdata:_data:_providercode:Text
				BAU->BAU_NOME 	:= oXml:_providerdata:_data:_legalname:Text 
				BAU->BAU_CPFCGC := oXml:_providerdata:_data:_cgccpf:Text 
				BAU->BAU_TIPPE  := cTpPessoa
				BAU->BAU_TIPPRE := oXml:_providerdata:_data:_providertype:Text
				BAU->BAU_COPCRE := oXml:_providerdata:_data:_providertypecode:Text        
				BAU->BAU_NREDUZ := Substr(oXml:_providerdata:_data:_legalname:Text,1,20)
				If AllTrim(BAU->BAU_TIPPE) == "J"
					BAU->BAU_NFANTA := oXml:_providerdata:_data:_shortname:Text
				EndIf	
				If ExisteTag(oXml,"civilianstatus")
					If oXml:_providerdata:_data:_civilianstatus:Text == "M"
						BAU->BAU_ESTCIV := "C"
					ElseIf oXml:_providerdata:_data:_civilianstatus:Text == "A"
						BAU->BAU_ESTCIV := "D"	
					ElseIf oXml:_providerdata:_data:_civilianstatus:Text == "S"					
						BAU->BAU_ESTCIV := "S"	                  
					ElseIf oXml:_providerdata:_data:_civilianstatus:Text == "D"										
						BAU->BAU_ESTCIV := "V"
					Else
						BAU->BAU_ESTCIV := ""
					EndIf	
				EndIf
				If ExisteTag(oXml, "birthday")
					BAU->BAU_NASFUN := STOD(oXml:_providerdata:_data:_birthday:Text)
				EndIf
				If ExisteTag(oXml, "directorname")
					BAU->BAU_DIRTEC := oXml:_providerdata:_data:_directorname:Text
				EndIf					
				If ExisteTag(oXml, "directorlicense")
					BAU->BAU_DIRREG := oXml:_providerdata:_data:_directorlicense:Text
				EndIf					
				If ExisteTag(oXml, "directorlicensetype")
					BAU->BAU_SIGDIR := oXml:_providerdata:_data:_directorlicensetype:Text
				EndIf					
				If ExisteTag(oXml, "directorlicenseuf")
					BAU->BAU_UFCDIR := oXml:_providerdata:_data:_directorlicenseuf:Text
				EndIf						
				If ExisteTag(oXml, "sex")
					BAU->BAU_SEXO 	:= oXml:_providerdata:_data:_sex:Text
				EndIf 
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณImpostos/SeguroSocialณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				BAU->BAU_CALIMP := IIF(!Empty(cCalImp),cCalImp,SuperGetMv("MV_PLCALIM")) 
				BAU->BAU_CALIRF := IIF(!Empty(cCalIrf),cCalIrf,SuperGetMv("MV_PLCALIR"))
				BAU->BAU_BASINS := IIF(BAU->BAU_TIPPE == "J" .Or. BAU->BAU_CALIMP == "2","1"," ")//colocado valor fixo at้ ser definido que informa็ใo serแ integrada.Esta condi็ใo nใo estแ 100% certa
				If ExisteTag(oXml, "inssnumber")
					BAU->BAU_INSS := oXml:_providerdata:_data:_inssnumber:Text
				EndIf
				If ExisteTag(oXml, "issnumber")
					BAU->BAU_ISS := oXml:_providerdata:_data:_issnumber:Text
				EndIf
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฟ
				//ณOperadorasณ
				//ภฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/                                                    
				If ValType(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany) == "O"
					XmlNode2Arr(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany,"_insurancecompany")
				EndIf                                                                          
				nContOp := Len(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany)   
				For nAux := 1 To nContOp
					cCodInt := oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_insurancecompanycode:Text
					If ExisteTag(oXml,"effectivedatestart")
                        BEGIN SEQUENCE
						dDataIni := STOD(STRTRAN(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_effectivedatestart:Text,"-",""))
						RECOVER
						dDataIni := ''
						END SEQUENCE
					EndIf
					
					If ExisteTag(oXml,"effectivedateend")
						BEGIN SEQUENCE	
						dDataFim := STOD(STRTRAN(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_effectivedateend:Text,"-",""))
						RECOVER
						dDataFim := ''
						END SEQUENCE
					EndIf
					
					bCondBA0 := {|| BA0->BA0_FILIAL == xFilial("BA0") .And. ;
													BA0->BA0_CODINT == SubStr(cCodInt,2,Len(cCodInt))}//desconsidera o primeiro caracter que ้ de tipo da empresa
					BA0->(DbSetFilter(bCondBA0,""))								 
					BA0->(DbGoTop())								 
					If !BA0->(EOF())
						If !BAW->(MsSeek(xFilial("BAW") + IIf (Empty(cCodigo),BAU->BAU_CODIGO,cCodigo) + cCodInt))
							RecLock("BAW",.T.)
							BAW->BAW_FILIAL := xFilial("BAW")
							BAW->BAW_CODIGO := IIf (Empty(cCodigo),BAU->BAU_CODIGO,cCodigo)
							BAW->BAW_CODINT := cCodInt
							If !Empty(dDataIni)
								BAW->BAW_VIGINI := dDataIni
							EndIf
							If !Empty(dDataFim)
								BAW->BAW_VIGFIN := dDataFim
							EndIf
							BAW->(MsUnlock())
							
						ElseIf nOpc == 4 .And. ;
						       oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_status:Text == 'D'
							SET DATE FORMAT TO "YYYYMMDD"
							
							RecLock("BAW",.F.)
							If !Empty(dDataIni)
								BAW->BAW_VIGINI := dDataIni
							EndIf
							BAW->BAW_VIGFIN := Date()
							BAW->(MsUnlock())
						ElseIf nOpc == 4 .And. ;
						       oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_status:Text == 'A'
				       		RecLock("BAW",.F.)
				       		BAW->BAW_VIGINI := dDataIni
				       		BAW->BAW_VIGFIN := dDataFim
				       		BAW->(MsUnlock())   
						Else
							cLog += "Operadora " + cCodInt + " ja existe cadastrada em BAW-Operadoras da RDA"+ CRLF
							FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora " + cCodInt + " ja existe cadastrada em BAW-Operadoras da RDA") , 0, 0, {}) 
						EndIf
					Else 
						cLog += "Operadora " + cCodInt + " nใo existe cadastrada em BA0-Operadoras de Sa๚de"+ CRLF
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora " + cCodInt + " nใo existe cadastrada em BA0-Operadoras de Sa๚de") , 0, 0, {}) 
						RollBackSX8()
						DISARMTRANSACTION()  			 
						lErro := .T.				
					EndIf                          
					
					SET DATE FORMAT TO "YYYYMMDD" 
					//Controle para verificar o n๚mero de operadoras inativas
					If BAW->BAW_VIGFIN <= Date() .And. !Empty(dDataFim)
						nContSt ++
					EndIf 
				Next nAux 
				
				If nOpc == 4
					If nContSt == nContOp .Or. oXml:_providerdata:_data:_providersituation:text == 'D'  
	    				BAU->BAU_CODBLO := cRdaD
	    				cCodBlo		  := cRdaD
						nTpBlo  		  := 0	
						cObs    	 	  := "RDA descredenciada atrav้s do GRC"
						lGrvHis := .T.
					ElseIf nContOp > nContSt .And. oXml:_providerdata:_data:_providersituation:text == 'A'  
					    BAU->BAU_CODBLO := ""
					    //BAU->BAU_DATBLO := CTOD("")
	    				cCodBlo		  := cRdaA
						nTpBlo  		  := 1	
						cObs    	 	  := "RDA credenciada atrav้s do GRC"
						lGrvHis := .T.
					EndIf
					
				EndIF  

				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฟ
				//ณRegistro  ณ
				//ภฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				If ExisteTag(oXml, "crlist")         					
				  If ValType(oXml:_providerdata:_data:_crlist:_cr) == "O"
						XmlNode2Arr(oXml:_providerdata:_data:_crlist:_cr,"_cr")							
					Else                   	
						nContCr := Len(oXml:_providerdata:_data:_crlist:_cr)	
					EndIf													     
					DbSelectArea("BAH")
					BAH->(DbSetOrder(1))                                        					
					bCondBAH := {|| BAH->BAH_FILIAL ==  xFilial("BAH") .And. AllTrim(BAH->BAH_CODIGO) == oXml:_providerdata:_data:_crlist:_cr[1]:_cracronym:Text } 
					BAH->(DbSetFilter(bCondBAH,""))
					BAH->(DbGoTop())
					If !BAH->(EOF())
						BAU->BAU_SIGLCR := oXml:_providerdata:_data:_crlist:_cr[1]:_cracronym:Text 
						BAU->BAU_CONREG := oXml:_providerdata:_data:_crlist:_cr[1]:_crnumber:Text                         	
						BAU->BAU_ESTCR  := oXml:_providerdata:_data:_crlist:_cr[1]:_crstate:Text   
					Else
						cLog += "Conselho regional " + oXml:_providerdata:_data:_crlist:_cr[1]:_cracronym:Text + ;
										" nใo existe cadastrado em BAH-Siglas de Conselhos Regionais"+ CRLF
													 
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Conselho regional " + oXml:_providerdata:_data:_crlist:_cr[1]:_cracronym:Text + ;
														 " nใo existe cadastrado em BAH-Siglas de Conselhos Regionais") , 0, 0, {})
 					  RollBackSX8()
						DISARMTRANSACTION()  			 
						lErro := .T.			
					EndIf	
					If nContCr > 1        
						bCondBAH := {|| BAH->BAH_FILIAL ==  xFilial("BAH") .And. AllTrim(BAH->BAH_CODIGO) == oXml:_providerdata:_data:_crlist:_cr[2]:_cracronym:Text } 
						BAH->(DbSetFilter(bCondBAH,""))
						BAH->(DbGoTop())
						If !BAH->(EOF())
							BAU->BAU_SIGCR2 := oXml:_providerdata:_data:_crlist:_cr[2]:_cracronym:Text 
							BAU->BAU_CONRE2 := oXml:_providerdata:_data:_crlist:_cr[2]:_crnumber:Text                         	
							BAU->BAU_ESTCR2 := oXml:_providerdata:_data:_crlist:_cr[2]:_crstate:Text
						Else
							cLog += "Conselho regional " + oXml:_providerdata:_data:_crlist:_cr[2]:_cracronym:Text + ;
											" nใo existe cadastrado em BAH-Siglas de Conselhos Regionais"+ CRLF
															 
							FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Conselho regional " + oXml:_providerdata:_data:_crlist:_cr[2]:_cracronym:Text +;
															 " nใo existe cadastrado em BAH-Siglas de Conselhos Regionais") , 0, 0, {})     
						  RollBackSX8()
							DISARMTRANSACTION()			
							lErro := .T.			
						EndIf	
					EndIf
				Else
					If(BAU->BAU_TIPPE == "F")
						cLog += "Dados referentes a conselho regional sใo obrigat๓rios para pessoa fํsica." + CRLF
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Dados referentes a conselho regional sใo obrigat๓rios para pessoa fํsica.") , 0, 0, {})
						RollBackSX8()
						DISARMTRANSACTION()  
						lErro := .T.						
					EndIf							
				EndIf
				     
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณFinanceiro  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//	ณInserindo Fornecedor referente a RDA criadaณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				BAU->BAU_FORPGT := IIF(!Empty(cForPgt),cForPgt,GetMv("MV_PLFORPG"))//colocado valor fixo at้ ser definidoque informa็ใo serแ integrada
				
				If lGrvHis
					GrvHisBlo(nTpBlo,cCodBlo,BAU->BAU_CODIGO,cObs)
				EndIf  
				
				aDadosSa2 := {oXml:_providerdata:_data:_cgccpf:Text,;
											BAU->BAU_CODSA2,BAU->BAU_LOJSA2,;
											oXml:_providerdata:_data:_legalname:Text,;
											oXml:_providerdata:_data:_shortname:Text}
				GrvSA2(nOpc,aDadosSa2)	
				BAU->(MsUnlock())
				If !lErro								 
					If nOpc == 3
						cLog += "RDA inserida com sucesso!" + CRLF			
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("RDA inserida com sucesso!" + CRLF) , 0, 0, {})
					Else 
						cLog += "RDA alterada com sucesso!" + CRLF
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("RDA alterada com sucesso!" + CRLF) , 0, 0, {})
					EndIf	
				EndIf	                                                            
				ConfirmSX8()
				GrvTran(cNoArq,cAcao,"R")							
			EndIf//lErro							
		ElseIf nOpc == 5 //Exclusใo	
			nContOp	:= 0
			nContSt := 0
			nContBau := 0
			
			cLog += "Procurando a RDA " + oXml:_providerdata:_data:_legalname:Text +;
						  " para exclusใo..."
						  
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procurando a RDA " + oXml:_providerdata:_data:_legalname:Text +;
						  " para exclusใo...") , 0, 0, {})			  
						     
		  	cAcao := "remove"   
			BAU->(DbSelectArea("BAU"))
			BAU->(DbSetOrder(1))    
			BAU->(MsSeek(xFilial("BAU") + cCdRda)) 
			If !BAU->(EOF())
				BAU->(RecLock("BAU",.F.))
				BAW->(DbSelectArea("BAW"))
				BAW->(DbSetOrder(1))
				BAW->(DbSetFilter({|| BAW_FILIAL == xFilial("BAW") .And. BAW_CODIGO == cCdRda .And. (BAW_VIGFIN > Date() .Or. EMPTY(BAW_VIGFIN))},""))
				BAW->(DbGoTop())
				While !BAW->(EOF())
					nContBaw ++
					BAW->(DbSkip())
				EndDo
				If ValType(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany) == "O"
					XmlNode2Arr(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany,"_insurancecompany")
				EndIf                                                                          
				nContOp := Len(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany)   
				
				For nAux := 1 To nContOp
					cCodInt := oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_insurancecompanycode:Text
					BAW->(DbSelectArea("BAW"))
					BAW->(DbSetOrder(1))
					BAW->(MsSeek(xFilial("BAW")+ BAU->BAU_CODIGO + cCodInt))
			   		If !BAW->(EOF())   
						If ExisteTag(oXml,"effectivedatestart")
	                    	BEGIN SEQUENCE
							dDataIni := STOD(STRTRAN(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_effectivedatestart:Text,"-",""))
							RECOVER
							dDataIni := ''
							END SEQUENCE
						EndIf
					
						If ExisteTag(oXml,"effectivedateend")
							BEGIN SEQUENCE	
							dDataFim := STOD(STRTRAN(oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_effectivedateend:Text,"-",""))
							RECOVER
							dDataFim := ''
							END SEQUENCE
						EndIf     
						
						If oXml:_providerdata:_data:_insurancecompanylist:_insurancecompany[nAux]:_status:Text == 'D'
							SET DATE FORMAT TO "YYYYMMDD"
							RecLock("BAW",.F.)
							If !Empty(dDataIni)
								BAW->BAW_VIGINI := dDataIni
							EndIf
							BAW->BAW_VIGFIN := Date()
							BAW->(MsUnlock())
						EndIf
			   			SET DATE FORMAT TO "YYYYMMDD" 
						//Controle para verificar o n๚mero de operadoras ativas
						If BAW->BAW_VIGFIN <= Date() 
							nContSt ++
						EndIf 
					EndIf 
				Next nAux
				If nContSt == nContOp .And. nContBaw == nContOp
    				BAU->BAU_CODBLO := cRdaD
					GrvHisBlo(0,cRdaD,BAU->BAU_CODIGO,"RDA descredenciada atrav้s do GRC")
			    EndIf
			Else 
				cLog += "Erro: RDA " + oXml:_providerdata:_data:_providercode:Text +;
								" nใo encontrada para exclusใo." + CRLF	    
				
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Erro: RDA " + oXml:_providerdata:_data:_providercode:Text +;
								" nใo encontrada para exclusใo." + CRLF) , 0, 0, {})
				
				DISARMTRANSACTION()	 
				lErro := .T.								
			EndIf                           
			BAU->(MsUnlock())																
			If !lErro
				cLog += "Operadora da RDA " + oXml:_providerdata:_data:_legalname:Text + ;
								" descredenciada com sucesso!" + CRLF	
				
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Operadora da RDA " + oXml:_providerdata:_data:_legalname:Text + ;
								" descredenciada com sucesso!" + CRLF) , 0, 0, {})
			EndIf  				
			GrvTran(cNoArq,cAcao,"R") 						
		EndIf//Fim condi็ใo de verifica็ใo do nOpc				
	Else
	 		cLog += "Nใo foi possํvel interpretar o arquivo XML." + cNoArq + CRLF +;
						  "Verifique se as informa็๕es estใo no formato adequado conforme Schema."
			
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Nใo foi possํvel interpretar o arquivo XML." + cNoArq + CRLF +;
						  "Verifique se as informa็๕es estใo no formato adequado conforme Schema.") , 0, 0, {})
			Return
	EndIf		
	ControlInt("BAU",1,xFilial("BAU") + BAU->BAU_CODIGO,"S",STR(nOpc))  	
	BAU->(DbCloseArea()) 
	BAW->(DbCloseArea())
	SA2->(DbCloseArea())  	                                                       
	__CopyFile( DIRENT + Lower(cNoArq), DIRSAIDA + Lower(cNoArq) ) 
	FErase(DIRENT + Lower(cNoArq))//apaga o arquivo de origem
RECOVER
	GrvTran(cNoArq,IIF(Empty(cAcao),"Erro",cAcao),"R")		
END SEQUENCE		  	  		 
ErrorBlock(oError)
Return Nil  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLerLocAten บAutor  ณYves                  บ Data ณ  01/30/12บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsแvel por fazer a leitura do arquivo XML e    บฑฑ
ฑฑบ          ณ processแ-lo a partir dos locais de atendendimento contidos บฑฑ
ฑฑบ          ณ no mesmo.						 																			บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParametrosณ * aArq - Array contendo o nome dos arquivos contidos no 		บฑฑ
ฑฑบ					 ณ diret๓rio de entrada.																			บฑฑ
ฑฑบ          ณ * nOpc - Opera็ใo que a rotina executarแ 									บฑฑ
ฑฑบ          ณ (3 -Inclusใo / 4 - Altera็ใo / 5 - Exclusใo)							  บฑฑ  
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LerLocAten(cNoArq,nOpc)	
Local nCont	
Local cEndCorr       
Local cCdOpe		:= ""
Local cCodLoc		:= ""
Local cCdRDA    := ""     
Local cCodMun   := ""
Local cCondicao := "BB8->BB8_CODINT == " + cCdOpe + " .And. BB8->BB8_CODLOC == " + cCodLoc + " .And. BB8->BB8_CODIGO == " + cCdRDA
Local lRetorno  := .F.
Local lErro		  := .F.
Local bCondBB8  := {} 
Local bCondValid:= {}
Local oError 		:= ErrorBlock({|e| ErroInt(e)}) 
Local cAcao		:= ""
Local cCep 
Local cUF		

BEGIN SEQUENCE	
	cLog := ""
	bCondBB8 := {|| BB8->BB8_CODINT ==  cCdOpe .And. BB8->BB8_CODLOC == cCodLoc .And. BB8->BB8_CODIGO == cCdRDA} 	          
	If !BB8->(Used())
		DbSelectArea("BB8")
	EndIf	
	BB8->(DbSetOrder(1))
	                   
	If !BAU->(Used())                      
		DbSelectArea("BAU") 
	EndIf	
	BAU->(DbSetOrder(1))
	                    
	If !BD1->(Used())
		DbSelectArea("BD1")
	EndIf	
	BD1->(DbSetOrder(1))	
                   
	If !BID->(Used())
		DbSelectArea("BID")                           
	EndIf	
	BID->(DbSetOrder(1))
	                    
	If !BAW->(Used())
		DbSelectArea("BAW")
	EndIf
	BAW->(DbSetOrder(1))
	
	If !BC9->(Used())
		DbSelectArea("BC9")
	EndIf		
	BC9->(DbSetOrder(1))

	oXml 			:= Nil	
	lErro		  := .F.
	cLog := ""	                        
	cLog += "Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF) , 0, 0, {})
	lRetorno := XmlFVldSch(DIRENT + Lower(cNoArq), DIRSCHLOC, @cError, @cWarning)
	If lRetorno                                                                                       
		oXml := XmlParserFile(DIRENT + Lower(cNoArq),"_",@cError,@cWarning)   	
		cCdLocAt := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_addressb2buid:Text
		cCdOpe 	 := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_insurancecompany:Text
		cCdRDA 	 := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_providercode:Text	
		cLocal 	 := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_addresslocalityuid:Text
		cCodMun	 := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_citycode:Text
		cCep 	 := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_zipcode:Text
	  cLog += "Verificando integridade das informa็๕es..." + CRLF
	  FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Verificando integridade das informa็๕es...") , 0, 0, {})

		cCdRda := AllTrim(GetB2BRDA("",cCdRDA,@cLog,"I",@lErro))
		
		If !BAW->(MsSeek(xFilial("BAW") + cCdRDA + cCdOpe))
		  cLog += "A operadora " + cCdOpe + " nใo existe." + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("A operadora" + cCdOpe + " nใo existe.") , 0, 0, {})
			lErro := .T.			
	  	EndIf
									
		If !BD1->(MsSeek(xFilial("BB8") + cCdOpe + cLocal))
			cLog += "Local: " + cLocal +  "nใo existe cadastrado em BD1-Locais de Atendimento" + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Local: " + cLocal +  "nใo existe cadastrado em BD1-Locais de Atendimento") , 0, 0, {})
			lErro := .T.
		EndIf 
				
		If !BID->(MsSeek(xFilial("BID") + cCodMun ))
			cLog += "C๓digo do municํpio nใo existe cadastrado em BID-Municํpios" + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("C๓digo do municํpio nใo existe cadastrado em BID-Municํpios") , 0, 0, {})
			lErro := .T.
		Else
		 	cUf:= BID->BID_EST 
		EndIf			                 
		
		If !BC9->(MsSeek(xFilial("BC9") + cCep)) .And. !lErro
			RecLock("BC9",.T.)
			BC9->BC9_FILIAL := xFilial("BC9")
			BC9->BC9_CEP	:= cCep
			BC9->BC9_END	:= oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_address:Text
			BC9->BC9_CODMUN	:= cCodMun
			If ExisteTag(oXml, "district")	
				BC9->BC9_BAIRRO := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_district:Text
			EndIf 
			BC9->BC9_EST 	:= cUf			
			BC9->(MsUnlock())
		EndIF		                                                                         
		
		If nOpc <> 3
			cCodLoc := AllTrim(GetB2BLoc(cCdRda,cCdOpe,"",cCdLocAt,@cLog,"I",@lErro))
		EndIf
	
		/*BEGINDOC
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso nใo exista o local de atendimento e o arquivo for de a็ใo update, altera para a็ใo createณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ENDDOC*/
		If !BB8->(MsSeek(xFilial("BB8") + cCdRda + cCdOpe + cCodLoc + cLocal))
	  		If nOpc == 4
	  		    nOpc := 3 
	  		EndIf
	    Else
	    	If nOpc == 3
	    		cCodLoc := BB8->BB8_CODLOC
	    	EndIf
		EndIf                                                 
				
		If nOpc == 3 .Or. nOpc == 4
			If !lErro               
				BB8->(DbSetOrder(3))
				If nOpc == 3 .And. !BB8->(MsSeek(xFilial("BB8") + cCdRDA + cCdOpe + cLocal + cCodLoc))
					cLog += "Inserindo local de atendimento: " + cCodLoc + "..." + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Inserindo local de atendimento: " + cCodLoc + "...") , 0, 0, {})
					RecLock("BB8",.T.) 
					BB8->BB8_CODIGO := cCdRDA
			   		BB8->BB8_CODINT := cCdOpe 						
			   		BB8->BB8_CODLOC := IIf (Empty(cCodLoc),PLSINCRE("BB8_CODLOC"), SOMA1(cCodLoc))
				Else 
					cLog += "Selecionando o local de atendimento " + cCodLoc + " para altera็ใo..." + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Selecionando o local de atendimento " + cCodLoc + " para altera็ใo...") , 0, 0, {})
					RecLock("BB8",.F.)
				EndIf						
				//Campos obrigat๓rios					
				BB8->BB8_FILIAL := xFilial("BB8")
				BB8->BB8_END 	:= oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_address:Text 					
				BB8->BB8_LOCAL  := cLocal
				BB8->BB8_DESLOC := BD1->BD1_DESLOC 					
				BB8->BB8_CODMUN := cCodMun 
				BB8->BB8_B2B 	:= cCdLocAt
				//Campos obrigat๓rios 
												
				If BID->(MsSeek(xFilial("BID") + BB8->BB8_CODMUN))
					BB8->BB8_EST := BID->BID_EST   
					BB8->BB8_MUN := BID->BID_DESCRI
				EndIf
				
				If ExisteTag(oXml,"phone1")	
					BB8->BB8_TEL := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_phone1:Text
				EndIf	
				If ExisteTag(oXml, "areacode")
					BB8->BB8_DDD := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_areacode:Text
				EndIf
				
				If ExisteTag(oXml,"fax")	
					BB8->BB8_FAX := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_fax:Text 
				EndIf
					
				If ExisteTag(oXml, "email")	
					BB8->BB8_EMAIL :=oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_email:Text
				EndIf	
				
				If ExisteTag(oXml, "correspondenceaddress")
					cEndCorr := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_correspondenceaddress:Text						
					BB8->BB8_CORRES	:= IIF(Trim(cEndCorr) == "S", "1", "0")								  
				EndIf
				
				If ExisteTag(oXml, "addressnum")	
				  BB8->BB8_NR_END	:= oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_addressnum:Text
				EndIf                           
				
				If ExisteTag(oXml, "complement")
					BB8->BB8_COMEND := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_complement:Text 
				EndIf	                         
				
				If ExisteTag(oXml, "zipcode")  						
					BB8->BB8_CEP := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_zipcode:Text 
					If !BC9->(Used())
						DbSelectArea("BC9") 	                       
					EndIf	
					BC9->(DbSetOrder(1))
					BC9->(MsSeek(xFilial("BB8") + BB8->BB8_CEP))												
					If Trim(BB8->BB8_MUN) == ""
						BB8->BB8_MUN := BC9->BC9_MUN   
					EndIf
					If Trim(BB8->BB8_EST) == ""	
						BB8->BB8_EST := BC9->BC9_EST 
					EndIf	              
					If Trim(BB8->BB8_TIPLOG) == ""
						BB8->BB8_TIPLOG := BC9->BC9_TIPLOG							
					EndIf
					BC9->(DbCloseArea())
				EndIf
			
				If ExisteTag(oXml, "district")	
					BB8->BB8_BAIRRO := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_district:Text
				EndIf	
					If ExisteTag(oXml, "cnes")
					BB8->BB8_CNES := oXml:_provideraddress:_data:_provideraddresslist:_provideraddressitem:_cnes:Text
				EndIf
		                            
				BB8->(MsUnlock())			                              
				//BB8->(DbCommit())
				If nOpc == 3									
					cLog += "Local de atendimento: " + cCodLoc + " inserido com sucesso!" + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Local de atendimento: " + cCodLoc + " inserido com sucesso!") , 0, 0, {})
					cAcao := "create"
				Else
					cLog += "Local de atendimento alterado com sucesso!" + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Local de atendimento alterado com sucesso!" + CRLF) , 0, 0, {})
					cAcao := "update"	
				EndIf	
			Else
				DISARMTRANSACTION()	
			EndIf
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ๕ÿÿÿ€ฟ
			//ณMesmo que nใo exista a RDA grava a transa็ใo para o usuแrio visualizar o Logณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ๕ÿÿÿ€ู
			ENDDOC*/			
			GrvTran(Lower(cNoArq),cAcao,"LA")						 
		EndIf //Fim condi็ใo de verifica็ใo do nOpc		
	Else
 		cLog += "Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema"
					  
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema") , 0, 0, {})			  
		Return			  
	EndIf	
	/*BEGINDOC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณS๓ realiza a grava็ใo do controle de integra็ใo caso nใo tenha ocorrido algum erroณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ENDDOC*/
	If !lErro	 
		ControlInt("BB8",1,xFilial("BB8") + BB8->BB8_CODIGO + BB8->BB8_CODINT +;
											 BB8->BB8_CODLOC + BB8->BB8_LOCAL,"S",STR(nOpc))            						
	EndIf		
	BAU->(DbCloseArea())
	BD1->(DbCloseArea())
	BB8->(DbCloseArea())
	BID->(DbCloseArea()) 
	BAW->(DbCloseArea())
	__CopyFile( DIRENT + Lower(cNoArq), DIRSAIDA + Lower(cNoArq) )
	FErase(DIRENT + Lower(cNoArq))//apaga o arquivo de origem
RECOVER
	GrvTran(cNoArq,IIF(Empty(cAcao),"Erro",cAcao),"LA")		
END SEQUENCE		  	  		 
ErrorBlock(oError)		  	 
Return Nil    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLerEspRDA บAutor  ณYves                 บ Data ณ  01/31/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsแvel por fazer a leitura do arquivo XML e    บฑฑ
ฑฑบ          ณ processแ-lo a partir das especialidades que a  RDA atende  บฑฑ
ฑฑบ 				 ณ em um local de atendimento,contidas no mesmo.							บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ * aArq - Array contendo o nome dos arquivos contidos no 		บฑฑ
ฑฑบ					 ณ diret๓rio de entrada.																			บฑฑ
ฑฑบ          ณ * nOpc - Opera็ใo que a rotina executarแ 									บฑฑ
ฑฑบ          ณ (3 -Inclusใo / 4 - Altera็ใo / 5 - Exclusใo)							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LerEspRDA(cNoArq,nOpc)	
Local lRetorno  := .F.
Local lErro		  := .F.   
Local cCodInt 	:= ""
Local cCodLoc 	:= ""
Local cCodEsp 	:= "" 
Local cCdLocAt	:= "" 
Local cCdRda	:= ""
Local cDtBloq 	:= ""
Local oError	  := ErrorBlock({|e| ErroInt(e)})
Private cCodigo := ""

BEGIN SEQUENCE	
	cLog := ""	
	If !BAX->(Used())          
		DbSelectArea("BAX")
	EndIf	
	BAX->(DbSetOrder(2))
                      
	If !BAU->(Used())          
		DbSelectArea("BAU")
	EndIf	
	BAU->(DbSetOrder(1))
	                           
	If !BB8->(Used())          
		DbSelectArea("BB8")
	EndIf	
	BB8->(DbSetOrder(1))
	                    
	If !BAQ->(Used())
		DbSelectArea("BAQ")
	EndIf	
	BAQ->(DbSetOrder(1))
	
	
	oXml := Nil		                        
	cLog := ""
	cLog += "Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF) , 0, 0, {})
	lRetorno := XmlFVldSch(DIRENT + Lower(cNoArq), DIRSCHESRDA, @cError, @cWarning)
	If lRetorno                                                           		 	
		oXml := XmlParserFile(DIRENT + Lower(cNoArq),"_",@cError,@cWarning)   					
		cCdRda   := oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_providercode:Text
		cCodInt  := oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_insurancecompany:Text
		cCdLocAt := oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_addressb2buid:Text
		cCodEsp  := oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_specialitycode:Text 
		If ExisteTag(oXml,"specialityblockdate")	   		
			cDtBloq  := oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_specialityblockdate:Text		
		EndIf
		cLog += "Verificando a integridade dos registros" + CRLF
	  FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Verificando a integridade dos registros") , 0, 0, {})                                                      
		
		cCodigo := AllTrim(GetB2BRDA("",cCdRda,@cLog,"I",@lErro))
		cCodLoc := AllTrim(GetB2BLoc(cCodigo,cCodInt,,cCdLocAt,@cLog,"I",@lErro)) 
		
		If !BAW->(MsSeek(xFilial("BAW") + cCodigo + cCodInt))
		  cLog += "A operadora " + cCodInt + " nใo existe." + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("A operadora " + cCodInt + " nใo existe.") , 0, 0, {})
			lErro := .T.			
	  EndIf
		
		If !BAQ->(MsSeek(xFilial("BAQ") + cCodInt + cCodEsp)) 
			cLog += "A Especialidade " +cCodEsp + " da operadora " + cCodInt + " nใo existe cadastrada em BAQ-Especialidades" + CRLF
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("A Especialidade " +cCodEsp + " da operadora " + cCodInt + " nใo existe cadastrada em BAQ-Especialidades") , 0, 0, {})
			lErro := .T.
		EndIf
	
		If nOpc == 3 //Inclusใo
			If BAX->(MsSeek(xFilial("BAX") + cCodInt + cCodLoc + cCodEsp + cCodigo))
				cLog += "Especialidade " + cCodEsp + " do Local de atendimento: " + cCodLoc + "jแ existe cadastrada" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Especialidade " + cCodEsp + " do Local de atendimento: " + cCodLoc + "jแ existe cadastrada" + CRLF) , 0, 0, {})					
				lErro := .T.
			EndIf											
			
		  If !lErro				  	 				
				cLog += "Inserindo especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Inserindo especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc) , 0, 0, {})
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณRealizando a persist๊ncia dos dadosณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
  			    RecLock("BAX",.T.)
				BAX->BAX_FILIAL := xFilial("BAX")
				BAX->BAX_CODIGO := cCodigo
				BAX->BAX_CODESP := cCodEsp
				BAX->BAX_CODLOC := cCodLoc 
				BAX->BAX_CODINT := cCodInt
				BAX->BAX_DATINC := STOD(STRTRAN(oXml:_providerspeciality:_header:_creationdate:Text,"-",""))
				BAX->BAX_GUIMED := "0"
				IF!Empty(cDtBloq)
					BAX->BAX_DATBLO := STOD(STRTRAN(cDtBloq,"-",""))
				ENDIF
				BAX->(MsUnlock())  				
				                
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณRealiza o vinculo de especialidade com a RDA caso nใo exista.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
				If !PLSA365Fil(cCodInt,cCodEsp)  
					DbSelectArea("BBF")
					DBSetOrder(1)
					RecLock("BBF",.T.)
					BBF->BBF_FILIAL := xFilial("BBF")
					BBF->BBF_CODINT := cCodInt
					BBF->BBF_CODIGO := cCodigo        
					BBF->BBF_CDESP  := cCodEsp
					BBF->BBF_CODESP := cCodInt+cCodEsp					 
					//BBF->BBF_DESESP := Posicione("BAQ",1,xFilial("BAQ") + cCodInt + cCodEsp,"BAQ_DESCRI")
					BBF->BBF_DATINC := STOD(STRTRAN(oXml:_providerspeciality:_header:_creationdate:Text,"-","")) 
					BBF->(MsUnlock())
				EndIf
				cLog += "Especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc + " inserida com sucesso!" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc + " inserida com sucesso!") , 0, 0, {})
			EndIf
			
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMesmo que nใo atenda a integridade dos dados grava a transa็ใo para o usuแrio ter a visualiza็ใo do Logณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			GrvTran(Lower(cNoArq),"create","ER")			
		ElseIf nOpc == 4 //Altera็ใo			
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณNa a็ใo update da mensagem providerspeciality nใo serใo                ณ
			//ณalterados os dados, pois as ๚nicas informa็๕es que podem ser alteradas ณ
			//ณno GRC sใo mainspeciality e registeredincrm as quais nใo possuem no PLSณ
			//Assim, abaixo segue valida็ใo para ver se as informa็๕es informadas no  ณ
			//XML existem, caso nใo existam, sใo criadas							  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			If BAX->(MsSeek(xFilial("BAX") + cCodInt + cCodLoc + cCodEsp + cCodigo))
				RecLock("BAX",.T.)
				BAX->BAX_DATBLO := STOD(STRTRAN(oXml:_providerspeciality:_data:_providerspecialitylist:_providerspecialityitem:_specialityblockdate:Text,"-",""))
				BAX->(MsUnlock())
			Else
				LerEspRDA(cNoArq,3)
			EndIf 		
		ElseIf nOpc == 5 //Exclusใo
			If !lErro				
				cLog += "Procurando a especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc + " para exclusใo..." + CRLF	
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procurando a especialidade: " + cCodEsp + " do Local de atendimento: " + cCodLoc + " para exclusใo...") , 0, 0, {})
			
				If BAX->(MsSeek(xFilial("BAX") + cCodInt + cCodLoc + cCodEsp + cCodigo)) .And. PLSA365Del(4,"E",cCodigo,cCodInt,cCodLoc,cCodEsp)					
					RecLock("BAX",.F.)						
					BAX->(DbDelete())							
						BAX->(MsUnlock())  
					cLog += "Especialidade: " + cCodEsp + " excluํda com sucesso!" + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Especialidade: " + cCodEsp + " excluํda com sucesso!") , 0, 0, {})
				Else 
					cLog += "Erro: Especialidade com c๓digo " + cCodEsp + " do Local de atendimento " + cCodLoc + ;
									" nใo encontrada para exclusใo ou nใo pode ser excluํda por possuir outros vํnculos." + CRLF	    
									 
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Erro: Especialidade com c๓digo " + cCodEsp + " do Local de atendimento " + cCodLoc + ;
									 " nใo encontrada para exclusใo ou nใo pode ser excluํda por possuir outros vํnculos.") , 0, 0, {})
					DISARMTRANSACTION()	 
				EndIf 					
				GrvTran(Lower(cNoArq),"remove","ER")														
			EndIf	
		EndIf //Fim condi็ใo de verifica็ใo do nOpc			
	Else
 		cLog += "Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema."
					  
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema.") , 0, 0, {})			  
					  
		Return			  
	EndIf
	If !lErro
		ControlInt("BAX",2,xFilial("BAX") + BAX->BAX_CODINT + BAX->BAX_CODLOC +;
											 BAX->BAX_CODESP + BAX->BAX_CODIGO ,"S",STR(nOpc))
	EndIf
	BAX->(DbCloseArea())                                                                                  
	BAU->(DbCloseArea())	
	BB8->(DbCloseArea())	                                                                                
	BAQ->(DbCloseArea()) 
	BBF->(DbCloseArea()) 
	__CopyFile( DIRENT + Lower(cNoArq), DIRSAIDA + Lower(cNoArq) )
	FErase(DIRENT + Lower(cNoArq))//apaga o arquivo de origem	  	 
RECOVER
	GrvTran(cNoArq,IIF(Empty(cAcao),"Erro",cAcao),"ER")		
END SEQUENCE		  	  		 
ErrorBlock(oError)	
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLerProcNAu บAutor  ณYves                บ Data ณ  01/31/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsแvel por fazer a leitura do arquivo XML e    บฑฑ
ฑฑบ          ณ processแ-lo a partir dos procedimentos nใo autorizados เ   บฑฑ
ฑฑบ 				 ณ RDA,contidas no mesmo.																			บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ * aArq - Array contendo o nome dos arquivos contidos no 		บฑฑ
ฑฑบ					 ณ diret๓rio de entrada.																			บฑฑ
ฑฑบ          ณ * nOpc - Opera็ใo que a rotina executarแ 									บฑฑ
ฑฑบ          ณ (3 -Inclusใo / 4 - Altera็ใo / 5 - Exclusใo)							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LerProcNAu(cNoArq,nOpc)	
Local lRetorno	:= .F.
Local lErro  		:= .F.   
Local cCodInt 	:= ""
Local cCodLoc 	:= ""
Local cCodEsp 	:= "" 
Local cCdLocAt	:= "" 
Local cCdRda		:= "" 
Local cCodPsa 	:= ""
Local cCodPad 	:= ""
Local cNivel  	:= ""  
Local oError	  := ErrorBlock({|e| ErroInt(e)})
Private cCodigo := ""

BEGIN SEQUENCE	
	cLog := ""	
	
	If !BAX->(Used())          
		DbSelectArea("BAX")
	EndIf	
	BAX->(DbSetOrder(2))
		
	If !BBN->(Used())          
		DbSelectArea("BBN")
	EndIf	
	BBN->(DbSetOrder(1))
	
	If !BR8->(Used())          
		DbSelectArea("BR8")
	EndIf	
	BR8->(DbSetOrder(3))
	
	
	oXml := Nil		                        
	cLog := ""
	cLog += "Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Realizando a leitura do arquivo: " + Lower(cNoArq)	+ "..." + CRLF) , 0, 0, {})
	lRetorno := XmlFVldSch(DIRENT + Lower(cNoArq), DIRSCHPRONA, @cError, @cWarning)
	If lRetorno                                                           		 	
		oXml := XmlParserFile(DIRENT + Lower(cNoArq),"_",@cError,@cWarning)   					
		cCdRda   := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_providercode:Text
		cCodInt  := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_insurancecompany:Text
		cCdLocAt := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_addressb2buid:Text
		cCodEsp  := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_specialitycode:Text    		
		cCodPsa  := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_medicalprocedurelist:_medicalprocedureitem:_medicalprocedureid:Text
		cCodPad  := oXml:_prospectprocedure:_data:_providerprocedurelist:_providerprocedureitem:_medicalprocedurelist:_medicalprocedureitem:_medicalproceduretableid:Text
		
		cLog += "Verificando a integridade dos registros" + CRLF
	  FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Verificando a integridade dos registros") , 0, 0, {})                                                      
		
		cCodigo := AllTrim(GetB2BRDA("",cCdRda,@cLog,"I",@lErro))
		cCodLoc := AllTrim(GetB2BLoc(cCodigo,cCodInt,,cCdLocAt,@cLog,"I",@lErro))

		If nOpc == 3

			If !BAX->(MsSeek(xFilial("BAX") + cCodInt + cCodLoc + cCodEsp + cCodigo))			 
				cLog += "A Especialidade " + cCodEsp + " nใo estแ vinculada ao Local de Atendimento " + cCodLoc + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("A Especialidade " + cCodEsp + " nใo estแ vinculada ao Local de Atendimento " + cCodLoc) , 0, 0, {})
				lErro := .T.			
			EndIf		  
		
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณcolocado o PADR pois o c๓digo do procedimento nใo vem com espa็os no arquivoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			If BR8->(Dbseek(xFilial("BR8") + PADR(cCodPsa,Len(CriaVar("BR8_CODPSA"))," ") + cCodPad)) 
				cNivel := BR8->BR8_NIVEL 
			Else
				cLog += "Procedimento : " + cCodPsa + " da Especialidade: " + cCodEsp + " nใo encontrado" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procedimento : " + cCodPsa + " da Especialidade: " + cCodEsp + " nใo encontrado") , 0, 0, {})
				lErro := .T.
			EndIf
		
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValida se jแ existem cadastrados os dados vindos do XMLณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			If BBN->(MsSeek(xFilial("BBN") + cCodigo + cCodInt + cCodLoc + cCodEsp + cCodPad + PADR(cCodPsa,Len(CriaVar("BBN_CODPSA"))," ") + cNivel))   
				cLog += "Procedimento nใo autorizado: " + cCodPsa + " da Especialidade: " + cCodEsp + " jแ existe cadastrado" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procedimento nใo autorizado: " + cCodPsa + " da Especialidade: " + cCodEsp + " jแ existe cadastrado") , 0, 0, {})
				lErro := .T.
			EndIf
					
		  If !lErro				  	 				
				cLog += "Inserindo procedimento nใo autorizado: " + cCodPsa + " da Especialidade: " + cCodEsp + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Inserindo procedimento nใo autorizado: " + cCodPsa + " da Especialidade: " + cCodEsp) , 0, 0, {})			 
				
				/*BEGINDOC
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณRealizando a persist๊ncia dos dadosณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				ENDDOC*/
  				RecLock("BBN",.T.)
				BBN->BBN_FILIAL := xFilial("BBN")
				BBN->BBN_CODIGO := cCodigo
				BBN->BBN_CODESP := cCodEsp
				BBN->BBN_CODLOC := cCodLoc
				BBN->BBN_CODINT := cCodInt
        		BBN->BBN_CODPAD := cCodPad 
        		BBN->BBN_CODPSA	:= cCodPsa 
				BBN->BBN_NIVEL 	:= cNivel 
				BBN->BBN_CDNV01 := SUBSTR(cCodPsa,1,4)
				BBN->BBN_CDNV02 := SUBSTR(cCodPsa,1,2)
				BBN->(MsUnlock())  
				cLog += "Procedimento nใo autorizado" + cCodPsa + " da Especialidade: " + cCodEsp + " inserido com sucesso!" + CRLF
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procedimento nใo autorizado" + cCodPsa + " da Especialidade: " + cCodEsp + " inserido com sucesso!") , 0, 0, {})
			Else
				DISARMTRANSACTION() 
			EndIf			
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMesmo que nใo atenda a integridade dos dados grava a transa็ใo para o usuแrio ter a visualiza็ใo do Logณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			GrvTran(Lower(cNoArq),"create","PN")			
		ElseIf nOpc == 4 //Altera็ใo			
			/*BEGINDOC
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณNใo ้ possํvel realizar altera็ใo nos procedimentos nใo autorizados,   ณ
			//ณlogo, se for gerado um arquivo com mensagem update pelo GRC, serแ 		  ณ
			//ณfeito a inclusใo do registro caso o mesmo nใo exista jแ cadastrado     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/       			
			BR8->(MsSeek(xFilial("BR8") + cCodPsa + cCodPad))			
			If !BBN->(MsSeek(xFilial("BBN") + cCodigo + cCodInt + cCodLoc + cCodEsp + cCodPad + cCodPsa + BR8->BR8_NIVEL))
				LerProcNAu(cNoArq,3)                                                                                      
			EndIf	
		ElseIf nOpc == 5 //Exclusใo
			If !lErro				
				cLog += "Procurando o procedimento " + cCodPsa + " da especialidade " + cCodEsp + " para exclusใo..." + CRLF	
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("Procurando o procedimento " + cCodPsa + " da especialidade " + cCodEsp + " para exclusใo...") , 0, 0, {})			  
			
				BR8->(MsSeek(xFilial("BR8") + cCodPsa + cCodPad))			
				If BBN->(MsSeek(xFilial("BBN") + cCodigo + cCodInt + cCodLoc + cCodEsp + cCodPad + cCodPsa + BR8->BR8_NIVEL))
					RecLock("BBN",.F.)						
					BBN->(DbDelete())								
						BBN->(MsUnlock())  
					cLog += "Procedimento nใo autorizado " + cCodEsp + " da Especialidade: " + cCodEsp + " excluํdo com sucesso!" + CRLF
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Procedimento nใo autorizado " + cCodEsp + " da Especialidade: " + cCodEsp + " excluํdo com sucesso!" , 0, 0, {})
				Else 
					cLog += "Erro: Procedimento com c๓digo " + cCodPsa + " da especialidade " + cCodEsp + ;
									" nใo encontrada para exclusใo." + CRLF	    
									
					FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Erro: Procedimento com c๓digo " + cCodPsa + " da especialidade " + cCodEsp + ;
									" nใo encontrada para exclusใo." , 0, 0, {})				
						DISARMTRANSACTION()	 
				EndIf 					
				GrvTran(Lower(cNoArq),"remove","PN")														
			Else
				DISARMTRANSACTION()	 	
			EndIf	
		EndIf //Fim condi็ใo de verifica็ใo do nOpc			
	Else
 		cLog += "Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema."
					  
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Nใo foi possํvel interpretar o arquivo XML." + Lower(cNoArq) + CRLF +;
					  "Verifique se as informa็๕es estใo no formato adequado conforme Schema." , 0, 0, {})			  			  
		Return			  
	EndIf
	If !lErro
		ControlInt("BBN",1,xFilial("BBN") + BBN->BBN_CODIGO + BBN->BBN_CODINT +;
											 BBN->BBN_CODLOC + BBN->BBN_CODESP + BBN->BBN_CODPAD + BBN->BBN_CODPSA +;
						 				 	 BBN->BBN_NIVEL,"S",STR(nOpc)) 										 
	EndIf						 				 	 
	BR8->(DbCloseArea()) 
	BBN->(DbCloseArea()) 
	__CopyFile( DIRENT + Lower(cNoArq), DIRSAIDA + Lower(cNoArq) )
	FErase(DIRENT + Lower(cNoArq))//apaga o arquivo de origem	 
RECOVER
	GrvTran(cNoArq,IIF(Empty(cAcao),"Erro",cAcao),"PN")		
END SEQUENCE		  	  		 
ErrorBlock(oError)	 	 
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetSA2Cod บAutor  ณMicrosiga           บ Data ณ  02/21/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna c๓digo SA2                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetSA2Cod()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca parametros para codigo e loja do fornecedor    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cA2CD := alltrim(GetNewPar("MV_PLSA2CD",""))
cA2LJ := alltrim(GetNewPar("MV_PLSA2LJ",""))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica como determinar codigo e loja do fornecedor ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If  ! empty(cA2CD)
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Executa sintaxe para codigo e loja do fornecedor conforme ณ
    //ณ conteudo dos parametros                                   ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    cCodFor := &(cA2CD)
    cLojFor := &(cA2LJ)
Else    
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Monta codigo e loja conforme SX3 - tamanho e              ณ
    //ณ inicializador padrao                                      ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    cCodFor := CriaVar("A2_COD")
    cLojFor := CriaVar("A2_LOJA")
    nTamCod := posicione("SX3",2,"A2_COD   ","X3_TAMANHO")
    nTamLoj := posicione("SX3",2,"A2_LOJA  ","X3_TAMANHO")
    If  empty(cLojFor)
        cLojFor := strzero(1,nTamLoj)
    Endif
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Caso codigo nao tenha inicializador padrao,               ณ
    //ณ busca proximo sequencial                                  ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If  empty(cCodFor)
        SA2->(dbSetorder(1))
        SA2->(dbGobottom())
        SA2->(dbSkip(-1))    // ??? falta tratar compartilhado/exclusivo
        If  SA2->(Eof()) .or. (SA2->(RecCount()) == 0)
	        cCodFor := StrZero(1,nTamCod)
        Else
	        cCodFor := StrZero(Val(SA2->A2_COD)+1,nTamCod)
        Endif         
        While .T.
	        If  SA2->(MsSeek(xFilial("SA2")+cCodFor+cLojFor))
		        cCodFor := StrZero(Val(cCodFor)+1,nTamCod)
       		    Loop
	        Else
		        Exit
    	    Endif   
        Enddo
    Endif    
Endif                                                                           
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fim da funcao                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return({cCodFor,cLojFor})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvSA2    บAutor  ณMicrosiga           บ Data ณ  02/14/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrvSA2(nOpc,aDados)
Local LNovSA2 := .T.
LOCAL lEspelhar := GetNewPar("MV_PLSCFAU","1") == "1"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Espelhamento BAU X SA2...                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 3
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o fornecedor ja existe                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lEspelhar
		SA2->(DBSetOrder(3))
		lNovSA2 := (SA2->(MsSeek(xFilial("SA2") + aDados[1]/*cgccpf*/)))		   
	Else
	   lNovSA2 := .T.
	Endif
	
	If lEspelhar
   If  ! Empty(aDados[2])
	   SA2->(DbSetOrder(1))
	   lNovSA2 := (SA2->(MsSeek(xFilial("SA2")+M->aDados[2]/*CODSA2*/+M->aDados[3]/*LOJSA2*/)) .And. AllTrim(SA2->A2_CGC) == aDados[1]/*CGC*/)
   Else
	   SA2->(DBSetOrder(3))
	   lNovSA2 := (SA2->(MsSeek(xFilial("SA2")+ aDados[1])))
   Endif
Else
   lNovSA2 := .T.
Endif         
	
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se deve criar fornecedor                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  ! LNovSA2
		BBL->(DbSetOrder(2))
		If BBL->(MsSeek(xFilial("BBL")+"PLSA360   "+"BAU"+"SA2"))
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Determina codigo e loja do fornecedor                ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aCodSA2 := GetSA2Cod()
			cCodSa2 := aCodSA2[1]
			cLojSa2 := aCodSA2[2]
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Caso o codigo/loja determinado ja exista,            ณ
			//ณ exibe mensagem e nao inclui o fornecedor             ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SA2->(dbSetOrder(1))
			If  SA2->(MsSeek(xFilial("SA2")+aDados[2]+aDados[3]))
				cLog += "O fornecedor nao pode ser criado de forma automatica. Verifique"   // ??? colocar msg no padrao de help //STR0018
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemtoAnsi("O fornecedor nao pode ser criado de forma automatica. Verifique") , 0, 0, {})
			Else
				SA2->(RecLock("SA2",.T.))
				SA2->A2_FILIAL := xFilial("SA2")
				SA2->A2_COD    := cCodSA2
				SA2->A2_LOJA   := cLojSA2
				SA2->A2_NOME	 := aDados[4]
				SA2->A2_NREDUZ := aDados[5]
				BAU->BAU_CODSA2  := cCodSA2
				BAU->BAU_LOJSA2  := cLojSA2
				PlsSinc("PLSA360","BAU","SA2")
				SA2->(MsUnLock())
			Endif
		Else
			If GetNewPar("MV_PLSMSGS","1") == "1"
  			   cLog += "Arquivo de sincronismo entre BAU x SA2 nao esta integro. Verifique!" //STR0019
  			   FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemtoAnsi("Arquivo de sincronismo entre BAU x SA2 nao esta integro. Verifique!") , 0, 0, {})
  		Endif   
		Endif
	Endif
ElseIf nOpc == 4
	SA2->(DbSetOrder(1))
	If SA2->(MsSeek(xFilial("SA2")+aDados[2]+aDados[3]))  .And. lEspelhar
		BBL->(DbSetOrder(2))
		If BBL->(MsSeek(xFilial("BBL")+"PLSA360"+"BAU"+"SA2"))
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ CPF do SA2 igual ao do BAU espelha dados...          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			If AllTrim(SA2->A2_CGC) == AllTrim(aDados[1])
				SA2->(RecLock("SA2",.F.))
				PlsSinc("PLSA360","BAU","SA2")
				SA2->(MsUnlock())
			Endif
		Else
			If GetNewPar("MV_PLSMSGS","1") == "1"
			   MsgAlert(OemtoAnsi("Arquivo de sincronismo entre BAU x SA2 nao esta integro. Verifique!")) //STR0019
			Endif   
		Endif			
	Endif
Endif		
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvHisBlo บAutor  ณYves 		           บ Data ณ  01/25/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsแvel por gravar hist๓rico de bloq./desbloq.  บฑฑ
ฑฑบ          ณ de RDA                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrvHisBlo(nTpBlo,cMot,cCodRDA,cObs)
If !BC4->(Used())
	DbSelectArea("BC4")
EndIf	
BC4->(DbSetOrder(1))
RecLock("BC4",.T.)	
BC4->BC4_FILIAL := xFilial("BC4")
BC4->BC4_CODCRE := cCodRDA
BC4->BC4_TIPO	  := AllTrim(STR(nTpBlo))
BC4->BC4_DATA		:= Date()
BC4->BC4_HORA		:= SUBSTR(Time(),1,2) + SUBSTR(Time(),4,2)
BC4->BC4_MOTBLO := cMot
BC4->BC4_OBS 		:= cObs
BC4->BC4_USUOPE	:=  UsrFullName(RetCodUsr())
BC4->(MsUnlock())	
cLog += "Hist๓rico de bloqueio/desbloqueio gravado com sucesso!" + CRLF
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Hist๓rico de bloqueio/desbloqueio gravado com sucesso!" + CRLF , 0, 0, {})
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณExisteTag บAutor  ณYves           บ Data ณ  01/26/12   			 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que verifica se existe a tag informada no arquivo XMLบฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParโmetrosณ oXml - Objeto Xml / cTag - nome da tag pp/ fazer verifica็ใoบฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExisteTag(oXml,cTag)
Local lRetorno
Local cXml := "" 
SAVE oXml XMLSTRING cXml  
lRetorno :=  IIF(At(cTag,cXml) > 0,.T.,.F.)
Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvTran บAutor  ณYves				           บ Data ณ  01/24/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina responsแvel por gravar a transa็ใo realizada.				บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrvTran(cNomeArq,cAcao,TpArq)
Local cConteudo := ""
Local	nHandle      
Local nCodtran := CriaVar("BIZ_COD",.T.)
cConteudo := Memoread(DIRENT + cNomeArq)

FClose(nHandle)
If !BIZ->(Used())
	DbSelectArea("BIZ")
EndIf	
BIZ->(DbSetOrder(1))
Reclock("BIZ", .T.)
BIZ->BIZ_FILIAL := xFilial("BIZ")
BIZ->BIZ_COD 		:= IIF(ValType(nCodTran) == "C",Val(nCodtran),nCodtran)
BIZ->BIZ_NOARQ 	:= Lower(cNomeArq)
BIZ->BIZ_ACAO 	:= cAcao	
BIZ->BIZ_TPARQ	:= TpArq 
BIZ->BIZ_DTTRAN := DTOC(Date())  
BIZ->BIZ_HRTRAN := Time()
BIZ->BIZ_CONTEU := cConteudo
BIZ->BIZ_TXLOG	:= OemToAnsi(cLog)
BIZ->BIZ_OWNER 	:= "GRC"
BIZ->BIZ_CARINI := "N"
BIZ->(MsUnlock())	  
ConfirmSX8()
BIZ->(DBCloseArea()) 		
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetB2BRDA บAutor  ณYves           		 บ Data ณ  02/28/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina responsแvel por fazer o de-para entre os c๓digos		บฑฑ
ฑฑบ          ณ gerados tanto pelo PLS como pelo GRC											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParโmetrosณ cCdB2B - C๓digo de-para/ cLogInt - Log de integra็ใo       บฑฑ
ฑฑบ					 ณ cAcao - Indica se ้ gera็ใo ou importa็ใo de arquivo    	  บฑฑ  	
ฑฑบ					 ณ cCodigo - C๓digo da RDA no PLS															ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GetB2BRDA(cCodigo,cCdB2B,cLogInt,cAcao,lErro)
Local cCdRda   := ""
Local bCondBAU := {}
If !BAU->(Used())
	DbSelectArea("BAU")
EndIf	
BAU->(DbSetOrder(1))

If cAcao == "I" //Importa็ใo
	bCondBAU := {|| BAU->BAU_FILIAL == xFilial("BAU") .And. AllTrim(BAU->BAU_B2B) == cCdB2B}
	BAU->(DbSetFilter(bCondBAU,""))	  
	BAU->(DbGoTop())
	If BAU->(EOF())//BAU->BAU_B2B != cCdB2B   
		cLogInt += "A RDA com c๓digo B2B " + cCodigo + " nใo existe." + CRLF
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("A RDA com c๓digo B2B " + cCodigo + " nใo existe.") , 0, 0, {})
		lErro := .T.
  	Else	
		cCdRda := BAU->BAU_CODIGO    		  
  	EndIf
ElseIf cAcao == "G"
	SET DELETED OFF  
	BAU->(DbSetOrder(1))
	If BAU->(MsSeek(xFilial("BAU") + cCodigo))
		If Empty(BAU->BAU_B2B)
			RecLock("BAU",.F.)
			BAU->BAU_B2B := "P" + cCodigo
			BAU->(MsUnLock())				
		EndIf              
		cCdRda := BAU->BAU_B2B
	EndIf
	SET DELETED ON
EndIf	
Return cCdRda

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetB2BLoc บAutor  ณYves      					 บ Data ณ  03/05/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina responsแvel por fazer o de-para entre os c๓digos		บฑฑ
ฑฑบ          ณ gerados tanto pelo PLS como pelo GRC											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParโmetrosณ cCdB2B - C๓digo de-para/ cLogInt - Log de integra็ใo       บฑฑ
ฑฑบ					 ณ cAcao - Indica se ้ gera็ใo ou importa็ใo de arquivo    	  บฑฑ  	
ฑฑบ					 ณ cCodigo - C๓d. da RDA no PLS/ cCodLoc- C๓d. do Local no PLSฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GetB2BLoc(cCodigo,cCdInt,cCdLocal,cCdB2B,cLogInt,cAcao,lErro)  
Local bCondBB8 := {}
Local cCodLoc  := ""
If cAcao == "I" //Importa็ใo
	bCondBB8 := {|| BB8->BB8_FILIAL == xFilial("BB8") .And. AllTrim(BB8->BB8_CODINT) == cCdInt .And. ;
									AllTrim(BB8->BB8_CODIGO) == cCodigo .And. AllTrim(BB8->BB8_B2B) == cCdB2B}
	BB8->(DbSetFilter(bCondBB8,""))	  
	BB8->(DbGoTop())
	
	If BB8->(EOF())//BB8->BB8_B2B != cCdB2B         	
		cLogInt += "O Local de Atendimento " + cCdB2B + " nใo existe." + CRLF
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', OemToAnsi("O Local de Atendimento " + cCdB2B + " nใo existe.") , 0, 0, {})
		lErro := .T.
  	Else	
		cCodLoc := BB8->BB8_CODLOC    		  
  	EndIf
ElseIf cAcao == "G"
	SET DELETED OFF                                                      
	bCondBB8 := {|| BB8->BB8_FILIAL == xFilial("BB8") .And. AllTrim(BB8->BB8_CODINT) == cCdInt .And. ;
									AllTrim(BB8->BB8_CODIGO) == cCodigo .And. AllTrim(BB8->BB8_CODLOC) == cCdLocal}
	BB8->(DbSetFilter(bCondBB8,""))	  
	BB8->(DbGoTop())
	If !BB8->(EOF())
		If Empty(BB8->BB8_B2B)
			RecLock("BB8",.F.)
			BB8->BB8_B2B := "P" + cCdLocal
			BB8->(MsUnLock())				
		EndIf              
		cCodLoc := BB8->BB8_B2B
	EndIf
	SET DELETED ON	
EndIf	
Return cCodLoc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณControlInt บAutor  ณYves		           บ Data ณ  03/05/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina responsแvel por realizar o controle das manuten็๕es บฑฑ
ฑฑบ          ณ realizadas nos registros                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบParametrosณ cAlias - Arquivo ou Tabela / nOrdem - Ordem do อndice 	    บฑฑ
ฑฑบ          ณ cChave - Valor utilizado para busca / cItegrado - Indica seบฑฑ
ฑฑบ					 ณ o registro estแ integrado	/ cOpc - nบ opera็ใo(3,4 ou 5)	บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ControlInt(cAlias,nOrdem,cChave,cIntegrado,cOpc) 
Private cTab := cAlias  
Private aArea := &(cAlias)->(GetArea())

SET DATE FORMAT TO "DD/MM/YYYY"
SET DELETED OFF
If !(&(cAlias))->(Used())
	DbSelectArea(cAlias)
EndIf	
&(cAlias)->(DbSetOrder(nOrdem))
If &(cAlias)->(DbSeek(cChave)) 
	If AllTrim(cOpc) == "5"  
		If cIntegrado == "N"
			RecLock(cAlias,.F.)         
			&(cAlias + "_AOINT") := cIntegrado
			&(cAlias + "_ACAO" ) := AllTrim(cOpc)
			&(cAlias + "_DTINT") := DTOC(Date()) + " " + Time()
		    &(cAlias)->(MsUnlock())
		Else
			While !&(cAlias)->(EOF())
			cAoInt := (cAlias + "_AOINT")
			                                                  
			  If AllTrim((cTab)-> &cAoInt) == "N" 
					RecLock(cAlias,.F.)  
					&(cAlias + "_AOINT") := cIntegrado
					&(cAlias + "_ACAO" ) := AllTrim(cOpc)
					&(cAlias + "_DTINT") := DTOC(Date()) + " " + Time()
				    &(cAlias)->(MsUnlock())
			  EndIf 
			  &(cAlias)->(DBSKIP())
			EndDo 
		EndIf	
	Else
		SET DELETED ON
		If !(&(cAlias))->(Used())
			DbSelectArea(cAlias)
   		EndIf	
		&(cAlias)->(DbSetOrder(nOrdem))
		If &(cAlias)->(DbSeek(cChave))
				RecLock(cAlias,.F.)  
	   			&(cAlias + "_AOINT") := cIntegrado
				&(cAlias + "_ACAO" ) := AllTrim(cOpc)
	   			&(cAlias + "_DTINT") := DTOC(Date()) + " " + Time()
	   			&(cAlias)->(MsUnlock()) 
	   	EndIF
	EndIf    
EndIf          
SET DELETED ON 
RestArea(aArea)  
Return Nil	


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ PLSA365Del ณ Autor ณ Yves                  ณ Data ณ 05/03/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Validacao de exclusao de registro na RDA, rotina copiada do  ณฑฑ
ฑฑณ          ณ programa PLSA365.PRW																					ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PLSA365Del(nOpc,cOpc,cCdRda,cCdOpe,cLcAte,cCdEsp)

Local aChaves := {}

If  nOpc <> 4
	Return .T.
Endif

// Angelo - 09/11/2004
// Nao vai ocorrer cOpc == "O", pois as linhas foram comentadas na rotina chamadora
// cOpc == "O" nao foi excluido em funcao de uma possivel necessidade no futuro

If cOpc == "O"
	aadd(aChaves,{"BHU","BHU_CODIGO",cCdRda,"BHU_CODINT",cCdOpe})
	aadd(aChaves,{"BY5","BY5_CODIGO",cCdRda,"BY5_CODINT",cCdOpe})
	aadd(aChaves,{"BY6","BY6_CODIGO",cCdRda,"BY6_CODINT",cCdOpe})	
	aadd(aChaves,{"BB8","BB8_CODIGO",cCdRda,"BB8_CODINT",cCdOpe})
	aadd(aChaves,{"BYZ","BYZ_CODIGO",cCdRda,"BYZ_CODINT",cCdOpe})
Endif

If cOpc $ "O,L"	
	aadd(aChaves,{"BPI","BPI_CODIGO",cCdRda,"BPI_CODINT",cCdOpe,"BPI_CODLOC",cLcAte})
	aadd(aChaves,{"BZA","BZA_CODIGO",cCdRda,"BZA_CODINT",cCdOpe,"BZA_CODLOC",cLcAte})
	aadd(aChaves,{"BCK","BCK_CODIGO",cCdRda,"BCK_CODINT",cCdOpe,"BCK_CODLOC",cLcAte})
	aadd(aChaves,{"BIN","BIN_CODIGO",cCdRda,"BIN_CODINT",cCdOpe,"BIN_CODLOC",cLcAte})
	aadd(aChaves,{"BSO","BSO_CODIGO",cCdRda,"BSO_CODINT",cCdOpe,"BSO_CODLOC",cLcAte})
	aadd(aChaves,{"BD6","BD6_CODRDA",cCdRda,"BD6_OPERDA",cCdOpe,"BD6_CODLOC",cLcAte})
	
	If PLSALIASEX("B24")
		aadd(aChaves,{"B24","B24_CODIGO",cCdRda,"B24_CODINT",cCdOpe,"B24_CODLOC",cLcAte})	
	Endif
	If PLSALIASEX("B58")
		aadd(aChaves,{"B58","B58_CODIGO",cCdRda,"B58_CODINT",cCdOpe,"B58_CODLOC",cLcAte})	
	Endif
Endif

If cOpc $ "O,L,E"	
	aadd(aChaves,{"BC0","BC0_CODIGO",cCdRda,"BC0_CODINT",cCdOpe,"BC0_CODLOC",cLcAte,"BC0_CODESP",cCdEsp})
	aadd(aChaves,{"BZB","BZB_CODIGO",cCdRda,"BZB_CODINT",cCdOpe,"BZB_CODLOC",cLcAte,"BZB_CODESP",cCdEsp})              
	aadd(aChaves,{"BDN","BDN_CODIGO",cCdRda,"BDN_CODINT",cCdOpe,"BDN_CODLOC",cLcAte,"BDN_CODESP",cCdEsp})
 	aadd(aChaves,{"BE6","BE6_CODIGO",cCdRda,"BE6_CODINT",cCdOpe,"BE6_CODLOC",cLcAte,"BE6_CODESP",cCdEsp})
	aadd(aChaves,{"BBG","BBG_CODIGO",cCdRda,"BBG_CODINT",cCdOpe,"BBG_CODLOC",cLcAte,"BBG_CODESP",cCdEsp})
	aadd(aChaves,{"BBI","BBI_CODIGO",cCdRda,"BBI_CODINT",cCdOpe,"BBI_CODLOC",cLcAte,"BBI_CODESP",cCdEsp})
	aadd(aChaves,{"BE9","BE9_CODIGO",cCdRda,"BE9_CODINT",cCdOpe,"BE9_CODLOC",cLcAte,"BE9_CODESP",cCdEsp})
	aadd(aChaves,{"BBK","BBK_CODIGO",cCdRda,"BBK_CODINT",cCdOpe,"BBK_CODLOC",cLcAte,"BBK_CODESP",cCdEsp})
	aadd(aChaves,{"BBN","BBN_CODIGO",cCdRda,"BBN_CODINT",cCdOpe,"BBN_CODLOC",cLcAte,"BBN_CODESP",cCdEsp})
	aadd(aChaves,{"BD6","BD6_CODRDA",cCdRda,"BD6_OPERDA",cCdOpe,"BD6_CODLOC",cLcAte,"BD6_CODESP",cCdEsp})
Endif

lRet := PLSCHKDEL(aChaves)

Return lRet

Static Function ErroInt(oError)
cLog += oError:Description
BREAK
Return Nil