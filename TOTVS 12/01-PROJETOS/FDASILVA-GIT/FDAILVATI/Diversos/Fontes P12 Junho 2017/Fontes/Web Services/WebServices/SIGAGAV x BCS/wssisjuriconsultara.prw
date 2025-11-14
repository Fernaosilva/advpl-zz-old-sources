#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/*
 * Estrutura que recebera os dados dos títulos do tipo RA (Recebimento Antecipado) não compensados no Sistema Microsiga Protheus
 */
WSSTRUCT RA_PENDENCIA
	WSDATA FILIAL		AS STRING
	WSDATA PREFIXO		AS STRING
	WSDATA NUM_TITULO	AS STRING
	WSDATA PARCELA		AS STRING
	WSDATA SALDO		AS FLOAT
ENDWSSTRUCT

/*
 * Estrutura que recebera a estrutura (array) com as RA's pendentes e o retorno da chamada do WS (.T./.F.) 
 */
WSSTRUCT DADOSRETORNO
	WSDATA MENSAGEM		AS STRING
	WSDATA TUDO_OK		AS BOOLEAN
	WSDATA RA_PENDENTES	AS ARRAY OF RA_PENDENCIA
ENDWSSTRUCT

/*
 * Definicao do WS para consulta de pendencias de RA's para um determinado cliente
 */
WSSERVICE WSSISJURICONSULTARA DESCRIPTION "Metodos para verificacao de RA (Recebimentos Antecipados) no Sistema Microsiga Protheus"
          
 	WSDATA CODCLIENTE		As String
	WSDATA LOJA				As String
    
    WSDATA RETORNOPENDENCIA AS DADOSRETORNO
    
	//****************************
	//*Metodos CONSULTA RA'S PENDENTES
	//****************************
	WSMETHOD GETCLIENTERA DESCRIPTION "Retorno de títulos tipo (RA) Pendentes de um cliente no Financeiro do sistema Microsiga Protheus"
	
ENDWSSERVICE

WSMETHOD GETCLIENTERA WSRECEIVE CODCLIENTE, LOJA WSSEND RETORNOPENDENCIA WSSERVICE WSSISJURICONSULTARA
    
Local aArea		:= GetArea()
Local lRet		:= .F.
Local cQrySE1	:= ""
Local cAlsSE1	:= ""
Local nContPend	:= 1
Local cCodCli	:= PADL(::CODCLIENTE,TAMSX3("FU0_CLIENT")[1],'0')
Local cLojCli	:= PADL(::LOJA,TAMSX3("FU0_LOJA")[1],'0')

cQrySE1 := " SELECT "
cQrySE1 += " SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_SALDO "
cQrySE1 += " FROM "+RetSqlName("SE1")+" SE1 "
cQrySE1 += " WHERE SE1.D_E_L_E_T_ <> '*' "
cQrySE1 += " AND SE1.E1_CLIENTE		= '"+cCodCli+"' "
cQrySE1 += " AND SE1.E1_LOJA		= '"+cLojCli+"' "
cQrySE1 += " AND SE1.E1_TIPO		= '"+MVRECANT+"' "
cQrySE1 += " AND SE1.E1_SALDO		> 0 "
cQrySE1 := ChangeQuery(cQrySE1)
cAlsSE1 := GetNextAlias()
dbUseArea(.T., 'TOPCONN', TCGENQRY(,,cQrySE1),cAlsSE1, .F., .T.)

If (cAlsSE1)->(!Eof())
	While (cAlsSE1)->(!Eof())
		lRet := .T.	
		//Preenche o array		
		AADD(::RETORNOPENDENCIA:RA_PENDENTES, WsClassNew("RA_PENDENCIA"))
		
		::RETORNOPENDENCIA:RA_PENDENTES[nContPend]:FILIAL		:= (cAlsSE1)->E1_FILIAL
		::RETORNOPENDENCIA:RA_PENDENTES[nContPend]:PREFIXO		:= (cAlsSE1)->E1_PREFIXO
		::RETORNOPENDENCIA:RA_PENDENTES[nContPend]:NUM_TITULO	:= (cAlsSE1)->E1_NUM
	 	::RETORNOPENDENCIA:RA_PENDENTES[nContPend]:PARCELA		:= (cAlsSE1)->E1_PARCELA
	 	::RETORNOPENDENCIA:RA_PENDENTES[nContPend]:SALDO		:= (cAlsSE1)->E1_SALDO
		
		nContPend++
		(cAlsSE1)->(DbSkip())
	EndDo
Else
	AADD(::RETORNOPENDENCIA:RA_PENDENTES, WsClassNew("RA_PENDENCIA"))
	::RETORNOPENDENCIA:RA_PENDENTES[1]:FILIAL		:= "0"
	::RETORNOPENDENCIA:RA_PENDENTES[1]:PREFIXO		:= "0"
	::RETORNOPENDENCIA:RA_PENDENTES[1]:NUM_TITULO	:= "0"
 	::RETORNOPENDENCIA:RA_PENDENTES[1]:PARCELA		:= "0"
 	::RETORNOPENDENCIA:RA_PENDENTES[1]:SALDO		:= 0
EndIf
(cAlsSE1)->(dbCloseArea())

If(lRet == .F.)
	::RETORNOPENDENCIA:MENSAGEM := "NENHUM TITULO DO TIPO (RA) PENDENTE ENCONTRADO."
Else
	::RETORNOPENDENCIA:MENSAGEM := "TITULO(S) TIPO (RA) ENCONTRADO(S)."
EndIf

::RETORNOPENDENCIA:TUDO_OK := lRet
	
RestArea(aArea)
		
Return .T.