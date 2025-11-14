#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FINR085V.ch"

#define PIX_DIF_COLUNA_VALORES			275		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES				470		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				  	340		// Pixel inicial para impressao das colunas dinamicas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR085   º Autor ³ Totvs              º Data ³  06/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Certificado de Retenção do Imposto de Renda - VENEZUELA     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINR085                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085V()

Local cPerg     := "FI085V"
Local cPergForm := "FI085VF"  
Local olReport
                 
AjustaSX1(cPerg)
AjustaSX1(cPergForm)

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Data inicial? - Data inicial dos Certificados         ³
³ mv_par02 - Data Final?   - Data final dos Certificados           ³
³ mv_par03 - Fornecedor?   - Fornec inicial dos Certificados	   ³
³ mv_par04 - Fornecedor?   - Fornec final dos Certificados         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
If FindFunction("TRepInUse") .And. TRepInUse() 

	Pergunte(cPergForm,.T.)
                          
	If mv_par01 == 1	//Formato formulario A3 - LandScape
		Pergunte(cPerg,.F.)
		olReport := FINR085vA3(cPerg)
		olReport:SetParam(cPerg)
		olReport:PrintDialog()
	Else
		Pergunte(cPerg,.F.)
		olReport := FINR085vA4(cPerg)
		olReport:SetParam(cPerg)
		olReport:PrintDialog()
	EndIf
EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR085vA3  ³ Autor ³ Jose Lucas         ³ Data | 18/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressão do relatorio Comprovante de IVA no formato A3.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR085vA3(cPerg)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Perguntas dos parametros.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085vA3(cPerg)		 
Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 // "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA" 
Local clDesc   		:= STR0001 // "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA" 
Local olReport
Local lLandScape    := .T.

olReport:=TReport():New(clNomProg,clTitulo,,{|olReport| FINProcxA3(olReport)},clDesc,lLandScape)
olReport:SetLandscape()					// Formato paisagem
olReport:oPage:nPaperSize	:= 8 		// Impressão em papel A3
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros
olReport:DisableOrientation()           // Não permite mudar o formato de impressão para Vertical, somente landscape
olReport:SetEdit(.F.)                   // Não permite personilizar o relatório, desabilitando o botão <Personalizar>
Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR085vA4  ³ Autor ³ Jose Lucas         ³ Data | 18/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressão do relatorio Comprovante de IVA no formato A4.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR085vA4(cPerg)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Perguntas dos parametros.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR085vA4(cPerg)		 
Local clNomProg		:= FunName()
Local clTitulo 		:= STR0001 // "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA" 
Local clDesc   		:= STR0001 // "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA" 
Local olReport
Local lLandScape    := .T.

