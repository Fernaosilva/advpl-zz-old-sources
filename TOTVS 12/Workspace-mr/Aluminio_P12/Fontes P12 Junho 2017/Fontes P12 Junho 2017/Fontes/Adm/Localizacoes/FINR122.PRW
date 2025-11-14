#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FINR122.ch"

#define PIX_DIF_COLUNA_VALORES		300		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			000		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				010		// Pixel inicial para impressao das colunas dinamicas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR1_02  º Autor ³ Totvs              º Data ³  14/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³LIBRO CAJA Y BANCOS DETALLE DE LOS MOV. LA CUENTA CORRIENTE º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINR1_02 - Localização Peru                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR122()

Local cPerg		:= "FIN122"
Local olReport

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Banco                                                 ³
³ mv_par02 - Agencia                                               ³
³ mv_par03 - Conta                                                 ³
³ mv_par04 - Data Inicio                                           ³
³ mv_par05 - Data Final											   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/

Pergunte(cPerg,.F.)
olReport := FinRelat(cPerg)
olReport:SetParam(cPerg)
olReport:PrintDialog()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINRelat  ³ Autor ³ Totvs                 ³ Data | 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criação do objeto TReport para a impressão do relatorio.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FinRelat( cPerg )           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Perguntas dos parametros                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinRelat( cPerg )

Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 //"Detalhes da Diferenca de Cambio"
Local clDesc   		:= STR0001 //"Detalhes da Diferenca de Cambio"
Local olReport

olReport:=TReport():New(clNomProg,clTitulo,cPerg,{|olReport| FinPrc122(olReport)},clDesc)
olReport:SetLandscape()					// Formato paisagem
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros

//+----------------+
//|Define as fontes|
//+----------------+

Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinpRC122 ³ Autor ³ Totvs                 ³ Data | 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinProc( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FinPrc122( olReport )

Local nReg			:= 0 //Quantidade de registros impressos
Local nPag			:= 0 //Quantidade de paginas por pagina
Local nCol			:= 0
Local cSql001		:= ""
Local aCnts			:= {}
Local cBanco		:= Substr(GetMv("MV_CXFIN"),1,TamSx3("A6_COD")[1]) + "|" +  GetMv("MV_CARTEIR")
//Local aColFin       := { "NÚM. CORREL. ", "", "", " OPERACIONES "," BANCARIAS ", "", "", "", "", ""}

Local aColFin       := { STR0002, "", "", "", "", "", "", "", "", ""}


Local aColFin2      := { STR0010 , STR0011, STR0012, STR0032,	STR0014, ;
					STR0015, "","","",""}

//Local aColFin3      := {"ÚNICO OPERACIÓN", " LA OPERACIÓN", " (TABLA 1)", "LA OPERACIÓN", "RAZÓN SOCIAL",;
//					 "DOC.SUSTENTATORIO","CÓDIGO","DENOMINACIÓN ", "      DEUDOR","    ACREEDOR "}
Local aColFin3      := {STR0017, STR0018, " ", STR0018, STR0023,;
					 STR0024, STR0025, STR0026, STR0027, STR0028}

// Deve obedecer a ordem das colunas do relatorio, caso não tenha campo na Query, identificar a primeira letra com "n - numerico, c - caracter"
Local aEquivale 	:= { "E5_NODIA", "E5_DATA", "E5_TIPO","E5_HISTOR", "E5_BENEF", "E5_NUMERO","CT2_CREDIT","CT1_DESC01","E5_VALOR","E5_VALOR"}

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

// Se aFil nao foi enviada, exibe tela para selecao das filiais

// Inicia o array totalizador com zero

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

cSql001	:= 	"SELECT SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_NODIA, SE5.E5_DATA, SE5.E5_SITUACA,SE5.R_E_C_N_O_,"
cSql001	+=	"SE5.E5_TIPO, SE5.E5_HISTOR, SE5.E5_VALOR, SE5.E5_NUMERO, SE5.E5_TIPODOC, SE5.E5_RECPAG, SE5.E5_BENEF, SE5.E5_MOEDA,"
cSql001 +=  "SA6.A6_COD, SA6.A6_NOME"
cSql001 +=	" FROM "
cSql001 +=  RetSqlName("SE5") + " SE5, "
cSql001	+=  RetSqlName("SA6") + " SA6 "
cSql001 +=	" WHERE "
cSql001 += 	" SE5.E5_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "

cSql001	+= " SE5.E5_BANCO BETWEEN '" + MV_PAR01 + "' AND '"  + MV_PAR02 + "' AND "
//cSql001	+= " SE5.E5_AGENCIA = '" + MV_PAR02 + "' AND"
//cSql001 += " SE5.E5_CONTA 	= '" + MV_PAR03 + "' AND"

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

DbSelectArea( "PER" )
PER->( DbGoTop() )

If PER->( !Eof() )
	FCabR122( olReport, nCol, aColFin, aColFin2, aColFin3) //Impressão do cabeçalho
	olReport:SetMeter( RecCount() )
	olReport:OnPageBreak( { || FCabR122( olReport, nCol, aColFin, aColFin2, aColFin3 ) } )
Endif

While PER->(!Eof())

	If olReport:Cancel()
		Exit
	EndIf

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
						nTotCre		+= PER->E5_VALOR
					Endif
				Endif
			Endif
		Endif
	Next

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

	//If Empty(MV_PAR01)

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
	Endif
	//Endif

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
RestArea(aCV3)
RestArea(aCT2)
RestArea(aCT1)
Return()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR122  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR122(Expo1,ExpN1,ExpA1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±³          ³ExpA1 = Array com as contas do ativo                        ³±±
±±³          ³ExpA2 = Array com as contas do passivo                      ³±±
±±³          ³ExpA3 = Array com as contas de patrimonio                   ³±±
±±³          ³ExpA4 = Array com as contas de gasto                        ³±±
±±³          ³ExpA5 = Array com as contas de receita                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
olReport:PrintText( STR0006 + " " + AllTrim(SM0->M0_NOMECOM),olReport:Row()+35,nColPix) //APELLIDOS Y NOMBRES, DENOMINACIÓN O RAZÓN SOCIAL:"
olReport:PrintText( STR0007 + AllTrim( PER->E5_BANCO )+ "/" + AllTrim( PER->E5_AGENCIA ) + " - " + Alltrim(PER->A6_NOME) ,olReport:Row()+35,nColPix ) //ENTIDAD FINANCIERA: "
olReport:PrintText( STR0008 + " " + Alltrim(PER->E5_CONTA),olReport:Row()+35,nColPix ) //CÓDIGO DE LA CUENTA CORRIENTE: "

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
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+034, 3000 )
FR122Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Segunda linha
// Imprime as contas

nIniDin	:= PIX_INICIAL_VALORES

For nInc := 1 To Len( aColFin )
	olReport:Say( olReport:Row(), nIniDin, PadC( Alltrim(aColFin[nInc]), 25 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next

FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Terceira linha
// Imprime as contas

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR122Prnt ³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime as linhas verticais e horizontais do relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR122Prnt( ExpA1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array com as colunas                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fTotR122  ºAutor  ³Microsiga           º Data ³  05/25/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do total                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F122RetSalºAutor  ³ Pedro Pereira Lima º Data ³  13/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F122RetSal(cBanco,cAgencia,cConta,dDtSal)
Local aArea			:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local nRetSal		:= 0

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
