#include "CCTSX7.CH"
#include "PROTHEUS.CH"

Static nLinAF9Cst
Static nLinAF2Cst
Static nLinAF2Rec
Static nLinAF9Rec

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTB1DEPRECº Autor ³Fabio Rogerio Pereiraº Data ³ 19/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo B1_DEPREC.                 º±±
±±º          ³ Metodo de Calculo: Fundo de Reserva (Sinking Fund)	   	  º±±
±±º          ³ Formula: Vo x i + [(Vo-R)i / (1+i)^n -1]	onde:			     º±±
±±º          ³ Vo:= Valor Aquisicao							            		  º±±
±±º          ³ i := Taxa de Juros									         	  º±±
±±º          ³ R := Valor Residual			          							  º±±
±±º          ³ n := Vida Util em Anos					         				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTB1DEPREC()
Local nAquisicao:= M->B1_AQUISI
Local nVidaUtil := M->B1_VIDAUT
Local nHoraAno  := M->B1_HORANO
Local nJuros    := M->B1_JUROS / 100
Local nDeprec   := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor da depreciacao atraves da formula                                                                                       ³
//³Valor da Aquisicao * (Taxa de Juros / 100)																							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDeprec:= (nAquisicao/(nVidaUtil * nHoraAno)) + (nAquisicao/(nVidaUtil * nHoraAno)) * (((1 + nJuros) ** nVidaUtil)-1)

If ExistBlock("CCTB1DEPREC")
	nDeprec := ExecBlock("CCTB1DEPREC",.F.,.F.)
EndIf

Return(nDeprec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAE8DEPRECº Autor ³Edson Maricate      º Data ³ 22/04/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo AE8_DEPREC.                º±±
±±º          ³ Metodo de Calculo: Fundo de Reserva (Sinking Fund)		     º±±
±±º          ³ Formula: Vo x i + [(Vo-R)i / (1+i)^n -1]	onde:			     º±±
±±º          ³ Vo:= Valor Aquisicao										           º±±
±±º          ³ i := Taxa de Juros								         		  º±±
±±º          ³ R := Valor Residual							         			  º±±
±±º          ³ n := Vida Util em Anos									           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE8DEPREC()
Local nAquisicao:= M->AE8_AQUISI
Local nVidaUtil := M->AE8_VIDAUT
Local nHoraAno  := M->AE8_HORANO
Local nJuros    := M->AE8_JUROS / 100
Local nDeprec   := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor da depreciacao atraves da formula                                                                                       ³
//³Valor da Aquisicao * (Taxa de Juros / 100)																							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDeprec:= (nAquisicao/(nVidaUtil * nHoraAno)) + (nAquisicao/(nVidaUtil * nHoraAno)) * (((1 + nJuros) ** nVidaUtil)-1)

If ExistBlock("CCTAE8DEPREC")
	nDeprec := ExecBlock("CCTAE8DEPREC",.F.,.F.)
EndIf

Return(nDeprec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTB1MANUTº Autor ³Fabio Rogerio Pereiraº Data ³  19/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo B1_MANUT.                  º±±
±±º          ³ Formula: [Vo / (n * h)] * k   onde,                        º±±
±±º          ³ Vo: Valor da Aquisicao                                     º±±
±±º          ³ n : Vida Util em Anos									  º±±
±±º          ³ h : Horas Trabalhadas por Ano							  º±±
±±º          ³ k : Coeficiente de Proporcionalidade						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CCTB1MANUT() // FORA DE USO
Local nAquisicao:= M->B1_AQUISI
Local nResiduo  := M->B1_RESIDUO
Local nVidaUtil := M->B1_VIDAUT
Local nHoraAno  := M->B1_HORANO
Local nCoefMan  := M->B1_COEFMAN
Local nManut    := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor da manutencao atraves da formula                   ³
//³[ Valor da Aquisicao /  (Vida Util * Horas por Ano)] * Coef.Proporc³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nManut:= ((nAquisicao - nResiduo) / (nVidaUtil * nHoraAno)) * nCoefMan

Return(nManut)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTLA9PRODUCº Autor ³Fabio Rogerio Pereiraº Data ³ 22/04/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo LA9_PRODUC.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTLA9PRODUC()
Local nPFormula    := 0
Local nPFExten     := 0
Local nPTipo       := 0
Local nPQuant      := 0
Local nPProdutiva  := 0
Local nPImprodutiva:= 0
Local nPProduc     := 0
Local nPos		   := 0
Local nProduc      := 0
Local nProducAux   := 0
Local nProdEq      := 0
Local nQuant       := 1
Local nHP          := 0
Local nHI          := 0
Local nFor         := 0
Local nOri         := 0
Local nItem		   := IIf(Type("ParamIxb[1]") == "U",n,ParamIxb[1])
Local nDecimal     := M->LA8_DECIMA
Local cTpCalc      := M->LA8_TPCALC
Local cFormula     := ""
Local nPA,nPB,nPC,nPD,nPE,nPF,;
nPG,nPH,nPI,nPJ,nPK,nPL,;
nPM,nPN,nPP,nPQ,nPR,nPS,nPT,nPU   := 0

Private A,B,C,D,E,F,;
G,H,I,J,K,L,;
M,N,P,Q,R,S,T,U   := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U")
	Return(nProduc)
EndIf

nPFormula    := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_FORMUL"})
nPFExten     := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_FEXTEN"})
nPTipo       := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_TIPO"})
nPQuant      := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_QUANT"})
nPProdutiva  := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_HRPROD"})
nPImprodutiva:= aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_HRIMPR"})
nPProduc     := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_PRODUC"})
nPA          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_A"})
nPB          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_B"})
nPC          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_C"})
nPD          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_D"})
nPE          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_E"})
nPF          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_F"})
nPG          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_G"})
nPH          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_H"})
nPI          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_I"})
nPJ          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_J"})
nPK          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_K"})
nPL          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_L"})
nPM          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_M"})
nPN          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_N"})
nPP          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_P"})
nPQ          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_Q"})
nPR          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_R"})
nPS          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_S"})
nPT          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_T"})
nPU          := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_U"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e executa a formula cadastrada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nPFormula > 0) .And. (!Empty(aCols[nItem,nPFormula]))
	nOri:= n
	n   := nItem
	
	nQuant := aCols[nItem,nPQuant]
	nProduc:= Formula(aCols[nItem,nPFormula])
	
	n:= nOri
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica e executa a formula extensa.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf !Empty(aCols[nItem,nPFExten])
	
	A:= aCols[nItem,nPA]
	B:= aCols[nItem,nPB]
	C:= aCols[nItem,nPC]
	D:= aCols[nItem,nPD]
	E:= aCols[nItem,nPE]
	F:= aCols[nItem,nPF]
	G:= aCols[nItem,nPG]
	H:= aCols[nItem,nPH]
	I:= aCols[nItem,nPI]
	J:= aCols[nItem,nPJ]
	K:= aCols[nItem,nPK]
	L:= aCols[nItem,nPL]
	M:= aCols[nItem,nPM]
	N:= aCols[nItem,nPN]
	P:= aCols[nItem,nPP]
	Q:= aCols[nItem,nPQ]
	R:= aCols[nItem,nPR]
	S:= aCols[nItem,nPS]
	T:= aCols[nItem,nPT]
	U:= aCols[nItem,nPU]
	
	nQuant  := aCols[nItem,nPQuant]
	cFormula:= StrTran(aCols[nItem,nPFExten],",",".")
	nProduc := &(cFormula)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi informado alguma quantidade e utiliza-a³
//³para o calculo.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nQuant > 0)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o calculo deve ser 1- Arredondado ou 2-Truncado..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCalc == "1")
		nProduc:= Round(nQuant * nProduc,nDecimal)
	Else
		nProduc:= NoRound(nQuant * nProduc,nDecimal)
	EndIf
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o calculo deve ser 1- Arredondado ou 2-Truncado..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCalc == "1")
		nProduc:= Round(nProduc,nDecimal)
	Else
		nProduc:= NoRound(nProduc,nDecimal)
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula as quantidades e a producao horaria de cada equipamento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aCols[nItem,nPTipo] == "1") //Recurso Principal
	M->LA8_PRODUC:= nProduc
	oEnch:Refresh()
	
	aCols[nItem,nPProdutiva]  := 1
	aCols[nItem,nPImprodutiva]:= 0
	
	For nFor:= 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o item nao esta deletado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aCols[nFor,Len(aHeader)+1]
			If (aCols[nFor,nPTipo] <> "1")
				If ExistTemplate("CCTLA9PRODUC")
					ExecTemplate("CCTLA9PRODUC",.F.,.F.,{nFor})
				EndIf
			EndIf
		EndIf
	Next nFor
	
Else
	nPos      := aScan(aCols,{|x| AllTrim(x[nPTipo]) == "1"})
	nProdEq   := IIf(nPos > 0,aCols[nPos,nPProduc],0)
	nHP       := 0
	nHI       := 0
	nProducAux:= nProduc
	
	If (nProducAux > 0)
		While nProducAux < nProdEq
			nProducAux+= nProduc
			nQuant++
		End
		
		nHP:= (nProdEq/nProducAux)
		nHP:= IIf(nHP < 0,0,nHP)
		
		nHI:= 1-nHP
		nHI:= IIf(nHI < 0,0,nHI)
	Else
		nHP:= 1
		nHI:= 0
	EndIf
	
	aCols[nItem,nPProdutiva]  := nHP
	aCols[nItem,nPImprodutiva]:= nHI
	aCols[nItem,nPQuant]      := nQuant
	
EndIf

aCols[nItem,nPProduc] := nProduc

Return(nProduc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTLA9TIPOº Autor ³Fabio Rogerio Pereiraº Data ³  22/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo LA9_TIPO.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTLA9TIPO()
Local nPTipo := 0
Local nPQuant:= 0
Local nPos  := 0
Local cRet  := ""

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U")
	Return(cRet)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida o tipo do recurso para a equipe.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPQuant  := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_QUANT"})
nPTipo   := aScan(aHeader,{|x| AllTrim(x[2]) == "LA9_TIPO"})
If (nPTipo > 0)
	cRet:= aCols[n,nPTipo]
	aEval(aCols,{|x| IIf(x[nPTipo] == "1",nPos++,0)})
	If (nPos > 0)
		If (aCols[n,nPTipo] == "1") .And. (nPos > 1) //Recurso Principal
			//"Atencao"###"Ja existe um recurso principal para o calculo da producao da equipe !"###"Ok"
			Help(" " ,1, "CCT0102")
			cRet:= "2"
		Else
			aCols[n,nPQuant]:= 1
			If ExistTemplate("CCTLA9PRODUC")
				ExecTemplate("CCTLA9PRODUC")
			EndIf
		EndIf
	Else
		If(aCols[n,nPTipo] == "2")
			//"Atencao""Escolha um recurso principal para o calculo da producao da equipe !" "Ok"
			Help(" " ,1, "CCT0103")
			M->LA8_PRODUC:= 0
			oEnch:Refresh()
		Else
			If ExistTemplate("CCTLA9PRODUC")
				ExecTemplate("CCTLA9PRODUC")
			EndIf
		EndIf
	EndIf
EndIf

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAE1TIPOº Autor ³Fabio Rogerio Pereiraº Data ³  25/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AE1_TIPO				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE1TIPO()
Local nItem   := 0
Local nPEquipe:= 0
Local aColsAux:= {}

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U") .Or. (Type("oGD") == "U")
	Return(M->AE1_TIPO)
EndIf

nPEquipe:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CODIGO"})
aColsAux:= aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o tipo da composicao.                                ³
//³Se foi selecionado composicao Unitaria verifica no acols atual³
//³se existe algum produto de composicao por producao e exclui-o.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (M->AE1_TIPO == "1")
	aCols		 := {}
	M->AE1_CODIGO:= CriaVar("AE1_CODIGO",.F.)
	M->AE1_PRODUC:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega somente os itens que nao pertencem a composicao por producao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nItem:= 1 To Len(aColsAux)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o item nao esta deletado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aColsAux[nItem,Len(aColsAux[nItem])]
			If Empty(aColsAux[nItem,nPEquipe])
				aAdd(aCols,aColsAux[nItem])
			EndIf
		EndIf
	Next nItem
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o acols continuar vazio, carrega um item em branco.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Len(aCols) == 0)
		aAdd(aCols,Array(Len(aHeader)+1))
		For nItem:= 1 To Len(aHeader)
			aCols[1,nItem] := CriaVar(aHeader[nItem,2],.T.)
		Next nItem
		aCols[1,Len(aHeader)+1]:=.F.
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo da composicao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("CCTAE1CUST")
	ExecTemplate("CCTAE1CUST",.F.,.F.,{1})
EndIf

Return(M->AE1_TIPO)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAE1CODIGOº Autor ³Fabio Rogerio Pereiraº Data ³ 25/04/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AE1_CODIGO				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE1CODIGO()
Local aArea   := GetArea()
Local nItemP  := 0
Local nItemR  := 0
Local nX      := 0
Local nAnt    := n
Local nPItem  := 0
Local nPProdut:= 0
Local nPQuant := 0
Local nPHRImpr:= 0
Local nPHRProd:= 0
Local nPCodigo:= 0

Local nPRecurs		:= 0
Local nPRecCPrd 	:= 0
Local	nOptionIni	:=	oFolder:nOption
If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


//If (Type("aHeader") == "U") .Or. (Type("aCols") == "U") .Or. (Type("oGD") == "U")
//	Return(M->AE1_CODIGO)
//EndIf

nPItem  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_ITEM"})
nPProdut:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
nPQuant := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_QUANT"})
nPHRImpr:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_HRIMPR"})
nPHRProd:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_HRPROD"})
nPCodigo:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CODIGO"})

nPRecItm := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_ITEM"})
nPRecurs := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_RECURS"})
nPRecQtd := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_QUANT"})
nPRecCod := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CODIGO"})
nPRecCPrd:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSPRD"})

dbSelectArea("LA9")
dbSetOrder(1)
If LA9->(MsSeek(xFilial("LA9") + M->AE1_CODIGO))
	aColsSV[1]:= {}
	aColsSV[4]:= {}
	
	nItemP := Len(aColsSV[1])
	nItemR := Len(aColsSV[4])
	
	While !LA9->(Eof()) .And. (xFilial("LA9") == LA9->LA9_FILIAL) .And. (M->AE1_CODIGO == LA9->LA9_CODIGO)
		If Empty(LA9->LA9_RECURS)
			
			nItemP++
			aAdd(aColsSV[1],Array(Len(aHeaderSV[1])+1))
			
			For nX:= 1 To Len(aHeaderSV[1])
				aColsSV[1][nItemP,nX] := CriaVar(aHeaderSV[1][nX,2],.T.)
			Next nX
			
			aColsSV[1][nItemP,Len(aHeaderSV[1])+1]:=.F.
			
			aColsSV[1][nItemP,nPItem]  := StrZero(nItemP, 2)
			aColsSV[1][nItemP,nPProdut]:= LA9->LA9_PRODUT
			aColsSV[1][nItemP,nPQuant] := LA9->LA9_QUANT
			aColsSV[1][nItemP,nPHRImpr]:= LA9->LA9_HRIMPR
			aColsSV[1][nItemP,nPHRProd]:= LA9->LA9_HRPROD
			aColsSV[1][nItemP,nPCodigo]:= LA9->LA9_CODIGO
			
			M->AE2_PRODUT	:=	LA9->LA9_PRODUT
			n:= nItemP
			oFolder:nOption	:=	1
			
			aHeader	:= aClone(aHeaderSV[1])
			aCols	:=	aClone(aColsSV[1])
			
			RunTrigger(2,nItemP,,,"AE2_PRODUT")
			
			aColsSV[1]	:=	aClone(aCols)
			
		Else
			nItemR++
			
			aAdd(aColsSV[4],Array(Len(aHeaderSV[4])+1))
			
			For nX:= 1 To Len(aHeaderSV[4])
				aColsSV[4][nItemR,nX] := CriaVar(aHeaderSV[4][nX,2],.T.)
			Next nX
			
			aColsSV[4][nItemR,Len(aHeaderSV[4])+1]:=.F.
			
			aColsSV[4][nItemR,nPRecItm]  := StrZero(nItemR, 2)
			aColsSV[4][nItemR,nPRecurs]  := LA9->LA9_RECURS
			aColsSV[4][nItemR,nPRecQtd]  := LA9->LA9_QUANT
			aColsSV[4][nItemR,nPRecCod]  := LA9->LA9_CODIGO
			aColsSV[4][nItemR,nPRecCPrd] := 99
			
			n:= nItemR
			M->AE2_RECURS	:=	LA9->LA9_RECURS
			oFolder:nOption	:=	4
			
			aHeader	:= aClone(aHeaderSV[4])
			aCols	:=	aClone(aColsSV[4])
			
			RunTrigger(2,nItemR,,,"AE2_RECURS")
			
			aColsSV[4]	:=	aClone(aCols)
		EndIf
		LA9->(dbSkip())
	End
EndIf

lCusto1	:=	nItemP > 0
lCusto4	:=	nItemR > 0

// se o acols continuar vazio, carrega um item em branco.
If (Len(aColsSV[1]) == 0)
	aAdd(aColsSV[1], Array(Len(aHeaderSV[1])+1))
	
	For nItemP:= 1 To Len(aHeaderSV[1])
		aColsSV[1][1,nItemP] := CriaVar(aHeaderSV[1][nItemP,2],.T.)
	Next nItemP
	
	aColsSV[1][1, Len(aHeaderSV[1])+1]:=.F.
EndIf

If (Len(aColsSV[4]) == 0)
	aAdd(aColsSV[4],Array(Len(aHeaderSV[4])+1))
	
	For nItemR:= 1 To Len(aHeaderSV[4])
		aColsSV[4][1,nItemR] := CriaVar(aHeaderSV[4][nItemR,2],.T.)
	Next nItemR
	
	aColsSV[4][1, Len(aHeaderSV[4])+1]:=.F.
EndIf
n:=1
aCols 	:= aClone(aColsSV[1])
aHeader	:= aClone(aHeaderSV[1])
oGD[1]:oBrowse:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo da composicao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCusto1
	If ExistTemplate("CCTAE1CUST")
		ExecTemplate("CCTAE1CUST",.F.,.F.,{1})
	EndIf
Endif

aCols 	:= aClone(aColsSV[4])
aHeader	:= aClone(aHeaderSV[4])
oGD[4]:oBrowse:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo da composicao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCusto4
	If ExistTemplate("CCTAE1CUST")
		ExecTemplate("CCTAE1CUST",.F.,.F.,{4})
	EndIf
Endif

aCols 	:= aClone(aColsSV[oFolder:nOption])
aHeader	:= aClone(aHeaderSV[oFolder:nOption])

If nOptionIni == 1
	oFolder:SetOption(4)
Else
	oFolder:SetOption(1)
Endif

oFolder:refresh()
oGD[oFolder:nOption]:oBrowse:Refresh()

n:= nAnt
RestArea(aArea)

Return M->AE1_CODIGO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE1CUST ³Autor ³Reynaldo Miyashita     ³ Data ³ 15.09.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao com os calculos de custo unitario truncado e           ³±±
±±³          ³ arredondado da composicao na tela de cadastro                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAE1CUST()
Local nCustoD := 0
Local lRefresh	:= IIf(Type("ParamIxb[2]") == "U",.T., ParamIxb[2])

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

// Trunca o valor
nCustoD := AuxCCTAE1CUST( "2" )
M->AE1_CUSTO1 := nCustoD

// Arredonda o valor
nCustoD := AuxCCTAE1CUST( "1" )
M->AE1_CUSTO:= nCustoD

If lRefresh
	oEnch:Refresh()
EndIf

Return nCustoD

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AuxCCTAE1CU³Autor ³Fabio Rogerio Pereira  ³ Data ³ 22-07-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo do custo da composicao						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = se deve Truncar("1") ou arredondar( "2")             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AuxCCTAE1CUST( cTrunca )

Local aArea     := GetArea()
Local nX        := 0
Local nPDMT     := 0
Local nPGrOrga  := 0
Local nPQuant   := 0
Local nPQuantSub:= 0
Local nPCustd   := 0
Local nPProdut	:= 0
Local nPValor   := 0
Local nPCustoSub:= 0
Local aColsPrd  := {}
Local aColsDes  := {}
Local aColsSub  := {}
Local aColsRec  := {}
Local nProduc   := M->AE1_PRODUC
Local nCustoA   := 0
Local nCustoB   := 0
Local nCustoD   := 0
Local nCustoE   := 0
Local nCustoF   := 0
Local nDespesas := 0
Local nCustosSub:= 0
Local nQtdUni	:= 0
Local nDecAE2QT := TamSX3("AE2_QUANT")[2]
Local nGet	    := IIf(Type("oFolder:nOption") == "U",1, oFolder:nOption)
Local nDecCst   := TamSX3("AE1_CUSTO")[2]
Local nCstItem  := 0
Local nCstIt2   := 0
Local nVlrCusto := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta sendo chamado atraves de getdados ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Type("aCols") == "A") .And. (Type("aHeader") == "A") .And. (nGet > 0)
	If (nGet == 1) //getdados de produtos
		nPProdut  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_PRODUT"})
		nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd   := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrga  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nCstItem  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CSTITM"})
		nPValor   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_VALOR"})
		nPDMT     := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_DMT"})
		nPSubCom  := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_SUBCOM"})
		nPCustoSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_CUSTO"})
		nPQuantSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_QUANT"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nCstIt2   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CSTITM"})
		
		aColsPrd  := aClone(aCols)
		aColsDes  := aClone(aColsSV[2])
		aColsSub  := aClone(aColsSV[3])
		aColsRec  := aClone(aColsSV[4])
		
	ElseIf (nGet == 2) //Getdados de despesas
		nPValor   := aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_VALOR"})
		nPDMT     := aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_DMT"})
		nPQuant   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrga  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nPSubCom  := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_SUBCOM"})
		nPCustoSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_CUSTO"})
		nPQuantSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_QUANT"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		aColsPrd  := aClone(aColsSV[1])
		aColsSub  := aClone(aColsSV[3])
		aColsDes  := aClone(aCols)
		aColsRec  := aClone(aColsSV[4])
		
	ElseIf (nGet == 3) //Getdados de subcomposicoes
		nPCustoSub:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE4_CUSTO"})
		nPQuantSub:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE4_QUANT"})
		nPSubCom  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE4_SUBCOM"})
		nPValor   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_VALOR"})
		nPDMT     := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_DMT"})
		nPQuant   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrga  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		aColsPrd  := aClone(aColsSV[1])
		aColsDes  := aClone(aColsSV[2])
		aColsSub  := aClone(aCols)
		aColsRec  := aClone(aColsSV[4])
	ElseIf (nGet == 4) //getdados de recursos
		nPRecurs  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_RECURS"})
		nPProdut2 := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_PRODUT"})
		nPQuant2  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd2  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrg2  := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nCstIt2   := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CSTITM"})
		nPQuant   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_QUANT"})
		nPCustd   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
		nPGrOrga  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_GRORGA"})
		nPValor   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_VALOR"})
		nPDMT     := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AE3_DMT"})
		nPSubCom  := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_SUBCOM"})
		nPCustoSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_CUSTO"})
		nPQuantSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_QUANT"})
		aColsPrd  := aClone(aColsSV[1])
		aColsDes  := aClone(aColsSV[2])
		aColsSub  := aClone(aColsSV[3])
		aColsRec  := aClone(aCols)
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o calculo do coeficiente do transporte³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nGet == 1
		SB1->(dbSetOrder(1))
		For nX:= 1 To Len(aCols)
			SB1->(MsSeek(xFilial()+aCols[nX,nPProdut]))
			If SB1->B1_GRORGAO == "F" .And. SB1->B1_CALCTRP $ "23"
				nQtdUni	:= aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT"  })]
				CalcTrans3(	aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_DMTX"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TCDM"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CUSTD"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CAPM3" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_VELO"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPERC" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPTOT" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_MT"    })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_PHM3"  })],;
				0,0,;
				@nQtdUni,;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_EMPOLA"  })] )
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT" })]:= NoRound(nQtdUni,nDecAE2QT)
			EndIf
		Next nX
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPQuant > 0) .And. (nPCustd > 0)
		For nX:= 1 To Len(aColsPrd)
			If !aColsPrd[nX,Len(aColsPrd[nX])]
				
				Do Case
					Case aColsPrd[nX,nPGrOrga] == "A" //Equipamentos
						If (M->AE1_TIPO == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc) ,nDecCst )
						EndIf
						nCustoA+= nVlrCusto
						
						
					Case aColsPrd[nX,nPGrOrga] == "B" //Mao de Obra
						If (M->AE1_TIPO == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc) ,nDecCst )
						EndIf
						nCustoB+= nVlrCusto
						
					Case aColsPrd[nX,nPGrOrga] == "E" .Or. Empty(aColsPrd[nX,nPGrOrga])//Materiais
						If M->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(M->AE1_TPPRDE)
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc),nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]),nDecCst )
						EndIf
						nCustoE+= nVlrCusto
						
					Case aColsPrd[nX,nPGrOrga] == "F" //Transporte
						nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]),nDecCst )
						nCustoF+= nVlrCusto
						
						// Considera como um material, inclusive se não foi informado um grupo orgao
					OtherWise
						If M->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(M->AE1_TPPRDE)
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc),nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]),nDecCst )
						EndIf
						nCustoE+= nVlrCusto
						
				EndCase
				
				// Atualiza o custo item do produto
				If nCstItem > 0
					If (nGet == 1)
						aCols[nx][nCstItem] := nVlrCusto
					EndIF
//					aColsSV[1][nx][nCstItem] := nVlrCusto
				EndIf
				
			EndIf
		Next nX
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPValor > 0)
		For nX:= 1 To Len(aColsDes)
			If !aColsDes[nX,Len(aColsDes[nX])]
				If (aColsDes[nX,nPDMT] > 0)
					nCustoF+= aColsDes[nX,nPValor]
				Else
					nDespesas+= aColsDes[nX,nPValor]
				EndIf
			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das subcomposicoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPCustoSub > 0)
		For nX:= 1 To Len(aColsSub)
			If !aColsSub[nX,Len(aColsSub[nX])]
				If M->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(M->AE1_TPPRDE)
					nCustoE += pmsTrunca(cTrunca ,ExecTemplate("CCTAE1CALC",.F.,.F.,{aColsSub[nX,nPSubCom],cTrunca }) * aColsSub[nX,nPQuantSub]/nProduc,nDecCst )
				Else
					nCustoE += pmsTrunca(cTrunca ,ExecTemplate("CCTAE1CALC",.F.,.F.,{aColsSub[nX,nPSubCom],cTrunca }) * aColsSub[nX,nPQuantSub],nDecCst )
				EndIf
			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos Recursos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPQuant2 > 0) .And. (nPCustd2 > 0) .And. (nPRecurs > 0 )
		For nX:= 1 To Len(aColsRec)
			If !aColsRec[nX,Len(aColsRec[nX])]
				
				Do Case
					Case aColsRec[nX,nPGrOrg2] == "A" //Equipamentos
						If (M->AE1_TIPO == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]/nProduc) ,nDecCst )
						EndIf
						nCustoA+= nVlrCusto
						
					Case aColsRec[nX,nPGrOrg2] == "B" //Mao de Obra
						If (M->AE1_TIPO == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]/nProduc) ,nDecCst )
						EndIf
						nCustoB+= nVlrCusto
						
					Case aColsRec[nX,nPGrOrg2] == "E" .Or. Empty(aColsRec[nX,nPGrOrg2])//Materiais
						If M->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(M->AE1_TPPRDE)
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]/nProduc) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]) ,nDecCst )
						EndIf
						nCustoE+= nVlrCusto
						
					Case aColsRec[nX,nPGrOrg2] == "F" //Transporte
						nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]) ,nDecCst )
						nCustoF+= nVlrCusto
						
					OtherWise // considera material
						If M->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(M->AE1_TPPRDE)
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]/nProduc) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsRec[nX,nPCustd2] * aColsRec[nX,nPQuant2]) ,nDecCst )
						EndIf
						nCustoE += nVlrCusto
				EndCase
				
				// Atualiza o custo item do recurso
				If nCstIt2 > 0
					If (nGet == 4)
						aCols[nx][nCstIt2] := nVlrCusto
					EndIF
   //					aColsSV[4][nX][nCstIt2] := nVlrCusto
				EndIf
				
			EndIf
		Next nX
	EndIf
EndIf

nCustoD:= nCustoA + nCustoB + nCustoE + nCustoF + nDespesas + nCustosSub

RestArea(aArea)

Return(nCustoD)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE2CUSTD  º Autor ³Fabio Rogerio Pereiraº Data ³  28/06/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AE2_CUSTD				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE2CUSTD()
Local nRet     := 0
Local nPCusImp := 0
Local nPCusPrd := 0
Local nPQuant  := 0
Local nPHRImpr := 0
Local nPHRProd := 0
Local nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSTD"})
Local nPEquipe := 0
Local nItem    := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U") .Or. (Type("oGD") == "U")
	Return(0)
EndIf

nPQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_QUANT"})
nPHRImpr:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_HRIMPR"})
nPCusImp:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSIMP"})
nPHRProd:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_HRPROD"})
nPCusPrd:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSPRD"})
nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSTD"})
nPEquipe:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CODIGO"})
nPGROrg := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_GRORGA"})

// calcula o custo do item
If GetNewPar("MV_CCTBDIU", "1") == "1"
	aCols[n, nPCustd] := (aCols[n,nPHRImpr] * aCols[n,nPCusImp]) + ;
	(aCols[n,nPHRProd] * aCols[n,nPCusPrd])
