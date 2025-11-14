/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = MTA650E  													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Ponto de entrada executado apos a exclusao da OP (SC2)      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                                                                   
User Function MTA650E
// Declaração de variaveis locais
Local cNumOP := C2_NUM + C2_ITEM + C2_SEQUEN

// Acessa a tabela de numeros de series
DbselectArea ("SZF")
Dbsetorder(1)
Dbgotop()
// Procura pelos itens da OP
If Dbseek(xFilial("SZF")+cNumOP)
                            
	While ! Eof() .And. ZF_NUM + ZF_ITEM + ZF_SEQUEN == cNumOP
	            
		If Alltrim(Dtos(ZF_DTAPO)) <> ""
		     
			Return
					
		Endif
			     
		Dbskip()
	
	Enddo 

	Dbgotop()                   
	Dbseek(xFilial("SZF")+cNumOP)
	                     
	While ! Eof() .And. ZF_NUM + ZF_ITEM + ZF_SEQUEN == cNumOP
	            
		Reclock("SZF",.F.)
		
			Dbdelete()
			
		Msunlock()
	     
		Dbskip()
	
	Enddo 
	
Endif


Return 