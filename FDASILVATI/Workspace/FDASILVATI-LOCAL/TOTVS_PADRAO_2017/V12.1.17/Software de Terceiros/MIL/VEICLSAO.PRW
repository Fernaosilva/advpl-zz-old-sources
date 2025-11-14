////////////////
// Versao 001 //
////////////////
#include "protheus.ch"

Function VEICLSAO()
Return()

/*/{Protheus.doc} DMS_Oficina
	Classe com dados pertinentes a oficina

	@type class
	@author Rubens
	@since 02/05/2014
/*/
Class DMS_Oficina
	Data nHorasDispo AS Numeric 
	Data aProdutivos AS Array Init Array(0) // Array de Objetos do tipo Produtivo
	Data aPeriodo    AS Array Init Array(0) // Array de Periodos ...
	
	Method New() Constructor
	Method GetProdutivos()
	Method FindProdutivo()
	Method LoadProdutivo()
	Method LoadEscala()
	Method GetHoras()	
EndClass

/*/{Protheus.doc} New
	Construtor simples DMS_Oficina
	@author       Rubens Takahashi
	@since        02/05/2014
	@version      1.0
/*/
Method New() Class DMS_Oficina
//	Self:SetFilial(cFilAnt)
	Self:aProdutivos := {}
Return Self

//Method SetFilial(pcFilial) Class DMS_Oficina
//	Self:cFilialCons := pcFilial
//Return 

//Method GetFilial() Class DMS_Oficina
//Return Self:cFilialCons

Method GetProdutivos() Class DMS_Oficina
Return Self:aProdutivos

Method FindProdutivo(pCodigo) Class DMS_Oficina
	Local oRetorno
	If aScan( Self:aProdutivos , { |x| x:cCodigo == pCodigo } ) > 0
		oRetorno := Self:aProdutivos[ aScan( Self:aProdutivos , { |x| x:cCodigo == pCodigo } ) ]
	Else
		AADD( Self:aProdutivos , DMS_Produtivo():New( pCodigo ) )
 		oRetorno := Self:aProdutivos[ Len(Self:aProdutivos) ]
	EndIf

Return oRetorno

Method LoadProdutivo() Class DMS_Oficina
	Local cSQL
	Local TPROD := "TPROD"
	Self:aProdutivos := {}
	
	cSQL := "SELECT VAI.VAI_CODTEC "
	cSQL +=  " FROM " + RetSQLName("VAI") + " VAI "
	cSQL += " WHERE VAI.VAI_FILIAL = '" + xFilial("VAI") + "'"
	cSQL +=   " AND VAI.VAI_FILPRO = '" + cFilAnt + "'"
	cSQL +=   " AND VAI.VAI_FUNPRO = '1'" // Somente produtivos
	cSQL +=   " AND VAI.D_E_L_E_T_ = ' '"
	cSQL +=  "ORDER BY VAI.VAI_CODTEC"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), TPROD , .F., .T. )
	While !(TPROD)->(Eof())
		AADD( Self:aProdutivos , DMS_Produtivo():New( (TPROD)->VAI_CODTEC ) )
		(TPROD)->(dbSkip())
	End
	(TPROD)->(dbCloseArea())
Return

/*/{Protheus.doc} LoadEscala
	Carrega uma escala dado um periodo
	
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
	@param pdDataIni, data, Data inicio
	@param pdDataFim, data, Data fim
/*/
Method LoadEscala(pdDataIni,pdDataFim) Class DMS_Oficina
	Local nPos
	Self:nHorasDispo := 0
	For nPos := 1 to Len(Self:aProdutivos)
		If nPos > 1
			Self:aProdutivos[nPos]:aPeriodo := Self:aPeriodo
		EndIf
		Self:aProdutivos[nPos]:LoadEscala(pdDataIni,pdDataFim)
		Self:nHorasDispo += Self:aProdutivos[nPos]:nHorasDispo
		If nPos == 1
			Self:aPeriodo := aClone(Self:aProdutivos[1]:aPeriodo)
		EndIf
	Next nPos
Return

/*/{Protheus.doc} GetHoras
	Retorna as horas disponiveis para a Oficina
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
	@param pdDataIni, data, Data inicio
	@param pdDataFim, data, Data fim
/*/
Method GetHoras(pdDataIni,pdDataFim) Class DMS_Oficina
	If Self:GetProdutivo() == NIL .or. Len(Self:GetProdutivo()) == 0
		Self:LoadProdutivo()
	EndIf
	Self:LoadEscala(pdDataIni,pdDataFim)
Return Self:nHorasDispo
