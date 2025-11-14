#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FINR121.ch"

#define PIX_DIF_COLUNA_VALORES		340		// Pixel inicial para impressao dos tracos das colunas dinamicas
#define PIX_INICIAL_VALORES			000		// Pixel para impressao do traco vertical
#define PIX_EQUIVALENTE				010		// Pixel inicial para impressao das colunas dinamicas

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR121  ³ Autor ³ Francisco Junior          ³ Data ³  01.06.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Caixas e Bancos - Movimento Efetivo Caixa                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Localidade Peru                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data    ³ BOPS/FNC  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Francisco Jr³01/06/10 ³0030358-09 ³Inclusao do fonte de emissao de relatorio ³±± 
±±³            ³         ³           ³finr122, rotina de carga na FR0 - Tabelas ³±±
±±³            ³         ³           ³Genericas tabela TP - Tipos de Pagamento. ³±± 
±±³A.Shibao    ³18/11/13 ³TI5756     ³Ajustado o fonte para mostrar msg que nao ³±± 
±±³            ³         ³           ³hA dados no relatorio qdo vazio.          ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function FINR121()

Local cPerg		:= "FIN121"         
Local olReport

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ mv_par01 - Data inicial?  - Data inicial dos livros fiscais      ³
³ mv_par02 - Data Final? - Data final dos livros fiscais           ³³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/

AjSX1R121()                      

Pergunte(cPerg,.F.)
olReport := FinRelat(cPerg)
olReport:SetParam(cPerg)
olReport:PrintDialog()
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINRelat  ³ Autor ³ Totvs                 ³ Data | 01/06/10 ³±±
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

olReport:=TReport():New(clNomProg,clTitulo,cPerg,{|olReport| FINPRO121(olReport)},clDesc)
//olReport:SetLandscape()					// Formato paisagem
olReport:SetPortrait()					// Formato paisagem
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
±±³Fun‡…o    ³FINPRO121 ³ Autor ³ Totvs                 ³ Data | 01/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINPRO121( ExpC1 )         				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINPRO121(olReport)
Local nReg			:= 0 //Quantidade de registros impressos
Local nPag			:= 0 //Quantidade de paginas por pagina
Local nCol			:= 0
Local cSql001		:= ""     
Local cBanco		:= Substr(GetMv("MV_CXFIN"),1,3) + "|" +  GetMv("MV_CARTEIR")  
Local aCnts			:= {}               
//Local aColFin       := { "N.CORREL. ", " FECHA DE  ", " DESCRIP DE ",;
//						 "", "","","" }                                  
Local aColFin       := { STR0027, STR0009, STR0007,;
						 "", "","","" }            						           						 
//Local aColFin2      := {  "O CÓDIGO " , "   LA OPERACIÓN","LA OPERACIÓN ";   
//						, "", "", "" ,""}   
Local aColFin2      := {  STR0028 , STR0010, STR0011, "", "", "" ,""}												
//Local aColFin3      := {"", "", "", "Codigo", "Denomination", "DEUDOR", "ACREEDOR"}
Local aColFin3      := {"", "", "", STR0012, STR0014, STR0015, STR0017}

// Deve obedecer a ordem das colunas do relatorio, caso não tenha campo na Query, identificar a primeira letra com "n - numerico, c - caracter"
Local aEquivale 	:= { "E5_NODIA", "E5_DATA", "E5_HISTOR","CT2_CREDIT", "CT1_DESC01", "E5_VALOR","" }
Local nTotalCols	:= Len( aEquivale )
Local aTotais		:= {}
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
Local cContCtb		:= ""
Local cTabela14		:= ""   
Local cExpMda		:= ""      
Local nTotDeb		:= 0
Local nTotCre		:= 0 
Local aCT1			:= {}
Local aCT2			:= {}
Local aCV3			:= {}

Local aTotCTSup	:= {}
Local nTotSup		:= 0
Local lIni			:= .T.
Local nDeb 			:= 0
Local nCred 		:= 0

Private lWhite		:= .F.

If Empty(cBanco) 
	MsgInfo(OemToAnsi(STR0029)) 
	Return       
Else
	If !SA6->( dBSeek( xFilial( "SA6") + Substr( cBanco, 1, TamSX3( "A6_COD" )[1])))
		MsgInfo(OemToAnsi(STR0030))
		Return
	Endif		 
Endif    