olReport:=TReport():New(clNomProg,clTitulo,,{|olReport| FINProcxA4(olReport)},clDesc,lLandScape)
olReport:SetLandscape()					// Formato paisagem
olReport:oPage:nPaperSize	:= 8 		// Impressão em papel A4
olReport:lHeaderVisible 	:= .F. 		// Não imprime cabeçalho do protheus
olReport:lFooterVisible 	:= .F.		// Não imprime rodapé do protheus
olReport:lParamPage			:= .F.		// Não imprime pagina de parametros
olReport:DisableOrientation()           // Não permite mudar o formato de impressão para Vertical, somente landscape
olReport:SetEdit(.F.)                   // Não permite personilizar o relatório, desabilitando o botão <Personalizar>
Return olReport
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINProcxA3 ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINProc( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINProcxA3( olReport )

Local nReg			:= 0 //Quantidade de registros impressos
Local nPag			:= 0 //Quantidade de paginas por pagina
Local nCol			:= 0
Local clSql			:= ""
Local aEquivale 	:= { 0, 0, 0, 0, 0}
Local nTotalCols	:= Len( aEquivale )
Local aValores	 	:= Array( nTotalCols )
Local aTotais	 := Array( nTotalCols )
Local nInc		 := 0 
Local nPos		 := 0
Local nPosEquiv	 := 0
Local nCnts		 := 0 
Local cStrCnts	 := ""
Local cStrFil	 := ""
Local oFont8 	 := TFont():New( "Courier New",, -08 )
Local oFont10 	 := TFont():New( "Courier New",, -10 )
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
Local aDescRet   := {}                                                       
Local cNFiscalOri := ""
Local nCount 	 := 0
Local cDescricao := ""
Local cDescConcepto := ""
Local nPosIni    := 0
Local nPosFim    := 0

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

clSql := "SELECT "
clSql += " FE_ESPECIE, " 
clSql += " FE_FORNECE, " 
clSql += " FE_LOJA, "
clSql += " FE_NROCERT, "
clSql += " FE_EMISSAO, " 
clSql += " F1_EMISSAO, " 
clSql += " FE_NFISCAL, "
clSql += " FE_SERIE, " 
clSql += " F1_VALBRUT, " 
clSql += " F1_VALMERC, " 
clSql += " FE_VALBASE, " 
clSql += " FE_TIPO, " 
clSql += " FE_ALIQ, " 
clSql += " FE_RETENC, "    
clSql += " FE_DEDUC, "   
clSql += " A2_NOME, " 
clSql += " A2_CGC, " 	
clSql += " A2_ESTADO, " 
clSql += " A2_TIPO, " 
clSql += " FE_CONCEPT, " 
clSql += " SFE.R_E_C_N_O_  "
clSql += " FROM " + RetSqlName("SFE") + " SFE, " 
clSql += RetSqlName("SA2") + ", " 
clSql += RetSqlName("SF1") 
clSql += " WHERE FE_FILIAL = '" + xFilial("SFE") + "'"
clSql += " and FE_EMISSAO >= '" + Dtos(MV_PAR01) + "'"
If !Empty(MV_PAR02)
	clSql += " and FE_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
Endif
clSql += " and FE_FORNECE 		>= '" + MV_PAR03 + "'"
clSql += " and FE_FORNECE 		<= '" + MV_PAR04 + "'"
clSql += " and FE_FORNECE 		= 	A2_COD 				"	
clSql += " and FE_NFISCAL 		= 	F1_DOC      		"
clSql += " and FE_FORNECE 		= 	F1_FORNECE  		"
clSql += " and FE_SERIE   		= 	F1_SERIE    		"
clSql += " and FE_TIPO	  		= 	'R'         		"  
clSql += " UNION "
clSql += " SELECT "
clSql += " FE_ESPECIE, " 
clSql += " FE_FORNECE, " 
clSql += " FE_LOJA, "
clSql += " FE_NROCERT, "
clSql += " FE_EMISSAO, " 
clSql += " F2_EMISSAO, " 
clSql += " FE_NFISCAL, "
clSql += " FE_SERIE, " 
clSql += " F2_VALBRUT, " 
clSql += " F2_VALMERC, " 
clSql += " FE_VALBASE, " 
clSql += " FE_TIPO, " 
clSql += " FE_ALIQ, " 
clSql += " FE_RETENC, "    
clSql += " FE_DEDUC, "   
clSql += " A2_NOME, " 
clSql += " A2_CGC, " 	
clSql += " A2_ESTADO, " 
clSql += " A2_TIPO, " 
clSql += " FE_CONCEPT, " 
clSql += " SFE.R_E_C_N_O_  "
clSql += " FROM " + RetSqlName("SFE") + " SFE, " 
clSql += RetSqlName("SA2") + ", " 
clSql += RetSqlName("SF2") 
clSql += " WHERE FE_FILIAL = '" + xFilial("SFE") + "'"
clSql += " and FE_EMISSAO >= '" + Dtos(MV_PAR01) + "'"
If !Empty(MV_PAR02)
	clSql += " and FE_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
Endif
clSql += " and FE_FORNECE 		>= '" + MV_PAR03 + "'"
clSql += " and FE_FORNECE 		<= '" + MV_PAR04 + "'"
clSql += " and FE_FORNECE 		= 	A2_COD 				"	
clSql += " and FE_NFISCAL 		= 	F2_DOC      		"
clSql += " and FE_FORNECE 		= 	F2_CLIENTE  		"
clSql += " and FE_SERIE   		= 	F2_SERIE    		"
clSql += " and FE_TIPO	  		= 	'R'         		"  

If TcSrvType() == "AS/400"
	clSql += "and @SFE.DELETED@ <> '*' "
Else
	clSql += "and SFE.D_E_L_E_T_ <> '*' "
Endif

clSql += " ORDER BY 1,2  "

clSql := ChangeQuery( clSql  )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField("PER", "FE_EMISSAO","D", 08, 0 )
TCSetField("PER", "F1_EMISSAO","D", 08, 0 )
TCSetField("PER", "F1_VALBRUT","N", TamSX3("F1_VALBRUT")[1], TamSX3("F1_VALBRUT")[2])
TCSetField("PER", "F1_VALMERC","N", TamSX3("F1_VALMERC")[1], TamSX3("F1_VALMERC")[2])
TCSetField("PER", "FE_VALBASE","N", TamSX3("FE_VALBASE")[1], TamSX3("FE_VALBASE")[2])
TCSetField("PER", "FE_ALIQ"	  ,"N", TamSX3("FE_ALIQ")[1]   , TamSX3("FE_ALIQ")[2])
TCSetField("PER", "FE_RETENC" ,"N", TamSX3("FE_RETENC")[1] , TamSX3("FE_RETENC")[2])
TCSetField("PER", "FE_DEDUC"  ,"N", TamSX3("FE_DEDUC")[1]  , TamSX3("FE_DEDUC")[2])

//COPY TO "SENIAT.DBF"

DbSelectArea( "PER" )
PER->( dbGoTop() )
While !PER->(Eof())

	cFornece := PER->FE_FORNECE
	
	While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece 
	
		cNroCert := PER->FE_NROCERT       
		
		//Quebra por Numero de Certificado		
		While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece .and. PER->FE_NROCERT == cNroCert

			If olReport:Cancel()
				Exit
			EndIf
	
    		If lFirstPage
				FCabR085( olReport ) //Impressão do cabeçalho
				lFirstPage := .F.
			EndIf   
			                                     
        	//Obter numero da Nota Fiscal Original quando NCP o NDC                  
            cNFiscalOri := R085PgNC()                   	
  
			//Buscar descrição do conceito de retenção do array aDescRet
			cDescricao := R085PgDesc(PER->FE_CONCEPT,aDescRet)

			//Buscar o codigo ou sigla do impostos na tabela CCR.
			cIDImposto := R085IDImpos(PER->FE_CONCEPT)

			//Imprimir linha detalhe
			olReport:Say( olReport:Row(), olReport:Col()+0010, " ",	oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+0100, Iif(Empty(PER->FE_EMISSAO)," ",DtoC(PER->FE_EMISSAO)), 									oFont8 )//FECHA CONTAB
			olReport:Say( olReport:Row(), olReport:Col()+0420, Iif(Empty(PER->FE_EMISSAO)," ", DtoC(PER->F1_EMISSAO)), 									oFont8 )//FECHA FACTURA
			olReport:Say( olReport:Row(), olReport:Col()+0640, Iif(Empty(PER->FE_NFISCAL)," ", Transform(PER->FE_NFISCAL,	"@!")),			oFont8 )//NRO FACTURA 
			
			//olReport:Say( olReport:Row(), olReport:Col()+1190, Iif(Empty(PER->FE_NROCERT)," ", Transform(PER->FE_NROCERT,"@R 9999-99-99999999")),oFont8 )//COMP.INTERNO
			
			//For Next para tratamento de quebra de linha para impressão da descrição do conceito
			//quando o mesmo ultrapassar 90 caracteres.
			For nCount := 1 To MlCount(RTrim(cDescricao),85)           
				nPosIni := If(nCount==1,1,If(nCount==2,86,If(nCount==3,171,256)))
				nPosFim := If(nCount==1,85,nCount*85) 
                cDescConcepto := Subs(cDescricao,nPosIni,nPosFim)
 				If Empty(cDescConcepto)
			 		Exit
				Endif
                                                         	
 				If nCount > 1
					olReport:SkipLine( 1 )
				EndIf
                
				olReport:Say( olReport:Row(), olReport:Col()+1420, Iif(Empty(cDescConcepto)	 ," ", PadR(LTrim(cDescConcepto), 85 ))	,oFont8 )//DESCRIPCION
               
            	If nCount == 1	//Imprimir demais colunas
					If !Empty(cNFiscalOri)
						olReport:Say( olReport:Row(), olReport:Col()+2600, Iif(Empty(cNFiscalOri)," ", Transform(AllTrim(cNFiscalOri),"@!")),	oFont8 )//FATCURA AFECTADA
   					EndIf				
			
					olReport:Say( olReport:Row(), olReport:Col()+2980, Transform(PER->F1_VALBRUT ,	"@E 999,999,999.99")		,oFont8 )//MONTO PAGADO
					olReport:Say( olReport:Row(), olReport:Col()+3250, Transform(PER->F1_VALMERC ,	"@E 999,999,999.99")		,oFont8 )//CANTIDAD COMPRA 
					olReport:Say( olReport:Row(), olReport:Col()+3530, Transform(PER->FE_VALBASE ,	"@E 999,999,999.99")		,oFont8 )//CANTIDAD RETENC
					olReport:Say( olReport:Row(), olReport:Col()+3850, Transform(cIDImposto      ,  "@!"			   )		,oFont8 )//IDIMPOSTO			
					olReport:Say( olReport:Row(), olReport:Col()+4010, Transform(PER->FE_ALIQ	 ,	"@E 999,999,999.99")		,oFont8 )//%
					olReport:Say( olReport:Row(), olReport:Col()+4320, Transform(PER->FE_RETENC	 ,	"@E 999,999,999.99")		,oFont8 )//MONTO RETENIDO	     
					olReport:Say( olReport:Row(), olReport:Col()+4540, Transform(PER->FE_DEDUC	 ,	"@E 999,999,999.99")		,oFont8 )//VALOR DEDUZIR			

					// Ajusta os totalizadores
					If PER->FE_ESPECIE $ "NF |NDP"
						aTotais[1] += PER->F1_VALBRUT
						aTotais[2] += PER->F1_VALMERC
						aTotais[3] += PER->FE_VALBASE
						aTotais[4] += PER->FE_RETENC
						aTotais[5] += PER->FE_DEDUC	
    				ElseIf AllTrim(PER->FE_ESPECIE) $ "NCP" 
    					If aTotais[1] > 0.00
							aTotais[1] -= PER->F1_VALBRUT
							aTotais[2] -= PER->F1_VALMERC
							aTotais[3] -= PER->FE_VALBASE
							aTotais[4] -= PER->FE_RETENC
							aTotais[5] -= PER->FE_DEDUC
						Else
							aTotais[1] += PER->F1_VALBRUT
							aTotais[2] += PER->F1_VALMERC
							aTotais[3] += PER->FE_VALBASE
							aTotais[4] += PER->FE_RETENC
							aTotais[5] += PER->FE_DEDUC	
						EndIf		
					EndIf
                 EndIf
            Next nCount
 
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
±±³Fun‡…o    ³FINProcxA4 ³ Autor ³ Totvs                 ³ Data | 06/05/10 ³±±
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

Local nReg			:= 0 //Quantidade de registros impressos
Local nPag			:= 0 //Quantidade de paginas por pagina
Local nCol			:= 0
Local clSql			:= ""
Local aEquivale 	:= { 0, 0, 0, 0, 0}
Local nTotalCols	:= Len( aEquivale )
Local aValores	 	:= Array( nTotalCols )
Local aTotais	 := Array( nTotalCols )
Local nInc		 := 0 
Local nPos		 := 0
Local nPosEquiv	 := 0
Local nCnts		 := 0 
Local cStrCnts	 := ""
Local cStrFil	 := ""
Local oFont8 	 := TFont():New( "Courier New",, -08 )
Local oFont10 	 := TFont():New( "Courier New",, -10 )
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
Local aDescRet   := {}                                                       
Local cNFiscalOri := ""
Local nCount 	 := 0
Local cDescricao := ""
Local cDescConcepto := ""
Local nPosIni    := 0
Local nPosFim    := 0                
Local nPagina    := 0
Local nMinimo    := 0.00

// Inicia o array totalizador com zero
aFill( aTotais, 0 )

clSql := "SELECT "
clSql += " FE_ESPECIE, " 
clSql += " FE_FORNECE, " 
clSql += " FE_LOJA, "
clSql += " FE_NROCERT, "
clSql += " FE_EMISSAO, " 
clSql += " F1_EMISSAO, " 
clSql += " FE_NFISCAL, "
clSql += " FE_SERIE, " 
clSql += " F1_VALBRUT, " 
clSql += " F1_VALMERC, " 
clSql += " FE_VALBASE, " 
clSql += " FE_TIPO, " 
clSql += " FE_ALIQ, " 
clSql += " FE_RETENC, "    
clSql += " FE_DEDUC, "   
clSql += " A2_NOME, " 
clSql += " A2_CGC, " 	
clSql += " A2_END, " 
If SA2->(FieldPos("A2_NR_END")) > 0
	clSql += " A2_NR_END, " 
EndIf	
clSql += " A2_MUN, " 
clSql += " A2_TEL, " 
clSql += " A2_ESTADO, " 
clSql += " A2_TIPO, " 
clSql += " FE_CONCEPT, " 
clSql += " SFE.R_E_C_N_O_  "
clSql += " FROM " + RetSqlName("SFE") + " SFE, " 
clSql += RetSqlName("SA2") + ", " 
clSql += RetSqlName("SF1") 
clSql += " WHERE FE_FILIAL = '" + xFilial("SFE") + "'"
clSql += " and FE_EMISSAO >= '" + Dtos(MV_PAR01) + "'"
If !Empty(MV_PAR02)
	clSql += " and FE_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
Endif
clSql += " and FE_FORNECE 		>= '" + MV_PAR03 + "'"
clSql += " and FE_FORNECE 		<= '" + MV_PAR04 + "'"
clSql += " and FE_FORNECE 		= 	A2_COD 				"	
clSql += " and FE_NFISCAL 		= 	F1_DOC      		"
clSql += " and FE_FORNECE 		= 	F1_FORNECE  		"
clSql += " and FE_SERIE   		= 	F1_SERIE    		"
clSql += " and FE_TIPO	  		= 	'R'         		"  
clSql += " UNION "
clSql += " SELECT "
clSql += " FE_ESPECIE, " 
clSql += " FE_FORNECE, " 
clSql += " FE_LOJA, "
clSql += " FE_NROCERT, "
clSql += " FE_EMISSAO, " 
clSql += " F2_EMISSAO, " 
clSql += " FE_NFISCAL, "
clSql += " FE_SERIE, " 
clSql += " F2_VALBRUT, " 
clSql += " F2_VALMERC, " 
clSql += " FE_VALBASE, " 
clSql += " FE_TIPO, " 
clSql += " FE_ALIQ, " 
clSql += " FE_RETENC, "    
clSql += " FE_DEDUC, "   
clSql += " A2_NOME, " 
clSql += " A2_CGC, " 	
clSql += " A2_END, "                                                  
If SA2->(FieldPos("A2_NR_END")) > 0
	clSql += " A2_NR_END, " 
EndIf	 
clSql += " A2_MUN, " 
clSql += " A2_TEL, " 
clSql += " A2_ESTADO, " 
clSql += " A2_TIPO, " 
clSql += " FE_CONCEPT, " 
clSql += " SFE.R_E_C_N_O_  "
clSql += " FROM " + RetSqlName("SFE") + " SFE, " 
clSql += RetSqlName("SA2") + ", " 
clSql += RetSqlName("SF2") 
clSql += " WHERE FE_FILIAL = '" + xFilial("SFE") + "'"
clSql += " and FE_EMISSAO >= '" + Dtos(MV_PAR01) + "'"
If !Empty(MV_PAR02)
	clSql += " and FE_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
Endif
clSql += " and FE_FORNECE 		>= '" + MV_PAR03 + "'"
clSql += " and FE_FORNECE 		<= '" + MV_PAR04 + "'"
clSql += " and FE_FORNECE 		= 	A2_COD 				"	
clSql += " and FE_NFISCAL 		= 	F2_DOC      		"
clSql += " and FE_FORNECE 		= 	F2_CLIENTE  		"
clSql += " and FE_SERIE   		= 	F2_SERIE    		"
clSql += " and FE_TIPO	  		= 	'R'         		"  

If TcSrvType() == "AS/400"
	clSql += "and @SFE.DELETED@ <> '*' "
Else
	clSql += "and SFE.D_E_L_E_T_ <> '*' "
Endif

clSql += " ORDER BY 1,2  "

clSql := ChangeQuery( clSql  )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, clSql ), "PER",.T.,.T.)

