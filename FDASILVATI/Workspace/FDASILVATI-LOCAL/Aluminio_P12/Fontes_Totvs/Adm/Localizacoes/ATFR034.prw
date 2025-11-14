#include "RwMake.ch"                           
#Include "Protheus.ch"           
#Include "TopConn.ch"
#Include "atfr034.ch"

#define PIX_DIF_COLUNA_VALORES		400		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			000		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				010		// Pixel inicial para impressao das colunas dinamicas
#define MASK_VALOR					"@E 99999999999.99"
#define MASK_TAXA					"@E 999999999.9999"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFR034  º Autor ³ Totvs              º Data ³  14/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Detalhes del Saldo de la cuenta 34 Intangibles              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ATFR034                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATFR034()
Local cPerg		:= "ATFR034"
Local olReport

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Exercicio? - Ano do exercicio para emissao            ³
³ mv_par02 - Moeda                                                 ³
³ mv_par03 - Seleciona filiais? - Filiais para considerar no filtro³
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

// aColAtv..           { "Fecha de"    ,"Descripcion Del ","Tipo de"   ,"Valor"       ,"Amortizacion","Valor Neto"   )
//                     { "Inicio de La", "Del"                         ,"Intangible","Contable Del","Contable"    ,"Contable Del" )
//                     { "Operacion"   , "Intangigle"	                        ," "         ,"Intangible"  ,"Acumulada"   ,"Intangible"   )
Local aColAtv       := { STR0005, 		STR0008, 	             	STR0011, 	  STR0014, 		STR0017, 		 STR0020 }
Local aColAtv2      := { STR0006, 		STR0009, 	             	STR0012, 	  STR0015, 		STR0018, 		 STR0021 }
Local aColAtv3      := { STR0007, 		STR0010, 	            	STR0013, 	  STR0016, 		STR0019, 		 STR0022 }

// aColDep..            { "Do", 		"Das saidas",	"De", 				"Acumulado" }
//                      { "exercicio", 	"e/ou baixas",	"outros", 			"Histórico" }
//                      { "", 			"", 			"ajustes", 			"" 			}
//Local aColDep       := { STR0028, 		STR0030, 		STR0032, 			STR0035 }
//Local aColDep2      := { STR0029, 		STR0031, 		STR0033, 			STR0036 }
//Local aColDep3      := { "",      		"",      		STR0034, 			""      }

// Deve obedecer a ordem das colunas do relatorio
Local aEquivale 	:= { "N1_AQUISIC","N1_DESCRIC","TIPO","N3_VORIG1","ACUMULADO","LIQUIDO" }

Local nTotalCols	:= Len( aEquivale )
Local aTotais		:= {}

Local nInc			:= 0 
Local nPos			:= 0
Local nPosEquiv		:= 0
Local nValor		:= 0
Local cStrFil		:= ""
Local oFont 		:= TFont():New( "Courier New",, -08 ) 
Local aVert			:= {}  //{ 5, 130, 250, PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local nLimitrofe	:= 4850
Local nLinHist 		:= 1 
Local aHistorico	:= {}
Local aSelFil		:= {}
Local cCampo		:= ""
Local nRowStart		:= 0
Local nCpoVal       := ""
Local cMoeda        := '1'
Local nValOrig      := 0     
Local cTipo         :=""


// Se aFil nao foi enviada, exibe tela para selecao das filiais
If MV_PAR03 == 1
	aSelFil := AdmGetFil()

	If Len( aSelFil ) <= 0
		Return
	EndIf 
EndIf

// Inicia o array totalizador com zero
aFill( aTotais, 0 )


clSql := " SELECT DISTINCT SN1.N1_FILIAL,SN1.N1_CBASE,SN1.N1_ITEM,SN1.N1_AQUISIC,SN1.N1_DESCRIC,SN3.N3_VORIG1,SN3.N3_VORIG2,SN3.N3_VORIG3,SN3.N3_VORIG4,SN3.N3_VORIG5, SN1.N1_STATUS "
clSql += " FROM " + RetSqlName( "SN1" ) + " AS SN1, "
clSql +=  RetSqlName( "SF1" ) + " AS SF1, "
clSql +=  RetSqlName( "CV3" ) + " AS CV3, "
clSql +=  RetSqlName( "SN3" ) + " AS SN3 "
clSql += " WHERE N1_FILIAL = F1_FILIAL "
// Filtro de filiais
If MV_PAR03 == 1
	For nInc := 1 To Len( aSelFil )
		cStrFil += "'" + aSelFil[nInc] + "'"

		If nInc < Len( aSelFil )
			cStrFil += ", "
		EndIf
	Next
	clSql += " AND N1_FILIAL IN ( " + cStrFil + " )  "
