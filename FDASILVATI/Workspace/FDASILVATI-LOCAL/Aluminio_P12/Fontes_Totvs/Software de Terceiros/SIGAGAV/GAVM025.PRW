#INCLUDE "GAVM025.CH"
#include "PROTHEUS.CH"
#include "APWIZARD.CH"                     

// Definições do array que contém os parâmetros de filtro da importação
#DEFINE _CLIENTEDE		1
#DEFINE _LOJADE			2
#DEFINE _CLIENTEATE		3
#DEFINE _LOJAATE		4
#DEFINE _CONTRATODE		5
#DEFINE _CONTRATOATE	6
#DEFINE _ASSUNTODE		7
#DEFINE _ASSUNTOATE		8
#DEFINE _TIMEKDE		9
#DEFINE _TIMEKATE		10
#DEFINE _TIPOAPON		11
#DEFINE _TRATAEXC		12
#DEFINE _DEFTXCONV		13

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM025   ºAutor  ³Alexandre B. Silva  º Data ³ 28/03/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa de revalorização de honorários/despesas           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM025

Local oWizard 	//Objeto Wizard
Local cText 	:= ""
Local lOk   	:= .F.      

Local oProcess
Local oPanel
Local oComboApo
Local oComboExc
Local aOpcCBox 	:= {STR0001,STR0002,STR0003} //"Honorários"###"Despesas"###"Ambos"
Local aOpcExc	:= {STR0026,STR0027} // "Versão"###"Atual"
Local cTipoApon := ""
Local cTrataExc := "" 
Local oComboTaxa
Local aOpcTaxa 	:= {STR0041,STR0042} // "Sim"###"Não"
Local cDefTxConv := ""

Local oDlgProc        
Local oMetGlob
Local nMetGlob := 0
Local oMetParc
Local nMetParc := 0

Local oGetTaxa 				// GetDados de taxas
Local aHeadTaxa	:= {}		// Array do cabeçalho da GetDados de taxas
Local aColsTaxa	:= {}			// Array para digitação das taxas
Local aTaxas	:= {0,0,0,0,0} // Array que contera copia do acols com as taxas de conversao

Local cPerg		:= "GVM25A    "

Local aParam	:= {}

Local bModo	:= { || If( cDefTxConv=='2', ;
								( oWizard:oNext:Disable(),oWizard:oFinish:Show() ), ;
								( oWizard:oNext:Enable(),oWizard:oFinish:Hide() )  )   }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado pelo             ³
//³ modulo SIGAGAV(65) ou pelo modulo SIGAFIN(06)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !AmIIn(65) .and. !AmIIn(06) 
// if !AmIIn(65)
	Return .F.
EndIf

Pergunte(cPerg,.F.)

aAdd(aParam,mv_par01) // Cliente de
aAdd(aParam,mv_par02) // Loja De
aAdd(aParam,mv_par03) // Cliente Ate
aAdd(aParam,mv_par04) // Loja Ate
aAdd(aParam,mv_par05) // Contrato De
aAdd(aParam,mv_par06) // Contrato Ate
aAdd(aParam,mv_par07) // Assunto De
aAdd(aParam,mv_par08) // Assunto Ate
aAdd(aParam,mv_par09) // Timekeeper De
aAdd(aParam,mv_par10) // Timekeeper Ate
aAdd(aParam,"") // Tipo de Apontamentos (1=Honorários,2=Despesas,3=Ambos)
aAdd(aParam,"") // Tratamento de Exceções (1=Versão,2=Atual)
aAdd(aParam,"") // Indica Taxa de conversao de moedas

cText := STR0004 + ; //"Esta rotina tem por objetivo revalorizar os apontamentos de honorários e/ou despesas em aberto, "
         STR0005 //"de acordo com os parâmetros informados pelo usuário."

