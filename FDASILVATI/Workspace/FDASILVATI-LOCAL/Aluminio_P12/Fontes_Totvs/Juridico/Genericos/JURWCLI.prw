#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH
#INCLUDE "TOPCONN.CH"
#INCLUDE "JURWCLI.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCLI
WebService para Consulta de cliente pelo codigo ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsService JURWCLI Description STR0001 //"Consulta de cliente pelo codigo ou nome"

WsData cCod     As String
WsData cNome    As String
WsData cLoja    As String
WsData cRetorno As structcRet //Estrutura de Retorno do WebService

WsMethod FindClientes

EndWsService

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCLI
WebService para Consulta de cliente pelo codigo ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct structcRet

WsData lRet    As Boolean              //Status do WSTrue / False
WsData cStatus As String               //Status da Operacao 1=OK / 2=Erro
WsData MsgErro As String Optional      //Mensagem de Erro se sStatus for 2
WsData aNomes  As Array of structNomes

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCLI
WebService para Consulta de cliente pelo codigo ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct structNomes

WsData cCodCli As String			  
WsData cNomCli As String				
WsData cLoja   As String				

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCLI
WebService para Consulta de cliente pelo codigo ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod FindClientes WsReceive cCod, cNome, cLoja WsSend cRetorno WsService JURWCLI
Local lRet     := .T.
Local cCodPesq := PadR( ::cCod, TamSX3( 'A1_COD' )[1] )
Local lFirst   := .T.
Local aArea    := GetArea()
Local cQAlias  := ""
Local cQuery   := ""

cQuery := " SELECT SA1.A1_FILIAL, SA1.A1_COD, SA1.A1_NOME, SA1.A1_LOJA "
cQuery += " FROM " + RetSqlName("SA1") + " AS SA1 " 
cQuery += " WHERE SA1.A1_FILIAL = '"+ xFilial("SA1")+"' "

If !Empty(cLoja)
	cQuery += "   AND SA1.A1_LOJA = '" + cLoja + "' "
EndIf
	
If !Empty(cCod)
	cQuery += "   AND SA1.A1_COD = '" + cCodPesq + "' "
Else
	cQuery += "   AND UPPER(SA1.A1_NOME) LIKE '%" + UPPER(cNome) + "%' "
EndIf

cQuery += "	  AND SA1.D_E_L_E_T_ = ' ' "
       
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

	aAdd( ::cRetorno:aNomes, WsClassNew("structNomes") )
	aTail( ::cRetorno:aNomes ):cCodCli := (cQAlias)->A1_COD
	aTail( ::cRetorno:aNomes ):cNomCli := (cQAlias)->A1_NOME
	aTail( ::cRetorno:aNomes ):cLoja   := (cQAlias)->A1_LOJA

	(cQAlias)->( dbSkip() )
	
EndDo

lRet = !Empty(::cRetorno:aNomes)

if !lRet

	aAdd( ::cRetorno:aNomes, WsClassNew("structNomes") )
	aTail( ::cRetorno:aNomes ):cCodCli := ""
	aTail( ::cRetorno:aNomes ):cNomCli := ""
	aTail( ::cRetorno:aNomes ):cLoja   := ""

	::cRetorno:lRet    	:= .F.
	::cRetorno:cStatus	:= "2"
	::cRetorno:MsgErro	:= STR0002 //"Nenhum cliente encontrado."
	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCLI
WebService para Consulta de cliente pelo codigo ou nome

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JURWCLI()
Return .T.