Else
	aCols[n, nPCustd] := Round(aCols[n,nPHRImpr] * aCols[n,nPCusImp], 2) + ;
	Round(aCols[n,nPHRProd] * aCols[n,nPCusPrd], 2)
EndIf

// calcula o custo da composicao
If ExistTemplate("CCTAE1CUST")
	ExecTemplate("CCTAE1CUST",.F.,.F.,{1})
EndIf

nRet := aCols[n,nPCustd]


Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE3VALOR  º Autor ³Fabio Rogerio Pereiraº Data ³  28/06/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AE3_VALOR				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE3VALOR()
Local nPConsum:= 0
Local nPCusto := 0
Local nPDMT   := 0
Local nPValor := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U")
	Return(0)
EndIf

nPConsum:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_CONSUM"})
nPCusto := aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_CUSTO"})
nPDMT   := aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_DMT"})
nPValor := aScan(aHeader,{|x| AllTrim(x[2]) == "AE3_VALOR"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor do transporte.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[n,nPValor]:= aCols[n,nPDMT] * aCols[n,nPCusto] * aCols[n,nPConsum]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo da composicao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("CCTAE1CUST")
	ExecTemplate("CCTAE1CUST",.F.,.F.,{2})
EndIf

Return(aCols[n,nPValor])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF3CUSTD  º Autor ³Fabio Rogerio Pereiraº Data ³  03/05/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AF3CUSTD				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF3CUSTD()
Local nRet      := 0
Local nCHorario := 0
Local nEncargo	:= 0

If ! HasTemplate("CCT")
	Return(M->AF3_CUSTD)
EndIf

ChkTemplate("CCT")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo horario.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("CCTCHORARIO")
	nCHorario:= ExecTemplate("CCTCHORARIO",.F.,.F.,{"AF3"})
EndIf

If ExistTemplate("CCTAF3ENCARG")
	nEncargo:= ExecTemplate("CCTAF3ENCARG",.F.,.F.,{nCHorario})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo standard (Custo Produtivo + Custo Improdutivo + Encargos)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRet:= nCHorario + nEncargo



Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF3ENCARG º Autor ³Fabio Rogerio Pereiraº Data ³  03/05/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AF3_ENCARG				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF3ENCARG()
Local nPProdut  := 0
Local nPValEnc  := 0
Local nPCustd   := 0
Local nPCusPrd  := 0
Local nPCusImp  := 0
Local nPHrProd  := 0
Local nPHrImpr  := 0
Local nPPadSal  := 0
Local nCusCProd := 0
Local nRet      := 0
Local nCusto    := 0
Local nEncargo  := GetEncOrc(AF3->AF3_ORCAME, AF3->AF3_TAREFA)
Local nSalBas   := AF1->AF1_SALBAS
Local cOrgao	:= ""

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") <> "U") .And. (Type("aCols") <> "U")
	nPProdut := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})
	nPRecurs := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_RECURS"})
	nPValEnc := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_VALENC"})
	nPCustd  := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSTD"})
	nPCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSPRD"})
	nPCusImp := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSIMP"})
	nPHrProd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_HRPROD"})
	nPHrImpr := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_HRIMPR"})
	nPPadSal := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PADSAL"})
	
	If nPRecurs > 0 .And. !Empty(aCols[n,nPRecurs])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o produto e uma MAO DE OBRA.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + aCols[n,nPRecurs]))
		cOrgao	:= AE8->AE8_GRORGA
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o produto e uma MAO DE OBRA.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + aCols[n,nPProdut]))
		cOrgao	:= SB1->B1_GRORGAO
	EndIf
	If (cOrgao == "B") //Mao de Obra
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo atraves dos coeficientes de producao.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCusCProd:= (aCols[n,nPCusPrd] * aCols[n,nPHrProd]) + (aCols[n,nPCusImp] * aCols[n,nPHrImpr])
		nCusto   := IIf(Type("ParamIxb[1]") == "U", IIf(nCusCProd == 0,aCols[n,nPCustd],nCusCProd), ParamIxb[1])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o encargo social.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRet:= nCusto * nEncargo / 100
		aCols[n,nPValEnc]:= nRet
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o custo standard com os encargos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[n,nPCustd]:= nCusto + nRet
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o coeficiente do padrao salarial.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[n,nPPadSal]:= nCusto / nSalBas
	EndIf
Else
	If !Empty(AF3->AF3_RECURS)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o produto e uma MAO DE OBRA.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + AF3->AF3_RECURS))
		cOrgao	:= AE8->AE8_GRORGA
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o produto e uma MAO DE OBRA.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + AF3->AF3_PRODUT))
		cOrgao	:= SB1->B1_GRORGAO
	EndIf
	
	If (cOrgao == "B") //Mao de Obra
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo standard e o valor do encargo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCusto:= (AF3->AF3_HRIMPR * AF3->AF3_CUSIMP) + (AF3->AF3_HRPROD * AF3->AF3_CUSPRD)
		nRet  := nCusto * nEncargo / 100
	EndIf
EndIf

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF4VALOR  º Autor ³Fabio Rogerio Pereiraº Data ³  28/06/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AF4_VALOR				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF4VALOR()
Local nPConsum:= 0
Local nPCusto := 0
Local nPDMT   := 0
Local nPValor := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U")
	Return(0)
EndIf

nPConsum:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_CONSUM"})
nPCusto := aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_CUSTO"})
nPDMT   := aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_DMT"})
nPValor := aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_VALOR"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor do transporte.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[n,nPValor]:= aCols[n,nPDMT] * aCols[n,nPCusto] * aCols[n,nPConsum]

Return(aCols[n,nPValor])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAFACUSTDº Autor ³Fabio Rogerio Pereiraº Data ³  03/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AFACUSTD				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFACUSTD()
Local nRet      := 0
Local nCHorario := 0
Local nEncargo	:= 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo horario.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("CCTCHORARIO")
	nCHorario:= ExecTemplate("CCTCHORARIO",.F.,.F.,{"AFA"})
EndIf

If ExistTemplate("CCTAFAENCARG")
	nEncargo:= ExecTemplate("CCTAFAENCARG",.F.,.F.,{nCHorario})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o custo standard (Custo Produtivo + Custo Improdutivo + Encargos)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRet:= nCHorario + nEncargo



Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFAENCARG º Autor ³Fabio Rogerio Pereiraº Data ³  03/05/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AFA_ENCARG				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFAENCARG()
Local nPProdut  := 0
Local nPValEnc  := 0
Local nPCustd   := 0
Local nPCusPrd	  := 0
Local nPCusImp  := 0
Local nPHrProd  := 0
Local nPHrImpr  := 0
Local nPPadSal  := 0
Local nCusCProd := 0
Local nRet      := 0
Local nCusto    := 0
Local nEncargo  := GetEncProj(IIf(!Empty(AF8->AF8_PROJET),AF8->AF8_PROJET,PadR(M->AF8_PROJET,TamSX3("AF8_PROJET")[1])), IIf(!Empty(AF9->AF9_TAREFA),AF9->AF9_TAREFA,PadR(M->AF9_TAREFA,TamSX3("AF9_TAREFA")[1])))
Local nSalBas   := AF8->AF8_SALBAS
Local cOrgao	:= ""

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") <> "U") .And. (Type("aCols") <> "U")
	nPRecurs := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECURS"})
	nPProdut := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})
	nPValEnc := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_VALENC"})
	nPCustd  := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSTD"})
	nPCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSPRD"})
	nPCusImp := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSIMP"})
	nPHrProd := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_HRPROD"})
	nPHrImpr := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_HRIMPR"})
	nPPadSal := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PADSAL"})
	
	If nPValEnc > 0 .And. nPPadSal > 0
		If nPRecurs > 0 .And. !Empty(aCols[n,nPRecurs])
			AE8->(dbSetOrder(1))
			AE8->(MsSeek(xFilial("AE8") + aCols[n,nPRecurs]))
			cOrgao	:= AE8->AE8_GRORGA
		Else
			// verifica se o produto e uma MAO DE OBRA
			SB1->(dbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1") + aCols[n,nPProdut]))
			cOrgao	:= SB1->B1_GRORGAO
		EndIf
		
		// verifica se o produto e uma MAO DE OBRA
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + aCols[n,nPProdut]))
		If (cOrgao == "B") //Mao de Obra
			
			// calcula o custo atraves dos coeficientes de producao
			nCusCProd:= (aCols[n,nPCusPrd] * aCols[n,nPHrProd]) + (aCols[n,nPCusImp] * aCols[n,nPHrImpr])
			nCusto   := IIf(Type("ParamIxb[1]") == "U", IIf(nCusCProd == 0,aCols[n,nPCustd],nCusCProd), ParamIxb[1])
			
			// calcula o encargo social
			nRet:= nCusto * nEncargo / 100
			aCols[n,nPValEnc]:= nRet
			
			// atualiza o custo standard com os encargos
			aCols[n,nPCustd]:= nCusto + nRet
			
			// atualiza o coeficiente do padrao salarial
			aCols[n,nPPadSal]:= nCusto / nSalBas
		EndIf
	EndIf
Else
	If !Empty(AFA->AFA_RECURS)
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + AFA->AFA_RECURS))
		cOrgao	:= AE8->AE8_GRORGA
	Else
		
		// verifica se o produto e uma MAO DE OBRA
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + AFA->AFA_PRODUT))
		cOrgao	:= SB1->B1_GRORGAO
	EndIf
	If (cOrgao == "B") //Mao de Obra
		
		// calcula o custo standard e o valor do encargo
		nCusto:= (AFA->AFA_HRIMPR * AFA->AFA_CUSIMP) + (AFA->AFA_HRPROD * AFA->AFA_CUSPRD)
		nRet  := nCusto * nEncargo / 100
	EndIf
EndIf

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFBVALOR  º Autor ³Fabio Rogerio Pereiraº Data ³  28/06/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AFB_VALOR				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFBVALOR()
Local nPConsum:= 0
Local nPCusto := 0
Local nPDMT   := 0
Local nPValor := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aHeader") == "U") .Or. (Type("aCols") == "U")
	Return(0)
EndIf

nPConsum:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_CONSUM"})
nPCusto := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_CUSTO"})
nPDMT   := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_DMT"})
nPValor := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_VALOR"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o valor do transporte.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[n,nPValor]:= aCols[n,nPDMT] * aCols[n,nPCusto] * aCols[n,nPConsum]

Return(aCols[n,nPValor])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAF2CUSTOº Autor ³Fabio Rogerio Pereiraº Data ³  13/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AF2_CUSTO				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF2CUSTO()


Return 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF2Calc  ³ Autor ³                        ³ Data ³   /  /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAF2Calc()

Local nx,i
Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaAF2  := AF2->(GetArea())
Local aAreaAF1  := AF1->(GetArea())
Local nQuantAF3	:= 0
Local nRet		:= 0
Local nTotEq	:= 0
Local nQTot		:= 0
Local nQEQ		:= 0
Local nDias		:= 0
Local aCusto
Local nCalcMO	:= 0
Local nProduc	:= 0
Local nPosFilho	:= 0
Local nDe		:= 0
Local nAte		:= 0
Local nNumEq    := 0
Local cRec		:= ""
Local cRecSec	:= ""
Local nDecAF3QT := TamSX3("AF3_QUANT")[2]
Local aRetCus	:= {}
Local nCalcQT	:= .F.
Local lCalcMO	:= ExistBlock("CALCMO")
Local nFolder	:= oFolder:nOption
Local aSavCols	:= aClone(aCols)
Local aSavHeader:= aClone(aHeader)
Local nPublicN		:= N
Local ny			:= 0
Local cTrunca       := 0
Local lChgRec	:= .F.
Local lChgProd := .F.
Local lRecalcAll	:= .T.
Local nDecCst	:= TamSX3("AF2_CUSTO")[2]
Local nPercBDI  := 0
Local nQtdTmp	:=	0
//Verifica se houve alteracao nos recursos
If nFolder != 4
	N			:= aSavN[4]
EndIf

If nLinAF2Rec == Nil .Or. n != nLinAF2Rec
	lChgRec := .T.
	nLinAF2Rec := n
EndIf

N			:= nPublicN
//Verifica se houve alteracao nos produtos
If nFolder != 1
	N		:= aSavN[1]
EndIf

If nLinAF2Cst == Nil .Or. n != nLinAF2Cst
	lChgProd := .T.
	nLinAF2Cst := n
EndIf

If !lChgProd .And. !lChgRec
	lRecalcAll := .T.
EndIf

dbSelectArea("AF1")
dbSetOrder(1)
MsSeek(xFilial("AF1") + M->AF2_ORCAME)
If AF1->(FieldPos("AF1_TRUNCA")) > 0
	cTrunca:=AF1->AF1_TRUNCA
Else
	cTrunca:="1"
EndIf



If lChgProd .Or. lRecalcAll
	
	If nFolder != 1
		aCols		:= aColsSV[1]
		aHeader		:= aHeaderSV[1]
		N			:= aSavN[1]
	EndIf
	
	If lRecalcAll
		nDe := 1
		nAte := Len(aCols)
	Else
		nDe := nLinAF2Cst
		nAte := nLinAF2Cst
	EndIf
	
	SB1->(dbSetOrder(1))
	
	If Type("SB1->B1_GRORGAO")  != 'U'
	
		For nx := nDe to nAte
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona o arquivo de produtos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(MsSeek(xFilial("SB1")+aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})]))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recalcula a quantidade de acordo com a producao nominal do equipamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case SB1->B1_GRORGAO $ "AB"
					If SuperGetMv("MV_CCTFIX",.F.,"1") == "1"
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUC"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF2_TIPO,;
						SB1->B1_GRORGAO,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})],;
						,;
						M->AF2_PRODUC}),nDecAF3QT)
					Else
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF2_TIPO,;
						SB1->B1_GRORGAO,,;
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUC"})],;
						M->AF2_PRODUC}),nDecAF3QT)
					EndIf
				Case SB1->B1_GRORGAO == "F" .And. SB1->B1_CALCTRP $ "23"
					nQuantAF3 := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT" })]
					CalcTrans2(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_DMTX"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TCDM"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CSTUNI"})],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CAPM3" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_VELO"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TPERC" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TPTOT" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MT"    })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PHM3"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })],;
					(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MT"    })]*;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CSTUNI"})]),;
					@nQuantAF3,;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_EMPOLA"})] )
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT" })] := NoRound(nQuantAF3,nDecAF3QT)
			EndCase
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula as quantidades totais do item .                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"  })] := PmsAF3Quant(M->AF2_ORCAME,M->AF2_TAREFA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUT"})],M->AF2_QUANT,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})],M->AF2_HDURAC,,"")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o valor total do item                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CUSIT"  })] := xMoeda(PmsTrunca(cTrunca,(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"  })])*(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CUSTD"  })]),nDecCst,M->AF2_QUANT),(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MOEDA"  })]),1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula a quantidade total de equipamento.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case SB1->B1_GRORGAO == "B" .And. lCalcMO
					Execblock("CALCMO",.F.,.F.,{nx})
				Case SB1->B1_GRORGAO$"AB" .And. M->AF2_TIPO == "2"
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"})]/M->AF2_HDURAC
					nTotEq := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })]
					If INT(nTotEq) > 0
						If MOD(nTotEq, INT(nTotEq)) > 0
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := INT(nTotEq)+1
						EndIf
					Else
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := 1
					EndIf
				Case SB1->B1_GRORGAO == "F" .And. SB1->B1_CALCTRP $ "23"
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })]	:= CalcTrans2(	aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_DMTX"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TCDM"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CSTUNI"})],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CAPM3" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_VELO"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TPERC" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_TPTOT" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MT"    })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PHM3"  })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })],;
					(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MT"    })]*;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CSTUNI"})]),;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT" })],;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_EMPOLA"})] )
				OtherWise
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := 0
			EndCase
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o item possui recurso secundario                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cRec    := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})] + aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_ITEM"})]
			nProduc := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUC"})]
			nNumEq  := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_NUMEQ" })]
			If M->AF2_TRTSEC == "1" .And. !Empty(SB1->B1_RECSEC) .And. aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_GRORGA"})] $ "AF"
				nPosFilho := aScan(aCols,{|x| x[aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_RECPAI"})]==cRec})
				If nPosFilho <= 0
					cRecSec	:= SB1->B1_RECSEC
					SB1->(dbSetOrder(1))
					SB1->(dbSeek(xFilial("SB1")+cRecSec))
					
					AADD(aCols,Array(Len(aHeader)+1))
					
					For ny := 1 to Len(aHeader)
						If Trim(aHeader[ny][2]) == "AF3_ITEM"
							aCols[Len(aCols)][ny]  := StrZero(Len(aCols),2)
						ElseIf Trim(aHeader[ny][2]) == "AF3_PRODUT"
							aCols[Len(aCols)][ny]  := cRecSec
						ElseIf Trim(aHeader[ny][2]) == "AF3_TIPO"
							aCols[Len(aCols)][ny]  := SB1->B1_TIPO
						ElseIf Trim(aHeader[ny][2]) == "AF3_DESCRI"
							aCols[Len(aCols)][ny]  := SB1->B1_DESC
						ElseIf Trim(aHeader[ny][2]) == "AF3_UM"
							aCols[Len(aCols)][ny]  := SB1->B1_UM
						ElseIf Trim(aHeader[ny][2]) == "AF3_QUANT"
							aCols[Len(aCols)][ny]  := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF2_TIPO,SB1->B1_GRORGAO,nNumEq,,M->AF2_PRODUC}),nDecAF3QT)
						ElseIf Trim(aHeader[ny][2]) == "AF3_CUSTD"
							aCols[Len(aCols)][ny]  := SB1->B1_CUSTD
						ElseIf Trim(aHeader[ny][2]) == "AF3_SEGUM"
							aCols[Len(aCols)][ny]  := SB1->B1_SEGUM
						ElseIf Trim(aHeader[ny][2]) == "AF3_MOEDA"
							aCols[Len(aCols)][ny]  := Val(SB1->B1_MCUSTD)
						ElseIf Trim(aHeader[ny][2]) == "AF3_SIMBMO"
							aCols[Len(aCols)][ny]  := SuperGetMv("MV_SIMB"+Alltrim(Str(M->AF3_MOEDA,2,0)))
						ElseIf Trim(aHeader[ny][2]) == "AFA_TIPO"
							aCols[Len(aCols)][ny]  := SB1->B1_TIPO
							//				ElseIf Trim(aHeader[ny][2]) == "AFA_DATPRF"
							//					aCols[Len(aCols)][ny]  := M->AF9_START
						ElseIf Trim(aHeader[ny][2]) == "AF3_ACUMUL"
							aCols[Len(aCols)][ny]  := "3"
						ElseIf Trim(aHeader[ny][2]) == "AF3_HRPROD"
							aCols[Len(aCols)][ny]  := 1
						ElseIf Trim(aHeader[ny][2]) == "AF3_CUSPRD"
							aCols[Len(aCols)][ny]  := SB1->B1_CUSTD
						ElseIf Trim(aHeader[ny][2]) == "AF3_GRORGA"
							aCols[Len(aCols)][ny]  := SB1->B1_GRORGAO
							//ElseIf Trim(aHeader[ny][2]) == "AFA_NUMEQ"
							//	aCols[Len(aCols)][ny]  := nNumEq
						ElseIf Trim(aHeader[ny][2]) == "AF3_AQUISI"
							aCols[Len(aCols)][ny]  := SB1->B1_AQUISI
						ElseIf Trim(aHeader[ny][2]) == "AF3_COEFMA"
							aCols[Len(aCols)][ny]  := SB1->B1_COEFMAN
						ElseIf Trim(aHeader[ny][2]) == "AF3_COMBUS"
							aCols[Len(aCols)][ny]  := SB1->B1_COMBUST
						ElseIf Trim(aHeader[ny][2]) == "AF3_HORANO"
							aCols[Len(aCols)][ny]  := SB1->B1_HORANO
						ElseIf Trim(aHeader[ny][2]) == "AF3_JUROS"
							aCols[Len(aCols)][ny]  := SB1->B1_JUROS
						ElseIf Trim(aHeader[ny][2]) == "AF3_MANUT"
							aCols[Len(aCols)][ny]  := SB1->B1_MANUT
						ElseIf Trim(aHeader[ny][2]) == "AF3_MATERI"
							aCols[Len(aCols)][ny]  := SB1->B1_MATERI
						ElseIf Trim(aHeader[ny][2]) == "AF3_MDO"
							aCols[Len(aCols)][ny]  := SB1->B1_MDO
						ElseIf Trim(aHeader[ny][2]) == "AF3_POTENC"
							aCols[Len(aCols)][ny]  := SB1->B1_POTENC
						ElseIf Trim(aHeader[ny][2]) == "AF3_RESIDU"
							aCols[Len(aCols)][ny]  := SB1->B1_RESIDUO
						ElseIf Trim(aHeader[ny][2]) == "AF3_VIDAUT"
							aCols[Len(aCols)][ny]  := SB1->B1_VIDAUT
						ElseIf Trim(aHeader[ny][2]) == "AF3_VALCOM"
							aCols[Len(aCols)][ny]  := SB1->B1_VALCOMB
						ElseIf Trim(aHeader[ny][2]) == "AF3_PRODUC"
							aCols[Len(aCols)][ny]  := nProduc    //SB1->B1_PRODUC
						ElseIf Trim(aHeader[ny][2]) == "AF3_RECPAI"
							aCols[Len(aCols)][ny]  := cRec
						ElseIf (aHeader[ny][10] != "V")
							aCols[Len(aCols)][ny] := CriaVar(aHeader[ny][2])
						EndIf
						aCols[Len(aCols)][Len(aHeader)+1] := .F.
					Next ny
				Else
					aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUC"})] := nProduc
					If aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_GRORGA"})] == "B" .And. ExistBlock("CALCMO")
						Execblock("CALCMO",.F.,.F.,{nPosFilho})
					Else
						nQEq  := INT(aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_QUANT"})])+1
						nQTot := (M->AF2_HDURAC + (SuperGetMv("MV_DSR")-20)*8) * nQEq
						aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_QTOT"  })] := nQTot
						aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_NUMEQ" })] := nQEq
					EndIf
				EndIf
			EndIf
		Next
	
	EndIf
	
	oGD[1]:oBrowse:Refresh()
	
	If nFolder != 1
		aColsSV[1]	:= aClone(aCols)
		aHeaderSV[1]:= aClone(aHeader)
		aSavN[1]	:= n
		aCols		:= aClone(aSavCols)
		aHeader		:= aClone(aSavHeader)
		N			:= nPublicN
	EndIf
EndIf

//RECURSOS
If lChgRec .Or. lRecalcAll
	aSavCols	:= aClone(aCols)
	aSavHeader	:= aClone(aHeader)
	nPublicN		:= N
	
	If nFolder != 4
		aCols		:= aColsSV[4]
		aHeader		:= aHeaderSV[4]
		N			:= aSavN[4]
	EndIf
	
	If nLinAF2Rec == Nil .Or. n != nLinAF2Rec
		nLinAF2Rec := n
		nDe := nLinAF2Rec
		nAte := nLinAF2Rec
	Else
		nDe := 1
		nAte := Len(aCols)
	EndIf
	
	AE8->(dbSetOrder(1))
	             
	If Type("AE8->AE8_GRORGA")  != 'U'	
	
		For nx := nDe to nAte
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona o arquivo de recursos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AE8->(MsSeek(xFilial("AE8")+aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_RECURS"})]))
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recalcula a quantidade de acordo com a producao nominal do equipamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case AE8->AE8_GRORGA $ "AB"
					If SuperGetMv("MV_CCTFIX",.F.,"1") == "1"
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUC"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF2_TIPO,;
						AE8->AE8_GRORGA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})],;
						,;
						M->AF2_PRODUC}),nDecAF3QT)
					Else
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF2_TIPO,;
						AE8->AE8_GRORGA,,;
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUC"})],;
						M->AF2_PRODUC}),nDecAF3QT)
					EndIf
					
			EndCase
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula as quantidades totais do item .                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"  })] := PmsAF3Quant(M->AF2_ORCAME,M->AF2_TAREFA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_PRODUT"})],M->AF2_QUANT,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QUANT"})],M->AF2_HDURAC,,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_RECURS"})])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o valor total do item                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CUSIT"  })] := xMoeda(PmsTrunca(cTrunca,(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"  })])*(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_CUSTD"  })]),nDecCst,M->AF2_QUANT),(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_MOEDA"  })]),1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula a quantidade total de equipamento.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case AE8->AE8_GRORGA == "B" .And. lCalcMO
					Execblock("CALCMO",.F.,.F.,{nx})
				Case AE8->AE8_GRORGA$"AB" .And. M->AF2_TIPO == "2"
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_QTOT"})]/M->AF2_HDURAC
					nTotEq := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })]
					If INT(nTotEq) > 0
						If MOD(nTotEq, INT(nTotEq)) > 0
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := INT(nTotEq)+1
						EndIf
					Else
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := 1
					EndIf
				OtherWise
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AF3_NUMEQ" })] := 0
			EndCase
		Next nx
	
	EndIf
	
	oGD[4]:oBrowse:Refresh()
	
	If nFolder != 4
		aColsSV[4]		:= aClone(aCols)
		aHeaderSV[4]	:= aClone(aHeader)
		aSavN[4]		:= N
		aCols		:= aClone(aSavCols)
		aHeader		:= aClone(aSavHeader)
		N			:= nPublicN
	EndIf
EndIf

If lChgProd .Or. lChgRec .Or. lRecalcAll
	
	nPercBDI        := If(M->AF2_BDI<>0,M->AF2_BDI,PmsGetBDIPad('AF2',M->AF2_ORCAME,,M->AF2_EDTPAI,iIf(AF2->(fieldpos('AF2_UTIBDI'))>0,M->AF2_UTIBDI,"1")))/100
	nPercBDI        := NoRound(nPercBDI,TamSX3("AF2_BDI")[2])
	
	//
	// MV_CCTBDIU:
	//
	// 1 - utiliza o cálculo padrão de BDI
	//
	// 2 - utiliza a soma dos BDIs dos produtos, recursos e despesas alocadas
	//     na tarefa
	
	If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
		//Se a quantidade for diferente de um, calcula o unitario como se o total da tarefa fosse uma unidade,
		//para evitar a perda de centados com a DIVISAO pela quantidade
		nQtdTmp			:=	M->AF2_QUANT
		M->AF2_QUANT	:=	1
		aRetCus			:= PmsAF2CusTrf(nFolder)
		
		M->AF2_UNIT		:= PmsTrunca(cTrunca,aRetCus[1],TamSX3("AF2_UNIT")[2])
		M->AF2_QUANT	:=	nQtdTmp
		
		M->AF2_CUSTO  :=	M->AF2_UNIT	* M->AF2_QUANT
		M->AF2_CUSTO2 :=	M->AF2_UNIT	* M->AF2_QUANT
		M->AF2_CUSTO3 :=	M->AF2_UNIT	* M->AF2_QUANT
		M->AF2_CUSTO4 :=	M->AF2_UNIT	* M->AF2_QUANT
		M->AF2_CUSTO5 :=	M->AF2_UNIT	* M->AF2_QUANT
		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			M->AF2_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF2_UNIT * nPercBdi ),TamSX3("AF2_VALBDI")[2]), 0 ) * M->AF2_QUANT
			M->AF2_TOTAL  := PmsTrunca(cTrunca,M->AF2_CUSTO + M->AF2_VALBDI,TamSX3("AF2_TOTAL")[2])
			M->AF2_UNIBDI := PmsTrunca(cTrunca,(aRetCus[1] * (1+nPercBdi) ),TamSX3("AF2_UNIBDI")[2])
		Else
			M->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF2ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF2_VALBDI")[2])
			M->AF2_TOTAL  := PmsTrunca(cTrunca, PmsAF2Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF2_TOTAL")[2])
			M->AF2_UNIBDI := PmsTrunca(cTrunca, M->AF2_TOTAL / M->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])
		EndIf
		
		
	Else
		aRetCus			:= PmsAF2CusTrf(nFolder)
		M->AF2_CUSTO	:= aRetCus[1]
		M->AF2_CUSTO2	:= aRetCus[2]
		M->AF2_CUSTO3	:= aRetCus[3]
		M->AF2_CUSTO4	:= aRetCus[4]
		M->AF2_CUSTO5	:= aRetCus[5]
		
		If Type("AE8->AE8_GRORGA")  != 'U'	
			M->AF2_UNIT   := PmsTrunca(cTrunca,M->AF2_CUSTO / M->AF2_QUANT,TamSX3("AF2_UNIT")[2])
		EndIf
		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			If Type("AF2->AF2_VALBDI")  != 'U'				
				M->AF2_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF2_CUSTO * nPercBDI ),TamSX3("AF2_VALBDI")[2]), 0 )
			EndIf					
			If Type("AF2->AF2_TOTAL")  != 'U'				
				M->AF2_TOTAL  := PmsTrunca(cTrunca,M->AF2_CUSTO + M->AF2_VALBDI,TamSX3("AF2_TOTAL")[2])
			EndIf	
			If Type("AF2->AF2_UNIBDI")  != 'U'				
				M->AF2_UNIBDI := PmsTrunca(cTrunca,(M->AF2_CUSTO + M->AF2_VALBDI) / M->AF2_QUANT,TamSX3("AF2_UNIBDI")[2])
			EndIf	
		Else
			If Type("AF2->AF2_VALBDI")  != 'U'				
				M->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF2ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF2_VALBDI")[2])
			EndIf									        
			If Type("AF2->AF2_TOTAL")  != 'U'				
				M->AF2_TOTAL	:= PmsTrunca(cTrunca, PmsAF2Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF2_TOTAL")[2])
			EndIf									        
			If Type("AF2->AF2_UNIBDI")  != 'U'							
				M->AF2_UNIBDI := PmsTrunca(cTrunca, M->AF2_TOTAL / M->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])
			EndIf		
		EndIf
		
	Endif
	
	oEnch:Refresh()