// Carrega a tabela 14 - Da mesma forma como feita no extrato bancario - FINR470
SX5->(DbSetOrder(1))
SX5->(MsSeek(xFilial("SX5")+"14"))
While SX5->(!Eof()) .And. SX5->X5_TABELA == "14"
	cTabela14 += (Alltrim(SX5->X5_CHAVE) + "/")
	SX5->(DbSkip())
End	
cTabela14 += If(cPaisLoc=="BRA","","/$ ")
cExpMda	:= " E5_MOEDA NOT IN " + FormatIn(cTabela14,"/")
/*
Selecao dos movimentos das caixas */
cSql001	:= 	"SELECT SE5.E5_FILIAL, SE5.E5_NODIA, SE5.E5_DATA, SE5.E5_SITUACA, SE5.R_E_C_N_O_," 
cSql001 +=	" SE5.E5_HISTOR, SE5.E5_VALOR, " +;
			"SE5.E5_NUMERO, SE5.E5_TIPODOC, SE5.E5_RECPAG, "
cSql001 +=  "SE5.E5_BANCO"
cSql001 +=" FROM "
cSql001 +=  RetSqlName("SE5") + " SE5"
cSql001 += 	" WHERE SE5.E5_FILIAL >= '" + MV_PAR03 + "'  AND SE5.E5_FILIAL <= '" + MV_PAR04 + "'  AND"
cSql001 += " SE5.E5_BANCO IN " + Formatin(cBanco,"|",TamSx3("A6_COD")[1],.T.) + " AND "
cSql001 += " SE5.E5_DATA >= '" + dTos(MV_PAR01) +"' AND"
If !Empty(MV_PAR02)
	cSql001 += " SE5.E5_DATA <= '" + dTos(MV_PAR02) +"' AND"
Endif
cSql001	+= " SE5.E5_VALOR <> 0 AND"
cSql001	+= " SE5.E5_SITUACA <> 'C' AND"
cSql001	+= " SE5.E5_TIPODOC NOT IN ('DC','JR','MT','CM','D2','J2','M2','C2','V2','CP','TL','BA') AND"
cSql001	+= " NOT (SE5.E5_MOEDA IN ('C1','C2','C3','C4','C5','CH') AND SE5.E5_NUMCHEQ = '               ' AND (SE5.E5_TIPODOC NOT IN('TR','TE'))) AND" 	
cSql001	+= " NOT (SE5.E5_TIPODOC IN ('TR','TE') AND ((E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ') OR (SE5.E5_DOCUMEN BETWEEN '*                ' AND '*ZZZZZZZZZZZZZZZZ' ))) AND"
cSql001	+= " NOT (SE5.E5_TIPODOC IN ('TR','TE') AND SE5.E5_NUMERO = '" + Space(TamSX3("E5_NUMERO")[1]) + "' AND " + cExpMda + ") AND"
cSql001	+= " NOT (E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ') AND"
cSql001 += " SE5.D_E_L_E_T_=''"
cSql001 += " ORDER BY SE5.R_E_C_N_O_"
cSql001 := ChangeQuery( cSql001  )
cAliasTCX1 := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql001 ), cAliasTCX1,.T.,.T.)
TCSetField( cAliasTCX1, "E5_DATA"		,	"D", 08)
TCSetField( cAliasTCX1, "E5_VALOR"	,	"N", TamSX3( "E5_VALOR" )[1], TamSX3( "E5_VALOR" )[2] )
/*
Selecao dos movimentos das caixinhas*/
cSql002	:= 	"SELECT SEU.EU_FILIAL, SEU.EU_NODIA, SEU.EU_BAIXA, SEU.EU_DTDIGIT, SEU.EU_CAIXA,SEU.R_E_C_N_O_,"  // Pequeno caixa
cSql002 +=	" SEU.EU_HISTOR, SEU.EU_VALOR, SEU.EU_NUM, SEU.EU_TIPO, SEU.EU_TIPDEB"
cSql002 +=" FROM "
cSql002 +=  RetSqlName("SEU") + " SEU"
cSql002 +=  " WHERE SEU.EU_FILIAL >= '" + MV_PAR03 + "' AND SEU.EU_FILIAL <= '" + MV_PAR04 + "' AND " 
cSql002 +=" SEU.D_E_L_E_T_='' AND "         
cSql002 +=" SEU.EU_DTDIGIT >= '" + dTos(MV_PAR01) +"' AND "                          		
cSql002 +=" SEU.EU_DTDIGIT <= '" + dTos(MV_PAR02) +"' AND "
cSql002	+=" SEU.EU_VALOR  <> 0  AND "
cSql002 +=" SEU.EU_TIPO  IN('11', '00', '02', '10')"
cSql002 += " ORDER BY SEU.R_E_C_N_O_"
cSql002 := ChangeQuery( cSql002 )
cAliasTCXP := GetnextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql002 ), cAliasTCXP,.T.,.T.)                          
TCSetField( cAliasTCXP, "EU_BAIXA"	,	"D", 08)
TCSetField( cAliasTCXP, "EU_DTDIGIT",	"D", 08)
TCSetField( cAliasTCXP, "EU_VALOR"	,	"N", TamSX3( "EU_VALOR" )[1], TamSX3( "EU_VALOR" )[2] )
/*
Geracao do arquivo temporario */
If (cAliasTCX1)->(Eof()) .and. (cAliasTCXP)->(Eof())
	 MsgInfo(OemtoAnsi(STR0030)) 
	 lWhite := .T.    				// Periodo sem Movimento Caixa   
	 FCabR161( olReport, nCol, aColFin, aColFin2, aColFin3) //Impressão do cabeçalho e estar escrito "sem movimento"  
	 Return
