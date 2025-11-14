#include "protheus.ch"
/**
* P.E.		   :   MT100LOK
* Autor        :   Cassiano G. Ribeiro
* Data         :   21/08/2012
* Descricao    :   Executado na validação de linha do itens da NF de entrada
*/
User Function MT100LOK()
	
	Local lExecuta 	:= ParamIxb[1]
	Local cCNPJ		:= ""
	Local cIdent	:= ""
	Local cRastro	:= ""
	
	DbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+aCols[n,GDFieldPos("D1_COD")]))
		cRastro := SB1->B1_RASTRO
	EndIf
	
	If cRastro == "L"
		
		DbSelectArea("SA2")
		SA2->(dbSetOrder(1))
		If SA2->(dbSeek(xFilial("SA2")+cA100For))
			cCNPJ := SA2->A2_CGC
		EndIf
		
		cIdent := GetIdent(cCNPJ)
		
		aCols[n,GDFieldPos("D1_LOTECTL")] := Alltrim(cIdent) + Alltrim(cNFiscal) // Tiago Quintana
		
	EndIf
	
Return (lExecuta)

&& Busca identificador do lote
Static Function GetIdent(cCnpj)
	
	Local cRet 		:= ""
	Local cAlias    := GetNextAlias()
	
	BeginSql Alias cAlias
		%NOPARSER%
		SELECT X5_CHAVE
		  FROM %TABLE:SX5% X5
		 WHERE X5_TABELA = 'ZA'
		   AND RTRIM(X5_DESCRI) = %EXP:AllTrim(cCnpj)%
		   AND X5.%NOTDEL%
	EndSql
	
	(cAlias)->(dbGoTop())
	If (cAlias)->(!EOF())
		cRet := (cAlias)->X5_CHAVE
	EndIf
	
	(cAlias)->(dbCloseArea())
	
Return(cRet)