Else
	clSql += " AND N1_FILIAL = '" + xFilial( "SN1" ) + "' "
EndIf
clSql += " AND N1_NSERIE = F1_SERIE "
clSql += " AND N1_NFISCAL = F1_DOC  "
clSql += " AND N1_FORNEC = F1_FORNECE "
clSql += " AND N1_LOJA = F1_LOJA "
clSql += " AND N1_FILIAL = N3_FILIAL "
clSql += " AND N1_CBASE = N3_CBASE "
clSql += " AND N1_ITEM = N3_ITEM "
clSql += " AND SN1.D_E_L_E_T_ = ' ' "
clSql += " AND SN3.D_E_L_E_T_ = ' ' "
clSql += " AND SF1.D_E_L_E_T_ = ' ' "
clSql += " AND SN1.N1_BAIXA = '         ' "
clSql += " AND SN1.N1_AQUISIC <= '"+STRZERO(MV_PAR01,4)+"1231"+"' "
clSql += " AND CV3_FILIAL = F1_FILIAL "
clSql += " AND CV3_TABORI = 'SF1'  "
clSql += " AND CV3_RECORI = SF1.R_E_C_N_O_ "
clSql += " AND CV3.D_E_L_E_T_ = ' '  "
clSql += " AND SUBSTRING(CV3_DEBITO,1,2)='34'  "

If TcSrvType() == "AS/400"
	clSql += " AND SN1.@DELETED@ <> '*' "
	clSql += " AND SN3.@DELETED@ <> '*' "
	clSql += " AND CV3.@DELETED@ <> '*' "
	clSql += " AND SF1.@DELETED@ <> '*' "

Else
	clSql += " AND SN1.D_E_L_E_T_ <> '*' "
	clSql += " AND SN3.D_E_L_E_T_ <> '*' "
	clSql += " AND CV3.D_E_L_E_T_ <> '*' "
	clSql += " AND SF1.D_E_L_E_T_ <> '*' "

Endif

/*/
//Query para trazer o saldo das contas
clSql := "SELECT N1_AQUISIC, N1_DESCRIC,'01' TIPO,N3_VORIG1,N3_VORIG1 ACUMULADO,N3_VORIG1 LIQUIDO "
clSql += "FROM " + RetSqlName( "SN1" ) + " AS SN1, " + RetSqlName( "SN3" ) + " AS SN3 "
clSql += "WHERE N1_CBASE = N3_CBASE AND "

// Filtro de filiais
If MV_PAR03 == 1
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
	clSql += " SN1.@DELETED@ <> '*' AND "
	clSql += " SN3.@DELETED@ <> '*' "
Else
	clSql += " SN1.D_E_L_E_T_ <> '*' AND "
	clSql += " SN3.D_E_L_E_T_ <> '*' "
Endif

clSql += "ORDER BY N1_AQUISIC, N1_ITEM "
/*/
clSql := ChangeQuery( clSql  )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField( "PER", "N1_AQUISIC",	"D", 08, 0 )
TCSetField( "PER", "N3_VORIG1",		"N", TamSX3( "N3_VORIG1" )[1], TamSX3( "N3_VORIG1" )[2] )

DbSelectArea( "PER" )
PER->( DbGoTop() )
If PER->( !Eof() )
	FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3) //Impressão do cabeçalho
	aTotais	:= FR460Array( aEquivale )
EndIf

// Determina o pixel vertical inicial
nRowStart		:= olReport:Row()

PER->(dbGoTop())
olReport:SetMeter( RecCount() )
cMoeda:=IIF(SUBSTR(MV_PAR02,2,1) $ '1/2/3/4/5',SUBSTR(MV_PAR02,2,2),'1')

