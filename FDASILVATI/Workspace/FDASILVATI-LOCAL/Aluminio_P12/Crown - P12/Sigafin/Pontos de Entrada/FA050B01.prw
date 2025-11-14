#include "rwmake.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA050B01 ³ Autor ³ Adriano Marion (Paiom)³ Data ³ 26.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o arq. de divergencias apos  ³±±
±±³          ³ a exclusao de um titulo a pagar.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFin					                          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL       .		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³Chamado ³ Motivo da Alteracao				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto³19/07/07³Substituicao das funcoes Indexord() e Recno()    ³±±
±±³            ³        ³por Getarea() e  Restarea() pois o sistema nao   ³±±
±±³            ³        ³estava posicionando corretamente o registro SE2  ³±±
±±³            ³        ³e estava deletando o titulo errado no momento    ³±±
±±³            ³        ³da exclusao.                                     ³±±
±±³Alberto     ³23/11/09³Verifica se existe titulo gerado pelo SIGAEIC    ³±±
±±³Katia (JMJ) ³23/07/10³Exluir títulos TSA                               ³±±
±±³Michele     ³13/02/12³Corrige a exclusao do PA pelo SIGAEIC (236343)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³10/07/13³ 275364 ³PROJETO A009/13 SEA - Envio de Workflow ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³ 279428 ³Verifica parametros p/ enviar emails de ³±±
±±³			   ³        ³        ³aviso a solicitante, comprador e aprova-³±±
±±³			   ³        ³        ³dor							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Fa050b01()

Local _lEnvSoli  := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp  := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro  := GetNewPar("CE_PARWF05",.T.)

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERE2,NCRWRECNOE2,NCRWORDEREF")
SetPrvt("NCRWRECNOEF,_CCRWPREFIXO,_CCRWNUM,_CCRWPARCELA,_CCRWFORNECE,_CCRWLOJA")

//Luis Alberto - 19/07/07
_aArea    := GetArea()
_aAreaSE2 := SE2->(GetArea())
_aAreaSEF := SEF->(GetArea())
_aAreaSF1 := SF1->(GetArea())

DbSelectArea("SZD")
DbSetOrder(2)
If DbSeek(xFilial("SZD")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)

	//Felipe - 10/07/13 - Envia Workflow
	If _lEnvSoli //Felipe - 10/09/13 - Se habilitado o envio para solicitante
		U_ALUCOM46(3)
	ElseIf _lEnvApro //Felipe - 10/09/13 - Se habilitado o envio para aprovador
		U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
		U_COM46APR(3)
	Else
		U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
	EndIf
	
	If RecLock("SZD",.f.)
		SZD->(dbDelete())
		SZD->(MsUnlock())
   Endif

Endif

_cCRWPrefixo := SE2->E2_PREFIXO
_cCRWNum     := SE2->E2_NUM
_cCRWParcela := SE2->E2_PARCELA
_cCRWFornece := SE2->E2_FORNECE
_cCRWLoja    := SE2->E2_LOJA
_cCRWTIPO    := GetMv("CE_TIPOPA")

If SE2->E2_CRWNF == "S"

	DbSelectArea("SE2")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("SE2")+_cCRWPrefixo+_cCRWNum+_cCRWParcela+"PA "+_cCRWFornece+_cCRWLoja)
		If RecLock("SE2",.f.)
			SE2->(dbDelete())
			SE2->(MsUnlock())
		Endif
	Endif
   
	DbSelectArea("SEF")
	DbSetOrder(3)
	DbGoTop()
	If DbSeek(xFilial("SEF")+_cCRWPrefixo+_cCRWNum+_cCRWParcela+"PA ")
		If SEF->EF_FORNECE == _cCRWFornece .and. SEF->EF_LOJA == _cCRWLoja
			If RecLock("SEF",.f.)
				SEF->(dbDelete())
				SEF->(MsUnlock())
			Endif
		Endif
	Endif

Endif 

//Katia (JMJ) - 23/07/10 Excluir títulos TSA
_cCodSUF  := GetMV("CE_CODSUF")
DbSelectArea("SF1")
If DbSeek(xfilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	_cTpTSA := GetMV("CE_TPTSA")
	If SF1->F1_TIPO = 'N' .and. Alltrim(SF1->F1_ESPECIE) $ _cTpTSA .and. SF1->F1_EST <> 'AM'
		dbSelectArea("SE2")
		dbSetOrder(1)                                                                                                        
		dbSeek(xFilial("SE2")+SF1->F1_DOC+'PRO'+_cCodSuf)
		If RecLock("SE2",.f.,.t.)
			Delete
			MsUnlock()
		Endif
	Endif       
Endif

RestArea(_aAreaSF1)
RestArea(_aAreaSE2)
RestArea(_aAreaSEF)
RestArea(_aArea)

Return()