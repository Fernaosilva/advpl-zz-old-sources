// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º  27    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "OFINJD10.CH"
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFINJD10 ³ Autor ³ Thiago ³							  Data ³ 22/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importação/Exportação de pedido de pecas (WebService).                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFINJD10()
PRIVATE aRotina  := MenuDef()
PRIVATE aRet     := {}

Mata120(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MenuDef  ³ Autor ³ Andre Luis Almeida / Luis Delorme ³ Data ³ 26/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Menu (AROTINA) - Orcamento de Pecas e Servicos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {	{ STR0001 	,"AxPesqui" 		, 0 , 1},;			// Pesquisar
{ STR0002 	,"A120Pedido"   		, 0 , 2},;			// Visualizar
{ STR0003 	,"A120Pedido"   		, 0 , 3},;			// Incluir
{ STR0004 	,"ONJDPedido"   		, 0 , 4},;			// Alterar
{ STR0037 	,"ONJDPedido"   		, 0 , 5},;			// Excluir
{ STR0005 	,"OFJD10E"   			, 0 , 7},;			// Exportação
{ STR0006 	,"OJD010INC"	 		, 0 , 8},;			// Importação
{ STR0028 	,"ONJDRel"	 			, 0 , 9},;			// Impr. ped. pendentes
{ STR0025 	,"A120Legend"	 		, 0 , 2} }			// Leganda



//
Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFJD10E ³ Autor ³ Thiago ³							  Data ³ 05/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exportacao do pedido de compras.						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFJD10E()

Local cDesc1  := STR0007
Local cDesc2  := STR0008
Local aSay:= {}
Local aButton := {}

Private cTitulo := STR0009
Private lErro := .f.  	    // Se houve erro, não move arquivo gerado
Private cArquivo			// Nome do Arquivo a ser importado
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )

aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
//
nOpc := 0
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif

RptStatus( {|lEnd| ExportArq(@lEnd)},"",STR0010)

return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | ExportArq  | Autor | Thiago                | Data | 11/12/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Exporta arquivo - PMLINK.										        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##

##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function ExportArq()
//Local aVetNome  := {}
//Local aVetTam   := {}
//Local aVetData  := {}
//Local aVetHora  := {}
Local cAliasSC7 := "SQLSC7"
Local lAchou    := .f.
Local i         := 0
Local aPecas    := {}
Local nQuantidade := 0
Local nSomQtd   := 0
Local cString   := ""  
Local cStr      := ""  
Local cNrPed    := ""
Local aAtivo    := {}     
Local cCodFab   := ""
Local nCont     := 0   
Local lPedPro   := SB1->(FieldPos("B1_PEDPRO")) > 0
Local lItePed   := SC7->(FieldPos("C7_ITEPED")) > 0  
Local aCodFab   := {}
//
//#############################################################################
//# Tenta abrir o arquivo texto                                               #
//#############################################################################
aSize  := {}
cArquivo := "OFINJD10.XML"
//

cQuery := "SELECT SC7.C7_ITEM,SC7.C7_QUANT,SC7.C7_PRODUTO,SC7.C7_CODPRO,SC7.C7_PRECO,SC7.C7_TIPPED,SB1.B1_QE,SB1.B1_GRUPO,SB1.B1_CODITE,SB1.B1_DESC,SB1.B1_CODFAB,"
if lPedPro
	cQuery += "SB1.B1_PEDPRO,"
Endif
cQuery += "SB1.R_E_C_N_O_ SB1RECNO, SB5.R_E_C_N_O_ SB5RECNO, SC7.R_E_C_N_O_ SC7RECNO , SE4.E4_DESCRI,VEJ.VEJ_PEDEDI "
cQuery += "FROM "
cQuery += RetSqlName( "SC7" ) + " SC7 "
cQuery += "INNER JOIN "+RetSQLName("SB1")+" SB1 ON  SB1.B1_FILIAL  = '"+xFilial("SB1")+"' AND SB1.B1_COD = SC7.C7_PRODUTO AND SB1.D_E_L_E_T_=' ' "
cQuery += "LEFT JOIN "+RetSQLName("SB5")+" SB5 ON  SB5.B5_FILIAL  = '"+xFilial("SB5")+"' AND SB5.B5_COD = SC7.C7_PRODUTO AND SB5.D_E_L_E_T_=' ' "
cQuery += "LEFT JOIN "+RetSQLName("VEJ")+" VEJ ON  VEJ.VEJ_FILIAL  = '"+xFilial("VEJ")+"' AND VEJ.VEJ_TIPPED  = SC7.C7_TIPPED AND VEJ.D_E_L_E_T_=' ' "
cQuery += "LEFT JOIN "+RetSQLName("SE4")+" SE4 ON  SE4.E4_FILIAL  = '"+xFilial("SE4")+"' AND SE4.E4_CODIGO = SC7.C7_COND AND SE4.D_E_L_E_T_=' ' "
cQuery += "WHERE "
cQuery += "SC7.C7_FILIAL='"+ xFilial("SC7")+ "' AND SC7.C7_NUM = '"+SC7->C7_NUM+"' AND SC7.C7_PEDFAB = ' ' AND "
cQuery += "SC7.D_E_L_E_T_=' '"

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSC7, .T., .T. )

if ( cAliasSC7 )->( Eof() )
	MsgStop(STR0073)
	( cAliasSC7 )->( dbCloseArea() )
	Return(.f.)
Endif

oWS := WSJDPMLinkWS_1_2_Pedido_Compra():New()
oWS:SetDebug()

oWS:oWSorderBean:caccountid :=  alltrim(GetMV("MV_MIL0005"))
oWS:oWSorderBean:cdealerordernumber := alltrim(SC7->C7_NUM)
oWS:oWSorderBean:creceivedBy := "P"
oWS:oWSorderBean:cwillCall := "S"