Endif
// Cria arquivo temporario
aCpo := {}
AADD(aCpo,{"E5_FILIAL"   	,"C",TAMSX3("X5_FILIAL")[1],0})
AADD(aCpo,{"E5_NODIA"   	,"C",010,0})
AADD(aCpo,{"E5_DATA"		,"D",008,0}) 
AADD(aCpo,{"E5_BANCO"   	,"C",003,0})
AADD(aCpo,{"E5_HISTOR"		,"C",035,0})
AADD(aCpo,{"CT2_CREDIT"		,"C",020,0})
AADD(aCpo,{"CT1_DESC01"  	,"C",028,0})
AADD(aCpo,{"E5_VALOR"		,"N",017,2})
AADD(aCpo,{"E5_RECPAG"		,"C",001,0})
AADD(aCpo,{"CT1_CTASUP"  	,"C",TAMSX3("CT1_CTASUP")[1],0})
cAliasPer := GetNextAlias()	                                        
cCaixa   := CriaTrab(aCpo,.T.)
DbUseArea(.T.,,cCaixa,(cAliasPer),.F.,.F.)
dbCreateIndex( cCaixa, "Dtos(E5_DATA)+CT1_CTASUP", { || Dtos(E5_DATA)+CT1_CTASUP} )	                
(cAliasTCX1)->(dBGotop())
/*
Gravacao dos movimentos das caixas no arquivo temporario */

DbSelectArea("CT1")
aCT1 := GetArea()
DbSetORder(1)
DbSelectArea("CT2")
aCT2 := GetArea()
DbSetORder(16)
DbSelectArea("CV3")
aCV3 := GetArea()
DbSetORder(3)

While !(cAliasTCX1)->(Eof())
	If !(IsCaixaLoja((cAliasPer)->E5_BANCO))			// Verifica se movimento do caixa do loja.
		RecLock((cAliasPer),.T.)
		(cAliasPer)->E5_FILIAL 	:=  (cAliasTCX1)->E5_FILIAL
		(cAliasPer)->E5_NODIA 	:=  (cAliasTCX1)->E5_NODIA
		(cAliasPer)->E5_DATA	:=  (cAliasTCX1)->E5_DATA
		(cAliasPer)->E5_BANCO	:=  (cAliasTCX1)->E5_BANCO
		(cAliasPer)->E5_HISTOR	:=	(cAliasTCX1)->E5_HISTOR
		(cAliasPer)->E5_VALOR	:= (cAliasTCX1)->E5_VALOR
		(cAliasPer)->E5_RECPAG 	:= (cAliasTCX1)->E5_RECPAG
		
		cNomCon  := ""
		cContCtb := ""
		If !Empty((cAliasTCX1)->E5_NODIA)
			If CT2->(DbSeek(xFilial("CT2") + (cAliasTCX1)->E5_NODIA))
				If CV3->(DbSeek(xFilial("CV3") + "SE5" + PadR(AllTrim(Str((cAliasTCX1)->R_E_C_N_O_)),TamSX3("CV3_RECORI")[1])))
					cContCtb := Iif((cAliasTCX1)->E5_RECPAG == "P",CV3->CV3_CREDIT,CV3->CV3_DEBITO)
					If CT1->(dBSeek(xFilial("CT1") + cContCtb))
						cNomCon := Substr(CT1->CT1_DESC01,1,21)
					Endif
				Endif
			Endif
		Endif
		
		(cAliasPer)->CT2_CREDIT	:=	cContCtb
		(cAliasPer)->CT1_DESC01 := cNomCon
		If !Empty(cContCtb)
			(cAliasPer)->CT1_CTASUP := F121CTSUP(cContCtb)
		Else
			(cAliasPer)->CT1_CTASUP := Space(TamSX3("CT1_CTASUP")[1])				
		EndIf
		(cAliasPer)->( MsUnlock() )
	Endif
	(cAliasTCX1)->(Dbskip())
