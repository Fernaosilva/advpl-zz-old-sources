#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

User Function _PESDFAH ; Return  // "dummy" function - Internal Use 

WSSTRUCT CLI_FAT_PENDENCIA
	WSDATA NUM_TITULO	AS String
	WSDATA PARCELA		AS String
ENDWSSTRUCT

WSSTRUCT DADOSCLIENTE
	WSDATA MENSAGEM AS STRING
	WSDATA TUDO_OK AS BOOLEAN
	WSDATA FAT_PENDENCIA AS ARRAY OF CLI_FAT_PENDENCIA
ENDWSSTRUCT

WSSERVICE WSSISJURIFATURA DESCRIPTION "Metodos para verificacao de pendencias de clientes no financeiro do sistema Microsiga Protheus"
          
 	WSDATA CODCLIENTE		As String
	WSDATA LOJA				As String
    
    WSDATA RETORNOCLIENTE AS DADOSCLIENTE
    
	//****************************
	//*Metodos CONSULTA PENDENCIAS
	//****************************
	WSMETHOD GETCLIENTEPEND	DESCRIPTION "Lista de Pendencias de um cliente no Financeiro do sistema Microsiga Protheus"
	
ENDWSSERVICE

WSMETHOD GETCLIENTEPEND WSRECEIVE CODCLIENTE, LOJA WSSEND RETORNOCLIENTE WSSERVICE WSSISJURIFATURA
    
Local aArea		:= GetArea()
Local lRet		:= .F.
Local cQryFU0	:= ""
Local cAlsFU0	:= ""
Local nContPend	:= 1
Local cCodCli	:= PADL(::CODCLIENTE,TAMSX3("FU0_CLIENT")[1],'0')
Local cLojCli	:= PADL(::LOJA,TAMSX3("FU0_LOJA")[1],'0')

dbSelectArea("FU0")

cQryFU0 := " SELECT "
cQryFU0 += "  	FU0_FATNUM, FU0_FATPAR "
cQryFU0 += " FROM "+RetSqlTab("FU0") + " "
cQryFU0 += " WHERE FU0.D_E_L_E_T_ <> '*' AND FU0.FU0_CLIENT = '"+cCodCli+"' AND FU0.FU0_LOJA = '"+cLojCli+"' AND FU0.FU0_OK IN ('1','3') "
cQryFU0 += " GROUP BY FU0_FATNUM, FU0_FATPAR "
cQryFU0 := ChangeQuery(cQryFU0)
cAlsFU0 := GetNextAlias()
dbUseArea(.T., 'TOPCONN', TCGENQRY(,,cQryFU0),cAlsFU0, .F., .T.)

If (cAlsFU0)->(!Eof())
	While (cAlsFU0)->(!Eof())
		lRet := .T.	
		//Preenche o array		
		AADD(::RETORNOCLIENTE:FAT_PENDENCIA, WsClassNew("CLI_FAT_PENDENCIA"))
		
	 	::RETORNOCLIENTE:FAT_PENDENCIA[nContPend]:NUM_TITULO	:= (cAlsFU0)->FU0_FATNUM
	 	::RETORNOCLIENTE:FAT_PENDENCIA[nContPend]:PARCELA		:= (cAlsFU0)->FU0_FATPAR
		
		nContPend++
		(cAlsFU0)->(DbSkip())
	EndDo
Else
	AADD(::RETORNOCLIENTE:FAT_PENDENCIA, WsClassNew("CLI_FAT_PENDENCIA"))		
 	::RETORNOCLIENTE:FAT_PENDENCIA[1]:NUM_TITULO	:= "0"
 	::RETORNOCLIENTE:FAT_PENDENCIA[1]:PARCELA		:= "0"
EndIf
(cAlsFU0)->(dbCloseArea())

If(lRet == .F.)
//	SetSoapFault( "Metodo: GETCLIENTEPEND", "NENHUMA PENDENCIA ENCONTRADA." )
	::RETORNOCLIENTE:MENSAGEM := "NENHUMA PENDENCIA ENCONTRADA."
Else
	::RETORNOCLIENTE:MENSAGEM := "PENDÊNCIA(S) ENCONTRADA(S)."
EndIf

::RETORNOCLIENTE:TUDO_OK := lRet
	
RestArea(aArea)
		
Return .T.