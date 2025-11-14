#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISP010.CH"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISP010   ³ Autor ³ Marco Bianchi         ³ Data ³ 31/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 5:          ³±±
±±³          ³ Resumo dos Livros Fiscais                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FISP010()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = { cClick, aCabec, aValores, aAlinha, cTexto }      ³±±
±±³          ³ cClick   = Funcao p/ execucao do duplo-click no browse     ³±±
±±³          ³ aCabec   = Array contendo o cabecalho                	  ³±±
±±³          ³ aValores = Array contendo os valores da lista       		  ³±±
±±³          ³ aAlinha  = Alinhamento de cada coluna do aCabec    		  ³±±
±±³          ³            {"LEFT","TIGHT","CENTER"}             		  ³±±
±±³          ³ cTexto   = Texto a ser apresentado abaixo do grid.    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISP010()

Local aRet     := {}
Local aApurado := {}
Local lEnd	   :=.f.
Local nI       := 0
Local aCabec   := {STR0001,STR0002,STR0003,STR0004,STR0005,STR0006}	// "CFO"###"Vl.Contabil"###"Base"###"Tributado"###"Isentas"###"Outras"
Local aValICM  := {}
Local aValIPI  := {}
Local cMes     := StrZero(Month(dDataBase),2)
Local cAno     := Substr(DTOC(dDataBase),9,2)
Local dDataIni := CTOD("01/"+cMes+"/"+cAno)
Local dDataFim := CTOD(StrZero(F_ULTDIA(dDataBase),2)+"/"+cMes+"/"+cAno)
Local cResumo  := ""
Local nCredito := 0
Local nDebito  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("FISP010",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apuracao do ICMS                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aApurado:=ResumeF3("IC",dDataIni,dDataFim,"*",.F.,.T.,0,@lEnd, , , , , , , , , , , , , , , ,.F.)	

For nI := 1 to Len(aApurado)           
	Aadd(aValICM, {aApurado[nI][01],Transform(aApurado[nI][11],"@E 999,999,999.99"),;
	Transform(aApurado[nI][03],"@E 999,999,999.99"),Transform(aApurado[nI][04],"@E 999,999,999.99"),;
	Transform(aApurado[nI][05],"@E 999,999,999.99"),Transform(aApurado[nI][06],"@E 999,999,999.99")})
	
	If mv_par01 == 1
		nTipo := Val(Substr(aApurado[nI][01],1,1))
		If nTipo >= 5
			nDebito += aApurado[nI][04]
		Else
			nCredito +=	aApurado[nI][04]
		EndIf
	EndIf
	
Next

If Empty(aValICM)
	Aadd(aValICM, {'' , 0 , 0 , 0 , 0 , 0} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apuracao do IPI                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aApurado:=ResumeF3("IP",dDataIni,dDataFim,"*",.F.,.T.,0,@lEnd, , , , , , , , , , , , , , , ,.F.)	

For nI := 1 to Len(aApurado)           
	Aadd(aValIPI, {aApurado[nI][01],Transform(aApurado[nI][11],"@E 999,999,999.99"),;
	Transform(aApurado[nI][03],"@E 999,999,999.99"),Transform(aApurado[nI][04],"@E 999,999,999.99"),;
	Transform(aApurado[nI][05],"@E 999,999,999.99"),Transform(aApurado[nI][06],"@E 999,999,999.99")})

	If mv_par01 == 2
		nTipo := Val(Substr(aApurado[nI][01],1,1))
		If nTipo >= 5
			nDebito += aApurado[nI][04]
		Else
			nCredito +=	aApurado[nI][04]
		EndIf
	EndIf
	
Next


If Empty(aValIPI)
	Aadd(aValIPI, {'' , 0 , 0 , 0 , 0 , 0} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cResumo :=  STR0007 + Transform(nDebito,"@E 999,999,999.99") + Space(10) +;	// "Debito: "
			STR0008 + Transform(nCredito,"@E 999,999,999.99")+	Space(10) +;	// "Credito: "
			STR0009 + Transform(nDebito-nCredito,"@E 999,999,999.99")			// "Saldo (D-C): "



If mv_par01 == 1
	aRet := {/*cClick*/, aCabec, aValICM, {"LEFT","RIGHT","RIGHT","RIGHT","RIGHT","RIGHT"},cResumo} 
Else
	aRet := {/*cClick*/, aCabec, aValIPI, {"LEFT","RIGHT","RIGHT","RIGHT","RIGHT","RIGHT"},cResumo} 
EndIf

 
Return aRet