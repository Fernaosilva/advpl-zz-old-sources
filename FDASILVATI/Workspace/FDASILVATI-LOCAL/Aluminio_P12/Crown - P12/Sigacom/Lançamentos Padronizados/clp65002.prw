#include "rwmake.ch"

User Function CLP65002()        

SetPrvt("_nArea,_nIndex,_nRecno,_nValor,_cPref")                                                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CLP65002  ³AUTOR: ³Luciano Barra          ³DATA: ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Lancamento Padrao 650/02                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Trata Importacao COMPRAS TOTAL 					           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Crown Alumínio                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 	                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ E.Arcieri     ³05/01/00³ Tratar Nostas Fiscais de Entrada da Preferred³±±
±±³  (Paiom)      ³        ³ Machinery com TES 079                        ³±±
±±³Felipe         ³05/12/05³ Ajustes de TES e valor total                 ³±±
±±³Felipe         ³06/12/05³ Tratamento pata Tes 059 nao retirar IPI      ³±± 
±±³Marcos Cesar   ³14/02/06³ Buscar prefixo pelo parametro MV_2DUPREF     ³±± 
±±³Marion         ³20/03/06³ Tratamento da TES 282                        ³±± 
±±³Marion         ³23/03/06³ Tratamento da TES 259                        ³±±
±±³Felipe         ³29/09/06³ Baixa o desconto do valor do lancamento      ³±±
±±³Luis Alberto   ³11/12/06³ Tratamento TES 093(Deduzir valor do IR)      ³±±
±±³Marion         ³17/07/07³ Projeto CEMA                                 ³±±
±±³Luiz Cesar     ³26/02/08³ Correcao abatimento de IRRF,INSS,ISS         ³±±
±±³Cristiane      ³04/03/08³ Coloquei o tratamento pela variavel.         ³±±
±±³Cristiane      ³19/03/08³ Coloquei para tratar o cfop 1100  .          ³±± 
±±³Afonso         ³21/07/08³ Tratamento do TES 411                        ³±±
±±³Luiz Cesar     ³10/12/08³ Desconsiderar importacao                     ³±±
±±³Allan Bonfim   ³29/03/10³ Tratamento do TES 191 - Chamado 193147       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/08/14³ tes que nao gera financeiro, sem estoque,    ³±±
±±³               ³        ³ sem credito de icm e ipi retorna valor zero  ³±±
±±³               ³        ³ Chamado: 302316                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/10/14³ AJUSTA VALOR A SER CONTABILIZADO             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³01/12/14³ AJUSTA VALOR A SER CONTABILIZADO PARA PONTA  ³±±
±±³               ³        ³ GROSSA Chamado:  310193                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³02/02/15³ CONTABILIZA VALOR TOTAL + IPI DA NOTA        ³±±
±±³               ³        ³ CH: 313540                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³12/01/16³ AJUSTE NO VALOR DE ESTORNO DE NOTA           ³±±
±±³               ³        ³ CH: 337628                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nArea 		:= Select()
_nIndex 	:= IndexOrd()
_nRecno 	:= Recno()
_nValor		:= 0
_nArea1		:= GetArea()
_nValDes	:= SD1->D1_VALDESC

DbSelectArea("SE2")
DbSetOrder(6)
DbSeek(xFilial("SE2") + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_SERIE + SD1->D1_DOC)

DbSelectArea("SED")
DbSetOrder(1)
DbSeek(xFilial("SED") + SE2->E2_NATUREZ)

