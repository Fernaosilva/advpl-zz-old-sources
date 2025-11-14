#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MT120GRV  ³AUTOR: ³Katia Bugov (JMJ)      ³DATA: ³ 28/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³Ponto de entrada para gravar o solicitante no pedido e AE   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Suprimentos / Controladoria - Aluminio                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³12/09/11³ PROJETO SPARE PARTS CONSOLIDADO - Chamado:   ³±±
±±³               ³        ³ (229311) - Valida se a SC selecionada sera   ³±±
±±³               ³        ³ emprestada de outra filial                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³09/02/12³ Qdo for A.E. pegar o solicitante que esta    ³±±
±±³               ³        ³ entrando com o pedido. Chamado 237585        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function MT120GRV()

_aAreaC7  := GetArea()
_aAreaC1  := SC1->(GetArea())
_nPosSoli := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C7_CRWSOLI"})
_nPosSc   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C7_NUMSC"})
_nPosit   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C7_ITEMSC"})
_lRet     := .T.

For _ni:=1 To Len(aCols) 
*---------------------------------------------------*
* Cristiane                                               *
*---------------------------------------------------*
    If nTipoPed == 2
		ACOLS[_ni,_nPosSoli] :=	ACOLS[_ni,_nPosSoli] 
    Else
*---------------------------------------------------*    
	 If aCols[_ni,Len(aHeader)+1] = .F. 

		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1")+aCols[_ni,_nPosSc]+aCols[_ni,_nPosit])		    
		
			ACOLS[_ni,_nPosSoli] := SC1->C1_SOLICIT
		      
			//Felipe 12/09/2011 - PROJETO SPARE PARTS CONSOLIDADO - Nao permite incluir PC utilizando uma SC com status de emprestimo
			If SC1->C1_A_EMPRE == "S"
				Aviso( "Não Permitido" , "A SC " + SC1->C1_NUM + " item " + SC1->C1_ITEM + " não pode ser utilizada pois foi solicitado empréstimo para outra planta. Processo será cancelado !", {"Ok"} )      
				_lRet := .F.
			EndIf
		  
		Endif

	 EndIf
	EndIf 
  Next

RestArea(_aAreaC1)
RestArea(_aAreaC7)

Return(_lRet)