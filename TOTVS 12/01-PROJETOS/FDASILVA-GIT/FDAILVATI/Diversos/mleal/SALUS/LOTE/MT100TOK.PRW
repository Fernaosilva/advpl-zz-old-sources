#Include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT140TOK  ºAutor  ³Leandro Goes        º Data ³ 23/09/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE que valida a inclusao do fabricante no documento de     º±±
±±º          ³ entrada.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100TOK()

Local lRet    := .T.  
Local lVer    := .F.
Local cProduto:= ""
Local cXFabri := "" 
Local nCount  := 0

If !cTipo $ "B/D"

	For nI := 1 To Len(aCols)
	
		cProduto := aCols[nI][2] // Produto 		
		cXFabri  := aCols[nI][15] // Fabricante 		
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek(xFilial("SB1")+cProduto)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valida o Fabricante se o produto for tipo MP.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SB1->B1_TIPO == "MP"
				lVer := .T.
			Else 
				lVer := .F.			
			EndIf
			
			If lVer
			
				If Alltrim(cXFabri) == ""	
					Alert("O documento não pode ser incluído pois o Fabricante não foi selecionado!","Atenção")
					lRet := .F.
					Exit
				Else	         
				
					cQuery := " SELECT * "
					cQuery += " FROM "+RetSqlName("Z11")+ " Z11 "
					cQuery += " INNER JOIN "+RetSqlName("Z10")+ " Z10 "
					cQuery += " ON  Z10.Z10_COD = Z11.Z11_FABRIC
					cQuery += " AND Z10.D_E_L_E_T_ = '' "    
					cQuery += " AND Z10.Z10_MSBLQL <> '1' "					
					cQuery += " WHERE Z11.Z11_FABRIC = '"+Alltrim(cXFabri)+"' "
					cQuery += " 	AND Z11.Z11_PROD = '"+Alltrim(cProduto)+"' "
					cQuery += " 	AND Z11.Z11_FORNEC = '"+Alltrim(cA100For)+"' "
					cQuery += " 	AND Z11.Z11_LOJA = '"+Alltrim(cLoja)+"' "				
					cQuery += " 	AND Z11.D_E_L_E_T_ = '' "    
					
					If Select("VLDFABRIC") <> 0
						VLDFABRIC->(dbCloseArea())
					Endif
							
					TcQuery cQuery Alias "VLDFABRIC" New
							
					Count to nCount      
					
					If nCount <= 0
					
						Alert("O Fabricante digitado não esta relacionado a esse Fornecedor e Produto, informe o correto!","Atenção")
						lRet := .F.
					
					EndIf
	
				EndIf	
				
			EndIf
			
		EndIf
		
	Next nI
	
EndIf
		
Return(lRet)          
