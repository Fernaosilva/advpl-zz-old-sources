#Include "Protheus.ch"
#Include "TOPCONN.ch"
#Include "RwMake.ch"
#INCLUDE "FILEIO.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT046

Realiza a geracao do registro T046 do TAF

@Param aWizard      -> Parametrizacoes da Wizard
@Param cDirSystem 	-> Nome da Pasta do System
@Param aRegs0210    -> Array com informações do 0210 a serem geradas

@Return ( Nil )

@author Vitor Henrique
@since  16/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function ExtT046( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, aRegs0210)	
Local cReg         := "T046"
Local cRegFilho    := "T046AA"
Local nI 		   := 1
Local nCnt		   := 1
Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cDataDe      := DToS( aWizard[1][3] )
Local cDataAte     := DToS( aWizard[1][4] )

Default aRegs0210  := {}

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

/*-------------------------------------------------------------
	Gera todos o registro 0210
---------------------------------------------------------------*/
For nI := 1 to Len(aRegs0210)
	FConcTxt( aRegs0210[nI], nHdlTxt )	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2"
		FConcST1()
EndIf
	
Next nI



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )