////////////////
// Versao 008 //
////////////////

#include "protheus.ch"
#include "VEICLSAF.CH"

Function VEICLSAF()
Return()

/*/{Protheus.doc} DMS_FilialHelper

	@author       Vinicius Gati
	@since        02/05/2014
	@description  Helper para manipulação de filiais no protheus
/*/
Class DMS_FilialHelper
	Data cLayout
	Data aNivel

	Method New() CONSTRUCTOR
	Method GetFiliais()
	Method GetFilial()
	Method CompareAccess()
	Method GetAllFilEmpresa()
	Method GetAllFilGrupoEmpresa()
	Method GetAllFilPermis()
	Method FiltroFilial()
	Method GetFornecedor()
	Method LoadLayout()
	Method GetCliente()
EndClass

/*/{Protheus.doc} New
	Construtor simples DMS_FilialHelper
	@author Vinicius Gati
	@since 05/05/2014
/*/
Method New() Class DMS_FilialHelper
	self:cLayout := ""
	self:aNivel  := {}
Return SELF

/*/{Protheus.doc} GetCliente
	Retorna recno do cliente da filial(SA1)

	@author Vinicius Gati
	@since 05/05/2014
	@param cFil, character, Filial

/*/
Method GetCliente(cFil) class DMS_FilialHelper
	Local nInd := ASCAN(FWLoadSM0(), {|i| i[1] == cEmpAnt .AND. i[2] == cFilAnt })
	Local cDoc := FWLoadSM0()[nInd][18]
Return FM_SQL(" SELECT R_E_C_N_O_ FROM " + RetSqlName('SA1') + " WHERE A1_CGC like '"+cDoc+"' AND D_E_L_E_T_ = ' ' ")

/*/{Protheus.doc} GetFornecedor
	Retorna recno do cliente da filial(SA1)

	@author Vinicius Gati
	@since 11/10/2016
	@param cFil, character, Filial

/*/
Method GetFornecedor(cFil) class DMS_FilialHelper
	Local nInd := ASCAN(FWLoadSM0(), {|i| i[1] == cEmpAnt .AND. i[2] == cFilAnt })
	Local cDoc := FWLoadSM0()[nInd][18]
Return FM_SQL(" SELECT R_E_C_N_O_ FROM " + RetSqlName('SA2') + " WHERE A2_CGC like '"+cDoc+"' AND D_E_L_E_T_ = ' ' ")

/*/{Protheus.doc} GetFilial
	Retorna as filiais(formato xFilial) para as empresas do parametro aEmpresas

	@author Vinicius Gati
	@since 05/05/2014
	@param aEmpresas, character, Empresas para retornar filiais no formato xFilial
	@param cTabela, character, Tabela para retorno das filiais
	@example
		oDMS_FilialHelper:GetFiliais({'E04', 'E03'}, 'VEC') => {'E04F01    ', 'E03F01    '}
/*/
Method GetFiliais(aEmpresas, cTabela) Class DMS_FilialHelper
	Local cFilSALVA  := cFilAnt //Salva para retornar o cache
	Local aFiliais   := {}
	Local nIdx       := {}

	For nIdx := 1 to Len(aEmpresas)
		cEmpresa := aEmpresas[nIdx]
		cFilAnt  := cEmpresa // Usada internamente para determinar a empresa atual do sistema e retornar filiais(xFilial)
		AADD( aFiliais, xFilial(cTabela) )
	Next

	cFilAnt := cFilSALVA //Retorna Cache
Return aFiliais

/*/{Protheus.doc} GetFilial
	Retorna as filial(formato xFilial) para a empresa do parametro cEmpresa

	@author Vinicius Gati
	@since 05/05/2014
	@param cEmpresa, character, Empresa atual para retornar filial no formato xFilial
	@param cTabela, character, Tabela para retorno das filiais
	@example
		oDMS_FilialHelper:GetFilial('E04', 'VEC') => 'E04F01    '
/*/
Method GetFilial(cEmpresa, cTabela) Class DMS_FilialHelper
	Local cFilSALVA := cFilAnt
	Local cFil      := ''

	cFilAnt := cEmpresa
	cFil    := xFilial(cTabela)
	cFilAnt := cFilSALVA // Retorna Cache
Return cFil

