#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH
#INCLUDE "TOPCONN.CH"
#INCLUDE "JURWCASO.CH"

#IFDEF SPANISH
	#define STR0001 "Consulta de casos de cliente pelo codigo, titulo ou data de abertura"
	#define STR0002 "Nenhum caso encontrado."
#ELSE
	#IFDEF ENGLISH
		#define STR0001 "Consulta de casos de cliente pelo codigo, titulo ou data de abertura"
		#define STR0002 "Nenhum caso encontrado."
	#ELSE
		#define STR0001 "Consulta de casos de cliente pelo codigo, titulo ou data de abertura"
		#define STR0002 "Nenhum caso encontrado."
	#ENDIF
#ENDIF

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCASO
WebService para Consulta de casos de cliente pelo codigo, titulo ou data de abertura

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsService JURWCASO Description STR0001 //"Consulta de casos de cliente pelo codigo, titulo ou data de abertura"

WsData cCodCliente As String
WsData cCodCaso    As String
WsData cDescTitulo As String
WsData cDataAbe    As String
WsData cAtivo      As String
WsData cLoja       As String
WsData cOperador   As String
WsData cRetorno    As struRetCas //Estrutura de Retorno do WebService

WsMethod FindCasos

EndWsService

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCASO
WebService para Consulta de casos de cliente pelo codigo, titulo ou data de abertura

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct struRetCas

WsData lRet    As Boolean            //Status do WSTrue / False
WsData cStatus As String             //Status da Operacao 1=OK / 2=Erro
WsData MsgErro As String Optional    //Mensagem de Erro se sStatus for 2
WsData aCasos  As Array of struCasos

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCASO
WebService para Consulta de casos de cliente pelo codigo, titulo ou data de abertura

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct struCasos

WsData cCliente  As String			  
WsData cCaso     As String				
WsData cTitulo   As String
WsData cSituacao As String
WsData cEscrit   As String
WsData cAreaJur  As String
WsData cResp     As String
WsData cSolic    As String
WsData cDataEnc  As String
WsData cDataAbe  As String
WsData cLoja     As String

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCASO
WebService para Consulta de casos de cliente pelo codigo, titulo ou data de abertura

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod FindCasos WsReceive cCodCliente, cCodCaso, cDescTitulo, cDataAbe, cAtivo, cLoja, cOperador WsSend cRetorno WsService JURWCASO
Local lRet     := .T.
Local cCodPqCas:= PadR( ::cCodCaso, TamSX3( 'NVE_NUMCAS' )[1] )
Local lFirst   := .T.
Local aArea    := GetArea()
Local cQAlias  := ""
Local cQuery   := ""

cQuery := " SELECT NVE.NVE_FILIAL, NVE.NVE_LCLIEN, NVE.NVE_CCLIEN, NVE.NVE_TITULO, "
cQuery += " NVE.NVE_NUMCAS, NVE.NVE_CESCRI, NVE.NVE_CAREAJ, NVE.NVE_SITUAC, " 
cQuery += " NVE.NVE_CPART1 AS RESP, NVE.NVE_CPART2 AS SOLIC, NVE.NVE_DTENCE, NVE.NVE_DTENTR " 
              
cQuery += " FROM " + RetSqlName("NVE") + " AS NVE " 

cQuery += " WHERE NVE.NVE_FILIAL = '"+ xFilial("NVE")+"' "
cQuery += "   AND NVE.NVE_CCLIEN = '"+ cCodCliente+"' "

If !Empty(cAtivo)
	cQuery += "   AND NVE.NVE_SITUAC = '" + cAtivo + "' "
EndIf

If !Empty(cLoja)
	cQuery += "   AND NVE.NVE_LCLIEN = '" + cLoja + "' "
EndIf
	
If !Empty(cCodCaso)
	cQuery += "   AND NVE.NVE_NUMCAS " + cOperador + " '" + cCodPqCas + "' "
Else
	cQuery += "   AND UPPER(NVE.NVE_TITULO) LIKE '%" + UPPER(cDescTitulo) + "%' "
EndIf

cQuery += "	  AND NVE.D_E_L_E_T_ = ' ' "
       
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
	
	aAdd( ::cRetorno:aCasos, WsClassNew("struCasos") )
	aTail( ::cRetorno:aCasos ):cCliente := (cQAlias)->NVE_CCLIEN
	aTail( ::cRetorno:aCasos ):cCaso    := (cQAlias)->NVE_NUMCAS
	aTail( ::cRetorno:aCasos ):cTitulo  := (cQAlias)->NVE_TITULO
	aTail( ::cRetorno:aCasos ):cSituacao:= (cQAlias)->NVE_SITUAC
	aTail( ::cRetorno:aCasos ):cEscrit  := (cQAlias)->NVE_CESCRI
	aTail( ::cRetorno:aCasos ):cAreaJur := (cQAlias)->NVE_CAREAJ
	aTail( ::cRetorno:aCasos ):cResp    := (cQAlias)->RESP
	aTail( ::cRetorno:aCasos ):cSolic   := (cQAlias)->SOLIC
	aTail( ::cRetorno:aCasos ):cDataEnc := (cQAlias)->NVE_DTENCE
	aTail( ::cRetorno:aCasos ):cDataAbe := (cQAlias)->NVE_DTENTR
	aTail( ::cRetorno:aCasos ):cLoja    := (cQAlias)->NVE_LCLIEN
	
	(cQAlias)->( dbSkip() )
	
EndDo

lRet = !Empty(::cRetorno:aCasos)

if !lRet

	aAdd( ::cRetorno:aCasos, WsClassNew("struCasos") )
	aTail( ::cRetorno:aCasos ):cCliente := ""
	aTail( ::cRetorno:aCasos ):cCaso    := ""
	aTail( ::cRetorno:aCasos ):cTitulo  := ""
	aTail( ::cRetorno:aCasos ):cSituacao:= ""
	aTail( ::cRetorno:aCasos ):cEscrit  := ""
	aTail( ::cRetorno:aCasos ):cAreaJur := ""
	aTail( ::cRetorno:aCasos ):cResp    := ""
	aTail( ::cRetorno:aCasos ):cSolic   := ""
	aTail( ::cRetorno:aCasos ):cDataEnc := ""
	aTail( ::cRetorno:aCasos ):cDataAbe := ""
	aTail( ::cRetorno:aCasos ):cLoja    := ""

	::cRetorno:lRet    	:= .F.
	::cRetorno:cStatus	:= "2"
	::cRetorno:MsgErro	:= STR0002 //"Nenhum caso encontrado."
	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWCASO
WebService para Consulta de casos de cliente pelo codigo, titulo ou data de abertura

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JURWCASO()
Return .T.
