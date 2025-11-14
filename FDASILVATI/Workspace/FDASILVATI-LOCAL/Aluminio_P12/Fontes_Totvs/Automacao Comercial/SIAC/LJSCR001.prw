#INCLUDE "TOTVS.CH"
#INCLUDE "LJSCR001.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJSCR001  ºAutor  ³Microsiga           º Data ³  04/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJSCR001()
	Local oReport
	
	//criamos o grupo de perguntas, caso ele nao exista
	If Empty(MV_PAR01)
		AtuSX1()	
	EndIf
	
	//exibe as perguntas assim que o usuario acessar a rotina
	Pergunte("LJSCR001", .T.)
	
	//instanciamos o objeto ReportDef
	oReport := ReportDef()
	
	oReport:PrintDialog()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Microsiga           º Data ³  04/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
Local cTitulo	:= "[LJSCR001] - " + STR0001	//"Produto x Tributação"

oReport := TReport():New('LJSCR001', cTitulo, , {|oReport| PrintReport(oReport)},STR0002)
//"Este relatório exibe as principais informações dos produtos e suas respectivas tributações. Auxiliando inclusive no preenchimento da tabela DPTributacaoProtheus do módulo Integrador"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
oReport:ShowHeader()
oReport:SetParam("LJSCR001")

	//-------------------------------
	//SECAO  PRINCIPAL - TRIBUTACAO
	//-------------------------------
	oSectionA := TRSection():New( oReport, "TRIBUTACAO", {"SB0","SB1","MBM","LJSCR001"} )
	oSectionA:SetTotalInLine(.F.)
	
	TRCell():New(oSectionA, "B0_FILIAL"		, "SB0"		, GetSx3Cache("B0_FILIAL", "X3_TITULO" ) )
	TRCell():new(oSectionA, "MBM_LJSIAC"	, "SB1"		, GetSx3Cache("MBM_LJSIAC","X3_TITULO" ) )
	TRCell():new(oSectionA, "B1_TS"			, "SB1"		, GetSx3Cache("B1_TS", "X3_TITULO") )
	TRCell():new(oSectionA, "LEGTRIB"		, "LJSCR001", "Legenda"					,	"", 1)
	TRCell():new(oSectionA, "CODTRIBEXT"	, "LJSCR001", "codTributacaoExterna"	, 	"", 7,,,,,,,,,,,.T.)
	TRCell():new(oSectionA, "PERCIMP"		, "LJSCR001", "percImposto"				, 	"", 5,,,,,,,,,,,.T.)
	TRCell():new(oSectionA, "IDTRIB"		, ""		, "idTributacao"			, 	"", 2,,,,,,,,,,,.T.)
	
		//---------------------
		//SUB-SECAO - PRODUTOS
		//---------------------
		oSectionA1 := TRSection():New( oSectionA, "PRODUTOS", {"SB1", "SB0", "LJSCR001"} )
		oSectionA1:SetTotalInLine(.F.)
	
		TRCell():new(oSectionA1, "B1_COD"		, "SB1"	)
		TRCell():new(oSectionA1, "B1_DESC"		, "SB1"	)
		TRCell():new(oSectionA1, "B1_SETOR"		, "SB1"	)
		TRCell():new(oSectionA1, "B1_ORIGEM"	, "SB1"	)
		TRCell():new(oSectionA1, "B1_POSIPI"	, "SB1"	)
		TRCell():new(oSectionA1, "B1_CODBAR"	, "SB1"	)	
		TRCell():new(oSectionA1, "EAN13OK"		, ""	, "EAN-13", "", 3)	
		TRCell():new(oSectionA1, "B0_DATA1"		, "SB0"	)
		TRCell():new(oSectionA1, "B0_PRV1"		, "SB0"	)
		TRCell():new(oSectionA1, "DATAVIG"		, "LJSCR001", "Data em Vigência"	,PesqPict("SB0", "B0_DATA1"), 08)
		TRCell():new(oSectionA1, "PRECOVIG"		, "LJSCR001", "Preço em Vigência"	,PesqPict("SB0", "B0_PRV1" ), 14)	
		TRCell():new(oSectionA1, "UG_PRODUTO"	, "SUG"	, "Produto Associado")

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Microsiga           º Data ³  04/07/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)
Local cArqTRB	:= ""
Local cAliasTRB	:= "LJSCR001"
Local lRet		:= .F.
Local oSectionA := Nil
Local oSectionA1:= Nil

