#INCLUDE "PROTHEUS.CH"  
#INCLUDE "TBICONN.CH" 
#INCLUDE "FILEIO.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTSF_JOBPRTณ Autor ณAlberto Deviciente     ณ Data ณ31/05/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณJob de Importacao automatica do TXT para tabelas do Protheusณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ TSF (Totvs Sped Fiscal)                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function TSF_JOBPRT()
Local cIniFile 		:= GetAdv97()
Local nSleepJOB		:= Val(GetPvProfString("TSF_AUTO_PRT","TSFJOBSLEEP","60",cIniFile)) //Tempo em segundos de espera para verificar a existencia de novos arquivos para processar
Local nMaxJOBNoAr  	:= Val(GetPvProfString("TSF_AUTO_PRT","TSFMAXJOBNOAR","5",cIniFile))//Numero maximo de Job permitido para execucao simultanea
Local aArqEmExec 	:= {} //Controle de Arquivos/Jobs em processamento
Local nJobEmExec 	:= 0  //Para controlar o numero de Jobs que estao em atividade
Local nX 			:= 0
Local cDirAutoPr 	:= "\TSF_AUTOPRT\" 			//Diretorio principal onde ficam as pastas com os arquivos TXT
Local cDirLoad 	 	:= cDirAutoPr+"LOAD\" 		//Diretorio onde devem ser copiados os arquivos TXT a serem importados para o Protheus
Local cDirProces 	:= cDirAutoPr+"PROCESSING\"	//Diretorio para copiar os arquivos que estao em processamento de importacao
Local cDirLog 	 	:= cDirAutoPr+"LOG\"		//Diretorio para criar arquivos de LOG de processamento de cada arquivo
Local cDirImport 	:= cDirAutoPr+"IMPORTED\"	//Diretorio para copiar os arquivos que tiveram a Importacao concluida
Local cDirAborted 	:= cDirAutoPr+"ABORTED\"	//Diretorio para copiar os arquivos que tiveram a Importacao Abortadas.
Local aFiles 	 	:= {}
Local cArquivo  	:= ""
Local cArqOrig 	 	:= ""
Local cArqDest 	 	:= ""
Local cMsg 			:= ""

cMsg := "ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ  JOB TSF  ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ                                                                        ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ   JOB [TSF_JOBPRT] - Importacao de dados para o Protheus iniciada...   ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ                                                                        ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ    "+Padr("- Parametro TSFJOBSLEEP  : "+alltrim(str(nSleepJOB)),68) + "ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ    "+Padr("- Parametro TSFMAXJOBNOAR: "+alltrim(str(nMaxJOBNoAr)),68)+"ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑ                                                                        ฑฑฑ"+CHR(13)+CHR(10)
cMsg += "ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ"+CHR(13)+CHR(10)

conout(cMsg)

nSleepJOB := nSleepJOB*1000 //Transforma segundos em milisegundos

if !ExistDir(cDirAutoPr)
	if Makedir(cDirAutoPr) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirAutoPr)
		Return
	endif
endif

if !ExistDir(cDirLoad)
	if Makedir(cDirLoad) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirLoad)
		Return
	endif
endif

if !ExistDir(cDirProces)
	if Makedir(cDirProces) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirProces)
		Return
	endif
endif

if !ExistDir(cDirLog)
	if Makedir(cDirLog) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirLog)
		Return
	endif
endif

if !ExistDir(cDirImport)
	if Makedir(cDirImport) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirImport)
		Return
	endif
endif

if !ExistDir(cDirAborted)
	if Makedir(cDirImport) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirAborted)
		Return
	endif
endif

	//Elimina locks existentes (requisi็ใo)
	U_MyUnLock("TSFJOB")

while !KillApp()
	
	if len(aFiles) == 0
		aFiles := Directory(cDirLoad+"*.TXT")
	endif
	
	for nX:=1 to len(aFiles)
		
		//Verifica se o numero de JOBs em execucao ja esta no limite configurado
		while nJobEmExec == nMaxJOBNoAr
			
			sleep(nSleepJOB) //Aguarda um tempo para verificar se alguma JOB terminou o processamento de algum arquivo
			
			//Verifica se o processamento de algum arquivo foi finalizado para iniciar outra Job para processar outro arquivo
			VerProcArq(@aArqEmExec,@nJobEmExec,cDirImport,cDirAborted,cDirLoad)
		end
		
		cArquivo := aFiles[nX][1]
		cArqOrig := cDirLoad+cArquivo
		cArqDest := cDirProces+cArquivo
		
		//Executa a JOB para iniciar a importacao do arquivo TXT para o Protheus
		//Obs: Sempre trava um lock enquanto a JOB iniciada faz a abertura da empresa.
		While .T.
			If U_MyLock("TSFJOB")
				TSFStartJOB(cDirLog,cArquivo,cArqOrig,cArqDest,cDirImport,@aArqEmExec,@nJobEmExec)
				Exit
			Else
				Sleep(2000)
			EndIf
		EndDo	
		
	next nX
	
	aFiles := {}
	
	//Verifica se o processamento de algum arquivo foi finalizado para iniciar outra Job para processar outro arquivo
	VerProcArq(@aArqEmExec,@nJobEmExec,cDirImport,cDirAborted,cDirLoad)
	
	sleep(nSleepJOB) //Aguarda um tempo antes de verificar a existencia de novos arquivos a serem processados