While PER->(!Eof())
	If olReport:Cancel()
		Exit
	EndIf

	nPosEquiv 	:= PIX_EQUIVALENTE
	aVert:={}
	nValOrig:=0
	For nInc := 1 To Len( aEquivale )
		//aVert		:= { 5, PIX_INICIAL_VALORES }
		If nInc > 1
			IF nInc==3
    			nPosEquiv 	+= PIX_DIF_COLUNA_VALORES+200
			ELSE
    			nPosEquiv 	+= PIX_DIF_COLUNA_VALORES
			ENDIF
		EndIf

		If PER->( FieldPos( aEquivale[nInc] ) ) > 0
			If ValType( PER->&( aEquivale[nInc] ) ) == "C"
				If Upper( aEquivale[nInc] ) == "TIPO"
    				olReport:Say( olReport:Row(), nPosEquiv+70, PER->&( aEquivale[nInc] ), oFont )
                ELSE
    				olReport:Say( olReport:Row(), nPosEquiv, PER->&( aEquivale[nInc] ), oFont )
    			ENDIF	
			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "D"
				olReport:Say( olReport:Row(), nPosEquiv, DtoC( PER->&( aEquivale[nInc] ) ),  oFont )

			ElseIf ValType( PER->&( aEquivale[nInc] ) ) == "N"
				IF aEquivale[nInc]=='N3_VORIG1'
				   nCpoVal:='N3_VORIG'+cMoeda
				   olReport:Say( olReport:Row(), nPosEquiv+100, Transform( PER->&( nCpoVal ), MASK_VALOR), oFont )
				   aTotais[nInc] += PER->&( nCpoVal )
				   nValOrig:=PER->&( nCpoVal )
				Endif   
			EndIf

		Else
				If Upper( aEquivale[nInc] ) == "TIPO"
					cTipo:=""
					IF PER->N1_STATUS=='0'
					   cTipo:='03'
					ELSE
					   cTipo:='01'
					Endif      
					
					olReport:Say( olReport:Row(), nPosEquiv+200, cTipo, oFont )

				ElseIf Upper( aEquivale[nInc] ) == "ACUMULADO"

                    nTotDepre:=BuscaDepre(PER->N1_FILIAL,PER->N1_CBASE,PER->N1_ITEM,cMoeda)
					olReport:Say( olReport:Row(), nPosEquiv+100, Transform( nTotDepre, MASK_VALOR), oFont )
					aTotais[nInc] += nTotDepre

				ElseIf Upper( aEquivale[nInc] ) == "LIQUIDO"

					nValor := nValOrig-nTotDepre
					olReport:Say( olReport:Row(), nPosEquiv+100, Transform( nValor, MASK_VALOR), oFont )
					aTotais[nInc] += nValor


				EndIf
		EndIf
	Next

	nIniDin	:= 0
	For nInc := 1 To Len( aTotais )
		IF nInc==2
		   nIniDin += 300
		   nIniDin += PIX_DIF_COLUNA_VALORES
		ELSE
    	   nIniDin += PIX_DIF_COLUNA_VALORES
		Endif   
		aAdd( aVert, nIniDin )
	Next

	nLimitrofe := nIniDin
	olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, nLimitrofe )
	
	// Imprime a linhas verticais e passa para proxima linha
	FR161Prnt( olReport, aVert )
	olReport:SkipLine( 1 )
          
	olReport:OnPageBreak( { || FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3 ) } )
	If nPag > 80
		//If nReg > 0
		//	FTotR161( olReport, nCol, aTotais )
		//EndIf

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
Static Function FCabR161( olReport, nCol, aColAtv, aColAtv2, aColAtv3 )
Local nInc			:= 0
Local nColPix		:= olReport:Col() + 10 
Local aVert			:= {} //{ olReport:Col() + 5, PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local oFont 		:= TFont():New( "Courier New",, -08 )
Local nLimitrofe	:= 4850
Local nTamPad		:= 0
Local nCharPCol		:= 16							// Quantidade de caracteres por coluna

nCol := olReport:Col() + 10

olReport:PrintText( STR0001,olReport:Row(),nColPix) //RUC
//olReport:PrintText( STR0002 + AllTrim( Str(Month(Date())))+"/"+AllTrim(Str(Year(Date())))	,olReport:Row()+35,nColPix) //Periodo 
olReport:PrintText( STR0002 + STRZERO(MV_PAR01,4)	,olReport:Row()+35,nColPix) //Periodo
olReport:PrintText( STR0003 + AllTrim( SM0->M0_CGC)											,olReport:Row()+40,nColPix) //RUC
olReport:PrintText( STR0004 + AllTrim( Capital( SM0->M0_NOMECOM ) )						,olReport:Row()+45,nColPix) //Nome Contribuinte 
olReport:SkipLine( 2 )

// Primeira linha
nTamPad	:= Len( aColAtv ) * nCharPCol
//olReport:Say( olReport:Row(), nColPix,         	STR0037,						oFont )			// Codigo - Coluna 1
//olReport:Say( olReport:Row(), nColPix+0130,	PadC( STR0038, nTamPad ),	oFont )		// Ativo Fixo - Coluna 2
nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColAtv ) )
nIniDin += 300

aAdd( aVert, nIniDin )
nLimitrofe := nIniDin
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+032, nLimitrofe )   
FR161Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Segunda linha
// Imprime as contas
aVert:={}
nIniDin	:= PIX_INICIAL_VALORES
For nInc := 1 To Len( aColAtv )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv[nInc], 16 ), oFont )
	IF nInc==2
       nIniDin +=300       
    ENDIF
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next
FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )


