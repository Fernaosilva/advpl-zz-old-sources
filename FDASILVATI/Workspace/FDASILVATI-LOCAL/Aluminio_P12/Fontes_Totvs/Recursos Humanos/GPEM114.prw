#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'GPEM114.CH'

/*/{Protheus.doc} GPEM114
	Fun็ใo responsแvel pela gera็ใo da contabiliza็ใo da folha
	em arquivo(TXT ou XML)
@author PHILIPE.POMPEU
@since 27/07/2016
@version P11
@param cMesAnoCtab, caractere, MesAno contแbil(ex: 092014)
@param cFilConDe, caractere, Filtro de Filial De
@param cFilConAte, caractere, Filtro de Filial At้
@return Nil, valor nulo
/*/
Function GPEM114(cMesAnoCtab, cFilConDe, cFilConAte)
	Local lIntegra	:= SuperGetMv("MV_RHCONEX",,.F.)	
	Private lIntegDef	:= FindFunction("GETROTINTEG") .And. FindFunction("FWHASEAI")	
	Private lErpLogix	:= SuperGetMv("MV_ERPLOGI",,"2") == "1"
	Default cFilConDe		:= cFilAnt
	Default cFilConAte	:= cFilAnt
	Default cMesAnoCtab	:= ""	
	
	lErpLogix		:= IIF(Type("lErpLogix") == "U",SuperGetMv("MV_ERPLOGI",,"2") == "1",lErpLogix)
	cMesAnoCtab	:= GetMesAno(IIF(Type("dDataBase") == "D",dDataBase,Date()))	
	
	If lIntegra		
		
		if(lIntegDef)
			lIntegDef := FWHasEAI("CTBA102", .T.)								
		endIf
		
		if(Type("cLote") == "U")
			Private cLote	:= ""
			cLote := Gpem110LoteCont( "GPE" , cFilAnt )
		endIf
		if(Type("INCLUI") == "U")
			Private INCLUI		:= .T.
		endIf		
		if(Type("ALTERA") == "U")
			Private ALTERA		:= .T.
		endIf		
		
		/*Quando vindo do GPEM110 nใo permite altera็ใo dos filtros.*/
		Private lEditFiltr := !IsInCallStack("GPEM110")
				   			
		MontaTela(@cMesAnoCtab, @cFilConDe, @cFilConAte)
	EndIf
	
Return

