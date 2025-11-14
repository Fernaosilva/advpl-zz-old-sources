#include "rwmake.ch"        

User Function CLP65001()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CLP65001   ³ Autor ³ Luciano Barra	      ³ Data ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padrao 650/01 				                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ultil.    ³ Trata Importacao COMPRAS/ESTOQUE 			                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion        ³24/01/00³ Adriano Marion para tratar contabilizacao da   ³±±
±±³               ³        ³ variacao custo standard para produtos tipo"MC".³±± 
±±³ Marion        ³20/03/06³ Tratamento da TES 282                          ³±±  
±±³ Marion        ³20/06/06³ Tratamento da TES de ATF                       ³±±  
±±³ Felipe        ³20/07/06³ Substituicao do tratamento do TES de ATF para o³±±  
±±³               ³        ³ final do programa                              ³±±
±±³ Felipe        ³14/08/06³ Tratamento da TES 269 e 297                    ³±±
±±³ Felipe        ³04/09/06³ Soma IPI com ICMS complementar                 ³±±
±±³ Felipe        ³13/09/06³ Tratamento da TES 305 			                ³±± 
±±³ Felipe        ³29/09/06³ Baixa o desconto do valor do lancamento		³±± 
±±³ Luiz Cesar    ³12/01/06³ Considerar o valor do estoque (sem pis/cofins) ³±± 
±±³	Cristiane     ³16/01/07³ Tratamento para cal.dif.ICMS p/ CEA            ³±±
±±³	Cristiane     ³11/07/07³ Tratamento para IR menor que R$10,00           ³±±
±±³	Cristiane     ³21/07/07³ Tratamento para o cfop do frete                ³±±
±±³	Cristiane     ³30/05/07³ Tratamento para diminuir o Pis/Cofins          ³±±
±±³	Cristiane     ³11/07/07³ Nota com Rateio utilizar outro L.P. 651        ³±±
±±³	Cristiane     ³12/07/07³ Trat. para diminuir o Pis/Cofins-validar frete ³±±
±±³	Marion        ³17/07/07³ Projeto CEMA                                   ³±±
±±³	Cristiane     ³27/09/07³ Diminuir o valor do frete no valor total       ³±±
±±³	Marion        ³16/10/07³ Contabilizacao Importacao - Nota Despachante   ³±±
±±³	Cristiane     ³06/12/07³ Diminuir o valor do Icms p/frete fora do estado³±±
±±³	Luiz Cesar    ³11/12/07³ Acrescentar valor despesa                      ³±±
±±³	Cristiane     ³06/02/08³ Correcao verificacao IR                        ³±±
±±³	Luiz Cesar    ³06/02/08³ Calculo IPI Presumido para Distribuidora       ³±±
±±³	Luiz Cesar    ³13/02/08³ Conforme entendimentos com a Cristiane e a     ³±±
±±³	              ³        ³ Simone(Contab.) neste lancamento nao deve      ³±±
±±³	              ³        ³ ocorrer abatimento de IR.                      ³±±
±±³	Luiz Cesar    ³13/02/08³ Calculo IPI Presumido apenas TES 028           ³±±
±±³	Cristiane     ³06/03/08³ Tratamento para o cfop 1360 - frete            ³±±
±±³	Cristiane     ³17/03/08³ Tratamento para o cfop 1360 - Credita ICMS     ³±±  
±±³	Cristiane     ³06/03/08³ Tratamento para o cfop 1360 não tirar o ICMS   ³±±
±±³	Alberto       ³10/09/08³ Tratamento para o TES 0A4                      ³±±
±±³	Marion        ³27/10/08³ Projeto Aruma                                  ³±±
±±³	Luiz Cesar    ³23/02/10³ Projeto CEMA SUL                               ³±±
±±³	Allan Bonfim  ³17/05/10³ Tratamento TES 387 - Chamado 196639            ³±±  
±±³	Allan Bonfim  ³07/06/10³ Tratamento TES 325 e 454 - Chamado 198136      ³±±    
±±³	Allan Bonfim  ³13/09/10³ Tratamento TES 328 - Chamado 204316            ³±±   
±±³	Cristiane     ³20/10/11³ Tratamento TES 392/407- Chamado 197028	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/08/14³ tes que nao gera financeiro, sem estoque,      ³±±
±±³               ³        ³ sem credito de icm e ipi retorna valor zero    ³±±
±±³               ³        ³ Chamado: 302316                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³26/08/14³ SE TES TIVER COMPLEMENTO DE ICMS SOMA AO TOTAL ³±±
±±³               ³        ³ Chamado:  303730                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³03/10/14³ RETIRADO VALOR DE PIS E COFINS DO VALOR TOTAL  ³±±
±±³               ³        ³ CONTABILIZADO. Chamado: 306307                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

