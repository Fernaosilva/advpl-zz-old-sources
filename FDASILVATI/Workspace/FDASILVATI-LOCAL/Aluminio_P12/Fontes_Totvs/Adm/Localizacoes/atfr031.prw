#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "ATFR031.ch"

#define PIX_DIF_COLUNA_VALORES		170		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			170		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				110		// Pixel inicial para impressao das colunas dinamicas
#define MASK_VALOR					"@E 99999999,999.99"
#define MASK_TAXA					"@E 999.99"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFR031   º Autor ³ Totvs              º Data ³  17/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Detalhes do Ativo Fixo                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ATFR031                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATFR031()
Local cPerg		:= "ATR031"
Local olReport

//Variaveis para Controle de Linhas e Colunas Detalhe
Private nLin  := 307                  
Private nCol1 := 308

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Exercicio?         - Ano do exercicio para emissao    ³
³ mv_par02 - Seleciona filiais? - Filiais para considerar no filtro³
³ mv_par03 - Seleciona filiais? - Filiais para considerar no filtro³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

AjustaSx1()

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.)
	olReport := ATFRelat(cPerg)
	olReport :SetParam(cPerg)
	olReport :PrintDialog()
EndIf

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFRelat  ³ Autor ³ Totvs                 ³ Data | 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criação do objeto TReport para a impressão do relatorio.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ATFRelat( cPerg )           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Perguntas dos parametros                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFRelat( cPerg )

Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 //"Detalhes dos Ativos Fixos"
Local clDesc   		:= STR0001 //"Detalhes dos Ativos Fixos"
Local olReport

olReport:=TReport():New(clNomProg,clTitulo,cPerg,{|olReport| ATFProc(olReport)},clDesc)
olReport:SetLandscape()				// Formato paisagem
olReport:DisableOrientation()				// Formato paisagem
olReport:oPage:nPaperSize	:=  8 	// Impressão em papel A3
olReport:lHeaderVisible 	:= .F.	// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.	// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.	// Não imprime pagina de parametros
olReport:SetEdit(.F.)				// Não permite personilizar o relatório, desabilitando o botão <Personalizar>

Return olReport

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFProc   ³ Autor ³ Totvs                 ³ Data | 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ATFProc( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFProc( olReport )

Local nReg			:= 0 //Quantidade de registros impressos
Local nPag			:= 0 //Quantidade de paginas por pagina
Local nCol			:= 0
Local cQuery		:= ""

Local aCnts			:= {}
Local aColGrp1      := { STR0005, 		STR0008, 		STR0011, 		STR0012, 	STR0015, 		STR0018, 		STR0021, 		STR0023, 		STR0025, 		STR0026, 	STR0029, 	STR0036, 		STR0039, 	 STR0042, 		STR0045, 		STR0048, 		STR0051, 		STR0053, 		STR0056, 		STR0059, 			STR0062, 		STR0064, 			STR0067, 		STR0075, 		STR0078, 		STR0081 }
Local aColGrp12     := { STR0006, 		STR0009, 		"",      		STR0013, 	STR0016, 		STR0019, 		STR0022, 		STR0024, 		"",      		STR0027, 	STR0030, 	STR0037, 		STR0040, 	 STR0043, 		STR0046, 		STR0049, 		STR0052, 		STR0054, 		STR0057, 		STR0060, 			STR0063, 		STR0065, 			STR0068, 		STR0076, 		STR0079, 		STR0082 }
Local aColGrp13     := { STR0007, 		STR0010, 		"",      		STR0014, 	STR0017, 		STR0020, 		"",      		"",      		"",      		STR0028, 	"",      	STR0038, 		STR0041, 	 STR0044, 		STR0047, 		STR0050, 		"",      		STR0055, 		STR0058, 		STR0061, 			"",      		STR0066, 			STR0069, 		STR0077, 		STR0080, 		STR0083 }
//                     { "Codigo", 		"Conta", 		"Descrição", 	"Marca", 	"Modelo",		"Nro. Série", 	"Saldo", 		"Aquisição",	"Melhorias", 	"Retirada",	"Outros", 	"Historico", 	"Ajuste", 	 "Ajustado", 	"Data", 		"Data de", 		"Método", 		"Nro. Doc.", 	"Porcent.", 	"Depr. Acuml.",		"Depreciação", 	"Depr. Exerc.",		"Depr. Relac.",	"Depreciação.",	"Ajuste por",	"Depr. acumul." }
//                     { "relac. com",	"Contábil",		"",				"do Ativo", "do Ativo",		"e/ou placa",	"Inicial",		"Adicionais",	"",				"e/ou",		"Ajustes", 	"do Ativo", 	"por", 		 "do", 			"de", 			"Inicio", 		"Aplicado",		"de", 			"de", 			"no Excercicio", 	"do Exercicio",	"relac. com",		"com outros",	"Acumulada",	"depr. da",		"ajustada pela" }
//                     { "ativo fixo",	"do Ativo",		"",				"Fixo",		"Fixo",			"do ativo",		"",				"",				"",				"Baixas",	"", 		"em 31.12", 	"Inflação",	 "Ativo Fixo",	"Aquisição",	"de Uso",		"", 			"Autorização",	"Depreciação",	"Anterior", 		"", 			"saida e baixas",	"Ajustes",		"Historica",	"inflação",		"inflação" }
// Deve obedecer a ordem das colunas do relatorio
Local aEquivale 	:= { "N1_CBASE", 	"N3_CCONTAB", 	"N1_DESCRIC", 	"N1_MARCA",	"N1_MODELO",	"N1_CHAPA", 	"NSLDINIC", 	"NAQUIS", 		"NAMPLIA", 		"NBAIXAS",	"NAJUSTES",	"NHIST",		"NAJUSINFLA","NHIST",		"N1_AQUISIC",	"N3_DINDEPR", 	"CMETODO",		"N3_AUTDEPR",	"N3_TXDEPR1",	"NDEPRACM",			"NDEPRACM2",	"NDEPRBXS",			"NAJUSTES2", 	"NDEPRHIST",	"NAJUDINLFA",	"NDEPRHIST" }
Local aInfo         := {}
Local aTotais		:= {}

Local nInc			:= 0                           
Local nPos			:= 0
Local nPosEquiv		:= 0
Local nCnts			:= 0 
Local nValor		:= 0
Local cStrFil		:= ""
Local oFont 		:= TFont():New( "Courier New",, -06 )
Local oFont7 		:= TFont():New( "Courier New",, -06 )
Local oFont8 		:= TFont():New( "Courier New",, -08 )
Local aVert			:= { 5, 130, 250, PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local nLimitrofe	:= 4850
Local nLinHist 		:= 1 
Local aHistorico	:= {}
Local aSelFil		:= {}
Local nRowStart		:= 0 
Local cValZero      := "0.00"
Local nPosIni       := 0
Local nPosFim       := 0
Local nCount        := 0
Local cDescActivo   := ""

PRIVATE aMetodo     := {"",""}

// Se aFil nao foi enviada, exibe tela para selecao das filiais
If MV_PAR03 == 1
	aSelFil := AdmGetFil()

	If Len( aSelFil ) <= 0
		Return
	EndIf 
EndIf

If olReport:oPage:nPaperSize <>  8
	Help( " ", 1, "AFR031PAPER",,STR0090, 1, 0 )   //"Impressão somente em papel A3. Altere a tipo de papel selecionado"
    olReport:CancelPrint()
EndIf

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

//Query para trazer o saldo das contas
cQuery := "SELECT DISTINCT "
cQuery += "   N1_CBASE,    "
cQuery += "   N1_ITEM,     "
cQuery += "   N1_MARCA,    "
cQuery += "   N1_MODELO,   "
cQuery += "   N3_CCONTAB,  "
cQuery += "   N1_DESCRIC,  "
cQuery += "   N1_CHAPA,    "
cQuery += "   N3_VORIG1,   "
cQuery += "   N1_AQUISIC,  "
cQuery += "   N3_TPDEPR,   "
cQuery += "   N3_DINDEPR,  "
cQuery += "   N3_TXDEPR1,  "
cQuery += "   N3_AUTDEPR , "
cQuery += "   N1_BAIXA,    "
cQuery += "   N3_BAIXA,    "
cQuery += "   N1_CONSAB,   "
cQuery += "   N1_STATUS,   "
cQuery += "   N3_TIPO      "
cQuery += "FROM " 
cQuery += RetSqlName( "SN1" ) + " SN1,       " 
cQuery += RetSqlName( "SN3" ) + " SN3,       "
cQuery += RetSqlName( "CT2" ) + " CT2        "
cQuery += "WHERE SN1.N1_CBASE = SN3.N3_CBASE "
cQuery += "   AND SN3.N3_TIPO = '01' AND     "

// Filtro de filiais
If MV_PAR03 == 1
	For nInc := 1 To Len( aSelFil )
		cStrFil += "'" + aSelFil[nInc] + "'"

		If nInc < Len( aSelFil )
			cStrFil += ", "
		EndIf
	Next
	cQuery += "N1_FILIAL IN ( " + cStrFil + " ) AND "
Else
	cQuery += "N1_FILIAL = '" + xFilial( "SN1" ) + "' AND "
EndIf

If MV_PAR02 == 1
	cQuery += "N3_BAIXA IN (' ','0','1') AND "    
Else
	cQuery += "N3_BAIXA IN (' ','0') AND "   	
Endif

If TcSrvType() == "AS/400"
	cQuery += " SN1.@DELETED@ <> '*' AND "
	cQuery += " SN3.@DELETED@ <> '*' " 
Else
	cQuery += " SN1.D_E_L_E_T_ <> '*' AND "
	cQuery += " SN3.D_E_L_E_T_ <> '*' "
Endif

cQuery += "ORDER BY N1_CBASE, N1_ITEM "
cQuery := ChangeQuery( cQuery  )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), "PER",.T.,.T.)

