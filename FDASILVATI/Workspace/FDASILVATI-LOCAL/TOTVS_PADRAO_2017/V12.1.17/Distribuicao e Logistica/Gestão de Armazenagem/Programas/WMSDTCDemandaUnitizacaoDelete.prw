#Include "Totvs.ch" 
#Include "WMSDTCDemandaUnitizacaoDelete.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0058
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0058()
Return Nil
//-------------------------------------------------
/*/{Protheus.doc} WMSDTCDemandaUnitizacaoDelete
Classe Exclusão demanda de unitização
@author Squad WMS
@since 05/05/2017
@version 1.0
/*/
//-------------------------------------------------
CLASS WMSDTCDemandaUnitizacaoDelete FROM WMSDTCDemandaUnitizacao
	// Method
	METHOD New() CONSTRUCTOR
	METHOD SetQtdDel(nQtdDel)
	METHOD CanDelete()
	METHOD DeleteD0Q()
	METHOD Destroy()
ENDCLASS
//-------------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author Squad WMS
@since 05/05/2017
@version 1.0
/*/
//-------------------------------------------------
METHOD New() CLASS WMSDTCDemandaUnitizacaoDelete
	_Super:New()
Return

METHOD Destroy() CLASS WMSDTCDemandaUnitizacaoDelete
	FreeObj(Self)
Return

METHOD SetQtdDel(nQtdDel) CLASS WMSDTCDemandaUnitizacaoDelete
	Self:nQtdDel := nQtdDel
Return 

//-------------------------------------------------
/*/{Protheus.doc} CanDelete
Verifica se pode deletar
@author Squad WMS
@since 05/05/2017
@version 1.0
/*/
//-------------------------------------------------
METHOD CanDelete() CLASS WMSDTCDemandaUnitizacaoDelete
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD0Q := ""

	cQuery := " SELECT D0Q.D0Q_ID,"
	cQuery +=        " D0Q.D0Q_CODPRO,"
	cQuery +=        " D0Q.D0Q_STATUS"
	cQuery +=   " FROM "+RetSqlName('D0Q')+" D0Q" 
	cQuery +=  " WHERE D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
	cQuery +=    " AND D0Q.D0Q_DOCTO = '"+Self:cDocumento+"'"
	cQuery +=    " AND D0Q.D0Q_SERIE = '"+Self:cSerie+"'"
	cQuery +=    " AND D0Q.D0Q_CLIFOR = '"+Self:cCliFor+"'"
	cQuery +=    " AND D0Q.D0Q_LOJA = '"+Self:cLoja+"'"
	cQuery +=    " AND D0Q.D0Q_STATUS <> '1'"
	cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD0Q := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0Q,.F.,.T.)
	If (cAliasD0Q)->(!EoF())
		If (cAliasD0Q)->D0Q_STATUS == "2"
			Self:cErro := STR0004 // "A demanda de unitização está em andamento no processo WMS."
		Else
			Self:cErro := STR0005 // "A demanda de unitização está finalizada no processo WMS."
		EndIf
		Self:cErro += CRLF + STR0001 // "Deverá ser desfeito o processo de unitização no WMS manualmente."
		lRet := .F.
	EndIf
	(cAliasD0Q)->(dbCloseArea())
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} DeleteD0Q
Deleta a Demanda de Unitização
@author Squad WMS
@since 05/05/2017
@version 1.0
/*/
//-------------------------------------------------
METHOD DeleteD0Q() CLASS WMSDTCDemandaUnitizacaoDelete
Local lRet       := .T.
	If !(lRet := Self:CanDelete())
		lRet := .F.
	EndIf

	If lRet
		If !(lRet := Self:UndoIntegr())
			Self:cErro := STR0002 // Não foi possível desfazer a integração da demanda de unitização! 
		EndIf
	EndIf
	
	If lRet
		If !(lRet := Self:ExcludeD0Q())
			Self:cErro := STR0003 // Não foi possível excluir a demanda de unitização!
		EndIf
	EndIf
Return lRet