DEFINE WIZARD oWizard 									;
				TITLE STR0006 ; //"Revalorização de Apontamentos"
				HEADER "SIGAGAV" ; //
				MESSAGE STR0008 ; //"Apresentação e Descritivo"
				TEXT  cText 							;
				PANEL 									;
				NEXT {|| .T.} 							;
				FINISH {|| .T.}                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 2                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard 	HEADER STR0009 ; //"Parâmetros para Revalorização"
						MESSAGE STR0010 ; //"Seleção de Dados"
						PANEL 	;
						BACK {|| .T.}	;
						NEXT {|| GVM025Vld(aParam)  } ;
						FINISH {|| lOk := .T., GVM025Vld(aParam) } ;
						EXEC {|| lOk := .F., Eval(bModo) }
                    
	oPanel := TScrollBox():New( oWizard:oMPanel[2], 0, 0, 1, 1,.T., .F., .F.)
	AlignObject( oWizard:oMPanel[2],{ oPanel},1,1,{100})

	@ 10,10 SAY STR0011 OF oPanel PIXEL  //"Cliente De:"
	@ 10,60 MSGET aParam[_CLIENTEDE] PICTURE PesqPict("SA1","A1_COD") VALID .T. OF oPanel F3 "SA1" PIXEL
	
	@ 25,10 SAY STR0012 OF oPanel PIXEL  //"Loja De:"
	@ 25,60 MSGET aParam[_LOJADE] PICTURE PesqPict("SA1","A1_LOJA") VALID .T. OF oPanel PIXEL

	@ 40,10 SAY STR0013 OF oPanel PIXEL  //"Cliente Até:"
	@ 40,60 MSGET aParam[_CLIENTEATE] PICTURE PesqPict("SA1","A1_COD") VALID !Empty(aParam[_CLIENTEATE]) OF oPanel F3 "SA1" PIXEL
			
	@ 55,10 SAY STR0014 OF oPanel PIXEL  //"Loja Até:"
	@ 55,60 MSGET aParam[_LOJAATE] PICTURE PesqPict("SA1","A1_LOJA") VALID !Empty(aParam[_LOJAATE]) OF oPanel PIXEL

	@ 70,10 SAY STR0015 OF oPanel PIXEL  //"Contrato De:"
	@ 70,60 MSGET aParam[_CONTRATODE] PICTURE PesqPict("FSC","FSC_CODIGO") VALID .T. OF oPanel F3 "FSC" PIXEL 
	
	@ 85,10 SAY STR0016 OF oPanel PIXEL  //"Contrato Até:"
	@ 85,60 MSGET aParam[_CONTRATOATE] PICTURE PesqPict("FSC","FSC_CODIGO") VALID !Empty(aParam[_CONTRATOATE]) OF oPanel F3 "FSC" PIXEL

	@ 100,10 SAY STR0029 OF oPanel PIXEL // "Assunto De: "
	@ 100,60 MSGET aParam[_ASSUNTODE] PICTURE PesqPict("FSB","FSB_CODIGO") VALID .T. OF oPanel F3 "FSB" PIXEL
	
	@ 115,10 SAY STR0030 OF oPanel PIXEL // "Assunto Até: "
	@ 115,60 MSGET aParam[_ASSUNTOATE] PICTURE PesqPict("FSB","FSB_CODIGO") VALID !Empty(aParam[_ASSUNTOATE]) OF oPanel F3 "FSB" PIXEL
	
	@ 130,10 SAY STR0031 OF oPanel PIXEL // "Timekeeper De: "
	@ 130,60 MSGET aParam[_TIMEKDE] PICTURE PesqPict("FSA","FSA_CODIGO") VALID .T. OF oPanel F3 "FSA" PIXEL

	@ 145,10 SAY STR0032 OF oPanel PIXEL // "Timekeeper Até: "
	@ 145,60 MSGET aParam[_TIMEKATE] PICTURE PesqPict("FSA","FSA_CODIGO") VALID !Empty(aParam[_TIMEKATE]) OF oPanel F3 "FSA" PIXEL

	@ 160,10 SAY STR0017 OF oPanel PIXEL  //"Tipo Apont.:"
	@ 160,60 MSCOMBOBOX oComboApo VAR aParam[_TIPOAPON] ITEMS aOpcCbox SIZE 125,40 Of oPanel PIXEL
	
	oComboApo:nAt := 1
	oComboApo:Refresh()
	cTipoApon := "1"

	oComboApo:bChange := { || cTipoApon := AllTrim(Str(oComboApo:nAt)) }

	@ 175,10 SAY STR0028 OF oPanel PIXEL  //"Aplica Exceções:"
	@ 175,60 MSCOMBOBOX oComboExc VAR aParam[_TRATAEXC] ITEMS aOpcExc SIZE 125,40 Of oPanel PIXEL
	
	oComboExc:nAt := 1
	oComboExc:Refresh()
	cTrataExc := "1"

	oComboExc:bChange := { || cTrataExc := AllTrim(Str(oComboExc:nAt)) }

	@ 190,10 SAY STR0038 ;// "Se desejar revalorizar os apontamentos em outra moeda com uma taxa diferenciada," ;
			SIZE 240,10 OF oPanel PIXEL
	@ 200,10 SAY STR0039 ;
			SIZE 240,10 OF oPanel PIXEL

	@ 215,10 SAY STR0040 OF oPanel PIXEL // "Define Tx. Moedas?"
	@ 215,60 MSCOMBOBOX oComboTaxa VAR aParam[_DEFTXCONV] ITEMS aOpcTaxa SIZE 125,40 Of oPanel PIXEL

	oComboTaxa:nAt := 1
	oComboTaxa:Refresh()
	cDefTxConv := "1"
			
	oComboTaxa:bChange := { || cDefTxConv := AllTrim(Str(oComboTaxa:nAt)), Eval(bModo) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 3                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard 	HEADER STR0009 ; //"Parâmetros para Revalorização"
						MESSAGE STR0043 ;
						PANEL                                                      			;
						BACK {|| .T.}			;
						NEXT {|| .T.  }                                            			;
						FINISH {|| lOk := .T., aEval(oGetTaxa:aCols,{ | _aCol,_nLin | aTaxas[_nLin] := _aCol[2] } ), .T.} 	;
						EXEC {|| lOk := .F. }

	oPanel := oWizard:oMPanel[3]

	aadd( aHeadTaxa, { STR0044, ; // "Moeda"
								"cMoeda", ; // Nome de variável de memória
								"@!", ; // Picture
								20 , ; // Tamanho
								0 , ; // Decimais
								"", ; // Valid
								"", ; // ???
								"C", ;// Tipo (Data);
								"", ; // F3
								"L", ; // Alinhamento
								"", ; // ???
								"", ; // ???
								"", ; // ???
								"V" } )// Visualizar
			
	aadd( aHeadTaxa, { STR0045, ; // "Taxa de Conversão"
								"nTxConv", ; // Nome de variável de memória
								"@E 999,999.9999", ; // Picture
								9 , ; // Tamanho
								2 , ; // Decimais
								"", ; // Valid
								"", ; // Usado/Alterar/visualizar
								"N", ; // tipo (numérico)
								"", ; // F3
								"" } ) // Alinhamento
								
	aColsTaxa := { { GetNewPar("MV_MOEDA1"), 0.00,.F. },;
						{ GetNewPar("MV_MOEDA2"), 0.00,.F. },;
						{ GetNewPar("MV_MOEDA3"), 0.00,.F. },;
						{ GetNewPar("MV_MOEDA4"), 0.00,.F. },;
						{ GetNewPar("MV_MOEDA5"), 0.00,.F. } }
						
	oGetTaxa := MsNewGetDados():New(1,2,3,200,GD_UPDATE,,,"",,,5,,,,oPanel,aHeadTaxa,aColsTaxa)

	AlignObject(oPanel,{oGetTaxa:oBrowse},1,1,{100})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa Wizard do sistema.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE WIZARD oWizard CENTERED VALID {|| .T. }

If lOk

    SX1->(DbSeek(cPerg+"01"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_CLIENTEDE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"02"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_LOJADE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"03"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_CLIENTEATE]
	SX1->(MsUnlock())
	
	SX1->(DbSeek(cPerg+"04"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_LOJAATE]
	SX1->(MsUnlock())	

	SX1->(DbSeek(cPerg+"05"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_CONTRATODE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"06"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_CONTRATOATE]
	SX1->(MsUnlock())
	
	SX1->(DbSeek(cPerg+"07"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_ASSUNTODE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"08"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_ASSUNTOATE]
	SX1->(MsUnlock())
	
	SX1->(DbSeek(cPerg+"09"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_TIMEKDE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"10"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := aParam[_TIMEKATE]
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"11"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := cTipoApon
	SX1->(MsUnlock())

	SX1->(DbSeek(cPerg+"12"))
	SX1->(RecLock("SX1",.F.))
	SX1->X1_CNT01 := cTrataExc
	SX1->(MsUnlock())

	DEFINE MSDIALOG oDlgProc TITLE STR0018 ;  //"Acompanhamento da Revalorização"
		FROM 000, 000 TO 400, 600 of oMainWnd PIXEL
	
	@ 035, 006 MSPANEL oPanel OF oDlgProc SIZE 290, 135 RAISED

	@ 25, 30 SAY STR0019 OF oPanel SIZE 140, 8 PIXEL     //"Andamento Global"
	@ 40, 30 METER oMetGlob VAR nMetGlob ;
								TOTAL 100 ;
								SIZE 224,10 OF oPanel PIXEL UPDATE DESIGN ;
								BARCOLOR CLR_BLACK,CLR_WHITE ;
								COLOR CLR_WHITE,CLR_BLACK
	
	@ 65, 30 SAY STR0020 OF oPanel SIZE 140, 8 PIXEL   //"Andamento Parcial"
	@ 80, 30 METER oMetParc VAR nMetParc ;
								TOTAL 100000 ;
								SIZE 224,10 OF oPanel PIXEL UPDATE DESIGN ;
								BARCOLOR CLR_BLACK,CLR_WHITE ;
								COLOR CLR_WHITE,CLR_BLACK ;
							 	NOPERCENTAGE 

	ACTIVATE MSDIALOG oDlgProc ON INIT GVM025Rev(oDlgProc,aParam,cTipoApon,cTrataExc,oMetGlob,oMetParc,aTaxas) CENTERED
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM025Vld ºAutor  ³Alexandre B. Silva  º Data ³ 28/03/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação dos parametros para revalorização de apontamentosº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM025                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM025Vld(aParam)

Local lRet		:= .T.
Local cMensagem	:= ""

Do Case

	Case Empty(aParam[_CLIENTEATE])
	
		cMensagem := STR0021 //"O Cliente final deve ser informado."

	Case aParam[_CLIENTEDE] > aParam[_CLIENTEATE]
	
		cMensagem := STR0022 //"O Cliente final deve ser igual ou superior ao Cliente inicial."
				
	Case Empty(aParam[_CONTRATOATE])

		cMensagem := STR0023 //"O código final do Contrato deve ser informado."

	Case aParam[_CONTRATODE] > aParam[_CONTRATOATE]

		cMensagem := STR0024 //"O código final do Contrato deve ser igual ou superior ao código inicial."
		
	Case Empty(aParam[_ASSUNTOATE])

		cMensagem := STR0033 // "O código final do Assunto deve ser informado."

	Case aParam[_ASSUNTODE] > aParam[_ASSUNTOATE]

		cMensagem := STR0034 // "O código final do Assunto deve ser igual ou superior ao código inicial."
		
	Case Empty(aParam[_TIMEKATE])

		cMensagem := STR0035 // "O código final do Timekeeper deve ser informado."

	Case aParam[_TIMEKDE] > aParam[_TIMEKATE]

		cMensagem := STR0036 // "O código final do Timekeeper deve ser igual ou superior ao código inicial."

EndCase

If !Empty(cMensagem)

	MsgInfo(cMensagem)
	lRet := .F.
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM025Rev ºAutor  ³Alexandre B. Silva  º Data ³ 28/03/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação dos parametros para revalorização de apontamentosº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM025                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM025Rev(oDlgProc,aParam,cTipoApon,cTrataExc,oMetGlob,oMetParc,aTaxas)

Local cQueryFSC	 := ""
Local cQuery	 := ""
Local nCntQry	 := 0
Local aValor	 := {}

Local aArea := GetArea()

// Verifica áreas de trabalho que serão utilizadas
If Select("TRBAPO") > 0

	TRBAPO->(DbCloseArea())
	
EndIf

// Query de seleção dos contratos

cQueryFSC := "Select FSC_CODIGO "
cQueryFSC += "  From " + RetSqlName("FSC") + " "
cQueryFSC += " Where FSC_FILIAL = '" + xFilial("FSC") + "' "
cQueryFSC += "   And FSC_CODIGO Between '" + aParam[_CONTRATODE] + "' and '" + aParam[_CONTRATOATE]+ "' "
cQueryFSC += "   And FSC_CODCLI Between '" + aParam[_CLIENTEDE] + "' and '" + aParam[_CLIENTEATE] + "' "
cQueryFSC += "   And FSC_LOJA Between '" + aParam[_LOJADE] + "' and '" + aParam[_LOJAATE] + "' "
cQueryFSC += "   And FSC_SEQ = ' ' "
cQueryFSC += "   And D_E_L_E_T_ = ' '"

If cTipoApon $ "1|3" // Honorários ou ambos

	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName("FSL") + " "
	cQuery += " Where FSL_FILIAL = '" + xFilial("FSL") + "' "
	cQuery += "   And FSL_IDPFAT = ' ' "
	cQuery += "   And D_E_L_E_T_ = ' ' "
	cQuery += "   And FSL_ASSUNT Between '" + aParam[_ASSUNTODE] + "' And '" + aParam[_ASSUNTOATE] + "' "
	cQuery += "   And FSL_TIMEK Between '" + aParam[_TIMEKDE] + "' And '" + aParam[_TIMEKATE] + "' "
	cQuery += "   And FSL_CONTRA In (" + cQueryFSC + ") "
	
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBAPO",.F.,.T.)
	
	oMetGlob:Set(If(cTipoApon == "1",50,25))
	oMetGlob:Refresh()

	COUNT TO nCntQry
	
	oMetParc:SetTotal(nCntQry)
	oMetParc:Refresh()
	nCntQry := 0
	
	TRBAPO->(DbGoTop())
	
	Begin Transaction

		While !TRBAPO->(Eof())
		
			oMetParc:Set(++nCntQry)
			oMetParc:Refresh()
			
			FSL->(DbGoTo(TRBAPO->NUMREC))
			
			FSB->(DbGoTo(GavRecAssu(FSL->FSL_ASSUNT,FSL->FSL_DATA)[1]))
	
			FSA->(DbOrderNickName("FSA_CODIGO"))
			FSA->(DbSeek(xFilial("FSA")+FSL->FSL_TIMEK))
	
			aValor := GavCTabHon(FSL->FSL_ASSUNT, If(cTrataExc=="1",FSL->FSL_DATA,dDataBase), FSL->FSL_TIMEK, ;
										FSA->FSA_LOCAL, FSL->FSL_AREAPR, FSA->FSA_CLASSE,aTaxas, FSL->FSL_DATA)

			FSL->(RecLock("FSL",.F.))

			FSL->FSL_VLRUNI := aValor[1]
			FSL->FSL_VLUREA := aValor[3]
			FSL->FSL_MOEDA  := aValor[4]
			FSL->FSL_DTREVA := If(cTrataExc=="1",FSL->FSL_DATA,dDataBase)
										
			FSL->(MsUnlock())
				
			TRBAPO->(DbSkip())
			
		EndDo
		
	End Transaction
	
	TRBAPO->(DbCloseArea())
	
	If cTipoApon == "3"
	
		oMetGlob:Set(50)
		oMetGlob:Refresh()
		
	EndIf

EndIf

If cTipoApon $ "2|3" // Despesas ou ambos

	FTJ->(DbOrderNickName("FTJ_CODIGO"))

	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName("FSI") + " FSI "
	cQuery += " Where FSI_FILIAL = '" + xFilial("FSI") + "' "
	cQuery += "   And FSI_IDPFAT = ' ' "
	cQuery += "   And FSI_SALDO > 0 "
	cQuery += "   And FSI_ASSUNT Between '" + aParam[_ASSUNTODE] + "' And '" + aParam[_ASSUNTOATE] + "' "
	cQuery += "   And FSI_TIMEK Between '" + aParam[_TIMEKDE] + "' And '" + aParam[_TIMEKATE] + "' "
	cQuery += "   And D_E_L_E_T_ = ' ' "
	cQuery += "   And Not Exists ( Select FS8_IDPAI "
	cQuery += "                      From " + RetSqlName("FS8") + " "
	cQuery += "                     Where FS8_FILIAL = '" + xFilial("FS8") + "' "
	cQuery += "                       And FS8_ALIAS = 'FSI' "
	cQuery += "                       And FS8_IDPAI = FSI.FSI_MSIDEN "
	cQuery += "                       And D_E_L_E_T_ = ' ') "
	cQuery += "   And FSI_CONTRA In (" + cQueryFSC + ") "
	
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBAPO",.F.,.T.)
	
	oMetGlob:Set(If(cTipoApon == "2",50,75))
	oMetGlob:Refresh()

	COUNT TO nCntQry
	
	oMetParc:SetTotal(nCntQry)
	oMetParc:Refresh()
	nCntQry := 0
	
	TRBAPO->(DbGoTop())
	
	Begin Transaction

		While !TRBAPO->(Eof())
		
			oMetParc:Set(++nCntQry)
			oMetParc:Refresh()
			
			FSI->(DbGoTo(TRBAPO->NUMREC))
			
			FTJ->(DbSeek(xFilial("FTJ")+FSI->FSI_CODDOC))
											
			aValor	:= GavVluDesp(FSI->FSI_ASSUNT,FSI->FSI_TIPOD,;
											FSI->FSI_VLRORI,If(cTrataExc=="1",FSI->FSI_DATA,dDataBase),;
											FSI->FSI_CONTRA,FTJ->FTJ_MOEDA,aTaxas,FTJ->FTJ_TIPDOC)
	
			FSI->(RecLock("FSI",.F.))
	
			FSI->FSI_QUANT	 := aValor[1]
			FSI->FSI_SALDO	 := FSI->FSI_QUANT
			FSI->FSI_VLRUNI  := aValor[2]
			FSI->FSI_VLUREA  := aValor[3]
			FSI->FSI_MOEDA   := aValor[4]
									
			FSI->(MsUnlock())
			
			TRBAPO->(DbSkip())
			
		EndDo
		
	End Transaction
	
	TRBAPO->(DbCloseArea())
	
EndIf

RestArea(aArea)

oMetGlob:Set(100)
oMetGlob:Refresh()

MsgInfo(STR0025 + CRLF + ; //"A operação foi finalizada."
			Transform(nCntQry,"@E 999,999") + ;
			STR0037)  // " Apontamento(s) Revalorizado(s)."

// Fecha dialog de acompanhamento de importação
oDlgProc:End()

Return Nil
