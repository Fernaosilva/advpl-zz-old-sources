#include "PROTHEUS.CH"

#DEFINE _NOMEIMPOS 01
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _RATEOFRET 11
#DEFINE _IVAFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IVAGASTOS 14
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm4ITB    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³CALCULO ITBIS (REPUBLICA DOMINICANA)                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³sm4ITB(ExpC1,ExpN1,ExpA1)	                                  ³±±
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
FUNCTION SM4ITB(cCalculo,nItem,aInfo)

local cProduto,xRet,cGrupo,cEstado,cItb
local nBase:=0,nAliq:=0,lALIQ:=.f.,nOrdSFC,nRegSFC

xRet:=0
cProduto:=MaFisRet(nItem,"IT_PRODUTO")
cImp:=aInfo[X_IMPOSTO]

If SA1->A1_IDENT == "1"
	cItb  :=SA1->A1_PERCIVA     // Verifica se eh isento
	If cItb != "2"
		If SA1->A1_GRPTRIB != " "
			cGrupo :=SA1->A1_GRPTRIB
		Endif
		cEstado:=SA1->A1_EST
	Endif
Endif

If SB1->(dbseek(xFilial("SB1")+cProduto))
	If cItb != "2"
		cItb   :=SB1->B1_PERCIVA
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
				while SF7->F7_FILIAL == xFilial("SF7") .And. ;
				      SF7->F7_GRTRIB == cGrupo .and. SF7->F7_IMPOSTO == cImp .and. !lAliq
					If cEstado == GetMv("Mv_Estado")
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
	
	if !lAliq
		//busca a aliquota padrao
		if SFB->(dbseek(xFilial("SFB")+cImp))
			nAliq:=SFB->FB_ALIQ
		endif
	endif
Endif

Do Case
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
	Case cCalculo=="A"
		xRet:=nALiq
	Case cCalculo=="V"
		nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
		nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
		xRet:=(nAliq * nBase)/100
EndCase

Return(xRet)