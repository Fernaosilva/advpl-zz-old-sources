#include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPto Entrad³SD1100E   ºAutor  ³Microsiga           º Data ³  10/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada, da exclusao do Documento de Entrada,     º±±
±±º          ³ atualizando os custos dos Imoveis (LE8) e os Movimentos dosº±±
±±º          ³ custos (LFB).                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRotina    ³ MATA103 - Documento de Entrada                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Cia City.                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function SD1100E(aParam)
Local _aArea	:=	GetArea() 

Private _cNumLFB	:=	GetSxeNum("LFB","LFB_NUMERO")
Private _cImovel	:=	Space(12)

ConfirmSx8()

dbSelectArea("SD1")
dbSetOrder(1)
If !Empty(SD1->D1_CYPROJE)
	_cDoc		:=	SD1->D1_DOC
	_cSerie		:=	SD1->D1_SERIE
	_cCodigo	:=	SD1->D1_COD
	_cDescri	:=	SD1->D1_CYDESCR
	_cTes		:=	SD1->D1_TES
	_cFornece	:=	SD1->D1_FORNECE
	_cLoja		:=	SD1->D1_LOJA
	_nQtde		:=	SD1->D1_QUANT
	_nVlUnit	:=	SD1->D1_VUNIT
	_nVlTotal	:=	SD1->D1_TOTAL
	_cImovel	:=	SD1->D1_CYPROJE
	_cTpCusto	:=	SD1->D1_CONTA
	_dData		:=	SD1->D1_EMISSAO
	_dDtDigit	:=	SD1->D1_DTDIGIT

	// Somente atualiza quando o produto for caracterizado como Custo
	if alltrim(substr(_cTpCusto,1,1)) == "4" 	
		T_Etapa()
	EndIf
EndIf

RestArea(_aArea)

If (ExistBlock("TPL_SD1100E"))
	ExecBlock("TPL_SD1100E",.F.,.F.,aParam)
Endif

Return
