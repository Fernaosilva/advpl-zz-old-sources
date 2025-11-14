#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FINR122.ch"

#define PIX_DIF_COLUNA_VALORES		300		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			000		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				010		// Pixel inicial para impressao das colunas dinamicas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR1_02  บ Autor ณ Totvs              บ Data ณ  14/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณLIBRO CAJA Y BANCOS DETALLE DE LOS MOV. LA CUENTA CORRIENTE บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFINR1_02 - Localiza็ใo Peru                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FINR122()
	Local cPerg		:= "FIN122"
	Local olReport
	Private aRenglon := {}

	/*ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ MV_PAR01 - ฟDe Banco?                                            ณ
	ณ MV_PAR02 - ฟA Banco?                                             ณ
	ณ MV_PAR03 - ฟDe fecha?                                            ณ
	ณ MV_PAR04 - ฟA fecha?                                             ณ
	ณ MV_PAR05 - ฟDe Sucursal? 										   ณ
	ณ MV_PAR06 - ฟA Sucursal?										   ณ
	ณ MV_PAR07 - ฟGenerar Archivo TXT? 							       ณ
	ณ MV_PAR08 - ฟRuta para generar  TXT? 							   ณ
	ณ MV_PAR09 - ฟMoneda? 										       ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*/

	Pergunte(cPerg,.F.)
	
	olReport := FinRelat(cPerg)
	olReport:SetParam(cPerg)
	olReport:PrintDialog()
Return

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFINRelat  ณ Autor ณ Totvs                 ณ Data | 14/05/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณCria็ใo do objeto TReport para a impressใo do relatorio.    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณFinRelat( cPerg )           				                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 = Perguntas dos parametros                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FinRelat( cPerg )
	Local clNomProg		:= FunName()
	Local clTitulo 		:= STR0001 //"Detalhes da Diferenca de Cambio"
	Local clDesc   		:= STR0001 //"Detalhes da Diferenca de Cambio"
	Local olReport
	
	olReport:=TReport():New(clNomProg,clTitulo,cPerg,{|olReport| FinPrc122(olReport)},clDesc)
	olReport:SetLandscape()					// Formato paisagem
	olReport:lHeaderVisible 	:= .F. 		// Nใo imprime cabe็alho do protheus
	olReport:lFooterVisible 	:= .F.		// Nใo imprime rodap้ do protheus
	olReport:lParamPage			:= .F.		// Nใo imprime pagina de parametros
