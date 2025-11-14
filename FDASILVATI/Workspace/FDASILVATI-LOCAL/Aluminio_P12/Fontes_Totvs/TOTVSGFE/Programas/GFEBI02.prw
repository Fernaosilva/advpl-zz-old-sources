#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE CRLF CHR(13)+CHR(10) // FINAL DE LINHA
#DEFINE _TAB CHR(09)
#DEFINE _TXT_BEGIN 1
#DEFINE _TXT_END 2

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEBI02
Geração de arquivo para BI (Freight_Occurrence_Fact)
Generico.

@sample  
GFEBI02()

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEBI02()

	Local aParam:= {,} , cAlias, aFiles := {}
    Private cTxt , cArqLog , cTxtArq, cInfoLine
    //Carrega os dados do de/para de filiais;
    Private aArrFil := LoadFil()

	If !IsBlind()
		If !Pergunte("GFEBI01",.T.)
			Return
		EndIf
	EndIf
	
	//Analisa qual parametros foi escolhido para filtrar o periodo
	If MV_PAR01 = 1
		aParam := GFEBIXML(GetNewPar("MV_GFEBI02",""))
		If aParam == NIL
			Help( ,, 'HELP',, "O arquivo de parâmetros informado não foi encontrado.", 1, 0,)
			Return
		EndIf
		cArqLog := aParam[3]
    Else
    	If MV_PAR02 == 1
			aParam[1] := MV_PAR03
			aParam[2] := MV_PAR04
		Else
			aParam[1] := date() - MV_PAR05
			aParam[2] := date() + MV_PAR06
		EndIf
		cArqLog := MV_PAR07
	EndIf
	cArqLog := Alltrim(cArqLog)+"/DIS_DTS_Freight_Occurrence_Fact.txt"

	//Recebe o nome da tabela temporaria
	cAlias := GFEProcOc(aParam)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

	cHead := "CD_Company"  	   			+ _TAB +;
			"CD_Site"					+ _TAB +;
			"CD_City"					+ _TAB +;
			"CD_State"					+ _TAB +;
			"CD_Country"				+ _TAB +;
			"CD_Geography_Region"		+ _TAB +;
			"CD_Representative"			+ _TAB +;
			"CD_Carrier"				+ _TAB +;
			"CD_Emitter"				+ _TAB +;
			"CD_Emitter_Sender" 		+ _TAB +;
			"CD_Vehicle_Type"			+ _TAB +;
			"CD_Occurrence"				+ _TAB +;
			"CD_Occurrence_Type"		+ _TAB +;
			"CD_Occurrence_Reason"		+ _TAB +;
			"CD_Occurrence_Approved"	+ _TAB +;
			"CD_Sale_Forma_Bill_Series" + _TAB +;
			"CD_Ocurrence_Document" 	+ _TAB +;
			"CD_Document_Site"			+ _TAB +;
			"DT_Day"					+ _TAB +;
			"NM_Ocurrence_Quantity" 	+ _TAB +;
			"CD_VALOR"					+ _TAB +;
			"CD_PROVOCADOR"				+ _TAB +;
			"CD_EVENTO"					+ _TAB +;
			"CD_QTD_DOCUMENTOS"			+ CHR(13)+CHR(10)

	AddToTxtBI(cHead,_TXT_BEGIN)

	dbSelectArea(cAlias)
	dbGotop()
	While !Eof()
		// -- 1 -----
		cLinha := (cAlias)->FILIAL 		+ _TAB
		cLinha += (cAlias)->GWD_FILIAL	+ _TAB
		cLinha += Replicate("_", 60)	+ _TAB	// CD_City
		cLinha += Replicate("_", 4)		+ _TAB	// CD_State
		cLinha += Replicate("_", 40)	+ _TAB
		// CD_Country
		cLinha += Replicate("_", 40)	+ _TAB	// CD_Geography_Region
		cLinha += "0"					+ _TAB	// CD_Representative
		cLinha += (cAlias)->GWN_CDTRP 	+ _TAB
	    cLinha += "0" 					+ _TAB	// CD_Emitter

	    // -- 10 -----
	    cLinha += Replicate("_", 10)	+ _TAB
		cLinha += (cAlias)->GWN_CDTPVC 	+ _TAB
		cLinha += (cAlias)->GWD_NROCO 	+ _TAB
		cLinha += (cAlias)->GWD_CDTIPO 	+ _TAB
		cLinha += (cAlias)->GWD_CDMOT	+ _TAB
		cLinha += (cAlias)->GWD_SIT		+ _TAB
		cLinha += Replicate("_", 5)		+ _TAB
		cLinha += "0" 					+ _TAB
		cLinha += Replicate("_", 10)	+ _TAB
		cLinha += DtoC((cAlias)->GWD_DTCRIA) 	+ _TAB


		// -- 20 -----
		cLinha += "1"					+ _TAB
		cLinha += Transform((cAlias)->GWI_VLFRET, '@E 999,999,999.99')	+ _TAB
		cLinha += (cAlias)->GU6_PROVOC 			+ _TAB
		cLinha += (cAlias)->GU5_EVENTO			+ _TAB
		cLinha += STR((cAlias)->TOTALGW1)		+ CHR(13) + CHR(10)

		AddToTxtBI(cLinha)
		dbSkip()
	EndDo
	SaveLogBI()
	
	GFEDelTab(cAlias)
	
