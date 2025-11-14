#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "ATFR161.ch"

#define PIX_DIF_COLUNA_VALORES		250		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			250		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				050		// Pixel inicial para impressao das colunas dinamicas
#define MASK_VALOR					"@E 99999999999.99"
#define MASK_TAXA					"@E 999999999.9999"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFR161   º Autor ³ Totvs              º Data ³  14/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Detalhes da Diferenca de Cambio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ATFR161                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATFR161()
Local cPerg		:= "ATR161"
Local olReport

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Exercicio? - Ano do exercicio para emissao            ³
³ mv_par02 - Seleciona filiais? - Filiais para considerar no filtro³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
AjustaSx1(cPerg)

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.)

	olReport := ATFRelat(cPerg)
	olReport:SetParam(cPerg)
	olReport:PrintDialog()
EndIf

Return

/*/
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
Local clTitulo 		:= STR0001 //"Detalhes da Diferenca de Cambio"
Local clDesc   		:= STR0001 //"Detalhes da Diferenca de Cambio"
Local olReport

olReport:=TReport():New(clNomProg,clTitulo,cPerg,{|olReport| ATFProc(olReport)},clDesc)
olReport:SetLandscape()					// Formato paisagem
olReport:oPage:nPaperSize	:= 8 		// Impressão em papel A3
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros  
olReport:DisableOrientation()           // Não permite mudar o formato de impressão para Vertical, somente landscape
olReport:SetEdit(.F.)                   // Não permite personilizar o relatório, desabilitando o botão <Personalizar>

//+----------------+
//|Define as fontes|
//+----------------+

Return olReport

/*/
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
Local clSql			:= ""
Local aCnts			:= {}

Local aColAtv       := { STR0007,STR0010,STR0013,STR0016,STR0019,STR0022,STR0025 }
Local aColAtv2      := { STR0008,STR0011,STR0014,STR0017,STR0020,STR0023,STR0026 }
Local aColAtv3      := { STR0009,STR0012,STR0015,STR0018,STRTRAN(STR0021,"/","."),STR0024,STRTRAN(STR0027,"/",".") }

Local aColDep       := { STR0028,STR0030,STR0032,STR0035 }
Local aColDep2      := { STR0029,STR0031,STR0033,STR0036 }
Local aColDep3      := { ""     ,""     ,STR0034,""      }

// Deve obedecer a ordem das colunas do relatorio
Local aEquivale 	:= { "N1_CBASE","N1_AQUISIC","nVOrigX","N1_TXMOEDA","N3VORIG1","nTxMoedX","nDifCambio","nValorX","NDEPREC","NDEPRBXS","NDEPOUT","NHIST" }

Local nTotalCols	:= Len( aEquivale )
Local aTotais		:= {}