Return olReport

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFinpRC122 ณ Autor ณ Totvs                 ณ Data | 14/05/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณImpressใo do relatorio.								      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ FinProc( ExpC1 )         				                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 = Objeto tReport                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FinPrc122( olReport )
	Local nReg			:= 0 //Quantidade de registros impressos
	Local nPag			:= 0 //Quantidade de paginas por pagina
	Local nCol			:= 0
	Local cSql001		:= ""
	Local aCnts			:= {}
	Local cBanco		:= Substr(GetMv("MV_CXFIN"),1,TamSx3("A6_COD")[1]) + "|" +  GetMv("MV_CARTEIR")
	Local aColFin       := { STR0002, "", "", "", "", "", "", "", "", ""}
	Local aColFin2      := { STR0010 , STR0011, STR0012, STR0032,	STR0014, ;
						STR0015, "","","",""}
	Local aColFin3      := {STR0017, STR0018, " ", STR0018, STR0023,;
						 STR0024, STR0025, STR0026, STR0027, STR0028}
	// Deve obedecer a ordem das colunas do relatorio, caso nใo tenha campo na Query, identificar a primeira letra com "n - numerico, c - caracter"
	Local aEquivale 	:= { "E5_NODIA", "E5_DATA", "E5_TIPO","E5_HISTOR", "E5_BENEF", "E5_NUMERO","CT2_CREDIT","CT1_DESC01","E5_MOEDA","E5_VALOR"}
	Local nInc			:= 0
	Local nPos			:= 0
	Local nPosEquiv		:= 0
	Local cStrFil		:= ""
	Local oFont 		:= TFont():New( "Courier New",, -08 )
	Local oFont12 		:= TFont():New( "Courier New",, -12 )
	Local aVert			:= { 5, 130, 250, PIX_INICIAL_VALORES }
	Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
	Local nLimitrofe	:= 4850
	Local nLinHist 		:= 1
	Local aHistorico	:= {}
	Local aSelFil		:= {}
	Local cNomCon	    := ""
	Local cContCtb		:= ""  // armazena conta contabil, se E5_RECPAG = "P", CT2_CREDIT, senao CT2_DEBITO
	Local cTabela14		:= ""
	Local cExpMda		:= ""
	Local nTotDeb 		:= 0
	Local nTotDeb_C 	:= 0
	Local nTotDeb_A 	:= 0
	Local nTotDeb_B 	:= 0
	Local nTotDeb_T		:= 0        // totalizadores para Banco/Agencia/Conta
	Local nTotCre 		:= 0
	Local nTotCre_C 	:= 0
	Local nTotCre_A 	:= 0
	Local nTotCre_B 	:= 0
	Local nTotCre_T 	:= 0        // totalizadores para Banco/Agencia/Conta
	Local cTipPer       := ""
	Local cDescPrt 		:= ""
	Local nTotDeb_P     := ""
	Local nTotCre_P     := ""
	Local aCT1			:= {}
	Local aCV3			:= {}
	Local aCT2			:= {}
	Local cBanMov 		:= ""
	Local cConMov 		:= ""
	Local cAgeMov		:= ""
	Local lNext			:= .T.
	Local cLinea        := ""
	Local cPeriodo      := AllTrim(StrZero(Year(MV_PAR03),4)) + AllTrim(StrZero(Month(MV_PAR03),2)) + "00"
	Local cEdoOpe       := "1"
	Local cCodEntFin    := ""
	Local cCtaBanCon    := ""
	Local cFechaOpe     := ""
	Local cDesOpeBan    := ""
	Local cNumTraBan    := ""
	Local cTipoDoc      := ""
	Local cTipo         := ""
	Local cBenef        := ""
	Local nValDeu       := 0
	Local cNumDoc       := ""
	Local cNumCorre     := ""
	Local cCodUniOpe    := ""
	Local cNomArc       := ""
	Local nTotDatos     := 0
	Local lMoeda := IIf(MV_PAR09 == 1,.T.,.F.)
	Local lVerCorr := .F.
	Local nTasa    := 1
	
	DbSelectArea("CT1")
	aCT1 := GetArea()
	DbSetORder(1)
	DbSelectArea("CT2")
	aCT2 := GetArea()
	DbSetORder(16)
	DbSelectArea("CV3")
	aCV3 := GetArea()
	DbSetORder(3)
	
	// Carrega a tabela 14 - Da mesma forma como feita no extrato bancario - FINR470
	SX5->(DbSetOrder(1))
	SX5->(MsSeek(xFilial("SX5")+"14"))
	While SX5->(!Eof()) .And. SX5->X5_TABELA == "14"
		cTabela14 += (Alltrim(SX5->X5_CHAVE) + "/")
		SX5->(DbSkip())
	End
	cTabela14 += If(cPaisLoc=="BRA","","/$ ")
	cExpMda	:= " E5_MOEDA NOT IN " + FormatIn(cTabela14,"/")
	
	cSql001	:= 	"SELECT SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_NODIA, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_DATA, SE5.E5_SITUACA, SE5.E5_ORIGEM, SE5.R_E_C_N_O_,"
	cSql001	+=	"SE5.E5_TIPO, SE5.E5_HISTOR, SE5.E5_VALOR, SE5.E5_NUMERO, SE5.E5_PREFIXO, SE5.E5_TIPODOC, SE5.E5_RECPAG, SE5.E5_ORDREC, SE5.E5_SERREC,SE5.E5_BENEF, SE5.E5_MOEDA,"
	cSql001 +=  "SA6.A6_COD, SA6.A6_NOME, A6_IDFIN, A6_NUMCON"
	cSql001 +=	" FROM "
	cSql001 +=  RetSqlName("SE5") + " SE5, "
	cSql001	+=  RetSqlName("SA6") + " SA6 "
	cSql001 +=	" WHERE "
	cSql001 += 	" SE5.E5_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
	
	cSql001	+= " SE5.E5_BANCO BETWEEN '" + MV_PAR01 + "' AND '"  + MV_PAR02 + "' AND "
	
	cSql001 += " SE5.E5_BANCO NOT IN " + Formatin(cBanco,"|",TamSx3("A6_COD")[1],.T.) + " AND "
	cSql001 += " SE5.E5_DATA >= '" + dTos(MV_PAR03) +"' AND"
	If !Empty(MV_PAR04)
		cSql001 += " SE5.E5_DATA <= '" + dTos(MV_PAR04) +"' AND"
	Endif

	cSql001	+= " SE5.E5_VALOR <> 0 AND"
	cSql001	+= " SE5.E5_SITUACA <> 'C' AND"
	cSql001	+= " SE5.E5_TIPODOC NOT IN ('DC','JR','MT','CM','D2','J2','M2','C2','V2','CP','TL','BA') AND"
	cSql001	+= " NOT (SE5.E5_MOEDA IN ('C1','C2','C3','C4','C5','CH') AND SE5.E5_NUMCHEQ = '               ' AND (SE5.E5_TIPODOC NOT IN('TR','TE'))) AND"
	cSql001	+= " NOT (SE5.E5_TIPODOC IN ('TR','TE') AND ((E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ') OR (SE5.E5_DOCUMEN BETWEEN '*                ' AND '*ZZZZZZZZZZZZZZZZ' ))) AND"
	cSql001	+= " NOT (SE5.E5_TIPODOC IN ('TR','TE') AND SE5.E5_NUMERO = '" + Space(TamSX3("E5_NUMERO")[1]) + "' AND " + cExpMda + ") AND"
	cSql001	+= " NOT (E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ') AND"
	cSql001	+= " SA6.A6_COD = SE5.E5_BANCO AND"
	cSql001	+= " SA6.A6_AGENCIA = SE5.E5_AGENCIA AND"
	cSql001	+= " SA6.A6_NUMCON = SE5.E5_CONTA AND"
	cSql001 += " SE5.D_E_L_E_T_='' AND"
	cSql001 += " SA6.D_E_L_E_T_=''"
	cSql001 += " ORDER BY SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_DATA, SE5.E5_NODIA"
	
	cSql001 := ChangeQuery( cSql001  )
	
	If Select("PER") > 1
		PER->( DbCLoseArea() )
	Endif
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql001 ), "PER",.T.,.T.)
	
	TCSetField( "PER", "E5_NODIA"	,	"C", 10)
	TCSetField( "PER", "E5_DATA"	,	"D", 08)
	TCSetField( "PER", "E5_BENEF"	,	"C", 30)
	TCSetField( "PER", "E5_NUMERO",	"C", 13)
	TCSetField( "PER", "E5_HISTOR",	"C", 40)
	TCSetField( "PER", "E5_VALOR"	,	"N", TamSX3( "E5_VALOR" )[1], TamSX3( "E5_VALOR" )[2] )
	TCSetField( "PER", "E5_MOEDA"	,	"C", TamSX3( "E5_MOEDA" )[1])
	
	count to nTotDatos
	
	DbSelectArea( "PER" )
	PER->( DbGoTop() )
	
	If PER->( !Eof() )
		FCabR122( olReport, nCol, aColFin, aColFin2, aColFin3) //Impressใo do cabe็alho
		olReport:SetMeter( RecCount() )
		olReport:OnPageBreak( { || FCabR122( olReport, nCol, aColFin, aColFin2, aColFin3 ) } )
	Endif
	
	While PER->(!Eof())
	
		If olReport:Cancel()
			Exit
		EndIf
		
		nValDeu  := 0
		nValAcre := 0
	
		If lNext
			olReport:Box(360,10,360,3000)
			FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000} )
			olReport:Say(360,610,STR0035,oFont)
	
			nSalIni := SldBco(PER->E5_BANCO,PER->E5_AGENCIA,PER->E5_CONTA,MV_PAR03,1)
			olReport:Say(360,IIf(nSalIni > 0,2410,2710),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
	
			olReport:SkipLine( 1 )
			olReport:Box(390,10,390,3000)
			lNext := .F.
		EndIf
	
		cBanMov := PER->E5_BANCO
		cConMov := PER->E5_CONTA
		cAgeMov := PER->E5_AGENCIA
	
		If IsCaixaLoja(cBanMov) .or. IsCxFin(cBanMov, cAgeMov, cConMov)     // Verifica se movimento do caixa.
			 PER->(DbSkip())
		Endif
	
		cNomCon  := ""
		cContCtb := ""

		//C๓digo de Entidad Financiera
		cCodEntFin := PER->A6_IDFIN
		//C๓dido de Cuenta Bancaria del Contirbuyente
		cCtaBanCon := PER->A6_NUMCON
		//Fecha de Operaci๓n
		cFechaOpe  := Dtoc(PER->E5_DATA)
		//Descripci๓n de Operaci๓n Bancaria
		cDesOpeBan := PER->E5_HISTOR
		//N๚mero transacci๓n banacaria
		cNumTraBan := Alltrim(PER->E5_NUMERO)
		
		cNumCorre := ""
		cCodUniOpe := ""
		lVerCorr := .F.
		
		If !Empty(PER->E5_NODIA)
			lVerCorr := .T.
			cNumCorre := Alltrim(PER->E5_NODIA)
			cQry := "SELECT CT2_FILIAL, CT2_KEY, CT2_ROTINA, CT2_LP, CT2_LINHA, CT2_SEGOFI "
			cQry += " FROM " + RetSqlName("CT2") 
			cQry += " WHERE (CT2_SEGOFI = '" + cNumCorre + "')"    
			cQry += " AND (CT2_FILIAL = '" + xFilial("CT2") + "')"
			cQry += " AND D_E_L_E_T_='' "
			
			If Select("TRBCT2") > 1
				TRBCT2->( DbCLoseArea() )
			Endif
			
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), "TRBCT2",.T.,.T.) 
			
			DbSelectArea( "TRBCT2" )
			CT2->( DbGoTop() )
			
			If CT2->( !Eof() )
				cCodUniOpe := Alltrim(TRBCT2->CT2_LINHA)
				TRBCT2->(DbSkip())
			EndIf	
		Else
			cNumCorre := ""
			cCodUniOpe := ""
		EndIf
		
		If !lMoeda
			nTasa := fGetTasa(PER->E5_DATA)
		EndIf
		
		//Tipo de Documento
		If PER->E5_RECPAG = "R"
			cTipoDoc := Posicione("SA1",1,xFilial("SA1") + PER->E5_CLIFOR + PER->E5_LOJA,"A1_TIPDOC")			
			cTipo    := Posicione("SA1",1,xFilial("SA1") + PER->E5_CLIFOR + PER->E5_LOJA,"A1_TIPO")
			cBenef  := Posicione("SA1",1,xFilial("SA1") + PER->E5_CLIFOR + PER->E5_LOJA,"A1_NOME")    //Beneficiario
			nValDeu  := (PER->E5_VALOR / nTasa)
			If cTipo = "1"				
				cNumDoc := Posicione("SA1",1,xFilial("SA1") + PER->E5_CLIFOR + PER->E5_LOJA,"A1_CGC")     //N๚mero de Documento
			ElseIf cTipo = "2"
				cNumDoc := Posicione("SA1",1,xFilial("SA1") + PER->E5_CLIFOR + PER->E5_LOJA,"A1_PFISICA") //N๚mero de Documento
			EndIf
			If !lVerCorr .And. !Empty(PER->E5_ORDREC)
				ObtCF2(PER->E5_ORDREC, PER->E5_SERREC, PER->E5_RECPAG, @cNumCorre, @cCodUniOpe)
			EndIf
		ElseIf PER->E5_RECPAG = "P"
			cTipoDoc := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_TIPDOC")			
			cTipo    := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_TIPO")
			nValAcre := (PER->E5_VALOR / nTasa)
			If !lVerCorr .And. !Empty(PER->E5_ORDREC)
				ObtCF2(PER->E5_ORDREC, PER->E5_SERREC, PER->E5_RECPAG, @cNumCorre, @cCodUniOpe)
			EndIf		
			If cTipo == "1"
				cNumDoc := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_CGC")     //N๚mero de Documento
				cBenef  := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_NOME")    //Beneficiario
			ElseIf cTipo == "2"
				cNumDoc := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_PFISICA") //N๚mero de Documento
				cBenef  := Posicione("SA2",1,xFilial("SA2") + PER->E5_CLIFOR + PER->E5_LOJA,"A2_NOMEPES") //Beneficiario
			EndIf	
		Else	
			nValAcre := (PER->E5_VALOR / nTasa)
		EndIf		
				
		If !Empty(PER->E5_NODIA)
			If CT2->(DbSeek(xFilial("CT2") + PER->E5_NODIA))
				If CV3->(DbSeek(xFilial("CV3") + "SE5" + PadR(AllTrim(Str(PER->R_E_C_N_O_)),TamSX3("CV3_RECORI")[1])))
					cContCtb := Iif(PER->E5_RECPAG == "P",CV3->CV3_CREDIT,CV3->CV3_DEBITO)
					If CT1->(dBSeek(xFilial("CT1") + cContCtb))
						cNomCon := Substr(CT1->CT1_DESC01,1,21)
					Endif
				Endif
			Endif
		Endif
	
		nPosEquiv 	:= PIX_EQUIVALENTE
		For nInc := 1 To Len( aEquivale )
	
			aVert		:= { 5, PIX_INICIAL_VALORES }
			If nInc > 1
				nPosEquiv 	+= PIX_DIF_COLUNA_VALORES
			EndIf
	    	If aEquivale[nInc] == "CT2_CREDIT"
				olReport:Say( olReport:Row(), nPosEquiv, cContCtb, oFont )
			ElseIf aEquivale[nInc] == "CT1_DESC01"
				olReport:Say( olReport:Row(), nPosEquiv, cNomCon, oFont )
			Else
				If ValType( PER->&( aEquivale[nInc] ) ) = "C"
					if aEquivale[nInc] == "E5_TIPO" .and. cPaisLoc == "PER"
						If !Empty(PER->E5_TIPO)
							cTipPer := Posicione("FR0",1 ,xFilial("FR0") + "PE1" + PER->E5_TIPO, "FR0_CHVAUX")
						Else
							cTipPer := Posicione("FR0",1 ,xFilial("FR0") + "PE1" + PER->E5_MOEDA, "FR0_CHVAUX")
						EndIf
						If Empty(cTipPer)
							cTipPer := PadR("999",TamSX3("FR0_CHVAUX")[1]) //Outros
						EndIf
						olReport:Say( Iif(olReport:Row() = 0, 330, olReport:Row()) , nPosEquiv, PadC(cTipPer,21),  oFont )
					Else
						olReport:Say( Iif(olReport:Row() = 0, 330, olReport:Row()) , nPosEquiv,Substr( PER->&( aEquivale[nInc] ),1,21), oFont )
					Endif
				Endif
				If ValType( PER->&( aEquivale[nInc] ) ) = "N"
					If aEquivale[nInc] == "E5_VALOR" .and. nInc < 10
						If PER->E5_RECPAG = "R"
							olReport:Say( olReport:Row(), nPosEquiv, Transform( PER->&( aEquivale[nInc] ), "@E 9999,999,999,999.99"), oFont )
							nTotDeb 	+= PER->E5_VALOR
						Else
							olReport:Say( olReport:Row(), nPosEquiv + PIX_DIF_COLUNA_VALORES, Transform( PER->&( aEquivale[nInc] ), "@E 9999,999,999,999.99"), oFont )
							nValAcre  := PER->E5_VALOR
							nTotCre	  += PER->E5_VALOR
						Endif
					Endif
				EndIf
				If ValType( PER->&( aEquivale[nInc] ) ) = "D"
					olReport:Say( olReport:Row(), nPosEquiv, DTOC(PER->&( aEquivale[nInc] )), oFont )
				EndIf
			Endif
		Next
		
		aAdd(aRenglon,{cPeriodo, IIf(!Empty(cCodUniOpe),"M","") + cCodUniOpe, cNumCorre, cCodEntFin, cCtaBanCon, cFechaOpe, Alltrim(cTipPer), Alltrim(cDesOpeBan), ;
		               Alltrim(cTipoDoc), Alltrim(cNumDoc), Alltrim(cBenef), cNumTraBan, Alltrim(Str(nValDeu,12,2)) , ;
		               Alltrim(Str(nValAcre,12,2)), cEdoOpe})
	
		nIniDin	:= 0
	
		For nInc := 1 To Len(aEquivale)
			nIniDin += PIX_DIF_COLUNA_VALORES
			aAdd( aVert, nIniDin )
		Next
	
		nLimitrofe := nIniDin
		olReport:Box(olReport:Row(),olReport:Col(), olReport:Row(), nLimitrofe )
	
		// Imprime a linhas verticais e passa para proxima linha
	
		FR122Prnt( olReport, aVert )
		olReport:SkipLine( 1 )
	
		DbSelectArea("PER")
		PER->( DbSkip() )
	
		nPag++				// Quantidade de registros por pagina
		nReg++				// Quantidade de registros impressos
	
	    If PER->E5_BANCO + PER->E5_AGENCIA + PER->E5_CONTA <> cBanMov + cAgeMov + cConMov
			Do case
			case PER->E5_CONTA <> cConMov 	// total conta
				nTotDeb_A = nTotDeb_A + nTotDeb                           	// acumula no total da Agencia
				nTotCre_A = nTotCre_A + nTotCre
	
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
				FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000} )
				olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
				If nTotDeb > nTotCre
					nSalIni += (nTotDeb - nTotCre)
				Else
					nSalIni -= (nTotCre - nTotDeb)
				EndIf
				olReport:Say(olReport:Row(),IIf(nSalIni > 0,2410,2710),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
				nSalIni := 0
				olReport:SkipLine( 1 )
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
	
				fTotR122(olReport, STR0029, nTotDeb, nTotCre)
				olReport:EndPage()
				lNext := .T.
				nPag := 0
		      nTotDeb := 0
		      nTotCre := 0
	        	// imprime total agencia
			case PER->E5_AGENCIA <> cAgeMov .and. PER->E5_CONTA <> cConMov
				nTotDeb_B = nTotDeb_B + Iif(nTotDeb_A = 0, nTotdeb, nTotDeb_A)
				nTotCre_B = nTotCre_B + Iif(nTotCre_A = 0, nTotCre, nTotCre_A)
	
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
				FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000} )
				olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
				If nTotDeb_A > nTotCre_A
					nSalIni += (nTotDeb_A - nTotCre_A)
				Else
					nSalIni -= (nTotCre_A - nTotDeb_A)
				EndIf
				olReport:Say(olReport:Row(),IIf(nSalIni > 0,2410,2710),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
				nSalIni := 0
				olReport:SkipLine( 1 )
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
	
				If nTotDeb_A + nTotCre_A > 0  																	// caso conta e agencia sejam diferentes
					fTotR122(olReport, STR0030, nTotDeb_A, nTotCre_A)
				Endif
				olReport:EndPage()
				lNext := .T.
				nPag := 0
				nTotDeb_A := 0
	       	nTotCre_A := 0
				// Imprime total do Banco
			case PER->E5_BANCO <> cBanMov .and. PER->E5_AGENCIA <> cAgeMov .and. PER->E5_CONTA <> cConMov
				nTotDeb_T = nTotDeb_T + nTotDeb_B
				nTotCre_T = nTotCre_T + nTotCre_B
	
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
				FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000} )
				olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
				If nTotDeb_B > nTotCre_B
					nSalIni += (nTotDeb_B - nTotCre_B)
				Else
					nSalIni -= (nTotCre_B - nTotDeb_B)
				EndIf
				olReport:Say(olReport:Row(),IIf(nSalIni > 0,2410,2710),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
				nSalIni := 0
				olReport:SkipLine( 1 )
				olReport:Box(olReport:Row(),10,olReport:Row(),3000)
	
				If nTotDeb_B <> nTotDeb_A
					fTotR122(olReport, STR0019, nTotDeb_B, nTotCre_B)
					olReport:EndPage()
					lNext := .T.
					nPag := 0
					nTotDeb_B := 0
		        	nTotCre_B := 0
				Endif
			Endcase
		EndIf
	
		If nPag > 55
			olReport:EndPage()
			nPag := 0
		EndIf
	End
	
	olReport:IncMeter()
	
	If nTotDeb + nTotCre <> 0
		FTotR122(olReport, STR0019, nTotDeb, nTotCre)
	Endif
	
	PER->( DbCLoseArea() )
	
	cNomArc += "LE"                                  // Fijo  'LE'
	cNomArc +=  AllTrim(SM0->M0_CGC)                 // RUC
	cNomArc +=  AllTrim(StrZero(Year(MV_PAR03),4))   // Ano
	cNomArc +=  AllTrim(StrZero(Month(MV_PAR03),2))  // Mes
	cNomArc += "010200"                              // Fixo '010200'
	cNomArc += "O"                                   // Fixo 'O'
	If nTotDatos > 0
		cNomArc += "1" 
	Else
		cNomArc += "0"
	EndIf
	cNomArc += "M" + Alltrim(Str(MV_PAR09))
	cNomArc += ".TXT"                                // Extensao	
	
	If MV_PAR07 == 1
		IF MSGYESNO(STR0039 + " " + cNomArc) //"Confirma la generaci๓n del archivo" 
	   		Processa({|| GerArq(AllTrim(MV_PAR08),cNomArc)},,STR0040 + "..." + cNomArc) //"Generando archivo"
		Endif   
	EndIf
	RestArea(aCV3)
	RestArea(aCT2)
	RestArea(aCT1)
Return()

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFCabR122  ณ Autor ณ Totvs                 ณ Data | 06/05/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณCabe็alho do relatorio.								      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณFCabR122(Expo1,ExpN1,ExpA1)  				                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO1 = Objeto tReport                                      ณฑฑ
ฑฑณ          ณExpN1 = Posi็ใo da coluna de impressใo                      ณฑฑ
ฑฑณ          ณExpA1 = Array com as contas do ativo                        ณฑฑ
ฑฑณ          ณExpA2 = Array com as contas do passivo                      ณฑฑ
ฑฑณ          ณExpA3 = Array com as contas de patrimonio                   ณฑฑ
ฑฑณ          ณExpA4 = Array com as contas de gasto                        ณฑฑ
ฑฑณ          ณExpA5 = Array com as contas de receita                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FCabR122( olReport, nCol, aColFin, aColFin2, aColFin3 )
	Local nInc			:= 0
	Local nColPix		:= olReport:Col()+10
	Local aVert			:= { olReport:Col()+ 5 , PIX_INICIAL_VALORES }
	Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
	Local oFont 		:= TFont():New( "Courier New",, -08 )
	Local oFont12 		:= TFont():New( "Courier New",, -12 )
	Local nLimitrofe	:= 4850
	Local nTamPad		:= 0
	Local nCharPCol		:= 30							// Quantidade de caracteres por coluna

	nCol := olReport:Col() + 10
	
	olReport:PrintText( " " + STR0001,olReport:Row()   ,nColPix)
	olReport:SkipLine()
	olReport:PrintText( STR0004 + dToC( MV_PAR03 ) + " - " + dToC( MV_PAR04 ) + STR0033 + MV_PAR05 + STR0034 + MV_PAR06,olReport:Row()   ,nColPix) //Periodo
	olReport:PrintText( STR0005 + AllTrim( SM0->M0_CGC)											  ,olReport:Row()+35,nColPix) //RUC
	olReport:PrintText( STR0006 + " " + AllTrim(SM0->M0_NOMECOM),olReport:Row()+35,nColPix) //APELLIDOS Y NOMBRES, DENOMINACIำN O RAZำN SOCIAL:"
	olReport:PrintText( STR0007 + AllTrim( PER->E5_BANCO )+ "/" + AllTrim( PER->E5_AGENCIA ) + " - " + Alltrim(PER->A6_NOME) ,olReport:Row()+35,nColPix ) //ENTIDAD FINANCIERA: "
	olReport:PrintText( STR0008 + " " + Alltrim(PER->E5_CONTA),olReport:Row()+35,nColPix ) //CำDIGO DE LA CUENTA CORRIENTE: "
	
	olReport:SkipLine( 2 )
	
	// Primeira linha
	nTamPad	:= Len( aColFin ) * nCharPCol
	
	olReport:Box( olReport:Row()-004, 600 , olReport:Row() + 034, 1800 )  								// box
	olReport:Say( olReport:Row()-003, (nColPix + 1000)  ,	STR0003 + " " + STR0009, oFont12 )			//  Operaciones Bancarias
	
	
	olReport:Box( olReport:Row()-004, 1800 , olReport:Row() + 034, 2400 )  							// box
	olReport:Say( olReport:Row()-003, (nColPix + 1800)  ,	STR0013, oFont12 )	 						//   CUENTA CONTABLE ASOCIADA
	
	olReport:Box( olReport:Row()-004, 2400 , olReport:Row() + 034, 3000 )							 	// box
	olReport:Say( olReport:Row()-004, nColPix + 2250,	 STR0016,	oFont12 )							//   SALDOS Y MOVIMIENTOS
	nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColFin ) )
	
	aAdd( aVert, nIniDin )
	
	nLimitrofe := nIniDin
	olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+034, 600 )
	FR122Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
	olReport:SkipLine( 1 )
	
	// Segunda linha - Imprime as contas
	
	nIniDin	:= PIX_INICIAL_VALORES
	
	For nInc := 1 To Len( aColFin )
		olReport:Say( olReport:Row(), nIniDin, PadC( Alltrim(aColFin[nInc]), 25 ), oFont )
		nIniDin += PIX_DIF_COLUNA_VALORES
		aAdd( aVert, nIniDin )
	Next
	
	FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
	olReport:SkipLine( 1 )
	
	// Terceira linha - Imprime as contas
	
	nIniDin	:= PIX_INICIAL_VALORES
	
	For nInc := 1 To Len( aColFin2 )
		olReport:Say( olReport:Row(), nIniDin, PadC( Alltrim(aColFin2[nInc]), 25 ), oFont )
		nIniDin += PIX_DIF_COLUNA_VALORES
		aAdd( aVert, nIniDin )
	Next
	
	FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
	olReport:SkipLine( 1 )
	
	nIniDin	:= PIX_INICIAL_VALORES
	
	For nInc := 1 To Len( aColFin3 )
		olReport:Say( olReport:Row(), nIniDin, PadC( Alltrim(aColFin3[nInc]), 25 ), oFont )
		nIniDin += PIX_DIF_COLUNA_VALORES
	
		aAdd( aVert, nIniDin )
	Next
	
	FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
	olReport:SkipLine( 1 )
	
	olReport:Row() := 330