end

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerProcArqบAutor  ณAlberto Deviciente  บ Data ณ 02/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o processamento de algum arquivo terminou para บฑฑ
ฑฑบ          ณsaber de pode iniciar nova JOB para processar outro arquivo.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSF (Totvs Sped Fiscal)                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerProcArq(aArqEmExec,nJobEmExec,cDirImport,cDirAborted,cDirLoad)
Local nInd 		:= 0
Local aDelAux 	:= {}
Local nPos 		:= 0                                                   

Default cDirAborted	:= ""
Default cDirLoad	:= ""

for nInd:=1 to len(aArqEmExec)
	cArqExec:= aArqEmExec[nInd]
	if File(cDirImport+aArqEmExec[nInd]) .Or. File(cDirAborted+aArqEmExec[nInd]) .Or. File(cDirLoad+aArqEmExec[nInd])
		aAdd(aDelAux,aArqEmExec[nInd])
	endif
next nInd

for nInd:=1 to len(aDelAux)
	nPos := ASCAN(aArqEmExec, aDelAux[nInd])
	aDel(aArqEmExec,nPos)
next nInd

aSize(aArqEmExec,len(aArqEmExec)-len(aDelAux))

nJobEmExec := len(aArqEmExec)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณTSFStartJOBบAutor  ณAlberto Deviciente  บ Data ณ 02/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inicia JOB para processar a importacao do arquivo TXT para บฑฑ
ฑฑบ          ณo Protheus.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSF (Totvs Sped Fiscal)                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TSFStartJOB(cDirLog,cArqv,cArqOrig,cArqDest,cDirImport,aArqEmExec,nJobEmExec)
Local lCopied := .F.

if !File(cArqOrig)
	Return
endif

lCopied := __CopyFile(cArqOrig, cArqDest)

if lCopied
	
	//Apaga o Arquivo TXT da pasta de Origem
	if FERASE(cArqOrig) == -1
		conout("Nao foi possivel excluir o arquivo: "+cArqOrig)
		Return
	endif
	
	//Executa funcao JOB do TSF
	StartJob("TSFExecJOB",GetEnvServer(),.F.,cDirLog,cArqv,cArqDest,cDirImport)
	aAdd( aArqEmExec, cArqv)
	nJobEmExec := len(aArqEmExec)

endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTSFExecJOBบAutor  ณAlberto Deviciente  บ Data ณ 07/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa JOB para processar a importacao do arquivo TXT paraบฑฑ
ฑฑบ          ณo Protheus.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSF (Totvs Sped Fiscal)                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TSFExecJOB(cDirLog,cArquivo,cArqProc,cDirImport)
Local lCopied 	 := .F.
Local cArqDestin := ""
Local cFileMsg 	 := CriaTrab(,.F.)+".MSG"
Local cFileLoad  := cArqProc
Local nPosPto 	 := 0
Local cFileLog   := ""
Local cTxtLog 	 := ""
Local cEmpSPED	 :=	""
Local cFilSPED	 :=	""

nPosPto := RAT(".",cArquivo)
cFileLog := SubStr(cArquivo,1,nPosPto-1) + "_LOADPRT.log"
cFileLog := cFileLog

nThread := ThreadId()
ConOut("Inicio - Importacao Arquivo: "+cArqProc)
//Chama a funcao que processa a importacao dos dados do arquivo TXT para o Protheus
ImpSpedPrt(cFileMsg,cFileLoad,cFileLog,cTxtLog,cEmpSPED,cFilSPED,.T.,cDirLog,cArqProc)
ConOut("Fim - Importacao Arquivo: "+cArqProc)

cArqDestin := cDirImport+cArquivo

//Copia o arquivo para o diretorio de "Arquivos Importados"
lCopied := __CopyFile(cArqProc, cArqDestin)

if lCopied
	
	//Apaga o Arquivo TXT da pasta de Processamento
	if FERASE(cArqProc) == -1
		conout("Nao foi possivel excluir o arquivo: "+cArqProc)
		Return
	endif
else
	conout("Nao foi possivel copiar o arquivo ("+cArqProc+") para ("+cArqDestin+") para concluir a importacao.")
endif

FErase(cFileMsg)

Return