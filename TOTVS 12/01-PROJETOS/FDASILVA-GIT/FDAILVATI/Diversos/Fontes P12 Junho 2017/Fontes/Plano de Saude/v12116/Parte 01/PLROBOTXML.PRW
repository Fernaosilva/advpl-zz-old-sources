#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "FOLDER.CH"

/*
Sugestão de INI

[ONSTART]
JOBS=XML_ROTBOT
REfreshRate=600 ;; a cada 600 segundos o protheus verifica se os jobs estão no ar. é recomendavel a cada 10 minutos

[XML_ROTBOT]
Environment=PRODUCAO
main=XmlRoute

*/
 
                                                         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³XmlRoute  ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/    
Function XmlRoute

Local nH		:= 0
Local nI 		:= 1 
Local nJ		:= 1
Local nCont 	:= 0        
Local nTry 		:= 1
LOCAL nkJS 		:= 0 
LOCAL aJbs 		:= {}
Local aSlvArq 	:= {} 
LOCAL aFilesImp := {}
LOCAL aFilReal  := {}
LOCAL lProcess  := .T.
LOCAL lImport	:= .T.
LOCAL lJob 		:= .T.
LOCAL cDirRaiz 	:= ""
LOCAL cDirUpload:= ""
LOCAL cDirBkp 	:= "" 	
LOCAL cEmpPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "EMPROBOXML", "", GetADV97() )))//'99'
LOCAL cFilPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "FILROBOXML", "", GetADV97() )))//'01'
rpcSetType(3)    
RpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )

 
// Monta semáforo para não chamar mais que um robo, nao foi possivel inciar o PLSABRESEM pois ele fica em loop infinito... nesse caso aqui depois de 10 tentativas eu derrubo ele..
While nCont <= 10
	nH := fcreate('XMLFROUTE.SMF')
	If nH == -1
		nCont++
		Sleep(100)
		Loop
	EndIf
	Exit
EndDo

If nH == -1
	conout("*****************************************")
	conout("Robo de importação/processamento XML ja esta iniciado em outra Thread e nao sera iniciado novamente.")
	conout("*****************************************")
	RETURN