If SA2->A2_COD <> "000069"  .and. SD1->D1_Tes<>"007" 
      If SA2->A2_TIPO <> "X"
         If Substr(SD1->D1_CF,2,3) <> "949" .AND. Subs(SD1->D1_CF,2,3) <> "912" .AND. Subs(SD1->D1_CF,2,3) <> "916" ;
            .And. Subs(SD1->D1_CF,2,3) <> "917" .AND. Subs(SD1->D1_CF,2,3) <> "920"
           If SED->ED_CALCINS <> "S" .and.  SED->ED_CALCIRF <> "S" 
                If (SF4->F4_CREDICM == "S" .Or. !Empty(SF1->F1_FRETE)) .AND. SD1->D1_TES <> "059"
                           //  RICARDO LIMA - 06/10/14
                // RICARDO LIMA - 02/02/15
                If Substr(SD1->D1_CF,2,3) = "101"
            	    	_nValor := SD1->D1_TOTAL + SD1->D1_ValIPI
            	    ELSE
            	    	_nValor := (((SD1->D1_TOTAL - SD1->D1_VALDESC) + SD1->D1_ValIPI) - (SD1->D1_VALIMP6-SD1->D1_VALIMP5)) + SD1->D1_ICMSCOM
            	    ENDIF
                ElseIf SD1->D1_TES = "059"  
			        _nValor := SD1->D1_TOTAL
                Else                
                    _nValor := SD1->D1_TOTAL + SD1->D1_ValIPI
                EndIf
           Endif
         EndIf
      EndIf
EndIf

*-------------------------------------------------------------------* 
* Alterado por Cristiane  - 19/03/2008
*-------------------------------------------------------------------*
If Subs(SD1->D1_CF,1,4) == "1100"
   _nValor := SD1->D1_Total
EndIf     
*-------------------------------------------------------------------*

If SD1->D1_Tes == "007"
   _nValor := SD1->D1_Total + SD1->D1_ValIPI
EndIf

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
If (SM0->M0_CODIGO=="01" .AND. SM0->M0_CODFIL == "03") .AND. SF4->F4_IPI=="S"
*-------------------------------------------*
   _nValor := SD1->D1_Total + SD1->D1_ValIPI
EndIf       

*--------------------------------------------------------------* 
*  Alterado por Marion - 20/03/2006 - Inserido Tes 282                *
*  Alterado por Marion - 23/03/2006 - Inserido Tes 259                * 
*  Alterado por Afonso - 21/07/2007 - Inserido Tes 411                *
*  Alterado por Allan Bonfim - 29/03/2010 - Inserido Tes 191          *
*--------------------------------------------------------------*
If SD1->D1_TES $ "142/282/259/347/411/191"
*--------------------------------------------------------------*
   _nValor := SD1->D1_TOTAL
EndIf                                                                                            

*-------------------------------------------------------------------* 
* Alterado por Luiz Cesar - 26/02/2008
* Alterado por Cristiane  - 04/03/2008
*-------------------------------------------------------------------*
//If SD1->D1_TES $ "200/201/204/168/191/192/260/093"
// Conforme orientacao da Controladoria deve abater os valores dos impostos se houver

_nValor := _nValor - SD1->D1_VALIRR - SD1->D1_VALINS - SD1->D1_VALISS

/*-------------------------------------------------------------------* 
 * Alterado por Felipe - 29/09/2006 - Valor do lanc menos o desconto *
 *-------------------------------------------------------------------*/
_nValor := _nValor - _nValDes
/*-------------------------------------------------------------------*/

*-------------------------------------------------------------------* 
* Alterado por Luiz Cesar - 11/12/2007
*-------------------------------------------------------------------*
_nValor:= _nValor+SD1->D1_DESPESA
*-------------------------------------------------------------------*

// Luiz Cesar - 10/12/2008 - Nao considerar para notas e importacao
If SA2->A2_EST='EX'
   _nValor := 0
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
  ³ Alterado por Ricardo Lima - 11/08/14    ³  
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF Alltrim(SF4->F4_DUPLIC) == "N" .AND. Alltrim(SF4->F4_ESTOQUE) == "N"
 IF Alltrim(SF4->F4_CREDICM) <> "S" .AND. Alltrim(SF4->F4_CREDIPI) <> "S"   
   _nValor := 0
 ENDIF  
Endif   
/*ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´*/
    
// RICARDO LIMA - 01/12/14
if SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "04"

  //_nValor := SD1->D1_TOTAL + SD1->D1_VALIPI  // RICARDO LIMA - 12/01/16
  _nValor := (SD1->D1_TOTAL - (SD1->D1_VALIRR + SD1->D1_VALISS + SD1->D1_VALINS + SD1->D1_DESC))

endif

    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea(_nArea1)

dbSelectArea(Alias(_nArea))
dbSetOrder(_nIndex)
Go _nRecno
Return(_nValor)
