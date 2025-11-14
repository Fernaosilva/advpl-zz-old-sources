#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT130TOK ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 26/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Verifica se a SC sera atendida por emprestimo. Se sim, va- ³±±
±±³          ³ lida se o fornecedor eh uma empresa do grupo               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Gera Cotacao       					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO SPARE PARTS CONSOLIDADO (Chamado: 229311)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR   ³  DATA    ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Adriano Guedes ³ 13/01/14 ³ CHAMADO : 280090 (tab. de preços compras) ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT130TOK()

Local _lRet := .T.
Local _aAreaAtu := GetArea()
Local _aAreaSA2 := SA2->(GetArea())
Local _aAreaSA5 := SA5->(GetArea())
//----
Local _dDataVld := dDataBase                                
Local _cCodTab	:= ""


If SC1->C1_A_EMPRE == "S" 

	For _ni:=1 To Len(aCols)

		If !aCols[_ni,Len(aHeader)+1]
		    
			dbSelectArea("SA2")
			dbSetOrder(1)
			dbSeek( xFilial("SA2") + aCols[_ni,1] + aCols[_ni,2] )
			If !Found() .OR. SA2->A2_A_EMPRE <> "S"

				_lRet := .F.
				Aviso( "Empréstimo" , "Já houve uma solicitação de empréstimo para essa SC. Para gerar cotação utilize APENAS empresas do grupo como fornecedor !", {"Ok"} )
				Exit

			EndIf
		
           
		EndIf

	Next

EndIf 


//-----------------------------------------------------------------------
// Alteração (Analista MR : Adriano Guedes) 
// para verficar validade da tabela de preços 
//	CHAMADO 280090
//-----------------------------------------------------------------------
	For _nj:=1 To Len(aCols)

		If !aCols[_nj,Len(aHeader)+1]	   
   		 	DbSelectArea("SA5")
	 	    DbSetOrder(1)
	 	    If SA5->(DbSeek(xFilial("SA5")+aCols[_nj,1]+aCols[_nj,2]+SC1->C1_PRODUTO)) 
	 	      _cCodTab:=SA5->A5_CODTAB
	 	    Endif 
	 	    
	 	    If !Empty(_cCodTab)
	 	    	dbSelectArea("PC6")
	 			PC6->(dbSetOrder(2))
	  			If PC6->(DbSeek(xFilial("PC6")+aCols[_nj,1]+aCols[_nj,2]+_cCodTab))
				   If _dDataVld < PC6->PC6_DATDE .Or. _dDataVld > IIF(!Empty(PC6->PC6_DATATE),PC6->PC6_DATATE,_dDataVld )
				     _lRet := .F.
					 Aviso("Atenção","Emissão do pedido fora da data de validade da tabela de preços: "+_cCodTab+" / "+aCols[_nj,1]+", altere a validade ou escolha outra",{"Ok"})
				     Exit
				   Endif
      			EndIf
        	Endif	
        Endif
    Next
//----------------------------------------------------------------------	

RestArea(_aAreaSA2)
RestArea(_aAreaSA5)
RestArea(_aAreaAtu)

Return _lRet