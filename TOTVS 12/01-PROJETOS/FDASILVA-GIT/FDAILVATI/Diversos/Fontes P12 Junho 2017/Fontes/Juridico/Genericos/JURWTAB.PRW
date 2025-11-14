#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH
#INCLUDE "TOPCONN.CH"
#INCLUDE "JURWTAB.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTAB
WebService para Consulta de serviços tabelados pelo código ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsService JURWTAB Description STR0001 //"Consulta de serviços tabelados pelo código ou nome"

WsData cCod     As String
WsData cNome    As String
WsData cLoja    As String
WsData cRetorno As structcRetTab //Estrutura de Retorno do WebService

WsMethod FindServTabelado

EndWsService

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTAB
WebService para Consulta de serviços tabelados pelo código ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct structcRetTab

WsData lRet     As Boolean                //Status do WSTrue / False
WsData cStatus  As String                 //Status da Operacao 1=OK / 2=Erro
WsData MsgErro  As String Optional        //Mensagem de Erro se sStatus for 2
WsData aServTab As Array of structServTab

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTAB
WebService para Consulta de serviços tabelados pelo código ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct structServTab

WsData cCodTab As String			  
WsData cNomTab As String				

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTAB
WebService para Consulta de serviços tabelados pelo código ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod FindServTabelado WsReceive cCod, cNome, cLoja WsSend cRetorno WsService JURWTAB
Local lRet     := .T.
Local cCodPesq := PadR( ::cCod, TamSX3( 'NRD_COD' )[1] )
Local lFirst   := .T.
Local aArea    := GetArea()
Local cQAlias  := ""
Local cQuery   := ""

cQuery := " SELECT NRD.NRD_FILIAL, NRD.NRD_COD, NRD.NRD_DESCH "
cQuery += " FROM " + RetSqlName("NRD") + " AS NRD " 
cQuery += " WHERE NRD.NRD_FILIAL = '"+ xFilial("NRD")+"' "

If !Empty(cLoja)
	cQuery += " AND NRD.NRD_LOJA = '" + cLoja + "' "
EndIf
	
If !Empty(cCod)
 	cQuery += " AND NRD.NRD_COD = '" + cCodPesq + "' "
Else
 	cQuery += " AND UPPER(NRD.NRD_DESCH) LIKE '%" + UPPER(cNome) + "%' "
EndIf

cQuery += " AND NRD.D_E_L_E_T_ = ' ' "
       
//conout(cQuery)
  
cQAlias := CriaTrab(,.F.)
TcQuery cQuery ALIAS &(cQAlias) NEW 

While (!(cQAlias)->( EOF() )) 
	
	If lFirst
		::cRetorno:lRet    := .T.
		::cRetorno:cStatus := "1"
		::cRetorno:MsgErro := ""
		lFirst             := .F.
	EndIf

	aAdd( ::cRetorno:aServTab, WsClassNew("structServTab") )
	aTail( ::cRetorno:aServTab ):cCodTab := (cQAlias)->NRD_COD
	aTail( ::cRetorno:aServTab ):cNomTab := (cQAlias)->NRD_DESCH

	(cQAlias)->( dbSkip() )
	
EndDo

lRet = !Empty(::cRetorno:aServTab)

if !lRet

	aAdd( ::cRetorno:aServTab, WsClassNew("structServTab") )
	aTail( ::cRetorno:aServTab ):cCodTab := ""
	aTail( ::cRetorno:aServTab ):cNomTab := ""

	::cRetorno:lRet    	:= .F.
	::cRetorno:cStatus	:= "2"
	::cRetorno:MsgErro	:= STR0002 //"Nenhum serviço tabelado encontrado."
	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWTAB
WebService para Consulta de serviços tabelados pelo código ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JURWTAB()
Return .T.