Return

/*--------------------------------------------------------/
Função que processa a regua de progressão


--------------------------------------------------------*/
Function GFEProcOc(aParam)
Local cAlias

Processa( {|| cAlias := GFEBIOCORR(aParam) }, "Aguarde...", "Exportando Tabela : Ocorrencias...",.F.)

Return cAlias
/*--------------------------------------------------------/
Função que cria a Tamp-table da Ocorrencia


--------------------------------------------------------*/
Function GFEBITtOc()

// Criacao da tabela temporaria p/ imprimir o relat
aTT   :=  {{"FILIAL"    	,"C",02,0},;
			{"GWD_FILIAL"  	,"C",TamSX3("GWD_FILIAL")[1],0},;
			{"GWN_CDTRP"   	,"C",14,0},;
			{"GWN_NMTRP"   	,"C",50,0},;
			{"GWN_CDTPVC"   ,"C",10,0},;
			{"GV3_DSTPVC"   ,"C",50,0},;
			{"GWD_NROCO"   	,"C",08,0},;
			{"GWD_CDTIPO"   ,"C",06,0},;
			{"GU5_DESC"     ,"C",50,0},;
			{"GWD_CDMOT"   	,"C",06,0},;
			{"GU4_DESC"     ,"C",50,0},;
			{"GWD_SIT"    	,"C",20,0},;
			{"GWD_DTCRIA"   ,"D",08,0},;
			{"GWD_QTPERN"   ,"N",03,0},;
			{"GWI_VLFRET"   ,"N",12,2},;
			{"GU6_PROVOC"   ,"C",20,0},;
			{"GU5_EVENTO"   ,"C",20,0},;
			{"TOTALGW1"   	,"N",03,0}}

cTTBIOcor := GFECriaTab({aTT,{"FILIAL+GWN_NMTRP+GWN_CDTPVC+GWD_NROCO"}})