//SECAO PRINCIPAL
oSectionA	:= oReport:Section(1)

//SUB SECAO
oSectionA1 	:= oReport:Section(1):Section(1)

//define quais secoes serao ocultadas
If MV_PAR03 == 2		//imprimir TRIBUTACAO
	//oculta a secao PRODUTOS
	oSectionA1:Hide()		
ElseIf MV_PAR03 == 3	//imprimir PRODUTOS
	//oculta a secao TRIBUTACAO
	oSectionA:Hide()		
EndIf

//-----------------------------------------------
//cria um arquivo temporario atraves de uma query
//-----------------------------------------------
lRet := ScCriaTRB(@cArqTRB, cAliasTRB)

If lRet

	//seta o contador
	oReport:SetMeter( LJSCR001->(LastRec()) )
	
	DbSelectArea("LJSCR001")
	LJSCR001->( DbGoTop() )	
	
	While LJSCR001->( !Eof() ) 

		If oReport:Cancel()
			Exit
		EndIf		

		//-----------------------------
		//impressao da secao TRIBUTACAO
		//-----------------------------
		oSectionA:Init()
		
		//setamos os valores das celulas da sessao tributacao
		oSectionA:Cell("B0_FILIAL"):SetValue(LJSCR001->B0_FILIAL)
		oSectionA:Cell("B0_FILIAL"):SetAlign("CENTER")
		
		oSectionA:Cell("MBM_LJSIAC"):SetValue(LJSCR001->MBM_LJSIAC)
		oSectionA:Cell("MBM_LJSIAC"):SetAlign("CENTER")
		
		oSectionA:Cell("B1_TS"):SetValue(LJSCR001->B1_TS)
		oSectionA:Cell("B1_TS"):SetAlign("CENTER")
		
		oSectionA:Cell("LEGTRIB"):SetValue(LJSCR001->LEGTRIB)
		oSectionA:Cell("LEGTRIB"):SetAlign("CENTER")
		
		oSectionA:Cell("CODTRIBEXT"):SetValue(LJSCR001->CODTRIBEXT)
		oSectionA:Cell("CODTRIBEXT"):SetAlign("CENTER")
		
		oSectionA:Cell("PERCIMP"):SetValue( LJSCR001->PERCIMP )
		oSectionA:Cell("PERCIMP"):SetAlign("RIGHT")
		
		//imprime os dados
		oSectionA:PrintLine()
		
		//finaliza a secao de tributacao
		oSectionA:Finish()
		
		//---------------------------
		//impressao da secao PRODUTOS
		//---------------------------
		//iniciamos a secao dos produtos
		oSectionA1:Init()
		
		//variaveis responsaveis pela quebra de linha
		cCodTribExt	:= LJSCR001->CODTRIBEXT
		cPercImp	:= LJSCR001->PERCIMP
	
		While LJSCR001->( !Eof() ) ;
		.AND. (LJSCR001->CODTRIBEXT == cCodTribExt) ;
		.AND. (LJSCR001->PERCIMP == cPercImp)
			
			oSectionA1:Cell("B1_COD"):SetValue( LJSCR001->B1_COD )
			oSectionA1:Cell("B1_COD"):SetAlign( "CENTER" )

			oSectionA1:Cell("B1_DESC"):SetValue( LJSCR001->B1_DESC )
			oSectionA1:Cell("B1_DESC"):SetAlign( "LEFT" )
			
			oSectionA1:Cell("B1_SETOR"):SetValue( LJSCR001->B1_SETOR )
			oSectionA1:Cell("B1_SETOR"):SetAlign( "CENTER" )			
			
			oSectionA1:Cell("B1_ORIGEM"):SetValue( LJSCR001->B1_ORIGEM )
			oSectionA1:Cell("B1_ORIGEM"):SetAlign( "CENTER" )
			
			oSectionA1:Cell("B1_POSIPI"):SetValue( LJSCR001->B1_POSIPI )
			oSectionA1:Cell("B1_POSIPI"):SetAlign( "LEFT" )
			
			oSectionA1:Cell("B1_CODBAR"):SetValue( LJSCR001->B1_CODBAR )
			oSectionA1:Cell("B1_CODBAR"):SetAlign( "LEFT" )	
			
			oSectionA1:Cell("EAN13OK"):SetValue( ScEAN13Ok(LJSCR001->B1_CODBAR) )
			oSectionA1:Cell("EAN13OK"):SetAlign( "CENTER" )

			oSectionA1:Cell("B0_DATA1"):SetValue( LJSCR001->B0_DATA1 )
			oSectionA1:Cell("B0_DATA1"):SetAlign( "CENTER" )
			
			oSectionA1:Cell("B0_PRV1"):SetValue( LJSCR001->B0_PRV1 )
			oSectionA1:Cell("B0_PRV1"):SetAlign( "RIGHT" )
			
			oSectionA1:Cell("DATAVIG"):SetValue( LJSCR001->DATAVIG )
			oSectionA1:Cell("DATAVIG"):SetAlign( "CENTER" )
			
			oSectionA1:Cell("PRECOVIG"):SetValue( LJSCR001->PRECOVIG )
			oSectionA1:Cell("PRECOVIG"):SetAlign( "RIGHT" )
						
			oSectionA1:Cell("UG_PRODUTO"):SetValue( LJSCR001->UG_PRODUTO )
			oSectionA1:Cell("UG_PRODUTO"):SetAlign( "LEFT" )			
			
			oSectionA1:PrintLine()
			
			LJSCR001->( DbSkip() )			
			
			//incrementa o contador
			oReport:IncMeter()
		EndDo

		//finalizamos a secao dos produtos
		oSectionA1:Finish()
		
		//pulamos uma linha
		oReport:SkipLine()
    EndDo

