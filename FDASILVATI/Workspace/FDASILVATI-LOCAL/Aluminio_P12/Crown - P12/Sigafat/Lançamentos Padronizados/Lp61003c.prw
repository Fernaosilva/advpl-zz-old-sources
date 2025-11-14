#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ LP61003C ³ Autor ³                       ³ Data ³   .  .   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Conta Credito do LP 610/003                   		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Retorna a conta a ser efetuado o lancamento                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³15/09/06³ Trata o lancamento pelo grupo de produto 		  ³±±
±±³ Marion     ³17/07/07³ Projeto CEMA                             		  ³±±
±±³ Alberto    ³13/08/07³ Alteracao na contab. do CFO 102          		  ³±±
±±³Luiz Cesar  ³23/01/08³ Contabilizacao sem pis de pauta                 ³±±
±±³ Marion     ³27/10/08³ Projeto Aruma                            		  ³±±  
±±³	Cristiane  ³09/04/09³ Tratamento para o TES 798                       ³±±
±±³Allan Bonfim³17/08/10³ Tratamento para o TES 529 - Chamado 202200      ³±±
±±³Alberto     ³01/12/10³ Projeto Ponta Gorssa.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³29/09/14³305858³ ALTERADO CONTA CONTABIL PARA A 3110190   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³01/12/14³310375³ QUANDO O TIPO DO PRODUTO FOR "PA" A      ³±±
±±³            ³        ³      ³ CONTA CONTABIL SERA 3110101              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³03/12/15³303631³ PROJETO A002/14 - UNIFICACAO CADASTROS   ³±±
±±³Geraldo     ³        ³      ³ Acrescenta 01 nas contas do grupo 3 ou > ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³07/07/16³350681³Inclusao de novas filiais Cema Estancia e ³±±
±±³            ³        ³      ³Teresina.                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Lp61003c()

//Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA") //Alberto-01/12/10- Projeto Ponta Grossa

SetPrvt("_NRET,")

_nRet:= 0
If SD2->D2_TIPO <> "D"
	//Alterado por Cristiane - 09/04/2009
	IF SD2->D2_TES == "511" .OR. SD2->D2_TES $ "519/798"
		_nRet:= SB1->B1_CONTA
	ELSE
    	IF (SUBSTR(SD2->D2_CF,2,3)#"152" .OR. SUBSTR(SB1->B1_COD,1,3)#"901") .AND. SUBSTR(SD2->D2_CF,2,3)<>"151"
        	_nRet:= "31101"+SUBS(SB1->B1_CONTA,6,4) //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
        	If Len(Alltrim(_nRet)) = 7
	        	_nRet := Alltrim(_nRet) + "01"
	        EndIf
		ELSE
        	_nRet:= SB1->B1_CONTA
		ENDIF
	ENDIF
Endif

//Alberto 01/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas 
If  SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata .AND. SB1->B1_VLR_PIS=0
	//RICARDO LIMA - 01/12/14     
    if _nRet = "311010101" .AND. SD2->D2_TP <> "PA" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
		_nRet:= "311019001"  //RICARDO LIMA - 29/09/14
	elseif _nRet = "312010101" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
    	_nRet:= "312014101"
	endif
endif   

//Alterado por Allan Bonfim  em 17/08/10
If ( SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ '0105' ) .AND. SD2->D2_TES $ "529"
	_nRet = "311019001" //Felipe - 03/12/15 - CHAMADO 303631 - Acrescenta 01 nas contas do grupo 3 ou maior
EndIf 

Return(_nRet)