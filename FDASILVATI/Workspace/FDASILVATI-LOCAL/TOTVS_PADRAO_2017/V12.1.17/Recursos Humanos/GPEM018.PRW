#INCLUDE "PROTHEUS.CH"
#INCLUDE "FIVEWIN.CH" 
#INCLUDE "GPEM018.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ GPEM018  ณ Autor ณ Leandro Drumond            ณ Data   ณ31/07/2013ณฑฑ
ฑฑณฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Fechamento de periodo de beneficios.                  	         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ GPEM018(nTipFec)                   	                             ณฑฑ
ฑฑณฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Mensal                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ   Data ณ   FNC     ณ  Motivo da Alteracao                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRaquel Hagerณ17/01/13ณM12RH01    ณ Unificacao da Folha. Beneficios Fase 2.    ณฑฑ
ฑฑณM. Silveira ณ03/02/15ณTRJKR6     ณAjuste na funcao Gpm18FecPS para pesquisar  ณฑฑ
ฑฑณ            ณ        ณ           ณcorretamente os registros de co-Participacaoณฑฑ
ฑฑณJoao Balbinoณ14/04/16ณTUXQEL     ณAjuste na funcao Gpm18FecBen para zerar o   ณฑฑ
ฑฑณ            ณ        ณ           ณcampo R0_DPROPIN                            ณฑฑ
ฑฑณRenan Borgesณ17/05/16ณTVDGZ6     ณAjuste para proporcionalizar insalubridade  ณฑฑ
ฑฑณ            ณ        ณ           ณcorretamente quando a base de calculo for   ณฑฑ
ฑฑณ            ณ        ณ           ณpor salแrio mํnimo.                         ณฑฑ
ฑฑณJoใo Balbinoณ02/06/16ณTVFHEK     ณAjuste para considerar a filail indicada no ณฑฑ
ฑฑณ            ณ        ณ           ณperiodo selecionado                         ณฑฑ
ฑฑณEduardo K.  ณ03/03/17ณMPRIMESP   ณAjuste para considerar a filial indicada no ณฑฑ
ฑฑณ            ณ        ณ129        ณperiodo selecionado quando a unidade de neg.ณฑฑ
ฑฑณ            ณ        ณ           ณestiver desabilitada.                       ณฑฑ
ฑฑ|Claudinei S.|10/04/17|DRHPAG-43/ |Ajuste em Gpm18FecBen() para nใo gerar regs.|ฑฑ
ฑฑ|            |        |DRHPAG-629 |na tabela RG2 em caso de funcionแrios       |ฑฑ
ฑฑ|            |        |           |demitidos que nใo receberam vales no m๊s.   |ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Function GPEM018(nTipFec)

Local bProcesso		:= {|oSelf| GPM018Processa(oSelf)}
Local cCadastro 	:= STR0001 //"Fechamento de Perํodo dos Beneficios"
Local cDescricao	:= STR0002 //"Este programa efetuarแ o fechamento do perํodo aberto de acordo com roteiro selecionado."

DEFAULT nTipFec := 4

Private aTitle 		:= {}
Private aLog	   	:= {}  
Private cRoteiro	:= ""
Private cProcesso:= ""
Private cTipCal	:= cValToChar(nTipFec)//0 - VTR; 1 - VRF; 2 - VAL; 3 - PLA; 4 - PLR 

	If nTipFec == 0   
		cRoteiro	:= fGetCalcRot("8")  // Vale Transporte
	ElseIf nTipFec == 1  
		cRoteiro	:= fGetCalcRot("D")  // Vale Refeicao
	ElseIf nTipFec == 2       
		cRoteiro	:= fGetCalcRot("E")  // Vale Alimentacao    
	ElseIf nTipFec == 3  
		cRoteiro	:= fGetCalcRot("C")  // Plano de Saude
	ElseIf nTipFec == 4       
		cRoteiro	:= fGetCalcRot("F")  // PLR
	ElseIf nTipFec == 5
		cRoteiro 	:= fGetCalcRot("I")  // Outros Beneficios
	EndIf

Pergunte("GPEM018",.F.)

tNewProcess():New( "GPEM018" , cCadastro , bProcesso , cDescricao , "GPEM018",,,,,.T.,.T.  ) 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณGPM018Processaณ Autor ณ Leandro Drumond     ณ Data ณ31/07/13ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Processa o fechamento do periodo.						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ oSelf                                   					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ GPEM018           			                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function GPM018Processa(oSelf)
Local aNextPer		:= {}
Local aPerAtual		:= {}
Local aCodFol		:= {}
Local aSindPLR		:= {}
Local cTitLog		:= ""
Local cAliasSRA		:= ""
Local cAnoMes		:= ""
Local cCposQuery	:= ""
Local cFilAux		:= ""
Local cWhere		:= ""
Local cTipoRot		:= ""
Local cFilRCH		:= xFilial("RCH")
Local cAcessaSRA	:= &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM018" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )
Local lFechOk		:= .T.
Local nExistFld		:= 0
Local nT 			:= 0
Local nCposSRD 		:= 0
Local nPosCpo 		:= 0
Local nNumReg		:= 0
Local nParcPLR		:= 0
Local nX			:= 0
Local nEmp			:= 0
Local nUnid			:= 0
Local nTamGrp		:= 0


cProcesso 	:= mv_par01
Private cRoteiro	:= mv_par02
Private cPeriodo	:= mv_par03
Private cNumPag		:= mv_par04
Private nTotFunc	:= 0
Private nTotEmp		:= 0
Private nTotRegs	:= 0
Private nTotProvLiq := 0
Private nTotDescLiq := 0
Private nTotBsProv 	:= 0
Private nTotBsDesc	:= 0

cTipoRot			:= fGetTipoRot( cRoteiro )

If cTipCal == '0'
	cTitLog  := "VT"
	If cTipoRot <> "8"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf 
ElseIf cTipCal == '1'
	cTitLog  := "VR"
	If cTipoRot <> "D"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf 
ElseIf cTipCal == '2' 
	cTitLog  := "VA"
	If cTipoRot <> "E"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf
ElseIf cTipCal == '3'
	cTitLog := "PL"
	If cTipoRot <> "C"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf
ElseIf cTipCal == '4'
	cTitLog := "PR"
	If cTipoRot <> "F"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf
ElseIf cTipCal == '5'
	cTitLog := "OB"
	If cTipoRot <> "I"
		MsgInfo( OemToAnsi(STR0024) + " " + cRoteiro, OemToAnsi(STR0023)) //O Roteiro Selecionado para Fechamento ้ invแlido: ##Atencao!
		Return(.F.)
	EndIf	
EndIf

GetSRDValues(@nTotProvLiq, @nTotDescLiq, @nTotBsProv, @nTotBsDesc)
GetSRDCounts(@nTotFunc, @nTotRegs)

nTotEmp	:= nTotProvLiq + nTotDescLiq + nTotBsProv + nTotBsDesc