Method CompareAccess(cFilBase, cFil) Class DMS_FilialHelper
	Local nBaseSize := LEN(ALLTRIM(cFilBase))
	Local nCompSize := LEN(ALLTRIM(cFil    ))
	Local cRet := Nil

	If nBaseSize == 0
		cRet := 'LIBERAL'
	ElseIf nBaseSize == nCompSize .OR. nBaseSize < nCompSize
		// o == acima é avaliado como cortar, pois precisa entrar no where da query, pois pode
		// ser que o B1 tenha E01 e o registro E02 por exemplo, eles tem o mesmo tamanho mas precisa entrar na query pois são diferentes
		cRet := 'CORTAR'
	ElseIf nBaseSize > nCompSize
		cRet := 'FECHADO'
	EndIf
Return cRet


/*/{Protheus.doc} GetAllFilEmpresa
Retorna todas as filiais do mesmo grupo de empresa logado
@type method
@author Rubens
@since 25/11/2015
@version 1.0
@param lAllFil, booleano, Indica se deve retornar todas as filiais
/*/
Method GetAllFilEmpresa(lAllFil) Class DMS_FilialHelper
	Local aRetorno
	Local aFilAtu
	If !lAllFil
		aRetorno := { cFilAnt }
	Else
		aFilAtu  := FWArrFilAtu() // carrega os dados da Filial logada ( Grupo de Empresa / Empresa / Filial )
		aRetorno := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. ) // Levanta todas as Filiais da Empresa logada (vetor utilizado no FOR das Filiais)
	EndIf
Return aRetorno

/*/{Protheus.doc} GetAllFilGrupoEmpresa
Retorna todas as filiais do mesmo grupo de empresa logado.
O metodo GetAllFilEmpresa retorna todas as filiais do mesmo grupo de empresa/unidade de negocio.
@type method
@author Rubens
@since 25/11/2015
@version 1.0
/*/
Method GetAllFilGrupoEmpresa() Class DMS_FilialHelper
	Local aFilAtu  := FWArrFilAtu()
	Local aSM0     := FWLoadSM0()
	Local aRetorno := {}
	aEval(aSM0,{ |x| IIF( x[SM0_GRPEMP] == aFilAtu[SM0_GRPEMP] , AADD( aRetorno , x[SM0_CODFIL] ) , NIL ) })
Return aRetorno

/*/{Protheus.doc} FiltroFilial
Metodo utilizado para filtrar as filiais que o usuario pode ter acesso. ( Permissao no VAI )
Filtro executado de acordo com a configuracao de gestao corporativa
@type method
@author Rubens
@since 25/11/2015
@version 1.0
@param cAtuFilial, character, Filial que o usuario esta logado
@param aPesqFilial, array, Matriz com as filiais do sistema
@param cNivelFiltro, character, Nivel considerado no filtro (1=Filtro pelo primeiro nivel da Gestao Corporativa, 2=Filtro pelo segundo nivel, 3=Filtro pelo terceiro nivel)
/*/
Method FiltroFilial(cAtuFilial, aPesqFilial, cNivelFiltro) Class DMS_FilialHelper
	Local aAuxRetorno := {}
	Local nCont
	Local cFilFilial
	Local nNivelFiltro
	If Empty(self:cLayout)
		self:LoadLayout()
	EndIf
	nNivelFiltro := Val(cNivelFiltro)
	If nNivelFiltro == 0
		aAuxRetorno := aClone(aPesqFilial)
	Else
		cFilFilial := Left(cAtuFilial, Self:aNivel[nNivelFiltro,2] )
		aEval(aPesqFilial,{ |x| IIf( Left( x , Self:aNivel[nNivelFiltro,2] ) == cFilFilial , AADD( aAuxRetorno , x ) , NIL ) })
	EndIf
Return aClone(aAuxRetorno)


/*/{Protheus.doc} LoadLayout
Carrega o layout de Gestao Corporativa configurado.
@type method
@author Rubens
@since 25/11/2015
@version 1.0
/*/
Method LoadLayout() Class DMS_FilialHelper
	Local nPos
	Local nAuxTam2 := 0
	self:cLayout := AllTrim(FWSM0Layout())
	If Empty(self:cLayout)
		self:cLayout := "FF"
	EndIf
	self:aNivel := {{0,0,""},{0,0,""},{0,0,""}}

	nAuxNivel := 1
	nAuxTam := 0
	For nPos := 1 to Len(self:cLayout)
		nAuxTam++
		nAuxTam2++
		If nPos == Len(self:cLayout) .or. (SubStr(self:cLayout,nPos,1) <> SubStr(self:cLayout,nPos + 1,1))
			self:aNivel[nAuxNivel][1] := nAuxTam
			self:aNivel[nAuxNivel][2] := nAuxTam2
			nAuxTam := 0
			nAuxNivel++
		EndIf
	Next nPos