Local nInc			:= 0 
Local nPos			:= 0
Local nPosEquiv		:= 0
Local nValor		:= 0
Local cStrFil		:= ""
Local oFont 		:= TFont():New( "Courier New",, -08 )
Local aVert			:= { 5, 130, 250, PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local nLimitrofe	:= 4850
Local nLinHist 		:= 1 
Local aHistorico	:= {}
Local aSelFil		:= {}
Local cCampo		:= ""
Local nRowStart		:= 0

// Se aFil nao foi enviada, exibe tela para selecao das filiais
If MV_PAR02 == 1
	aSelFil := AdmGetFil()

	If Len( aSelFil ) <= 0
		Return
	EndIf 
EndIf

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

//Query para trazer o saldo das contas
clSql := "SELECT N1_CBASE, N1_ITEM, N1_AQUISIC, N1_MOEDAQU, N1_TXMOEDA"
clSql += "FROM " + RetSqlName( "SN1" ) + " AS SN1 "
clSql += "WHERE "

// Filtro de filiais
If MV_PAR02 == 1
	For nInc := 1 To Len( aSelFil )
		cStrFil += "'" + aSelFil[nInc] + "'"

		If nInc < Len( aSelFil )
			cStrFil += ", "
		EndIf
	Next

	clSql += "N1_FILIAL IN ( " + cStrFil + " ) AND "
Else
	clSql += "N1_FILIAL = '" + xFilial( "SN1" ) + "' AND "
EndIf

If TcSrvType() == "AS/400"
	clSql += " SN1.@DELETED@ <> '*' "
Else
	clSql += " SN1.D_E_L_E_T_ <> '*' "
Endif

clSql += "ORDER BY N1_CBASE, N1_ITEM "

clSql := ChangeQuery( clSql  )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField( "PER", "N1_AQUISIC",	"D", 08, 0 )
TCSetField( "PER", "N1_TXMOEDA",	"N", TamSX3( "N1_TXMOEDA" )[1], TamSX3( "N1_TXMOEDA" )[2] )
TCSetField( "PER", "N3_VORIG1",		"N", TamSX3( "N3_VORIG1" )[1], TamSX3( "N3_VORIG1" )[2] )
TCSetField( "PER", "N3_VORIG2",		"N", TamSX3( "N3_VORIG2" )[1], TamSX3( "N3_VORIG2" )[2] )
TCSetField( "PER", "N3_VRDACM1",	"N", TamSX3( "N3_VRDACM1" )[1], TamSX3( "N3_VRDACM1" )[2] )

DbSelectArea( "PER" )
PER->( DbGoTop() )
If PER->( !Eof() )
	FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3, aColDep, aColDep2, aColDep3 ) //Impressão do cabeçalho
	aTotais	:= FR460Array( aEquivale )
EndIf

// Determina o pixel vertical inicial
nRowStart		:= olReport:Row()

PER->(dbGoTop())
olReport:SetMeter( RecCount() )