Begin Sequence
    
	//Verifica se o periodo anterior esta fechado e o proximo esta aberto
	If !Gpem018ValFech( cFilRCH, cProcesso, cRoteiro, cPeriodo	, cNumPag, @aNextPer, @aPerAtual, @cAnoMes, cTipCal <> "4", cTipCal <> "4" ) //Nao valida proximo periodo para roteiro PLR
		lFechOk := .F.
		Break
	EndIf
	
	If cTipCal $ "0*1*2"
		DbSelectArea("SR0")
		DbSetOrder(RetOrder("SR0", "R0_FILIAL+R0_MAT+R0_TPVALE+R0_CODIGO"))
		
		DbSelectArea("RG2")
		If NovoCalcBEN()
			DbSetOrder(RetOrder("RG2", "RG2_FILIAL+RG2_NROPED+RG2_PERIOD+RG2_NROPGT+RG2_ROTEIR+RG2_MAT+RG2_TPVALE+RG2_CODIGO"))
		Else
			DbSetOrder(RetOrder("RG2", "RG2_FILIAL+RG2_MAT+RG2_TPVALE+RG2_CODIGO+RG2_PERIOD+RG2_NROPGT+RG2_ROTEIR"))	
		EndIf	
	ElseIf cTipCal == "3"

		DbSelectArea( "RHO" )
		DbSetOrder( RetOrder( "RHO", "RHO_FILIAL+RHO_MAT+RHO_COMPPG" ) )
		DbSelectArea( "RHR" )
		DbSetOrder( RetOrder( "RHR", "RHR_FILIAL+RHR_MAT+RHR_COMPPG+RHR_ORIGEM+RHR_CODIGO+RHR_TPLAN+RHR_TPFORN+RHR_CODFOR+RHR_TPPLAN+RHR_PLANO+RHR_PD" ) )
		DbSelectArea( "RHK" )
		DbSetOrder( RetOrder( "RHK", "RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR" ) )
		DbSelectArea( "RHL" )
		DbSetOrder( RetOrder( "RHL", "RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO" ) )
		DbSelectArea( "RHM" )
		DbSetOrder( RetOrder( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO" ) )
		aStruRHO	:= RHO->( dbStruct() )
		aStruRHP	:= RHP->( dbStruct() )
		aStruRHR	:= RHR->( dbStruct() )
		aStruRHS	:= RHS->( dbStruct() )
	ElseIf cTipCal == "4" //PLR
		DbSelectArea( "SRC" )
		DbSetOrder( RetOrder( "SRC", "RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO+RC_SEMANA" ) )
		aSRCFields	:= SRC->( dbStruct() )
		DbSelectArea( "SRD" )
		DbSetOrder( RetOrder( "SRD", "RD_FILIAL+RD_MAT+RD_CC+RD_DATARQ+RD_PD+RD_SEQ+RD_PERIODO+RD_SEMANA+RD_ROTEIR+DTOS(RD_DTREF)" ) )
		aSRDFields	:= SRD->( dbStruct() )
	ElseIf cTipCal == "5" //Outros Beneficios
		DbSelectArea("RIQ")
		DbSetOrder(1)
		aRIQFields	:= RIQ->( dbStruct() )
		DbSelectArea("RIR")
		DbSetOrder(1)
		aRIRFields 	:= RIR->( dbStruct() )
	EndIf

	cAliasSRA 	:= "QSRA"
	If ( Select( cAliasSRA ) > 0 )
		( cAliasSRA )->( dbCloseArea() )
	EndIf 
	cCposQuery 	:= "%SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_ITEM, SRA.RA_CLVL, SRA.RA_CATFUNC, SRA.RA_SINDICA%"
	
	nEmp := Len(FWGrpCompany())	
	nUnid := Len(FWUnitBusiness()) 	
	nTamGrp := 	(nEmp + nUnid)
	
	cWhere := "%"
	If Empty(cFilRCH)
		cWhere += " SRA.RA_PROCES = '" + cProcesso + "' "
	ElseIf fIsCorpManage()   
		If FWModeAccess("RCH",3) == "E"
			cWhere += " SRA.RA_PROCES = '" + cProcesso + "' And  SRA.RA_FILIAL =  '" + cFilRCH +"' "
			ElseIf FWModeAccess("RCH",2) == "E" .And. nUnid > 0 
			cWhere += " SRA.RA_PROCES = '" + cProcesso + "' And  SUBSTRING(SRA.RA_FILIAL,1," + Alltrim(Str(nTamGrp)) +") =  '" + cFilRCH +"' "
		Else
			cWhere += " SRA.RA_PROCES = '" + cProcesso + "' And  SUBSTRING(SRA.RA_FILIAL,1," + Alltrim(Str(nEmp)) + " ) =  '" + cFilRCH +"' "			
		EndIf
	Else
		cWhere += " SRA.RA_PROCES = '" + cProcesso + "' And  SRA.RA_FILIAL =  '" + cFilRCH +"' "	
	EndIf
	cWhere += "%"

	//Obtem quantidade de registro para a regua de processamento
	BeginSql alias cAliasSRA   
		SELECT Count(*) AS NUMREG
		FROM %table:SRA% SRA
		WHERE %exp:cWhere% AND
		SRA.%notDel%
	EndSql
	
	nNumReg := (cAliasSRA)->NUMREG 
	
	( cAliasSRA )->( dbCloseArea() )
		
	//Sempre que alterar esta query, a query acima (count), tb devera ser alterada.
	BeginSql alias cAliasSRA   
		SELECT %exp:cCposQuery%
		FROM %table:SRA% SRA
		WHERE %exp:cWhere% AND
		SRA.%notDel%
		ORDER BY 1,2
	EndSql

	aAdd(aTitle, OemToAnsi(STR0003))  //"Falha na grava็ใo do hist๓rico"
	aAdd( aLog,{} )

	oSelf:SetRegua1(nNumReg)
	oSelf:SaveLog( STR0001 + " - " + STR0004) //"Fechamento de Perํodo dos Beneficios"##"Inicio do processamento"
	
	oSelf:IncRegua1(OemToAnsi(STR0005)) //"Gravando o hist๓rico..."

	Begin Transaction

		While (cAliasSRA)->( !Eof() )     
		
			If oSelf:lEnd
				lFechOk := .F.
				DisarmTransaction() 
				Break
			EndIf
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณConsiste Filiais e Acessos                                             ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If !( (cAliasSRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
				dbSelectArea(cAliasSRA)
				dbSkip()
				Loop
			EndIf
			
		    If cTipCal $ "0*1*2" //Vale transporte, refeicao ou alimentacao
		    	lFechOk := Gpm18FecBen(cAliasSRA,cProcesso,cPeriodo,cRoteiro,cNumPag,cAnoMes,cTipCal,@aLog)
		    	
		    	If !lFechOk
		    		DisarmTransaction()
		    		Break
		    	EndIf
			ElseIf cTipCal == "3" //Plano de Saude 
				
				lFechOk := Gpm18FecPS(cAliasSRA,@cFilAux,@aCodFol,cAnoMes,cProcesso,cRoteiro,cPeriodo,cNumPag,aStruRHO,aStruRHP,aStruRHR,aStruRHS)
			
			ElseIf cTipCal == "4" //PLR
			
				lFechOk := Gpm18FecPR(cAliasSRA,cAnoMes,cProcesso,cRoteiro,cPeriodo,cNumPag,aSRCFields,aSRDFields,@aSindPLR)
				
			ElseIf cTipCal == "5" //Outros Beneficios
				
				lFechOk := Gpm18FecOB(cAliasSRA,cProcesso,cRoteiro,cPeriodo,cNumPag,aRIQFields,aRIRFields)
		
			EndIf
			
			DbSelectArea( cAliasSRA )
			DbSkip()
			
			oSelf:IncRegua1(OemToAnsi(STR0005))
		EndDo
		
		If cTipCal == "4" //PLR
			
			DbSelectArea("RCE")
			DbSetOrder(1)
			
			For nX := 1 to Len(aSindPLR)
			
				//Grava historico do PLR no sindicato e zera dados de calculo
				If RCE->(DbSeek(aSindPLR[nX,1]+aSindPLR[nX,2]))
					nParcPLR := FBusParcPLR(aSindPLR[nX,3],RCE->RCE_PLRARC)
					If !Empty(RCE->RCE_PLRTPC) .and. ( AllTrim(Str(nParcPLR)) == RCE->RCE_PLRPAR .or. nParcPLR == 0 )
						DbSelectArea("RG4")
						DbSetOrder(2)
						If !DbSeek(RCE->RCE_FILIAL+RCE->RCE_CODIGO+"1")
							RecLock("RG4",.T.)
							RG4_FILIAL	:= RCE->RCE_FILIAL
							RG4_CODIGO	:= RCE->RCE_CODIGO
							RG4_PLRTPC 	:= RCE->RCE_PLRTPC
							RG4_PLRBSC 	:= RCE->RCE_PLRBSC
							RG4_PLRVLR	:= RCE->RCE_PLRVLR
							RG4_PLRPER	:= RCE->RCE_PLRPER
							RG4_PLRVMI	:= RCE->RCE_PLRVMI
							RG4_PLRVMA	:= RCE->RCE_PLRVMA
							RG4_PLRMAS	:= RCE->RCE_PLRMAS
							RG4_PLRARC	:= RCE->RCE_PLRARC
							RG4_PLRAMP	:= cPeriodo
							RG4_TIPO	:= "1"
							RG4_USER	:= __cUserID
							RG4->(MsUnLock())
						EndIf
						RecLock("RCE",.F.)
						RCE->RCE_PLRTPC	:= ""
						RCE->RCE_PLRBSC	:= ""
						RCE->RCE_PLRVLR	:= 0
						RCE->RCE_PLRPER	:= 0
						RCE->RCE_PLRVMI	:= 0
						RCE->RCE_PLRVMA	:= 0
						RCE->RCE_PLRMAS	:= ""
						RCE->RCE_PLRARC	:= ""
						RCE->RCE_PLRPAR	:= ""
						RCE->RCE_PLRQTD	:= 0
						RCE->(MsUnLock())
					EndIf	
				EndIf
			Next nX
			fPackGpe("SRC") //Limpa os registros deletados
			fPackGpe("RGB")
		EndIf
	
	End Transaction

End Sequence

If (Select( "QSRA" ) > 0)
	QSRA->(DbCloseArea())
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fechamento do Periodo na tabela RCH                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lFechOk

	If cTipCal == "3" //Plano de Saude
		RHO->( DbCloseArea() )
		RHR->( DbCloseArea() )
		/*
		ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		ณ Excluir Fisicamente os arquivos do plano de saude.           ณ  
		ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		MsgRun( OemToAnsi(STR0026), OemToAnsi(STR0027), {|| Chk_Pack( "RHO", -1 , 1 ), Chk_Pack( "RHR", -1 , 1 )  }) //"Preparando Arquivos para o Proximo Periodo"###"Aguarde..." 
	EndIf
	
	DbSelectArea( "RCH" )
	RCH->(dbGoTo(aPerAtual[1,12])) //Posiciona no periodo selecionaddo nos parametros
	
	RecLock("RCH",.F.)
    RCH->RCH_DTFECH	:= dDataBase 
    RCH->RCH_STATUS	:= '5'              // Periodo Fechado
    RCH->RCH_PERSEL := '2'				// Periodo Nใo selecionado
	RCH->( MsUnlock() )
	
	If !Empty(aNextPer)
		RCH->(dbGoTo(aNextPer[1,12])) //Posiciona no proximo periodo
		RecLock("RCH",.F.)  
		RCH->RCH_PERSEL := '1'				// Periodo selecionado
		RCH->( MsUnlock() )
	EndIf

EndIf

oSelf:SaveLog( STR0001+" - "+STR0006) //"Fechamento de Perํodo dos Beneficios"##"Fim do processamento"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apresenta com Log de erros                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lFechOk
	MsgInfo( STR0028 , STR0006 ) // "Fechamento finalizado com sucesso!" ## "Fim do Processamento"
Else
	fMakeLog(aLog,aTitle,,,cTitLog+cAnoMes,STR0007,"M","P",,.F.)  //"LOG de Ocorrencias - "Fechamento de Perํodo dos Beneficios"
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณGpem018ValFechณ Autor ณ Leandro Drumond     ณ Data ณ31/07/13ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณValidar o Fechamento do Mes Anterior e Mes Seguinte		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 		                                   					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ GPEM018           			                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function Gpem018ValFech( cFilRCH 	,;	// Filial de RCH
								cProcesso	,;	// Codigo do Processo
								cRoteiro		,;	// Codigo do Roteiro
								cPeriodo		,;	// Codigo do Periodo
								cNumPag		,;	// Codigo da Semana
								aNextPer	,;	// @ Array com informacoes do proximo periodo
								aPerAtual	,;	// @ Array com informacoes do periodo selecionado
								cAnoMes		,;	// @ MesAno do periodo selecionado
								lVldProx	,;	// Se valida proximo periodo
								lVldInteg   ;   // Se valida se periodo foi integrado
							  )
							  
Local aArea		:= RCH->( GetArea() )
Local aPerErros	:=	{}
Local cAliasRCH	:= "RCH"
Local lRet 		:= .T. 
Local nX 		:= 0

DEFAULT aNextPer := {}

Begin Sequence

	DbSelectArea( cAliasRCH )
	DbSetOrder( RetOrdem("RCH","RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG") )
	DbSeek( cFilRCH + cProcesso + cRoteiro + cPeriodo + cNumPag, .F. )
	
	If (cAliasRCH)->( Eof() )
		aAdd( aPerErros, STR0008 ) // "Periodo informado nใo cadastrado ou ja fechado."
		lRet := .F.
		Break   
	EndIf
	
	If !Empty((cAliasRCH)->RCH_DTFECH)
		aAdd( aPerErros, STR0009 )	//"O perํodo selecionado jแ estแ fechado."
		lRet := .F.
		Break
	EndIf
	
	If lVldInteg
		If Empty((cAliasRCH)->RCH_DTINTE)
			aAdd( aPerErros, STR0029 )	//"O perํodo nใo foi integrado com a folha. Realize a integra็ใo antes do fechamento."
			lRet := .F.
			Break
		EndIf
	EndIf
	
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณArray com as informacoes do periodo selecionado nos 		   ณ
	ณparametros.					                               ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	aAdd( aPerAtual, { 	(cAliasRCH)->RCH_FILIAL	,;
						(cAliasRCH)->RCH_PER	,;
						(cAliasRCH)->RCH_NUMPAG	,;
						(cAliasRCH)->RCH_PROCES	,;
						(cAliasRCH)->RCH_ROTEIR	,;
						(cAliasRCH)->RCH_MES	,;
						(cAliasRCH)->RCH_ANO	,;
						(cAliasRCH)->RCH_DTPAGO	,;
						(cAliasRCH)->RCH_DTINI	,;
						(cAliasRCH)->RCH_DTFIM	,;
						.T.						,;
						(cAliasRCH)->(Recno())  ;							
				} )
	cAnoMes := (cAliasRCH)->RCH_ANO + (cAliasRCH)->RCH_MES
	
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณValidacao do Periodo Anterior                                 ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	(cAliasRCH)->( DbSkip(-1) )
	If 	( (cAliasRCH)->( !BOF() ))					.and.	;
		( (cAliasRCH)->RCH_FILIAL == cFilRCH ) 	.and.	;
		( (cAliasRCH)->RCH_PROCES == cProcesso )	.and. 	;
		( (cAliasRCH)->RCH_ROTEIR == cRoteiro ) 	.and.	;
		( Empty( (cAliasRCH)->RCH_DTFECH ) )
	
		aAdd( aPerErros, STR0010 ) // "O periodo anterior nao foi fechado"
		lRet := .F.		
	EndIf
	
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณValidacao do Periodo Seguinte                                 ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If (cAliasRCH)->( BOF() )
		(cAliasRCH)->( DbSkip() )
	Else
		(cAliasRCH)->( DbSkip(+2) )
	EndIf
	
	If 	( (cAliasRCH)->( !Eof() ) ) 				.and. ;
		( (cAliasRCH)->RCH_FILIAL == cFilRCH ) 	.and. ;
		( (cAliasRCH)->RCH_PROCES == cProcesso )  	.and. ;
		( (cAliasRCH)->RCH_ROTEIR == cRoteiro )		.and. ;
		( !Empty( (cAliasRCH)->RCH_DTFECH ) )
	
		If lVldProx
			aAdd( aPerErros, STR0011 ) // "O periodo seguinte ja foi fechado"
			lRet := .F.
		EndIf
	
	ElseIf 	( ( (cAliasRCH)->( !Eof() ) ) 				.and. ;
			( ( (cAliasRCH)->RCH_FILIAL <> cFilRCH )	.or.  ;
			( (cAliasRCH)->RCH_PROCES <> cProcesso )  	.or.  ;
			( (cAliasRCH)->RCH_ROTEIR <> cRoteiro) ) )	.or.  ;
			( (cAliasRCH)->( Eof() ))
	
		If lVldProx
			aAdd( aPerErros, STR0012 ) // "Nใo existe perํodo posterior aberto."
			lRet := .F.
		EndIf
		
	Else
	
		/*
		ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		ณArray com as informacoes do proximo periodo - Transf. Verbas  ณ
		ณPeriodo de Controle da Semana                                 ณ
		ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		aAdd( aNextPer, { 	(cAliasRCH)->RCH_FILIAL	,;
							(cAliasRCH)->RCH_PER	,;
							(cAliasRCH)->RCH_NUMPAG	,;
							(cAliasRCH)->RCH_PROCES	,;
							(cAliasRCH)->RCH_ROTEIR	,;
							(cAliasRCH)->RCH_MES	,;
							(cAliasRCH)->RCH_ANO	,;
							(cAliasRCH)->RCH_DTPAGO	,;
							(cAliasRCH)->RCH_DTINI	,;
							(cAliasRCH)->RCH_DTFIM	,;
							.T.						,;
							(cAliasRCH)->(Recno())  ;							
					} )
	EndIf
End Sequence

If Len(aPerErros) > 0
	aAdd(aTitle, OemToAnsi(STR0013))  //"Nao foi possivel concluir o fechamento do perํodo" 
	aAdd( aLog,{} )	
	For nX := 1 To Len( aPerErros)
		aAdd( aLog[1], aPerErros[nX] ) 
	Next nX
	aAdd( aLog[1], "" )
EndIf

RestArea( aArea )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณGp018VldPar   ณ Autor ณ Leandro Drumond     ณ Data ณ01/08/13ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณValidar campos digitados no pergunte (SX1)				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 		                                   					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Valid pergunte     			                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Function Gp018VldPar(cProcesso,cRoteiro,cPeriodo,cSemana)

Local aPerAtual	:= {}
Local cFilRCH
Local cTipoRot  := fGetTipoRot( cRoteiro )
Local lRet 		:= .T.

DEFAULT cProcesso := ""
DEFAULT cRoteiro  := ""
DEFAULT cPeriodo  := ""
DEFAULT cSemana   := ""

Begin Sequence

	If Empty(cProcesso)
		MsgInfo( STR0015 , STR0014 ) // "Selecione um processo." ## "Atencao"
		lRet := .F.
		Break
	EndIf
	
	If Empty(cRoteiro)
		MsgInfo( STR0016 , STR0014 ) // "Selecione um roteiro." ## "Atencao"
		lRet := .F.
		Break
	EndIf
	
	If FunName() == "GP131CALC"  //Vale transporte, refeicao, alimentacao
		If cTipoRot $ '8*D*E'
			MsgInfo( STR0017 , STR0014 ) // "Disponํvel apenas o roteiro de vale transporte para fechamento" ## "Atencao"
			lRet := .F.
			Break
		EndIf
	EndIf
	
	If FunName() == "GPEA001" //Plano de Saude
		If cTipoRot <> 'C'
			MsgInfo( STR0025 , STR0014 ) // "Disponํvel apenas o roteiro de vale alimenta็ใo para fechamento" ## "Atencao"
			lRet := .F.
			Break
		EndIf
	EndIf
	
	If Empty(cPeriodo)
		If !fGetPerAtual( @aPerAtual, , cProcesso, cRoteiro )
			MsgInfo( STR0008 , STR0014 ) // "Perํodo selecionado jแ esta fechado!" ## "Atencao"
			Return(.F.)
		Else
			SetMVValue("GPEM018","MV_PAR01",cProcesso)
			SetMVValue("GPEM018","MV_PAR02",cRoteiro)
			SetMVValue("GPEM018","MV_PAR03",aPerAtual[1,1])
			SetMVValue("GPEM018","MV_PAR04",aPerAtual[1,2])
			cPeriodo	:= aPerAtual[1,1]
			cSemana		:= aPerAtual[1,2]
			Pergunte("GPEM018",.F.)
		EndIf
	EndIf
		
	cFilRCH	:= xFilial("RCH")

	DbSelectArea("RCH")
	RCH->( dbsetOrder( Retorder( "RCH" , "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG" ) ) )

	If !(RCH->( dbSeek( cFilRCH + cProcesso + cRoteiro + cPeriodo + cSemana, .F. ) ))
		If Empty(cPeriodo)
			MsgInfo( STR0020 , STR0014 ) // "Nenhum Roteiro Cadastrado com este Processo!" ## "Atencao"
		Else
			MsgInfo( STR0021 , STR0014 ) // "Nenhum Roteiro Cadastrado com este Periodo!" ## "Atencao"
		EndIf
		lRet := .F.
		Break
	EndIf
	
	If !Empty(RCH->RCH_DTFECH)
		MsgInfo( STR0022 , STR0014 ) // "Perํodo selecionado jแ esta fechado!" ## "Atencao"
		lRet := .F.
		Break
	EndIf

End Sequence
		
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณfBuscaDtPg     บAutor  ณClaudinei Soaresบ Data ณ 25/03/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a data de pagamento de uma verba na SRC,              บฑฑ
ฑฑบ          ณPrimeira ocorrencia                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBuscaDtPg(cAnoMes,cVerba,cNumPag)

Local aArea		:= GetArea()
Local lAchou	:= .F.
Local dDtPag	:= CtoD("//")
Local lRet		:= .F.

lRet := fPosPeriodo( xFilial("RCH",SRA->RA_FILIAL), SRA->RA_PROCES, cAnoMes, cNumPag, If(SRA->RA_CATFUNC $ "P*A", fGetCalcRot("9"),fGetRotOrdinar()))
If !lRet
	lRet := fPosPeriodo( xFilial("RCH",SRA->RA_FILIAL), SRA->RA_PROCES, cAnoMes, cNumPag,  fGetCalcRot("C") )
EndIf

If lRet
	dDtPag	:= RCH->RCH_DTPAGO
EndIf

RestArea(aArea)

Return(dDtPag)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGpm18FecBenบAutor  ณLeandro Drumond    บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove dados do calculo de VR, VT e VA para historico         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gpm18FecBen(cAliasSRA,cProcesso,cPeriodo,cRoteiro,cNumPag,cAnoMes,cTipCal,aLog,cTemMov)

Local lRet := .T.
Local lNovo := NovoCalcBEN()

If (SR0->(DbSeek((cAliasSRA)->(RA_FILIAL + RA_MAT)+cTipCal))) .And. (!Empty(SR0->R0_QDIACAL) .OR. !Empty(SR0->R0_VALCAL) )

	While SR0->(!Eof() .and. R0_FILIAL+R0_MAT+R0_TPVALE == (cAliasSRA)->(RA_FILIAL + RA_MAT) + cTipCal)
		cTemMov := "S"
		
		If lNovo
			cSeek := (cAliasSRA)->RA_FILIAL+SR0->R0_NROPED+cPeriodo+cNumPag+cRoteiro +(cAliasSRA)->RA_MAT+cTipCal+SR0->R0_CODIGO
			//Se usa calculo novo fecha apenas o perํodo selecionado para fechamento.
			If !(SR0->R0_PERIOD + SR0->R0_NROPGT == cPeriodo + cNumPag)
				SR0->(DbSkip())
				Loop
			EndIf
		Else
			cSeek := (cAliasSRA)->(RA_FILIAL + RA_MAT)+cTipCal+SR0->R0_CODIGO+cPeriodo+cNumPag+cRoteiro
		EndIf
		
		If RG2->(DbSeek(cSeek))
			aAdd( aLog[1], (cAliasSRA)->RA_FILIAL + "  " + (cAliasSRA)->RA_MAT + "-" + (cAliasSRA)->RA_NOME ) 
			lRet := .F.
			Exit
		Else
			RG2->( RecLock( "RG2" , .T. ) )
		EndIf
		
		RG2->RG2_FILIAL	:= SR0->R0_FILIAL
		RG2->RG2_MAT   	:= SR0->R0_MAT          
		RG2->RG2_PERIOD	:= cPeriodo
		RG2->RG2_NROPGT	:= cNumPag
		RG2->RG2_TPVALE	:= SR0->R0_TPVALE
		RG2->RG2_CODIGO	:= SR0->R0_CODIGO
		RG2->RG2_ANOMES	:= cAnoMes
		RG2->RG2_ROTEIR	:= cRoteiro
		If lNovo
			RG2->RG2_TPBEN	:= SR0->R0_TPBEN
			RG2->RG2_PEDIDO	:= Val(SR0->R0_PEDIDO)
			RG2->RG2_NROPED := SR0->R0_NROPED
			RG2->RG2_VALFIX := SR0->R0_QVALFIX
			RG2->RG2_VALSEG := SR0->R0_QVALSEG
			RG2->RG2_VALTER := SR0->R0_QVALTER
			RG2->RG2_VALQUA := SR0->R0_QVALQUA
			RG2->RG2_VALQUI := SR0->R0_QVALQUI
			RG2->RG2_VALSEX := SR0->R0_QVALSEX
			RG2->RG2_VALSAB := SR0->R0_QVALSAB
			RG2->RG2_VALDOM := SR0->R0_QVALDOM
		Else
			RG2->RG2_PEDIDO	:= 1
			If cTipCal == "0"
				RG2->RG2_TPBEN	:= PosAlias( "SRN" , SR0->R0_CODIGO , xFilial("SRN") , "RN_TPBEN" , 1 )
			Else
				RG2->RG2_TPBEN	:= PosAlias( "RFO" , SR0->R0_TPVALE+SR0->R0_CODIGO , xFilial("RFO") , "RFO_TPBEN" , 1 )
			EndIf
		EndIf
		RG2->RG2_DIAPRO	:= SR0->R0_DIASPRO
		RG2->RG2_DIACAL	:= SR0->R0_QDIACAL
		RG2->RG2_VALCAL	:= SR0->R0_VALCAL
		RG2->RG2_CUSUNI	:= SR0->R0_VLRVALE
		RG2->RG2_CUSFUN	:= SR0->R0_VLRFUNC
		RG2->RG2_CUSEMP	:= SR0->R0_VLREMP
		If cTipCal == "0"
			RG2->RG2_PERC	:= 0
		Else
		    RG2->RG2_PERC	:= PosAlias( "RFO" , SR0->R0_TPVALE+SR0->R0_CODIGO , xFilial("RFO") , "RFO_PERC" , 1 )
		EndIf
		RG2->RG2_SALBSE	:= SR0->R0_SALBASE
		RG2->RG2_CC		:= SR0->R0_CC
		RG2->RG2_DIADIF	:= SR0->R0_QDIADIF
		RG2->RG2_VALDIF	:= SR0->R0_VALDIF
		RG2->RG2_CUNIDF	:= SR0->R0_CUNIDF
		RG2->RG2_CFUNDF	:= SR0->R0_CFUNDF
		RG2->RG2_CEMPDF	:= SR0->R0_CEMPDF
		
		RG2->RG2_VTDUTE	:= SR0->R0_QDIAINF
		RG2->RG2_VTDNUT	:= SR0->R0_QDNUTIL
		RG2->RG2_DUTILM	:= SR0->R0_DUTILM
		RG2->RG2_DNUTIM	:= SR0->R0_DNUTIM
		RG2->RG2_FALTAS	:= SR0->R0_FALTAS
		RG2->RG2_FERIAS	:= SR0->R0_FERIAS
		RG2->RG2_AFAST	:= SR0->R0_AFAST
		
		If SR0->(ColumnPos("R0_SLDANT")) > 0 .and. SR0->(ColumnPos("R0_VALORI"))
			RG2->RG2_SLDANT	:= SR0->R0_SLDANT
			RG2->RG2_VALORI	:= SR0->R0_VALORI
		EndIf		
		
		RG2->( MsUnlock() )
		
		If lNovo
			//deleta itens do beneficio - SR0 
			SR0->( RecLock( "SR0" , .F. ) )
			SR0->(dbDelete())
			SR0->(MsUnLock())
		Else
			//Limpa itens do beneficio - SR0 
			SR0->( RecLock( "SR0" , .F. ) )
			SR0->R0_DIASPRO	:= 0
			SR0->R0_DUTILM	:= 0
			SR0->R0_DNUTIM	:= 0
			SR0->R0_SALBASE	:= 0
			SR0->R0_CC		:= ""
			SR0->R0_FALTAS 	:= 0
			SR0->R0_FERIAS 	:= 0
			SR0->R0_AFAST 	:= 0
			SR0->R0_QDIADIF	:= 0
			SR0->R0_VALDIF 	:= 0
			SR0->R0_CUNIDF 	:= 0
			SR0->R0_CFUNDF	:= 0
			SR0->R0_CEMPDF	:= 0
			SR0->R0_QDIACAL	:= 0
			SR0->R0_VALCAL 	:= 0
			SR0->R0_VLRVALE	:= 0
			SR0->R0_VLRFUNC	:= 0
			SR0->R0_VLREMP 	:= 0					
			SR0->R0_DPROPIN := 0
			If SR0->(ColumnPos("R0_SLDANT")) > 0 .and. SR0->(ColumnPos("R0_VALORI"))
				SR0->R0_SLDANT := 0
				SR0->R0_VALORI := 0
			EndIf					
			MsUnLock()
		EndIf

		SR0->(DbSkip())
	
	EndDo

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGpm18FecPS บAutor  ณLeandro Drumond    บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove dados do calculo do Plano de Saude para historico      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gpm18FecPS(cAliasSRA,cFilAux,aCodFol,cAnoMes,cProcesso,cRoteiro,cPeriodo,cNumPag,aStruRHO,aStruRHP,aStruRHR,aStruRHS,cTemMov,lThread)

Local cField 		:= ""
Local cDestField 	:= ""
Local cKey			:= ""
Local dDtPag 		:= CtoD("")
Local lRet   		:= .T.
Local nT	 		:= 0
Local nExistFld		:= 0
Local lExcPlano		:= .F.
Local cAliasPLA		
Local lNovo 		:= .F.
Local nRecno		:= 0

DEFAULT lThread 	:= .F.

If cFilAux <> (cAliasSRA)->RA_FILIAL
	Fp_CodFol(@aCodFol , (cAliasSRA)->RA_FILIAL, .F.) //Carrega verbas
	cFilAux := (cAliasSRA)->RA_FILIAL
EndIf


DbSelectArea( "RHO" )

If DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT )

	While !Eof() .and. RHO->(RHO_FILIAL + RHO_MAT) == (cAliasSRA)->(RA_FILIAL + RA_MAT)
		If RHO->(RHO_COMPPG) == cAnoMes
			cTemMov := "S"

			//Busca a data de pagamento da folha do funcionario
			If Empty(dDtPag)
				dDtPag 	 := fBuscaDtPg(cAnoMes,aCodFol[318,1],cNumPag)
			EndIf
			
			//utilizado query por que nใo tem indice, apos cria็ใo do indice na 12.1.17, trocar pelo seek
			cAliasPLA := GetNextAlias()
			BeginSql alias cAliasPLA
				SELECT RHP_PD, R_E_C_N_O_ AS RECNO
				FROM %table:RHP% RHP
				WHERE RHP.RHP_FILIAL = %exp:RHO->RHO_FILIAL%
				AND RHP.RHP_MAT    = %exp:RHO->RHO_MAT%
				AND RHP.RHP_TPFORN = %exp:RHO->RHO_TPFORN%
				AND RHP.RHP_CODFOR = %exp:RHO->RHO_CODFOR%
				AND RHP.RHP_ORIGEM = %exp:RHO->RHO_ORIGEM%
				AND RHP.RHP_PD	   = %exp:RHO->RHO_PD%
				AND RHP.RHP_COMPPG = %exp:RHO->RHO_COMPPG%
				AND RHP.RHP_CODIGO = %exp:RHO->RHO_CODIGO%
				AND RHP.RHP_DTOCOR = %exp:RHO->RHO_DTOCOR%
				AND RHP.RHP_TPLAN  = %exp:RHO->RHO_TPLAN%
				AND RHP.%notDel%
			EndSql
			
			If !(lNovo := (cAliasPLA)->(eof()))
				nRecno := (cAliasPLA)->RECNO
			EndIf 
			(cAliasPLA)->(dbCloseArea())
			
			If nRecno > 0
				RHP->(DbGoto(nRecno))
			EndIf
			RHP->( RecLock( "RHP" ,  lNovo ) )
			
			
			If Empty( RHP->RHP_DATPGT )
				RHP->RHP_DATPGT:= dDtPag
			Endif
			
			For nT := 1 To Len( aStruRHO )
				cField := aStruRHO[nT, 1]
				cDestField 	:= "RHP" + Substr(cField, At("_", cField) )
				nExistFld 	:= aScan( aStruRHP, { |x| x[1] == cDestField }  )
				If nExistFld > 0
					RHP->( &cDestField ) := RHO->( &cField )
				EndIf
			Next nT 
			RHP->(MsUnlock())
			
			DbSelectArea( "RHO" )
			RHO->( RecLock( "RHO" , .F. ) )
			dbDelete()
			MsUnlock() 
		EndIf
		DbSkip()
	EndDo
	
EndIf

DbSelectArea( "RHR" )

If DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cAnoMes, .F. )
	//Busca a data de pagamento da folha do funcionario
	If Empty(dDtPag)
		dDtPag 	 := fBuscaDtPg(cAnoMes,aCodFol[318,1],cNumPag)
	EndIf		

	While !Eof() .and. RHR->(RHR_FILIAL + RHR_MAT + RHR_COMPPG) == (cAliasSRA)->(RA_FILIAL + RA_MAT) + cAnoMes
		cTemMov := "S"
		If RHR->RHR_TPLAN == "1"
			DbSelectArea( "RHS" )
			
			cKey := RHR->(RHR_FILIAL+RHR_MAT+RHR_COMPPG+RHR_ORIGEM+RHR_CODIGO+RHR_TPLAN+RHR_TPFORN+RHR_CODFOR+RHR_TPPLAN+RHR_PLANO+RHR_PD )
			
			If lThread 
		   		If !LockByName(cKey)
		   			RHR->(DbSkip())
		   			Loop
		   		EndIf
		   	EndIf
			
			If DbSeek( cKey )
				RHS->( RecLock( "RHS" , .F. ) )
			Else
				RHS->( RecLock( "RHS" , .T. ) )
			EndIf

			If Empty( RHS->RHS_DATPGT )
				RHS->RHS_DATPGT:= dDtPag
			Endif

			For nT := 1 To Len( aStruRHR )
				cField := aStruRHR[nT, 1]
				cDestField 	:= "RHS" + Substr(cField, At("_", cField) )
				nExistFld 	:= aScan( aStruRHS, { |x| x[1] == cDestField }  )
				If nExistFld > 0
					RHS->( &cDestField ) := RHR->( &cField )
				EndIf
			Next nT 
			MsUnlock()
			
			If lThread 
				UnLockByName(cKey)
	   		EndIf
		EndIf
		
		DbSelectArea( "RHR" )
		RHO->( RecLock( "RHR" , .F. ) )
		dbDelete()
		MsUnlock() 
		DbSkip()		
	EndDo
EndIf

/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Apos o Fechamento verifica se ha plano de saude com Periodo Final	ณ
ณ IGUAL OU MENOR que o cAnoMes  para encerrar o plano do titular,   ณ
ณ seus dependentes e agregados.										ณ         
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
DbSelectArea( "RHK" )
If DbSeek(  (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT, .F. )
	While RHK->(! Eof() ) .and. RHK->( RHK_FILIAL + RHK_MAT ) == (cAliasSRA)->( RA_FILIAL + RA_MAT )
      lExcPlano	:= .F.
		If ! Empty( RHK->RHK_PERFIM ) .and. Right(RHK->RHK_PERFIM,4) + Left(RHK->RHK_PERFIM,2) <= cAnoMes
			DbSelectArea( "RHN" )
			
			cKey := RHK->RHK_FILIAL+RHK->RHK_MAT+DtoS(dDataBase)
			
			If lThread 
		   		If !LockByName(cKey)
		   			RHK->(DbSkip())
		   			Loop
		   		EndIf
		   	EndIf			
			
			RecLock( "RHN", .T. )
			RHN->RHN_FILIAL 	:= RHK->RHK_FILIAL
			RHN->RHN_MAT		:= RHK->RHK_MAT
			RHN->RHN_DATA		:= dDataBase
			RHN->RHN_OPERAC	:= "2"				// 1=Alteracao;2=Exclusao
			RHN->RHN_ORIGEM	:= "1"				// 1=Titular;2=Dependente;3=Agregado
			RHN->RHN_TPALT	:= "04"			// 01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros
			RHN->RHN_TPFORN	:= RHK->RHK_TPFORN
			RHN->RHN_CODFOR	:= RHK->RHK_CODFOR
			RHN->RHN_TPPLAN	:= RHK->RHK_TPPLAN
			RHN->RHN_PLANO	:= RHK->RHK_PLANO
			RHN->RHN_PD		:= RHK->RHK_PD
			RHN->RHN_PDDAGR	:= RHK->RHK_PDDAGR
			RHN->RHN_PERINI	:= RHK->RHK_PERINI
			RHN->RHN_PERFIM	:= RHK->RHK_PERFIM
	   		RHN->( MsUnlock() )
			lExcPlano := .T.
			
			If lThread
				UnLockByName(cKey)
			EndIf
		EndIf	

		DbSelectArea( "RHL" )
		If DbSeek(  RHK->( RHK_FILIAL + RHK_MAT + RHK_TPFORN + RHK_CODFORN ), .F. )
			While RHL->(!Eof()) .and. RHL->(RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR) == RHK->(RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR)
				If !(Empty( RHL->RHL_PERFIM )) .and. (Right(RHL->RHL_PERFIM,4) + Left(RHL->RHL_PERFIM,2) <= cAnoMes	)
					DbSelectArea( "RHN" )
					
					cKey := RHL->RHL_FILIAL+RHL->RHL_MAT+RHL->RHL_CODIGO+RHL->RHL_TPFORN+RHL->RHL_CODFORN+RHL->RHL_TPPLAN
			
					If lThread 
				   		If !LockByName(cKey)
				   			RHL->(DbSkip())
				   			Loop
				   		EndIf
				   	EndIf
				   	
					RecLock( "RHN", .T. )
					RHN->RHN_FILIAL 	:= RHL->RHL_FILIAL
					RHN->RHN_MAT		:= RHL->RHL_MAT
					RHN->RHN_DATA		:= dDataBase
					RHN->RHN_OPERAC	:= "2"				// 1=Alteracao;2=Exclusao
					RHN->RHN_ORIGEM	:= "2"				// 1=Titular;2=Dependente;3=Agregado
					RHN->RHN_TPALT	:= "04"				// 01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros
					RHN->RHN_CODIGO	:= RHL->RHL_CODIGO
					RHN->RHN_TPFORN	:= RHL->RHL_TPFORN
					RHN->RHN_CODFOR	:= RHL->RHL_CODFORN
					RHN->RHN_TPPLAN	:= RHL->RHL_TPPLAN
					RHN->RHN_PLANO	:= RHL->RHL_PLANO	
					RHN->RHN_PD		:= RHK->RHK_PD
					RHN->RHN_PDDAGR	:= RHK->RHK_PDDAGR	
					RHN->RHN_PERINI	:= RHL->RHL_PERINI
					RHN->RHN_PERFIM	:= RHL->RHL_PERFIM
					RHN->( MsUnlock() )

					// Exclui o plano de saude do DEPENDENTE
					DbSelectArea( "RHL" )
					RHL->( RecLock( "RHL" , .F. ) )
					RHL->( dbDelete() )
					RHL->( MsUnlock() )
					
					If lThread
						UnLockByName(cKey)
					EndIf
				EndIf
				RHL->( DbSkip() )	
			EndDo
      EndIf

		DbSelectArea( "RHM" )	
		If DbSeek(  RHK->( RHK_FILIAL + RHK_MAT + RHK_TPFORN + RHK_CODFORN ), .F. )
			While RHM->(!Eof()) .and. RHM->(RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR) == RHK->(RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR)
				If !(Empty( RHM->RHM_PERFIM )) .and. (Right(RHM->RHM_PERFIM,4) + left(RHM->RHM_PERFIM,2) <= cAnoMes )

					cKey := RHM->RHM_FILIAL+RHM->RHM_MAT+RHM->RHM_CODIGO+RHM->RHM_TPFORN+RHM->RHM_CODFOR+RHM->RHM_TPPLAN
			
					If lThread 
				   		If !LockByName(cKey)
				   			RHM->(DbSkip())
				   			Loop
				   		EndIf
				   	EndIf

					DbSelectArea( "RHN" )
					RecLock( "RHN", .T. )
					RHN->RHN_FILIAL 	:= RHM->RHM_FILIAL
					RHN->RHN_MAT		:= RHM->RHM_MAT
					RHN->RHN_DATA		:= dDataBase
					RHN->RHN_OPERAC		:= "2"				// 1=Alteracao;2=Exclusao
					RHN->RHN_ORIGEM		:= "3"				// 1=Titular;2=Dependente;3=Agregado
					RHN->RHN_TPALT		:= "04"				// 01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros
					RHN->RHN_CODIGO		:= RHM->RHM_CODIGO
					RHN->RHN_NOME		:= RHM->RHM_NOME
					RHN->RHN_TPFORN		:= RHM->RHM_TPFORN
					RHN->RHN_CODFOR		:= RHM->RHM_CODFOR
					RHN->RHN_TPPLAN		:= RHM->RHM_TPPLAN
					RHN->RHN_PLANO		:= RHM->RHM_PLANO
					RHN->RHN_PD			:= RHK->RHK_PD
					RHN->RHN_PDDAGR		:= RHK->RHK_PDDAGR
					RHN->RHN_PERINI		:= RHM->RHM_PERINI
					RHN->RHN_PERFIM		:= RHM->RHM_PERFIM
					RHN->( MsUnlock() )
	
					If lThread
						UnLockByName(cKey)
					EndIf
	
					// Exclui o plano de saude do AGREGADO
					DbSelectArea( "RHM" )
					RHM->( RecLock( "RHM" , .F. ) )
					RHM->( dbDelete() )
					RHM->( MsUnlock() )
            	EndIf
            	RHM->( DbSkip() )
			EndDo
   		EndIf

      	If lExcPlano
			// Depois de Validar e Excluir SE EXISTIREM os planos de saude dos Dep./Agreg.,
			// Exclui o plano de saude do TITULAR
			DbSelectArea( "RHK" )
			RHK->( RecLock( "RHK" , .F. ) )
			RHK->( dbDelete() )
			RHK->( MsUnlock() )
		EndIf
		RHK->( DbSkip() )
	EndDo
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGpm18FecPR บAutor  ณLeandro Drumond    บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove dados do calculo do PLR para historico      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gpm18FecPR(cAliasSRA,cAnoMes,cProcesso,cRoteiro,cPeriodo,cNumPag,aSRCFields,aSRDFields, aSindPLR,cTemMov)
Local aArea		:= GetArea()
Local dDataAux 	:= StoD(cAnoMes + "01")
Local lRet 		:= .T.
Local nCposSRD	:= 0
Local nPosCpo	:= 0
Local nCount	:= 0				

If (SRC->(DbSeek((cAliasSRA)->(RA_FILIAL + RA_MAT)+cProcesso+cRoteiro+cPeriodo+cNumPag)))
	If ( aScan( aSindPLR, { |x| x[1]+x[2] == xFilial("RCE")+(cAliasSRA)->RA_SINDICA }  ) ) == 0
		aAdd( aSindPLR , { xFilial("RCE") , (cAliasSRA)->RA_SINDICA , (cAliasSRA)->RA_MAT } )
	EndIf					

	While SRC->(!Eof() .and. RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO+RC_SEMANA == (cAliasSRA)->(RA_FILIAL + RA_MAT) + cProcesso+cRoteiro+cPeriodo+cNumPag )
	
		cTemMov := "S"
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totaliza qtde de funcionarios que tiveram movimento          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nCount = 0 
   			nCount ++  
	   		nTotFunc ++	
	   	EndIf	

		If SRD->(dbSeek( SRC->(RC_FILIAL + RC_MAT + RC_CC + cAnoMes + RC_PD + RC_SEQ + RC_PERIODO + RC_SEMANA + RC_ROTEIR)))
			RecLock("SRD",.F.,.T.)
		Else
			RecLock("SRD",.T.)
		EndIf
	
		For nCposSRD := 1 To Len(aSRDFields)
			If ( nPosCpo := aScan( aSRCFields, { |x| Substr( x[1], 4, Len(x[1]) - 3 ) == Substr( aSRDFields[nCposSRD,1], 4, Len(aSRDFields[nCposSRD,1]) - 3 ) } ) ) > 0
				SRD->&( aSRDFields[nCposSRD,1] ) := SRC->&( aSRCFields[nPosCpo,1] )
			Else
				Do Case
					Case aSRDFields[nCposSRD,1] == "RD_DATARQ"
						SRD->RD_DATARQ	:= cAnoMes
					Case aSRDFields[nCposSRD,1] == "RD_DATPGT"
						SRD->RD_DATPGT	:= If( Empty( SRC->RC_DATA ), StoD( cAnoMes + StrZero( F_ULTDIA(dDataAux), 2 )  ), SRC->RC_DATA )
					Case aSRDFields[nCposSRD,1] == "RD_MES"
						SRD->RD_MES		:= SubStr(cAnoMes,5,2)
					Case aSRDFields[nCposSRD,1] == "RD_STATUS"
						SRD->RD_STATUS	:= "A"
					Case aSRDFields[nCposSRD,1] == "RD_INSS"
						SRD->RD_INSS	:= PosSrv( SRC->RC_PD, SRC->RC_FILIAL, "RV_INSS" )
					Case aSRDFields[nCposSRD,1] == "RD_IR"
						SRD->RD_IR		:= PosSrv( SRC->RC_PD, SRC->RC_FILIAL, "RV_IR" )
					Case aSRDFields[nCposSRD,1] == "RD_FGTS"
						SRD->RD_FGTS	:= PosSrv( SRC->RC_PD, SRC->RC_FILIAL, "RV_FGTS" )
				EndCase
			EndIf
		Next nCposSRD
		
		SRV->( DbSeek(xFilial("SRV")+SRC->RC_PD ) )
		
		If SRV->RV_TIPOCOD == "1" 
			nTotProvLiq += SRC->RC_VALOR
		ElseIf SRV->RV_TIPOCOD == "2"
			nTotDescLiq += SRC->RC_VALOR
		ElseIf SRV->RV_TIPOCOD == "3"				// Total Base provento 
			nTotBsProv 	+= SRC->RC_VALOR
		ElseIf SRV->RV_TIPOCOD == "4"				// Base Desconto  
			nTotBsDesc	+= SRC->RC_VALOR
		EndIf 
		
		nTotEmp += SRC->RC_VALOR //Soma ao total da empresa
		nTotRegs++ 	// Total de Registros processados
		
		SRD->( MsUnlock() )
		
		SRC->(DbSkip())
	EndDO
	
EndIf

fLimpaRGB((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcesso,cPeriodo,cNumPag,cRoteiro)
fLimpaSRC((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcesso,cPeriodo,cNumPag,cRoteiro)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGpm18FecOB บAutor  ณLeandro Drumond    บ Data ณ  22/02/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove dados do calculo de OUT para historico      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gpm18FecOB(cAliasSRA,cProcesso,cRoteiro,cPeriodo,cNumPag,aRIQFields,aRIRFields,cTemMov,lThread)

Local aVerbas	:= {"RIQ->RIQ_PD","RIQ->RIQ_PD1","RIQ->RIQ_PD2"}
Local aValAux	:= {"RIQ->RIQ_VALBEN","RIQ->RIQ_VLRFUN","RIQ->RIQ_VLREMP"}
Local cKey		:= ""
Local lRet 		:= .T.
Local nCposRIR	:= 0
Local nPosCpo	:= 0
Local nCount	:= 0
Local nX		:= 0

DEFAULT lThread := .F.

DbSelectArea("RIR")
DbSetOrder(1)

DbSelectArea("RIQ")
DbSetOrder(1) //RIQ_FILIAL+RIQ_MAT+RIQ_PROCES+RIQ_ROTEIR+RIQ_PERIOD+RIQ_NUMPAG+RIQ_TPBENE

If (RIQ->(DbSeek((cAliasSRA)->(RA_FILIAL + RA_MAT)+cProcesso+cRoteiro+cPeriodo+cNumPag)))

	While RIQ->(!Eof() .and. RIQ_FILIAL+RIQ_MAT+RIQ_PROCES+RIQ_ROTEIR+RIQ_PERIOD+RIQ_NUMPAG == (cAliasSRA)->(RA_FILIAL + RA_MAT) + cProcesso+cRoteiro+cPeriodo+cNumPag )
	
		cTemMov := "S"
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totaliza qtde de funcionarios que tiveram movimento          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nCount = 0 
   			nCount ++  
	   		nTotFunc ++	
	   	EndIf	

	   	cKey := RIQ->(RIQ_FILIAL + RIQ_MAT + RIQ_PROCES + RIQ_ROTEIR + RIQ_PERIOD + RIQ_NUMPAG + RIQ_TPBENE )
	   	
		If lThread 
	   		If !LockByName(cKey)
	   			RIQ->(DbSkip())
	   			Loop
	   		EndIf
	   	EndIf
	   	 
		If RIR->(dbSeek( cKey ))
			RecLock("RIR",.F.,.T.)
		Else
			RecLock("RIR",.T.)
		EndIf
	
		For nCposRIR := 1 To Len(aRIRFields)
			If ( nPosCpo := aScan( aRIQFields, { |x| Substr( x[1], 4, Len(x[1]) - 3 ) == Substr( aRIRFields[nCposRIR,1], 4, Len(aRIRFields[nCposRIR,1]) - 3 ) } ) ) > 0
				RIR->&( aRIRFields[nCposRIR,1] ) := RIQ->&( aRIQFields[nPosCpo,1] )
			EndIf
		Next nCposRIR
		
		For nX := 1 to Len(aVerbas)
		
			If Empty(&(aVerbas[nX])) .or. &(aValAux[nX]) == 0
				Loop
			EndIf
		
			SRV->( DbSeek(xFilial("SRV")+&(aVerbas[nX]) ) )
			
			If SRV->RV_TIPOCOD == "1" 
				nTotProvLiq += &(aValAux[nX])
			ElseIf SRV->RV_TIPOCOD == "2"
				nTotDescLiq += &(aValAux[nX])
			ElseIf SRV->RV_TIPOCOD == "3"				// Total Base provento 
				nTotBsProv 	+= &(aValAux[nX])
			ElseIf SRV->RV_TIPOCOD == "4"				// Base Desconto  
				nTotBsDesc	+= &(aValAux[nX])
			EndIf 
			
			nTotEmp += &(aValAux[nX]) //Soma ao total da empresa
		Next nX
		
		nTotRegs++ 	// Total de Registros processados
		
		RIR->( MsUnlock() )
		
		If lThread 
	   		UnLockByName(cKey)
	   	EndIf
		
		RIQ->(DbSkip())
	EndDo	
EndIf

fLimpaRIQ((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcesso,cPeriodo,cNumPag,cRoteiro)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLimpaRGB  บAutor  ณLeandro Drumond    บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa incidencias							      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLimpaRGB(cFil,cMat,cProcesso,cPeriodo,cNumPag,cRoteiro)

Local cQuery := ""

cQuery := "DELETE FROM " + RetSqlName("RGB") + " "
cQuery += "WHERE RGB_FILIAL='" + cFil + "' AND "
cQuery += "RGB_PROCES='" + cProcesso + "' AND "
cQuery += "RGB_PERIOD='" + cPeriodo + "' AND "	
cQuery += "RGB_SEMANA='" + cNumPag + "' AND "
cQuery += "RGB_ROTEIR='" + cRoteiro + "' AND "
cQuery += "RGB_MAT='" + cMat + "' "

TcSqlExec( cQuery )

TcRefresh( InitSqlName("RGB") )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLimpaSRC  บAutor  ณLeandro Drumond    บ Data ณ  17/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa registros da SRC					      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLimpaSRC(cFil, cMat, cProc, cPer, cSem, cRot) 

Local cAliasSRC	:= InitSqlName("SRC")
Local cQuery 	:= ""

cQuery := "DELETE FROM " + cAliasSRC + " "
cQuery += "WHERE RC_FILIAL  = '" + cFil + "'"
cQuery += "  AND RC_MAT     = '" + cMat + "'"
cQuery += "  AND RC_PROCES  = '" + cProc + "'"
cQuery += "  AND RC_PERIODO = '" + cPer  + "'" 
cQuery += "  AND RC_SEMANA  = '" + cSem  + "'"
cQuery += "  AND RC_ROTEIR  = '" + cRot  + "'"

TcSqlExec(cQuery)
TcRefresh(cAliasSRC)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLimpaRIQ  บAutor  ณLeandro Drumond    บ Data ณ  22/02/14   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa incidencias							      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLimpaRIQ(cFil,cMat,cProcesso,cPeriodo,cNumPag,cRoteiro)

Local cQuery := ""

cQuery := "DELETE FROM " + RetSqlName("RIQ") + " "
cQuery += "WHERE RIQ_FILIAL='" + cFil + "' AND "
cQuery += "RIQ_PROCES='" + cProcesso + "' AND "
cQuery += "RIQ_PERIOD='" + cPeriodo + "' AND "	
cQuery += "RIQ_NUMPAG='" + cNumPag + "' AND "
cQuery += "RIQ_ROTEIR='" + cRoteiro + "' AND "
cQuery += "RIQ_MAT='" + cMat + "' "

TcSqlExec( cQuery )

TcRefresh( InitSqlName("RIQ") )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFBusParcPLRบAutor  ณLeandro Drumond    บ Data ณ  20/06/14   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca quantidade de parcelas de PLR pagas	      			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FBusParcPLR(cMat,cAno)
Local cAliasPLR := GetNextAlias()
Local cWhere	:= ""
Local cDataAux	:= cAno+"0101"
Local nRet		:= 0

cWhere += "%"
cWhere += " SRD.RD_PROCES = '" + cProcesso + "' AND "
cWhere += " SRD.RD_ROTEIR = '" + cRoteiro + "' AND "
cWhere += " SRD.RD_DTREF = '" + cDataAux + "' "
cWhere += "%"

//Obtem quantidade de registro para a regua de processamento
BeginSql alias cAliasPLR
	SELECT Count(DISTINCT(RD_DATPGT)) AS NUMREG
	FROM %table:SRD% SRD
	WHERE %exp:cWhere% AND
	SRD.%notDel%
EndSql

If (cAliasPLR)->(!Eof())
	nRet := (cAliasPLR)->NUMREG
EndIf

( cAliasPLR )->( dbCloseArea() )

Return nRet