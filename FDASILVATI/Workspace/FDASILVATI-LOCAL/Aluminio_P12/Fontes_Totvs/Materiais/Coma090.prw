#INCLUDE "PROTHEUS.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³COMA090   ºAutor  ³Microsiga           º Data ³  12/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define a situacao da SC (bloqueado/contigencia/reprovado/  º±±
±±º          ³ liberado) conforme saldo do PCO                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Coma090(cSolicit,cItem,nSt) 
if alteraStSC(SC1->C1_NUM,SC1->C1_ITEM,1)
	alert("Alterado com sucesso")
else
	alert("Não foi possível a alteração")
endif



/*

if !pcovldlan(SC1->C1_NUM,SC1->C1_ITEM,"COMA090")
    //nao tem saldo
	AlteraStSc(SC1->C1_NUM,SC1->C1_ITEM,1) // bloqueado
else
	tem saldo	
	AlteraStSc(SC1->C1_NUM,SC1->C1_ITEM,4) // liberado
endif



Tratar Contingencia  
Se clicou pra tratar a Contingencia
AlteraStSc(SC1->C1_NUM,SC1->C1_ITEM,2)
//chamar um combobox com as 4 opcoes
// depois de escolhida a opcao gravar na SC1
AlteraStSc(SC1->C1_NUM,SC1->C1_ITEM,nOpcao_da_Combo)


*/

Static Function AlteraSTSC(cCodigoSC,cItemSC,nTipo)
Local aStatus := {}
Aadd(aStatus,"Bloqueado")		// 1
Aadd(aStatus,"Contingencia")	// 2
Aadd(aStatus,"Reprovado")		// 3
Aadd(aStatus,"Liberado")		// 4
dbselectarea("SC1")
dbsetorder(1)
if SC1->( dbseek(xFilial("SC1")+cCodigoSC+cItemSC) )
	RecLock( "SC1", .F. ) 				// lock sem append blank
	SC1->C1_XSTATOC := aStatus[nTipo] 	// atualiza o campo do status da SC
	MsUnLock()
else
	return .F.
endif

return .T.