While PER->(!Eof())
	If olReport:Cancel()
		Exit
	EndIf

	nPosEquiv 	:= PIX_EQUIVALENTE
	For nInc := 1 To Len( aEquivale )
		aVert		:= { 5, PIX_INICIAL_VALORES }
		If nInc > 1
			nPosEquiv 	+= PIX_DIF_COLUNA_VALORES
		EndIf

		If PER->( FieldPos( aEquivale[nInc] ) ) > 0
			If ValType( PER->&( aEquivale[nInc] ) ) == "C"
				olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ), oFont )

			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "D"
				olReport:Say( olReport:Row(), nPosEquiv, DtoC( PER->&( aEquivale[nInc] ) ),  oFont )

			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "N"
				If Upper(aEquivale[nInc]) == "N1_TXMOEDA"
					If PER->&( aEquivale[nInc] ) > 0
						olReport:Say( olReport:Row(), nPosEquiv, Transform( PER->&( aEquivale[nInc] ), MASK_TAXA), oFont )
					Else
						olReport:Say( olReport:Row(), nPosEquiv, Transform( RecMoeda(PER->N1_AQUISIC,PER->N1_MOEDAQU), MASK_TAXA), oFont )
					Endif
				Else
					olReport:Say( olReport:Row(), nPosEquiv, Transform( PER->&( aEquivale[nInc] ), MASK_VALOR), oFont )

					// Ajusta os totalizadores
					aTotais[nInc] += PER->&( aEquivale[nInc] )
				Endif
			EndIf

		Else
			aInfo := FRInfoATF( PER->N1_CBASE, PER->N1_ITEM, MV_PAR01 )
			If !Empty( aInfo )
				If Upper( aEquivale[nInc] ) == "NDEPREC"
					nValor := aInfo[2]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPRBXS"
					nValor := aInfo[3] + aInfo[4]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NDEPOUT"
					nValor := aInfo[6]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "NHIST"
					nValor := aInfo[2] + aInfo[3] + aInfo[4] + aInfo[6]
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR), oFont )
					aTotais[nInc] += nValor

				ElseIf Upper( aEquivale[nInc] ) == "N3VORIG1"		//valor original na moeda 1
					olReport:Say( olReport:Row(), nPosEquiv, Transform( aInfo[7], MASK_VALOR), oFont )
					aTotais[nInc] += aInfo[7]

				ElseIf Upper( aEquivale[nInc] ) == "NVORIGX"		//valor original na moeda de aquisicao
					olReport:Say( olReport:Row(), nPosEquiv, Transform( aInfo[8], MASK_VALOR), oFont )
					aTotais[nInc] += aInfo[8]
					
				ElseIf Upper( aEquivale[nInc] ) == "NTXMOEDX"
					// Taxa da moeda de aquisicao do ativo no final do perioro (31/12)
					cCampo := "M2_MOEDA1"
					If PER->N1_MOEDAQU > 0
						cCampo := "M2_MOEDA" + AllTrim( Str( PER->N1_MOEDAQU ) )
					EndIf

					DbSelectArea( "SM2" )
					SM2->( DbSetOrder( 1 ) )
					If SM2->( DbSeek( CtoD( "31/12/" + AllTrim( Str( MV_PAR01 ) ) ) ) )
						olReport:Say( olReport:Row(), nPosEquiv, Transform( SM2->&cCampo, MASK_TAXA ), oFont )
		 //				aTotais[nInc] += SM2->&cCampo
					EndIf

				ElseIf Upper( aEquivale[nInc] ) == "NDIFCAMBIO"
					// Diferanca de cambio entre "nValorX" e N3VORIG1
					nValor := xMoeda( aInfo[8], PER->N1_MOEDAQU, 1, CtoD( "31/12/" + AllTrim( Str( MV_PAR01) ) ) ) - aInfo[7]
					nValor += aInfo[5]

					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR ), oFont )
					aTotais[nInc] += nValor
			
				ElseIf Upper( aEquivale[nInc] ) == "NVALORX"
					// Valor em moeda 1 convertido com a taxa da variavel "nTxMoedX"
					nValor := xMoeda( aInfo[7], PER->N1_MOEDAQU, 1, CtoD( "31/12/" + AllTrim( Str( MV_PAR01 ) ) ) )
					olReport:Say( olReport:Row(), nPosEquiv, Transform( nValor, MASK_VALOR ), oFont )
					aTotais[nInc] += nValor

				EndIf
			EndIf
		EndIf
	Next

	nIniDin	:= 0
	For nInc := 1 To Len( aTotais )
		nIniDin += PIX_DIF_COLUNA_VALORES
		aAdd( aVert, nIniDin )
	Next

	nLimitrofe := nIniDin
	olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, nLimitrofe )
	
	// Imprime a linhas verticais e passa para proxima linha
	FR161Prnt( olReport, aVert )
	olReport:SkipLine( 1 )

	olReport:OnPageBreak( { || FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3, aColDep, aColDep2, aColDep3 ) } )
	If nPag > 80
		If nReg > 0
			FTotR161( olReport, nCol, aTotais )
		EndIf

		olReport:EndPage()
		nPag := 0
		olReport:setRow( nRowStart )
	EndIf

	DbSelectArea("PER")
	PER->( DbSkip() )
	
	olReport:IncMeter()

	nPag++				// Quantidade de registros por pagina
	nReg++				// Quantidade de registros impressos
End

If nReg > 0
	FTotR161( olReport, nCol, aTotais )
EndIf

If cPaisLoc == "PER"
	If MV_PAR03 == 1 
		IF MSGYESNO(STR0043) // str0043
		   Processa({|| GerArq(AllTrim(MV_PAR04))},,STR0044)  // str0044
		Endif   
	EndIF
EndIf
PER->( DbCLoseArea() )

Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR161  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR161(Expo1,ExpN1,ExpA1)  				                  ³±±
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
Static Function FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3, aColDep, aColDep2, aColDep3 )
Local nInc			:= 0
Local nColPix		:= olReport:Col() + 10
Local aVert			:= { olReport:Col() + 5, PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local oFont 		:= TFont():New( "Courier New",, -08 )
Local nLimitrofe	:= 4850
Local nTamPad		:= 0
Local nCharPCol		:= 16							// Quantidade de caracteres por coluna

nCol := olReport:Col() + 10
olReport:PrintText( Upper(AllTrim(" 7.3: " + STR0001)),olReport:Row()+35   ,nColPix)
olReport:PrintText( STR0002 + AllTrim(Str(Year(Date())))	,olReport:Row()+35   ,nColPix) //Periodo
olReport:PrintText( STR0003 + AllTrim( SM0->M0_CGC)											,olReport:Row()+35,nColPix) //RUC
olReport:PrintText( STR0004 + AllTrim( Capital( SM0->M0_NOMECOM ) )						,olReport:Row()+40,nColPix) //Nome Contribuinte
olReport:SkipLine( 2 )

// Primeira linha
nTamPad	:= Len( aColAtv ) * nCharPCol
olReport:Say( olReport:Row(), nColPix+0130,	PadC( STR0038, nTamPad ),	oFont )		// Ativo Fixo - Coluna 2
nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColAtv ) )
aAdd( aVert, nIniDin )

