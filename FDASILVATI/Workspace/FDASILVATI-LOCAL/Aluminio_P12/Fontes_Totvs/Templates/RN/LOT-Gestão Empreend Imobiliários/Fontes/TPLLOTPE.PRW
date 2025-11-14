#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SACI008  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  05/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui titulos a pagar, na empresa corrente, baseado no va-บฑฑ
ฑฑบ          ณ lor da baixa, para os participantes.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixas a Receber                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function SACI008()

If !Posicione("SES",1,xFilial("SES")+SE1->E1_TIPO,"ES_LOTVALI")
	Return .T.
EndIf

If ( nMulta > 0 .Or. nJuros > 0 ) .And. Empty(SE1->E1_CYFLPEN)    // Verifica se o valor da multa eh maior que Zero
	RecLock("SE1",.F.)
	SE1->E1_CYFLPEN	:=	"S"  //Flag de Penalidades (Juros e/ou Multa).
	SE1->E1_CYCMATR	:=	_nTotAcum
	SE1->E1_MULTA	:=	nMulta - _nTotAcum
	MsUnLock()
EndIf

T_CYFINFUN()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM030INC   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  07/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Avisa ao final do cadastro, apenas pra pessoa juridica, queบฑฑ
ฑฑบ          ณos responsaveis devem ser incluidos como contatos(SU5/AC8)  บฑฑ 
ฑฑบ          ณe grava no reg.do conjuge relacionado, o cliente incluido   บฑฑ 
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function M030INC()                     

Local aArea := GetArea(), _cCli, _cLjCli

If SA1->A1_PESSOA == "F" .and. SA1->A1_CYCIVIL == "C" .and. !Empty(SA1->A1_CYCONJU)
   DbSelectArea("SA1")                
   _cCli   := SA1->A1_COD
   _cLjCli := SA1->A1_LOJA
   If SA1->(DbSeek( xFilial("SA1") + SA1->A1_CYCONJU + SA1->A1_CYLJCNJ))
      RecLock("SA1",.F.)
      SA1->A1_CYCONJU := _cCLi
      SA1->A1_CYLJCNJ := _cLjCli
      SA1->(MsUnlock()) 
   Endif
Endif
                      
RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA030TOK  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  30/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada para validacao dos campos.                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function MA030TOK()

Local aArea  := GetArea()
Local _cSexo := M->A1_CYSEXO

Local lRet := .T.

If (M->A1_CYCIVIL $ "CO" .AND. Empty(M->A1_CYCONJU))
	lRet = .F.
	MSGBOX("Obrigat๓rio digita็ใo do c๔njuge.", "Aten็ใo", "OK")
EndIf

If lRet
	If (M->A1_CYCIVIL == "C" .AND. Empty(M->A1_CYRGCAS))
		lRet = .F.
		MSGBOX("Nใo foi informado o regime de casamento.", "Aten็ใo", "OK")
	EndIf
EndIf

If lRet .AND. !Empty(M->A1_CYCONJU)
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1") + M->A1_CYCONJU + M->A1_CYLJCNJ))
	
	If _cSexo == SA1->A1_CYSEXO
		lRet = .F.
		MSGBOX("C๔njuge do mesmo sexo do Titular.", "Aten็ใo", "OK")
	EndIf
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPto EntradณSD1100E   บAutor  ณMicrosiga           บ Data ณ  10/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada, da exclusao do Documento de Entrada,     บฑฑ
ฑฑบ          ณ atualizando os custos dos Imoveis (LE8) e os Movimentos dosบฑฑ
ฑฑบ          ณ custos (LFB).                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ MATA103 - Documento de Entrada                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function SD1100E(aParam)
Local _aArea	:=	GetArea() 

Private _cNumLFB	:=	GetSxeNum("LFB","LFB_NUMERO")
Private _cImovel	:=	Space(12)

ConfirmSx8()

If !Empty(SD1->D1_CYPROJE) .And. SF4->F4_TPLOTCT == "1"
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

	T_Etapa()

EndIf