TCSetField("PER", "FE_EMISSAO","D", 08, 0 )
TCSetField("PER", "F1_EMISSAO","D", 08, 0 )
TCSetField("PER", "F1_VALBRUT","N", TamSX3("F1_VALBRUT")[1], TamSX3("F1_VALBRUT")[2])
TCSetField("PER", "F1_VALMERC","N", TamSX3("F1_VALMERC")[1], TamSX3("F1_VALMERC")[2])
TCSetField("PER", "FE_VALBASE","N", TamSX3("FE_VALBASE")[1], TamSX3("FE_VALBASE")[2])
TCSetField("PER", "FE_ALIQ"	  ,"N", TamSX3("FE_ALIQ")[1]   , TamSX3("FE_ALIQ")[2])
TCSetField("PER", "FE_RETENC" ,"N", TamSX3("FE_RETENC")[1] , TamSX3("FE_RETENC")[2])
TCSetField("PER", "FE_DEDUC"  ,"N", TamSX3("FE_DEDUC")[1]  , TamSX3("FE_DEDUC")[2])

//COPY TO "SENIAT.DBF"

DbSelectArea( "PER" )
PER->( dbGoTop() )
While !PER->(Eof())

	cFornece := PER->FE_FORNECE
	
	While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece 
	
		cNroCert := PER->FE_NROCERT       
		nPagina ++
		
		//Quebra por Numero de Certificado		
		While !PER->(Eof()) .and. PER->FE_FORNECE == cFornece .and. PER->FE_NROCERT == cNroCert

			If olReport:Cancel()
				Exit
			EndIf
	
    		If lFirstPage
				FCabR085A4( olReport,nPagina ) //Impressão do cabeçalho
				lFirstPage := .F.
			EndIf   
			                                     
        	//Obter numero da Nota Fiscal Original quando NCP o NDC                  
            cNFiscalOri := R085PgNC()                   	
  
			//Buscar descrição do conceito de retenção do array aDescRet
			cDescricao := R085PgDesc(PER->FE_CONCEPT,aDescRet)

			//Buscar o codigo ou sigla do impostos na tabela CCR.
			cIDImposto := R085IDImpos(PER->FE_CONCEPT)

			//Imprimir linha detalhe
			olReport:Say( olReport:Row(), olReport:Col()+0010, " ",	oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+0120, Iif(Empty(PER->FE_EMISSAO)," ",DtoC(PER->FE_EMISSAO)), 						oFont8 )//FECHA CONTAB
			olReport:Say( olReport:Row(), olReport:Col()+0330, Iif(Empty(PER->FE_NFISCAL)," ", Transform(PER->FE_NFISCAL,	"@!")),			oFont8 )//NRO FACTURA 
			
			olReport:Say( olReport:Row(), olReport:Col()+0580, Iif(Empty(PER->FE_NROCERT)," ", Transform(PER->FE_NROCERT,"@R 9999-99-99999999")),oFont8 )//COMP.INTERNO
			
			If !Empty(cNFiscalOri)
				olReport:Say( olReport:Row(), olReport:Col()+0850, Iif(Empty(cNFiscalOri)," ", Transform(AllTrim(cNFiscalOri),"@!")),	oFont8 )//FATCURA AFECTADA
   			EndIf				
			
			olReport:Say( olReport:Row(), olReport:Col()+1180, Transform(PER->F1_VALBRUT ,	"@E 999,999,999.99")		,oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+1390, Transform(PER->F1_VALMERC ,	"@E 999,999,999.99")		,oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+1600, Transform(nMinimo		 ,	"@E 999,999,999.99")		,oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+1830, Transform(PER->FE_DEDUC	 ,	"@E 999,999,999.99")		,oFont8 )			
			olReport:Say( olReport:Row(), olReport:Col()+2050, Transform(PER->FE_VALBASE ,	"@E 999,999,999.99")		,oFont8 )
			olReport:Say( olReport:Row(), olReport:Col()+2320, Transform(cIDImposto      ,  "@!"			   )		,oFont8 )			
			olReport:Say( olReport:Row(), olReport:Col()+2530, Transform(PER->FE_ALIQ	 ,	"@E 999.99")		,oFont8 )//%
			olReport:Say( olReport:Row(), olReport:Col()+2720, Transform(PER->FE_RETENC	 ,	"@E 999,999,999.99")		,oFont8 )//MONTO RETENIDO	     

			// Ajusta os totalizadores
			If PER->FE_ESPECIE $ "NF |NDP"
				aTotais[1] += PER->F1_VALBRUT
				aTotais[2] += PER->FE_VALBASE
				aTotais[3] += PER->FE_RETENC
			ElseIf AllTrim(PER->FE_ESPECIE) $ "NCP" 
				If aTotais[1] > 0.00
					aTotais[1] -= PER->F1_VALBRUT
					aTotais[2] -= PER->FE_VALBASE
					aTotais[3] -= PER->FE_RETENC
				Else
					aTotais[1] += PER->F1_VALBRUT
					aTotais[2] += PER->FE_VALBASE
					aTotais[3] += PER->FE_RETENC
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
Local aVert		:= {340, 630, 910, 1180, 1410, 2590, 2860, 3220, 3470, 3770, 4070, 4250, 4540}
Local oFont9 		:= TFont():New( "Courier New",, -09 )
Local oFont10 		:= TFont():New( "Courier New",, -10 )   
Local sAgente     := ""
                                           