TCSetField( "PER", "N1_AQUISIC"	,	"D", 08, 0 )
TCSetField( "PER", "N3_DINDEPR"	,	"D", 08, 0 )
TCSetField( "PER", "N3_VORIG1"	,	"N", TamSX3( "N3_VORIG1"  )[1], TamSX3( "N3_VORIG1"  )[2] )
TCSetField( "PER", "N3_TXDEPR1"	,	"N", TamSX3( "N3_TXDEPR1" )[1], TamSX3( "N3_TXDEPR1" )[2] )  

DbSelectArea( "PER" )
PER->( DbGoTop() )
If PER->( !Eof() )
	FCabR031( olReport, nCol, aColGrp1, aColGrp12, aColGrp13 ) //Impressão do cabeçalho
	aTotais	:= FR031Array( aEquivale )
EndIf

// Determina o pixel vertical inicial
nRowStart		:= olReport:Row()

PER->(dbGoTop())
olReport:SetMeter( RecCount() )

While PER->(!Eof())
	If olReport:Cancel()
		Exit
	EndIf
	
	If Year( PER->N1_AQUISIC ) > MV_PAR01
		PER->( dbSkip() )
		Loop
	EndIf

	FR031PgMtd(PER->N3_TPDEPR)

	aVert := { 120 }                      
	nPosEquiv := 120	//PIX_EQUIVALENTE
	aInfo := FRInfoATF( PER->N1_CBASE, PER->N1_ITEM, MV_PAR01 )

	For nInc := 1 To Len( aEquivale )
		// Se for um campo, alimenta a coluna com seu conteudo
		// Caso contrario, obtem as informacoes da funcao 
		If PER->( FieldPos( aEquivale[nInc] ) ) > 0
			If ValType( PER->&( aEquivale[nInc] ) ) == "C"
				If Upper( aEquivale[nInc] ) == "N1_DESCRIC"
					//For Next para tratamento de quebra de linha para impressão da descrição do Bem,
					//quando o mesmo ultrapassar 14 caracteres.					
					lExit := .F.
					For nCount := 1 To MlCount(RTrim(PER->N1_DESCRIC),14)           
						nPosIni := If(nCount==1,1,If(nCount==2,15,If(nCount==3,29,43)))
						nPosFim := 14
                		cDescActivo := RTrim(Subs(PER->N1_DESCRIC,nPosIni,nPosFim))
  						If Empty(cDescActivo) //Se Chegar ao Fim da Descricao
					 		Exit
						Endif
 			 			If nCount > 1
							olReport:SkipLine( 1 )
						EndIf                
						olReport:Say( olReport:Row(), nPosEquiv, cDescActivo, oFont7 )	 
						If nCount == 2
							olReport:Say( olReport:Row(), 2840, aMetodo[nCount], oFont7)
						EndIf						
						If nCount == 1
							FR031PrtCol(olReport,aInfo,aEquivale,aTotais,nPosEquiv,aVert)
							lExit := .T.
						EndIf		
						nPag++	// Incrementa Quantidade de registros por pagina
						nReg++	// Incrementa Quantidade de registros impressos  

						if ncount > 1
							nLin  += 30            	// Linha  Detalhe - Incremento 
							FR031Col( olReport)		// Coluna Detalhe						
						endif																										

                    Next nCount
                    If lExit
                    	Exit
                    EndIf	
                Else    
					olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ), oFont7 )
                EndIf

			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "D"
				olReport:Say( olReport:Row(), nPosEquiv, DtoC( PER->&( aEquivale[nInc] ) ),  oFont7 )

			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "N"
				olReport:Say( olReport:Row(), nPosEquiv, Transform( PER->&( aEquivale[nInc] ), MASK_VALOR), oFont7 )

				// Ajusta os totalizadores
				aTotais[nInc] += PER->&( aEquivale[nInc] )
			EndIf

		Else
			If !Empty( aInfo )
				If Upper( aEquivale[nInc] ) == "NAMPLIA"
					nValor := aInfo[1]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NBAIXAS"
					nValor := aInfo[8]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPRACM"
					nValor := aInfo[3]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPRACM2"
					nValor := aInfo[4]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPRBXS"
					nValor := aInfo[5]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPRHIST"
					nValor := aInfo[3] + aInfo[4] + aInfo[5]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor                
					aInfo[16] := nValor

				ElseIf Upper( aEquivale[nInc] ) == "NSLDINIC"
					// Se o bem foi adquirido em exercícios anteriores, obter o valor do registro tipo 01. 
					// Caso contrário, preencher com 0 (zero).
					If Year( PER->N1_AQUISIC ) < MV_PAR01
						nValor := PER->N3_VORIG1
					EndIf
	
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor
	
				ElseIf Upper( aEquivale[nInc] ) == "NAQUIS"
					// Se o bem foi adquirido no exercício do relatório, obter do registro tipo 01. 
					// Caso contrário, preencher com 0 (zero).
					If Year( PER->N1_AQUISIC ) == MV_PAR01
						nValor := PER->N3_VORIG1
					Else
						nValor := 0
					EndIf
	
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NHIST"
					If MV_PAR02==1 .and. !Empty(PER->N3_BAIXA) .AND. !Empty(PER->N1_BAIXA)
						nValor := PER->N3_VORIG1 + aInfo[1]
					Else
						nValor := PER->N3_VORIG1 + aInfo[1] - aInfo[8]
					Endif
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor 
					aInfo[12] := nValor

				ElseIf Upper( aEquivale[nInc] ) == "CMETODO"
					If PER->N3_TPDEPR <> "1"
						olReport:Say( olReport:Row(), nPosEquiv, Subs(GetTPDesc( PER->N3_TPDEPR ),1,13), oFont7 )
					EndIf
				ElseIf Upper( aEquivale[nInc] ) == "NAJUSTES"
					nValor := aInfo[09]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NAJUSINFLA"
					nValor := aInfo[11]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NAJUSTADO"
					nValor := aInfo[11] + aInfo[09]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aInfo[12] := nValor
					aTotais[nInc] += nValor
					
				ElseIf Upper( aEquivale[nInc] ) == "NAJUSTES2"
					nValor := aInfo[14]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NAJUDINFLA"
					nValor := aInfo[15]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
					aTotais[nInc] += nValor
				EndIf			
			EndIf
		EndIf
		nPosEquiv += PIX_DIF_COLUNA_VALORES
		aAdd( aVert, nPosEquiv )                     
	Next

	nLimitrofe := nIniDin
	nLin  += 30          					  // Linha Detalhe - Incremento 
	FR031Lin( olReport)						  // Linha  Detalhe						
	FR031Col( olReport)						  // Coluna Detalhe						
	olReport:SkipLine( 1 )

	olReport:OnPageBreak( { || FCabR031( olReport, nCol, aColGrp1, aColGrp12, aColGrp13 ) } )
	If nPag >= 100
		If nReg > 0
			FTotR031( olReport, nCol, aTotais )
		EndIf
	   	FR031Lin( olReport)					 // Linha  Detalhe - Apos Fim da Pagina						
		nLin  := 307						 // Reinicia Variavel a Cada Inicio de Folha
		nCol1 := 308						 // Reinicia Variavel a Cada Inicio de Folha
		olReport:EndPage(.T.)               // Finaliza Pagina
		nPag := 0
		olReport:setRow( nRowStart )
	EndIf    
      
	FR031Lin( olReport)						 // Linha  Detalhe - Apos Fim da Impressão

	DbSelectArea("PER")
	PER->( DbSkip() )	

	olReport:IncMeter()      
