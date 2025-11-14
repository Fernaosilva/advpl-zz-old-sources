#Include "Totvs.ch"  
#Include "WMSDTCMontagemDesmontagemItens.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0023
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0023()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCMontagemDesmontagemItens
Classe estrutura física
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCMontagemDesmontagemItens FROM LongClassName
	// Data
	DATA lHasIdUnit
	DATA oMntDist
	DATA oProdLote
	DATA oMntEndOri
	DATA oMntEndDes
	DATA cTipoMov
	DATA cCtrl
	DATA cIdDCF
	DATA cIdUnitiz
	DATA nQuant
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GoToD0B(nRecno)
	METHOD LoadData(nIndex)
	METHOD UpdateD0B()
	METHOD SetDocto(cDocumento)
	METHOD SetTipoMov(cTipoMov)
	METHOD SetCtrl(cCtrl)
	METHOD SetIdDCF(cIdDCF)
	METHOD SetIdUnit(cIdUnitiz)
	METHOD SetQuant(nQuant)
	METHOD GetDocto()	
	METHOD GetTipoMov()	
	METHOD GetIdDCF()
	METHOD GetIdUnit()
	METHOD GetQuant()
	METHOD GetProdut()
	METHOD GetNumSeq()
	METHOD GetProces()
	METHOD GetOperac()
	METHOD GetRecno()
	METHOD GetErro() 
	METHOD Destroy()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author alexsander.corra
@since 27/02/2015
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCMontagemDesmontagemItens
	Self:lHasIdUnit := WmsX312118("D0B","D0B_IDUNIT")
	Self:oMntDist   := WMSDTCMontagemDesmontagem():New()
	Self:oProdLote  := WMSDTCProdutoLote():New()
	Self:oMntEndOri := WMSDTCEndereco():New()
	Self:oMntEndDes := WMSDTCEndereco():New()	
	Self:cIdDCF     := Space(TamSx3("D0B_IDDCF")[1])
	Self:cIdUnitiz  := Space(Iif(Self:lHasIdUnit,TamSx3("D0B_IDUNIT")[1],6))
	Self:cTipoMov   := "1"
	Self:nQuant     := 0
	Self:nRecno     := 0
	Self:cErro      := ""
Return

METHOD Destroy() CLASS WMSDTCMontagemDesmontagemItens
	FreeObj(Self)