RestArea(_aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPto Entradณ SD1100I  บ Autor ณCarlos A. Gomes Jr. บ Data ณ  14/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar a tabela de Movimentacao de Custos (LFB), a par- บฑฑ
ฑฑบ          ณ tir do Documento de Entrada, quando existir amarracao com  บฑฑ
ฑฑบ          ณ o cadastro de inventario (LE8).                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ MATA103 - Documento de Entrada                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function SD1100I(aParam)


Private _cNumLFB	:=	GetSxeNum("LFB","LFB_NUMERO")
Private _cImovel	:=	Space(12)

ConfirmSx8()

If !Empty(SD1->D1_CYPROJE) .And. SF4->F4_TPLOTCT == "1"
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
	     
	T_Etapa()

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEtapa     บAutor  ณMicrosiga           บ Data ณ  10/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera registro de contabiliza็ใo dos custos.                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Etapa()

Processa( {|| ProcEtapa() } , 'Atualizando Custo do Empreendimento...' )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcEtapa บAutor  ณMicrosiga           บ Data ณ  10/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera registro de contabiliza็ใo dos custos.                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcEtapa()

Local cQry      := ""
Local cEtapa    := ""
Local cLote     := ""
Local lFindLanc := .T.
Local lLote     := .F.
Local lEtapa    := .F.
Local cCstOrc   := AllTrim(SuperGetMV("MV_LOTORC"))

Local lIsOracle := "ORACLE" $ TCGetDB()
Local aArea     := GetArea()

ProcRegua(5)

IncProc("Verificando Empreendimento...")

dbSelectArea("LE8")
dbSetOrder(1)
If dbSeek(xFilial("LE8") + _cImovel)
	
	_nAreaTotal := LE8->LE8_AREA

    // codigo do empreendimento + etapa + Lote
	cLote := AllTrim(_cImovel)
	
    // codigo do empreendimento + etapa
	cEtapa := Left(cLote,2)
	                          
	If Len(cLote) > 2
		lLote  := .T.
		lEtapa := .F.
	Else 
		If Len(cEtapa) > 1
			lLote  := .F.
			lEtapa := .T.
		Else
			lLote  := .F.
			lEtapa := .F.
		EndIf
	EndIf
	
	IncProc("Gerando arquivo analํtico para LOTES...")

	cQry := "SELECT R_E_C_N_O_, LE8_STATUS, LE8_COD COD,"
	If Inclui
		cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
	Else
		cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
	EndIf
	cQry += " CUSTO FROM " + RetSQLName("LE8") 
	cQry += " WHERE D_E_L_E_T_ <> '*' "
	cQry += " AND LE8_FILIAL  = '" + xFilial("LE8") + "'"
	If lIsOracle
		If Len(cLote) > 2
	    	cQry += " AND TRIM(LE8_COD) = '" + cLote +"' "
	 	Else
	 		If Len(cEtapa) > 1
	    		cQry += " AND SUBSTR(TRIM(LE8_COD),1,2) = '" + cEtapa + "' "
	 		Else
	    		cQry += " AND SUBSTR(TRIM(LE8_COD),1,1) = '" + left(cEtapa,1) + "' "
	   		EndIf
	   	EndIf
	   	cQry += " AND LENGTH(TRIM(LE8_COD)) > 2 "
	    	
	Else
		If Len(cLote) > 2
	    	cQry += " AND LTRIM(LE8_COD) = '" + cLote +"' "
	 	Else
	 		If Len(cEtapa) > 1
	    		cQry += " AND Left(LTRIM(LE8_COD),2) = '" + cEtapa + "' "
	 		Else
	    		cQry += " AND Left(LTRIM(LE8_COD),1) = '" + left(cEtapa,1) + "' "
	   		EndIf
	   	EndIf
		cQry += " AND LEN(RTRIM(LTRIM(LE8_COD))) > 2"
	EndIF

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBTMP", .F., .T.)
	TRBTMP->(DbGoTop())

	// ATUALIZA LOTE
	Do While !TRBTMP->(Eof())
		RecLock("LFB",.T.)
		LFB->LFB_FILIAL := xFilial("LFB")
		LFB->LFB_PROJET := TRBTMP->COD
		LFB->LFB_CUSTO  := TRBTMP->CUSTO
		LFB->LFB_PRODUT := _cCodigo
		LFB->LFB_DESCRI := _cDescri
		LFB->LFB_TES    := _cTes 
		LFB->LFB_DOC    := _cDoc
		LFB->LFB_SERIE  := _cSerie
		LFB->LFB_FORNEC := _cFornece
		LFB->LFB_LOJA   := _cLoja
		LFB->LFB_EMISSA := _dData
		LFB->LFB_DIGITA := _dDtDigit
		LFB->LFB_TPCUST := _cTpCusto
		LFB->LFB_OPERAC := Iif(Inclui,"C","D")			
		LFB->LFB_NUMERO := _cNumLFB
		LFB->LFB_TPLANC := "A"
		MsUnLock()

		LE8->(DbGoTo(TRBTMP->R_E_C_N_O_))
		RecLock("LE8",.F.)
		LE8->LE8_CUSTO  += ( (LE8->LE8_AREA / _nAreaTotal) * _nVlTotal ) * Iif(Inclui,1,-1)
		If LE8->LE8_CUSINI == 0
			LE8->LE8_CUSINI := LE8_CUSTO
		EndIf
		MsUnLock()
		
		If TRBTMP->LE8_STATUS == "CA"
			LFA->(DbSetOrder(3))
			lFindLanc := LFA->(DbSeek(xFilial("LFA")+TRBTMP->COD+"NFEVEN"+_cFornece+_cLoja+_cSerie+_cDoc))
			RecLock("LFA",!lFindLanc)
			If !lFindLanc
				LFA->LFA_FILIAL := xFilial("LFA")
				LFA->LFA_IMOVEL := TRBTMP->COD
				LFA->LFA_TIPO   := "NFEVEN"
				LFA->LFA_FORNEC := _cFornece
				LFA->LFA_LOJAFO := _cLoja
				LFA->LFA_SERIE  := _cSerie
				LFA->LFA_DOC    := _cDoc
			EndIf
			LFA->LFA_DATA   := dDataBase
			LFA->LFA_CUSTO  += TRBTMP->CUSTO
			LFA->LFA_DTMOVM := _dData
			MsUnLock()

			If Right(cCstOrc,1) == "N"
				RecLock("LE8",.F.)
				LE8->LE8_SLDCST += ( (LE8->LE8_AREA / _nAreaTotal) * _nVlTotal ) * Iif(Inclui,1,-1)
				MsUnLock()
			EndIf
			
			//NOTA FISCAL FASE II - Redistribui็ใo de custos com parcelas passadas ja pagas
			If Inclui
				cQry := "SELECT SUM(LFA_CUSTO)/MAX(LFA_BASE) ACUMULADO FROM "+RetSQLName("LFA")
				cQry += " WHERE LFA_IMOVEL = '"+TRBTMP->COD+"' AND SUBSTRING(LFA_TIPO,1,2) = 'BX'"
				cQry += " AND LFA_CUSTO <> 0 AND LFA_BASE <> 0"
				cQry += " AND D_E_L_E_T_ <> '*' AND LFA_FILIAL  = '"+xFilial("LFA")+"'"
				cQry := ChangeQuery(cQry)
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBPCU", .F., .T.)
				TRBPCU->(DbGoTop())
				If !TRBPCU->(Eof())
					RecLock("LFA",.T.)
					LFA->LFA_FILIAL := xFilial("LFA")
					LFA->LFA_DATA   := dDataBase
					LFA->LFA_IMOVEL := TRBTMP->COD
					LFA->LFA_BASE   := LE8->LE8_CUSTO
					LFA->LFA_CUSTO  := Round(TRBPCU->ACUMULADO * TRBTMP->CUSTO,2)
					LFA->LFA_DTMOVM := dDataBase
					LFA->LFA_FORNEC := _cFornece
					LFA->LFA_LOJAFO := _cLoja
					LFA->LFA_SERIE  := _cSerie
					LFA->LFA_DOC    := _cDoc
					LFA->LFA_TIPO   := "BXCNFE"
					MsUnLock()
					
					If Right(cCstOrc,1) == "N"
						RecLock("LE8",.F.)
						LE8->LE8_SLDCST -= LFA->LFA_CUSTO
						MsUnLock()
					EndIf
				EndIF
				TRBPCU->(DbCloseArea())
			Else
				LFA->(DbSetOrder(3))
				If LFA->(DbSeek(xFilial("LFA")+TRBTMP->COD+"BXCNFE"+_cFornece+_cLoja+_cSerie+_cDoc))
					If Right(cCstOrc,1) == "N"
						RecLock("LE8",.F.)
						LE8->LE8_SLDCST += LFA->LFA_CUSTO
						MsUnLock()
					EndIf
					RecLock("LFA",.F.)
					LFA->(DbDelete())
					MsUnLock()
				EndIf
			EndIf
		EndIf
		
		TRBTMP->(DbSkip())
	EndDo
	TRBTMP->(DbCloseArea())
	
	IncProc("Gerando arquivo analํtico para ETAPAS...")

	// ATUALIZA ETAPA
	cQry := "SELECT R_E_C_N_O_, LE8_COD COD,"

	If lLote	
		If Inclui
			cQry += "( " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			cQry += "( " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
	Else
		If Inclui
			cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
	
	EndIf

	cQry += " CUSTO FROM " + RetSQLName("LE8") + " LE8"
	cQry += " WHERE LE8.D_E_L_E_T_ <> '*' "
	cQry += " AND LE8.LE8_FILIAL  = '" + xFilial("LE8") + "'"
                              
	If lIsOracle
    	If Len(cEtapa) == 2
	    	cQry += " AND TRIM(LE8_COD) = '" 
	    Else
	    	cQry += " AND SUBSTR(TRIM(LE8_COD),1,1) = '"
	    EndIf
	    cQry += cEtapa + "' "
		cQry += " AND LENGTH(TRIM(LE8_COD)) = 2"
	Else
    	If Len(cEtapa) == 2
	    	cQry += " AND LTRIM(LE8_COD) = '"
	    Else
	    	cQry += " AND Left(LTRIM(LE8_COD),1) = '" 
	    EndIf
	    cQry += cEtapa + "' "
		cQry += " AND LEN(RTRIM(LTRIM(LE8_COD))) = 2"
	EndIF

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBTMP", .F., .T.)
	TRBTMP->(DbGoTop())

	Do While !TRBTMP->(Eof())
		RecLock("LFB",.T.)
		LFB->LFB_FILIAL := xFilial("LFB")
		LFB->LFB_PROJET := TRBTMP->COD
		LFB->LFB_CUSTO  := TRBTMP->CUSTO
		LFB->LFB_PRODUT := _cCodigo
		LFB->LFB_DESCRI := _cDescri
		LFB->LFB_TES    := _cTes 
		LFB->LFB_DOC    := _cDoc
		LFB->LFB_SERIE  := _cSerie
		LFB->LFB_FORNEC := _cFornece
		LFB->LFB_LOJA   := _cLoja
		LFB->LFB_EMISSA := _dData
		LFB->LFB_DIGITA := _dDtDigit
		LFB->LFB_TPCUST := _cTpCusto
		LFB->LFB_OPERAC := Iif(Inclui,"C","D")			
		LFB->LFB_NUMERO := _cNumLFB
		LFB->LFB_TPLANC := "A"
		MsUnLock()

		LE8->(DbGoTo(TRBTMP->R_E_C_N_O_))
		RecLock("LE8",.F.)
    	If Len(cEtapa) == 2
	    	LE8->LE8_CUSTO  += ( _nVlTotal ) * Iif(Inclui,1,-1)
	    Else
	    	LE8->LE8_CUSTO  += ( (LE8->LE8_AREA / _nAreaTotal) * _nVlTotal ) * Iif(Inclui,1,-1)
	    EndIf
		
		If LE8->LE8_CUSINI == 0
			LE8->LE8_CUSINI := LE8_CUSTO
		EndIf
		MsUnLock()

		TRBTMP->(DbSkip())

	EndDo	
	TRBTMP->(DbCloseArea())	

	IncProc("Gerando arquivo analํtico para EMPREENDIMENTO...")

	// ATUALIZA EMPREENDIMENTO
	cQry := "SELECT R_E_C_N_O_, LE8_COD COD,"
	If (lLote .OR. lEtapa)	
		If Inclui
			cQry += "( " + ALLTRIM(STR(_nVlTotal)) + " )" 
		Else
			cQry += "( " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
	Else
		If Inclui	
			cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else	   
			cQry += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)"
		EndIf
	
	EndIf
	cQry += " CUSTO FROM " + RetSQLName("LE8") + " LE8"
	cQry += " WHERE LE8.D_E_L_E_T_ <> '*' "
	cQry += " AND LE8.LE8_FILIAL  = '" + xFilial("LE8") + "'"
	If lIsOracle
	    cQry += " AND TRIM(LE8_COD) = '" + Left(AllTrim(_cImovel),1) +"' "
		cQry += " AND LENGTH(TRIM(LE8_COD)) = 1"
	Else
	    cQry += " AND LTRIM(LE8_COD) = '" + Left(lTrim(_cImovel),1) +"' "
		cQry += " AND LEN(RTRIM(LTRIM(LE8_COD))) = 1 "
	EndIF

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBTMP", .F., .T.)
	TRBTMP->(DbGoTop())
   	
   	Do While !TRBTMP->(Eof())
		RecLock("LFB",.T.)
		LFB->LFB_FILIAL := xFilial("LFB")
		LFB->LFB_PROJET := TRBTMP->COD
		LFB->LFB_CUSTO  := TRBTMP->CUSTO
		LFB->LFB_PRODUT := _cCodigo
		LFB->LFB_DESCRI := _cDescri
		LFB->LFB_TES    := _cTes 
		LFB->LFB_DOC    := _cDoc
		LFB->LFB_SERIE  := _cSerie
		LFB->LFB_FORNEC := _cFornece
		LFB->LFB_LOJA   := _cLoja
		LFB->LFB_EMISSA := _dData
		LFB->LFB_DIGITA := _dDtDigit
		LFB->LFB_TPCUST := _cTpCusto
		LFB->LFB_OPERAC := Iif(Inclui,"C","D")
		LFB->LFB_NUMERO := _cNumLFB
		LFB->LFB_TPLANC := "A"
		MsUnLock()

		LFA->(DbSetOrder(3))
		lFindLanc := LFA->(DbSeek(xFilial("LFA")+TRBTMP->COD+"NFETOT"+_cFornece+_cLoja+_cSerie+_cDoc))
		RecLock("LFA",!lFindLanc)
		If !lFindLanc
			LFA->LFA_FILIAL := xFilial("LFA")
			LFA->LFA_IMOVEL := TRBTMP->COD
			LFA->LFA_TIPO   := "NFETOT"
			LFA->LFA_FORNEC := _cFornece
			LFA->LFA_LOJAFO := _cLoja
			LFA->LFA_SERIE  := _cSerie
			LFA->LFA_DOC    := _cDoc
		EndIf
		LFA->LFA_DATA   := dDataBase
		LFA->LFA_CUSTO  += TRBTMP->CUSTO
		LFA->LFA_DTMOVM := _dData
		MsUnLock()
		
		LE8->(DbGoTo(TRBTMP->R_E_C_N_O_))
		RecLock("LE8",.F.)
		If (lLote .OR. lEtapa)	
			LE8->LE8_CUSTO  += ( _nVlTotal ) * Iif(Inclui,1,-1)
		Else
			LE8->LE8_CUSTO  += ( (LE8->LE8_AREA / _nAreaTotal) * _nVlTotal ) * Iif(Inclui,1,-1)
		EndIf
		If LE8->LE8_CUSINI == 0
			LE8->LE8_CUSINI := LE8_CUSTO
		EndIf
		MsUnLock()
		
		TRBTMP->(DbSkip())

	EndDo
	TRBTMP->(DbCloseArea())	

	IncProc("Fim de Processamento...")

