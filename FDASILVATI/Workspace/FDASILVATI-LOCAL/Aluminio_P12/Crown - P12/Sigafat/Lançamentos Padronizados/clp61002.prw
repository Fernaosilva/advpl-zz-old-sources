#include "rwmake.ch"

User Function CLP61002()

SetPrvt("_nArea,_nIndex,_nRecno,_nValor,_lp61002,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CLP61002 ³ AUTOR ³ Luciano Barra	  		³ Data ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Lancamento Padrao 610/02 - Valor ICMS				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Faturamento - Crown Embalagens Alumínio                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis I.    	  ³16/02/00³Inclusao contabilizacao venda sucata 		  ³±±
±±³	Pedro		  ³13/06/00³Valid. tambem para Devolucao p/ nao dupl. LP  ³±±
±±³               ³        ³do ICMS e realizado pelo LP 610-11 			  ³±±
±±³	Ewerton    	  ³03/07/02³Conversão para AP6.		  			          ³±±
±±³	Felipe   	  ³13/12/05³Inserido calculo do Icms para Tes 535	      ³±±
±±³	Katia Bugov	  ³02/06/08³Revisao Protheus 10 - Padronização variaveis  ³±±
±±³	      	      ³        ³Uso correto de GetArea()/RestArea()           ³±±
±±³	Cristiane  	  ³09/04/09³Tratamento para o TES 798                     ³±±
±±³ Allan Bonfim  ³08/02/10³Tratamento para o TES 541                     ³±± 
±±³	Allan Bonfim  ³10/03/10³ Tratamento para o TES 862 - Chamado 192198   ³±±  
±±³	Allan Bonfim  ³17/08/10³ Tratamento para o TES 529 - Chamado 202200   ³±±
±±³ Ricardo Lima  ³23/09/14³ Tratamento para o TES 584 - Chamado  303299  ³±±
±±³ Ricardo Lima  ³23/09/14³ Tratamento para o TES 555 - Chamado  308015  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Ricardo Lima  ³14/01/15³ Tratamento  TES 777/564/555 Chamado   312843 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Ricardo Lima  ³15/01/15³ Tratamento para TES  502     Chamado  310375 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Ricardo Lima  ³14/09/15³Tratamento para TES 819 por parametro Ch330399³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

_nArea  := GetArea()
_nRecno := Recno()
_nValor := 0
_lp61002 := GetMv("CE_LP61001")  //RICARDO LIMA - 14/09/15

If !SD2->D2_TIPO$"BD"
	If SA1->A1_TIPO <> "X" .And. SF4->F4_CODIGO <> "521"
		If Substr(SD2->D2_CF,2,3) <> "949" .AND. Substr(SD2->D2_CF,2,3) <> "552" .AND. Substr(SD2->D2_CF,2,3) <> "901"
			_nValor := SD2->D2_VALICM
		EndIf
	EndIf
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ RICARDO LIMA - 14/01/15                      ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ RICARDO LIMA - 28/10/14                      ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ RICARDO LIMA - 23/09/14                      ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
*----------------------------------------------*
* Alterado por Allan Bonfim 17/08/2010         *
*----------------------------------------------*
*----------------------------------------------*
* Alterado por Allan Bonfim 10/03/2010         *
*----------------------------------------------*
*----------------------------------------------*
* Alterado por Allan Bonfim - 08/02/2010       *
*----------------------------------------------*
*----------------------------------------------*
* Alterado por Cristiane - 09/04/2009          *
*----------------------------------------------*  
If Substr(SD2->D2_CF,2,3)=="949".AND. SD2->D2_TES $ _lp61002 //"519/535/798/541/862/529/777/564/555/502" // RICARDO LIMA - 14/09/15   
*----------------------------------------------*
	_nValor := SD2->D2_VALICM
EndIf

RestArea(_nArea)
DbGoto(_nRecno)

Return(_nValor)
