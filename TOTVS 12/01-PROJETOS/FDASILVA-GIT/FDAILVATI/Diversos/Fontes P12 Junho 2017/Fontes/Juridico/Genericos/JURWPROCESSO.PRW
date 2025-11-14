#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH
#INCLUDE "TOPCONN.CH"
#INCLUDE "JURWTPATIV.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWSPROCESSOS
WebService para consulta dos processos da base
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/                                                                    
//-------------------------------------------------------------------
WsService JURWSPROCESSOS Description STR0001
WsData cRecno   As String 
WsData cQtdProc As Integer  
WsData cProcRec As Integer
WsData cRetorno As struRetProcesso //Estrutura de Retorno do WebService    

WsMethod Processos  
WsMethod QtdTotalProcessos                                                 
WsMethod ProcessoInicial

EndWsService

//----------------------------------------------------------------------
/*/{Protheus.doc} struRetProcesso
WebService para consulta de processos
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//----------------------------------------------------------------------
WsStruct struRetProcesso
WsData lRet    As Boolean             //Status do WSTrue / False
WsData cStatus As String              //Status da Operacao 1=OK / 2=Erro
WsData MsgErro As String Optional     //Mensagem de Erro se sStatus for 2
WsData aProc   As Array of struProcesso

EndWsStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} struProcesso
WebService para consulta dos processos da base
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
WsStruct struProcesso
WsData Filial          As String
WsData CodigoProcesso  As String
WsData Cliente         As String
WsData Loja            As String 
WsData ProcessoOrigem  As String
WsData NumeroProcesso  As String  
WsData Instancia       As String 
WsData Foro            As String
WsData DescricaoCliente As String
WsData Advogado        As String
WsData AdvgParteContra As String
WsData TipoAcao        As String
WSData AreaJuridica    As String
WsData Cidade          As String
WsData Estado          As String
WsData cRecno          As Integer

EndWsStruct        

//-------------------------------------------------------------------
/*/{Protheus.doc} Processos
WebService para consulta de tipo de atividade
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod Processos WsReceive cRecno WsSend cRetorno WsService JURWSPROCESSOS               
Local lRet     := .T.
Local lFirst   := .T.
Local aArea    := GetArea()
Local cQAlias  := ""  
Local cAlias   := "" 
Local cQuery   := ""
    
	Default cRecno := '' 
	
	if Empty(cRecno) 
	  cQuery := " SELECT MIN(R_E_C_N_O_) Id_Proc FROM NWR010"
	  cQuery += "	 WHERE D_E_L_E_T_ = ' ' " 
	  
	  ConOut(cQuery)
	
		cAlias := CriaTrab(,.F.)
		TcQuery cQuery ALIAS &(cAlias) NEW  
		
		if !(cAlias)->(EOF())
		  cRecno := (cAlias)->Id_Proc  
		endif  
	Endif 

	if !Empty(cRecno) 
	  cQuery := ""
		cQuery += " SELECT NWR_FILIAL, NWR_CAJURI, NWR_CCLIEN, NWR_LCLIEN, NWR_PROCOR, "
		cQuery += "        NWR_NUMPRO, NWR_INSTAN, NWR_DFORO,  NWR_DCLIEN, NWR_ADVOG,  "
		cQuery += "        NWR_ADVPC,  NWR_PARTIN, NWR_DTIPAC, NWR_AREA, NWR_CIDADE,   "
		cQuery += "        NWR_ESTADO, R_E_C_N_O_ "
		cQuery += "   FROM NWR010 "
		cQuery += "  WHERE R_E_C_N_O_ = '"+cRecno+"'"
		cQuery += "    AND D_E_L_E_T_ = ' ' "
	
		ConOut(cQuery)
	
		cQAlias := CriaTrab(,.F.)
		TcQuery cQuery ALIAS &(cQAlias) NEW 
	
		While (!(cQAlias)->(EOF())) 
			If lFirst
				::cRetorno:lRet    := .T.
				::cRetorno:cStatus := "1"
				::cRetorno:MsgErro := ""
				lFirst             := .F.
			EndIf
	
			aAdd( ::cRetorno:aProc, WsClassNew("struProcesso") )     
			aTail( ::cRetorno:aProc ):Filial          := (cQAlias)->NWR_FILIAL
			aTail( ::cRetorno:aProc ):CodigoProcesso  := (cQAlias)->NWR_CAJURI
			aTail( ::cRetorno:aProc ):Cliente         := (cQAlias)->NWR_CCLIEN
			aTail( ::cRetorno:aProc ):Loja            := (cQAlias)->NWR_LCLIEN  
			aTail( ::cRetorno:aProc ):ProcessoOrigem  := AllTrim((cQAlias)->NWR_PROCOR)
			aTail( ::cRetorno:aProc ):NumeroProcesso  := AllTrim((cQAlias)->NWR_NUMPRO)
			aTail( ::cRetorno:aProc ):Instancia       := (cQAlias)->NWR_INSTAN
			aTail( ::cRetorno:aProc ):Foro            := AllTrim((cQAlias)->NWR_DFORO)
			aTail( ::cRetorno:aProc ):DescricaoCliente := AllTrim((cQAlias)->NWR_DCLIEN)
			aTail( ::cRetorno:aProc ):Advogado        := AllTrim((cQAlias)->NWR_ADVOG)
			aTail( ::cRetorno:aProc ):AdvgParteContra := AllTrim((cQAlias)->NWR_ADVPC)
			aTail( ::cRetorno:aProc ):TipoAcao        := AllTrim((cQAlias)->NWR_DTIPAC)
			aTail( ::cRetorno:aProc ):AreaJuridica    := AllTrim((cQAlias)->NWR_AREA)
			aTail( ::cRetorno:aProc ):Cidade          := AllTrim((cQAlias)->NWR_CIDADE)
			aTail( ::cRetorno:aProc ):Estado          := AllTrim((cQAlias)->NWR_ESTADO)
			aTail( ::cRetorno:aProc ):cRecno          := (cQAlias)->R_E_C_N_O_
			(cQAlias)->( dbSkip() )                                         
		EndDo		
	Else	
		aAdd( ::cRetorno:aProc, WsClassNew("struProcesso") )
		aTail( ::cRetorno:aProc ):Filial         := ""
		aTail( ::cRetorno:aProc ):CodigoProcesso := ""
		aTail( ::cRetorno:aProc ):Cliente        := ""  
		aTail( ::cRetorno:aProc ):Loja           := "" 
		aTail( ::cRetorno:aProc ):ProcessoOrigem := ""		
		aTail( ::cRetorno:aProc ):NumeroProcesso := ""   
		aTail( ::cRetorno:aProc ):Instancia      := ""
		aTail( ::cRetorno:aProc ):Foro           := ""
		aTail( ::cRetorno:aProc ):DescricaoCliente := ""
		aTail( ::cRetorno:aProc ):Advogado       := ""
		aTail( ::cRetorno:aProc ):AdvgParteContra := ""
		aTail( ::cRetorno:aProc ):TipoAcao       := ""
		aTail( ::cRetorno:aProc ):AreaJuridica   := ""
		aTail( ::cRetorno:aProc ):Cidade        := ""
		aTail( ::cRetorno:aProc ):Estado        := ""
		aTail( ::cRetorno:aProc ):cRecno         :=	""	
	
		::cRetorno:lRet    := .F.
		::cRetorno:cStatus := "2"
		::cRetorno:MsgErro := STR0002 //"Nenhum processo foi localizado.	
	EndIf
	
RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} QtdTotalProcessos
WebService para consulta da quantidade total de processos
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod QtdTotalProcessos WsReceive cRecno WsSend cQtdProc WsService JURWSPROCESSOS               
Local lRet     := .T.
Local aArea    := GetArea()  
Local cAlias   := "" 
Local cQuery   := ""
	 
	cQuery := " SELECT COUNT(R_E_C_N_O_) QtdProc "
	cQuery += " 	FROM "+RetSqlName("NWR")+" NWR "
	cQuery += "  WHERE NWR_FILIAL = '"+xFilial("NWR")+"'"         
	  
	ConOut(cQuery)
	
	cAlias := CriaTrab(,.F.)
	TcQuery cQuery ALIAS &(cAlias) NEW  
		
	if !(cAlias)->(EOF())
		::cQtdProc := (cAlias)->QtdProc  
	Endif        
	
RestArea(aArea)

Return .T.      

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcessoInicial
WebService para consultar o numero do R_E_C_N_O inicial
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
WsMethod ProcessoInicial WsReceive cRecno WsSend cProcRec WsService JURWSPROCESSOS               
Local lRet     := .T.
Local aArea    := GetArea()  
Local cAlias   := "" 
Local cQuery   := ""
	
	cQuery := " SELECT MIN(R_E_C_N_O_) Proc_Rec 
	cQuery += " 	FROM "+RetSqlName("NWR")+" NWR "
	cQuery += "  WHERE NWR_FILIAL = '"+xFilial("NWR")+"'" 
	
	ConOut(cQuery)
	
	cAlias := CriaTrab(,.F.)
	TcQuery cQuery ALIAS &(cAlias) NEW  
		
	if !(cAlias)->(EOF()) 
		::cProcRec := (cAlias)->Proc_Rec 
	Endif  
     
RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURWSPROCESSOS
WebService para consulta de tipo de atividade
@author Clovis Eduardo Teixeira
@since 03/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JURWSPROCESSOS()
Return .T.
