#INCLUDE "PROTHEUS.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = A242EstruMi												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Explode 1º nivel da estrutura                               ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function A242EstruMi(cProduto,nQtdOrig,oGet)
Local aEstrutura:={}
Local i:=0,nx:=0
Local lContinua:=.T.

Private nEstru:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUS.PRW !!!",{"Ok"})
	Return
EndIf
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSA.PRX !!!",{"Ok"})
	Return
EndIf
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSB.PRX !!!",{"Ok"})
	Return
EndIf

// Verifica se ja existe informacao digitada no aCols
For i:=1 to Len(aHeader)
	If !Empty(aCols[1,i])
		lContinua:=.F.
		Exit
	EndIf
Next i

// Pergunta ao usuario se deve sobrescrever informacoes digitadas
If !lContinua .And. Aviso("Atencao","Ja existem informacoes digitadas para a desmontagem. Escolha entre manter as informacoes atuais ou substituir.",{"Manter","Substituir"},2) = 2 //"Atencao"###"Ja existem informacoes digitadas para a desmontagem. Escolha entre manter as informacoes atuais ou substituir."###"Manter"###"Substituir"
	lContinua:=.T.
EndIf

If lContinua .And. !Empty(cProduto) .And. nQtdOrig > 0
	// Le estrutura do produto origem da desmontagem
	aEstrutura:=Estrut(cProduto,nQtdOrig,.T.)
	// Se o produto tiver estrutura cria um novo aCols
	If Len(aEstrutura) > 0
		aCols:={}
	EndIf
	// Le somente os itens de primeiro nivel
	For i:=1 to Len(aEstrutura)
		// Adiciona item no acols
		AADD(aCols,Array(Len(aHeader)+1))
		// Preenche conteudo do acols
		For nx:=1 to Len(aHeader)-2
			cCampo:=Alltrim(aHeader[nx,2])
			aCols[Len(aCols)][nx] := CriaVar(cCampo,.F.)
		Next nx
		aCOLS[Len(aCols)][Len(aHeader)+1] := .F.
		// Preenche campos especificos
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1")+aEstrutura[i,3]))
		GDFieldPut("D3_COD",aEstrutura[i,3],Len(aCols))
		GDFieldPut("D3_QUANT",aEstrutura[i,4],Len(aCols))
		GDFieldPut("D3_LOCAL",RetFldProd(SB1->B1_COD,"B1_LOCPAD"),Len(aCols))
		GDFieldPut("D3_QTSEGUM",ConvUm(aEstrutura[i,3],aEstrutura[i,4],0,2),Len(aCols)) 
		GDFieldPut("D3_RATEIO",Posicione("SG1",1,xFILIAL("SG1")+cProduto+aEstrutura[i,3],"G1_RATEIO"),Len(aCols))
	Next i
EndIf
RETURN