olReport:Say( olReport:Row()	, olReport:Col()+1950, STR0002			, oFont10 )	// "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA "
olReport:Line(olReport:Row()+30	, olReport:Col()+1950, olReport:Row()+30, olReport:Col()+2750)  
olReport:SkipLine( 1 )
                                                           
//Primeiro Box (Esquerda)
olReport:Box(olReport:Row()+080, olReport:Col(), olReport:Row()+140, olReport:Col()+1910 )
olReport:Box(olReport:Row()+140, olReport:Col(), olReport:Row()+400, olReport:Col()+1910 )

//Segundo Box (Direita)
olReport:Box(olReport:Row()+080, olReport:Col()+2790, olReport:Row()+140, olReport:Col()+4750 )
olReport:Box(olReport:Row()+140, olReport:Col()+2790, olReport:Row()+400, olReport:Col()+4750 )			

//Terceiro Box (Abaixo)
olReport:Box(olReport:Row()+540, olReport:Col()+001, olReport:Row()+670, olReport:Col()+4750 )
FR085Prnt( olReport, aVert )	// Imprime as linhas verticais e passa para proxima linha
olReport :SkipLine( 1 )      

//Impressão dos dados do cabecalho do 1o. box à esquerda e 2o. box a direita.
olReport:Say( olReport:Row()+070, olReport:Col()+0010, STR0003 												   			,	oFont10 )	// " DATOS DEL AGENTE DE RETENCION"
olReport:Say( olReport:Row()+070, olReport:Col()+2800, STR0004															,	oFont10 )	// " DATOS DEL BENEFICIARIO       "