EndIf
	
RestArea(aArea)

Return         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT130FOR  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  25/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada, para verificar se o cadastro de fornece- บฑฑ
ฑฑบ          ณ dores nao existe pendencia contabil.                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function MT130FOR

Local i,j
Local _aForn	:=	{}


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega todos os fornecedores ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

x:= Len(PARAMIXB)

For i := 1 To x
	
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2") + PARAMIXB[i][1] +  PARAMIXB[i][2]  )
	
	If Empty( SA2->A2_CONTA ) .Or.  Empty(SA2->A2_NATUREZ)
		PARAMIXB[i][1]	:= Space(06)
		MsgInfo("Pend๊ncia de cadastro, nใo encontrado: " + IIF(Empty(SA2->A2_CONTA),"CONTA ","") + IIF(Empty(alltrim(SA2->A2_CONTA+SA2->A2_NATUREZ)),"e ","") + IIF(Empty(SA2->A2_NATUREZ),"NATUREZA ","") + "para o fornecedor " + SA2->A2_NREDUZ)
	EndIf
	
Next i

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Array com os fornecedores validos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

For j := 1 To x

	If !Empty( PARAMIXB[j][1] )
		aAdd ( _aForn, { PARAMIXB[j][1] , PARAMIXB[j][2] } )
	EndIf

