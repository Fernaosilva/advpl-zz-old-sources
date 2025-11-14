#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "PARMTYPE.CH"  

User Function TesteInc()
Local aRet := {}

	aAdd(aRet, {"NT3_COD", "" })
	aAdd(aRet, {"NT3_CAJURI", "0000000017" })
	aAdd(aRet, {"NT3_CTPDES", "001" })
	aAdd(aRet, {"NT3_DATA",   "20120723" })
	aAdd(aRet, {"NT3_CMOEDA", "01" })
	aAdd(aRet, {"NT3_VALOR", "1000" })
	aAdd(aRet, {"NT3_DESC", "Teste WebService CTS" }) 
	aAdd(aRet, {"NT3_CNATUT", "CARTAO" })
	aAdd(aRet, {"NT3_CTIPOT", "131" })
	aAdd(aRet, {"NT3_CFORNT", "CTS" })	
	aAdd(aRet, {"NT3_LFORNT", "01" })	
	aAdd(aRet, {"NT3_CONDPG", "01" })		
	aAdd(aRet, {"NT3_PRODUT", "JT" })			
	
	JA114IADES("1", aRet)

Return Nil