Else
	MsgAlert(STR0003)	//"Não foi possível criar a tabela temporária"
EndIf

//fechamos o alias e apagamos o arquivo de trabalho
If !Empty(cArqTrb)
	DbSelectArea("LJSCR001")
	LJSCR001->( DbCloseArea() )
	FErase( cArqTrb + GetDbExtension() )
	FErase( cArqTrb + OrdBagExt() )
EndIf

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} SCGetAliq
Instancia objetos do Webservice de produtos
@param   cPrefixo		Prefixo que define a tabela de produtos (SBZ ou SB1)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  Array	[1]nAliquota [2]Tipo
/*/
//--------------------------------------------------------
Static Function SCGetAliq()

Local nAliquota	:= 0			// Valor da aliquota
Local cLegenda 	:= ""	   		// Tipo de aliquota
Local aRet		:= {}

If LJSCR001->F4_ISS == "S"
	//Servico
	nAliquota := LJSCR001->B1_ALIQISS
	cLegenda := "S"
Else   
	//Substituicao Tributaria
	If LJSCR001->B1_PICMRET > 0 .OR. LJSCR001->F4_BSICMST <> 100 .AND. ;
		LJSCR001->B1_PICMENT > 0 .AND. AllTrim(LJSCR001->F4_SITTRIB) == "60"
		nAliquota := 0
		cLegenda := "F"	
		
	//Reducao
	ElseIf LJSCR001->F4_BASEICM > 0 .AND. LJSCR001->F4_BASEICM < 100
		nAliquota := LJSCR001->B0_ALIQRED
		cLegenda := "R"
			
	//Isento
	ElseIf LJSCR001->F4_LFICM == "I"
		nAliquota := 0   
		cLegenda := "I"
	
	//Nao sujeito a ICMS
	ElseIf LJSCR001->F4_LFICM == "N" .OR. LJSCR001->F4_LFICM == "O"
		nAliquota := 0
		cLegenda := "N"
		
	Else			
		//Integral
		If LJSCR001->B1_PICM <> 0
			nAliquota := LJSCR001->B1_PICM
		Else
			nAliquota := SuperGetMV("MV_ICMPAD",,0) //aliquota padrao para ICMS
		EndIf

		cLegenda := "T"
	Endif

EndIf

Aadd( aRet, nAliquota	)
Aadd( aRet, cLegenda	)

Return aRet


//----------------------------------------------------------
/*/{Protheus.doc} SCGetDtPrc
Retorna a data de vigencia e preco mais proxima do DDATABASE
@param   cAlias		Alias da tabela com os campos B0_DATAx
@author  Vendas & CRM
@version P11.5
@since   13/04/2013
@return  aDataPreco	Vetor com data e preco de vigencia
/*/
//----------------------------------------------------
Static Function ScGetDtPrc()
	Local nTabPreco	:= 1	//tabela de preco vigente
	Local nTabAux	:= 0	//tabela de preco de 1 a 9
	Local nDiffAux	:= 0	//diferenca de dias entre a database e a data da tabela de precos
	Local nDiffDia	:= 9999	//menor diferenca de dias entre a database e a tabela
	Local aDataPreco:= {}	//vetor com preco vigente[1] e data de vigencia[2]
	Local dB0Data			//data da tabela de preco de 1 a 9

	For nTabAux := 1 to 9
		dB0Data := &( "B0_DATA" + cValToChar(nTabAux) )
		
		If !Empty(dB0Data) .AND. dB0Data <= DDATABASE
			nDiffAux := DDATABASE - dB0Data			
			//se a diferenca de dias(nDiffAux) for menor que a anterior(nDiffDia)
			//atualizamos nDiffDia e utilizamos a tabela de preco (nTabPreco)
			If  nDiffAux < nDiffDia
				nDiffDia := nDiffAux
				nTabPreco := nTabAux
			EndIf
		EndIf
	Next
	
	Aadd(aDataPreco, &("B0_DATA"+ cValToChar(nTabPreco)) )
	Aadd(aDataPreco, &("B0_PRV" + cValToChar(nTabPreco)) )

Return aDataPreco


//----------------------------------------------------------
/*/{Protheus.doc} ScCriaTRB
Cria uma tabela temporaria que sera utilizada pela relatorio
@param		cArqTrb		Nome do arquivo da tabela temporaria
@param		cAliasTrb 	Alias da tabela temporaria
@author  	Vendas & CRM
@version 	P11.5
@since   	14/04/2013
@return		lRet Indica se a tabela temporaria foi criada
/*/
//-------------------------------------------------------
Static Function ScCriaTRB(cArqTrb, cAliasTRB)
	
	Local lRet		:= .T.	//indica se a tabeal temporaria foi criada	
	Local nI		:= 0	//contador
	Local aStructQry:= {}	//campos existentes no dicionario utilizados na query
	Local aStructCst:= {}	//campos customizados que nao constam no dicionario
	Local cIndexTRB	:= ""	//indice da tabela temporaria
	Local aSitTrib	:= {}	//vetor com a aliquota[1] e a legenda tributaria[2]

	Default cArqTRB	 := ""
	Default cAliasTRB:= ""
	
	//cria uma tabela temporaria atraves de uma query
	lRet := ScCriaQRY()
	
	If lRet		

		//campos existentes no SX3
	    Aadd( aStructQry, {	"SB1",{	"B1_COD"	, "B1_SETOR"	, "B1_DESC"		, "B1_UM"		,;		
									"B1_IPPT"	, "B1_PPIS"		, "B1_PCOFINS"	, "B1_ORIGEM"	,;
									"B1_POSIPI"	, "B1_MSBLQL"	, "B1_CODBAR"	, "B1_TS"		,;
									"B1_ALIQISS", "B1_PICMRET"	, "B1_PICMENT"	, "B1_PICM"}	})
	
	
	    Aadd( aStructQry, {	"SB0",{	"B0_FILIAL"	, "B0_ALIQRED"	, "B0_PRV1"	, "B0_DATA1" ,;
	    							"B0_PRV2"	, "B0_DATA2"	, "B0_PRV3"	, "B0_DATA3" ,;
									"B0_PRV4"	, "B0_DATA4"	, "B0_PRV5"	, "B0_DATA5" ,;
									"B0_PRV6"	, "B0_DATA6"	, "B0_PRV7"	, "B0_DATA7" ,;
									"B0_PRV8"	, "B0_DATA8"	, "B0_PRV9"	, "B0_DATA9"}})
		
		Aadd( aStructQry, {"SUG", {"UG_PRODUTO"}} )
		
		Aadd( aStructQry, {"SF4", {"F4_ISS", "F4_BSICMST", "F4_SITTRIB", "F4_BASEICM", "F4_LFICM"}} )
		
		Aadd( aStructQry, {"MBM", {"MBM_LJSIAC"}} )
		
		//campos customizados
		Aadd( aStructCst, {"DATAVIG"	,"D", 8, 0} )
		Aadd( aStructCst, {"PRECOVIG"	,"N",14, 2} )
		Aadd( aStructCst, {"LEGTRIB"	,"C", 1, 0} )
		Aadd( aStructCst, {"CODTRIBEXT"	,"C", 7, 0} )
		Aadd( aStructCst, {"PERCIMP"	,"C", 5, 0} )	//na gravacao, utilizar STR(nVar, 5, 2)
		
		//indice do TRB
		cIndexTRB := "B1_TS + B1_COD"
	
		//criamos a tabela temporaria ja com as informacoes retornadas da query
		//(QRYTMP indica o alias da tabela criada pela query)
		cArqTrb := LjQryToTrb( cAliasTRB, "QRYTMP", cIndexTRB, aStructQry, aStructCst )
	
		If !Empty(cArqTrb)
			
			DbSelectArea(cAliasTRB)
			&(cAliasTRB)->( DbGoTop() )
			
			While &(cAliasTRB)->( !Eof() )	
				//obtemos os valores dos campos LEGTRIB e PERCIMP
				aSitTrib := ScGetAliq()
				aDtPreco := ScGetDtPrc()
				
				//gravamos os campos customizados (seus valores nao sao retornados pela query)
				RecLock( cAliasTRB, .F. )
					Replace DATAVIG		with aDtPreco[1]
					Replace PRECOVIG	with aDtPreco[2]
					Replace LEGTRIB		with aSitTrib[2]
					Replace CODTRIBEXT	with AllTrim(LJSCR001->MBM_LJSIAC) + "." + LJSCR001->B1_TS
					Replace PERCIMP		with Str( aSitTrib[1], 5, 2 )
				&(cAliasTRB)->( MsUnlock() )
				&(cAliasTRB)->( DbSkip() )
			EndDo
		Else
			//Não foi possível criar o arquivo de trabalho
			lRet := .F.

			//fechamos a tabela temporaria gerada pela query
			QRYTMP->( DbCloseArea() )			
		EndIf
	EndIf

Return lRet


//---------------------------------------------------------------------------
/*/{Protheus.doc} ScCriaQRY
Executa a query que alimentara a tabela temporaria criada na funcao ScCriaTRB
@author  	Vendas & CRM
@version 	P11.5
@since   	14/04/2013
@return		lRet Indica se a query retornou algum registro
/*/
//--------------------------------------------------------
Static Function ScCriaQRY()
	Local lRet		:= .T.	//indica se a query retornou algum registro
	Local lSBZ		:= AliasIndic("SBZ")	//indica se a tabela SBZ existe
	Local cUnionSBZ := ""	//se SBZ existir, add os campos que fazem o UNION com a tabela SB1
	Local cWhereSBZ := ""	//se SBZ existir, add a condicao para o UNION que verifica quais produtos 
							// existem em ambas as tabelas retornando somente os produtos da SBZ

	If lSBZ
		cUnionSBZ :=	"%SELECT "											+;
						" _bz.BZ_COD		AS B1_COD," 					+;
						" _bz.BZ_TS			AS B1_TS,"	 					+;
						" _bz.BZ_ALIQISS 	AS B1_ALIQISS," 				+;
						" _bz.BZ_PICMRET 	AS B1_PICMRET," 				+;
						" _bz.BZ_PICMENT 	AS B1_PICMENT," 				+;
						" _bz.BZ_PICM 		AS B1_PICM,"   					+;
						" _bz.BZ_LOCPAD 	AS B1_LOCPAD,"					+;
						" _bz.D_E_L_E_T_	AS B1_DELETE" 					+;
						" FROM " 											+;
						RetSQLName("SBZ") + " _bz"							+;
						" WHERE _bz.BZ_FILIAL = '" + xFilial("SBZ") + "'"	+;
						" AND _bz.D_E_L_E_T_ <> '*'"						+;
						" UNION %"
		
		cWhereSBZ := "% AND NOT EXISTS (SELECT 1 FROM " + RetSQLName("SBZ") + " WHERE BZ_COD = _b1.B1_COD) %"
	Else
		cUnionSBZ := "% %"
		cWhereSBZ := "% %"
	EndIf

	If Select("QRYTMP") > 0
		QRYTMP->( DbCloseArea() )
	EndIf

	//---------------------------------------------------------------------------------------------------
	//IMPORTANTE - Se adicionar um campo a query e o mesmo existir no dicionario, ele deve ser adicionado
	//ao vetor aStructQry da funcao ScCriaTRB para que sua estrutura seja criada e ele seja alimentado
	//---------------------------------------------------------------------------------------------------

	BeginSQL Alias "QRYTMP"

		column B0_DATA1 as Date
		column B0_DATA2 as Date
		column B0_DATA3 as Date
		column B0_DATA4 as Date
		column B0_DATA5 as Date
		column B0_DATA6 as Date
		column B0_DATA7 as Date
		column B0_DATA8 as Date
		column B0_DATA9 as Date

		SELECT		
			SB1.B1_COD,
			SB1.B1_SETOR,
			SB1.B1_DESC,
			SB1.B1_UM,
			SB1.B1_IPPT,
			SB1.B1_PPIS,
			SB1.B1_PCOFINS,
			SB1.B1_ORIGEM,
			SB1.B1_POSIPI,		
			SB1.B1_MSBLQL,
			SB1.B1_CODBAR,
			
			SB0.B0_FILIAL,			
			SB0.B0_PRV1, SB0.B0_DATA1,
			SB0.B0_PRV2, SB0.B0_DATA2,
			SB0.B0_PRV3, SB0.B0_DATA3,
			SB0.B0_PRV4, SB0.B0_DATA4,
			SB0.B0_PRV5, SB0.B0_DATA5,
			SB0.B0_PRV6, SB0.B0_DATA6,
			SB0.B0_PRV7, SB0.B0_DATA7,
			SB0.B0_PRV8, SB0.B0_DATA8,
			SB0.B0_PRV9, SB0.B0_DATA9,
			SB0.B0_ALIQRED,
			
			tmp2.UG_PRODUTO,
			
			tmp.B1_TS,
			tmp.B1_ALIQISS,	
			tmp.B1_PICMRET,	
			tmp.B1_PICMENT,	
			tmp.B1_PICM,

			F4_ISS,
			F4_BSICMST,
			F4_SITTRIB,
			F4_BASEICM,
			F4_LFICM,
			
			MBM.MBM_LJSIAC
			
		FROM	
			( 
			//se SBZ existir, adiciona o conteudo da variavel cUnionSBZ a query		
			%exp:cUnionSBZ%	

			SELECT
				_b1.B1_COD		AS B1_COD,
				_b1.B1_TS		AS B1_TS,
				_b1.B1_ALIQISS	AS B1_ALIQISS,
				_b1.B1_PICMRET	AS B1_PICMRET,
				_b1.B1_PICMENT	AS B1_PICMENT,
				_b1.B1_PICM		AS B1_PICM,
				_b1.B1_LOCPAD	AS B1_LOCPAD,
				_b1.D_E_L_E_T_	AS B1_DELETE
			FROM
				%table:SB1% _b1
			WHERE _b1.B1_FILIAL = %xFilial:SB1%
				AND _b1.%notDel%

				//se SBZ existir, adiciona o conteudo da variavel cWhereSBZ a query
				%exp:cWhereSBZ%
			) AS tmp
		
		INNER JOIN
			%table:SB1% SB1
		ON SB1.B1_COD = tmp.B1_COD
			AND SB1.B1_LOCPAD = tmp.B1_LOCPAD
			AND SB1.D_E_L_E_T_ = tmp.B1_DELETE
		
		INNER JOIN
			%table:SB0% SB0
		ON SB1.B1_COD = SB0.B0_COD
			AND SB1.D_E_L_E_T_ = SB0.D_E_L_E_T_
			
		LEFT JOIN
				(select
					UG.UG_PRODUTO, 
					U1.U1_ACESSOR,
					UG.D_E_L_E_T_
				from
					%table:SUG% UG
				inner join
					%table:SU1% U1
				on UG_CODACE = U1_CODACE		
					and UG.D_E_L_E_T_ = U1.D_E_L_E_T_
					and UG.UG_FILIAL = U1.U1_FILIAL
				where UG.UG_FILIAL = %xFilial:SUG%
				) tmp2
			ON SB1.B1_COD = tmp2.UG_PRODUTO
			AND SB1.D_E_L_E_T_ = tmp2.D_E_L_E_T_
		
		INNER JOIN
			%table:SF4% SF4
		ON SB1.D_E_L_E_T_ = SF4.D_E_L_E_T_
			AND tmp.B1_TS = SF4.F4_CODIGO
			
		LEFT JOIN
			%table:MBM% MBM
		ON SB1.D_E_L_E_T_ = MBM.D_E_L_E_T_
			AND SB0.B0_FILIAL = MBM.MBM_CODFIL

		WHERE SB1.%notDel%
			AND SB1.B1_FILIAL = %xFilial:SB1%
			AND SB0.B0_FILIAL = %xFilial:SB0%
			AND SF4.F4_FILIAL = %xFilial:SF4%
			AND SB1.B1_COD BETWEEN %exp:MV_PAR01% AND %exp:MV_PAR02%

		ORDER BY tmp.B1_TS

	EndSQL

	If QRYTMP->( !Eof() )
		DbSelectArea("QRYTMP")
		QRYTMP->( DbGoTop() )
	Else	
		QRYTMP->( DbCloseArea() )
		lRet := .F.
	EndIf

Return lRet


//--------------------------------------
/*/{Protheus.doc} LjVldEAN13
Validacao do codigo EAN-13
@param		cCodBarra Codigo de Barras
@author  	Vendas & CRM
@version 	P11.5
@since   	14/04/2013
@return		lRet Valido ou nao valido
/*/
//--------------------------------------
Static Function LjVldEAN13(cCodBarras)
                                        

Local nI 		:= 0	//contador do for
Local nVal		:= 0	//valor de cada digito do codigo de barra
Local nTotal	:= 0	//soma total dos digitos do codigo de barra
Local nDigitoAux:= 0	//valor do ultimo digito que foi obtido
Local cDigitoAux:= ""	//valor do ultimo digito que foi obtido em caracter
Local cDigito	:= ""	//ultimo digito do codigo de barras
Local lRet		:= .T.	//retorna se o codigo de barra eh valido ou nao

Default cCodBarras := ""

cCodBarras	:= AllTrim(cCodBarras)

If Len(cCodBarras) == 13
	
	cDigito := Right(cCodBarras, 1)				//retorna o ultimo digito
	cCodBarras := SubStr(cCodBarras, 01, 12)	//retorna os 12 primeiros digitos

	For nI := 1 to 12
		//a cada loop, utiliza um digito do codigo de barras
		nVal := Val( SubStr(cCodBarras, nI, 1) )

		//se for par(divisivel por 2), multiplica o digito por 3 e soma o resultado ao total
		If (nI % 2) == 0
			nTotal += nVal * 3
		//se for impar, soma o digito a soma total
		Else
			nTotal += nVal
		EndIf
	Next nI

	//o ultimo digito eh calculado da seguinte forma:
	//dividimos o total por 10 e utilizamos a SOBRA para subtrair de 10 */
	nDigitoAux := ( 10 - (nTotal % 10) )

	//se o digito for maior que 9, o digito atribuido sera 0
	If nDigitoAux > 9
		nDigitoAux := 0
	EndIf

	cDigitoAux := cValToChar(nDigitoAux)
	
	If cDigitoAux <> cDigito
		lRet := .F.
	EndIf