Return cTTBIOcor
/*/--------------------------------------------------------------------------------------------------
Função responsavel por buscar os registro e retornar o nome da tabela temporaria com os registros
Generico.

@sample
GFEBIOCORR(aParam)

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEBIOCORR(aParam)
Local nContGW1 := 0
Local aCampos := {}
Local cQuery := ""
Local aStruct := geraStruct("GWD")

Private cAliGWD := GetNextAlias()

cAliasOc := GFEBITtOc()

cAliGWD := GFECriaTab({aStruct, {"GWD_NROCO"}})

cQuery += "SELECT * FROM " + RetSqlName("GWD") + " GWD "
cQuery += " WHERE GWD.GWD_DTCRIA >= '" + DtoS(aParam[1]) + "' AND GWD.GWD_DTCRIA <= '" + DToS(aParam[2]) + "' "

SqlToTrb(cQuery, aStruct, cAliGWD)

dbSelectArea(cAliGWD)
dbSetOrder(1)
dbGoTop()
ProcRegua(RecCount())
While !(cAliGWD)->(EOF())

	IncProc()
	aCampos     := Array(17)
	//aCampos[1]  := cEmpAnt
	aCampos[1]  := Iif(Empty(RetEmpFil(cEmpAnt, (cAliGWD)->GWD_FILIAL)), cEmpAnt, RetEmpFil(cEmpAnt, (cAliGWD)->GWD_FILIAL)[1] )
	aCampos[6]  := (cAliGWD)->GWD_NROCO
	aCampos[7]  := (cAliGWD)->GWD_CDTIPO
	aCampos[8]  := POSICIONE("GU5",1,XFILIAL("GU5")+(cAliGWD)->GWD_CDTIPO,"GU5_DESC")
	aCampos[9]  := (cAliGWD)->GWD_CDMOT
	aCampos[10] := POSICIONE("GU6",1,XFILIAL("GU6")+(cAliGWD)->GWD_CDMOT,"GU6_DESC")
	aCampos[11] := (cAliGWD)->GWD_SIT
	aCampos[12] := (cAliGWD)->GWD_DTCRIA
	aCampos[13] := (cAliGWD)->GWD_QTPERN
	aCampos[15] := GFEFldInfo("GU6_PROVOC",Posicione("GU6",1,xFilial("GU6")+(cAliGWD)->GWD_CDMOT,"GU6_PROVOC"),2)
	aCampos[16] := GFEFldInfo("GU5_EVENTO",Posicione("GU5",1,xFilial("GU5")+(cAliGWD)->GWD_CDTIPO,"GU5_EVENTO"),2)

	dbSelectArea("GWL")
	dbSetOrder(1)
	If dbSeek((cAliGWD)->GWD_FILIAL+(cAliGWD)->GWD_NROCO)

	    dbSelectArea("GW1")
	    dbSetOrder(1)     //GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC
	    If dbSeek(GWL->GWL_FILDC+GWL->GWL_TPDC+GWL->GWL_EMITDC+GWL->GWL_SERDC+GWL->GWL_NRDC)

	        dbSelectArea("GWN")
	        dbSetOrder(1)
	        If dbSeek(GW1->GW1_FILIAL+GW1->GW1_NRROM)
	        	aCampos[2] := GWN->GWN_CDTRP
	        	aCampos[3] := Posicione("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")
	        	aCampos[4] := GWN->GWN_CDTPVC
				aCampos[5] := Posicione("GV3",1,XFILIAL("GV3")+GWN->GWN_CDTPVC,"GV3_DSTPVC")

		    EndIf
		EndIf
	EndIf

    nContGW1 := 0
	dbSelectArea("GWL")
	dbSetOrder(1)
	dbSeek((cAliGWD)->GWD_FILIAL+(cAliGWD)->GWD_NROCO)
	While !Eof() .And. (cAliGWD)->GWD_FILIAL+(cAliGWD)->GWD_NROCO ==  GWL->GWL_FILIAL+GWL->GWL_NROCO
		nContGW1++
		If nContGW1 > 2
		 	Exit
		EndIf
		DbSkip()
	EndDo

	aCampos[17] := nContGW1

    dbSelectArea("GWF")
    dbSetOrder(5)
	If dbSeek((cAliGWD)->GWD_FILIAL+(cAliGWD)->GWD_NROCO)
		aCampos[14] := VLTOTFRET(GWF->GWF_NRCALC)
	EndIf

	RecLock( (cAliasOc), .T. )
		(cAliasOc)->FILIAL    	:= If(!Empty(aCampos[1]),aCampos[1],PADC("",02,"_"))
		(cAliasOc)->GWD_FILIAL	:= Iif(Empty(RetEmpFil(cEmpAnt, (cAliGWD)->GWD_FILIAL)), (cAliGWD)->GWD_FILIAL, RetEmpFil(cEmpAnt, (cAliGWD)->GWD_FILIAL)[2] )
		(cAliasOc)->GWN_CDTRP  	:= If(!Empty(aCampos[2]),aCampos[2],PADC("",14,"_"))
		(cAliasOc)->GWN_NMTRP   := If(!Empty(aCampos[3]),aCampos[3],PADC("",50,"_"))
		(cAliasOc)->GWN_CDTPVC  := If(!Empty(aCampos[4]),aCampos[4],PADC("",10,"_"))
		(cAliasOc)->GV3_DSTPVC  := If(!Empty(aCampos[5]),aCampos[5],PADC("",50,"_"))
		(cAliasOc)->GWD_NROCO   := If(!Empty(aCampos[6]),aCampos[6],PADC("",08,"_"))
		(cAliasOc)->GWD_CDTIPO  := If(!Empty(aCampos[7]),aCampos[7],PADC("",06,"_"))
		(cAliasOc)->GU5_DESC    := If(!Empty(aCampos[8]),aCampos[8],PADC("",50,"_"))
		(cAliasOc)->GWD_CDMOT   := If(!Empty(aCampos[9]),aCampos[9],PADC("",06,"_"))
		(cAliasOc)->GU4_DESC    := If(!Empty(aCampos[10]),aCampos[10],PADC("",50,"_"))
		(cAliasOc)->GWD_SIT     := If(!Empty(aCampos[11]),aCampos[11],PADC("",20,"_"))
		(cAliasOc)->GWD_DTCRIA  := If(!Empty(aCampos[12]),aCampos[12],CtoD("01/01/1800"))
		(cAliasOc)->GWD_QTPERN  := aCampos[13]
		(cAliasOc)->GWI_VLFRET  := aCampos[14]
		(cAliasOc)->GU6_PROVOC  := If(!Empty(aCampos[15]),aCampos[15],PADC("",20,"_"))
		(cAliasOc)->GU5_EVENTO  := If(!Empty(aCampos[16]),aCampos[16],PADC("",20,"_"))
		(cAliasOc)->TOTALGW1    := aCampos[17]
	MsUnLock(cAliasOc)
		
	(cAliGWD)->( dbSkip() )
EndDo

GFEDelTab(cAliGWD)

Return cAliasOc

/*----------------------------------------------------------------------------
Registra o texto de log recebido na variável de log
Caso a variável exceda o limite estabelecido, o conteúdo é gravado em arquivo
----------------------------------------------------------------------------*/
Function AddToTxtBI(cTexto, nPosicao)