Enddo        
(cAliasTCX1)->(DbCLoseArea())
/*
Gravacao dos movimentos das caixinhas no arquivo temporario */
(cAliasTCXP)->(dBGotop())
While !(cAliasTCXP)->(Eof())
	RecLock((cAliasPer),.T.)
	(cAliasPer)->E5_FILIAL 	:= (cAliasTCXP)->EU_FILIAL
	(cAliasPer)->E5_NODIA 	:= (cAliasTCXP)->EU_NODIA
	(cAliasPer)->E5_DATA	:= (cAliasTCXP)->EU_DTDIGIT
	(cAliasPer)->E5_BANCO	:= (cAliasTCXP)->EU_CAIXA
	(cAliasPer)->E5_HISTOR	:= (cAliasTCXP)->EU_HISTOR
	(cAliasPer)->E5_VALOR	:= (cAliasTCXP)->EU_VALOR
	
	cNomCon  := ""
	cContCtb := ""
	If !Empty((cAliasTCXP)->EU_NODIA)
		If CT2->(DbSeek(xFilial("CT2") + (cAliasTCXP)->EU_NODIA))
			If CV3->(DbSeek(xFilial("CV3") + "SEU" + PadR(AllTrim(Str((cAliasTCXP)->R_E_C_N_O_)),TamSX3("CV3_RECORI")[1])))
				cContCtb := Iif((cAliasTCXP)->EU_TIPO $ "11|00",CV3->CV3_CREDIT,CV3->CV3_DEBITO)
				If CT1->(dBSeek(xFilial("CT1") + cContCtb))
					cNomCon := Substr(CT1->CT1_DESC01,1,21)
				Endif
			Endif
		Endif
	Endif
	
	If (cAliasTCXP)->EU_TIPO $ '11|00'															     // fechamento e gastos
		(cAliasPer)->E5_RECPAG	:= "P"
	Else 																							 // Lancamentos de debito
		(cAliasPer)->E5_RECPAG	:= "R"
	Endif
	(cAliasPer)->CT2_CREDIT	:= cContCtb
	(cAliasPer)->CT1_DESC01 := cNomCon
	If !Empty(cContCtb)
		(cAliasPer)->CT1_CTASUP := F121CTSUP(cContCtb)
	Else
		(cAliasPer)->CT1_CTASUP := Space(TamSX3("CT1_CTASUP")[1])				
	EndIf
	(cAliasPer)->( MsUnlock() )
	(cAliasTCXP)->(Dbskip())
Enddo
(cAliasTCXP)->(DbCLoseArea())
/*
Impressao do relatorio */
(cAliasPer)->(dbGoTop())    
If (cAliasPer)->( !Eof() )
	FCabR161( olReport, nCol, aColFin, aColFin2, aColFin3) //Impressão do cabeçalho
EndIf
olReport:OnPageBreak( { || FCabR161( olReport, nCol, aColFin, aColFin2, aColFin3 ) } )
olReport:SetMeter( RecCount() )

nTotSup := 1 
lIni := .T.

//Alimento o array com os saldos
While (cAliasPer)->(!Eof())
	If !Empty((cAliasPer)->CT1_CTASUP)
		If Empty(aTotCTSup)
			aAdd(aTotCTSup,{(cAliasPer)->CT1_CTASUP,SaldoConta((cAliasPer)->CT2_CREDIT,(cAliasPer)->E5_DATA,"01","1",7),SaldoConta((cAliasPer)->CT2_CREDIT,(cAliasPer)->E5_DATA,"01","1",8)})
		Else 
			If aTotCTSup[Len(aTotCTSup)][1] != (cAliasPer)->CT1_CTASUP
				aAdd(aTotCTSup,{(cAliasPer)->CT1_CTASUP,SaldoConta((cAliasPer)->CT2_CREDIT,(cAliasPer)->E5_DATA,"01","1",7),SaldoConta((cAliasPer)->CT2_CREDIT,(cAliasPer)->E5_DATA,"01","1",8)})			
			EndIf
		EndIf
	Else
		aAdd(aTotCTSup,{"",0,0})
	EndIf
	(cAliasPer)->(dbSkip())