Return()


/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFR122Prnt ณ Autor ณ Totvs                 ณ Data | 07/05/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณImprime as linhas verticais e horizontais do relatorio      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณFR122Prnt( ExpA1 )         				                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpA1 = Array com as colunas                                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FR122Prnt( olReport, aCol )
	Local nInc 		:= 1
	Local nLinPix   := 34
	
	For nInc := 1 To Len( aCol )
		olReport:Box( olReport:Row(), aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
	Next
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTotR122  บAutor  ณMicrosiga           บ Data ณ  05/25/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do total                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTotR122(olReport, cDescPrt, nTotDeb_P, nTotCre_P)
	olReport:Line( olReport:Row(), PIX_EQUIVALENTE , olReport:Row(), 2100 )
  	olReport:Box( olReport:Row(), 2100 , olReport:Row() + 034, 2400 )
	olReport:Say( olReport:Row(), 2110	, cDescPrt, TFont():New( "Courier New",, -12 ) )
	olReport:Box( olReport:Row(), 2400 , olReport:Row() + 034, 2700 )
	olReport:Say( olReport:Row(), 2435	, Transform( nTotDeb_P, "@E 99,999,999,999.99"), TFont():New( "Courier New",, -08 ) )
	olReport:Box( olReport:Row(), 2700 , olReport:Row() + 034, 3000 )
	olReport:Say( olReport:Row(), 2734 , Transform( nTotCre_P, "@E 99,999,999,999.99"), TFont():New( "Courier New",, -08 ) )
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF122RetSalบAutor  ณ Pedro Pereira Lima บ Data ณ  13/08/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function F122RetSal(cBanco,cAgencia,cConta,dDtSal)
	Local aArea		 := GetArea()
	Local cAliasQry	 := GetNextAlias()
	Local nRetSal	 := 0

	BeginSql Alias cAliasQry
		SELECT
			MAX(SE8.E8_DTSALAT) DTSAL, SE8.E8_SALATUA SALDO
		FROM
			%Table:SE8% SE8
		WHERE
			SE8.E8_FILIAL = %Exp:xFilial("SE8")% AND
			SE8.E8_BANCO = %Exp:cBanco% AND
			SE8.E8_AGENCIA = %Exp:cAgencia% AND
			SE8.E8_CONTA = %Exp:cConta% AND
			SE8.E8_DTSALAT < %Exp:DtoS(dDtSal)% AND
			SE8.%NotDel%
		GROUP BY
			SE8.E8_SALATUA
	EndSql
	
	nRetSal := IIf((cAliasQry)->SALDO != Nil,(cAliasQry)->SALDO,0)
	
	(cAliasQry)->(dbCloseArea())
	
	RestArea(aArea)
Return nRetSal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGerArq    บAutor  ณ Luis Enrํquez      บ Data ณ  17/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funci๓n para generar archivo plano de Libro Caja y Bancos. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณGerArq(cDir,cArchivo)  				                      ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณcDir = Direcci๓n donde serแ creado archivo.                 ณฑฑ
ฑฑณ          ณcArchivo = Nombre y extensi๓n de archivo a generar.         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑบUso       ณ FINR122                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GerArq(cDir,cArchivo)
	Local nHdl     := 0
	Local nPos     := 0
	Local cLinea   := ""
	Local cCRLF	 := (chr(13)+chr(10))
	
	nHdl := fCreate(cDir + cArchivo,nil,nil,.f.)
	
	If nHdl <= 0
		ApMsgStop(STR0041) // "Ocurri๓ un error generar archivo TXT de Libro Caja y Bancos."
	Else
		For nPos := 1 To Len(aRenglon)
			cLinea := aRenglon[nPos][1] + "|" + aRenglon[nPos][2] + "|" + aRenglon[nPos][3] + "|" + aRenglon[nPos][4] + "|" ;
			+ aRenglon[nPos][5] + "|" + aRenglon[nPos][6] + "|" + aRenglon[nPos][7] + "|" + aRenglon[nPos][8] + "|"  + aRenglon[nPos][9] + "|" ;
			+ aRenglon[nPos][10] + "|" + aRenglon[nPos][11] + "|" + aRenglon[nPos][12] + "|" + aRenglon[nPos][13] + "|" + aRenglon[nPos][14]  + "|" + aRenglon[nPos][15] + cCRLF
			fWrite(nHdl,cLinea)
		Next nPos
		MsgAlert(STR0042 + cArchivo + STR0043 + Alltrim(cDir)) //"Archivo plano " //" de Libro Caja y Bancos generado con exito, en ruta "
		fClose(nHdl)
	EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณObtCF2    บAutor  ณ Luis Enrํquez      บ Data ณ  17/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene datos de tabla de asientos contables (CT2).        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณObtCF2(cOrdRec,cSerie,cOpc,cSegOfi,cLinha)                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณcOrdRec = Folio de orden de pago/recibo de cobro.           ณฑฑ
ฑฑณ          ณcSerie = Serie de orden de pago/recibo de cobro.            ณฑฑ
ฑฑณ          ณcOpc = Opci๓n de operaci๓n R=Recibo P=Pago.                 ณฑฑ
ฑฑณRetorno   ณcSegOfi = Folio del correlativo (CT2_SEGOFI).               ณฑฑ
ฑฑณ          ณcLinha  = N๚mero de lํnea (CT2_LINHA).                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑบUso       ณ FINR122                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtCF2(cOrdRec,cSerie,cOpc,cSegOfi,cLinha)
	Local cQry := ""
	Local aCampos := {}
	Local cLinha := ""
	Local cSegOfi := ""
	Local cKeyArr := ""
	Local cKey := ""
	Local nX := 0
	Local cAstoEst := IIf(cOpc == "R","575","570")
	Local cRutina  := IIf(cOpc == "R","FINA087A","FINA085")
	Local aKey := {}
	
	dbSelectArea("CTL")
	dbSetOrder(1) //CTL_FILIAL + CTL_LP
	
	If CTL->(dbSeek(xFilial("CTL") + cAstoEst))
		cKeyArr := CTL->CTL_KEY
	EndIf
	
	If !Empty(cKeyArr) 
		aCampos := StrTokArr( cKeyArr, "+" )
	EndIf
	
	If cOpc = "R"	
		dbSelectArea("SEL")
		SEL->(dbSetOrder(8)) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
		If dbSeek(xFilial("SEL") + cSerie + cOrdRec)
			While SEL->(!EOF()) .And. xFilial("SEL") == SEL->EL_FILIAL .And. SEL->EL_SERIE == cSerie .And. SEL->EL_RECIBO == cOrdRec
				cKey := ""
				For nX := 1 To Len(aCampos)
					cKey += SEL->&(aCampos[nX])
				Next nX
				aAdd(aKey,{cKey})
				SEL->(DbSkip())
			End
		EndIf
	ElseIf cOpc = "P"
		cQry := "SELECT EK_FILIAL "
		For nX := 1 To Len(aCampos)
			cQry += "," + aCampos[nX]
		Next nX
	    cQry += " FROM " + RetSqlName("SEK") 
	    cQry += " WHERE (EK_FILIAL = '" + xFilial("SEK") + "')"
	    cQry += " AND (EK_ORDPAGO = '" + cOrdRec + "')"  
	    cQry += " AND D_E_L_E_T_='' "
	    
	    If Select("TRBSEK") > 1
			TRBSEK->( DbCLoseArea() )
		EndIf
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), "TRBSEK",.T.,.T.) 
		
		DbSelectArea( "TRBSEK" )
		TRBSEK->( DbGoTop() )
		
		While TRBSEK->( !Eof() )
			cKey := ""
			For nX := 1 To Len(aCampos)
				cKey += TRBSEK->&(aCampos[nX])
			Next nX
			aAdd(aKey,{cKey})
			TRBSEK->(DbSkip())
		End	
	EndIf
	
	cQry := "SELECT CT2_FILIAL, CT2_KEY, CT2_ROTINA, CT2_LP, CT2_LINHA, CT2_SEGOFI "
    cQry += " FROM " + RetSqlName("CT2") 
    cQry += " WHERE "
    If Len(aKey) > 0  
	    For nX := 1 To Len(aKey)
	    	If nX == 1
	    		cQry += "(CT2_KEY = '" + aKey[nX][1] + "')"
	    	Else    	
	    		cQry += " OR (CT2_KEY = '" + aKey[nX][1] + "') "
	    	EndIf
	    Next nX
	    
	    cQry += " AND "
    EndIf
    cQry += " (CT2_ROTINA = '" + cRutina + "')"
    cQry += " AND (CT2_LP = '" + cAstoEst + "')"    
    cQry += " AND (CT2_FILIAL = '" + xFilial("CT2") + "')"
    cQry += " AND D_E_L_E_T_='' "
    
	If Select("TRBCT2") > 1
		TRBCT2->( DbCLoseArea() )
	Endif
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), "TRBCT2",.T.,.T.) 
	
	DbSelectArea( "TRBCT2" )
	CT2->( DbGoTop() )
	
	If CT2->( !Eof() )
		cLinha := Alltrim(TRBCT2->CT2_LINHA)
		cSegOfi := Alltrim(TRBCT2->CT2_SEGOFI)
		TRBCT2->(DbSkip())
	EndIf
Return 

/*/{Protheus.doc} fGetTasa(dtTasa)
Obtiene la tasa para conversi๓n a moneda 2 dada una fecha
@type function
@author luis.enrique
@since 23/04/2018
@version 1.0
@param dtTasa, Date,Fecha en la que se bsucarแ la tasa
/*/
Static Function fGetTasa(dtTasa)
	Local nRet := 1
	Default dtTasa := dDatabase
	dbSelectArea("SM2")
	SM2->(dbSetOrder(1)) // M2_DATA
	If SM2->(dbSeek(dtTasa))
		nRet := SM2->M2_MOEDA2
	EndIF
Return nRet