Local nLimit := 1000000

Default nPosicao := _TXT_END

If nPosicao == _TXT_BEGIN // inicio do log (1)
	cTxtArq := cTexto // + cTxtArq
Else	// final do log (2)
	cTxtArq += cTexto
EndIf

if len(cTxtArq) > nLimit
	SaveLogBI()
EndIf

Return NIL
/*----------------------------------------------------------------------------
{Protheus.doc} SaveLog
Salva o log em um arquivo texto
Uso: SaveLog

@sample SaveLog()

@author Luciano de Araujo
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function SaveLogBI()

Local nHandle := 0

cInfoLine := If(!Empty(cInfoLine),cInfoLine+CRLF,"") //Retira o último ponto e vírgula e adiciona uma quebra de linha
if !File(cArqLog)  // Arquivo não existe
	// Cria o arquivo de log
	nHandle := FCreate(cArqLog,FC_NORMAL)
	FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
Else	// Arquivo existe
	nHandle := FOpen(cArqLog,FO_READWRITE+FO_EXCLUSIVE)
	FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
EndIf

FWrite(nHandle,cInfoLine+cTxtArq,len(cInfoLine+cTxtArq)) // Grava o conteudo da variavel no arquivo de log
cInfoLine := "" //Apaga seu conteúdo pois é necessário imprimí-la apenas uma vez

FClose(nHandle) // Fecha o arquivo de log

cTxtArq := "" // "Zera" a variavel

Return NIL
//-------------------------------------------------------
//Função SchedDef
//-------------------------------------------------------

Static Function SchedDef()
Local aParam := {}
Local aOrd   := {}

aParam := {;
"P"                                     ,;  // Tipo: R para relatorio P para processo
PadR( "GFEBI01", Len(SX1->X1_GRUPO) )  ,;  // Pergunte do relatorio, caso nao use passar "PARAMDEF"
"GW1"                                   ,;  // Alias
aOrd                                    ,;  // Array de ordens
}

Return aParam

/*----------------------------------------------------------------------------
{Protheus.doc} XML
Retorna um Array com os parametros do XML
Uso: Restrito

@sample GFEBIXML(Caminho do XML)

@author Luciano de Araujo
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEBIXML(cXMLDir)
	Local cError   := ""
	Local cWarning := ""
	Local aParam := Array(3), aFiles := {}
	Local cArquivo
	Local cExtensao

	conout("cXMLDir: " + cXMLDir)

	If !File(cXMLDir)
		Help( ,, 'HELP',, "Arquivo '" + cXMLDir + "' não encontrado." , 1, 0,)
	EndIf

	// Faz a copia do arquivo client para o servidor
	SplitPath (cXMLDir, , , cArquivo, cExtensao )

	conout("cArquivo.: " + cArquivo)
	conout("cExtensao: " + cExtensao)

	CpyT2S(cXMLDir, "\", .F. )

	oXML := XmlParserFile(AllTrim(cArquivo + cExtensao), '_', @cError, @cWarning)

	If !Empty(cError) .Or. !Empty(cWarning)
		conout("cError..: " + cError)
		conout("cWarning: " + cWarning)
		Help( ,, 'HELP',, cError + CHR(13)+CHR(10) + cWarning , 1, 0,)
		Return
	EndIf

	//TipoPeriodo
	If oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[1]:TEXT == "0"
		aParam[1] := CtoD(oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[2]:TEXT) //DataInicio
		aParam[2] := CtoD(oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[3]:TEXT)//DataTermino
	Else
		aParam[1] := date() - ABS(VAL(oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[4]:TEXT)) //IntervaloInicio
		aParam[2] := date() + ABS(VAL(oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[5]:TEXT))//IntervaloTermino
	EndIf

	//DirExp
	aParam[3] := oXML:_PARAMSBUILDER:_VALUES:_CONTROLVALUE[13]:TEXT

	conout("aParam[1]: " + cValToChar(aParam[1]))
	conout("aParam[2]: " + cValToChar(aParam[2]))
	conout("aParam[3]: " + aParam[3])

	If File("\" + cArquivo + cExtensao)
		conout("Eliminando arquivo do Server")
		FErase("\" + cArquivo + cExtensao)
	EndIf
Return aParam

Function geraStruct(cTabela)

	Local aStruct := {}
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(01) )
	SX3->( dbSeek(cTabela) )
	While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == cTabela
		aadd(aStruct, {SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
		
		SX3->( dbSkip() )
	EndDo

Return aStruct