// Luiz Cesar - 23/02/2010 - Parametro para individualizar filiais que produzem latas

Local _cFilLata := GetMv("CE_FILLATA")

SetPrvt("_CCCALIAS,_NCCORDER,_NCCRECNO,_NVALOR,_NVALORD,")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas						 					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cCCAlias := Alias()
_nCCOrder := IndexOrd()
_nCCRecno := Recno()
_nValor	 := 0
_nValDes := SD1->D1_VALDESC 

If SA2->A2_COD <> "000069" .AND. SD1->D1_TES<>"007"
	If SD1->D1_TES <> "019"
		If SD1->D1_TIPO == "C"
			If SA2->A2_TIPO <> "X"
				_nValor := SD1->D1_TOTAL
			EndIf
		Else
			If SA2->A2_TIPO <> "X"
				If Subs(SD1->D1_CF,2,3) <> "949" .AND. Subs(SD1->D1_CF,2,3) <> "912" .AND. Subs(SD1->D1_CF,2,3) <> "916" ;
					.And. Subs(SD1->D1_CF,2,3) <> "917" .And. Subs(SD1->D1_CF,2,3) <> "920"
					If SD1->D1_TP == "MP" .OR. SD1->D1_TP=="MC"
						_nValor := SD1->D1_CUSTO
					Endif
					If !Empty(SF4->F4_ICM_REC)
						If SD1->D1_TES=="059"
							_nValor := SD1->D1_TOTAL-SD1->D1_VALICM-SD1->D1_VALIPI 
						ElseIf !(SD1->D1_TES) $ "025/029"
							_nValor := SD1->D1_TOTAL-SD1->D1_VALICM-SD1->D1_VALDESC
						Else							
							_nValor := SD1->D1_TOTAL
						EndIf
					Else
						If SF4->F4_CREDICM=="S" .Or. SF1->F1_FRETE = 0
							_nValor := SD1->D1_TOTAL
						Else
							_nValor := SD1->D1_CUSTO
						EndIf
					EndIf
				EndIf
				
				If SD1->D1_TES $ "247"
					_nValor := SD1->D1_TOTAL - SD1->D1_VALICM
				EndIf
				
			EndIf
		EndIf
	EndIf
EndIf

If SF4->F4_CREDICM = "N"
	_nValor := SD1->D1_TOTAL  //TOTAL
EndIf

*-----------------*
*Alberto - 17/09/08 *
*Incluido o TES 0A4 *
*-----------------*
If SD1->D1_TES $ "019/026/137/215/112/282/305/347/428/0A4" 
	_nValor := SD1->D1_TOTAL - SD1->D1_VALICM
EndIf

If SD1->D1_TES == "200" .or. SD1->D1_TES == "201" .or. SD1->D1_TES == "204" .or. SD1->D1_TES == "203"
	_nValor := SD1->D1_TOTAL
EndIf

If SUBSTR(SD1->D1_CF,2,3) $ "556/551" .AND. SD1->D1_TES <> "153"
                                           // RICARDO LIMA - 03/10/14
	_nValor := SD1->D1_TOTAL + SD1->D1_ValIPI - SD1->D1_VALIMP5 - SD1->D1_VALIMP6
EndIf

