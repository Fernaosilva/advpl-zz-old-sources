#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

WSSTRUCT MenuVisao        
	WSDATA Visao		     As String  OPTIONAL
	WSDATA NivelIni		 As Integer OPTIONAL
	WSDATA NivelAprov  	 As Integer OPTIONAL
ENDWSSTRUCT                            

WSSERVICE Menu DESCRIPTION "Acesso Menus"
	WSDATA DadosMenu        As MenuVisao
	WSDATA Portal		 	  As String
	WSDATA CodMenu		 	  As String
	WSDATA WsNull			As String OPTIONAL
	WSDATA Compatib			As String

    WSDATA UserAval         AS String
    WSDATA ParamAval        AS String
    WSDATA ParamResult      AS String
	                                                                                                 
	WSMETHOD GetDadosMenu  DESCRIPTION "GetDadosMenu"
    WSMETHOD GetRHParam    DESCRIPTION "GetRHParam"
    WSMETHOD ChkInd  	   DESCRIPTION "ChkInd"
ENDWSSERVICE

WSMETHOD GetDadosMenu WSRECEIVE Portal, CodMenu WSSEND DadosMenu WSSERVICE Menu
		dbSelectArea("AI8")
		dbSetOrder(1) //AI8_FILIAL+AI8_PORTAL+AI8_CODMNU
		::DadosMenu	:= WsClassNew('MenuVisao')
		If dbSeek( xFilial("AI8") + ::Portal + ::CodMenu)
			::DadosMenu:Visao      := AI8->AI8_VISAPV
			::DadosMenu:NivelIni   := AI8->AI8_INIAPV
			::DadosMenu:NivelAprov := AI8->AI8_APRVLV
		Else
			::DadosMenu:Visao      := ""
			::DadosMenu:NivelIni   := 0
			::DadosMenu:NivelAprov := 99
		EndIf
RETURN .T.


WSMETHOD GetRHParam WSRECEIVE UserAval, ParamAval WSSEND ParamResult WSSERVICE Menu
Local aArea    := GetArea()
Local lRetorno := .T.
If PrtChkUser(::UserAval,"CFGDictionary","GetParam")
    //Se não existir retorna "#"
    ::ParamResult := SuperGetMv(::ParamAval,.F.,"#") 
Else
    lRetorno := .F.
EndIf

RestArea(aArea)
Return(lRetorno)

WSMETHOD ChkInd WSRECEIVE WsNull WSSEND Compatib WSSERVICE Menu
		Local aArea := GetArea()
		
		dbSelectArea("SIX")
		DbSetOrder(1)
		If(!dbSeek("AI8"+"4"),::Compatib := "0",::Compatib := "1")
		
		RestArea(aArea)
RETURN .T.

Function WSMENU
RETURN