Else
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SCEAN13Ok
Retorna ao relatorio se o codigo de barras e valido (S) ou invalido(N)
@param		cCodBarra Codigo de Barras
@author  	Vendas & CRM
@version 	P11.5
@since   	14/04/2013
@return		cRet Codigo de Barras valido(S) ou invalido valido(N)
/*/
//---------------------------------------------------------------
Static Function SCEAN13Ok(cCodBarras)
	Local cRet := ""		//indica se o codigo de barras eh valido
	Default cCodBarras := ""

	If !Empty(cCodBarras)
		If LjVldEAN13(cCodBarras)
			cRet := "S"
		Else
			cRet := "N"
		EndIf
	Else
		cRet := "-"
	EndIf	
	
Return cRet

//----------------------------------------
/*/{Protheus.doc} AtuSX1
Cria o grupo de Perguntas para o relatorio
@param		cCodBarra Codigo de Barras
@author  	Vendas & CRM
@version 	P11.5
@since   	14/04/2013
@return		lRet Valido ou nao valido
/*/
//----------------------------------------
Static Function AtuSX1()
                                            
PutSX1(	"LJSCR001"	, "01"		, STR0004	, STR0004							,;
		STR0004		, "MV_CH0"	, "C"		, 15								,;
		Nil			, Nil		, "G"		, 'ExistCpo("SB1") .AND. NaoVazio()',;
		"SB1"		, "030"		, "N"		, "MV_PAR01"						,;
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								,;
		{}			, {}		, {}		, Nil								)
                                                                               
PutSX1(	"LJSCR001"	, "02"		, STR0005	, STR0005							,; 
		STR0005		, "MV_CH1"	, "C"		, 15								,; 
		Nil			, Nil		, "G"		, 'ExistCpo("SB1") .AND. NaoVazio()',; 
		"SB1"		, "030"		, "N"		, "MV_PAR02"						,; 
		Nil			, Nil		, Nil		, Nil								,;	
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								,;
		Nil			, Nil		, Nil		, Nil								)

PutSX1(	"LJSCR001"	, "03"		, STR0006	, STR0006		,;
		STR0006		, "MV_CH2"	, "N"		, 1				,;
		Nil			, 1			, "C"		, 'NaoVazio()'	,;
		Nil			, Nil		, "N"		, "MV_PAR03"	,;
		STR0007		, STR0007	, STR0007	, "1"			,;
		STR0008		, STR0008	, STR0008	, STR0009		,;
		STR0009 	, STR0009	, Nil		, Nil			,;
		Nil			, Nil		, Nil		, Nil			,;
		Nil			, Nil		, Nil		, Nil			)
		
Return Nil
