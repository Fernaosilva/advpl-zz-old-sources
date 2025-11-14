#INCLUDE "rwmake.ch"
#include 'protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO15    º Autor ³ AP6 IDE            º Data ³  09/11/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Estru_Comp()
// Variaveis Locais da Funcao
Local cProd	 	:= Space(30)
Local cDescr	:= Space(80)
Local nQuant	:= 0
Local oProd
Local oDescr
local oQuant

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

DEFINE MSDIALOG _oDlg TITLE "Seleciona estrutura 1 nivel para solicitação." FROM 178,181 TO 313,726 PIXEL

	// Cria as Groups do Sistema
	@ 003,004 TO 062,271 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 016,013 Say "Produto :" Size 023,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 016,052 MsGet oProd Var cProd picture '@!' f3 'SB1' Size 090,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 016,148 Button "Busca" Size 033,012 PIXEL OF _oDlg Action(Busca_prod(cProd,@cDescr,@oDescr))
	@ 029,013 Say "Descrição :" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 029,052 MsGet oDescr Var cDescr Size 209,009 COLOR CLR_BLACK PIXEL OF _oDlg when .f.
	@ 042,013 Say "Quantidade :" Size 032,008 COLOR CLR_BLACK PIXEL OF _oDlg	
	@ 042,052 MsGet oQuant Var nQuant picture '999,999,999' Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 054,176 Button "Confirma" Size 037,012 PIXEL OF _oDlg Action(Confirma(cProd,nQuant),_oDlg:end())
	@ 054,223 Button "Sair" Size 037,012 PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ESTRU_COMPºAutor  ³Microsiga           º Data ³  11/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Busca_Prod(cProd,cDesc,oDesc)

DbselectArea("SB1")
Dbsetorder(1)
If Dbseek(xFilial("SB1")+cProd)
	cDesc	:= alltrim(sb1->b1_desc)
	oDesc:refresh()
Else
	// Produto nao encontrado na SB1
	Aviso("Atencao","Produto nao encontrado no cadastro de produtos (SB1). Informe o ADM do sistema deste erro!!!",{"Ok"},2)
endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ESTRU_COMPºAutor  ³Microsiga           º Data ³  11/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Confirma(cProd,nQuant)
local aArea		:= getarea()
local nPosIte	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_ITEM"})
local nPosPrd	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_PRODUTO"})
local nPosQTD	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_QUANT"})
local nPosArm	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_LOCAL"})
local nPosDesc	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_DESCRI"})
local nPosUM	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C1_UM"})
local nUsado	:= len(aHeader)

default	nQuant	:= 1

dbselectarea('SG1')
dbsetorder(1)
if dbseek(xfilial('SG1')+alltrim(cProd))
	//
	DbSelectArea("SX3")
	DbSetOrder(2) // Campo
	//
	//	Limpa o aCols caso tiver alguma sujeira
	//
	aCols	:= {}
	
	dbselectarea('SG1')
	//
	while !eof() .and. alltrim(sg1->g1_cod) == alltrim(cProd)
		//
		DbSelectArea("SX3")
		// Carrega aHead
		//
		AADD(aCols,Array(nUsado+1))
		For nX := 1 to Len(aHeader)
			If DbSeek(aHeader[nX,2])
				aCols[Len(aCols),nX]:=CriaVar(SX3->X3_CAMPO)
			Endif
		Next nX
		aCols[Len(aCols),Len(aHeader)+1]:= .f.
		//
		//
		aCols[len(aCols),nPosIte]	:= strzero(len(aCols),4)
		aCols[len(aCols),nPosPrd]	:= sg1->g1_comp
		aCols[len(aCols),nPosArm]	:= posicione('SB1',1,xfilial('SB1')+sg1->g1_comp,'B1_LOCPAD')
		aCols[len(aCols),nPosDesc]	:= sb1->b1_desc
		aCols[len(aCols),nPosUM]	:= sb1->b1_UM
		aCols[len(aCols),nPosQTD]	:= nQuant * sg1->g1_quant
		//
		aCols[Len(aCols),50]		:= 'SC1'   // PRIMA correção ALTEROU		aCols[Len(aCols),41]		:= 'SC1'
		// PRIMA CANCELOU aCols[Len(aCols),42]		:= 0
		//
		//
		dbselectarea('SG1')
		dbskip()
		//
	enddo
	//
endif

restarea(aArea)
return