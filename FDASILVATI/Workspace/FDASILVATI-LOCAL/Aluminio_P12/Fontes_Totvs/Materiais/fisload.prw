/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FisLoad   ºAutor  ³Mary C. Hergert     º Data ³  04/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a chamada de funcoes que devem ser processas na entrada º±±
±±º          ³do modulo                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaFis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FisLoad()      

Local olProcess	:= NIL     
Local llProcess	:= .F.
Local nlCont		:= 0          
Local nlQtdReg	:= 0   
Local alArea		:= {}
Local alTabelas	:= {"CC2","CC4","CC5","CC6","CC8","CC9","CCA","CCB","CCC","CCD","CCH","CCK","CDO","CDY"}
Local cDirFiles	:= GetSrvProfString("Startpath","") + "arqsped\"
Local cArqBkp		:= ""         
                   
If cPaisLoc $ "PER"		
	CRIASED()
EndIf

If cPaisLoc $ "COL"
	CIIUCOL()
EndIf                    

If cPaisLoc == "BRA"  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o diretorio ARQSPED dentro da StartPath  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If ExistDir(AllTrim(cDirFiles)) 
		aArquivos := Directory(cDirFiles+"*.txt")
		//Se não houver arquivos TXT na pasta não roda o ImpSPEDFis
		If Len(aArquivos)==0
			llProcess := .F.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se as tabelas do ImpSped estão preenchidas         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			alArea 		:= GetArea()      
			llProcess	:= .F.
			For nlCont:=1 to Len(alTabelas)
				If AliasIndic(alTabelas[nlCont]) 
	            	dbSelectArea(alTabelas[nlCont]) 
					If (nlQtdReg := &(alTabelas[nlCont])->(LastRec()))==0
						llProcess := !llProcess
						Exit 			       
					EndIF
				EndIf 	
			Next nlCont 
			RestArea(alArea)        
		Endif		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o ImpSped          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If llProcess
			olProcess := MsNewProcess():New( {|| ImpSPEDFis(.F.,.F.,"",.F.,olProcess) } ,"Preparando ambiente do SPED FISCAL...","",.T.)
			olProcess:Activate()
			//Arquivos TXT renomeados - Backup apos atualização
			For nlCont:=1 to Len(aArquivos)
				cArqBkp := cDirFiles+Subs(aArquivos[nlCont,1],1,Len(aArquivos[nlCont,1])-1)+"_"			
				If File(cArqBkp)
					Ferase(cArqBkp)
				Endif			
				FReName(cDirFiles+aArquivos[nlCont,1],cArqBkp)				
			Next		
		EndIf
	Endif 
Endif

Return .T.





