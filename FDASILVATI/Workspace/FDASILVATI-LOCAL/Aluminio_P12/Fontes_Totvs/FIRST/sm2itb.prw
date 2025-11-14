#include "PROTHEUS.CH"

//Constantes utilizadas no sistema argentino
#DEFINE _NOMEIMPOS 01
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _RATEOFRET 11
#DEFINE _RATEODESP 13
#DEFINE _IVAGASTOS 14
#DEFINE _IVAFLETE  12
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2ITB    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CALCULO IVA GENERICO - entrada     (MEXICO)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2ITB(ExpC1,ExpN1,ExpA1)     		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 => Informa a funcao o que tem que ser calculado      ³±± 
±±³          ³          "A" -> Aliquota                                   ³±± 
±±³          ³          "B" -> Base                                       ³±±
±±³          ³          "V" -> Valor                                      ³±± 
±±³          ³ ExpN1 => Qual o item que esta tendo o imposto calculado.   ³±±  
±±³          ³ ExpA1 => Informacoes genercias sobre o produto e os        ³±± 
±±³          ³          impostos incidentes sobre o mesmo.                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION SM2ITB(cCalculo,nItem,aInfo)

Local xRet,cGrupo,cEstado,cItb
Local nBase:=0,nAliq:=0,lAliq:=.F.
Local cImp
Local cIdent  := ""
Local cFornec := ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ A variavel ParamIxb tem como conteudo um Array[2,?]:          ³
³                                                               ³
³ [1,1] > Quantidade Vendida                     		        ³
³ [1,2] > Preco Unitario                            	        ³
³ [1,3] > Valor Total do Item, com Descontos etc...             ³
³ [1,4] > Valor do Frete Rateado para Este Item ...             ³
³ [1,5] > Array Contendo os Impostos j  calculados, no caso de  ³
³         incidˆncia de outros impostos.                        ³
³ [2,?] > Array xRetosto, Contendo as Informa‡oes do Imposto que³
³         ser  calculado.                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

xRet:=0
cProduto:=MaFisRet(nItem,"IT_PRODUTO")
cFornec := MaFisRet(,"NF_CODCLIFOR")
cImp:=aInfo[X_IMPOSTO]
   
SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+cFornec))
   cIdent := SA1->A1_IDENT
EndIf

If cIdent == "2"
	cItb := SA1->A1_PERCIVA     // Verifica se eh isento
	If cItb != "2"
		If SA1->A1_GRPTRIB != " "
			cGrupo :=SA1->A1_GRPTRIB
		Endif
		cEstado:=SA1->A1_EST
	Endif
EndIf

If SB1->(dbseek(xFilial("SB1")+cProduto))
	If cItb != "2"
		cItb   := SB1->B1_PERCIVA
	Endif
	If cGrupo == NIl
		If SB1->B1_GRTRIB!=" "
			cGrupo :=SB1->B1_GRTRIB
		Endif
	Endif
Endif

If cCalculo=="A"
	dbSelectArea("SF7")     // verificando as excecoes fiscais
	dbSetOrder(1)
	If cItb != "2"
		If cGrupo != NIl .and. cGrupo != " "
			If dbseek(xFilial("SF7")+cGrupo)
				while SF7->F7_GRTRIB == cGrupo .and. SF7->F7_IMPOSTO == cImp .and. !lAliq .And. SF7->F7_FILIAL == xFilial("SF7") 
					If cEstado == GetMv("MV_ESTADO")
						nAliq := SF7->F7_ALIQINT
						lAliq := .T.
					Else
						nAliq := SF7->F7_ALIQEXT
						lAliq := .T.
					Endif
					dbskip()
				Enddo
			Endif
		Endif
	Else
		nAliq := 0
		lAliq := .T.
	Endif
	
	If !lAliq
		// busca a aliquota padrao
		if SFB->(dbseek(xFilial("SFB")+cImp))
			nAliq:=SFB->FB_ALIQ
		endif
	endif
Endif

Do Case
	Case cCalculo=="A"
		xRet:=nAliq
	Case cCalculo=="B"
		xRet:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
		//Tira os descontos se for pelo liquido
		nOrdSFC:=(SFC->(IndexOrd()))
		nRegSFC:=(SFC->(Recno()))
		SFC->(DbSetOrder(2))
		If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[X_IMPOSTO])))
			If SFC->FC_LIQUIDO=="1"
				xRet-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
			Endif
		Endif
		SFC->(DbSetOrder(nOrdSFC))
		SFC->(DbGoto(nRegSFC))
	Case cCalculo=="V"
		nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
		nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
		xRet:=(nAliq * nBase)/100
EndCase

Return(xRet)