EndIf

RestArea(aAreaAF1)
RestArea(aAreaSB1)
RestArea(aAreaAF2)
RestArea(aArea)
Return(aRetCus[1])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF3Quant ³ Autor ³Fabio Rogerio Pereira   ³ Data ³ 31/07/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo da quantidade dos produtos do template		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAF3QUANT()
Local nRet     := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1") //Indica se utiliza o custo pela quantidade unitaria ou total
Local nProduc  := 0
Local cTpQuant  := IIf(Type("M->AF2_TPQUAN" ) == "U",AF2->AF2_TPQUAN  ,M->AF2_TPQUAN)
Local cTipo    := IIf(Type("M->AF2_TIPO")   == "U",AF2->AF2_TIPO  ,M->AF2_TIPO)
Local cTpPrdE  := IIf(Type("M->AF2_TPPRDE")   == "U",AF2->AF2_TPPRDE  ,M->AF2_TPPRDE)
//Local cOrcame  := IIf(Type("ParamIxb[1]")   == "U",AF3->AF3_ORCAME,ParamIxb[1])
//Local cTarefa  := IIf(Type("ParamIxb[2]")   == "U",AF3->AF3_TAREFA,ParamIxb[2])
Local cProduto := IIf(Type("ParamIxb[3]")   == "U",AF3->AF3_PRODUT,ParamIxb[3])
Local nQuantTsk:= IIf(Type("ParamIxb[4]")   == "U",AF2->AF2_QUANT ,ParamIxb[4])
Local nQuantPrd:= IIf(Type("ParamIxb[5]")   == "U",AF3->AF3_QUANT ,ParamIxb[5])
Local nDuracTsk:= IIf(Type("ParamIxb[6]")   == "U",AF2->AF2_HDURAC,ParamIxb[6])
Local lCompos  := IIf(Type("ParamIxb[7]")   == "U",.F.            ,ParamIxb[7])
Local cRecurso := IIf(Type("ParamIxb[8]")   == "U",If(AF3->(FieldPos("AF3_RECURS")>0),AF3->AF3_RECURS,"")             ,ParamIxb[8])
Local lProduc := iIf( Type("ParamIxb[9]")   == "U" ,.T. ,ParamIxb[9] )

Local cOrgao	:= ""

If ! HasTemplate("CCT")
	Return nRet
EndIf

ChkTemplate("CCT")

If lProduc
	nProduc  := IIf(Type("M->AF2_PRODUC") == "U",AF2->AF2_PRODUC,M->AF2_PRODUC)
Else
	nProduc  := 1
EndIf

If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	//nRet:= nQuantPrd
	//nRet:= IIf(cPmsCust == "2",nQuantPrd,nQuantTsk * nQuantPrd)
	nRet:= nQuantTsk * nQuantPrd
	
Else
	If !Empty(cRecurso)
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + cRecurso))
		cOrgao := AE8->AE8_GRORGA
	Else
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + cProduto))
		cOrgao := SB1->B1_GRORGAO
	EndIf
	
	If (cOrgao $ PmsTPPrdE(cTpPrdE) ) .And. (cTipo != "1") //Equipamento ou Mao de Obra e Tipo Producao por Equipe
		If (cPmsCust == "1")
			nRet:= (nQuantPrd/nProduc)
		Else
			nRet:= (nQuantPrd * nQuantTsk / nProduc)
		EndIf
	ElseIf cOrgao == "X" .AND. SB1->B1_UM == "HR" //Trata quando eh caminhao basculante proprio
		nRet:= IIf(cPmsCust == "1",nQuantPrd,nDuracTsk * nQuantPrd)
	ElseIf Empty(cRecurso) .And. (cOrgao $ "F") .And. SB1->B1_CALCTRP == "2"
		If (cPmsCust == "1")
			nRet:= (nQuantPrd/nProduc)
		Else
			nRet:= (nQuantPrd * nQuantTsk / nProduc)
		EndIf
	Else // Considera um material, inclusive se for em branco o grupo orgao
		If ("E" $ PmsTPPrdE(cTpPrdE)) .And. (cTipo != "1")
			nRet:=iIf(cPmsCust == "1" ,(nQuantPrd/nProduc) ,(nQuantPrd*nQuantTsk/nProduc))
		Else
			nRet:= IIf(cPmsCust == "1" ,nQuantPrd ,nQuantTsk*nQuantPrd)
		EndIf
	EndIf
EndIf

If ExistBlock("CCTQTAF3")
	nRet := ExecBlock("CCTQTAF3",.F.,.F.,ParamIXB)
EndIf

Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAF9CUSTOº Autor ³Fabio Rogerio Pereiraº Data ³  13/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para a validacao do campo AF9_QUANT				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF9CUSTO()
Local nCusto := IIf(Type("AF9_CUSTO") == "U",0,M->AF9_CUSTO)

Return nCusto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF9Calc  ³ Autor ³                        ³ Data ³   /  /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAF9Calc()
Local nRet := 0
Local nFolder := IIf(Type("ParamIxb[1]") == "U",oFolder:nOption,ParamIxb[1])

	If AF8ComAJT(M->AF9_PROJET) 
		nRet := CCTCuCalc(nFolder)
	Else
		nRet := CCTTskCalc(nFolder)
	EndIf

Return(nRet)

Static Function CCTCuCalc(nFolder)
Local nPercBDI          := 0
Local nQtdTmp			:= 0
Local aRetCus			:= {}
Local cTrunca := ""	         

	DbSelectArea("AF8")
	DbSetOrder(1)
	If FieldPos("AF8_TRUNCA") > 0
		If (MSseek(xFilial("AF8")+M->AF9_PROJET))
			cTrunca:=AF8->AF8_TRUNCA
		EndIf
	Else
		cTrunca:="1"
	EndIf

	nPercBDI := If(M->AF9_BDI<>0,M->AF9_BDI,PmsGetBDIPad('AFC',M->AF9_PROJET,M->AF9_REVISA,M->AF9_EDTPAI))/100
	
	//
	// MV_CCTBDIU:
	//
	// 1 - utiliza o cálculo padrão de BDI
	//
	// 2 - utiliza a soma dos BDIs dos produtos, recursos e despesas alocadas
	//     na tarefa
	
	If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
		//Se a quantidade for diferente de um, calcula o unitario como se o total da tarefa fosse uma unidade,
		//para evitar a perda de centados com a DIVISAO pela quantidade
		nQtdTmp			:=	M->AF9_QUANT
		M->AF9_QUANT	:=	1
		aRetCus			:= PmsAF9CusTrf(nFolder,M->AF9_PROJET)
		M->AF9_UNIT		:= PmsTrunca(cTrunca,aRetCus[1],TamSX3("AF9_UNIT")[2])
		M->AF9_QUANT	:=	nQtdTmp
		M->AF9_CUSTO  :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO2 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO3 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO4 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO5 :=	M->AF9_UNIT	* M->AF9_QUANT

		// Calcula o valor da ferramenta para os insumos do grupo orgao B
		nCusFerr		:= PmaFerram( 3 )
		M->AF9_VALFER	:= nCusFerr