olReport:Say( olReport:Row()+120, olReport:Col()+0010, STR0005   														,	oFont9 )	// " NOMBRE O RAZON SOCIAL:"
olReport:Say( olReport:Row()+120, olReport:Col()+0440, Iif(Empty(SM0->M0_NOMECOM) 	," ", PadR(SM0->M0_NOMECOM, 40)) 	,	oFont9 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+120, olReport:Col()+2800, STR0005															,	oFont9 )	// " NOMBRE O RAZON SOCIAL:"
olReport:Say( olReport:Row()+120, olReport:Col()+3230, Iif(Empty(PER->A2_NOME) 		," ", PadR(PER->A2_NOME, 40))		,	oFont9 )	// XXXXXXXXXXXXXXX

olReport:Say( olReport:Row()+170, olReport:Col()+0010, STR0006   														,	oFont9 )	// " NUMERO DE R.I.F.:"
olReport:Say( olReport:Row()+170, olReport:Col()+0440, Iif(Empty(SM0->M0_CGC) 		," ", PadR(SM0->M0_CGC, 14)) 		,	oFont9 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+170, olReport:Col()+2800, STR0006 											   				,	oFont9 )	// " NUMERO DE R.I.F.:"
olReport:Say( olReport:Row()+170, olReport:Col()+3230, Iif(Empty(PER->A2_CGC) 		," ", PadR(PER->A2_CGC, 14))		,	oFont9 )	// XXXXXXXXXXXXXXX

olReport:Say( olReport:Row()+220, olReport:Col()+0010, STR0007   														,	oFont9 )	// " DIRECCION:"
olReport:Say( olReport:Row()+220, olReport:Col()+0440, Iif(Empty(SM0->M0_ESTCOB) 	," ", PadR(SM0->M0_ESTCOB, 20)) 	,	oFont9 )	// XXXXXXXXXXXXXXX
olReport:Say( olReport:Row()+220, olReport:Col()+2800, STR0007															,	oFont9 )	// " DIRECCION:"
olReport:Say( olReport:Row()+220, olReport:Col()+3230, Iif(Empty(PER->A2_ESTADO) 	," ", PadR(PER->A2_ESTADO, 20))		,	oFont9 )	// XXXXXXXXXXXXXXX

olReport:Say( olReport:Row()+320, olReport:Col()+0010, STR0008 															,	oFont9 )	// " TIPO AGENTE:           Persona Juridica "

Do Case     
		Case  PER->A2_TIPO 	== "1"
			sAgente 		:= STR0009 // "Persona Natural Residente"
		Case  PER->A2_TIPO 	== "2"
			sAgente 		:= STR0010 // "Persona Natural No Residente"
		Case  PER->A2_TIPO 	== "3"
			sAgente 		:= STR0011 // "Persona Juridica Domiciliada"
		Case  PER->A2_TIPO 	== "4"
			sAgente 		:= STR0012 // "Persona Juridica no Domiciliada" 
EnDCase        
olReport:Say( olReport:Row()+320, olReport:Col()+2800, STR0013,	oFont9 )   // "TIPO AGENTE: "   
olReport:Say( olReport:Row()+320, olReport:Col()+3230, PadR( sAgente, 40 ),	oFont9 )	// XXXXXXXXXXXXXXX
                                                     
//Impressão da 1a. linha do título
olReport:Say( olReport:Row()+530, olReport:Col()+3530, "Cantidad"	, oFont9 )   //"Cantidad "						

//Impressão da 2a. linha do título
olReport:Say( olReport:Row()+560, olReport:Col()+0010, "Fecha"		, oFont9 )   //"Data de"
olReport:Say( olReport:Row()+560, olReport:Col()+0350, "Fecha de"	, oFont9 )   //"Data de"
olReport:Say( olReport:Row()+560, olReport:Col()+0640, "Numero de"	, oFont9 )   //"Numero de"
olReport:Say( olReport:Row()+560, olReport:Col()+0920, "Nº Ctrol."	, oFont9 )   //"Nº Ctrol."
olReport:Say( olReport:Row()+560, olReport:Col()+2600, "Documento"	, oFont9 )   //"Documento"
olReport:Say( olReport:Row()+560, olReport:Col()+2980, "Monto"		, oFont9 )   //"Valor"    
olReport:Say( olReport:Row()+560, olReport:Col()+3250, "Cantidad"	, oFont9 )   //"Quantidade"    
olReport:Say( olReport:Row()+560, olReport:Col()+3530, "Objeto de"	, oFont9 )   //"Objeto de"
olReport:Say( olReport:Row()+560, olReport:Col()+4350, "Monto"		, oFont9 )   //"Monto"