Do While !( cAliasSC7 )->( Eof() )
	
	cCodPro := ( cAliasSC7 )->( C7_PRODUTO)
	cCodFab := ( cAliasSC7 )->( B1_CODFAB )
	// Verifica se o item esta ativo para ser usado no pedido
	if lPedPro
		if ( cAliasSC7 )->B1_PEDPRO <> "1"
			nPosAt := aScan(aAtivo,{|x| x[1] == cCodPro } )
			if nPosAt == 0
				aAdd(aAtivo,{cCodPro})
				if Empty(cString)
					cString := STR0076+CHR(13)+CHR(10)+CHR(13)+CHR(10)
				Endif
				cString += cCodPro+" - "+( cAliasSC7 )->B1_DESC+CHR(13)+CHR(10)
			Endif
			dbSelectArea(cAliasSC7)
			( cAliasSC7 )->(dbSkip())
			Loop
		
		Endif
	Endif
	// Verifica se o campo B1_CODFAB esta preenchido
	if Empty(cCodFab) 
		nPosAt := aScan(aCodFab,{|x| x[1] == cCodPro } )
		if nPosAt == 0
			aAdd(aCodFab,{cCodPro})
			if Empty(cStr)
				cStr := STR0085+CHR(13)+CHR(10)+CHR(13)+CHR(10)
			Endif
			cStr += cCodPro+" - "+( cAliasSC7 )->B1_DESC+CHR(13)+CHR(10)
		Endif
		dbSelectArea(cAliasSC7)
		( cAliasSC7 )->(dbSkip())
		Loop
	Endif
	SB5->( DbGoto( ( cAliasSC7 )->(SB5RECNO) ) )
	
	aAdd(aPecas,{( cAliasSC7 )->VEJ_PEDEDI,Alltrim(( cAliasSC7 )->E4_DESCRI),( cAliasSC7 )->C7_CODPRO,( cAliasSC7 )->C7_QUANT,( cAliasSC7 )->B1_CODFAB,( cAliasSC7 )->B1_DESC,( cAliasSC7 )->( C7_PRODUTO),FM_PRODSBZ(cCodPro,"SB5->B5_LOCALI2"),( cAliasSC7 )->(SB1RECNO)})
	
	dbSelectArea(cAliasSC7)
	( cAliasSC7 )->(dbSkip())
Enddo
( cAliasSC7 )->( dbCloseArea() )

aSort(aPecas,1,,{|x,y| x[7] < y[7]})
For i := 1 to Len(aPecas)
	
	AADD( oWS:oWSorderBean:oWSOrderLines, JD_POINT_PEDC_PMLinkOrderLineBean():New() )
	nAuxPos := Len(oWS:oWSorderBean:oWSOrderLines)
	//	oWS:oWSorderBean:oWSOrderLines[nAuxPos]:clineNumber := ( cAliasSC7 )->
	
	dbSelectArea("SB1")
	dbGoTo(aPecas[i,9])
	oWS:oWSorderBean:corderType := aPecas[i,1]
	oWS:oWSorderBean:clineOfCreditId := aPecas[i,2]
	oWS:oWSorderBean:cprogramNumber := aPecas[i,3]
	nResto := (int(aPecas[i,4]/SB1->B1_QE)/(aPecas[i,4]/SB1->B1_QE ))
	
	if (SB1->B1_QE <> 0)
		if i+1 <= Len(aPecas)
			if aPecas[i,7] == aPecas[i+1,7]
				nSomQtd += aPecas[i,4]
			Endif
			if aPecas[i,7] <> aPecas[i+1,7] .and. nSomQtd > 0
				nSomQtd += aPecas[i,4]
				nQuantidade	:= nSomQtd
				nQtdE := int(nQuantidade / SB1->B1_QE)
				nQtdEmb := SB1->B1_QE - (nQuantidade - (SB1->B1_QE * nQtdE))
				nQTEmb  := nQtdEmb
				nSomQtd := 0
				nQuantidade := aPecas[i,4] + nQTEmb
			Endif
		Else
			if nSomQtd > 0
				nSomQtd += aPecas[i,4]
				nQuantidade	:= nSomQtd
				nQtdE := int(nQuantidade / SB1->B1_QE)
				nQtdEmb := SB1->B1_QE - (nQuantidade - (SB1->B1_QE * nQtdE))
				nQTEmb  := nQtdEmb
				nSomQtd := 0
				nQuantidade := aPecas[i,4] + nQTEmb
			Endif
		Endif
	Else
		nQuantidade := aPecas[i,4]
	Endif
	if nQuantidade > 0 .and. nQuantidade <> aPecas[i,4]
		If MsgYesNo(STR0074+CHR(13)+CHR(10)+STR0075+SB1->B1_COD+" - "+SB1->B1_DESC)
			oWS:oWSorderBean:oWSOrderLines[nAuxPos]:corderedquantity := Alltrim(str(nQuantidade))
		Endif
	Else
		if (SB1->B1_QE <> 0) .and. ((SB1->B1_QE > aPecas[i,4]) .or. ;
			(SB1->B1_QE < aPecas[i,4] .and. nResto <> 1)) .and. nSomQtd == 0
			If MsgYesNo(STR0074+CHR(13)+CHR(10)+STR0075+SB1->B1_COD+" - "+SB1->B1_DESC)
				if SB1->B1_QE > aPecas[i,4]
					oWS:oWSorderBean:oWSOrderLines[nAuxPos]:corderedquantity := Alltrim(str(SB1->B1_QE))
				Else
					nQtdE := int(aPecas[i,4] / SB1->B1_QE)
					nQtdEmb := SB1->B1_QE - (aPecas[i,4] - (SB1->B1_QE * nQtdE))
					nQTEmb  := aPecas[i,4]+nQtdEmb
					oWS:oWSorderBean:oWSOrderLines[nAuxPos]:corderedquantity := Alltrim(str(nQTEmb))
				Endif
			Else
				oWS:oWSorderBean:oWSOrderLines[nAuxPos]:corderedquantity := Alltrim(str(aPecas[i,4]))
			Endif
		Else
			oWS:oWSorderBean:oWSOrderLines[nAuxPos]:corderedquantity := Alltrim(str(aPecas[i,4]))
		Endif
	Endif
	nQuantidade := 0
	oWS:oWSorderBean:oWSOrderLines[nAuxPos]:cpartNumber := SB1->B1_CODFAB
	oWS:oWSorderBean:oWSOrderLines[nAuxPos]:cpartname := SB1->B1_DESC
	oWS:oWSorderBean:oWSOrderLines[nAuxPos]:cdealerBinLocation := aPecas[i,8]
Next

if !Empty(cString)
	MsgInfo(cString)
Endif
if !Empty(cStr)
	MsgInfo(cStr)
Endif

/////////////////////////////////////////////
// Gravacao do numero do pedido da fabrica //
/////////////////////////////////////////////
lProcessado:= .f.
MsgRun(STR0011,STR0018,{|| lProcessado := oWS:submitOrder() })
If !lProcessado
	oWS:ExibeErro()
	Return
EndIf

If oWS:oWSsubmitOrderReturn:creturnCode == "0"
	MsgInfo(STR0013 +oWS:oWSsubmitOrderReturn:cresponseMessage )
