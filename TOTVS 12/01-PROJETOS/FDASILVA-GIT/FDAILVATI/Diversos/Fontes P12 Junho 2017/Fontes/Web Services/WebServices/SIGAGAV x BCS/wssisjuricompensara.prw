#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/*
 * Estrutura que recebera os dados dos títulos do tipo RA (Recebimento Antecipado) não compensados no Sistema Microsiga Protheus
 */
WSSTRUCT RA_RETORNO
	WSDATA FILIAL		AS String
	WSDATA PREFIXO		AS String
	WSDATA NUM_TITULO	AS String
	WSDATA PARCELA		AS String
	WSDATA TIPO			AS String
	WSDATA CLIENTE		AS String
	WSDATA LOJA			AS String
	WSDATA POSICAO		AS String
ENDWSSTRUCT

WSSTRUCT RA_DADOS
	WSDATA FILIAL		AS String
	WSDATA PREFIXO		AS String
	WSDATA NUM_TITULO	AS String
	WSDATA PARCELA		AS String
	WSDATA TIPO			AS String	
	WSDATA CLIENTE		AS String
	WSDATA LOJA			AS String
	WSDATA VALOR		AS String
ENDWSSTRUCT

WSSTRUCT RA_INFO
	WSDATA DADOS AS ARRAY OF RA_DADOS
ENDWSSTRUCT

/*
 * Estrutura que recebera a estrutura (array) com as RA's pendentes e o retorno da chamada do WS (.T./.F.)
 */
WSSTRUCT DADOSRARETORNO
	WSDATA MENSAGEM			AS STRING
	WSDATA TUDO_OK			AS BOOLEAN
	WSDATA RA_INFORMACAO	AS ARRAY OF RA_RETORNO
ENDWSSTRUCT

/*
 * Definicao do WS para consulta de pendencias de RA's para um determinado cliente
 */
WSSERVICE WSSISJURICOMPENSARA DESCRIPTION "Metodos para compensação de títulos no Sistema Microsiga Protheus"
          
 	WSDATA RA_PARAMETROS AS RA_INFO
 	WSDATA TI_PARAMETROS AS RA_INFO
    
    WSDATA RETORNOCOMPENSARA AS DADOSRARETORNO
    
	//****************************
	//*Metodos CONSULTA RA'S PENDENTES
	//****************************
	WSMETHOD GETCOMPENSARA DESCRIPTION "Retorno de títulos tipo (RA) Pendentes de um cliente no Financeiro do sistema Microsiga Protheus"
	
ENDWSSERVICE


WSMETHOD GETCOMPENSARA WSRECEIVE RA_PARAMETROS,TI_PARAMETROS WSSEND RETORNOCOMPENSARA WSSERVICE WSSISJURICOMPENSARA
    
Local aArea			:= GetArea()
Local lRet			:= .F.
Local cQrySE1		:= ""
Local cAlsSE1		:= ""
// Local nContPend	:= 1
Local lCtbOnLine	:= .F.
Local aRecSE1		:= {}
Local aRecRA		:= {}
Local cFilSE1	:= ""
Local cTitPre	:= ""
Local cTitNum	:= ""
Local cTitPar	:= ""
Local cTitTip	:= ""
Local cTitFor	:= ""
Local cTitLoj	:= ""
// Local cFatFil	:= ""
// Local cFatPre	:= ""
// Local cFatNum	:= ""
// Local cFatPar	:= ""
// Local cFatTip	:= ""
// Local cFatFor	:= ""
// Local cFatLoj	:= ""
Local cArqTRB	:= CriaTrab(,.F.)
Local cProc		:= CriaTrab(,.F.)
Local lProcPai	:= .F.
Local cAlsRST	:= "FI7"
Local cAlsTRB	:= "RSTTMP"
Local nTipoInfo	:= 1 // Retorna os títulos geradores do título que está sendo atualizado
Local lExecuta	:= .T.
Local nContTit	:= 0
Local nContRet	:= 0
Local nContRa	:= 0