End
	
If cPaisLoc == "PER"
	If MV_PAR04 == 1 
		IF MSGYESNO(STR0093)
		   Processa({|| GerArq(AllTrim(MV_PAR05))},,STR0094)
		Endif   
	EndIF
EndIf

If nReg > 0
	FTotR031( olReport, nCol, aTotais )     // Imprime Totais
EndIf

PER->( DbCLoseArea() )

Return olReport

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR031  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR031(Expo1,ExpN1,ExpA1)  				                  ³±±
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
Static Function FCabR031( olReport, nCol, aColGrp1, aColGrp12, aColGrp13 )
Local nInc			:= 0
Local aVert			:= { 100, 440, 1120, 2820, 3160, 4860, 5020 } 
Local nIniDin		:= PIX_INICIAL_VALORES	// Pixel redimencionado dinamicamente
Local oFont 		:= TFont():New( "Courier New",, -06 )
Local oFont7b 		:= TFont():New( "Courier New",, -06,,.T. )
Local oFont8 		:= TFont():New( "Courier New",, -08 )
Local oFont8b 		:= TFont():New( "Courier New",, -08,,.T. )
Local cRUC      	:= If(Empty(SM0->M0_CGC),"53113791000122",SM0->M0_CGC)
Local cApellido 	:= If(Empty(SM0->M0_NOMECOM),"TOTVS S.A.",SM0->M0_NOMECOM)
Local nLimitrofe	:= 4850
Local nCharPCol		:= 16	 // Quantidade de caracteres por coluna

//Variaveis para Controle de Linhas e Colunas Detalhe
Local nCol3 := 307                  
Local nCol4 := 170

//Impressão Linhas e Colunas Cabecalho
olReport:Box (nCol4    ,110  ,nCol3 ,4536 )  // Retangulo Cabeçalho
olReport:Line(nCol4+40 ,110  ,210   ,4536 )  // Linha Horizontal
olReport:Line(nCol4+40 ,270  ,nCol3 ,270  )  // 02 Coluna Cabeçalho
olReport:Line(nCol4    ,450  ,nCol3 ,450  )  // 03 Coluna Cabeçalho
olReport:Line(nCol4+40 ,630  ,nCol3 ,630  )  // 04 Coluna Cabeçalho
olReport:Line(nCol4+40 ,800  ,nCol3 ,800  )  // 05 Coluna Cabeçalho
olReport:Line(nCol4+40 ,960  ,nCol3 ,960  )  // 06 Coluna Cabeçalho		
olReport:Line(nCol4    ,1130 ,nCol3 ,1130 )  // 07 Coluna Cabeçalho
olReport:Line(nCol4+40 ,1310 ,nCol3 ,1310 )  // 08 Coluna Cabeçalho
olReport:Line(nCol4+40 ,1480 ,nCol3 ,1480 )  // 09 Coluna Cabeçalho
olReport:Line(nCol4+40 ,1650 ,nCol3 ,1650 )  // 10 Coluna Cabeçalho	
olReport:Line(nCol4+40 ,1820 ,nCol3 ,1820 )  // 11 Coluna Cabeçalho
olReport:Line(nCol4+40 ,1990 ,nCol3 ,1990 )  // 12 Coluna Cabeçalho
olReport:Line(nCol4+40 ,2160 ,nCol3 ,2160 )  // 13 Coluna Cabeçalho
olReport:Line(nCol4+40 ,2330 ,nCol3 ,2330 )  // 14 Coluna Cabeçalho
olReport:Line(nCol4+40 ,2500 ,nCol3 ,2500 )  // 15 Coluna Cabeçalho	
olReport:Line(nCol4+40 ,2655 ,nCol3 ,2655 )  // 16 Coluna Cabeçalho		
olReport:Line(nCol4    ,2830 ,nCol3 ,2830 )  // 17 Coluna Cabeçalho	
olReport:Line(nCol4+40 ,3010 ,nCol3 ,3010 )  // 18 Coluna Cabeçalho					
olReport:Line(nCol4    ,3170 ,nCol3 ,3170 )  // 19 Coluna Cabeçalho
olReport:Line(nCol4+40 ,3350 ,nCol3 ,3350 )  // 20 Coluna Cabeçalho			
olReport:Line(nCol4+40 ,3520 ,nCol3 ,3520 )  // 21 Coluna Cabeçalho			
olReport:Line(nCol4+40 ,3690 ,nCol3 ,3690 )  // 22 Coluna Cabeçalho				
olReport:Line(nCol4+40 ,3860 ,nCol3 ,3860 )  // 23 Coluna Cabeçalho			
olReport:Line(nCol4+40 ,4030 ,nCol3 ,4030 )  // 24 Coluna Cabeçalho			
olReport:Line(nCol4+40 ,4200 ,nCol3 ,4200 )  // 25 Coluna Cabeçalho					
olReport:Line(nCol4+40 ,4370 ,nCol3 ,4370 )  // 26 Coluna Cabeçalho			

