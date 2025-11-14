#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PROCMSG   ºJorge Souza	             º Data ³ 16/07/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Fonte responsável em filtrar a mensagem informada no campo  ±±
±±º            LBV_MENS da tabela LBV a fim de verificar se existe Templateº±
±±			   Já no laço do item, pois a chamada dele esta no Fonte      º±±
±±º            NFESEFAZ													  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LBV - Tes Inteligente									  º±±
±±º			   SM4 - Cadastro de Formulas                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Return   ³ cMens - ao Fonte NFESEFAZ    							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Template Function PROCMSG()

//varivais caracter   
Local cCampMens	:= ""    //Campo LBV_MENS 
Local cCodigo	:= ""    //Conteudo do campo LBV_MENS para o For
Local cFormula	:= ""	 //Formula M4_FORMULA
Local cFormTot	:= ""	// tudo que tiver na formula
Local aMens		:= {}    //Mensagem(retorno) de outros Templates que faz parte do LBV_MENS
                                
Local nFor		:= 0     //Andar dentro do campo LBV_MENS para tratar o For  
Local nResto	:= 0 	 //Resto    
Local i 		:= 1      


//varival para posicionar no código de tes inteligente com o pedido.
Local cRegra 	:= SC6->C6_X_REGRA 

//Salva a Area de trabalho atual para restaurar no final 
Local aAlias := GetArea()

//Filtra o primeiro parametro passado na origem(NFESEFAZ) da chamada da função PROCMSG para retornar o alias da SD2
Local cAliasSD2 := PARAMIXB[1]                                                                                   

LBV->(dbSetOrder(2))  // Filial + Codigo
LBV->(dbSeek(xFilial("LBV")+cRegra)) 

If !Empty(LBV->LBV_MENS)
   	cCampMens := LBV->LBV_MENS
Endif             
//Divisão para filtrar o conteúdo correto dentro do campo M4_FORMULA       
nResto:=Len(Alltrim(cCampMens))
nFor:= Len(Alltrim(cCampMens))/3  
            
For i:=1 to nFor
	cCodigo:=Substr(cCampMens,1,3)
	SM4->(dbSetOrder(1))
	SM4->(dbSeek(xFilial("SM4")+cCodigo))
	//Encontra o dado no campo M4_FORMULA, trata ele para verificar se existe template ou não
    If !Empty (SM4->M4_FORMULA)
		cFormula := Alltrim(SM4->M4_FORMULA)
		cFormTot := Alltrim(SM4->M4_FORMULA)
		cFormula := StrTran(cFormula,'"',"")			
		IF (ExistBlock(cFormula))                                                              
 		 	aAdd(aMens,{"V"," Cod.Prod: " + Alltrim((cAliasSD2)->D2_COD) + " - "+ ExecBlock(cFormula,.f.,.f.,{cAliasSD2})})
		Else
			aAdd(aMens,{"T",cFormTot})
		Endif
	Endif  
	//Tratamento para encontrar o códido da mensagem informada no campo M4_FORMULA
	If Len(Alltrim(cCampMens)) > 3 
		nResto := nResto -3          
		cCampMens:=Substr(cCampMens,4,nResto)
	Else
		nResto := nResto -3
	EndIf
Next i

RestArea(aAlias)

Return aMens




