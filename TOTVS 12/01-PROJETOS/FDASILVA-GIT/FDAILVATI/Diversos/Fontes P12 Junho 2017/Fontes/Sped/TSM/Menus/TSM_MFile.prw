#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH" 
           
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmMFile  บAutor  ณCesar A. Bianchi    บ Data ณ  11/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbre os arquivos originais do TSM gravados pelo SAP no dire-บฑฑ
ฑฑบ          ณtorio de destino, coleta o CNPJ e em seguida move o arquivo บฑฑ
ฑฑบ          ณpara o diretorio de destino de acordo com a parametrizacao  บฑฑ
ฑฑบ          ณdefinida no TotvsAppServer.Ini							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservac. ณO diretorio de destino deve estar explicito no AppServer.iniบฑฑ
ฑฑบ          ณatraves do parametro TSMDIRDEST0x=Path#CNPJ1,CNPJ2,CNP3	  บฑฑ
ฑฑบ          ณ(utilizar no maximo 10 CNPJs por linha, SOMENTE NUMEROS)	  บฑฑ 
ฑฑบ          ณExemplo: 													  บฑฑ 
ฑฑบ          ณ	TSMDIRDEST01=\arquivos\SAP_TSM01\#001002003000456 	  	  บฑฑ 
ฑฑบ          ณ	TSMDIRDEST02=\arquivos\SAP_TSM02\#001002003000478 	  	  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function TSMMFile()
Local nTime := TsmGetTime("TSMSleepMove")
Private aPaths	 := {}
Private cPathOri := ""
Private cPathRej := ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrepara o ambiente, coletando os diretorios de destinoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lAmbOk := TsmPrepIni()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia o JOBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
If lAmbOk
	While .T.
	    TsmMoveTxt()	//Move os arquivos TXT, de acordo com o CNPJ de origem (Versao 1.0)
   	    TsmMoveXml()	//Move os arquivos XML, de acordo com o CNPJ de origem (Versao 2.0)
   	    DelClassIntF()	//Limpa a M-RAM, excluindo os objetos instanciados que nao sao mais necessarios
		Sleep(nTime)
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmPrepIniบAutor  ณCesar A. Bianchi    บ Data ณ  11/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrepara a copia dos arquivos, identificando os diretorios deบฑฑ
ฑฑบ          ณdestino e criando os mesmos se necessario.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmPrepIni()
Local cIniFile 	:= ""
Local cBuffer	:= ""
Local cAuxVar	:= ""
Local cAuxPath	:= ""
Local cAuxCNPJ	:= ""
Local aDirAux	:= {}
Local nI		:= 0
Local nJ		:= 0
Local nPos		:= 0
Local lRet		:= .F.
Local nHndIni	:= 0
Local nTime 	:= TsmGetTime("TSMSleepMove")
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta qual eh o diretorio de origem dos arquivosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cPathOri := GetPvProfString(GetEnvServer(),"TSMDIRORI","",GetAdv97())
cPathOri += iif(substr(cPathOri,len(cPathOri),1)!="\","\","")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta qual eh o diretorio de arquivos rejeitadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cPathRej := GetPvProfString(GetEnvServer(),"TSMDIRREJ","",GetAdv97())
cPathRej += iif(substr(cPathOri,len(cPathOri),1)!="\","\","")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta qual eh o diretorio do arquivo AppServer.Iniณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*
cIniFile := alltrim(GetPvProfString(GetEnvServer(),"RootPath","",GetAdv97()))
cIniFile += iif(substr(cIniFile,len(cIniFile),1)=="\","bin\","\bin\")
cIniFile += "AppServer\"+ GetAdv97()
*/                          
cIniFile += "\bin\appserver\"+ GetAdv97()
If !Empty(cPathOri)                 
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLe o AppServer.ini, coleta todos os diretorios de destino e grava no array aPathsณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If FT_FUse(cIniFile) <> -1
		FT_FGoTop()
		While !FT_FEof()
			cAuxVar 	:= ""
			cAuxPath 	:= ""
			cAuxCNPJ 	:= ""
			cBuffer 	:= alltrim(FT_FReadLn())
			
			If SubStr(cBuffer,1,1) != ";" .and. upper(SubStr(cBuffer,1,10)) == "TSMDIRDEST"
				For nI := 1 to len(cBuffer)
					If substr(cBuffer,nI,1) != "="
						//Coleta o nome da variavel
						cAuxVar += substr(cBuffer,nI,1)
					Else
						nI ++
						While nI <= len(cBuffer)
							If substr(cBuffer,nI,1) != "#"
								//Coleta o Path
								cAuxPath +=	substr(cBuffer,nI,1)
							Else
							   	nI++
								While nI <= len(cBuffer)					
									//Coleta todos os CNPJs
									cAuxCNPJ += substr(cBuffer,nI,1)
									nI++							
								EndDo
							EndIf
							nI++
						EndDo					
					EndIf
				Next nI
			EndIf
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGuarda no array de diretorios destinoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			If !Empty(cAuxVar) .and. !Empty(cAuxPath) .and. !Empty(cAuxCNPJ)
				//Adiciona barra (\) ao final do paht
				cAuxPath := alltrim(cAuxPath)
				cAuxPath += iif(substr(cAuxPath,len(cAuxPath),1)!="\","\","")
				
				//Verifica se o diretorio ja foi adicionado antes (pode repetir o diretorio em outra linha)
				nPos := aScan(aPaths,{|x| alltrim(x[2]) == alltrim(cAuxPath)})
				If nPos > 0
					aPaths[nPos,3] += cAuxCNPJ
					lRet := .T.
				Else
				    aAdd(aPaths,{alltrim(cAuxVar),alltrim(cAuxPath),alltrim(cAuxCNPJ)})
   					lRet := .T.
				EndIf
			EndIf
			
			//Proxima Linha
			FT_FSkip()
		EndDo
		
		//Fecha o arquivo
		FT_FUse()
	Else
		Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBMVFILE: - ERRO: Falha ao abrir AppServer.ini para leitura dos diretorios de destino")
		lRet := .F.
	Endif
Else
	Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBMVFILE: - ERRO: Diretorio de origem dos arquivos do TSM nao foi descrito no AppServer.ini")
	lRet := .F.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se os diretorios de destino existem. Se nao existir, entao cria.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet .and. len(aPaths) > 0
	For nI := 1 to len(aPaths)
		If !ExistDir(aPaths[nI,2])
	   		If makeDir(aPaths[nI,2]) != 0
				Conout("[" + dtoc(DATE()) + " " + Time() + '] JOBMVFILE: - WARNING: Alguns diretorios de destino do TSM nใo foram criados com exito')	   		
				lRet := .F.
	   		Else
	   			Conout("[" + dtoc(DATE()) + " " + Time() + '] JOBMVFILE: - Criando diretorio de txt do TSM/Destino: ' + aPaths[nI,2] + " ... " )
	   		EndIf
		EndIf
	Next nI
	
	//Cria o diretorio de arquivos rejeitados se nao existir
	If !ExistDir(cPathRej)
   		If makeDir(cPathRej) != 0
			Conout("[" + dtoc(DATE()) + " - " + Time() + "] JOBMVFILE: - WARNING: Alguns diretorios de destino do TSM nใo foram criados com exito")	   	
			lRet := .F.
   		Else
   			Conout("[" + dtoc(DATE()) + " - " + Time() + "] JOBMVFILE: - Criando diretorio de txt do TSM/Destino: " + cPathRej + " ... " )
   		EndIf
	EndIf
EndIf

Sleep(nTime)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmMoveTxtบAutor  ณCesar A. Bianchi    บ Data ณ  09/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove os arquivos do TSM disponibilizados pelo SAP para um diบฑฑ
ฑฑบ          ณtorio especificado no AppServer.ini - Apenas TXT            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmMoveTxt()
Local aFiles  	:= {}
Local cBuffer 	:= ""
Local cCNPJ 	:= ""
Local nI 		:= 0 
Local nJ		:= 0
Local cPathDest := ""
Local cFileName	:= ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta todos os arquivos TXT existentes no diretorio de origemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aFiles := Directory(cPathOri + "*.txt")
//conout("JOBMVFILE: - Verificando a existencia de novos arquivos...")
If len(aFiles) > 0
	Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBMVFILE: - Processando novos arquivos...")
Else
	//Conout("JOBMVFILE: - Nada consta...")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre cada um dos arquivos, coleta o CNPJ e em seguida moveณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(aFiles)
	cPathDest := ""
	cBuffer	:= ""
	
	//Coleta o nome do arquivo sem a extensao
	For nJ := 1 to len(aFiles[nI,1])
		If substr(aFiles[nI,1],nJ,1) != "."
			cBuffer += substr(aFiles[nI,1],nJ,1)
		Else
			cFileName := cBuffer
			cBuffer := ""
		EndIf                                        
	Next nJ
	
	//Abre o arquivo de origem
	If FT_FUse(cPathOri+aFiles[nI,1]) <> -1
		FT_FGoTop()
		While !FT_FEof()
			cBuffer := FT_FReadLn()			
			If substr(cBuffer,1,3) == "01A"
				//Coleta o CNPJ
				cCNPJ := substr(cBuffer,42,14)
				Exit			
			EndIf
			FT_FSkip()
		EndDo
		FT_FUse()
		
		//Procura pelo diretorio de destino e em seguida move o arquivo
		TsmMoveArq(cPathOri,cFileName,".TXT",cCNPJ)
	Else
		conout("[" + dtoc(DATE()) + " " + Time() +'] TSMFILE: - WARNING: Falha na abertura do arquivo de origem: ' + cFileName+".TMP" )
	EndIf
Next nI

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmMoveXmlบAutor  ณCesar A. Bianchi    บ Data ณ  11/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove os arquivos do TSM disponibilizados pelo SAP para um diบฑฑ
ฑฑบ          ณtorio especificado no AppServer.ini - Apenas XML            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmMoveXml()
Local oFileXML	:= Nil
Local cError	:= ""
Local cWarning	:= ""
Local cBuffer	:= ""
Local cCNPJ		:= ""
Local nI,nJ		:= 0
Local nHdl		:= 0
Local nTam		:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta todos os arquivos TXT existentes no diretorio de origemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aFiles := Directory(cPathOri + "*.xml")

//conout("JOBMVFILE: - Verificando a existencia de novos arquivos...")
If len(aFiles) > 0
	Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBMVFILE: - Processando novos arquivos...")
Else
	//Conout("JOBMVFILE: - Nada consta...")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre cada um dos arquivos, coleta o CNPJ e em seguida moveณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(aFiles)
   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAbre o arquivo XML via FOpenณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nHdl := FOpen(cPathOri+aFiles[nI,1])		//Abre o arquivo (nao eh necessario tratamento de "tentativas" pois JOB passara novamente por este arquivo no futuro)
	nTam := Fseek(nHdl,0,FS_END)     			//Posiciona no final para obter o tamanho total do arquivo.
	Fseek(nHdl,0,FS_SET)						//Volta o ponteiro para o inicio do arquivo.
	FRead(nHdl,@cBuffer,nTam)					//Le o arquivo e joga na variavel cBuffer
	FClose(nHdl)								//Fecha o arquivo
			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIdentifica o tipo de NF (Normal, Cancelada ou Inutilizadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lCancel	:=	Upper(SubStr(cBuffer,1,8) )==Upper("<cancNFe")
	lInutil	:=	Upper(SubStr(cBuffer,1,8) )==Upper("<inutNFe")

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAbre o arquivo XML via Parser e coleta o CNPJ de acordo com o tipo de NFณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oFileXML := XmlParserFile(cPathOri+aFiles[nI,1], "_", @cError, @cWarning)
    If !lCancel .And. !lInutil
		cCNPJ := alltrim(oFileXML:_NFE:_INFNFE:_EMIT:_CNPJ:TEXT)
    Elseif lCancel
		cCNPJ := SubStr(oFileXML:_CANCNFE:_INFCANC:_CHNFE:TEXT,7,14)
    ElseIf lInutil
		cCNPJ := alltrim(oFileXML:_INUTNFE:_INFINUT:_CNPJ:TEXT)
	EndIf
    
	//Mata o objeto da memoria RAM (Evitar que o AppServer estoure tamanho mem)
	FreeObj(oFileXML)
    DelClassIntF()
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o nome do arquivo sem a extensaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cBuffer := ""
	For nJ := 1 to len(aFiles[nI,1])
		If substr(aFiles[nI,1],nJ,1) != "."
			cBuffer += substr(aFiles[nI,1],nJ,1)
		Else
			cFileName := cBuffer
			cBuffer := ""
		EndIf                                        
	Next nJ
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProcura pelo diretorio de destino e em seguida move o arquivoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TsmMoveArq(cPathOri,cFileName,".XML",cCNPJ)
    
Next nI

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmMoveArqบAutor  ณCesar A. Bianchi    บ Data ณ  12/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIdentifica qual o diretorio de destino de um arquivo de acorบฑฑ
ฑฑบ          ณdo com o CNPJ passado como parametro e move o mesmo para o  บฑฑ
ฑฑบ          ณdiretorio especificado. (TXT ou XML) 						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmMoveArq(cPathOri,cFileOri,cExtOri,cCNPJ)
Local nPos			:= 0
Local cPathDest		:= ""
Default cPathOri 	:= ""
Default cFileOri 	:= ""
Default cExtOri 	:= ""
Default cCNPJ 		:= ""

If !Empty(cPathOri) .and. !Empty(cFileOri) .and. !Empty(cExtOri) .and. !Empty(cCNPJ)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca o caminho de destinoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCNPJ)
		nPos := aScan(aPaths,{|x| cCNPJ $ alltrim(x[3])})
		If nPos > 0
			cPathDest := aPaths[nPos,2]	
			
		    //Verifica se o arquivo de destino ja existe. Se sim, entao destino sera a pasta rejeitados
		    If File(cPathDest+cFileOri+".TMP") .or. File(cPathDest+cFileOri+cExtOri)
				cPathDest := cPathRej
				conout("[" + dtoc(DATE()) + " " + Time() + "] TSMFILE: - WARNING: O Arquivo: " + cFileOri + " ja existe no diretorio destino")
				conout("[" + dtoc(DATE()) + " " + Time() + "] TSMFILE: - O Arquivo: " + cFileOri + " sera movido para a pasta rejeitados" )
		    EndIf		
		Else
			//Nao localizou o CNPJ dentro AppServer.Ini, entao move para a pasta rejeitados
			cPathDest := cPathRej
			conout("[" + dtoc(DATE()) + " " + Time() + '] TSMFILE: - WARNING: Nใo foi localizado diretorio de destino para o CNPJ: ' + alltrim(cCNPJ) )
			conout("[" + dtoc(DATE()) + " " + Time() + "] TSMFILE: - O Arquivo: " + cFileOri + cExtOri + " sera movido para a pasta rejeitados" )
		EndIf
	Else
		//Nao consta CNPJ no arquivo texto entao move para a pasta rejeitados
		cPathDest := cPathRej
		conout("[" + dtoc(DATE()) + " " + Time() + '] TSMFILE: - WARNING: Nใo foi localizado um CNPJ valido no arquivo: ' + cFileOri + cExtOri )
		conout("[" + dtoc(DATE()) + " " + Time() + "] TSMFILE: - O Arquivo: " + cFileOri + cExtOri + " sera movido para a pasta rejeitados ")
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMove o arquivo - ATENCAO: Enquanto nao terminar copia, o arquivo possui a extensao TMP, para evitar processamento da JOB do TSMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cPathDest)
		FRename(cPathOri+cFileOri+cExtOri,cPathOri+cFileOri+".TMP")     	//Renomeia o arquivo de origem para TMP
		//Sleep(200)                                                      	//Time enquanto renomeia origem
		_CopyFile(cPathOri+cFileOri+".TMP",cPathDest+cFileOri+".TMP")		//Copia para a pasta de destino
		//Sleep(200)														//Time enquanto copia para destino
		FRename(cPathDest+cFileOri+".TMP",cPathDest+cFileOri+cExtOri) 		//Renomeia arquivo de destino para (TXT ou XML)
		//Sleep(200)                                                       	//Time enquanto renomeia destino
		FErase(cPathOri+cFileOri+".TMP")                                	//Exclui o arquivo de origem
		//Sleep(200)														//Time enquanto exclui
		
		Conout("[" + dtoc(DATE()) + " " + Time() +'] TSMFILE: - O Arquivo ' + cFileOri + cExtOri + " foi movido para a pasta destino")
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmClean  บAutor  ณCesar A. Bianchi    บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a limpeza de arquivos desnecessarios de acordo com  บฑฑ
ฑฑบ          ณos "diretorios" e "extensoes" informados via parametro      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function TsmClean()
Local nTime 	:= TsmGetTime("TSMSleepClean")*60*1000 //Tempo deve ser escrito em horas
Local cFileOld	:= GetPvProfString(GetEnvServer(),"TsmDateFileOld","",GetAdv97())   
Private nFileOld := Iif(!Empty(cFileOld),val(cFileOld),1)
Private aDirs	:= {}
Private aExts	:= {}


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta quais sao os diretorios e extensoes serem consideradosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aExts := TsmGetExtC()
aDirs := TsmGetDirC()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia o JOBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
If len(aDirs) > 0 .and. len(aExts) > 0
	While .T.
	    TsmDelTmp()
		Sleep(nTime)
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmGetExtCบAutor  ณCesar A. Bianchi    บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com as extensoes de arquivos a serem excluiบฑฑ
ฑฑบ          ณdos pela JOB U_TsmClean                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmGetExtC()
Local aRet 	:= {}
Local cExts	:= ""
Local nI	:= 0
Local cAux	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta no appserver.ini o conteudo do parametro TsmDelTypeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cExts := GetPvProfString(GetEnvServer(),"TsmDelType","",GetAdv97())
If !Empty(cExts)
	For nI := 1 to len(cExts)
		If substr(cExts,nI,1) == ","
			aAdd(aRet,cAux)
			cAux := ""
		Else
			cAux += substr(cExts,nI,1)
		EndIf
	Next nI
	aAdd(aRet,cAux)	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se localizou algumณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If len(aRet) <= 0 
	    conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - ERRO: O conteudo do parametro 'TsmDelType' ้ vazio ou invalido " + GetEnvServer())
	EndIf	
Else
    conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - ERRO: O parametro 'TsmDelType' nao foi localizado no ambiente " + GetEnvServer())
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmGetDirCบAutor  ณCesar A. Bianchi    บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com os diretorios a serem limpos pela JOB  บฑฑ
ฑฑบ          ณU_TsmClean                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmGetDirC()
Local cIniFile 	:= ""
Local cAuxVar  	:= ""
Local cAuxPath 	:= ""
Local aRet		:= {}
Local nI		:= 1

/*
cIniFile := alltrim(GetPvProfString(GetEnvServer(),"RootPath","",GetAdv97()))
cIniFile += iif(substr(cIniFile,len(cIniFile),1)=="\","bin\","\bin\")
cIniFile += "AppServer\"+ GetAdv97()
*/
cIniFile += "\bin\appserver\"+ GetAdv97()
If !Empty(cIniFile)
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLe o AppServer.ini, coleta todos os diretorios de destino e grava no array aPathsณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If FT_FUse(cIniFile) <> -1
		FT_FGoTop()
		While !FT_FEof()
			cBuffer := alltrim(FT_FReadLn())
			
			If "TsmDirClean" $ cBuffer
				For nI := 1 to len(cBuffer)
					If substr(cBuffer,nI,1) != "="
						//Coleta o nome da variavel
						cAuxVar += substr(cBuffer,nI,1)
					Else
						nI ++
						While nI <= len(cBuffer)
							//Coleta o Path
							cAuxPath +=	substr(cBuffer,nI,1)
							nI++
						EndDo					
					EndIf
				Next nI
			EndIf
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGuarda no array de diretorios destinoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			If !Empty(cAuxVar) .and. !Empty(cAuxPath)
				//Adiciona barra (\) ao final do path
				cAuxPath := alltrim(cAuxPath)
				cAuxPath += iif(substr(cAuxPath,len(cAuxPath),1)!="\","\","")
				//Adiciona no array de retorno
				If aScan(aRet,alltrim(cAuxPath)) <= 0
					aAdd(aRet,alltrim(cAuxPath))
				EndIf
				cAuxPath := ""
			EndIf
			
			//Proxima Linha
			FT_FSkip()
		EndDo
		
		//Fecha o arquivo
		FT_FUse()
		
		If len(aRet) <= 0
			Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - ERRO: Nao localizados os parametros de diretorios para limpeza (TsmDirClean X)")
		EndIf		
	Else
		Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - ERRO: Falha ao abrir AppServer.ini para leitura dos diretorios de limpeza")
	Endif
Endif

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmDelTmp บAutor  ณCesar A. Bianchi    บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga os arquivos temporarios do TSM, definidos atraves dos บฑฑ
ฑฑบ          ณparametros TsmDirClean e TsmExtClean                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TsmDelTmp()
Local nI := 1
Local nJ := 1
Local nK := 1
Local aFiles := {}

Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - INFO: Iniciando a limpeza de arquivos temporarios ... ")
For nI := 1 to len(aDirs)
	For nJ := 1 to len(aExts)        
		
		//Retorna os arquivos do diretorio+extensao determinados
		aFiles := Directory(aDirs[nI] + "*." + aExts[nJ])
		For nK := 1 to len(aFiles)
			If aFiles[nK,3] <= (Date()-nFileOld) 	//Data - parametro de dias (TsmDateFileOld)
				If FErase(aDirs[nI]+aFiles[nK,1]) == -1
					Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - WARNING: Falha ao excluir o arquivo: " + aDirs[nI]+aFiles[nK,1] ) 				
				Else
					Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - INFO: Arquivo: " + aDirs[nI]+aFiles[nK,1] + " excluido com sucesso")
				EndIf
			EndIf
		Next nK
	Next nJ
Next nI
Conout("[" + dtoc(DATE()) + " " + Time() + "] JOBTsmClean: - INFO: Limpeza de arquivos temporarios finaliza! ")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTsmGetTimeบAutor  ณCesar A. Bianchi    บ Data ณ  22/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o intervalo de tempo entre os processamentos defini-บฑฑ
ฑฑบ          ณdo atraves do parametro "sleep" no ambiente em execucao no  บฑฑ
ฑฑบ          ณTotvsAppServer.ini										  บฑฑ
ฑฑบ          ณSe nao declarar o parametro, entao retorna default 500 (meioบฑฑ
ฑฑบ          ณsegundo)													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP10.12 - TSM                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function TsmGetTime(cIniParam)
Local nRet 		:= 0
Local cTempo	:= ""

cTempo := GetPvProfString(GetEnvServer(),cIniParam,"",GetAdv97())
nRet := iif(!Empty(cTempo),Val(cTempo),500)

Return nRet