Return Nil
//----------------------------------------
/*/{Protheus.doc} GoToDCF
Posicionamento para atualização das propriedades
@author felipe.m
@since 23/12/2014
@version 1.0
@param nRecno, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD GoToD0B(nRecno) CLASS WMSDTCMontagemDesmontagemItens
	Self:nRecno := nRecno
Return Self:LoadData(0)
//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D0B
@author alexsander.correa
@since 27/02/2015
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCMontagemDesmontagemItens
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasD0B  := ""
Local aD0B_QUANT := TamSx3("D0B_QUANT")
Local aAreaD0B   := D0B->(GetArea())
Default nIndex   := 1
	Do Case
		Case nIndex == 0 // R_E_C_N_O_
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_LOCAL+D0B_PRODUT+D0B_LOTECT+D0B_NUMLOT+D0B_ENDORI+D0B_ENDDES
			If Empty(Self:GetDocto()) .OR. Empty(Self:oProdLote:GetArmazem()) .OR. Empty(Self:oProdLote:GetProduto()) .OR. Empty(Self:oMntEndOri:GetEnder())
				lRet := .F.
			EndIf
		Case nIndex == 2 // D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_CTRL
			If Empty(Self:GetDocto()) .Or. Empty(Self:cTipoMov) .Or. Empty(Self:cCtrl)
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0002 // Dados para busca não foram informados!
	Else
		cQuery := " SELECT D0B.D0B_DOC,"
		cQuery +=        " D0B.D0B_LOCAL,"
		cQuery +=        " D0B.D0B_PRODUT,"
		cQuery +=        " D0B.D0B_LOTECT,"
		cQuery +=        " D0B.D0B_NUMLOT,"
		cQuery +=        " D0B.D0B_ENDORI,"
		cQuery +=        " D0B.D0B_QUANT,"
		cQuery +=        " D0B.D0B_TIPMOV,"
		cQuery +=        " D0B.D0B_ENDDES,"
		cQuery +=        " D0B.D0B_PRDORI,"
		cQuery +=        " D0B.D0B_CTRL,"
		cQuery +=        " D0B.D0B_IDDCF,"
		If Self:lHasIdUnit
			cQuery +=     " D0B.D0B_IDUNIT,"
		EndIf
		cQuery +=        " D0B.R_E_C_N_O_ RECNOD0B"
		cQuery +=   " FROM "+RetSqlName("D0B")+" D0B"
		cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
		Do Case
			Case nIndex == 0
				cQuery += " AND D0B.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 1
				cQuery += " AND D0B.D0B_DOC = '"+Self:GetDocto()+"'"
				If !Empty(Self:cTipoMov)
					cQuery += " AND D0B.D0B_TIPMOV = '"+Self:cTipoMov+"'"
				EndIf
				cQuery += " AND D0B.D0B_LOCAL = '"+Self:oProdLote:GetArmazem()+"'"
				cQuery += " AND D0B.D0B_PRODUT = '"+Self:oProdLote:GetProduto()+"'"
				If !Empty(Self:oProdLote:GetLoteCtl())
					cQuery += " AND D0B.D0B_LOTECT = '"+Self:oProdLote:GetLoteCtl()+"'"
				EndIf
				If !Empty(Self:oProdLote:GetNumLote())
					cQuery += " AND D0B.D0B_NUMLOT = '"+Self:oProdLote:GetNumLote()+"'"
				EndIf
				cQuery += " AND D0B.D0B_ENDORI = '"+Self:oMntEndOri:GetEnder()+"'"
				If !Empty(Self:oMntEndDes:GetEnder())
					cQuery += " AND D0B.D0B_ENDDES = '"+Self:oMntEndDes:GetEnder()+"'"
				EndIf
			Case nIndex == 2
				cQuery += " AND D0B.D0B_DOC = '"+Self:GetDocto()+"'"
				cQuery += " AND D0B.D0B_TIPMOV = '"+Self:cTipoMov+"'"
				cQuery += " AND D0B.D0B_CTRL = '"+Self:cCtrl+"'"
		EndCase
		cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD0B:= GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0B,.F.,.T.)
		TCSetField(cAliasD0B,'D0B_QUANT','N',aD0B_QUANT[1],aD0B_QUANT[2])
		If (lRet := (cAliasD0B)->(!Eof()))
			Self:SetDocto((cAliasD0B)->D0B_DOC)
			Self:SetTipoMov((cAliasD0B)->D0B_TIPMOV)
			Self:SetCtrl((cAliasD0B)->D0B_CTRL)
			// Montagem
			Self:oMntDist:LoadData()
			// Busca dados lote/produto			
			Self:oProdLote:SetArmazem((cAliasD0B)->D0B_LOCAL)
			Self:oProdLote:SetPrdOri((cAliasD0B)->D0B_PRDORI)
			Self:oProdLote:SetProduto((cAliasD0B)->D0B_PRODUT)
			Self:oProdLote:SetLoteCtl((cAliasD0B)->D0B_LOTECT)
			Self:oProdLote:SetNumLote((cAliasD0B)->D0B_NUMLOT)
			Self:oProdLote:SetNumSer("")
			Self:oProdLote:LoadData()
			// Busca dados endereco origem
			Self:oMntEndOri:SetArmazem((cAliasD0B)->D0B_LOCAL)
			Self:oMntEndOri:SetEnder((cAliasD0B)->D0B_ENDORI)
			Self:oMntEndOri:LoadData()
			// Busca dados endereco destino
			Self:oMntEndDes:SetArmazem((cAliasD0B)->D0B_LOCAL)
			Self:oMntEndDes:SetEnder((cAliasD0B)->D0B_ENDDES)
			Self:oMntEndDes:LoadData()
			// Dados complementares
			Self:nQuant   := (cAliasD0B)->D0B_QUANT
			Self:cIdDCF   := (cAliasD0B)->D0B_IDDCF
			If Self:lHasIdUnit
				Self:cIdUnitiz:= (cAliasD0B)->D0B_IDUNIT
			EndIf
			// Grava recno
			Self:nRecno := (cAliasD0B)->RECNOD0B
			// Controle dados anteriores
		EndIf
		(cAliasD0B)->(dbCloseArea())
	EndIf
	RestArea(aAreaD0B)
	RestArea(aAreaAnt)
Return lRet
//----------------------------------------
/*/{Protheus.doc} UpdateD0B
Atualização dos dados D0B
@author alexsander.correa
@since 04/03/2015
@version 1.0
/*/
//----------------------------------------
METHOD UpdateD0B() CLASS WMSDTCMontagemDesmontagemItens
Local lRet     := .T.
Local aAreaD0B := D0B->(GetArea())
	If D0B->(dbGoTo( Self:GetRecno() ))
		// Grava D0B
		RecLock('D0B', .F.)
		D0B->D0B_LOCAL  := Self:oProdLote:GetArmazem()
		D0B->D0B_PRDORI := Self:oProdLote:GetPrdOri() 
		D0B->D0B_PRODUT := Self:oProdLote:GetProduto()
		D0B->D0B_LOTECT := Self:oProdLote:GetLoteCtl()
		D0B->D0B_NUMLOT := Self:oProdLote:GetNumLote()
		D0B->D0B_ENDORI := Self:oMntEndOri:GetEnder()
		D0B->D0B_ENDDES := Self:oMntEndDes:GetEnder()
		D0B->D0B_QUANT  := Self:nQuant
		D0B->D0B_IDDCF  := Self:cIdDCF
		If Self:lHasIdUnit
			D0B->D0B_IDUNIT := Self:cIdUnitiz
		EndIf
		D0B->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Dados não encontrados!
	EndIf
	RestArea(aAreaD0B)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetDocto(cDocumento) CLASS WMSDTCMontagemDesmontagemItens 
	Self:oMntDist:SetDocto(cDocumento)
Return
	
METHOD SetTipoMov(cTipoMov) CLASS WMSDTCMontagemDesmontagemItens
Return Self:cTipoMov := PadR(cTipoMov, TamSx3("D0B_TIPMOV")[1])

METHOD SetIdDCF(cIdDCF) CLASS WMSDTCMontagemDesmontagemItens
	Self:cIdDCF := PadR(cIdDCF, TamSx3("D0B_IDDCF")[1])
Return

METHOD SetIdUnit(cIdUnitiz) CLASS WMSDTCMontagemDesmontagemItens
	Self:cIdUnitiz := PadR(cIdUnitiz, Iif(Self:lHasIdUnit,TamSx3("D0B_IDUNIT")[1],6))
Return

METHOD SetQuant(nQuant) CLASS WMSDTCMontagemDesmontagemItens
	Self:nQuant := nQuant
Return

METHOD SetCtrl(cCtrl) CLASS WMSDTCMontagemDesmontagemItens
	Self:cCtrl := cCtrl
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetDocto() CLASS WMSDTCMontagemDesmontagemItens
Return Self:oMntDist:GetDocto()

METHOD GetTipoMov() CLASS WMSDTCMontagemDesmontagemItens
Return Self:cTipoMov

METHOD GetIdDCF() CLASS WMSDTCMontagemDesmontagemItens
Return Self:cIdDCF

METHOD GetIdUnit() CLASS WMSDTCMontagemDesmontagemItens
Return Self:cIdUnitiz

METHOD GetQuant() CLASS WMSDTCMontagemDesmontagemItens
Return Self:nQuant

METHOD GetProdut() CLASS WMSDTCMontagemDesmontagemItens
Return Self:oProdLote:GetProduto()

METHOD GetProces() CLASS WMSDTCMontagemDesmontagemItens
Return Self:oMntDist:GetProces()

METHOD GetOperac() CLASS WMSDTCMontagemDesmontagemItens
Return Self:oMntDist:GetOperac()

METHOD GetRecno() CLASS WMSDTCMontagemDesmontagemItens
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCMontagemDesmontagemItens
Return Self:cErro