Next j

Return( _aForn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA070CHK  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  14/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Nao permitir que efetuem baixas antes da ultima baixa      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070CHK

Local _lRet      := .T.
Local _aAreaAtu  := GetArea()
Local _aAreaSE1  := SE1->(GetArea())
Local _aAreaLEB  := LEB->(GetArea())
Local _aAreaLF7  := LF7->(GetArea())

Local  _cPrefixo :=	SE1->E1_PREFIXO
Local  _cNum     :=	SE1->E1_NUM
Local  _cParcela :=	SE1->E1_PARCELA
Local  _dVencRea :=	SE1->E1_VENCREA



// Verifica quando ja foi feito alguma baixa parcial para o titulo, se a baixa que 
// esta sendo feita agora e superior a data da ultima baixa
If dDataBase < SE1->E1_BAIXA
	_lRet	:=	.F.
   	Aviso("Atencao!","Ultima baixa realizada em " + Dtoc(SE1->E1_BAIXA), {"Ok"} )
EndIf

// Verifica se existe alguma parcela com vencimento inferior ao da parcela que esta
// sendo baixada agora.
If _lRet .AND. SE1->E1_CYROTQ <> "S" .AND. SE1->E1_CYROTQ <> "Q" .AND. SE1->E1_CYROTQ <> "D"
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cNum))
		While !SE1->(Eof()) .and. xFilial("SE1") == SE1->E1_FILIAL .and. SE1->E1_PREFIXO == _cPrefixo .and. SE1->E1_NUM == _cNum
			If SE1->E1_VENCREA < _dVencRea .and. SE1->E1_SALDO > 0 .and. _lRet
//				_lRet	:=	.F.				
			   	_lRet := Aviso("Regra modificada", "Existe parcela em aberto para o contrato " + alltrim(_cNum) + ", com vencimento inferior a parcela que voce irแ baixar. Voc๊ tem certeza que deseja realizar esse tipo de baixa??", {"Nใo","Sim"} ) == 2
			EndIf                
			SE1->(DbSkip())
		End
	EndIf	
