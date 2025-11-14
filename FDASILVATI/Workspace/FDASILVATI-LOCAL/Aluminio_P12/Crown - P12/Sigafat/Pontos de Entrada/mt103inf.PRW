#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT103INF ³ Autor ³ CRISTIANE GIABARDO    ³ Data ³ 29.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para buscar a descricao do pedido de venda ±±
±±³          ³ para produto generico.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 	 	  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom  						  		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Marion      ³17/07/07³ Projeto CEMA      				              ³±±
±±³Marion      ³27/10/08³ Projeto Aruma        				              ³±±
±±³Alberto     ³06/12/10³ Projeto Ponta Grossa.Passou a utilizar o        ³±±
±±³		       ³	    ³ parametro CE_FILLATA que controlam as filiais	  ³±±  
±±³			   ³	    ³ que produzem latas.                          	  ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT103INF()

 //Alberto-06/12/10- Projeto Ponta Grossa
 //Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-06/12/10- Projeto Ponta Grossa

Local _nPosLocal := 0
Local _cCRWAlias := Alias()
Local _nCRWOrder := IndexOrd()
Local _nCRWRecno := Recno()  

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//IF SD2->D2_COD="999999" .AND. SF4->F4_PODER3="D" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL = "0201" 
//---------------------------------
// Marion 27/10/08 - Projeto Aruma
//---------------------------------
//--------------------------------
// Alberto 06/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas 
//--------------------------------
//IF SD2->D2_COD="999999" .AND. SF4->F4_PODER3="D" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL $ "0102/0301"
IF SD2->D2_COD="999999" .AND. SF4->F4_PODER3="D" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata
//---------------------------------
*-------------------------------------------*
	DbSelectArea("SC6")
	DbSetOrder(1) 
	If DbSeek(xFilial('SC6')+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)   
   		_nPosLocal   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_CDESCRI"})
   		aCols[n,_nPosLocal] := SC6->C6_DESCRI
	Endif
ENDIF

DbSelectArea(_cCRWAlias)
DbSetOrder(_nCRWOrder)
DbGoTo(_nCRWRecno)

Return