#Include "Totvs.ch"
#Include "WMSDTCProdutoDadosGenericos.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0037
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0037()
Return Nil
//------------------------------------------------
/*/{Protheus.doc} WMSDTCProdutoDadosGenericos
Classe dados genericos do produto
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//------------------------------------------------
CLASS WMSDTCProdutoDadosGenericos FROM LongClassName
	// Data
	DATA cProduto
	DATA cDesc
	DATA cTipo
	DATA cUM
	DATA cArmPadrao
	DATA cGrupo
	DATA cSegum
	DATA nConv
	DATA cTipConv
	DATA cFamilia
	DATA cRastro
	DATA cCtrlEnd
	DATA cCodNorma
	DATA cCodBarra
	DATA cCC
	DATA lRastro
	DATA lRastSub
	DATA lMsBlQl
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD ClearData()
	METHOD SetProduto(cProduto)
	METHOD GetProduto()
	METHOD GetDesc()
	METHOD GetTipo()
	METHOD GetUM()
	METHOD GetArmPadr()
	METHOD GetGrupo()
	METHOD GetSegum()
	METHOD GetConv()
	METHOD GetTipConv()
	METHOD GetFamilia()
	METHOD GetRastro()
	METHOD GetCtrlEnd()
	METHOD GetCodNor()
	METHOD GetCodBar()
	METHOD GetProdCol()
	METHOD GetCC()
	METHOD HasRastro()
	METHOD HasRastSub()
	METHOD IsMsBlQl()
	METHOD ChkFatConv()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS
//------------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD New() CLASS WMSDTCProdutoDadosGenericos
	Self:ClearData()
Return

METHOD ClearData() CLASS WMSDTCProdutoDadosGenericos
   Self:cProduto   := PadR("", TamSx3("B1_COD")[1])
   Self:cUM        := PadR("", TamSx3("B1_UM")[1])
   Self:cDesc      := PadR("", TamSx3("B1_DESC")[1])
   Self:cTipo      := PadR("", TamSx3("B1_TIPO")[1])
   Self:cArmPadrao := PadR("", TamSx3("B1_LOCPAD")[1])
   Self:cGrupo     := PadR("", TamSx3("B1_GRUPO")[1])
   Self:cSegum     := PadR("", TamSx3("B1_SEGUM")[1])
   Self:nConv      := 0
   Self:cTipConv   := PadR("", TamSx3("B1_TIPCONV")[1])
   Self:cFamilia   := PadR("", TamSx3("B1_FAMILIA")[1])
   Self:cRastro    := PadR("", TamSx3("B1_RASTRO")[1])
   Self:cCtrlEnd   := PadR("", TamSx3("B1_LOCALIZ")[1])
   Self:cCodNorma  := PadR("", TamSx3("B1_CODNOR")[1])
   Self:cCodBarra  := PadR("", TamSx3("B1_CODBAR")[1])
   Self:cCC        := PadR("", TamSx3("B1_CC")[1])
   Self:lRastro    := .F.
   Self:lRastSub   := .F.
   Self:lMsBlQl    := .T.
   Self:cErro      := ""
   Self:nRecno     := 0
Return Nil

METHOD Destroy() CLASS WMSDTCProdutoDadosGenericos
	FreeObj(Self)
Return
//------------------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados SB1
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCProdutoDadosGenericos
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local aAreaSB1 := SB1->(GetArea())
Local cQuery   := ""
Local cAliasSB1:= ""
Local aB1_CONV := TamSx3('B1_CONV')
Default nIndex := 1
	Do Case
		Case nIndex == 1 // B1_FILIAL+B1_COD
			If Empty(Self:cProduto)
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT SB1.B1_COD,"
		cQuery +=       " SB1.B1_UM,"
		cQuery +=       " SB1.B1_DESC,"
		cQuery +=       " SB1.B1_TIPO,"
		cQuery +=       " SB1.B1_LOCPAD,"
		cQuery +=       " SB1.B1_GRUPO,"
		cQuery +=       " SB1.B1_SEGUM,"
		cQuery +=       " SB1.B1_CONV,"
		cQuery +=       " SB1.B1_TIPCONV,"
		cQuery +=       " SB1.B1_FAMILIA,"
		cQuery +=       " SB1.B1_RASTRO,"
		cQuery +=       " SB1.B1_CODNOR,"
		cQuery +=       " SB1.B1_CODBAR,"
		cQuery +=       " SB1.B1_CC,"
		cQuery +=       " SB1.B1_MSBLQL,"
		cQuery +=       " SB1.R_E_C_N_O_ RECNOSB1"
		cQuery +=  " FROM "+RetSqlName('SB1')+" SB1"
		cQuery += " WHERE SB1.B1_FILIAL = '"+xFilial('SB1')+"'"
		Do Case
			Case nIndex == 1
				cQuery +=   " AND SB1.B1_COD = '" + Self:GetProduto() + "'"
		EndCase
		cQuery +=   " AND SB1.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasSB1:= GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSB1,.F.,.T.)
		TCSetField(cAliasSB1,'B1_CONV','N',aB1_CONV[1],aB1_CONV[2])
		lRet := (cAliasSB1)->(!Eof())
		If lRet
			Self:SetProduto((cAliasSB1)->B1_COD)
			Self:cUM        := (cAliasSB1)->B1_UM
			Self:cDesc      := (cAliasSB1)->B1_DESC
			Self:cTipo      := (cAliasSB1)->B1_TIPO
			Self:cArmPadrao := (cAliasSB1)->B1_LOCPAD
			Self:cGrupo     := (cAliasSB1)->B1_GRUPO
			Self:cSegum     := (cAliasSB1)->B1_SEGUM
			Self:nConv      := (cAliasSB1)->B1_CONV
			Self:cTipConv   := (cAliasSB1)->B1_TIPCONV
			Self:cFamilia   := (cAliasSB1)->B1_FAMILIA
			Self:cRastro    := (cAliasSB1)->B1_RASTRO
			Self:cCtrlEnd   := Localiza(Self:GetProduto(),.T.)
			Self:cCodNorma  := (cAliasSB1)->B1_CODNOR
			Self:cCodBarra  := (cAliasSB1)->B1_CODBAR
			Self:cCC        := (cAliasSB1)->B1_CC
			Self:lRastro    := Rastro(Self:cProduto)
			Self:lRastSub   := Rastro(Self:cProduto,"S")
			Self:lMsBlQl    := (cAliasSB1)->B1_MSBLQL == "1"
			Self:nRecno     := (cAliasSB1)->RECNOSB1
		Else
			Self:cErro := STR0002 // Produto não cadastrado (SB1)!
		EndIf
		(cAliasSB1)->(dbCloseArea())
	EndIf
	RestArea(aAreaSB1)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetProduto(cProduto) CLASS WMSDTCProdutoDadosGenericos
	Self:cProduto := Padr(cProduto, TamSx3("B1_COD")[1])
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetProduto() CLASS WMSDTCProdutoDadosGenericos
Return Self:cProduto

METHOD GetDesc() CLASS WMSDTCProdutoDadosGenericos
Return Self:cDesc

METHOD GetTipo() CLASS WMSDTCProdutoDadosGenericos
Return Self:cTipo

METHOD GetUM() CLASS WMSDTCProdutoDadosGenericos
Return Self:cUM

METHOD GetArmPadr() CLASS WMSDTCProdutoDadosGenericos
Return Self:cArmPadrao

METHOD GetGrupo() CLASS WMSDTCProdutoDadosGenericos
Return Self:cGrupo

METHOD GetSegum() CLASS WMSDTCProdutoDadosGenericos
Return Self:cSegum

METHOD GetConv() CLASS WMSDTCProdutoDadosGenericos
Return Self:nConv

METHOD GetTipConv() CLASS WMSDTCProdutoDadosGenericos
Return Self:cTipConv

METHOD GetFamilia() CLASS WMSDTCProdutoDadosGenericos
Return Self:cFamilia

METHOD GetRastro() CLASS WMSDTCProdutoDadosGenericos
Return Self:cRastro

METHOD GetCtrlEnd() CLASS WMSDTCProdutoDadosGenericos
Return Self:cCtrlEnd

METHOD GetCodNor() CLASS WMSDTCProdutoDadosGenericos
Return Self:cCodNorma

METHOD GetCodBar() CLASS WMSDTCProdutoDadosGenericos
Return Self:cCodBarra

METHOD GetCC() CLASS WMSDTCProdutoDadosGenericos
Return Self:cCC

METHOD HasRastro() CLASS WMSDTCProdutoDadosGenericos
Return Self:lRastro

METHOD HasRastSub() CLASS WMSDTCProdutoDadosGenericos
Return Self:lRastSub

METHOD IsMsBlQl() CLASS WMSDTCProdutoDadosGenericos
Return Self:lMsBlQl

METHOD GetErro() CLASS WMSDTCProdutoDadosGenericos
Return Self:cErro

METHOD GetProdCol() CLASS WMSDTCProdutoDadosGenericos
	If !SuperGetMv("MV_WMSCODP",.F.,.T.)
		Return Self:GetCodBar()
	EndIf
Return Self:GetProduto()
METHOD ChkFatConv() CLASS WMSDTCProdutoDadosGenericos
Local lRet := .T.
	If !Empty(Self:cSegum)
		If Empty(Self:nConv) .Or. QtdComp(Self:nConv) <= QtdComp(0)
			Self:cErro := WmsFmtMsg(STR0003,{{"[VAR01]",Self:cProduto}}) // Produto [VAR01] possui segunda unidade de medida e o fator de conversão está vazio!
			lRet := .F.
		EndIf
	ElseIf !Empty(Self:nConv) .And. QtdComp(Self:nConv) > QtdComp(0)
			Self:cErro := WmsFmtMsg(STR0004,{{"[VAR01]",Self:cProduto}}) // Produto [VAR01] possui fator de conversão e segunda unidade está vazio!
			lRet := .F.
	EndIf
Return lRet