EndIf           

// Verifica se a parcela esta negociada para quitacao.
If _lRet .AND. SE1->E1_CYROTQ <> "S" .AND. SE1->E1_CYROTQ <> "Q" .AND. SE1->E1_CYROTQ <> "D"
	LEB->(DbSetOrder(2))
	If dbSeek(xFilial("LEB") + _cNum)
		LF7->(dbSetOrder(2))
		If dbSeek(xFilial("LF7") + _cPrefixo + LEB->LEB_PROPOS + _cParcela)
			If LF7->LF7_QUITAR == "S"
				If !MsgYesNo("ATENวรO, esta parcela faz parte de uma Negocia็ใo de Quita็ใo. Baixar assim mesmo ? ","Confirma็ใo")	
					_lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

SE1->(RestArea(_aAreaSE1))
LEB->(RestArea(_aAreaLEB))
LF7->(RestArea(_aAreaLF7))
RestArea(_aAreaAtu)

Return(_lRet)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA070CA4  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  07/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se no momento do cancelamento do titulo, ja exis- บฑฑ
ฑฑบ          ณ tem baixas de pagamento aos participantes.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixa a Receber                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070CA4()

Local _aArea		:=	GetArea()
Local _lRet			:= .T.
Local _cNumTit		:=	SE1->E1_NUM
Local _cPrefixo		:=	SE1->E1_PREFIXO
Local _cParcela		:=	SE1->E1_PARCELA
Local _lMulta 		:= .F.
Local _cSequencia	:= Space(02)
Local _nQtdMulta := 0

Private lMsErroAuto := .F.

// Variaveis utilizadas na atualizacao dos campos especificos E5 para o registro de estorno TIPODOC = 'ES'
Public _nEsE5_PREFIXO := SE5->E5_PREFIXO 
Public _nEsE5_NUMERO  := SE5->E5_NUMERO  
Public _nEsE5_PARCELA := SE5->E5_PARCELA 
Public _nEsE5_CLIFOR  := SE5->E5_CLIFOR  
Public _nEsE5_LOJA    := SE5->E5_LOJA    
Public _nEsE5_SEQ     := SE5->E5_SEQ     

// Verifica se a parcela nao foi renegociada por Aditivo
_cQry := "SELECT LF7_VALOR, LF7_VLRENE"
_cQry += " FROM "+RetSqlName("LEB")+" LEB, "+RetSqlName("LF7")+" LF7"
_cQry += " WHERE LEB.D_E_L_E_T_ <> '*' AND LEB.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND LEB.LEB_CONTRA = '"+_cNumTit+"'"
_cQry += " AND LF7.D_E_L_E_T_ <> '*' AND LF7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND LF7.LF7_PROPOS = LEB.LEB_PROPOS"
_cQry += " AND LF7.LF7_PARCEL = '"+_cParcela+"'"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)

TRB1->(DbGoTop())
If !TRB1->(Eof())                                                         			
	If TRB1->LF7_VALOR = 0
   		MsgAlert("Parcela Totalmente Renegociada. Nใo serแ poss้vel cancelar a baixa!")	
	   _lRet := .F.
	Elseif TRB1->LF7_VALOR > 0	.AND. TRB1->LF7_VLRENE > 0
		If !MsgYesNo("Muita Aten็ใo. Parcela parcialmente baixada por Renegocia็ใo, certifique-se de que voc๊ nใo esta cancelando o valor renegociado da parcela!","Confirma็ใo")	
		   _lRet := .F.    
	    EndIf	
	EndIf
EndIf
TRB1->(DbCloseArea())

// Verifica o Status do Contrato
LEB->(dbSetOrder(2))
LEB->(dbSeek(xFilial("LEB") + _cNumTit ))

If LEB->LEB_STATUS == "5"
	If !MsgYesNo("Contrato ENCERRADO, o cancelamento desta baixa, reabrira o contrato. Confirma assim mesmo ?","Confirma็ใo")
	   _lRet := .F.    
    EndIf
ElseIf LEB->LEB_STATUS == "6"
   	MsgAlert("Contrato CANCELADO, nao sera possivel cancelar a baixa!")
   _lRet := .F.