//Cabeçalho    
olReport:Say( olReport:Row()+35  ,110, "FORMATO 7.1: REGISTRO DE ACTIVOS FIJOS - DETALLE DE LOS ACTIVOS FIJOS", oFont8b )		
olReport:Say( olReport:Row()+55  ,110, STR0002			, oFont8b)	   			 		// Período
olReport:Say( olReport:Row()+55  ,890, ":"    			, oFont8 ) 
olReport:Say( olReport:Row()+55  ,910, Str(mv_par01,4)	, oFont8 ) 
olReport:Say( olReport:Row()+85  ,110, STR0003			, oFont8b)						// RUC
olReport:Say( olReport:Row()+85  ,890, ":"				, oFont8 )
olReport:Say( olReport:Row()+85  ,910, cRuc			, oFont8 ) 
olReport:Say( olReport:Row()+110 ,110, STR0004			, oFont8b)						// Apellidos y nombres...
olReport:Say( olReport:Row()+110 ,890, ":"				, oFont8 )
olReport:Say( olReport:Row()+110 ,910, AllTrim( Upper(Capital( cApellido) )), oFont8 )
olReport:SkipLine( 04 )

// Primeira linha   
olReport:SkipLine( 1 )
olReport:Say( olReport:Row()+025, 0510, PadC( STR0084,	4 * nCharPCol ),	oFont )		// Detalhes do Ativo Fixo
olReport:Say( olReport:Row()+025, 2840, PadC( STR0086,	2 * nCharPCol ),	oFont )		// Depreciacao
olReport:SkipLine( 1 )
nIniDin *= Len( aColGrp1 )
nLimitrofe := nIniDin
olReport:SkipLine( 1 )

// Segunda linha
aVert	:= { 100 }	//PIX_INICIAL_VALORES }                                     
nIniDin	:= 100
nLinPix := 32
For nInc := 1 To Len( aColGrp1 )
	olReport:Say( olReport:Row(), nIniDin+020, PadC( aColGrp1[nInc], 16 ), oFont7b )
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )      
olReport:SkipLine( 1 )

// Terceira linha
// Imprime as contas
nIniDin	:= 100	
For nInc := 1 To Len( aColGrp12 )
	olReport:Say( olReport:Row(), nIniDin+020, PadC( aColGrp12[nInc], 16 ), oFont7b )
	nIniDin += PIX_DIF_COLUNA_VALORES
Next
olReport:SkipLine( 1 )

// Quarta linha
// Imprime as contas
nIniDin	:= 100	
For nInc := 1 To Len( aColGrp13 )
	olReport:Say( olReport:Row(), nIniDin+020, PadC( aColGrp13[nInc], 16 ), oFont7b )
	nIniDin += PIX_DIF_COLUNA_VALORES
Next                             
olReport:SkipLine( 1 )

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTotR031  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTotR031(Expo1,ExpN1,ExpA1)  				                  ³±±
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
Static Function FTotR031( olReport, nCol, aTotais )
Local nInc			:= 0
Local aVert			:= { 120 }
Local nIniDin		:= 120
Local oFont7b 		:= TFont():New( "Courier New",, -06,,.T. )
//Local oFont8 		:= TFont():New( "Courier New",, -08 )
Local nLimitrofe	:= 4850

For nInc := 1 To Len( aTotais )
	If nInc < 6
		aTotais[nInc]:=""
	EndIf	
	If nInc == 6
		olReport:Say( olReport:Row()+10, aVert[nInc], "Totales", 			oFont7b )		// Totais
    Else
		If ValType( aTotais[nInc] ) == "N"
			olReport:Say( olReport:Row()+10, aVert[nInc], Transform(aTotais[nInc], MASK_VALOR ), oFont7b )
		EndIf
	EndIf	
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next

nLimitrofe := nIniDin

aVert   := {100}
nIniDin := 100
For nInc := 1 To 26 //Len(aTotais)
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin)
Next nInc