Else
	cQuery := "SELECT SC7.C7_ITEM,SC7.C7_QUANT,SC7.C7_PRODUTO,SC7.C7_PRECO,SC7.C7_TIPPED,"
	if lPedPro
		cQuery += "SB1.B1_PEDPRO,"
	Endif	
	cQuery += "SB1.B1_DESC,SB1.B1_CODFAB, SC7.R_E_C_N_O_ SC7RECNO ,VEJ.VEJ_PEDEDI "
	cQuery += "FROM "
	cQuery += RetSqlName( "SC7" ) + " SC7 "
	cQuery += "INNER JOIN "+RetSQLName("SB1")+" SB1 ON  SB1.B1_FILIAL  = '"+xFilial("SB1")+"' AND SB1.B1_COD = SC7.C7_PRODUTO AND "
	if lPedPro
		cQuery += "SB1.B1_PEDPRO = '1' AND "
	Endif	
	cQuery += "SB1.D_E_L_E_T_=' ' "
	cQuery += "LEFT JOIN "+RetSQLName("VEJ")+" VEJ ON  VEJ.VEJ_FILIAL  = '"+xFilial("VEJ")+"' AND VEJ.VEJ_TIPPED  = SC7.C7_TIPPED AND VEJ.D_E_L_E_T_=' ' "
	cQuery += "WHERE "
	cQuery += "SC7.C7_FILIAL='"+ xFilial("SC7")+ "' AND SC7.C7_NUM = '"+SC7->C7_NUM+"' AND SC7.C7_PEDFAB = ' ' AND "
	cQuery += "SC7.D_E_L_E_T_=' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSC7, .T., .T. )
	
	Do While !( cAliasSC7 )->( Eof() )
		
		dbSelectArea("SC7")
		dbGoTo((cAliasSC7)->SC7RECNO)
		RecLock("SC7",.f.)
		SC7->C7_PEDFAB := oWS:oWSsubmitOrderReturn:corderNumber  
		cNrPed := oWS:oWSsubmitOrderReturn:corderNumber  
		MsUnlock()
		
		dbSelectArea(cAliasSC7)
		( cAliasSC7 )->(dbSkip())
	Enddo
	( cAliasSC7 )->( dbCloseArea() )
	
	MsgInfo(oWS:oWSsubmitOrderReturn:cresponseMessage+CHR(13)+CHR(10)+STR0012+oWS:oWSsubmitOrderReturn:corderNumber )
EndIf
//

/////////////////////////////////////////////////////////////////////////////////////////
// Buscar o codigo sequencial do item no portal do JD e gravar no protheus (C7_ITEPED) //
/////////////////////////////////////////////////////////////////////////////////////////
if lItePed
	oWS := WSJohnDeereJDPoint_Pedido_Compra():New()
	oWS:SetDebug()
	oWS:corderNumber   := AllTrim(cNrPed)
	oWS:caccountnumber := alltrim(GetMV("MV_MIL0005"))
	MsgRun(STR0017,STR0018,{|| lProcessado := oWS:retrieveOrderStatus() })
	If lProcessado
		For nCont := 1 to Len(oWS:oOrderStatusReturn:OWSOrderLines:OWSOrderLine)
		
			oAuxObj := oWS:oOrderStatusReturn:OWSOrderLines:oWSOrderLine[nCont]
			cProduto := FM_SQL("SELECT SB1.B1_COD FROM "+RetSQLName("SB1")+" SB1 WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.B1_CODFAB='"+oAuxObj:cpartNumber+"' AND SB1.D_E_L_E_T_=' '")
		
			nAuxRecNO := FM_SQL("SELECT SC7.R_E_C_N_O_ SC7RECNO " + ;
				    	 	 " FROM " + RetSqlName( "SC7" ) + " SC7 " + ;
							 "WHERE " + ;
					  	    "SC7.C7_FILIAL='"+ xFilial("SC7")+ "' AND SC7.C7_PEDFAB = '"+cNrPed+"' AND SC7.C7_PRODUTO = '"+cProduto+"' AND SC7.C7_ITEPED = ' ' AND " + ;
						    "SC7.D_E_L_E_T_=' '" )

			If nAuxRecNO <> 0
			
				dbSelectArea("SC7")
				dbGoTo(nAuxRecNO)
				RecLock("SC7",.f.)
				SC7->C7_ITEPED := oAuxObj:clineNumber
				MsUnlock()
				
			Endif
			
		Next	
	EndIf
Endif

//////////////////////////    
//Impressao do relatorio//
//////////////////////////
ONJDRel(,,,"1",cNrPed )

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OJD010INC     ³ Autor ³ Thiago ³							    Data ³ 22/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importação do pedido de compra. (OrderStatus)				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OJD010INC()


Local cDesc1  := STR0014
Local cDesc2  := STR0038
Local aSay := {}
Local aButton := {}

Private cTitulo := STR0015
Private lErro := .f.  	    // Se houve erro, não move arquivo gerado
Private cArquivo			// Nome do Arquivo a ser importado
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )
Private cBkpFilAnt := cFilAnt // salvar cFilAnt

cFilant := FWPesqSM0("M0_CODFIL",cEmpAnt)  // Escolher a filial que deseja trabalhar

If Empty(cFilAnt)
	cFilant := cBkpFilAnt
	Return
EndIf

//
//
aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
//     
FS_PergImp()

