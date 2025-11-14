#include "rwmake.ch"     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUFIN37³AUTOR: ³ Alex Borges           ³DATA: ³ 23/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO:³ Programa utilizado no LP 596, 588 p/ determinar a conta    ³±±
±±³          ³ contabil											          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges³23/04/14³294252  ³ Desenvolvimento da rotina              ³±±
±±³ Luiz Cesar ³08/08/16³350292  ³ Correcao contas ncc                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN37()  

// Luiz Cesar  - 08/08/2016 -chamado 340292
Local cRet := ""
Local nTamTit		:=	TamSx3 ("E5_PREFIXO")[1]+TamSx3 ("E5_NUMERO")[1]+TamSx3 ("E5_PARCELA")[1]+TamSx3 ("E5_TIPO")[1]
Local _cNaturez := SE5->E5_NATUREZ
Local aAreaSB5   := GetArea("SB5")

If ALLTRIM(SE5->E5_TIPO) = 'NF'
	cFilOrig := SE5->E5_FILORIG 
	cNumTit  := SUBSTR(SE5->E5_DOCUMEN,4,9)
	cPrefixo := SUBSTR(SE5->E5_DOCUMEN,1,3)
	cTipo    := ALLTRIM(SUBSTR(SE5->E5_DOCUMEN,14,3))
	cCliente := SE5->E5_FORNADT
	cLoja	 := SE5->E5_LOJAADT 
// Luiz Cesar  - 08/08/2016 -chamado 340292
	IF SE5->E5_MOTBX="CMP"
	   DbSelectArea ("SE5")
	   SE5->(DbSetOrder (7))
	   If SE5->(DbSeek ( xFilial("SE5")+SubStr (SE5->E5_DOCUMEN, 1, nTamTit)+SE5->E5_FORNADT+SE5->E5_LOJAADT) )
          _cNaturez := SE5->E5_NATUREZ
	   endif	
	Endif   	
Else
	cFilOrig := SE5->E5_FILORIG 
	cNumTit  := SE5->E5_NUMERO
	cPrefixo := SE5->E5_PREFIXO
	cTipo    := ALLTRIM(SE5->E5_TIPO)
	cCliente := SE5->E5_CLIFOR
	cLoja	 := SE5->E5_LOJA
EndIf

DbSelectArea("SF1")
DbSetOrder(1)
// Verifica se o titulo gerado é devolução
If DbSeek(cFilOrig+cNumTit+cPrefixo+cCliente+cLoja)
   If SF1->F1_TIPO == "D" 
      cRet := "1120189"
   Else
// Luiz Cesar  - 08/08/2016 -chamado 340292
	  // Caso nao for devolucao contabiliza como Adiantamento
//	  cRet := "2160391" 
      cRet := IF(_cNATUREZ="110","2160392","1120196")
   EndIf
Else
	// Se for compensação de NCC
// Luiz Cesar  - 08/08/2016 -chamado 340292
	If cTipo = "NCC"
//		cRet := "2160391"                           
       cRet := IF(_cNATUREZ="110","2160392","1120196")	
		
	EndIF
	
    // Se for compensação de Adiantamento
	If cTipo = "RA"
		cRet := "2160321"	
	EndIf
EndIf
              
RestArea(aAreaSB5)
Return cRet