olReport:SkipLine( 1 )

Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR031Array³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica quais colunas tem totalizadores e retorna array    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR031Array( ExpA1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array com os campos                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR031Array( aEquivale )
Local aRet	:= {}
Local nInc	:= 0

If Select( "PER" ) > 0
	For nInc := 1 To Len( aEquivale )
		If PER->( FieldPos( aEquivale[nInc] ) ) > 0
			If ValType( PER->&( aEquivale[nInc] ) ) == "N"
				aAdd( aRet, 0 )
			Else
				aAdd( aRet, NIL )
			EndIf
		Else
			// Se foi atribuido variavel numerica, define 0
			If Upper( Left( aEquivale[nInc], 1 ) ) == "N"
				aAdd( aRet, 0 )
			Else
				aAdd( aRet, NIL )
			EndIf
		EndIf
	Next
EndIf

Return aRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FRInfoATF ³ Autor ³ Totvs                 ³ Data | 20/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com historico/valores do ativo             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FRInfoATF( cBase, cItem, cExercicio, lConsBaixados )	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRInfoATF( cBase, cItem, nExercicio, lConsBaixados )
Local aRet		 := {}
Local nAmplia	 := 0
Local nAmplia2	 := 0
Local nReaval	 := 0
Local nReaval2	 := 0
Local nBaixas	 := 0
Local nDeprAcm	 := 0
Local nDeprAcm2	 := 0
Local nDeprBxs	 := 0
Local nAjustes   := 0
Local nAjustado  := 0
Local nAjustes2  := 0
Local nAjusInfla := 0
Local nAjuDInfla := 0                   
Local nHistorico := 0

DEFAULT lConsBaixados := .F.

DbSelectArea( "SN4" )
SN4->( DbSetOrder(1) )
SN4->( DbSeek( xFilial( "SN4" ) + cBase + cItem ) )
While SN4->( !Eof() ) .AND. xFilial( "SN4" ) + cBase + cItem == SN4->( N4_FILIAL + N4_CBASE + N4_ITEM )

	If SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "09" .AND. SN4->N4_TIPOCNT == "1"		// Melhorias
		nAmplia += SN4->N4_VLROC1

	ElseIf SN4->N4_TIPO == "02" .AND. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"	// Reavaliacoes
		nReaval += SN4->N4_VLROC1

	ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "1"	// Baixas
		nBaixas += SN4->N4_VLROC1
 
	ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "4"	// Depreciação sobre as Baixas
		nDeprBxs += SN4->N4_VLROC1 

	ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "3"	// Outras depreciacoes                            
		nAjustes += SN4->N4_VLROC1
	
	ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "1"								// Ampliacao
		nAmplia2 += SN4->N4_VLROC1

	ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "3"								// Reavaliacoes
		nReaval2 += SN4->N4_VLROC1

	ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "4"								// Depreciacao acumulado no exercicio anterior
	    // Valor da depreciação até o final do exercício anterior. 
		If Year( SN4->N4_DATA ) < nExercicio
			nDeprAcm += SN4->N4_VLROC1
		EndIf
		
	ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"								// Depreciacao acumulado no exercicio anterior
		// Total da depreciação calculada no exercício. 
		If Year( SN4->N4_DATA ) == nExercicio
			nDeprAcm2 += SN4->N4_VLROC1
		EndIf                   
				DbSelectArea( "SN3" )
		SN3->( DbSetOrder( 1 ) )
		If SN3->(dbSeek(xFilial("SN3")+SN4->N4_CBASE+SN4->N4_ITEM+SN4->N4_TIPO+"1"+SN4->N4_SEQ))
			nDeprAcm2 := 0
		EndIf	
	EndIf

	SN4->( DbSkip() )
End

aAdd( aRet, nAmplia + nReaval )			// 01- Melhorias = ampliacao + reavalizacao
aAdd( aRet, nBaixas )					// 02- Baixas
aAdd( aRet, nDeprAcm )					// 03- Depreciacao Acumulada no exercicio anterior
aAdd( aRet, nDeprAcm2 )					// 04- Depreciacao Acumulada no exercicio atual
aAdd( aRet, nDeprBxs + nReaval2 )		// 05- Baixas no exercicio atual + reavaliacoes
aAdd( aRet, nReaval )					// 06- Reavaliacoes
aAdd( aRet, nAmplia )					// 07- Ampliacoes
aAdd( aRet, nBaixas+nAmplia2 )			// 08- Baixas e Ampliacoes
aAdd( aRet, nAjustes )					// 09- Outros ajustes
aAdd( aRet, nHistorico )                // 10- Valor historico do ativo fixo em 31/12
aAdd( aRet, nAjusInfla ) 				// 11- Ajustes por Inflação.
aAdd( aRet, nAjustado )                 // 12- Valor ajustado do ativo fixo em 31/12
aAdd( aRet, "CMETODO" )					// 13- Metodo Aplicado.
aAdd( aRet, nAjustes2 )					// 14- Depreciação relacionada outros Ajustes - OCORRENCIA 6
aAdd( aRet, nAjuDInfla )				// 15- Ajustes por Depreciação de inflação

Return aRet

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetTPDesc ³ Autor ³ Totvs                 ³ Data | 20/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao do tipo de depreciacao.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³getTPDesc( SN3->N3_TPDEPR )                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetTPDesc( cTpDepr )
Local cDesc := ""

DbSelectArea( "SN0" )
SN0->( DbSetOrder( 1 ) )
If SN0->( DbSeek( xFilial( "SN0" ) + "20" + cTpDepr ) )
	cDesc := AllTrim(SN0->N0_DESC01)
EndIf

Return cDesc

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FR031PrtCol ³ Autor ³ Jose Lucas         ³ Data | 28/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir demais colunas quando N1_CBASE impresso em 2 ou + ³±±
±±³          ³ linhas.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR031PrtCol(olReport,aInfo,aEquivale,aTotais,nPosEquiv,aVert)
Local nValor := 0.00
Local nInc   := 1
Local oFont7 		:= TFont():New( "Courier New",, -06 )

nPosEquiv += PIX_DIF_COLUNA_VALORES

For nInc := 4 To Len(aEquivale)							

	If Upper( aEquivale[nInc] ) == "N1_MARCA"
		olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ),  oFont7 )
			
	ElseIf Upper( aEquivale[nInc] ) == "N1_MODELO"
		olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ),  oFont7 )
			
	ElseIf Upper( aEquivale[nInc] ) == "N1_CHAPA"
		olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ),  oFont7 )
		
	ElseIf Upper( aEquivale[nInc] ) == "N3_AUTDEPR"
		olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ),  oFont7 )

	ElseIf Upper( aEquivale[nInc] ) == "NAMPLIA"
		nValor := aInfo[1]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NBAIXAS"
		nValor := aInfo[8]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NDEPRACM"
		nValor := aInfo[3]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NDEPRACM2"
		nValor := aInfo[4]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NDEPRBXS"
		nValor := aInfo[5]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NDEPRHIST"
		nValor := aInfo[3] + aInfo[4] + aInfo[5]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor                
		//aInfo[16] := nValor

	ElseIf Upper( aEquivale[nInc] ) == "NSLDINIC"
		// Se o bem foi adquirido em exercícios anteriores, obter o valor do registro tipo 01. 
		// Caso contrário, preencher com 0 (zero).
		If Year( PER->N1_AQUISIC ) < MV_PAR01
			nValor := PER->N3_VORIG1
		EndIf
	
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor
	
	ElseIf Upper( aEquivale[nInc] ) == "NAQUIS"
		// Se o bem foi adquirido no exercício do relatório, obter do registro tipo 01. 
		// Caso contrário, preencher com 0 (zero).
		If Year( PER->N1_AQUISIC ) == MV_PAR01
			nValor := PER->N3_VORIG1
		Else
			nValor := 0
		EndIf
	
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NHIST"
		If MV_PAR02==1 .and. !Empty(PER->N3_BAIXA) .AND. !Empty(PER->N1_BAIXA)
			nValor := PER->N3_VORIG1 + aInfo[1]
		Else
			nValor := PER->N3_VORIG1 + aInfo[1] - aInfo[8]
		Endif
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor 
		aInfo[12] := nValor
	ElseIf Upper( aEquivale[nInc] ) == "N1_AQUISIC"
		olReport:Say( olReport:Row(), nPosEquiv+20, DtoC( PER->&( aEquivale[nInc] ) ),  oFont7 )
		aTotais[nInc] := ""
	ElseIf Upper( aEquivale[nInc] ) == "N3_DINDEPR"
		olReport:Say( olReport:Row(), nPosEquiv+20, DtoC( PER->&( aEquivale[nInc] ) ),  oFont7 )
		aTotais[nInc] := ""
	ElseIf Upper( aEquivale[nInc] ) == "CMETODO"
		If PER->N3_TPDEPR <> "1"
			olReport:Say( olReport:Row(), nPosEquiv, Subs(GetTPDesc( PER->N3_TPDEPR ),1,13), oFont7 )
		EndIf					
	ElseIf Upper( aEquivale[nInc] ) == "N3_TXDEPR1"
		olReport:Say( olReport:Row(), nPosEquiv, Transform( PER->&( aEquivale[nInc] ), MASK_VALOR),  oFont7 )
		aTotais[nInc] := ""
	ElseIf Upper( aEquivale[nInc] ) == "NAJUSTES"
		nValor := aInfo[09]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NAJUSINFLA"
		nValor := aInfo[11]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NAJUSTADO"
		nValor := aInfo[11] + aInfo[09]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aInfo[12] := nValor
		aTotais[nInc] += nValor
					
	ElseIf Upper( aEquivale[nInc] ) == "NAJUSTES2"
		nValor := aInfo[14]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor

	ElseIf Upper( aEquivale[nInc] ) == "NAJUDINFLA"
		nValor := aInfo[15]
		olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont7 )
		aTotais[nInc] += nValor
	EndIf			
	nPosEquiv += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nPosEquiv )
Next nInc	
Return( aTotais )    

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR031PgMtd³ Autor ³ Jose Lucas            ³ Data | 28/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebrar descricao do metodo de calculo em 2 elementos para ³±±
±±³          ³ ser impresso em 2 linhas.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR031PgMtd()
Local nCount  := 0
Local nPosIni := 0
Local nPosFim := 0
Local cDscMetodo := ""       

If ! PER->N3_TPDEPR $ " |1"
	aMetodo := {}
	cMetodo := GetTPDesc( PER->N3_TPDEPR )
	For nCount := 1 To MlCount(RTrim(cMetodo),13)           
		nPosIni := If(nCount==1,1,If(nCount==2,14,If(nCount==3,27,40)))
		nPosFim := If(nCount==1,13,nCount*13) 
   		cDscMetodo := RTrim(Subs(cMetodo,nPosIni,nPosFim))
		If Empty(cDscMetodo) 
		   Exit
		Endif
		AADD(aMetodo,cDscMetodo)
    Next nCount
