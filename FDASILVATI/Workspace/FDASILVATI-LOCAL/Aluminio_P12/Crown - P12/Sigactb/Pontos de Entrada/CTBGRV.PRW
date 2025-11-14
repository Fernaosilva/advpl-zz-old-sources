#include "rwmake.ch"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CTBGRV   ³ Autor ³ Jose Francisco                ³ Data ³ 13.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que esta posicionado no lancamento a ser gravado  ³±±
±±³          ³ o ponto é utilizado para regravar o controle de lancamento manual  ³±±
±±³          ³ para automatico quando tiver uma rotina especifica com criterio    ³±±
±±³          ³ inverso ou seja troca CT2_MANUAL = '1' PARA '2'                    ³±±
±±³          ³ Rotinas que sao automaticas e o modulo contabil grava manual       ³±±
±±³          ³ CTBA210|CTBA211 Rotina encerramento de exercicio                   ³±±
±±³          ³ CTBA280|CTBA281 Rotina Rateio Off-line                             ³±±
±±³          ³ CTBA102 porem com CT2_ORIGEM = CTBE102 Apuracao de Ipi e Icms      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFin							                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³Chamado | Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³25/03/15³ 317947 | GRAVA LOG DE INCLUSAO E ULTIMA ALTERACAO       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³30/04/15³ 320984 | GRAVA LOG SOMANTE NAS EMPRESAS 01 E 03         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³GILBERTO FRANCO³23/06/2015³320984|INCLUSÃO DAS FILIAIS 02/04                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³21/01/16³ 337173 | ajuste gravacao de campo de usuario de inclusao³±±
±±³            ³        ³        ³ e alteracao do registro contabil               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William Rodr³19/04/18³#373752 | Ajuste para que o usuario inclusao seja incluso³±±
±±³            ³        ³        ³ mesmo quando existe alteracao do registro      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CTBGRV()

Local nOpcLct := PARAMIXB[1]  // RICARDO LIMA - 25/03/15  // 3 = inclusao, 4 = alteracao, 6 = estorno,  7 = copia
Local _aArea  := GetArea()
Local _cEmpGRV := ALLTRIM(cEmpAnt)  // RICARDO LIMA - 30/04/15

If (Alltrim(FunName()) $ "CTBA210|CTBA211|CTBA280|CTBA281")
	CT2->CT2_MANUAL := '2'
Endif

If (Alltrim(FunName()) $ "CTBA102")
	If CT2->CT2_ORIGEM == "CTBE102" .AND. CT2->CT2_ROTINA == "CTBA102"  // compara para ter certeza de que se trata da rotina correta
		CT2->CT2_MANUAL := '2'
	Endif
Endif

// RICARDO LIMA - 25/03/15
//IF _cEmpGRV $ "01|02|03|04"  //GILBERTO FRANCO 23/06/2015  --  Inclusão das filiais 02/04 e log da importação da folha // #373752.o
IF _cEmpGRV $ "01|02|03|04|05|06"  // #373752.n
	// Ricardo Lima - 22/01/16
	if nOpcLct = 4  // alteracao
		CT2->CT2_A_USRA := cUsername
		CT2->CT2_A_DTAL := date()
		//
		if empty(CT2->CT2_A_USRI)
		 // CT2->CT2_A_USRI := " "	// #373752.o
		 CT2->CT2_A_USRI := FWLeUserlg("CT2_USERGI") // #373752.n		 
		endif
		if empty(CT2->CT2_A_DTIN)		 
		 // CT2->CT2_A_DTIN := stod(" ") // #373752.o
		 CT2->CT2_A_DTIN := CTOD(FWLeUserlg("CT2_USERGI",2))// #373752.n	
		endif
	elseif nOpcLct = 3// inclusao
		CT2->CT2_A_USRI := cUsername
		CT2->CT2_A_DTIN := date()
		//
		CT2->CT2_A_USRA := ""
		CT2->CT2_A_DTAL := stod(" ")	
	elseif nOpcLct = 6 .OR. nOpcLct = 7 // copia e estorno
		CT2->CT2_A_USRI := cUsername
		CT2->CT2_A_DTIN := date()
		//
		CT2->CT2_A_USRA := ""
		CT2->CT2_A_DTAL := stod(" ")
		//
		CT2->CT2_USERGA := ""		
	endif
ENDIF

RestArea(_aArea)

Return()
