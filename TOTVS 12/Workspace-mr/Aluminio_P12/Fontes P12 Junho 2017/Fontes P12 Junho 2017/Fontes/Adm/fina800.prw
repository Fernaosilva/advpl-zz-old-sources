#INCLUDE "fina800.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE CUSTO 		1
#DEFINE VENCDE 	2
#DEFINE VENCATE	3
#DEFINE NATDE 		4
#DEFINE NATATE 	5
#DEFINE RISCDE    6
#DEFINE RISCATE   7

#DEFINE mcEMP 1
#DEFINE mcUNG 2
#DEFINE mcFIL 3


Static lFWCodFil := .T.
STATIC lFinc24 := IsIncallStack("FINC024")

Static aLSTBMDAC := {}
Static lLookShare := .T. //If(ExistBlock('FA800LS'),ExecBlock('FA800LS', .F., .F.),.F.) 

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ FINA800  ≥ Autor ≥ Totvs                 ≥ Data ≥ 25/05/10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Programa de recalculo de Saldos de Naturezas 	           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FINA800()                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso		 ≥ GenÇrico 												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function FINA800(lDireto,lAutomato)

LOCAL nOpca			:=0
LOCAL aSays			:={}
LOCAL aButtons		:={}
LOCAL cProcessa		:= ""
LOCAL cFunction		:= "FINA800"
LOCAL cTitle		:= STR0001 //"Rec·lculo de Saldos de Naturezas Financeiras"
Local cDescricao	:=	STR0002 +;  //"Este programa tem por objetivo recalcular e atualizar os saldos das "
						STR0003 +; //"naturezas financeiras."
						STR0004 +; //"Utilizar para a carga inicial dos arquivos de saldos de naturezas   "
						STR0005						 	 //"financeiras ou em caso de defasagem nos saldos das naturezas."

Local bProcess
Local cPerg			:= "AFI800"
Local lGestCorp		:= .F.
Local lPrjCni 		:= ValidaCNI()
Local cModoFilial 	:= ""
Local cModoUnNeg	:= ""
DEFAULT lDireto     := .F.
DEFAULT lAutomato   := .F.

Private cCadastro := STR0001 //"Rec·lculo de Saldos de Naturezas Financeiras"
/*
 * Verifica se o ambiente trabalha com a Gest„o Corporativa
 */
lGestCorp := FWSizeFilial() > 2

/*
 * ValidaÁ„o do compartilhamento das tabelas do fluxo de caixa por natureza financeira.
 * Compartilhamento de tabelas deve ser o mesmo para as seguintes tabelas:
 *
 * - FIV - Movimentos Di·rios Fluxo de Caixa por Natureza Financeira
 * - FIW - Movimentos Mensais Fluxo de Caixa por Natureza Financeira
 * - FIX - CabeÁalho HistÛrico Fluxo de Caixa por Natureza Financeira
 * - FIY - Itens HistÛrico Fluxo de Caixa por Natureza Financeira
 */

cModoFilial := GetTpShare("FIV",mcUNG)
cModoUnNeg	:= GetTpShare("FIV",mcFIL)

If lPrjCni
	// Todas as tabelas do fluxo de caixa e a de naturezas financeiras com o compartilhamento "EXCLUSIVO"
	If GetTpShare("FIV",mcUNG) == "E"  .AND. GetTpShare("FIV",mcFIL) == "E"	.AND.;
		GetTpShare("FIW",mcUNG) == "E" .AND. GetTpShare("FIW",mcFIL) == "E"	.AND.;
		GetTpShare("FIX",mcUNG) == "E" .AND. GetTpShare("FIX",mcFIL) == "E"	.AND.;
		GetTpShare("FIY",mcUNG) == "E" .AND. GetTpShare("FIY",mcFIL) == "E"
		lProcessa := .T.
	// Todas as tabelas do fluxo de caixa e a de naturezas financeiras com o compartilhamento "COMPARTILHADO"
	ElseIf GetTpShare("FIV",mcUNG) == "C"	.AND. GetTpShare("FIV",mcFIL) == "C"	.AND.;
		GetTpShare("FIW",mcUNG) == "C"	.AND. GetTpShare("FIW",mcFIL) == "C" 	.AND.;
		GetTpShare("FIX",mcUNG) == "C"	.AND. GetTpShare("FIX",mcFIL) == "C" 	.AND.;
		GetTpShare("FIY",mcUNG) == "C" 	.AND. GetTpShare("FIY",mcFIL) == "C"
		lProcessa := .T.
	// Se o Compartilhamento n„o atende a forma correta, n„o permite execuÁ„o
	Else
		lProcessa := .F.	
	EndIf
Else
	If  GetTpShare("FIW",mcUNG) == cModoFilial .AND. 	GetTpShare("FIX",mcUNG) == cModoFilial .AND. GetTpShare("FIY",mcUNG) == cModoFilial .AND.; 
		GetTpShare("FIW",mcFIL) == cModoUnNeg  .AND. GetTpShare("FIX",mcFIL) == cModoUnNeg  .AND. GetTpShare("FIY",mcFIL) == cModoUnNeg	
		lProcessa := .T.
	Else
		//-----------------------------------------------------------
		// Se o Compartilhamento n„o atende a forma correta, n„o permite execuÁ„o
		//-----------------------------------------------------------
		lProcessa := .F.
	EndIf
EndIf

// Se o Compartilhamento n„o atende a forma correta, n„o permite execuÁ„o
If !lProcessa
	Help(" ",1,"RECALSLDFC",,STR0017,1,0) //"Compartilhamento incorreto de tabelas do fluxo de caixa. Consulte o administrador de banco de dados."
	Return()
EndIf

//Verifica se o ambiente eh Top
If !IfDefTop()
	HELP(" ",1,"ONLYTOP")
	Return .F.
Endif


//====================================================================================================
// Grupo - AFI800
//----------------------------------------------------------------------------------------------------
// MV_PAR01 - Seleciona Filiais
// MV_PAR02 - Filial De
// MV_PAR03 - Filial Ate
// MV_PAR04 - Data De
// MV_PAR05 - Data Ate
// MV_PAR06 - Natureza De
// MV_PAR07 - Natureza Ate
// MV_PAR08 - Tipo de saldo a recalcular (1 = Todos / 2 = Orcados / 3 = Previstos / 4 = Realizados)
//====================================================================================================

Pergunte("AFI800",.F.)

If !lAutomato
	tNewProcess():New( cFunction, cTitle, {|oSelf| FA800FIL( MV_PAR02, MV_PAR03, oSelf, lGestCorp ) }, cDescricao, cPerg )
Else

	FA800FIL( MV_PAR02, MV_PAR03, , lGestCorp, lAutomato )
	
EndIf


Return .T.


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FA800Fil  ∫Autor  ≥Mauricio Pequim Jr  ∫ Data ≥  21/09/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Executa o processamento para cada filial                    ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ FINA800                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FA800Fil(cFilDe,cFilAte,oSelf,lGestCorp,lAutomato)
Local cFilIni 	:= cFIlAnt
Local aArea		:= GetArea()
Local nInc		:= 0
Local nProcess	:= 0
Local lSelecFil	:= .F.

Private aSM0      := AdmAbreSM0()
Default lGestCorp := .F.
DEFAULT lAutomato := .F.

nProcess	:= Len( aSM0 )

If !lAutomato
	oSelf:Savelog("INICIO")
	oSelf:SetRegua1(nProcess)
EndIf

lSelecFil := MV_PAR01 == 1


If !lSelecFil
	If lGestCorp
		cFilde := FWGETCODFILIAL
		cFiate := cFilde
	Else
		cFilde := xFilial("FIV" )
		cFiate := cFilde
	EndIf
EndIf


For nInc := 1 To nProcess
	If aSM0[nInc][1] == cEmpAnt .AND. IIf(lSelecFil,aSM0[nInc][2] >= cFilDe .AND. aSM0[nInc][2] <= cFilAte,aSM0[nInc][2] == cFilDe)
		cFilAnt := aSM0[nInc][2]
		If !lAutomato
			oSelf:SaveLog( STR0006 + cFilAnt) //"MENSAGEM: Executando a apuracao da filial  "
			oSelf:IncRegua1(STR0008 + cFilAnt) //"Executando a apuracao da filial "
		EndIf

		If !FA800Proc(oSelf, nInc)
			Exit
		EndIf

	EndIf
Next

If !lAutomato
	oSelf:Savelog("FIM")
EndIf

cFIlAnt := cFilIni
RestArea(aArea)
Return


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥AdmAbreSM0≥ Autor ≥ Orizio                ≥ Data ≥ 22/01/10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Retorna um array com as informacoes das filias das empresas ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AdmAbreSM0()
Local aArea			:= SM0->( GetArea() )
Local aAux			:= {}
Local aRetSM0		:= {}
Local lFWLoadSM0	:= .T.
Local lFWCodFilSM0 	:= .T.
Local nX			:= 1

If lFWLoadSM0
	aRetSM0	:= FWLoadSM0()
	nX := aScan(aRetSM0,{|x| x[1] == cEmpAnt}) // Busca somente as filiais do grupo de empresa logado.
	While nX != 0 .And. nX <= Len(aRetSM0) .And. aRetSM0[nX][1] == cEmpAnt
		aAdd(aAux,aRetSM0[nX])
		nX++
	EndDo
	aRetSM0 := aClone(aAux)
Else
	DbSelectArea( "SM0" )
	SM0->( DbGoTop() )
	While SM0->( !Eof() )
		aAux := { 	SM0->M0_CODIGO,;
					IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
					"",;
					"",;
					"",;
					SM0->M0_NOME,;
					SM0->M0_FILIAL }

		aAdd( aRetSM0, aClone( aAux ) )
		SM0->( DbSkip() )
	End
EndIf

RestArea( aArea )
Return aRetSM0


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ Fa800Proc ≥ Autor ≥ Mauricio Pequim Jr   ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Recalcula os saldos das naturezas                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ Fa800Proc()		                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function Fa800Proc( oSelf, nInc)
DEFAULT oSelf := NIL


//Excluir as naturezas de cada data (diario)
F800DelSND(oSelf ,nInc)

//Excluir as naturezas de cada data (mensal)
F800DelSNM(oSelf ,nInc)

//Excluir as naturezas de cada data (mensal) FJV - Analitico
F800DelFJV(oSelf ,nInc)

//Calculo dos saldos Orcados
//SE7 - Orcamentos por Naturezas
If mv_par08 < 3
	If  !F800VLDSE7()
		Return(.F.)
	EndIf
	F800SOSE7(oSelf ,nInc)
Endif

//Calculo dos saldos Previstos - DIARIO
If mv_par08 == 1 .or. mv_par08 == 3

	//Calculo dos saldos Previstos - Receber (SE1 exceto Multinatureza)
	F800SPSE1(oSelf ,nInc)

	//Calculo dos saldos Previstos - Pagar (SE2 exceto Multinatureza)
	F800SPSE2(oSelf ,nInc)

	//Calculo dos saldos Previstos - Multinaturezas Receber Emissao
	F800SPSEV(oSelf ,nInc)

	//Calculo dos saldos Previstos - Comissoes
	F800SPSE3(oSelf ,nInc)

Endif

//Calculo dos saldos Realizados - DIARIO
If mv_par08 == 1 .or. mv_par08 == 4

	//Calculo dos saldos Realizados / Aplicacao / Emprestimo
	F800SRSE5(oSelf ,nInc)

	//Calculo dos saldos Realizados - Movimentos bancarios manuais
	F800SRMOV(oSelf ,nInc)

	//Calculo dos saldos Realizados - Multinaturezas Receber Baixas
	F800SRSEV(oSelf ,nInc)
Endif

//Calculo dos saldos - MENSAIS
F800SNMES(oSelf ,nInc)


Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800DelSND ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Exclui saldos diarios das naturezas p/ reprocessamento	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800DelSND()	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800DelSND(oSelf ,nInc)

Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("FIV")) .And. nInc > 1)
Local cAliasQry	:= "TRB800A"

DEFAULT oSelf := NIL

If lLookShare .AND. (GetTpShare("FIV",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("FIV")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(RecCount())
EndIf

IF lProcessa

	cQuery := "SELECT FIV_FILIAL, FIV_NATUR, FIV_TPSALD, FIV_DATA, "
	cQuery += "	R_E_C_N_O_ RECNO FROM " + RetSQLTab('FIV')
	cQuery += " WHERE "
	cQuery += 	"FIV_DATA >='"+Dtos(mv_par04)+"' AND "
	cQuery += 	"FIV_DATA <='"+Dtos(mv_par05)+"' AND "
	cQuery += 	"FIV_NATUR >='"+ mv_par06 +"' AND "
	cQuery += 	"FIV_NATUR <='"+ mv_par07 +"' AND "

	Do Case
	//Orcado
	Case mv_par08 == 2
		cQuery += "FIV_TPSALD = '1' AND "
	//Previsto
	Case mv_par08 == 3
		cQuery += "FIV_TPSALD = '2' AND "
	//Realizado
	Case mv_par08 == 4
		cQuery += "FIV_TPSALD = '3' AND "
	EndCase

	cQuery += RetSqlCond("FIV")

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "FIV_DATA", "D")


	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0009) //"Excluindo saldos di·rios das naturezas para recalculo..."
			EndIf

			FIV->(dbGoto( (cAliasQry)->RECNO ) )
			RecLock("FIV")
			dbDelete()
			Msunlock()

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("FIV")
Endif

RestArea(aArea)
Return(.T.)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800DelSNM ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Exclui saldos mensais das naturezas p/ reprocessamento	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800DelSNM()	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800DelSNM(oSelf ,nInc)

Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("FIW")) .And. nInc > 1)
Local cAliasQry	:= "TRB800B"

DEFAULT oSelf := NIL

