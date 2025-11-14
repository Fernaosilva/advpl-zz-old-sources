#include "rwmake.ch"
#include "apvt100.ch"
                                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ V160FQTD  ³ Autor ³ Alex Borges         ³ Data ³  15/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ P.E. Força o foco no Get quantidade, após validação do Get ³±±
±±³			 ³ documento.                                                 ³±±
±±³			 ³ Projeto A017/15 - Chamado 344948                           ³±±
±±³			 ³ Utilizado este ponto de entrada para habilitar a tecla para³±±
±±³			 ³ mostar os endereços que podem ser endereçados.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³06/06/16³Chamado 344948. Correção da apresentação da rua±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³19/01/17³Chamado 355626. Ajuste tratamento curva ABC    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³03/07/16³Chamado 362811. Protheus 12. Adaptação a nova  ±±
±±³               ³        ³ tela do ACD                                   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function V160FQTD()

Private cEndereco

bkey044 := VTSetKey(044,{|| u_RuaEtiq()},"Consulta Dispon. Rua") 

Return .F.


User Function RuaEtiq

Local _aTela
Local _nCont  := 0
Local CRLF 	  := Chr(13) + Chr(10)
Local nQtdReg := GETMV("CE_QTENDER") 
Local lMostra := GETMV("CE_CHKEND") 

