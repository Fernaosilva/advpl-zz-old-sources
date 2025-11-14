#include "rwmake.ch"

User Function CLP65008()

SetPrvt("_NAREA,_NINDEX,_NRECNO,_NVALOR,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CLP65008  ³AUTOR: ³Luciano Barra          ³ DATA ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Lancamento Padrao 650/02        						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Lancamento Padrao 650/02                     		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³  Trata Importacao COMPRAS TOTAL                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.   	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 	        		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³³ E.Arcieri    ³05/01/00³ Tratar Nostas Fiscais de Entrada da Preferred³±±
±±³(Paiom)        ³        ³ Machinery com TES 079                        ³±±
±±³	Ewerton       ³03/07/02³ Conversão para AP6. 	              	      ³±± 
±±³	Cristiane     ³16/01/07³Tratamento para cal.dif.ICMS p/ CEA           ³±±
±±³	MARION        ³17/07/07³Projeto CEMA                                  ³±±
±±³ Allan Bonfim  ³27/10/09³Somar o frete no Total                        ³±±
±±³               ³        ³EMPRESA - CEMA AMAZONIA                       ³±±  
±±³ Allan Bonfim  ³23/06/10³Descontar o ISS do Total - Chamado 198905     ³±±
±±³ Michele Silva ³13/07/11³Considerar o vr do desconto - Chamado 219490  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³25/04/16³CORRIGI CODIGO DO FORNECEDOR - Chamado 345339 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

_nArea  := Select()
_nIndex := IndexOrd()
_nRecno := Recno()
_nValor := 0

DbSelectArea("SE2")
DbSetOrder(6)
DbSeek(xFilial("SE2") + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_SERIE + SD1->D1_DOC)

DbSelectArea("SED")
DbSetOrder(1)
DbSeek(xFilial("SED") + SE2->E2_NATUREZ)

If SA2->A2_COD <> "007846"  .and. SD1->D1_Tes<>"007"     // Trata ALCAN e Imobilizado  // RICARDO LIMA - 25/04/2016
	//If SD1->D1_TES <> "019"           // Trata ELETROPAULO
	If SA2->A2_TIPO <> "X"
		If Substr(SD1->D1_CF,2,3) <> "949" .AND. Subs(SD1->D1_CF,2,3) <> "912" .AND. Subs(SD1->D1_CF,2,3) <> "916" ;
			.And. Subs(SD1->D1_CF,2,3) <> "917" .AND. Subs(SD1->D1_CF,2,3) <> "920" // Donizete 14/02/03
			If SED->ED_CALCINS <> "S" .and.  SED->ED_CALCIRF <> "S"  // Trata
                *-------------------------------------------*
                * Alterado por Marion em 17/07/07 - Projeto CEMA *
                *-------------------------------------------*              
				//If SD1->D1_TES <> "155" .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0202" 
				If SD1->D1_TES <> "155" .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"
                *-------------------------------------------*
					// a contabilizacao do IRRF ou INSS - Carlos 23/09/99
					If SF4->F4_CREDICM == "S" .Or. !Empty(SF1->F1_FRETE)
						_nValor := SD1->D1_TOTAL - SD1->D1_VALDESC 
					Else
						_nValor := SD1->D1_TOTAL - SD1->D1_VALDESC   //13/07/11 MICHELE - ACRESCENTO DESCONTO
					EndIf
				EndIf
			Endif
		EndIf
	EndIf
	//EndIf
EndIf

If SD1->D1_Tes == "007"
	_nValor := SD1->D1_Total + SD1->D1_ValIPI 
EndIf

//*** ALTERADO POR MARCOS CÉSAR - CONCEITO EMPRESA/FILIAL ***//
*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*              
//If (SM0->M0_CODIGO=="02" .AND. SM0->M0_CODFIL == "02") .AND. SF4->F4_IPI=="S" //If SM0->M0_CODIGO=="22" .AND. SF4->F4_IPI=="S" 
If (SM0->M0_CODIGO=="01" .AND. SM0->M0_CODFIL == "03") .AND. SF4->F4_IPI=="S" //If SM0->M0_CODIGO=="22" .AND. SF4->F4_IPI=="S"   
*-------------------------------------------*              
	_nValor := SD1->D1_Total + SD1->D1_ValIPI 
EndIf

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*              
//If (SM0->M0_CODIGO=="02" .AND. SM0->M0_CODFIL == "02") .AND. SD1->D1_TES $ '058/019/066/155/002/024/025/029/048/043'  // *** Felipe em 14/02/06 -> Ajustes Aracaju 
If (SM0->M0_CODIGO=="01" .AND. SM0->M0_CODFIL == "03") .AND. SD1->D1_TES $ '058/019/066/155/002/024/025/029/048/043'  // *** Felipe em 14/02/06 -> Ajustes Aracaju
*-------------------------------------------*              
//	_nvalor := SD1->D1_TOTAL - (SF1->F1_ISS + SF1->F1_IRRF + SF1->F1_INSS + SF1->F1_VALPIS + SF1->F1_VALCOFI + SF1->F1_VALCSLL)
	_nValor := SD1->D1_TOTAL - (SD1->D1_VALISS + SD1->D1_VALPIS + SD1->D1_VALCOF + SD1->D1_VALCSLL) 
EndIf                  

*-------------------------------------------------------------------* 
* Alterado por Allan Bonfim - 23/06/2010                            *
*-------------------------------------------------------------------*

IF SM0->M0_CODIGO+SM0->M0_CODFIL='0101' .AND. SD1->D1_TES$'454'
   _nValor := _nValor + SD1->D1_TOTAL 
Endif
*-------------------------------------------------------------------*

//*** Tratamento de IRRF e INSS  -  Marion 03/11/03
_nValor := _nValor - SD1->D1_VALINS 
_nValor := _nValor - SD1->D1_VALIRR 
                                                                                   
/*-------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 27/10/2009                      *
*--------------------------------------------------------------*/
_nValor := _nValor + SD1->D1_VALFRE 
/*-------------------------------------------------------------*/

/*-----------------------------------------------------* 
*  Alterado por Cristiane - 16/01/2007 - 
*------------------------------------------------------*/
*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*              
//IF SD1->D1_TES="401" .AND. SM0->M0_CODIGO="33" 
IF SD1->D1_TES="401" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL="0101"
*-------------------------------------------*              
   _nValor := _nvalor-(SD1->D1_VALICM*0.8)
Endif

 *-------------------------------------------*
 * Alterado por Marion em 17/07/07 - Projeto CEMA *
 *-------------------------------------------*              
 //IF SM0->M0_CODIGO="33" .AND. (SD1->D1_CF="1551" .OR. SD1->D1_CF="2551" .OR. SD1->D1_CF="3551") 
 IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. (SD1->D1_CF="1551" .OR. SD1->D1_CF="2551" .OR. SD1->D1_CF="3551")
 *-------------------------------------------*              
  _nvalor := _nvalor - SD1->D1_VALDESC 
 Endif         

//*------------------------------------------------------*         

*-------------------------------------------------------------------* 
* Alterado por Allan Bonfim - 23/06/2010                            *
*-------------------------------------------------------------------*

IF SM0->M0_CODIGO+SM0->M0_CODFIL='0101' .AND. SD1->D1_TES$'454'
   _nValor := _nValor - SD1->D1_VALISS 
Endif
*-------------------------------------------------------------------*
 
dbSelectArea(Alias(_nArea))
dbSetOrder(_nIndex)
Go _nRecno

Return(_nvalor)
