#include "rwmake.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CLP61019   ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padrao 610/019                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ultil.    ³ PIS - Cta Debito                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³06/06/07³ Tratamento cfop 5122,6122                      ³±±
±±³Luiz Cesar     ³23/01/08³ Contabilizacao sem pis de pauta                ³±±
±±³Marion         ³27/10/08³ Projeto Aruma                                  ³±±
±±³Marion         ³09/03/09³ Tratamento para latas 16oz.                    ³±±
±±³Allan Bonfim   ³27/04/10³ Conta Débito Cofins NF Sucata - Chamado 195558 ³±±
±±³Allan Bonfim   ³28/05/10³ Alterado a CTA Pis p/latas 16Oz-Chamado 193013 ³±±  
±±³Allan Bonfim   ³21/07/10³ Tratamento para trazer a conta débito correta 	³±±
±±³			   	  ³		   ³ Provisão PIS - Chamado 200666					³±±  
±±³Allan Bonfim   ³17/08/10³ Tratamento para o TES 529 - Chamado 202200  	³±±
±±³Alberto        ³01/12/10³ Projeto Ponta Grossa.Passou a utilizar o       ³±±
±±³			   	  ³		   ³ parametro CE_FILLATA que controlam as filiais	³±±  
±±³			   	  ³		   ³ que produzem latas.                          	³±±  
±±³J.Francisco    ³27/01/11³ Chamado 209856 correcao da conta de fixo p/    ³±±
±±³			   	  ³		   ³ variavel o final da conta                  	³±±  
±±³			   	  ³		   ³ que produzem latas.                          	³±±  
±±³Fernando Avelar³17/04/13³ Chamado 268083 Troca conta 3120517 por 3120501 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³03/12/15³ CHAMADO 303631 PROJETO A002/14 - COMP CADASTRO ³±±
±±³               ³        ³ Acrescenta 01 nas contas do grupo 3 ou maior   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/07/16³CHAMADO 350681 Inclusao de novas filiais Cema   ³±±
±±³               ³        ³ Estancia e Teresina.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function CLP61019()

//Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-01/12/10- Projeto Ponta Grossa

SetPrvt("_NAREA,_NINDEX,_NRECNO,_NCONTA,")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nArea  := Select()
_nIndex := IndexOrd()
_nRecno := Recno()
_nConta := ""        

//Alberto 01/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas 
If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata .AND. SB1->B1_VLR_PIS=0
	if substr(_nconta,1,5)="31205"    
    	_nConta:= "312054101" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
	endif
endif   

IF SUBSTR(SD2->D2_CF,2,3) = "949" //Alterado por Luiz Cesar - 06/06/2007
	_nConta := "312050901" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
ELSEIF SUBSTR(SD2->D2_CF,2,3) = "102" .OR. SUBSTR(SD2->D2_CF,2,3) = "112" .OR. SUBSTR(SD2->D2_CF,2,3) = "122" //Alterado por Marion em 09/03/09 - Latas 16oz
	_nConta := "312053101" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
ELSEIF SUBSTR(SD2->D2_COD,1,4) = "4021" //Alterado por Allan Bonfim em 28/05/10
	_nConta := "312050101" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
ELSEIF EMPTY(_nConta) //J.Francisco    ³27/01/11³ Chamado 209856 
	_nConta := "31205"+SUBS(SB1->B1_CONTA,6,4) //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
   	If Len(Alltrim(_nConta)) = 7
		_nConta := Alltrim(_nConta) + "01"
	EndIf
ENDIF

//Alterado por Allan Bonfim em 27/04/10
If ( SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ '0105' ) .AND. (SD2->D2_CONTA = "311010901" .OR. SD2->D2_TES $ '535') // Ricardo Lima - 07/07/16
	_nConta := "312050901" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior                     
EndIf

//Alterado por Allan Bonfim  em 17/08/10
If ( SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ '0105' ) .AND. SD2->D2_TES $ "529" // Ricardo Lima - 07/07/16
	_nConta = "312059001" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(Alias(_nArea))
dbSetOrder(_nIndex)
Go _nRecno

Return(_nConta)