If lMostra
	//Identifica o produto que esta sendo enderecado
	If Len(aHisEti) > 0
		
		dbSelectArea("CB0")
		dbSetOrder(1)
		dbSeek(xFilial("CB0")+aHisEti[1][1])
		cProduto  := CB0->CB0_CODPRO
		cLocalPrd := Alltrim(CB0->CB0_LOCAL)
	    cCurva    := Alltrim(GetAdvFVal("SB1","B1_A_CURVA",XFILIAL("SB1")+cProduto,1,""))
	    
		If cLocalPrd = "01"
		
			_aTela:=VTSave()
			
			VTMSG("Selecionando Ruas...",1)       
			
			// Query das localizações que possui saldo do produto
			_cQuery  := "SELECT BE_FILIAL,BE_LOCAL,BE_LOCALIZ, "+CRLF
	   		If cCurva = "B"                                                
	   		    // Luiz Cesar - Chamado 355626 - Tratamento Curva ABC
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,(CASE WHEN BE_A_CLASS = 'A' then '3A' ELSE CASE WHEN BE_A_CLASS = 'B' then '1B' ELSE '2C' END END ) BE_A_CLASS, "+CRLF 
			Else
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,BE_A_CLASS, "+CRLF 
			EndIf		
			_cQuery  += "       (CASE WHEN BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                      FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                     WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                       AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                       AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                      AND BF.D_E_L_E_T_ <> '*') IS NULL THEN BE_CAPACID ELSE BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                                                                                            FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                                                                                           WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                                                                                            AND BF.D_E_L_E_T_ <> '*')END) SALDO "+CRLF  
			_cQuery  += "  FROM "+RetSqlName("SBE")+" BE, "+CRLF 
			_cQuery  += "       "+RetSqlName("SBF")+" BF  "+CRLF
			_cQuery  += " WHERE BF_FILIAL     = BE.BE_FILIAL "+CRLF 
			_cQuery  += "   AND BF_LOCALIZ    = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "   AND BF_LOCAL      = BE.BE_LOCAL "+CRLF 
			_cQuery  += "   AND BE_CAPACID    <> BF_QUANT "+CRLF
			_cQuery  += "   AND BF_PRODUTO    = '"+cProduto+"' "+CRLF
			_cQuery  += "   AND BE_FILIAL     = '"+xFilial("SBE")+"' "+CRLF 
			_cQuery  += "   AND BE_STATUS     = '2' "+CRLF
			_cQuery  += "   AND BE_LOCAL      = '"+cLocalPrd+"' "+CRLF
			_cQuery  += "   AND BE_A_CLASS    <> ' ' "+CRLF
			If cCurva = "C"
				_cQuery  += "   AND BE_A_CLASS    <=  '"+cCurva+"' "+CRLF
			Else	
				_cQuery  += "   AND BE_A_CLASS    >=  '"+cCurva+"' "+CRLF
			EndIf
			_cQuery  += "   AND BE.D_E_L_E_T_ <> '*' "+CRLF 
			_cQuery  += "   AND BF.D_E_L_E_T_ <> '*' "+CRLF
			_cQuery  += "UNION "+CRLF  
			//Query das localizações que possui saldo de outros produtos sem exclusividade
			_cQuery  += "SELECT BE_FILIAL,BE_LOCAL,BE_LOCALIZ, "+CRLF
			//_cQuery  += "       BE_ENDEXCL,BE_CAPACID,BE_A_CLASS, "+CRLF
			If cCurva = "B"

	   		    // Luiz Cesar - Chamado 355626 - Tratamento Curva ABC
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,(CASE WHEN BE_A_CLASS = 'A' then '3A' ELSE CASE WHEN BE_A_CLASS = 'B' then '1B' ELSE '2C' END END ) BE_A_CLASS, "+CRLF 
			Else
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,BE_A_CLASS, "+CRLF 
			EndIf
			_cQuery  += "       (CASE WHEN BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                      FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                     WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                       AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                       AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                      AND BF.D_E_L_E_T_ <> '*') IS NULL THEN BE_CAPACID ELSE BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                                                                                            FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                                                                                           WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                                                                                            AND BF.D_E_L_E_T_ <> '*')END) SALDO "+CRLF     
			_cQuery  += "  FROM "+RetSqlName("SBE")+" BE, "+CRLF
			_cQuery  += "       "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += " WHERE BF_FILIAL     = BE.BE_FILIAL "+CRLF 
			_cQuery  += "   AND BF_LOCALIZ    = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "   AND BF_LOCAL      = BE.BE_LOCAL  "+CRLF
			_cQuery  += "   AND BE_CAPACID    <> BF_QUANT "+CRLF
			_cQuery  += "   AND BF_PRODUTO    <> '"+cProduto+"' "+CRLF
			_cQuery  += "   AND BE_FILIAL     = '"+xFilial("SBE")+"' "+CRLF 
			_cQuery  += "   AND BE_STATUS     <> '1' "+CRLF
			_cQuery  += "   AND BE_LOCAL      = '"+cLocalPrd+"' "+CRLF
			_cQuery  += "   AND BE_ENDEXCL    = '0' "+CRLF
			_cQuery  += "   AND BE_A_CLASS    <> ' ' "+CRLF
			If cCurva = "C"
				_cQuery  += "   AND BE_A_CLASS    <=  '"+cCurva+"' "+CRLF
			Else	
				_cQuery  += "   AND BE_A_CLASS    >=  '"+cCurva+"' "+CRLF
			EndIf
			_cQuery  += "   AND BE.D_E_L_E_T_ <> '*' "+CRLF 
			_cQuery  += "   AND BF.D_E_L_E_T_ <> '*' "+CRLF
			_cQuery  += "UNION "+CRLF
			// Query para retornar as ruas Desocupadas 
			_cQuery  += "SELECT BE_FILIAL,BE_LOCAL,BE_LOCALIZ, "+CRLF
			//_cQuery  += "       BE_ENDEXCL,BE_CAPACID,BE_A_CLASS, "+CRLF
			If cCurva = "B"
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,(CASE WHEN BE_A_CLASS = 'A' then '3A' ELSE CASE WHEN BE_A_CLASS = 'B' then '1B' ELSE '2C' END END ) BE_A_CLASS, "+CRLF 
			Else
				_cQuery  += "       BE_ENDEXCL,BE_CAPACID,BE_A_CLASS, "+CRLF 
			EndIf
			_cQuery  += "       (CASE WHEN BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                      FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                     WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                       AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                       AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                      AND BF.D_E_L_E_T_ <> '*') IS NULL THEN BE_CAPACID ELSE BE_CAPACID -(SELECT SUM(BF_QUANT ) "+CRLF 
			_cQuery  += "                                                                                            FROM "+RetSqlName("SBF")+" BF "+CRLF 
			_cQuery  += "                                                                                           WHERE BF_FILIAL = BE.BE_FILIAL "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCALIZ = BE.BE_LOCALIZ "+CRLF 
			_cQuery  += "                                                                                             AND BF_LOCAL = BE.BE_LOCAL "+CRLF 
			_cQuery  += "                                                                                            AND BF.D_E_L_E_T_ <> '*')END) SALDO "+CRLF        
			_cQuery  += "FROM "+RetSqlName("SBE")+" BE "+CRLF
			_cQuery  += " WHERE BE_FILIAL     = '"+xFilial("SBE")+"' "+CRLF 
			_cQuery  += "   AND BE_STATUS     = '1' "+CRLF
			_cQuery  += "   AND BE_ENDEXCL    <> '2' "+CRLF
			_cQuery  += "   AND BE_LOCAL      = '"+cLocalPrd+"' "+CRLF
			_cQuery  += "   AND BE_CAPACID    <> 0 "+CRLF
			_cQuery  += "   AND BE.D_E_L_E_T_ <> '*' "+CRLF 
			_cQuery  += "   AND BE_A_CLASS    <> ' ' "+CRLF  
			If cCurva = "C"
				_cQuery  += "   AND BE_A_CLASS    <=  '"+cCurva+"' "+CRLF
				_cQuery  += "ORDER BY 6 DESC, 7 "+CRLF
			Else
				If cCurva = "B"
					_cQuery  += "   AND BE_A_CLASS <> ' ' "+CRLF
					_cQuery  += "ORDER BY 6, 7 "+CRLF
				Else
					_cQuery  += "   AND BE_A_CLASS    >=  '"+cCurva+"' "+CRLF
					_cQuery  += "ORDER BY 6, 7 "+CRLF
				EndIf	
			EndIf
			
			memowrite("V160FQTD.SQL",_cQuery)
			
			_cQuery  := ChangeQuery(_cQuery) 
			
			
			DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TCQ", .F.)                  
			
			
			_cNomeArq := ""
			_aCampos  := {}                                    
			AADD(_aCampos, { "ENDERECO" , "C",10,0})
			AADD(_aCampos, { "CLAS"     , "C",1,0})
			AADD(_aCampos, { "SALDO"    , "C",30,0})
			
			_cNomeArq := CriaTrab(_aCampos)
			MsCreate(_cNomeArq,_aCampos,"DBFCDXADS")
			dbUseArea(.T.,"DBFCDXADS", _cNomeArq, "RUAS" ,.F.,.F.)
					
			DBSelectArea("TCQ")
			TCQ->(DBGotop())
			While !TCQ->(EOF())
				
			    If _nCont < nQtdReg
			    
				    nSaldo      := TCQ->SALDO
				    cEnd        := ""
				    
				    If nSaldo > 0
	   		    // Luiz Cesar - Chamado 355626 - Tratamento Curva ABC
					    If Len(TCQ->BE_LOCALIZ) = 2
					    	cEnd := Substr(TCQ->BE_LOCALIZ,2,1)
					    Else
					    	cEnd := TCQ->BE_LOCALIZ
					    EndIf
					    
					    Reclock("RUAS",.T.)
					    ENDERECO  := cEnd
					    CLAS      := TCQ->BE_A_CLASS
					    SALDO     := cValTochar(nSaldo)
						MsUnlock()
						_nCont ++ //Alex Borges - 06/06/16 - Chamado 344948
					EndIf
		         
					//Alex Borges - 06/06/16 - Chamado 344948
					//_nCont ++
				EndIf
					
				TCQ->(DBSkip())
			ENDDO
			
			VTClear()
	
			_aFields := {"CLAS","ENDERECO","SALDO"} 
			_aSize   := {02,05,10}
			_aHeader := {"Clas","Rua","Faltam"}
			
			RUAS->(DBGOTOP())
			
			_nRecno  := VTDBBrowse(0,0,7,19,"RUAS",_aHeader,_aFields,_aSize) //Mostra tela 
			
			cRua := RUAS->ENDERECO
			
			DBSelectArea("TCQ") 
			Dbclosearea()     
			DBSelectArea("RUAS") 
			
			Use    
			// Exclui os arquivos temporários
			Ferase(_cNomeArq+".DBF")         
			Ferase(_cNomeArq+".DTC")
			Ferase(_cNomeArq+OrdBagExt())  
			
			vtRestore(,,,,_aTela)
			
			If !VTLASTKEY()==27  //Caso o usuário pressionar ESC, não retorna o endereço selecionado
				
				
				/*cEndereco := cRua
				VTGetRefresh("cEndereco")
				
				cEtiEnd := cRua
				VTGetRefresh("cEtiEnd")
				VTGetSetFocus("cEtiEnd") 
				
				cCaracteres := ""
				For i:= 1 To Len(cRua)  // Insere caracter por caracter o código de endereço.
					cCaract := "chr("+cValTochar(ASC(SUBSTR(cRua, i, 1)))+")"
					VtKeyBoard(&cCaract)
				Next
				
				VTKeyBoard(chr(23))*/ 
				/* Este trecho foi comentando devido ao rollback do fonte ACDV060 no mês de 05/2016
				quando retornar os dois campos na tela do operador, produto e rua, deverá retornar este trecho.*/
				
				@cEndereco := cRua
				VTGetRefresh("cEndereco") 
				
				@cEtiEnd := cRua
				VTGetRefresh("cEtiEnd")
				/*@cProd := cRua
				VTGetRefresh("cProd")*/
			
			    cCaracteres := ""
				For i:= 1 To Len(cRua)  // Insere caracter por caracter o código de endereço.
					cCaract := "chr("+cValTochar(ASC(SUBSTR(cRua, i, 1)))+")"
					VtKeyBoard(&cCaract+chr(23))
				Next
				VTGetSetFocus("cEtiEnd")
			EndIf
		EndIf
	EndIf	
EndIf

	
Return