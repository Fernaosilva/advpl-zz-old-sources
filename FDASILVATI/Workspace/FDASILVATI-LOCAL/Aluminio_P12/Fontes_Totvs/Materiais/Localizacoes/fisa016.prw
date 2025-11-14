#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"  
#INCLUDE "FISA016.CH"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FISA016  ³ Autor ³ Felipe V. Nambara     ³ Data ³12/01/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cadastro na tabela CCN                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISA016                                                    ³±±
±±³            Códigos Industrial Internacional Uniforme                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                     					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCALIZADO COLOMBIA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function FISA016()
	
	AxCadastro("CCN",STR0001,"IVALIDCCN()")  //"Códigos Industrial Internacional Uniforme"

Return()      

Function IVALIDCCN()
	Local llFlag := .T.
	Local alAreaSF4
	Local alAreaSA2
	Local clIndexSF4 := CriaTrab(Nil,.F.)
	Local nlIndexSF4 := 0
	Local clIndexSA2 := CriaTrab(Nil,.F.)
	Local nlIndexSA2 := 0
	               
	alAreaSF4 := SF4->(GetArea())
	alAreaSA2 := SA2->(GetArea())
             
	DbSelectArea("SF4")
	
	IndRegua("SF4",clIndexSF4,"F4_FILIAL+F4_CIIU",,,"")
	
	nlIndexSF4 := RetIndex("SF4")+1		
	
	DbSetOrder(nlIndexSF4)       
	
	DbGoTop()            
	
	If DbSeek(xFilial("SF4")+CCN->CCN_AGCIIU)
		llFlag := .F.
		Aviso(STR0002,STR0004 + SF4->F4_CODIGO,{STR0003}) //"ATENCAO"###"Não é possível excluir esse código de agrupamento, pois o mesmo possui relacionamento com o TES: "###"OK"
	EndIf
	
	FErase(clIndexSF4+OrdBagExt())
		
	If llFlag
		DbSelectArea("SA2")	
		
		IndRegua("SA2",clIndexSA2,"A2_FILIAL+A2_CODICA",,,"")
		
		nlIndexSA2 := RetIndex("SA2")+1		
		
		DbSetOrder(nlIndexSA2)       

		If DbSeek(xFilial("SA2")+CCN->CCN_CIIU)
			llFlag := .F.
			Aviso(STR0002,STR0006 + SA2->A2_NOME + STR0007 + SA2->A2_LOJA,{STR0003}) //"ATENCAO"###"Não é possível excluir esse código de CIIU, pois o mesmo possui relacionamento com o fornecedor: "###"  Loja: "###"OK"
		EndIf
	                                  
		FErase(clIndexSA2+OrdBagExt())
	EndIf         	                  	
		                         
	RestArea(alAreaSF4)
	RestArea(alAreaSA2)
		
Return(llFlag)