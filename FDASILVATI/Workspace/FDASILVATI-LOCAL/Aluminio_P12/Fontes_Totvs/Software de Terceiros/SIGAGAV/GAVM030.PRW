#INCLUDE "GAVM030.ch"
#include "protheus.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM030   ºAutor  ³Alexandre B. Silva  º Data ³  20/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Contabilizacao off-line de doctos de entrada (ctas a pagar)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM030(aPergunte)

Local lAuto		:= aPergunte != Nil
Local nLenPerg	:= 0
Local lBlind	:= IsBlind()

Local aSays    := {}
Local aButtons := {}
Local nOpcA    := 0
Local nX       := 0
Local cPerg    := "GVM030    "
Local cMvPar   := ""
Local cString  := ""
Local oRegua   := Nil

Private aRotina   := { { STR0001 ,"AllwaysTrue", 0 , 3} }   //"Parametros"
Private cCadastro := STR0002 //"Lançamentos Contábeis Off-Line"
Private INCLUI    := .T.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Mostra Lancamentos Contabeis ?  Sim Nao           ³
//³ mv_par02 - Aglutina Lancamentos         ?  Sim Nao           ³
//³ mv_par03 - Gerar Lancamentos Por        ?  Doc Periodo Dia   ³
//³ mv_par04 - Data Inicial                                      ³
//³ mv_par05 - Data Final                                        ³
//³ mv_par06 - Da Filial                                         ³
//³ mv_par07 - At‚ a Filial                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


// Trata parametros, se houver
If ValType(aPergunte) != "A" // Não passou um array

	aPergunte := {}
	
EndIf

nLenPerg := Len(aPergunte)

If lAuto 

	ConOut("-",80)
	ConOut(STR0002 + " - " + STR0003,80) //"Lançamentos Contábeis Off-Line "###"Documento de Entrada"

	If nLenPerg != 7

		ConOut(STR0004) //"Número de parâmetros incorreto."
		
	Else

		ConOut("")
		ConOut(STR0001) //"Parâmetros"
		ConOut("")	
		nOpcA := 1
		Pergunte(cPerg,.F.)
		SX1->(DbSetOrder(1))
		SX1->(MsSeek(cPerg))
		While !SX1->(Eof()) .And. SX1->X1_GRUPO == cPerg

			nX++		
			If nX <= nLenPerg
			
				cMvPar  := "M->MV_PAR"+StrZero(nX,2)
				&cMvPar := aPergunte[nX]
	
				Do Case
				Case SX1->X1_TIPO=="N"
					cString := AllTrim(Str(aPergunte[nX],SX1->X1_TAMANHO,SX1->X1_DECIMAL))
				Case SX1->X1_TIPO=="D"
					cString := Dtoc(aPergunte[nX])
				Case SX1->X1_TIPO=="C"
					cString := 	aPergunte[nX]
				OtherWise
					cString := "NULL"
				EndCase
				
			Else
			
				cString := "NULL"
				
			EndIf
			
			ConOut(X1Pergunt()+": "+cString)
			SX1->( dbSkip() )
			
		EndDo
		ConOut("")
	
	EndIf
	ConOut("-",80)
		
