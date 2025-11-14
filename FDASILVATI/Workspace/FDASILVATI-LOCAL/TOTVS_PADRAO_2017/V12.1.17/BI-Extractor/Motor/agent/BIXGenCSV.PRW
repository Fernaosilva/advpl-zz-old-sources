#INCLUDE "BIXDEFS.CH"
#INCLUDe "BIXGENCSV.CH"

Static __nQtdTot	:= 0
Static __nQtdErr	:= 0

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCSVProc
Procedimento responsável pela chamada da limpeza, geração, compressão e envio dos arquivos CSVS.

@author  Helio Leal
@version P12
@since   03/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCSVProc()
	Local cPath		:= "\BIEXTRACTOR\EXTRACOES\"
	Local cZipArq		:= "TOTVSSMARTANALYTICS"
	Local cExtTar		:= ".tar"
	Local cExtGZ		:= ".gz"
	Local lOk			:= .T.

	//-------------------------------------------------------------------
	// Cria o(s) diretório(s) que irão receber os arquivos.
	//-------------------------------------------------------------------
	BIXMakeDir()
	//-------------------------------------------------------------------
	// Limpeza da pasta onde irá conter os arquivos CSV.
	//-------------------------------------------------------------------
	BIXClrPath( cPath )
	//-------------------------------------------------------------------
	// Criação dos arquivos.
	//-------------------------------------------------------------------
	BIXCSVMan()
	//-------------------------------------------------------------------
	// Gera arquivo CONF.
	//-------------------------------------------------------------------
	lOk := BIXConfFile()
	//-------------------------------------------------------------------
	// Compressão dos arquivos.
	//-------------------------------------------------------------------
	If lOk
		lOk := BIXCompFile( cZipArq + cExtTar, cPath, .T. ) 
		If lOk
			//-------------------------------------------------------------------
			// Upload via WebDav do arquivo compresso gerado.
			//-------------------------------------------------------------------
			lOk := BIXUpload( cZipArq + cExtTar + cExtGZ, cPath )
		EndIf
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCSVMan
Abre dimensões e fatos para ser gerado os arquivos CSVS e chama a geração e preenchimento dos arquivos CSVS.

@author  Helio Leal
@version P12
@since   04/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCSVMan()
	Local aQueries	:= BIXGetQrys()
	Local nCont		:= 0
	Local cQuery		:= ""

	BIXSysOut( "BIXCSVMan", STR0037, INFO ) // "Preparando geração dos arquivos CSVs."

	//-------------------------------------------------------------------
	// Varredura em todas as queries, geração dos arquivos CSVs.
	//-------------------------------------------------------------------
	For nCont := 1 To Len( aQueries )
		If aQueries[nCont][CONSULTA_TIPO] == TIPO_CAMPO
			//-------------------------------------------------------------------
			// Monta select para registros do tipo campo.
			//-------------------------------------------------------------------
			cQuery := "SELECT "
			cQuery += aQueries[nCont][CONSULTA_CAMPOS]
			cQuery += " FROM " + aQueries[nCont][CONSULTA_NOME]

			BIXCSVFile(AllTrim(aQueries[nCont][CONSULTA_NOME]), cQuery)
		Else
			BIXCSVFile(AllTrim(aQueries[nCont][CONSULTA_NOME]), aQueries[nCont][CONSULTA_QUERY])
		EndIf
	Next nCont

	BIXSysOut( "BIXCSVMan", STR0035 + AllTrim(Str(__nQtdTot - __nQtdErr)), INFO ) // "Total de CSVs gerados: "
	BIXSysOut( "BIXCSVMan", STR0036 + AllTrim(Str(__nQtdErr)), INFO ) // "Total de CSVs com erros: "
	BIXSysOut( "BIXCSVMan", STR0038, INFO ) // "Geração dos arquivos CSVs concluída."
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCSVFile

Função responsável pela criação e alimentação dos arquivos CSVS.

@param cTable recebe o nome da tabela para ser gerado o arquivo CSV.
@param cQuery recebe a query que irá ser executada.

