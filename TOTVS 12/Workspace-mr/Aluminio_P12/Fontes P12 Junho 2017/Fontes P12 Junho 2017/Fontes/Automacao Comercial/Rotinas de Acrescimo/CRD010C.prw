#INCLUDE "RWMAKE.CH"
#INCLUDE "CRD010C.CH"

//Pula Linha
#Define CTRL Chr(10)+Chr(13)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRD010C   ºAutor  ³Danilo Calil        º Data ³  06/24/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para adicionar ou mudar o conteudo da 	  º±±
±±º          ³impressao do comprovante de financiamento.                  º±±
±±º          ³E executado para os dois tipos de comprovantes OFF-LINE  e  º±±
±±º          ³ON-LINE.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpA1 - Array com o texto que sera impresso                º±±
±±º          ³ ExpN2 - Valor total do SL1                                 º±±
±±º          ³ ExpN3 - Dias informados no SE4                             º±±
±±º          ³ ExpN4 - Parcelas                                           º±±
±±º          ³ ExpN5 - Valor da parcela                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpA1 - Array com o texto que sera impresso                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaCRD                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º                         ATUALIZACOES SOFRIDAS                         º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºProgramador ³ Data   ³ BOPS ³           Motivo da Alteracao            º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºDanilo Calil³12.07.06³103046³Alterado a String para impressao          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRD010C()

Local aComp			:= ParamIxb[1] 							//Texto que sera impresso no comprovante
Local nVlrTot		:= ParamIxb[2] 							//Valor Total do SL1
Local nDiasSe4		:= ParamIxb[3] 							//Dias para pagto do SE4
Local nQtdFin		:= ParamIxb[4] 							//Parcelas             
Local nParcFin		:= ParamIxb[5] 							//Valor da Parcela
Local nAcrsFin		:= ParamIxb[6] 							//Porcentagem do Acrescimo
Local nPosParc 		:= 0 									//Posicao das parcelas no array de texto
Local nPosVlrTot	:= 0 									//Posicao do valor total no array de texto
Local cMvFiliais	:= SuperGetMV("MV_FILACRS",,"01")   	//Filiais que trabalham com o conceito de acrescimo.

If nAcrsFin > 0
	nParcFin := nParcFin + nAcrsFin
EndIf

If cFilAnt $ cMvFiliais
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o comprovante nas linhas de valor total e parcelas com outro texto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Parcela
	nPosVlrTot	:= Ascan(aComp,STR0001) 	//Linha do comprovante onde e informado o valor da compra numero de parcelas
	//Valor
	nPosParc 	:= Ascan(aComp,STR0002)		//Linha do comprovante onde e informado o numero de parcelas

	If nPosVlrTot > 0
		//"Para pagamento a vista em ate " + "dias R$"
		aComp[nPosVlrTot]:= 	" "+STR0003 + Alltrim(STR(nDiasSe4,0)) + STR0004 + STR0007 + ;
								Alltrim(Transform(nVlrTot,PesqPict("SL1","L1_VLRTOT")))
	Endif
	If nPosParc > 0
		//"Ou em" + "parcelas de R$ "
		aComp[nPosParc]  :=  	"    "+STR0005 + Alltrim(STR(nQtdFin,0)) + STR0006 + STR0007 + ;
								Alltrim(Transform(nParcFin,PesqPict("SL2","L2_VLRITEM")))
	Endif


EndIf

Return(aComp)