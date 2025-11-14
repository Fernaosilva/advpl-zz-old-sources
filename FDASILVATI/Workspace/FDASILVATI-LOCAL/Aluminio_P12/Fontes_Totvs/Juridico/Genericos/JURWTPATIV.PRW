#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH
#INCLUDE "TOPCONN.CH"
#INCLUDE "JURWTPATIV.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTPATIV
WebService para consulta de tipo de atividade

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsService JURWTPATIV Description STR0001

WsData cTipoAtiv   As String
WsData cDescTpAtiv As String
WsData cAtivo      As String
WsData cRetorno    As struRetTpAtiv //Estrutura de Retorno do WebService

WsMethod FindTpAtiv

EndWsService

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTPATIV
WebService para consulta de tipo de atividade

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct struRetTpAtiv

WsData lRet    As Boolean             //Status do WSTrue / False
WsData cStatus As String              //Status da Operacao 1=OK / 2=Erro
WsData MsgErro As String Optional     //Mensagem de Erro se sStatus for 2
WsData aTpAtiv As Array of struTpAtiv

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTPATIV
WebService para consulta de tipo de atividade

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct struTpAtiv

WsData cTpAtivFilial As String
WsData cCodTpAtiv    As String
WsData cTitulo       As String
WsData cPart         As String
WsData cAtivo        As String

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTPATIV
WebService para consulta de tipo de atividade

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod FindTpAtiv WsReceive cTipoAtiv, cDescTpAtiv, cAtivo WsSend cRetorno WsService JURWTPATIV
Local lRet     := .T.
Local cCodPqTp:= PadR( ::cTipoAtiv, TamSX3( 'NRC_COD' )[1] )
Local lFirst   := .T.
Local aArea    := GetArea()
Local cQAlias  := ""
Local cQuery   := ""

cQuery := " SELECT NRC.NRC_FILIAL, NRC.NRC_COD, NRC.NRC_DESC, "
cQuery += " NRC.NRC_PART, NRC.NRC_ATIVO " 
cQuery += " FROM " + RetSqlName("NRC") + " AS NRC " 
cQuery += " WHERE NRC.NRC_FILIAL = '"+ xFilial("NRC")+"' "

If !Empty(cAtivo)
	cQuery += " AND NRC.NRC_ATIVO = '" + cAtivo + "' "
EndIf

If !Empty(cCodPqTp)
	cQuery += " AND NRC.NRC_COD = '" + cCodPqTp + "' "
Else
	cQuery += " AND UPPER(NRC.NRC_DESC) LIKE '%" + UPPER(cDescTpAtiv) + "%' "
EndIf

cQuery += " AND NRC.D_E_L_E_T_ = ' ' "

conout(cQuery)

cQAlias := CriaTrab(,.F.)
TcQuery cQuery ALIAS &(cQAlias) NEW 

While (!(cQAlias)->( EOF() )) 

	If lFirst
		::cRetorno:lRet    := .T.
		::cRetorno:cStatus := "1"
		::cRetorno:MsgErro := ""
		lFirst             := .F.
	EndIf

	aAdd( ::cRetorno:aTpAtiv, WsClassNew("struTpAtiv") )
	aTail( ::cRetorno:aTpAtiv ):cCodTpAtiv    := (cQAlias)->NRC_COD
	aTail( ::cRetorno:aTpAtiv ):cTitulo       := (cQAlias)->NRC_DESC
	aTail( ::cRetorno:aTpAtiv ):cTpAtivFilial := (cQAlias)->NRC_FILIAL
	aTail( ::cRetorno:aTpAtiv ):cPart         := (cQAlias)->NRC_PART
	aTail( ::cRetorno:aTpAtiv ):cAtivo        := (cQAlias)->NRC_ATIVO

	(cQAlias)->( dbSkip() )

EndDo

lRet = !Empty(::cRetorno:aTpAtiv)

if !lRet

	aAdd( ::cRetorno:aTpAtiv, WsClassNew("struTpAtiv") )
	aTail( ::cRetorno:aTpAtiv ):cCodTpAtiv := ""
	aTail( ::cRetorno:aTpAtiv ):cTitulo    := ""
	aTail( ::cRetorno:aTpAtiv ):cFilial    := ""
	aTail( ::cRetorno:aTpAtiv ):cPart      := ""
	aTail( ::cRetorno:aTpAtiv ):cAtivo     := ""

	::cRetorno:lRet    := .F.
	::cRetorno:cStatus := "2"
	::cRetorno:MsgErro := STR0002 //"Nenhum tipo de atividade encontrado."

EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTPATIV
WebService para consulta de tipo de atividade

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JURWTPATIV()
Return .T.