/*
		M->AF9_CUSTO	+= nCusFerr
		M->AF9_UNIT		+= nCusFerr
	
		If M->AF9_TXMO2 > 0
			M->AF9_CUSTO2	+= xMoeda( nCusFerr, 1, 2, DDATABASE, TamSX3("AF9_CUSTO2")[2] )
		EndIf
		
		If M->AF9_TXMO3 > 0
			M->AF9_CUSTO3	+= xMoeda( nCusFerr, 1, 3, DDATABASE, TamSX3("AF9_CUSTO3")[2] )
		EndIf
		
		If M->AF9_TXMO4 > 0
			M->AF9_CUSTO4	+= xMoeda( nCusFerr, 1, 4, DDATABASE, TamSX3("AF9_CUSTO4")[2] )
		EndIf
		
		If M->AF9_TXMO5 > 0
			M->AF9_CUSTO5	+= xMoeda( nCusFerr, 1, 5, DDATABASE, TamSX3("AF9_CUSTO5")[2] )
		EndIf
*/
		// BDI
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			M->AF9_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF9_UNIT * nPercBdi ),TamSX3("AF9_VALBDI")[2]), 0 )
			M->AF9_TOTAL  := PmsTrunca(cTrunca,M->AF9_CUSTO + M->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI := PmsTrunca(cTrunca,(aRetCus[1] * (1+nPercBdi) ),TamSX3("AF9_UNIBDI")[2])
		Else
			M->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF9ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_VALBDI")[2])
			M->AF9_TOTAL	:= PmsTrunca(cTrunca, PmsAF9Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca, M->AF9_TOTAL / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		EndIf
	Else
		aRetCus			:= PmsAF9CusTrf(nFolder,M->AF9_PROJET)
		M->AF9_CUSTO	:= aRetCus[1]
		M->AF9_CUSTO2	:= aRetCus[2]
		M->AF9_CUSTO3	:= aRetCus[3]
		M->AF9_CUSTO4	:= aRetCus[4]
		M->AF9_CUSTO5	:= aRetCus[5]
		M->AF9_UNIT		:= PmsTrunca(cTrunca,M->AF9_CUSTO / M->AF9_QUANT,TamSX3("AF9_UNIT")[2])

		// Calcula o valor da ferramenta para os insumos do grupo orgao B
		nCusFerr		:= PmaFerram( 3 )
		M->AF9_VALFER	:= nCusFerr
/*
		M->AF9_CUSTO	+= nCusFerr
		M->AF9_UNIT		+= nCusFerr
		aRetCus[1]		+= nCusFerr
		
		If M->AF9_TXMO2 > 0
			M->AF9_CUSTO2	+= xMoeda( nCusFerr, 1, 2, DDATABASE, TamSX3("AF9_CUSTO2")[2] )
		EndIf
		
		If M->AF9_TXMO3 > 0
			M->AF9_CUSTO3	+= xMoeda( nCusFerr, 1, 3, DDATABASE, TamSX3("AF9_CUSTO3")[2] )
		EndIf
		
		If M->AF9_TXMO4 > 0
			M->AF9_CUSTO4	+= xMoeda( nCusFerr, 1, 4, DDATABASE, TamSX3("AF9_CUSTO4")[2] )
		EndIf
		
		If M->AF9_TXMO5 > 0
			M->AF9_CUSTO5	+= xMoeda( nCusFerr, 1, 5, DDATABASE, TamSX3("AF9_CUSTO5")[2] )
		EndIf
*/
		// BDI		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			M->AF9_VALBDI	:= iIf( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF9_CUSTO * nPercBDI ),TamSX3("AF9_VALBDI")[2]), 0 )
			M->AF9_TOTAL	:= PmsTrunca(cTrunca,M->AF9_CUSTO + M->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca,(M->AF9_CUSTO + M->AF9_VALBDI) / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		Else
			M->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF9ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_VALBDI")[2])
			M->AF9_TOTAL	:= PmsTrunca(cTrunca, PmsAF9Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca, M->AF9_TOTAL / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		EndIf
	Endif

	If Type("oEnch")="O"
		oEnch:Refresh()
	EndIf

Return(aRetCus[1])

Static Function CCTTskCalc(nFolder)
Local nx,i
Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaAF9	:= AF9->(GetArea())
Local aAreaAF8	:= AF8->(GetArea())
Local nRet		:= 0
Local nTotEq	:= 0
Local nQTot		:= 0
Local nQEQ		:= 0
Local nDias		:= 0
Local nHRIMPR   := 0
Local nCUSIMP   := 0
Local nCUSPRD   := 0
Local nHRPROD   := 0     
Local nCustPrIm := 0
Local nCalcMO	:= 0
Local nProduc	:= 0
Local nPosFilho	:= 0
Local nDe		:= 0
Local nAte		:= 0
Local nNumEq    := 0
Local cRec		:= ""
Local cRecSec	:= ""
Local nDecAFAQT := TamSX3("AFA_QUANT")[2]
Local aRetCus	:= {}
Local nCalcQT	:= .F.
Local nQuantAFA := 0
Local lCalcMO	:= ExistBlock("CALCMO")
Local nSavN		:= n
Local aSavCols	:= aClone(aCols)
Local aSavHeader:= aClone(aHeader)
Local nPublicN		:= N
Local ny			:= 0
Local lChgRec	:= .F.
Local lChgProd := .F.
Local lRecalcAll	:= .T.
Local aTX2M		:= {0,0,0,0,0}
Local cTrunca
Local nPercBDI  := 0
Local nQtdTmp	:=	0
Local nEncargo  := 0
DEFAULT nFolder	:= oFolder:nOption

//Verifica se houve alteracao nos recursos
If nFolder != 5
	N			:= aSavN[5]
EndIf

If nLinAF9Rec == Nil .Or. n != nLinAF9Rec
	lChgRec := .T.
	nLinAF9Rec := n
EndIf

N			:= nPublicN
//Verifica se houve alteracao nos produtos
If nFolder != 1
	N		:= aSavN[1]
EndIf

If nLinAF9Cst == Nil .Or. n != nLinAF9Cst
	lChgProd := .T.
	nLinAF9Cst := n
EndIf

If !lChgProd .And. !lChgRec
	lRecalcAll := .T.
EndIf

If lChgProd .Or. lRecalcAll
	dbSelectArea("AF9")
	If FieldPos("AF9_TXMO2") > 0
		aTX2M[1]:=1
		aTX2M[2]:=M->AF9_TXMO2
		aTX2M[3]:=M->AF9_TXMO3
		aTX2M[4]:=M->AF9_TXMO4
		aTX2M[5]:=M->AF9_TXMO5
	Else
		aTX2M[1]:=1
		aTX2M[2]:=0
		aTX2M[3]:=0
		aTX2M[4]:=0
		aTX2M[5]:=0
	EndIf
	
	DbSelectArea("AF8")
	If FieldPos("AF8_TRUNCA") > 0
		DbSetOrder(1)
		If (MSseek(XFILIAL("AF8")+M->AF9_PROJET))
			cTrunca:=AF8->AF8_TRUNCA
		EndIf
	Else
		cTrunca:="1"
	EndIf
	
	
	If nFolder != 1
		aCols		:= aClone(aColsSV[1])
		aHeader		:= aClone(aHeaderSV[1])
		N			:= aSavN[1]
	EndIf
	
	If lRecalcAll
		nDe := 1
		nAte := Len(aCols)
	Else
		nDe := nLinAF9Cst
		nAte := nLinAF9Cst
	EndIf
	
	
	SB1->(dbSetOrder(1))
	
	For nx := nDe to nAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona o arquivo de produtos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(MsSeek(xFilial("SB1")+aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})]))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalcula a quantidade de acordo com a producao nominal do equipamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SB1->B1_GRORGAO $ "AB" .And. !Empty(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})])
				If SuperGetMv("MV_CCTFIX",.F.,"1") == "1"
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,;
					SB1->B1_GRORGAO,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],;
					,;
					M->AF9_PRODUC}),nDecAFAQT)
				Else
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,;
					SB1->B1_GRORGAO,,;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})],;
					M->AF9_PRODUC}),nDecAFAQT)
				EndIf
			Case SB1->B1_GRORGAO == "F" .And. SB1->B1_CALCTRP $ "23"
				nQuantAFA := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT" })]
				CalcTransp(	aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_DMTX"  })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TCDM"  })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CSTUNI"})],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CAPM3" })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_VELO"  })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TPERC" })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TPTOT" })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MT"    })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PHM3"  })],;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })],;
							(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MT"    })]*;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CSTUNI"})]),;
							@nQuantAFA,;
							aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_EMPOLA"})] )
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT" })] := NoRound(nQuantAFA,nDecAFAQT)
		EndCase
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula as quantidades totais do item.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"  })]	:= PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUT"})],M->AF9_QUANT,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],M->AF9_HDURAC,,"")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor total do item                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSIT"  })] := PmsConvCus(( aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSTD"  })] * aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"  })]),aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MOEDA"  })],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,{0,0,0,0,0},aTX2M,cTrunca,M->AF9_QUANT)[1]
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a quantidade total de equipamento.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SB1->B1_GRORGAO == "B" .And. lCalcMO
				Execblock("CALCMO",.F.,.F.,{nx})
			Case SB1->B1_GRORGAO$"AB" .And. M->AF9_TIPO == "2"
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"})]/M->AF9_HDURAC
				nTotEq := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })]
				If INT(nTotEq) > 0
					If MOD(nTotEq, INT(nTotEq)) > 0
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := INT(nTotEq)+1
					EndIf
				Else
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := 1
				EndIf
			Case SB1->B1_GRORGAO == "F" .And. SB1->B1_CALCTRP $ "23"
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })]	:= CalcTransp(	aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_DMTX"  })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TCDM"  })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CSTUNI"})],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CAPM3" })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_VELO"  })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TPERC" })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_TPTOT" })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MT"    })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PHM3"  })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })],;
				(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MT"    })]*;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CSTUNI"})]),;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT" })],;
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_EMPOLA"})] )
			OtherWise
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := 0
		EndCase
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o item possui recurso secundario                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1")+aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})]))
		cRec    := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})] + aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_ITEM"})]
		nProduc := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUC"})]
		nNumEq  := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_NUMEQ" })]
		If M->AF9_TRTSEC == "1" .And. !Empty(SB1->B1_RECSEC) .And. aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_GRORGA"})] $ "AF"
			nPosFilho := aScan(aCols,{|x| x[aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECPAI"})]==cRec})
			If nPosFilho <= 0
				cRecSec	:= SB1->B1_RECSEC
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+cRecSec))
				
				AADD(aCols,Array(Len(aHeader)+1))
				
				For ny := 1 to Len(aHeader)
					If Trim(aHeader[ny][2]) == "AFA_ITEM"
						aCols[Len(aCols)][ny]  := StrZero(Len(aCols),2)
					ElseIf Trim(aHeader[ny][2]) == "AFA_PRODUT"
						aCols[Len(aCols)][ny]  := cRecSec
					ElseIf Trim(aHeader[ny][2]) == "AFA_TIPO"
						aCols[Len(aCols)][ny]  := SB1->B1_TIPO
					ElseIf Trim(aHeader[ny][2]) == "AFA_DESCRI"
						aCols[Len(aCols)][ny]  := SB1->B1_DESC
					ElseIf Trim(aHeader[ny][2]) == "AFA_UM"
						aCols[Len(aCols)][ny]  := SB1->B1_UM
					ElseIf Trim(aHeader[ny][2]) == "AFA_QUANT"
						aCols[Len(aCols)][ny]  := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,SB1->B1_GRORGAO,nNumEq,,M->AF9_PRODUC}),nDecAFAQT)
					ElseIf Trim(aHeader[ny][2]) == "AFA_CUSTD"
						aCols[Len(aCols)][ny]  := SB1->B1_CUSTD
					ElseIf Trim(aHeader[ny][2]) == "AFA_SEGUM"
						aCols[Len(aCols)][ny]  := SB1->B1_SEGUM
					ElseIf Trim(aHeader[ny][2]) == "AFA_MOEDA"
						aCols[Len(aCols)][ny]  := Val(SB1->B1_MCUSTD)
					ElseIf Trim(aHeader[ny][2]) == "AFA_SIMBMO"
						aCols[Len(aCols)][ny]  := SuperGetMv("MV_SIMB"+Alltrim(Str(M->AFA_MOEDA,2,0)))
					ElseIf Trim(aHeader[ny][2]) == "AFA_TIPO"
						aCols[Len(aCols)][ny]  := SB1->B1_TIPO
					ElseIf Trim(aHeader[ny][2]) == "AFA_DATPRF"
						aCols[Len(aCols)][ny]  := M->AF9_START
					ElseIf Trim(aHeader[ny][2]) == "AFA_ACUMUL"
						aCols[Len(aCols)][ny]  := "3"
					ElseIf Trim(aHeader[ny][2]) == "AFA_HRPROD"
						aCols[Len(aCols)][ny]  := 1
					ElseIf Trim(aHeader[ny][2]) == "AFA_CUSPRD"
						aCols[Len(aCols)][ny]  := SB1->B1_CUSTD
					ElseIf Trim(aHeader[ny][2]) == "AFA_GRORGA"
						aCols[Len(aCols)][ny]  := SB1->B1_GRORGAO
						//ElseIf Trim(aHeader[ny][2]) == "AFA_NUMEQ"
						//	aCols[Len(aCols)][ny]  := nNumEq
					ElseIf Trim(aHeader[ny][2]) == "AFA_AQUISI"
						aCols[Len(aCols)][ny]  := SB1->B1_AQUISI
					ElseIf Trim(aHeader[ny][2]) == "AFA_COEFMA"
						aCols[Len(aCols)][ny]  := SB1->B1_COEFMAN
					ElseIf Trim(aHeader[ny][2]) == "AFA_COMBUS"
						aCols[Len(aCols)][ny]  := SB1->B1_COMBUST
					ElseIf Trim(aHeader[ny][2]) == "AFA_HORANO"
						aCols[Len(aCols)][ny]  := SB1->B1_HORANO
					ElseIf Trim(aHeader[ny][2]) == "AFA_JUROS"
						aCols[Len(aCols)][ny]  := SB1->B1_JUROS
					ElseIf Trim(aHeader[ny][2]) == "AFA_MANUT"
						aCols[Len(aCols)][ny]  := SB1->B1_MANUT
					ElseIf Trim(aHeader[ny][2]) == "AFA_MATERI"
						aCols[Len(aCols)][ny]  := SB1->B1_MATERI
					ElseIf Trim(aHeader[ny][2]) == "AFA_MDO"
						aCols[Len(aCols)][ny]  := SB1->B1_MDO
					ElseIf Trim(aHeader[ny][2]) == "AFA_POTENC"
						aCols[Len(aCols)][ny]  := SB1->B1_POTENC
					ElseIf Trim(aHeader[ny][2]) == "AFA_RESIDU"
						aCols[Len(aCols)][ny]  := SB1->B1_RESIDUO
					ElseIf Trim(aHeader[ny][2]) == "AFA_VIDAUT"
						aCols[Len(aCols)][ny]  := SB1->B1_VIDAUT
					ElseIf Trim(aHeader[ny][2]) == "AFA_VALCOM"
						aCols[Len(aCols)][ny]  := SB1->B1_VALCOMB
					ElseIf Trim(aHeader[ny][2]) == "AFA_PRODUC"
						aCols[Len(aCols)][ny]  := nProduc    //SB1->B1_PRODUC
					ElseIf Trim(aHeader[ny][2]) == "AFA_RECPAI"
						aCols[Len(aCols)][ny]  := cRec
					ElseIf (aHeader[ny][10] != "V")
						aCols[Len(aCols)][ny] := CriaVar(aHeader[ny][2])
					EndIf
					aCols[Len(aCols)][Len(aHeader)+1] := .F.
				Next ny
				
				nPosFilho := aScan(aCols,{|x| x[aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECPAI"})]==cRec})
				aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})] := nProduc
				If aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_GRORGA"})] == "B" .And. ExistBlock("CALCMO")
					Execblock("CALCMO",.F.,.F.,{nPosFilho})
				Else
					nQEq  := INT(aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QUANT"})])+1
					nQTot := (M->AF9_HDURAC + (SuperGetMv("MV_DSR")-20)*8) * nQEq
					aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QTOT"  })] := nQTot
					aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_NUMEQ" })] := nQEq
				EndIf
				
			Else
				aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})] := nProduc
				If aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_GRORGA"})] == "B" .And. ExistBlock("CALCMO")
					Execblock("CALCMO",.F.,.F.,{nPosFilho})
				Else
					nQEq  := INT(aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QUANT"})])+1
					nQTot := (M->AF9_HDURAC + (SuperGetMv("MV_DSR")-20)*8) * nQEq
					aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QTOT"  })] := nQTot
					aCols[nPosFilho][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_NUMEQ" })] := nQEq
				EndIf
			EndIf
		EndIf
	Next
	oGD[1]:oBrowse:Refresh()
	
	If nFolder != 1
		aColsSV[1]	:= aClone(aCols)
		aHeaderSV[1]:= aClone(aHeader)
		aSavN[1]	:= n
		aCols		:= aClone(aSavCols)
		aHeader		:= aClone(aSavHeader)
		N			:= nPublicN
	EndIf
EndIf

//RECURSOS

If lChgRec .Or. lRecalcAll
	
	aSavCols	:= aClone(aCols)
	aSavHeader:= aClone(aHeader)
	nPublicN		:= N
	
	If nFolder != 5
		aCols		:= aColsSV[5]
		aHeader		:= aHeaderSV[5]
		N			:= aSavN[5]
	EndIf
	
	If lRecalcAll
		nDe := 1
		nAte := Len(aCols)
	Else
		nDe := nLinAF9Rec
		nAte := nLinAF9Rec
	EndIf
	
	
	AE8->(dbSetOrder(1))
	
	For nx := nDe to nAte
		
		AE8->(MsSeek(xFilial("AE8")+aCols[nx][aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECURS"})]))
		
		// recalcula a quantidade de acordo com a producao nominal do equipamento
		Do Case
			Case AE8->AE8_GRORGA $ "AB" .And. !Empty(aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})])
				If SuperGetMv("MV_CCTFIX",.F.,"1") == "1"
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,;
					AE8->AE8_GRORGA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],;
					,;
					M->AF9_PRODUC}),nDecAFAQT)
				Else
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})] := NoRound(ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,;
					AE8->AE8_GRORGA,,;
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUC"})],;
					M->AF9_PRODUC}),nDecAFAQT)
				EndIf
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_ALOC"})] := (PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUT"})],M->AF9_QUANT,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],M->AF9_HDURAC,,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_RECURS"})])/PmsHrsItvl(M->AF9_START,M->AF9_HORAI,M->AF9_FINISH,M->AF9_HORAF,If(!Empty(AE8->AE8_CALEND),AE8->AE8_CALEND,M->AF9_CALEND)))*100
		EndCase
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula as quantidades totais do item.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"  })]	:= PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUT"})],M->AF9_QUANT,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],M->AF9_HDURAC,,aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_RECURS"})])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor total do item                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSIT"  })] := PmsConvCus(( aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSTD"  })] * aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"  })]),aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_MOEDA"  })],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,{0,0,0,0,0},aTX2M,cTrunca,M->AF9_QUANT)[1]
		
		If AE8->AE8_GRORGA == "B"   

			nHRIMPR := aScan(aHeader,{|x| AllTrim(x[2])=="AFA_HRIMPR"})
			nCUSIMP := aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSIMP"})
			nCUSPRD := aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSPRD"})
			nHRPROD := aScan(aHeader,{|x| AllTrim(x[2])=="AFA_HRPROD"})
			
			nCustPrIm := (aCols[nx][nHRIMPR] * aCols[nx][nCUSIMP]) + (aCols[nx][nHRPROD] * aCols[nx][nCUSPRD])
			
			nEncargo:= (nCustPrIm * GetEncProj(M->AF9_PROJET, M->AF9_TAREFA) / 100)
	
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_VALENC"})] := nEncargo
			aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_CUSTD"})]  := nCustPrIm + nEncargo

		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a quantidade total de equipamento.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case AE8->AE8_GRORGA == "B" .And. lCalcMO
				Execblock("CALCMO",.F.,.F.,{nx})
			Case AE8->AE8_GRORGA$"AB" .And. M->AF9_TIPO == "2"
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QTOT"})]/M->AF9_HDURAC
				nTotEq := aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })]
				If INT(nTotEq) > 0
					If MOD(nTotEq, INT(nTotEq)) > 0
						aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := INT(nTotEq)+1
					EndIf
				Else
					aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := 1
				EndIf
			OtherWise
				aCols[nx][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_NUMEQ" })] := 0
		EndCase
	Next nx
	oGD[5]:oBrowse:Refresh()
	
	If nFolder != 5
		aColsSV[5]	:= aClone(aCols)
		aHeaderSV[5]:= aClone(aHeader)
		aSavN[5]	:= n
		aCols		:= aClone(aSavCols)
		aHeader		:= aClone(aSavHeader)
		N			:= nPublicN
	EndIf
EndIf

If lChgProd .Or. lChgRec .Or. lRecalcAll
	
	nPercBDI        := If(M->AF9_BDI<>0,M->AF9_BDI,PmsGetBDIPad('AFC',M->AF9_PROJET,M->AF9_REVISA,M->AF9_EDTPAI))/100
	
	//
	// MV_CCTBDIU:
	//
	// 1 - utiliza o cálculo padrão de BDI
	//
	// 2 - utiliza a soma dos BDIs dos produtos, recursos e despesas alocadas
	//     na tarefa
	
	If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
		//Se a quantidade for diferente de um, calcula o unitario como se o total da tarefa fosse uma unidade,
		//para evitar a perda de centados com a DIVISAO pela quantidade
		nQtdTmp			:=	M->AF9_QUANT
		M->AF9_QUANT	:=	1
		aRetCus			:= PmsAF9CusTrf(nFolder,M->AF9_PROJET)
		M->AF9_UNIT		:= PmsTrunca(cTrunca,aRetCus[1],TamSX3("AF9_UNIT")[2])
		M->AF9_QUANT	:=	nQtdTmp
		M->AF9_CUSTO  :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO2 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO3 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO4 :=	M->AF9_UNIT	* M->AF9_QUANT
		M->AF9_CUSTO5 :=	M->AF9_UNIT	* M->AF9_QUANT
		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			M->AF9_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF9_UNIT * nPercBdi ),TamSX3("AF9_VALBDI")[2]), 0 )
			M->AF9_TOTAL  := PmsTrunca(cTrunca,M->AF9_CUSTO + M->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI := PmsTrunca(cTrunca,(aRetCus[1] * (1+nPercBdi) ),TamSX3("AF9_UNIBDI")[2])
		Else
			M->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF9ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_VALBDI")[2])
			M->AF9_TOTAL	:= PmsTrunca(cTrunca, PmsAF9Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca, M->AF9_TOTAL / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		EndIf
		
		
	Else
		aRetCus			:= PmsAF9CusTrf(nFolder,M->AF9_PROJET)
		M->AF9_CUSTO	:= aRetCus[1]
		M->AF9_CUSTO2	:= aRetCus[2]
		M->AF9_CUSTO3	:= aRetCus[3]
		M->AF9_CUSTO4	:= aRetCus[4]
		M->AF9_CUSTO5	:= aRetCus[5]
		M->AF9_UNIT		:= PmsTrunca(cTrunca,M->AF9_CUSTO / M->AF9_QUANT,TamSX3("AF9_UNIT")[2])
		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			M->AF9_VALBDI	:= iIf( nPercBDI # 0, PmsTrunca(cTrunca,(M->AF9_CUSTO * nPercBDI ),TamSX3("AF9_VALBDI")[2]), 0 )
			M->AF9_TOTAL	:= PmsTrunca(cTrunca,M->AF9_CUSTO + M->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca,(M->AF9_CUSTO + M->AF9_VALBDI) / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		Else
			M->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF9ValBdi(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_VALBDI")[2])
			M->AF9_TOTAL	:= PmsTrunca(cTrunca, PmsAF9Total(aHeaderSV, aColsSV, nPercBDI), TamSX3("AF9_TOTAL")[2])
			M->AF9_UNIBDI	:= PmsTrunca(cTrunca, M->AF9_TOTAL / M->AF9_QUANT,TamSX3("AF9_UNIBDI")[2])
		EndIf
		
		
	Endif
	oEnch:Refresh()
EndIf

RestArea(aAreaAF8)
RestArea(aAreaAF9)
RestArea(aAreaSB1)
RestArea(aArea)
Return(aRetCus[1])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF9HDURAC³ Autor ³ Fabio Rogerio Pereira ³ Data ³05-08-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da duracao da tarefa para comp. producao. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PMSA103                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAF9HDURAC()
Local nDuracao:= M->AF9_HDURAC
Local nChange := ParamIXB[1]

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir uma composicao e esta for por producao de equipe         ³
//³solicita ao usuario a confirmacao da alteracao da duracao da tarefa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->AF9_TIPO == "2"
	Do Case
		Case M->AF9_FIX == "1"
			Do Case
				Case nChange == 2 .Or. nChange == 1 //Producao Equipe // Quantidade
					nDuracao := M->AF9_QUANT / M->AF9_PRODUC
					M->AF9_HDURAC:= nDuracao
					Pms203DHRS()
				Case nChange == 3 // Duracao
					M->AF9_PRODUC := M->AF9_QUANT/M->AF9_HDURAC
			EndCase
		Case M->AF9_FIX == "2" // Fixar Duracao
			Do Case
				Case nChange == 1 // Alterou Quantidade
					M->AF9_PRODUC := M->AF9_QUANT/M->AF9_HDURAC
				Case nChange == 2  // Alterou a Producao Equipe
					M->AF9_QUANT := M->AF9_PRODUC*M->AF9_HDURAC
				Case nChange == 3 // Alterou Duracao
					M->AF9_PRODUC := M->AF9_QUANT/M->AF9_HDURAC
			EndCase
		Case M->AF9_FIX == "3" // Fixar Producao Equipe
			Do Case
				Case nChange == 1 // Quantidade
					nDuracao := M->AF9_QUANT / M->AF9_PRODUC
					M->AF9_HDURAC:= nDuracao
					Pms203DHRS()
				Case nChange == 3 .Or. nChange == 2 // Duracao
					M->AF9_QUANT := M->AF9_PRODUC*M->AF9_HDURAC
			EndCase
	EndCase
	M->AF9_PRODUN := M->AF9_PRODUC/M->AF9_QTDEQP
EndIf

oEnch:Refresh()
Return(nDuracao)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF2HDURAC³ Autor ³ Fabio Rogerio Pereira ³ Data ³05-08-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da duracao da tarefa no orcamento.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PMSA103                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAF2HDURAC()
Local nDuracao:= M->AF2_HDURAC
Local nChange := ParamIXB[1]

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir uma composicao e esta for por producao de equipe         ³
//³solicita ao usuario a confirmacao da alteracao da duracao da tarefa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->AF2_TIPO == "2"
	Do Case
		Case M->AF2_FIX == "1"
			Do Case
				Case nChange == 2 .Or. nChange == 1 //Producao Equipe // Quantidade
					nDuracao := M->AF2_QUANT / M->AF2_PRODUC
					M->AF2_HDURAC:= nDuracao
				Case nChange == 3 // Duracao
					M->AF2_PRODUC := M->AF2_QUANT/M->AF2_HDURAC
			EndCase
		Case M->AF2_FIX == "2" // Fixar Duracao
			Do Case
				Case nChange == 1 // Alterou Quantidade
					M->AF2_PRODUC := M->AF2_QUANT/M->AF2_HDURAC
				Case nChange == 2  // Alterou a Producao Equipe
					M->AF2_QUANT := M->AF2_PRODUC*M->AF2_HDURAC
				Case nChange == 3 // Alterou Duracao
					M->AF2_PRODUC := M->AF2_QUANT/M->AF2_HDURAC
			EndCase
		Case M->AF2_FIX == "3" // Fixar Producao Equipe
			Do Case
				Case nChange == 1 // Quantidade
					nDuracao := M->AF2_QUANT / M->AF2_PRODUC
					M->AF2_HDURAC:= nDuracao
				Case nChange == 3 .Or. nChange == 2 // Duracao
					M->AF2_QUANT := M->AF2_PRODUC*M->AF2_HDURAC
			EndCase
	EndCase
	M->AF2_PRODUN := M->AF2_PRODUC/M->AF2_QTDEQP
EndIf

oEnch:Refresh()
Return(nDuracao)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE1HDURAC³ Autor ³ Fabio Rogerio Pereira ³ Data ³05-08-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da duracao da composicao.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PMSA103                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAE1HDURAC()
Local nDuracao:= M->AE1_HDURAC
Local nChange := ParamIXB[1]

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir uma composicao e esta for por producao de equipe         ³
//³solicita ao usuario a confirmacao da alteracao da duracao da tarefa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->AE1_TIPO == "2"
	Do Case
		Case M->AE1_FIX == "1"
			Do Case
				Case nChange == 2 .Or. nChange == 1 //Producao Equipe // Quantidade
					nDuracao := M->AE1_QUANT / M->AE1_PRODUC
					M->AE1_HDURAC:= nDuracao
				Case nChange == 3 // Duracao
					M->AE1_PRODUC := M->AE1_QUANT/M->AE1_HDURAC
			EndCase
		Case M->AE1_FIX == "2" // Fixar Duracao
			Do Case
				Case nChange == 1 // Alterou Quantidade
					M->AE1_PRODUC := M->AE1_QUANT/M->AE1_HDURAC
				Case nChange == 2  // Alterou a Producao Equipe
					M->AE1_QUANT := M->AE1_PRODUC*M->AE1_HDURAC
				Case nChange == 3 // Alterou Duracao
					M->AE1_PRODUC := M->AE1_QUANT/M->AE1_HDURAC
			EndCase
		Case M->AE1_FIX == "3" // Fixar Producao Equipe
			Do Case
				Case nChange == 1 // Quantidade
					nDuracao := M->AE1_QUANT / M->AE1_PRODUC
					M->AE1_HDURAC:= nDuracao
				Case nChange == 3 .Or. nChange == 2 // Duracao
					M->AE1_QUANT := M->AE1_PRODUC*M->AE1_HDURAC
			EndCase
	EndCase
	M->AE1_PRODUN := M->AE1_PRODUC/M->AE1_QTDEQP
EndIf

oEnch:Refresh()
Return(nDuracao)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFAQuant ³ Autor ³Fabio Rogerio Pereira   ³ Data ³ 31/07/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo da quantidade dos produtos do template		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAFAQUANT()
Local aArea     := GetArea()
Local aAreaAF9	:= AF9->( GetArea() )
Local aAreaAJZ	:= AJZ->( GetArea() )
Local nRet     := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1") //Indica se utiliza o custo pela quantidade unitaria ou total
Local nProduc  := 0
Local cTpQuant  := IIf(Type("M->AF9_TPQUAN" ) == "U",AF9->AF9_TPQUAN  ,M->AF9_TPQUAN)
Local cTipo    := IIf(Type("M->AF9_TIPO" ) == "U",AF9->AF9_TIPO  ,M->AF9_TIPO)
//Local cProjeto := IIf(Type("ParamIxb[1]") == "U",AFA->AFA_PROJET,ParamIxb[1])
//Local cRevisa  := IIf(Type("ParamIxb[2]") == "U",AFA->AFA_REVISA,ParamIxb[2])
//Local cTarefa  := IIf(Type("ParamIxb[3]") == "U",AFA->AFA_TAREFA,ParamIxb[3])
Local cProduto := IIf(Type("ParamIxb[4]" ) == "U",AFA->AFA_PRODUT,ParamIxb[4])
Local nQuantTsk:= IIf(Type("ParamIxb[5]" ) == "U",AF9->AF9_QUANT ,ParamIxb[5])
Local nQuantPrd:= IIf(Type("ParamIxb[6]" ) == "U",AFA->AFA_QUANT ,ParamIxb[6])
Local nDuracTsk:= IIf(Type("ParamIxb[7]" ) == "U",AF9->AF9_HDURAC,ParamIxb[7])
Local lCompos  := IIf(Type("ParamIxb[8]" ) == "U",.F.,ParamIxb[8])
Local cRecurso := IIf(Type("ParamIxb[9]" ) == "U",AFA->AFA_RECURS,ParamIxb[9])
Local lProduc  := IIf(Type("ParamIxb[10]") == "U",.T.,ParamIxb[10] )
Local cTpPrdE  := IIf(Type("ParamIxb[11]") == "U", IIf(Type("M->AF9_TPPRDE")=="U",AF9->AF9_TPPRDE,M->AF9_TPPRDE) ,ParamIxb[11] )

Local cOrgao    := ""
Local cUnidMedi := ""
Local cCalcTran := SB1->B1_CALCTRP

If lProduc
	nProduc := IIf(Type("M->AF9_PRODUC") == "U",AF9->AF9_PRODUC,M->AF9_PRODUC)
Else
	nProduc := 1
EndIf
If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	//nRet:= nQuantPrd
	//nRet:= IIf(cPmsCust == "2",nQuantPrd,nQuantTsk * nQuantPrd)
	nRet:= nQuantTsk * nQuantPrd
	
Else
	If ! Empty(cRecurso)
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + cRecurso))
		cOrgao := AE8->AE8_GRORGA
	Else 
		If AF8ComAJT(AF9->AF9_PROJET)
			AJZ->(dbSetOrder(1))
			AJZ->(MsSeek(xFilial("AJZ") + cProduto))
			cOrgao    := AJZ->AJZ_GRORGA
			cUnidMedi := AJZ->AJZ_UM 
			cCalcTran := AJZ->AJZ_CALCTR
		Else			
			SB1->(dbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1") + cProduto))
			cOrgao    := SB1->B1_GRORGAO
			cUnidMedi := SB1->B1_UM
			cCalcTran := SB1->B1_CALCTRP			
		EndiF	
	EndIf
	
	If (cOrgao $ PmsTPPrdE(cTpPrdE) )  .And. (Empty(cTipo) .OR. cTipo != "1") //Equipamento ou Mao de Obra e Tipo Producao por Equipe
		nRet:=iIf(cPmsCust == "1" ,(nQuantPrd/nProduc) ,(nQuantPrd*nQuantTsk/nProduc))
	ElseIf cOrgao == "X" .AND. cUnidMedi == "HR" //Trata quando eh caminhao basculante proprio
		nRet:= IIf(cPmsCust == "1",nQuantPrd,nDuracTsk * nQuantPrd)
	ElseIf Empty(cRecurso) .And. (cOrgao $ "F") .And. cCalcTran == "2"
		If (cPmsCust == "1")
			nRet:= (nQuantPrd/nProduc)
		Else
			nRet:= (nQuantPrd * nQuantTsk / nProduc)
		EndIf
	Else // considera um material , inclusive se não foi informado grupo orgao
		If ("E" $ PmsTPPrdE(cTpPrdE) )  .And. (cTipo != "1") //Equipamento ou Mao de Obra e Tipo Producao por Equipe
			nRet:=iIf(cPmsCust == "1" ,(nQuantPrd/nProduc) ,(nQuantPrd*nQuantTsk/nProduc))
		Else
			nRet:= IIf(cPmsCust == "1" ,nQuantPrd ,nQuantTsk*nQuantPrd)
		EndIf
	EndIf
EndIf

If ExistBlock("CCTQTAFA")
	nRet := ExecBlock("CCTQTAFA",.F.,.F.,ParamIXB)
EndIf

RestArea( aAreaAF9 )
RestArea( aAreaAJZ )
RestArea( aArea )

Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTIAFAQuant³ Autor ³Edson Maricate          ³ Data ³ 04/05/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo da quantidade dos produtos do template		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTIAFAQUANT()
Local nRet     := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1") //Indica se utiliza o custo pela quantidade unitaria ou total

Local cTpQuant  := IIf(Type("M->AF9_TPQUAN" ) == "U",AF9->AF9_TPQUAN  ,M->AF9_TPQUAN)
Local nProduc  := IIf(Type("M->AF9_PRODUC") == "U",AF9->AF9_PRODUC,M->AF9_PRODUC)
Local cTipo    := IIf(Type("M->AF9_TIPO") == "U",AF9->AF9_TIPO  ,M->AF9_TIPO)
//Local cProjeto := IIf(Type("ParamIxb[1]") == "U",AFA->AFA_PROJET,ParamIxb[1])
//Local cRevisa  := IIf(Type("ParamIxb[2]") == "U",AFA->AFA_REVISA,ParamIxb[2])
//Local cTarefa  := IIf(Type("ParamIxb[3]") == "U",AFA->AFA_TAREFA,ParamIxb[3])
Local cProduto := IIf(Type("ParamIxb[4]") == "U",AFA->AFA_PRODUT,ParamIxb[4])
Local nQuantTsk:= IIf(Type("ParamIxb[5]") == "U",AF9->AF9_QUANT ,ParamIxb[5])
Local nQuantPrd:= IIf(Type("ParamIxb[6]") == "U",AFA->AFA_QTOT ,ParamIxb[6])
Local nDuracTsk:= IIf(Type("ParamIxb[7]") == "U",AF9->AF9_HDURAC,ParamIxb[7])
Local lCompos  := IIf(Type("ParamIxb[8]") == "U",.F.,ParamIxb[8])
Local cRecurso := IIf(Type("ParamIxb[9]") == "U",AFA->AFA_RECURS,ParamIxb[9])
Local cOrgao   := ""

If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	//	nRet:= nQuantPrd
	nRet:= nQuantTsk * nQuantPrd
Else
	If !Empty(cRecurso)
		AE8->(dbSetOrder(1))
		AE8->(MsSeek(xFilial("AE8") + cRecurso))
		cOrgao := AE8->AE8_GRORGA
	Else
		SB1->(dbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1") + cProduto))
		cOrgao := SB1->B1_GRORGAO
	EndIf
	
	If (cOrgao $ "AB") .And. (cTipo == "2") //Equipamento ou Mao de Obra e Tipo Producao por Equipe
		If (cPmsCust == "1")
			nRet:= (nQuantPrd*nProduc)
		Else
			nRet:= (nQuantPrd * nProduc) / nQuantTsk
		EndIf
	ElseIf Empty(cOrgao)
		nRet:= nQuantPrd
	ElseIf cOrgao == "X" .AND. SB1->B1_UM == "HR" //Trata quando eh caminhao basculante proprio
		nRet:= IIf(cPmsCust == "1",nQuantPrd, nQuantPrd/nDuracTsk)
	ElseIf Empty(cRecurso) .And. (cOrgao $ "F") .And. SB1->B1_CALCTRP == "2"
		If (cPmsCust == "1")
			nRet:= (nQuantPrd/nProduc)
		Else
			nRet:= (nQuantPrd * nProduc) / nQuantTsk
		EndIf
	Else
		nRet:= IIf(cPmsCust == "1",nQuantPrd,nQuantPrd/nQuantTsk)
	EndIf
EndIf

If ExistBlock("CCTIQTAFA")
	nRet := ExecBlock("CCTIQTAFA",.F.,.F.,ParamIXB)
EndIf

Return(NoRound(nRet,TamSX3("AFA_QUANT")[2]))

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE2UM  ³ Autor ³Fabio Rogerio Pereira  ³ Data ³26/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o custo de um produto em funcao do grupo de prod.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAE2UM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE2UM()
Local aArea		:=  GetArea()
Local cGrupo    := ""
Local cGrProdu   := ""
Local cGrOrgao  := ""
Local nPUM      := 0
Local nPProdut  := 0
Local nPCustd   := 0
Local nPCusPrd  := 0
Local nPQuant   := 0
Local nPerc     := 0
Local nValor    := 0
Local nLaco1    := 0
Local nLaco2    := 0
Local nTotGrp   := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	nPUM    := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_UM"})
	nPProdut:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_PRODUT"})
	nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSTD"})
	nPCusPrd:= aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSPRD"})
	nPQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_QUANT"})
	
	For nLaco1:= 1 To Len(aCols)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o item nao esta deletado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aCols[nLaco1,Len(aHeader)+1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a unidade de medida do produto e %.                   ³
			//³Se for verifica qual o percentual no cadastro de grupo de produto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (AllTrim(aCols[nLaco1,nPUM]) == "%")
				cGrupo  := Posicione("SB1",1,xFilial("SB1")+aCols[nLaco1,nPProdut],"B1_GRUPO")
				
				dbSelectArea("SBM")
				dbSetOrder(1)
				If MsSeek(xFilial("SBM") + cGrupo)
					nPerc   := SBM->BM_PERCENT
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica quais os itens do acols pertence ao grupo que sofrera correcao.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nLaco2:= 1 To Len(aCols)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se o item nao esta deletado.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !aCols[nLaco2,Len(aHeader)+1]
							cGrProdu  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRUPO"))
							cGrOrgao  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRORGAO"))
							If ((cGrProdu $ AllTrim(SBM->BM_GRPRODU)) .Or. Empty(SBM->BM_GRPRODU)) .And. (cGrOrgao $ AllTrim(SBM->BM_GRORGAO))
								nTotGrp+= aCols[nLaco2,nPCustd] * aCols[nLaco2,nPQuant]
							EndIf
						EndIf
					Next nLaco2
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o valor do produto em funcao do total do grupo.             ³
					//³Para a composicao (AE2) o custo standard e igual ao custo produtivo,³
					//³para as tarefas o custo standard e o total do produto.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nValor:= (nTotGrp * nPerc / 100)
					aCols[nLaco1,nPCustd] := nValor / nPerc
					aCols[nLaco1,nPCusPrd]:= nValor / nPerc
					aCols[nLaco1,nPQuant] := nPerc
				EndIf
			EndIf
		Endif
	Next nLaco1
EndIf

RestArea(aArea)
Return(aCols[n,nPUM])


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF3UM  ³ Autor ³Fabio Rogerio Pereira  ³ Data ³26/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o custo de um produto em funcao do grupo de prod.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAF3UM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF3UM()
Local aArea		:=  GetArea()
Local cGrupo    := ""
Local cGrProdu   := ""
Local cGrOrgao  := ""
Local nPUM      := 0
Local nPProdut  := 0
Local nPCustd   := 0
Local nPCusPrd  := 0
Local nPQuant   := 0
Local nPerc     := 0
Local nValor    := 0
Local nLaco1    := 0
Local nLaco2    := 0
Local nTotGrp   := 0
Local cUM       := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	nPUM    := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_UM"})
	nPProdut:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})
	nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSTD"})
	nPCusPrd:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSPRD"})
	nPQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_QUANT"})
	nPGrOrg := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_GRORGA"})
	
	If (nPUM > 0)     .And. (nPProdut > 0) .And. (nPCustd > 0) .And.;
		(nPCusPrd > 0) .And. (nPQuant > 0)  .And. (nPGrOrg > 0)
		For nLaco1:= 1 To Len(aCols)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o item nao esta deletado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCols[nLaco1,Len(aHeader)+1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a unidade de medida do produto e %.                   ³
				//³Se for verifica qual o percentual no cadastro de grupo de produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (AllTrim(aCols[nLaco1,nPUM]) == "%")
					cGrupo  := Posicione("SB1",1,xFilial("SB1")+aCols[nLaco1,nPProdut],"B1_GRUPO")
					
					dbSelectArea("SBM")
					dbSetOrder(1)
					If MsSeek(xFilial("SBM") + cGrupo)
						nPerc   := SBM->BM_PERCENT
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica quais os itens do acols pertence ao grupo que sofrera correcao.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nLaco2:= 1 To Len(aCols)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se o item nao esta deletado.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !aCols[nLaco2,Len(aHeader)+1]
								cGrProdu  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRUPO"))
								cGrOrgao  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRORGAO"))
								If ((cGrProdu $ AllTrim(SBM->BM_GRPRODU)) .Or. Empty(SBM->BM_GRPRODU)) .And. (cGrOrgao $ AllTrim(SBM->BM_GRORGAO))
									nTotGrp+= aCols[nLaco2,nPCustd] * aCols[nLaco2,nPQuant]
								EndIf
							EndIf
						Next nLaco2
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula o valor do produto em funcao do total do grupo.             ³
						//³Para as tarefas o custo standard e o total do produto.              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValor:= (nTotGrp * nPerc / 100)
						If aCols[nLaco1,nPGrOrg] <> "X" // Se o grupo de orgao for "X" nao refaz o calculo
							aCols[nLaco1,nPCustd] := nValor
							aCols[nLaco1,nPCusPrd]:= nValor / nPerc
							aCols[nLaco1,nPQuant] := nPerc
						EndIf
					EndIf
				EndIf
			Endif
		Next nLaco1
		
		cUM := aCols[n,nPUM]
	EndIf
EndIf

RestArea(aArea)
Return(cUM)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CCTEQUIP ³ Autor ³ Edson Maricate        ³ Data ³06/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo da quantidade/producao do equipm. na composicao    ³±±
±±³          ³ por equipe mecanica.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CCTEQUIP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTEQUIP()
Local nRet		:= 0
Local cTpTsk	:= ParamIXB[1]
Local cGrOrgao	:= ParamIXB[2]
Local nQuant	:= ParamIXB[3]
Local nPrdEqpm	:= ParamIXB[4]
Local nPrdTsk	:= ParamIXB[5]

If nQuant == Nil
	If ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT"}) > 0
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT"})]
	EndIf
	If ascan(aHeader,{|x| alltrim(x[2])=="AF3_QUANT"}) > 0
		
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_QUANT"})]
	EndIf
	If ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT"}) > 0
		
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT"})]
	EndIf
EndIf
// Caso o produto seja Caminhao Basculante, nao retorna valor algum ao campo AF3_QUANT
If (cGrOrgao == "F" .And. nPrdEqpm == Nil .And. SB1->B1_CALCTRP $ "23") .Or. ("_PRODUT"$ReadVar() .And. cGrOrgao == "F" .And. SB1->B1_CALCTRP $ "23")
	If ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT"}) > 0
		T_CCTAFATELA()
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT"})]
	EndIf
	If ascan(aHeader,{|x| alltrim(x[2])=="AF3_QUANT"}) > 0
		T_CCTAF3TELA()
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_QUANT"})]
	EndIf
	If ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT"}) > 0
		T_CCTAE2TELA()
		nRet := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT"})]
	EndIf
ElseIf cTpTsk == "2" .And. cGrOrgao$"AB"
	Do Case
		Case nQuant == Nil
			
			nRet := nPrdTsk/nPrdEqpm
		Case nPrdEqpm == Nil
			nRet := nPrdTsk/nQuant
	EndCase
EndIf

If ExistBlock("CCTEQUIP")
	nRet := ExecBlock("CCTEQUIP",.F.,.F.,ParamIXB)
EndIf

Return nRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFAUM  ³ Autor ³Fabio Rogerio Pereira  ³ Data ³26/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o custo de um produto em funcao do grupo de prod.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFAUM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFAUM()
Local aArea		:=  GetArea()
Local cGrupo    := ""
Local cGrProdu  := ""
Local cGrOrgao  := ""
Local cUM       := ""
Local nPUM      := 0
Local nPProdut  := 0
Local nPCustd   := 0
Local nPCusPrd  := 0
Local nPQuant   := 0
Local nPerc     := 0
Local nValor    := 0
Local nLaco1    := 0
Local nLaco2    := 0
Local nTotGrp   := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")


If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	nPUM		:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_UM"})
	nPProdut	:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})
	nPCustd		:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSTD"})
	nPCusPrd	:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSPRD"})
	nPQuant		:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QUANT"})
	nPGrOrg     := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_GRORGA"})
	
	If (nPUM > 0) .And. (nPProdut > 0) .And. (nPCustd > 0) .And. (nPCusPrd > 0) .And. (nPQuant > 0)
		
		For nLaco1:= 1 To Len(aCols)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o item nao esta deletado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCols[nLaco1,Len(aHeader)+1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a unidade de medida do produto e %.                   ³
				//³Se for verifica qual o percentual no cadastro de grupo de produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (AllTrim(aCols[nLaco1,nPUM]) == "%")
					cGrupo  := Posicione("SB1",1,xFilial("SB1")+aCols[nLaco1,nPProdut],"B1_GRUPO")
					
					dbSelectArea("SBM")
					dbSetOrder(1)
					If MsSeek(xFilial("SBM") + cGrupo)
						nPerc   := SBM->BM_PERCENT
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica quais os itens do acols pertence ao grupo que sofrera correcao.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nLaco2:= 1 To Len(aCols)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se o item nao esta deletado.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !aCols[nLaco2,Len(aHeader)+1]
								cGrProdu  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRUPO"))
								cGrOrgao  := AllTrim(Posicione("SB1",1,xFilial("SB1")+aCols[nLaco2,nPProdut],"B1_GRORGAO"))
								If ((cGrProdu $ AllTrim(SBM->BM_GRPRODU)) .Or. Empty(SBM->BM_GRPRODU)) .And. (cGrOrgao $ AllTrim(SBM->BM_GRORGAO))
									nTotGrp+= aCols[nLaco2,nPCustd] * aCols[nLaco2,nPQuant]
								EndIf
							EndIf
						Next nLaco2
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula o valor do produto em funcao do total do grupo.             ³
						//³Para as tarefas o custo standard e o total do produto.              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValor:= (nTotGrp * nPerc / 100)
						If aCols[nLaco1,nPGrOrg] <> "X" // Se o grupo de orgao for "X" nao refaz o calculo
							aCols[nLaco1,nPCustd] := nValor
							aCols[nLaco1,nPCusPrd]:= nValor / nPerc
							aCols[nLaco1,nPQuant] := nPerc
						EndIf
					EndIf
				EndIf
			Endif
		Next nLaco1
		
		cUM:= aCols[n,nPUM]
	EndIf
EndIf

RestArea(aArea)
Return(cUM)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFATELA³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta tela para digitacao das variaveis de caminhao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFACUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFATELA()

Local oDlg,oGrp1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9,oSay10,oGet11,oGet12,oGet15,oGet13,oGet14,oGet16,oGet17,oGet18,oGet19,oSBtn20,oSBtn21
Local _nOpcao := 0
Local nDMTX   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_DMTX"  })]
Local nTCDM   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TCDM"  })]
Local nCSTUNI := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_CUSTD"  })]
Local nCAPM3  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_CAPM3" })]
Local nVELO   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_VELO"  })]
Local nTPERC  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TPERC" })]
Local nTPTOT  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TPTOT" })]
Local nMT     := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_MT"    })]
Local nPHM3   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_PHM3"  })]
Local nQTDC   := 0
Local nCusTOT := 0
Local nQtdUni := 0
Local nEmpol  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_EMPOLA"  })]
Local cTitTela:= ""

Do Case
	Case SB1->B1_CALCTRP == "2" //Caminhao proprio
		cTitTela := "Variáveis para o cálculo de nro. de caminhoes - Caminhao proprio"
	Case SB1->B1_CALCTRP == "3" //Caminhao proprio
		cTitTela := "Variáveis para o cálculo de nro. de caminhoes - Caminhao de terceiros"
EndCase

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := cTitTela
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 690
oDlg:nHeight := 240
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oGrp1 := TGROUP():Create(oDlg)
oGrp1:cName := "oGrp1"
oGrp1:nLeft := 9
oGrp1:nTop := 13
oGrp1:nWidth := 663
oGrp1:nHeight := 184
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSay2 := TSAY():Create(oDlg)
oSay2:cName := "oSay2"
oSay2:cCaption := "DMT"
oSay2:nLeft := 23
oSay2:nTop := 33
oSay2:nWidth := 34
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oSay3 := TSAY():Create(oDlg)
oSay3:cName := "oSay3"
oSay3:cCaption := "Capacidade M3"
oSay3:nLeft := 204
oSay3:nTop := 33
oSay3:nWidth := 81
oSay3:nHeight := 17
oSay3:lShowHint := .F.
oSay3:lReadOnly := .F.
oSay3:Align := 0
oSay3:lVisibleControl := .T.
oSay3:lWordWrap := .F.
oSay3:lTransparent := .F.

oSay4 := TSAY():Create(oDlg)
oSay4:cName := "oSay4"
oSay4:cCaption := "Velocidade"
oSay4:nLeft := 204
oSay4:nTop := 58
oSay4:nWidth := 81
oSay4:nHeight := 17
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.

oSay5 := TSAY():Create(oDlg)
oSay5:cName := "oSay5"
oSay5:cCaption := "TCDM"
oSay5:nLeft := 23
oSay5:nTop := 58
oSay5:nWidth := 36
oSay5:nHeight := 17
oSay5:lShowHint := .F.
oSay5:lReadOnly := .F.
oSay5:Align := 0
oSay5:lVisibleControl := .T.
oSay5:lWordWrap := .F.
oSay5:lTransparent := .F.

oSay6 := TSAY():Create(oDlg)
oSay6:cName := "oSay6"
oSay6:cCaption := "Tp. Percurso"
oSay6:nLeft := 84
oSay6:nTop := 110
oSay6:nWidth := 81
oSay6:nHeight := 17
oSay6:lShowHint := .F.
oSay6:lReadOnly := .F.
oSay6:Align := 0
oSay6:lVisibleControl := .T.
oSay6:lWordWrap := .F.
oSay6:lTransparent := .F.

oSay7 := TSAY():Create(oDlg)
oSay7:cName := "oSay7"
oSay7:cCaption := "Tp. Total"
oSay7:nLeft := 84
oSay7:nTop := 135
oSay7:nWidth := 81
oSay7:nHeight := 17
oSay7:lShowHint := .F.
oSay7:lReadOnly := .F.
oSay7:Align := 0
oSay7:lVisibleControl := .T.
oSay7:lWordWrap := .F.
oSay7:lTransparent := .F.

oSay8 := TSAY():Create(oDlg)
oSay8:cName := "oSay8"
oSay8:cCaption := "PH M3/Km"
oSay8:nLeft := 340
oSay8:nTop := 110
oSay8:nWidth := 81
oSay8:nHeight := 18
oSay8:lShowHint := .F.
oSay8:lReadOnly := .F.
oSay8:Align := 0
oSay8:lVisibleControl := .T.
oSay8:lWordWrap := .F.
oSay8:lTransparent := .F.

oSay9 := TSAY():Create(oDlg)
oSay9:cName := "oSay9"
oSay9:cCaption := "MT"
oSay9:nLeft := 340
oSay9:nTop := 135
oSay9:nWidth := 36
oSay9:nHeight := 17
oSay9:lShowHint := .F.
oSay9:lReadOnly := .F.
oSay9:Align := 0
oSay9:lVisibleControl := .T.
oSay9:lWordWrap := .F.
oSay9:lTransparent := .F.

oSay10 := TSAY():Create(oDlg)
oSay10:cName := "oSay10"
oSay10:cCaption := "Empolamento"
oSay10:nLeft := 426
oSay10:nTop := 33
oSay10:nWidth := 81
oSay10:nHeight := 17
oSay10:lShowHint := .F.
oSay10:lReadOnly := .F.
oSay10:Align := 0
oSay10:lVisibleControl := .T.
oSay10:lWordWrap := .F.
oSay10:lTransparent := .F.

oGet11 := TGET():Create(oDlg)
oGet11:cName := "oGet11"
oGet11:nLeft := 59
oGet11:nTop := 33
oGet11:nWidth := 121
oGet11:nHeight := 21
oGet11:lShowHint := .F.
oGet11:lReadOnly := .F.
oGet11:Align := 0
oGet11:cVariable := "nDMTX"
oGet11:bSetGet := {|u| If(PCount()>0,nDMTX:=u,nDMTX) }
oGet11:lVisibleControl := .T.
oGet11:lPassword := .F.
oGet11:Picture := "@E 999,999,999.99"
oGet11:lHasButton := .F.
oGet11:bChange := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet12 := TGET():Create(oDlg)
oGet12:cName := "oGet12"
oGet12:nLeft := 59
oGet12:nTop := 58
oGet12:nWidth := 121
oGet12:nHeight := 21
oGet12:lShowHint := .F.
oGet12:lReadOnly := .F.
oGet12:Align := 0
oGet12:cVariable := "nTCDM"
oGet12:bSetGet := {|u| If(PCount()>0,nTCDM:=u,nTCDM) }
oGet12:lVisibleControl := .T.
oGet12:lPassword := .F.
oGet12:Picture := "@E 999,999,999.99"
oGet12:lHasButton := .F.
oGet12:bChange := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet13 := TGET():Create(oDlg)
oGet13:cName := "oGet13"
oGet13:nLeft := 286
oGet13:nTop := 33
oGet13:nWidth := 121
oGet13:nHeight := 21
oGet13:lShowHint := .F.
oGet13:lReadOnly := .F.
oGet13:Align := 0
oGet13:cVariable := "nCAPM3"
oGet13:bSetGet := {|u| If(PCount()>0,nCAPM3:=u,nCAPM3) }
oGet13:lVisibleControl := .T.
oGet13:lPassword := .F.
oGet13:Picture := "@E 999,999,999.99"
oGet13:lHasButton := .F.
oGet13:bChange := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet14 := TGET():Create(oDlg)
oGet14:cName := "oGet14"
oGet14:nLeft := 286
oGet14:nTop := 58
oGet14:nWidth := 121
oGet14:nHeight := 21
oGet14:lShowHint := .F.
oGet14:lReadOnly := .F.
oGet14:Align := 0
oGet14:cVariable := "nVELO"
oGet14:bSetGet := {|u| If(PCount()>0,nVELO:=u,nVELO) }
oGet14:lVisibleControl := .T.
oGet14:lPassword := .F.
oGet14:Picture := "@E 999,999,999.99"
oGet14:lHasButton := .F.
oGet14:bChange := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet15 := TGET():Create(oDlg)
oGet15:cName := "oGet15"
oGet15:nLeft := 501
oGet15:nTop := 33
oGet15:nWidth := 121
oGet15:nHeight := 21
oGet15:lShowHint := .F.
oGet15:lReadOnly := .F.
oGet15:Align := 0
oGet15:cVariable := "nEmpol"
oGet15:bSetGet := {|u| If(PCount()>0,nEmpol:=u,nEmpol) }
oGet15:lVisibleControl := .T.
oGet15:lPassword := .F.
oGet15:Picture := "@E 999,999.999999"
oGet15:lHasButton := .F.
oGet15:bChange := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet16 := TGET():Create(oDlg)
oGet16:cName := "oGet16"
oGet16:nLeft := 155
oGet16:nTop := 110
oGet16:nWidth := 121
oGet16:nHeight := 21
oGet16:lShowHint := .F.
oGet16:lReadOnly := .T.
oGet16:Align := 0
oGet16:cVariable := "nTPERC"
oGet16:bSetGet := {|u| If(PCount()>0,nTPERC:=u,nTPERC) }
oGet16:lVisibleControl := .T.
oGet16:lPassword := .F.
oGet16:Picture := "@E 999,999.99"
oGet16:lHasButton := .F.

oGet17 := TGET():Create(oDlg)
oGet17:cName := "oGet17"
oGet17:nLeft := 155
oGet17:nTop := 135
oGet17:nWidth := 121
oGet17:nHeight := 21
oGet17:lShowHint := .F.
oGet17:lReadOnly := .T.
oGet17:Align := 0
oGet17:cVariable := "nTPTOT"
oGet17:bSetGet := {|u| If(PCount()>0,nTPTOT:=u,nTPTOT) }
oGet17:lVisibleControl := .T.
oGet17:lPassword := .F.
oGet17:Picture := "@E 999,999.99"
oGet17:lHasButton := .F.

oGet18 := TGET():Create(oDlg)
oGet18:cName := "oGet18"
oGet18:nLeft := 404
oGet18:nTop := 110
oGet18:nWidth := 121
oGet18:nHeight := 21
oGet18:lShowHint := .F.
oGet18:lReadOnly := .T.
oGet18:Align := 0
oGet18:cVariable := "nPHM3"
oGet18:bSetGet := {|u| If(PCount()>0,nPHM3:=u,nPHM3) }
oGet18:lVisibleControl := .T.
oGet18:lPassword := .F.
oGet18:Picture := "@E 999,999,999.99"
oGet18:lHasButton := .F.

oGet19 := TGET():Create(oDlg)
oGet19:cName := "oGet19"
oGet19:nLeft := 404
oGet19:nTop := 135
oGet19:nWidth := 121
oGet19:nHeight := 21
oGet19:lShowHint := .F.
oGet19:lReadOnly := .T.
oGet19:Align := 0
oGet19:cVariable := "nMT"
oGet19:bSetGet := {|u| If(PCount()>0,nMT:=u,nMT) }
oGet19:lVisibleControl := .T.
oGet19:lPassword := .F.
oGet19:Picture := "@E 999,999,999.99"
oGet19:lHasButton := .F.

oSBtn20 := SBUTTON():Create(oDlg)
oSBtn20:cName := "oSBtn20"
oSBtn20:cCaption := "oSBtn20"
oSBtn20:cToolTip := "Confirmar gravacao"
oSBtn20:nLeft := 604
oSBtn20:nTop := 161
oSBtn20:nWidth := 52
oSBtn20:nHeight := 22
oSBtn20:lShowHint := .F.
oSBtn20:lReadOnly := .F.
oSBtn20:Align := 0
oSBtn20:lVisibleControl := .T.
oSBtn20:nType := 1
oSBtn20:bAction := {|| CalcTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol),GravaTransp(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oDlg:Activate()

If _nOpcao == 2  //Botao Atualiza Variaveis
	msg("Atualizacao")
	oDlg:Close()
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CalcTransp³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza as variaveis de nro de caminhoes basculantes.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFACUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CalcTransp(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,nHDurac,nQtTask,nProduc)

DEFAULT nHDurac := M->AF9_HDURAC
DEFAULT nQtTask	:= M->AF9_QUANT
DEFAULT nProduc	:= M->AF9_PRODUC

Do Case
	Case SB1->B1_CALCTRP == "2" //Caminhao proprio
		nTPERC := (60 * nDMTX * 2)/IIf(nVelo > 0, nVelo, 40) //Se o valor da velocidade estiver em branco, assumo o "padrão" de 40Km/h
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (nQtTask * nEmpol * nDMTX)
		nQTDC  := INT( (nMT/nPHM3)*nProduc/nQtTask )+1
		nQtdUni:= (nMT/nPHM3)*nProduc/nQtTask
		nCusTot:= nMT * nCSTUNI
		
	Case SB1->B1_CALCTRP == "3" //Terceiros
		nTPERC := (60 * nDMTX * 2)/IIf(nVelo > 0, nVelo, 40) //Se o valor da velocidade estiver em branco, assumo o "padrão" de 40Km/h
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (nQtTask * nEmpol * nDMTX)
		nQtdUni:= nMT / nQtTask
		nQTDC  := INT( (nMT/nPHM3)*nProduc/nQtTask )+1
		nCusTot:= nMT * nCSTUNI
EndCase

Return nQTDC

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CalcTrans2³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza as variaveis de nro de caminhoes basculantes.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFACUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CalcTrans2(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,nHDurac,nQtTask,nProduc)

DEFAULT nHDurac := M->AF2_HDURAC
DEFAULT nQtTask	:= M->AF2_QUANT
DEFAULT nProduc	:= M->AF2_PRODUC

Do Case
	Case SB1->B1_CALCTRP == "2" //Caminhao proprio
		nTPERC := (60 * nDMTX * 2)/40
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (nQtTask * nEmpol * nDMTX)
		nQTDC  := INT( (nMT/nPHM3)*nProduc/nQtTask )+1
		nQtdUni:= (nMT/nPHM3)*nProduc/nQtTask
		nCusTot:= nMT * nCSTUNI
		
	Case SB1->B1_CALCTRP == "3" //Terceiros
		nTPERC := (60 * nDMTX * 2)/40
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (nQtTask * nEmpol * nDMTX)
		nQtdUni:= nMT / nQtTask
		nQTDC  := INT( (nMT/nPHM3)*nProduc/nQtTask )+1
		nCusTot:= nMT * nCSTUNI
EndCase

Return nQTDC

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CalcTran3 ³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza as variaveis de nro de caminhoes basculantes.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFACUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CalcTrans3(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,nHDurac,nQtTask,nProduc)

DEFAULT nProduc	:= M->AE1_PRODUC

Do Case
	Case SB1->B1_CALCTRP == "2" //Caminhao proprio
		nTPERC := (60 * nDMTX * 2)/40
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (1 * nEmpol * nDMTX)
		nQTDC  := INT( (nMT/nPHM3)*nProduc/1 )+1
		nQtdUni:= (nMT/nPHM3)*nProduc/1
		nCusTot:= nMT * nCSTUNI
		
	Case SB1->B1_CALCTRP == "3" //Terceiros
		nTPERC := (60 * nDMTX * 2)/40
		nTPTOT := nTCDM + nTPERC
		nPHM3  := ((nCAPM3 * 60)/nTPTOT) * nDMTX
		nMT    := (1 * nEmpol * nDMTX)
		nQtdUni:= nMT / 1
		nQTDC  := INT( (nMT/nPHM3)*nProduc/1 )+1
		nCusTot:= nMT * nCSTUNI
EndCase

Return nQTDC

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTransp³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as variaveis em seus respectivos campos.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFACUSTD   										       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravaTransp(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,oDlg)

If nDMTX > 0 .and. nTCDM  > 0 .And.  nCAPM3 > 0 .and. nVELO > 0 .and. nTPERC  > 0;
	.and. nTPTOT > 0 .and. nMT     > 0 .and. nPHM3  > 0 .and. nQTDC > 0 .and. nCusTOT > 0;
	.and. nEmpol > 0
	
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_DMTX"  })]:= nDMTX
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TCDM"  })]:= nTCDM
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_CSTUNI"})]:= nCSTUNI
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_CAPM3" })]:= nCAPM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_VELO"  })]:= nVELO
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TPERC" })]:= nTPERC
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_TPTOT" })]:= nTPTOT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_PHM3"  })]:= nPHM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_CUSTD" })]:= nCSTUNI
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT" })]:= nQtdUni
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_MT"    })]:= nMT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_EMPOLA"})]:= nEmpol
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_NUMEQ" })]:= nQTDC
	