EndDo

(cAliasPer)->(dbGoTop())

While (cAliasPer)->(!Eof())

	If olReport:Cancel()
		Exit
	EndIf
	nPosEquiv 	:= PIX_EQUIVALENTE

	If lIni   
		If nTotSup > 1
			FR161Prnt( olReport, {5,0,340,680,1020,1360,1700,2040,2380} )	
			olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, 2380 )
			olReport:SkipLine( 1 )
		EndIf
		olReport:Say( olReport:Row(), 690,STR0035,oFont )
		If aTotCTSup[nTotSup][2] > aTotCTSup[nTotSup][3]	
			olReport:Say( olReport:Row(),1710,Transform(aTotCTSup[nTotSup][2], "@E 9999,999,999,999.99"), oFont ) 
		Else
			olReport:Say( olReport:Row(),2050,Transform(aTotCTSup[nTotSup][3], "@E 9999,999,999,999.99"), oFont ) 		     	
		EndIf
		olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, 2380 )
		FR161Prnt( olReport, {5,0,340,680,1020,1360,1700,2040,2380} )	
		olReport:SkipLine( 1 )
		lIni := .F.
	EndIf

	For nInc := 1 To Len( aEquivale )
		aVert		:= { 5, PIX_INICIAL_VALORES }
		If nInc > 1
			nPosEquiv 	+= PIX_DIF_COLUNA_VALORES
		EndIf
		If (cAliasPer)->( FieldPos( aEquivale[nInc] ) ) > 0 .and. (cAliasPer)->E5_VALOR <> 0
			If ValType( (cAliasPer)->&( aEquivale[nInc] ) ) = "C"
				olReport:Say( olReport:Row(), nPosEquiv, Substr( (cAliasPer)->&( aEquivale[nInc] ),1,25), oFont )
			ElseIf ValType( (cAliasPer)->&( aEquivale[nInc] ) ) = "D"
				olReport:Say( olReport:Row(), nPosEquiv, PADR(DtoC( (cAliasPer)->&( aEquivale[nInc] ) ),30),  oFont )
			ElseIf ValType( (cAliasPer)->&( aEquivale[nInc] ) )  = "N"
				If aEquivale[nInc] == "E5_VALOR"
					If (cAliasPer)->E5_RECPAG = "R"
						olReport:Say( olReport:Row(), nPosEquiv, Transform( (cAliasPer)->&( aEquivale[nInc] ), "@E 9999,999,999,999.99"), oFont )
						nTotDeb 	+= (cAliasPer)->&( aEquivale[nInc] )
						nDeb += (cAliasPer)->&( aEquivale[nInc] )
					Else
						olReport:Say( olReport:Row(), nPosEquiv + PIX_DIF_COLUNA_VALORES, Transform( (cAliasPer)->&( aEquivale[nInc] ), "@E 9999,999,999,999.99"), oFont )
						nTotCre		+= (cAliasPer)->&( aEquivale[nInc] )
						nCred += (cAliasPer)->&( aEquivale[nInc] )
					Endif
				Endif
			Endif
		EndIf
	Next
	nIniDin	:= 0
	For nInc := 1 To Len(aEquivale)
		nIniDin += PIX_DIF_COLUNA_VALORES
		aAdd( aVert, nIniDin )
	Next
	nLimitrofe := nIniDin
	olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, nLimitrofe )
	// Imprime a linhas verticais e passa para proxima linha
	FR161Prnt( olReport, aVert )
	olReport:SkipLine( 1 )
	If nPag > 55
		olReport:EndPage()
		nPag := 0
	EndIf
	DbSelectArea((cAliasPer))
	(cAliasPer)->( DbSkip() )

	If	(cAliasPer)->CT1_CTASUP != aTotCTSup[nTotSup][1]
		olReport:Say( olReport:Row(), 690,STR0036 + DtoC(MV_PAR02),oFont )
		If aTotCTSup[nTotSup][2] + nDeb > aTotCTSup[nTotSup][3] + nCred
			olReport:Say( olReport:Row(),1710,Transform((aTotCTSup[nTotSup][2] + nDeb) - (aTotCTSup[nTotSup][3] + nCred), "@E 9999,999,999,999.99"), oFont ) 
		Else
			olReport:Say( olReport:Row(),2050,Transform((aTotCTSup[nTotSup][3] + nCred) - (aTotCTSup[nTotSup][2] + nDeb), "@E 9999,999,999,999.99"), oFont ) 		     	
		EndIf
		olReport:Box(olReport:Row()+2,olReport:Col()-004, olReport:Row()+2, 2380 )
		FR161Prnt( olReport,{5,0,340,680,1020,1360,1700,2040,2380})
		olReport:SkipLine( 1 )
		nTotSup++
		lIni := .T.
		nDeb := nCred := 0
	EndIf

	olReport:IncMeter()
	nPag++				// Quantidade de registros por pagina
	nReg++				// Quantidade de registros impressos