// Terceira linha
// Imprime as contas
aVert:={}
nIniDin	:= PIX_INICIAL_VALORES
For nInc := 1 To Len( aColAtv2 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv2[nInc], 16 ), oFont )
	IF nInc==2
       nIniDin +=300       
    ENDIF
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Quarta linha
// Imprime as contas
aVert:={}
nIniDin	:= PIX_INICIAL_VALORES
For nInc := 1 To Len( aColAtv3 )
	olReport:Say( olReport:Row(), nIniDin, PadC( aColAtv3[nInc], 16 ), oFont )
	IF nInc==2
       nIniDin +=300       
    ENDIF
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
olReport:Say( olReport:Row(), nColPix, STR0023, 			oFont )		// Totais

For nInc := 1 To Len( aTotais )
	If nInc > 1
		nValPrnt += PIX_INICIAL_VALORES
	EndIf

	If ValType( aTotais[nInc] ) == "N"
		olReport:Say( olReport:Row(), nIniDin+10 , Transform(aTotais[nInc], MASK_VALOR ), oFont )
	EndIf
    IF nInc==2
       nIniDin+=300
    Endif
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next
nLimitrofe := nIniDin

olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+031, nLimitrofe )

FR161Prnt( olReport, aVert )												// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )
Return()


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
X:=1
For nInc := 1 To Len( aCol )
   //olReport:Box( olReport:Row(), aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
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
			If Upper( Left( aEquivale[nInc], 1 ) ) == "N"  .OR. aEquivale[nInc]=='ACUMULADO' .OR. aEquivale[nInc] =='LIQUIDO'
				aAdd( aRet, 0 )
			Else
				aAdd( aRet, NIL )
			EndIf
		EndIf
	Next
EndIf
x:=1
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
PutSx1( "ATFR034", "01", "Exercicio?","¿Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","","","",;
				"mv_par01","","","",If(nPos > 0,aCnt01[nPos,2],"0"),"","","",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp )


aHelpPor:={}
aHelpEsp:={}
aHelpEng:={}

Aadd(aHelpPor,"É responsável por definir a descrição da")
Aadd(aHelpPor,"moeda que será utilizada no")
Aadd(aHelpPor,"processamento de seleçao de registros ")

Aadd(AHELPESP,"Es responsable por definir la")
Aadd(AHELPESP,"descripcion de la moneda que se")
Aadd(AHELPESP,"utilizara en el procesamiento de")
Aadd(AHELPESP,"seleccion de registros. ")

Aadd(aHelpEng,"It is responsible for defining the")
Aadd(aHelpEng,"currency description to be used while")
Aadd(aHelpEng,"processing the records selection.")

PutSx1( "ATFR034", "02"," Moeda?"    ,"¿Moneda?"   , "Currency?"  ,"MV_CH2","C",2,0,0,"G","","CTO","","","mv_par02","","","","","","","","","","","CTO","","","","",aHelpPor,aHelpEng,aHelpEsp)   

nPos := Ascan(aCnt01,{|x| x[1] == "03"})
aHelpPor := {"Permite selecionar","para quais filiais","será impresso o","relatório."}
aHelpEsp := {"Permite seleccionar las","sucursales para las","cuales será emitido","el report."}
aHelpEng := {"Permite seleccionar las","sucursales para las","cuales será emitido","el report."}
nPos := Ascan(aCnt01,{|x| x[1] == "03"})
PutSx1( "ATFR034", "03","Seleciona Filiais?" , "¿Selecciona sucursales?" , "Select Branches?" ,"MV_CH3","N",1,0,2,"C","","","","",;
				"mv_par03","Sim","Si","Yes",If(nPos > 0,aCnt01[nPos,2],"0"),"Nao","No","No",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)   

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

	Else*/
	If SN4->N4_TIPO == "01" .And. SN4->N4_OCORR == "06" .AND. SN4->N4_TIPOCNT == "3"								// Depreciacao acumulado no exercicio anterior
		// Total da depreciação calculada no exercício. 
		If nExerc == Year( SN4->N4_DATA )
			If Ascan(aBaixa,SN4->N4_IDMOV) > 0
				nDeprBxs += SN4->N4_VLROC1
			Else
				nDeprAcm2 += SN4->N4_VLROC1
			Endif
		EndIf

	ElseIf SN4->N4_OCORR == "01" .AND. SN4->N4_TIPOCNT == "1"								// Depreciacao do Exercicio relacionado com baixas
		If Ascan(aBaixa,SN4->N4_IDMOV) == 0
			Aadd(aBaixa,SN4->N4_IDMOV)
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