EndIf

oDlg:End()

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF3TELA³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta tela para digitacao das variaveis de caminhao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAF3CUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF3TELA()

Local oDlg,oGrp1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9,oSay10,oGet11,oGet12,oGet15,oGet13,oGet14,oGet16,oGet17,oGet18,oGet19,oSBtn20,oSBtn21
Local _nOpcao := 0
Local nDMTX   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_DMTX"  })]
Local nTCDM   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TCDM"  })]
Local nCSTUNI := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_CUSTD"  })]
Local nCAPM3  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_CAPM3" })]
Local nVELO   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_VELO"  })]
Local nTPERC  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TPERC" })]
Local nTPTOT  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TPTOT" })]
Local nMT     := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_MT"    })]
Local nPHM3   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_PHM3"  })]
Local nQTDC   := 0
Local nCusTOT := 0
Local nQtdUni := 0
Local nEmpol  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_EMPOLA"  })]
Local cTitTela:= ""

Do Case
	Case SB1->B1_UM == "HR"
		cTitTela := "Variáveis para o cálculo de nro. de caminhões - Caminhao proprio"
	Case SB1->B1_UM == "M3"
		cTitTela := "Variáveis para o cálculo de nro. de caminhões - Caminhao de terceiros"
EndCase

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := cTitTela
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 690
oDlg:nHeight := 240
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oGrp1 := TGROUP():Create(oDlg)
oGrp1:cName := "oGrp1"
oGrp1:nLeft := 9
oGrp1:nTop := 13
oGrp1:nWidth := 663
oGrp1:nHeight := 184
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSay2 := TSAY():Create(oDlg)
oSay2:cName := "oSay2"
oSay2:cCaption := "DMT"
oSay2:nLeft := 23
oSay2:nTop := 33
oSay2:nWidth := 34
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oSay3 := TSAY():Create(oDlg)
oSay3:cName := "oSay3"
oSay3:cCaption := "Capacidade M3"
oSay3:nLeft := 204
oSay3:nTop := 33
oSay3:nWidth := 81
oSay3:nHeight := 17
oSay3:lShowHint := .F.
oSay3:lReadOnly := .F.
oSay3:Align := 0
oSay3:lVisibleControl := .T.
oSay3:lWordWrap := .F.
oSay3:lTransparent := .F.

oSay4 := TSAY():Create(oDlg)
oSay4:cName := "oSay4"
oSay4:cCaption := "Velocidade"
oSay4:nLeft := 204
oSay4:nTop := 58
oSay4:nWidth := 81
oSay4:nHeight := 17
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.

oSay5 := TSAY():Create(oDlg)
oSay5:cName := "oSay5"
oSay5:cCaption := "TCDM"
oSay5:nLeft := 23
oSay5:nTop := 58
oSay5:nWidth := 36
oSay5:nHeight := 17
oSay5:lShowHint := .F.
oSay5:lReadOnly := .F.
oSay5:Align := 0
oSay5:lVisibleControl := .T.
oSay5:lWordWrap := .F.
oSay5:lTransparent := .F.

oSay6 := TSAY():Create(oDlg)
oSay6:cName := "oSay6"
oSay6:cCaption := "Tp. Percurso"
oSay6:nLeft := 84
oSay6:nTop := 110
oSay6:nWidth := 81
oSay6:nHeight := 17
oSay6:lShowHint := .F.
oSay6:lReadOnly := .F.
oSay6:Align := 0
oSay6:lVisibleControl := .T.
oSay6:lWordWrap := .F.
oSay6:lTransparent := .F.

oSay7 := TSAY():Create(oDlg)
oSay7:cName := "oSay7"
oSay7:cCaption := "Tp. Total"
oSay7:nLeft := 84
oSay7:nTop := 135
oSay7:nWidth := 81
oSay7:nHeight := 17
oSay7:lShowHint := .F.
oSay7:lReadOnly := .F.
oSay7:Align := 0
oSay7:lVisibleControl := .T.
oSay7:lWordWrap := .F.
oSay7:lTransparent := .F.

oSay8 := TSAY():Create(oDlg)
oSay8:cName := "oSay8"
oSay8:cCaption := "PH M3/Km"
oSay8:nLeft := 340
oSay8:nTop := 110
oSay8:nWidth := 81
oSay8:nHeight := 18
oSay8:lShowHint := .F.
oSay8:lReadOnly := .F.
oSay8:Align := 0
oSay8:lVisibleControl := .T.
oSay8:lWordWrap := .F.
oSay8:lTransparent := .F.

oSay9 := TSAY():Create(oDlg)
oSay9:cName := "oSay9"
oSay9:cCaption := "MT"
oSay9:nLeft := 340
oSay9:nTop := 135
oSay9:nWidth := 36
oSay9:nHeight := 17
oSay9:lShowHint := .F.
oSay9:lReadOnly := .F.
oSay9:Align := 0
oSay9:lVisibleControl := .T.
oSay9:lWordWrap := .F.
oSay9:lTransparent := .F.

oSay10 := TSAY():Create(oDlg)
oSay10:cName := "oSay10"
oSay10:cCaption := "Empolamento"
oSay10:nLeft := 426
oSay10:nTop := 33
oSay10:nWidth := 81
oSay10:nHeight := 17
oSay10:lShowHint := .F.
oSay10:lReadOnly := .F.
oSay10:Align := 0
oSay10:lVisibleControl := .T.
oSay10:lWordWrap := .F.
oSay10:lTransparent := .F.

oGet11 := TGET():Create(oDlg)
oGet11:cName := "oGet11"
oGet11:nLeft := 59
oGet11:nTop := 33
oGet11:nWidth := 121
oGet11:nHeight := 21
oGet11:lShowHint := .F.
oGet11:lReadOnly := .F.
oGet11:Align := 0
oGet11:cVariable := "nDMTX"
oGet11:bSetGet := {|u| If(PCount()>0,nDMTX:=u,nDMTX) }
oGet11:lVisibleControl := .T.
oGet11:lPassword := .F.
oGet11:Picture := "@E 999,999,999.99"
oGet11:lHasButton := .F.
oGet11:bChange := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet12 := TGET():Create(oDlg)
oGet12:cName := "oGet12"
oGet12:nLeft := 59
oGet12:nTop := 58
oGet12:nWidth := 121
oGet12:nHeight := 21
oGet12:lShowHint := .F.
oGet12:lReadOnly := .F.
oGet12:Align := 0
oGet12:cVariable := "nTCDM"
oGet12:bSetGet := {|u| If(PCount()>0,nTCDM:=u,nTCDM) }
oGet12:lVisibleControl := .T.
oGet12:lPassword := .F.
oGet12:Picture := "@E 999,999,999.99"
oGet12:lHasButton := .F.
oGet12:bChange := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet13 := TGET():Create(oDlg)
oGet13:cName := "oGet13"
oGet13:nLeft := 286
oGet13:nTop := 33
oGet13:nWidth := 121
oGet13:nHeight := 21
oGet13:lShowHint := .F.
oGet13:lReadOnly := .F.
oGet13:Align := 0
oGet13:cVariable := "nCAPM3"
oGet13:bSetGet := {|u| If(PCount()>0,nCAPM3:=u,nCAPM3) }
oGet13:lVisibleControl := .T.
oGet13:lPassword := .F.
oGet13:Picture := "@E 999,999,999.99"
oGet13:lHasButton := .F.
oGet13:bChange := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet14 := TGET():Create(oDlg)
oGet14:cName := "oGet14"
oGet14:nLeft := 286
oGet14:nTop := 58
oGet14:nWidth := 121
oGet14:nHeight := 21
oGet14:lShowHint := .F.
oGet14:lReadOnly := .F.
oGet14:Align := 0
oGet14:cVariable := "nVELO"
oGet14:bSetGet := {|u| If(PCount()>0,nVELO:=u,nVELO) }
oGet14:lVisibleControl := .T.
oGet14:lPassword := .F.
oGet14:Picture := "@E 999,999,999.99"
oGet14:lHasButton := .F.
oGet14:bChange := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet15 := TGET():Create(oDlg)
oGet15:cName := "oGet15"
oGet15:nLeft := 501
oGet15:nTop := 33
oGet15:nWidth := 121
oGet15:nHeight := 21
oGet15:lShowHint := .F.
oGet15:lReadOnly := .F.
oGet15:Align := 0
oGet15:cVariable := "nEmpol"
oGet15:bSetGet := {|u| If(PCount()>0,nEmpol:=u,nEmpol) }
oGet15:lVisibleControl := .T.
oGet15:lPassword := .F.
oGet15:Picture := "@E 999,999.999999"
oGet15:lHasButton := .F.
oGet15:bChange := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol) }

oGet16 := TGET():Create(oDlg)
oGet16:cName := "oGet16"
oGet16:nLeft := 155
oGet16:nTop := 110
oGet16:nWidth := 121
oGet16:nHeight := 21
oGet16:lShowHint := .F.
oGet16:lReadOnly := .T.
oGet16:Align := 0
oGet16:cVariable := "nTPERC"
oGet16:bSetGet := {|u| If(PCount()>0,nTPERC:=u,nTPERC) }
oGet16:lVisibleControl := .T.
oGet16:lPassword := .F.
oGet16:Picture := "@E 999,999.99"
oGet16:lHasButton := .F.

oGet17 := TGET():Create(oDlg)
oGet17:cName := "oGet17"
oGet17:nLeft := 155
oGet17:nTop := 135
oGet17:nWidth := 121
oGet17:nHeight := 21
oGet17:lShowHint := .F.
oGet17:lReadOnly := .T.
oGet17:Align := 0
oGet17:cVariable := "nTPTOT"
oGet17:bSetGet := {|u| If(PCount()>0,nTPTOT:=u,nTPTOT) }
oGet17:lVisibleControl := .T.
oGet17:lPassword := .F.
oGet17:Picture := "@E 999,999.99"
oGet17:lHasButton := .F.

oGet18 := TGET():Create(oDlg)
oGet18:cName := "oGet18"
oGet18:nLeft := 404
oGet18:nTop := 110
oGet18:nWidth := 121
oGet18:nHeight := 21
oGet18:lShowHint := .F.
oGet18:lReadOnly := .T.
oGet18:Align := 0
oGet18:cVariable := "nPHM3"
oGet18:bSetGet := {|u| If(PCount()>0,nPHM3:=u,nPHM3) }
oGet18:lVisibleControl := .T.
oGet18:lPassword := .F.
oGet18:Picture := "@E 999,999,999.99"
oGet18:lHasButton := .F.

oGet19 := TGET():Create(oDlg)
oGet19:cName := "oGet19"
oGet19:nLeft := 404
oGet19:nTop := 135
oGet19:nWidth := 121
oGet19:nHeight := 21
oGet19:lShowHint := .F.
oGet19:lReadOnly := .T.
oGet19:Align := 0
oGet19:cVariable := "nMT"
oGet19:bSetGet := {|u| If(PCount()>0,nMT:=u,nMT) }
oGet19:lVisibleControl := .T.
oGet19:lPassword := .F.
oGet19:Picture := "@E 999,999,999.99"
oGet19:lHasButton := .F.

oSBtn20 := SBUTTON():Create(oDlg)
oSBtn20:cName := "oSBtn20"
oSBtn20:cCaption := "oSBtn20"
oSBtn20:cToolTip := "Confirmar gravacao"
oSBtn20:nLeft := 604
oSBtn20:nTop := 161
oSBtn20:nWidth := 52
oSBtn20:nHeight := 22
oSBtn20:lShowHint := .F.
oSBtn20:lReadOnly := .F.
oSBtn20:Align := 0
oSBtn20:lVisibleControl := .T.
oSBtn20:nType := 1
oSBtn20:bAction := {|| CalcTrans2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol),GravaTran2(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oDlg:Activate()

If _nOpcao == 2  //Botao Atualiza Variaveis
	msg("Atualizacao")
	oDlg:Close()
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTran2  ³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as variaveis em seus respectivos campos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAF3TELA       										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravaTran2(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,oDlg)

If nDMTX > 0 .and. nTCDM  > 0 .and. nCSTUNI > 0 .and. nCAPM3 > 0 .and. nVELO > 0 .and. nTPERC  > 0;
	.and. nTPTOT > 0 .and. nMT     > 0 .and. nPHM3  > 0 .and. nQTDC > 0 .and. nCusTOT > 0
	
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_DMTX"  })]:= nDMTX
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TCDM"  })]:= nTCDM
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_CSTUNI"})]:= nCSTUNI
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_CAPM3" })]:= nCAPM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_VELO"  })]:= nVELO
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TPERC" })]:= nTPERC
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_TPTOT" })]:= nTPTOT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_PHM3"  })]:= nPHM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_CUSTD" })]:= nCSTUNI
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_QUANT" })]:= nQtdUni
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_MT"    })]:= nMT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_NUMEQ" })]:= nQTDC
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AF3_EMPOLA"    })]:= nEmpol
	
EndIf

oDlg:End()

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE2TELA³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta tela para digitacao das variaveis de caminhao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAE2CUSTD   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE2TELA() //IoDlg()

Local oDlg,oGrp1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9,oSay10,oGet11,oGet12,oGet15,oGet13,oGet14,oGet16,oGet17,oGet18,oGet19,oSBtn20,oSBtn21
Local _nOpcao := 0
Local nDMTX   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_DMTX"  })]
Local nTCDM   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TCDM"  })]
Local nCAPM3  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CAPM3" })]
Local nVELO   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_VELO"  })]
Local nTPERC  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPERC" })]
Local nTPTOT  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPTOT" })]
Local nMT     := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_MT"    })]
Local nPHM3   := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_PHM3"  })]
Local nCSTUNI := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CUSTD"  })]
Local nQTDC   := 0
Local nCusTOT := 0
Local nQtdUni := 0
Local nEmpol  := aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_EMPOLA"  })]
Local cTitTela:= ""

Do Case
	Case SB1->B1_CALCTRP == "2" //Caminhao proprio
		cTitTela := "Variáveis para o cálculo de nro. de caminhoes - Caminhao proprio"
	Case SB1->B1_CALCTRP == "3" //Caminhao proprio
		cTitTela := "Variáveis para o cálculo de nro. de caminhoes - Caminhao de terceiros"
EndCase

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := cTitTela
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 690
oDlg:nHeight := 240
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oGrp1 := TGROUP():Create(oDlg)
oGrp1:cName := "oGrp1"
oGrp1:nLeft := 9
oGrp1:nTop := 13
oGrp1:nWidth := 663
oGrp1:nHeight := 184
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSay2 := TSAY():Create(oDlg)
oSay2:cName := "oSay2"
oSay2:cCaption := "DMT"
oSay2:nLeft := 23
oSay2:nTop := 33
oSay2:nWidth := 34
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oSay3 := TSAY():Create(oDlg)
oSay3:cName := "oSay3"
oSay3:cCaption := "Capacidade M3"
oSay3:nLeft := 204
oSay3:nTop := 33
oSay3:nWidth := 81
oSay3:nHeight := 17
oSay3:lShowHint := .F.
oSay3:lReadOnly := .F.
oSay3:Align := 0
oSay3:lVisibleControl := .T.
oSay3:lWordWrap := .F.
oSay3:lTransparent := .F.