For nContTit := 1 To Len(::TI_PARAMETROS:DADOS)
	cFilSE1	:= PADL(::TI_PARAMETROS:DADOS[nContTit]:FILIAL,TamSX3("E1_FILIAL")[1],"0")
	cTitPre	:= PADR(::TI_PARAMETROS:DADOS[nContTit]:PREFIXO,TamSX3("E1_PREFIXO")[1]," ")
	cTitNum	:= PADR(::TI_PARAMETROS:DADOS[nContTit]:NUM_TITULO,TamSX3("E1_NUM")[1]," ")
	cTitPar	:= PADR(::TI_PARAMETROS:DADOS[nContTit]:PARCELA,TamSX3("E1_PARCELA")[1]," ")
	cTitTip	:= PADR(::TI_PARAMETROS:DADOS[nContTit]:TIPO,TamSX3("E1_TIPO")[1]," ")
	cTitFor	:= PADL(::TI_PARAMETROS:DADOS[nContTit]:CLIENTE,TamSX3("E1_CLIENTE")[1],"0")
	cTitLoj	:= PADL(::TI_PARAMETROS:DADOS[nContTit]:LOJA,TamSX3("E1_LOJA")[1],"0")
	
	::TI_PARAMETROS:DADOS[nContTit]:FILIAL		:= cFilSE1
	::TI_PARAMETROS:DADOS[nContTit]:PREFIXO		:= cTitPre
	::TI_PARAMETROS:DADOS[nContTit]:NUM_TITULO	:= cTitNum
	::TI_PARAMETROS:DADOS[nContTit]:PARCELA		:= cTitPar
	::TI_PARAMETROS:DADOS[nContTit]:TIPO   		:= cTitTip
	::TI_PARAMETROS:DADOS[nContTit]:CLIENTE		:= cTitFor
	::TI_PARAMETROS:DADOS[nContTit]:LOJA   		:= cTitLoj
	
	cKeyPai := cFilSE1+cTitPre+cTitNum+cTitPar+cTitTip+cTitFor+cTitLoj
	
	lProcPai := CriaSP250F(cAlsRst,;
							cTitPre,;
							cTitNum,;
							cTitPar,;
							cTitTip,;
							cTitFor,;
							cTitLoj,;
							cKeyPai,;
							cArqTrb,;
							cProc,;
							cAlsTRB,;
							nTipoInfo)
	If lProcPai
		If (cAlsTRB)->(!Eof())
			lExecuta := .F.
			Exit
		EndIf
		(cAlsTRB)->(DbCloseArea())
	EndIf
Next nContTit

If lExecuta
	For nContRA := 1 To Len(::RA_PARAMETROS:DADOS)
		cFilSE1	:= PADL(::RA_PARAMETROS:DADOS[nContRA]:FILIAL,TamSX3("E1_FILIAL")[1],"0")
		cTitPre	:= PADR(::RA_PARAMETROS:DADOS[nContRA]:PREFIXO,TamSX3("E1_PREFIXO")[1]," ")
		cTitNum	:= PADR(::RA_PARAMETROS:DADOS[nContRA]:NUM_TITULO,TamSX3("E1_NUM")[1]," ")
		cTitPar	:= PADR(::RA_PARAMETROS:DADOS[nContRA]:PARCELA,TamSX3("E1_PARCELA")[1]," ")
		cTitTip	:= PADR(::RA_PARAMETROS:DADOS[nContRA]:TIPO,TamSX3("E1_TIPO")[1]," ")
		cTitFor	:= PADL(::RA_PARAMETROS:DADOS[nContRA]:CLIENTE,TamSX3("E1_CLIENTE")[1],"0")
		cTitLoj	:= PADL(::RA_PARAMETROS:DADOS[nContRA]:LOJA,TamSX3("E1_LOJA")[1],"0")
		
		::RA_PARAMETROS:DADOS[nContRA]:FILIAL		:= cFilSE1
		::RA_PARAMETROS:DADOS[nContRA]:PREFIXO		:= cTitPre
		::RA_PARAMETROS:DADOS[nContRA]:NUM_TITULO	:= cTitNum
		::RA_PARAMETROS:DADOS[nContRA]:PARCELA		:= cTitPar
		::RA_PARAMETROS:DADOS[nContRA]:TIPO	   		:= cTitTip
		::RA_PARAMETROS:DADOS[nContRA]:CLIENTE		:= cTitFor
		::RA_PARAMETROS:DADOS[nContRA]:LOJA	   		:= cTitLoj
		            
		cKeyPai := cFilSE1+cTitPre+cTitNum+cTitPar+cTitTip+cTitFor+cTitLoj
		
		lProcPai := CriaSP250F(cAlsRst,;
								cTitPre,;
								cTitNum,;
								cTitPar,;
								cTitTip,;
								cTitFor,;
								cTitLoj,;
								cKeyPai,;
								cArqTrb,;
								cProc,;
								cAlsTRB,;
								nTipoInfo)
		If lProcPai
			If (cAlsTRB)->(!Eof())
				lExecuta := .F.
				Exit
			EndIf
			(cAlsTRB)->(DbCloseArea())
		EndIf	
	Next nContRA
