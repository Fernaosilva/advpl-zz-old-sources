#Include 'Protheus.ch'
#Include 'PLSDFLCXTR.ch'
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSDFLCXTR
Geração de arquivo CSV. DIOPS - Fluxo de Caixa Trimestral 

@return	
@author	Fábio Siqueira
@since	03/03/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLSDFLCXTR()
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= STR0001 //"DIOPS Fluxo de Caixa Trimestral"

Private cPerg		:= "PLSDFLCXTR"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002 ) //"Esta rotina efetua a exportacão do arquivo CSV da DIOPS - Fluxo de Caixa Trimestral."
aadd(aSays,STR0003 ) //"Antes de executar a rotina, informar os parâmetros."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| Processa( {|| Pergunte(cPerg,.F. ),DFLCXTR() }, STR0004,STR0005,.F. ) } } )//"Processando DIOPS - Fluxo de Caixa Trimestral"###"Buscando informações..."
Aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch(cCadastro,aSays,aButtons)
Return

//------------------------------------------------------------------
/*/{Protheus.doc} DFLCXTR

@description Processa o DIOPS 
@author Fábio Siqueira dos Santos
@since 13/02/2017
@version P12
@return Grava arquivo .CSV com as informações

/*/
//------------------------------------------------------------------
Static Function DFLCXTR()
Local aSetOfBook	:= {}		
Local lEnd			:= .F.
Local cArqTmp		:= ""
Local lImpAntLP		:= .F.
Local lVlrZerado	:= .T.
Local lImpSint		:= .T.
Local cFilUser		:= ""
Local lRecDesp0 	:= .F.
Local cRecDesp		:= ""
Local dDtZeraRD		:= ""
Local cMoedaDsc		:= ""
Local aSelFil		:= {}
Local aValores		:= {}
Local cDiretorio	:= ""

If Empty(MV_PAR01) .Or. Empty(MV_PAR02) .Or. Empty(MV_PAR03)
	MsgInfo(STR0006,STR0001) //"Parâmetros não informados, por favor informar!"#"DIOPS Fluxo de Caixa Trimestral"
Else
	If ! Ct040Valid( mv_par03 )
		Return .F.
	Else
	   aSetOfBook := CTBSetOf(mv_par03)
	EndIf
	FechaBatch()		
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
	CTGerPlan(NIL, oText, oDlg, @lEnd,@cArqTmp,;
				MV_PAR01, MV_PAR02, "CT7", "", "", Repl("Z", TamSx3("CT1_CONTA")[1]), "", Repl("Z", TamSx3("CTT_CUSTO")[1]),;
				"", Repl("Z", TamSx3("CTD_ITEM")[1]), "", Repl("Z", TamSx3("CTH_CLVL")[1]), "01",;
				"1", aSetOfBook, "", "", "", "", .F., .F., 3, , lImpAntLP, MV_PAR02, 1, lVlrZerado,,,,,,,,,,,,,,lImpSint, cFilUser, lRecDesp0,;
				cRecDesp, dDtZeraRD,,,,,,, cMoedaDsc,, aSelFil)},;
				OemToAnsi(OemToAnsi(STR0007)),; //Aguarde ...
				OemToAnsi(STR0001)) //Gerando CSV - Balancete Trimestral ...
					
	DbSelectArea("cArqTmp")	
				
	nCount := cArqTmp->(RecCount())
	cArqTmp->(DbGoTop())

	//If AllTrim(aSetOfBook[11]) <> ""

		nCount := 0
		
		While cArqTmp->(!Eof())
			
			if alltrim(cArqTmp->TIPOCONTA) == "2"
				nCount := nCount + 1
				aadd(aValores, alltrim(cArqTmp->DESCCTA)  + ";" + alltrim(cvaltochar(cArqTmp->SALDOATU)))
			endif
			
			cArqTmp->(dbSkip())
		enddo
		
		cDiretorio := PLSGerCSV("fluxo_"+ StrTran(dtoc(mv_par01), "/", "") + "_" + StrTran(dtoc(mv_par02), "/", "") +".csv", "", aValores)
	
		Set Filter To
		
		dbCloseArea()
		
		If Select("cArqTmp") == 0
			FErase(cArqTmp+GetDBExtension())
			FErase(cArqTmp+OrdBagExt())
		EndIF
		
		MsgInfo(STR0008 + cDiretorio, "TOTVS" )//Geração Finalizada. O arquivo foi gerado em:
	//else	
		//MsgInfo(STR0009, STR0010 )//"É necessário vincular um plano referencial ao livro selecionado."#"TOTVS"
	//endif

EndIf
return