oSay4 := TSAY():Create(oDlg)
oSay4:cName := "oSay4"
oSay4:cCaption := "Velocidade"
oSay4:nLeft := 204
oSay4:nTop := 58
oSay4:nWidth := 81
oSay4:nHeight := 17
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.

oSay5 := TSAY():Create(oDlg)
oSay5:cName := "oSay5"
oSay5:cCaption := "TCDM"
oSay5:nLeft := 23
oSay5:nTop := 58
oSay5:nWidth := 36
oSay5:nHeight := 17
oSay5:lShowHint := .F.
oSay5:lReadOnly := .F.
oSay5:Align := 0
oSay5:lVisibleControl := .T.
oSay5:lWordWrap := .F.
oSay5:lTransparent := .F.

oSay6 := TSAY():Create(oDlg)
oSay6:cName := "oSay6"
oSay6:cCaption := "Tp. Percurso"
oSay6:nLeft := 84
oSay6:nTop := 110
oSay6:nWidth := 81
oSay6:nHeight := 17
oSay6:lShowHint := .F.
oSay6:lReadOnly := .F.
oSay6:Align := 0
oSay6:lVisibleControl := .T.
oSay6:lWordWrap := .F.
oSay6:lTransparent := .F.

oSay7 := TSAY():Create(oDlg)
oSay7:cName := "oSay7"
oSay7:cCaption := "Tp. Total"
oSay7:nLeft := 84
oSay7:nTop := 135
oSay7:nWidth := 81
oSay7:nHeight := 17
oSay7:lShowHint := .F.
oSay7:lReadOnly := .F.
oSay7:Align := 0
oSay7:lVisibleControl := .T.
oSay7:lWordWrap := .F.
oSay7:lTransparent := .F.

oSay8 := TSAY():Create(oDlg)
oSay8:cName := "oSay8"
oSay8:cCaption := "PH M3/Km"
oSay8:nLeft := 340
oSay8:nTop := 110
oSay8:nWidth := 81
oSay8:nHeight := 18
oSay8:lShowHint := .F.
oSay8:lReadOnly := .F.
oSay8:Align := 0
oSay8:lVisibleControl := .T.
oSay8:lWordWrap := .F.
oSay8:lTransparent := .F.

oSay9 := TSAY():Create(oDlg)
oSay9:cName := "oSay9"
oSay9:cCaption := "MT"
oSay9:nLeft := 340
oSay9:nTop := 135
oSay9:nWidth := 36
oSay9:nHeight := 17
oSay9:lShowHint := .F.
oSay9:lReadOnly := .F.
oSay9:Align := 0
oSay9:lVisibleControl := .T.
oSay9:lWordWrap := .F.
oSay9:lTransparent := .F.

oSay10 := TSAY():Create(oDlg)
oSay10:cName := "oSay10"
oSay10:cCaption := "Empolamento"
oSay10:nLeft := 426
oSay10:nTop := 33
oSay10:nWidth := 81
oSay10:nHeight := 17
oSay10:lShowHint := .F.
oSay10:lReadOnly := .F.
oSay10:Align := 0
oSay10:lVisibleControl := .T.
oSay10:lWordWrap := .F.
oSay10:lTransparent := .F.

oGet11 := TGET():Create(oDlg)
oGet11:cName := "oGet11"
oGet11:nLeft := 59
oGet11:nTop := 33
oGet11:nWidth := 121
oGet11:nHeight := 21
oGet11:lShowHint := .F.
oGet11:lReadOnly := .F.
oGet11:Align := 0
oGet11:cVariable := "nDMTX"
oGet11:bSetGet := {|u| If(PCount()>0,nDMTX:=u,nDMTX) }
oGet11:lVisibleControl := .T.
oGet11:lPassword := .F.
oGet11:Picture := "@E 999,999,999.99"
oGet11:lHasButton := .F.
oGet11:bChange := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oGet12 := TGET():Create(oDlg)
oGet12:cName := "oGet12"
oGet12:nLeft := 59
oGet12:nTop := 58
oGet12:nWidth := 121
oGet12:nHeight := 21
oGet12:lShowHint := .F.
oGet12:lReadOnly := .F.
oGet12:Align := 0
oGet12:cVariable := "nTCDM"
oGet12:bSetGet := {|u| If(PCount()>0,nTCDM:=u,nTCDM) }
oGet12:lVisibleControl := .T.
oGet12:lPassword := .F.
oGet12:Picture := "@E 999,999,999.99"
oGet12:lHasButton := .F.
oGet12:bChange := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oGet13 := TGET():Create(oDlg)
oGet13:cName := "oGet13"
oGet13:nLeft := 286
oGet13:nTop := 33
oGet13:nWidth := 121
oGet13:nHeight := 21
oGet13:lShowHint := .F.
oGet13:lReadOnly := .F.
oGet13:Align := 0
oGet13:cVariable := "nCAPM3"
oGet13:bSetGet := {|u| If(PCount()>0,nCAPM3:=u,nCAPM3) }
oGet13:lVisibleControl := .T.
oGet13:lPassword := .F.
oGet13:Picture := "@E 999,999,999.99"
oGet13:lHasButton := .F.
oGet13:bChange := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oGet14 := TGET():Create(oDlg)
oGet14:cName := "oGet14"
oGet14:nLeft := 286
oGet14:nTop := 58
oGet14:nWidth := 121
oGet14:nHeight := 21
oGet14:lShowHint := .F.
oGet14:lReadOnly := .F.
oGet14:Align := 0
oGet14:cVariable := "nVELO"
oGet14:bSetGet := {|u| If(PCount()>0,nVELO:=u,nVELO) }
oGet14:lVisibleControl := .T.
oGet14:lPassword := .F.
oGet14:Picture := "@E 999,999,999.99"
oGet14:lHasButton := .F.
oGet14:bChange := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oGet15 := TGET():Create(oDlg)
oGet15:cName := "oGet15"
oGet15:nLeft := 501
oGet15:nTop := 33
oGet15:nWidth := 121
oGet15:nHeight := 21
oGet15:lShowHint := .F.
oGet15:lReadOnly := .F.
oGet15:Align := 0
oGet15:cVariable := "nEmpol"
oGet15:bSetGet := {|u| If(PCount()>0,nEmpol:=u,nEmpol) }
oGet15:lVisibleControl := .T.
oGet15:lPassword := .F.
oGet15:Picture := "@E 999,999.999999"
oGet15:lHasButton := .F.
oGet15:bChange := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oGet16 := TGET():Create(oDlg)
oGet16:cName := "oGet16"
oGet16:nLeft := 155
oGet16:nTop := 110
oGet16:nWidth := 121
oGet16:nHeight := 21
oGet16:lShowHint := .F.
oGet16:lReadOnly := .T.
oGet16:Align := 0
oGet16:cVariable := "nTPERC"
oGet16:bSetGet := {|u| If(PCount()>0,nTPERC:=u,nTPERC) }
oGet16:lVisibleControl := .T.
oGet16:lPassword := .F.
oGet16:Picture := "@E 999,999.99"
oGet16:lHasButton := .F.

oGet17 := TGET():Create(oDlg)
oGet17:cName := "oGet17"
oGet17:nLeft := 155
oGet17:nTop := 135
oGet17:nWidth := 121
oGet17:nHeight := 21
oGet17:lShowHint := .F.
oGet17:lReadOnly := .T.
oGet17:Align := 0
oGet17:cVariable := "nTPTOT"
oGet17:bSetGet := {|u| If(PCount()>0,nTPTOT:=u,nTPTOT) }
oGet17:lVisibleControl := .T.
oGet17:lPassword := .F.
oGet17:Picture := "@E 999,999.99"
oGet17:lHasButton := .F.

oGet18 := TGET():Create(oDlg)
oGet18:cName := "oGet18"
oGet18:nLeft := 404
oGet18:nTop := 110
oGet18:nWidth := 121
oGet18:nHeight := 21
oGet18:lShowHint := .F.
oGet18:lReadOnly := .T.
oGet18:Align := 0
oGet18:cVariable := "nPHM3"
oGet18:bSetGet := {|u| If(PCount()>0,nPHM3:=u,nPHM3) }
oGet18:lVisibleControl := .T.
oGet18:lPassword := .F.
oGet18:Picture := "@E 999,999,999.99"
oGet18:lHasButton := .F.

oGet19 := TGET():Create(oDlg)
oGet19:cName := "oGet19"
oGet19:nLeft := 404
oGet19:nTop := 135
oGet19:nWidth := 121
oGet19:nHeight := 21
oGet19:lShowHint := .F.
oGet19:lReadOnly := .T.
oGet19:Align := 0
oGet19:cVariable := "nMT"
oGet19:bSetGet := {|u| If(PCount()>0,nMT:=u,nMT) }
oGet19:lVisibleControl := .T.
oGet19:lPassword := .F.
oGet19:Picture := "@E 999,999,999.99"
oGet19:lHasButton := .F.

oSBtn20 := SBUTTON():Create(oDlg)
oSBtn20:cName := "oSBtn20"
oSBtn20:cCaption := "oSBtn20"
oSBtn20:cToolTip := "Confirmar gravacao"
oSBtn20:nLeft := 604
oSBtn20:nTop := 161
oSBtn20:nWidth := 52
oSBtn20:nHeight := 22
oSBtn20:lShowHint := .F.
oSBtn20:lReadOnly := .F.
oSBtn20:Align := 0
oSBtn20:lVisibleControl := .T.
oSBtn20:nType := 1
oSBtn20:bAction := {|| CalcTrans3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg),GravaTran3(@nDMTX,@nTCDM,@nCSTUNI,@nCAPM3,@nVELO,@nTPERC,@nTPTOT,@nMT,@nPHM3,@nQTDC,@nCusTOT,@nQtdUni,@nEmpol,oDlg) }

oDlg:Activate()

If _nOpcao == 2  //Botao Atualiza Variaveis
	msg("Atualizacao")
	oDlg:Close()
EndIf

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTran3  ³ Autor ³Fabio Jadao Caires     ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as variaveis em seus respectivos campos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAE2TELA       										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravaTran3(nDMTX,nTCDM,nCSTUNI,nCAPM3,nVELO,nTPERC,nTPTOT,nMT,nPHM3,nQTDC,nCusTOT,nQtdUni,nEmpol,oDlg)

If nDMTX > 0 .and. nTCDM  > 0 .and.  nCAPM3 > 0 .and. nVELO > 0 .and. nTPERC  > 0;
	.and. nTPTOT > 0 .and. nMT     > 0 .and. nPHM3  > 0 ;
	.and. nEmpol > 0
	
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_DMTX"  })]:= nDMTX
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TCDM"  })]:= nTCDM
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CAPM3" })]:= nCAPM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_VELO"  })]:= nVELO
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPERC" })]:= nTPERC
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_TPTOT" })]:= nTPTOT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_PHM3"  })]:= nPHM3
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_CUSTD" })]:= nCSTUNI
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_QUANT" })]:= nQtdUni
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_MT"    })]:= nMT
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AE2_EMPOLA"    })]:= nEmpol
	
	
EndIf

oDlg:End()

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTPRDEQ    ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTPRDEQ       										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTPRDEQ()
Local nQtEquip := PARAMIXB[1]

aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_PRODUC" })]:= Round(M->AF9_PRODUC / nQtEquip,2)
//Corrige as casas decimais
nTotal := PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aCols[n][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_PRODUT"})],M->AF9_QUANT,aCols[n][aScan(aHeader,{|x| AllTrim(x[2])=="AFA_QUANT"})],M->AF9_HDURAC)
nTotEq := nTotal/M->AF9_HDURAC
If INT(nTotEq) > 0
	If MOD(nTotEq, INT(nTotEq)) > 0
		nTotEq := INT(nTotEq)+1
	EndIf
Else
	nTotEq := 1
EndIf

If NoRound(nQTEquip,0) <> NoRound(nTotEq,0)
	aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_PRODUC" })] += 0.01
EndIf


Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFAALOC  ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFAALOC       										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFAALOC()

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_PRODUC" })]	:= ExecTemplate("CCTEQUIP",.F.,.F.,{M->AF9_TIPO,aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_GRORGA" })],aCols[n][ascan(aHeader,{|x| alltrim(x[2])=="AFA_QUANT" })],,M->AF9_PRODUC})

Return .T.


Function PmsTPPrdE(cTipo)
Local cRet := "AB"

If cTipo == "2"
	cRet := "ABE"
EndIf

Return cRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFBVLR   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFBVLR        										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFBVLR()

Local nQuantTsk := ParamIxb[1]
Local nValor	 := ParamIxb[2]
Local lCompos	 := ParamIxb[3]
Local nRet    := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1")
Local cTpQuant  := IIf(Type("M->AF9_TPQUAN" ) == "U",AF9->AF9_TPQUAN  ,M->AF9_TPQUAN)

nQuantTsk := If(nQuantTsk==Nil,1,nQuantTsk)
nValor	:= If(nValor==Nil,1,nValor)
lCompos	:= If(lCompos==Nil,.F.,lCompos)

If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	nRet:= nQuantTsk * nValor
	//	nRet:= IIf(GetMV("MV_PMSCUST") == "2",nValor,nQuantTsk * nValor)
Else
	nRet:= IIf(cPmsCust == "1",nValor,nQuantTsk * nValor)
EndIf

Return(nRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF4VLR   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAF4VLR        										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF4VLR()

Local nQuantTsk := ParamIxb[1]
Local nValor	 := ParamIxb[2]
Local lCompos	 := ParamIxb[3]
Local nRet    := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1")
Local cTpQuant  := IIf(Type("M->AF2_TPQUAN" ) == "U",AF2->AF2_TPQUAN  ,M->AF2_TPQUAN)

nQuantTsk := If(nQuantTsk==Nil,1,nQuantTsk)
nValor	:= If(nValor==Nil,1,nValor)
lCompos	:= If(lCompos==Nil,.F.,lCompos)

If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	//	nRet:= IIf(GetMV("MV_PMSCUST") == "2",nValor,nQuantTsk * nValor)
	nRet:= nQuantTsk * nValor
Else
	nRet:= IIf(cPmsCust == "1",nValor,nQuantTsk * nValor)
EndIf

Return(nRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE2PRDC³ Autor ³Reynaldo Miyashita     ³ Data ³01.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do recurso.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do Custo producao do recurso na composicao. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE2PRDCUS()
Local aArea      := GetArea()
Local nPCusPrd   := 0
Local nPosCusPrd := 0
Local nPosRecurs := 0
Local nPosProdut := 0
Local nValor     := 0
Local nSB1Recno  := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	
	nPosCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_CUSPRD"})
	nPosRecurs := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_RECURS"})
	nPosProdut := aScan(aHeader,{|x| AllTrim(x[2]) == "AE2_PRODUT"})
	
	If ! Empty(aCols[N][nPosRecurs])
		AE8->(dbSetOrder(1))
		If AE8->(dbSeek(xFilial()+aCols[N][nPosRecurs]))
			nValor := 0
			If AE8->AE8_VALOR > 0
				nValor := AE8->AE8_VALOR
			Else
				nSB1Recno := SB1->(Recno())
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial()+aCols[N][nPosProdut]))
					nValor := SB1->B1_CUSTD
				Endif
				SB1->(dbGoto(nSB1Recno))
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(nValor)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAF3PRDC³ Autor ³Reynaldo Miyashita     ³ Data ³01.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do Custo producao do recurso na tarefa do   ³±±
±±³          ³Orcamento.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAF3PRDCUS()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAF3PRDCUS()
Local aArea      := GetArea()
Local nPCusPrd   := 0
Local nPosCusPrd := 0
Local nPosRecurs := 0
Local nPosProdut := 0
Local nValor     := 0
Local nSB1Recno  := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	
	nPosCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSPRD"})
	nPosRecurs := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_RECURS"})
	nPosProdut := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})
	
	If ! Empty(aCols[N][nPosRecurs])
		AE8->(dbSetOrder(1))
		AE8->(dbSeek(xFilial()+aCols[N][nPosRecurs]))
		nValor := 0
		If AE8->AE8_VALOR > 0
			nValor := AE8->AE8_VALOR
		Else
			nSB1Recno := SB1->(Recno())
			SB1->(dbSetOrder(1))
			If SB1->(dbSeek(xFilial()+aCols[N][nPosProdut]))
				nValor := SB1->B1_CUSTD
			EndIf
			SB1->(dbGoto(nSB1Recno))
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(nValor)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAFAPRDC³ Autor ³Reynaldo Miyashita     ³ Data ³01.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do Custo producao do recurso na tarefa do   ³±±
±±³          ³Projeto.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAFAPRDCUS()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAFAPRDCUS()
Local aArea      := GetArea()
Local nPCusPrd   := 0
Local nPosCusPrd := 0
Local nPosRecurs := 0
Local nPosProdut := 0
Local nValor     := 0
Local nSB1Recno  := 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	
	nPosCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSPRD"})
	nPosRecurs := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECURS"})
	nPosProdut := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})
	
	If ! Empty(aCols[N][nPosRecurs])
		AE8->(dbSetOrder(1))
		AE8->(dbSeek(xFilial()+aCols[N][nPosRecurs]))
		nValor := 0
		If AE8->AE8_VALOR > 0
			nValor := AE8->AE8_VALOR
		Else
			nSB1Recno := SB1->(Recno())
			SB1->(dbSetOrder(1))
			If SB1->(dbSeek(xFilial()+aCols[N][nPosProdut]))
				nValor := SB1->B1_CUSTD
			EndIf
			SB1->(dbGoto(nSB1Recno))
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(nValor)

//
// PMSAF9Total()
//
Function PMSAF9Total(aHeaderSV, aColsSV, nBDIPer)

// calcula o valor total do BDI da tarefa
// utilizando a somatória do BDI dos produtos, recursos e
// despesas alocadas para a tarefa.
Local nTotalCost := 0
Local i := 0

Local nPrdEquip := M->AF9_PRODUC
Local cTpPrdE   := M->AF9_TPPRDE
Local cTpEqp    := M->AF9_TIPO

Local nPosQtd  := 0
Local nPosRes := 0
Local nPosPrd := 0
Local nPosCst := 0

Local aHeaderPrd := aHeaderSV[1]  // ponteiro para aHeader Produtos
Local aHeaderDes := aHeaderSV[2]  // ponteiro para aHeader Despesas
Local aHeaderRes := aHeaderSV[5]  // ponteiro para aHeader Recursos

Local aColsPrd := aColsSV[1]  // ponteiro para aCols Produtos
Local aColsDes := aColsSV[2]  // ponteiro para aCols Despesas
Local aColsRes := aColsSV[5]  // ponteiro para aCols Recursos

// soma o valor total do BDI de produtos
nPosCst := CCTScanHeader(aHeaderPrd, "AFA_CUSTD")
nPosQtd := CCTScanHeader(aHeaderPrd, "AFA_QUANT")
nPosRes := CCTScanHeader(aHeaderPrd, "AFA_RECURS")
nPosPrd := CCTScanHeader(aHeaderPrd, "AFA_PRODUT")

