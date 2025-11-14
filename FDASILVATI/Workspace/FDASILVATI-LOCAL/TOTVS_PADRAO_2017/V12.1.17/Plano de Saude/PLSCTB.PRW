#include "PLSMGER.CH"
#include "PROTHEUS.CH"

/*/{Protheus.doc} PLRETVLRTOT
@description Retorna valor total da negociação e valor total recebido da negociação
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor total da negociação e valor total recebido da negociação
/*/
Function PLRETVLRTOT(cChave,dData)
Local nVlrRec	:= 0
Local nVlrTot	:= 0
Default dData	:= dDataBase

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto                                                                                
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI

If FI7->(DbSeek(xFilial("FI7")+cChave))
	
	SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	
	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave
		SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		nVlrRec += ( SE1->E1_VALOR - SaldoTit( FI7->FI7_PRFDES, FI7->FI7_NUMDES, FI7->FI7_PARDES, FI7->FI7_TIPDES, , 'R', FI7->FI7_CLIDES, 1, dDataBase, dData, FI7->FI7_LOJDES, xFilial('SE1') ) )
		nVlrTot += SE1->E1_VALOR
		FI7->(DbSkip())
	EndDo
	
Else
	
	SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec	+= ( SE1->E1_VALOR - SaldoTit( FI7->FI7_PRFDES, FI7->FI7_NUMDES, FI7->FI7_PARDES, FI7->FI7_TIPDES, , 'R', FI7->FI7_CLIDES, 1, dDataBase, dData, FI7->FI7_LOJDES, xFilial('SE1') ) )
	nVlrTot += SE1->E1_VALOR
	
EndIf

Return ({nVlrRec, nVlrTot})

/*/{Protheus.doc} PLRETVLREC

@description Retorna valor a receber do título negociado
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor a receber do título negociado

/*/
Function PLRETVLREC(cChave)
Local nVlrRec	:= 0

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto
SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO  	                                                                                                                                                                               
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI

If FI7->(DbSeek(xFilial("FI7")+cChave))

	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave

		SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		If SE1->E1_SALDO > 0
			nVlrRec += SE1->E1_SALDO
		EndIf

		FI7->(DbSkip())
	EndDo

Else
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec := SE1->E1_SALDO	
EndIf

Return nVlrRec

/*/{Protheus.doc} PLVLDBLQCO
@description Valida bloqueio contábil
@author PLSTEAM
@since 09/09/2016
@version P12
@return Retorna .f. se estiver bloqueado e .t. se não
/*/
function PLVLDBLQCO(dData, aProcesso, lHelp, cHelp)
local lRet := .t.

//A função CTBVALIDT retorna F se a data estiver bloqueada e T se não estiver
lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,{"PLS000"},cHelp)

if lRet
	
	lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,aProcesso,cHelp)
	
endIf

return lRet  


/*
Voltamos com a função para não dar erro de NOFunc nas rotinas do backoffice para clientes que não usam o PLS
*/
Function PlsLp(cModo)
Return .F.

Function PlsCtbSe2
Return 0