//Impressão da 3a. linha do título
olReport:Say( olReport:Row()+590, olReport:Col()+0010, "Contabilidad" , oFont9 )   //"Contabilização"
olReport:Say( olReport:Row()+590, olReport:Col()+0350, "Factura"	  , oFont9 )   //"Nota Fiscal"
olReport:Say( olReport:Row()+590, olReport:Col()+0640, "Factura"	  , oFont9 )   //"Nota Fiscal"
olReport:Say( olReport:Row()+590, olReport:Col()+0920, "Factura"	  , oFont9 )   //"Fatura"
olReport:Say( olReport:Row()+590, olReport:Col()+1190, "Comp.Interno" , oFont9 )   //"Comp. Interno"
olReport:Say( olReport:Row()+590, olReport:Col()+1420, "Descripción"  , oFont9 )   //"Descrição"
olReport:Say( olReport:Row()+590, olReport:Col()+2600, "Afectado"	  , oFont9 )   //"Afetado"
olReport:Say( olReport:Row()+590, olReport:Col()+2980, "Pagado"		  , oFont9 )   //"Pago"   
olReport:Say( olReport:Row()+590, olReport:Col()+3250, "Compra"		  , oFont9 )   //"Compra" 
olReport:Say( olReport:Row()+590, olReport:Col()+3530, "Retención"	  , oFont9 )   //"Retenção"
olReport:Say( olReport:Row()+590, olReport:Col()+3850, "ID Impuesto"  , oFont9 )   //"ID Imposto"
olReport:Say( olReport:Row()+590, olReport:Col()+4150, "%"			  , oFont9 )   //"%"
olReport:Say( olReport:Row()+590, olReport:Col()+4350, "Retenido"	  , oFont9 )   //"Retido"
olReport:Say( olReport:Row()+590, olReport:Col()+4580, "Subtraendo"	  , oFont9 )   //"Sustraido"
olReport:SkipLine( 22 )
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
Local oFont8 		:= TFont():New( "Courier New",, -08 )

nCol := olReport:Col() + 10
olReport:SkipLine( 1 )

