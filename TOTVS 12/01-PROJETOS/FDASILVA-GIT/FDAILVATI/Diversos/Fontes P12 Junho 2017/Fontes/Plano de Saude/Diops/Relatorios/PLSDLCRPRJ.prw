#Include 'Protheus.ch'
#Include 'PLSDLCRPRJ.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSDLCRPRJ
Gera relatório DIOPS de lucros e prejuízos.

@author Rodrigo Morgon

@since 14/03/2016
@version 1.0
/*/
//------------------------------------------------------------------- 
Function PLSDLCRPRJ()

	Local lRet        	:= .T.
	Private cPerg     	:= "PLSDLCRPRJ"
	Private aSetOfBook	:= {}
	Private aCtbMoeda 	:= {}
	Private aSelFil		:= {}
	Private cTitulo   	:= STR0001 //"DIOPS - LUCROS OU PREJUÍZOS"
	
	/* Perguntes da DIOPS Lucros ou Prejuízos:
	- Data Inicial		mv_par01
	- Data Final			mv_par02
	- Cód. Conf. Livros	mv_par03
	*/
	
	//Chama a tela de perguntas
	If !Pergunte(cPerg,.T.)
		lRet := .F.
	Else
		If Empty(mv_par01) .OR. Empty(mv_par02) .OR. Empty(mv_par03)
			MsgInfo( STR0002, STR0003 ) //"É necessário informar todos os parâmetros!"#"Parâmetros obrigatórios"
			Return .F.
		Endif
		
		//Valida filial
		aSelFil := AdmGetFil()
		aSetOfBook	:= CTBSetOf(mv_par03)
		
		lRet := Len(aSelFil) > 0 .AND. VdSetOfBook(mv_par03,.T.)
	EndIf
		
	//Se passou pelas perguntas e validacoes chama função que localiza os dados e gera o CSV.
	If lRet
		CSVDLCRPRJ()
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CSVDLCRPRJ
Localiza dados do CSV após validação do calendário contábil para as datas enviadas por parâmetro.

@author Rodrigo Morgon

@since 14/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CSVDLCRPRJ()
	Local cQuery	:= ""
	Local lContinua := .T.
	
	//Valida se as datas estão dentro do calendário contábil.
	cQuery := " SELECT CTG_CALEND, CTG_DTINI, CTG_DTFIM FROM " + PLSSQLNAME("CTG")
	cQuery += " WHERE CTG_FILIAL = '" + xFilial("CTG") +"' AND '" + DTOS(MV_PAR01) + "' >= CTG_DTINI AND '" + DTOS(MV_PAR02) + "' <= CTG_DTFIM"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PLSLCRPRJ",.T.,.F.)
	
	//Verifica se existem registros no arquivo temporário de busca da query
	If PLSLCRPRJ->(Eof())
		MsgInfo( STR0004, STR0005 )//"Intervalo de datas fora do calendário!"#"Problema no calendário."
		lContinua := .F.
	EndIf
	
	dbSelectArea("PLSLCRPRJ")
	Set Filter To
	dbCloseArea()
	
	If lContinua
		LCRPRJDET()
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LCRPRJDET
Gera relatório DIOPS de lucros e prejuízos.

@author Rodrigo Morgon

@since 14/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LCRPRJDET()

	Local cArqTmp
	Local aDados	:= {}
	Local cCabec	:= ""
	Local lEnd		:= .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Arquivo Temporario criar o CSV posteriormente          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Cada linha da chamada da CtGerPlan tem 5 parametros	
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
					CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
					mv_par01,mv_par02,"CT7","","",;
					Repl("Z", TamSx3("CT1_CONTA")[1]),"",Repl("Z", TamSx3("CTT_CUSTO")[1]),"",Repl("Z", TamSx3("CTD_ITEM")[1]),;
					"",Repl("Z", TamSx3("CTH_CLVL")[1]),"01","1",aSetOfBook,;
					"","","","",.F.,;
					.F.,3,,.F.,mv_par02,;
					1,.T.,,,,;
					,,,,,;
					,,,,,;
					.T.,.T.,,"",,;
					,,,,,;
					,"01",,aSelFil)},;
					OemToAnsi(OemToAnsi(STR0006)),;
					OemToAnsi(STR0001)) 
	
	dbSelectArea( "cArqTmp" )
	cArqTmp->(dbGoTop())
	
	aadd(aDados, "Descrição;Valores")
	
	While cArqTmp->(!Eof())
		//Se não houver entidade superior e o tipo for sintético, adiciona ao array de retorno
		If Empty(cArqTmp->SUPERIOR) .AND. cArqTmp->TIPOCONTA == "1"
			aadd(aDados, alltrim(cArqTmp->DESCCTA)  + ";" + alltrim(cvaltochar(cArqTmp->SALDOATU)))
		EndIf
		
		cArqTmp->(DbSkip())
	EndDo
	
	//Limpa arquivo temporário
	dbSelectArea("cArqTmp")
	Set Filter To
	dbCloseArea()
	If Select("cArqTmp") == 0
		FErase(cArqTmp+GetDBExtension())
		FErase(cArqTmp+OrdBagExt())
	EndIF
	
	cCabec := "Lucros ou Prejuízos - Data de " + dtoc(mv_par01) + " até " + dtoc(mv_par02) + "."
	
	//Gera arquivo CSV
	PLSGerCSV("LucrosPrejuizos_"+ StrTran(dtoc(mv_par01), "/", "") + "_" + StrTran(dtoc(mv_par02), "/", "") +".csv", cCabec, aDados)
Return