ElseIf !lBlind

	Pergunte(cPerg,.F.)
	aadd(aSays,STR0005) //"   Este programa tem como objetivo gerar automaticamente os"
	aadd(aSays,STR0006)  //"lançamentos contábeis das entradas de despesas."
	aadd(aSays,STR0007)  //"   ATENÇÃO: A visualização do lançamentos por Documento   "
	aadd(aSays,STR0008)  //"terá uma grande interferência manual.                       "

	aadd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aadd(aButtons, { 1,.T.,{|| nOpcA:= 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
		
Else

	Pergunte(cPerg,.F.)
	nOpcA := 1

EndIf

If nOpca == 1 // Vai gerar os lancamentos off-line

//	If CanProcItvl(mv_par04, mv_par05,mv_par06,mv_par07,"GVM030")

		Do Case     
		
		Case lBlind .And. !lAuto

			BatchProcess( 	cCadastro, ;
								STR0005	 + Chr(13) + Chr(10) +; //"   Este programa tem como objetivo gerar automaticamente os"
								STR0006 + Chr(13) + Chr(10) +; //"lançamentos contábeis das entradas de despesas."
								STR0007 + Chr(13) + Chr(10) +; //"   ATENÇÃO: A visualização do lançamentos por Documento   "
								STR0008, ; //"terá uma grande interferência manual.                       "
								"GAVM030",;
								{ ||	LancaCont(	MV_PAR01==1,;
														MV_PAR02==1,;
														MV_PAR03,;
														MV_PAR04,;
														MV_PAR05,;
														MV_PAR06,;
														MV_PAR07,;
														.F.) },;
								{ || .F. })

		Case !lAuto

			Processa( {|| LancaCont(	MV_PAR01==1,;
												MV_PAR02==1,;
												MV_PAR03,;
												MV_PAR04,;
												MV_PAR05,;
												MV_PAR06,;
												MV_PAR07,;
												.T.) },;
						STR0009, STR0010) //"Aguarde..."###"Processando Lançamentos Contábeis Off-Line"

		OtherWise

			LancaCont(	MV_PAR01==1,;
							MV_PAR02==1,;
							MV_PAR03,;
							MV_PAR04,;
							MV_PAR05,;
							MV_PAR06,;
							MV_PAR07,;
							.F.)
							
			ConOut("Finished: "+Time())					

		EndCase

//	FreeProcItvl("GVM030")

//	EndIf
	
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LancaCont   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa os lancamentos contabeis off-line de despesas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LancaCont()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	lMostraLC => Indica se ira mostrar a tela de lancamentos contabeis
					lAglutina => Indica se aglutina ou nao os lancamentos contabeis
					nTpContab => Tipo de contabilizacao (1=Docto, 2=Periodo)
					dIniPer   => Data inicial do periodo
					dFinPer   => Data final do periodo
					cFilIni   => Filial inicial 
					cFilFin   => Filial final
					lRegua    => Objeto de controle de processamento
/*/
Static Function LancaCont(lMostraLC,lAglutina,nTpContab,dIniPer,dFinPer,cFilIni,cFilFin,lRegua)

Local cQuery		:= ""
Local aArea			:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local nQtdFTJ		:= 0
Local dDtAnt		:= ctod(" ")
Local cDtDesp		:= ""

// Controle de lancamentos contabeis
Local nHdlPrv		:= 0
Local cLoteFat		:= ""
Local cArqFat		:= ""
Local nTotalCTB	:= 0.00
Local aFlagCTB	:= {}
Local lUsaFlag := GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil
Local lHeader	:= .F.
Local lLancPad80	:= VerPadrao("980") // Inclusao por total
Local lLancPad81	:= VerPadrao("981") // Inclusao por itens
Local cDocAnt		:= "" // Variavel de controle de numero de documento

cQuery := " Select 'FTJ' ALIAS, R_E_C_N_O_ NUMREC, FTJ_DATDIG DATADESP, FTJ_CODIGO DOCTO"
cQuery += "   From " + RetSqlName("FTJ") + " "
cQuery += "  Where FTJ_FILIAL Between '" + cFilIni + "' And '" + cFilFin + "' "
cQuery += "    And FTJ_DATDIG Between '" + dtos(dIniPer) + "' And '" + dtos(dFinPer) + "' "
cQuery += "   And FTJ_DTLANC = ' ' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += " Union "
cQuery += " Select 'FSI' ALIAS, R_E_C_N_O_ NUMREC, FSI_DATDIG DATADESP, FSI_CODDOC DOCTO"
cQuery += "   From " + RetSqlName("FSI") + " "
cQuery += "  Where FSI_FILIAL Between '" + cFilIni + "' And '" + cFilFin + "' "
cQuery += "    And FSI_DATDIG Between '" + dtos(dIniPer) + "' And '" + dtos(dFinPer) + "' "
cQuery += "   And FSI_DTLANC = ' ' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += "  Order by DATADESP, DOCTO, ALIAS "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	                           
EndIf

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )
TcSetField(cAliasQry,'NUMREC','N',12,0)
TcSetField(cAliasQry,'DATADESP','D',8,0)

(cAliasQry)->(DbGoTop())

If !(cAliasQry)->(Eof()) .And. (lLancPad80 .Or. lLancPad81) // Tem registros e existe pelo menos um dos L.P's.

	If lRegua // Tem objeto de controle de processo
	
		COUNT TO nQtdFTJ 
		(cAliasQry)->(DbGoTop())
		
		ProcRegua(nQtdFTJ)
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Posiciona numero do lote para lancamentos do fatur. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLoteFat := If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

	cDtDesp := If(nTpContab==2,"dDataBase",cAliasQry+"->DATADESP")

	dDtAnt	:= (cAliasQry)->DATADESP
	
	cDocAnt	:= (cAliasQry)->DOCTO

	While !(cAliasQry)->(Eof())

		If !lHeader .And. (nHdlPrv := HeadProva(cLoteFat,"GAVM030",Subs(cUsuario,7,6),@cArqFat)) <= 0
	
			HELP(" ",1,"HDLNAOGERA")
			Exit
	
		Else
		
			lHeader := .T.

			Begin Transaction

				If (cAliasQry)->ALIAS == "FTJ" .And. lLancPad80
				
					FTJ->(DbGoto((cAliasQry)->NUMREC))
					nTotalCTB += DetProva(nHdlPrv,"980","GAVM030",cLoteFat)
					
					If lUsaFlag
					
						aAdd(aFlagCTB,{"FTJ_DTLANC",&cDtDesp,"FTJ",FTJ->(Recno()),0,0,0})
												
					Else
					
						FTJ->(RecLock("FTJ",.F.))
						FTJ->FTJ_DTLANC := &cDtDesp
						FTJ->(MsUnlock())
						
					EndIf

				ElseIf (cAliasQry)->ALIAS == "FSI" .And. lLancPad81
				
					FSI->(DbGoto((cAliasQry)->NUMREC))
					nTotalCTB += DetProva(nHdlPrv,"981","GAVM030",cLoteFat)
					
					If lUsaFlag
					
						aAdd(aFlagCTB,{"FSI_DTLANC",&cDtDesp,"FSI",FSI->(Recno()),0,0,0})
												
					Else
					
						FSI->(RecLock("FSI",.F.))
						FSI->FSI_DTLANC := &cDtDesp
						FSI->(MsUnlock())
						
					EndIf

				EndIf
				
			End Transaction

			If lRegua
			
				IncProc(STR0011) //"Processando Documentos"
				
			EndIf

			(cAliasQry)->(DbSkip())
			
			If (nTpContab == 1 .And. (cAliasQry)->DOCTO != cDocAnt .And. nTotalCTB > 0) .or. ; // Contabilizacao por  docto.
				(nTpContab == 3 .And. &cDtDesp != dDtAnt .And. nTotalCTB > 0) // Contabilizacao por dia e virou o dia
	
				RodaProva(nHdlPrv,nTotalCTB)
				cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutina,,dDtAnt,,aFlagCTB)
				
				nTotalCTB := 0
				lHeader := .F.
				
				cDocAnt := (cAliasQry)->DOCTO
				dDtAnt := &cDtDesp
				
				
			EndIf
			
		EndIf

	EndDo
		
	If nTotalCTB > 0

		RodaProva(nHdlPrv,nTotalCTB)
		cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutina,,dDtAnt,,aFlagCTB)
			
	EndIf

EndIf // !(cAliasQry)->(Eof())

(cAliasQry)->(DbCloseArea())
	
RestArea(aArea)
	
Return .T.