// Segunda linha
olReport:Say( olReport:Row(), nColPix + 2740	 , STR0036									,	oFont8 ) // "Totais"
olReport:Say( olReport:Row(), olReport:Col()+2980, Transform(aTotais[1],"@E 999,999,999.99"),	oFont8 ) //
olReport:Say( olReport:Row(), olReport:Col()+3250, Transform(aTotais[2],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row(), olReport:Col()+3530, Transform(aTotais[3],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row(), olReport:Col()+4320, Transform(aTotais[4],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row(), olReport:Col()+4540, Transform(aTotais[5],"@E 999,999,999.99"),	oFont8 )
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
Local nLinPix	:= 670

For nInc := 1 To Len( aCol )
	olReport:Box( olReport:Row()+540, aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
Next

Return 

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R085PgDesc ³ Autor ³ Jose Lucas           ³ Data | 24/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retornar a descricao do conceito de retencao.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := R085PgDesc( ExpC2 )				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 = Codigo do Conceito.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R085PgDesc(cConceito)
Local aSavArea := GetArea()
Local cDescricao := STR0039	//"Atenção: Conceito não cadastrado na tabela CCR-Conceitos."

CCR->(dbSetOrder(1))
If CCR->(dbSeek(xFilial("CCR")+cConceito))
	cDescricao := CCR->CCR_DESCR  
EndIf	                        
RestArea(aSavArea)
Return cDescricao

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R085IDImpos ³ Autor ³ Jose Lucas          ³ Data | 24/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retornar a descricao do ID do Imposto.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := R085IDImpos( ExpC2 )			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 = Codigo do Conceito.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R085IDImpos(cConceito)
Local aSavArea   := GetArea()
Local cIDImposto := "CPJD11"

CCR->(dbSetOrder(1))
If CCR->(dbSeek(xFilial("CCR")+cConceito))
	If CCR->(FieldPos("FE_IDIMPOS")) > 0
		cIDImposto := CCR->CCR_IDIMPOS
	EndIf	 
EndIf	                        
RestArea(aSavArea)
Return cIDImposto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R085PgNC  ºAutor  ³Jose Lucas         º Data ³  10/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retornar o numero da NF Original quando documento for NCP  º±±
±±º          ³ ou NDP (Nota de Credito oU Debito de Proveedor).           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR085V                                                   º±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 ºAutor  ³Jose Lucas         º Data ³  06/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste das Perguntas no SX1                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR085V                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)
LOCAL aSavArea := GetArea()
                                     	
cPerg := cPerg + Space(10-Len(cPerg))
               
If AllTrim(cPerg) == "FI085VF"
	If ! SX1->(dbSeek(cPerg+"01"))
		PutSx1( cPerg,'01','Formato?       ','Modelo ?      ','Formate  ?'       ,'mv_ch5','N',01,0,0,'C','','   ','','','mv_par05','A3','A3','A3','','A4','A4','A4','','','','','','','','','','','','','')
	EndIf
	PutSX1Help("P."+RTrim(cPerg)+"01.",{"Selecione o formato de impressao "	,""                             },{" "},{"Seleccione el modelo para imprimir"     ,""						 },.T.)
Else
	// 01-X1_GRUPO,02-X1_ORDEM,03-X1_PERGUNT,04-X1_PERSPA,05-X1_PERENG,06-X1_VARIAVL,07-X1_TIPO,08-X1_TAMANHO,09-X1_DECIMAL,10-X1_PRESEL,11-X1_GSC,12-X1_VALID,13-X1_F3
	// 14-X1_GRPSXG,15-X1_PYME,16-X1_VAR01,17-X1_DEF01,18-X1_DEFSPA1,19-X1_DEFENG1,20-X1_CNT01,21-X1_DEF02,22-X1_DEFSPA2,
	// 23-X1_DEFENG2,24-X1_DEF03,25-X1_DEFSPA3,26-X1_DEFENG3,27-X1_DEF04,28-X1_DEFSPA4,29-X1_DEFENG4,30-X1_DEF05,31-X1_DEFSPA5,
	// 32-X1_DEFENG5,33-HelpPor,34-HelpSpa,35-HelpEng,36-X1_HELP                   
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
	If ! SX1->(dbSeek(cPerg+"01"))
		//       01    02        03              04              05                 06    07  080910 11  12  13    14 15    16      17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36
		PutSx1( cPerg,'01','Da Emissão?'    ,'De Emisión?   ','From Date?'       ,'mv_ch1','D',08,0,0,'G','','   ','','','mv_par01','','','','','','','','','','','','','','','','','','','','')
	EndIf	
	If ! SX1->(dbSeek(cPerg+"02"))
		PutSx1( cPerg,'02','Até Emissão?'   ,'Até Emisión?  ','To Date?'         ,'mv_ch2','D',08,0,0,'G','','   ','','','mv_par02','','','','','','','','','','','','','','','','','','','','')
	EndIf
	If ! SX1->(dbSeek(cPerg+"03"))
		PutSx1( cPerg,'03','Do Fornecedor?' ,'Del Proveedor?','From Supplier?'   ,'mv_ch3','C',06,0,0,'G','','SA2','','','mv_par03','','','','','','','','','','','','','','','','','','','','')
	EndIf
	If ! SX1->(dbSeek(cPerg+"04"))
		PutSx1( cPerg,'04','Até Fornecedor?','Al Proveedor? ','To Supplier?'     ,'mv_ch4','C',06,0,0,'G','','SA2','','','mv_par04','','','','','','','','','','','','','','','','','','','','')
	EndIf 
	PutSX1Help("P."+RTrim(cPerg)+"01.",{"Define a data de emissão inicial ","para impressão do Certificado"},{" "},{"Define la fecha de emisión inicial para","imprimir el Comprobante" },.T.)
	PutSX1Help("P."+RTrim(cPerg)+"02.",{"Define a data de emissão final "  ,"para impressão do Certficado" },{" "},{"Define la fecha de emisión final para " ,"imprimir el Comprobante" },.T.)
	PutSX1Help("P."+RTrim(cPerg)+"03.",{"Define o fornecedor inicial "		,"para impressão do Certificado"},{" "},{"Define el proveedor inicial para "      ,"imprimir el comprobante" },.T.)
	PutSX1Help("P."+RTrim(cPerg)+"04.",{"Define o fornecedor final "		,"para impressão do Certificado"},{" "},{"Define el proveedor final para "        ,"imprimir el comprobante" },.T.)
EndIf

RestArea(aSavArea)                                   
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR085A4³ Autor ³ Jose Lucas            ³ Data | 19/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio no formato A4.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR085A4(Expo1,ExpN1,ExpA1).			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FCabR085A4( olReport, nPagina )
//Local aVert		:= {340, 630, 910, 1180, 1410, 2590, 2860, 3220, 3470, 3770, 4070, 4250, 4540}
//Local aVert		:= {340, 630, 910, 1180, 1410, 2590, 2860, 3220, 3470, 3770, 4070, 4250, 4540}
Local oFont9 		:= TFont():New( "Courier New",, -09 )
Local oFont10 		:= TFont():New( "Courier New",, -10 )   
//Local oFont9B 		:= TFont():New( "Courier New",, -09,,.T. )
Local oFont10B 		:= TFont():New( "Courier New",, -10,,.T. )   

olReport:Say( olReport:Row()+ 40, olReport:Col()+2400, "Impreso:", oFont9 )
olReport:Say( olReport:Row()+ 40, olReport:Col()+2600, Transform(dDatabase,"@D"), oFont9 )
olReport:SkipLine( 1 )

olReport:Say( olReport:Row()+ 40, olReport:Col()+2400, "Usuario:", oFont9 )
olReport:Say( olReport:Row()+ 40, olReport:Col()+2600, cUserName, oFont9 )
olReport:SkipLine( 1 )
                                         
olReport:Say( olReport:Row()+ 40, olReport:Col()+1050, "COMPROBANTE DE RETENCIÓN DEL IMPUESTO SOBRE LA RENTA", oFont10B )
olReport:Say( olReport:Row()+ 40, olReport:Col()+2400, "Pg.#", oFont9 )
olReport:Say( olReport:Row()+ 40, olReport:Col()+2600, Transform(nPagina,"@E 9999"), oFont9 )
olReport:Line(olReport:Row()+ 80, olReport:Col()+1050, olReport:Row()+80, olReport:Col()+1985)  //Traço
olReport:SkipLine( 1 )
                                                           
//Primeiro Box (Esquerda)
olReport:Box(olReport:Row()+070, olReport:Col()+100, olReport:Row()+570, olReport:Col()+1520 )

//Segundo Box (Direita)
olReport:Box(olReport:Row()+070, olReport:Col()+1550, olReport:Row()+570, olReport:Col()+2950 )
   
//Impressão dos dados do cabecalho do 1o. box à esquerda e 2o. box a direita.
olReport:Say( olReport:Row()+120, olReport:Col()+0130, "DATOS DEL AGENTE DE RETENCION",	oFont10B )
olReport:Line(olReport:Row()+160, olReport:Col()+0130, olReport:Row()+160, olReport:Col()+0650)  	//Traço

olReport:Say( olReport:Row()+120, olReport:Col()+1580, "DATOS DEL BENEFICIARIO", oFont10B )			
olReport:Line(olReport:Row()+160, olReport:Col()+1580, olReport:Row()+160, olReport:Col()+1980)  	//Traço

olReport:Say( olReport:Row()+210, olReport:Col()+0130, "Nombre o Razón Social",	oFont10B )			
//olReport:Say( olReport:Row()+210, olReport:Col()+0620, "TMF Venezuela, C.A.", oFont10 )
olReport:Say( olReport:Row()+210, olReport:Col()+0620, Iif(Empty(SM0->M0_NOMECOM)," ", PadR(SM0->M0_NOMECOM, 40)), oFont10 )
olReport:Say( olReport:Row()+210, olReport:Col()+1580, "Nombre o Razón Social",	oFont10B )	
//olReport:Say( olReport:Row()+210, olReport:Col()+2050, "CENTRO DE ARCHIVOS AC, C.A.", oFont10 )
olReport:Say( olReport:Row()+210, olReport:Col()+2050, Iif(Empty(PER->A2_NOME)," ", PadR(PER->A2_NOME, 40)), oFont10 )

olReport:Say( olReport:Row()+270, olReport:Col()+0130, "Número de R.I.F./N.I.T.:", oFont10B )
olReport:Say( olReport:Row()+270, olReport:Col()+0620, Iif(Empty(SM0->M0_CGC)," ", PadR(SM0->M0_CGC, 14)), oFont10 )
olReport:Say( olReport:Row()+270, olReport:Col()+1580, "Número de R.I.F./N.I.T.:",	oFont10B )	
olReport:Say( olReport:Row()+270, olReport:Col()+2050, Iif(Empty(PER->A2_CGC)," ", PadR(PER->A2_CGC, 14)), oFont10 )

olReport:Say( olReport:Row()+330, olReport:Col()+0130, "Dirección:", oFont10B )						
olReport:Say( olReport:Row()+330, olReport:Col()+0620, Iif(Empty(Subs(SM0->M0_ENDCOB,1,40))," ", PadR(Subs(SM0->M0_ENDCOB,1,40), 40)), oFont10 )
olReport:Say( olReport:Row()+330, olReport:Col()+1580, "Dirección:", oFont10B )						
olReport:Say( olReport:Row()+330, olReport:Col()+2050, Iif(Empty(Subs(PER->A2_END+" "+PER->A2_NR_END,1,40))," ", PadR(Subs(PER->A2_END+" "+PER->A2_NR_END,1,40), 40)), oFont10 )

olReport:Say( olReport:Row()+370, olReport:Col()+0620, Iif(Empty(Subs(SM0->M0_ENDCOB,41,40))," ", PadR(Subs(SM0->M0_ENDCOB,41,40), 20)), oFont10 )
olReport:Say( olReport:Row()+370, olReport:Col()+2050, Iif(Empty(Subs(PER->A2_END+" "+PER->A2_NR_END,41,40))," ", PadR(Subs(PER->A2_END+" "+PER->A2_NR_END,41,40), 40)), oFont10 )

olReport:Say( olReport:Row()+420, olReport:Col()+0620, Iif(Empty(Subs(SM0->M0_CIDCOB+" "+SM0->M0_ESTCOB,01,40))," ", PadR(Subs(SM0->M0_CIDCOB+" "+SM0->M0_ESTCOB,01,40), 40)), oFont10 )
olReport:Say( olReport:Row()+420, olReport:Col()+2050, Iif(Empty(Subs(PER->A2_MUN+" "+PER->A2_ESTADO,01,40))," ", PadR(Subs(PER->A2_MUN+" "+PER->A2_ESTADO,01,40), 40)), oFont10 )

olReport:Say( olReport:Row()+460, olReport:Col()+0130, "Teléfono:",	oFont10B )
olReport:Say( olReport:Row()+460, olReport:Col()+0620, Iif(Empty(SM0->M0_TEL) 	," ", Transform(SM0->M0_TEL,"@R (999) 999-9999")), oFont10 )	

olReport:Say( olReport:Row()+510, olReport:Col()+0130, "Ejercicio Físcal del:",	oFont10B )
olReport:Say( olReport:Row()+510, olReport:Col()+0620, DTOC(mv_par01) + " al " + DTOC(mv_par02), oFont10 )
olReport:Say( olReport:Row()+510, olReport:Col()+1580, "Teléfono:",	oFont10B )
olReport:Say( olReport:Row()+510, olReport:Col()+2050, Iif(Empty(PER->A2_TEL) 	," ", Transform(PER->A2_TEL,"@R (999) 999-9999")), oFont10 )	

//Terceiro Box (Abaixo)
olReport:Box(olReport:Row()+600, olReport:Col()+100, olReport:Row()+730, olReport:Col()+2950 )
olReport :SkipLine( 1 )  
                                                    
//Impressão da 2a. linha do título
olReport:Say( olReport:Row()+590, olReport:Col()+0160, "Fecha"		, oFont9 )   //"Data de"
olReport:Say( olReport:Row()+590, olReport:Col()+1230, "Cantidad"	, oFont9 )   //"Quantidade"    
olReport:Say( olReport:Row()+590, olReport:Col()+2050, "Cantidad objeto"	, oFont9 )   //" Quantidade objeto"

//Impressão da 3a. linha do título
olReport:Say( olReport:Row()+650, olReport:Col()+0120, "Documento"    , oFont9 )   //"Documento"
olReport:Say( olReport:Row()+650, olReport:Col()+0330, "Nro. Documento", oFont9 )   //"Nro Documento"
olReport:Say( olReport:Row()+650, olReport:Col()+0580, "Comp.Interno" , oFont9 )   //"Comp. Interno"
olReport:Say( olReport:Row()+650, olReport:Col()+0850, "Documento Afectado"	  , oFont9 )   //"Documento Afetado"
olReport:Say( olReport:Row()+650, olReport:Col()+1230, "Compra"		  , oFont9 )   //"Compra" 
olReport:Say( olReport:Row()+650, olReport:Col()+1480, "Base"	  	  , oFont9 )   //"Base"
olReport:Say( olReport:Row()+650, olReport:Col()+1670, "Minimo"	  	  , oFont9 )   //"Base"
olReport:Say( olReport:Row()+650, olReport:Col()+1850, "Subtraendo"	  , oFont9 )   //"Sustraido"
olReport:Say( olReport:Row()+650, olReport:Col()+2050, "de Retención" , oFont9 )   //"de Retencion"
olReport:Say( olReport:Row()+650, olReport:Col()+2320, "ID Impuesto"  , oFont9 )   //"ID Imposto"
olReport:Say( olReport:Row()+650, olReport:Col()+2570, "%"			  , oFont9 )   //"%"
olReport:Say( olReport:Row()+650, olReport:Col()+2680, "Monto Retenido"	  , oFont9 )   //"Monto Retido"
olReport:SkipLine( 25 )
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FTotR085A4  ³ Autor ³ Jose Lucas         ³ Data | 19/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir linhas de totais do relatorio no formato A4.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTotR085A4(Expo1,ExpN1,ExpA1)			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto tReport                                     ³±±
±±³          ³ ExpN1 = Posição da coluna de impressão                     ³±±
±±³          ³ ExpA1 = Array TOTAIS DAS COLUNAS                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTotR085A4( olReport, nCol, aTotais )
//Local nColPix		:= olReport:Col() + 10
Local oFont8 		:= TFont():New( "Courier New",, -08 )
Local oFont10B 		:= TFont():New( "Courier New",, -10,,.T. )

nCol := olReport:Col() + 10
olReport:SkipLine( 1 )

// Segunda linha
olReport:Line(olReport:Row(), olReport:Col()+0850, olReport:Row(), olReport:Col()+2950)  	//Traço
olReport:Say( olReport:Row()+10, olReport:Col()+0850, "Totales:", oFont10B ) // "Totais"
olReport:Say( olReport:Row()+10, olReport:Col()+1180, Transform(aTotais[1],"@E 999,999,999.99"),	oFont8 ) 	
olReport:Say( olReport:Row()+10, olReport:Col()+2050, Transform(aTotais[2],"@E 999,999,999.99"),	oFont8 )
olReport:Say( olReport:Row()+10, olReport:Col()+2720, Transform(aTotais[3],"@E 999,999,999.99"),	oFont8 )
olReport:SkipLine( 1 ) 

// Inicia os totalizadores
aTotais[1] := 0
aTotais[2] := 0
aTotais[3] := 0

Return
