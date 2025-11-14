#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FINR085X.ch"

#define PIX_DIF_COLUNA_VALORES			350		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES				470		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE			  		340		// Pixel inicial para impressao das colunas dinamicas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR085   º Autor ³ Totvs              º Data ³  16/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Certificado de Retenção do IVA (Imposto do Valor Agregado). º±±
±±º	  							- VENEZUELA	-											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINR085                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± g±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085X()

Local cPerg     := "FI085X"
Local cPergForm := "FI085XF"  
Local olReport
                 
AjustaSX1(cPerg)
AjustaSX1(cPergForm)

If FindFunction("TRepInUse") .And. TRepInUse()

	Pergunte(cPergForm,.T.)
                          
	If mv_par01 == 1	//Formato formulario A3 - LandScape
		Pergunte(cPerg,.F.)
		olReport := FINR085xA3(cPerg)
		olReport:SetParam(cPerg)
		olReport:PrintDialog()
	Else
		Pergunte(cPerg,.F.)
		olReport := FINR085xA4(cPerg)
		olReport:SetParam(cPerg)
		olReport:PrintDialog()
	EndIf
EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR085xA3  ³ Autor ³ Jose Lucas         ³ Data | 18/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressão do relatorio Comprovante de IVA no formato A3.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR085xA3(cPerg)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Perguntas dos parametros.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085xA3(cPerg)		 

Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 //"COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO - VENEZUELA"
Local clDesc   		:= STR0001 //"COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO - VENEZUELA"
Local olReport
Local lLandScape    := .T.

olReport:=TReport():New(clNomProg,clTitulo,,{|olReport| FINProcxA3(olReport)},clDesc,lLandScape)
olReport:SetLandscape()					// Formato paisagem
olReport:oPage:nPaperSize	:= 8 		// Impressão em papel A3 - LandScape
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros

olReport:DisableOrientation()           // Não permite mudar o formato de impressão para Vertical, somente landscape
olReport:SetEdit(.F.)                   // Não permite personilizar o relatório, desabilitando o botão <Personalizar>
Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR085xA4  ³ Autor ³ Jose Lucas         ³ Data | 18/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressão do relatorio Comprovante de IVA no formato A3.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR085xA4(cPerg)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Perguntas dos parametros.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085xA4(cPerg)		 

Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 //"COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO - VENEZUELA"
Local clDesc   		:= STR0001 //"COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO - VENEZUELA"
Local olReport
Local lLandScape    := .T.

olReport:=TReport():New(clNomProg,clTitulo,,{|olReport| FINProcxA4(olReport)},clDesc,lLandScape)
olReport:SetLandscape()					// Formato paisagem
olReport:oPage:nPaperSize	:= 9 		// Impressão em papel A4 - LandScape
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros

olReport:DisableOrientation()           // Não permite mudar o formato de impressão para Vertical, somente landscape
olReport:SetEdit(.F.)                   // Não permite personilizar o relatório, desabilitando o botão <Personalizar>
Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINProcxA3   ³ Autor ³ Totvs              ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINProcxA3( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINProcxA3( olReport )

Local nReg		 := 0 //Quantidade de registros impressos
Local nPag		 := 0 //Quantidade de paginas por pagina
Local nCol		 := 0
Local clSql		 := ""
Local aEquivale  := { 0, 0, 0, 0, 0}
Local nTotalCols := Len( aEquivale )
Local aValores	 := Array( nTotalCols )
Local aTotais	 := Array( nTotalCols )
Local nInc		 := 0 
Local nPos		 := 0
Local nPosEquiv	 := 0
Local nCnts		 := 0 
Local cStrCnts	 := ""
Local cStrFil	 := ""
Local oFont5 	 := TFont():New( "Courier New",, -05 )
Local oFont6 	 := TFont():New( "Courier New",, -06 )
Local oFont7 	 := TFont():New( "Courier New",, -07 )
Local oFont9 	 := TFont():New( "Courier New",, -09 )
Local oFont10 	 := TFont():New( "Courier New",, -10 )
Local oFont12 	 := TFont():New( "Courier New",, -12 )
Local aVert		 := { 5, 130, 250, PIX_INICIAL_VALORES }
Local nIniDin	 := PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local nLimitrofe := 4850
Local nLinHist 	 := 1 
Local aHistorico := {}
Local aSelFil	 := {}
Local cFornece	 := ""
Local nTrans     := 0 
Local nRowStart	 := 0
Local lFirstPage := .T.
Local nNumOper   := 0

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

clSql := "SELECT DISTINCT "
clSql += " SFE.FE_FORNECE, " 
clSql += " SFE.FE_LOJA, "
clSql += " SFE.FE_NROCERT, "  
clSql += " SFE.FE_EMISSAO, " 
clSql += " SFE.FE_NFISCAL, "       
clSql += " SFE.FE_SERIE, "       
clSql += " SFE.FE_ORDPAGO, " 
clSql += " SFE.FE_CONCEPT, "
clSql += " SF1.F1_NATUREZ, "
clSql += " SF1.F1_VALMERC+ SFE.FE_VALIMP 	TOTCOM, " 
clSql += " SF1.F1_VALMERC , " 
clSql += " SFE.FE_VALBASE, " 
clSql += " SFE.FE_ALIQ   , " 
clSql += " SFE.FE_VALIMP, " 
clSql += " SFE.FE_RETENC , " 
clSql += " SFE.FE_ESPECIE, " 
clSql += " SEK.EK_EMISSAO, " 
clSql += " SFE.FE_TIPO, " 
clSql += " SFE.FE_DEDUC, "  
clSql += " SA2.A2_NOME, "
clSql += " SA2.A2_CGC, "	
clSql += " SA2.A2_ESTADO, "
clSql += " SA2.A2_TIPO, " 
clSql += " SFE.FE_CONCEPT, "
clSql += " SFE.R_E_C_N_O_ "
clSql += " FROM " 				+ 	RetSqlName("SFE") + " SFE "
clSql += " LEFT OUTER JOIN " 	+ 	RetSqlName("SF1") + " SF1 "  
clSql += " ON SFE.FE_NFISCAL	=	SF1.F1_DOC 	AND "
clSql += " SFE.FE_SERIE   		= 	SF1.F1_SERIE AND "
clSql += " SFE.FE_FORNECE 		= 	SF1.F1_FORNECE AND "
clSql += " SFE.FE_LOJA   		= 	SF1.F1_LOJA "
clSql += " LEFT OUTER JOIN "	+	RetSqlName("SA2") + " SA2 "  
clSql += " ON SFE.FE_FORNECE 	= 	SA2.A2_COD AND "
clSql += " SFE.FE_LOJA	 		= 	SA2.A2_LOJA "	
clSql += " LEFT OUTER JOIN "	+ 	RetSqlName("SEK") + " SEK "  
clSql += " ON SFE.FE_ORDPAGO 	= 	SEK.EK_ORDPAGO AND " 
clSql += " SFE.FE_FORNECE		=	SEK.EK_FORNECE "
clSql += " WHERE SFE.FE_FILIAL  = '" + xFilial("SFE") + "'"
clSql += "  AND SFE.FE_EMISSAO BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "' "
clSql += "  AND SFE.FE_FORNECE BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
clSql += "  AND SFE.FE_TIPO	= 'I' "
If TcSrvType() == "AS/400"                                       	
	clSql += " AND @SFE.DELETED@ <> '*' "
Else
	clSql += " AND SFE.D_E_L_E_T_ <> '*' "
EndIf                                                         
clSql += " ORDER BY 1,2,3 "

clSql := ChangeQuery( clSql  )

dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField( "PER", "FE_EMISSAO",  "D", 08, 0 )
TCSetField( "PER", "EK_EMISSAO",  "D", 08, 0 )
TCSetField( "PER", "FE_VALBASE",  "N", TamSX3( "FE_VALBASE" )[1], TamSX3( "FE_VALBASE" )[2] )

//COPY TO "SENIAT.DBF"

dbSelectArea( "PER" )
PER->( dbGoTop() )
While !PER->(Eof())

	cFornece := PER->FE_FORNECE
	nNumOper := 0	//Quebrar por Comprovante.     
	
	While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece 
	
		cNroCert := PER->FE_NROCERT       
		nNumOper := 0
		
		//Quebra por Numero de Certificado		
		While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece .and. PER->FE_NROCERT == cNroCert

			If olReport:Cancel()
				Exit
			EndIf
	
    		If lFirstPage
				FCabR085( olReport ) //Impressão do cabeçalho
				lFirstPage := .F.
			EndIf   

			// Determina o pixel vertical inicial
			nRowStart := olReport:Row()

			nNumOper ++     
			cNumOper := Str(nNumOper,4)

         	//Obter numero da Nota Fiscal Original quando NCP o NDC                  
            cNFiscalOri := R085PgNC()                   
  		   
			olReport:SetMeter( RecCount() )

			nTrans += 1                                   
			olReport:Say( olReport:Row(), olReport:Col()+0030, IIf(Empty(cNumOper)			," ", Transform(cNumOper,"@!"))							,	oFont7 )//-- '1. Oper. Nro'
			olReport:Say( olReport:Row(), olReport:Col()+0210, Iif(Empty(PER->FE_EMISSAO) 	," ", DtoC(PER->FE_EMISSAO)), 				 				oFont7 )//-- '2. Fecha de Factura'
			olReport:Say( olReport:Row(), olReport:Col()+0460, Iif(Empty(PER->FE_NROCERT) 	," ", Transform(PER->FE_NROCERT,"@R 9999-99-99999999"))	,	oFont7 )//-- '4. Número do Comprobt'
            
			If AllTrim(PER->FE_ESPECIE) == "NF"
				olReport:Say( olReport:Row(), olReport:Col()+0740, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))	 			,	oFont7 )//-- '3. Número de Factura'
			ElseIf AllTrim(PER->FE_ESPECIE) == "NDP"
				olReport:Say( olReport:Row(), olReport:Col()+1020, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))	 		,	oFont7 )//-- '6. Número Nota Débito'
			ElseIf AllTrim(PER->FE_ESPECIE) == "NCP"
				olReport:Say( olReport:Row(), olReport:Col()+1580, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))			,	oFont7 )//-- '7. Número Nota Crédito',
   			EndIf  
		
			If !Empty(cNFiscalOri)
				olReport:Say( olReport:Row(), olReport:Col()+2080, Iif(Empty(cNFiscalOri) 	," ", Transform(AllTrim(cNFiscalOri),"@!"))				,	oFont7 )//-- '9. Número da Factura Afetada'
   			EndIf

			olReport:Say( olReport:Row(), olReport:Col()+1910, Iif(Empty(PER->F1_NATUREZ) 		," ", PadR(PER->F1_NATUREZ, 10))					 	,	oFont7 )//-- '8. Tipo de Transacc'
			olReport:Say( olReport:Row(), olReport:Col()+2310, Iif(Empty(PER->TOTCOM) 			," ", Transform(PER->TOTCOM,			"@E 999,999,999.99")),	oFont7 )//-- '10. Total de Compras incluyendo el IVA'
			olReport:Say( olReport:Row(), olReport:Col()+2590, Iif(Empty(PER->F1_VALMERC)		," ", Transform(PER->F1_VALMERC,		"@E 999,999,999.99")),	oFont7 )//-- '11. Compras sin derecho a credito de IVA'
			olReport:Say( olReport:Row(), olReport:Col()+2870, Iif(Empty(PER->FE_VALBASE)		," ", Transform(PER->FE_VALBASE,		"@E 999,999,999.99")),	oFont7 )//-- '12. Base Imponible'
			olReport:Say( olReport:Row(), olReport:Col()+3080, Iif(Empty(PER->FE_ALIQ)			," ", Transform(PER->FE_ALIQ,			"@E 999,999,999.99")),	oFont7 )//-- '13. %: Alicuota'
			olReport:Say( olReport:Row(), olReport:Col()+3260, Iif(Empty(PER->FE_VALIMP)		," ", Transform(PER->FE_VALIMP,	  		"@E 999,999,999.99")),	oFont7 )//-- '14. Impuesto IVA'	     
			olReport:Say( olReport:Row(), olReport:Col()+3520, Iif(Empty(PER->FE_RETENC)		," ", Transform(PER->FE_RETENC,			"@E 999,999,999.99")),	oFont7 )//-- '15. IVA Retenido'	     

			// Ajusta os totalizadores        
			If PER->FE_ESPECIE $ "NF |NDP"
				aTotais[1] += PER->TOTCOM
				aTotais[2] += PER->F1_VALMERC
				aTotais[3] += PER->FE_VALBASE
				aTotais[4] += PER->FE_VALIMP
				aTotais[5] += PER->FE_RETENC	
    		ElseIf AllTriM(PER->FE_ESPECIE) $ "NCP"
    			If aTotais[1] > 0.00
 					aTotais[1] -= PER->TOTCOM
					aTotais[2] -= PER->F1_VALMERC
					aTotais[3] -= PER->FE_VALBASE
					aTotais[4] -= PER->FE_VALIMP
					aTotais[5] -= PER->FE_RETENC
				Else
 					aTotais[1] += PER->TOTCOM
					aTotais[2] += PER->F1_VALMERC
					aTotais[3] += PER->FE_VALBASE
					aTotais[4] += PER->FE_VALIMP
					aTotais[5] += PER->FE_RETENC
				EndIf		   		
    		EndIf
			olReport:SkipLine( 1 )

			olReport:OnPageBreak( { || FCabR085( olReport ) } )
			If nPag	> 55   
				nPag  := 0 
				olReport:EndPage()
				olReport:SetRow( nRowStart )
			EndIf  
			nReg++
  			PER->( dbSkip() )
	    End       
	    If nReg > 0
			FTotR085( olReport, nCol, aTotais )		
			olReport:EndPage()
			olReport:setRow( nRowStart )
			nPag++				// Quantidade de registros por pagina
			nReg := 0
		EndIf
	End                  
	olReport:IncMeter()