aAdd( aRet, nDeprAcm )					// 01- Depreciacao Acumulada no exercicio anterior
aAdd( aRet, nDeprAcm2 )					// 02- Depreciacao Acumulada no exercicio atual
aAdd( aRet, nDeprBxs )					// 03- Baixas no exercicio atual + reavaliacoes
aAdd( aRet, nReaval )					// 04- Reavaliacoes
aAdd( aRet, nDifCambio )				// 05- Diferenca de Cambio das parcelas quitadas
aAdd( aRet, nOutrasDep )				// 06- Outras depreciações

RestArea( aAreaSN3 )
RestArea( aAreaSN4 )

Return aRet
                                  

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaCorre³ Autor ³ Totvs                 ³ Data | Jan/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca Correlativo Caso em Branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³BuscaCorre(ExpA1,ExpA2,ExpA3,ExpA4,ExpA5 )                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Filial                                              ³±±
±±³          ³ExpA2 = Data                                                ³±±
±±³          ³ExpA3 = Valor                                               ³±±
±±³          ³ExpA4 = Numero                                              ³±±
±±³          ³ExpA5 = Ordem Recebimento                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaDepre(cFilial1,cCbase,cItem,cMoeda)

Local nTotDepr:=0

cSql003:=""
cSql003+= " SELECT SUM(N4_VLROC"+cMoeda+") TOTAL "
cSql003+= " FROM "+ RetSqlName("SN4") + " SN4, "+ RetSqlName("CV3") + " CV3 "
cSql003+= " WHERE SN4.N4_FILIAL = '" + cFilial1 + "' "
cSql003+= "   AND SN4.N4_CBASE  = '"+cCbase+"' "
cSql003+= "   AND SN4.N4_ITEM   = '"+cItem+"' "
cSql003+= "   AND SN4.N4_DATA <= '"+STRZERO(MV_PAR01,4)+"1231"+"' "
cSql003+= "   AND SN4.D_E_L_E_T_ = ' ' "
cSql003+= "   AND SN4.N4_OCORR IN ('06') "
cSql003+= "   AND CV3_FILIAL = SN4.N4_FILIAL "
cSql003+= "   AND CV3_TABORI = 'SN4'  "
cSql003+= "   AND CV3_RECORI = SN4.R_E_C_N_O_ "
cSql003+= "   AND CV3.D_E_L_E_T_ = ' '  "
cSql003+= "   AND SUBSTRING(CV3.CV3_DEBITO,1,2)='34'  "
cAliasCor := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
(cAliasCor)->(dBGotop())

IF ! EOF()
	nTotDepr:=(cAliasCor)->TOTAL
ELSE
	(cAliasCor)->(DbCLoseArea())
	cSql003:=""
	cSql003+= " SELECT SUM(N4_VLROC"+cMoeda+") TOTAL "
	cSql003+= " FROM "+ RetSqlName("SN4") + " SN4, "+ RetSqlName("CV3") + " CV3, "+ RetSqlName("SN3") + " SN3 "
	cSql003+= " WHERE SN4.N4_FILIAL = '" + cFilial1 + "' "
	cSql003+= "   AND SN4.N4_CBASE  = '"+cCbase+"' "
	cSql003+= "   AND SN4.N4_ITEM   = '"+cItem+"' "
	cSql003+= "   AND SN4.N4_DATA <= '"+STRZERO(MV_PAR01,4)+"1231"+"' "
	cSql003+= "   AND SN4.D_E_L_E_T_ = ' ' "
	cSql003+= "   AND SN4.N4_OCORR IN ('06') "

	cSql003+= "   AND SN4.N4_FILIAL = SN3.N3_FILIAL "
	cSql003+= "   AND SN4.N4_CBASE  = SN3.N3_CBASE "
	cSql003+= "   AND SN4.N4_ITEM   = SN3.N3_ITEM " 

	cSql003+= "   AND CV3_FILIAL = SN3.N3_FILIAL "
	cSql003+= "   AND CV3_TABORI = 'SN3'  "
	cSql003+= "   AND CV3_RECORI = SN3.R_E_C_N_O_ "
	cSql003+= "   AND CV3.D_E_L_E_T_ = ' '  "
	cSql003+= "   AND SUBSTRING(CV3.CV3_DEBITO,1,2)='34'  "
	
	cAliasCor := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
	(cAliasCor)->(dBGotop())
	IF ! EOF()
		nTotDepr:=(cAliasCor)->TOTAL
	ENDIF
	
ENDIF

(cAliasCor)->(DbCLoseArea())
Return(nTotDepr)
