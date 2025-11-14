#INCLUDE "WMSA190.CH"  
#include "Protheus.ch"

#DEFINE WMSA19001 "WMSA19001"
#DEFINE WMSA19002 "WMSA19002"

//----------------------------------------------------------
/*/{Protheus.doc} WMSA190
Gravar Numero de Serie nos Enderecos
@author Alex Egydio
@version 2.0
@since 06/02/2001
@param cProduto, Character, (Código do produto)
@param nQtdEndere, Numerico, (Quantidade)
@param cEndereco, Character, (Código do endereço)
@param cOrigLan, Character, (Origem)
@param cLocal, Character, (Armazém)
@param cDoc, Character, (Documento)
@param cSerie, Character, (Serie)
@param cCliFor, Character, (Cliente/Fornecedor)
@param cLoja, Character, (Loja)
/*/
//----------------------------------------------------------
Function WMSA190(cProduto,nQtdEndere,cEndereco,cOrigLan,cLocal,cDoc,cSerie,cCliFor,cLoja)
Local oDlgEsp
Local lRet        := .T.
Local nCntFor     := 0
Local n1CntFo     := 0
Local aVisual     := {}

Private aRotina   := { { OemToAnsi(STR0001),"AxPesqui",0,1},; // Pesquisar
						{ OemToAnsi(STR0002),"AxVisual",0,2},;   // Visualizar
						{ OemToAnsi(STR0003),"AxInclui",0,3},;   // Incluir
						{ OemToAnsi(STR0004),"AxAltera",0,4},;   // Alterar
						{ OemToAnsi(STR0005),"AxDeleta",0,5},;   // Excluir
						{ OemToAnsi(STR0006),"AxAltera",0,6} }   // Outros
Private cCadastro := OemToAnsi(STR0007) // Numero de Serie
Private cAlias    := "D12"
Private nOpcx	    := 6
Private aTela[0][0],aGets[0]
Private aHeader   := {}
Private aCols	    := {}
	If !SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return DLGA190(cProduto,nQtdEndere,cEndereco,cOrigLan,cLocal,cDoc,cSerie,cCliFor,cLoja)
	EndIf
	
	// ExecBlock que retorna um vetor com os numeros de serie
	If ExistBlock('DLGNSERI')
		aCols := ExecBlock('DLGNSERI',.F.,.F.,{cProduto,nQtdEndere,cEndereco,cOrigLan,cLocal,cDoc,cSerie,cCliFor,cLoja})
	EndIf
	// Informar os numeros de serie por digitacao
	If	Empty(aCols)
		If	cProduto == NIL .Or. nQtdEndere == NIL
			Return(aCols)
		EndIf
		// Configura variaveis da Enchoice
		Aadd(aVisual,"D12_PRODUT")
	
		If	cEndereco != NIL .And. ValType(cEndereco)=="C"
			Aadd(aVisual,"D12_ENDORI")
			M->&("D12_ENDORI")	:= cEndereco
		EndIf
	
		Aadd(aVisual,"D12_QTDMOV")
		M->&("D12_PRODUT")	:= cProduto
		M->&("D12_QTDMOV")		:= nQtdEndere
		// aHeader
		SX3->(DbSetOrder(2))
		SX3->(DbSeek("D12_NUMSER"))
		Aadd(aHeader,{ AllTrim(X3Titulo()),sx3->x3_campo,sx3->x3_picture,sx3->x3_tamanho,sx3->x3_decimal,sx3->x3_valid,;
										SX3->X3_USADO,	SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT } )
		SX3->(DbSetOrder(1))
		// aCols
		For nCntFor := 1 To M->D12_QTDMOV
		
			Aadd(aCols,Array(Len(aHeader)+1))
			For n1CntFo := 1 To Len(aHeader)
				aCols[Len(aCols),n1CntFo] := CriaVar(aHeader[n1CntFo,2])
			Next
			aCols[Len(aCols),Len(aHeader)+1] := .F.
	
		Next
		DbSelectArea(cAlias)
	
		DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM 6.5,00 TO 28.5,37
		Zero();MsMGet():New( cAlias, 1, 2,,,,aVisual, {15,1,60,145}, , , , , ,oDlgEsp , ,.T.,.T. )
		//              (nT,nL, nB,  nR, nOpc,     cLinhaOk,       cTudoOk,  cIniCpos,lDeleta, aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,           cDelOk,oWnd)
		MSGetDados():New(60,01,165,145,nOpcx,"Wma190LinOk","Wma190TudOk")
		ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||Iif(Wma190TudOk(),(.T.,oDlgEsp:End()),.T.)},{||aCols := {},oDlgEsp:End()}) CENTERED
	EndIf
Return(aCols)
/*---------------------------------------------------------------------------
---Wma190LinOk
---Nao permite repetir o nr de serie
---Alex Egydio 06/02/2001
---------------------------------------------------------------------------*/
Function Wma190LinOk()
Local lRet	:= .T.
Local nSeek	:= 0
Local nCampo := Ascan(aHeader,{|x| AllTrim(x[2])=="D12_NUMSER"})

	If Empty(aCols[n,nCampo])	// Nao deixe linhas em branco
		Return .F.
	EndIf
	
	nSeek := Ascan(aCols,{|x| x[nCampo]==aCols[n,nCampo] })
	
	If	nSeek > 0 .And. nSeek != n
		WmsMessage(WmsFmtMsg(STR0008,{{"[VAR01]",StrZero(nSeek,3)},{"[VAR02]",StrZero(n,3)}}),WMSA19001) // Número de série duplicado nas linhas [VAR01] e [VAR02].
		lRet := .F.
	EndIf
Return(lRet)
/*---------------------------------------------------------------------------
---Wma190TudOk
---Nao permite sair da MsGetDados sem preencher todos os nrs. de serie.
---Alex Egydio 06/02/2001
---------------------------------------------------------------------------*/
Function Wma190TudOk()
Local lRet		:= .T.
Local nCntFor	:= 0
Local nCampo	:= Ascan(aHeader,{|x| AllTrim(x[2])=="D12_NUMSER"})

	For nCntFor := 1 To Len(aCols)
		If Empty(aCols[nCntFor,nCampo])
			WmsMessage(STR0009,WMSA19002) // Preencha todos os Numeros de Serie.
			lRet := .F.
	  	   Exit
		EndIf
	Next
	
	If	lRet
		lRet := Wma190LinOk()
	EndIf
Return(lRet)