Endif 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProibe o cancelamento de baixas anteriores a ultima baixa ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If _lRet
	If SE5->E5_DATA < SE1->E1_BAIXA
		MsgInfo("Existem baixas posterior a " + Subs(cListBox,36,8))
		Return .F.
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existem titulos no contas a pagar, para os participantes ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SE2->(DbOrderNickName("TPL1"))		//dbSetOrder(12)
		If SE2->(DbSeek(xFilial("SE2") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ ))
			Do While !SE2->(Eof()) .And. SE2->E2_FILIAL == xFilial("SE2") .And. ;
				SE5->E5_PREFIXO == SE2->E2_PREFIXO .And. SE5->E5_NUMERO == SE2->E2_CYNUM .And. ;
				SE5->E5_PARCELA == SE2->E2_CYPARC .And. SE5->E5_SEQ == SE2->E2_CYSEQUE
				If !Empty(SE2->E2_BAIXA) // Titulo Baixado
					_lRet	:=	.F.
					Exit
				Else
					_lRet	:=	.T.
				EndIf
				SE2->(dbSkip())
			EndDo
		EndIf
		
		RestArea(_aArea)
		
		If _lRet = .F.  	// Existem titulos baixados no SE2 para os participantes.
			MsgAlert("Existem pagamentos aos participantes, para esse tํtulo.")
		Else
			RecLock("SE5",.F.)        	// Grava flag na baixa cancelada.
			SE5->E5_CYESTOR	:=	"S"		// Esta posicionada no SE5 na baixa cancelada, do E5_TIPODOC = "VL"
			SE5->(MsUnLock())
			
			SE5->(DbSetOrder(7))		// Movimentacao Bancaria
			SE5->(DbSeek(xFilial("SE5") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_CYSEQUE ))
			LEB->(dbSetOrder(2))		// Contratos de Vendas - Cabecalho
			LEB->(dbSeek(xFilial("LEB") + _cNumTit ))
			LEC->(dbSetOrder(1))		// Contratos de Vendas - Itens
			LEC->(dbSeek(xFilial("LEC") + LEB->LEB_PROPOS ))
			
			Do While !LEC->(Eof()) .And. LEB->LEB_PROPOS == LEC->LEC_PROPOS

				LE8->(DbSetOrder(1))	// Cadastro de Imoveis
				LE8->(dbSeek(xFilial("LE8") + LEC->LEC_IMOVEL ))
				
				LE7->(DbSetOrder(1))	// Cadastro de Participantes.
				LE7->(DbSeek(xFilial("LE7") + LE8->LE8_PARTRE ))
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Exclui titulos do Contas a Pagar para o participante				  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If !LE7->(Eof()) .And. LE7->LE7_GRUPO == LE8->LE8_PARTRE
					SE2->(DbOrderNickName("TPL1"))			//dbSetOrder(12)
					Do While SE2->(DbSeek(xFilial("SE2") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ ))
						aCampos := {{"E2_FILIAL" 	,xFilial("SE2")  ,Nil},;
									{"E2_PREFIXO"	,SE2->E2_PREFIXO ,Nil},;
									{"E2_NUM"		,"PGTOGR"        ,Nil},;
									{"E2_PARCELA"	,SE2->E2_PARCELA ,Nil},;
									{"E2_TIPO"		,SE2->E2_TIPO    ,Nil},;
									{"E2_EMISSAO"	,SE2->E2_EMISSAO ,Nil},;
									{"E2_VALOR"		,SE2->E2_VALOR   ,Nil},;
									{"E2_VENCTO"	,SE2->E2_VENCTO  ,Nil}}

						MsExecAuto({|x,y,z|FINA050(x,y,z)},aCampos,,5)
					
						If lMsErroAuto 
							Alert("Erro ao baizar parcela no Contas a Pagar! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/PGTOGR/" + SE1->E1_PARCELA + ")")
							MostraErro()
							_lRet := .F.
							Exit
						EndIf

					EndDo		

				EndIf

				LEC->(dbSkip())
			EndDo
		EndIf
		RestArea(_aArea)
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existe multa para o titulo a receber, para tirar a flag  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		_nQtdMulta := 0
		dbSelectArea("SE5")
		dbSetOrder(2)
		If dbSeek(xFilial("SE5") + "MT" + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO)
			Do While SE5->E5_FILIAL == xFilial("SE5") .And. SE5->E5_TIPODOC == "MT" .AND. SE5->E5_PREFIXO == SE1->E1_PREFIXO .AND. SE5->E5_NUMERO == SE1->E1_NUM .AND. SE5->E5_PARCELA == SE1->E1_PARCELA .AND. SE5->E5_TIPO == SE1->E1_TIPO .AND. !SE5->(Eof())
           	 	if SE5->E5_CLIFOR == SE1->E1_CLIENTE .AND. SE5->E5_LOJA == SE1->E1_LOJA .AND. SE5->E5_SITUACA == " "
					_nQtdMulta += 1
				EndIf
				SE5->(DbSkip())
			EndDo
		EndIf
		if _nQtdMulta < 2
			_lMulta	:=	.T.
		EndIf
		
		dbSelectArea("SE2")
		SE2->(DbOrderNickName("TPL1"))			//dbSetOrder(12)
		dbSeek(xFilial("SE2") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA )
		Do While SE1->E1_PREFIXO == SE2->E2_PREFIXO .And. SE1->E1_NUM == SE2->E2_CYNUM ;
			.And. SE1->E1_PARCELA == SE2->E2_CYPARC
			_cSequencia	:=	SE2->E2_CYSEQUE
			SE2->(dbSkip())
		EndDo
	
		RecLock("SE1",.F.)
		SE1->E1_CYFLPEN		:=	Iif(_lMulta = .T. .AND. !Empty(SE1->E1_CYFLPEN)," ",SE1->E1_CYFLPEN )
		SE1->E1_CYSEQUE		:=	_cSequencia
		MsUnLock()
	EndIf
EndIf
             
// Volta o status do contrato
If _lRet
   LEB->(dbSetOrder(2))
   LEB->(dbSeek(xFilial("LEB") + _cNumTit ))
   If LEB->LEB_STATUS == "5"
      T_StatusProposta(LEB->LEB_PROPOS,"3")
   EndIf 
EndIf

RestArea(_aArea)

Return _lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA070TIT  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  24/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Na Baixa titulos com CM, ajusta o valor da CM              บฑฑ
ฑฑบ          ณ para o saldo da parcela do contrato.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINATIT - Baixa a Receber                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070TIT()

// Zera multa e juros, pode parecer redundante pois o mesmo if se encontra no PE FA070POS, 
// mas quando a baixia (FINA070) e chamado por um execauto mesmo zerando na FA070POS e recalcula  
// internamente o valor do juros e da multa novamente, ou seja nao retirar esta sessao.
If SE1->E1_CYROTQ = "D"
	nMulta	:= 0
	nJuros	:= 0
	nValRec := SE1->E1_SALDO+SE1->E1_SDACRES
EndIf

If SE1->E1_CYROTQ = "S"
	nMulta	:= 0
	nJuros	:= 0
EndIf

T_CYBXCAN("B")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA070POS  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  16/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada, para carrega o valor da Multa, Juros e   บฑฑ
ฑฑบ          ณ e CM Atrazo, em caso de atraso.                            บฑฑ
ฑฑบ          ณ A taxa da multa estah no cadastro de vendas                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixas a Receber                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070POS