Return

/*/{Protheus.doc} DMS_FaseFinanciamento
	Representa tabela do VX5

	@author Vinicius Gati
	@since 06/03/2015
/*/
Class DMS_FaseFinanciamento
	Method New() CONSTRUCTOR
	Method GetTbCode()
EndClass

/*/{Protheus.doc} New

	@author Vinicius Gati
	@since  06/03/2015
/*/
Method New() Class DMS_FaseFinanciamento
Return Self

Method GetTbCode() Class DMS_FaseFinanciamento
Return '031'

/*/{Protheus.doc} DMS_FasesOrcamento

	@author Vinicius Gati
	@since 06/03/2015
/*/
Class DMS_FasesOrcamento
	Data oData

	Method New() CONSTRUCTOR
	Method All()
	Method Get()
EndClass

/*/{Protheus.doc} New

	@author Vinicius Gati
	@since  06/03/2015
/*/
Method New() Class DMS_FasesOrcamento
	aStatus := {;
		{"0", STR0004 },; // "ORÇAMENTO DIGITADO"
		{"X", STR0005 },; // "ORÇAMENTO FECHADO"
		{"C", STR0006 },; // "ORÇAMENTO CANCELADO"
		{"2", STR0007 },; // "MARGEM DE LUCRO"
		{"3", STR0008 },; // "LIMITE DE CREDITO"
		{"4", STR0009 },; // "SEPARACAO E CONFERENCIA"
		{"5", STR0010 },; // "LIBERACAO DE DIVERGENCIA"
		{"E", STR0011 },; // "ORCAMENTO ENVIO DE EMAIL"
		{"R", STR0012 },; // "RESERVA O ITEM"
		{"O", STR0013 },; // "IMPRIME ORDEM DE BUSCA"
		{"B", STR0014 },; // "GRAVAÇÃO DO VQH (BACKORDER)"
		{"T", STR0001 },; // "Aguard. Transf./Reserva"
		{"I", STR0002 },; // Exportado para OS
		{"F", STR0003 } ; // Pronto para faturar
	}
	If ( ExistBlock("VXFNB001") )
		aStatus := ExecBlock("VXFNB001",.f.,.f.,{aStatus})
	EndIf
	::oData := DMS_DataContainer():New(aStatus)
Return Self

Method All(cNumOrc) Class DMS_FasesOrcamento
Return Self:oData

Method Get(cStats) Class DMS_FasesOrcamento
	cVal := Self:oData:GetValue(cStats)
Return cVal

/*/{Protheus.doc} GetAllFilPermis
Retorna todas as filiais permitidas para o usuario do mesmo grupo de empresa logado
@type method
@author Andre Luis Almeida
@since 28/04/2016
@version 1.0
@param lAllFil, booleano, Indica se deve retornar todas as filiais ou somente as permitidas para o usuario
/*/
Method GetAllFilPermis(lAllFil) Class DMS_FilialHelper
	Local ni       := 0
	Local aAuxRet  := {}
	Local xConfUsr := {} // Configuracoes do Usuario
	Local aRet     := {}
	Local oArrHlp  := DMS_ArrayHelper():New()

	PswOrder(1)
	PswSeek(__cUserId, .T.)
	xConfUsr := PswRet()

	aAuxRet := self:GetAllFilEmpresa(.t.) // retorna todas as filiais

	if lAllFil .or. xConfUsr[2,6,1] == "@@@@" // @@@@ = Todas as Empresas/Filiais
		aRet := oArrHlp:Map( FwLoadSm0(), {|sm0| sm0[1] + sm0[2] } )
	else
		aRet := xConfUsr[2,6]
	end
	// busca os que estão no grupo logado
	// e também tamanho compatível com a empresa logada, compatível = mesma nível de acesso
	aRet := oArrHlp:Select( aRet, {|f|;
		LEFT(f, LEN(cEmpAnt)) == cEmpAnt .AND. LEN(f) == LEN(cEmpAnt + cFilAnt);
	})
	aRet := oArrHlp:Map( aRet, {|f| RIGHT(f, LEN(f)-LEN(cEmpAnt)) } ) // pega somente os unicos
Return oArrHlp:Uniq(aRet)