Enddo

If nReg > 0   
	olReport:Line( olReport:Row(), 010 , olReport:Row(), 2380 )
  	olReport:Box( olReport:Row(), 1360 , olReport:Row() + 034, 1700 )
	olReport:Say( olReport:Row(), 1370 , STR0019, oFont12 )
	olReport:Box( olReport:Row(), 1700 , olReport:Row() + 034, 2040 )
	olReport:Say( olReport:Row(), 1739 , Transform( nTotDeb, "@E 99,999,999,999.99"), oFont )  
	olReport:Box( olReport:Row(), 2040 , olReport:Row() + 034, 2380 )
	olReport:Say( olReport:Row(), 2079 , Transform( nTotCre, "@E 99,999,999,999.99"), oFont )
EndIf

(cAliasPer)->(DbCLoseArea())
RestArea(aCV3)
RestArea(aCT2)
RestArea(aCT1)
Return()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR161  ³ Autor ³ Totvs                 ³ Data | 01/06/10 ³±±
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
Static Function FCabR161( olReport, nCol, aColFin, aColFin2, aColFin3 )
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

olReport:PrintText( " " + STR0020,olReport:Row()   ,nColPix)
olReport:SkipLine()
olReport:PrintText( STR0004 + dToC( MV_PAR01 ) + " - " + dToC( MV_PAR02 ) + STR0033 + MV_PAR03 + STR0034 + MV_PAR04,olReport:Row()   ,nColPix) //Periodo
olReport:PrintText( STR0005 + AllTrim( SM0->M0_CGC),olReport:Row()+35,nColPix) //RUC
olReport:PrintText( STR0006 + " " + AllTrim(SM0->M0_NOMECOM),olReport:Row()+40,nColPix) //Nome Contribuinte 
//olReport:PrintText( STR0039 + " ",olReport:Row()+40,nColPix) //"Entidad Financiera:"
//olReport:PrintText( STR0040 + " ",olReport:Row()+40,nColPix) //"Codigo De La Cuenta Corriente:"
olReport:SkipLine( 2 )

// Primeira linha
nTamPad	:= Len( aColFin ) * nCharPCol  
olReport:Box( olReport:Row()-004, 1020, olReport:Row() + 034, 1700 )   // box         
olReport:Say( olReport:Row()-003, (nColPix + 1020),Alltrim(STR0013),oFont12 )			//   CUENTA CONTABLE ASOCIADA

olReport:Box( olReport:Row()-004, 1700 , olReport:Row() + 034, 2380 ) 	// box
olReport:Say( olReport:Row()-003, nColPix + 1700,Alltrim(STR0016),oFont12)		//          SALDOS Y MOVIMIENTOS
nIniDin += ( PIX_DIF_COLUNA_VALORES * Len( aColFin ) )
aAdd( aVert, nIniDin )


nLimitrofe := nIniDin
olReport:Box(olReport:Row()-004,olReport:Col()-004, olReport:Row()+034, 2380 )
FR161Prnt( olReport, aVert )													// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Segunda linha
// Imprime as contas
nIniDin	:= PIX_INICIAL_VALORES