nTotalCost += CCTCstAcols(aHeaderPrd, aColsPrd, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// soma o valor total do BDI de recursos
nPosCst := CCTScanHeader(aHeaderRes, "AFA_CUSTD" )
nPosQtd := CCTScanHeader(aHeaderRes, "AFA_QUANT" )
nPosRes := CCTScanHeader(aHeaderRes, "AFA_RECURS")
nPosPrd := CCTScanHeader(aHeaderRes, "AFA_PRODUT")

nTotalCost += CCTCstAcols(aHeaderRes, aColsRes, nPosCst, nPosQtd,;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// soma o valor total do BDI de despesas
nPosCst := CCTScanHeader(aHeaderDes, "AFB_VALOR")

If nPosCst > 0
	For i := 1 To Len(aColsDes)
		If !aColsDes[i][Len(aColsDes[i])]
			nTotalCost += ;
			Round(aColsDes[i][nPosCst] * (1 + nBDIper), 2)
		EndIf
	Next
EndIf

Return nTotalCost * M->AF9_QUANT

//
// PMSAF9ValBdi()
//
Function PMSAF9ValBdi(aHeaderSV, aColsSV, nBDIPer)

Local nTotalBDI := 0
Local i := 0

Local nPosCst := 0
Local nPosQtd := 0
Local nPosRes := 0
Local nPosPrd := 0

Local nPrdEquip := M->AF9_PRODUC
Local cTpPrdE   := M->AF9_TPPRDE
Local cTpEqp    := M->AF9_TIPO

Local aHeaderPrd := aHeaderSV[1]  // ponteiro para aHeader Produtos
Local aHeaderDes := aHeaderSV[2]  // ponteiro para aHeader Despesas
Local aHeaderRes := aHeaderSV[5]  // ponteiro para aHeader Recursos

Local aColsPrd := aColsSV[1]  // ponteiro para aCols Produtos
Local aColsDes := aColsSV[2]  // ponteiro para aCols Despesas
Local aColsRes := aColsSV[5]  // ponteiro para aCols Recursos

// adiciona produtos
nPosCst := CCTScanHeader(aHeaderPrd, "AFA_CUSTD")
nPosQtd := CCTScanHeader(aHeaderPrd, "AFA_QUANT")
nPosRes := CCTScanHeader(aHeaderPrd, "AFA_RECURS")
nPosPrd := CCTScanHeader(aHeaderPrd, "AFA_PRODUT")

nTotalBDI += CCTBDIAcols(aHeaderPrd, aColsPrd, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// adiciona recursos
nPosCst := CCTScanHeader(aHeaderRes, "AFA_CUSTD")
nPosQtd := CCTScanHeader(aHeaderRes, "AFA_QUANT")
nPosRes := CCTScanHeader(aHeaderRes, "AFA_RECURS")
nPosPrd := CCTScanHeader(aHeaderRes, "AFA_PRODUT")

nTotalBDI += CCTBDIAcols(aHeaderRes, aColsRes, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// adiciona despesas
nPosCst := CCTScanHeader(aHeaderDes, "AFB_VALOR")

For i := 1 To Len(aColsDes)
	If !aColsDes[i][Len(aColsDes[i])]
		nTotalBDI += Round(aColsDes[i][nPosCst] * nBDIPer, 2)
	EndIf
Next

Return nTotalBDI * M->AF9_QUANT

//
// PMSAF92Total()
//
Function PMSAF92Total(cProject, cRev, cTask, nBDIPer)
Local aArea    := GetArea()
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAFA := AFA->(GetArea())
Local aAreaAFB := AFB->(GetArea())

Local nTotalCost := 0

Local nPrdEquip := 1
Local cTpPrdE   := ""
Local cTpEqp    := ""

Local cGrpOrg := ""
Local lUseEqp := .F.

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

dbSelectArea("AF9")
dbSetOrder(1)

If AF9->(MsSeek(xFilial("AF9") + cProject + cRev + cTask))
	
	nPrdEquip := AF9->AF9_PRODUC
	cTpPrdE   := AF9->AF9_TPPRDE
	cTpEqp    := AF9->AF9_TIPO
	
	// adiciona produtos e recursos
	dbSelectArea("AFA")
	dbSetOrder(1) // AFA_FILIAL + AFA_PROJET + AFA_REVISA + AFA_TAREFA + AFA_ITEM
	AFA->(MsSeek(xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA))
	
	While !AFA->(Eof()) .And. AFA->AFA_FILIAL == xFilial("AFA") .And. ;
		AFA->AFA_PROJET == AF9->AF9_PROJET .And. ;
		AFA->AFA_REVISA == AF9->AF9_REVISA .And. ;
		AFA->AFA_TAREFA == AF9->AF9_TAREFA
		
		cPrd := AFA->AFA_PRODUT
		cRes := AFA->AFA_RECURS
		nCst := AFA->AFA_CUSTD
		nQty := AFA->AFA_QUANT
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalCost += CCTCalcCst(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)
		
		AFA->(dbSkip())
	End
	
	// adiciona despesas
	dbSelectArea("AFB")
	dbSetOrder(1) // AFB_FILIAL + AFB_PROJET + AFB_REVISA + AFB_TAREFA + AFB_ITEM
	
	AFB->(MsSeek(xFilial("AFB") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA))
	
	While !AFB->(Eof()) .And. AFB->AFB_FILIAL == xFilial("AFB") .And. ;
		AFB->AFB_PROJET == AF9->AF9_PROJET .And. ;
		AFB->AFB_REVISA == AF9->AF9_REVISA .And. ;
		AFB->AFB_TAREFA == AF9->AF9_TAREFA
		
		nTotalCost += Round(AFB->AFB_VALOR * (1 + nBDIPer), 2)
		
		AFB->(dbSkip())
	End
	
	nTotalCost *= AF9->AF9_QUANT
EndIf

RestArea(aAreaAFB)
RestArea(aAreaAFA)
RestArea(aAreaAF9)
RestArea(aArea)
Return nTotalCost

//
// PMSAF92ValBdi()
//
Function PMSAF92ValBdi(cProject, cRev, cTask, nBDIPer)
Local aArea    := GetArea()
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAFA := AFA->(GetArea())
Local aAreaAFB := AFB->(GetArea())

Local nTotalBDI := 0

Local nPrdEquip := 1
Local cTpPrdE   := ""
Local cTpEqp    := ""

Local cGrpOrg := ""
Local lUseEqp := .F.

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

dbSelectArea("AF9")
dbSetOrder(1)

If AF9->(MsSeek(xFilial("AF9") + cProject + cRev + cTask))
	
	nPrdEquip := AF9->AF9_PRODUC
	cTpPrdE   := AF9->AF9_TPPRDE
	cTpEqp    := AF9->AF9_TIPO
	
	// adiciona produtos e recursos
	dbSelectArea("AFA")
	dbSetOrder(1) // AFA_FILIAL + AFA_PROJET + AFA_REVISA + AFA_TAREFA + AFA_ITEM
	AFA->(MsSeek(xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA))
	
	While !AFA->(Eof()) .And. AFA->AFA_FILIAL == xFilial("AFA") .And. ;
		AFA->AFA_PROJET == AF9->AF9_PROJET .And. ;
		AFA->AFA_REVISA == AF9->AF9_REVISA .And. ;
		AFA->AFA_TAREFA == AF9->AF9_TAREFA
		
		cPrd := AFA->AFA_PRODUT
		cRes := AFA->AFA_RECURS
		nCst := AFA->AFA_CUSTD
		nQty := AFA->AFA_QUANT
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalBDI += CCTCalcBDI(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)
		
		AFA->(dbSkip())
	End
	
	// adiciona despesas
	dbSelectArea("AFB")
	dbSetOrder(1) // AFB_FILIAL + AFB_PROJET + AFB_REVISA + AFB_TAREFA + AFB_ITEM
	AFB->(MsSeek(xFilial("AFB") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA))
	
	While !AFB->(Eof()) .And. AFB->AFB_FILIAL == xFilial("AFB") .And. ;
		AFB->AFB_PROJET == AF9->AF9_PROJET .And. ;
		AFB->AFB_REVISA == AF9->AF9_REVISA .And. ;
		AFB->AFB_TAREFA == AF9->AF9_TAREFA
		
		nTotalBDI += Round(AFB->AFB_VALOR * nBDIPer, 2)
		
		AFB->(dbSkip())
	End
	
	nTotalBDI *= AF9->AF9_QUANT
EndIf

RestArea(aAreaAFB)
RestArea(aAreaAFA)
RestArea(aAreaAF9)
RestArea(aArea)
Return nTotalBDI

//
// PMSAF2Total()
//
Function PMSAF2Total(aHeaderSV, aColsSV, nBDIPer)

// calcula o valor total do BDI da tarefa
// utilizando a somatória do BDI dos produtos, recursos e
// despesas alocadas para a tarefa.
Local nTotalCost := 0
Local i := 0

Local nPosQtd  := 0
Local nPosRes := 0
Local nPosPrd := 0
Local nPosCst := 0

Local nPrdEquip := M->AF2_PRODUC
Local cTpPrdE   := M->AF2_TPPRDE
Local cTpEqp    := M->AF2_TIPO

Local aHeaderPrd := aHeaderSV[1]  // ponteiro para aHeader Produtos
Local aHeaderRes := aHeaderSV[4]  // ponteiro para aHeader Recursos
Local aHeaderDes := aHeaderSV[2]  // ponteiro para aHeader Despesas

Local aColsPrd := aColsSV[1]  // ponteiro para aCols Produtos
Local aColsRes := aColsSV[4]  // ponteiro para aCols Recursos
Local aColsDes := aColsSV[2]  // ponteiro para aCols Despesas

// soma o valor total do BDI de produtos
nPosCst := CCTScanHeader(aHeaderPrd, "AF3_CUSTD")
nPosQtd := CCTScanHeader(aHeaderPrd, "AF3_QUANT")
nPosRes := CCTScanHeader(aHeaderPrd, "AF3_RECURS")
nPosPrd := CCTScanHeader(aHeaderPrd, "AF3_PRODUT")

nTotalCost += CCTCstAcols(aHeaderPrd, aColsPrd, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// soma o valor total do BDI de recursos
nPosCst := CCTScanHeader(aHeaderRes, "AF3_CUSTD")
nPosQtd := CCTScanHeader(aHeaderRes, "AF3_QUANT")
nPosRes := CCTScanHeader(aHeaderRes, "AF3_RECURS")
nPosPrd := CCTScanHeader(aHeaderRes, "AF3_PRODUT")

nTotalCost += CCTCstAcols(aHeaderRes, aColsRes, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// soma o valor total do BDI de despesas
nPosCst := CCTScanHeader(aHeaderDes, "AF4_VALOR")

If nPosCst > 0
	For i := 1 To Len(aColsDes)
		If !aColsDes[i][Len(aColsDes[i])]
			nTotalCost += Round(aColsDes[i][nPosCst] * (1 + nBDIPer), 2)
		EndIf
	Next
EndIf

Return nTotalCost * M->AF2_QUANT

//
// PMSAF2ValBdi()
//
Function PMSAF2ValBdi(aHeaderSV, aColsSV, nBDIPer)

Local nTotalBDI := 0
Local i := 0

Local nPosCst := 0
Local nPosQtd := 0
Local nPosRes := 0
Local nPosPrd := 0

Local nPrdEquip := M->AF2_PRODUC
Local cTpPrdE   := M->AF2_TPPRDE
Local cTpEqp    := M->AF2_TIPO

Local aHeaderPrd := aHeaderSV[1]  // ponteiro para aHeader Produtos
Local aHeaderDes := aHeaderSV[2]  // ponteiro para aHeader Despesas
Local aHeaderRes := aHeaderSV[4]  // ponteiro para aHeader Recursos

Local aColsPrd := aColsSV[1]  // ponteiro para aCols Produtos
Local aColsDes := aColsSV[2]  // ponteiro para aCols Despesas
Local aColsRes := aColsSV[4]  // ponteiro para aCols Recursos

// adiciona produto
nPosCst := CCTScanHeader(aHeaderPrd, "AF3_CUSTD")
nPosQtd := CCTScanHeader(aHeaderPrd, "AF3_QUANT")
nPosRes := CCTScanHeader(aHeaderRes, "AF3_RECURS")
nPosPrd := CCTScanHeader(aHeaderPrd, "AF3_PRODUT")

nTotalBDI += CCTBDIAcols(aHeaderPrd, aColsPrd, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// adiciona recursos
nPosCst := CCTScanHeader(aHeaderRes, "AF3_CUSTD")
nPosQtd := CCTScanHeader(aHeaderRes, "AF3_QUANT")
nPosRes := CCTScanHeader(aHeaderRes, "AF3_RECURS")
nPosPrd := CCTScanHeader(aHeaderRes, "AF3_PRODUT")

nTotalBDI += CCTBDIAcols(aHeaderRes, aColsRes, nPosCst, nPosQtd, ;
nPosRes, nPosPrd, nBDIPer, nPrdEquip, cTpPrdE, cTpEqp)

// adiciona despesas
nPosCst := CCTScanHeader(aHeaderDes, "AF4_VALOR")

For i := 1 To Len(aColsDes)
	If !aColsDes[i][Len(aColsDes[i])]
		nTotalBDI += Round(aColsDes[i][nPosCst] * nBDIPer, 2)
	EndIf
Next

Return nTotalBDI * M->AF2_QUANT

//
// PMSAF22Total()
//
Function PMSAF22Total(cOrcame, cTask, nBDIPer)
Local aArea    := GetArea()
Local aAreaAF2 := AF2->(GetArea())
Local aAreaAF3 := AF3->(GetArea())
Local aAreaAF4 := AF4->(GetArea())

Local nTotalCost := 0

Local nPrdEquip := 1
Local cTpPrdE   := ""
Local cTpEqp    := ""

Local cGrpOrg := ""
Local lUseEqp := .F.

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

dbSelectArea("AF2")
dbSetOrder(1)

If AF2->(MsSeek(xFilial("AF2") + cOrcame + cTask))
	
	nPrdEquip := AF2->AF2_PRODUC
	cTpPrdE   := AF2->AF2_TPPRDE
	cTpEqp    := AF2->AF2_TIPO
	
	// adiciona produtos e recursos
	dbSelectArea("AF3")
	dbSetOrder(1) // AF3_FILIAL + AF3_ORCAME + AF3_TAREFA + AF3_ITEM
	AF3->(MsSeek(xFilial("AF3") + AF2->AF2_ORCAME + AF2->AF2_TAREFA))
	
	While !AF3->(Eof()) .And. AF3->AF3_FILIAL == xFilial("AF3") .And. ;
		AF3->AF3_ORCAME == AF2->AF2_ORCAME .And. ;
		AF3->AF3_TAREFA == AF2->AF2_TAREFA
		
		cPrd := AF3->AF3_PRODUT
		cRes := AF3->AF3_RECURS
		nCst := AF3->AF3_CUSTD
		nQty := AF3->AF3_QUANT
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalCost += CCTCalcCst(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)
		
		AF3->(dbSkip())
	End
	
	// adiciona despesas
	dbSelectArea("AF4")
	dbSetOrder(1) // AF4_FILIAL + AF4_ORCAME + AF4_TAREFA + AF4_ITEM
	
	AF4->(MsSeek(xFilial("AF4") + AF2->AF2_ORCAME + AF2->AF2_TAREFA))
	
	While !AF4->(Eof()) .And. AF4->AF4_FILIAL == xFilial("AF4") .And. ;
		AF4->AF4_ORCAME == AF2->AF2_ORCAME .And. ;
		AF4->AF4_TAREFA == AF2->AF2_TAREFA
		
		nTotalCost += Round(AF4->AF4_VALOR * (1 + nBDIPer), 2)
		
		AF4->(dbSkip())
	End
	
	nTotalCost *= AF2->AF2_QUANT
EndIf

RestArea(aAreaAF4)
RestArea(aAreaAF3)
RestArea(aAreaAF2)
RestArea(aArea)
Return nTotalCost

//
// PMSAF22ValBdi()
//
Function PMSAF22ValBdi(cOrcame, cTask, nBDIPer)
Local aArea    := GetArea()
Local aAreaAF2 := AF2->(GetArea())
Local aAreaAF3 := AF3->(GetArea())
Local aAreaAF4 := AF4->(GetArea())

Local nTotalBDI := 0

Local nPrdEquip := 1
Local cTpPrdE   := ""
Local cTpEqp    := ""

Local cGrpOrg := ""
Local lUseEqp := .F.

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

dbSelectArea("AF2")
dbSetOrder(1)

If AF2->(MsSeek(xFilial("AF2") + cOrcame + cTask))
	
	nPrdEquip := AF2->AF2_PRODUC
	cTpPrdE   := AF2->AF2_TPPRDE
	cTpEqp    := AF2->AF2_TIPO
	
	// adiciona produtos e recursos
	dbSelectArea("AF3")
	dbSetOrder(1) // AF3_FILIAL + AF3_ORCAME + AF3_TAREFA + AF3_ITEM
	AF3->(MsSeek(xFilial("AF3") + AF2->AF2_ORCAME + AF2->AF2_TAREFA))
	
	While !AF3->(Eof()) .And. AF3->AF3_FILIAL == xFilial("AF3") .And. ;
		AF3->AF3_ORCAME == AF2->AF2_ORCAME .And. ;
		AF3->AF3_TAREFA == AF2->AF2_TAREFA
		
		cPrd := AF3->AF3_PRODUT
		cRes := AF3->AF3_RECURS
		nCst := AF3->AF3_CUSTD
		nQty := AF3->AF3_QUANT
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalBDI += CCTCalcBDI(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)
		
		AF3->(dbSkip())
	End
	
	// adiciona despesas
	dbSelectArea("AF4")
	dbSetOrder(1) // AF4_FILIAL + AF4_ORCAME + AF4_TAREFA + AF4_ITEM
	
	AF4->(MsSeek(xFilial("AF4") + AF2->AF2_ORCAME + AF2->AF2_TAREFA))
	
	While !AF4->(Eof()) .And. AF4->AF4_FILIAL == xFilial("AF4") .And. ;
		AF4->AF4_ORCAME == AF2->AF2_ORCAME .And. ;
		AF4->AF4_TAREFA == AF2->AF2_TAREFA
		
		nTotalBDI += Round(AF4->AF4_VALOR * nBDIPer, 2)
		
		AF4->(dbSkip())
	End
	
	nTotalBDI *= AF2->AF2_QUANT
EndIf

RestArea(aAreaAF4)
RestArea(aAreaAF3)
RestArea(aAreaAF2)
RestArea(aArea)
Return nTotalBDI

//
// CCTGetElem()
//
Function CCTGetElem(aArray, nPos, xDefValue)
Local xBuffer := Nil
Default xDefValue := Nil

xBuffer := xDefValue

If nPos > 0 .And. nPos <= Len(aArray)
	xBuffer := aArray[nPos]
EndIf
Return xBuffer

//
// CCTScanHeader()
//
Function CCTScanHeader(aHeader, cField)
Return aScan(aHeader, {|x| AllTrim(x[2]) == cField})

//
// CCTReadValue()
//
Function CCTReadValue(cAlias, nOrder, cKey, cField, xDefValue)
Local aArea      := GetArea()
Local aAreaAlias := (cAlias)->(GetArea())
Local uBuffer    := Nil  // valor a ser devolvido

Default xDefValue := Nil

uBuffer := xDefValue

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

If (cAlias)->(MsSeek(cKey, .F.))
	uBuffer := (cAlias)->(FieldGet(FieldPos(cField)))
EndIf

(cAlias)->(RestArea(aAreaAlias))
RestArea(aArea)
Return uBuffer

//
// CCTGrpOrg()
//
Function CCTGrpOrg(cResource, cProduct)
Local aArea := GetArea()
Local aAreaAE8 := AE8->(GetArea())
Local aAreaSB1 := SB1->(GetArea())

Local cGrpOrg := ;
CCTReadValue("AE8", 1, xFilial("SB1") + cResource, "AE8_GRORGA", "")

If !Empty(cProduct)
	cGrpOrg := ;
	CCTReadValue("SB1", 1, xFilial("SB1") + cProduct, "B1_GRORGAO", cGrpOrg)
EndIf

/*
cResource  cProduct  saída    Status
x          -     recurso  recurso
x          x     produto  recurso com produto
-          x     produto  produto
-          -     branco   erro
*/

RestArea(aAreaSB1)
RestArea(aAreaAE8)
RestArea(aArea)
Return cGrpOrg

Function GetEncProj(cProject, cTask, cRev)
Local aArea := GetArea()

Local aAreaAFA := AFA->(GetArea())
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAFC := AFC->(GetArea())
Local aAreaAF8 := AF8->(GetArea())

Local nEncargo := 0

Local lAF9 := .F.
Local lAFC := .F.
Local lAF8 := .F.

Default cRev := PmsAF8Ver(cProject)

// posiciona os arquivos
AF9->(dbSetOrder(1))  //AF9_FILIAL + AF9_PROJET + AF9_REVISA + AF9_TAREFA + AF9_ORDEM
lAF9 := AF9->(MsSeek(xFilial("AF9") + cProject + cRev + cTask)) .And. ;
AF9->(FieldPos("AF9_ENCARG")) > 0 .And. ;
AF9->AF9_ENCARG > 0

AFC->(dbSetOrder(1))  //AFC_FILIAL + AFC_PROJET + AFC_REVISA + AFC_EDT + AFC_ORDEM
lAFC := AFC->(MsSeek(xFilial("AFC") + cProject + cRev + AF9->AF9_EDTPAI)) .And. ;
AFC->(FieldPos("AFC_ENCARG")) > 0 .And. ;
AFC->AFC_ENCARG > 0

AF8->(dbSetOrder(1)) //AF8_FILIAL + AF8_PROJET + AF8_DESCRI
lAF8 := AF8->(MsSeek(xFilial("AF8") + cProject)) .And. ;
AF8->(FieldPos("AF8_ENCARG")) > 0 .And. ;
AF8->AF8_ENCARG > 0

Do Case
	
	Case lAF9
		nEncargo := AF9->AF9_ENCARG
		
	Case lAFC
		nEncargo := AFC->AFC_ENCARG
		
	Case lAF8
		nEncargo := AF8->AF8_ENCARG
		
EndCase

RestArea(aAreaAF8)
RestArea(aAreaAFC)
RestArea(aAreaAF9)
RestArea(aAreaAFA)
RestArea(aArea)
Return nEncargo

Function GetEncOrc(cOrcame, cTask)
Local aArea := GetArea()

Local aAreaAF3 := AF3->(GetArea())
Local aAreaAF2 := AF2->(GetArea())
Local aAreaAF5 := AF5->(GetArea())
Local aAreaAF1 := AF1->(GetArea())

Local nEncargo := 0

Local lAF2 := .F.
Local lAF5 := .F.
Local lAF1 := .F.

// posiciona os arquivos
AF2->(dbSetOrder(1))  //AF9_FILIAL + AF9_PROJET + AF9_REVISA + AF9_TAREFA + AF9_ORDEM
lAF2 := AF2->(MsSeek(xFilial("AF2") + cOrcame + cTask)) .And. ;
AF2->(FieldPos("AF2_ENCARG")) > 0 .And. ;
AF2->AF2_ENCARG > 0

AF5->(dbSetOrder(1))  //AFC_FILIAL + AFC_PROJET + AFC_REVISA + AFC_EDT + AFC_ORDEM
lAF5 := AF5->(MsSeek(xFilial("AF5") + cOrcame + AF2->AF2_EDTPAI)) .And. ;
AF5->(FieldPos("AF5_ENCARG")) > 0 .And. ;
AF5->AF5_ENCARG > 0

AF1->(dbSetOrder(1)) //AF8_FILIAL + AF8_PROJET + AF8_DESCRI
lAF1 := AF1->(MsSeek(xFilial("AF1") + cOrcame)) .And. ;
AF1->(FieldPos("AF1_ENCARG")) > 0 .And. ;
AF1->AF1_ENCARG > 0

Do Case
	
	Case lAF2
		nEncargo := AF2->AF2_ENCARG
		
	Case lAF5
		nEncargo := AF5->AF5_ENCARG
		
	Case lAF1
		nEncargo := AF1->AF1_ENCARG
		
EndCase

RestArea(aAreaAF1)
RestArea(aAreaAF5)
RestArea(aAreaAF2)
RestArea(aAreaAF3)
RestArea(aArea)
Return nEncargo

//
// CCTBDIAcols()
//
Function CCTBDIAcols(aHeader, aCols, nPosCst, nPosQtd, nPosRes, ;
nPosPrd, nBDI, nPrdEquip, cTpPrdE, cTpEqp)
Local i := 0

Local lUseEqp   := .F.
Local cGrpOrg := ""

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

Local nTotalBDI := 0

For i := 1 To Len(aCols)
	If !aCols[i][Len(aCols[i])]
		
		cPrd := CCTGetElem(aCols[i], nPosPrd, "")
		cRes := CCTGetElem(aCols[i], nPosRes, "")
		nCst := CCTGetElem(aCols[i], nPosCst, 0)
		nQty := CCTGetElem(aCols[i], nPosQtd, 0)
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalBDI += CCTCalcBDI(nCst, nBDI, nQty, nPrdEquip, lUseEqp)
	EndIf
Next
Return nTotalBDI

/*
CCTCalcBDI()

Calcula o valor de BDI de um item alocado (produto ou
recurso), com uma quantidade nQty e custo nCost,

O custo nCost pode ser rateado pela produção de equipe
nEqpPrd, se o parâmetro lUseEqp para considerar a
produção de equipe for verdadeiro.
*/
Function CCTCalcBDI(nCost, nBDI, nQty, nEqpPrd, lUseEqp)
Local nBDIPass1 := 0
Local nBDIPass2 := 0
Local nBDIPass3 := 0

If lUseEqp
	nBDIPass1 := nCost / nEqpPrd
	nBDIPass2 := nBDIPass1 * nBDI
Else
	nBDIPass1 := Round(nCost, 2)
	nBDIPass2 := Round(nBDIPass1 * nBDI, 2)
EndIf

nBDIPass3 := Round(nBDIPass2 * nQty, 2)
Return nBDIPass3

//
// CCTCstAcols()
//
Function CCTCstAcols(aHeader, aCols, nPosCst, nPosQtd, nPosRes, ;
nPosPrd, nBDI, nPrdEquip, cTpPrdE, cTpEqp)
Local i := 0

Local lUseEqp   := .F.
Local cGrpOrg := ""

Local cPrd := ""
Local cRes := ""
Local nCst := 0
Local nQty := 0

Local nTotalCost := 0

For i := 1 To Len(aCols)
	If !aCols[i][Len(aCols[i])]
		
		cPrd := CCTGetElem(aCols[i], nPosPrd, "")
		cRes := CCTGetElem(aCols[i], nPosRes, "")
		nCst := CCTGetElem(aCols[i], nPosCst, 0)
		nQty := CCTGetElem(aCols[i], nPosQtd, 0)
		
		cGrpOrg := CCTGrpOrg(cRes, cPrd)
		If Empty(cGrpOrg)
			cGrpOrg := "E"
		EndIf
		
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"
		
		nTotalCost += CCTCalcCst(nCst, nBDI, nQty, nPrdEquip, lUseEqp)
	EndIf
Next
Return nTotalCost

/*
CCTCalcCst()

Calcula o custo total de um item alocado (produto ou
recurso), com quantidade nQty e custo nCost, aplicando o
percentual de BDI nBDI.

O custo nCost pode ser rateado pela produção de equipe
nEqpPrd, se o parâmetro lUseEqp para considerar a
produção de equipe for verdadeiro.
*/
Function CCTCalcCst(nCost, nBDI, nQty, nEqpPrd, lUseEqp)
Local nCostPass1 := 0
Local nCostPass2 := 0
Local nCostPass3 := 0

If lUseEqp
	nCostPass1 := nCost / nEqpPrd
	nCostPass2 := nCostPass1 * (1 + nBDI)
Else
	nCostPass1 := Round(nCost, 2)
	nCostPass2 := Round(nCostPass1 * (1 + nBDI), 2)
EndIf

nCostPass3 := Round(nCostPass2 * nQty, 2)
Return nCostPass3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAJTCUST ³Autor ³Pedro Pereira Lima     ³ Data ³ 28.01.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao com os calculos de custo unitario truncado e           ³±±
±±³          ³arredondado da composicao aux   na tela de cadastro.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS - PMSA015                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAJTCUST()
Local nCustoD 	:= 0
Local lRefresh	:= IIf(Type("ParamIxb[2]") == "U",.T., ParamIxb[2])
Local cAlias	:= ParamIxb[3]											// Origem da chamada Composicao Aux do Cadastro ou Projeto
Local nCusFerr	:= 0

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

// Trunca o valor
nCustoD := AuxCCTAJTCUST( "1", cAlias )
M->AJT_CUSTO:= nCustoD

// Arredonda o valor
nCustoD := AuxCCTAJTCUST( "2", cAlias )
M->AJT_CUSTO1 := nCustoD

// Calcula o valor da ferramenta para os insumos do grupo orgao B
nCusFerr		:= PmaFerram( 2 )
M->AJT_VALFER	:= nCusFerr
//M->AJT_CUSTO	+= nCusFerr
//M->AJT_CUSTO1	+= nCusFerr

If lRefresh
	oEnch:Refresh()
EndIf

Return nCustoD

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAEGCUST ³Autor ³Pedro Pereira Lima     ³ Data ³ 28.01.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao com os calculos de custo unitario truncado e           ³±±
±±³          ³arredondado da composicao aux   na tela de cadastro.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS - PMSA015                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAEGCUST()
Local nCustoD 	:= 0
Local lRefresh	:= IIf(Type("ParamIxb[2]") == "U",.T., ParamIxb[2])
Local cAlias	:= ParamIxb[3]											// Origem da chamada Composicao Aux do Cadastro ou Projeto
//Local nProduc   := IIf( cAlias == "AJT", M->AJT_PRODUC, M->AEG_PRODUC )
Local cTipo		:= IIf( cAlias == "AJT", M->AJT_TIPO  , M->AEG_TIPO   )

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

// Trunca o valor
nCustoD := AuxCCTAJTCUST( "1", cAlias )
M->AEG_CUSTO:= nCustoD

// Arredonda o valor
nCustoD := AuxCCTAJTCUST( "2", cAlias )
M->AEG_CUSTO1 := nCustoD

If lRefresh
	oEnch:Refresh()
EndIf

// Calcula o valor da ferramenta para os insumos do grupo orgao B
nCusFerr		:= PmaFerram( 1 )
M->AEG_VALFER	:= nCusFerr
//M->AEG_CUSTO	+= nCusFerr
//M->AEG_CUSTO1	+= nCusFerr

// Aplica a producao por equipe
If cTipo == "2"
//	M->AEG_CUSTO	/= nProduc
//	M->AEG_CUSTO1	/= nProduc
EndIf

If lRefresh
	oEnch:Refresh()
EndIf

Return nCustoD

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AuxCCTAJTCU³Autor ³Pedro Pereira Lima     ³ Data ³ 28.01.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo do custo da composicao aux         		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = se deve Truncar("1") ou arredondar("2")              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AuxCCTAJTCUST( cTrunca, cAliasCU, nOpcFerr )

Local aArea     := GetArea()  
Local cAliasTR  := ""
Local cAliaDsp	:= IIf( cAliasCU == "AJT", "AJV", "AEI" )				// Alias despesas
Local cAliaSub	:= IIf( cAliasCU == "AJT", "AJX", "AEJ" )				// Alias subcomposicoes
Local cAliaIns	:= IIf( cAliasCU == "AJT", "AJU", "AEH" )				// Alias Insumos
Local cCmpTipo	:= cAliasCU + "_TIPO"									// Campo tipo do cadastro da CU do cadastro/projeto
Local cCmpQtde	:= cAliasCU + "_PRODUC"									// Campo quantidade de producao por equipe
Local cCmpTpPr	:= cAliasCU + "_TPPRDE"
Local nX        := 0
Local nPDMTT    := 0
Local nPDMTP    := 0
Local nPTipoD	:= ""
Local nPDMT		:= 0
Local nPGrOrga  := 0
Local nPQuant   := 0
Local nPQuantSub:= 0
Local nPCustd   := 0
Local nPProdut  := 0
Local nPValor   := 0
Local nPCustoSub:= 0
Local aColsPrd  := {}
Local aColsDes  := {}
Local aColsSub  := {}
Local aColsRec  := {}
Local nProduc   := 1//IIf( cAliasCU == "AJT", M->AJT_PRODUC, M->AEG_PRODUC )
Local nCustoA   := 0
Local nCustoB   := 0
Local nCustoD   := 0
Local nCustoE   := 0
Local nCustoF   := 0
Local nDespesas := 0
Local nCustosSub:= 0
Local nQtdUni   := 0
Local nDecAE2QT := TamSX3( cAliaIns + "_QUANT")[2]
Local nGet      := IIf(Type("oFolder:nOption") == "U",1, oFolder:nOption)
Local nDecCst   := TamSX3( cAliasCU + "_CUSTO" )[2]
Local nCstItem  := 0
Local nCstIt2   := 0
Local nVlrCusto := 0
Local nCustImp  := 0
Local nIndImp   := 0
Local nPCusImp  := 0
Local nPIndImp  := 0
Local nCustPrd  := 0
Local nIndPrd   := 0
Local nPCusPrd  := 0
Local nPIndPrd  := 0
Local nValDMT	:= 0
Local nValFerr	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta sendo chamado atraves de getdados ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Type("aCols") == "A") .And. (Type("aHeader") == "A") .And. (nGet > 0)
	If (nGet == 1) //getdados de insumos
		nPProdut  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_INSUMO"})
		nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd   := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrga  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nCstItem  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CSTITM"})
		nPDMT     := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_DMT"})
		nPValor   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_VALOR"})
		nPDMTT    := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_DMTT"})
		nPDMTP    := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_DMTP"})
		nPTipoD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_TIPOD"})
		nPSubCom  := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_SUBCOM"})
		nPCustoSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_CUSTO"})
		nPQuantSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_QUANT"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_INSUMO"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nCstIt2   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_CSTITM"})
		nPCusPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSPRD"})		
		nPCusImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSIMP"})
		nPIndPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRPROD"})
		nPIndImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRIMPR"})
		
		aColsPrd  := aClone(aCols)
		aColsDes  := aClone(aColsSV[2])
		aColsSub  := aClone(aColsSV[3])
		aColsRec  := aClone(aColsSV[4])
		
	ElseIf (nGet == 2) //Getdados de despesas
		nPValor   := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaDsp + "_VALOR"})
		nPDMTT    := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaDsp + "_DMTT"})
		nPDMTP    := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaDsp + "_DMTP"})		
		nPTipoD   := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaDsp + "_TIPOD"})
		nPQuant   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrga  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nCstItem  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_CSTITM"})
		nPDMT     := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_DMT"})
		nPSubCom  := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_SUBCOM"})
		nPCustoSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_CUSTO"})
		nPQuantSub:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliaSub + "_QUANT"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaSub + "_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_INSUMO"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nPCusPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSPRD"})		
		nPCusImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSIMP"})
		nPIndPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRPROD"})
		nPIndImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRIMPR"})

		aColsPrd  := aClone(aColsSV[1])
		aColsSub  := aClone(aColsSV[3])
		aColsDes  := aClone(aCols)
		aColsRec  := aClone(aColsSV[4])
		
	ElseIf (nGet == 3) //Getdados de subcomposicoes
		nPCustoSub:= aScan(aHeader,{|x| AllTrim(x[2]) == cAliaSub + "_CUSTO"})
		nPQuantSub:= aScan(aHeader,{|x| AllTrim(x[2]) == cAliaSub + "_QUANT"})
		nPSubCom  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaSub + "_SUBCOM"})
		nPValor   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_VALOR"})
		nPDMTT    := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_DMTT"})
		nPDMTP    := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_DMTP"})
		nPTipoD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == cAliaDsp + "_TIPOD"})
		nPQuant   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrga  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nCstItem  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_CSTITM"})
		nPDMT     := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliaIns + "_DMT"})
		nPRecurs  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_RECURS"})
		nPProdut2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_INSUMO"})
		nPQuant2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_QUANT"})
		nPCustd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_CUSTD"})
		nPGrOrg2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == cAliaIns + "_GRORGA"})
		nPCusPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSPRD"})		
		nPCusImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_CUSIMP"})
		nPIndPrd  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRPROD"})
		nPIndImp  := aScan(aHeader,{|x| AllTrim(x[2]) == cAliaIns + "_HRIMPR"})
		
		aColsPrd  := aClone(aColsSV[1])
		aColsDes  := aClone(aColsSV[2])
		aColsSub  := aClone(aCols)
		aColsRec  := aClone(aCols)
		
	EndIf

	If cAliasCU == "AJT"
		cAlias := "AJY"
	Else
		cAlias := "AJZ"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o calculo do coeficiente do transporte³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nGet == 1
		(cAlias)->(dbSetOrder(1))
		For nX:= 1 To Len(aCols)
			If cAliasCU == "AJT"
				(cAlias)->(MsSeek(xFilial(cAlias)+AF8->AF8_PROJET+AF8->AF8_REVISA+aCols[nX,nPProdut]))
			Else
				(cAlias)->(MsSeek(xFilial(cAlias)+aCols[nX,nPProdut]))
			EndIf
			If (cAlias)->&(cAlias + "_GRORGAO") == "F" .And. (cAlias)->&(cAlias + "_CALCTR") $ "23"
				nQtdUni	:= aCols[n][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_QUANT"  })]
				CalcTrans3(	aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_DMTX"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_TCDM"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_CUSTD"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_CAPM3" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_VELO"  })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_TPERC" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_TPTOT" })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_MT"    })],;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_PHM3"  })],;
				0,0,;
				@nQtdUni,;
				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_EMPOLA"  })] )


				aCols[nx][ascan(aHeader,{|x| alltrim(x[2])== cAliaIns + "_QUANT" })]:= NoRound(nQtdUni,nDecAE2QT)
			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPQuant > 0) .And. (nPCustd > 0)
		For nX:= 1 To Len(aColsPrd)
			nValDMT := 0
			If !aColsPrd[nX,Len(aColsPrd[nX])]
				Do Case
					Case aColsPrd[nX,nPGrOrga] == "A" //Equipamentos
						If (M->(&cCmpTipo) == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc) ,nDecCst )
						EndIf
						nCustoA+= nVlrCusto

					Case aColsPrd[nX,nPGrOrga] == "B" //Mao de Obra
						If (M->(&cCmpTipo) == "1") //Unitario
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]) ,nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc) ,nDecCst )
						EndIf
						nCustoB+= nVlrCusto

					Case aColsPrd[nX,nPGrOrga] == "E" .Or. Empty(aColsPrd[nX,nPGrOrga])//Materiais
						If M->(&cCmpTipo) != "1" .And. "E" $ PmsTPPrdE( M->(&cCmpTpPr) )
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc),nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]),nDecCst )
						EndIf
						nCustoE+= nVlrCusto

					Case aColsPrd[nX,nPGrOrga] == "F" //Transporte
						If (M->(&cCmpTipo) == "1") //Unitario
							nVlrCusto	:= pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant] * aColsPrd[nX,nPDMT]),nDecCst )
						Else
							nVlrCusto	:= pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant] * aColsPrd[nX,nPDMT])/nProduc,nDecCst )
						EndIf
						nCustoF	+= nVlrCusto

						// Considera como um material, inclusive se não foi informado um grupo orgao
					OtherWise
						If M->(&cCmpTipo) != "1" .And. "E"$PmsTPPrdE(M->(&cCmpTpPr))
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]/nProduc),nDecCst )
						Else
							nVlrCusto := pmsTrunca(cTrunca ,(aColsPrd[nX,nPCustd] * aColsPrd[nX,nPQuant]),nDecCst )
						EndIf
						nCustoE+= nVlrCusto
				EndCase

				// Atualiza o custo item do produto
				If nCstItem > 0                         
					// Se estiver com a getdados de insumo ativo
					If (nGet == 1)
						aCols[nx][nCstItem] := nVlrCusto
					EndIF
					// Atualiza o aColsSV. Este que contem todos os acols da dialog
					//aColsSV[1][nx][nCstItem] := nVlrCusto
				EndIf
			EndIf
		Next nX
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPValor > 0
		For nX:= 1 To Len(aColsDes)
			If !aColsDes[nX,Len(aColsDes[nX])]

				If aColsDes[nX,nPTipoD]="9999"
					nCustoF += aColsDes[nX,nPValor]
				Else
					nDespesas+= aColsDes[nX,nPValor]
				EndIf

			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das subcomposicoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPCustoSub > 0 .AND. nPSubCom > 0 .AND. nPQuantSub > 0
		If cAliasCU == "AJT"
			For nX:= 1 To Len(aColsSub)
				If !aColsSub[nX,Len(aColsSub[nX])]
					If M->AJT_TIPO != "1" .And. "E"$PmsTPPrdE(M->AJT_TPPRDE)
						//nCustoE += pmsTrunca(cTrunca ,ExecTemplate("CCTAJTCALC",.F.,.F.,{aColsSub[nX,nPSubCom],M->AJT_PROJET,M->AJT_REVISA,cTrunca }) * aColsSub[nX,nPQuantSub]/nProduc,nDecCst )
						nCustoE += pmsTrunca(cTrunca, aColsSub[nX,nPCustoSub] * aColsSub[nX,nPQuantSub] / nProduc, nDecCst )
					Else
						nCustoE += pmsTrunca(cTrunca, aColsSub[nX,nPCustoSub] * aColsSub[nX,nPQuantSub],nDecCst )
					EndIf
				EndIf
			Next nX
		Else
			For nX:= 1 To Len(aColsSub)
				If !aColsSub[nX,Len(aColsSub[nX])]
					If M->AEG_TIPO != "1" .And. "E" $ PmsTPPrdE(M->AEG_TPPRDE)
						nCustoE += pmsTrunca(cTrunca, aColsSub[nX,nPCustoSub] * aColsSub[nX,nPQuantSub]/nProduc,nDecCst )
					Else
						nCustoE += pmsTrunca(cTrunca, aColsSub[nX,nPCustoSub] * aColsSub[nX,nPQuantSub],nDecCst )
					EndIf
				EndIf
			Next nX
		EndIf
	EndIf