End
PER->( dbCloseArea() )
Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINProcxA4   ³ Autor ³ Totvs              ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINProcxA4( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINProcxA4( olReport )

Local nReg		 := 0 //Quantidade de registros impressos
Local nPag		 := 0 //Quantidade de paginas por pagina
Local nCol		 := 0
Local clSql		 := ""
Local aEquivale  := { 0, 0, 0, 0, 0}
Local nTotalCols := Len( aEquivale )
Local aValores	 := Array( nTotalCols )
Local aTotais	 := Array( nTotalCols )
Local nInc		 := 0 
Local nPos		 := 0
Local nPosEquiv	 := 0
Local nCnts		 := 0 
Local cStrCnts	 := ""
Local cStrFil	 := ""
Local oFont5 	 := TFont():New( "Courier New",, -05 )
Local oFont6 	 := TFont():New( "Courier New",, -06 )
Local oFont7 	 := TFont():New( "Courier New",, -07 )
Local oFont8 	 := TFont():New( "Courier New",, -08 )
Local oFont9 	 := TFont():New( "Courier New",, -09 )
Local oFont10 	 := TFont():New( "Courier New",, -10 )
Local oFont12 	 := TFont():New( "Courier New",, -12 )
Local aVert		 := { 5, 130, 250, PIX_INICIAL_VALORES }
Local nIniDin	 := PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local nLimitrofe := 4850
Local nLinHist 	 := 1 
Local aHistorico := {}
Local aSelFil	 := {}
Local cFornece	 := ""
Local nTrans     := 0 
Local nRowStart	 := 0
Local lFirstPage := .T.
Local nNumOper   := 0
Local nPagina    := 0

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

clSql := "SELECT DISTINCT "
clSql += " SFE.FE_FORNECE, " 
clSql += " SFE.FE_LOJA, "
clSql += " SFE.FE_NROCERT, "  
clSql += " SFE.FE_EMISSAO, " 
clSql += " SFE.FE_NFISCAL, "       
clSql += " SFE.FE_SERIE, "       
clSql += " SFE.FE_ORDPAGO, " 
clSql += " SFE.FE_CONCEPT, "
clSql += " SF1.F1_NATUREZ, "
clSql += " SF1.F1_VALMERC+ SFE.FE_VALIMP 	TOTCOM, " 
clSql += " SF1.F1_VALMERC , " 
clSql += " SFE.FE_VALBASE, " 
clSql += " SFE.FE_ALIQ   , " 
clSql += " SFE.FE_VALIMP, " 
clSql += " SFE.FE_RETENC , " 
clSql += " SFE.FE_ESPECIE, " 
clSql += " SEK.EK_EMISSAO, " 
clSql += " SFE.FE_TIPO, " 
clSql += " SFE.FE_DEDUC, "  
clSql += " SA2.A2_NOME, "
clSql += " SA2.A2_CGC, "	
clSql += " SA2.A2_ESTADO, "
clSql += " SA2.A2_TIPO, " 
clSql += " SFE.FE_CONCEPT, "
clSql += " SFE.R_E_C_N_O_ "
clSql += " FROM " 				+ 	RetSqlName("SFE") + " SFE "
clSql += " LEFT OUTER JOIN " 	+ 	RetSqlName("SF1") + " SF1 "  
clSql += " ON SFE.FE_NFISCAL	=	SF1.F1_DOC 	AND "
clSql += " SFE.FE_SERIE   		= 	SF1.F1_SERIE AND "
clSql += " SFE.FE_FORNECE 		= 	SF1.F1_FORNECE AND "
clSql += " SFE.FE_LOJA   		= 	SF1.F1_LOJA "
clSql += " LEFT OUTER JOIN "	+	RetSqlName("SA2") + " SA2 "  
clSql += " ON SFE.FE_FORNECE 	= 	SA2.A2_COD AND "
clSql += " SFE.FE_LOJA	 		= 	SA2.A2_LOJA "	
clSql += " LEFT OUTER JOIN "	+ 	RetSqlName("SEK") + " SEK "  
clSql += " ON SFE.FE_ORDPAGO 	= 	SEK.EK_ORDPAGO AND " 
clSql += " SFE.FE_FORNECE		=	SEK.EK_FORNECE "
clSql += " WHERE SFE.FE_FILIAL  = '" + xFilial("SFE") + "'"
clSql += "  AND SFE.FE_EMISSAO BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "' "
clSql += "  AND SFE.FE_FORNECE BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
clSql += "  AND SFE.FE_TIPO	= 'I' "
If TcSrvType() == "AS/400"                                       	
	clSql += " AND @SFE.DELETED@ <> '*' "
Else
	clSql += " AND SFE.D_E_L_E_T_ <> '*' "
EndIf                                                         
clSql += " ORDER BY 1,2,3 "

clSql := ChangeQuery( clSql  )

dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField( "PER", "FE_EMISSAO",  "D", 08, 0 )
TCSetField( "PER", "EK_EMISSAO",  "D", 08, 0 )
TCSetField( "PER", "FE_VALBASE",  "N", TamSX3( "FE_VALBASE" )[1], TamSX3( "FE_VALBASE" )[2] )

//COPY TO "SENIAT.DBF"

dbSelectArea( "PER" )
PER->( dbGoTop() )
While !PER->(Eof())

	cFornece := PER->FE_FORNECE
	nNumOper := 0	//Quebrar por Comprovante.     
	
	While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece 
	
		cNroCert := PER->FE_NROCERT       
		nNumOper := 0                 
		nPagina ++
		
		//Quebra por Numero de Certificado		
		While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece .and. PER->FE_NROCERT == cNroCert

			If olReport:Cancel()
				Exit
			EndIf
	
    		If lFirstPage
				FCabR085A4( olReport, nPagina ) //Impressão do cabeçalho
				lFirstPage := .F.
			EndIf   

			// Determina o pixel vertical inicial
			nRowStart := olReport:Row()

			nNumOper ++     
			cNumOper := Str(nNumOper,4)

         	//Obter numero da Nota Fiscal Original quando NCP o NDC                  
            cNFiscalOri := R085PgNC()                   
  		   
			olReport:SetMeter( RecCount() )

			nTrans += 1                                   
			olReport:Say( olReport:Row(), olReport:Col()+0120, IIf(Empty(cNumOper)			," ", Transform(cNumOper,"@!"))							,	oFont8 )//-- '1. Oper. Nro'
			olReport:Say( olReport:Row(), olReport:Col()+0235, Iif(Empty(PER->FE_EMISSAO) 	," ", DtoC(PER->FE_EMISSAO)), 				 				oFont8 )//-- '2. Fecha de Factura'
            
			If AllTrim(PER->FE_ESPECIE) == "NF"
				olReport:Say( olReport:Row(), olReport:Col()+0430, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))	 		,	oFont8 )//-- '3. Número de Factura'
			ElseIf AllTrim(PER->FE_ESPECIE) == "NCP"
				olReport:Say( olReport:Row(), olReport:Col()+0840, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))	 		,	oFont8 )//-- '6. Número Nota Débito'
			ElseIf AllTrim(PER->FE_ESPECIE) == "NDP"
				olReport:Say( olReport:Row(), olReport:Col()+1080, Iif(Empty(PER->FE_NFISCAL) 	," ", Transform(AllTrim(PER->FE_NFISCAL),"@!"))			,	oFont8 )//-- '7. Número Nota Crédito',
   			EndIf  

			olReport:Say( olReport:Row(), olReport:Col()+1310, Iif(Empty(PER->F1_NATUREZ) 		," ", PadR(PER->F1_NATUREZ, 10))					 	,	oFont8 )//-- '8. Tipo de Transacc'
			If !Empty(cNFiscalOri)
				olReport:Say( olReport:Row(), olReport:Col()+1470, Iif(Empty(cNFiscalOri) 	," ", Transform(AllTrim(cNFiscalOri),"@!"))					,	oFont8 )//-- '9. Número da Factura Afetada'
   			EndIf

			olReport:Say( olReport:Row(), olReport:Col()+1660, Iif(Empty(PER->TOTCOM) 			," ", Transform(PER->TOTCOM,			"@E 999,999,999.99")),	oFont8 )//-- '10. Total de Compras incluyendo el IVA'
			olReport:Say( olReport:Row(), olReport:Col()+1940, Iif(Empty(PER->F1_VALMERC)		," ", Transform(PER->F1_VALMERC,		"@E 999,999,999.99")),	oFont8 )//-- '11. Compras sin derecho a credito de IVA'
			olReport:Say( olReport:Row(), olReport:Col()+2170, Iif(Empty(PER->FE_VALBASE)		," ", Transform(PER->FE_VALBASE,		"@E 999,999,999.99")),	oFont8 )//-- '12. Base Imponible'
			olReport:Say( olReport:Row(), olReport:Col()+2410, Iif(Empty(PER->FE_ALIQ)			," ", Transform(PER->FE_ALIQ,			"@E 999.99")),	oFont8 )//-- '13. %: Alicuota'
			olReport:Say( olReport:Row(), olReport:Col()+2530, Iif(Empty(PER->FE_VALIMP)		," ", Transform(PER->FE_VALIMP,	  		"@E 999,999,999.99")),	oFont8 )//-- '14. Impuesto IVA'	     
			olReport:Say( olReport:Row(), olReport:Col()+2730, Iif(Empty(PER->FE_RETENC)		," ", Transform(PER->FE_RETENC,			"@E 999,999,999.99")),	oFont8 )//-- '15. IVA Retenido'	     

			// Ajusta os totalizadores        
			If PER->FE_ESPECIE $ "NF |NDP"
				aTotais[1] += PER->TOTCOM
				aTotais[2] += PER->F1_VALMERC
				aTotais[3] += PER->FE_VALBASE
				aTotais[4] += PER->FE_VALIMP
				aTotais[5] += PER->FE_RETENC	
    		ElseIf AllTriM(PER->FE_ESPECIE) $ "NCP"
    			If aTotais[1] > 0.00
 					aTotais[1] -= PER->TOTCOM
					aTotais[2] -= PER->F1_VALMERC
					aTotais[3] -= PER->FE_VALBASE
					aTotais[4] -= PER->FE_VALIMP
					aTotais[5] -= PER->FE_RETENC
				Else
 					aTotais[1] += PER->TOTCOM
					aTotais[2] += PER->F1_VALMERC
					aTotais[3] += PER->FE_VALBASE
					aTotais[4] += PER->FE_VALIMP
					aTotais[5] += PER->FE_RETENC
				EndIf		   		
    		EndIf
			olReport:SkipLine( 1 )

			olReport:OnPageBreak( { || FCabR085A4( olReport, nPagina ) } )
			If nPag	> 55   
				nPag  := 0 
				olReport:EndPage()
				olReport:SetRow( nRowStart )
			EndIf  
			nReg++
  			PER->( dbSkip() )
	    End       
	    If nReg > 0
			FTotR085A4( olReport, nCol, aTotais )		
			If PER->(Eof())
				olReport:SkipLine( 1 )
				olReport:Say( olReport:Row()    , olReport:Col()+0110, "Recibe conforme:",	oFont9 )
				olReport:Say( olReport:Row()+ 50, olReport:Col()+0110, "Nombre:______________________________________",	oFont9 )
				olReport:Say( olReport:Row()+100, olReport:Col()+0110, "Ced. Identidad:________________Fecha:__/__/__",	oFont9 )
				olReport:Say( olReport:Row()+100, olReport:Col()+2680, "Total Páginas "+StrZerO(nPagina,3),	oFont9 )
			EndIf	
			olReport:EndPage()
			olReport:setRow( nRowStart )
			nPag++				// Quantidade de registros por pagina
			nReg := 0
		EndIf
	End                  
	olReport:IncMeter()