@author  Helio Leal
@version P12
@since   04/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCSVFile( cTable, cQuery )
	Local aStruct	:= {}
	Local nCnt		:= 0
	Local nHandle	:= 0
	Local nRecord	:= 0
	Local nPos		:= 0
	Local cHeader	:= ""
	Local cValues	:= ""
	Local cFldType	:= ""
	Local cError 	:= ""
	Local cPath		:= "\BIEXTRACTOR\EXTRACOES\"
	Local lOk		:= .T.
	Local bError	:= ErrorBlock( {|oError| cError := oError:Description + oError:ErrorStack } )

	//-------------------------------------------------------------------
	// Loga o início da extração do arquivo CSV. coloca em RUNNING.
	//-------------------------------------------------------------------
	BIXLogAdd( EXT_ST_RUNNING, cTable )
	//-------------------------------------------------------------------
	// Conecta na Fluig Smart Data.
	//-------------------------------------------------------------------
	If ! ( BIXBELinkFSD() == 0 )
		BEGIN SEQUENCE
			//-------------------------------------------------------------------
			// Transforma a query em ANSI.
			//-------------------------------------------------------------------
			cQuery := ChangeQuery( cQuery )
			//-------------------------------------------------------------------
			// Abre a tabela corrente da Fluig Smart Data.
			//-------------------------------------------------------------------
			DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTable, .T., .T. )
			//-------------------------------------------------------------------
			// Verifica se a tabela foi aberta corretamente
			//-------------------------------------------------------------------
			If Select( cTable ) <> 0
				(cTable)->( dbGoTop() )
				nHandle := FCreate(cPath + "" + Upper(cTable) + ".csv", 0, ,.F.)

				If nHandle > 0
					//-------------------------------------------------------------------
					// Estrutura de campos da tabela aberta.
					//-------------------------------------------------------------------
					aStruct := (cTable)->( dbStruct() )
					//-------------------------------------------------------------------
					// Cabeçalho do arquivo CSV.
					//-------------------------------------------------------------------
					For nCnt := 1 To Len(aStruct)
						cHeader += iif ( nCnt == Len(aStruct), '"' + aStruct[nCnt][FIELD_NAME] + '"', '"' + aStruct[nCnt][FIELD_NAME] + '",' )
					Next nCnt
			 		//-------------------------------------------------------------------
					// Adiciona cabeçalho ao arquivo CSV.
					//-------------------------------------------------------------------
			 		FWrite(nHandle, cHeader + LF)
					While (cTable)->(! EoF() )
						cValues := ""
						//-------------------------------------------------------------------
						// Varredura na estrutura de campos da tabela.
						//-------------------------------------------------------------------
						For nCnt := 1 To Len(aStruct)
							cValues += BIXFtType( (cTable)->(FieldGet(nCnt)), aStruct[nCnt][FIELD_TYPE], nCnt == Len(aStruct) )
						Next nCnt
						FWrite(nHandle, cValues + LF)
						//-------------------------------------------------------------------
						// Contador de quantidade de registros.
						//-------------------------------------------------------------------
						nRecord++
						(cTable)->( dbSkip() )
					EndDo
				Else
					cError := STR0008 // "Erro na criação do arquivo CSV."
					BIXSysOut( "BIXCSVFile", cError, ERROR ) // Erro na criação do arquivo CSV.
					lOk := .F.
				EndIf
				(cTable)->( dbCloseArea() )
				FClose(nHandle)
			EndIf
		END SEQUENCE
		ErrorBlock( bError )

		//-------------------------------------------------------------------
		// Caso ocorra erro.
		//-------------------------------------------------------------------
		If !Empty(cError)
			lOk := .F.
		EndIf			
		BIXBEUnlinkFSD()
	EndIf

	If lOk
		BIXLogAdd( EXT_ST_FINISH, cTable, , , , nRecord )
	Else
		BIXLogAdd( EXT_ST_ERROR, cTable, , , , , cError )
		cError := ""
		__nQtdErr++
	EndIf
	__nQtdTot++
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFtType
Efetua tratamento específico para os valores com base no tipo do campo.

