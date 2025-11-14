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
      
AjSX1R122()                      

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
//Local aColFin       := {STR0002,""		,""		,""		,STR0014,"DOCUMENTO SUSTENTACION",STR0015,""		,""		,""		,""}//Primeira linha do cabeçalho
Local aColFin       := {STR0002,""		,""		,""		,STR0014,"DOCUMENTO SUSTENTACION","",""		,""		,""		,""}//Primeira linha do cabeçalho
//Local aColFin2      := {STR0010,STR0011	,STR0012,STR0032,STR0026," TD |   NUMERO   |  FECHA ",STR0024,STR0025,STR0026,STR0027,STR0028}//Segunda linha do cabeçalho
Local aColFin2      := {STR0010,STR0011	,STR0012,STR0032,STR0026," TD |     NUMERO  ","FECHA",STR0025,STR0026,STR0027,STR0028}//Segunda linha do cabeçalho
//Local aColFin3      := {STR0017,STR0018	,""		,STR0018,STR0023,"",STR0037,""		,""		,""		,""}//Terceira linha do cabeçalho 
Local aColFin3      := {STR0017,STR0018	,""		,STR0018,STR0023,"","",""		,""		,""		,""}//Terceira linha do cabeçalho 
					  
// Deve obedecer a ordem das colunas do relatorio, caso não tenha campo na Query, identificar a primeira letra com "n - numerico, c - caracter"
//Local aEquivale 	:= { "E5_NODIA", "E5_DATA", "E5_TIPO","E5_HISTOR", "E5_BENEF","E5_TIPSERDOC", "E5_NUMERO","CT2_CREDIT","CT1_DESC01","E5_VALOR","EK_VALOR","EK_NUM","EK_PREFIXO","EL_NUMERO" ,"EL_PREFIXO","EL_VALOR","EL_NODIA","CT2_DEBITO"}
Local aEquivale 	:= { "E5_NODIA", "E5_DATA", "E5_TIPO","E5_HISTOR", "E5_BENEF","E5_TIPSERDOC", "E12_FECHA","CT2_CREDIT","CT1_DESC01","E5_VALOR","EK_VALOR","EK_NUM","EK_PREFIXO","EL_NUMERO" ,"EL_PREFIXO","EL_VALOR","EL_NODIA","CT2_DEBITO"}
                                              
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
Local cNoDia  		:= ""
Local cRecPag 		:= ""

Local lNext			:= .T.
Local lPageBreak	:= .F.
Local _cRecPagBan   := "SE5" 
Local cTipSerDoc    := ""   
Local _cFechaTit      :=""

//Variables para geenrar archivo
Local nHdl    := 0
Local cLin    := ""
Local cAux    := ""
Local cSep    := "|"
Local lAdu    := .F.
Local cDir   := ""
Local clSerie := ""
Local clTpDoc := ""
Local dlEmis  := CTOD("  /  /  ")
Local cArq    := ""
Local nCont   :=0
Local nInd   :=0

cArq += "CAJA_BANCOS_"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq += "_"                            // Fixo  'LE'
cArq +=  AllTrim(Str(Year(MV_PAR03)))   // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR03),2))  // Mes
cArq += ".TXT" // Extensao

FOR nCont:=LEN(ALLTRIM(MV_PAR08)) TO 1 STEP -1
   IF SUBSTR(MV_PAR08,nCont,1)=='\' 
      cDir:=Substr(MV_PAR08,1,nCont)
      EXIT
   ENDIF   

NEXT 

nHdl := fCreate(cDir+cArq)

If nHdl <= 0
	ApMsgStop("Ocurrio un error al generar el archivo.")
Endif
                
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
cSql001 +=  " SE5.E5_ORDREC,SE5.E5_DOCUMEN, " 
cSql001 +=  "SEK.EK_NUM,SEK.EK_PREFIXO,SEK.EK_VALOR,SEK.EK_FORNECE,SEK.EK_LOJA,SEK.EK_NODIA,SEK.EK_TIPO,SEK.EK_TIPODOC,SEK.EK_PARCELA,SEK.EK_SEQ,SEK.R_E_C_N_O_ EK_RECNO,  " 
cSql001 +=  "SEL.EL_NUMERO,SEL.EL_PREFIXO,EL_VALOR,EL_NODIA,SEL.EL_TIPO,SEL.EL_TIPODOC,SEL.EL_PARCELA,SEL.R_E_C_N_O_ EL_RECNO  " 
cSql001 +=	" FROM " 
cSql001 +=  RetSqlName("SE5") + " SE5 "
//cSql001	+=  RetSqlName("SA6") + " SA6 "
cSql001 +=	"LEFT OUTER JOIN SEK010 SEK ON SE5.E5_ORDREC = SEK.EK_ORDPAGO  AND SEK.EK_BANCO = ''  AND E5_RECPAG = 'P' AND SEK.D_E_L_E_T_=''  AND NOT (SEK.EK_TIPO IN ('NCP')) " 
cSql001 +=	" LEFT OUTER JOIN SEL010 SEL ON SE5.E5_ORDREC = SEL.EL_RECIBO AND SEL.EL_BANCO = ''  AND E5_RECPAG = 'R' AND SEL.D_E_L_E_T_='' AND NOT (SEL.EL_TIPO IN ('NCC')) " 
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
cSql001 += " SE5.D_E_L_E_T_='' "		        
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
TCSetField( "PER", "EL_VALOR"	,	"N",TamSX3( "EL_VALOR" )[1], TamSX3( "EL_VALOR" )[2] )
TCSetField( "PER", "EK_VALOR"	,	"N", TamSX3( "EK_VALOR" )[1], TamSX3( "EK_VALOR" )[2] )