EndIf 	     
Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR031Col  ³ Autor ³ Jose Lucas            ³ Data | 24/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime a colunas do relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR031Col( ExpO1 )      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto Report.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR031Col( olReport)
	olReport:Line(nCol1 ,110  ,nCol1+30 ,110  )  // 01 Coluna Detalhe
	olReport:Line(nCol1 ,270  ,nCol1+30 ,270  )  // 02 Coluna Detalhe
	olReport:Line(nCol1 ,450  ,nCol1+30 ,450  )  // 03 Coluna Detalhe
	olReport:Line(nCol1 ,630  ,nCol1+30 ,630  )  // 04 Coluna Detalhe
	olReport:Line(nCol1 ,800  ,nCol1+30 ,800  )  // 05 Coluna Detalhe
	olReport:Line(nCol1 ,960  ,nCol1+30 ,960  )  // 06 Coluna Detalhe
	olReport:Line(nCol1 ,1130 ,nCol1+30 ,1130 )  // 07 Coluna Detalhe
	olReport:Line(nCol1 ,1310 ,nCol1+30 ,1310 )  // 08 Coluna Detalhe
	olReport:Line(nCol1 ,1480 ,nCol1+30 ,1480 )  // 09 Coluna Detalhe
	olReport:Line(nCol1 ,1650 ,nCol1+30 ,1650 )  // 10 Coluna Detalhe
	olReport:Line(nCol1 ,1820 ,nCol1+30 ,1820 )  // 11 Coluna Detalhe
	olReport:Line(nCol1 ,1990 ,nCol1+30 ,1990 )  // 12 Coluna Detalhe
	olReport:Line(nCol1 ,2160 ,nCol1+30 ,2160 )  // 13 Coluna Detalhe
	olReport:Line(nCol1 ,2330 ,nCol1+30 ,2330 )  // 14 Coluna Detalhe
	olReport:Line(nCol1 ,2500 ,nCol1+30 ,2500 )  // 15 Coluna Detalhe
	olReport:Line(nCol1 ,2655 ,nCol1+30 ,2655 )  // 16 Coluna Detalhe
	olReport:Line(nCol1 ,2830 ,nCol1+30 ,2830 )  // 17 Coluna Detalhe
	olReport:Line(nCol1 ,3010 ,nCol1+30 ,3010 )  // 18 Coluna Detalhe
	olReport:Line(nCol1 ,3170 ,nCol1+30 ,3170 )  // 19 Coluna Detalhe
	olReport:Line(nCol1 ,3350 ,nCol1+30 ,3350 )  // 20 Coluna Detalhe
	olReport:Line(nCol1 ,3520 ,nCol1+30 ,3520 )  // 21 Coluna Detalhe
	olReport:Line(nCol1 ,3690 ,nCol1+30 ,3690 )  // 22 Coluna Detalhe
	olReport:Line(nCol1 ,3860 ,nCol1+30 ,3860 )  // 23 Coluna Detalhe
	olReport:Line(nCol1 ,4030 ,nCol1+30 ,4030 )  // 24 Coluna Detalhe
	olReport:Line(nCol1 ,4200 ,nCol1+30 ,4200 )  // 25 Coluna Detalhe
	olReport:Line(nCol1 ,4370 ,nCol1+30 ,4370 )  // 26 Coluna Detalhe
	olReport:Line(nCol1 ,4536 ,nCol1+30 ,4536 )  // 27 Coluna Detalhe
	nCol1  += 30           					      //    Coluna Detalhe - Incremento 
	
Return                   

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR031Lin  ³ Autor ³ Jose Lucas            ³ Data | 24/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime a linhas do relatorio.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR031Lin( ExpO1 )      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto Report.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR031Lin( olReport)
	olReport:Line(nLin,110,nLin,4536)		  // Linha Detalhe
Return                   


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx1 ³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta os parametros do relatorio.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSx1()  			       				                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()
Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpEng := {}                    

SX1->(dbSetOrder(1))
If SX1->(dbSeek("ATR031    "+"01"))
	If SX1->X1_TIPO == "C"
		While !SX1->(Eof()) .and. SX1->X1_GRUPO == "ATR031    "
			RecLock("SX1",.F.)
			dbDelete()
			MsUnLock()
			SX1->(dbSkip())
		End
	EndIf
EndIf			

