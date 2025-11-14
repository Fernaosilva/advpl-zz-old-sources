#include "rwmake.ch" 

User Function Cofat05()

/*
	Programa......:	COFAT05
	Autor.........:	Geraldo E. Franciscon
	Data..........:	29/12/00
	Descricao.....:	Verifica se o Cliente esta cadastrado como Fornecedor
	Mudanca Versao:	** indice ok ** 17/02/2003 10:15
		Alterado      : DAniel em 16/06/2003 pesquisa codigo ja cadastrado e atualizacao de dados
*/
Local cLojaPE	:= ""
Local cLoja		:= ""
Local cCodFor	:= ""
Local aArea		:= GetArea()
Local aAreaSA2	:= SA2->(GetArea())

dbSelectArea( "SA2" )
dbSetOrder(3)
If dbSeek( xFilial("SA2") + M->A1_CGC )
	
	cCodFor	:= SA2->A2_COD
	cLoja	:= SA2->A2_LOJA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CACREPCF - Ponto de Entrada utilizado para alterar a loja para replica dos dados  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("CACREPCF")
		RestArea(aAreaSA2)
		cLojaPE := ExecBlock("CACREPCF",.F.,.F.,{1,cCodFor,cLoja})
		dbSelectArea("SA2")
		dbSetOrder(1)
		If ValType(cLojaPE) == "C" .And. !Empty(cLojaPE) .And. MsSeek( xFilial("SA2") + cCodFor + cLojaPE )
			cLoja := cLojaPE
		EndIf
		MsSeek( xFilial("SA2") + cCodFor + cLoja )
	EndIf
	If !_SetAutoMode()
		MsgBox("Este Cliente esta' cadastrado como Fornecedor com o Codigo " + SA2->A2_COD + " e Loja " + cLoja + ".","Consistencia entre Cliente X Fornecedor")
	EndIf

    dbSelectArea( "SA1" )
	dbSetOrder(1)
	MsSeek( xFilial("SA1") + cCodFor + cLoja )
    If SA1->A1_COD + SA1->A1_LOJA <> cCodFor + cLoja 
		M->A1_Cod  := cCodFor
    	M->A1_Loja := cLoja
	Endif  
	M->A1_Nome	 := SA2->A2_Nome
	M->A1_Nreduz := SA2->A2_Nreduz
    M->A1_Pessoa := SA2->A2_Tipo
	M->A1_Mun    := SA2->A2_Mun
	M->A1_Est    := SA2->A2_Est
	M->A1_Bairro := SA2->A2_Bairro
    M->A1_Cep    := SA2->A2_Cep
	M->A1_endcob := SA2->A2_End
	M->A1_End    := SA2->A2_End
    M->A1_tel    := SA2->A2_Tel
	M->A1_Inscr  := SA2->A2_Inscr
	M->A1_fax    := SA2->A2_Fax
	M->A1_contato := SA2->A2_Contato
	M->A1_Inscrm  := SA2->A2_Inscrm
    M->A1_email   := SA2->A2_Email
	M->A1_Hpage   := SA2->A2_Hpage
	 
Endif

RestArea(aAreaSA2)
RestArea(aArea)
Return(M->A1_CGC)