nTamPad	:= Len( aColDep ) * nCharPCol
olReport:Say( olReport:Row(), nIniDin, 			PadC( STR0039, nTamPad ), 	oFont )		// Passivo
nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColDep ) )
aAdd( aVert, nIniDin )

nLimitrofe := nIniDin
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+032, nLimitrofe )
FR161Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Segunda linha
// Imprime as contas
nIniDin	:= PIX_INICIAL_VALORES
olReport:Say(olReport:Row(),6,PadC(STR0037,18),oFont)

For nInc := 1 To Len( aColAtv )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

For nInc := 1 To Len( aColDep )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColDep[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )


// Terceira linha
// Imprime as contas
nIniDin	:= PIX_INICIAL_VALORES
olReport:Say(olReport:Row(),6,PadC(STR0041,18),oFont)

For nInc := 1 To Len( aColAtv2 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv2[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

For nInc := 1 To Len( aColDep2 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColDep2[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Quarta linha
// Imprime as contas
nIniDin	:= PIX_INICIAL_VALORES
olReport:Say(olReport:Row(),6,PadC(STR0042,18),oFont)

For nInc := 1 To Len( aColAtv3 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv3[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

For nInc := 1 To Len( aColDep3 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColDep3[nInc], 18 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )


Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTotR161  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTotR161(Expo1,ExpN1,ExpA1)  				                  ³±±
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
Static Function FTotR161( olReport, nCol, aTotais )
Local nInc			:= 0
Local nColPix		:= 10
Local aVert			:= { PIX_INICIAL_VALORES }
Local nIniDin		:= 0
Local nValPrnt		:= PIX_EQUIVALENTE
Local oFont 		:= TFont():New( "Courier New",, -08 )
Local nLimitrofe	:= 4850

//nCol := olReport:Col() + 10

// Segunda linha
olReport:Say( olReport:Row(), nColPix, STR0040, 			oFont )		// Totais

For nInc := 1 To Len( aTotais )
	If nInc > 1
		nValPrnt += PIX_INICIAL_VALORES
	EndIf

	If ValType( aTotais[nInc] ) == "N"
		olReport:Say( olReport:Row(), nValPrnt, Transform(aTotais[nInc], MASK_VALOR ), oFont )
	EndIf

	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next

nLimitrofe := nIniDin
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+031, nLimitrofe )

FR161Prnt( olReport, aVert )												// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR161Prnt ³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime as linhas verticais e horizontais do relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR161Prnt( ExpA1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array com as colunas                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR161Prnt( olReport, aCol )
Local nInc 		:= 1
Local nLinPix	:= 34

For nInc := 1 To Len( aCol )
	olReport:Box( olReport:Row(), aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
Next

Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR460Array³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica quais colunas tem totalizadores e retorna array    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR460Array( ExpA1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array com os campos                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR460Array( aEquivale )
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
±±³Fun‡…o    ³AjustaSx1 ³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta os parametros do relatorio.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSx1()  			       				                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1(cPerg)
Local aHelpPor	:= {}
Local aHelpEsp	:= {}
Local aHelpEng	:= {}
Local aCnt01	:= {}
Local nPos		:= 0

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )
SX1->( DbSeek( cPerg ) )
While SX1->( !Eof() ) .AND. ALLTRIM(SX1->X1_GRUPO) == cPerg
	RecLock( "SX1", .F. )
	Aadd(aCnt01,{SX1->X1_ORDEM,SX1->X1_CNT01})
	SX1->( DbDelete() )
	MsUnLock()
	SX1->( DbSkip() )
End
aHelpPor := {"Período (ano) da demonstração","das informações sobre","os bens do ativo fixo."}
aHelpEsp := {"Periodo de la demonstración","sobre las informaciones","de los bienes de ativo","fijo"}
aHelpEng := {"Periodo de la demonstración","sobre las informaciones","de los bienes de ativo","fijo"}
nPos := Ascan(aCnt01,{|x| x[1] == "01"})
PutSx1( "ATR161", "01", "Exercicio?","¿Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","","","",;
				"mv_par01","","","",If(nPos > 0,aCnt01[nPos,2],"0"),"","","",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp )
aHelpPor := {"Permite selecionar","para quais filiais","será impresso o","relatório."}
aHelpEsp := {"Permite seleccionar las","sucursales para las","cuales será emitido","el report."}
aHelpEng := {"Permite seleccionar las","sucursales para las","cuales será emitido","el report."}
nPos := Ascan(aCnt01,{|x| x[1] == "02"})

PutSx1( "ATR161", "02","Seleciona Filiais?" , "¿Selecciona sucursales?" , "Select Branches?" ,"MV_CH2","N",1,0,2,"C","","","","",;
				"mv_par02","Sim","Si","Yes",If(nPos > 0,aCnt01[nPos,2],"0"),"Nao","No","No",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)   
								
If cPaisloc == "PER"
	PutSx1("ATR161","03","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH3","N",1,0,0,"C","","","","","MV_PAR03","Sim","Si","Yes","",;
	"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})
	
	PutSx1("ATR161","04","Diretorio ?","¿Directorio?","Directory?","MV_CH4","C",40,0,0,"G","","DIR","","","MV_PAR04","","","","",;
	"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
EndIf									

Return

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
Local aRet			:= {}
Local aBaixa		:= {}
Local aAreaSN3		:= SN3->( GetArea() )
Local aAreaSN4		:= SN4->( GetArea() )
Local nReaval		:= 0
Local nDeprAcm		:= 0
Local nDeprAcm2		:= 0
Local nDeprBxs		:= 0
Local nDifCambio	:= 0 
Local nOutrasDep	:= 0
Local nVlrOrigM1	:= 0
Local nVlrOrigMAq	:= 0
Local nAmpliacao	:= 0
Local nVlrBaixas	:= 0
Local nExerc	    := 0300630

DEFAULT lConsBaixados := .F.
nExerc	:=	nExercicio


DbSelectArea( "SN4" )
SN4->( DbSetOrder( 1 ) )
SN4->( DbSeek( xFilial( "SN4" ) + cBase + cItem ) )
While SN4->( !Eof() ) .AND. xFilial( "SN4" ) + cBase + cItem == SN4->( N4_FILIAL + N4_CBASE + N4_ITEM )
	// Desconsidera ativos baixados conforme parametrizacao
	If !lConsBaixados .AND. Year( SN4->N4_DATA ) < nExerc
		SN4->( DbSkip() )
		Loop
	EndIf
          /*
	If SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"								// Depreciacao acumulado no exercicio anterior
	    // Valor da depreciação até o final do exercício anterior. 
		If nExerc < Year( SN4->N4_DATA )
			nDeprAcm += SN4->N4_VLROC1
		EndIf

	Else
	
	*/
	If SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"		//valor original
		nVlrOrigM1  += SN4->N4_VLROC1
		cCampo := "N4_VLROC1"
		If PER->N1_MOEDAQU > 0
			cCampo := "N4_VLROC" + AllTrim( Str( PER->N1_MOEDAQU ) )
		EndIf
		If SN4->(FieldPos(cCampo)) > 0
			nVlrOrigMAq += SN4->(&cCampo)
		EndIf
		

	ElseIf  SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "09" .AND. SN4->N4_TIPOCNT == "1"		//valor ampliacao (ATFA150)
		If nExerc == Year( SN4->N4_DATA )
			nAmpliacao  += SN4->N4_VLROC1
		Endif
	
	ElseIf SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"
		// Total da depreciação calculada no exercício. 
		If nExerc == Year( SN4->N4_DATA )
			If Ascan(aBaixa,SN4->N4_IDMOV) > 0
				nDeprBxs += SN4->N4_VLROC1
			Else
				nDeprAcm2 += SN4->N4_VLROC1
			Endif
		EndIf

	ElseIf SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "1"
		If Ascan(aBaixa,SN4->N4_IDMOV) == 0
			Aadd(aBaixa,SN4->N4_IDMOV)
		Endif
		If nExerc == Year( SN4->N4_DATA )
			nVlrBaixas += SN4->N4_VLROC1
		Endif
		
	ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "3"								// Reavaliacoes
		nReaval += SN4->N4_VLROC1

	ElseIf SN4->N4_TIPO == "13" .AND. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"	// Diferenca de Cambio das parcelas quitadas
		nDifCambio += SN4->N4_VLROC1


	ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"	// Outras depreciações
		nOutrasDep += SN4->N4_VLROC1

	EndIf

	SN4->( DbSkip() )
End

If nAmpliacao > 0
	nIndice := nAmpliacao / (nVlrOrigM1 - nVlrBaixas)
	nDeprAmpl := Round(nDeprAcm2 * nIndice,TamSX3("N4_VLROC1")[1])
	nDeprAcm2 -= nDeprAmpl
	nOutrasDep += nDeprAmpl
Endif

aAdd( aRet, nDeprAcm )					// 01- Depreciacao Acumulada no exercicio anterior
aAdd( aRet, nDeprAcm2 )					// 02- Depreciacao Acumulada no exercicio atual
aAdd( aRet, nDeprBxs )					// 03- Baixas no exercicio atual + reavaliacoes
aAdd( aRet, nReaval )					// 04- Reavaliacoes
aAdd( aRet, nDifCambio )				// 05- Diferenca de Cambio das parcelas quitadas
aAdd( aRet, nOutrasDep )				// 06- Outras depreciações
aAdd( aRet, nVlrOrigM1 )				// 07- Valor original na moeda 1
aAdd( aRet, nVlrOrigMAq )				// 08- Valor original na moeda de aquisicao

RestArea( aAreaSN3 )
RestArea( aAreaSN4 )

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq                                 ³ Data ³ 28.03.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ 7.3 REGISTRO DE ACTIVOS FIJOS - DETALLE DIFERENCIA DE CAMBIO±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)

Local nHdl    := 0
Local cLin    := ""
Local cSep    := "|"
Local cArq    := ""
Local nCont   := 0
local lConsBaixados := .F.

cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(MV_PAR01))         // Ano
cArq +=  "00"                           // Mes Fixo '00'
cArq +=  "00"                           // Fixo '00'
cArq += "070300"                        // Fixo '070300'
cArq += "00"                            // Fixo '00'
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
	ApMsgStop(STR0045)
Else
	
	dbSelectArea("PER")
	PER->(dbGoTop())
	Do While PER->(!EOF())		
		
		If MV_PAR01 < 2010
			Alert (STR0046)
			fClose(nHdl)
			return nil
		EndIf
				
		cLin := ""
						
		aBaixa		:= {}
		nReaval		:= 0
		nDeprAcm	:= 0
		nDeprAcm2	:= 0
		nDeprBxs	:= 0
		nDifCambio	:= 0 
		nOutrasDep	:= 0
		nVlrOrigM1	:= 0
		nVlrOrigMAq	:= 0
		nAmpliacao	:= 0
		nVlrBaixas	:= 0
		nExerc	    := 0
		nExercicio  := MV_PAR01
		
		DEFAULT lConsBaixados := .F.
		nExerc	:=	nExercicio
				
		DbSelectArea( "SN4" )
		SN4->( DbSetOrder(1) )
		SN4->( DbSeek( xFilial( "SN4" ) + PER->N1_CBASE + PER->N1_ITEM ) )
		While SN4->( !Eof() ) .AND. xFilial( "SN4" ) + PER->N1_CBASE + PER->N1_ITEM == SN4->( N4_FILIAL + N4_CBASE + N4_ITEM )	
		
			If !lConsBaixados .AND. YEAR(SN4->N4_DATA) < nExerc
				SN4->( DbSkip() )
				Loop
			EndIf

			If SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"		//valor original
				nVlrOrigM1  += SN4->N4_VLROC1
				cCampo := "N4_VLROC1"
				If PER->N1_MOEDAQU > 0
					cCampo := "N4_VLROC" + AllTrim( Str( PER->N1_MOEDAQU ) )
				EndIf
				If SN4->(FieldPos(cCampo)) > 0
					nVlrOrigMAq += SN4->(&cCampo)
				EndIf
				
		
			ElseIf  SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "09" .AND. SN4->N4_TIPOCNT == "1"		//valor ampliacao (ATFA150)
				If nExerc == YEAR(SN4->N4_DATA)
					nAmpliacao  += SN4->N4_VLROC1
				Endif
			
			ElseIf SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"
				// Total da depreciação calculada no exercício. 
				If nExerc == YEAR(SN4->N4_DATA)
				
					If Ascan(aBaixa,SN4->N4_IDMOV) > 0
						nDeprBxs += SN4->N4_VLROC1
					Else
						nDeprAcm2 += SN4->N4_VLROC1
					Endif
				EndIf
		
			ElseIf SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "1"
				If Ascan(aBaixa,SN4->N4_IDMOV) == 0
					Aadd(aBaixa,SN4->N4_IDMOV)
				Endif
				If nExerc == YEAR(SN4->N4_DATA)
					nVlrBaixas += SN4->N4_VLROC1
				Endif
				
			ElseIf SN4->N4_TIPO == "05" .AND. SN4->N4_TIPOCNT == "3"								// Reavaliacoes
				nReaval += SN4->N4_VLROC1
		
			ElseIf SN4->N4_TIPO == "13" .AND. SN4->N4_OCORR == "05" .AND. SN4->N4_TIPOCNT == "1"	// Diferenca de Cambio das parcelas quitadas
				nDifCambio += SN4->N4_VLROC1
		
		
			ElseIf SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"	// Outras depreciações
				nOutrasDep += SN4->N4_VLROC1
		
			EndIf
		
			SN4->( DbSkip() )
		EndDo
		
		If nAmpliacao > 0
			nIndice := nAmpliacao / (nVlrOrigM1 - nVlrBaixas)
			nDeprAmpl := Round(nDeprAcm2 * nIndice,TamSX3("N4_VLROC1")[1])
			nDeprAcm2 -= nDeprAmpl
			nOutrasDep += nDeprAmpl
		Endif

		cLin := ""
		//01 - Periodo		
		cLin += AllTrim(Str(MV_PAR01))+"0000"
		cLin += cSep
				
		//02 - Numero correlativo del registro			
		SN3->(DbSetOrder(1))
		SN3->(MsSeek(xFilial("SN3")+PER->N1_CBASE))
		
		CV3->(DbSetOrder(3))
		CV3->(MsSeek(xFilial("CV3")+"SN3" + ALLTRIM(STR(INT( SN3->(RECNO() ))))))
		aALIAS:=gETaREA()
		DbSelectArea("CT2")
		CT2->(DbSetOrder(3))
		CT2->(dbGoTo(vAL(CV3->CV3_RECDES)))
		RestArea(aALIAS)
		
		cNodia:=cT2->CT2_NODIA	
		
		cLin += AllTrim(cNodia)			
        cLin += cSep	
    
  													
		//03 - Número correlativo del asiento contable identificado en el campo 2. 					 
		SN3->(DbSetOrder(1))
		SN3->(MsSeek(xFilial("SN3")+PER->N1_CBASE))
		
		CV3->(DbSetOrder(3))
		CV3->(MsSeek(xFilial("CV3")+"SN3" + ALLTRIM(STR(INT( SN3->(RECNO() ))))))
		aALIAS:=gETaREA()
		DbSelectArea("CT2")
		CT2->(DbSetOrder(3))
		CT2->(dbGoTo(vAL(CV3->CV3_RECDES)))
		RestArea(aALIAS)
		
		cNodia:=cT2->CT2_NODIA
					
		cLin += "M"+Right(AllTrim(cNodia),9)			
		cLin += cSep
		
				
		//04 - Código del catálogo utilizado. Sólo se podrá incluir las opciones 3 y 9 de la tabla 13.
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
					
		//05 - Código propio del activo fijo correspondiente al catálogo señalado en el campo 4. 
		cLin += AllTrim(PER->N1_CBASE)
		cLin += cSep	
		
		//06 - Fecha de adquisición del Activo Fijo
        cLin += SubStr(DTOC(PER->N1_AQUISIC),1,6)+SubStr(DTOS(PER->N1_AQUISIC),1,4)
        cLin += cSep
		
		//07 - Valor de adquisición del Activo Fijo en moneda extranjera		//03			
		cLin += AllTrim(StrTran(Transform(nVlrOrigMAq,"@E 999999999.99"),",","."))
		cLin += cSep
		
		//08 - Tipo de cambio de la moneda extranjera en la fecha de adquisición //04
		If AllTrim(StrTran(Transform(PER->N1_MOEDAQU,"@E 9.999"),",",".")) > "0.000" 
			cLin += AllTrim(StrTran(Transform(PER->N1_MOEDAQU,"@E 9.999"),",","."))
		Else
			cLin += "1.000"
		EndIf
		cLin += cSep
		
		//09 - Valor de adquisición del Activo Fijo en moneda nacional // 05		
		cLin += AllTrim(StrTran(Transform(nVlrOrigM1,"@E 999999999.99"),",","."))
		cLin += cSep
		
		//10 - Tipo de cambio de la moneda extranjera al 31.12 del periodo que corresponda // 06
		cCampo := "M2_MOEDA1"
		If PER->N1_MOEDAQU > 0
			cCampo := "M2_MOEDA" + AllTrim( Str( PER->N1_MOEDAQU ) )
		EndIf

		DbSelectArea( "SM2" )
		SM2->( DbSetOrder( 1 ) )
		If SM2->(DbSeek(CtoD("31/12/" + AllTrim(Str(MV_PAR01)))))
			cLin += AllTrim(StrTran(Transform(SM2->&cCampo,"@E 9.999"),",","."))
		Else
			cLin += "0.000"
		EndIf		
		cLin += cSep
				
		//11 - Ajuste por diferencia de cambio del Activo Fijo // 07	
		nValor := xMoeda( nVlrOrigMAq, PER->N1_MOEDAQU, 1, CtoD( "31/12/" + AllTrim(Str(MV_PAR01)))) - nVlrOrigM1
		nValor += nDifCambio
										
		cLin += AllTrim(StrTran(Transform(nValor,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//12 - Depreciación del ejercicio		// 09		
		cLin += AllTrim(StrTran(Transform(nDeprAcm2,"@E 999999999.99"),",","."))			
		cLin += cSep
		
		//13 - Depreciación del ejercicio relacionada, con los retiros y/o bajas del Activo Fijo // 10		
		nTot1 := nDeprBxs + nReaval	 
		If AllTrim(StrTran(Transform(nTot1,"@E 999999999.99"),",",".")) > "0.00"
			cLin += AllTrim(StrTran(Transform(nTot1,"@E 999999999.99"),",","."))
		Else
			cLin += "0.00"
		EndIf
		cLin += cSep
				
		//14 - Depreciación relacionada con otros ajustes // 11		   
		If AllTrim(StrTran(Transform(nOutrasDep,"@E 999999999.99"),",",".")) == "0.00"
			cLin += "0.00"			
		Else
			cLin += AllTrim(StrTran(Transform(nOutrasDep,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep		
						             
		//15 - Indica el estado de la operación 	
		cLin += "1" 
		cLin += cSep
					
		cLin += chr(13)+chr(10)
			
		fWrite(nHdl,cLin)
		PER->(dbSkip())
	EndDo
	fClose(nHdl)
MsgAlert(STR0047)
EndIf
Return Nil