EndIf

//nValFerr := PmaFerram( nOpcFerr )
nValFerr := 0
If cAliasCU == "AJT"
	If M->AJT_FERRAM > 0
		nValFerr := nCustoB * M->AJT_FERRAM / 100
	Else
		nValFerr := 0
	EndIf
Else
	If M->AEG_FERRAM > 0
		nValFerr := nCustoB * M->AEG_FERRAM / 100
	Else
		nValFerr := 0
	EndIf
EndIf
nValFerr:=Round(nValFerr,nDecCst)

If (M->(&cCmpTipo) == "1") //Unitario
	nCustoD:= pmsTrunca( cTrunca, ( nCustoA + nCustoB + nCustoE + nCustoF + nValFerr + nDespesas + nCustosSub ), nDecCst )
Else
	If "E" $ PmsTPPrdE( M->(&cCmpTpPr) )
		nCustoD:= pmsTrunca( cTrunca, ( ( nCustoA + nCustoB + nCustoE + nValFerr + nDespesas + nCustosSub ) / M->(&cCmpQtde) ) + nCustoF, nDecCst )
	Else
		nCustoD:= pmsTrunca( cTrunca, ( ( nCustoA + nCustoB + nValFerr ) / M->(&cCmpQtde) ) + nCustoE + nCustoF + nDespesas + nCustosSub, nDecCst )
	EndIf
EndIf

RestArea(aArea)

Return(nCustoD)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAJVVLR   ³ Autor ³ Reynaldo Miyashita    ³ Data ³28-01-2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que calcula o valor da despesa	da tarefa com composicao³±± 
±±³          ³aux no template, duplicada a partir da PMSAFBVlr				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTAJVBVLR      										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAJVVLR()

Local nQuantTsk := ParamIxb[1]
Local nValor	 := ParamIxb[2]
Local lCompos	 := ParamIxb[3]
Local nRet    := 0
Local cPmsCust := SuperGetMv("MV_PMSCUST",.F.,"1")
Local cTpQuant  := IIf(Type("M->AF9_TPQUAN" ) == "U",AF9->AF9_TPQUAN  ,M->AF9_TPQUAN)

nQuantTsk := If(nQuantTsk==Nil,1,nQuantTsk)
nValor	:= If(nValor==Nil,1,nValor)
lCompos	:= If(lCompos==Nil,.F.,lCompos)

If !Empty(cTpQuant)
	cPmsCust	:= cTpQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for importacao de composicao deve calcular o valor       ³
//³ proporcional da quantidade do produto em relacao da tarefa  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lCompos
	nRet:= nQuantTsk * nValor
	//	nRet:= IIf(GetMV("MV_PMSCUST") == "2",nValor,nQuantTsk * nValor)
Else
	nRet:= IIf(cPmsCust == "1",nValor,nQuantTsk * nValor)
EndIf

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAJZDEP  º Autor ³Pedro Pereira Lima   º Data ³ 04/05/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo AJZ_DEPREC                 º±±
±±º          ³ Metodo de Calculo: Fundo de Reserva (Sinking Fund)	   	  º±±
±±º          ³ Formula: Vo x i + [(Vo-R)i / (1+i)^n -1]	onde:		      º±±
±±º          ³ Vo:= Valor Aquisicao							       		  º±±
±±º          ³ i := Taxa de Juros								       	  º±±
±±º          ³ R := Valor Residual			          					  º±±
±±º          ³ n := Vida Util em Anos					        		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT - Composicao Aux                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAJZDEP()  
Local cTipo     := ParamIxb[1]
//Local aHeaderCM	:= ParamIxb[2]
//Local aColsCM	:= ParamIxb[3]
Local nAquisicao:= M->AJZ_AQUISI
Local nVidaUtil := M->AJZ_VIDAUT
Local nHoraAno  := M->AJZ_HORANO
Local nJuros    := M->AJZ_JUROS / 100
Local nCoefManut:= M->AJZ_COEFMA
Local nResiduo	:= M->AJZ_RESIDU
Local nTxDepr	:= M->AJZ_TXDEPR
Local nRet		:= 0
Local nManut	:= 0
Local nDecCst	:= TamSX3("AJZ_VLJURO")[2]

Local cTpJur	:= IIf(M->AJZ_TPJUR$'12',M->AJZ_TPJUR,'1')

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

//nDeprec := (nAquisicao/(nVidaUtil * nHoraAno)) + (nAquisicao/(nVidaUtil * nHoraAno)) * (((1 + nJuros) ** nVidaUtil)-1)
If cTipo == "D"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o valor da depreciacao atraves da formula        ³
	//³Valor da Aquisicao * (Taxa de Juros / 100)				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := (nAquisicao - nResiduo) / (nVidaUtil * nHoraAno)   
	If nTxDepr > 0
		nRet *= nTxDepr
	EndIf	
ElseIf cTipo == "M"
	//nManut 	:= CCTCustoParc( aHeaderCM, aColsCM, "AEK" )[3]
	nRet 	:= ( ( nManut + (nAquisicao - nResiduo) ) * nCoefManut) / (nVidaUtil * nHoraAno)   
Else
	If cTpJur == "2"
		nRet := ( nAquisicao * nJuros ) / nHoraAno
	Else
		nRet := ((nAquisicao - nResiduo) / (nVidaUtil * nHoraAno)) * (((nVidaUtil * ( ( (1+nJuros)**nVidaUtil )*nJuros) ) / (((1+nJuros)**nVidaUtil)-1))-1)
	EndIf
EndIF

If ExistBlock("CCTAJZDEP")
	nRet := ExecBlock("CCTAJZDEP",.F.,.F.,{cTipo})
EndIf

Return(Round(nRet,nDecCst))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAJYDEP  º Autor ³Pedro Pereira Lima   º Data ³ 04/05/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gatilho para o calculo do campo AJY_DEPREC                 º±±
±±º          ³ Metodo de Calculo: Fundo de Reserva (Sinking Fund)	   	  º±±
±±º          ³ Formula: Vo x i + [(Vo-R)i / (1+i)^n -1]	onde:			     º±±
±±º          ³ Vo:= Valor Aquisicao							            		  º±±
±±º          ³ i := Taxa de Juros									         	  º±±
±±º          ³ R := Valor Residual			          							  º±±
±±º          ³ n := Vida Util em Anos					         				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT - Composicao Aux                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAJYDEP()  
Local cTipo     := ParamIxb[1]
Local nAquisicao:= M->AJY_AQUISI
Local nVidaUtil := M->AJY_VIDAUT
Local nHoraAno  := M->AJY_HORANO
Local nJuros    := M->AJY_JUROS / 100
Local nCoefManut:= M->AJY_COEFMA
Local nResiduo	:= M->AJY_RESIDU
Local nTxDepr	:= M->AJY_TXDEPR
Local nRet		:= 0
Local nDecCst	:= TamSX3("AJY_VLJURO")[2]

Local cTpJur	:= IIf(M->AJY_TPJUR$'12',M->AJY_TPJUR,'1')

If ! HasTemplate("CCT")
	Return
EndIf

ChkTemplate("CCT")

If cTipo == "D"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o valor da depreciacao atraves da formula        ³
	//³Valor da Aquisicao * (Taxa de Juros / 100)					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := (nAquisicao - nResiduo) / (nVidaUtil * nHoraAno)   
	If nTxDepr > 0
		nRet *= nTxDepr
	EndIf
ElseIf cTipo == "M"
	nRet := ((nAquisicao - nResiduo) * nCoefManut) / (nVidaUtil * nHoraAno)   
Else
	If cTpJur == "2"
		nRet := ( nAquisicao * nJuros ) / nHoraAno
	Else
		nRet := ((nAquisicao - nResiduo) / (nVidaUtil * nHoraAno)) * (((nVidaUtil * (((1+nJuros)**nVidaUtil)*nJuros)) / (((1+nJuros)**nVidaUtil)-1))-1)
	EndIf
EndIF

If ExistBlock("CCTAJYDEP")
	nRet := ExecBlock("CCTAJYDEP",.F.,.F.,{cTipo})
EndIf

Return(Round(nRet,nDecCst))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o   ³Pma205Ferram ³ Autor ³ Totvs                 ³ Data ³ 15.07.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o³ Calcula o valor de ferramenta que deve agregar a composicao   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PmaFerram( nOpc )
	Local aInsumos	:= {}
	Local nValor	:= 0
	Local nProduc   := 0
	Local nDecCst   := 0
	Local nPosCust	:= 0
	Local nPosInsu	:= 0
	Local nPosGrOr	:= 0
	Local nInc		:= 0
	Local nPosQtde	:= 0
	Local nProdun	:= 1
	Local nFerram	:= 0
	Local nGet		:= IIf( Type( "oFolder:nOption" ) == "U", 1, oFolder:nOption )

	If !Empty( aCols ) .AND. nGet == 1
		aInsumos := aCols
	Else
		aInsumos := aClone( aColsSV[1] )
	EndIf

	If nOpc == 1 // Composicao Auxiliar
		nDecCst		:= TamSX3( "AEG_CUSTO" )[2]
		nPosCust	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEH_CSTITM" } )
		nPosInsu	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEH_INSUMO" } )
		nPosGrOr	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEH_GRORGA" } )

		If M->AEG_TIPO == "2"
			nProdun := M->AEG_PRODUC
		EndIf

		nFerram := M->AEG_FERRAM
		If nPosCust > 0 .AND. nPosInsu > 0
			For nInc := 1 To Len( aInsumos )
				If aInsumos[nInc][nPosGrOr] == "B"
					nValor += aInsumos[nInc][nPosCust] * nFerram / 100
				EndIf
			Next
		EndIf
	ElseIf nOpc == 2 // Composicao Auxiliar do Projeto
		nDecCst		:= TamSX3( "AJT_CUSTO" )[2]
		nPosCust	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AJU_CSTITM" } )
		nPosInsu	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AJU_INSUMO" } )
		nPosGrOr	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AJU_GRORGA" } )

		If M->AJT_TIPO == "2"
			nProdun := M->AJT_PRODUC
		EndIf

		nFerram := M->AJT_FERRAM
		If nPosCust > 0 .AND. nPosInsu > 0
			For nInc := 1 To Len( aInsumos )
				If aInsumos[nInc][nPosGrOr] == "B"
					nValor += aInsumos[nInc][nPosCust] * nFerram / 100
				EndIf
			Next
		EndIf
	ElseIf nOpc == 3 // Tarefa do Projeto
		nDecCst		:= TamSX3( "AF9_CUSTO" )[2]
		nPosCust	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEL_CUSTD"  } )
		nPosInsu	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEL_INSUMO" } )
		nPosQtde	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEL_QUANT"  } )
		nPosGrOr	:= aScan( aHeaderSV[1], { |x| AllTrim( x[2] ) == "AEL_GRORGA" } )

		If M->AF9_TIPO == "2"
			nProdun := M->AF9_PRODUC
		EndIf

		nFerram := M->AF9_FERRAM
		If nPosCust > 0 .AND. nPosInsu > 0
			For nInc := 1 To Len( aInsumos )
				If aInsumos[nInc][nPosGrOr] == "B" // nCusto/nProdun + nCusto*nFerram
					nValor += (  aInsumos[nInc][nPosQtde] * aInsumos[nInc][nPosCust] ) * nFerram / 100
				EndIf
			Next
		EndIf
	EndIf
Return round(nValor, nDecCst)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTTrigg  ºAutor  ³Pedro Pereira Lima  º Data ³  18/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que substitui os gatilhos dos campos da tabela AJZ   º±±
±±º          ³quando houver o seguinte cenario:                           º±±
±±º          ³M->AJZ_RECURS <> Vazio E                                    º±±
±±º          ³M->AJZ_TPPARC == 2 (Parcelas nao-calculadas) E              º±±
±±º          ³M->AJZ_GRORGA == 'A'                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CCT - Composicoes Unicas                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTTrigg()
Local cTipoCalc		:= ParamIxb[1]
//Local cRetTrigg	:= ParamIxb[2] 
Local cCpoOrig		:= ParamIxb[2]
Local cCpoRet		:= ParamIxb[3]
Local nCalcRet		:= 0
Local lCadastro		:= Left( cCpoRet, 3 ) == "AJZ"
Local nManut		:= 0
Local nPosQtde		:= 0
Local nPosTipo		:= 0
Local nPosUnit		:= 0
Local nInc			:= 0
Local aArea			:= GetArea()

If lCadastro
	dbSelectArea("AJW")
	AJW->(dbSeek(xFilial("AJW")+M->AJZ_BCOMPO))
	If !Empty(M->AJZ_RECURS) .And. M->AJZ_TPPARC == '2' .And. M->AJZ_GRORGA == 'A'
		If cCpoRet == "AJZ_CUSTD"
			nCalcRet := IIf(AJW->AJW_DEPREC $ "13", M->AJZ_DEPREC, 0) +;
						IIf(AJW->AJW_JUROS  $ "13", M->AJZ_VLJURO, 0) +;
						IIf(AJW->AJW_MDO    $ "13", M->AJZ_MDO   , 0) +;
						IIf(AJW->AJW_MATERI $ "13", M->AJZ_MATERI, 0) +;
						IIf(AJW->AJW_MANUT  $ "13", M->AJZ_MANUT , 0)
			M->AJZ_CUSTD := nCalcRet
		ElseIf cCpoRet == "AJZ_CUSTIM"
			nCalcRet := IIf(AJW->AJW_DEPREC $ "23", M->AJZ_DEPREC, 0) +;
						IIf(AJW->AJW_JUROS  $ "23", M->AJZ_VLJURO, 0) +;
						IIf(AJW->AJW_MDO    $ "23", M->AJZ_MDO   , 0)
			M->AJZ_CUSTIM := nCalcRet
		ElseIf cCpoRet == "AJZ_AQUISI"
			nCalcRet := ((M->AJZ_AQUISI-M->AJZ_RESIDU)/(M->AJZ_VIDAUT*M->AJZ_HORANO))*M->AJZ_COEFMAN
		ElseIf cCpoRet == "AJZ_COEFMA"
			nCalcRet := ((M->AJZ_AQUISI-M->AJZ_RESIDU)/(M->AJZ_VIDAUT*M->AJZ_HORANO))*M->AJZ_COEFMAN
		ElseIf cCpoRet == "AJZ_COMBUS"
			nCalcRet := M->AJZ_POTENC * M->AJZ_VALCOM * M->AJZ_COMBUS
		ElseIf cCpoRet == "AJZ_HORANO"
			nCalcRet := ((M->AJZ_AQUISI-M->AJZ_RESIDU)/(M->AJZ_VIDAUT*M->AJZ_HORANO))*M->AJZ_COEFMAN
		ElseIf cCpoRet == "AJZ_RESIDU"
			nCalcRet := ((M->AJZ_AQUISI-M->AJZ_RESIDU)/(M->AJZ_VIDAUT*M->AJZ_HORANO))*M->AJZ_COEFMAN
		ElseIf cCpoRet == "AJZ_VALCOM"
			nCalcRet := M->AJZ_POTENC * M->AJZ_VALCOMB * M->AJZ_COMBUST
		ElseIf cCpoRet == "AJZ_VIDAUT"
			nCalcRet := ((M->AJZ_AQUISI-M->AJZ_RESIDU)/(M->AJZ_VIDAUT*M->AJZ_HORANO))*M->AJZ_COEFMAN
		Else
			nCalcRet := &('M->' + cCpoRet)
		EndIf
	Else
		If !Empty(cTipoCalc)
			If ExistTemplate("CCTAJZDEP")
				nCalcRet := ExecTemPlate("CCTAJZDEP",.F.,.F.,{cTipoCalc})
				
				// Acrescenta o valor do aCols no calculo da manutencao.
				If cTipoCalc == "M"
					nPosTipo	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_TPPARC" } )
					nPosQtde	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_QUANT"  } )
					nPosUnit	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_UNITAR" } )

					aColsCM := oGetDados:aCols
					For nInc := 1 To Len( aColsCM )
						If aColsCM[nInc][nPosTipo] = "N"
							nCalcRet	+= (aColsCM[nInc][nPosQtde] * aColsCM[nInc][nPosUnit])
						EndIf
					Next
				EndIf
			EndIf
		Else
//conout( 'CCTTrigg' )
//conout( 'AJZ_BCOMPO: "'+M->AJZ_BCOMPO+'"'+IIf(AJW->(Eof()),' Err','') )
//conout( 'AJZ_TPPARC: "'+M->AJZ_TPPARC+'"' )
//conout( 'AJZ_DEPREC: '+str(M->AJZ_DEPREC)+IIf(valtype(AJW->AJW_DEPREC)=="C" .And. AJW->AJW_DEPREC$'13', 'S', 'N' ) )
//conout( 'AJZ_VLJURO: '+str(M->AJZ_VLJURO)+IIf(valtype(AJW->AJW_JUROS )=="C" .And. AJW->AJW_JUROS $'13', 'S', 'N' ) )
//conout( 'AJZ_MDO   : '+str(M->AJZ_MDO   )+IIf(valtype(AJW->AJW_MDO   )=="C" .And. AJW->AJW_MDO   $'13', 'S', 'N' ) )
//conout( 'AJZ_MATERI: '+str(M->AJZ_MATERI)+IIf(valtype(AJW->AJW_MATERI)=="C" .And. AJW->AJW_MATERI$'13', 'S', 'N' ) )
//conout( 'AJZ_MANUT : '+str(M->AJZ_MANUT )+IIf(valtype(AJW->AJW_MANUT )=="C" .And. AJW->AJW_MANUT $'13', 'S', 'N' ) )
			Do Case
				Case cCpoRet == "AJZ_MATERI"
			   		nCalcRet := M->AJZ_POTENC*M->AJZ_VALCOM*M->AJZ_COMBUS
					// Acrescenta o valor do aCols no calculo do material.
					nPosTipo	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_TPPARC" } )
					nPosQtde	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_QUANT"  } )
					nPosUnit	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEK_UNITAR" } )

					aColsCM := oGetDados:aCols
					For nInc := 1 To Len( aColsCM )
						If aColsCM[nInc][nPosTipo] = "M"
							nCalcRet	+= (aColsCM[nInc][nPosQtde] * aColsCM[nInc][nPosUnit])
						EndIf
					Next
			   	Case cCpoRet == "AJZ_CUSTD"
			   		If M->AJZ_GRORGA == 'A' .And. M->AJZ_TPPARC $ '12'
						nCalcRet := IIf(AJW->AJW_DEPREC $ "13", M->AJZ_DEPREC, 0) +;
									IIf(AJW->AJW_JUROS  $ "13", M->AJZ_VLJURO, 0) +;
									IIf(AJW->AJW_MDO    $ "13", M->AJZ_MDO   , 0) +;
									IIf(AJW->AJW_MATERI $ "13", M->AJZ_MATERI, 0) +;
									IIf(AJW->AJW_MANUT  $ "13", M->AJZ_MANUT , 0)
					Else
						nCalcRet := M->AJZ_CUSTD
					EndIf

					M->AJZ_CUSTD := nCalcRet
			   	Case cCpoRet == "AJZ_CUSTIM" .And. M->AJZ_GRORGA == 'A'
					If M->AJZ_GRORGA == 'A' .And. M->AJZ_TPPARC $ '12'
						nCalcRet := IIf(AJW->AJW_DEPREC $ "23", M->AJZ_DEPREC, 0) +;
									IIf(AJW->AJW_JUROS  $ "23", M->AJZ_VLJURO, 0) +;
									IIf(AJW->AJW_MDO    $ "23", M->AJZ_MDO   , 0)
					Else
						nCalcRet := M->AJZ_CUSTIM
					EndIf

					M->AJZ_CUSTIM := nCalcRet
			EndCase	   	 
		EndIf
	EndIf
Else
	If !Empty(M->AJY_RECURS) .And. M->AJY_TPPARC == '2' .And. M->AJY_GRORGA == 'A'
		If cCpoRet == "AJY_CUSTD"
			nCalcRet := IIf(AF8->AF8_DEPREC $ "13", M->AJY_DEPREC, 0) +;
						IIf(AF8->AF8_JUROS  $ "13", M->AJY_VLJURO, 0) +;
						IIf(AF8->AF8_MDO    $ "13", M->AJY_MDO   , 0) +;
						IIf(AF8->AF8_MATERI $ "13", M->AJY_MATERI, 0) +;
						IIf(AF8->AF8_MANUT  $ "13", M->AJY_MANUT , 0)
			M->AJY_CUSTD := nCalcRet
		ElseIf cCpoRet == "AJY_CUSTIM"
			nCalcRet := IIf(AF8->AF8_DEPREC $ "23", M->AJY_DEPREC, 0) +;
						IIf(AF8->AF8_JUROS  $ "23", M->AJY_VLJURO, 0) +;
						IIf(AF8->AF8_MDO    $ "23", M->AJY_MDO   , 0)
			M->AJY_CUSTIM := nCalcRet
		ElseIf cCpoRet == "AJY_AQUISI"
			nCalcRet := ((M->AJY_AQUISI-M->AJY_RESIDU)/(M->AJY_VIDAUT*M->AJY_HORANO))*M->AJY_COEFMAN
		ElseIf cCpoRet == "AJY_COEFMA"
			nCalcRet := ((M->AJY_AQUISI-M->AJY_RESIDU)/(M->AJY_VIDAUT*M->AJY_HORANO))*M->AJY_COEFMAN
		ElseIf cCpoRet == "AJY_COMBUS"
			nCalcRet := M->AJY_POTENC * M->AJY_VALCOM * M->AJY_COMBUS
		ElseIf cCpoRet == "AJY_HORANO"
			nCalcRet := ((M->AJY_AQUISI-M->AJY_RESIDU)/(M->AJY_VIDAUT*M->AJY_HORANO))*M->AJY_COEFMAN
		ElseIf cCpoRet == "AJY_RESIDU"
			nCalcRet := ((M->AJY_AQUISI-M->AJY_RESIDU)/(M->AJY_VIDAUT*M->AJY_HORANO))*M->AJY_COEFMAN
		ElseIf cCpoRet == "AJY_VALCOM"
			nCalcRet := M->AJY_POTENC * M->AJY_VALCOMB * M->AJY_COMBUST
		ElseIf cCpoRet == "AJY_VIDAUT"
			nCalcRet := ((M->AJY_AQUISI-M->AJY_RESIDU)/(M->AJY_VIDAUT*M->AJY_HORANO))*M->AJY_COEFMAN
		Else
			nCalcRet := &('M->' + cCpoRet)
		EndIf		
	Else
		If !Empty(cTipoCalc)
			If ExistTemplate("CCTAJYDEP")
				nCalcRet := ExecTemPlate("CCTAJYDEP",.F.,.F.,{cTipoCalc})
				
				// Acrescenta o valor do aCols no calculo da manutencao.
				If cTipoCalc == "M"
					nPosTipo	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_TPPARC" } )
					nPosQtde	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_QUANT"  } )
					nPosUnit	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_UNITAR" } )
					aColsCM 	:= oGetDados:aCols

					For nInc := 1 To Len( aColsCM )
						If aColsCM[nInc][nPosTipo] = "N"
							nCalcRet	+= (aColsCM[nInc][nPosQtde] * aColsCM[nInc][nPosUnit])
						EndIf
					Next
				EndIf
			EndIf
		Else
			Do Case
				Case cCpoRet == "AJY_MATERI"
			   		nCalcRet := M->AJY_POTENC*M->AJY_VALCOM*M->AJY_COMBUS
					// Acrescenta o valor do aCols no calculo do material.
					nPosTipo	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_TPPARC" } )
					nPosQtde	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_QUANT"  } )
					nPosUnit	:= aScan( aHeaderCM, { |x| AllTrim( x[2] ) == "AEM_UNITAR" } )
					aColsCM 	:= oGetDados:aCols

					For nInc := 1 To Len( aColsCM )
						If aColsCM[nInc][nPosTipo] = "M"
							nCalcRet	+= (aColsCM[nInc][nPosQtde] * aColsCM[nInc][nPosUnit])
						EndIf
					Next
			   		
			   	Case cCpoRet == "AJY_CUSTD" .AND. M->AJY_GRORGA == 'A' .And. M->AJY_TPPARC $ '12'
					nCalcRet := IIf(AF8->AF8_DEPREC $ "13", M->AJY_DEPREC, 0) +;
								IIf(AF8->AF8_JUROS  $ "13", M->AJY_VLJURO, 0) +;
								IIf(AF8->AF8_MDO    $ "13", M->AJY_MDO   , 0) +;
								IIf(AF8->AF8_MATERI $ "13", M->AJY_MATERI, 0) +;
								IIf(AF8->AF8_MANUT  $ "13", M->AJY_MANUT , 0)

					If !Empty( M->AJY_RECURS )
						M->AJY_CUSTD := nCalcRet
					EndIf
					
		   		Case cCpoRet == "AJY_CUSTIM" .AND. M->AJY_GRORGA == 'A' .And. M->AJY_TPPARC $ '12'
					nCalcRet := IIf(AF8->AF8_DEPREC $ "23", M->AJY_DEPREC, 0) +;
								IIf(AF8->AF8_JUROS  $ "23", M->AJY_VLJURO, 0) +;
								IIf(AF8->AF8_MDO    $ "23", M->AJY_MDO   , 0)

					If !Empty( M->AJY_RECURS )
						M->AJY_CUSTIM := nCalcRet
					EndIf

			EndCase	   	 
		EndIf
	EndIf
EndIf

RestArea(aArea)
oEnch1:Refresh()
oEnch2:Refresh()

Return nCalcRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTCustoParcºAutor  ³Totvs              º Data ³  31/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o custo de determinada parcela do acols.         	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CCT - Composicoes Unicas                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CCTCustoParc( aHeaderAux, aColsAux, cAlias )
	Local aCusto	:= {}
	Local nCstItem	:= 0
	Local nInc		:= 0
	Local nManut	:= 0
	Local nMateri	:= 0
	Local nMDO		:= 0
	Local nPosQtde	:= 0
	Local nPosTipo	:= 0
	Local nPosUnit	:= 0
	Local nTotal	:= 0
	
	Default aColsAux	:= {}
	Default aHeaderAux	:= {}
	Default cAlias		:= ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aCusto - array com os custos conforme as parcelas³
	//³-------------------------------------------------³
	//³1- Mao de Obra                                   ³
	//³2- Material                                      ³
	//³3- Manutencao                                    ³
	//³4- Todas                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCusto 		:= { 0, 0, 0, 0 }

	nPosTipo	:= aScan( aHeaderAux, { |x| AllTrim( x[2] ) == cAlias + "_TPPARC" } )
	nPosQtde	:= aScan( aHeaderAux, { |x| AllTrim( x[2] ) == cAlias + "_QUANT"  } )
	nPosUnit	:= aScan( aHeaderAux, { |x| AllTrim( x[2] ) == cAlias + "_UNITAR" } )

	If nPosTipo > 0 .AND. nPosQtde > 0 .AND. nPosUnit > 0
		For nInc := 1 To Len( aColsAux )
			nCstItem	:= aColsAux[nInc][nPosQtde] * aColsAux[nInc][nPosUnit]
			aCusto[4]	+= nCstItem									// Total Parcelas
			If aColsAux[nInc][nPosTipo] = "H"						// Mao de Obra
				aCusto[1]	+= nCstItem
			ElseIf aColsAux[nInc][nPosTipo] = "M"					// Material
				aCusto[2]	+= nCstItem
			ElseIf aColsAux[nInc][nPosTipo] = "N"					// Manutencao
				aCusto[3]	+= nCstItem
			EndIf
		Next
	EndIf
Return aCusto
