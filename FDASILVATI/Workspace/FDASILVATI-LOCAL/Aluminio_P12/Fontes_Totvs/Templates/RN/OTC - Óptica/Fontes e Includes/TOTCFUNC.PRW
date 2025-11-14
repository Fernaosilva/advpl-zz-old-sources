#INCLUDE "PROTHEUS.CH"  
#INCLUDE "TOTCFUNC.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   º TOTCFUNC   º Autor º Vendas CRM        º Data º Jun/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao  º Funcoes Generica do Template de Otica                    º±±
±±º           º Funcoes: OTC720MARK | OtcValQuant | OtcDelDev            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   º TOTCFUNC   º Autor º Vendas CRM        º Data º Jun/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao  º Funcao OTC720MARK  - Funcao para Validar o produto na    º±±
±±º           º Troca, para caso possua movimentacao no Laboratorio,     º±±
±±º           º se tiver movimentacao nao deixa o sistema fazer a troca  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                             
Template Function OTC720Mark(cSerie,cDoc,cProduto)
Local cNumItem	:= ""       //Criada Buscar posicionar o LF5 com o item do SL2
Local cLF5_TM  	:= ""       //Vai Retornar o parametro do Laboratorio     
Local cTipo    	:= ""       //Tipo da lente 
Local cProd    	:= ""       //Pegar o Codigo da Lente Generica
Local lRet		:= .F.		//Retorno da funcao  
 
DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SD2") + cProduto)
   cTipo := SB1->B1_TIPO                
   cProd := SB1->B1_CDGENER  
Endif
If !cTipo $"LG,LP,BL"
	Return(.T.)   
EndIf   

DbSelectArea("SL2")
DbSetOrder(3)
If DbSeek(xFilial("SL2") + cSerie + cDoc + cProduto)
   cNumItem := SL2->L2_NUM + SL2->L2_ITEM         
   cProd := SL2->L2_CODGENE   
Endif      

If cProd <> "" .AND. cTipo == "LG"
	cProduto := cProd
EndIf
   
If !Empty(cNumItem) 
	DbSelectArea("LF5")
	DbSetOrder(1)
	If DbSeek(xFilial("SL2") + cProduto +  cNumItem )
		cLF5_TM := LF5->LF5_TM
	Endif
Endif 
  
If cLF5_TM == SuperGetMv("MV_TM001",.F.,"700") 
	lRet := .T.
Endif

Return(lRet)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   º TOTCFUNC   º Autor º Vendas CRM        º Data º Jun/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao  º Funcao OtcValQuant - Funcao para Validar o produto na    º±±
±±º           º Troca, para caso possua movimentacao no Laboratorio,     º±±
±±º           º se tiver movimentacao nao deixa o sistema fazer a troca  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                             

Template Function OtcValQuant(cQuant)
Local cTipo   :=""         // Tipo do Produto para saber se eh "LG,LP,BL,PA"
Local lQuant  := .T.      // Retorna se a quantidade e valida 
Local nPosProd	  := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto

DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SD2") + aCols[n][nPosProd])
	cTipo := SB1->B1_TIPO     
EndIf 
IF cTipo $("LG,LP,BL") .AND. cQuant > 1
	MsgAlert(STR0001)
	lQuant  := .F.   
EndIf	
Return(lQuant)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   º TOTCFUNC   º Autor º Vendas CRM        º Data º Jun/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao  º Funcao OtcDelDev   - Funcao para Deletar o registo do    º±±
±±º           º Laboratorio,para que nao fique perdeido no casod de      º±±
±±º           º de uma devolucao.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function OtcDelDev(aDocDev)
Local cTipo   :=""  //Guarda o Tipo do Produto    
Local cCodPro :=""  //codigo do Produto
 
If Len(aDocDev) > 0
	DbSelectArea("TRB")
	   While TRB->(!Eof())    
	         DbSelectArea("SB1")
             DbSetOrder(1)     
             If DbSeek(xFilial("SB1") + TRB->TRB_CODPRO )                
             	cTipo   := SB1->B1_TIPO
             EndIf   
	         DbSelectArea("SL2")
	         DbSetOrder(3)
	         If DbSeek(xFilial("SL2") + TRB->TRB_SERORI + TRB->TRB_NFORI )   
		         While SL2->(!EOF()) .AND. SL2->L2_FILIAL+SL2->L2_SERIE+SL2->L2_DOC == xFilial("SL2") + TRB->TRB_SERORI + TRB->TRB_NFORI
			         cNumItem := SL2->L2_NUM + SL2->L2_ITEM
			         If cTipo  == "LG" 
		          	 	cCodPro := TRB->TRB_CODGEN
		             Else             
		                cCodPro := TRB->TRB_CODPRO
		             EndIf	        
			         DbSelectArea("LF5")
			         DbSetorder(9)
			         If DbSeek( xFilial("LF5") +  cNumItem + cCodPro)   
			         	If LF5->LF5_TM == SuperGetmv("MV_TM001")
							LF5->(RecLock("LF5",.F.,.T.))
							LF5->(Dbdelete())
							LF5->(MsUnlock())
				        Endif
			         EndIf  
			         SL2->(DbSkip())
		         End
	         EndIf
	   		 TRB->(DbSkip())	   		 
	   End
EndIf
Return()             