End                       
PER->( dbCloseArea() )
Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR085  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR085(Expo1,ExpN1,ExpA1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FCabR085( olReport )          
//                            1    2    3    4     5     6     7     8     9     10    11    12    13    14
Local aVert			:= {010, 200, 450, 730, 1010, 1280, 1570, 1850, 2050, 2300, 2580, 2860, 3100, 3270, 3460}
Local oFont5 		:= TFont():New( "Courier New",, -05 )
Local oFont7 		:= TFont():New( "Courier New",, -06 )
//Local oFont7 		:= TFont():New( "Courier New",, -07 )
//Local oFont9 		:= TFont():New( "Courier New",, -09 )
Local oFont10 		:= TFont():New( "Courier New",, -10 )
//Local oFont12 		:= TFont():New( "Courier New",, -12 )

olReport:Say( olReport:Row(), olReport:Col()+0010, 		STR0002,	oFont10 )		// "COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO "
olReport:Say( olReport:Row()+050, olReport:Col()+0120, 	STR0003,	oFont5 )		// "(Ley IVA - Art. 11:Serán responsables del pago del impuesto en calidad de agentes de retención, los "
olReport:Say( olReport:Row()+090, olReport:Col()+0170, 	STR0004,	oFont5 )		// "compradores o adquirientes de determinados bienes muebles y los receptores de "
olReport:Say( olReport:Row()+130, olReport:Col()+0210,  STR0005,	oFont5 )		// "ciertos servicios, a quienes la Administración Tributaria designe como tal "
                      
//1o Grupo - Primeiro Box (Esquerda)               	
olReport:Box(olReport:Row()+050, olReport:Col()+2100, olReport:Row()+100, olReport:Col()+2800 )
olReport:Box(olReport:Row()+100, olReport:Col()+2100, olReport:Row()+150, olReport:Col()+2800 )
//////////////////////////////////////////////////////////////////////////////////////////////
//1o Grupo - Segundo Box (Direita)
olReport:Box(olReport:Row()+050, olReport:Col()+3460, olReport:Row()+100, olReport:Col()+3750 )
olReport:Box(olReport:Row()+100, olReport:Col()+3460, olReport:Row()+150, olReport:Col()+3750 )			
//////////////////////////////////////////////////////////////////////////////////////////////
//2o Grupo - Primeiro Box (Esquerda)
olReport:Box(olReport:Row()+200, olReport:Col()+0010, olReport:Row()+250, olReport:Col()+700 )
olReport:Box(olReport:Row()+250, olReport:Col()+0010, olReport:Row()+300, olReport:Col()+700 )
//2o Grupo - Segundo Box (Centro)
olReport:Box(olReport:Row()+200, olReport:Col()+0900, olReport:Row()+250, olReport:Col()+1600 )
olReport:Box(olReport:Row()+250, olReport:Col()+0900, olReport:Row()+300, olReport:Col()+1600 )			
//2o Grupo - Terceiro Box (Direita)
olReport:Box(olReport:Row()+200, olReport:Col()+1800, olReport:Row()+250, olReport:Col()+2300 )
olReport:Box(olReport:Row()+250, olReport:Col()+1800, olReport:Row()+300, olReport:Col()+2300 )	
/////////////////////////////////////////////////////////////ADMIN	/////////////////////////////////
//3o Grupo - Primeiro Box (Unico)
olReport:Box(olReport:Row()+400, olReport:Col()+0010, olReport:Row()+450, olReport:Col()+1800 )
olReport:Box(olReport:Row()+450, olReport:Col()+0010, olReport:Row()+500, olReport:Col()+1800 )
//////////////////////////////////////////////////////////////////////////////////////////////
//4o Grupo - Primeiro Box (Esquerda)
olReport:Box(olReport:Row()+600, olReport:Col()+0010, olReport:Row()+650, olReport:Col()+700 )
olReport:Box(olReport:Row()+650, olReport:Col()+0010, olReport:Row()+700, olReport:Col()+700 )
//4o Grupo - Segundo Box (Direita)
olReport:Box(olReport:Row()+600, olReport:Col()+0900, olReport:Row()+650, olReport:Col()+1600 )
olReport:Box(olReport:Row()+650, olReport:Col()+0900, olReport:Row()+700, olReport:Col()+1600 )			

//5o Grupo - Primeito Box (Unico)
olReport:Box(olReport:Row()+800, olReport:Col()+2580, olReport:Row()+870, olReport:Col()+3460 )

//6o Grupo - Primeito Box (Unico)
olReport:Box(olReport:Row()+870, olReport:Col()+0010, olReport:Row()+950, olReport:Col()+3750 )
FR085Prnt( olReport, aVert )	// Imprime as linhas verticais e passa para proxima linha
olReport :SkipLine( 1 )      

olReport:Say( olReport:Row()+030, olReport:Col()+2400, STR0006   														,	oFont7 )	// "Nro.Comprobante"
olReport:Say( olReport:Row()+080, olReport:Col()+2400, Iif(Empty(PER->FE_NROCERT), " ", Padr(Transform(PER->FE_NROCERT,"@R 9999-99-99999999"),16))	,	oFont7 )	// XXXXXXXXXXXXXXX
If Empty(PER->EK_EMISSAO)
	olReport:Say( olReport:Row()+030, olReport:Col()+3570, STR0007															,	oFont7 )	// "Fecha"
	olReport:Say( olReport:Row()+080, olReport:Col()+3560, Iif(Empty(PER->FE_EMISSAO), " ", DtoC( PER->FE_EMISSAO ))		,	oFont7 )	// XXXXXXXXXXXXXXX
Else
	olReport:Say( olReport:Row()+030, olReport:Col()+3570, STR0007															,	oFont7 )	// "Fecha"
	olReport:Say( olReport:Row()+080, olReport:Col()+3560, Iif(Empty(PER->EK_EMISSAO), " ", DtoC( PER->EK_EMISSAO ))		,	oFont7 )	// XXXXXXXXXXXXXXX
EndIf
//
olReport:Say( olReport:Row()+180, olReport:Col()+0060, STR0008   														,	oFont7 )	// "NOMBRE o RAZON SOCIAL del AGENTE DE RETENCION"
olReport:Say( olReport:Row()+230, olReport:Col()+0010, Iif(Empty(SM0->M0_NOMECOM), " ", PadR( SM0->M0_NOMECOM, 40 )) 	,	oFont7 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+180, olReport:Col()+0980, STR0009															,	oFont7 )	// "REGISTRO DE INFORMACION FISCAL AGENTE DE RETENCION"
olReport:Say( olReport:Row()+230, olReport:Col()+1200, Iif(Empty(SM0->M0_CGC), 	  " ", PadR( SM0->M0_CGC, 14 ))			,	oFont7 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+180, olReport:Col()+2000, STR0010															,	oFont7 )	// "PERIODO FISCAL"
olReport:Say( olReport:Row()+230, olReport:Col()+2000, Iif(Empty(PER->FE_EMISSAO), " ", STR0011 + PadR(YEAR(PER->FE_EMISSAO),04) + STR0012 + PadR(MONTH(PER->FE_EMISSAO),02))		,	oFont7 )		// "ANO: " "/ MES: "
//
olReport:Say( olReport:Row()+380, olReport:Col()+0720, STR0013   														,	oFont7 )	// "DIRECCION FISCAL DEL AGENTE DE RETENCION"
olReport:Say( olReport:Row()+430, olReport:Col()+0750, Iif(Empty(SM0->M0_ENDCOB), " ", PadR( SM0->M0_ENDCOB , 40 ))		,	oFont7 )	// XXXXXXXXXXXXXXX
//
olReport:Say( olReport:Row()+580, olReport:Col()+0060, STR0014   														,	oFont7 )	// "NOMBRE O RAZON SOCIAL DEL SUJETO RETENIDO"
olReport:Say( olReport:Row()+630, olReport:Col()+0010, Iif(Empty(PER->A2_NOME), " ", PadR( PER->A2_NOME, 40 ))			,	oFont7 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+580, olReport:Col()+0980, STR0015															,	oFont7 )	// "REGISTRO DE INFORMACION FISCAL SUJETO RETENIDO"
olReport:Say( olReport:Row()+630, olReport:Col()+1200, Iif(Empty(PER->A2_CGC), " ", PadR( PER->A2_CGC, 14 ))			,	oFont7 )	// XXXXXXXXXXXXXXX

olReport:Say( olReport:Row()+800, olReport:Col()+2900, "COMPRAS INTERNAS O IMPORTACIONES"				  											,	oFont7 ) 	// "   COMPRAS INTERNAS O IMPORTACIONES "						


//1a. linha do título 
olReport:Say( olReport:Row()+850, olReport:Col()+0210, "Fecha de" 	 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+0460, "Número de"	 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+0740, "Número de"	 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+1020, "No. Control.", oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+1290, "Número"		 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+1580, "Número"		 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+1860, "Tipo de"	 , oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+2080, "Número de Factura"	  ,	oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+2310, "Total de Compras" 	  ,	oFont7 )
olReport:Say( olReport:Row()+850, olReport:Col()+2590, "Compras sin derecho a",	oFont7 )

// {010, 200, 450, 730, 1010, 1280, 1570, 1850, 2050, 2300, 2580, 2860, 3100, 3270, 3460}

//2a. linha do título					
olReport:Say( olReport:Row()+880, olReport:Col()+0010, "Oper. N."	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+0210, "Factura" 	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+0460, "Comprobante" 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+0740, "Factura"	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+1020, "Factura"	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+1290, "Nota Debito" 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+1580, "Nota Crédito"	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+1860, "Transac."	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+2100, "Afectada"	 	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+2310, "Incluyendo el IVA",	oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+2590, "a Crédito IVA"	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+2870, "Base Imponible"	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+3140, "% Alicuota"		, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+3300, "Impuesto IVA"	, oFont7 )
olReport:Say( olReport:Row()+880, olReport:Col()+3590, "IVA Retenido"	, oFont7 )

olReport:SkipLine( 32 )

Return                                           

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTotR085  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Totais do relatorio.												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTotR085(Expo1,ExpN1,ExpA1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±³          ³ExpA1 = Array TOTAIS DAS COLUNAS                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTotR085( olReport, nCol, aTotais )
Local nColPix		:= olReport:Col() + 10
Local oFont7 		:= TFont():New( "Courier New",, -07 )

nCol := olReport:Col() + 10
olReport:SkipLine( 1 )

// Linha de totais
olReport:Say( olReport:Row(), nColPix       +1860, STR0019									,	oFont7 ) // "Totais"
olReport:Say( olReport:Row(), olReport:Col()+2310, Transform(aTotais[1],"@E 999,999,999.99"),	oFont7 ) //
olReport:Say( olReport:Row(), olReport:Col()+2590, Transform(aTotais[2],"@E 999,999,999.99"),	oFont7 )
olReport:Say( olReport:Row(), olReport:Col()+2870, Transform(aTotais[3],"@E 999,999,999.99"),	oFont7 )
olReport:Say( olReport:Row(), olReport:Col()+3260, Transform(aTotais[4],"@E 999,999,999.99"),	oFont7 )
olReport:Say( olReport:Row(), olReport:Col()+3520, Transform(aTotais[5],"@E 999,999,999.99"),	oFont7 )

olReport:SkipLine( 1 ) 

// Inicia os totalizadores
aTotais[1] := 0
aTotais[2] := 0
aTotais[3] := 0
aTotais[4] := 0
aTotais[5] := 0

Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR085Prnt ³ Autor ³ Totvs                 ³ Data | 07/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime as linhas verticais e horizontais do relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FR085Prnt( ExpA1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array com as colunas                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR085Prnt( olReport, aCol )
Local nInc 		:= 1
Local nLinPix	:= 950

For nInc := 1 To Len( aCol )
	olReport:Box( olReport:Row()+870, aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
Next

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 ºAutor  ³Jose Lucas         º Data ³  10/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste das Perguntas no SX1                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR085X                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)  
LOCAL aSavArea := GetArea()

If AllTrim(cPerg) == "FI085XF"
	If ! SX1->(dbSeek(cPerg+"01"))
		PutSx1( cPerg,'01','Formato?       ','Modelo ?      ','Formate  ?'       ,'mv_ch5','N',01,0,0,'C','','   ','','','mv_par05','A3','A3','A3','','A4','A4','A4','','','','','','','','','','','','','')
	EndIf
	PutSX1Help("P."+RTrim(cPerg)+"01.",{"Selecione o formato de impressao "	,""                             },{" "},{"Seleccione el modelo para imprimir"     ,""						 },.T.)
Else
	If SX1->(dbSeek(cPerg))
		While !SX1->(Eof()) .and. SX1->X1_GRUPO == cPerg
			If !SX1->X1_ORDEM $ "01|02|03|04"
				RecLock("SX1",.F.)
				dbDelete()
				MsUnLock()
			EndIf	
			SX1->(dbSkip())
		End                                                 	
	EndIf			
	// 01-X1_GRUPO,02-X1_ORDEM,03-X1_PERGUNT,04-X1_PERSPA,05-X1_PERENG,06-X1_VARIAVL,07-X1_TIPO,08-X1_TAMANHO,09-X1_DECIMAL,10-X1_PRESEL,11-X1_GSC,12-X1_VALID,13-X1_F3
	// 14-X1_GRPSXG,15-X1_PYME,16-X1_VAR01,17-X1_DEF01,18-X1_DEFSPA1,19-X1_DEFENG1,20-X1_CNT01,21-X1_DEF02,22-X1_DEFSPA2,
	// 23-X1_DEFENG2,24-X1_DEF03,25-X1_DEFSPA3,26-X1_DEFENG3,27-X1_DEF04,28-X1_DEFSPA4,29-X1_DEFENG4,30-X1_DEF05,31-X1_DEFSPA5,
	// 32-X1_DEFENG5,33-HelpPor,34-HelpSpa,35-HelpEng,36-X1_HELP                    
	If ! SX1->(dbSeek(cPerg+"01"))
		//       01    02        03              04              05                 06    07  080910 11  12  13    14 15    16      17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36
		PutSx1( cPerg,'01','Da Emissão?'    ,'De Emisión?   ','From Date?'       ,'mv_ch1','D',08,0,0,'G','','   ','','','mv_par01','','','','','','','','','','','','','','','','','','','','')
	EndIf
	If ! SX1->(dbSeek(cPerg+"01"))
		PutSx1( cPerg,'02','Até Emissão?'   ,'Até Emisión?  ','To Date?'         ,'mv_ch2','D',08,0,0,'G','','   ','','','mv_par02','','','','','','','','','','','','','','','','','','','','')
    EndIf
	If ! SX1->(dbSeek(cPerg+"01"))
		PutSx1( cPerg,'03','Do Fornecedor?' ,'Del Proveedor?','From Supplier?'   ,'mv_ch3','C',06,0,0,'G','','SA2','','','mv_par03','','','','','','','','','','','','','','','','','','','','')
	EndIf
	If ! SX1->(dbSeek(cPerg+"01"))
		PutSx1( cPerg,'04','Até Fornecedor?','Al Proveedor? ','To Supplier?'     ,'mv_ch4','C',06,0,0,'G','','SA2','','','mv_par04','','','','','','','','','','','','','','','','','','','','')
	EndIf	 
	PutSX1Help("P."+cPerg+"01.",{"Define a data de emissão inicial ","para impressão do Certificado"},{" "},{"Define la fecha de emisión inicial para","imprimir el Comprobante" },.T.)
	PutSX1Help("P."+cPerg+"02.",{"Define a data de emissão final "  ,"para impressão do Certficado" },{" "},{"Define la fecha de emisión final para " ,"imprimir el Comprobante" },.T.)
	PutSX1Help("P."+cPerg+"03.",{"Define o fornecedor inicial "		,"para impressão do Certificado"},{" "},{"Define el proveedor inicial para "      ,"imprimir el comprobante" },.T.)
	PutSX1Help("P."+cPerg+"04.",{"Define o fornecedor final "		,"para impressão do Certificado"},{" "},{"Define el proveedor final para "        ,"imprimir el comprobante" },.T.)
EndIf
RestArea(aSavArea)                                   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R085PgNC  ºAutor  ³Jose Lucas         º Data ³  10/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retornar o numero da nota fiscal original.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ R085PgNC                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R085PgNC()
LOCAL aSavArea := GetArea()
LOCAL cNFOrig  := ""
 
//Obter numero da Nota Fiscal Original quando NCP o NDC        
If  AllTriM(PER->FE_ESPECIE) $ "NCP"
	SD2->(dbSetOrder(3))
	If SD2->(dbSeek(xFilial("SD2")+PER->FE_NFISCAL+PER->FE_SERIE+PER->FE_FORNECE+PER->FE_LOJA))
	 	While SD2->(!Eof()) .and. SD2->D2_FILIAL == xFilial("SD2") .and.;
	 		  SD2->D2_DOC == PER->FE_NFISCAL .and. SD2->D2_SERIE == PER->FE_SERIE .and.;
	 	  	  SD2->D2_CLIENTE == PER->FE_FORNECE .and. SD2->D2_LOJA == PER->FE_LOJA	
	
	  		If !Empty(SD2->D2_NFORI) .and. Empty(cNFOrig)
	  			cNFOrig := SD2->D2_NFORI	//+"-"+SD2->D2_SERIORI
			EndIf
			SD2->(dbSkip())
		End
	EndIf
ElseIf  AllTriM(PER->FE_ESPECIE) $ "NDP" 	
	SD1->(dbSetOrder(1))
	If SD1->(dbSeek(xFilial("SD1")+PER->FE_NFISCAL+PER->FE_SERIE+PER->FE_FORNECE+PER->FE_LOJA))
	 	While SD1->(!Eof()) .and. SD2->D2_FILIAL == xFilial("SD2") .and.; 
		 	  SD1->D1_DOC == PER->FE_NFISCAL .and. SD1->D1_SERIE == PER->FE_SERIE .and.;
	 	  	  SD1->D1_FORNECE == PER->FE_FORNECE .and. SD1->D1_LOJA == PER->FE_LOJA	
	
	  		If !Empty(SD1->D1_NFORI) .and. Empty(cNFOrig)
	  			cNFOrig := SD1->D1_NFORI	//+"-"+SD1->D1_SERIORI
			EndIf
			SD1->(dbSkip())
		End						
    EndIf
EndIf
RestArea(aSavArea)
Return cNFOrig    
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR085A4  ³ Autor ³ Jose Lucas          ³ Data | 19/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio no formato A4.					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR085A4(Expo1,ExpN1,ExpA1)				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FCabR085A4( olReport, nPagina )          
//                            1    2    3    4     5     6     7     8     9     10    11    12    13    14
Local oFont8B 		:= TFont():New( "Courier New",, -08,,.T. )
Local oFont9 		:= TFont():New( "Courier New",, -09 )
Local oFont10 		:= TFont():New( "Courier New",, -10 )
Local oFont10B 		:= TFont():New( "Courier New",, -10,,.T. )
Local oFont11B 		:= TFont():New( "Courier New",, -11,,.T. )

olReport:Say( olReport:Row()+080, olReport:Col()+0300,'(Ley IVA - Art. 11: "Serán responsables del pago del impuesto en calidad de agentes de retención, los compradores de determinados bienes', oFont9 )
olReport:Say( olReport:Row()+110, olReport:Col()+0300,'muebles y los receptores de ciertos sera quienes la Administración Tributaria com tal")',	oFont9 )

//Box 0. Nro do Comprovante               	
olReport:Box(olReport:Row()+120, olReport:Col()+1950, olReport:Row()+250, olReport:Col()+2400 )
olReport:Say(olReport:Row()+140, olReport:Col()+1960, "0. Nro Comprobante",	oFont10 )
olReport:Say(olReport:Row()+190, olReport:Col()+2020, Transform(PER->FE_NROCERT,"@R 9999-99-99999999"),	oFont10 )

//Box 1. Fecha
olReport:Box(olReport:Row()+120, olReport:Col()+2500, olReport:Row()+250, olReport:Col()+2950 )
olReport:Say(olReport:Row()+140, olReport:Col()+2510, "1. Fecha",	oFont10 )
olReport:Say(olReport:Row()+190, olReport:Col()+2620, Transform(DTOC(PER->FE_EMISSAO),"@D"), oFont10 )

olReport:Say( olReport:Row()+200, olReport:Col()+0500,"COMPROBANTE DE RETENCIÓN DEL IMPUESTO AL VALOR AGREGADO",oFont11B )	
olReport:Line(olReport:Row()+240, olReport:Col()+0500, olReport:Row()+240, olReport:Col()+1600)  //Traço

//Box 2. Nombre o Razon Social
olReport:Box(olReport:Row()+280, olReport:Col()+0100, olReport:Row()+410, olReport:Col()+1300 )
olReport:Say(olReport:Row()+300, olReport:Col()+0110, "2. Nombre o Razón Social del Agente de Retención", oFont10 )
olReport:Say(olReport:Row()+350, olReport:Col()+0110, Transform(Subs(SM0->M0_NOMECOM,1,40),"@!"), oFont10B )

//Box 3. Regsitro de Información
olReport:Box(olReport:Row()+280, olReport:Col()+1350, olReport:Row()+410, olReport:Col()+2400 )			
olReport:Say(olReport:Row()+300, olReport:Col()+1360, "3. Registro de Información Fiscal del Agente de Retención", oFont10 )
olReport:Say(olReport:Row()+350, olReport:Col()+1360, Padr(SM0->M0_CGC,14), oFont10 )

//Box 4. Periodo Fiscal
olReport:Box(olReport:Row()+280, olReport:Col()+2500, olReport:Row()+410, olReport:Col()+2950 )
olReport:Say(olReport:Row()+300, olReport:Col()+2510, "4. Período Fiscal", oFont10 )
olReport:Say(olReport:Row()+350, olReport:Col()+2550, "Año: "+StrZero(Year(PER->FE_EMISSAO),4)+"   Mes: "+StrZero(Month(PER->FE_EMISSAO),2), oFont10 )
                                                                       
//Box 5. Dirección Fiscal del Agente de Retención
olReport:Box(olReport:Row()+440, olReport:Col()+0100, olReport:Row()+570, olReport:Col()+2400 )
olReport:Say(olReport:Row()+460, olReport:Col()+0110, "5. Dirección Fiscal del Agente de Retención", oFont10 )
olReport:Say(olReport:Row()+510, olReport:Col()+0110, SM0->M0_ENDCOB+" "+SM0->M0_CIDCOB+" "+SM0->M0_ESTCOB, oFont10 )

//Box 6. Nombre o Razon Social del Sujeto Retenido
olReport:Box(olReport:Row()+600, olReport:Col()+0100, olReport:Row()+730, olReport:Col()+1300 )
olReport:Say(olReport:Row()+620, olReport:Col()+0110, "6. Nombre o Razón Social del Sujeto Retenido", oFont10 )
olReport:Say(olReport:Row()+670, olReport:Col()+0110, Transform(PER->A2_NOME,"@!"), oFont10B )

//Box 7. Registro de Información Fiscal del Sujeto Retenido
olReport:Box(olReport:Row()+600, olReport:Col()+1350, olReport:Row()+730, olReport:Col()+2400 )			
olReport:Say(olReport:Row()+620, olReport:Col()+1360, "7. Registro de Información Fiscal del Sujeto Retenido", oFont10 )
olReport:Say(olReport:Row()+670, olReport:Col()+1360, Iif(Empty(PER->A2_CGC), " ", PadR( PER->A2_CGC, 14 ))			,	oFont10 )

//Box 8. Compras Intrenas ou Importacoes
olReport:Box(olReport:Row()+800, olReport:Col()+2100, olReport:Row()+860, olReport:Col()+2650 )			
olReport:Say(olReport:Row()+820, olReport:Col()+2150, "Compras Internas o Importaciones", oFont8B )

//Box 9. Titulos das colunas
//1a. linha do titulo
olReport:Box(olReport:Row()+860, olReport:Col()+0100, olReport:Row()+0990, olReport:Col()+2950 )			
olReport:Say(olReport:Row()+880, olReport:Col()+0130, "Oper." 	 		, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+0260, " Fecha"	 		, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+0440, "  Nro."	 		, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+0640, "No. Control."	, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+0840, " Nota"			, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+1080, "  Nota"			, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+1310, "Tipo de"			, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+1450, "Nro. Factura"	, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+1660, "Total de Compras", oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+1960, "Compras sin"		, oFont8B )
olReport:Say(olReport:Row()+880, olReport:Col()+2410, "    %"			, oFont8B )
                                                                                
//2a. linha do título 					
olReport:Say(olReport:Row()+905, olReport:Col()+0130, "Nro."	 		, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+0260, "Factura" 	 	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+0440, "Factura"	 		, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+0640, "  Factura" 		, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+0840, "Crédito"		 	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+1080, "Débito"			, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+1310, "Transac."	 	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+1470, "Afectada"	 	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+1660, "Incluyendo IVA"	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+1940, "Derecho Credito"	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+2170, "Base Imponible"	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+2410, "Alicuota"		, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+2550, "Impuesto IVA"	, oFont8B )
olReport:Say(olReport:Row()+905, olReport:Col()+2750, "IVA Retenido"	, oFont8B )

//3a. linha do título  
olReport:Say(olReport:Row()+930, olReport:Col()+1940, "     IVA    "	, oFont8B )

olReport:SkipLine( 34 )

Return                                           

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTotR085  ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Totais do relatorio.												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄADMIN	ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTotR085(Expo1,ExpN1,ExpA1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±³          ³ExpA1 = Array TOTAIS DAS COLUNAS                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTotR085A4( olReport, nCol, aTotais )
//Local nColPix		:= olReport:Col() + 10
Local oFont8		:= TFont():New( "Courier New",, -08 )
Local oFont9B		:= TFont():New( "Courier New",, -09,,.T. )

nCol := olReport:Col() + 10
olReport:SkipLine( 1 )

olReport:Line(olReport:Row(), olReport:Col()+1400, olReport:Row(), olReport:Col()+2950)  	//Traço
olReport:Say( olReport:Row()+10,olReport:Col()+1400, "Totales --->", oFont9B ) // "Totais"
olReport:Say( olReport:Row()+20, olReport:Col()+1660, Transform(aTotais[1],"@E 999,999,999.99"),	oFont8 ) //
olReport:Say( olReport:Row()+20, olReport:Col()+1940, Transform(aTotais[2],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row()+20, olReport:Col()+2170, Transform(aTotais[3],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row()+20, olReport:Col()+2530, Transform(aTotais[4],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row()+20, olReport:Col()+2730, Transform(aTotais[5],"@E 999,999,999.99"),	oFont8 )

olReport:SkipLine( 1 ) 

// Inicia os totalizadores
aTotais[1] := 0
aTotais[2] := 0
aTotais[3] := 0
aTotais[4] := 0
aTotais[5] := 0

Return