@param uValue valor a receber o tratamento.
@param cType tipo do valor que receberá o tratamento.

@Return String formatada.

@author  Helio Leal
@version P12
@since   08/09/2015
/*/
//-------------------------------------------------------------------
Function BIXFtType(uValue, cType, lLast)
	Local cRet	:= ""

	Default cType := "C"
	Default lLast	:= .F.
	//-------------------------------------------------------------------
	// Tratamento específico para os tipos de campos.
	//-------------------------------------------------------------------
	Do Case
		Case cType == "N"
			cRet := iif( lLast, '"' + cBIStr( uValue ) + '"', '"' + cBIStr( uValue ) + '",' )
		Case cType == "D"
			//-------------------------------------------------------------------
			// Efetua DtoS para data ficar no formato yyyyMMdd
			//-------------------------------------------------------------------
			cRet := iif( lLast, '"' + DtoS(uValue) + '"', '"' + DtoS(uValue) + '",' )
		OtherWise
			//-------------------------------------------------------------------
			// Troca aspas duplas por double aspas dupla.
			//-------------------------------------------------------------------
			uValue := StrTran(uValue, '"', '""')
			cRet := iif( lLast, '"' + uValue + '"', '"' + uValue + '",' )
	EndCase
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompFile
Efetua a compressão dos arquivos do diretório informado.

@Param cName Nome + extensão do arquivo que será compresso.
@Param cPath Caminho onde estão os arquivos a receberem a compressão.
@param lArqOnly booleano se colocado como true irá comprimir apenas arquivos.

@author  Helio Leal
@version P12
@since   16/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCompFile( cName, cPath, lArqOnly )
	Local aPathFiles	:= {}
	Local aArqs		:= {}
	Local nInd			:= 0
	Local cRet			:= ""
	Local cError		:= ""
	Local lOk			:= .T.

	Default cPath	:= "\BIEXTRACTOR\EXTRACOES\"
	Default lArqOnly := .F.

	BIXSysOut("BIXCompFile", STR0009, INFO) // "Preparando compressão dos arquivos CSVs." 
	
	//-------------------------------------------------------------------
	// Loga o início do processo de compressão.
	//-------------------------------------------------------------------
	BIXLogAdd( EXT_ST_RUNNING, STR0010 ) // Processo Compressão

	//-------------------------------------------------------------------
	// Recebe os arquivos da pasta.
	//-------------------------------------------------------------------
	aPathFiles := Directory(cPath + "*", "D", ,.F.)

	//-------------------------------------------------------------------
	// Ajusta array com o caminho + os nomes dos arquivos.
	//-------------------------------------------------------------------
	For nInd := 1 To Len( aPathFiles )
		If lArqOnly
			If aPathFiles[nInd][5] != "D"
				Aadd( aArqs, cPath + aPathFiles[nInd][1] )
			EndIf
		Else
			Aadd( aArqs, cPath + aPathFiles[nInd][1] )
		EndIf
	Next nInd

	//-------------------------------------------------------------------
	// Efetua agrupamento dos arquivos.
	//-------------------------------------------------------------------  	
  	cRet := tarCompress( aArqs, cPath + cName, .F. )

 	If !Empty(cRet)
		//-------------------------------------------------------------------
		// Efetua compressão do arquivo agrupado.
		//-------------------------------------------------------------------	
	  	If gzCompress( cPath + cName, cPath + cName + ".gz", .F. )
	  		//-------------------------------------------------------------------
			// Limpa arquivo TAR gerado.
			//-------------------------------------------------------------------
	  		If File(cPath + cName)
				FErase( cPath + cName )
			EndIf

			BIXSysOut( "BIXCompFile", STR0011, INFO) // "Compressão efetuada com sucesso dos arquivos CSVs."
	  	Else
			cError := STR0012 // "Erro ao comprimir arquivos CSVs." 
			BIXSysOut( "BIXCompFile", cError, ERROR ) 
			lOk := .F.
	  	EndIf

	Else
		cError := STR0013 // "Erro ao agrupar arquivos CSVs."
		BIXSysOut( "BIXCompFile", cError, ERROR )
		lOk := .F.
	EndIf
	
	If lOk	
		//-------------------------------------------------------------------
		// Loga o final do processo de compressão.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_FINISH, STR0010 ) // "Processo Compressão"
	Else
		//-------------------------------------------------------------------
		// Loga o fim do processo de compressão.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_ERROR, STR0010, , , , , cError ) // "Processo Compressão"
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClrPath
Rotina responsável por efetuar a limpeza dos arquivos de uma pasta.

@param cPath Caminho que receberá a limpeza.

@author  Helio Leal
@version P12
@since   16/09/2015
/*/
//-------------------------------------------------------------------
Function BIXClrPath( cPath )
	Local aFiles 	:= {}
	Local nCnt		:= 0
	Local lOk		:= .T.

	Default cPath	:= "\BIEXTRACTOR\EXTRACOES\"

	BIXSysOut("BIXClearPath", STR0014, INFO) // "Preparando processo de limpeza de CSVs."
	BIXLogAdd( EXT_ST_RUNNING, STR0015 ) // Processo Limpeza

	//-------------------------------------------------------------------
	// Recebe os arquivos da pasta.
	//-------------------------------------------------------------------
	aFiles := Directory(cPath + "*", "D")
	
	//-------------------------------------------------------------------
	// Efetua limpeza caso o arquivo exista.
	//-------------------------------------------------------------------
	For nCnt := 1 To Len( aFiles )
		If File(cPath + aFiles[nCnt][1])
			FErase( cPath + aFiles[nCnt][1] )
		EndIf
	Next nCnt

	BIXSysOut("BIXClearPath", STR0016, INFO) // "processo de limpeza concluído de CSVs."
	BIXLogAdd( EXT_ST_FINISH, STR0015 ) // "Processo Limpeza"
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUpload
Efetua o envio do arquivo para uma determinada URL via protocolo WEBDAV.