DbSelectArea( "PER" )                                   
PER->( DbGoTop() )  
//dbSelectArea("SA6") 
//dbSetOrder(1)
//If SA6->(dbSeek(xFilial("SA6")+PER->E5_BANCO+PER->E5_AGENCIA+PER->E5_CONTA,.T.))
//_cContaBan := SA6->A6_CONTA

//EndIf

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
		olReport:Box(360,10,360,3400)
		FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000,3300} )   //imprime las lineas verticales y horizontales
		olReport:Say(360,610,STR0035,oFont)

		nSalIni := xMoeda(SldBco(PER->E5_BANCO,PER->E5_AGENCIA,PER->E5_CONTA,MV_PAR03,1),VAL(PER->E5_MOEDA),MV_PAR07)    //saldo inicial del banco   
		olReport:Say(360,IIf(nSalIni > 0,2710,3010),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
		
		olReport:SkipLine( 1 )
		olReport:Box(390,10,390,3400)
		lNext := .F.
	EndIf

	cBanMov := PER->E5_BANCO
	cConMov := PER->E5_CONTA
	cAgeMov := PER->E5_AGENCIA
	
	If IsCaixaLoja(cBanMov) .or. IsCxFin(cBanMov, cAgeMov, cConMov)     // Verifica se movimento do caixa.
		 PER->(DbSkip())
	Endif

	cNomCon    := ""
	cContCtb   := PADR("",TamSX3("CT1_CONTA")[1])
	cNoDia     := PER->E5_NODIA 
	_cFechaTit := DtoC(PER->E5_DATA)
	cTipSerDoc := IIF (RTRIM(PER->E5_NUMERO) <>"" ,PER->E5_NUMERO,PER->E5_DOCUMEN)
		   
	_cRecPagBan := IIf (RTRIM(PER->E5_ORDREC) <>"" .AND. RTRIM(PER->E5_RECPAG) = "R","SEL",IIF(RTRIM(PER->E5_ORDREC) <>"" .AND. RTRIM(PER->E5_RECPAG) = "P","SEK","SE5"))
		   
				If _cRecPagBan	= "SEK"
				  _cFechaTit := DtoC(POSICIONE("SE2",1,xFilial("SE2")+PER->EK_PREFIXO+PER->EK_NUM+PER->EK_PARCELA+PER->EK_TIPO+PER->EK_FORNECE+PER->EK_LOJA,"E2_EMISSAO"))
				   
				   _cFechaTit :=  iif(alltrim(_cFechaTit)<>"/  /",_cFechaTit,DtoC(PER->E5_DATA) )
				   cTipSerDoc := PER->EK_TIPO + "|" + PER->EK_PREFIXO+"-"+ IIF(RTRIM(PER->EK_NUM)  <>"",PER->EK_NUM,PER->E5_NUMERO)
				   
					DbSelectArea("SEK")
					DbSetOrder(1)
					iF DbSeek(xFilial("SEK")+ PER->E5_ORDREC +PER->EK_TIPODOC + PER->EK_PREFIXO +PER->EK_NUM+PER->EK_PARCELA+PER->EK_TIPO+PER->EK_SEQ) //xFilial("SEK")+ PER->E5_ORDREC +PER->EK_TIPODOC + PER->EK_PREFIXO +PER->EK_NUM+PER->EK_PARCELA+PER->EK_TIPO+PER->EK_SEQ
						If RTRIM(SEK->EK_NODIA) <>"" .or. rtrim(cNoDia)<>""
								cNoDia :=iif(rtrim(cNoDia)<>"",cNoDia,SEK->EK_NODIA) 
						
						   		
						    If CV3->(DbSeek(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->EK_RECNO)),TamSX3("CV3_RECORI")[1]))) 
     							
								while RTRIM(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->EK_RECNO)),TamSX3("CV3_RECORI")[1])) == RTRIM(CV3->CV3_FILIAL + CV3->CV3_TABORI + CV3->CV3_RECORI)
								 
									If PER->E5_RECPAG == "P" .AND. RTRIM(CV3->CV3_DEBITO) <> ""
									 cContCtb := CV3->CV3_DEBITO   
									 
									 exit 
									ElseIf  PER->E5_RECPAG == "R" .AND. RTRIM(CV3->CV3_CREDIT) <> ""
									 cContCtb := CV3->CV3_CREDIT
									 exit
			EndIf
								  CV3->(dbskip())
								EndDo
							Else									
										
										DbSelectArea("CT2")
												DbSetOrder(16)
												If CT2->(dbSeek(xFilial("CT2")+ cNoDia))
												   While xFilial("CT2")+ cNoDia == CT2->CT2_FILIAL + CT2->CT2_NODIA
														//If rtrim(CT2->CT2_DEBITO) <>"" .and. RTRIM(CT2->CT2_KEY) == RTRIM(xFilial("SEK")+ PER->E5_ORDREC +PER->EK_TIPODOC + PER->EK_PREFIXO +PER->EK_NUM+PER->EK_PARCELA+PER->EK_TIPO)
														If RTRIM(CT2->CT2_KEY) == RTRIM(xFilial("SEK")+ PER->E5_ORDREC +PER->EK_TIPODOC + PER->EK_PREFIXO +PER->EK_NUM+PER->EK_PARCELA+PER->EK_TIPO)
														 IF(RTRIM(CT2->CT2_DEBITO)<>"")
														   cContCtb := CT2->CT2_DEBITO
														   Exit 
		EndIf
	Endif
												      CT2->(dbskip())	                      
													EndDo
													
												EndIf										
							    
							EndIf
						Else
								cSql002	:=  "SELECT CT2.CT2_DATA,CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2.CT2_VALOR, "
								cSql002	+=  "SEK.EK_YARQTXT,SEK.EK_NUM,SEK.EK_ORDPAGO,CT2_AT01DB,CT2_AT02DB,CT2_NODIA "
								cSql002	+= "FROM "  + RetSqlName("CV3") + " CV3  "
								cSql002	+= " INNER JOIN "  + RetSqlName("SEK") + " SEK  ON SEK.R_E_C_N_O_= CV3.CV3_RECORI "
								cSql002	+= " INNER JOIN "  + RetSqlName("CT2") + " CT2   ON CT2.R_E_C_N_O_= CV3.CV3_RECDES "
								cSql002	+= " WHERE CV3.CV3_TABORI = 'SEK' "
								cSql002	+= " AND  EK_ORDPAGO='" +PER->E5_ORDREC+ "' "
								cSql002	+= " AND  EK_NUM ='" +PER->EK_NUM+ "' AND EK_PREFIXO = '" +PER->EK_PREFIXO+"' "
								cSql002	+= " AND SEK.D_E_L_E_T_ <> '*' "
								cSql002	+= " AND CT2.D_E_L_E_T_ <> '*' "
								
								cSql002 := ChangeQuery( cSql002  )
								
								If Select("PER2") > 1
									PER2->( DbCLoseArea() )
								Endif    
                                                                           
			
								dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql002 ), "PER2",.T.,.T.)                          


								DbSelectArea( "PER2" )  								
								While PER2->(!Eof())                                                       
									cNoDia :=PER2->CT2_NODIA 
									If PER->E5_RECPAG == "P" .AND. RTRIM(PER2->CT2_DEBITO) <> ""
									 cContCtb := PER2->CT2_DEBITO   
									 
									 //exit 
									ElseIf  PER->E5_RECPAG == "R" .AND. RTRIM(PER2->CT2_CREDIT) <> ""
									 cContCtb := PER2->CT2_CREDIT
									 //exit
									EndIf				 								         
								
								 PER2->(dbskip())
								EndDo      				
							PER2->( DbCLoseArea() )
						EndIF
					
					
					EndIF
							
                ElseIf _cRecPagBan	= "SEL"

					DbSelectArea("SEL")
					DbSetOrder(1)
					If DbSeek(xFilial("SEL")+PER->E5_ORDREC+PER->EL_TIPODOC+PER->EL_PREFIXO+PER->EL_NUMERO+PER->EL_PARCELA+PER->EL_TIPO)

				  	_cFechaTit := DtoC(POSICIONE("SE1",1,xFilial("SE1")+PER->EL_PREFIXO+PER->EL_NUMERO+PER->EL_PARCELA+PER->EL_TIPO,"E1_EMISSAO") )
					cTipSerDoc := PER->EL_TIPO + "|" + PER->EL_PREFIXO+"-"+ PER->EL_NUMERO


							If RTRIM(SEL->EL_NODIA) <>"" .or. rtrim(cNoDia)<>"" 
								cNoDia :=iif(rtrim(cNoDia)<>"",cNoDia,SEL->EL_NODIA)

								If CV3->(DbSeek(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->EL_RECNO)),TamSX3("CV3_RECORI")[1])))
									while RTRIM(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->EL_RECNO)),TamSX3("CV3_RECORI")[1])) == RTRIM(CV3->CV3_FILIAL + CV3->CV3_TABORI + CV3->CV3_RECORI)
									
										If PER->E5_RECPAG == "P" .AND. RTRIM(CV3->CV3_DEBITO) <> ""
										 cContCtb := CV3->CV3_DEBITO 
										 exit 
										ElseIf  PER->E5_RECPAG == "R" .AND. RTRIM(CV3->CV3_CREDIT) <> ""
										 cContCtb := CV3->CV3_CREDIT
										 exit
										EndIf							
									  CV3->(dbskip())
									EndDo
								Else									
	
									DbSelectArea("CT2")
									DbSetOrder(16)
									If CT2->(dbSeek(xFilial("CT2")+ cNoDia))
									   While xFilial("CT2")+ cNoDia == CT2->CT2_FILIAL + CT2->CT2_NODIA
										   //	If rtrim(CT2->CT2_CREDIT) <>"" .AND. RTRIM(CT2->CT2_KEY) == RTRIM(xFilial("SEL")+ PER->E5_ORDREC +PER->EL_TIPODOC + PER->EL_PREFIXO +PER->EL_NUMERO+PER->EL_PARCELA+PER->EL_TIPO)
 											//If  RTRIM(CT2->CT2_KEY) == RTRIM(xFilial("SEL")+ PER->E5_ORDREC +PER->EL_TIPODOC + PER->EL_PREFIXO +PER->EL_NUMERO+PER->EL_PARCELA+PER->EL_TIPO)
											//cContCtb := iif( rtrim(CT2->CT2_CREDIT)<>"",CT2->CT2_CREDIT,CT2->CT2_DEBITO) 
											 If(rtrim(CT2->CT2_CREDIT)<>"") 
											   cContCtb := CT2->CT2_CREDIT
										      Exit
										     EndIF                                   
										    //EndIF
									      CT2->(dbskip())	                      
										EndDo
										
									EndIf		   
						         EndIf
						    EndIf

					EndIf
                Else
			    
			    cTipSerDoc :=  PER->EK_TIPO + "|" + PER->EK_PREFIXO+"-"+ PER->E5_DOCUMEN 
			    
			      If !Empty(cNoDia) 

					DbSelectArea("CT2")
					DbSetOrder(16)

					If CT2->(DbSeek(xFilial("CT2") + cNoDia))
			
						If CV3->(DbSeek(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->R_E_C_N_O_)),TamSX3("CV3_RECORI")[1])))
							while RTRIM(xFilial("CV3") + _cRecPagBan + PadR(AllTrim(Str(PER->R_E_C_N_O_)),TamSX3("CV3_RECORI")[1])) == RTRIM(CV3->CV3_FILIAL + CV3->CV3_TABORI + CV3->CV3_RECORI)
							
								If PER->E5_RECPAG == "P" .AND. RTRIM(CV3->CV3_DEBITO) <> ""
								 cContCtb := CV3->CV3_DEBITO  
								ElseIf  PER->E5_RECPAG == "R" .AND. RTRIM(CV3->CV3_CREDIT) <> ""
								 cContCtb := CV3->CV3_CREDIT
								EndIf							
							  CV3->(dbskip())
							EndDo
						Endif
						
						If RTRIM(cContCtb) == ""
						   While CT2->(!eof()) .AND. xFilial("CT2")+ cNoDia == CT2->CT2_FILIAL + CT2->CT2_NODIA

								If PER->E5_RECPAG == "P" .AND. RTRIM(CT2->CT2_DEBITO) <> ""
								 cContCtb := CT2->CT2_DEBITO  
							     Exit 
								ElseIf  PER->E5_RECPAG == "R" .AND. RTRIM(CT2->CT2_CREDIT) <> ""
								 cContCtb := CT2->CT2_CREDIT
								 Exit 
								EndIf							
      					                                       
					         CT2->(dbskip())	                      
        				   EndDo

						EndIf
				    Endif
						//If Empty(cContCtb) // A variável cContCtb será vazia apenas quando não for encontrado vinculo na CV3 
							//cNoDia   := PER->E5_NODIA 
						//	cRecPag  := PER->E5_RECPAG
						//	cContCtb := SSF122RetOrd (cNoDia, cRecPag)
						//EndIf	
  
				  EndIF				
                EndIf
   //	If !Empty(PER->E5_NODIA)           // si esta contabilizado 

		/* Trativa inclusa para impressão da conta de movimentos contabéis oriundos de ordens de pagamento*/
			If CT1->(dBSeek(xFilial("CT1") + cContCtb))
				cNomCon := Substr(CT1->CT1_DESC01,1,21)
			EndIf		
		

	
	nPosEquiv 	:= PIX_EQUIVALENTE                         
	For nInc := 1 To Len( aEquivale ) - 8
	
		aVert		:= { 5, PIX_INICIAL_VALORES }
		If nInc > 1
			nPosEquiv 	+= PIX_DIF_COLUNA_VALORES
		EndIf		
    	If aEquivale[nInc] == "CT2_CREDIT" //.and. PER->E5_RECPAG == "P" 
			olReport:Say( olReport:Row(), nPosEquiv, cContCtb, oFont )
        cLin +=  cContCtb + cSep
		ElseIf aEquivale[nInc] == "CT2_DEBITO" //.and. PER->E5_RECPAG == "R"
			olReport:Say( olReport:Row(), nPosEquiv, cContCtb, oFont )	
        cLin += cContCtb + cSep 
		ElseIf aEquivale[nInc] == "CT1_DESC01"
			olReport:Say( olReport:Row(), nPosEquiv, cNomCon, oFont )
        cLin += cNomCon + cSep
		ElseiF  aEquivale[nInc] == "E5_TIPSERDOC"
			olReport:Say( olReport:Row(), nPosEquiv, cTipSerDoc, oFont )		
        cLin += cTipSerDoc + cSep 
		ElseiF   aEquivale[nInc] == "E12_FECHA" 
			olReport:Say( olReport:Row(), nPosEquiv, _cFechaTit, oFont )   
        cLin += _cFechaTit + cSep					
		Else
			If ValType( PER->&( aEquivale[nInc] ) ) == "C"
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
					cLin +=  PadC(cTipPer,21) + cSep					
				Else
					If lPageBreak
						lPageBreak := .F.
						olReport:Say( Iif(olReport:Row() = 0, 390, olReport:Row()) , nPosEquiv,Substr( iif(aEquivale[nInc] == "E5_NODIA",Substr( cNoDia,1,21), PER->&( aEquivale[nInc])),1,21), oFont )
					cLin +=  Substr( iif(aEquivale[nInc] == "E5_NODIA",Substr( cNoDia,1,21), PER->&( aEquivale[nInc])),1,21) + cSep										
					ElseiF aEquivale[nInc] == "E5_NODIA" 
						olReport:Say( Iif(olReport:Row() = 0, 330, olReport:Row()) , nPosEquiv,Substr( cNoDia,1,21), oFont ) 
					cLin +=  Substr( cNoDia,1,21) + cSep					
					Else
						olReport:Say( Iif(olReport:Row() = 0, 330, olReport:Row()) , nPosEquiv,Substr( PER->&( aEquivale[nInc] ),1,21), oFont )
					cLin +=  Substr(  PER->&( aEquivale[nInc] ),1,21) + cSep					
					Endif
				Endif
			Endif
			If ValType( PER->&( aEquivale[nInc] ) ) = "N"  		
				If aEquivale[nInc] == "E5_VALOR" .and. nInc < 10 	
					If PER->E5_RECPAG == "R"  		
						  If RTRIM(PER->E5_ORDREC) <> ""
						  	olReport:Say( olReport:Row(), nPosEquiv, Transform(xMoeda(PER->&(aEquivale[nInc+6]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99"), oFont ) 
								nTotDeb 	+= xMoeda(PER->EL_VALOR,VAL(PER->E5_MOEDA),MV_PAR07)
					cLin +=   Transform(xMoeda(PER->&(aEquivale[nInc+6]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99") + cSep	 + " |"													
						 Else
						olReport:Say( olReport:Row(), nPosEquiv, Transform(xMoeda(PER->&(aEquivale[nInc]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99"), oFont ) 
						nTotDeb 	+= xMoeda(PER->E5_VALOR,VAL(PER->E5_MOEDA),MV_PAR07)
					cLin +=   Transform(xMoeda(PER->&(aEquivale[nInc]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99") + cSep + " |"																 
						 EndIf 
					Else
				
					       If RTRIM(PER->E5_ORDREC) <> "" 
							olReport:Say( olReport:Row(), nPosEquiv + PIX_DIF_COLUNA_VALORES, Transform(xMoeda(PER->&(aEquivale[nInc+1]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99"), oFont )     
							nTotCre		+= xMoeda(PER->EK_VALOR,VAL(PER->E5_MOEDA),MV_PAR07)
					cLin +=    "|" + Transform(xMoeda(PER->&(aEquivale[nInc+1]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99") + cSep						
					Else
						olReport:Say( olReport:Row(), nPosEquiv + PIX_DIF_COLUNA_VALORES, Transform(xMoeda(PER->&(aEquivale[nInc]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99"), oFont )     
						nTotCre		+= xMoeda(PER->E5_VALOR,VAL(PER->E5_MOEDA),MV_PAR07)
				 	cLin +=   "|" + Transform(xMoeda(PER->&(aEquivale[nInc]),VAL(PER->E5_MOEDA),MV_PAR07), "@E 9999,999,999,999.99") + cSep			
					Endif					   		                                                                                        
				Endif                             
			Endif
			Endif
			If ValType( PER->&( aEquivale[nInc] ) ) == "D"  		
				olReport:Say( Iif(olReport:Row() == 0, 330, olReport:Row()) , nPosEquiv,DToC(PER->&( aEquivale[nInc] )), oFont ) 
			cLin +=    DToC(PER->&( aEquivale[nInc] )) + cSep	  				
			Endif
			
		Endif
	Next
	
	nIniDin	:= 0
	
	For nInc := 1 To Len(aEquivale) -7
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
	                                                         
	cLin += chr(13)+chr(10)
		
	fWrite(nHdl,cLin)
	cLin :=""
	nPag++				// Quantidade de registros por pagina
	nReg++				// Quantidade de registros impressos
	
	//If Empty(MV_PAR01)    
	    
    If PER->E5_BANCO + PER->E5_AGENCIA + PER->E5_CONTA <> cBanMov + cAgeMov + cConMov
		Do case 
		case PER->E5_CONTA <> cConMov 	// total conta
			nTotDeb_A = nTotDeb_A + nTotDeb                           	// acumula no total da Agencia 
			nTotCre_A = nTotCre_A + nTotCre 			                      
			
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)
			FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000,3300} )
			olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
			If nTotDeb > nTotCre
				nSalIni += (nTotDeb - nTotCre)
			Else
				nSalIni -= (nTotCre - nTotDeb)			
			EndIf
			olReport:Say(olReport:Row(),IIf(nSalIni > 0,2710,3010),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
			nSalIni := 0
			olReport:SkipLine( 1 )                                         
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)			
			
			fTotR122(olReport, AllTrim(STR0019)+":", nTotDeb, nTotCre)
			olReport:EndPage() 
			lNext := .T.				
			nPag := 0  
	      nTotDeb := 0
	      nTotCre := 0			
        	// imprime total agencia 
		case PER->E5_AGENCIA <> cAgeMov .and. PER->E5_CONTA <> cConMov      	
			nTotDeb_B = nTotDeb_B + Iif(nTotDeb_A = 0, nTotdeb, nTotDeb_A)
			nTotCre_B = nTotCre_B + Iif(nTotCre_A = 0, nTotCre, nTotCre_A) 				
			
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)
			FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000,3300} )
			olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
			If nTotDeb_A > nTotCre_A
				nSalIni += (nTotDeb_A - nTotCre_A)
			Else
				nSalIni -= (nTotCre_A - nTotDeb_A)			
			EndIf
			olReport:Say(olReport:Row(),IIf(nSalIni > 0,2710,3010),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
			nSalIni := 0
			olReport:SkipLine( 1 )                                         
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)
			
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
			
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)
			FR122Prnt( olReport, {0,5,300,600,1200,1500,1800,2100,2400,2700,3000,3300} )
			olReport:Say(olReport:Row(),610,STR0036 + DtoC(MV_PAR04),oFont)
			If nTotDeb_B > nTotCre_B
				nSalIni += (nTotDeb_B - nTotCre_B)
			Else
				nSalIni -= (nTotCre_B - nTotDeb_B)			
			EndIf
			olReport:Say(olReport:Row(),IIf(nSalIni > 0,2710,3010),Transform(IIf(nSalIni > 0,nSalIni,nSalIni * -1),"@E 9999,999,999,999.99"),oFont)
			nSalIni := 0			
			olReport:SkipLine( 1 )                                         
			olReport:Box(olReport:Row(),10,olReport:Row(),3300)			
			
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
		lPageBreak := .T.
		olReport:EndPage()
		nPag := 0
	EndIf
End //fin del while principal                                                               
fClose(nHdl)
MsgAlert("Archivo Generado Con Exito")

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
Local nColPix		:= olReport:Col()+10
Local aVert			:= { olReport:Col()+ 5 , PIX_INICIAL_VALORES }
Local nIniDin		:= PIX_INICIAL_VALORES					// Pixel redimencionado dinamicamente
Local oFont 		:= TFont():New( "Courier New",, -08 )  
Local oFont12 		:= TFont():New( "Courier New",, -12 )  

Local nLimitrofe	:= 4850
Local nTamPad		:= 0
Local nCharPCol		:= 30							// Quantidade de caracteres por coluna
Local nSelfRow		:= 0
 
nCol := olReport:Col() + 10
                       
 dbSelectArea("SA6") 
dbSetOrder(1)
SA6->(dbSeek(xFilial("SA6")+PER->E5_BANCO+PER->E5_AGENCIA+PER->E5_CONTA,.T.))
olReport:PrintText( STR0038+'"'+STR0001+'"',olReport:Row(),nColPix)  // "FORMATO 1.2: "###"LIBRO CAJA Y BANCOS – DETALLE DE LOS MOVIMIENTOS DE LA CUENTA CORRIENTE"
olReport:SkipLine()
olReport:PrintText( STR0004 + dToC( MV_PAR03 ) + " - " + dToC( MV_PAR04 ) + STR0033 + MV_PAR05 + STR0034 + MV_PAR06,olReport:Row()   ,nColPix) //Periodo
olReport:PrintText( STR0005 + AllTrim( SM0->M0_CGC)											  ,olReport:Row()+35,nColPix) //RUC
olReport:PrintText( STR0006 + " " + AllTrim(SM0->M0_NOMECOM),olReport:Row()+35,nColPix) //APELLIDOS Y NOMBRES, DENOMINACIÓN O RAZÓN SOCIAL:" 
olReport:PrintText( STR0007 + AllTrim( PER->E5_BANCO )+ "/" + AllTrim( PER->E5_AGENCIA ) + " - " + Alltrim(SA6->A6_NOME) ,olReport:Row()+35,nColPix ) //ENTIDAD FINANCIERA: "
olReport:PrintText( STR0008 + " " + Alltrim(PER->E5_CONTA),olReport:Row()+35,nColPix ) //CÓDIGO DE LA CUENTA CORRIENTE: "
olReport:PrintText("MONEDA DEL IMPORTE: " + Alltrim(STR(MV_PAR07)),olReport:Row()+35,nColPix )  
                                                                          
olReport:SkipLine( 2 )

// Primeira linha
nTamPad	:= Len( aColFin ) * nCharPCol       

olReport:Box( olReport:Row()-004, 600 , olReport:Row() + 034, 2100 )  								// box
olReport:Say( olReport:Row()-003, (nColPix + 1000)  ,	STR0003 + " " + STR0009, oFont12 )			//  Operaciones Bancarias    


olReport:Box( olReport:Row()-004, 2100 , olReport:Row() + 034, 2700 )  							// box
olReport:Say( olReport:Row()-003, (nColPix + 2100)  ,	STR0013, oFont12 )	 						//   CUENTA CONTABLE ASOCIADA

olReport:Box( olReport:Row()-004, 2700 , olReport:Row() + 034, 3300 )							 	// box
olReport:Say( olReport:Row()-004, nColPix + 2550,	 STR0016,	oFont12 )							//   SALDOS Y MOVIMIENTOS
nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColFin ) ) 

aAdd( aVert, nIniDin )

nLimitrofe := nIniDin
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+034, 3300 )
FR122Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Primeira linha do cabeçalho
// Imprime as contas  
nIniDin	:= PIX_INICIAL_VALORES
nSelfRow := olReport:Row()
 
//O array aColFin possui 10 posições, referentes às 10 colunas do relatório
//01
olReport:Say(nSelfRow,nIniDin+5,PadC(AllTrim(aColFin[01]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//02
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[02]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//03
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[03]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//04
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[04]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//05
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[05]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//06
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[06]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//07
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[07]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//08
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[08]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//09
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[09]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//10
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[10]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )

//11
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin[10]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Segunda linha do cabeçalho
// Imprime as contas  
nIniDin	:= PIX_INICIAL_VALORES
nSelfRow := olReport:Row()

//O array aColFin possui 10 posições, referentes às 10 colunas do relatório
//01
olReport:Say(nSelfRow,nIniDin+5,PadC(AllTrim(aColFin2[01]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//02
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[02]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//03
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[03]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//04
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[04]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//05
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[05]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//06
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[06]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//07
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[07]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//08
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[08]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//09
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[09]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//10
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[10]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )

//11
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin2[11]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
FR122Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Terceira linha do cabeçalho
// Imprime as contas  
nIniDin	:= PIX_INICIAL_VALORES
nSelfRow := olReport:Row()

//O array aColFin possui 10 posições, referentes às 10 colunas do relatório
//01
olReport:Say(nSelfRow,nIniDin+5,PadC(AllTrim(aColFin3[01]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//02
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[02]),20),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//03
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[03]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//04
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[04]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//05
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[05]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//06
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[06]),22),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//07
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[07]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//08
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[08]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//09
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[09]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
//10
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[10]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )

//11
olReport:Say(nSelfRow,nIniDin,PadC(AllTrim(aColFin3[11]),25),oFont)
nIniDin += PIX_DIF_COLUNA_VALORES
aAdd( aVert, nIniDin )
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
  
	olReport:Line( olReport:Row(), PIX_EQUIVALENTE , olReport:Row(), 2400 )
  	olReport:Box( olReport:Row(), 2400 , olReport:Row() + 034, 2700 )
	olReport:Say( olReport:Row(), 2410	, cDescPrt, TFont():New( "Courier New",, -12 ) )
	olReport:Box( olReport:Row(), 2700 , olReport:Row() + 034, 3000 )
	olReport:Say( olReport:Row(), 2735	, Transform( nTotDeb_P, "@E 99,999,999,999.99"), TFont():New( "Courier New",, -08 ) )  
	olReport:Box( olReport:Row(), 3000 , olReport:Row() + 034, 3300 )
	olReport:Say( olReport:Row(), 3034 , Transform( nTotCre_P, "@E 99,999,999,999.99"), TFont():New( "Courier New",, -08 ) ) 
	
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaSX1 ºAutor  ³Microsiga           º Data ³  06/30/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere Grupo de Perguntas.                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Function AjSX1R122() 
Local nI		:= 0 
Local nJ		:= 0
Local aSx1		:= {}
Local aEstrut	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor	:= {}

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME","X1_HELP","X1_PICTURE"}

SX1->(dbSetorder(1))
If SX1->(dbSeek(PadR("FIN122",Len(SX1->X1_GRUPO))+"10")) .or. ( SX1->(dbSeek(PadR("FIN122",Len(SX1->X1_GRUPO))+"03")) .and. "CONTA CORRENTE"$Upper(SX1->X1_PERGUNT ))
	SX1->(dbSeek(PadR("FIN122",Len(SX1->X1_GRUPO))))
	While !SX1->(Eof()) .And. SX1->X1_GRUPO == PadR("FIN122",Len(SX1->X1_GRUPO))
		Reclock("SX1")
		SX1->(dbDelete())
		SX1->(MsUnlock())
		SX1->(dbSkip())
	EndDo
EndIf

aAdd(aSx1, {"FIN122    ", "01", "Do Banco", " De Banco", "From Bank",;
			"MV_CH1", "C",TamSX3("E5_BANCO")[1], 0, 0,"G", "", "MV_PAR01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "BCO", "", "S","","" })
aAdd(aSx1, {"FIN122    ", "02", "Até Banco", "Hasta Banco", "To Bank",;
			"MV_CH2", "C",TamSX3("E5_BANCO")[1], 0, 0,"G", "", "MV_PAR02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "BCO", "", "S","","" })       

aAdd(aSx1, {"FIN122    ", "03", "De data   ?", "De fecha", "Date from",;
			"MV_CH3", "D", TamSX3("E5_DATA")[1], 0, 0,"G", "", "MV_PAR03", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})

aAdd(aSx1, {"FIN122    ", "04", "A data ", "A fecha", "To Date ?  ",;
			"MV_CH4", "D", TamSX3("E5_DATA")[1], 0, 0,"G", "", "MV_PAR04", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","","" })   
			
aAdd(aSx1, {"FIN122    ", "05", "De Filial ", "De Sucursal ", "From branch ",;
			"MV_CH5", "C", TamSX3("E5_FILIAL")[1], 0, 0,"G", "", "MV_PAR05", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})

aAdd(aSx1, {"FIN122    ", "06", "Até Filial ", "A Sucursal ", "To branch ",;
			"MV_CH6", "C", TamSX3("E5_FILIAL")[1], 0, 0,"G", "", "MV_PAR06", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})    
aAdd(aSx1, {"FIN122    ", "07", "Moeda?     ","Moneda ?   ","Moeda ?    ",;
	      "MV_CH7", "N",1,                     0,2,"C", "", "MV_CH7", "Moeda 1", "Moneda 1",;
			"Moeda 1","","","Moeda 2","Moneda 2","Moeda 2","","","Moeda 3","Moneda 3","Moeda 3","","","Moeda 4","Moneda 4",;
			"Moeda 4","","","Moeda 5","Moneda 5","Moeda 5"})

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next 
			MsUnLock()
			dbCommit()
		EndIf
	EndIf
Next  

PutSx1("FIN122    ","08","Diretorio ?","¿Directorio?","Directory?","MV_CH8","C",40,0,0,"G","","DIR","","","MV_PAR08","","","","",;
"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
/**/         
aAdd(aHelpPor,"Informe o Banco inicial. Tecla [F3] disponível")
aAdd(aHelpPor,"para consultar o cadastro de Bancos.")
aAdd(aHelpSpa,"Elija el Banco inicial. Pulse la tecla")
aAdd(aHelpSpa,"[F3] para consultar el archivo de Bancos.")
aAdd(aHelpEng,"Choose the initial Bank. Press [F3]")
aAdd(aHelpEng,"to query the Banks File.")


PutSX1Help("P.FIN12201.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

/**/         
AADD(aHelpPor,"Informe o Banco final. Tecla [F3] disponível")
AADD(aHelpPor,"para consultar o cadastro de Bancos.")
Aadd(aHelpSpa,"Elija el Banco final. Pulse la tecla")
Aadd(aHelpSpa,"[F3] para consultar el archivo de Bancos.")
Aadd(aHelpEng,"Choose the final Bank. Press [F3]")
Aadd(aHelpEng,"to query the Banks File.")
PutSX1Help("P.FIN12202.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

/**/

AADD(aHelpPor,"Informe a data inicial do intervalo de")
AADD(aHelpPor,"datas para que se obtenha o resultado")
AADD(aHelpPor,"desejado no relatório.")
Aadd(aHelpSpa,"Digite la fecha inicial del intervalo")
Aadd(aHelpSpa,"de fechas para que se obtenga el")
Aadd(aHelpSpa,"resultado deseado en el informe.")
Aadd(aHelpEng,"Enter the initial date of the dates")
Aadd(aHelpEng,"interval in order to obtain the desired")
Aadd(aHelpEng,"result in the bank statement.")
PutSX1Help("P.FIN12203.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

/**/
AADD(aHelpPor,"Informe a data final do intervalo de")
AADD(aHelpPor,"datas para que se obtenha o resultado")
AADD(aHelpPor,"desejado no relatório.")
Aadd(aHelpSpa,"Digite la fecha final del intervalo")
Aadd(aHelpSpa,"de fechas para que se obtenga el")
Aadd(aHelpSpa,"resultado deseado en el informe.")
Aadd(aHelpEng,"Enter the final date of the dates")
Aadd(aHelpEng,"interval in order to obtain the desired")
Aadd(aHelpEng,"result in the bank statement.")
PutSX1Help("P.FIN12204.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}  

/**/
AADD(aHelpPor,"Informe a Filial inicial.")
Aadd(aHelpSpa,"Elija la Sucursal inicial.")
Aadd(aHelpEng,"Choose the initial Branch.")
PutSX1Help("P.FIN12205.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

/**/
AADD(aHelpPor,"Informe a Filial final.")
Aadd(aHelpSpa,"Elija la Sucursal final.")
Aadd(aHelpEng,"Choose the final Branch.")
PutSX1Help("P.FIN12206.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F122RetOrdºAutor  ³ André Brito        º Data ³  15/06/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F122RetOrd(cNoDia, cRecPag)

Local aArea		:= GetArea()
Local cRetCont	:= ""

If cRecPag == "P"
DbSelectArea("SEK")
DbSetOrder(4)
DbSeek(xFilial("SEK")+cNoDia)

While SEK->(!Eof()) .AND. cNoDia == SEK->EK_NODIA
	DbSelectArea("CT2")
	DbSetOrder(16)
	If CT2->(dbSeek(xFilial("CT2")+ cNoDia))
	   While xFilial("CT2")+ cNoDia == CT2->CT2_FILIAL + CT2_NODIA
			If rtrim(CT2->CT2_DEBITO) <>""
			cRetCont := CT2->CT2_DEBITO
		Exit
	EndIf
	      CT2->(dbskip())	                      
		EndDo
		
	EndIf
	dbSkip()					
Enddo
else
DbSelectArea("SEL")
DbSetOrder(9)
DbSeek(xFilial("SEL")+cNoDia)

While SEL->(!Eof()) .AND. cNoDia == SEL->EL_NODIA
	DbSelectArea("CT2")
	DbSetOrder(16)
	If CT2->(dbSeek(xFilial("CT2")+ cNoDia))
	   While xFilial("CT2")+ cNoDia == CT2->CT2_FILIAL + CT2_NODIA
			If rtrim(CT2->CT2_CREDIT) <>""
			cRetCont := CT2->CT2_CREDIT
			Exit                                  
		EndIF
	      CT2->(dbskip())	                      
		EndDo
		
	EndIf

	dbSkip()					
Enddo


EndIF

RestArea(aArea)

Return cRetCont