aHelpPor :={"Informe o Exercicio."}
aHelpEsp :={"Informe el Ejercicio."}
aHelpEng :={"Informe o Exercicio."}
PutSx1( "ATR031", "01", "Exercicio?","Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","","","",;
				"mv_par01","","","","","","","",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :={"Determina se o valor das baixas realiza-",;
			"das no exercício serão consideradas para",;
			"composição do saldo atual do bem.       ",;
			"O saldo atual do bem tem o valor das    ",;
			"baixas já descontado. Por esta opção, o ",;
			"bem poderá ser impresso pelo seu valor  ",;
			"acrescido das baixas do exercício.      ",;
			"Bens com saldo atual zerados não serão  ",;
			"impressos no relatório."}
aHelpEsp :={"Determina si el valor de las bajas reali",;
			"zadas en el ejercicio se consideraran en",;
			"la composicion del saldo actual del bien",;
			"El saldo actual del bien tiene desconta-",;
			"do el valor de las bajas.               ",;
			"Por medio de esta opcion, el bien puede ",;
			"imprimirse por su valor sumado con las  ",;
			"bajas del ejercicio.                    ",;
			"Bienes con saldo actual con valor cero  ",;
			"no se imprimiran en el informe.         "}
aHelpEng :={"Determina se o valor das baixas realiza-",;
			"das no exercício serão consideradas para",;
			"composição do saldo atual do bem.       ",;
			"O saldo atual do bem tem o valor das    ",;
			"baixas já descontado. Por esta opção, o ",;
			"bem poderá ser impresso pelo seu valor  ",;
			"acrescido das baixas do exercício.      ",;
			"Bens com saldo atual zerados não serão  ",;
			"impressos no relatório."}
PutSx1( "ATR031", "02","Considera baixas?","Considera baixas?","Considera baixas?","MV_CH2","N",1,0,2,"C","","","","",;
				"mv_par02","Sim","Si","Yes","","Nao","No","No",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :={"Informar se é para selecionar filiais. "}
aHelpEsp :={"Informe si hay que seleccionar sucursa-",;
			"les"}
aHelpEng :={"Informar se é para selecionar filiais. "}
PutSx1( "ATR031", "03","Seleciona Filiais?" , "Selecciona sucursales?" , "Select Branches?" ,"MV_CH3","N",1,0,2,"C","","","","",;
				"mv_par03","Sim","Si","Yes","","Nao","No","No",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)
				
If cPaisloc == "PER"
	PutSx1("ATR031","04","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH4","N",1,0,0,"C","","","","","MV_PAR04","Sim","Si","Yes","",;
	"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})
	
	PutSx1("ATR031","05","Diretorio ?","¿Directorio?","Directory?","MV_CH5","C",40,0,0,"G","","DIR","","","MV_PAR05","","","","",;
	"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
EndIf					

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq                                 ³ Data ³ 19.03.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ 7.1 - Estructura del Registro de Activos Fijos             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)

Local nHdl       := 0
Local cLin       := ""
Local cSep       := "|"
Local cArq       := ""
Local nCont      := 0
Local nExercicio := MV_PAR01
Local nContador	 := 0 


cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(MV_PAR01))         // Ano
cArq +=  "00"                           // Mes Fixo '00'
cArq +=  "00"                            // Fixo '00'
cArq += "070100"                         // Fixo '070100'
cArq += "00"                             // Fixo '00'
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao


FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
   IF SUBSTR(cDir,nCont,1)=='\' 
      cDir:=Substr(cDir,1,nCont)
      EXIT
   ENDIF   
NEXT 

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop(STR0095)
Else
	
	dbSelectArea("PER")
	PER->(dbGoTop())
	lRet1 := .T.
	Do While PER->(!EOF())	
	
		If MV_PAR01 < 2010
			Alert(STR0091)
			fClose(nHdl)
			return nil
		EndIf
	
		If Year( PER->N1_AQUISIC ) > MV_PAR01
			PER->(dbSkip())
			Loop
		EndIf
		
		cLin  := ""
		cProd := PER->N1_CBASE		    		
						
		nAmplia	   := 0
		nAmplia2   := 0
		nReaval	   := 0
		nReaval2   := 0
		nBaixas	   := 0
		nDeprAcm   := 0
		nDeprAcm2  := 0
		nDeprBxs   := 0
		nAjustes   := 0
		nAjustado  := 0
		nAjustes2  := 0
		nAjusInfla := 0
		nAjuDInfla := 0                   
		nHistorico := 0
		nExercicio := MV_PAR01
		nRevTrib := 0
				
		DbSelectArea( "SN4" )
		SN4->( DbSetOrder(1) )
		SN4->( DbSeek( xFilial( "SN4" ) + PER->N1_CBASE + PER->N1_ITEM ) )
		While SN4->( !Eof() ) .AND. xFilial( "SN4" ) + PER->N1_CBASE + PER->N1_ITEM == SN4->( N4_FILIAL + N4_CBASE + N4_ITEM )	
		
			If SN4->N4_OCORR == "01" .And. SN4->N4_MOTIVO == "01" .And. SN4->N4_TIPOCNT == "1"	     // Reavaliação tributária por Venda
				nRevTrib += SN4->N4_VLROC1
			EndIf
				
			If SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "09" .AND. SN4->N4_TIPOCNT == "1"		// Melhorias
				nAmplia += SN4->N4_VLROC1
		
			ElseIf SN4->N4_TIPO == "02" .AND. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"	// Reavaliacoes
				nReaval += SN4->N4_VLROC1
		
			ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "1"	// Baixas
				nBaixas += SN4->N4_VLROC1
		 
			ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "4"	// Depreciação sobre as Baixas
				nDeprBxs += SN4->N4_VLROC1 
		
			ElseIf SN4->N4_TIPO == "01" .AND. SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "3"	// Outras depreciacoes                            
				nAjustes += SN4->N4_VLROC1
			
			ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "1"								// Ampliacao
				nAmplia2 += SN4->N4_VLROC1
		
			ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "3"								// Reavaliacoes
				nReaval2 += SN4->N4_VLROC1
		
			ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "4"								// Depreciacao acumulado no exercicio anterior
			    // Valor da depreciação até o final do exercício anterior. 
				If Year( SN4->N4_DATA ) < nExercicio
					nDeprAcm += SN4->N4_VLROC1
				EndIf
				
			ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"								// Depreciacao acumulado no exercicio anterior
				// Total da depreciação calculada no exercício. 
				If Year( SN4->N4_DATA ) == nExercicio
					nDeprAcm2 += SN4->N4_VLROC1
				EndIf   
				DbSelectArea( "SN3" )
				SN3->( DbSetOrder( 1 ) )
				If SN3->(dbSeek(xFilial("SN3")+SN4->N4_CBASE+SN4->N4_ITEM+SN4->N4_TIPO+"1"+SN4->N4_SEQ))
					nDeprAcm2 := 0
				EndIf	
			EndIf
		
			SN4->( DbSkip() )
		End
				
		nContador++	
		//01 - Periodo
		cLin += AllTrim(Str(MV_PAR01))+"0000"	
		cLin += cSep
				
		//02 - Numero correlativo del registro		
		SN3->(DbSetOrder(1))
		SN3->(MsSeek(xFilial("SN3")+PER->N1_CBASE))
		
		CV3->(DbSetOrder(3))
		CV3->(MsSeek(xFilial("CV3")+"SN3" + AllTrim(STR(INT(SN3->(RECNO()))))))
		aAlias:= GetArea()
		DbSelectArea("CT2")
		CT2->(DbSetOrder(3))
		CT2->(dbGoTo(vAL(CV3->CV3_RECDES)))
		RestArea(aAlias)
		
		cNodia:= Alltrim(CT2->CT2_NODIA)	
		
		cLin += AllTrim(cNodia)			
        cLin += cSep
												
        //03- Numero correlativo del registro              
        SN3->(DbSetOrder(1))
		SN3->(MsSeek(xFilial("SN3")+PER->N1_CBASE))
		
		CV3->(DbSetOrder(3))
		CV3->(MsSeek(xFilial("CV3")+"SN3" + ALLTRIM(STR(INT( SN3->(RECNO() ))))))
		aAlias:= GetArea()
		DbSelectArea("CT2")
		CT2->(DbSetOrder(3))
		CT2->(dbGoTo(vAL(CV3->CV3_RECDES)))
		RestArea(aAlias)
		
		cNodia:= Alltrim(CT2->CT2_NODIA)
			
		If lRet1	
			cLin += "M"+ Strzero(nContador,2) + Right(AllTrim(cNodia),7)	
		Else
			nContador := 0 
			nContador++				
			cLin += "M"+ Strzero(nContador,2) + Right(AllTrim(cNodia),7)					
		EndIf		
		cLin += cSep
        
		//04- Código del catálogo utilizado. Sólo se podrá incluir las opciones 3 y 9 de la tabla 13.		
		lCodBar:=.F. 
		SN1->(DbSetOrder(1))
		SN1->(MsSeek(xFilial("SN1")+PER->N1_CBASE))
		If SN1->N1_CODBAR <> " "
			lCodBar:=.T.
			cLin += "3"
		Else
			cLin += "9"	
		EndIf	
		cLin += cSep	
				
		//05- Código propio del activo fijo correspondiente al catálogo señalado en el campo 3. 				
		cLin += AllTrim(PER->N1_CBASE)
		cLin += cSep
				
		//06- Código de la existencia, de acuerdo al Catálogo Único de Bienes, Servicios y Obras (*)			
		cLin += "" 
		cLin += cSep
				
		//07- Código del tipo de Activo Fijo - tabla 18
		//TABLA 18: TIPO DE ACTIVO FIJO
		//N° DESCRIPCION
		//1 NO REVALUADO O REVALUADO SIN EFECTO TRIBUTARIO 
		//2 REVALUADO CON EFECTO TRIBUTARIO N4_MOTIVO == 06 Venda
			/*
			If Alltrim(str(val(PER->N3_TIPO)))	$ "1|2"
				cLin += Alltrim(str(val(PER->N3_TIPO)))	
			Else
				cLin += "1"
			EndIf
			*/
		If nRevTrib > 0
			cLin += "2"
		Else
			cLin += "1"
		Endif	
		cLin += cSep
				
		//08 - Código de la Cuenta Contable del Activo Fijo, desagregada hasta el nivel máximo de dígitos utilizado 
		cLin += AllTrim(PER->N3_CCONTAB)
		cLin += cSep
				
		//09 - Estado del Activo Fijo - Validar con parámetro tabla 19 VERIFICAR
		//N° DESCRIPCION
		//1 ACTIVOS EN DESUSO
		//2 ACTIVOS OBSOLETOS
		//9 RESTO DE ACTIVOS
		If AllTrim(PER->N3_BAIXA) == "1"
			cLin += "1" 
		Else
		 	cLin += "9" 
		EndIf	
		cLin += cSep
				
		//10 - Descripción del Activo Fijo		
		cLin += AllTrim(PER->N1_DESCRIC) 
		cLin += cSep
				
		//11 - Marca del Activo Fijo	
		If Empty(AllTrim(PER->N1_MARCA)) 	
			cLin += "-" 
		Else
			cLin += AllTrim(PER->N1_MARCA)
		EndIf	
		cLin += cSep	
			
		//12 - Modelo del Activo Fijo	
		If Empty(AllTrim(PER->N1_MODELO)) 
			cLin += "-"
		Else
			cLin += AllTrim(PER->N1_MODELO)
		EndIf 
		cLin += cSep		
		
		//13 - Número de serie y/o placa del Activo Fijo
		If Empty(AllTrim(PER->N1_CHAPA))  	
			cLin += "-" 
		Else
			cLin += AllTrim(PER->N1_CHAPA)
		EndIf
        cLin += cSep		
       
		//14 - Importe del saldo inicial del Activo Fijo
		nValor:= ""
		If Year( PER->N1_AQUISIC ) < MV_PAR01
			nValor := PER->N3_VORIG1
			cLin += AllTrim(StrTran(Transform(nValor,"@E 999999999.99"),",",".")) 
		Else
			cLin += "0.00"
		EndIf							
        cLin += cSep   
          
        //15 - Importe de las adquisiciones o adiciones de Activo Fijo	       
        If Year( PER->N1_AQUISIC ) == MV_PAR01
        	nValor := PER->N3_VORIG1
        	cLin += AllTrim(StrTran(Transform(nValor,"@E 999999999.99"),",","."))
		Else
			cLin += "0.00"
		EndIf		
        cLin += cSep
        
        //16 - Importe de las mejoras del Activo Fijo       
        If	AllTrim(StrTran(Transform(nAmplia,"@E 999999999.99"),",",".")) == "0"  .and. AllTrim(StrTran(Transform(nReaval,"@E 999999999.99"),",","."))  == "0" 
        	cLin += "0.00"
        Else
        	cMej := "0"
        	cMej := nAmplia + nReaval
        	cLin += AllTrim(StrTran(Transform(cMej,"@E 999999999.99"),",","."))	
        Endif	
	
		cLin += cSep            
        
        //17 - Importe de los retiros y/o bajas del Activo Fijo                   
        If AllTrim(StrTran(Transform(nBaixas,"@E 999999999.99"),",",".")) == "0"
        	cLin += "0.00"
		Else
			cLin += AllTrim(StrTran(Transform(nBaixas,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep
				
        //18 - Importe por otros ajustes en el valor del Activo Fijo       
		If AllTrim(StrTran(Transform(nAjustes,"@E 999999999.99"),",",".")) == "0"
			cLin += "0.00"
		Else
			cLin += AllTrim(StrTran(Transform(nAjustes,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep

        //19 - Valor de la revaluación voluntaria efectuada		
		cLin += "0.00" 
		cLin += cSep
        
        //20 - Valor de la revaluación efectuada por reorganización de sociedadeso		
		cLin += "0.00" 
        cLin += cSep
        
        //21 - Valor de otras revaluaciones efectuada       
		cLin += "0.00" 
		cLin += cSep       		
		      
        //22 - Importe del valor del ajuste por inflación del Activo Fijo      
        If Empty(nAjusInfla)    
			cLin += "0.00"
		Else		
			cLin += AllTrim(StrTran(Transform(nAjusInfla,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep
	
        
        //23 - Fecha de adquisición del Activo Fijo  
 
        cLin += SubStr(DTOC(PER->N1_AQUISIC),1,6)+SubStr(DTOS(PER->N1_AQUISIC),1,4)
        cLin += cSep			
        
		//24 - Fecha de inicio del Uso del Activo Fijo    

		//cLin += SubStr(DTOC(PER->N3_DINDEPR),1,10)    
		cLin += SubStr(DTOC(PER->N3_DINDEPR),1,6)+SubStr(DTOS(PER->N3_DINDEPR),1,4) 
        cLin += cSep       
        
		//25 - Código del Método aplicado en el cálculo de la depreciación TABLA 20 
		//TABLA 20: MÉTODO DE DEPRECIACiÓN
		//N° DESCRIPCfON
		//1 LINEA RECTA
		//2 UNIDADES PRODUCIDAS
		//9 OTROS
		If AllTrim(PER->N3_TPDEPR) == "1"
			cLin += "1"
		ElseIf	AllTrim(PER->N3_TPDEPR) == "4"
			cLin += "2"
		Else	
			cLin += "9"
		EndIf	
    
        cLin += cSep     
        
		//26 - Número de documento de autorización para cambiar el método de la depreciación   	
        cLin += AllTrim(PER->N3_AUTDEPR)
        cLin += cSep      
                       
		//27 - Porcentaje de la depreciación  
		If !Empty(PER->N3_TXDEPR1)
			cLin += AllTrim(StrTran(Transform(PER->N3_TXDEPR1,"@E 999.99"),",","."))		
		Else
			cLin += "0.00"
		Endif	
        cLin += cSep      
        
		//28 - Depreciación acumulada al cierre del ejercicio anterior.   
		If AllTrim(StrTran(Transform(nDeprAcm,"@E 999999999.99"),",",".")) == "0"
			cLin += "0.00"
		Else
			cLin += AllTrim(StrTran(Transform(nDeprAcm,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep			
		               
		//29 - Valor de la depreciación del ejercicio sin considerar la revaluación    
		If AllTrim(StrTran(Transform(nDeprAcm2,"@E 999999999.99"),",",".")) == "0"
			clin += "0.00"
		Else
			cLin += AllTrim(StrTran(Transform(nDeprAcm2,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep		
		   
         
		//30 - Valor de la depreciación del ejercicio relacionada con los retiros y/o bajas del Activo Fijo  
		If Empty(AllTrim(StrTran(Transform(nDeprBxs,"@E 999999999.99"),",","."))) .And. Empty(AllTrim(StrTran(Transform(nDeprBxs,"@E 999999999.99"),",",".")))
			cLin += "0.00"
		Else
			cDepr := "0"
			cDepr := nDeprBxs + nReaval2
			cLin += AllTrim(StrTran(Transform(cDepr,"@E 999999999.99"),",","."))
		EndIf	
        cLin += cSep
        
        
		//31 - Valor de la depreciación relacionada con otros ajustes
		If AllTrim(StrTran(Transform(nAjustes2,"@E 999999999.99"),",",".")) == "0"
			cLin += "0.00"
		Else
			cLin += AllTrim(StrTran(Transform(nAjustes2,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep	

		      
		//32 - Valor de la depreciación de la revaluación voluntaria efectuada   
		
		cLin += "0.00" //PER->N3_TIPREAV
        cLin += cSep
        
		//33 - Valor de la depreciación de la revaluación efectuada por reorganización de sociedades
		
		If Empty(nDeprAcm) .And. Empty(nDeprAcm2) .And. Empty(nDeprBxs) .And. Empty(nReaval2)
			cLin += "0.00"
		Else
			cTot := 0
			cTot := nDeprAcm + nDeprAcm2 + nDeprBxs + nReaval2
			cLin += AllTrim(StrTran(Transform(cTot,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep	
        
                 
		//34 - Valor de la depreciación de otras revaluaciones efectuadas   
		 
        cLin += "0.00" // NAJUDINLFA
        cLin += cSep       
         
		//35 - Valor del ajuste por inflación de la depreciación  
		
		cLin += "0.00" // NAJUDINLFA
        cLin += cSep  
		              
		//36 - Indica el estado de la operación
		cLin += "1" 
		cLin += cSep
					
		cLin += chr(13)+chr(10)
			
		fWrite(nHdl,cLin)
		PER->(dbSkip())
		
		If cProd == PER->N1_CBASE
			lRet1 := .T.	
			cProd := PER->N1_CBASE 
		Else	
			lRet1 := .F.		
		EndIf
		
	EndDo
	fClose(nHdl)
MsgAlert(STR0092)
EndIf

Return Nil