nOpc := 0
aAdd( aButton, { 5, .T., {|| FS_PergImp()    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	cFilant := cBkpFilAnt
	Return
Endif

RptStatus( {|lEnd| OFJD10I(@lEnd)},"",STR0016)

cFilAnt := cBkpFilAnt

return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OFJD10I    | Autor | Thiago                | Data | 11/12/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Importar arquivo.									        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##

##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFJD10I(cPedJD,cFornece,cLoja,cCondicao,cCodMarca)
Local nCont := 0
Local lCancel := .f.
Local lImpXml := FM_PILHA("U_IMPXML")
Local nOpcao := 3
Local cStatusPed := ""
Local cTpPed := ""
Local cCond  := ""
Local aVetItGrv := {}
Local lItePed   := SC7->(FieldPos("C7_ITEPED")) > 0
Private aItem := {}
Private nOpca := 1
Private lProcessado := .f.   
Default cPedJD  := ""    
Default cFornece := ""    
Default cLoja    := ""    
Default cCondicao := ""    
Default cCodMarca := ""    
// Pedido de compra no WebService da John Deere

if GetNewPar("MV_ALTPC",.F.)==.T.
	MsgStop(STR0089)
	Return(.f.)
Endif

oWS := WSJohnDeereJDPoint_Pedido_Compra():New()
If oWS:ERRO
	Return(.f.)
EndIf
oWS:SetDebug()
oWS:corderNumber   := Iif(!Empty(cPedJD),cPedJD,AllTrim(aRet[5]))
oWS:caccountnumber := alltrim(GetMV("MV_MIL0005"))
MsgRun(STR0017,STR0018,{|| lProcessado := oWS:retrieveOrderStatus() })
If !lProcessado
	oWS:ExibeErro()
	Return(.f.)
EndIf
if OWs:oOrderStatusReturn:cexceptionReport == "ORDER NOT FOUND" .or. OWS:oOrderStatusReturn:cexceptionReport=NIL
	MsgInfo(STR0088) 
	Return(.f.)
Endif	
if substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Jan"
	cMes := "01"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Feb"
	cMes := "02"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Mar"
	cMes := "03"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Apr"
	cMes := "04"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "May"
	cMes := "05"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Jun"
	cMes := "06"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Jul"
	cMes := "07"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Aug"
	cMes := "08"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Sep"
	cMes := "09"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Oct"
	cMes := "10"
Elseif substr(oWS:oOrderStatusReturn:cdateOrdered,3,3) == "Nov"
	cMes := "11"
Else
	cMes := "12"
Endif
cDia := substr(oWS:oOrderStatusReturn:cdateOrdered,1,2)
cAno := substr(oWS:oOrderStatusReturn:cdateOrdered,6,4)

cPedido := FM_SQL("SELECT SC7.C7_NUM FROM "+RetSQLName("SC7")+" SC7 WHERE SC7.C7_FILIAL='"+xFilial("SC7")+"' AND SC7.C7_PEDFAB='"+oWS:oOrderStatusReturn:cordernumber+"' AND SC7.D_E_L_E_T_=' '")
nItem := "0"
if Empty(cPedido)
	nOpcao := 3
Else
	nItem := FM_SQL("SELECT MAX(SC7.C7_ITEM) FROM "+RetSQLName("SC7")+" SC7 WHERE SC7.C7_FILIAL='"+xFilial("SC7")+"' AND SC7.C7_NUM='"+cPedido+"' AND SC7.D_E_L_E_T_=' '")
	nOpcao := 4
Endif

if Alltrim(oWS:oOrderStatusReturn:corderstatus) $ "CANCELLED/CANC_STATUS"
	nOpcao := 5
Endif

cSQL := "SELECT VX5_DESCRI "
cSQL +=  " FROM " + RetSQLName("VX5")
cSQL += " WHERE VX5_FILIAL = '" + xFilial("VX5") + "'"
cSQL +=   " AND VX5_CHAVE = '036' AND VX5_CODIGO = '" + AllTrim(oWS:oOrderStatusReturn:corderType) + "'"
cSQL +=   " AND D_E_L_E_T_ = ' '"
	
cTPedVX5 := FM_SQL(cSQL)

cSQL := "SELECT VEJ_TIPPED "
cSQL +=  " FROM " + RetSQLName("VEJ")
cSQL += " WHERE VEJ_FILIAL = '" + xFilial("VEJ") + "'"
if lImpXml
	cSQL +=   " AND VEJ_CODMAR = '"+cCodMarca+"' AND VEJ_PEDEDI = '" + AllTrim(cTPedVX5) + "'"
Else
	cSQL +=   " AND VEJ_CODMAR = '"+MV_PAR01+"' AND VEJ_PEDEDI = '" + AllTrim(cTPedVX5) + "'"
Endif
cSQL +=   " AND D_E_L_E_T_ = ' '"
	
cTpPed := FM_SQL(cSQL)

cSQL := "SELECT E4_CODIGO "
cSQL +=  " FROM " + RetSQLName("SE4")
cSQL += " WHERE E4_FILIAL = '" + xFilial("SE4") + "'"
cSQL +=   " AND E4_DESCRI = '" + AllTrim(oWS:oOrderStatusReturn:clineOfCredit) + "'"
cSQL +=   " AND D_E_L_E_T_ = ' '"

cCond := FM_SQL(cSQL)

if lImpXml
	if Empty(cPedido)
		aCab:={{"C7_EMISSAO" ,ctod(cDia+"/"+cMes+"/"+cAno)    ,Nil},; // Data de Emissao
		{"C7_FORNECE" ,cFornece   ,Nil},; // Fornecedor
		{"C7_LOJA"    ,cLoja      ,Nil},; // Loja do Fornecedor
		{"C7_COND"    ,cCondicao  ,Nil},; // Condicao de pagamento
		{"C7_CONTATO" ,"               "							   ,Nil},; // Contato
		{"C7_FILENT"  ,""  											   ,Nil}} // Filial Entrega
	Else
		aCab:={{"C7_NUM" ,cPedido  ,Nil},; // Data de Emissao
		{"C7_EMISSAO" ,ctod(cDia+"/"+cMes+"/"+cAno)  		   ,Nil},; // Data de Emissao
		{"C7_FORNECE" ,cFornece    ,Nil},; // Fornecedor
		{"C7_LOJA"    ,cLoja       ,Nil},; // Loja do Fornecedor
		{"C7_COND"    ,cCondicao   ,Nil},; // Condicao de pagamento
		{"C7_CONTATO" ,"               "							   ,Nil},; // Contato
		{"C7_FILENT"  ,""  											   ,Nil}} // Filial Entrega
	Endif
Else
	if Empty(cPedido)
		aCab:={{"C7_EMISSAO" ,ctod(cDia+"/"+cMes+"/"+cAno)    ,Nil},; // Data de Emissao
		{"C7_FORNECE" ,aRet[2] ,Nil},; // Fornecedor
		{"C7_LOJA"    ,aRet[3] ,Nil},; // Loja do Fornecedor
		{"C7_COND"    ,aRet[4] ,Nil},; // Condicao de pagamento
		{"C7_CONTATO" ,"               "							   ,Nil},; // Contato
		{"C7_FILENT"  ,""  											   ,Nil}} // Filial Entrega
	Else
		aCab:={{"C7_NUM" ,cPedido  ,Nil},; // Data de Emissao
		{"C7_EMISSAO" ,ctod(cDia+"/"+cMes+"/"+cAno)  		   ,Nil},; // Data de Emissao
		{"C7_FORNECE" ,aRet[2] ,Nil},; // Fornecedor
		{"C7_LOJA"    ,aRet[3] ,Nil},; // Loja do Fornecedor
		{"C7_COND"    ,aRet[4] ,Nil},; // Condicao de pagamento
		{"C7_CONTATO" ,"               "							   ,Nil},; // Contato
		{"C7_FILENT"  ,""  											   ,Nil}} // Filial Entrega
	Endif
Endif
	
if !lImpXml
	if !Empty(cPedido) .and. nOpcao <> 5
		if !MsgYesNo(STR0019+Iif(!Empty(cPedJD),cPedJD,aRet[5])+STR0020,STR0021)
			Return(.f.)
		Endif
	Endif
Endif
For nCont := 1 to Len(oWS:oOrderStatusReturn:OWSOrderLines:OWSOrderLine)
	
	
	oAuxObj := oWS:oOrderStatusReturn:OWSOrderLines:oWSOrderLine[nCont]
	cProduto := FM_SQL("SELECT SB1.B1_COD FROM "+RetSQLName("SB1")+" SB1 WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.B1_COD = '"+oAuxObj:cpartNumber+"' AND SB1.D_E_L_E_T_=' '")
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cProduto)
	cLocal   := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
	cUM      := SB1->B1_UM
	if Empty(cProduto)
		//    	MsgInfo("Produto "+oAuxObj:clineNumber+" não encontrado")
		Loop
	Endif
	
	an := at(",",oAuxObj:cextendedPrice)
	nValor := substr(oAuxObj:cextendedPrice,1,an-1)+"."+substr(oAuxObj:cextendedPrice,an+1,len(oAuxObj:cextendedPrice))
	
	//	if val(nValor) <= 0 .and. !(Alltrim(oAuxObj:cstatus) $ "CANC_STATUS/CANCELLED")
	//		loop
	//	endif
	
	if val(nValor) == 0 .and. !(Alltrim(oAuxObj:cstatus) $ "CANC_STATUS/CANCELLED")
		if Alltrim(cProduto) <> Alltrim(oWS:oOrderStatusReturn:OWSOrderLines:oWSOrderLine[nCont+1]:cpartnumber)
			dbSelectArea("SC7")
			dbSetOrder(4)
			if dbSeek(xFilial("SC7")+cProduto+cPedido)
				if !lImpXml
					if MsgYesNo(STR0083+CHR(13)+ CHR(10)+STR0075+cProduto)
						RecLock("SC7",.F.,.T.)
						dbdelete()
						MsUnlock()
					Endif
				Else
					RecLock("SC7",.F.,.T.)
					dbdelete()
					MsUnlock()
				Endif	
			Endif
			loop
		Else
			loop
		Endif
	endif
	
	if Alltrim(oAuxObj:cstatus) $ "CANCELLED/CANC_STATUS"
		lCancel := .t.
	Else
		lCancel := .f.
	Endif

	cStatusPed := OJD10GTSTS(oAuxObj:cstatus)
	
	
	if Empty(cPedido) .and. !lCancel
		if lItePed
			aadd(aItem,{{"C7_ITEM"   , strzero(nCont,4)    ,Nil},; //Numero do Item
			{"C7_PRODUTO", cProduto               ,Nil},; //Codigo do Produto
			{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
			{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
			{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
			{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
			{"C7_FLUXO"  , "S"                                    ,Nil},; //Fluxo de Caixa (S/N)
			{"C7_LOCAL"  , cLocal                                 ,Nil},; //Localizacao
			{"C7_STATUS" , cStatusPed                             ,Nil},; //Status do Pedido
			{"C7_TIPPED" , cTpPed                                 ,Nil},; //Tipo do Pedido
			{"C7_COND"   , cCond                                  ,Nil},; //Condicao de pagamento
			{"C7_ITEPED" , oAuxObj:clineNumber				         ,Nil},; //Item do pedido
			{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco Total
			{"C7_PEDFAB" , oWS:oOrderStatusReturn:cordernumber    ,Nil}}) //Pedido
      Else
			aadd(aItem,{{"C7_ITEM"   , strzero(nCont,4)    ,Nil},; //Numero do Item
			{"C7_PRODUTO", cProduto               ,Nil},; //Codigo do Produto
			{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
			{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
			{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
			{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
			{"C7_FLUXO"  , "S"                                    ,Nil},; //Fluxo de Caixa (S/N)
			{"C7_LOCAL"  , cLocal                                 ,Nil},; //Localizacao
			{"C7_STATUS" , cStatusPed                             ,Nil},; //Status do Pedido
			{"C7_TIPPED" , cTpPed                                 ,Nil},; //Tipo do Pedido
			{"C7_COND"   , cCond                                  ,Nil},; //Condicao de pagamento
			{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco Total
			{"C7_PEDFAB" , oWS:oOrderStatusReturn:cordernumber    ,Nil}}) //Pedido
	   Endif
	Else
		//		oAuxObj := oWS:oOrderStatusReturn:OWSOrderLines:oWSOrderLine[nCont]
		//		cProduto := FM_SQL("SELECT SB1.B1_COD FROM "+RetSQLName("SB1")+" SB1 WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.B1_CODFAB='"+oAuxObj:clineNumber+"' AND SB1.D_E_L_E_T_=' '")
		if lCancel
			dbSelectArea("SC7")
			dbSetOrder(4)
			if dbSeek(xFilial("SC7")+cProduto+cPedido)
				RecLock("SC7",.F.,.T.)
				dbdelete()
				MsUnlock()
			Endif
		Else
			if !lCancel
				lAchou := .t.
				dbSelectArea("SB1")
				aadd(aVetItGrv,{cProduto,"",cPedido})
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+cProduto)
				dbSelectArea("SC7")
				dbSetOrder(4)
				if !dbSeek(xFilial("SC7")+cProduto+cPedido)
					if !lImpXml
						if MsgYesNo(STR0084+CHR(13)+ CHR(10)+STR0075+cProduto+" - "+SB1->B1_DESC)
							lAchou := .t.
						Else
							lAchou := .f.
						Endif
					Else
						lAchou := .t.
					Endif
				Else
					If aScan(aVetItGrv,{|x| x[1]+x[2]+x[3] == cProduto+SC7->C7_ITEM+cPedido } ) == 0
						aVetItGrv[len(aVetItGrv),2] := SC7->C7_ITEM
						lAchou := .f.
					Else
						While .t.
							
							SC7->(DbSkip())
							If SC7->C7_PRODUTO+Alltrim(SC7->C7_NUM) == cProduto+Alltrim(cPedido)
								If aScan(aVetItGrv,{|x| x[1]+x[2]+x[3] == cProduto+SC7->C7_ITEM+cPedido } ) == 0
									lAchou := .f.
									aVetItGrv[len(aVetItGrv),2] := SC7->C7_ITEM
									Exit
								Endif
							Else
								lAchou := .t.
								Exit
							Endif
							
						Enddo
					Endif
				Endif
				if lAchou
					//					dbSelectArea("SC7")
					//					dbSetOrder(1)
					//					dbSeek(xFilial("SC7")+cPedido)
					//					While !Eof() .and. SC7->C7_FILIAL == xFilial("SC7") .and. SC7->C7_NUM == cPedido
					//						nItem := SC7->C7_ITEM
					//						dbSelectArea("SC7")
					//						dbSkip()
					//					Enddo
					nItem := strzero(val(nItem)+1,4)
					
					aVetItGrv[len(aVetItGrv),2] := SC7->C7_ITEM
					
					if lItePed
						aadd(aItem,{{"C7_ITEM", nItem   ,Nil},; //Codigo do Produto
						{"C7_PRODUTO", cProduto                ,Nil},; //Codigo do Produto
						{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
						{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
						{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
						{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
						{"C7_FLUXO"  , "S"                            			,Nil},; //Fluxo de Caixa (S/N)
						{"C7_LOCAL"  , cLocal                						,Nil},; //Localizacao
						{"C7_STATUS"  , cStatusPed                				,Nil},; //Status do Pedido
						{"C7_TIPPED"  , cTpPed                						,Nil},; //Tipo do Pedido
						{"C7_COND"   , cCond                						,Nil},; //Condicao de pagamento
						{"C7_ITEPED" , oAuxObj:clineNumber				         ,Nil},; //Item do pedido
						{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco Total
						{"C7_PEDFAB"  , oWS:oOrderStatusReturn:cordernumber   ,Nil}}) //Pedido
				   Else
						aadd(aItem,{{"C7_ITEM", nItem   ,Nil},; //Codigo do Produto
						{"C7_PRODUTO", cProduto                ,Nil},; //Codigo do Produto
						{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
						{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
						{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
						{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
						{"C7_FLUXO"  , "S"                            			,Nil},; //Fluxo de Caixa (S/N)
						{"C7_LOCAL"  , cLocal                						,Nil},; //Localizacao
						{"C7_STATUS"  , cStatusPed                				,Nil},; //Status do Pedido
						{"C7_TIPPED"  , cTpPed                						,Nil},; //Tipo do Pedido
						{"C7_COND"   , cCond                						,Nil},; //Condicao de pagamento
						{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco Total
						{"C7_PEDFAB"  , oWS:oOrderStatusReturn:cordernumber   ,Nil}}) //Pedido
				   Endif
				Else 
            
					if SC7->C7_QUANT == val(oAuxObj:cquantity) .AND. SC7->C7_PRECO == val(nValor)/val(oAuxObj:cquantity) .AND. SC7->C7_DATPRF == ctod(cDia+"/"+cMes+"/"+cAno) .AND. ;
						Alltrim(SC7->C7_STATUS) == Alltrim(cStatusPed) .AND. Alltrim(SC7->C7_TIPPED) == Alltrim(cTpPed) .AND. SC7->C7_ITEPED == oAuxObj:clineNumber .AND. ;
						Alltrim(SC7->C7_PEDFAB) == Alltrim(oWS:oOrderStatusReturn:cordernumber) .AND. SC7->C7_TOTAL == val(nValor)		
						Loop						
					Endif	
					if SC7->C7_QUJE > val(oAuxObj:cquantity) .Or. SC7->C7_QTDACLA > val(oAuxObj:cquantity)
						Loop
					Endif	

					nItema := SC7->C7_ITEM
					if lItePed
						aadd(aItem,{{"C7_ITEM", nItema   ,Nil},; //Codigo do Produto
						{"C7_PRODUTO", cProduto                ,Nil},; //Codigo do Produto
						{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
						{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
						{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
						{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
						{"C7_FLUXO"  , "S"                           			,Nil},; //Fluxo de Caixa (S/N)
						{"C7_LOCAL"  , cLocal                						,Nil},; //Localizacao
						{"C7_STATUS"  , cStatusPed             				   ,Nil},; //Status do Pedido
						{"C7_TIPPED"  , cTpPed              					   ,Nil},; //Tipo do Pedido
						{"C7_COND"   , cCond               							,Nil},; //Condicao de pagamento
						{"C7_ITEPED" , oAuxObj:clineNumber				         ,Nil},; //Item do pedido
						{"C7_PEDFAB"  , oWS:oOrderStatusReturn:cordernumber   ,Nil},;
						{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco
						{"C7_REC_WT"  , SC7->(Recno())                			,Nil}}) //Pedido
					Else
						aadd(aItem,{{"C7_ITEM", nItema   ,Nil},; //Codigo do Produto
						{"C7_PRODUTO", cProduto                ,Nil},; //Codigo do Produto
						{"C7_UM"     , cUM                     ,Nil},; //Unidade de Medida
						{"C7_QUANT"  , val(oAuxObj:cquantity)                 ,Nil},; //Quantidade
						{"C7_PRECO"  , val(nValor)/val(oAuxObj:cquantity)     ,Nil},; //Preco
						{"C7_DATPRF" , ctod(cDia+"/"+cMes+"/"+cAno)           ,Nil},; //Data De Entrega
						{"C7_FLUXO"  , "S"                           			,Nil},; //Fluxo de Caixa (S/N)
						{"C7_LOCAL"  , cLocal                						,Nil},; //Localizacao
						{"C7_STATUS"  , cStatusPed             				   ,Nil},; //Status do Pedido
						{"C7_TIPPED"  , cTpPed              					   ,Nil},; //Tipo do Pedido
						{"C7_COND"   , cCond               							,Nil},; //Condicao de pagamento
						{"C7_PEDFAB"  , oWS:oOrderStatusReturn:cordernumber   ,Nil},;
						{"C7_TOTAL"  , val(nValor)								      ,Nil},; //Preco
						{"C7_REC_WT"  , SC7->(Recno())                			,Nil}}) //Pedido
					Endif
				Endif
			Endif
		Endif
	Endif
Next
if nOpcao == 5
	if !Empty(cPedido)
		dbSelectArea("SC7")
		dbSetOrder(1)
		if dbSeek(xFilial("SC7")+cPedido)
			lMsErroAuto := .f.
			aBkpRotina := aClone(aRotina)
			aRotina := StaticCall(MATA120,MENUDEF)
			MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)},1,aCab,aItem,nOpcao)
			aRotina := aClone(aBkpRotina)
			if lMsErroAuto
				MostraErro()
				RollBackSx8()
				DisarmTransaction()
				Break
			Endif
			MsgInfo(STR0078+CHR(13)+ CHR(10)+STR0079+cPedido)
		Else
			MsgInfo(STR0078+CHR(13)+ CHR(10)+STR0079+cPedido)
		Endif
	Endif
Else        
	if Len(aItem) > 0 
		lMsErroAuto := .f.
		aBkpRotina := aClone(aRotina)
		aRotina := StaticCall(MATA120,MENUDEF)
		MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)},1,aCab,aItem,nOpcao)
		aRotina := aClone(aBkpRotina)
		if lMsErroAuto
			MostraErro()
			RollBackSx8()
			DisarmTransaction()
			Break
		Endif
	Endif
Endif
if !lImpXml
	ONJDRel(,,,"1",oWS:oOrderStatusReturn:cordernumber )
Endif	

Return(.t.)



/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_PergImp | Autor | Thiago                | Data | 18/02/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Criacao das perguntes.								        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_PergImp()
Private aParamBox := {} 
                        
aAdd(aParamBox,{1,STR0026,Space(TamSX3("VE4_PREFAB")[1]),"@!","","VE4PED","",0,.F.}) 
aAdd(aParamBox,{1,STR0086,Space(TamSX3("VE4_CODFOR")[1]),"@!","","SA2",".F.",0,.F.}) 
aAdd(aParamBox,{1,STR0087,Space(TamSX3("VE4_LOJFOR")[1]),"@!","","",".F.",0,.F.}) 
aAdd(aParamBox,{1,STR0027,Space(TamSX3("E4_CODIGO")[1]),"@!","","SE4","",0,.F.}) 
aAdd(aParamBox,{1,STR0023,Space(TamSX3("C7_PEDFAB")[1]),"@!","","","",0,.F.}) 
If !(ParamBox(aParamBox,"",@aRet,,,,,,,,.t.,.t.))
	Return .f.
EndIf      
                         
return


/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | ONJDPedido | Autor | Thiago                | Data | 05/09/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Inclusao/Alteracao do pedido de compras.				        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function ONJDPedido(cAlias,nReg,nOpcX)
//nOpcX := 4

if Empty(SC7->C7_PEDFAB) .OR. ALLTRIM(SC7->C7_PEDFAB) == 'JDPRISM'
	A120Pedido(cAlias,nReg,nOpcX)
Else
	MsgStop(STR0024)
Endif

Return(.t.)


/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | ONJDRel | Autor | Thiago                | Data | 29/01/14 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Relatorio de pedido de compras.				        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function ONJDRel(cAlias,nReg,nOpc,cOpcao,cNumPed)

Local cDesc1		:= STR0030
Local cDesc2 		:=""
Local cDesc3 		:=""
Local aParamBox   := {}
Local aRet        := {}
Local cPedNum     := ""
Private nLin := 0
Private m_Pag:= 1
Private aPag := 1
Private cBkpFilAnt := cFilAnt // salvar cFilAnt
Private nIte := 1
Private cCabec1 := STR0031
Private cCabec2 := STR0032
Private aReturn := { STR0033, 1,STR0034, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho:= "M"           		// P/M/G
Private nCaracter:=15
Private Limite  := 132          		// 80/132/220
Private cTitulo := STR0035  
Private cRetorno := ""
Private cNomeRel:= "OFINJD10"
Private nLastKey:= 0
Default cOpcao  := "0"
Default cNumPed := ""  


cFilant := FWPesqSM0("M0_CODFIL",cEmpAnt)  // Escolher a filial que deseja trabalhar

If Empty(cFilAnt)
	cFilant := cBkpFilAnt
	Return
EndIf

cPedNum := SC7->C7_PEDFAB

if Empty(cNumPed)
	aAdd(aParamBox,{1,STR0023,cPedNum,"@!","","","",0,.F.}) 
	If !(ParamBox(aParamBox,"",@aRet,,,,,,,,.f.,.f.))
		Return .f.
	EndIf 
	cRetorno := aRet[1]     
Endif

cNomeRel := SetPrint(cAlias,cNomeRel,,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27
	
	cFilant := cBkpFilAnt
	Return
	
Endif

SetDefault(aReturn,cAlias)

RptStatus( { |lEnd| ImpONJD010(@lEnd,cNomeRel,cAlias,cOpcao,cNumPed) } , cTitulo )

cFilAnt := cBkpFilAnt

If aReturn[5] == 1
	
	OurSpool( cNomeRel )
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpJD010ºAutor  ³Fabio               º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpONJD010(lEnd,cNomeRel,cAlias,cOpcao,cNumPed)
Local cAliasSC7 := "SQLSC7"
Local nQtd  := 0
Local nTot  := 0
Local nTotG := 0

if cOpcao == "1"
	cPedFab := cNumPed
Else
	cPedFab := cRetorno
Endif

nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomeRel, cTamanho,nCaracter)+1

cQuery := "SELECT  SC7.C7_FILIAL,SC7.C7_PRODUTO,SC7.C7_UM,SC7.C7_QUANT,SC7.C7_PRECO,SC7.C7_TOTAL,SC7.C7_EMISSAO,SC7.C7_FORNECE,SC7.C7_LOJA,SC7.C7_COND,SC7.C7_FILENT,SC7.C7_NUM,SC7.C7_DESCRI,SC7.C7_PEDFAB "
cQuery += "FROM "
cQuery += RetSqlName( "SC7" ) + " SC7 "
cQuery += "WHERE "
cQuery += "SC7.C7_FILIAL='"+ xFilial("SC7")+ "' AND SC7.C7_PEDFAB = '"+cPedFab+"' AND "
cQuery += "SC7.D_E_L_E_T_=' '"

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSC7, .T., .T. )


nLin++

Do While !( cAliasSC7 )->( Eof() )
	
	@ nLin++, 001 pSay ( cAliasSC7 )->C7_FILIAL+space(10-len( ( cAliasSC7 )->C7_FILIAL))+substr(( cAliasSC7 )->C7_PRODUTO,1,12)+" "+substr(( cAliasSC7 )->C7_DESCRI,1,15)+" "+( cAliasSC7 )->C7_NUM+" "+( cAliasSC7 )->C7_UM+" "+;
	transform(( cAliasSC7 )->C7_QUANT,"99999")+" "+transform(( cAliasSC7 )->C7_PRECO,"@E 9999,999.99")+" "+transform(( cAliasSC7 )->C7_TOTAL,"@E 9999,999.99")+" "+transform(stod(( cAliasSC7 )->C7_EMISSAO),"@D")+" "+( cAliasSC7 )->C7_FORNECE+" "+;
	( cAliasSC7 )->C7_LOJA+" "+( cAliasSC7 )->C7_COND+"    "+( cAliasSC7 )->C7_FILENT+space(10-len(( cAliasSC7 )->C7_FILENT))+( cAliasSC7 )->C7_PEDFAB
	
	
	nQtd  += ( cAliasSC7 )->C7_QUANT
	nTot  += ( cAliasSC7 )->C7_PRECO
	nTotG += ( cAliasSC7 )->C7_TOTAL
	
	dbSelectArea(cAliasSC7)
	( cAliasSC7 )->(dbSkip())
	
Enddo
nLin++
@ nLin++, 000 pSay Repl("-",132)
@ nLin++, 027 pSay STR0072+transform(nQtd,"99999")+" "+transform(nTot,"@E 9999,999.99")+" "+transform(nTotG,"@E 9999,999.99")
@ nLin++, 000 pSay Repl("-",132)

( cAliasSC7 )->( dbCloseArea() )


Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OJD010VLD ³ Autor ³ Thiago 							³ Data ³ 22/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao do campo C7_TIPPED.						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OJD010VLD(cFornec,cLoja)
Local i := 0
if FUNNAME() == "OFINJD10" // estava bugando jdprism
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+cFornec+cLoja)
	dbSelectArea("VE4")
	dbSetOrder(2)
	if dbSeek(xFilial("VE4")+SA2->A2_CGC)
		cMarca := VE4->VE4_PREFAB
	Else
		MsgStop(STR0039)
		Return(.f.)
	Endif
	dbSelectArea("VEJ")
	dbSetOrder(1)
	if !dbSeek(xFilial("VEJ")+cMarca+M->C7_TIPPED)
		MsgStop(STR0040)
		Return(.f.)
	Endif
	if type("aCols") <> "U"
		For i := 1 to Len(aCols)
			aCols[i,fg_posvar("C7_TIPPED","aHeader")] := M->C7_TIPPED
		Next
	Endif
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OJD010TP  ³ Autor ³ Thiago 	    		      		³ Data ³ 22/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de mais de um tipo de pedido para o pedido de compra         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function OJD010TP(nLin)

if FUNNAME() == "OFINJD10" // estava bugando jdprism
	if Len(aCols) > 1
		if nLin <> 1
			if !aCols[nLin-1,Len(aCols[nLin-1])] .and. !Empty(aCols[nLin-1,fg_posvar("C7_TIPPED","aHeader")])
				if aCols[nLin-1,fg_posvar("C7_TIPPED","aHeader")] <> M->C7_TIPPED
					MsgStop(STR0041)
					Return(.f.)
				Endif
			EndIf
		Else
			If !aCols[nLin+1,Len(aCols[nLin+1])] .and. !Empty(aCols[nLin+1,fg_posvar("C7_TIPPED","aHeader")])
				if aCols[nLin+1,fg_posvar("C7_TIPPED","aHeader")] <> M->C7_TIPPED
					MsgStop(STR0041)
					Return(.f.)
				Endif
			EndIf
		Endif
	Endif
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OJD10K10    ³ Autor ³ Thiago 	    	          		  ³ Data ³ 12/08/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta de peças chamada pelo F10.										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OJD10K10()

if readvar() == "M->C7_PRODUTO"
	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(xFilial("SB1")+M->C7_PRODUTO)
	
	lRetorno := OFIXC001(SB1->B1_COD)
	M->C7_PRODUTO := SB1->B1_COD
	aCols[n,fg_posvar("C7_PRODUTO","aHeader")] := M->C7_PRODUTO
Endif

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OJD10K11    ³ Autor ³ Thiago 	    	          		  ³ Data ³ 12/08/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analise do item pelo F11.													        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OJD10K11()

if readvar() == "M->C7_PRODUTO"
	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(xFilial("SB1")+M->C7_PRODUTO)
	OFIOC520(.t.)
Endif

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OJD10GTSTS    ³ Autor ³ Vinicius Gati                 ³ Data ³ 15/10/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ pega o status pro sistema protheus de um status da JD                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OJD10GTSTS(cStatusJD)
	Local cStaProt
	cStatusJD := AllTrim(cStatusJD)
	if cStatusJD == "ACCEPTED"
		cStaProt := STR0042
	Elseif cStatusJD == "AUTOSUB"
		cStaProt := STR0043
	Elseif cStatusJD == "AVAILABLE"
		cStaProt := STR0044
	Elseif cStatusJD == "BACKORDD"
		cStaProt := STR0045
	Elseif cStatusJD == "DLRAVAIL"
		cStaProt := STR0046
	Elseif cStatusJD == "DLRRTD"
		cStaProt := STR0047
	Elseif cStatusJD == "EDITBLE"
		cStaProt := STR0048
	Elseif cStatusJD == "INVSTN"
		cStaProt := STR0049
	Elseif cStatusJD == "ONHOLD"
		cStaProt := STR0050
	Elseif cStatusJD == "PICKED"
		cStaProt := STR0051
	Elseif cStatusJD == "PRTSHP_CD"
		cStaProt := STR0052
	Elseif cStatusJD == "PRTSHP_CD1"
		cStaProt :=  STR0053
	Elseif cStatusJD == "PRTSHP_CD2"
		cStaProt := STR0054
	Elseif cStatusJD == "PRTSHP_CD3"
		cStaProt := STR0055
	Elseif cStatusJD == "PRTSHP_CD4"
		cStaProt := STR0056
	Elseif cStatusJD == "PRTSHP_CD5"
		cStaProt := STR0057
	Elseif cStatusJD == "RLSED"
		cStaProt := STR0058
	Elseif cStatusJD == "ROUTED"
		cStaProt := STR0059
	Elseif cStatusJD == "RTD_CGI"
		cStaProt := STR0060
	Elseif cStatusJD == "RTD_FACT"
		cStaProt := STR0061
	Elseif cStatusJD == "RTD_SUPP"
		cStaProt := STR0062
	Elseif cStatusJD == "SCHEDULED"
		cStaProt := STR0063
	Elseif cStatusJD == "SENT_CGI"
		cStaProt := STR0064
	Elseif cStatusJD == "SENT_FACT"
		cStaProt := STR0065
	Elseif cStatusJD == "SENT_SUPP"
		cStaProt := STR0066
	Elseif cStatusJD == "SHIPPED"
		cStaProt := STR0067
	Elseif cStatusJD == "SUBMITD"
		cStaProt := STR0068
	Elseif cStatusJD == "SUSPENDED"
		cStaProt := STR0069
	Elseif cStatusJD == "TOBEPICKD"
		cStaProt := STR0070
	Elseif cStatusJD == "UNSUB"
		cStaProt := STR0071
	Endif
Return cStaProt