EndIf

If lExecuta
	For nContTit := 1 To Len(::TI_PARAMETROS:DADOS)
		cQrySE1 := " SELECT "
		cQrySE1 += " SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.R_E_C_N_O_ SE1_RECNO "
		cQrySE1 += " FROM "+RetSqlName("SE1")+" SE1 "
		cQrySE1 += " WHERE SE1.D_E_L_E_T_ <> '*' "
		cQrySE1 += " AND SE1.E1_FILIAL		= '"+::TI_PARAMETROS:DADOS[nContTit]:FILIAL+"' "
		cQrySE1 += " AND SE1.E1_PREFIXO 	= '"+::TI_PARAMETROS:DADOS[nContTit]:PREFIXO+"' "
		cQrySE1 += " AND SE1.E1_NUM			= '"+::TI_PARAMETROS:DADOS[nContTit]:NUM_TITULO+"' "
		cQrySE1 += " AND SE1.E1_PARCELA		= '"+::TI_PARAMETROS:DADOS[nContTit]:PARCELA+"' "
		cQrySE1 += " AND SE1.E1_TIPO		= '"+::TI_PARAMETROS:DADOS[nContTit]:TIPO+"' "
		cQrySE1 += " AND SE1.E1_CLIENTE		= '"+::TI_PARAMETROS:DADOS[nContTit]:CLIENTE+"' "
		cQrySE1 += " AND SE1.E1_LOJA		= '"+::TI_PARAMETROS:DADOS[nContTit]:LOJA+"' "
		cQrySE1 := ChangeQuery(cQrySE1)
		cAlsSE1 := GetNextAlias()
		dbUseArea(.T., 'TOPCONN', TCGENQRY(,,cQrySE1),cAlsSE1, .F., .T.)
			
		If (cAlsSE1)->(!Eof())
			While (cAlsSE1)->(!Eof())
				nContRet++
				aAdd(aRecSE1,(cAlsSE1)->SE1_RECNO)
				aAdd(::RETORNOCOMPENSARA:RA_INFORMACAO, WsClassNew("RA_RETORNO") )
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:FILIAL		:= (cAlsSE1)->E1_FILIAL
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:PREFIXO		:= (cAlsSE1)->E1_PREFIXO
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:NUM_TITULO	:= (cAlsSE1)->E1_NUM
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:PARCELA		:= (cAlsSE1)->E1_PARCELA
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:TIPO		:= (cAlsSE1)->E1_TIPO
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:CLIENTE		:= (cAlsSE1)->E1_CLIENTE
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:LOJA		:= (cAlsSE1)->E1_LOJA
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:POSICAO		:= ""
				(cAlsSE1)->(DbSkip())
			EndDo
		EndIf
		(cAlsSE1)->(dbCloseArea())
	Next nContTit
	
	For nContRA := 1 To Len(::RA_PARAMETROS:DADOS)
		cQrySE1 := " SELECT "
		cQrySE1 += " SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_TIPO, SE1.R_E_C_N_O_ SE1_RECNO "
		cQrySE1 += " FROM "+RetSqlName("SE1")+" SE1 "
		cQrySE1 += " WHERE SE1.D_E_L_E_T_ <> '*' "
		cQrySE1 += " AND SE1.E1_FILIAL		= '"+::RA_PARAMETROS:DADOS[nContRA]:FILIAL+"' "
		cQrySE1 += " AND SE1.E1_PREFIXO 	= '"+::RA_PARAMETROS:DADOS[nContRA]:PREFIXO+"' "
		cQrySE1 += " AND SE1.E1_NUM			= '"+::RA_PARAMETROS:DADOS[nContRA]:NUM_TITULO+"' "
		cQrySE1 += " AND SE1.E1_PARCELA		= '"+::RA_PARAMETROS:DADOS[nContRA]:PARCELA+"' "
		cQrySE1 += " AND SE1.E1_TIPO		= '"+::RA_PARAMETROS:DADOS[nContRA]:TIPO+"' "
		cQrySE1 += " AND SE1.E1_CLIENTE		= '"+::RA_PARAMETROS:DADOS[nContRA]:CLIENTE+"' "
		cQrySE1 += " AND SE1.E1_LOJA		= '"+::RA_PARAMETROS:DADOS[nContRA]:LOJA+"' "
		cQrySE1 := ChangeQuery(cQrySE1)
		cAlsSE1 := GetNextAlias()
		dbUseArea(.T., 'TOPCONN', TCGENQRY(,,cQrySE1),cAlsSE1, .F., .T.)
		
		If (cAlsSE1)->(!Eof())
			While (cAlsSE1)->(!Eof())
				nContRet++
				aAdd(aRecRA,(cAlsSE1)->SE1_RECNO)
				aAdd(::RETORNOCOMPENSARA:RA_INFORMACAO, WsClassNew("RA_RETORNO") )
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:FILIAL		:= (cAlsSE1)->E1_FILIAL
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:PREFIXO		:= (cAlsSE1)->E1_PREFIXO
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:NUM_TITULO	:= (cAlsSE1)->E1_NUM
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:PARCELA		:= (cAlsSE1)->E1_PARCELA
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:TIPO		:= (cAlsSE1)->E1_TIPO
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:CLIENTE		:= (cAlsSE1)->E1_CLIENTE
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:LOJA		:= (cAlsSE1)->E1_LOJA
				::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:POSICAO		:= ""
				(cAlsSE1)->(DbSkip())
			EndDo
		EndIf

		(cAlsSE1)->(dbCloseArea())
	Next nContRa
			
	lRet := MaIntBxCR(3,aRecSE1,,aRecRA,,{lCtbOnLine,.F.,.F.,.F.,.F.,.F.})
	
	If lRet
		::RETORNOCOMPENSARA:MENSAGEM := "COMPENSAÇÃO EFETUADA COM SUCESSO."
		For nContRet := 1 To Len(::RETORNOCOMPENSARA:RA_INFORMACAO)
			::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:POSICAO	 := "C"
		Next nContRet
	Else
		::RETORNOCOMPENSARA:MENSAGEM := "COMPENSAÇÃO NÃO PÔDE SER EFETUADA."
		For nContRet := 1 To Len(::RETORNOCOMPENSARA:RA_INFORMACAO)
			::RETORNOCOMPENSARA:RA_INFORMACAO[nContRet]:POSICAO	 := "R"
		Next nContRet
	EndIf
Else
	AADD(::RETORNOCOMPENSARA:RA_INFORMACAO, WsClassNew("RA_RETORNO"))		
 	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:FILIAL			:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:PREFIXO		:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:NUM_TITULO		:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:PARCELA		:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:TIPO			:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:CLIENTE		:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:LOJA			:= "0"
	::RETORNOCOMPENSARA:RA_INFORMACAO[1]:POSICAO		:= "0"
 	::RETORNOCOMPENSARA:MENSAGEM := "NENHUMA COMPENSAÇÃO A SER EFETUADA."
EndIf

::RETORNOCOMPENSARA:TUDO_OK := lRet
	
RestArea(aArea)
		
Return .T.