Local  _aArea		:=	GetArea()
Local  _cNum	  	:=	SE1->E1_NUM
Local  _cMsFil		:=	SE1->E1_MSFIL
Local  _nValor		:=	SE1->E1_SALDO + SE1->E1_SDACRES
Local  _lCM			:=	.F.
Local  _nCMAc		:=	0
Local  _nValAcum	:=	0
Local  _aRetorno    := {}
Public _nTotAcum	:=	0

aAdd(_aRetorno,{0,0,0})                                    

// Evita que esse PE seja executado quando a baixa e proveniente de uma QUITACAO,
// pois os valores de multa, juros e CM ja foram negociadas previamente.
If SE1->E1_CYROTQ = "S"
	_nTotAcum := SE1->E1_CYCMATR
	Return _aRetorno
EndIf

// Evita que esse PE seja executado quando a baixa e proveniente de uma DISTRATO,
// pois os valores de multa, juros e CM nao devem ser aplicados.
If SE1->E1_CYROTQ = "D"
	nMulta	:= 0
	nJuros	:= 0
	nValRec := SE1->E1_SALDO+SE1->E1_SDACRES
	Return _aRetorno
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalculo de Juros Diarios ( Taxa de Permanencia )ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If Empty(SE1->E1_BAIXA)  				// Parcela em Aberto
	If dDataBase > SE1->E1_VENCREA 		// Atrasada
		_nDias	:= dDataBase - SE1->E1_VENCTO
		_nFator	:=	( _nDias * SE1->E1_PORCJUR ) /100
		nJuros	:=	Round(_nValor * _nFator,2)
	Else	 							// Antes do Vencimento
		nJuros 	:= 0
	Endif
Else
	nJuros	:=	0
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ  Calculo da Multa    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If dDataBase > SE1->E1_VENCREA .and. SE1->E1_CYFLPEN <> "S"  // Flag de Multas.
	
	dbSelectArea("LEB")			// Cadastro de Contratos
	dbSetOrder(2)
	dbSeek(_cMsFil + _cNum)
	nMulta	:= Round(_nValor * ( LEB->LEB_MULTA / 100 ),2)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ CM por Atrazo ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If (dDataBase - SE1->E1_VENCREA) >= 30
		dbSelectArea("LF8")			// Cadastro de Parcelas da Proposta
		LF8->(DbSetOrder(2))
		LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS+SE1->E1_CYTIPO))
		
		dbSelectArea("AAD")			// Cadastro de Indices
		dbSetOrder(1)
		dbSeek(xFilial("AAD") + LF8->LF8_INDICE)
		
		If !Empty(AAD->AAD_CYINDA)	.And. AAD->AAD_CYPERI > 1	//	Indice Acumulado e Periodicidade.
			_nCMAc	:=	_nValor + nMulta + nJuros
			_lCM 	:=	.T.
		
			If SE1->E1_CYDTCOR	>	SE1->E1_VENCTO  // Considerar base para correcao proporcional da ultima correcao ou data vencimento
				dbSelectArea("AAE")		// Cadastro de Taxas dos Indices
				dbSetOrder(1)
				dbSeek(xFilial("AAE") + AAD->AAD_CYINDA + Dtos(LastDay(SE1->E1_CYDTCOR)+1),.T. )	// Data Ultima Correcao
			Else
				dbSelectArea("AAE")		// Cadastro de Taxas dos Indices
				dbSetOrder(1)
				dbSeek(xFilial("AAE") + AAD->AAD_CYINDA + Dtos(LastDay(SE1->E1_VENCREA)) )
			EndIf
   	
		
			If Month(SE1->E1_VENCREA) == Month(dDataBase) .And. Year(SE1->E1_VENCREA) == Year(SE1->E1_VENCREA)	// Verifica se o mes da baixa eh igual a data base
				_nCMAc	:=	0
				_lCM		:=	.F.
			Else 
				Do While AAE->AAE_CODIND == AAD->AAD_CYINDA .AND. AAE->AAE_DATA <= dDatabase .AND. !AAE->(Eof())                                                         
					If _nCMAc == _nValor + nMulta + nJuros
						
						_nValAcum	:=	_nCMAc * ( AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1) /100 )
						_nCMAc	+= _nValAcum
						_nTotAcum	+=	_nValAcum
					Else
						_nValAcum	:= _nCMAc * ( AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1) /100 )
						_nTotAcum	+=	_nValAcum
						_nCMAc	+= _nValAcum
					EndIf
					AAE->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

_aRetorno := {}
aAdd(_aRetorno,{nMulta,nJuros,_nTotAcum})

nMulta := nMulta + _nTotAcum

RestArea(_aArea)              

Return _aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA070CAN  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ No cancelamento de titulos com CM, recupera o valor da CM  บฑฑ
ฑฑบ          ณ para o saldo da parcela do contrato.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixa a Receber                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function SE5FI70E()

T_CYBXCAN("C")

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FA070CA2 บAutor  ณCarlos A. Gomes Jr. บ Data ณ  28/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ - Atualiza os campos especificos do E5 no registro de      บฑฑ
ฑฑบ          ณ   cancelamento.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixas a Receber                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070CA2()

