#include "rwmake.ch"
#include "kexa200.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA200  |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de batimento do caixa                               |
+----------+------------------------------------------------------------|
|Funcao    | Limpar a base de dados do cliente, eliminando todos os     |
|          | registros com data anterior a informada.                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1122 - MARCOS FARINELI       Data Solicit:             |
|Solicitante : LEANDRO DEGASPARI                                        |
|Alteracoes  : LOCALIZACAO PARA CHILE - INCLUSAO DE NOVA CHAMADA PARA   |
|              FUNCAO QUE TRATA DE MULTIPLAS MOEDAS                     |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA200()

Local j , i

PRIVATE nOp
PRIVATE cCaixa, cAgCx,cNomeCx, cCadastro
PRIVATE aRotina
PRIVATE dDtFecha, dDtAtual

nOp       := 2
cCaixa    := CriaVar("A6_COD")
cNomeCx   := CriaVar("A6_NOME")
cAgCx     := CriaVar("A6_AGENCIA")
dDtFecha  := dDataBase
dDtAtual  := dDataBase

CriaSXB()

//
// Monta aRotina para tela de browse, caso seja chamado pelo menu
//
dbSelectArea("PB6")
dbSetOrder(1)
#IFNDEF TOP
   RetIndex("PB6")
#ENDIF 
cCadastro := STR022

aRotina := { {STR012 , 'KEXA201("V")' , 0 , 1},;
{STR013 , 'KEXA201("A")' , 0 , 2},;
{STR014 , 'KEXA201("I")' , 0 , 3} }

mBrowse( 6, 1, 22, 75, "PB6")


RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaSXB  |Autor  Marcelo Almeida      | Data    07/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Criar consulta padronizada no SXB                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function CriaSXB()
Local aRegs := {}
Local cSXB	:= "K20"
Local i , j

aArea := GetArea()

If cPaisLoc == "BRA"

	aAdd(aRegs,{cSXB,"1","01","DB",STR026,STR026,STR026,"SA6"})          // Base de Dados
	aAdd(aRegs,{cSXB,"2","01","01",STR026,STR026,STR026,""})             // Indice
	AAdd(aRegs,{cSXB,"4","01","01",STR027,STR027,STR027,"A6_COD"})       // Campos
	aAdd(aRegs,{cSXB,"4","01","02",STR028,STR028,STR028,"A6_NOME"})
	aAdd(aRegs,{cSXB,"5","01","01","                   ","                   ","                   ","SA6->A6_COD"})   // Retorno
	
Else		//Chile - Mexico - Venezuela
	
	cSXB := "K21"
	aAdd(aRegs,{cSXB,"1","01","DB",STR026,STR026,STR026,"SA6"})          // Base de Dados
	aAdd(aRegs,{cSXB,"2","01","01",STR026,STR026,STR026,""})             // Indice
	AAdd(aRegs,{cSXB,"4","01","01",STR027,STR027,STR027,"A6_COD"})       // Campos
	AAdd(aRegs,{cSXB,"4","01","02",STR027,STR027,STR027,"A6_AGENCIA"})   // Campos
	aAdd(aRegs,{cSXB,"4","01","03",STR028,STR028,STR028,"A6_NOME"})
	aAdd(aRegs,{cSXB,"5","01","01","                   ","                   ","                   ","SA6->A6_COD"})   // Retorno
	aAdd(aRegs,{cSXB,"5","01","02","                   ","                   ","                   ","SA6->A6_AGENCIA"})   // Retorno
	
EndIf // PaisLoc

dbSelectArea("SXB")
If !dbSeek(cSXB)
	For i:=1 to Len(aRegs)
		RecLock("SXB",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Next
Endif

RestArea(aArea)

RETURN()