If lLookShare .AND. (GetTpShare("FIW",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("FIW")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(RecCount())
EndIf

IF lProcessa

	cQuery := "SELECT FIW_FILIAL, FIW_NATUR, FIW_TPSALD, FIW_DATA, "
	cQuery += "	R_E_C_N_O_ RECNO FROM " + RetSQLTab('FIW')
	cQuery += " WHERE "
	cQuery += 	"FIW_DATA >='"+Dtos(LastDay(mv_par04))+"' AND "
	cQuery += 	"FIW_DATA <='"+Dtos(LastDay(mv_par05))+"' AND "
	cQuery += 	"FIW_NATUR >='"+ mv_par06 +"' AND "
	cQuery += 	"FIW_NATUR <='"+ mv_par07 +"' AND "

	Do Case
	//Orcado
	Case mv_par08 == 2
		cQuery += "FIW_TPSALD = '1' AND "
	//Previsto
	Case mv_par08 == 3
		cQuery += "FIW_TPSALD = '2' AND "
	//Realizado
	Case mv_par08 == 4
		cQuery += "FIW_TPSALD = '3' AND "
	EndCase

	cQuery += RetSqlCond("FIW")

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "FIW_DATA", "D")


	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0010) //"Excluindo saldos mensais das naturezas para recalculo..."
			EndIf

			FIW->(dbGoto( (cAliasQry)->RECNO ) )
			RecLock("FIW")
			dbDelete()
			Msunlock()

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("FIW")
Endif

RestArea(aArea)
Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SOSE7  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Orcados                               	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SOSE7() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SOSE7(oSelf ,nInc, aPerguntes)
Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800C"
Local dData		:= CTOD("")
Local nMes			:= 0
Local aValores	:= {}
Local lFinc24 	:= IsIncallStack("FINC024")

Default aPerguntes := {}
DEFAULT oSelf := NIL