@Param cName Nome + extensão do arquivo que será enviado para a url informada.
@Param cPath Caminho onde está localizado o arquivo.

@author  Helio Leal
@version P12
@since   17/09/2015
/*/
//-------------------------------------------------------------------
Function BIXUpload( cName, cPath )
	Local cUrlToday	:= ""
	Local cUser		:= ""
	Local cPwd			:= ""
	Local cUserPwd	:= ""
	Local cLocalFile	:= ""
	Local cComp		:= ""
	Local cRootPath	:= GetSrvProfString( "RootPath", "" )
	Local cMethod		:= "PUT"
	Local aInfo		:= {}
	Local nRet			:= 0
	Local nQtde		:= 0
	Local nTime		:= 0
	Local nCont		:= 0
	Local lOk			:= .T.

	Default cPath	:= "\BIEXTRACTOR\EXTRACOES\"

	BIXSysOut("BIXUpload", STR0017, INFO) // "Preparando processo de upload via WEBDAV."
	BIXLogAdd( EXT_ST_RUNNING, STR0018 ) // "Processo Upload WEBDAV"

	//-------------------------------------------------------------------
	// Alimenta os parâmetros
	//-------------------------------------------------------------------
	cPwd 		:= AllTrim( cBIUncripto( BIXAgntVal( 'HYM_PWD' ) ) )
	cUser 		:= BIXAgntVal( 'HYM_USER' )
	cUrlToday 	:= URL_PRJ_UPLOAD + AllTrim( BIXAgntVal( 'HYM_PRJ' ) ) + "/today/"
	nQtde		:= BIXAgntVal( 'HYM_QTDUP', 'N', 1 )
	nTime		:= BIXAgntVal( 'HYM_SECUP', 'N', 10 )

	//-------------------------------------------------------------------
	// Ajusta o caminho do arquivo local a receber o Upload.
	//-------------------------------------------------------------------
	cRootPath	:= StrTran( cRootPath, "\", "/" )
	cPath 		:= StrTran( cPath, "\", "/" )
	cRootPath	+= iif( Right( cRootPath, 1 ) <> "/", "", "" )

	//-------------------------------------------------------------------
	// Monta caminho do arquivo local.
	//-------------------------------------------------------------------
	cLocalFile := cRootPath + cPath + cName

	//-------------------------------------------------------------------
	// Concatena nome do usuário + a senha no formato aceito.
	//-------------------------------------------------------------------
	cUserPwd := cUser + ":" + cPwd

	BIXSysOut("BIXUpload", STR0026 + cLocalFile, INFO) // Enviando Arquivo:

	While (nCont < nQtde)
		//-------------------------------------------------------------------
		// Sobe arquivo para a pasta Today.
		//-------------------------------------------------------------------
		nRet := WDClient(cMethod, cLocalFile, cUrlToday + cName, "", cUserPwd, @aInfo)

		If nRet == 0
			Exit
		Else
			BIXSysOut("BIXUpload", STR0039 + cBIStr(nQtde - nCont) + STR0040, INFO) // "Resta(m) " ### " Tentativa(s) " 
			Sleep(nTime * 1000)
			nCont++
		EndIf
	EndDo

	If nRet == 0	
		//-------------------------------------------------------------------
		// Efetua back up.
		//-------------------------------------------------------------------
		cComp := BIXDoBackup(cUrlToday, cName, cUserPwd)
	
		BIXSysOut("BIXUpload", STR0027 + cUrlToday, INFO) // Arquivo enviado com sucesso para: 
		BIXSysOut("BIXUpload", STR0028, INFO) // Processo de upload efetuado com sucesso.

		//-------------------------------------------------------------------
		// Loga o final do processo de upload via WEBDAV.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_FINISH, STR0018, , , , , STR0029 + cLocalFile + LF + STR0030 + cUrlToday + LF + LF + cComp ) // "Processo Upload WEBDAV" // "Arquivo enviado: " // " Caminho: "
	Else
		BIXSysOut( "BIXUpload", STR0031 , ERROR ) // Erro ao tentar efetuar upload dos arquivos.
		BIXSysOut( "BIXUpload", STR0022 +"=" + cBIStr(nRet) + " " + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + " " + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]), ERROR ) // Retorno // Tempo // Erro // Erro

		//-------------------------------------------------------------------
		// Loga o fim do processo de compressão.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_ERROR, STR0018, , , , , STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF + LF + cComp ) // "Processo Upload WEBDAV"
		lOk := .F.
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDoBackup
Efetua o backup do arquivo zipado

@author  Helio Leal
@version P12
@since   06/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXDoBackup(cUrlToday, cName, cUserPwd)
	Local aInfo		:= {}
	Local cComp 		:= ""
	Local cUrlToday1	:= ""
	Local cUrlToday2	:= ""
	Local cUrlToday3	:= ""
	Local cUrlToday4	:= ""
	Local cUrlToday5	:= ""
	Local cUrlToday6	:= ""
	Local cUrlToday7	:= ""
	Local nRet			:= 0

	cComp := STR0020 + LF // "Informações adicionais: "
	cComp += STR0021 + LF // " backup dos arquivos nas pastas today-1 até today-7 " 

	cUrlToday1	:= StrTran( cUrlToday, "today", "today-1")
	cUrlToday2	:= StrTran( cUrlToday, "today", "today-2")
	cUrlToday3	:= StrTran( cUrlToday, "today", "today-3")
	cUrlToday4	:= StrTran( cUrlToday, "today", "today-4")
	cUrlToday5	:= StrTran( cUrlToday, "today", "today-5")
	cUrlToday6	:= StrTran( cUrlToday, "today", "today-6")
	cUrlToday7	:= StrTran( cUrlToday, "today", "today-7")

	//-------------------------------------------------------------------
	// Back up da today-7.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday6 + cName, cUrlToday7 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-7, " + STR0022 + "=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-6.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday5 + cName, cUrlToday6 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-6, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-5.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday4 + cName, cUrlToday5 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-5, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-4.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday3 + cName, cUrlToday4 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-4, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-3.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday2 + cName, cUrlToday3 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-3, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-2.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday1 + cName, cUrlToday2 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-2, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro

	//-------------------------------------------------------------------
	// Back up da today-1.
	//-------------------------------------------------------------------
	aInfo	:= {}
	nRet 	:= WDClient("COPY", "", cUrlToday + cName, cUrlToday1 + cName, cUserPwd, @aInfo)
	cComp 	+= "Today-1, " + STR0022 +"=" + cBIStr(nRet) + STR0023 + "=" + cBIStr(aInfo[4]) + " httpRespCode=" + cBIStr(aInfo[1]) + STR0024 + "2=" + cBIStr(aInfo[2]) + STR0024 + "3=" + cBIStr(aInfo[3]) + LF // Retorno // Tempo // Erro // Erro
Return cComp

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConfFile
Efetua a geração do arquivo CSV conf.

@author  Helio Leal
@version P12
@since   06/10/2015
/*/
//-------------------------------------------------------------------
Function BIXConfFile()
	Local cPath		:= "\BIEXTRACTOR\EXTRACOES\"
	Local cError		:= ""
	Local cQuery		:= ""
	Local cStartPer	:= ""
	Local cHJJPerIni 	:= ""
	Local cHJJPerFin 	:= ""
	Local cHJJIniPerP	:= ""
	Local cHJJFinPerP	:= ""
	Local bError		:= ErrorBlock( {|oError| cError := oError:Description + oError:ErrorStack } )
	Local nHandle		:= 0
	Local dStart		:= StoD("//")
	Local lOk			:= .T.

	BIXSysOut("BIXConfFile", STR0032, INFO) // "Preparando criação do arquivo de configuração (CONF.csv)"

	//-------------------------------------------------------------------
	// Loga o início do processo de criação do arquivo CONF.
	//-------------------------------------------------------------------
	BIXLogAdd( EXT_ST_RUNNING, "CONF" )

	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data.
		//-------------------------------------------------------------------
		If ! ( BIXBELinkFSD() == 0 )

			//-------------------------------------------------------------------
			// Recebe período início da extração.
			//-------------------------------------------------------------------
			cQuery := "SELECT HJK_VPARAM FROM HJK WHERE HJK_CPARAM = 'START'"
	
			//-------------------------------------------------------------------
			// Transforma a query em ANSI.
			//-------------------------------------------------------------------
			cQuery := ChangeQuery( cQuery )
	
			//-------------------------------------------------------------------
			// Abre a tabela HJK da Fluig Smart Data.
			//-------------------------------------------------------------------
			DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), "HJK", .T., .T. )
			HJK->( dbGoTop() )
	
			If HJK->( !Eof() )
				//-------------------------------------------------------------------
				// Período início da extração.
				//-------------------------------------------------------------------
				cStartPer := SubStr( HJK->HJK_VPARAM, 0, 8 )

				//-------------------------------------------------------------------
				// Abre a tabela HJJ da Fluig Smart Data.
				//-------------------------------------------------------------------
				DBUseArea( .T., "TOPCONN", "HJJ", "HJJ", .T., .T. )
				HJJ->( dbGoTop() )

				//-------------------------------------------------------------------
				// Cria o arquivo CSV.
				//-------------------------------------------------------------------
				nHandle := FCreate(cPath + "CONF.csv", 0, , .F.)

				If nHandle > 0
			 		//-------------------------------------------------------------------
					// Adiciona cabeçalho ao arquivo CONF.
					//-------------------------------------------------------------------
					FWrite(nHandle, '"HJJ_CDFATO","HJJ_EMPRES","HJJ_ESTABL","HJJ_PERINI","HJJ_PERFIN","",""' + LF)

					//-------------------------------------------------------------------
					// Varredura nos registros da tabela HJJ.
					//-------------------------------------------------------------------
					While( HJJ->(! Eof() ) )
						If (!HJJ->HJJ_TIPFXA == "I") .Or. (HJJ->HJJ_INFPER == "F")
							//-------------------------------------------------------------------
							// Verifica se período inicial e período final é nulo.
							//-------------------------------------------------------------------
							If ( HJJ->HJJ_PERINI != Nil ) .And. ( HJJ->HJJ_PERFIN != Nil )
								cHJJIniPerP = iif( Empty( AllTrim( HJJ->HJJ_PERINI ) ), "0", AllTrim( HJJ->HJJ_PERINI ) )
                            cHJJFinPerP = iif( Empty( AllTrim( HJJ->HJJ_PERFIN ) ), "0", AllTrim( HJJ->HJJ_PERFIN ) )

                            dStart := StoD( cStartPer )

								If AllTrim( HJJ->HJJ_TIPPER ) == "D"
									//-------------------------------------------------------------------
									// Por dia.
									//-------------------------------------------------------------------
									cHJJPerIni := DtoS( DaySum( dStart, Val( cHJJIniPerP ) ) )
									cHJJPerFin := DtoS( DaySum( dStart, Val( cHJJFinPerP ) ) )
								Else
									//-------------------------------------------------------------------
									// Por Mês.
									//-------------------------------------------------------------------
									cHJJPerIni := DtoS( FirstDate( MonthSum( dStart, Val( cHJJIniPerP ) ) ) )
									cHJJPerFin := DtoS( LastDate( MonthSum( dStart, Val( cHJJFinPerP ) ) ) )
								EndIf
							Else
								cHJJPerIni := ""
								cHJJPerFin := ""
							EndIf
						Else
							If ( Empty( AllTrim( HJJ->HJJ_PERINI ) ) ) .Or. ( Empty( AllTrim(HJJ->HJJ_PERFIN) ) )
								cHJJPerIni	:= cStartPer
								cHJJPerFin	:= cStartPer
							Else
								cHJJPerIni := AllTrim( HJJ->HJJ_PERINI )
								cHJJPerFin := AllTrim( HJJ->HJJ_PERFIN )
							EndIf
						EndIf

						FWrite(nHandle, '"' + HJJ->HJJ_CDFATO + '","' + HJJ->HJJ_EMPRES + '","' + HJJ->HJJ_ESTABL + '","' + cHJJPerIni + '","' + cHJJPerFin + '","",""'  + LF)

						HJJ->( dbSkip() )
					EndDo
				EndIf
			EndIf

			//-------------------------------------------------------------------
			// Fecha arquivo e conexão com FSD.
			//-------------------------------------------------------------------
			FClose(nHandle)
			HJK->( dbCloseArea() )
			BIXBEUnlinkFSD()
		EndIf
	END SEQUENCE
	ErrorBlock( bError )
	
	If Empty(cError)
		BIXSysOut("BIXConfFile", STR0033, INFO) // "Arquivo de configuração (CONF.csv) gerado com sucesso."

		//-------------------------------------------------------------------
		// Loga o final do processo de geração do arquivo CONF.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_FINISH, "CONF" )
	Else
		BIXSysOut("BIXConfFile", STR0034, ERROR) // "Erro ao gerar arquivo de configuração (CONF.csv)."

		//-------------------------------------------------------------------
		// Loga o fim do processo de compressão.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_ERROR, "CONF", , , , , cError )
		lOk := .F.
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMakeDir
Cria os diretórios padrão dos extratores.

@author  Helio Leal
@version P12
@since   07/07/2016
/*/
//-------------------------------------------------------------------
Function BIXMakeDir()
	Local cMainSrc 	:= "\BIEXTRACTOR\"
	Local cCsvSrc	:= "\EXTRACOES"
	Local nRet		:= MakeDir( cMainSrc ) 
	Local lRet		:= .F.

	If ( nRet == 0 )
		nRet := MakeDir( cMainSrc + cCsvSrc )
		If ( nRet == 0 )
			lRet := .T.
		EndIf
	EndIf
Return lRet