Local cQry

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza os campos especificos do E5 no registro de cancelamento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQry := "SELECT E5.E5_CYPRINC,E5.E5_CYPRICE,E5.E5_CYACRES,E5.E5_CYCMATR,"
cQry += "E5.E5_CYCMP,E5.E5_CYCMJ,E5.E5_CYCMFP,E5.E5_CYCMFJ"
cQry += " FROM "+RetSqlName("SE5")+" E5"
cQry += " WHERE E5.D_E_L_E_T_ <> '*' AND E5.E5_FILIAL = '" + xFilial("SE5") + "'"
cQry += " AND E5.E5_PREFIXO = '" + _nEsE5_PREFIXO + "'" 
cQry += " AND E5.E5_NUMERO  = '" + _nEsE5_NUMERO  + "'" 
cQry += " AND E5.E5_PARCELA = '" + _nEsE5_PARCELA + "'" 
cQry += " AND E5.E5_CLIFOR  = '" + _nEsE5_CLIFOR  + "'" 
cQry += " AND E5.E5_LOJA    = '" + _nEsE5_LOJA    + "'" 
cQry += " AND E5.E5_SEQ     = '" + _nEsE5_SEQ     + "'" 
cQry += " AND E5.E5_TIPODOC = 'VL'"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL1", .F., .T.)
SQL1->(dbGoTop())

While !SQL1->(EOF())

	cQry := "SELECT R_E_C_N_O_ FROM " + RetSQLName("SE5")
	cQry += " WHERE D_E_L_E_T_ <> '*' AND E5_FILIAL = '" + xFilial("SE5") + "'"
	cQry += " AND E5_PREFIXO = '" + _nEsE5_PREFIXO + "'" 
	cQry += " AND E5_NUMERO  = '" + _nEsE5_NUMERO  + "'" 
	cQry += " AND E5_PARCELA = '" + _nEsE5_PARCELA + "'" 
	cQry += " AND E5_CLIFOR  = '" + _nEsE5_CLIFOR  + "'" 
	cQry += " AND E5_LOJA    = '" + _nEsE5_LOJA    + "'" 
	cQry += " AND E5_SEQ     = '" + _nEsE5_SEQ     + "'" 
	cQry += " AND E5_TIPODOC = 'ES'"		

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL2", .F., .T.)
	SQL2->(dbGoTop())
	
	While !SQL2->(EOF())
		SE5->(DbGoTo(SQL2->R_E_C_N_O_))
		RecLock("SE5",.F.)
		SE5->E5_CYPRINC := SQL1->E5_CYPRINC
		SE5->E5_CYPRICE := SQL1->E5_CYPRICE
		SE5->E5_CYACRES := SQL1->E5_CYACRES
		SE5->E5_CYCMATR := SQL1->E5_CYCMATR
		SE5->E5_CYCMP   := SQL1->E5_CYCMP
		SE5->E5_CYCMJ   := SQL1->E5_CYCMJ
		SE5->E5_CYCMFP  := SQL1->E5_CYCMFP
		SE5->E5_CYCMFJ  := SQL1->E5_CYCMFJ
		MsUnLock()
	   	SQL2->(dbSkip())
	EndDo
	SQL2->(DbCloseArea())
   	SQL1->(dbSkip())
EndDo

SQL1->(DbCloseArea())
                     
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FINA110  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  05/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui titulos a pagar, na empresa corrente, baseado no va-บฑฑ
ฑฑบ          ณ lor da baixa, para os participantes.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA100 - Baixa Automatica a Receber                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FINA110()

If !Posicione("SES",1,xFilial("SES")+SE1->E1_TIPO,"ES_LOTVALI")
	Return
EndIf

T_CYFINFUN()
T_CYBXCAN("B")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF200FIM   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  02/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada, para chamar a rotina de geracao dos titu-บฑฑ
ฑฑบ          ณ los a pagar e receber dos participantes.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA200 - Retorno CNAB a Receber                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function F200FIM

Local _aArea    := GetArea()
Local _aAreaSE1 := SE1->(GetArea())
Local _cArqCnab := MV_PAR04

SE1->(DbOrderNickName("TPL3"))
If SE1->(DbSeek(xFilial("SE1") + _cArqCnab ))
	Do While Alltrim(SE1->E1_CYARCNB) == Alltrim(_cArqCnab)
		If Posicione("SES",1,xFilial("SES")+SE1->E1_TIPO,"ES_LOTVALI")
			T_CYFINFUN()
			T_CYBXCAN("B")
		EndIf
		SE1->(DbSkip())
	EndDo
Else
	MsgAlert("Nใo foram encontrados tํtulos do arquivo " + _cArqCnab)
EndIf

SE1->(RestArea(_aAreaSE1))
RestArea(_aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FA200POS บAutor  ณCarlos A. Gomes Jr. บ Data ณ  05/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada, para gravar o nome do arquivo de retorno บฑฑ
ฑฑบ          ณ nos titulos processados.                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA200POS

Local _aArea    := GetArea()
Local _aAreaSE1 := SE1->(GetArea())

SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1") + cNumTit ))
	RecLock("SE1",.F.)
	SE1->E1_CYARCNB	:=	MV_PAR04
	MsUnLock()
Else
	MsgAlert("Tํtulo " + cNumTit + " nใo encontrado!")
EndIf

SE1->(RestArea(_aAreaSE1))
RestArea(_aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA040B01  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada, para nao permitir exclusao de titulos    บฑฑ
ฑฑบ          ณ oriundos de contrato.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA040 - Contas a Receber                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA040B01


Local _cMsFil   := SE1->E1_MSFIL
Local _cPrefixo := SE1->E1_PREFIXO
Local _cNum     := SE1->E1_NUM
Local _cParcela := SE1->E1_PARCELA
Local _lRetorno := .T.
Local lVldTPL   := Iif( Type("lVldReneg") == "L" , lVldReneg , .T. )

DbSelectArea("LEB")
LEB->(DbSetOrder(2))
If lVldTPL .And. LEB->(DbSeek(_cMsFil+_cNum))
	LF7->(DbSetOrder(2))
	If LF7->(DbSeek(_cMsFil+_cPrefixo+LEB->LEB_PROPOSA+_cParcela))
		Aviso("Atencao", "Titulo oriundo do contrato " + alltrim(_cNum) + ", nใo pode ser excluido! Caso necessแrio utilize a rotina de renegocia็ใo.", {"Ok"} )
		_lRetorno := .F.
	EndIf
EndIf

Return _lRetorno