// Luiz Cesar - 23/02/2010 - Projeto CEMASUL - otimizacao da condicao
If SD1->D1_CF = "2556" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL <> '0901'
//--------------------------------
	_nValor := SD1->D1_TOTAL + SD1->D1_ICMSCOM + SD1->D1_VALIPI
EndIf

IF SD1->D1_TES="401"
   _nValor := _nValor-SD1->D1_VALICM
Endif


If SD1->D1_TES $ "007/074/121/122/224/268/269/289/293/297/308/320/328"
	_nValor := SD1->D1_TOTAL + SD1->D1_ValIPI - SD1->D1_ValICM
EndIf   

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//If (SD1->D1_TP == "MP" .OR. SD1->D1_TP=="MC") .AND. SD1->D1_TES $ '142' .AND. SM0->M0_CODIGO=="02" .AND. SM0->M0_CODFIL == "02"
If (SD1->D1_TP == "MP" .OR. SD1->D1_TP=="MC") .AND. SD1->D1_TES $ '142' .AND. SM0->M0_CODIGO+SM0->M0_CODFIL == "0103"
*-------------------------------------------*
	_nValor := SD1->D1_CUSTO
Endif

 IF SD1->D1_TES<>"401"
    _nValor := _nValor - _nValDes
 Endif 

 /*-------------------------------------------------------------------* 
 * Alterado por Cristiane - 30/05/2007 e 25/07/2007
 *-------------------------------------------------------------------*/
IF SF4->F4_PISCRED='1' .and. SF4->F4_PISCOF='3' .and. _nValor<>0 .and. substr(SD1->D1_CF,2,3)<>"352"
/*-------------------------------------------------------------------*/
      _nValor := SD1->D1_CUSTO
endif 

 /*-------------------------------------------------------------------* 
 * Alterado por Cristiane - 30/05/2007 e 12/07/2007
 *-------------------------------------------------------------------*/

IF SF4->F4_PISCRED='1' .and. SF4->F4_PISCOF='3' .and. SD1->D1_TIPO <> "D" .and. substr(SD1->D1_CF,2,3)="352"
   _nValor := (_nValor-SD1->D1_VALIMP6-SD1->D1_VALIMP5)
Endif
                                                                                      
 /*-------------------------------------------------------------------*/
 
 *-------------------------------------------*
 * Alterado por Marion em 17/07/07 - Projeto CEMA *
 *-------------------------------------------*
 //IF SM0->M0_CODIGO="33" .AND. (SD1->D1_CF="1551" .OR. SD1->D1_CF="2551" .OR. SD1->D1_CF="3551") 
 IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. (SD1->D1_CF="1551" .OR. SD1->D1_CF="2551" .OR. SD1->D1_CF="3551")
 *-------------------------------------------* 
    _nValor := _nValor + SD1->D1_ICMSCOM 
 Endif 

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//IF SD1->D1_TES="402" .AND. SM0->M0_CODIGO="33" 
IF SD1->D1_TES="402" .AND. SM0->M0_CODIGO+SM0->M0_CODFIL="0101"
*-------------------------------------------*
   _nValor := _nValor + SD1->D1_ICMSCOM 
 Endif 

 /*-------------------------------------------------------------------* 
 * Alterado por Cristiane - 11/07/2007
 *-------------------------------------------------------------------*/
IF SD1->D1_RATEIO="1" 
   _nValor := 0
 Endif 
 *-------------------------------------------------------------------*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas	  								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

 /*-------------------------------------------------------------------* 
 * Alterado por Cristiane - 27/09/2007
 *-------------------------------------------------------------------*/
_nvalor:= _nvalor+SD1->D1_ValFre

// Luiz Cesar - 23/02/2010 - Projeto CEMASUL criado parametro para individualizar filiais que produzem latas CE_FILLATA
IF SM0->M0_CODIGO+SM0->M0_CODFIL$_cFilLata .AND. SF1->F1_EST<>"SP" .AND. ALLTRIM(SF1->F1_ESPECIE)="CTR"
   _nvalor:= _nvalor-SD1->D1_ValICM
EndIf