If lLookShare .AND. (GetTpShare("SE7",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SE7")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(RecCount())
EndIf

If lProcessa

	cQuery := "SELECT R_E_C_N_O_ RECNO FROM " + RetSQLTab('SE7')
	cQuery += " WHERE "
	cQuery += 	"E7_ANO >='"+If(lFinc24,RIGHT(STR(YEAR(aPerguntes[2])),4) ,RIGHT(STR(YEAR(mv_par04)),4))+"' AND "
	cQuery += 	"E7_ANO <='"+If(lFinc24,RIGHT(STR(YEAR(aPerguntes[3])),4),RIGHT(STR(YEAR(mv_par05)),4))+"' AND "
	cQuery += 	"E7_NATUREZ >='"+ If(lFinc24,aPerguntes[4] 	,mv_par06 )+"' AND "
	cQuery += 	"E7_NATUREZ <='"+ If(lFinc24,aPerguntes[5] ,mv_par07  )+"' AND "
	If lFinc24
		If(!Empty(aPerguntes[1]),cQuery += " E7_CCUSTO IN (" +  aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += RetSqlCond("SE7")
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	dbSelectArea(cAliasQry)
	SED->(DbSetOrder(1))

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0011) //"Atualizando saldos OrÁados das naturezas..."
			EndIf

			//Controle de Saldo de Naturezas
			SE7->(dbGoto( (cAliasQry)->RECNO ) )
			SED->(MsSeek(xFilial("SED") + SE7->E7_NATUREZ ))
			aValores	:= {	SE7->E7_VALJAN1,;
								SE7->E7_VALFEV1,;
								SE7->E7_VALMAR1,;
								SE7->E7_VALABR1,;
								SE7->E7_VALMAI1,;
								SE7->E7_VALJUN1,;
								SE7->E7_VALJUL1,;
								SE7->E7_VALAGO1,;
								SE7->E7_VALSET1,;
								SE7->E7_VALOUT1,;
								SE7->E7_VALNOV1,;
								SE7->E7_VALDEZ1}

			For nMes := 1 to 12
				//Ultimo dia do mes (data do Orcado)
				dData := (LastDay(Ctod("01"+"/"+StrZero(nMes,2)+"/"+SE7->E7_ANO, "ddmmyy")))

				If lFinc24
					FC24SldNat(/*cAliasQry*/, 'SE7', If(SED->ED_COND=="D","P",SED->ED_COND), "+",0, aValores[nMes], SED->ED_CODIGO, dData)
				Else
					//Atualizo o valor atual para o saldo da natureza
					AtuSldNat(SE7->E7_NATUREZ, dData , SE7->E7_MOEDA, "1", If(SED->ED_COND=="D","P",SED->ED_COND), aValores[nMes], aValores[nMes],"+",,FunName(),"SE7",SE7->(Recno()))
				EndIf
			Next

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE7")
Endif

RestArea(aArea)
Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SPSE1  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Previstos - Receber                   	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SPSE1() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SPSE1(oSelf ,nInc, aPerguntes)
Local aArea		:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800D"
Local lNRastDSD 	:= SuperGetMV("MV_NRASDSD",.T.,.F.)
Local lFinc24 	:= IsIncallStack("FINC024") 
Default aPerguntes:= {}


//Local lDecstPrv := SuperGetMv("MV_FLXPRVD",.T.,.F.)

DEFAULT oSelf := NIL

If lLookShare .AND. (GetTpShare("SE1",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SE1")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

IF lProcessa

	cQuery := "SELECT E1_VENCREA, E1_TIPO , E1_NATUREZ, E1_MOEDA, "
	cQuery += " SUM(E1_VALOR) NVALOR, SUM(E1_VLCRUZ) NVLCRUZ  "
	cQuery += "FROM " + RetSQLTab('SE1')

	//Filtra A1_RISCO caso seja chamado pelo FINC024.
	If lFinc24
		cQuery += " JOIN " + RetSQLTab('SA1') + " ON A1_COD = E1_CLIENTE AND "
		cQuery += "A1_LOJA = E1_LOJA "
	EndIf

	cQuery += " WHERE "
	cQuery += 	"E1_VENCREA >='" + If(lFinc24,DTOS(aPerguntes[2]) ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E1_VENCREA <='" + If(lFinc24,DTOS(aPerguntes[3]),DTOS(mv_par05))	+"' AND "
	cQuery += 	"E1_NATUREZ >='" + If(lFinc24,aPerguntes[4] 	,mv_par06)			+"' AND "
	cQuery += 	"E1_NATUREZ <='" + If(lFinc24,aPerguntes[5] ,mv_par07)			+"' AND "
	cQuery += 	"E1_MULTNAT <> '1' AND "
	cQuery +=	"E1_TIPOFAT = '   ' AND "  	// Desconsidera tÌtulos utilizados em geraÁ„o de faturas a receber
	cQuery +=	"E1_TIPOLIQ = '   ' AND "  	// Desconsidera tÌtulos utilizados em geraÁ„o de tÌtulos de liquidaÁ„o a receber
	cQuery +=	"E1_FLUXO 	<> 'N' AND "  	// Considera apenas os documentos com o campo Fluxo de caixa = Sim e campos em branco
	If !lNRastDSD
		cQuery +=	"NOT (E1_STATUS = 'B' AND E1_DESDOBR = '1' AND E1_EMIS1 = '') AND "  
	Endif 	
	cQuery +=	"E1_TIPO <>  'RA' AND "  	// N„o considera RA, pois j· vai pro saldo realizado
	If lFinc24
		If (!Empty(aPerguntes[1]),cQuery += "E1_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
		cQuery += "A1_RISCO >='" + aPerguntes[6]  + "' AND "
		cQuery += "A1_RISCO <='" + aPerguntes[7]  +"' AND "
	EndIf
	cQuery += RetSqlCond("SE1")
	cQuery += "GROUP BY E1_VENCREA, E1_TIPO, E1_NATUREZ ,E1_MOEDA"

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "E1_VENCREA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0012) //"Atualizando saldos Previstos CR das naturezas..."
			EndIf

			If lFinc24
				FC24SldNat(cAliasQry, 'SE1', 'R', If((cAliasQry)->E1_TIPO $ MVABATIM,"-","+"))
			Else
				//Atualizo o valor atual para o saldo da natureza
				AtuSldNat(	(cAliasQry)->E1_NATUREZ,;
							 	(cAliasQry)->E1_VENCREA,;
							 	(cAliasQry)->E1_MOEDA,;
								If((cAliasQry)->E1_TIPO $ MVRECANT+"/"+MV_CRNEG,"3","2"),;
								"R",;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								If((cAliasQry)->E1_TIPO $ MVABATIM,"-","+"),;
								"D",;
								FunName(),;
								cAliasQry)

			EndIf
			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE1")

Endif

RestArea(aArea)
Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SPSE2  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Previstos - Pagar                   	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SPSE2() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SPSE2(oSelf ,nInc,aPerguntes)
Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800E"
Local lNRastDSD 	:= SuperGetMV("MV_NRASDSD",.T.,.F.)
Local lFinc24 	:= IsIncallStack("FINC024")  
Default oSelf := NIL
Default aPerguntes := {}

If lLookShare .AND. (GetTpShare("SE2",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SE2")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

IF lProcessa

	cQuery := "SELECT E2_VENCREA, E2_TIPO, E2_NATUREZ, E2_MOEDA, "
	cQuery += " SUM(E2_VALOR) NVALOR, SUM(E2_VLCRUZ) NVLCRUZ  "
	cQuery += "FROM " + RetSQLTab('SE2')
	cQuery += " WHERE "
	cQuery += 	"E2_VENCREA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery +=	"E2_VENCREA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E2_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)					+"' AND "
	cQuery += 	"E2_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)					+"' AND "
	cQuery += 	"E2_MULTNAT <> '1' AND "
	cQuery +=	"E2_TIPOFAT = '   ' AND " // Desconsidera tÌtulos utilizados em geraÁ„o de Faturas a Pagar
	cQuery +=	"E2_TIPOLIQ = '   ' AND " // Desconsidera tÌtulos utilizados em geraÁ„o de tÌtulos de LiquidaÁ„o a Pagar
	cQuery +=	"E2_FLUXO 	<> 'N' AND "  	// Considera apenas os documentos com o campo Fluxo de caixa diferente de N
	cQuery +=	"E2_TIPO NOT IN ('PA') AND "
	If !lNRastDSD
		cQuery +=	"NOT (E2_STATUS = 'B' AND E2_DESDOBR = 'S' AND E2_EMISSAO = E2_VENCTO) AND " 
	Endif
	If lFinc24
		If(!Empty(aPerguntes[1]),cQuery += "E2_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += RetSqlCond("SE2")
	cQuery += "GROUP BY E2_VENCREA, E2_TIPO, E2_NATUREZ ,E2_MOEDA"


	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "E2_VENCREA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0013) //"Atualizando saldos Previstos C.PAGAR das naturezas..."
			EndIf

			If lFinc24
				FC24SldNat(cAliasQry, 'SE2', 'P', If((cAliasQry)->E2_TIPO $ MVABATIM,"-","+"))
			Else
				//Atualizo o valor atual para o saldo da natureza
				AtuSldNat(	(cAliasQry)->E2_NATUREZ,;
							 	(cAliasQry)->E2_VENCREA,;
							 	(cAliasQry)->E2_MOEDA,;
								If((cAliasQry)->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG,"3","2"),;
								"P",;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								If((cAliasQry)->E2_TIPO $ MVABATIM,"-","+"),;
								"A",;
								FunName(),;
								cAliasQry)
			EndIf

			//dbSelectArea(cAliasQry)
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE2")

Endif

RestArea(aArea)
Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SPSEV  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Previstos - MultiNaturezas Receber    	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SPSEV()		                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SPSEV(oSelf ,nInc,aPerguntes)

Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800F"
Local lFinc24 	:= IsIncallStack("FINC024")

DEFAULT oSelf := NIL
Default aPerguntes := {}

If lLookShare .AND. (GetTpShare("SEV",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SEV")
dbSetOrder(2)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

IF lProcessa

	cQuery := "SELECT EV_NATUREZ, E1_VENCREA EV_VENCREA, EV_TIPO, E1_MOEDA MOEDA, EV_IDENT IDENT, 'R' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) NVALOR, SUM(E1_VLCRUZ * EV_PERC) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE1')
	cQuery += "  ON  SEV.EV_FILIAL  = SE1.E1_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE1.E1_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE1.E1_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE1.E1_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE1.E1_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE1.E1_CLIENTE AND "
	cQuery += "      SEV.EV_LOJA	  = SE1.E1_LOJA "

	cQuery += " WHERE "
	cQuery += 	"E1_VENCREA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E1_VENCREA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"EV_IDENT	= '1' AND "
	cQuery += 	"EV_RECPAG	= 'R' AND "
	cQuery += 	"E1_FATURA	= '" + Space(TamSx3("E1_FATURA")[1]) + "' AND "

	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND "  //Rateio por centro de custo È filtrado na funÁ„o F800SRSEZ
		If(!Empty(aPerguntes[1]), cQuery += "E1_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE1")

	cQuery += "GROUP BY EV_NATUREZ, E1_VENCREA, EV_TIPO, E1_MOEDA, EV_IDENT"

	cQuery += " UNION ALL "

	cQuery += "SELECT EV_NATUREZ, E2_VENCREA EV_VENCREA, EV_TIPO, E2_MOEDA MOEDA, EV_IDENT IDENT, 'P' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) NVALOR, SUM(E2_VLCRUZ * EV_PERC) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE2')
	cQuery += "  ON  SEV.EV_FILIAL  = SE2.E2_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE2.E2_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE2.E2_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE2.E2_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE2.E2_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE2.E2_FORNECE AND "
	cQuery += "      SEV.EV_LOJA	  = SE2.E2_LOJA "

	cQuery += "WHERE "
	cQuery += 	"E2_VENCREA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E2_VENCREA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)	+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)	+"' AND "
	cQuery += 	"EV_IDENT	= '1' AND "
	cQuery += 	"EV_RECPAG	= 'P' AND "
	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND " //Rateio por centro de custo È filtrado na funÁ„o F800SRSEZ
		If (!Empty(aPerguntes[1]),cQuery += "E2_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE2")

	cQuery += "GROUP BY EV_NATUREZ, E2_VENCREA, EV_TIPO, E2_MOEDA, EV_IDENT"

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "EV_VENCREA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0014) //"Atualizando Saldos Previstos Multinaturezas..."
			EndIf

			If lFinc24
				FC24SldNat(cAliasQry, 'SEV', (cAliasQry)->CARTEIRA, If((cAliasQry)->EV_TIPO $ MVABATIM,"-","+"))
			Else
				//Atualizo o valor atual para o saldo da natureza
				AtuSldNat(	(cAliasQry)->EV_NATUREZ,;
							 	(cAliasQry)->EV_VENCREA,;
							 	(cAliasQry)->MOEDA,;
								If((cAliasQry)->EV_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG,"3","2"),;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								"+",;
								"D",;
								FunName(),;
								cAliasQry)
			EndIf
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE1")

Endif

RestArea(aArea)
Return(.T.)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SPSE3  ≥ Autor ≥ Marylly A. Silva	≥ Data ≥ 14.12.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Previstos - Comissıes                 	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SPSE3() 	                          		              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SPSE3(oSelf ,nInc, aPerguntes)
Local lPrjCni 	:= ValidaCNI()
Local aArea		:= GetArea()
Local cQuery	:= ""
Local lProcessa	:= !(Empty(FwFilial("SE3")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= GetNextAlias()
Local cNatComis	:= STRTRAN(GetNewPar("MV_NATCOM",""),'"',"")
Local lFinc24 	:= IsIncallStack("FINC024")
Local nMoedaSE3	:= 1

DEFAULT oSelf := NIL
Default aPerguntes := {}

If lLookShare .AND. (GetTpShare("SE3",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SE3")
SE3->(dbSetOrder(1)) // Filial + Prefixo + N˙mero + Parcela + SequÍncia + Vendedor

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

If lProcessa .AND.If(lFinc24,aPerguntes[4],mv_par06) <= cNatComis .AND. cNatComis <= If(lFinc24,aPerguntes[5],mv_par07)
	cQuery := "SELECT "
	cQuery += " SE3.E3_COMIS "
	cQuery += ", SE3.E3_VENCTO "
	cQuery += ", SE3.E3_DATA "
	cQuery += " , SE3.E3_MOEDA "
	If lFinc24
		cQuery += ",COALESCE(A1_RISCO,'') A1_RISCO "
	EndIf
	cQuery += ", SE3.E3_EMISSAO "
	cQuery += " FROM " +  RetSQLTab('SE3') + " "
	If lFinc24
		cQuery += "LEFT JOIN " +  RetSQLTab('SA1') + " ON E3_CODCLI = A1_COD "
		cQuery += "AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
		cQuery += 		"A1_RISCO <= '" + aPerguntes[7]  +"'"
	EndIf
	cQuery += " WHERE "
	cQuery += " 	SE3.D_E_L_E_T_ = ' ' "
	cQuery += "AND	SE3.E3_VENCTO >= '" + If(lFinc24,DTOS(aPerguntes[2]) ,DTOS(mv_par04)) + "' "
	cQuery += "AND	SE3.E3_VENCTO <= '" + If(lFinc24,DTOS(aPerguntes[3]),DTOS(mv_par05)) + "' "
	If lFinc24
		If (!Empty(aPerguntes[1]), cQuery += " AND E3_CCUSTO IN (" +  aPerguntes[1] + ")", Nil)
	EndIf

	cQuery += "AND " + RetSqlCond("SE3")
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "E3_EMISSAO" , "D")
	TcSetField(cAliasQry, "E3_VENCTO" , "D")
	TcSetField(cAliasQry, "E3_DATA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0012) //"Atualizando saldos Previstos CR das naturezas..."
			EndIf

			//Atualizo o valor atual para o saldo da natureza
			nMoedaSE3 := Val( (cAliasQry)->E3_MOEDA )
			If lPrjCni
				AtuSldNat(	cNatComis,;
						(cAliasQry)->E3_VENCTO,;
						nMoedaSE3,;
						"2",; // Previsto
						"P",; // Carteira = Pagar
						(cAliasQry)->E3_COMIS,;
						If(nMoedaSE3 > 1,NOROUND(XMOEDA((cAliasQry)->E3_COMIS,1,nMoedaSE3,(cAliasQry)->E3_EMISSAO)),(cAliasQry)->E3_COMIS),; 
						"+",;
						"D",;
						FunName(),;
						"SE3")

				If !EMPTY((cAliasQry)->E3_DATA)
						AtuSldNat(cNatComis,;
								(cAliasQry)->E3_VENCTO,;
								nMoedaSE3,;
								"3",; // Realizado
								"P",; // Carteira = Pagar
								(cAliasQry)->E3_COMIS,;
								(cAliasQry)->E3_COMIS,;
								"+",;
								"D",;
								FunName(),;
								"SE3")
				EndIf
			Else
				If lFinc24
					If !Empty((cAliasQry)->A1_RISCO)
						FC24SldNat(cAliasQry, 'SE3',"P")
					EndIf
				Else
					AtuSldNat(	cNatComis,;
								(cAliasQry)->E3_VENCTO,;
								nMoedaSE3,;
								"2",; // Previsto
								"P",; // Carteira = Pagar
								(cAliasQry)->E3_COMIS,;
								If(nMoedaSE3 > 1,NOROUND(XMOEDA((cAliasQry)->E3_COMIS,1,nMoedaSE3,(cAliasQry)->E3_EMISSAO)),(cAliasQry)->E3_COMIS),; 
								"+",;
								"D",;
								FunName())
				EndIf
				If !EMPTY((cAliasQry)->E3_DATA)
					If lFinc24
						If !Empty((cAliasQry)->A1_RISCO)
							FC24SldNat(cAliasQry, 'SE3',"P")
						EndIf
					Else
						AtuSldNat(cNatComis,;
								(cAliasQry)->E3_VENCTO,;
								nMoedaSE3,;
								"3",; // Realizado
								"P",; // Carteira = Pagar
								(cAliasQry)->E3_COMIS,;
								(cAliasQry)->E3_COMIS,;
								"+",;
								"D",;
								FunName())
					EndIf
				EndIf
			EndIf
			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE3")

Endif

RestArea(aArea)
Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SRSE5  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Realizados - Receber                  	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SRSE5() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SRSE5(oSelf ,nInc, aPerguntes)

Local aArea		:= GetArea()
Local cQuery	:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800G"
Local cCliVazio	:= Space(TamSx3("E1_CLIENTE")[1])
Local cDb		:= UPPER(AllTrim(TcGetDb()))
Local cFuncao	:= ""
Local lPrjCni 	:= ValidaCNI()
Local lFinc24 	:= IsIncallStack("FINC024")
Local nValForeing := 0
Local lOrcaleDb2 := .F.

DEFAULT oSelf 	:= NIL
Default aPerguntes := {}

If lLookShare .AND. (GetTpShare("SE5",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SE5")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

/*
 * Tratamento da funÁ„o SUBSTRING() no SQL para adequaÁ„o com os bancos de dados possÌveis.
 * Ex.: DB2, SQL Server, Oracle
 */
If cDb $ "DB2|ORACLE|INFORMIX"
	cFuncao := "SUBSTR"
	lOrcaleDb2 := .T.
Else
	cFuncao := "SUBSTRING"
EndIf

IF lProcessa

	/*
	 * Baixas por Contas a Receber
	 */
	If lPrjCni
		cQuery += "SELECT E5_NATUREZ, E5_DATA, E5_TIPO,E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, 'R' CARTEIRA, "
 	Else
		cQuery += "SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E1_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI, "
		If lFinc24
			cQuery += " COALESCE(A1_RISCO,' ') RISCO, "
		EndIf
	EndIf
	cQuery += "SUM(E5_VLMOED2) NVALOR, SUM(E5_VALOR) NVLCRUZ  " 	
	cQuery += "FROM " +RetSQLTab('SE5')
	cQuery += "JOIN " + RetSQLTab('SE1')
	cQuery += "  ON "

	//Compara o modo de compartilhamento de SE5 e SE1. Se ambas forem Exclusivas - considera-se a filial
	If (GetTpShare("SE5",mcFIL) + GetTpShare("SE1",mcFIL)) $ "EE" .OR. !lLookShare
		cQuery += " SE5.E5_FILIAL  = SE1.E1_FILIAL	AND "
	ElseIf (GetTpShare("SE5",mcFIL) # GetTpShare("SE1",mcFIL)) .OR. !lLookShare
		cQuery += " SE5.E5_FILORIG  = SE1.E1_FILORIG AND "
		cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5",cFilAnt) + "' AND "
	Endif
	
	cQuery += " SE5.E5_PREFIXO = SE1.E1_PREFIXO	AND "
	cQuery += " SE5.E5_NUMERO  = SE1.E1_NUM		AND "
	cQuery += " SE5.E5_PARCELA = SE1.E1_PARCELA AND "
	cQuery += " SE5.E5_TIPO	= SE1.E1_TIPO AND "
	cQuery += " SE5.E5_CLIFOR = SE1.E1_CLIENTE AND "
	cQuery += " SE5.E5_LOJA	= SE1.E1_LOJA "
	If lFinc24
		cQuery += "LEFT JOIN " + RetSQLTab('SA1') +" ON E5_CLIFOR = A1_COD AND E5_RECPAG = 'R' "
		cQuery += "AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
		cQuery += 		"A1_RISCO <= '" + aPerguntes[7]  +"'"
	EndIf
	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E5_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"E5_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"E5_SITUACA	<> 'C' AND "
	cQuery += 	"E5_MULTNAT	= ' ' AND "
	cQuery +=	"E5_MOTBX NOT IN ('FAT','LIQ','CMP') AND " // Desconsidera movimentos por geraÁ„o de Fatura/LiquidaÁ„o a Receber
	cQuery +=	"E5_TIPODOC NOT IN ('BA','V2','JR','MT','DC') AND "
	If lFinc24
		If (!Empty(aPerguntes[1]),cQuery += "E5_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	"E5_CLIENTE	<> '" + cCliVazio		+ "' AND "
	cQuery += "NOT EXISTS (SELECT A.E5_NUMERO FROM " + RetSqlName("SE5") + " A "
   	cQuery += "WHERE "
	cQuery += "A.E5_FILIAL  = SE5.E5_FILIAL		AND "
	cQuery += "A.E5_PREFIXO = SE5.E5_PREFIXO	AND "
	cQuery += "A.E5_NUMERO  = SE5.E5_NUMERO	AND "
	cQuery += "A.E5_PARCELA = SE5.E5_PARCELA AND "
	cQuery += "A.E5_TIPO	= SE5.E5_TIPO AND "
	cQuery += "A.E5_CLIFOR = SE5.E5_CLIFOR AND "
	cQuery += "A.E5_LOJA	= SE5.E5_LOJA AND "
   	cQuery += "A.E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"A.E5_DATA <='"+ If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))+"' AND "
	cQuery += 	"A.E5_MULTNAT	= ' ' AND "
	cQuery +=  "A.E5_TIPODOC ='ES' AND "
	cQuery +=  "A.E5_RECPAG = 'P' AND "
	cQuery += 	"A.E5_SEQ	= SE5.E5_SEQ AND "
	cQuery +=  "A.D_E_L_E_T_<>'*') AND "
	cQuery += 	RetSqlCond("SE5,SE1")
	If lPrjCni
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA"
 	Else
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_RECPAG, E1_MOEDA, E5_MOEDA, E5_TXMOEDA " 
		If lFinc24
			cQuery += ", A1_RISCO"
		EndIf
	EndIf
	cQuery += " UNION ALL "

	 // Baixas por Contas a Receber dos Impostos

	If !lPrjCni
		
		If lOrcaleDb2
			cQuery += "SELECT E1_NATUREZ, E1_BAIXA, E1_TIPO, CAST('0'||CAST(E1_MOEDA AS FLOAT) AS FLOAT) MOEDA, CAST(SUM(0) AS CHAR(2)) MOEDABX, "
		Else
			cQuery += "SELECT E1_NATUREZ, E1_BAIXA, E1_TIPO, CAST('0'||CAST(E1_MOEDA AS CHAR(1)) AS CHAR(2)) MOEDA, SUM(0) MOEDABX, "		
		EndIf
		
		cQuery += "'R' CARTEIRA, SUM(0) TXMOEDA, SUM(0) ABATI,"
		
		If lFinc24
			cQuery += " COALESCE(A1_RISCO,' ') RISCO, "
		EndIf
		
		cQuery += "SUM(E1_VALOR) NVALOR, SUM(E1_VALOR) NVLCRUZ  "
		cQuery += "FROM " +RetSQLTab('SE1')
		
		If lFinc24
			cQuery += " LEFT JOIN " + RetSQLTab('SA1') +" ON E1_CLIENTE = A1_COD "
			cQuery += " AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
			cQuery += 		"A1_RISCO <= '" + aPerguntes[7]  +"'"
		EndIf
		
		cQuery += " WHERE "
		cQuery += 	"E1_BAIXA >='"+ If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
		cQuery += 	"E1_BAIXA <='"+ If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
		cQuery += 	"E1_NATUREZ >='"+ If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
		cQuery += 	"E1_NATUREZ <='"+ If(lFinc24,aPerguntes[5],mv_par07)	+"' AND "
		cQuery +=	"E1_TIPO IN ('CF-','PI-','CS-') AND "
		cQuery +=	"E1_SALDO = 0 "
		
	 	If lFinc24
			If(!Empty(aPerguntes[1]),cQuery +=  "AND E1_CCUSTO IN (" + aPerguntes[1] + ")",Nil)
		EndIf
		
		cQuery += " GROUP BY E1_NATUREZ, E1_BAIXA, E1_TIPO, E1_MOEDA "
		
   		If lFinc24
			cQuery += ", A1_RISCO"
		EndIf

 		cQuery += " UNION ALL "

		// Abatimentos por Contas a Receber de Impostos

		If lOrcaleDb2 
			cQuery += "SELECT E1_NATUREZ, E1_BAIXA, E1_TIPO, CAST('0'||CAST(E1_MOEDA AS FLOAT) AS FLOAT) MOEDA, CAST(SUM(0) AS CHAR(2)) MOEDABX, "
		Else
			cQuery += "SELECT E1_NATUREZ, E1_BAIXA, E1_TIPO, CAST('0'||CAST(E1_MOEDA AS CHAR(1)) AS CHAR(2)) MOEDA, SUM(0) MOEDABX, "		
		EndIf
		
		cQuery += "'R' CARTEIRA, SUM(0) TXMOEDA, SUM(E1_COFINS+E1_CSLL+E1_PIS) ABATI, "

		If lFinc24
			cQuery += " COALESCE(A1_RISCO,' ') RISCO, "
		EndIf

		cQuery += "SUM(0) NVALOR, SUM(0) NVLCRUZ  "
		cQuery += "FROM " +RetSQLTab('SE1')
		If lFinc24
			cQuery += " LEFT JOIN " + RetSQLTab('SA1') +" ON E1_CLIENTE = A1_COD "
			cQuery += " AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
			cQuery += 		"A1_RISCO <= '" + aPerguntes[7]  +"'"
		EndIf
		cQuery += " WHERE "
		cQuery += 	"E1_BAIXA >='"+ If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
		cQuery += 	"E1_BAIXA <='"+ If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
		cQuery += 	"E1_NATUREZ >='"+ If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
		cQuery += 	"E1_NATUREZ <='"+ If(lFinc24,aPerguntes[5],mv_par07)	+"' AND "
		cQuery +=	"E1_TIPO IN ('"+MVIRABT+"','"+MVINABT+"','"+MVISABT+"') AND "
		cQuery +=	"E1_SALDO = 0 "
 		If lFinc24
			If (!Empty(aPerguntes[1]), cQuery +=  "AND E1_CCUSTO IN (" + aPerguntes[1] + ")", Nil)
		EndIf
		cQuery += " GROUP BY E1_NATUREZ, E1_BAIXA, E1_TIPO, E1_MOEDA "
   		If lFinc24
			cQuery += ", A1_RISCO"
		EndIf

	   	cQuery += " UNION ALL "

	Endif
	/*
	* Baixas por Contas Pagar
	*/
	If lPrjCni
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, 'P' CARTEIRA, "
	Else
	 	cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E2_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI,"
		If lFinc24
			cQuery += " ' ' RISCO,"
		EndIf
	EndIf
	cQuery += "SUM(E5_VALOR - ((E5_VLJUROS+E5_VLMULTA+E5_VLCORRE)  - (E5_VLDECRE - E5_VLDESCO)) ) NVALOR, "
	cQuery += "SUM(E5_VLMOED2 - ((E5_VLJUROS+E5_VLMULTA+E5_VLCORRE)  - (E5_VLDECRE - E5_VLDESCO)) ) NVLCRUZ "

	cQuery += "FROM " +RetSQLTab('SE5')

	cQuery += "JOIN " + RetSQLTab('SE2')
	cQuery += "  ON "

	//Compara o modo de compartilhamento de SE5 e SE2. Se ambas forem Exclusivas - considera-se a filial
	If (GetTpShare("SE5",mcFIL) + GetTpShare("SE2",mcFIL)) $ "EE" .OR. !lLookShare 
		cQuery += " SE5.E5_FILIAL  = SE2.E2_FILIAL AND "
	ElseIf (GetTpShare("SE5",mcFIL) # GetTpShare("SE2",mcFIL)) .OR. !lLookShare
		cQuery += " SE5.E5_FILORIG  = SE2.E2_FILORIG AND "
		cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5",cFilAnt) + "' AND "
	Endif

	cQuery += " SE5.E5_PREFIXO = SE2.E2_PREFIXO AND "
	cQuery += " SE5.E5_NUMERO  = SE2.E2_NUM AND "
	cQuery += " SE5.E5_PARCELA = SE2.E2_PARCELA AND "
	cQuery += " SE5.E5_TIPO	= SE2.E2_TIPO AND "
	cQuery += " SE5.E5_FORNECE = SE2.E2_FORNECE AND "
	cQuery += " SE5.E5_LOJA	= SE2.E2_LOJA "
	
	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E5_NATUREZ >='" +If(lFinc24,aPerguntes[4],mv_par06)			+"' AND "
	cQuery += 	"E5_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"E5_SITUACA	<> 'C' AND "
	cQuery += 	"E5_MULTNAT	= ' ' AND "
	cQuery +=	"E5_MOTBX NOT IN ('FAT','LIQ','CMP') AND " // Desconsidera movimentos por geraÁ„o de Fatura/LiquidaÁ„o a Pagar
	cQuery += 	"E5_FORNECE	<> '" + cCliVazio		+"' AND "
	If lFinc24
		If (!Empty(aPerguntes[1]),cQuery +=  " E5_CCUSTO IN (" + aPerguntes[1] + ") AND", Nil)
	EndIf
	cQuery += 	" NOT EXISTS ("
	cQuery += 		" SELECT ESTOR.E5_NUMERO"
	cQuery += 		" FROM " + RetSqlName("SE5") + " ESTOR "
	cQuery += 		" WHERE ESTOR.E5_FILIAL = '" + xFilial("SE5")+ "' "
	cQuery +=		" AND ESTOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery +=		" AND ESTOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery +=		" AND ESTOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery +=		" AND ESTOR.E5_TIPO = SE5.E5_TIPO "
	cQuery +=		" AND ESTOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery +=		" AND ESTOR.E5_LOJA = SE5.E5_LOJA "
	cQuery +=		" AND ESTOR.E5_SEQ = SE5.E5_SEQ "
	cQuery +=		" AND ESTOR.E5_TIPODOC = 'ES' "
	cQuery +=		" AND ESTOR.E5_RECPAG <> SE5.E5_RECPAG "
	cQuery +=		" AND ESTOR.D_E_L_E_T_ <> '*' ) AND "
	cQuery += 	RetSqlCond("SE5,SE2")
	If lPrjCni
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA "
	Else
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_RECPAG, E2_MOEDA, E5_MOEDA, E5_TXMOEDA "  
	EndIf

	cQuery += " UNION ALL "

	/*
	 * Baixas por Inclus„o de EmprÈstimos Financeiros
	 */
	If lPrjCni
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, E5_RECPAG CARTEIRA, E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ FROM  " + RetSQLTab('SEH') + " "
	Else
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI "
		If lFinc24
			cQuery += ", COALESCE(A1_RISCO,' ') RISCO "
		EndIf
		cQuery += " , E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ "
		cQuery += " FROM  " + RetSQLTab('SEH') + " "
	EndIf
	cQuery += "INNER JOIN  "
	cQuery += "	" + RetSQLTab('SE5') + "  ON SE5.D_E_L_E_T_ = ' ' AND  "
	cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND  "
	cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + "  ) = SEH.EH_REVISAO "
	If lFinc24
		cQuery += "LEFT JOIN " + RetSQLTab('SA1') +" ON E5_CLIFOR = A1_COD AND E5_RECPAG = 'R' "
		cQuery += "AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
		cQuery += 		"A1_RISCO <= '" + aPerguntes[7]  +"'"
	EndIf
	cQuery += " WHERE "
	cQuery += "	E5_DATA >='" +	If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+ "' AND "
	cQuery += "	E5_DATA <='" +	If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+ "' AND "
	cQuery += "	E5_NATUREZ >='" +	If(lFinc24,aPerguntes[4],mv_par06)		+ "' AND "
	cQuery += "	E5_NATUREZ <='" +	If(lFinc24,aPerguntes[5],mv_par07)	+ "' AND "
	cQuery += "	E5_TIPODOC = 'EP' AND  "
	cQuery += " E5_FORNECE	= '" + cCliVazio	+"' AND "
	If lFinc24
		If (!Empty(aPerguntes[1]), cQuery +=  "E5_CCUSTO IN (" + aPerguntes[1] + ") AND", Nil)
	EndIf
	cQuery += " NOT EXISTS ("
	cQuery += 		" SELECT ESTOR.E5_NUMERO"
	cQuery += 		" FROM " + RetSqlName("SE5") + " ESTOR "
	cQuery += 		" WHERE ESTOR.E5_FILIAL = '" + xFilial("SE5")+ "' "
	cQuery +=		" AND ESTOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery +=		" AND ESTOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery +=		" AND ESTOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery +=		" AND ESTOR.E5_TIPO = SE5.E5_TIPO "
	cQuery +=		" AND ESTOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery +=		" AND ESTOR.E5_LOJA = SE5.E5_LOJA "
	cQuery +=		" AND ESTOR.E5_SEQ = SE5.E5_SEQ "
	cQuery +=		" AND ESTOR.E5_TIPODOC = 'ES' "
	cQuery +=		" AND ESTOR.E5_RECPAG = SE5.E5_RECPAG "
	cQuery +=		" AND ESTOR.D_E_L_E_T_ <> '*' ) AND "
	cQuery += RetSqlCond("SEH")
	If lPrjCni
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA, E5_RECPAG, E5_VLMOED2, E5_VALOR ""
 	Else
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA, E5_MOEDA, E5_RECPAG, E5_TXMOEDA, E5_VLMOED2, E5_VALOR "
    	If lFinc24
			cQuery += ", A1_RISCO"
		EndIf
    EndIf
   	cQuery += " UNION ALL "

	/*
	 * Baixas por Pagamentos de EmprÈstimos Financeiros
	 */
	 If lPrjCni
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, 'P' CARTEIRA, "
		cQuery += " SUM(E5_VLMOED2) NVALOR, SUM(E5_VALOR) NVLCRUZ  "
	 Else
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI "
		If lFinc24
			cQuery += ", ' ' RISCO "
		EndIf
		cQuery += " ,E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ  "
	 EndIf
	cQuery += " FROM " + RetSQLTab('SE5') + " "
	cQuery += " INNER JOIN " + RetSqlTab("SEH") + " ON "
	cQuery += " SEH.D_E_L_E_T_ 	= ' ' AND "
	cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND "
 	cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + " ) = SEH.EH_REVISAO "
	cQuery += " INNER JOIN " + RetSqlTab("SEI") + " ON "
	cQuery += " SEI.D_E_L_E_T_ 	= ' ' AND "
	cQuery += " SEH.EH_NUMERO	= SEI.EI_NUMERO AND "
	cQuery += " SEH.EH_REVISAO	= SEI.EI_REVISAO AND "
	cQuery += " SEI.EI_STATUS	!= 	'C' AND "
	cQuery += " SEI.EI_TIPODOC 	= 	'VL' AND "
	cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + TamSX3("EH_REVISAO")[1] + 1) + "," + CVALTOCHAR(TamSX3("EI_SEQ")[1]) + ") = SEI.EI_SEQ "
	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E5_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"E5_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"E5_SITUACA	<> 'C' AND "
	cQuery +=	"E5_TIPODOC = 'PE' AND "
	cQuery += 	"E5_FORNECE	= '" + cCliVazio	+"' AND "
	If lFinc24
		If (!Empty(aPerguntes[1]), cQuery +=  "E5_CCUSTO IN (" + aPerguntes[1] + ") AND", Nil)
	EndIf
	cQuery +=	" NOT EXISTS ("
	cQuery += 		" SELECT ESTOR.E5_NUMERO "
	cQuery += 		" FROM " + RetSqlName("SE5") + " ESTOR "
	cQuery += 		" WHERE ESTOR.E5_FILIAL = '" + xFilial("SE5")+ "' "
	cQuery +=		" AND ESTOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery +=		" AND ESTOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery +=		" AND ESTOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery +=		" AND ESTOR.E5_TIPO = SE5.E5_TIPO "
	cQuery +=		" AND ESTOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery +=		" AND ESTOR.E5_LOJA = SE5.E5_LOJA "
	cQuery +=		" AND ESTOR.E5_SEQ = SE5.E5_SEQ "
	cQuery +=		" AND ESTOR.E5_TIPODOC = 'PE' "
	cQuery +=		" AND ESTOR.E5_RECPAG != SE5.E5_RECPAG "
	cQuery +=		" AND ESTOR.D_E_L_E_T_ <> '*' "
	cQuery +=		" AND " + cFuncao + "(ESTOR.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + TamSX3("EH_REVISAO")[1] + 1) + "," + CVALTOCHAR(TamSX3("EI_SEQ")[1]) + ") = "
	cQuery +=		" " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + TamSX3("EH_REVISAO")[1] + 1) + "," + CVALTOCHAR(TamSX3("EI_SEQ")[1]) + ")"
	cQuery += 		" AND " + cFuncao + "(ESTOR.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO "
	cQuery += 		" AND " + cFuncao + "(ESTOR.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + " ) = SEH.EH_REVISAO ) "
	cQuery += 		" AND " + RetSqlCond("SE5")
	If lPrjCni
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA, E5_RECPAG, E5_VLMOED2, E5_VALOR ""
 	Else
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_RECPAG, EH_MOEDA, E5_MOEDA, E5_TXMOEDA, E5_VLMOED2 , E5_VALOR "
	EndIf
	cQuery += " UNION ALL "

	/*
	 * Baixas por Inclus„o de AplicaÁıes Financeiras
	 */
	If lPrjCni
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, E5_RECPAG CARTEIRA, E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ FROM  " + RetSQLTab('SEH') + " "
	Else
		cQuery += "	SELECT E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI "
		If lFinc24
			cQuery += ", ' ' RISCO "
		EndIf
		cQuery += ", E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ "
		cQuery += "FROM  " + RetSQLTab('SEH') + " "
	EndIf
	cQuery += "INNER JOIN  "
	cQuery += "	" + RetSQLTab('SE5') + "  ON SE5.D_E_L_E_T_ = ' ' AND  "
	cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND  "
	cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + "  ) = SEH.EH_REVISAO "
	cQuery += "WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E5_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)	+"' AND "
	cQuery += 	"E5_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)	+"' AND "
	cQuery += 	"E5_SITUACA	<> 'C' AND "
	cQuery += "	E5_TIPODOC = 'AP' AND  "
	cQuery += " E5_FORNECE	= '" + cCliVazio	+"' AND "
	If lFinc24
		If (!Empty(aPerguntes[1]),cQuery += "E5_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += RetSqlCond("SEH")
	If lPrjCni
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_MOEDA, E5_RECPAG, E5_RECPAG, E5_VLMOED2, E5_VALOR ""
 	Else
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA, E5_MOEDA, E5_TXMOEDA, E5_RECPAG, E5_VLMOED2, E5_VALOR "
	EndIf
	cQuery += " UNION ALL "

	If lPrjCni
		/*
		 * Baixas por EmprÈstimos
		 */
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC,  E5_RECPAG, E5_MOEDA MOEDA, 'R' CARTEIRA, "
		cQuery += " SUM(E5_VLMOED2) NVALOR, SUM(E5_VALOR) NVLCRUZ  "
		cQuery += " FROM " + RetSQLTab('SE5') + " "
		cQuery += " INNER JOIN " + RetSqlTab("SEH") + " ON SEH.D_E_L_E_T_ = ' ' AND " + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND "
		cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + " ) = SEH.EH_REVISAO "
		cQuery += " WHERE "
		cQuery += " E5_DATA >='" + DTOS(mv_par04)	+"' AND "
		cQuery += " E5_DATA <='" + DTOS(mv_par05)	+"' AND "
		cQuery += " E5_NATUREZ >='" + mv_par06		+"' AND "
		cQuery += " E5_NATUREZ <='" + mv_par07		+"' AND "
		cQuery += " E5_SITUACA	<> 'C' AND "
		cQuery += " E5_TIPODOC = 'EP' AND "
		cQuery += " E5_FORNECE	= '" + cCliVazio		+"' AND "
		cQuery += 	RetSqlCond("SE5")
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA "

	   	cQuery += " UNION ALL "

		/*
		* Baixas por Pagamentos de EmprÈstimos
		*/
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, 'P' CARTEIRA, "
		cQuery += " SUM(E5_VLMOED2) NVALOR, SUM(E5_VALOR) NVLCRUZ  "
		cQuery += " FROM " + RetSQLTab('SE5') + " "
		cQuery += " INNER JOIN " + RetSqlTab("SEH") + " ON SEH.D_E_L_E_T_ = ' ' AND " + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND "
		cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + " ) = SEH.EH_REVISAO "
		cQuery += " INNER JOIN " + RetSqlTab("SEI") + " ON SEI.D_E_L_E_T_ = ' ' AND SEH.EH_NUMERO = SEI.EI_NUMERO AND SEH.EH_REVISAO = SEI.EI_REVISAO AND SEI.EI_STATUS != 'C' AND SEI.EI_TIPODOC = 'VL' "
		cQuery += " WHERE "
		cQuery += 	"E5_DATA >='" + DTOS(mv_par04)	+"' AND "
		cQuery += 	"E5_DATA <='" + DTOS(mv_par05)	+"' AND "
		cQuery += 	"E5_NATUREZ >='" + mv_par06		+"' AND "
		cQuery += 	"E5_NATUREZ <='" + mv_par07		+"' AND "
		cQuery += 	"E5_SITUACA	<> 'C' AND "
		cQuery +=	"E5_TIPODOC = 'PG' AND "
		cQuery += 	"E5_FORNECE	= '" + cCliVazio	+"' AND "
		cQuery += 	RetSqlCond("SE5")
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA "

		cQuery += " UNION ALL "

		/*
		* Baixas por Resgate de AplicaÁıes Financeiras
		*/
		cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA MOEDA, E5_RECPAG CARTEIRA, "
		cQuery += " SUM(E5_VLMOED2) NVALOR, SUM(E5_VALOR) NVLCRUZ  "
		cQuery += " FROM " + RetSQLTab('SE5') + " "
		cQuery += " INNER JOIN " + RetSqlTab("SEH") + " ON SEH.D_E_L_E_T_ = ' ' AND " + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND "
		cQuery += " " + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + " ) = SEH.EH_REVISAO "
		cQuery += " INNER JOIN " + RetSqlTab("SEI") + " ON SEI.D_E_L_E_T_ = ' ' AND SEH.EH_NUMERO = SEI.EI_NUMERO AND SEH.EH_REVISAO = SEI.EI_REVISAO AND SEI.EI_STATUS != 'C' AND SEI.EI_TIPODOC IN ('RG') "
		cQuery += " WHERE "
		cQuery += 	"E5_DATA >='" + DTOS(mv_par04)	+"' AND "
		cQuery += 	"E5_DATA <='" + DTOS(mv_par05)	+"' AND "
		cQuery += 	"E5_NATUREZ >='" + mv_par06		+"' AND "
		cQuery += 	"E5_NATUREZ <='" + mv_par07		+"' AND "
		cQuery += 	"E5_SITUACA	<> 'C' AND "
		cQuery +=	"E5_TIPODOC = 'RF' AND "
		cQuery += 	"E5_FORNECE	= '" + cCliVazio	+"' AND "
		cQuery += 	RetSqlCond("SE5")
		cQuery += " GROUP BY E5_NATUREZ, E5_DATA, E5_TIPO, E5_TIPODOC, E5_RECPAG, E5_MOEDA "

	Else
		/*
		 * Baixas por Resgate de AplicaÁıes Financeiras
		 */
		cQuery += "	SELECT E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA MOEDA, E5_MOEDA MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI "
		If lFinc24
			cQuery += ", ' ' RISCO "
		EndIf
		cQuery += ", E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ "
		cQuery += "FROM  " + RetSQLTab('SEH') + " "
		cQuery += "INNER JOIN  "
		cQuery += "	" + RetSQLTab('SEI') + " ON SEI.D_E_L_E_T_ = ' ' AND  "
		cQuery += "	SEH.EH_NUMERO = SEI.EI_NUMERO AND "
		cQuery += "	SEH.EH_REVISAO = SEI.EI_REVISAO AND  "
		cQuery += "	SEI.EI_STATUS <> 'C' AND "
		cQuery += "	SEI.EI_TIPODOC IN ('VL') "
		cQuery += "INNER JOIN  "
		cQuery += "	" + RetSQLTab('SE5') + "  ON SE5.D_E_L_E_T_ = ' ' AND  "
		cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, 1, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1]) + " ) = SEH.EH_NUMERO AND  "
		cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EH_REVISAO")[1]) + "  ) = SEH.EH_REVISAO AND "
		cQuery += "	" + cFuncao + "(SE5.E5_DOCUMEN, " + CVALTOCHAR(TamSX3("EH_NUMERO")[1] + TamSX3("EH_REVISAO")[1] + 1) + ", " + CVALTOCHAR(TamSX3("EI_SEQ")[1]) + "  ) = SEI.EI_SEQ "
		cQuery += "WHERE "
		cQuery += "	EI_DTDIGIT >='" +	If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+ "' AND "
		cQuery += "	EI_DTDIGIT <='" +	If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+ "' AND "
		cQuery += "	EI_NATUREZ >='" +	If(lFinc24,aPerguntes[4],mv_par06)			+ "' AND "
		cQuery += "	EI_NATUREZ <='" +	If(lFinc24,aPerguntes[5],mv_par07)		+ "' AND "
		cQuery += "	EI_STATUS <> 'C' AND "
		cQuery += "	E5_TIPODOC = 'RF' AND  "
		cQuery += " E5_FORNECE	= '" + cCliVazio	+"' AND "
		If lFinc24
			If (!Empty(aPerguntes[1]), cQuery += "E5_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
		EndIf
		cQuery += RetSqlCond("SEI")
		cQuery += "GROUP BY "
		cQuery += "	E5_NATUREZ, E5_DATA, E5_TIPO, EH_MOEDA, E5_MOEDA, E5_RECPAG, E5_TXMOEDA, E5_VLMOED2, E5_VALOR "

		cQuery += " UNION ALL "

		/*
		 * Movimentos de Caixa (Pagar/Receber)
		 */
		cQuery += "	SELECT E5_NATUREZ, E5_DATA, E5_TIPO, " + If(lOrcaleDb2, "CAST('01' AS FLOAT) ", "'01' ") + " MOEDA, '01' MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI "
		
		If lFinc24
			cQuery += ", ' ' RISCO "
		EndIf
		cQuery += ", E5_VALOR NVALOR, E5_VLMOED2 NVLCRUZ "
		cQuery += "FROM  " + RetSQLTab('SE5') + " "
		cQuery += "WHERE "
		cQuery += "	E5_DATA >='" +	If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+ "' AND "
		cQuery += "	E5_DATA <='" +	If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+ "' AND "
		cQuery += "	E5_NATUREZ >='" +	If(lFinc24,aPerguntes[4],mv_par06)			+ "' AND "
		cQuery += "	E5_NATUREZ <='" +	If(lFinc24,aPerguntes[5],mv_par07)		+ "' AND "
		cQuery += "	E5_TIPODOC = '" + Space( TamSX3('E5_TIPODOC')[1] ) + "' AND  "
		cQuery += 	"E5_SITUACA	<> 'C' AND "
		If lFinc24
			If (!Empty(aPerguntes[1]), cQuery += "E5_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
		EndIf
		cQuery += RetSqlCond("SE5")
		cQuery += "GROUP BY "
		cQuery += "	E5_NATUREZ, E5_DATA, E5_TIPO, E5_RECPAG, E5_TXMOEDA, E5_VLMOED2, E5_VALOR "
	EndIf
	
	/*
	 * Movimentos gerados via CNAB - Despesas Bancarias / Outras Despesas / Outros Creditos
	 */
	cQuery += " UNION ALL "
	
	
	cQuery += " SELECT E5_NATUREZ, E5_DATA, E5_TIPO, " + If(lOrcaleDb2, "CAST('01' AS FLOAT) ", "'01' ") + " MOEDA, '01' MOEDABX, E5_RECPAG CARTEIRA, E5_TXMOEDA TXMOEDA, SUM(0) ABATI"
	If lFinc24
		cQuery += ", ' ' RISCO "
	EndIf
	cQuery += " , SUM(E5_VALOR) NVALOR, E5_VLMOED2 NVLCRUZ FROM " + RetSQLTab('SE5') + " "
	cQuery += " WHERE "
	cQuery += "	E5_DATA >='" +	If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+ "' AND "
	cQuery += "	E5_DATA <='" +	If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+ "' AND "
	cQuery += "	E5_NATUREZ >='" +	If(lFinc24,aPerguntes[4],mv_par06)	+ "' AND "
	cQuery += "	E5_NATUREZ <='" +	If(lFinc24,aPerguntes[5],mv_par07)	+ "' AND "
	cQuery += "	E5_TIPODOC IN ('DB','OD') AND  "
	cQuery += " E5_MOTBX = 'NOR'	AND "
	cQuery += " E5_SITUACA <> 'C'	AND "
	cQuery += RetSqlCond("SE5")
	cQuery += " GROUP BY "
	cQuery += "	E5_NATUREZ, E5_DATA, E5_TIPO, E5_RECPAG, E5_TXMOEDA, E5_VLMOED2, E5_VALOR "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "E5_DATA" , "D")

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0015) //"Atualizando saldos Realizados das naturezas..."
			EndIf

			//Movimento de adiantamento no SE5 DEVE ser desconsiderado
			//Foram realizados na emissao
			If (cAliasQry)->E5_TIPO $ MV_CRNEG+"/"+MV_CPNEG
				(cAliasQry)->(dbSkip())
				Loop
			Endif

			//Atualizo o valor atual para o saldo da natureza
			If lPrjCni
				AtuSldNat(	(cAliasQry)->E5_NATUREZ,;
							 	(cAliasQry)->E5_DATA,;
							 	(cAliasQry)->MOEDA,;
								"3",;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								"+",;
								"D",;
								FunName(),;
								"SE5",;
								,;
								,;
								(cAliasQry)->E5_TIPODOC)

			Else
				If AllTrim((cAliasQry)->E5_TIPO) $ "CF-|PI-|CS-"

					If lFinc24
						FC24SldNat(cAliasQry, 'SE5', (cAliasQry)->CARTEIRA, "-")
					Else
						AtuSldNat(	(cAliasQry)->E5_NATUREZ,;
								 	(cAliasQry)->E5_DATA,;
								 	(cAliasQry)->MOEDA,;
									"3",;
									(cAliasQry)->CARTEIRA,;
									(cAliasQry)->NVALOR,;
									(cAliasQry)->NVLCRUZ,;
									"-",;
									"D",;
									FunName())
					EndIf
				Else

					If	!lPrjCni .and. (cAliasQry)->MOEDA <> 1 .and. ((cAliasQry)->MOEDA == If(lOrcaleDb2, VAL((cAliasQry)->MOEDABX), (cAliasQry)->MOEDABX)) 
						nValForeing := Round(NoRound(xMoeda((cAliasQry)->NVLCRUZ, If(lOrcaleDb2, VAL((cAliasQry)->MOEDABX), (cAliasQry)->MOEDABX),1,(cAliasQry)->E5_DATA,3,(cAliasQry)->TXMOEDA),3),2)
					Else
						nValForeing := (cAliasQry)->NVLCRUZ
					EndIf
														
					If lFinc24
						FC24SldNat(cAliasQry, 'SE5', (cAliasQry)->CARTEIRA, "+")
					Else
						AtuSldNat(	(cAliasQry)->E5_NATUREZ,;
								 	(cAliasQry)->E5_DATA,;
								 	(cAliasQry)->MOEDA,;
									"3",;
									(cAliasQry)->CARTEIRA,;
									(cAliasQry)->NVALOR,;
									nValForeing,;
									"+",;
									"D",;
									FunName(),;
									,;
									,;
									,;
									,;
									(cAliasQry)->ABATI )
					EndIf
				Endif
			EndIf
			dbSelectArea(cAliasQry)
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE5")

Endif

RestArea(aArea)
Return(.T.)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SRMOV  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Realizados - Movimentos Bancariso Manuais≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SRMOV() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SRMOV(oSelf ,nInc, aPerguntes)

Local aArea			:= GetArea()
Local cQuery			:= ""
Local lProcessa		:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry		:= "TRB800K"
Local cCliVazio		:= Space(TamSx3("E5_CLIFOR")[1])
Local cLoteVazio		:= Space(TamSx3("E5_LOTE")[1])
Local lPrjCni 			:= ValidaCNI()
Local aSA6				:= {}
Local aSE5				:= {}
Local nX				:= 0
Local lExclusivo		:= .T.
Local lFinc24 		:= IsIncallStack("FINC024")

DEFAULT oSelf := NIL
Default aPerguntes := {}

If lLookShare .AND. (GetTpShare("SE5",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

//Compartilhamento SA6
aAdd(aSA6, FWModeAccess("SA6",1) )
aAdd(aSA6, FWModeAccess("SA6",2) )
aAdd(aSA6, FWModeAccess("SA6",3) )
//Compartilhamento SE5
aAdd(aSE5, FWModeAccess("SE5",1) )
aAdd(aSE5, FWModeAccess("SE5",2) )
aAdd(aSE5, FWModeAccess("SE5",3) )

For nX := 1 To 3
	If lExclusivo
		lExclusivo := aSA6[nX] == aSE5[nX]
	EndIf
Next nX
//

dbSelectArea("SE5")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

IF lProcessa

	cQuery += "SELECT E5_NATUREZ, E5_DATA, E5_RECPAG CARTEIRA, A6_MOEDA MOEDA, "
	cQuery += "SUM(E5_VALOR) NVALOR, SUM(E5_VLMOED2) NVLCRUZ  "
	If lFinc24
		cQuery += ",COALESCE(A1_RISCO,' ') RISCO "
	EndIf
	cQuery += "FROM " +RetSQLTab('SE5')

	cQuery += "JOIN " + RetSQLTab('SA6')
	cQuery += "  ON  SE5.E5_BANCO   = SA6.A6_COD AND "
	cQuery += "      SE5.E5_AGENCIA = SA6.A6_AGENCIA AND "
	cQuery += "      SE5.E5_CONTA   = SA6.A6_NUMCON "

	//Compara o modo de compartilhamento de SA6 e SE5. Se ambas forem Exclusivas - considera-se a filial
	If (GetTpShare("SA6",mcFIL) + GetTpShare("SE5",mcFIL)) $ "EE"
		cQuery += "AND SE5.E5_FILIAL  = SA6.A6_FILIAL "
	Endif

	If lFinc24
		cQuery += "LEFT JOIN " + RetSQLTab('SA1') +" ON E5_CLIFOR = A1_COD AND E5_RECPAG = 'R' "
		cQuery += "AND A1_RISCO >='"+ aPerguntes[6]  +"' AND "
		cQuery += "A1_RISCO <= '" + aPerguntes[7]  +"'"
	EndIf

	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"E5_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"E5_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"E5_SITUACA	<> 'C' AND "
	cQuery += 	"E5_SITUACA	<> 'X' AND "
	cQuery += 	"E5_SITUACA	<> 'E' AND "
	cQuery += 	"E5_MULTNAT	= ' ' AND "
	cQuery += 	"E5_CLIFOR	= '" + cCliVazio		+"' AND "
	cQuery += 	"E5_LOTE		= '" + cLoteVazio		+"' AND "
	cQuery +=	"E5_TIPODOC NOT IN ('AP','EP','RF','PE','" + Space( TamSX3('E5_TIPODOC')[1] )  + "' ) AND "
	
	cQuery += " NOT EXISTS(" 
	cQuery += " SELECT COUNT(E5_NUMCHEQ) "
	cQuery += " FROM " + RetSQLName('SE5') + " E5 "
	cQuery += " WHERE E5.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += " AND E5.E5_BANCO = SE5.E5_BANCO "
	cQuery += " AND E5.E5_AGENCIA = SE5.E5_AGENCIA "
	cQuery += " AND E5.E5_CONTA = SE5.E5_CONTA "
	cQuery += " AND E5.E5_DTDISPO = SE5.E5_DTDISPO "
	cQuery += " AND E5.E5_NUMCHEQ = SE5.E5_NUMCHEQ "
	cQuery += " AND E5.R_E_C_N_O_ <> SE5.R_E_C_N_O_) AND "

	If lFinc24
		If(!Empty(aPerguntes[1]), cQuery += "E5_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SE5,SA6")
	cQuery += "GROUP BY E5_NATUREZ, E5_DATA, E5_RECPAG, A6_MOEDA"
	If lFinc24
		cQuery += ",A1_RISCO "
	EndIf
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "E5_DATA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0015) //"Atualizando saldos Realizados das naturezas..."
			EndIf

			//Atualizo o valor atual para o saldo da natureza
			If lPrjCni
				AtuSldNat(	(cAliasQry)->E5_NATUREZ,;
							 	(cAliasQry)->E5_DATA,;
							 	(cAliasQry)->MOEDA,;
								"3",;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								"+",;
								"D",;
								FunName(),;
								"SE5")

			Else

				If lFinc24
					If (cAliasQry)->CARTEIRA == 'P' .OR. ((cAliasQry)->CARTEIRA == 'R' .AND. !Empty((cAliasQry)->RISCO))

						FC24SldNat(cAliasQry, 'SE5', (cAliasQry)->CARTEIRA, "+")

					EndIf
				Else
					AtuSldNat(	(cAliasQry)->E5_NATUREZ,;
							 	(cAliasQry)->E5_DATA,;
							 	(cAliasQry)->MOEDA,;
								"3",;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								"+",;
								"D",;
								FunName(),;
								,;
								,;
								,;
								,)
				EndIf
			EndIf
			dbSelectArea(cAliasQry)
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())
	aSize(aSA6,0)
	aSize(aSE5,0)
	aSA6 := Nil
	aSE5 := Nil
	dbSelectArea("SE5")

Endif

RestArea(aArea)
Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SRSEV  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Realizados - MultiNaturezas 		    	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SPSEV()		                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SRSEV(oSelf ,nInc,aPerguntes)

Local aArea		:= GetArea()
Local cQuery	:= ""
Local lProcessa	:= !(Empty(FwFilial("SE1")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800H"
Local lPrjCni 	:= ValidaCNI()
Local lFinc24 	:= IsIncallStack("FINC024")
Default aPerguntes := {}
DEFAULT oSelf := NIL

If lLookShare .AND. (GetTpShare("SEV",mcFIL) == 'C')
	lProcessa := (nInc == 1)
EndIf

dbSelectArea("SEV")
dbSetOrder(2)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

IF lProcessa
	// Registro de Baixa 
	cQuery := "SELECT EV_NATUREZ, E5_DATA EV_VENCREA, EV_TIPO, E1_MOEDA MOEDA, EV_IDENT IDENT, 'R' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) NVALOR, SUM(E5_VALOR * EV_PERC) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE5')
	cQuery += "  ON  SEV.EV_FILIAL  = SE5.E5_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE5.E5_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE5.E5_NUMERO AND "
	cQuery += "      SEV.EV_PARCELA = SE5.E5_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE5.E5_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE5.E5_CLIENTE AND "
	cQuery += "      SEV.EV_LOJA = SE5.E5_LOJA AND "
	cQuery += "      SE5.E5_MULTNAT = '1' AND "
	cQuery += "      SE5.E5_RECPAG = 'R' "	// Baixa a receber

	cQuery += "JOIN " + RetSQLTab('SE1')
	cQuery += "  ON  SEV.EV_FILIAL  = SE1.E1_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE1.E1_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE1.E1_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE1.E1_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE1.E1_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE1.E1_CLIENTE AND "
	cQuery += "      SEV.EV_LOJA	  = SE1.E1_LOJA "

	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "	
	cQuery += 	"EV_IDENT	= '2' AND "	// 1 - Rateio na Inclus„o ; 2 - Rateio na Baixa 
	cQuery += 	"EV_RECPAG	= 'R' AND "	// 
	cQuery +=	"EV_SITUACA = ' ' AND "
	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND " //Rateio por centro de custo È filtrado na funÁ„o F800SRSEZ
		If (!Empty(aPerguntes[1]),cQuery += "E1_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE1,SE5")
	cQuery += "GROUP BY EV_NATUREZ, E5_DATA, EV_TIPO, E1_MOEDA, EV_IDENT"

	cQuery += " UNION ALL "

	// Registro de Estorno de Baixa a Receber
	cQuery += "SELECT EV_NATUREZ, E5_DATA EV_VENCREA, EV_TIPO, E1_MOEDA MOEDA, EV_IDENT IDENT, 'R' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) * (-1) NVALOR, SUM(E5_VALOR * EV_PERC) * (-1) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE5')
	cQuery += "  ON  SEV.EV_FILIAL  = SE5.E5_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE5.E5_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE5.E5_NUMERO AND "
	cQuery += "      SEV.EV_PARCELA = SE5.E5_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE5.E5_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE5.E5_CLIENTE AND "
	cQuery += "      SEV.EV_LOJA = SE5.E5_LOJA AND "
	cQuery += "      SE5.E5_MULTNAT = '1' AND "
	cQuery += "      SE5.E5_RECPAG = 'P' "	// Estorno de Baixa a Receber

	cQuery += "JOIN " + RetSQLTab('SE1')
	cQuery += "  ON  SEV.EV_FILIAL  = SE1.E1_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE1.E1_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE1.E1_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE1.E1_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE1.E1_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE1.E1_CLIENTE AND "
	cQuery += "      SEV.EV_LOJA	  = SE1.E1_LOJA "

	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"EV_IDENT	= '2' AND "	// 1 - Rateio na Inclus„o ; 2 - Rateio na Baixa
	cQuery += 	"EV_RECPAG	= 'R' AND "
	cQuery +=	"EV_SITUACA = ' ' AND "
	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND " //Rateio por centro de custo È filtrado na funÁ„o F800SRSEZ
		If (!Empty(aPerguntes[1]),cQuery += "E1_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE1,SE5")
	cQuery += "GROUP BY EV_NATUREZ, E5_DATA, EV_TIPO, E1_MOEDA, EV_IDENT"

	cQuery += " UNION ALL "

	cQuery += "SELECT EV_NATUREZ, E5_DATA EV_VENCREA, EV_TIPO, E2_MOEDA MOEDA, EV_IDENT IDENT, 'P' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) NVALOR, SUM(E5_VALOR * EV_PERC) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE5')
	cQuery += "  ON  SEV.EV_FILIAL  = SE5.E5_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE5.E5_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE5.E5_NUMERO AND "
	cQuery += "      SEV.EV_PARCELA = SE5.E5_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE5.E5_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE5.E5_FORNECE AND "
	cQuery += "      SEV.EV_LOJA = SE5.E5_LOJA AND "
	cQuery += "      SE5.E5_MULTNAT = '1' AND "
	cQuery += "      SE5.E5_RECPAG = 'P' "
	
	cQuery += "JOIN " + RetSQLTab('SE2')
	cQuery += "  ON  SEV.EV_FILIAL  = SE2.E2_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE2.E2_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE2.E2_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE2.E2_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE2.E2_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE2.E2_FORNECE AND "
	cQuery += "      SEV.EV_LOJA	  = SE2.E2_LOJA "

	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"EV_IDENT	= '2' AND "	// 1 - Rateio na Inclus„o ; 2 - Rateio na Baixa
	cQuery += 	"EV_RECPAG	= 'P' AND "
	cQuery +=	"EV_SITUACA = ' ' AND "
	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND "  //Rateio por centro de custo È filtrada na funÁ„o F800SRSEZ
		If(!Empty(aPerguntes[1]), cQuery += "E2_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE2,SE5")

	cQuery += "GROUP BY EV_NATUREZ, E5_DATA, EV_TIPO, E2_MOEDA, EV_IDENT"

	cQuery += " UNION ALL "

	cQuery += "SELECT EV_NATUREZ, E5_DATA EV_VENCREA, EV_TIPO, E2_MOEDA MOEDA, EV_IDENT IDENT, 'P' CARTEIRA, "
	cQuery += "SUM(EV_VALOR) * (-1) NVALOR, SUM(E5_VALOR * EV_PERC) * (-1) NVLCRUZ "
	cQuery += "FROM " +RetSQLTab('SEV')

	cQuery += "JOIN " + RetSQLTab('SE5')
	cQuery += "  ON  SEV.EV_FILIAL  = SE5.E5_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE5.E5_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE5.E5_NUMERO AND "
	cQuery += "      SEV.EV_PARCELA = SE5.E5_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE5.E5_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE5.E5_FORNECE AND "
	cQuery += "      SEV.EV_LOJA = SE5.E5_LOJA AND "
	cQuery += "      SE5.E5_MULTNAT = '1' AND "
	cQuery += "      SE5.E5_RECPAG = 'R' "
	
	cQuery += "JOIN " + RetSQLTab('SE2')
	cQuery += "  ON  SEV.EV_FILIAL  = SE2.E2_FILIAL AND "
	cQuery += "      SEV.EV_PREFIXO = SE2.E2_PREFIXO AND "
	cQuery += "      SEV.EV_NUM	  = SE2.E2_NUM AND "
	cQuery += "      SEV.EV_PARCELA = SE2.E2_PARCELA AND "
	cQuery += "      SEV.EV_TIPO	  = SE2.E2_TIPO AND "
	cQuery += "      SEV.EV_CLIFOR  = SE2.E2_FORNECE AND "
	cQuery += "      SEV.EV_LOJA	  = SE2.E2_LOJA "

	cQuery += " WHERE "
	cQuery += 	"E5_DATA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
	cQuery += 	"E5_DATA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
	cQuery += 	"EV_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
	cQuery += 	"EV_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
	cQuery += 	"EV_IDENT	= '2' AND "	// 1 - Rateio na Inclus„o ; 2 - Rateio na Baixa
	cQuery += 	"EV_RECPAG	= 'P' AND "
	cQuery +=	"EV_SITUACA = ' ' AND "
	If lFinc24
		cQuery +=  "EV_RATEICC = '2' AND "  //Rateio por centro de custo È filtrada na funÁ„o F800SRSEZ
		If(!Empty(aPerguntes[1]), cQuery += "E2_CCUSTO IN (" + aPerguntes[1] + ") AND ", Nil)
	EndIf
	cQuery += 	RetSqlCond("SEV,SE2,SE5")

	cQuery += "GROUP BY EV_NATUREZ, E5_DATA, EV_TIPO, E2_MOEDA, EV_IDENT"


	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "EV_VENCREA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0014) //"Atualizando Saldos Previstos Multinaturezas..."
			EndIf

			//Atualizo o valor atual para o saldo da natureza
			If lFinc24
				FC24SldNat(cAliasQry, 'SEV', (cAliasQry)->CARTEIRA, If((cAliasQry)->EV_TIPO $ MVABATIM,"-","+"))
			ElseIf lPrjCni
				AtuSldNat(	(cAliasQry)->EV_NATUREZ,;
							 	(cAliasQry)->EV_VENCREA,;
							 	(cAliasQry)->MOEDA,;
								If((cAliasQry)->EV_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG,"2","3"),;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								If((cAliasQry)->EV_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG,"-","+"),;
								"D",;
								FunName(),;
								"SEV")
			Else
				AtuSldNat(	(cAliasQry)->EV_NATUREZ,;
							 	(cAliasQry)->EV_VENCREA,;
							 	(cAliasQry)->MOEDA,;
								If((cAliasQry)->EV_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG,"2","3"),;
								(cAliasQry)->CARTEIRA,;
								(cAliasQry)->NVALOR,;
								(cAliasQry)->NVLCRUZ,;
								If((cAliasQry)->EV_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG,"-","+"),;
								"D",;
								FunName())
			EndIf

			dbSelectArea(cAliasQry)
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE1")

Endif

RestArea(aArea)
Return(.T.)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800SNMES  ≥ Autor ≥ Mauricio Pequim Jr  ≥ Data ≥ 25.05.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Reprocessa Saldos Previstos - Receber                   	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800SNMES() 	                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800SNMES(oSelf ,nInc)

Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("FIW")) .And. nInc > 1) .OR. lFinc24
Local cAliasQry	:= "TRB800H"
Local cDataDe		:= DTOS(FirstDay(mv_par04))
Local cDataAte		:= DTOS(LastDay(mv_par05))
Local lPrjCni 		:= ValidaCNI()
Local lFinc24 	:= IsIncallStack("FINC024")

/* Tratamento de Compartilhamento */ 
Local lGestao   := Iif( lFWCodFil, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa
Local aModoComp 	:= {}
Local aSigaMat	:= {}
/* FIM */

If lGestao
	aAdd(aSigaMat	, !Empty(aSM0[nInc,13]) )	// 1 - Empresa
	aAdd(aSigaMat	, !Empty(aSM0[nInc,14]) )	// 2 - Unidade
	aAdd(aSigaMat	, !Empty(aSM0[nInc,15]) )	// 3 - Filial
	aAdd(aModoComp, GetTpShare("FIW",mcEMP) )
	aAdd(aModoComp, GetTpShare("FIW",mcUNG) )
	aAdd(aModoComp, GetTpShare("FIW",mcFIL) )
EndIf

DEFAULT oSelf := NIL

dbSelectArea("SEV")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

If lGestao		// Tratamento de Gest„o
	If aModoComp[1] == "C" .And. aSigaMat[1]	// Empresa COMPARTILHADA
		lProcessa := nInc == Len(aSM0)
	ElseIf aModoComp[2] == "C" .And. aSigaMat[1] .And. aSigaMat[2]	// Unidade COMPARTILHADA
		lProcessa := aSM0[nInc,3] <> aSM0[nInc+1,3]
	ElseIf aModoComp[3] == "C" .And. aSigaMat[3]	// Filial COMPARTILHADA
		If aModoComp[2] == "E" .And. aSigaMat[2]
			lProcessa := aSM0[nInc,4] <> aSM0[nInc+1,4]
		Else
			lProcessa := aSM0[nInc,3] <> aSM0[nInc+1,3]
		Endif
	EndIf
ElseIf !lGestao .And. Empty(FwFilial("FIW"))
	lProcessa := nInc == Len(aSM0)
EndIf

IF lProcessa
	cQuery := "SELECT FIV_FILIAL, FIV_NATUR,FIV_MOEDA, FIV_TPSALD, FIV_CARTEI, FIV_DATA, FIV_VALOR, FIV_ABATI
	cQuery += "FROM " + RetSQLTab('FIV')
	cQuery += " WHERE "
	cQuery += 	"FIV_DATA  >='" + cDataDe	+"' AND "
	cQuery += 	"FIV_DATA  <='" + cDataAte	+"' AND "
	cQuery += 	"FIV_NATUR >='" + mv_par06	+"' AND "
	cQuery += 	"FIV_NATUR <='" + mv_par07	+"' AND "
	Do Case
	//Orcado
	Case mv_par08 == 2
		cQuery += "FIV_TPSALD = '1' AND "
	//Previsto
	Case mv_par08 == 3
		cQuery += "FIV_TPSALD = '2' AND "
	//Realizado
	Case mv_par08 == 4
		cQuery += "FIV_TPSALD = '3' AND "
	Endcase
	cQuery += RetSqlCond("FIV")
	cQuery += "ORDER BY FIV_FILIAL,FIV_DATA,FIV_NATUR,FIV_MOEDA,FIV_TPSALD,FIV_CARTEI"

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "FIV_DATA" , "D")

	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0012) //"Atualizando saldos Previstos CR das naturezas..."
			EndIf

			//Atualizo o valor atual para o saldo da natureza
			If lPrjCni
				AtuSldNat(	(cAliasQry)->FIV_NATUR ,;
						 	(cAliasQry)->FIV_DATA ,;
						 	(cAliasQry)->FIV_MOEDA ,;
							(cAliasQry)->FIV_TPSALD ,;
							(cAliasQry)->FIV_CARTEI ,;
							(cAliasQry)->FIV_VALOR ,;
							(cAliasQry)->FIV_VALOR ,;
							"+" ,;
							"M",;
							FunName())
			Else
				AtuSldNat(	(cAliasQry)->FIV_NATUR ,;
						 	(cAliasQry)->FIV_DATA ,;
						 	(cAliasQry)->FIV_MOEDA ,;
							(cAliasQry)->FIV_TPSALD ,;
							(cAliasQry)->FIV_CARTEI ,;
							(cAliasQry)->FIV_VALOR ,;
							(cAliasQry)->FIV_VALOR ,;
							"+" ,;
							"M",;
							FunName(),;
							,;
							,;
							,;
							,;
							(cAliasQry)->FIV_ABATI )
			Endif

			dbSelectArea(cAliasQry)
			dbSkip()

		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("SE1")

Endif

RestArea(aArea)
Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800DelFJV ≥ Autor ≥ Alessandro Afonso   ≥ Data ≥ 15.12.11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Exclui saldos diarios das naturezas p/ reprocessamento	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800DelFjv()	                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800DelFJV(oSelf ,nInc)

Local aArea			:= GetArea()
Local cQuery		:= ""
Local lProcessa	:= !(Empty(FwFilial("FJV")) .And. nInc > 1)
Local cAliasQry	:= "TRB800A"

DEFAULT oSelf := NIL

dbSelectArea("FJV")
dbSetOrder(1)

If oSelf <> nil
	oSelf:SetRegua2(RecCount())
EndIf

IF lProcessa

	cQuery := "SELECT FJV_FILIAL, FJV_NATUR, FJV_TPSALD, FJV_DATA, "
	cQuery += "	R_E_C_N_O_ RECNO FROM " + RetSQLTab('FJV')
	cQuery += " WHERE "
	cQuery += 	"FJV_DATA >='"+Dtos(mv_par04)+"' AND "
	cQuery += 	"FJV_DATA <='"+Dtos(mv_par05)+"' AND "
	cQuery += 	"FJV_NATUR >='"+ mv_par06 +"' AND "
	cQuery += 	"FJV_NATUR <='"+ mv_par07 +"' AND "

	Do Case
	//Orcado
	Case mv_par08 == 2
		cQuery += "FJV_TPSALD = '1' AND "
	//Previsto
	Case mv_par08 == 3
		cQuery += "FJV_TPSALD = '2' AND "
	//Realizado
	Case mv_par08 == 4
		cQuery += "FJV_TPSALD = '3' AND "
	EndCase

	cQuery += RetSqlCond("FJV")

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	TcSetField(cAliasQry, "FJV_DATA", "D")


	dbSelectArea(cAliasQry)

	DbGotop()
	If !EOF() .AND. !BOF()
		While !(cAliasQry)->(Eof())

			If oSelf <> nil
				oSelf:IncRegua2(STR0009) //"Excluindo saldos di·rios das naturezas para recalculo..."
			EndIf

			FJV->(dbGoto( (cAliasQry)->RECNO ) )
			RecLock("FJV")
			dbDelete()
			Msunlock()

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	Endif

	dbSelectArea(cAliasQry)
	dbCloseArea()
	fErase(cAliasQry + OrdBagExt())
	fErase(cAliasQry + GetDbExtension())

	dbSelectArea("FJV")
Endif

RestArea(aArea)
Return(.T.)



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ F800VLDSE7 ≥ Autor ≥ Rodrigo Gimenes     ≥ Data ≥ 31.07.12 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Valida se os saldos orÁados n„o tem natureza sem condiÁ„o  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F800VLDSE7 	                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Void                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F800VLDSE7()

Local aArea			:= GetArea()
Local cQuery		:= ""
Local cAliasQry	:= "TRB800VLD"
Local cMensagem		:= ""


cQuery := "SELECT SE7.E7_ANO,SED.ED_CODIGO "
cQuery += "FROM " + RetSQLTab('SE7')  + " JOIN " + RetSQLTab('SED')  + "  ON (SE7.E7_FILIAL = SED.ED_FILIAL AND SE7.E7_NATUREZ = SED.ED_CODIGO) "
cQuery += " WHERE "
cQuery += "E7_ANO >='"+RIGHT(STR(YEAR(mv_par04)),4)+"' AND "
cQuery += "E7_ANO <='"+RIGHT(STR(YEAR(mv_par05)),4)+"' AND "
cQuery += "E7_NATUREZ >='"+ mv_par06 +"' AND "
cQuery += "E7_NATUREZ <='"+ mv_par07 +"' AND "
cQuery += "E7_NATUREZ <='"+ mv_par07 +"' AND "
cQuery += " SED.ED_COND NOT  IN ('R', 'D') AND "
cQuery += RetSqlCond("SE7")
cQuery += " GROUP BY SED.ED_CODIGO, SE7.E7_ANO  "

cQuery := ChangeQuery(cQuery)

cMensagem := ""
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
DbGotop()
If !EOF() .AND. !BOF()
	cMensagem := STR0020 //"O reprocessamento n„o pode ser efetuado, pois o(s) seguinte(s) orÁamento(s) contÈm naturezas sem a condiÁ„o (Receita ou Despesa) :"
	While !(cAliasQry)->(Eof())
		cMensagem += CRLF + STR0018 + " " + (cAliasQry)->(E7_ANO) +  STR0019 +  (cAliasQry)->(ED_CODIGO) // Ano : +  + Natureza
		dbSelectArea(cAliasQry)
		dbSkip()
	EndDo
	cMensagem += CRLF +CRLF +  STR0021 //" "Para efetuar o processamento dos saldos orÁados, informe a condiÁ„o (Receita ou Despesa) para no cadastro das naturezas informadas nessa mensagem"
	Help(" ",1,"CARTNAT",,cMensagem,1,0)

Endif

dbSelectArea(cAliasQry)
dbCloseArea()
fErase(cAliasQry + OrdBagExt())
fErase(cAliasQry + GetDbExtension())



RestArea(aArea)
Return(Empty(cMensagem))

/*/{Protheus.doc}F800SPSEZ
Realiza Filtro na SEZ - Rateio por centro de Custo.
@author William Matos Gundim Junior
@since  06/03/2014
@version 12
/*/
Function F800SPSEZ(aPerguntes)
Local aArea		:= GetArea()
Local cQuery		:= ""
Local cAliasQry	:= "TRB800D"
Local lFinc24 	:= IsIncallStack("FINC024")
Default aPerguntes:= {}

dbSelectArea("SE1")
dbSetOrder(1)


cQuery := "SELECT EZ_NATUREZ, E1_VENCREA EZ_VENCREA, EZ_TIPO, E1_MOEDA MOEDA, EZ_IDENT IDENT, 'R' CARTEIRA, "
cQuery += "SUM(EZ_VALOR) NVALOR, SUM(E1_VLCRUZ * EZ_PERC) NVLCRUZ "
cQuery += "FROM " +RetSQLTab('SE1')

//SA1 - Filtra clientes pelo risco.
cQuery += "JOIN " + RetSQLTab('SA1')
cQuery += "  ON  SA1.A1_COD  = SE1.E1_CLIENTE AND "
cQuery += "      SA1.A1_LOJA = SE1.E1_LOJA    AND "
cQuery += "	   A1_RISCO >='" + aPerguntes[6]  + "' AND "
cQuery += "	   A1_RISCO <='" + aPerguntes[7] + "'"

//SEV
cQuery += "JOIN " + RetSQLTab('SEV')
cQuery += "  ON  SEV.EV_FILIAL  = SE1.E1_FILIAL AND "
cQuery += "      SEV.EV_PREFIXO = SE1.E1_PREFIXO AND "
cQuery += "      SEV.EV_NUM	  = SE1.E1_NUM AND "
cQuery += "      SEV.EV_PARCELA = SE1.E1_PARCELA AND "
cQuery += "      SEV.EV_TIPO	  = SE1.E1_TIPO AND "
cQuery += "      SEV.EV_CLIFOR  = SE1.E1_CLIENTE AND "
cQuery += "      SEV.EV_LOJA	  = SE1.E1_LOJA "

//SEZ
cQuery += "JOIN " + RetSQLTab('SEZ')
cQuery += "  ON  SEZ.EZ_FILIAL  = SEV.EV_FILIAL AND "
cQuery += "      SEZ.EZ_PREFIXO = SEV.EV_PREFIXO AND "
cQuery += "      SEZ.EZ_NUM	    = SEV.EV_NUM AND "
cQuery += "      SEZ.EZ_PARCELA = SEV.EV_PARCELA AND "
cQuery += "      SEZ.EZ_TIPO	    = SEV.EV_TIPO AND "
cQuery += "      SEZ.EZ_CLIFOR  = SEV.EV_CLIFOR AND "
cQuery += "      SEZ.EZ_LOJA	    = SEV.EV_LOJA AND "
cQuery += " 	  SEZ.EZ_NATUREZ = SEV.EV_NATUREZ "
If(!Empty(aPerguntes[1]), cQuery += " AND SEZ.EZ_CCUSTO IN (" + aPerguntes[1] + ")", Nil)

cQuery += " WHERE "
cQuery += 	"E1_VENCREA >='" + If(lFinc24,DTOS(aPerguntes[2])  ,DTOS(mv_par04))	+"' AND "
cQuery += 	"E1_VENCREA <='" + If(lFinc24,DTOS(aPerguntes[3]) ,DTOS(mv_par05))	+"' AND "
cQuery += 	"EZ_NATUREZ >='" + If(lFinc24,aPerguntes[4],mv_par06)		+"' AND "
cQuery += 	"EZ_NATUREZ <='" + If(lFinc24,aPerguntes[5],mv_par07)		+"' AND "
cQuery += 	"EV_IDENT	= EZ_IDENT AND "
cQuery += 	"EV_IDENT	= '1' AND "
cQuery += 	"EV_RECPAG	= 'R' AND "
cQuery += 	RetSqlCond("SEV,SE1")

cQuery += "GROUP BY EZ_NATUREZ, E1_VENCREA , EZ_TIPO, E1_MOEDA, EZ_IDENT"

cQuery += " UNION ALL "

cQuery += "SELECT EZ_NATUREZ, E2_VENCREA EZ_VENCREA, EZ_TIPO, E2_MOEDA, EZ_IDENT IDENT, 'P' CARTEIRA, "
cQuery += "SUM(EZ_VALOR) NVALOR, SUM(E2_VLCRUZ * EZ_PERC) NVLCRUZ "
cQuery += "FROM " +RetSQLTab('SE2')

cQuery += "JOIN " + RetSQLTab('SEV')
cQuery += "  ON  SEV.EV_FILIAL  = SE2.E2_FILIAL AND "
cQuery += "      SEV.EV_PREFIXO = SE2.E2_PREFIXO AND "
cQuery += "      SEV.EV_NUM	  = SE2.E2_NUM AND "
cQuery += "      SEV.EV_PARCELA = SE2.E2_PARCELA AND "
cQuery += "      SEV.EV_TIPO	  = SE2.E2_TIPO AND "
cQuery += "      SEV.EV_CLIFOR  = SE2.E2_FORNECE AND "
cQuery += "      SEV.EV_LOJA	  = SE2.E2_LOJA "

//SEZ
cQuery += "JOIN " + RetSQLTab('SEZ')
cQuery += "  ON  SEZ.EZ_FILIAL  = SEV.EV_FILIAL AND "
cQuery += "      SEZ.EZ_PREFIXO = SEV.EV_PREFIXO AND "
cQuery += "      SEZ.EZ_NUM	    = SEV.EV_NUM AND "
cQuery += "      SEZ.EZ_PARCELA = SEV.EV_PARCELA AND "
cQuery += "      SEZ.EZ_TIPO	    = SEV.EV_TIPO AND "
cQuery += "      SEZ.EZ_CLIFOR  = SEV.EV_CLIFOR AND "
cQuery += "      SEZ.EZ_LOJA	    = SEV.EV_LOJA AND "
cQuery += " 	  SEZ.EZ_NATUREZ = SEV.EV_NATUREZ "
If(!Empty(aPerguntes[1]), cQuery += " AND SEZ.EZ_CCUSTO IN (" + aPerguntes[1] + ")", Nil)

cQuery += "WHERE "
cQuery += 	"E2_VENCREA >='" + DTOS(aPerguntes[2]) +"' AND "
cQuery += 	"E2_VENCREA <='" + DTOS(aPerguntes[3])+"' AND "
cQuery += 	"EZ_NATUREZ >='" + aPerguntes[4]  +"' AND "
cQuery += 	"EZ_NATUREZ <='" + aPerguntes[5] +"' AND "
cQuery +=  "EV_IDENT = EZ_IDENT AND "
cQuery += 	"EV_IDENT	= '1' AND "
cQuery += 	"EV_RECPAG	= 'P' AND "
cQuery += 	RetSqlCond("SEV,SE2")

cQuery += "GROUP BY EZ_NATUREZ, E2_VENCREA, EZ_TIPO, E2_MOEDA, EZ_IDENT"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
TcSetField(cAliasQry, "E1_VENCREA" , "D")

dbSelectArea(cAliasQry)

DbGotop()
If !EOF() .AND. !BOF()
	While !(cAliasQry)->(Eof())

		FC24SldNat(cAliasQry, 'SEZ', (cAliasQry)->CARTEIRA, If((cAliasQry)->EZ_TIPO $ MVABATIM,"-","+"))

		dbSkip()
	EndDo
Endif

dbSelectArea(cAliasQry)
dbCloseArea()
fErase(cAliasQry + OrdBagExt())
fErase(cAliasQry + GetDbExtension())

dbSelectArea("SE1")

RestArea(aArea)
Return


/*/{Protheus.doc}F800SRSEZ
Realiza Filtro na SEZ - Rateio por centro de Custo.
@author William Matos Gundim Junior
@since  06/03/2014
@version 12
/*/
Function F800SRSEZ(aPerguntes)
Local aArea		:= GetArea()
Local cQuery		:= ""
Local cAliasQry	:= "TRB800D"
Default aPerguntes:= {}

dbSelectArea("SE1")
dbSetOrder(1)


cQuery := "SELECT EZ_NATUREZ, E1_VENCREA EZ_VENCREA, EZ_TIPO, E1_MOEDA MOEDA, EZ_IDENT IDENT, 'R' CARTEIRA, " + CRLF
cQuery += "SUM(EZ_VALOR) NVALOR, SUM(E1_VLCRUZ * EZ_PERC) NVLCRUZ " + CRLF
cQuery += "FROM " +RetSQLTab('SE1') + CRLF

//SA1 - Filtra clientes pelo risco.
cQuery += "JOIN " + RetSQLTab('SA1') + CRLF
cQuery += "  ON  SA1.A1_COD  = SE1.E1_CLIENTE AND " + CRLF
cQuery += "      SA1.A1_LOJA = SE1.E1_LOJA    AND " + CRLF
cQuery += "	   A1_RISCO >='" + aPerguntes[6]  + "' AND " + CRLF
cQuery += "	   A1_RISCO <='" + aPerguntes[7] + "'" + CRLF

//SEV
cQuery += "JOIN " + RetSQLTab('SEV') + CRLF
cQuery += "  ON  SEV.EV_FILIAL  = SE1.E1_FILIAL AND " + CRLF
cQuery += "      SEV.EV_PREFIXO = SE1.E1_PREFIXO AND " + CRLF
cQuery += "      SEV.EV_NUM	  = SE1.E1_NUM AND " + CRLF
cQuery += "      SEV.EV_PARCELA = SE1.E1_PARCELA AND " + CRLF
cQuery += "      SEV.EV_TIPO	  = SE1.E1_TIPO AND " + CRLF
cQuery += "      SEV.EV_CLIFOR  = SE1.E1_CLIENTE AND " + CRLF
cQuery += "      SEV.EV_LOJA	  = SE1.E1_LOJA " + CRLF

//SEZ
cQuery += "JOIN " + RetSQLTab('SEZ') + CRLF
cQuery += "  ON  SEZ.EZ_FILIAL  = SEV.EV_FILIAL AND " + CRLF
cQuery += "      SEZ.EZ_PREFIXO = SEV.EV_PREFIXO AND " + CRLF
cQuery += "      SEZ.EZ_NUM	    = SEV.EV_NUM AND " + CRLF
cQuery += "      SEZ.EZ_PARCELA = SEV.EV_PARCELA AND " + CRLF
cQuery += "      SEZ.EZ_TIPO	    = SEV.EV_TIPO AND " + CRLF
cQuery += "      SEZ.EZ_CLIFOR  = SEV.EV_CLIFOR AND " + CRLF
cQuery += "      SEZ.EZ_LOJA	    = SEV.EV_LOJA AND " + CRLF
cQuery += " 	  SEZ.EZ_NATUREZ = SEV.EV_NATUREZ " + CRLF
If(!Empty(aPerguntes[1]), cQuery += " AND SEZ.EZ_CCUSTO IN (" + aPerguntes[1] + ")" + CRLF, Nil)

cQuery += " WHERE "
cQuery += 	"E1_VENCREA >='" + DTOS(aPerguntes[2])+"' AND " + CRLF
cQuery += 	"E1_VENCREA <='" + DTOS(aPerguntes[3]) +"' AND " + CRLF
cQuery += 	"EZ_NATUREZ >='" + aPerguntes[4]		+"' AND " + CRLF
cQuery += 	"EZ_NATUREZ <='" + aPerguntes[5]		+"' AND " + CRLF
cQuery += 	"EV_IDENT	= EZ_IDENT AND "+ CRLF
cQuery += 	"EV_IDENT	= '2' AND " + CRLF
cQuery += 	"EV_RECPAG	= 'R' AND " + CRLF
cQuery += 	RetSqlCond("SEV,SE1") + CRLF

cQuery += "GROUP BY EZ_NATUREZ, E1_VENCREA, EZ_TIPO, E1_MOEDA, EZ_IDENT" + CRLF

cQuery += " UNION ALL " + CRLF

cQuery += "SELECT EZ_NATUREZ, E2_VENCREA EZ_VENCREA , EZ_TIPO, E2_MOEDA MOEDA, EZ_IDENT IDENT, 'P' CARTEIRA, " + CRLF
cQuery += "SUM(EZ_VALOR) NVALOR, SUM(E2_VLCRUZ * EZ_PERC) NVLCRUZ " + CRLF
cQuery += "FROM " +RetSQLTab('SE2') + CRLF

cQuery += "JOIN " + RetSQLTab('SEV') + CRLF
cQuery += "  ON  SEV.EV_FILIAL  = SE2.E2_FILIAL AND " + CRLF
cQuery += "      SEV.EV_PREFIXO = SE2.E2_PREFIXO AND " + CRLF
cQuery += "      SEV.EV_NUM	  = SE2.E2_NUM AND " + CRLF
cQuery += "      SEV.EV_PARCELA = SE2.E2_PARCELA AND " + CRLF
cQuery += "      SEV.EV_TIPO	  = SE2.E2_TIPO AND " + CRLF
cQuery += "      SEV.EV_CLIFOR  = SE2.E2_FORNECE AND " + CRLF
cQuery += "      SEV.EV_LOJA	  = SE2.E2_LOJA " + CRLF

//SEZ
cQuery += "JOIN " + RetSQLTab('SEZ') + CRLF
cQuery += "  ON  SEZ.EZ_FILIAL  = SEV.EV_FILIAL AND " + CRLF
cQuery += "      SEZ.EZ_PREFIXO = SEV.EV_PREFIXO AND " + CRLF
cQuery += "      SEZ.EZ_NUM	    = SEV.EV_NUM AND " + CRLF
cQuery += "      SEZ.EZ_PARCELA = SEV.EV_PARCELA AND " + CRLF
cQuery += "      SEZ.EZ_TIPO	    = SEV.EV_TIPO AND " + CRLF
cQuery += "      SEZ.EZ_CLIFOR  = SEV.EV_CLIFOR AND " + CRLF
cQuery += "      SEZ.EZ_LOJA	    = SEV.EV_LOJA AND " + CRLF
cQuery += " 	  SEZ.EZ_NATUREZ = SEV.EV_NATUREZ " + CRLF
If(!Empty(aPerguntes[1]), cQuery += " AND SEZ.EZ_CCUSTO IN (" + aPerguntes[1] + ")" + CRLF, Nil)

cQuery += "WHERE " + CRLF
cQuery += 	"E2_VENCREA >='" + DTOS(aPerguntes[2]) +"' AND " + CRLF
cQuery += 	"E2_VENCREA <='" + DTOS(aPerguntes[3])+"' AND " + CRLF
cQuery += 	"EZ_NATUREZ >='" + aPerguntes[4]	+"' AND " + CRLF
cQuery += 	"EZ_NATUREZ <='" + aPerguntes[5]	+"' AND " + CRLF
cQuery +=  "EV_IDENT = EZ_IDENT AND "+ CRLF
cQuery += 	"EV_IDENT	= '2' AND " + CRLF
cQuery += 	"EV_RECPAG	= 'P' AND " + CRLF
cQuery += 	RetSqlCond("SEV,SE2") + CRLF

cQuery += "GROUP BY EZ_NATUREZ, E2_VENCREA, EZ_TIPO, E2_MOEDA, EZ_IDENT" + CRLF

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
TcSetField(cAliasQry, "E1_VENCREA" , "D")

dbSelectArea(cAliasQry)

DbGotop()
If !EOF() .AND. !BOF()
	While !(cAliasQry)->(Eof())

		FC24SldNat(cAliasQry, 'SEZ', (cAliasQry)->CARTEIRA, If((cAliasQry)->EZ_TIPO $ MVABATIM,"-","+"))

		dbSkip()
	EndDo
Endif

dbSelectArea(cAliasQry)
dbCloseArea()
fErase(cAliasQry + OrdBagExt())
fErase(cAliasQry + GetDbExtension())

dbSelectArea("SE1")

RestArea(aArea)
Return

/*{Protheus.doc} GetTpShare 
 	Obtem o modo de compartilhamento de tabelas do dicion·rio. Faz uso da vari·vel Est·tica aLSTBMDAC
 @author norbertom
 @since 28/08/2015
 @version 1.0
 @param c_Alias, CARACTERE, Alias da tabela que se deseja consultar o modo de compartilhamento
 @param nMode, NUMERICO, Representa o nivel que se deseja conhecer: 1 - Empresa ; 2 - Unidade de NegÛcio ; 3 - Filial
 @return cRet, Caractere Contendo representando:  (E)xclusivo ou (C)ompartilhado
 @example
 	GetTpShare('SA1',3) --> 'E' ou 'C'
*/
Static Function GetTpShare(c_Alias,nMode)
Local cRet	:= ''
Local nPos	:= 0 

Default nMode := mcFIL 

If (nPos := AScan(aLSTBMDAC,{|E| E[1] == c_Alias})) == 0
	AAdd(aLSTBMDAC, {c_Alias,FWMODEACCESS(c_Alias,mcEMP),FWMODEACCESS(c_Alias,mcUNG),FWMODEACCESS(c_Alias,mcFIL)})
EndIf

nPos := AScan(aLSTBMDAC,{|E| E[1] == c_Alias})
If !Empty(nPos) .and. !Empty(nMode) 
	cRet := aLSTBMDAC[nPos][nMode+1]
EndIf

Return cRet