For nInc := 1 To Len( aColFin )
	olReport:Say( olReport:Row()+1, nIniDin, PadC(AllTrim(aColFin[nInc]),25), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES	
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// Terceira linha
// Imprime as contas                 

nIniDin	:= PIX_INICIAL_VALORES
For nInc := 1 To Len( aColFin2 )
	olReport:Say( olReport:Row(), nIniDin, PadC(Alltrim(aColFin2[nInc]),25), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next
  
FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

nIniDin	:= PIX_INICIAL_VALORES
For nInc := 1 To Len( aColFin3 )
	olReport:Say( olReport:Row(), nIniDin, PadC( AllTrim(aColFin3[nInc]), 25 ), oFont )
	nIniDin += PIX_DIF_COLUNA_VALORES
	aAdd( aVert, nIniDin )
Next

FR161Prnt( olReport, aVert )														// Imprime a linhas verticais e passa para proxima linha
olReport:SkipLine( 1 )

// se o relatorio nao tiver dados imprime o cabecalho + string STR0030 - // Periodo sem Movimento Caixa 
If lWhite 
	olReport:Line( olReport:Row()+2, aVert[1] , olReport:Row()+2, 2380 ) 					// Horizontal   
	olReport:SkipLine( 10 ) 
	olReport:Say( olReport:Row(), aVert[1], Alltrim(STR0030), oFont )                                                                               
Endif

Return()

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FR161Prnt ³ Autor ³ Totvs                 ³ Data | 01/06/10 ³±±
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
Local nLinPix   := 34

For nInc := 1 To Len( aCol )
	olReport:Box( olReport:Row(), aCol[nInc], olReport:Row()+nLinPix, aCol[nInc] ) 			// traco vertical
Next

Return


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
Function AjSX1R121() 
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

aAdd(aSx1, {"FIN121    ", "01", "De data   ?", "De fecha", "Date from",;
			"MV_CH1", "D", TamSX3("E5_DATA")[1], 0, 0,"G", "", "MV_PAR01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})
aAdd(aSx1, {"FIN121    ", "02", "A data ", "A fecha", "To Date ?  ",;
			"MV_CH2", "D", TamSX3("E5_DATA")[1], 0, 0,"G", "", "MV_PAR02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","","" })       
aAdd(aSx1, {"FIN121    ", "03", "De Filial ", "De Sucursal ", "From branch ",;
			"MV_CH1", "C", TamSX3("E5_FILIAL")[1], 0, 0,"G", "", "MV_PAR03", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})
aAdd(aSx1, {"FIN121    ", "04", "Até Filial ", "A Sucursal ", "To branch ",;
			"MV_CH1", "C", TamSX3("E5_FILIAL")[1], 0, 0,"G", "", "MV_PAR04", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})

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

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,"Informe a data inicial do intervalo de")
AADD(aHelpPor,"datas para que se obtenha o resultado")
AADD(aHelpPor,"desejado no relatório.")
Aadd(aHelpSpa,"Digite la fecha inicial del intervalo")
Aadd(aHelpSpa,"de fechas para que se obtenga el")
Aadd(aHelpSpa,"resultado deseado en el informe.")
Aadd(aHelpEng,"Enter the initial date of the dates")
Aadd(aHelpEng,"interval in order to obtain the desired")
Aadd(aHelpEng,"result in the bank statement.")
PutSX1Help("P.FIN12101.",aHelpPor,aHelpEng,aHelpSpa,.T.)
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
PutSX1Help("P.FIN12102.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/**/
AADD(aHelpPor,"Informe a Filial inicial.")
Aadd(aHelpSpa,"Elija la Sucursal inicial.")
Aadd(aHelpEng,"Choose the initial Branch.")
PutSX1Help("P.FIN12103.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/**/
AADD(aHelpPor,"Informe a Filial final.")
Aadd(aHelpSpa,"Elija la Sucursal final.")
Aadd(aHelpEng,"Choose the final Branch.")
PutSX1Help("P.FIN12104.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F121CTSUP ºAutor  ³ Pedro Pereira Lima º Data ³  08/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F121CTSUP(cCtaCtb)
Local aArea 	:= GetArea()
Local cCtaSup 	:= ""

DbSelectArea("CT1")
DbSetOrder(1)
If DbSeek(xFilial("CT1")+cCtaCtb)
	If !Empty(CT1->CT1_CTASUP)
		cCtaSup := F121CTSUP(CT1->CT1_CTASUP)
	Else
		cCtaSup := cCtaCtb
	EndIf
Else
	cCtaSup := Space(TamSX3("CT1_CTASUP")[1])
EndIf

RestArea(aArea)
Return cCtaSup