/*/{Protheus.doc} MontaTela
	Monta a interface grแfica responsแvel pela gera็ใo do arquivo;
	Essa fun็ใo existia no GPEM110 com outro nome e foi movida p/ o
	GPEM114.
@author philipe.pompeu
@since 27/07/2016
@version P11
@param cCompetencia, character, (Descri็ใo do parโmetro)
@param cFilConDe, character, (Descri็ใo do parโmetro)
@param cFilConAte, character, (Descri็ใo do parโmetro)
@return ${return}, ${return_description}
/*/
Static Function MontaTela(cCompetencia, cFilConDe, cFilConAte)
	Local oDlgMain	:= Nil
	Local nOpca		:= 0
	Local oDirPesq	:= Nil
	Local cDirPesq	:= SuperGetMv("MV_PASCON",,"")
	Local cHist		:= "000"
	Local oHist		:= Nil	
	Local aFolder 	:= {}
	Local oFolder 	:= Nil
	Local oPanel 		:= Nil	
	Local oComp
	Local oFilDe
	Local oFilAte
	/*Variaveis para Dimensionar Tela*/	
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize		:= {}
	Local aObjCoords	:= {}
	/*----*/	
	Local bSet15	:= {|| lRet := GeraArquivo(cDirPesq, cCompetencia ,cHist, cFilConDe, cFilConAte,(oFolder:nOption = 2)),If(lRet,oDlgMain:End(),)}
	Local bSet24	:= {|| oDlgMain:End()}
	Local aHeader := {}
	Private oGreen:= LoadBitmap( GetResources(), "BR_VERDE")
	Private oRed	:= LoadBitmap( GetResources(), "BR_VERMELHO")
	Private aCols	:= {}
	Private oGet	:= Nil
	
	/*Monta as Dimensoes dos Objetos*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )	
	
	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi(STR0003) FROM  0,0 TO aAdvSize[1]+500,aAdvSize[1]+800 OF oMainWnd PIXEL //"Integra็ใo Contแbil - Protheus GPE X Sistema Externo"
	oPanel:= TPanel():New(01,01,"",oDlgMain,oDlgMain:oFont,.T.,,,,0,40,.T.)
	oPanel:Align := CONTROL_ALIGN_TOP
	
	@ aObjSize[1,1] + 05, aObjSize[1,1]+5	SAY OemToAnsi(STR0032)Of oPanel PIXEL
	@ aObjSize[1,1] + 05, aObjSize[1,1]+45	MSGET oComp VAR cCompetencia	Of oPanel PIXEL SIZE 30,5 WHEN lEditFiltr
	
	@ aObjSize[1,1] + 05, aObjSize[1,1]+95		SAY OemToAnsi(STR0014) 	Of oPanel PIXEL 	//"C๓digo do Hist๓rico Padrใo: "
	@ aObjSize[1,1] + 05, aObjSize[1,1]+170	MSGET oHist VAR cHist 	Of oPanel PIXEL SIZE 18,5 PICTURE "999" F3 "CT8"
	
	@ aObjSize[1,1] + 20, aObjSize[1,1]+5	SAY OemToAnsi(STR0033) Of oPanel PIXEL
	@ aObjSize[1,1] + 20, aObjSize[1,1]+45	MSGET oFilDe VAR cFilConDe	Of oPanel PIXEL SIZE 30,5 F3 "XM0"  WHEN lEditFiltr
	
	@ aObjSize[1,1] + 20, aObjSize[1,1]+95 	SAY OemToAnsi(STR0034) Of oPanel PIXEL
	@ aObjSize[1,1] + 20, aObjSize[1,1]+125	MSGET oFilAte VAR cFilConAte	Of oPanel PIXEL SIZE 30,5 F3 'XM0'  WHEN lEditFiltr
	
	aFolder :=	{"TXT","XML(EAI)"}
	oFolder := TFolder():New(41, 01, aFolder, aFolder, oDlgMain,,,, .T., .F., 0,((aAdvSize[1]+500)*0.40))
	oFolder:Align := CONTROL_ALIGN_TOP
	
	if(lIntegDef)
		oFolder:SetOption(2)
		oFolder:aEnable(1, .F.)
		oFolder:aEnable(2, .T.)
	else
		oFolder:aEnable(1, .T.)
		oFolder:aEnable(2, .F.)
	endIf
	
	aEval(oFolder:aDialogs,{|x|x:oFont := oDlgMain:oFont})
		
	@ aObjSize[1,1] + 5, aObjSize[1,1] + 5 SAY OemToAnsi(STR0004) Of oFolder:aDialogs[1] PIXEL //"Serใo exportadas as informa็๕es contabilizadas no GPE (Lote 008890) da Tabela CT2 com as seguintes informa็๕es separadas por pipe (|)"
		
	if(lErpLogix)
		@ aObjSize[1,1] + 15 , aObjSize[1,1]+5 SAY OemToAnsi(STR0005) Of oFolder:aDialogs[1] PIXEL //" - Empresa Sistema Externo"
		@ aObjSize[1,1] + 25 , aObjSize[1,1]+5 SAY OemToAnsi(STR0006) Of oFolder:aDialogs[1] PIXEL //" - N๚mero do Lote"
		@ aObjSize[1,1] + 35 , aObjSize[1,1]+5 SAY OemToAnsi(STR0007) Of oFolder:aDialogs[1] PIXEL //" - C๓digo do sistema (fixo GPE)"
		@ aObjSize[1,1] + 45 , aObjSize[1,1]+5 SAY OemToAnsi(STR0008) Of oFolder:aDialogs[1] PIXEL //" - Data de refer๊ncia"
		@ aObjSize[1,1] + 55 , aObjSize[1,1]+5 SAY OemToAnsi(STR0009) Of oFolder:aDialogs[1] PIXEL //" - N๚mero da Conta"
		@ aObjSize[1,1] + 65 , aObjSize[1,1]+5 SAY OemToAnsi(STR0010) Of oFolder:aDialogs[1] PIXEL //" - Tipo de Lan็amento"
		@ aObjSize[1,1] + 75 , aObjSize[1,1]+5 SAY OemToAnsi(STR0011) Of oFolder:aDialogs[1] PIXEL //" - Data de Movimento"
		@ aObjSize[1,1] + 85 , aObjSize[1,1]+5 SAY OemToAnsi(STR0012) Of oFolder:aDialogs[1] PIXEL //" - Valor do Lan็amento"
		@ aObjSize[1,1] + 95 , aObjSize[1,1]+5 SAY OemToAnsi(STR0013) Of oFolder:aDialogs[1] PIXEL //" - C๓digo do Rateio (fixo 0)"
		@ aObjSize[1,1] + 105, aObjSize[1,1]+5 SAY OemToAnsi(STR0015) Of oFolder:aDialogs[1] PIXEL //" - Texto Complementar"
		@ aObjSize[1,1] + 115, aObjSize[1,1]+5 SAY OemToAnsi(STR0016) Of oFolder:aDialogs[1] PIXEL //" - Situa็ใo do Lan็amento (fixo N)"
		@ aObjSize[1,1] + 125, aObjSize[1,1]+5 SAY OemToAnsi(STR0017) Of oFolder:aDialogs[1] PIXEL //" - Item Contแbil"	
	else
		@ aObjSize[1,1] + 15 , aObjSize[1,1]+5 SAY OemToAnsi(STR0025) Of oFolder:aDialogs[1] PIXEL //" - Empresa Protheus"
		@ aObjSize[1,1] + 25 , aObjSize[1,1]+5 SAY OemToAnsi(STR0026) Of oFolder:aDialogs[1] PIXEL //" - Filial Protheus"		
		@ aObjSize[1,1] + 35 , aObjSize[1,1]+5 SAY OemToAnsi(STR0006) Of oFolder:aDialogs[1] PIXEL //" - N๚mero do Lote"
		@ aObjSize[1,1] + 45 , aObjSize[1,1]+5 SAY OemToAnsi(STR0007) Of oFolder:aDialogs[1] PIXEL //" - C๓digo do sistema (fixo GPE)"
		@ aObjSize[1,1] + 55 , aObjSize[1,1]+5 SAY OemToAnsi(STR0008) Of oFolder:aDialogs[1] PIXEL //" - Data de refer๊ncia"
		@ aObjSize[1,1] + 65 , aObjSize[1,1]+5 SAY OemToAnsi(STR0009)+ OemToAnsi(STR0027) Of oFolder:aDialogs[1] PIXEL //" - N๚mero da Conta"#" Debito, caso houver"
		@ aObjSize[1,1] + 75 , aObjSize[1,1]+5 SAY OemToAnsi(STR0009)+ OemToAnsi(STR0028) Of oFolder:aDialogs[1] PIXEL //" - N๚mero da Conta"#" Credito, caso houver"
		@ aObjSize[1,1] + 85 , aObjSize[1,1]+5 SAY OemToAnsi(STR0010) Of oFolder:aDialogs[1] PIXEL //" - Tipo de Lan็amento"
		@ aObjSize[1,1] + 95 , aObjSize[1,1]+5 SAY OemToAnsi(STR0011) Of oFolder:aDialogs[1] PIXEL //" - Data de Movimento"
		@ aObjSize[1,1] + 105, aObjSize[1,1]+5 SAY OemToAnsi(STR0012) Of oFolder:aDialogs[1] PIXEL //" - Valor do Lan็amento"
		@ aObjSize[1,1] + 115, aObjSize[1,1]+5 SAY OemToAnsi(STR0013) Of oFolder:aDialogs[1] PIXEL //" - C๓digo do Rateio (fixo 0)"
		@ aObjSize[1,1] + 125, aObjSize[1,1]+5 SAY OemToAnsi(STR0015) Of oFolder:aDialogs[1] PIXEL //" - Texto Complementar"
		@ aObjSize[1,1] + 135, aObjSize[1,1]+5 SAY OemToAnsi(STR0016) Of oFolder:aDialogs[1] PIXEL //" - Situa็ใo do Lan็amento (fixo N)"
		@ aObjSize[1,1] + 145, aObjSize[1,1]+5 SAY OemToAnsi(STR0017)+ OemToAnsi(STR0027) Of oFolder:aDialogs[1] PIXEL //" - Item Contแbil"#" Debito, caso houver"
		@ aObjSize[1,1] + 155, aObjSize[1,1]+5 SAY OemToAnsi(STR0017)+ OemToAnsi(STR0028)	Of oFolder:aDialogs[1] PIXEL //" - Item Contแbil"#" Credito, caso houver"
	endIf	
	
	@ aObjSize[1,1] + 165, aObjSize[1,1]+130	SAY OemToAnsi(STR0018) 	Of oFolder:aDialogs[1] PIXEL 	//"Destino: "
	@ aObjSize[1,1] + 165, aObjSize[1,1]+155	MSGET oDirPesq VAR cDirPesq	PICTURE "@!"  Of oFolder:aDialogs[1] PIXEL SIZE 100,7
	@ (aObjSize[1,1] + 162)*2, (aObjSize[1,1]+252)*2 	BTNBMP oBtn1 NAME "S4WB058N" SIZE 72,30 ACTION GetDirPesq(@cDirPesq)	 OF oFolder:aDialogs[1] PIXEL	
	
	
	@ aObjSize[1,1] + 5, aObjSize[1,1] + 5 SAY OemToAnsi(STR0031) Of oFolder:aDialogs[2] PIXEL
	
	aAdd(aHeader,{"OK?"					,"OK"		,"@BMP",05,0,"",,"C",,})
	aAdd(aHeader,{OemToAnsi(STR0035)	,"DESCR"	,""		,150,0,"",,"C",,})	
	
	oGet := MsNewGetDados():New(10,5,120,100,,/*cLinhaOk*/,/*cTudoOk*/,/*cIniCpos*/,{},;
									0,999,/*cFieldOk*/,/*cSuperDel*/,/*"AllwaysTrue"*/,oFolder:aDialogs[2],aHeader,aCols)
	oGet:oBrowse:Align := CONTROL_ALIGN_BOTTOM
	oGet:Enable()
	oGet:GoTop()
	
	ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar( oDlgMain , bSet15 , bSet24 ) CENTERED
	
	PutMv("MV_PASCON",cDirPesq)	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetDirPesq     บAutor  ณLeandro Drumond  บ Data ณ  23/01/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o diretorio selecionado pelo usuario.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetDirPesq(cDirPesq)

	_oWnd := GetWndDefault()
	
	cDirPesq:=cGetFile(OemToAnsi(STR0019),OemToAnsi(STR0020),0,,.F.,GETF_LOCALHARD + GETF_RETDIRECTORY)
	
	If _oWnd != Nil
		GetdRefresh()
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraArquivo   บAutor  ณLeandro Drumond  บ Data ณ  23/01/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo para integracao com LOGIX.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GeraArquivo(cDirPesq, cCompetencia, cHist, cFilConDe, cFilConAte,lUsaEai)
	Local aAreas 	:= {SM0->(GetArea()),GetArea()}
	Local aStruCT2 	:= CT2->(dbStruct())
	Local aItemAux	:= {}
	Local aContaD	:= {}
	Local aContaC	:= {}
	Local cQuery	:= ""
	Local cWhere	:= ""
	Local cFilAux	:= ""
	Local cFilLog	:= ""
	Local cFilLogA	:= ""
	Local cItemD	:= ""
	Local cItemC	:= ""
	Local cItemAux	:= ""
	Local cArquivo 	:= ""
	Local cMsg		:= ""
	Local cContaD	:= ""
	Local cContaC	:= ""
	Local cAliasTrb := GetNextAlias()
	Local dDataIni  := CtoD("01/"+SubStr(cCompetencia,1,2)+"/"+SubStr(cCompetencia,3,4))
	Local dDataFim  := CtoD(StrZero(f_UltDia(dDataIni),2)+"/"+SubStr(cCompetencia,1,2)+"/"+SubStr(cCompetencia,3,4))
	Local nArq		:= 0
	Local nX		:= 0
	Local cLoteCT2	:= ""
	Local dDataLanc	:= CtoD("//") 
	Local cLote1		:= ""
	Local cSubLote	:= ""
	Local cDoc			:= ""
	Local cFilOrig	:= cFilAnt	
	Default lUsaEai := .F.
	
	if(lUsaEai)
		SM0->(DbSetOrder(1))	
	endIf
	
	If Empty(cDirPesq)  .And. !lUsaEai
		MsgInfo( STR0024, STR0002 ) // Atencao#"Diret๓rio de destino nใo especificado"
		Return .F.
	EndIf
	
	cLoteCT2 := PadL(allTrim(cLote), tamsx3("CT2_LOTE")[1], "0")
	
	cWhere := "		CT2_FILIAL >= '" + xFilial("CT2",cFilConDe) + "' AND CT2_FILIAL <= '" + xFilial("CT2",cFilConAte) + "' AND "
	cWhere += "		CT2_DATA >= '" + DtoS(dDataIni) + "' AND CT2_DATA <= '" + Dtos(dDataFim) + "' AND "
	cWhere += "		CT2_LOTE = '"+cLoteCT2+"' AND "
	cWhere += "		D_E_L_E_T_=' ' "
	
	cQuery := "SELECT "
	if(lUsaEai)
		cQuery += " DISTINCT CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC "
	else
		cQuery += " * "
	endIf
	
	cQuery += " FROM " + InitSqlName( "CT2" ) + " WHERE "
	cQuery += cWhere
	cQuery += " AND CT2_SEQUEN = ( SELECT MAX(CT2_SEQUEN) FROM " + InitSqlName("CT2") + " WHERE " + cWhere + " ) "
	cQuery += "		ORDER BY CT2_FILIAL, CT2_DATA "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTrb)
	if(lUsaEai)
		TcSetField(cAliasTrb,"CT2_DATA","D")	
	else
		For nX := 1 To Len(aStruCT2)
			If ( aStruCT2[nX,2] <> "C" )
				TcSetField(cAliasTrb,aStruCT2[nX,1],aStruCT2[nX,2],aStruCT2[nX,3],aStruCT2[nX,4])
			EndIf
		Next nX
	endIf
	
	dbSelectArea(cAliasTrb)
	If (cAliasTrb)->( !Eof() )	
		While (cAliasTrb)->( !Eof() )
			
			if(lUsaEai)/*Nesse caso ao inv้s de gerar o arquivo .txt ele vai gerar a mensagem ๚nica*/			
				if((cAliasTrb)->CT2_FILIAL != xFilial("CT2"))/*Caso a Filial seja diferente muda*/
					SM0->(DbSeek(cEmpAnt + AllTrim((cAliasTrb)->CT2_FILIAL)))
					cFilAnt := PadR(SM0->M0_CODFIL,FWSizeFilial())
				endIf
							
				dDataLanc	:= (cAliasTrb)->CT2_DATA 
				cLote1		:= (cAliasTrb)->CT2_LOTE
				cSubLote	:= (cAliasTrb)->CT2_SBLOTE
				cDoc		:= (cAliasTrb)->CT2_DOC			
				Private aReturn := {}			
								
				/*Seta variaveis como falsas p/ que o CTBA102 entenda que deve enviar um XML de delecao*/
				INCLUI := .F.
				ALTERA := .F.				
				/*Tenta executar a exclusใo antes do envio, caso exista.*/				
				MsAguarde({||aReturn := CT102EAI(dDataLanc, cLote1, cSubLote, cDoc, cHist, "GPE")},"Aguarde","Processando[1]")				
				
				/*Se a mensagem retornou .F. eh porque nao foi possํvel efetuar a exclusao.
				Obs.:Quando nao ha registro a ser deletado o Logix retorna .T., dessa forma soh dah erro 
				quando realmente houver registro e ele nao puder ser deletado.*/
				if!(aReturn[1])
					aAdd(aCols,{oRed,Left(aReturn[2],99),.F.})
					
					oGet:SetArray(aCols,.T.)
		    		oGet:Refresh()
		    	else
					aSize(aReturn,0)		
					INCLUI := .T.
					ALTERA := .T.
					/*Realiza o envio*/
					MsAguarde({||aReturn := CT102EAI(dDataLanc, cLote1, cSubLote, cDoc, cHist, "GPE")},"Aguarde","Processando[2]")
					
					aAdd(aCols,{IIF(aReturn[1],oGreen,oRed),Left(aReturn[2],99),.F.})
					
					oGet:SetArray(aCols,.T.)
		    		oGet:Refresh()		    				
				endIf				
	    		
				if(cFilAnt != cFilOrig) /*Restaura a Filial*/
					cFilAnt := cFilOrig
				endIf			
			else		
				If !cFilAux == (cAliasTrb)->CT2_FILIAL
					cFilAux := (cAliasTrb)->CT2_FILIAL
					cFilLogA := GetFilEAI(cEmpAnt,cFilAux)
					If !(cFilLogA == cFilLog)
						If !Empty(cFilLog)
							FClose(nArq)
						EndIf
						cFilLog := cFilLogA
						cArquivo:= cDirPesq + AllTrim(STRTRAN(cFilLog,"|","")) + "GPE" + substr((cAliasTrb)->CT2_SEQUEN,8,3) + ".CON"
						nArq := FCREATE(cArquivo, 0, , .F.)//Quarto parametro define que o arquivo sera criado com o nome id๊ntico ao que estแ sendo passado.
						If Ferror() # 0 .And. nArq = -1 
							cMsg := OemToAnsi(STR0021) + STR(Ferror(),3) //-- "Erro de Gravacao do Arquivo - Codigo DOS: "
							MsgInfo( cMsg, STR0002 ) // Atencao
							Return(.F.)
						EndIf				
					EndIf
					If Empty(cFilLog)
						MsgInfo(  OemToAnsi(STR0022),STR0001 ) //Aviso#Nใo hแ DE/PARA de c๓digos entre Empresa/Filial Protheus X Empresa Externa (APCFG050) no Configurador.
						Exit
					EndIf
				EndIf
				If lErpLogix
					If (cAliasTrb)->CT2_DC $ "1|3"
						If Empty((cAliasTrb)->CT2_ITEMD)
							cItemD	:= "0|0|0|0
						Else
							cItemAux := If(Len((cAliasTrb)->CT2_ITEMD) < 8,(cAliasTrb)->CT2_ITEMD + Space(8-(Len((cAliasTrb)->CT2_ITEMD))),(cAliasTrb)->CT2_ITEMD)
							aItemAux := {If(Empty(SubStr(cItemAux,1,2)),"0",AllTrim(SubStr(cItemAux,1,2))),If(Empty(SubStr(cItemAux,3,2)),"0",AllTrim(SubStr(cItemAux,3,2))),If(Empty(SubStr(cItemAux,5,2)),"0",AllTrim(SubStr(cItemAux,5,2))),If(Empty(SubStr(cItemAux,7,2)),"0",AllTrim(SubStr(cItemAux,7,2)))}
							cItemD   := aItemAux[1] + "|" + aItemAux[2] + "|" + aItemAux[3] + "|" + aItemAux[4]
						EndIf
						cContaD := CFGA070Ext( "LOGIX", 'CT1', 'CT1_CONTA', cEmpAnt + "|" + xFilial("CT1") + "|" + (cAliasTrb)->CT2_DEBITO)
						If Empty(cContaD)
							cContaD := (cAliasTrb)->CT2_DEBITO
						Else
							aContaD := Separa(cContaD,"|")
							If Len(aContaD) > 1
								cContaD := aContaD[2]
							Else
								cContaD := aContaD[1]
							EndIf
						EndIf
						cLinha := AllTrim(cFilLog) + "|" + AllTrim((cAliasTrb)->CT2_SEQUEN) + "|" + "GPE" + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + AllTrim(cContaD) + "|" + "D" + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + CVALTOCHAR((cAliasTrb)->CT2_VALOR) + "|" + "0" + "|" + cHist + "|" + AllTrim((cAliasTrb)->CT2_HIST) + "|" + "N" + "|" + cItemD + CRLF
						Fwrite( nArq, cLinha )
					EndIf
					If (cAliasTrb)->CT2_DC $ "2|3"
						If Empty((cAliasTrb)->CT2_ITEMC)
							cItemC	:= "0|0|0|0
						Else
							cItemAux := If(Len((cAliasTrb)->CT2_ITEMC) < 8,(cAliasTrb)->CT2_ITEMC + Space(8-(Len((cAliasTrb)->CT2_ITEMC))),(cAliasTrb)->CT2_ITEMC)
							aItemAux := {If(Empty(SubStr(cItemAux,1,2)),"0",AllTrim(SubStr(cItemAux,1,2))),If(Empty(SubStr(cItemAux,3,2)),"0",AllTrim(SubStr(cItemAux,3,2))),If(Empty(SubStr(cItemAux,5,2)),"0",AllTrim(SubStr(cItemAux,5,2))),If(Empty(SubStr(cItemAux,7,2)),"0",AllTrim(SubStr(cItemAux,7,2)))}
							cItemC   := aItemAux[1] + "|" + aItemAux[2] + "|" + aItemAux[3] + "|" + aItemAux[4]
						EndIf
						cContaC := CFGA070Ext( "LOGIX", 'CT1', 'CT1_CONTA', cEmpAnt + "|" + xFilial("CT1") + "|" + (cAliasTrb)->CT2_CREDITO)
						If Empty(cContaC)
							cContaC := (cAliasTrb)->CT2_CREDITO
						Else
							aContaC := Separa(cContaC,"|")
							If Len(aContaC) > 1
								cContaC := aContaC[2]
							Else
								cContaC := aContaC[1]
							EndIf
						EndIf
						cLinha := AllTrim(cFilLog) + "|" + AllTrim((cAliasTrb)->CT2_SEQUEN) + "|" + "GPE" + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + AllTrim(cContaC) + "|" + "C" + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + CVALTOCHAR((cAliasTrb)->CT2_VALOR) + "|" + "0" + "|" + cHist + "|" + AllTrim((cAliasTrb)->CT2_HIST) + "|" + "N" + "|" + cItemC + CRLF
						Fwrite( nArq, cLinha )
					EndIf
				Else
					cLinha := AllTrim(cFilLog) + "|" + AllTrim((cAliasTrb)->CT2_SEQUEN) + "|" + "GPE" + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + AllTrim((cAliasTrb)->CT2_DEBITO) + "|" + AllTrim((cAliasTrb)->CT2_CREDITO) + "|" + AllTrim((cAliasTrb)->CT2_DC) + "|" + DtoC((cAliasTrb)->CT2_DATA) + "|" + CVALTOCHAR((cAliasTrb)->CT2_VALOR) + "|" + "0" + "|" + cHist + "|" + AllTrim((cAliasTrb)->CT2_HIST) + "|" + "N" + "|" + AllTrim((cAliasTrb)->CT2_ITEMD) + "|" + AllTrim((cAliasTrb)->CT2_ITEMC) + CRLF
					Fwrite( nArq, cLinha )
				EndIf
			endIf		
	
			dbSelectArea(cAliasTrb)
			dbSkip()
		EndDo
		If (nArq != 0)	
			MsgInfo(  "Arquivo ["+ cArquivo + "] gerado com sucesso.", STR0001 )
			FClose(nArq)
		EndIf
	Else
		MsgInfo(  OemToAnsi(STR0023), STR0001 ) //Aviso#Nใo existem informa็~eos para serem contabilizadas no Sistema Externo.
	EndIf
	
	aEval(aAreas,{|x|RestArea(x)})
Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetFilEAI  บAutor  ณLeandro Drumond  บ Data ณ  23/01/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarregar informacoes do DE/PARA de empresa/filial LOGIX.    บฑฑ
ฑฑบ          ณFrame nao dispoe de nenhuma funcao para tal                 บฑฑ
ฑฑบ          ณFWEAIEMPFIL, que nao possui documentacao, eh usada apenas p/บฑฑ
ฑฑบ          ณobter a empresa filial protheus.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetFilEAI(cEmpPrt,cFilPrt)
	Local aArea 	:= GetArea()
	Local cFilRet   := ""
	
	If lErpLogix
		DbSelectArea('XXD')
		DbSetOrder(2)
		
		If DbSeek(RhTamFilial(xFilial('XXD'))+cEmpPrt+RhTamFilial(cFilPrt))
			cFilRet := XXD_COMPA
		ElseIf DbSeek(cEmpPrt+RhTamFilial(cFilPrt))
			cFilRet := XXD_COMPA
		EndIf
		
		//Ponto de entrada que permite customizar 
		//o codigo de filial utilizado no retorno
		If ExistBlock("GP110LgxF")
			cFilRet := ExecBlock("GP110LgxF", .F., .F.,{cFilPrt})
		EndIf	
	Else
		cFilRet := cEmpPrt + "|" + cFilPrt
	EndIf
	
	RestArea(aArea)
Return cFilRet

/*/{Protheus.doc} GetMesAno
	Retorna cMesAno(MMAAAA), ao contraio da funcao MesAno, que retorna cAnoMes(AAAAMM)
@author PHILIPE.POMPEU
@since 27/05/2016
@version P11
@param dData, data, valor do tipo Data
@return cMesAno, caractere, valor no formato MMAAAA
/*/
Static Function GetMesAno(dData)
	Local cMesAno := "" 
	Default dData := IIF((Type('dDatabase') == 'D'), dDatabase, Date())
	
	cMesAno := StrZero(Month(dData),2) + cValToChar(Year(dData))
	
Return cMesAno