// Luiz Cesar - 23/02/2010 - Projeto CEMASUL criado parametro para individualizar filiais que produzem latas CE_FILLATA
IF SM0->M0_CODIGO+SM0->M0_CODFIL$_cFilLata .AND. SD1->D1_CF="1360" .AND. ALLTRIM(SF1->F1_ESPECIE)="CTR" .AND. SF4->F4_CREDICM="N"
  	_nvalor:= SD1->D1_TOTAL+(SD1->D1_TOTAL*(12/100))
EndIf


*-------------------------------------------------------------------* 
* Alterado por Luiz Cesar - 11/12/2007
*-------------------------------------------------------------------*
_nvalor := _nvalor+SD1->D1_DESPESA
*-------------------------------------------------------------------*

*------------------------------* 
* Alterado por Marion - 16/10/2007 
*------------------------------*
IF Alltrim(SD1->D1_COD) == "1160902" 
   _nValor := 0
Endif   
*------------------------------*


// Luiz Cesar - 23/02/2010 - Projeto CEMA SUL criado parametro para individualizar filiais que produzem latas 
 IF SM0->M0_CODIGO+SM0->M0_CODFIL$ _cFilLata .AND. SF1->F1_EST="SP" .AND. ALLTRIM(SF1->F1_ESPECIE)="CTR".AND. SD1->D1_CF="1360"
  //--------------------------------- 
  	_nvalor:= _nvalor+SD1->D1_ValICM
  EndIf
*-------------------------------------------------------------------*

*-------------------------------------------------------------------* 
* Alterado por Allan Bonfim - 13/09/2010 		                             *
*-------------------------------------------------------------------*
*-------------------------------------------------------------------* 
* Alterado por Allan Bonfim - 17/05/2010 		                             *
*-------------------------------------------------------------------*
IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. SD1->D1_TES $ "387/328"
   _nValor := (_nValor-SD1->D1_VALIMP6-SD1->D1_VALIMP5)
Endif
*-------------------------------------------------------------------*
*-------------------------------------------------------------------*
              
*-------------------------------------------------------------------*

*-------------------------------------------------------------------* 
* Alterado por Allan Bonfim - 07/06/2010          		                     *
*-------------------------------------------------------------------*

IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. SD1->D1_TES $ "325/454"
   _nValor := (_nValor-SD1->D1_VALICM-SD1->D1_VALIMP6-SD1->D1_VALIMP5)
Endif
*-------------------------------------------------------------------*
                              

//*-------------------------------------------------------------------* 
//* Alterado por Cristiane     - 20/10/2011          		          *
//*-------------------------------------------------------------------*

IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. ( SD1->D1_TES == "392" .OR. SD1->D1_TES == "407")
   _nValor := (SD1->D1_TOTAL-SD1->D1_VALDESC+SD1->D1_VALICM+SD1->D1_VALIPI+SD1->D1_VALFRE+SD1->D1_DESPESA+SD1->D1_SEGURO+SD1->D1_VALIMP6+SD1->D1_VALIMP5)
Endif
//*-------------------------------------------------------------------*


/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
  ³ Alterado por Ricardo Lima - 11/08/14    ³  
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF Alltrim(SF4->F4_DUPLIC) == "N" .AND. Alltrim(SF4->F4_ESTOQUE) == "N"
 IF Alltrim(SF4->F4_CREDICM) <> "S" .AND. Alltrim(SF4->F4_CREDIPI) <> "S"   
   _nValor := 0
 ENDIF  
Endif   
/*ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´*/

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
  ³ Alterado por Ricardo Lima - 26/08/14    ³  
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If SF4->F4_COMPL = "S"
  // RICARDO LIMA - 03/10/14
  if _nValor <> 0
   _nValor := _nValor + SD1->D1_ICMSCOM
  else
   _nValor := SD1->D1_TOTAL + SD1->D1_ICMSCOM
  endif

endif


DbSelectArea(_cCCAlias)
DbSetOrder(_nCCOrder)
DbGoTo(_nCCRecno)

Return(_nValor)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³			     F I M				 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
