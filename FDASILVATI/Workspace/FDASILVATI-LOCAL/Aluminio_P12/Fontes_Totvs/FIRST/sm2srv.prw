#include "PROTHEUS.CH"

#DEFINE _NOMEIMP   01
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

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2SRV    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Imposto sobre servicos - Porto Rico             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2SRV(ExpC1,ExpN1,ExpA1)     		                      ³±±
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

Function SM2SRV(cCalculo,nItem,aInfo)

Local lRet := .T.
Local cTipo, cAgeRet, cCliFor, nAcmAno, nAcmAnt
Local cCartRel := ""
Local cSrvPor := GetMv("MV_SRVPOR")
Local aArea  := GetArea()
Local aItemINFO
Local nBase 	 := 1
Local nX         := 0
Local xRet       :=0
Local cCpoImp, cCampo
Local nDespesa   := 0
Local nFrete     := 0   
Private cFilSF1  := ""

SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))

cCliFor    := SA1->A1_PESSOA
cTipo      := SA1->A1_TIPO
cAgeRet    := SA1->A1_RECISS
cCartRel   := SA1->A1_CARTREL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e agente de retencao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (cAgeRet == "1") 

If lRet
	xRet  := 0
	Do Case
		Case cCalculo == "B"
			dbSelectArea("SFB")
			dbSetOrder(1)
			If dbSeek(xFilial("SFB")+aInfo[1])
			    cCpoImp := SFB->FB_CPOIMP  //Campo de gravacao do imposto
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Acumulado no ano dos servicos do cli/for ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nAcmAno := 0
				dbSelectArea("SF1")
				dbSetOrder(2)
				dbSeek(xFilial("SF1")+cCliFor)
				cFilSF1 := xFilial("SF1")
				While SF1->F1_FILIAL == cFilSF1 .And. !Eof() .and. F1_PESSOA == cCliFor
					If Year(F1_EMISSAO) == Year(dDataBase()) .And. F1_TIPO == "1"
					    cCampo  := "F1_BASIMP"+cCpoImp
						nAcmAno += &(cCampo)
					EndIf
					dbSkip()
				Enddo
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar os outros itens                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAcmAno+=MaFisRet(,"NF_VALMERC")
			nBase:=MaFisRet(nItem,"IT_VALMERC")
			If nAcmAno + nBase > 1000
				If nAcmAno <= 1000
					xRet  := nAcmAno+nBase-1000  //Base de calculo				
				Else
					xRet  := nBase  //Base de calculo
				Endif
			Endif
		Case cCalculo == "A"
			cTipo :=  If(cCartRel=="1","T",If(cCartRel=="2","P","N"))
			nPos :=0
			cTaxa := ""
			nPos := At( cTipo, cSrvPor)
			While nPos < len(cSrvPor)
				nPos++
				If Substr(cSrvPor,nPos,1) $ "0123456789.,"
					cTaxa += Substr(cSrvPor,nPos,1)
				Else
					Exit
				EndIf
			Enddo
			xRet  := ( Val(cTaxa) )
		Case cCalculo == "V"
			xRet  := MaFisRet(nItem,"IT_BASEIV"+aInfo[2])*MaFisRet(nItem,"IT_ALIQIV"+aInfo[2])/100
	EndCase
EndIf

RestArea(aArea)

Return xRet