endif
conout("Robo de importação/validacao XML iniciado com sucesso!!")


	If !p973cest()    
	     return
	Endif      
	      
	cDirRaiz 	:= PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
	cDirUpload  := PLSMUDSIS( cDirRaiz+"UPLOAD\")
	cDirBkp 	:= PLSMUDSIS( cDirRaiz+"UPLOAD\BACKUP\") 	
    		
	aFilesProc  := Directory(cDirUpload+"\*.xml") //pego os arquivos a serem validados, e coloco o processo para durmir
	sleep(5000)	
	aFiles2     := Directory(cDirUpload+"\*.xml") //pego os arquivos a serem validados, e vou comparar com o anterior
    
	For nI:=1 to Len(aFiles2)
 		//se o arquivo é igual e o tamanho eh igual eu processo ele, pois isso significa que o arquivo ja foi submetido 
 		//Daher - LEMBRANDO QUE ESTOU FAZENDO ASSIM POIS EXISTE UMA LIMITACAO NO PROTHEUS QUE QUANDO VC SUBMETE VIA PORTAL O ARQUIVO ELE NAO SOLTA O ARQUIVO
 		//ELE FICA PRESO ATE O MOMENTO QUE O WS CAI, POR ISSO QUE A FORMA DE ABRIR O ARQUIVO EXCLUSIVO NAO FUNCIONA...
 		If (nJ := Ascan(aFilesProc,{|x| x[1] == aFiles2[nI][1] .and. x[2] == aFiles2[nI][2] .and. x[3] == aFiles2[nI][3] .and. x[4] == aFiles2[nI][4] .and. x[5] == aFiles2[nI][5] })) > 0
 	    	aadd(aFilReal,aFilesProc[nJ])
 	   	Endif
 	   	
    Next
    
    aFilesProc := aClone(aFilReal)
    For nI:=1 to Len(aFilesProc)   //significa que o arquivo ja foi processado
    	If File(cDirBkp+aFilesProc[nI][1])  
    		//se o arquivo esta na caixa de backup e nao esta na BXX significa que o prestador deletou ele via portal entao eu deleto ele da caixa de backup
    		cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
			cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
			cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
			cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
			cSql += " and D_E_L_E_T_ = ' ' "  
			PlsQuery(cSql,"TTrbBXX")
    		
    		If TTrbBXX->(Eof()) .or. TTrbBXX->REC == 0
    			Erase(cDirBkp+aFilesProc[nI][1])
    		Else	
    			Erase(cDirUpload+aFilesProc[nI][1])//tento apagar o arquivo... uma hora eu vou conseguir apaga-lo...
	    		aFilesProc[nI][1] := ""
    		Endif
    		TTrbBXX->(DbCloseArea())
    	Endif
    Next    

	If lProcess

		For nI:=1 To Len(aFilesProc)
			If Empty(aFilesProc[nI][1])
			     loop
			Endif

			cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
			cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
			cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
			cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
			cSql += " and BXX_STATUS = '0' "//enviado
			cSql += " and BXX_TPNFS  = '1' "
			cSql += " and D_E_L_E_T_ = ' ' "  
			PlsQuery(cSql,"TrbBXX")
			
			If !TrbBXX->(Eof()) .and. !Empty(TrbBXX->REC)
                                      
    			aJbs 	:= {}
				nRecBxx := TrbBXX->REC
    			BXX->(DbGoTo(nRecBXX))
    			
    			cCodRDA := BXX->BXX_CODRDA
                cFilesU := aFilesProc[nI][1]   		    			
         		
         		aadd(aJbs,{nRecBxx,cCodRDA,cDirUpload,cFilesU,cDirBkp})
				plrrjob(aJbs)
				
			Else

				cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
				cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
				cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
				cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
				cSql += " and BXX_STATUS <> '0' "
				cSql += " and D_E_L_E_T_ = ' ' "  
				PlsQuery(cSql,"Tr2BXX")

				If !Tr2BXX->(Eof()) .and. !Empty(Tr2BXX->(REC)) .and. File(cDirUpload+aFilesProc[nI][1]) 
					nHIn := 0
					If !File(cDirBkp+aFilesProc[nI][1])  
						__CopyFile( cDirUpload+aFilesProc[nI][1] , cDirBkp+aFilesProc[nI][1] ) 
					Endif
					//garanto que o arquivo ja esta lá na pasta de bkp
					For nTry := 1 to 5
						nHIn := fopen(cDirBkp+aFilesProc[nI][1],FO_READ + FO_EXCLUSIVE)
						If nHIn <> -1
							EXIT
						Endif
						sleep(100)
					Next
					
					If nHIn > 0
						fClose(nHIn)
						Erase(cDirUpload+aFilesProc[nI][1])
						conout("PLROBOTXML -> arquivo ja processado ["+aFilesProc[nI][1]+"], efetuando a exclusao fisica do xml do servidor....")
					Endif                                                                                                                        
					
				Elseif File(cDirUpload+aFilesProc[nI][1]) //arquivo esta na pastinha e nao esta no BXX, é porque alguem jogou ele lá... eu deleto ele...
					nHIn := 0
					If !File(cDirBkp+aFilesProc[nI][1])  
						__CopyFile( cDirUpload+aFilesProc[nI][1] , cDirBkp+aFilesProc[nI][1] ) 
					Endif
					//garanto que o arquivo ja esta lá na pasta de bkp
					For nTry := 1 to 5
						nHIn := fopen(cDirBkp+aFilesProc[nI][1],FO_READ + FO_EXCLUSIVE)
						If nHIn <> -1
							EXIT
						Endif
						sleep(100)
					Next
					
					If nHIn > 0
						fClose(nHIn)
						Erase(cDirUpload+aFilesProc[nI][1])
						conout("PLROBOTXML -> arquivo na pasta de upload, sem estar no BXX, ["+aFilesProc[nI][1]+"], efetuando a exclusao fisica do xml do servidor....")
					Endif
					
				Endif       
				Tr2BXX->(DbCloseArea())	
				
			Endif
			TrbBXX->(DbCloseArea())
			
		Next          
		
	Endif
	If lImport
	   //COLOCAR AQUI A REGRA PARA IMPORTACAO
	Endif
     	

fclose(nH) // Libera semáforo do Routeador

Return
      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³plrrjob   ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/    
function plrrjob(aJbs)
LOCAL nI   :=1   
LOCAL nTry := 1
LOCAL nHIn := 0
	
For nI:=1 to Len(aJbs)    
	nRecBXX		:= aJbs[nI][1]	
	cCodRDA     := aJbs[nI][2]
	cDirUpload	:= aJbs[nI][3]
	cFilesU		:= aJbs[nI][4]
	cDirBkp		:= aJbs[nI][5]
	                
	BXX->(DbGoTo(nRecBXX))
										
	aRet := {}

	nTotFile	:= 0
	nVlrTot		:= 0
	nTotEve		:= 0 
	nTotGui		:= 0 
	nCont		:= 0 
	nValTot		:= 0 
	cNomArq		:= ""    
	cMsg		:= ""
	cTipGui		:= "" 
	cLotGui		:= ""
	cTissVer		:= ""
	
	conout("ROBOT PROCESSANDO ARQUIVO ["+cDirUpload+cFilesU+"]") 

	aRet := PLSA973L(cDirUpload+cFilesU,cCodRda,.t.,.f.,@cTipGui,@cLotGui,@nTotEve,@nTotGui,@nValTot,BXX->BXX_SEQUEN,,@cTissVer)
				
	PLSMANBXX(cCodRDA,cFilesU,cTipGui,cLotGui,nTotEve,nTotGui,nValTot,K_Incluir,/*nRecno*/,/*lProcOk*/,aRet,,,,cTissVer)
	
	CNULL := PLSINALUP('PLROBOTXML', cCodRDA, .T., .F., cDirUpload+cFilesU,aRet) 
	 
	conout("ROBOT FINALIZANDO PROCESSAMENTO DE ARQUIVO ["+cDirUpload+cFilesU+"]")
	
	__CopyFile( cDirUpload+cFilesU , cDirBkp+cFilesU ) 
	
	//garanto que o arquivo ja esta lá na pasta de bkp
	For nTry := 1 to 5
		nHIn := fopen(cDirBkp+cFilesU,FO_READ + FO_EXCLUSIVE)
		If nHIn <> -1
			EXIT
		Endif
		sleep(100)
	Next
	
	If nHIn > 0
		fClose(nHIn)
		
		nHIn := fopen(cDirUpload+cFilesU)
		
		FClose(nHIn)
		If FERASE(cDirUpload+cFilesU) == -1
    		Conout('Arquivo não excluido da pasta'+cDirUpload+cFilesU)
  		Else
    		Conout('Arquivo excluido da pasta'+cDirUpload+cFilesU)
  		Endif
	Endif            
	
Next        

return    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³p973cest  ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
function p973cest() 
LOCAL nI	:= 1 
LOCAL lRet  := .T.  
LOCAL cDirRaiz := GetNewPar("MV_TISSDIR","\TISS\")      
LOCAL aDirs := {PLSMUDSIS( cDirRaiz ),;
				PLSMUDSIS( cDirRaiz+"CAIXAENTRADA\" ),;
				PLSMUDSIS( cDirRaiz+"SCHEMAS\" ),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\"),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\BACKUP\") ,;
				PLSMUDSIS( cDirRaiz+"LOG\" ),;
				PLSMUDSIS( cDirRaiz+"TEMP\" ),;
				PLSMUDSIS( cDirRaiz+"CAIXASAIDA\" ),;
				PLSMUDSIS( cDirRaiz+"PROCESSADOS\" ),;
				PLSMUDSIS( cDirRaiz+"NAOPROCESSADOS\" ),;
				PLSMUDSIS( cDirRaiz+"DOWNLOAD\"),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\MANUAL\")}

For nI:=1 to Len(aDirs)	                 
	If !ExistDir(aDirs[ni])
		If MakeDir( aDirs[ni] ) <> 0
			conout("Diretorio não encontrado e não foi possivel cria-lo ["+aDirs[ni]+")")
			lRet := .F.
		EndIf
	EndIf
Next
return lRet

