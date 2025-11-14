#Include "PLSR950.ch"
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSR950  ³ Autor ³ Luzio Tavares         ³ Data ³ 17/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do anexo II-A e Anexo II-B da RDC 28 da ANS        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSR950()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±a±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR950()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   nOpca 		:= 0
Local   i
Local   aSays 		:= {}, aButtons := {}
Local 	nI			:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aVetTam     := PLS950Ext()
Private cCadastro 	:= STR0001 //"Geracao do Anexo II-A e Anexo II-B para entrega do RDC 28 a ANS"
Private cPerg       := "PLSR950   "
Private aProcBR8	:= {}
Private aProcBA1    := {}
Private aProcBI3    := {}
Private aProcRDCE   := {}
Private aProcRDCV   := {}
Private aProcRDCR   := {} //Grava as Receitas
Private aCriticas   := {}
Private aUsuIdade   := {}
Private aUsuSip		:= {}
Private aFxEtaria	:= {}
Private aNTRPExpR   := {}
Private aCodItem    := {}        //array de retorno com os Itens escolhidos
Private aCodLanc    := {}        //array de retorno com os Lancamentos de Faturamentos escolhidos
Private aNat		:= {}
Private aNTRP       := {}
Private cEmpIntS	:= ""
Private nIndiceE    := 0
Private nPosRdc     := 0
Private nCodaNTRP   := 0
Private cNatCons	:= ""
Private cNatExG1	:= ""
Private cNatExG2	:= ""
Private cNatTer1	:= ""
Private cNatTer2	:= ""
Private cNatOuPr	:= ""
Private cNatInte	:= ""
Private cNatDDes	:= ""
Private cFase		:= GetNewPar("MV_PLFSSIP","4")
Private cSituac		:= GetNewPar("MV_PLSTSIP","1")
Private cSegInt     := Space(07)
Private cCodItem    := ""
Private cCodPad     := ""
Private	nMaiorCar   := 0
//Private	cAbrang     := ""

Private hHorIni := time()

cFase 	:= "'"+StrTran(cFase,",","','")+"'"
cSituac := "'"+StrTran(cSituac,",","','")+"'"

BD5->(DBSetOrder(1)) // Cabecalho de Guia Ambulatorial
BE4->(DBSetOrder(1)) // Cabecalho de Guia de Internacao
BAQ->(DBSetOrder(1)) // Especialidades Medicas
BG9->(DBSetOrder(1)) // Grupo / Empresa
BT5->(DBSetOrder(1)) // Grupo / Empresa X Contratos
BQC->(DBSetOrder(1)) // Sub Contratos

//MONTA ARRAY COM AS FAIXAS ETARIAS
aadd(aProcRDCE,{0 ,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{19,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{24,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{29,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{34,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{39,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{44,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{49,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{54,0,0,0,0,0,0,0,0})
aadd(aProcRDCE,{59,0,0,0,0,0,0,0,0})

aadd(aProcRDCV,{0 ,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{19,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{24,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{29,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{34,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{39,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{44,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{54,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
aadd(aProcRDCV,{59,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})

//ARRAY COM OS VALORES REFENTES A RECEITA
aadd(aProcRDCR,{0 ,0})
aadd(aProcRDCR,{19,0})
aadd(aProcRDCR,{24,0})
aadd(aProcRDCR,{29,0})
aadd(aProcRDCR,{34,0})
aadd(aProcRDCR,{39,0})
aadd(aProcRDCR,{44,0})
aadd(aProcRDCR,{49,0})
aadd(aProcRDCR,{54,0})
aadd(aProcRDCR,{59,0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1() //nova pergunta...

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002) //"Efetua a geracao do Anexo II-A e Anexo II-B da RDC 28 para entrega a ANS,"
AADD(aSays,STR0003) //"baseado nas definicoes da tabela de Naturezas de Saude."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa geracao do arquivo RDC 28                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Parametros:																 ³
	//³                										                     ³
	//³ mv_par01 // Data Inicio                                                  ³
	//³ mv_par02 // Data Fim                                                     ³
	//³ mv_par03 // Grupo Gerencial                                              ³
	//³ mv_par04 // Codigo da Operadora                                          ³
	//³ mv_par05 // Grupo Empresa Inicial                                        ³
	//³ mv_par06 // Grupo Empresa Final                                          ³
	//³ mv_par07 // Matricula Inicial                                            ³
	//³ mv_par08 // Matricula Final                                              ³
	//³ mv_par09 // Reprocessamento                                              ³
	//³ mv_par10 // Tipo de Plano                                                ³
	//³ mv_par11 // Grupo de Beneficiario                                        ³
	//³ mv_par12 // Calcula Valores			                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.F.)
	dDatIni  := mv_par01
	dDatFim  := mv_par02
	cGrupo   := mv_par03
	cOper    := mv_par04
	cEmpIni  := mv_par05
	cEmpFim  := mv_par06
	cProIni  := mv_par07
	cProFim  := mv_par08
	cNatCons := mv_par09   //"Consultas Medicas   "
	cNatExG1 := mv_par10   //"Exames Compl-grupo 1"
	cNatExG2 := mv_par11   //"Exames Compl-grupo 2"
	cNatTer1 := mv_par12   //"Terapias -grupo 1   "
	cNatTer2 := mv_par13   //"Terapias (grupo 2)  "
	cNatOuPr := mv_par14   //"Outros Proc. Amb.   "
	cNatInte := mv_par15   //"Internações         "
	cNatDDes := mv_par16   //"Demais Desp. Assist."
	cOriRec  := mv_par17   //"Receita Recebida ou Emitida"
	nLogDad  := 2    //mv_par25
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se conseguiu montar o vetor aNTRP                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cGrupo)
		ApMsgAlert(STR0018) //"Nao existe estrutura SIP cadastrada. Verifique."
		Return
	Endif
	
	cAnoIni  := strzero(year(dDatIni),4)
	cMesIni  := strzero(month(dDatIni),2)
	cAnoFim  := strzero(year(dDatFim),4)
	cMesFim  := strzero(month(dDatFim),2)
	cAnoMes  := cAnoFim + cMesFim
	nDiasPer := dDatFim - dDatIni
	
	aadd(aNat,{cNatCons,"cNatCons"})
	aadd(aNat,{cNatExG1,"cNatExG1"})
	aadd(aNat,{cNatExG2,"cNatExG2"})
	aadd(aNat,{cNatTer1,"cNatTer1"})
	aadd(aNat,{cNatTer2,"cNatTer2"})
	aadd(aNat,{cNatOuPr,"cNatOuPr"})
	aadd(aNat,{cNatInte,"cNatInte"})
	aadd(aNat,{cNatDDes,"cNatDDes"})
	
	If Len(aCodItem) > 0
		For i = 1 to Len(aCodItem)
			//MONTA ARRAY COM AS FAIXAS ETARIAS SEPARADAS POR CODIGO aSUPERIOR DA NATUREZA DE SAUDE
			aadd(aFxEtaria,{aCodItem[i,1],{ 0, 18,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{19, 23,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{24, 28,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{29, 33,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{34, 38,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{39, 43,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{44, 48,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{49, 53,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{54, 59,0,0,0,0,0,0,0,0}})
			aadd(aFxEtaria,{aCodItem[i,1],{59,999,0,0,0,0,0,0,0,0}})
		Next
	Else
		For i = 1 to Len(aNat)
			
			cWhere := " BF0_GRUGEN = '" + cGrupo + "' AND "
			cWhere += " BF0_CODIGO = '" + aNat[i,1] + "' "
			cWhere := "%" + cWhere + "%"
			
			BeginSql Alias "BF0QRY"
				SELECT BF0_DESCRI
				FROM %table:BF0% BF0
				WHERE BF0.BF0_FILIAL = %xfilial:BF0%
				AND BF0.%NotDel%
				AND %Exp:cWhere%
			EndSql
			
			aadd(aFxEtaria,{aNat[i,1],{{ 0, 18,0,0,0,0,0,0,0,0},;
			{19, 23,0,0,0,0,0,0,0,0},;
			{24, 28,0,0,0,0,0,0,0,0},;
			{29, 33,0,0,0,0,0,0,0,0},;
			{34, 38,0,0,0,0,0,0,0,0},;
			{39, 43,0,0,0,0,0,0,0,0},;
			{44, 48,0,0,0,0,0,0,0,0},;
			{49, 53,0,0,0,0,0,0,0,0},;
			{54, 59,0,0,0,0,0,0,0,0},;
			{59,999,0,0,0,0,0,0,0,0}},BF0QRY->BF0_DESCRI})
			BF0QRY->(DbCloseArea())
		Next
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Prepara vetor aNTRP com estrutura dos Itens das Tabelas Dinamica de Eventos³
	//³ de acordo com a classificacao da Natureza de Saude do SIP                  ³
	//³ Monta vetor conforme Grupo Gerencial selecionado e calcula suas Carencias  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msAguarde( {|| PLS950Prep() }, STR0004,"", .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se conseguiu montar o vetor aNTRP                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  len(aNTRP) == 0    //< 2
		ApMsgAlert(STR0005) //"Nao existe Natureza de Saude cadastrada. Verifique."
		Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa geracao do resumo do SIP                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Proc2BarGauge( { || PLS950PROC()},"Gerando anexos da NTRP - RDC 28 - Periodo de Analise: "+cMesIni + "/" + cAnoIni+" a "+ cMesFim + "/" + cAnoFim,"Processando...","")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a Nota Tecnica com base no resultado do processamento            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pls950Rel()   //Imprime o resultado
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de tempo de processamento                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMsg := STR0008 + chr(13) //"Geracao do resumo do RDC 28 concluido."
	cMsg += chr(13)
	cMsg += STR0009 + hHorIni + STR0010 + time() //"     Inicio: "###"     Fim: "
	msgalert(cMsg,STR0011) //"Fim do processamento"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950PREP³ Autor ³ Luzio Tavares         ³ Data ³ 17/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os procedimentos e suas carencias                  ³±±
±±³Descri‡…o ³ Prepara ambiente para processar NTRP                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS950PREP()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLS950PREP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTipo	   := ""
Local cUniCar  := ""
Local nCarenc  := 0
Local nTmpCar  := 0
Local nPosTam  := 0
Local nPos	   := 0
Local aRetCar  := {}
Local i
Local nPosSup := 0
Local nDiasCar := 0
Local lNTRP    := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena arquivos		                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
BR8->(DbSetOrder(1))
BSB->(DbSetOrder(1))
BQU->(DbSetOrder(1))
BG1->(DbSetOrder(1))
BG3->(DbSetOrder(1))
BR4->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BSB - Grupo Gerencial                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSB->(msSeek(xFilial("BSB")+cGrupo))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem de processamento                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
msProcTxt(STR0014) //"Carregando estrutura da Natureza de Saude conforme ANS ..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta vetor com estrutura do Natureza Saude para processamento da NTRP   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aNTRP := {}

BF0->(DbSetOrder(1)) 	// Naturezas de Saude - cabecalho
BF0->(MsSeek(xFilial("BF0")+cGrupo))

i := 0
While ! BF0->(Eof()) .and. BF0->BF0_FILIAL == xFilial("BF0") .and. BF0->BF0_GRUGEN == cGrupo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva posicao do codigo superior para agilizar atualizacao de qtd/vlr    ³
	//³ nos codigos superiores nas demais rotinas do programa                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosSup  := 0
	nDiasCar := 0
	lNTRP    := .F.
	
	If len(aNTRP) > 0
		nPosSup := aScan(aNTRP,{|x| x[2] == BF0->BF0_CODSUP})
	EndIf
	nDiasCar := Val(BF0->BF0_DIACAR) 
	
	If nDiasCar > nMaiorCar
		nMaiorCar := 0
	EndIf
	
	If BF0->(FieldPos("BF0_APNTRP")) > 0
		lNTRP := Iif(BF0->BF0_APNTRP == '1',.T.,.F.)
	Else
		ApMsgAlert("É necessario indicar quais itens da Natureza Saude devera ser apresentada no relatorio. Verifique.") //"É necessario indicar quais itens da Natureza Saude devera ser apresentada no relatorio. Verifique."
		Return
	EndIf
	                                                                                                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msProcTxt(STR0015 + BF0->BF0_CODIGO) //"Carregando estrutura: "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca procedimentos deste subgrupo                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BF0->BF0_NIVEL != "3"
		i++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona Grupo/SubGrupo ao vetor                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aadd(aNTRP,{BF0->BF0_CODSUP,;   //01 iCodSup   := 1
		BF0->BF0_CODIGO,;   //02 iCodigo   := 2
		BF0->BF0_DESCRI,;   //03 iDescri   := 3
		BF0->BF0_NIVEL,;    //04 iNivel    := 4
		BF0->BF0_TIPGUI,;   //05 iTipGui   := 5
		"",;                //06 iCodPsa   := 6
		0,;                 //07 iQtdCar   := 7
		"",;                //08 iUniCar   := 8
		0,;                 //09 iDiasExp  := 9
		nDiasCar,;          //10 iDiasCar  := 10
		0,;                 //11 iQtdBen   := 11
		0,;                 //12 iExpostos := 12
		0,;                 //13 iEventos  := 13
		0,;                 //14 iCusto    := 14
		0,;                 //15 iRecupe   := 15
		.F.,;               //16 iProc     := 16
		i,;                 //17 iSeq      := 17
		nPosSup,;           //18 iProxSup  := 18
		"",;                //19 iCodPad   := 19
		BF0->BF0_REGATE,;   //20 iRegAte   := 20
		lNTRP})             //21           := 21  //É agrupador dos itens de despesasa
	Else
		BFA->(DbSetOrder(1)) 	   // Detalhes/Classificacao Saude (Detalhe)
		If !BFA->(MsSeek(xFilial("BFA")+BF0->(BF0_GRUGEN+BF0_CODIGO)))
			If BF0->BF0_IMPRIM == "1"  //1=Sim;0=Nao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adiciona Item ao vetor  			                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				i++
				
				aadd(aNTRP,{BF0->BF0_CODSUP,;   //01
				BF0->BF0_CODIGO,;   //02
				BF0->BF0_DESCRI,;   //03
				"0",;               //04
				BF0->BF0_TIPGUI,;   //05
				"",;                //06
				0,;                 //07
				"",;                //08
				0,;                 //09
				nDiasCar,;          //10
				0,;                 //11
				0,;                 //12
				0,;                 //13
				0,;                 //14
				0,;                 //15
				.F.,;               //16
				i,;                 //17
				nPosSup,;           //18
				"",;                //19
				BF0->BF0_REGATE,;   //20 iRegAte   := 20
				lNTRP})             //21           := 21  //É agrupador dos itens de despesasa
			Endif
		Else
			While ! BFA->(Eof()) .and. BFA->BFA_FILIAL == xFilial("BFA") ;
				.and. BFA->BFA_GRUGEN == BF0->BF0_GRUGEN ;
				.and. BFA->BFA_CODIGO == BF0->BF0_CODIGO
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Mensagem de processamento                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				msProcTxt("Carregando estrutura: " + BF0->BF0_CODIGO + " / " + BFA->BFA_CODPSA)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Salta registros: Codigo da Tabela Padrao vazio ou                     ³
				//³                  registro nao ativo                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(BFA->BFA_CODPSA) .or. BFA->BFA_ATIVO <> "1"
					BFA->(DbSkip())
					Loop
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa BR8 - Tabela Padrao                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !BR8->(MsSeek(xFilial("BR8")+BFA->(BFA_CODPAD+BFA_CODPSA)))
					BFA->(DbSkip())
					Loop
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica posicao no vetor cfe tipo de tabela...                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosTam := aScan(aVetTam,{|u| u[1] == BR8->BR8_CODPAD})
				
				If nPosTam == 0
					BFA->(DbSkip())
					Loop
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se for item grava, senao procura item em BR8                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->BR8_NIVEL == aVetTam[nPosTam][2]
					
					nPosSip := aScan(aNTRP,{|x| x[2] == BF0->BF0_CODIGO .and. x[6] == BR8->BR8_CODPSA})
					If nPosSip == 0
						i++
						
						aRetCar := PLSCalCar()   //Verifica qual a carencia para o procedimento na tabela padrao e no grupo de cobertura
						
						nTmpCar := aRetCar[1]
						cUniCar := aRetCar[2]
						
						If cUniCar $ "2,3,4" // Dias,Meses,Anos
							nTmpCar := PLSCarDias(nTmpCar,cUniCar) //Transforma em dias
						Else
							nTmpCar := 0
						Endif
						
						// nao existe parametrizacao de carencia para o procedimento
						// Obedece a carencia do grupo de natureza de saude
						If nTmpCar == 0 .and. nTmpCar < nDiasCar
							nTmpCar := nDiasCar
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Salva posicao do codigo superior para agilizar atualizacao de qtd/vlr    ³
						//³ nos codigos superiores nas demais rotinas do programa                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPosSup := 0
						
						If len(aNTRP) > 0
							nPosSup := aScan(aNTRP,{|x| x[2] == BF0->BF0_CODSUP})
						EndIf
						
						aadd(aNTRP,{BF0->BF0_CODSUP,;   //01
						BF0->BF0_CODIGO,;   //02
						BF0->BF0_DESCRI,;   //03
						"9",;               //04
						BF0->BF0_TIPGUI,;   //05
						BR8->BR8_CODPSA,;   //06
						nTmpCar,;           //07
						"2",;               //08
						0,;                 //09
						nTmpCar,;           //10
						0,;                 //11
						0,;                 //12
						0,;                 //13
						0,;                 //14
						0,;                 //15
						.F.,;               //16
						i,;                 //17
						nPosSup,;           //18
						BR8->BR8_CODPAD,;   //19
						BF0->BF0_REGATE,;   //20 iRegAte   := 20
						lNTRP})             //21           := 21  //É agrupador dos itens de despesasa
						If nTmpCar > nMaiorCar
							nMaiorCar := 0
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acumula valores nos niveis superiores...                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosSup > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica se carencia do procedimento atual eh maior que    ³
							//³ a carencia do nivel superior                               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If  aNTRP[nPosSup,10] <  nTmpCar
								aNTRP[nPosSup,10] := nTmpCar
							Endif
						EndIf
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Procura a maior carencia para este grupo/sub-grupo					  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos    := aVetTam[nPosTam][3][ val(BR8->BR8_NIVEL) ]
					nCarenc := 0
					
					While ! BR8->(Eof()) .and. BR8->BR8_FILIAL == xFilial("BR8") ;
						.and. BR8->BR8_CODPAD == BFA->BFA_CODPAD ;
						.and. Left(BR8->BR8_CODPSA,nPos) = Left(BFA->BFA_CODPSA,nPos)
						
						msProcTxt("Carregando estrutura: " + BF0->BF0_CODIGO + " / " + BR8->BR8_CODPSA)
						
						aRetCar := PLSCalCar()
						
						nTmpCar := aRetCar[1]
						cUniCar := aRetCar[2]
						
						If cUniCar $ "2,3,4" // Dias,Meses,Anos
							nTmpCar := PLSCarDias(nTmpCar,cUniCar) // Transforma em dias
						Else
							nTmpCar := 0
						Endif
						// nao existe parametrizacao de carencia para o procedimento
						// Obedece a carencia do grupo de natureza de saude
						If nTmpCar == 0 .and. nTmpCar < nDiasCar
							nTmpCar := nDiasCar
						EndIf
						
						If BR8->BR8_BENUTL == "1" .and. nTmpCar > nCarenc  //Ativo e Carencia Maior que a do anterior
							nCarenc := nTmpCar
						Endif
						
						nPosSip := aScan(aNTRP,{|x| x[2] == BF0->BF0_CODIGO .and. x[6] == BR8->BR8_CODPSA})
						If nPosSip == 0
							i++
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Salva posicao do codigo superior para agilizar atualizacao de qtd/vlr    ³
							//³ nos codigos superiores nas demais rotinas do programa                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nPosSup := 0
							
							If len(aNTRP) > 0
								nPosSup := aScan(aNTRP,{|x| x[2] == BF0->BF0_CODSUP})
							EndIf
							
							aadd(aNTRP,{BF0->BF0_CODSUP,;   //01
							BF0->BF0_CODIGO,;   //02
							BF0->BF0_DESCRI,;   //03
							"9",;               //04
							BF0->BF0_TIPGUI,;   //05
							BR8->BR8_CODPSA,;   //06
							nTmpCar,;           //07
							"2",;               //08
							0,;                 //09
							nTmpCar,;           //10
							0,;                 //11
							0,;                 //12
							0,;                 //13
							0,;                 //14
							0,;                 //15
							.F.,;               //16
							i,;                 //17
							nPosSup,;           //18
							BR8->BR8_CODPAD,;   //19
							BF0->BF0_REGATE,;   //20 iRegAte   := 20
							lNTRP})             //21           := 21  //É agrupador dos itens de despesasa
							If nTmpCar > nMaiorCar
								nMaiorCar := 0
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Acumula valores nos niveis superiores...                   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nPosSup > 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica se carencia do procedimento atual eh maior que    ³
								//³ a carencia do nivel superior                               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If  aNTRP[nPosSup,10] <  nTmpCar
									aNTRP[nPosSup,10] := nTmpCar
								Endif
							EndIf
							
						EndIf
						
						BR8->(DbSkip())
					EndDo
					
				Endif
				
				BFA->(dbSkip())
			Enddo
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BF0->(DbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950Proc³ Autor ³ Luzio Tavares         ³ Data ³ 17.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa geracao do resumo RDC 28                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS950Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLS950PROC()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local a,b,c,i
Local nI        := 1
Local Ix        := 0
Local nIni      := 0
Local cNatUsada := ""
Local cNameBI3  := RetSQLName("BI3")
Local cNameBF7  := RetSQLName("BF7")
Local lValBI3	:= .F.
Local cFiltro   := Space(0)
Local nQtdMes		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria vetor com tipos de contratos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTipPla := {{"1","Individual/Familiar"      },{"2","Coletivo sem patrocinador"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotBenef := 0
Private nQtdBenef := 0
Private nExpostos := 0
Private lprocessa := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a qtde de meses para fazer a divisao							 ³
//³ Utiliza a funcao padrao do PLS: PLS13MES()                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtdMes := PLS950MES(cAnoIni,cMesIni,cAnoFim,cMesFim,"M")

PLS950BR8()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BarGauge1Set(9)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona os produtos saude de acordo com o informado no parametro       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := " SELECT BI3.*, BI3.R_E_C_N_O_ AS REGBI3, BF7.BF7_DESORI "
cFiltro += " FROM " + cNameBI3 + " BI3, " + cNameBF7 + " BF7 "
cFiltro += " WHERE BI3_FILIAL = '" + xFilial("BI3") + "' "
cFiltro += " AND BI3_GRUPO = '001'"
cFiltro += " AND BI3_CODINT = '"+cOper+"' "
cFiltro += " AND BI3_CODIGO >= '"+cProIni+"' "
cFiltro += " AND BI3_CODIGO <= '"+cProFim+"' "
cFiltro += " AND BI3_DATINC <= '"+DtoS(dDatFim)+"' "
cFiltro += " AND (BI3_DATBLO = ' ' OR BI3_DATBLO >= '"+DtoS(dDatFim)+"') "
cFiltro += " AND BI3.D_E_L_E_T_ <> '*' "
cFiltro += " AND BF7_FILIAL = '" + xFilial("BF7") + "' "
cFiltro += " AND BF7_CODORI = BI3_ABRANG "
cFiltro += " AND BF7.D_E_L_E_T_ <> '*' "
cFiltro += " ORDER BY BI3_FILIAL,BI3_CODINT,BI3_CODIGO"
PLSQuery(cFiltro,"BI3QRY")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BI3 para carregar o arrey aProcBI3                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3QRY->(dbEval({ || aadd(aProcBI3,;
{BI3QRY->BI3_CODIGO,;  //1
BI3QRY->BI3_DESCRI,;  //2
BI3QRY->BI3_NREDUZ,;  //3
BI3QRY->BI3_SUSEP,;   //4
BI3QRY->BF7_DESORI,;  //5
BI3QRY->BI3_TIPCON,;  //6
BI3QRY->BI3_APOSRG,;  //7
aFxEtaria,;           //8
BI3QRY->REGBI3,;       //9
{{ 0, 18,0,0,0,0,0,0,0,0},;  //10
{19, 23,0,0,0,0,0,0,0,0},;
{24, 28,0,0,0,0,0,0,0,0},;
{29, 33,0,0,0,0,0,0,0,0},;
{34, 38,0,0,0,0,0,0,0,0},;
{39, 43,0,0,0,0,0,0,0,0},;
{44, 48,0,0,0,0,0,0,0,0},;
{49, 53,0,0,0,0,0,0,0,0},;
{54, 59,0,0,0,0,0,0,0,0},;
{59,999,0,0,0,0,0,0,0,0}}};
) }))

BI3QRY->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa cada tipo de contrato                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For a := 1 to len(aProcBI3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG1(STR0019 + alltrim(aProcBI3[a,2]))
	
	If Empty(AllTrim(aProcBI3[a,4])) .or. AllTrim(aProcBI3[a,7]) == "1"
		lValBI3 := .T.
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula qtd de expostos e valores das despesas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQtdBenef := 0
	aNTRPExpR := {}
	If ExistBlock("PL950EXP")
		aNTRPExpR := ExecBlock("PL950EXP",.F.,.F.,{cOper,cEmpIni,cEmpFim,cProIni,cProFim,dDatIni,dDatFim,aTipPla[a,1],aTipPla[a,2],cEmpIntS,nIndiceE,aNTRPExpR,aProcBI3[a,1],lValBI3})
	Else
		lprocessa := .F.
		PLS950EXP(aProcBI3[a,1], lValBI3, aProcBI3[a,9],a)
	EndIf
	aProcRDCE := {}
	aProcRDCV := {}
	aProcRDCR := {}
	
	//MONTA ARRAY COM AS FAIXAS ETARIAS
	aadd(aProcRDCE,{0 ,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{19,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{24,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{29,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{34,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{39,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{44,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{49,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{54,0,0,0,0,0,0,0,0})
	aadd(aProcRDCE,{59,0,0,0,0,0,0,0,0})
	
	aadd(aProcRDCV,{0 ,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{19,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{24,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{29,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{34,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{39,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{44,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{54,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	aadd(aProcRDCV,{59,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	
	//ARRAY COM OS VALORES REFENTES A RECEITA
	aadd(aProcRDCR,{0 ,0})
	aadd(aProcRDCR,{19,0})
	aadd(aProcRDCR,{24,0})
	aadd(aProcRDCR,{29,0})
	aadd(aProcRDCR,{34,0})
	aadd(aProcRDCR,{39,0})
	aadd(aProcRDCR,{44,0})
	aadd(aProcRDCR,{49,0})
	aadd(aProcRDCR,{54,0})
	aadd(aProcRDCR,{59,0})
	
	//	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera Variaveis						                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodigo   := ""
	cCodPsa   := ""
	nEventos  := 0
	nCusto    := 0
	nRecupe   := 0
	nEveInt   := 0
	
Next

cTipPla   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSCalCar ³ Autor ³ Luzio Tavares         ³ Data ³ 17.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Calcula carencia padrao do sistema                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSCalCar()
Local cUniCar := ""
Local nTmpCar := 0
Local aRet    := {0,""}
Local lTemBR8 := .F.

//Ordena Arquivos
BDL->(DbSetOrder(1))
BG8->(DbSetOrder(7))

//Busca na Tabela Padrao
If !Empty(BR8->BR8_UNCAR) .and. BR8->BR8_CARENC > 0
	nTmpCar := BR8->BR8_CARENC
	cUniCar := BR8->BR8_UNCAR
	lTemBR8 := .T.
Else
	If !Empty(BR8->BR8_CLACAR)
		If BDL->(msSeek(xFilial("BDL")+cOper+BR8->BR8_CLACAR))
			nTmpCar := BDL->BDL_CARENC
			cUniCar := BDL->BDL_UNCAR
			lTemBR8 := .T.
		Endif
	Endif
Endif

//Busca no Grupo de Cobertura
If !lTemBR8
	BG8->(msSeek(xFilial("BG8")+BR8->BR8_CODPSA))
	While BG8->BG8_CODPSA == BR8->BR8_CODPSA .and. ! BG8->(Eof())
		If ! Empty(BG8->BG8_UNCAR) .and. BG8->BG8_CARENC > 0
			nTmpCar := BG8->BG8_CARENC
			cUniCar := BG8->BG8_UNCAR
			Exit
		Else
			If !Empty(BG8->BG8_CLACAR)
				If BDL->(msSeek(xFilial("BDL")+cOper+BG8->BG8_CLACAR))
					nTmpCar := BDL->BDL_CARENC
					cUniCar := BDL->BDL_UNCAR
					Exit
				Endif
			Endif
		Endif
		BG8->(DbSkip())
	EndDo
Endif

//Alimenta retorno
aRet[1] := nTmpCar
aRet[2] := cUniCar

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLS950MES  ³ Autor ³ Luzio Tavares        ³ Data ³ 17.02.11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a quantidades de meses ou anos entre dois meses/anos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cAnoIni    -> Ano Inicial                                     ³±±
±±³            ³ cMesIni    -> Mes Inicial                                     ³±±
±±³            ³ cAnoFin    -> Ano Final                                       ³±±
±±³            ³ cMesFin    -> Mes Final                                       ³±±
±±³            ³ cModelo    -> (M) retorna a quantidade de meses               ³±±
±±³            ³               (A) retorna a quantidade de anos                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLS950MES(cAnoIni,cMesini,cAnoFim,cMesFim,cModelo)
LOCAL nAnos   := Val(cAnoFim)-Val(cAnoIni)
LOCAL nMeses  := Val(cMesFim)-Val(cMesIni) + 1
LOCAL nRes

If     nMeses > 0
	nRes    := (nAnos*12)+nMeses
ElseIf nMeses < 0
	nRes    := (nAnos*12)-ABS(nMeses)
ElseIf nMeses == 0
	nRes    := nAnos*12
Endif

Return(IF(cModelo=="M",nRes,nRes/12))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Luzio Tavares        ³ Data ³ 17.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Data Inicial       ?"		,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Data Final         ?"		,"","","mv_ch2","D", 8,0,0,"G","","mv_par02",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Grupo Gerencial    ?"		,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BSBPLS","BSB"),""})
aadd(aRegs,{cPerg,"04","Operadora          ?"		,"","","mv_ch4","C", 4,0,0,"G","","mv_par04",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"05","Grupo Empr. De     ?"		,"","","mv_ch5","C", 4,0,0,"G","","mv_par05",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"06","Grupo Empr. Ate    ?"		,"","","mv_ch6","C", 4,0,0,"G","","mv_par06",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"07","Produto De         ?"		,"","","mv_ch7","C", 4,0,0,"G","","mv_par07",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Produto Ate        ?"		,"","","mv_ch8","C", 4,0,0,"G","","mv_par08",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Consultas          "		,"","","mv_chc","C", 7,0,0,"G","","mv_par09",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"10","Exames Compl-grupo 1"		,"","","mv_chd","C", 7,0,0,"G","","mv_par10",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"11","Exames Compl-grupo 2"		,"","","mv_che","C", 7,0,0,"G","","mv_par11",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"12","Terapias -grupo 1   "		,"","","mv_chf","C", 7,0,0,"G","","mv_par12",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"13","Terapias (grupo 2)  "		,"","","mv_chg","C", 7,0,0,"G","","mv_par13",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"14","Outros Proc. Amb.   "		,"","","mv_chh","C", 7,0,0,"G","","mv_par14",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"15","Internações         "		,"","","mv_chi","C", 7,0,0,"G","","mv_par15",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"16","Demais Desp. Assist."		,"","","mv_chj","C", 7,0,0,"G","","mv_par16",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS",""})
aadd(aRegs,{cPerg,"17","Considerar Receita ?"		,"","","mv_chk","N", 1,0,0,"C","","mv_par17","1-Emitida"    	,"","","","","2-Recebida"  		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","",""})

PlsVldPerg( aRegs )

PLSAtuSXB()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Luzio Tavares         ³ Data ³ 17/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("BF2PLS") )
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"1",;						// TIPO
	"01",;						// SEQUENCIA
	"DB",;						// COLUNA
	"Naturezas de Saúde",;		// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0",;						// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"2",;						// TIPO
	"01",;						// SEQUENCIA
	"01",;						// COLUNA
	"Gr Gerencial+Codigo",;		// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"",;						// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"2",;						// TIPO
	"02",;						// SEQUENCIA
	"02",;						// COLUNA
	"Descrição",;				// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"",;						// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"4",;						// TIPO
	"01",;						// SEQUENCIA
	"01",;						// COLUNA
	"Código",;					// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0_CODIGO",;				// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"4",;						// TIPO
	"01",;						// SEQUENCIA
	"02",;						// COLUNA
	"Descrição",;				// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0_DESCRI",;				// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"4",;						// TIPO
	"02",;						// SEQUENCIA
	"01",;						// COLUNA
	"Descrição",;					// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0_DESCRI",;				// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"4",;						// TIPO
	"02",;						// SEQUENCIA
	"02",;						// COLUNA
	"Código",;				// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0_CODIGO",;				// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"5",;						// TIPO
	"01",;						// SEQUENCIA
	"RE",;						// COLUNA
	"",;						// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0->BF0_CODIGO",;				// CONTEUDO
	''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF2PLS",;					// ALIAS
	"6",;						// TIPO
	"",;						// SEQUENCIA
	"",;						// COLUNA
	"",;						// DESCRICAO
	"",;						// DESCRICAO SPA
	"",;						// DESCRICAL ENG
	"BF0->BF0_GRUGEN = MV_PAR03",;// CONTEUDO
	''})						// CONTEUDO WEB
	
Endif

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	
Next i

ReturN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950Ext ³ Autor ³ Luzio Tavares         ³ Data ³ 17/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de apuracao da extruturacao dos codigos dos tipos de³±±
±±³          ³ tabela.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLS950Ext()
Local cNameBR4 := RetSQLName("BR4")
Local aVetTmp  := {}
Local aRet     := {}
Local cQryBr4  := ""
Local cCodIte  := "0"
Local nTot     := 0
Local nCtI     := 0
Local nCtF     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara variaveis de Controle para todos tipos de Tabela...              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryBr4 := " SELECT BR4_CODPAD FROM " + cNameBR4
cQryBr4 += " WHERE BR4_FILIAL = '" + xFilial("BR4")+ "' AND "
cQryBr4 += " D_E_L_E_T_ = ' ' "
cQryBr4 += " GROUP BY BR4_CODPAD "
cQryBr4 += " ORDER BY BR4_CODPAD "
PLSQuery(cQryBr4,"BR4QRY")

While ! BR4QRY->(Eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis...     								             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodIte := "0"
	aVetTmp := {}
	nTot    := 0
	nCtI    := 0
	nCtF    := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria estrutura do tipo de procedimento no array...                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BR4->(msSeek(xFilial("BR4")+BR4QRY->BR4_CODPAD))
	
	While BR4->(BR4_FILIAL+BR4_CODPAD) == (xFilial("BR4")+BR4QRY->BR4_CODPAD) .and. ! BR4->(Eof())
		
		If BR4->BR4_DIGVER <> "1"
			If BR4->BR4_CODNIV > cCodIte
				cCodIte := BR4->BR4_CODNIV // Item na Tabela Padrao
			Endif
			aadd(aVetTmp,val(BR4->BR4_DIGITO))
		Endif
		
		BR4->(DbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Modificado vetor para utilizar na sequencia...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nCtI := 1 to len(aVetTmp)
		If nCtf == 1
			nTot := aVetTmp[ nCtI-1 ]
		Else
			nCtf := 1
		Endif
		aVetTmp[ nCtI ] := aVetTmp[ nCtI ] + nTot
	next
	
	Aadd(aRet,{BR4QRY->BR4_CODPAD,cCodIte,aVetTmp})
	
	BR4QRY->(DbSkip())
EndDo

BR4QRY->(DbCloseArea())

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950BR8 ³ Autor ³ Luzio Tavares         ³ Data ³ 17/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de armazenar codigos da tabela BR8                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLS950BR8()
Local cNameBR4 := RetSQLName("BR4")
Local aVetTmp  := {}
Local aRet     := {}
Local cQryBr4  := ""
Local cCodIte  := "0"
Local nTot     := 0
Local nCtI     := 0
Local nCtF     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Array com os procedimentos do BR8 para verificacao de usuarios expostos  ³
//³ Posicao 1		BR8_FILIAL                              			     	   ³
//³ Posicao 2       BR8_CODPAD        						                 	   ³
//³ Posicao 3		BR8_CODPSA												 	   ³
//³ Posicao 4       BR8_NIVEL                       					     	   ³
//³ Posicao 5       BR8_CLASIP						                         	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := " SELECT BR8_CODPAD,BR8_CODPSA,BR8_NIVEL,BR8_CLASIP "
cFiltro += " FROM "+ RetSQLName("BR8")
cFiltro += " WHERE BR8_FILIAL = '" + xFilial("BR8") + "' "
cFiltro += " AND D_E_L_E_T_ = ' '"
cFiltro += " ORDER BY BR8_FILIAL,BR8_CODPAD,BR8_CODPSA"
PLSQuery(cFiltro,"BR8QRY")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BR8 para carregar o arrey aProcBR8                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BR8QRY->(dbEval({ || aadd(aProcBR8,{BR8QRY->BR8_CODPAD,BR8QRY->BR8_CODPSA,BR8QRY->BR8_NIVEL,BR8QRY->BR8_CLASIP}) }))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BR8QRY->(DbCloseArea())

Return(aRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLS950MntBr³ Autor ³ Luzio Tavares       ³ Data ³ 19/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta browse para a escolha das Naturezas de Saude         ³±±
±±³          ³ - MarkBrowse                                     		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MontaBrowse()         									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS950MntBr()
Local cQuery := ""
Local cAlias := Alias()
Local aStru := {}
Local nOpcA := 0 										      //Opcao da Confirmacao
Local cArqTrab
Local aCpos := {}
Local cDir	:= ""
Local oDlg
Local aButtons	:= {}
Local oLIE
Local oLSE
Local cTit  := "Selecione as Naturezas de Saude"
Local bOk     := {|| nOpcA:=1,oDlg:End(),_lRetorno:=.T. }   	//botao de ok
Local bCancel := {|| nOpcA:=0,oDlg:End() }                    //botao de cancelamento

Private aMarcados[2], nMarcado := 0
Private cMarca := GetMark()                                     // Variaveis para o MsSelect
Private lInverte := .F.
Private oMark 													// objeto do msselect

cQuery := " SELECT * "
cQuery += " FROM "+RetSQLName("BF0")+" BF0 "
cQuery += " WHERE D_E_L_E_T_ <> '*' "
cQuery += " AND BF0_FILIAL = '" + XFILIAL("BF0") + "' "
cQuery += " AND BF0_GRUGEN = '" + MV_PAR03 + "' "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY BF0_GRUGEN, BF0_CODIGO "
PLSQuery(cQuery,"TRBBF0")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho para a escolha dos itens de despesas a serem analidados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aStru,{ "BF0_OK"      ,  "C",02,0} )
Aadd( aStru,{ "BF0_GRUGEN"  ,  "C",TamSX3("BF0_GRUGEN")[1],0})
Aadd( aStru,{ "BF0_CODSUP"  ,  "C",TamSX3("BF0_CODSUP")[1],0})
Aadd( aStru,{ "BF0_CODIGO"  ,  "C",TamSX3("BF0_CODIGO")[1],0})
Aadd( aStru,{ "BF0_DESCRI"  ,  "C",TamSX3("BF0_DESCRI")[1],0})
cArqTrab := CriaTrab(aStru)
dbUseArea(.T.,,cArqTrab,"TRB",.F.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefinicao do aCpos para utilizar no MOntaBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpos := {{"BF0_OK"      ,  "",OemToAnsi("Marca")},;	  //"Ok"
{"BF0_GRUGEN"  ,  "",AllTrim(TitSX3("BF0_GRUGEN")[1])},;
{"BF0_CODSUP"  ,  "",AllTrim(TitSX3("BF0_CODSUP")[1])},;
{"BF0_CODIGO"  ,  "",AllTrim(TitSX3("BF0_CODIGO")[1])},;
{"BF0_DESCRI"  ,  "",AllTrim(TitSX3("BF0_DESCRI")[1])}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta arquivo temporario com os ensaios dos Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBF0->(dbGoTop())
While !TRBBF0->(Eof())
	IF RECLOCK("TRB",.T.)
		TRB->BF0_GRUGEN := TRBBF0->BF0_GRUGEN
		TRB->BF0_CODSUP := TRBBF0->BF0_CODSUP
		TRB->BF0_CODIGO := TRBBF0->BF0_CODIGO
		TRB->BF0_DESCRI := TRBBF0->BF0_DESCRI
		TRB->(MSUNLOCK())
		TRB->(DBCOMMIT())
	ENDIF
	TRBBF0->(dbSkip())
EndDo
dbSelectArea("TRB")
dbGoTop()

If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	DEFINE MSDIALOG oDlg TITLE cTit From 9,0 To 28,63 OF oMainWnd
	oMark := MsSelect():New("TRB","BF0_OK",,acpos,@lInverte,@cMarca,{20,1,100,245})
	oMark:oBrowse:lCanAllMark:=.T.
	oMark:oBrowse:lHasMark	 :=.T.
	oMark:bMark 			 := {||M135Escol(cMarca,lInverte,oDlg)}
	oMark:oBrowse:bAllMark	 := {||M135MarkAll(cMarca,@oDlg)}
	oMark:bAval              := {||ChkMarca(oMark,cMarca) }
	
	@ 109,010 button "Marca/Desmarca Todos" SIZE 96,17 ACTION M135Markall(cMarca,@oDlg) OF oDlg PIXEL
	
	Eval(oMark:oBrowse:bGoTop)
	oMark:oBrowse:Refresh()
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||nOpcA:=0,oDlg:End()},,aButtons)
	If nOpcA == 1
		lFirst := .T.
		TRB->(DbGoTop())
		Do While TRB->(!Eof())
			If !Empty(TRB->BF0_OK)//se usuario marcou o registro
				aadd(aCodItem,{TRB->BF0_CODIGO, TRB->BF0_DESCRI})
				if lFirst
					cCodItem := cCodItem+"'"+TRB->BF0_CODIGO+"'"
					lFirst := .F.
				else
					cCodItem := cCodItem+",'"+TRB->BF0_CODIGO+"'"
				endif
			EndIf
			TRB->(DbSkip())
		EndDo
	Endif
EndIf
MV_PAR26 := cCodItem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Arquivo Temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTrab+GetDBExtension())
FErase(cArqTrab+OrdBagExt())
dbSelectArea("TRBBF0")
dbCloseArea()
dbSelectArea(cAlias)
Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M135Escol  ³ Autor ³ Luzio Tavares       ³ Data ³ 03/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona os Itens 						             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M135Escol(cMarca,lInverte,oDlg)
If IsMark("BF0_OK",cMarca,lInverte)
	RecLock("TRB",.F.)
	If !lInverte
		TRB->BF0_OK	:= cMarca
	Else
		TRB->BF0_OK	:= "  "
	Endif
	MsUnlock()
Else
	RecLock("TRB",.F.)
	If !lInverte
		TRB->BF0_OK	:= "  "
	Else
		TRB->BF0_OK	:= cMarca
	Endif
	MsUnlock()
Endif
oDlg:Refresh()
Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ M135MarkAll³ Autor ³Luzio Tavares        ³ Data ³ 03/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverte os Itens Marcados/Desmarcados					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M135MarkAll(cMarca,oDlg)
Local nRecno:=Recno()
TRB->(dbGotop())
Do While !Eof()
	RecLock("TRB",.F.)
	If Empty(TRB->BF0_OK)
		TRB->BF0_OK	:= cMarca
	Else
		TRB->BF0_OK	:= "  "
	Endif
	MsUnlock()
	dbSkip()
EndDo
dbGoto(nRecno)
oDlg:Refresh()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ chkmarca º Autor ³ Luzo Tavares       º Data ³ 04/12/07    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Marca e desmarca itens na markbrowse                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR950                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkMarca(oMark,cMarca)
Local n

Begin Sequence
IF ! TRB->(Eof() .Or. Bof())
	IF !Empty(TRB->BF0_OK)
		// Desmarca
		n := aScan(aMarcados,TRB->BF0_OK)
		IF n > 0
			aMarcados[n] := ""
		Endif
		IF RecLock("TRB",.F.)
			TRB->BF0_OK := Space(2)
			MsUnlock()
			dbCommit()
		ENDIF
	Else
		// Marca
		IF Empty(aMarcados[1])
			aMarcados[1] := TRB->BF0_OK
		Else
			aMarcados[2] := TRB->BF0_OK
		Endif
		IF RecLock("TRB",.F.)
			TRB->BF0_OK := cMarca
			MsUnlock()
			dbCommit()
		ENDIF
	Endif
	oMark:oBrowse:Refresh()
Endif
End Sequence

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLS950BFQ  ³ Autor ³ Luzio Tavares       ³ Data ³ 19/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta browse para a escolha os lancamentos de faturamento  ³±±
±±³          ³ que irao compor a receita operacional - MarkBrowse         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MontaBrowse()         									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS950BFQ()
Local cQuery := ""
Local cAlias := Alias()
Local aStru := {}
Local nOpcA := 0 										      //Opcao da Confirmacao
Local cArqTrab
Local aCpos := {}
Local oDlg
Local aButtons	:= {}
Local cTit  := "Selecione os Lancamentos de Faturamento"
Local bOk     := {|| nOpcA:=1,oDlg:End(),_lRetorno:=.T. }   	//botao de ok
Local bCancel := {|| nOpcA:=0,oDlg:End() }                    //botao de cancelamento

Private aMarcados[2], nMarcado := 0
Private cMarca := GetMark()                                     // Variaveis para o MsSelect
Private lInverte := .F.
Private oMark 													// objeto do msselect

cQuery := " SELECT BFQ_CODINT, BFQ_PROPRI, BFQ_CODLAN, BFQ_DESCRI, BFQ_SEQUEN "
cQuery += " FROM "+RetSQLName("BFQ")+" BFQ "
cQuery += " WHERE D_E_L_E_T_ <> '*' "
cQuery += " AND BFQ_FILIAL = '" + XFILIAL("BFQ") + "' "
cQuery += " AND BFQ_CODINT = '" + MV_PAR03 + "' "
cQuery += " AND BFQ_ATIVO = '1' "
cQuery += " AND BFQ_DEBCRE = '1' "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY BFQ_CODINT, BFQ_PROPRI, BFQ_CODLAN, BFQ_SEQUEN "
PLSQuery(cQuery,"TRBBFQ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho para a escolha dos itens de despesas a serem analidados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aStru,{ "BFQ_OK"      ,  "C",02,0} )
Aadd( aStru,{ "BFQ_CODINT"  ,  "C",TamSX3("BFQ_CODINT")[1],0})
Aadd( aStru,{ "BFQ_PROPRI"  ,  "C",TamSX3("BFQ_PROPRI")[1],0})
Aadd( aStru,{ "BFQ_CODLAN"  ,  "C",TamSX3("BFQ_CODLAN")[1],0})
Aadd( aStru,{ "BFQ_DESCRI"  ,  "C",TamSX3("BFQ_DESCRI")[1],0})
Aadd( aStru,{ "BFQ_SEQUEN"  ,  "C",TamSX3("BFQ_SEQUEN")[1],0})
cArqTrab := CriaTrab(aStru)
dbUseArea(.T.,,cArqTrab,"TRB",.F.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefinicao do aCpos para utilizar no MOntaBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpos := {{"BFQ_OK"      ,  "",OemToAnsi("Marca")},;	  //"Ok"
{"BFQ_CODINT"  ,  "",AllTrim(TitSX3("BFQ_CODINT")[1])},;
{"BFQ_PROPRI"  ,  "",AllTrim(TitSX3("BFQ_PROPRI")[1])},;
{"BFQ_CODLAN"  ,  "",AllTrim(TitSX3("BFQ_CODLAN")[1])},;
{"BFQ_DESCRI"  ,  "",AllTrim(TitSX3("BFQ_DESCRI")[1])},;
{"BFQ_SEQUEN"  ,  "",AllTrim(TitSX3("BFQ_SEQUEN")[1])}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta arquivo temporario com os ensaios dos Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBFQ->(dbGoTop())
While !TRBBFQ->(Eof())
	IF RECLOCK("TRB",.T.)
		TRB->BFQ_CODINT := TRBBFQ->BFQ_CODINT
		TRB->BFQ_PROPRI := TRBBFQ->BFQ_PROPRI
		TRB->BFQ_CODLAN := TRBBFQ->BFQ_CODLAN
		TRB->BFQ_DESCRI := TRBBFQ->BFQ_DESCRI
		TRB->BFQ_SEQUEN := TRBBFQ->BFQ_SEQUEN
		TRB->(MSUNLOCK())
		TRB->(DBCOMMIT())
	ENDIF
	TRBBFQ->(dbSkip())
EndDo
dbSelectArea("TRB")
dbGoTop()

If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	DEFINE MSDIALOG oDlg TITLE cTit From 9,0 To 28,63 OF oMainWnd
	oMark := MsSelect():New("TRB","BFQ_OK",,acpos,@lInverte,@cMarca,{20,1,100,245})
	oMark:oBrowse:lCanAllMark:=.T.
	oMark:oBrowse:lHasMark	 :=.T.
	oMark:bMark 			 := {||BFQEscol(cMarca,lInverte,oDlg)}
	oMark:oBrowse:bAllMark	 := {||BFQMarkAll(cMarca,@oDlg)}
	oMark:bAval              := {||BFQChkMarca(oMark,cMarca) }
	
	@ 109,010 button "Marca/Desmarca Todos" SIZE 96,17 ACTION M135Markall(cMarca,@oDlg) OF oDlg PIXEL
	
	Eval(oMark:oBrowse:bGoTop)
	oMark:oBrowse:Refresh()
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||nOpcA:=0,oDlg:End()},,aButtons)
	If nOpcA == 1
		lFirst := .T.
		TRB->(DbGoTop())
		Do While TRB->(!Eof())
			If !Empty(TRB->BFQ_OK)//se usuario marcou o registro
				aadd(aCodLanc,{TRB->BFQ_PROPRI+TRB->BFQ_CODLAN, TRB->BFQ_DESCRI})
				if lFirst
					cCodLanc := cCodItem+"'"+TRB->BFQ_PROPRI+TRB->BFQ_CODLAN+"'"
					lFirst := .F.
				else
					cCodLanc := cCodItem+",'"+TRB->BFQ_PROPRI+TRB->BFQ_CODLAN+"'"
				endif
			EndIf
			TRB->(DbSkip())
		EndDo
	Endif
EndIf
MV_PAR11 := cCodLanc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Arquivo Temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTrab+GetDBExtension())
FErase(cArqTrab+OrdBagExt())
dbSelectArea("TRBBFQ")
dbCloseArea()
dbSelectArea(cAlias)
Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BFQEscol   ³ Autor ³ Luzio Tavares       ³ Data ³ 03/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona os Itens 						             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BFQEscol(cMarca,lInverte,oDlg)
If IsMark("BFQ_OK",cMarca,lInverte)
	RecLock("TRB",.F.)
	If !lInverte
		TRB->BFQ_OK	:= cMarca
	Else
		TRB->BFQ_OK	:= "  "
	Endif
	MsUnlock()
Else
	RecLock("TRB",.F.)
	If !lInverte
		TRB->BFQ_OK	:= "  "
	Else
		TRB->BFQ_OK	:= cMarca
	Endif
	MsUnlock()
Endif
oDlg:Refresh()
Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ BFQMarkAll ³ Autor ³Luzio Tavares        ³ Data ³ 03/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverte os Itens Marcados/Desmarcados					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PLSR950   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BFQMarkAll(cMarca,oDlg)
Local nRecno:=Recno()

TRB->(dbGotop())
Do While !Eof()
	RecLock("TRB",.F.)
	If Empty(TRB->BFQ_OK)
		TRB->BFQ_OK	:= cMarca
	Else
		TRB->BFQ_OK	:= "  "
	Endif
	MsUnlock()
	dbSkip()
EndDo
dbGoto(nRecno)
oDlg:Refresh()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ chkmarca º Autor ³ Luzo Tavares       º Data ³ 04/12/07    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Marca e desmarca itens na markbrowse                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR950                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BFQChkMarca(oMark,cMarca)
Local n

Begin Sequence
IF ! TRB->(Eof() .Or. Bof())
	IF !Empty(TRB->BFQ_OK)
		// Desmarca
		n := aScan(aMarcados,TRB->BFQ_OK)
		IF n > 0
			aMarcados[n] := ""
		Endif
		IF RecLock("TRB",.F.)
			TRB->BFQ_OK := Space(2)
			MsUnlock()
			dbCommit()
		ENDIF
	Else
		// Marca
		IF Empty(aMarcados[1])
			aMarcados[1] := TRB->BFQ_OK
		Else
			aMarcados[2] := TRB->BFQ_OK
		Endif
		IF RecLock("TRB",.F.)
			TRB->BFQ_OK := cMarca
			MsUnlock()
			dbCommit()
		ENDIF
	Endif
	oMark:oBrowse:Refresh()
Endif
End Sequence

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950EXP ³ Autor ³ Luzio Tavares         ³ Data ³ 17.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica qtd de expostos por natureza de saude           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS950EXP(cCodPla,lValBI3,nRecBI3)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodPla: Codigo do Produto Saude a ser analisado           ³±±
±±³          ³ lValBI3: .T. - Regulamentado                               ³±±
±±³          ³          .F. - Sem Registro na ANS - Nao regulamentado     ³±±
±±³          ³ cRecBI3: Numero do registro na BI3                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS950EXP(cCodPla,lValBI3,nRecBI3,nPosicao)  //nOpcao,cSgInt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nTemp, cChave, lContinua, aRet, lTemCob, aStruCod, nTmp, nTempor
Local cNameBA1  := RetSQLName("BA1")
Local cNameBA3  := RetSQLName("BA3")
Local cNameBG9  := RetSQLName("BG9")
Local cNameBCA  := RetSQLName("BCA")
Local cCodigo   := ""
Local cQryBloq  := ""
Local lBenBlo   := .F.
Local lBlqAns   := .F.
Local dDatBlo   := StoD("")
Local nCt       := 0
Local nPosVet   := 0
Local nPosaCri  := 0
Local nPosTam   := 0
LOCAL nOldi		:= 1
LOCAL nPos      := 0
Local nX,nI     := 0
Local nPosBI3   := 1
LOCAL cVersao   := ""
LOCAL cKey		:= ""
Local nLBr8		:= 1
Local nPosAux,i := 0
Local nPosSup   := 0
Local nDiasCar  := 0
Local cOrder := "% ( ORDER BY BCA_CODRDA, BCA.RECNO ) %"
Local nPeriodos := 30
Local nQtdPer := 0
Local cSgInt  := ""

Private nIdade := 0
Private nDiasExp := 0
Private nPosArray:= nPosicao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas envolvidas:                                                      ³
//³    BA1 - Usuarios                                                        ³
//³    BA3 - Familias                                                        ³
//³    BG9 - Grupo Empresa                                                   ³
//³    BQC - Sub-Contrato                                                    ³
//³    BCA - Historico de Bloqueios do usuario                               ³
//³    BSB - Grupos Gerenciais                                               ³
//³    BF0 - Naturezas de Saude (Cabecalho)                                  ³
//³    BFA - Detalhes/Classificacao Saude (Detalhe)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros para processamento ...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ From ...                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFrom   := " FROM " + cNameBA1 + ", " + cNameBA3 + ", " + cNameBG9
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Where BA1-Usuarios ...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  := " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND "
cWhere  +=       " BA1_CODINT =  '" + cOper   + "' AND "
cWhere  +=       " BA1_CODEMP >= '" + cEmpIni + "' AND "
cWhere  +=       " BA1_CODEMP <= '" + cEmpFim + "' AND "
If !empty(cEmpIntS)
	cWhere  +=       " BA1_CODEMP NOT IN (" + cEmpIntS + ") AND "
Endif
cWhere  += " BA1_DATINC <= '" + dtos(dDatFim) + "' AND "
If ExistBlock("PL950BEN")
	cWhere += ExecBlock("PL950BEN",.F.,.F.,{cCodPla, cOper, cEmpIni, cEmpFim, cMatIni,cMatFim, cDatIni, cDatFim})
Else
	cWhere  += " BA1_INFANS <> '0' "
EndIf
cWhere  += " AND (BA1_DATADM = ' ' OR BA1_DATADM <= '" + Dtos(dDatFim) + "') "
cWhere  += " AND BA1_DATINC <= '" + Dtos(dDatFim) + "' "
cWhere  += " AND (BA1_DATBLO = ' ' OR (BA1_DATBLO <= '" + Dtos(dDatFim) + "' AND BA1_DATBLO >= '" + Dtos(dDatIni)+"') "
cWhere  += " AND BA1_DATBLO <= '" + Dtos(dDatFim) + "') AND "
cWhere  += cNameBa1 + ".D_E_L_E_T_ <> '*' AND "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Where BA3-Familias/Usuarios ...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  += " BA3_FILIAL = '" + xFilial("BA3") + "' AND "
cWhere  += " BA3_CODINT = BA1_CODINT AND "
cWhere  += " BA3_CODEMP = BA1_CODEMP AND "
cWhere  += " BA3_MATRIC = BA1_MATRIC AND "
cWhere  += " ( (BA1_CODPLA = ' ' AND BA3_CODPLA = '" + cCodPla + "') OR (BA1_CODPLA = '" + cCodPla+ "') ) AND "
cWhere  += cNameBA3 + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Where BG9-Grupo/Empresa ...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  += " AND BG9_FILIAL = '" + xFilial("BG9") + "' AND "
cWhere  += " BG9_CODINT = BA1_CODINT AND "
cWhere  += " BG9_CODIGO = BA3_CODEMP AND "
cWhere  += cNameBG9 + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros ...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "SELECT BA1_NOMUSR, " +cNameBA1 + ".R_E_C_N_O_ AS REGBA1, " + cNameBA3 + ".R_E_C_N_O_ AS REGBA3 "
cFiltro += cFrom
cFiltro += cWhere
PLSQuery(cFiltro,"BA1QRY")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtd:=0
BA1QRY->(DBEval( { | | nQtd ++ }))

BA1QRY->(DbGoTop())

BarGauge2Set(nQtd)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Registro da BI3 para tratar atributos individualmente       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3->(dbGoTo(nRecBI3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa registros selecionados                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !BA1QRY->(Eof())
	lprocessa := .T.
	nHorIni  := Seconds()
	nHorIni2 := Seconds()
	nHorIni3 := Seconds()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BA1                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA1->(dbGoTo(BA1QRY->REGBA1))
	BA3->(dbGoTo(BA1QRY->REGBA3))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG2(STR0020 + BA1->BA1_NOMUSR)
	
	//	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//	//³ Calcula o numero de beneficiários RDC 28                                 ³
	//	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//	PL135BENEF(aProcRDCV)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao existe historico de bloqueio do Usuario e                      ³
	//³    a data de bloqueio do usuario eh anterior ao periodo do SIB        ³
	//³    -> despreza o usuario                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !empty(BA1->BA1_DATBLO) .and. dtos(BA1->BA1_DATBLO) < dtos(dDatFim)
		BA1QRY->(DbSkip())
		Loop
	Endif
	
	cWhere := " BCA_MATRIC = '" + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_MATRIC + "' AND "
	cWhere += " BCA_TIPREG = '" + BA1->BA1_TIPREG + "' AND "
	cWhere += " BCA_DATA   = '" + DtoS(dDatIni) + "' AND "
	cWhere += " BCA_DATA   = '" + DtoS(dDatfim) + "' AND "
	cWhere += " BCA_TIPO   = '0' "
	cWhere := "%" + cWhere + "%"
	
	BeginSql Alias "BCAQRY"
		SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ
		FROM %table:BCA% BCA
		WHERE BCA.BCA_FILIAL = %xfilial:BCA%
		AND BCA.%NotDel%
		AND %Exp:cWhere%
	EndSql
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTemCob := .F.
	lBenBlo := .F.
	lBlqAns := .F.
	dDatBlo := StoD("")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa historico de bloqueio                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ! BCAQRY->(eof())
		lBlqAns := .F.
		Do Case
			Case BCAQRY->BCA_NIVBLQ == 'U' // Nivel de Usuario
				If  BG3->(MsSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
					If  ! empty(BG3->BG3_BLQANS)
						lBlqAns := .T.
					Endif
				Endif
			Case BCAQRY->BCA_NIVBLQ == 'F' // Nivel de Familia
				If  BG1->(MsSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
					If  ! empty(BG1->BG1_BLQANS)
						lBlqAns := .T.
					Endif
				Endif
			Case BCAQRY->BCA_NIVBLQ == 'S' // Nivel de Sub-Contrato
				If  BQU->(MsSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
					If  ! empty(BQU->BQU_BLQANS)
						lBlqAns := .T.
					Endif
				Endif
		EndCase
		If  lBlqAns
			lBenBlo := .T.
			dDatBlo := BCAQRY->BCA_DATA
		Else
			lBenBlo := .F.
			dDatBlo := StoD("")
		Endif
		BCAQRY->(dbSkip())
	Enddo
	BCAQRY->(DbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula qtd e inicializa variaveis                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(BA1->BA1_CODPLA)
		cCodPla := BA3->BA3_CODPLA
		cVersao := BA3->BA3_VERSAO
	Else
		cCodPla := BA1->BA1_CODPLA
		cVersao := BA1->BA1_VERSAO
	Endif
	i := 1
	
	nIdade := Calc_Idade(dDatFim,BA1->BA1_DATNAS)
	
	nQtdPer := dDatFim - dDatIni // Calcula a quantidades de dias do periodo
	If nQtdPer < 30         	 // Se a quantidade de periodo for menor que 30 dias, assume o numero de dias do periodo
		nPeriodos := 1            // Faz a quantidade de dias do period igual a 1. (nQtdPER)
	EndIf
	
	dAuxIni := Max(BA1->BA1_DATINC,dDatIni)
	dAuxFim := Min(Iif(Empty(dDatBlo),dDatFim,dDatBlo),dDatFim)
	
	nDiasPro := 0
	If  dAuxFim > dAuxIni
		nDiasPro := dAuxFim - dAuxIni
	Endif
	For nX = 1 to len(aProcBI3[nPosArray,10])
		If nIdade >= aProcBI3[nPosArray,10,nX,1] .and. nIdade <= aProcBI3[nPosArray,10,nX,2]
			aProcBI3[nPosArray,10,nX,8] += nDiasPro/nPeriodos  // Quantidades de dias desse usuario no produto
		EndIf
	Next nX
	
	nDiasCar := 0
	nDiasCar := dDatIni - BA1->BA1_DATCAR
	
	If nDiasCar > nMaiorCar
		dAuxIni := Max(BA1->BA1_DATCAR,dDatIni)
		dAuxFim := Min(Iif(Empty(dDatBlo),dDatFim,dDatBlo),dDatFim)
		
		If  dAuxFim > dAuxIni
			nDiasExp := dAuxFim - dAuxIni
		Else
			nDiasExp := 0
		Endif
		For nI = 1 to len(aProcBI3[nPosArray,8])
			For nX = 1 to len(aProcBI3[nPosArray,8,nI,2])
				If nIdade >= aProcBI3[nPosArray,8,nI,2,nX,1] .and. nIdade <= aProcBI3[nPosArray,8,nI,2,nX,2]
					aProcBI3[nPosArray,8,nI,2,nX,6] += nDiasExp
				EndIf
			Next nX
		Next nI
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa vetor aNTRP ...                                   ³
		//³ Vai entrar nessa roatina para cada beneficiario do produto e³
		//³ para cada procedimento contido no array aNRTP (rever isso) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While i <= len(aNTRP)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica somente os que possuem procedimento relacionado...	³
			//³ e qdo for <> de internacao 									³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  val(aNTRP[i,6]) = 0 .and. aNTRP[i,5] = "  "
				i++
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula exposto...						                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lTemCob  := .F.
			cKey     := aNTRP[i][2]
			nDiasCar := aNTRP[i,10]
			dAuxIni  := Max(BA1->BA1_DATCAR + nDiasCar,dDatIni)
			dAuxFim  := Min(If(Empty(dDatBlo),dDatFim,dDatBlo),dDatFim)
			
			nPosSup := 0
			If !Empty(aNTRP[i,1])
				nPosSup := aNTRP[i,18]
			EndIf
			
			If  dAuxFim > dAuxIni
				nDiasExp := dAuxFim - dAuxIni
			Else
				nDiasExp := 0
			Endif
			If nDiasExp > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se for item da internacao 15 ou 1.5 verifica cobertura no produto do usuario	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nOldi   := i
				If aNTRP[i,5] = "  "
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona Tabela Padrao...									³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nLBr8 := aScan(aProcBR8,{ |x| x[1]+x[2] == aNTRP[i,19]+aNTRP[i,6] })
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica cobertura...									   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  aNTRP[i,4] <> "9"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona tipo da Tabela...		   				           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPosVet := aScan(aVetTam,{|u| u[1] == aNTRP[i,19]})
						
						If nPosVet == 0
							//Verifica se o procedimento ja foi gravado uma vez e nao duplica
							nPosaCri := aScan(aCriticas,{|x| x[1] == aNTRP[i,19]+aNTRP[i,6]})
							If nPosaCri == 0
								Aadd(aCriticas, {aNTRP[i,19]+aNTRP[i,6],"Nivel do Procedimento nao encontrado"} )
								//grava log para conferencia
								PlsLogFil(Space(03)+"-> Nivel do Procedimento nao encontrado -> "+aNTRP[i,19]+aNTRP[i,6],"LOGPRO.SIP")
							Endif
							nDiasExp := 0
						Else
							If nLBr8 <> 0
								nPosTam := aVetTam[nPosVet][3][Val(aProcBR8[nLBr8,3])]
							Else
								nPosTam := aVetTam[nPosVet][3]
							Endif
						Endif
						
						If nDiasExp > 0
							aRet      := {}
							cChave    := aNTRP[i,19] + substr(aNTRP[i,6],1,nPosTam)
							lTemCob   := .F.
							lContinua := .T.
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Processa tabela padrao...         				           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nLBr8 := aScan(aProcBR8,{ |x| x[1]+substr(x[2],1,nPosTam) == cChave })
							
							While  nLBr8 <> 0 .and. nLBr8 <= len(aProcBR8) .and. (aProcBR8[nLBr8,1]+substr(aProcBR8[nLBr8,2],1,nPosTam) ) == cChave .and. lContinua
								
								nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2] })
								
								If nPos == 0
									nHorIni4 := Seconds()
									
									If !lValBI3
										aRet := PLSVLDCSIP(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),;
										dDatFim,"",aProcBR8[nLBr8,1],aProcBR8[nLBr8,2],;
										cCodPla,cVersao)
										If aRet[1]
											lTemCob := .T.
											lContinua := .F.
										Else
											lTemCob   := .F.
										Endif
										aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2],lTemCob,lContinua})
									Else
										lTemCob := .T.
										lContinua := .F.
										aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2],lTemCob,lContinua})
									Endif
								Else
									lTemCob   := aProcBA1[nPos,2]
									lContinua := aProcBA1[nPos,3]
								Endif
								nLBr8++
							Enddo
							
							If !lTemCob
								nDiasExp := 0
								nOldi := i
							Else
								nOldi := i
								While nOldi <= len(aNTRP) .and. aNTRP[nOldi][2] == cKey
									nOldi++
								Enddo
							Endif
						Endif
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica o Item...					                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aRet      := {}
						cChave    := aNTRP[i,19] + aNTRP[i,6]
						lTemCob   := .F.
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se usuario tem cobertura para determinado procedimento... ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  nLBr8 <> 0
							
							nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2] })
							
							If nPos == 0
								If !lValBI3
									aRet := PLSVLDCSIP(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),;
									dDatFim,"",aProcBR8[nLBr8,1],aProcBR8[nLBr8,2],;
									cCodPla,cVersao)
									If  aRet[1]
										lTemCob := .T.
									Endif
									aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2],lTemCob,.F.})
								Else
									lTemCob := .T.
									aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2],lTemCob,.F.})
								Endif
							Else
								lTemCob   := aProcBA1[nPos,2]
							Endif
						Endif
						
						If !lTemCob
							nDiasExp := 0
							nOldi := i
						Else
							nOldi := i
							While nOldi <= len(aNTRP) .and. aNTRP[nOldi][2] == cKey
								nOldi++
							Enddo
						Endif
					Endif
				Else //caso seja o tem internacao faz a verificacao no produto
					If lValBI3
						lTemCob := .T.
						nOldi   := i + 1
					Endif
					If !lTemCob
						nDiasExp := 0
					Endif
				Endif
			Endif
			If nPosSup > 0 .and. !Empty(aNTRP[nPosSup,1])
				//Indica que este item nao é um grupo a ser apresentado na NTRP e deve ser indicado em grupo superior
				If aNTRP[i,21]
					cCodNatSup := aNTRP[i,2]
				Else
					cCodNatSup := aNTRP[i,1]
				EndIf
				
				nPos := 0
				nPos1 := 0
				
				nPos1 := aScan(aProcBI3[nPosArray,8],{|x| x[1] == cCodNatSup})   //ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})] == '2'
				
				If nPos1 > 0
					For nX = 1 to len(aProcBI3[nPosArray,8,nPos1,2])
						If nIdade >= aProcBI3[nPosArray,8,nPos1,2,nX,1] .and. nIdade <= aProcBI3[nPosArray,8,nPos1,2,nX,2]
							aProcBI3[nPosArray,8,nPos1,2,nX,6] += nDiasExp
						EndIf
					Next nX
					
				Else
					ApMsgAlert("Natureza nao encontrada no array aFXetaria:" + nCodaNTRP + " , Procedimento: " + cRegAte+cCodPsa+cCodPad ) //"Nao existe estrutura SIP cadastrada. Verifique."
				EndIf
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pula para proxima ocorrencia do vetor aNTRP                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTemCob
				i := nOldi
			Else
				i++
			Endif
		EndDo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula valores das despesas das movimentacoes do beneficiario           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLS950DES(BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,BA1->BA1_TIPREG,BA1->BA1_DIGITO,cCodPla, nDiasExp)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula valores de acordo com as movimentacoes                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//	PLS950REC(BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,BA1->BA1_TIPREG,BA1->BA1_DIGITO,cCodPla)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA1QRY->(DbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1QRY->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS950DES ³ Autor ³ Luzio tavares         ³ Data ³ 17.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica valores das despesas medicas classificadas      ³±±
±±³          ³ por natureza de saude                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS950DES(cCodInt,cCodEmp,cMatric,cTipReg,cDigito,cCodPla) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodInt: Codigo da Operadora de Saude                      ³±±
±±³          ³ cCodPla: Codigo do Produto do beneficiario                 ³±±
±±³          ³ cCodEmp: Codigo do Produto                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLS950DES(cCodInt,cCodEmp,cMatric,cTipReg,cDigito,cCodPla)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNameBD6   := RetSQLName("BD6")
Local cNameBD7   := RetSQLName("BD7")
Local cNameSE2   := RetSQLName("SE2")
Local cFiltro    := " "
Local lAchou     := .F.
Local nX,nI      := 0
Local iTmp       := 0
Local nTotUti    := 0
Local nTotQua    := 0
Local nTotSti    := 0
Local nGrp       := 0
Local nPosVet    := 0
Local nTmp,y
Local sClaNTRP
Local sCodEsp
Local aProcSip
Local nPos
Local nPosaCri   := 0
Local cClaNTRP   := ""
Local nLBr8      := 1
Local sBQC		 := ""
Local nQtd		 := 0
Local nQtdRdc    := 0
Local cTipRdc    := ""
Local nPosRdc    := 2
Local nCodaNTRP  := 0
Local nPosNatSup := 0
Local cRegAte    := "2"
Local nRecupe    := 0
Local cOrder
Local cGroup

//**************************************************************************************************************
//Ponto de entrada para mudanca no periodo de apuracao dos guias no filtro do programa de contabilizacao de guias
If  ExistBlock("PL950GM")
	cFiltro := ExecBlock("PL950GM",.F.,.F.,cCodInt, cCodEmp, cMatric, cTipReg, cDigito, cAnoIni,cMesIni, cAnofim, cMesFim, cDatIni, cDatFim, cCodPla)
Else
	//-- Transforma parametros Range em expressao SQL
	//	MakeSqlExpr(oReport:uParam)
	
	//	If MV_PAR08 == 1
	//	   cGuiglo:= "% ( BD7_VLRGLO > 0) %"        // Somente as guias glosadas
	//	Endif
	
	cWheSE2 := " ((E2_ANOBASE >= '"+cAnoIni+"' AND E2_MESBASE >= '"+cMesIni+"') AND "
	cWheSE2 += " (E2_ANOBASE <= '"+cAnoFim+"' AND E2_MESBASE <= '"+cMesFim+"')) "
	cWheSE2 := "%" + cWheSE2 + "%"
	
	cWhere := " BD7_CODOPE = '" + cCodInt + "' AND "
	cWhere += " BD6_OPEUSR = '" + cCodInt + "' AND "
	cWhere += " BD6_CODEMP = '" + cCodEmp + "' AND "
	cWhere += " BD6_MATRIC = '" + cMatric + "' AND "
	cWhere += " BD6_TIPREG = '" + cTipReg + "' AND "
	cWhere += " BD6_DIGITO = '" + cDigito + "' "
	If !empty(cEmpIntS)
		cWhere += " AND BD6_CODEMP NOT IN ("+cEmpIntS+") "
	Endif
	cWhere += " AND BD7_FASE   IN ("+ cFase + ") "
	cWhere += " AND BD7_SITUAC IN ("+ cSituac +") "
	
	cWhere := "%" + cWhere + "%"
	
	cGroup := " BD7_CODPAD, BD7_CODPRO, BD7_SEQUEN, BD7_FILIAL, BD7_CODPLA, BD7_OPELOT, BD7_NUMLOT, "
	cGroup += " BD7_CODRDA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, "
	cGroup += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_BLOCPA, BD6_NUMFAT, "
	cGroup += " BD6_TIPGUI, BD6_PROREL, BD6_ORIMOV, BD6.R_E_C_N_O_, BD6_NUMLOT, BD6_SEQPF "
	
	cGroup := "%" + cGroup + "%"
	
	cOrder:= "% BD7_CODPAD, BD7_CODPRO %"
	
	BeginSql alias "BD6QRY"
		SELECT BD7_FILIAL, BD7_CODPLA, BD7_OPELOT, BD7_NUMLOT,;
		BD7_CODRDA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_CODPAD, BD7_CODPRO,;
		BD7_SEQUEN, Sum(BD7_VLRPAG) AS VLRPAG, BD6.R_E_C_N_O_ AS REGBD6, SUM(BD6_QTDPRO) AS QTDPRO,;
		BD6_TIPGUI, BD6_PROREL, BD6_ORIMOV, BD6_BLOCPA, BD6_NUMFAT,;
		BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_NUMLOT, SUM(BD6_VLRTPF) AS VLRTPF, BD6_SEQPF
		FROM %table:BD7% BD7
		JOIN %table:BD6% BD6 ON BD6.BD6_CODOPE = BD7.BD7_CODOPE
		AND BD6.BD6_CODLDP = BD7.BD7_CODLDP
		AND BD6.BD6_CODPEG = BD7.BD7_CODPEG
		AND BD6.BD6_NUMERO = BD7.BD7_NUMERO
		AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV
		AND BD6.BD6_CODPAD = BD7.BD7_CODPAD
		AND BD6.BD6_CODPRO = BD7.BD7_CODPRO
		AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN
		AND BD6.BD6_FILIAL = %xFilial:BD6%
		AND BD6_BLOCPA <> '1'
		AND BD6_QUACOB <> '1' // Desconsidera a guia que foi comprada e paga no ato
		AND BD6.%NotDel%
		JOIN %table:SE2% SE2 ON SE2.E2_FILIAL  = %xFilial:SE2%
		AND SE2.E2_ORIGEM  = 'PLSMPAG'
		AND SE2.E2_TIPO    = 'FT'
		AND SE2.E2_PLOPELT = BD7.BD7_OPELOT
		AND SE2.E2_PLLOTE  = BD7.BD7_NUMLOT
		AND SE2.E2_CODRDA  = BD7.BD7_CODRDA
		AND %Exp:cWheSE2%
		AND SE2.%NotDel%
		WHERE BD7.BD7_FILIAL = %xFilial:BD7%
		AND BD7.%NotDel%
		AND BD7_BLOPAG <> '1'
		AND %Exp:cWhere%
		GROUP BY %Exp:cGroup%
		ORDER BY %Exp:cOrder%
	EndSql
	
	/*
	cFiltro := "SELECT BD7_FILIAL, BD7_CODPLA, BD7_OPELOT, BD7_NUMLOT, "
	cFiltro += "BD7_CODRDA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_CODPAD, BD7_CODPRO,"
	cFiltro += "BD7_SEQUEN, Sum(BD7_VLRPAG) AS VLRPAG, "+cNameBD6+".R_E_C_N_O_ AS REGBD6, SUM(BD6_QTDPRO) AS QTDPRO, "
	cFiltro += "BD6_TIPGUI, BD6_PROREL, BD6_ORIMOV, BD6_BLOCPA, BD6_NUMFAT, "
	cFiltro += "BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_NUMLOT, SUM(BD6_VLRTPF) AS VLRTPF, BD6_SEQPF "
	cFiltro += "FROM " + cNameBD7 + " BD7, " + cNameBD6 + ", " + cNameSE2 + " SE2 "
	cFiltro += "WHERE BD7.BD7_FILIAL='"+xFilial("BD7")+"' "
	cFiltro += "AND BD7_CODOPE = '" + cCodInt + "' "
	cFiltro += "AND BD7_FASE IN ("+cFase+") "
	cFiltro += "AND BD7_SITUAC IN ("+cSituac+") "
	cFiltro += "AND BD7_BLOPAG <> '1' "
	cFiltro += "AND BD7.D_E_L_E_T_ = ' ' "
	cFiltro += "AND BD6_FILIAL = '"+xFilial("BD6")+"' "
	cFiltro += "AND BD6_CODOPE = BD7.BD7_CODOPE "
	cFiltro += "AND BD6_CODLDP = BD7.BD7_CODLDP "
	cFiltro += "AND BD6_CODPEG = BD7.BD7_CODPEG "
	cFiltro += "AND BD6_NUMERO = BD7.BD7_NUMERO "
	cFiltro += "AND BD6_ORIMOV = BD7.BD7_ORIMOV "
	cFiltro += "AND BD6_SEQUEN = BD7.BD7_SEQUEN "
	cFiltro += "AND BD6_CODPRO = BD7.BD7_CODPRO "
	cFiltro += "AND BD6_OPEUSR = '" + cCodInt + "' "
	cFiltro += "AND BD6_CODEMP = '" + cCodEmp + "' "
	cFiltro += "AND BD6_MATRIC = '" + cMatric + "' "
	cFiltro += "AND BD6_TIPREG = '" + cTipReg + "' "
	cFiltro += "AND BD6_DIGITO = '" + cDigito + "' "
	cFiltro += "AND BD6_BLOCPA <> '1' "
	cFiltro += "AND BD6_QUACOB <> '1' "  // Desconsidera a guia que foi comprada e paga no ato
	If !empty(cEmpIntS)
	cFiltro += " AND BD6_CODEMP NOT IN ("+cEmpIntS+") "
	Endif
	cFiltro += " AND "+ cNameBD6+".D_E_L_E_T_ = ' ' "
	
	cFiltro += "AND E2_FILIAL  = '"+xFilial("SE2")+"' "
	cFiltro += "AND ((E2_ANOBASE >= '"+cAnoIni+"' AND E2_MESBASE >= '"+cMesIni+"') "
	cFiltro += "AND  (E2_ANOBASE <= '"+cAnoFim+"' AND E2_MESBASE <= '"+cMesFim+"')) "
	cFiltro += "AND E2_ORIGEM  = 'PLSMPAG' "
	cFiltro += "AND E2_TIPO    = 'FT' "
	cFiltro += "AND E2_PLOPELT = BD7_OPELOT "
	cFiltro += "AND E2_PLLOTE  = BD7_NUMLOT "
	cFiltro += "AND E2_CODRDA  = BD7_CODRDA "
	cFiltro += "AND SE2.D_E_L_E_T_ = ' ' "
	
	cFiltro += "GROUP BY BD7_CODPAD, BD7_CODPRO, BD7_SEQUEN, BD7_FILIAL, BD7_CODPLA, BD7_OPELOT, BD7_NUMLOT, "
	cFiltro += " BD7_CODRDA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, "
	cFiltro += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_BLOCPA, BD6_NUMFAT, "
	cFiltro += " BD6_TIPGUI, BD6_PROREL, BD6_ORIMOV, "+cNameBD6+".R_E_C_N_O_, BD6_NUMLOT, BD6_SEQPF "
	cFiltro += " ORDER BY BD7_CODPAD, BD7_CODPRO "
	*/
	
EndIf

//*************************************************************************************************************
// Relacionamento entre os campos da BDH e BD6 para calculo da co-participacao
/*
BDH->BDH_STATUS := cStatus
BDH->BDH_OPEFAT := cOpeFat
BDH->BDH_NUMFAT := cNumFat
BDH->BDH_PREFIX := cPrefixo
BDH->BDH_NUMTIT := cTitulo
BDH->BDH_PARCEL := cParcela
BDH->BDH_TIPTIT := cTipoTit

BD6->BD6_STAFAT := cStatus
BD6->BD6_OPEFAT := cOpeFat
BD6->BD6_NUMFAT := cNumFat
BD6->BD6_PREFIX := cPrefixo
BD6->BD6_NUMTIT := cTitulo
BD6->BD6_PARCEL := cParcela
BD6->BD6_TIPTIT := cTipoTit

BD5->BD5_STAFAT := cStatus
BD5->BD5_OPEFAT := cOpeFat
BD5->BD5_NUMFAT := cNumFat
BD5->BD5_PREFIX := cPrefixo
BD5->BD5_NUMTIT := cTitulo
BD5->BD5_PARCEL := cParcela
BD5->BD5_TIPTIT := cTipoTit

BE4->BE4_STAFAT := cStatus
BE4->BE4_OPEFAT := cOpeFat
BE4->BE4_NUMFAT := cNumFat
BE4->BE4_PREFIX := cPrefixo
BE4->BE4_NUMTIT := cTitulo
BE4->BE4_PARCEL := cParcela
BE4->BE4_TIPTIT := cTipoTit
*/

//**************************************************************************************************************
//log bd6
nHorIni := Seconds()

BD6QRY->(DBEval( {|| nQtd ++ }))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua - Ambulatorial                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BarGauge2Set(nQtd)

aProcSip := {}
BD6QRY->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6 totalizado por produto - Ambulatorial                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !BD6QRY->(eof())
	
	nRecupe := 0
	
	//Trata situacao de pagamento de Rda parametrizada para nao receber
	nCusto := 0
	nCusto := BD6QRY->VLRPAG
	If nCusto == 0
		BD6QRY->(DbSkip())
		Loop
	Endif
	
	nHorIni := Seconds()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG2(STR0021 + BD6QRY->BD7_CODPRO)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodPad := BD6QRY->BD7_CODPAD
	cCodPsa := BD6QRY->BD7_CODPRO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na BD5 para obter dados da guia e classifica-la de acordo      ³
	//³ com o atendimento do paciente. Internacao ou Ambulatorial                ³
	//³ compatibilizar a classificacao da guia BD5 com a classificacao da        ³
	//³ natureza saude BF0 REGATE                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Usa BEGINSLQ
	If BD6QRY->BD6_ORIMOV == '1' //1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a guia e do tipo internacao e nao processa a mesma        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BD5->(FieldPos("BD5_REGATE")) > 0 .and. BD5->(FieldPos("BD5_REGFOR")) > 0  //caso o campo nao exista ele nao executa esse item
			
			cWhere := " BD5_CODLDP = '" +  BD6QRY->BD6_CODLDP + "' AND "
			cWhere += " BD5_CODPEG = '" +  BD6QRY->BD6_CODPEG + "' AND "
			cWhere += " BD5_NUMERO = '" +  BD6QRY->BD6_NUMERO + "' "
			cWhere := "%" + cWhere + "%"
			
			BeginSql Alias "TMPBD5"
				
				SELECT BD5_REGFOR, BD5_REGATE, BD5.R_E_C_N_O_ AS RECNOBD5
				FROM %table:BD5% BD5
				WHERE BD5.BD5_FILIAL =  %xfilial:BD5% AND
				BD5.%NotDel% AND
				%Exp:cWhere%
			EndSql
			
			TMPBD5->(DbGoTop())
			While !TMPBD5->(EOF())
				cFilIA := IIf(Empty(TMPBD5->BD5_REGFOR),TMPBD5->BD5_REGATE,TMPBD5->BD5_REGFOR)
				If cFilIA == "1" //1=Procedimento executado em regime de internacao Internacao ou 2=Ambulatorial
					cRegAte := "1"
				EndIf
				TMPBD5->(DbSkip())
			Enddo
			TMPBD5->(DbCloseArea())
		ElseIf BD6QRY->BD6_ORIMOV == '2' //1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros
			cRegAte := "2"      // Procedimento executado em regime ambulatorial
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva valores                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nEventos := BD6QRY->QTDPRO
	
	//Tratar por outra funcao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva valores                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BD6QRY->VLRTPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1" .AND. !Empty(BD6QRY->BD6_SEQPF) .AND. !Empty(BD6QRY->BD6_NUMLOT)
		nRecupe := BD6QRY->VLRTPF
	Else
		nRecupe := 0
	Endif
	
	nGrp := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no array dos tipos de tabelas.... 						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosVet := aScan(aVetTam,{|u| u[1] == cCodPad})
	
	If nPosVet == 0
		BD6QRY->(DbSkip())
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura todos os niveis conforme tipo de procedimento...		      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nTmp:=1 to len(aVetTam[nPosVet][3])
		cPsaAnt := cCodPsa
		
		If ExistBlock("PL950PSA")
			cCodPsa := ExecBlock("PL950PSA",.F.,.F.,{BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,cCodPad,cCodPsa})
		EndIf
		
		i := aScan(aNTRP,{|x| x[20] == cRegAte .and. x[19] == cCodPad .and. x[6] == cCodPsa })
		
		If i > 0
			nGrp := i
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acumula valores no procedimento                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aNTRP[i,13] += nEventos
			aNTRP[i,14] += nCusto
			aNTRP[i,15] += nRecupe
			
			nCodaNTRP  := aNTRP[i,2]
			nPosNatSup := aNTRP[i,18]                      //Codigo superior desse item da natureza
			cCodNatSup := aNTRP[nPosNatSup,1]
			
			//Indica que este item nao é um grupo a ser apresentado na NTRP e deve ser indicado em grupo superior
			If aNTRP[i,21]
				cCodNatSup := aNTRP[i,2]
			Else
				cCodNatSup := aNTRP[i,1]
			EndIf
			
			
			nPos1 := aScan(aProcBI3[nPosArray,8],{|x| x[1] == cCodNatSup})   //ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})] == '2'
			
			If nPos1 > 0
				For nX = 1 to len(aProcBI3[nPosArray,8,nPos1,2])
					If nIdade >= aProcBI3[nPosArray,8,nPos1,2,nX,1] .and. nIdade <= aProcBI3[nPosArray,8,nPos1,2,nX,2]
						aProcBI3[nPosArray,8,nPos1,2,nX,3] += nEventos
						aProcBI3[nPosArray,8,nPos1,2,nX,4] += nCusto
						aProcBI3[nPosArray,8,nPos1,2,nX,5] += nRecupe
						aProcBI3[nPosArray,8,nPos1,2,nX,7] += 1          //Numero de Eventos (coluna F)- dividir pelo numero de dias
					EndIf
				Next nX
			Else
				ApMsgAlert("Natureza nao encontrada no array aFXetaria:" + nCodaNTRP + " , Procedimento: " + cRegAte+cCodPsa+cCodPad ) //"Nao existe estrutura SIP cadastrada. Verifique."
			EndIf
		Endif
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona vetor somente qdo for ambulatorial                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	i := 0
	iTmp := 0
	lAchou := .F.
	
	If nGRP == 0
		nPosaCri := aScan(aCriticas,{|u| u[1] == cCodPad+cCodPsa})
		If  nPosaCri == 0
			Aadd(aCriticas, {cCodPad+cCodPsa,"Procedimento nao encontrado em Natureza de Saude"} )
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD6QRY->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD6QRY->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLS950Rel ºAutor  ³ Luzio Tavares      º Data ³ 27/02/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio da Nota Tecnica                                   ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR950                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLS950Rel()
Local lPrinter

Private cTitulo    := OemToAnsi("ANEXO II-A")
Private cSubTitulo := "Dados Estatisticos da Nota Tecnica de Registro de produto"
Private cTitulo2   := OemToAnsi("Tabela de Item de despesa")
Private lEnd	   := .F.
Private nLayout    := 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas pelo Objeto TMSPrinter					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nlin	:= 2900
Private nPagina := 0
Private oPrint
Private nPixels := 22
Private nLinA4  := 0
Private nColA4  := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Fontes											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont1	 := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)          // Fonte o Titulo Negrito
Private oFont10  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont10n := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont2   := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)          // Fonte do Sub-Titulo
Private oFont02n := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)          // Negrito
Private oFont3   := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont06	:= TFont():New("Arial",06,08,,.T.,,,,.T.,.F.)           // Normal


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Objeto TMSPrinter								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint := TMSPrinter():New(OemToAnsi(cTitulo) )
oPrint:SetLandscape()   //-- Paisagem

if nLayout ==2
	oPrint:SetPaperSize(9)// Papél A4
Elseif nLayout ==3
	oPrint:SetPaperSize(1)// Papél Carta
Else
	oPrint:SetPaperSize(14) //Papel Oficio2 216 x 330mm / 8 1/2 x 13in
Endif

// Verifica se existe alguma impressora configurada para Impressao Grafica
lPrinter := oPrint:IsPrinterActive()

PrintPag(oPrint)

//-- Visualiza antes de Imprimir
oPrint:Preview()

Return

Static Function PrintPag( oPrint)
Local nI
Local nX
Local nColI   := 0

Local nLinMax
Local nColMax
Local nLinIni := 0		// Linha Lateral (inicial) Esquerda
Local nColIni := 0  	// Coluna Lateral (inicial) Esquerda
Local nColA4  := 0
Local nCol2A4 := 0
Local nPos    := 0

Local nLinha := 0
Local cColA  := ""
Local cColB  := ""
Local nColC  := 0
Local nColD  := 0
Local nColE  := 0
Local nColF  := 0
Local nColG  := 0
Local nColH  := 0
Local nColI2  := 0
Local nColJ  := 0
Local nColK  := 0
Local nColL  := 0
Local nColM  := 0
Local nColN  := 0
Local nColO  := 0
Local nColP  := 0
Local nColQ  := 0
Local nColR  := 0
Local nColS  := 0
Local nColT  := 0
Local cNatSaude := ""

nLinIni := 0
nColIni := 0
nLinA4  := 0
nColA4  := 0

If nLayout  == 1 // Ofício 2
	nLinMax := 2435
	nColMax := 3705	//3765
Elseif nLayout == 2   // Papél A4
	nLinMax	:=	2375
	nColMax	:=	3370 //3365
Else //Carta
	nLinMax	:=	2435
	nColMax	:=	3175
Endif

oPrint:StartPage()

If nLayout == 2 // Papél A4
	nColA4  := -0335
	nCol2A4 := -0180
Elseif nLayout == 3// Carta
	nColA4  := -0530
	nCol2A4 := -0180
Endif

// Imprime cada Item de despesas Assistencial contida no array
For nPos:= 1 To Len(aProcBI3)   //Numero de Eventos (coluna F)- dividir pelo numero de dias
	cTitulo    := OemToAnsi("ANEXO II-A")
	cSubTitulo := "Dados Estatisticos da Nota Tecnica de Registro de produto"
	cTitulo2   := OemToAnsi("Tabela de Item de despesa")
	
	nLinha := 0
	cColA  := ""
	cColB  := ""
	nColC  := 0
	nColD  := 0
	nColE  := 0
	nColF  := 0
	nColG  := 0
	nColH  := 0
	nColI2  := 0
	nColJ  := 0
	nColK  := 0
	nColL  := 0
	nColM  := 0
	nColN  := 0
	nColO  := 0
	nColP  := 0
	nColQ  := 0
	nColR  := 0
	nColS  := 0
	nColT  := 0
	
	nPixels := 22
	
	nLin := 2900 //-- Forca a Quebra da pagina por Produto
	
	If nLin >= 2350
		R950Cabec(Nil,Nil,cTitulo,,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
	EndIf
	
	For nX:= 1 To Len(aProcBI3[nPos,8])
		
		If lEnd
			R950Box(0050,2350,OemToAnsi("CANCELADO PELO OPERADOR"),,.T.,1) //-- CANCELADO PELO OPERADOR
			Exit
		EndIf
		
		If nLin >= 2350
			R950Cabec(Nil,Nil,cTitulo,,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
		EndIf
		
		cNatSaude := OemToAnsi(aProcBI3[nPos,8,nX,3])
		
		CabAnIIA(nLinIni,nColIni,cNatSaude)//-- Impressao do Cabecalho das colunas do anexo II - A
		
		For nI:= 1 To Len(aProcBI3[nPos,8,nX,2])
			If lEnd
				R950Box(0050,2350,OemToAnsi("CANCELADO PELO OPERADOR"),,.T.,1) //-- CANCELADO PELO OPERADOR
				Exit
			EndIf
			
			If nLin >= 2350
				R950Cabec(Nil,Nil,cTitulo,,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
				
				CabAnIIA(nLinIni,nColIni,cNatSaude)//-- Impressao do Cabecalho das colunas do anexo II - A
				
			EndIf
			
			nColI := 0050
			nTamanho := (Len("Linha")*nPixels)
			nColFin  := nColI + 100
			nLinha := StrZero(nI,2,0)
			R950Box(nColI,nColFin,nLinha,,.F.,2,oFont3,.F.)
			
			nColI  := nColFin
			nTamanho := Len("12345678901234567890")*nPixels
			nColFin  := nColI + nTamanho
			cColA := OemToAnsi(aProcBI3[nPos,3])
			R950Box(nColI,nColFin,cColA,,.F.,2,oFont3,.F.)   // Nome do produto
			
			nColI  := nColFin
			nTamanho := Len("123456789012")*nPixels
			nColFin  := nColI + nTamanho
			cColB := OemToAnsi(Iif(!Empty(AllTrim(aProcBI3[nPos,4])),aProcBI3[nPos,4],"999999999"))
			R950Box(nColI,nColFin,cColB,,.F.,2,oFont3,.F.)  //Registro do Produto
			
			nColI  := nColFin
			nTamanho := Len("Idade Inicial")*nPixels
			nColFin  := nColI + nTamanho
			nColC := aProcBI3[nPos,8,nX,2,nI,1]
			R950Box(nColI,nColFin,Transform(nColC,"@E 999"),,.F.,2,oFont3,.T.)
			
			nColI  := nColFin
			nTamanho := Len("Idade Inicial")*nPixels
			nColFin  := nColI + nTamanho
			nColD := aProcBI3[nPos,8,nX,2,nI,2]
			R950Box(nColI,nColFin,Transform(nColD,"@E 999"),,.F.,2,oFont3,.T.)
			
			//Numero de Expostos
			nColE := aProcBI3[nPos,8,nX,2,nI,6]
			nColI  := nColFin
			nTamanho := Len(Transform(99999999,"@E 99999999"))*nPixels
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,Transform(nColE,"@E 99999999"),,.F.,2,oFont3,.T.)
			
			//Numero de Eventos
			nColF    := aProcBI3[nPos,8,nX,2,nI,7]
			nColI    := nColFin
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,Transform(nColF,"@E 99999999"),,.F.,2,oFont3,.T.)
			
			//Frequencia de Utilizacao
			nColG := (nColF/nColE)
			nColI  := nColFin
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,Transform(nColG,"@E 99999999"),,.F.,2,oFont3,.T.)
			
			//Total de Depsesas assitencial
			nColH  := aProcBI3[nPos,8,nX,2,nI,4]
			nColI  := nColFin
			nTamanho := Len(Transform(9999999999,"@E 9,999,999,999.99"))*nPixels
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,Transform(nColH,"@E 9,999,999,999.99"),,.F.,2,oFont3,.T.)
			
			//Valor medio do item de despesas assistencial
			nColI2 := (nColH/nColF)
			nColI  := nColFin
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,Transform(ncolI2,"@E 9,999,999,999.99"),,.F.,2,oFont3,.T.)
			
			//Despesa Assitencial por Exposto
			nColJ := (nColG / nColI2)
			nColI  := nColFin
			nColFin  := nColI + nTamanho
			R950Box(nColI,nColFin,TransForm(nColJ,"@E 9,999,999,999.99"),,.F.,2,oFont3,.T.)
			
			nLin += 70
			nLinIni := nLin
			
			aProcBI3[nPos,10,nI,1] := aProcBI3[nPos,8,nX,2,nI,1]   // Idade inicial
			aProcBI3[nPos,10,nI,2] := aProcBI3[nPos,8,nX,2,nI,2]   // Idade final
			aProcBI3[nPos,10,nI,3] := aProcBI3[nPos,8,nX,2,nI,3]   //
			aProcBI3[nPos,10,nI,4] += aProcBI3[nPos,8,nX,2,nI,4]   // Despesa Assistencial por Exposto
			aProcBI3[nPos,10,nI,5] += aProcBI3[nPos,8,nX,2,nI,5]   // Recuperacao de co-participacao
			aProcBI3[nPos,10,nI,6] += aProcBI3[nPos,8,nX,2,nI,6]
			aProcBI3[nPos,10,nI,7] += aProcBI3[nPos,8,nX,2,nI,7]
			aProcBI3[nPos,10,nI,8] += aProcBI3[nPos,8,nX,2,nI,8]
		Next
	Next
	
	cTitulo    := OemToAnsi("ANEXO II-B")
	cSubtitulo := "Dados Estatisticos da Nota Tecnica de Registro de produto - Total"
	cTitulo2   := "TABELA DE TOTAIS"
	
	nLin := 2900
	
	If nLin >= 2350
		R950Cabec(Nil,Nil,OemToAnsi(cTitulo),,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
	EndIf
	
	nPixels := 20
	CabAnIIB(nLinIni,nColIni)//-- Impressao do Cabecalho das colunas do anexo II - B
	
	For nI := 1 to len(aProcBI3[nPos,10])
		cLinha := StrZero(nI,2,0)
		nColI := 0050   ///nColFin
		nTamanho := (Len("Linha")*nPixels)+0010
		nColFin  := nColI + 100  //nColI + nTamanho + 0010
		R950Box(nColI,nColFin,cLinha,,.F.,2,oFont2,.F.)
		
		nColI  := nColFin
		nTamanho := Len("12345678901234567890")*nPixels
		nColFin  := nColI + nTamanho
		cColA := aProcBI3[nPos,2]
		R950Box(nColI,nColFin,cColA,,.F.,2,oFont2,.F.)
		
		nColI    := nColFin
		nTamanho := Len("123456789012")*nPixels
		nColFin  := nColI + nTamanho // + 0010
		cColB := aProcBI3[nPos,4]
		R950Box(nColI,nColFin,cColB,,.F.,2,oFont2,.F.)  //No. Registro do Plano
		
		nColI    := nColFin
		nTamanho := Len("Inicial")*nPixels
		nColFin  := nColI + nTamanho //+ 0010
		nColC    := aProcBI3[nPos,10,nI,1]
		R950Box(nColI,nColFin,Transform(nColC,"@E 999"),,.F.,2,oFont2,.T.)  //Idade Inicial
		
		nColI  := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColD    := aProcBI3[nPos,10,nI,2]
		R950Box(nColI,nColFin,Transform(nColD,"@E 999"),,.F.,2,oFont2,.T.)  //,Len("Idade Inicial"))  // Idade Final
		
		nColI  := nColFin
		nTamanho := Len(Transform(999999999999,"@E 9,999,999,999.99"))*nPixels
		nColFin  := nColI + nTamanho //+ 0010
		nColE    := aProcBI3[nPos,10,nI,4]
		R950Box(nColI,nColFin,Transform(nColE,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesa Assitencial por Exposto
		
		nColI  := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColF    := aProcBI3[nPos,10,nI,5]
		R950Box(nColI,nColFin,Transform(nColF,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Recuperacao de Co-Participacao
		
		nColI  := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColG    := 0
		R950Box(nColI,nColFin,Transform(nColG,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Recuperacao de Seguro
		
		nColI  := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColH    := 0
		R950Box(nColI,nColFin,Transform(nColH,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Recuperacao de Co-Seguro e Re-Seguro
		
		nColI    := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColI2   := (nColE-nColF-nColG-nColH)
		R950Box(nColI,nColFin,Transform(nColI2,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesa Assistencial Liquida por Exposoto
		
		nColI    := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColJ    := 0
		R950Box(nColI,nColFin,Transform(nColJ,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Margem se segurancao estatisitica por Exposto
		
		nColI  := nColFin
		nColFin  := nColI + nTamanho //+ 0010
		nColK    := (nColI2+nColJ)
		R950Box(nColI,nColFin,Transform(nColK,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesa Assistencial Liquida por Exposto com Margem
		
		nLin += 70
	Next
	
	// Imprime	o segundo quadro totalizador do anexo II-B
	If nLin >= 2350
		R950Cabec(Nil,Nil,OemToAnsi(cTitulo),,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
	EndIf
	
	CabAnIIB2(nLinIni,nColIni)
	
	For nI := 1 to len(aProcBI3[nPos,10])
		// Imprime	o segundo quadro totalizador do anexo II-B
		If nLin >= 2350
			R950Cabec(Nil,Nil,OemToAnsi(cTitulo),,.T.,OemToAnsi(aProcBI3[nPos,5])) //-- Impressao do Cabecalho da pagina
			
			CabAnIIB2(nLinIni,nColIni)
		EndIf
		
		nColI := 0050   ///nColFin
		nTamanho := (Len("Linha")*nPixels)
		nColFin  := nColI + 0100
		nLinha := StrZero(nI,2,0)
		R950Box(nColI,nColFin,nLinha,,.F.,2,oFont2,.F.)
		
		nColI  := nColFin
		nTamanho := Len("12345678901234567890")*nPixels
		nColFin  := nColI + nTamanho
		cColA    := aProcBI3[nPos,3]
		R950Box(nColI,nColFin,cColA,,.F.,2,oFont2,.F.)
		
		nColI  := nColFin
		nTamanho := Len("123456789012")*nPixels
		nColFin  := nColI + nTamanho
		cColB    := aProcBI3[nPos,4]
		R950Box(nColI,nColFin,cColB,,.F.,2,oFont2,.F.)  //No. Registro do Plano
		
		nColI  := nColFin
		nTamanho := Len("Inicial")*nPixels
		nColFin  := (nColI + nTamanho) - 0030
		nColC    := aProcBI3[nPos,10,nI,1]
		R950Box(nColI,nColFin,Transform(nColC,"@E 999"),,.F.,2,oFont2,.T.)  //Idade Inicial
		
		nColI    := nColFin
		nColFin  := (nColI + nTamanho) - 0030
		nColD    := aProcBI3[nPos,10,nI,2]
		R950Box(nColI,nColFin,Transform(nColD,"@E 999"),,.F.,2,oFont2,.T.)  //,Len("Idade Inicial"))  // Idade Final
		
		nColI    := nColFin
		nTamanho := Len(Transform(9999999999,"@E 9,999,999,999.99"))*nPixels
		nColFin  := (nColI + nTamanho)  - 0020
		nColL    := aProcBI3[nPos,10,nI,8]
		R950Box(nColI,nColFin,Transform(nColL,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //No de Beneficiarios
		
		nColI    := nColFin
		nColFin  := (nColI + nTamanho)  - 0020
		nColM    := 0
		R950Box(nColI,nColFin,Transform(nColM,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesa de comercializacao por Beneficiario
		
		nColI  := nColFin
		nColFin  := (nColI  + nTamanho)  - 0020
		nColN    := 0
		R950Box(nColI,nColFin,Transform(nColN,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Outras Despesas da Carteira de Planos por Beneficiario
		
		nColI  := nColFin
		nColFin  := (nColI + nTamanho)  - 0020
		nColO    := 0
		R950Box(nColI,nColFin,Transform(nColO,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesas Administrativas
		
		nColI  := nColFin
		nColFin  := (nColI + nTamanho)  - 0020
		nColP    := 0
		R950Box(nColI,nColFin,Transform(nColP,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Prestacao de Outros Servicos por Beneficiario
		
		nColI  := nColFin
		nColFin  := (nColI + nTamanho)  - 0020
		nColQ    := (nColK+nColM+nColN+nColO+nColP)
		R950Box(nColI,nColFin,Transform(nColQ,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Despesa total por beneficiario
		
		nColI  := nColFin
		nColFin  := (nColI + nTamanho)  - 0020
		nColR    := 0
		R950Box(nColI,nColFin,Transform(nColR,"@E 9,999,999,999.99"),,.F.,2,oFont2,.T.)  //Valor da Margem de lucro por beneficiario
		
		nColI  := nColFin
		nTamanho := Len(Transform(999,"@E 999.99"))*nPixels
		nColFin  := (nColI + nTamanho)  - 0020
		nColS    := 0
		R950Box(nColI,nColFin,Transform(nColS,"@E 999.99"),,.F.,2,oFont2,.T.)  //Ajuste
		
		nColI  := nColFin
		nTamanho := Len(Transform(999999,"@E 999,999.99"))*nPixels
		nColFin  := (nColI + nTamanho)  - 0020
		nColT    := (nColQ+nColR+nColS)
		R950Box(nColI,nColFin,Transform(nColT,"@E 999,999.99"),,.F.,2,oFont2,.T.)  //Valor comercial da Mensalidade
		
		nLin += 70
		nLinIni := nLin
	Next
	
	oPrint:EndPage()	// Finaliza a pagina
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ 950Cabec ³ Autor Luzio Tavares           ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho padrao para relatorios graficos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao da coluna para impressao do cTexto         ³±±
±±³          ³ ExpC2 = Texto a ser impresso	                              ³±±
±±³          ³ ExpC3 = Titulo do Relatorio                                ³±±
±±³          ³ ExpO4 = Fonte para impressao do cTexto                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R950Cabec(nCol,cTexto,cTitulo,oFontT,lPaisagem,cAbrang)
Local cFileLogo	:= ""
local nColIni := 0

Default nCol	  := 0
Default cTexto	  := ""
Default cTitulo   := ""
Default oFontT    := oFont10
Default lPaisagem := .F.
Default cAbrang   := ""

nColIni := nCol

If (If(lPaisagem,(nLin >= 2350),(nLin >= 2900)))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cabecalho da Pagina					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPagina > 0
		oPrint:EndPage() 	//-- Encerra a pagina anterior
	EndIf
	nPagina++ //-- Variavel Private
	oPrint:StartPage()	//-- Inicia uma nova pagina
	oPrint:Line(50,50,50,If(lPaisagem,3181,2350))
	oPrint:Say(065, nColIni + 1852 + IIf(nLayout == 2 .Or. nLayout == 3,nColA4+230,nColA4), cTitulo, oFont1,,,, 2)
	oPrint:Say(110, nColIni + 1852 + IIf(nLayout == 2 .Or. nLayout == 3,nColA4+230,nColA4), cSubtitulo, oFont02n,,,, 2)
	oPrint:Line(200,50,200,If(lPaisagem,3181,2351))
	oPrint:Say(065,If(lPaisagem,2830,2000),OemToAnsi("Folha....: ")	+ StrZero(nPagina,3),oFont10) 	//
	oPrint:Say(110,If(lPaisagem,2830,2000),OemToAnsi("DT.Ref..: ")	+ Dtoc(dDataBase),oFont10) 		//
	oPrint:Say(160,If(lPaisagem,2830,2000),OemToAnsi("Emissao.: ")	+ Dtoc(Date()),oFont10) 		//
	cFileLogo += "LGRL"+SM0->M0_CODIGO+".BMP"
	oPrint:SayBitmap(70,60,cFileLogo,474,117) //-- Logotipo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do texto					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin := 200

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta para a proxima linha			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin += 50
oPrint:Say(nLin, 050,"CNPJ da Operadora:               "+Transform(SM0->M0_CGC,pesqpict([SA1],[A1_CGC])) ,oFont2)
nLin += 50
oPrint:Say(nLin, 050,"Periodo de Analise:              "+DtoC(dDatIni)+" a "+DtoC(dDatFim),oFont2)
nLin += 50
oPrint:Say(nLin, 050,"Abrangencia do preco do produto: "+cAbrang,oFont2)
nLin += 50
oPrint:Say(nLin, 050,"Regiao:                          "+"Unica",oFont2)

nLin += 80

oPrint:Say(nLin, 050,cTitulo2,oFont02n)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ 950Box() ³ Autor ³ Luzio Tavares         ³ Data ³03/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Box para Textos			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao inicial da coluna para criacao do Box      ³±±
±±³          ³ ExpN2 = Posicao final da coluna para criacao do Box        ³±±
±±³          ³ ExpC3 = Texto da 1a. linha do Box                          ³±±
±±³          ³ ExpC4 = Texto da 2a. linha do Box                          ³±±
±±³          ³ ExpL5 = Quebra para proxima linha apos a impressao do Box  ³±±
±±³          ³         (.T. Com  Quebra / .F. Sem Quebra)                 ³±±
±±³          ³ ExpN6 = Tipo do Box : 									  ³±±
±±³          ³                      1 - Linha de Cabecalho                ³±±
±±³          ³                      2 - Linha Unica Simples               ³±±
±±³          ³                      3 - Linha de Detalhe                  ³±±
±±³          ³                      4 - Somente Texto                     ³±±
±±³          ³ ExpO7 = Fonte para impressao do Texto                      ³±±
±±³          ³ ExpL8 = Se .T. realiza o alinhamento do cTexto1 a Direita. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function R950Box(nCol1,nCol2,cTexto1,cTexto2,lQuebra,nTipo,oFontB,lAlinDir,lCentraliza)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Fontes											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Local oFont10n	 := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)

Default nCol1	 := 0
Default nCol2	 := 0
Default cTexto1  := ""
Default cTexto2  := ""
Default lQuebra  := .T.
Default nTipo    := 3
Default oFontB   := oFont10
Default lAlinDir := .F.
Default lCentraliza := .F.

If nLin >= 2900
	R950Cabec(Nil,Nil,OemToAnsi(cTitulo)) //-- Impressao do Cabecalho da pagina
EndIf

If nTipo == 1  //-- Linha de Cabecalho
	oPrint:Box(nLin,nCol1,nLin+55,nCol2)
	oPrint:Box(nLin+5,nCol1+5,nLin+50,nCol2-5)
	oPrint:Say(nLin+10,((nCol2-nCol1)/2)-((Len(alltrim(cTexto1))/2)*20),cTexto1,oFont10n)
ElseIf nTipo == 2 //-- Linha Unica Simples
	oPrint:Box(nLin,nCol1,nLin + 0069,nCol2)
	If lAlinDir //-- Alinhamento a Direita
		oPrint:Say(nLin+7,nCol2-30-TamTexto(Alltrim(cTexto1)),AllTrim(cTexto1),oFontB)
	Else
		If lCentraliza //-- Centralziado
			oPrint:Say(nLin+7,((nCol2-nCol1)/2)-((Len(alltrim(cTexto1))/2)*20),cTexto1,oFontB)
		Else
			oPrint:Say(nLin+7,nCol1+10,cTexto1,oFontB)
		EndIf
	EndIf
ElseIf nTipo == 3 //-- Linha de Detalhe
	oPrint:Box(nLin,nCol1,nLin+100,nCol2)
	oPrint:Say(nLin+10,nCol1+10,cTexto1,oFont10n)
	oPrint:Say(nLin+50,nCol1+10,cTexto2,oFont10)
ElseIf nTipo == 4 //-- Somente Texto
	oPrint:Say(nLin+7,nCol1,cTexto1,oFontB)
ElseIf nTipo == 5 //-- Somente Texto e Centralziado
	oPrint:Say(nLin+7,((nCol2-nCol1)/2)-((Len(alltrim(cTexto1))/2)*20),cTexto1,oFontB)
EndIf
If lQuebra //-- Quebra Linha
	If nTipo == 1
		nLin += 60	//-- Cabecalho
	ElseIf nTipo == 2
		nLin += 50	//-- Unica Simples
	ElseIf nTipo == 3
		nLin += 110	//-- Detalhe
	ElseIf nTipo == 4
		nLin += 50 //-- Somente Texto
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TamTexto | Autor ³ Luzio Tavares         ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recupera o tamanho de uma string em pixels                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TamTexto(cTexto)
Local nSize := 0
Local nx
Local aSize := {{17.241,2.692,15.241,13.692}}

For nx := 1 to Len(cTexto)
	If Substr(cTexto,nx,1)=="." .Or. Substr(cTexto,nx,1)=="," .or.  Substr(UPPER(cTexto),nx,1)=="I"
		nSize += aSize[1,2]
	ElseIf Substr(cTexto,nx,1)$"abcdefghijklmnopqrstuvxyzw"
		nSize += aSize[1,4]
	ElseIf Substr(UPPER(cTexto),nx,1)$"ABCDEFGHIJKLMNOPQRSTUVXWYZ""
		nSize += aSize[1,3]
	Else
		nSize += aSize[1,1]
	EndIf
Next
Return nSize

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TamTexto | Autor ³ Luzio Tavares         ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recupera o tamanho de uma string em pixels                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabAnIIA(nLinIni,nColIni,cNatSaude)

nLinIni := nLin
oPrint:box(nLinIni + 0080, nColIni + 0050, nLinIni + 0350, nColIni + 3010)

oPrint:box(nLinIni + 0080, nColIni + 0050, nLinIni + 0350, nColIni + 0150)
oPrint:Say(nLinIni + 0130, nColIni + 0060,"No.",oFont2)
oPrint:Say(nLinIni + 0160, nColIni + 0060,"de",oFont2)
oPrint:Say(nLinIni + 0200, nColIni + 0060,"Linha",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 0150, nLinIni + 0130, nColIni + 1426)
oPrint:Say(nLinIni + 0090, nColIni + 0160,"Dados Do Plano",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 1426, nLinIni + 0130, nColIni + 3010)
oPrint:Say(nLinIni + 0090, nColIni + 1436,"Item de Despesa Assistencial: "+cNatSaude,oFont2)

oPrint:box(nLinIni + 0130, nColIni + 0150, nLinIni + 0350, nColIni + 0590)
oPrint:Say(nLinIni + 0140, nColIni + 0160,"Nome do Plano",oFont2)

oPrint:Line(nLinIni + 0280, nColIni + 0150, nLinIni + 0280, nColIni + 3010)
oPrint:Say(nLinIni + 0310, nColIni + 0160,"A",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 0590, nLinIni + 0350, nColIni + 0854)
oPrint:Say(nLinIni + 0140, nColIni + 0600,"No. De Registro",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 0600,"do Plano",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 0600,"B",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 0854, nLinIni + 0350, nColIni + 1426)
oPrint:Say(nLinIni + 0140, nColIni + 0864,"Faixas Etarias",oFont2)

oPrint:Line(nLinIni + 0200, nColIni + 0854, nLinIni + 0200, nColIni + 1426)

oPrint:box(nLinIni + 0200, nColIni + 0854, nLinIni + 0350, nColIni + 1140)
oPrint:Say(nLinIni + 0220, nColIni + 0864,"Idade Inicial",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 0864,"C",oFont2)

oPrint:box(nLinIni + 0200, nColIni + 1140, nLinIni + 0350, nColIni + 1426)
oPrint:Say(nLinIni + 0220, nColIni + 1150,"Idade Final",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 1150,"D",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1426, nLinIni + 0350, nColIni + 1602)
oPrint:Say(nLinIni + 0140, nColIni + 1436,"No. de",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1436,"Expostos",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 1436,"E",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1602, nLinIni + 0350, nColIni + 1778)
oPrint:Say(nLinIni + 0140, nColIni + 1610,"No. de",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1610,"Eventos",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 1610,"F",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1778, nLinIni + 0350, nColIni + 1954)
oPrint:Say(nLinIni + 0140, nColIni + 1788,"Frequencia",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1788,"de",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 1788,"Utilizacao",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 1788,"G = F / E",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1954, nLinIni + 0350, nColIni + 2306)
oPrint:Say(nLinIni + 0140, nColIni + 1964,"Total de",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1964,"Despesa",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 1964,"Assistencial",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 1964,"H",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2306, nLinIni + 0350, nColIni + 2658)
oPrint:Say(nLinIni + 0140, nColIni + 2316,"Valor Medio do",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 2316,"Item de Despesa",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2316,"Assistencial",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 2316,"I = H / F",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2658, nLinIni + 0350, nColIni + 3010)
oPrint:Say(nLinIni + 0140, nColIni + 2668,"Despesa",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 2668,"Assistencial por",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2668,"Exposto",oFont2)
oPrint:Say(nLinIni + 0310, nColIni + 2668,"J = G x I = H / E",oFont2)

nLinIni += 0350
nLin := nLinIni

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TamTexto | Autor ³ Luzio Tavares         ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recupera o tamanho de uma string em pixels                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabAnIIB2(nLinIni,nColIni)
nLinIni := nLin
nColIni := 0000    //0050

oPrint:box(nLinIni + 0080, nColIni + 0050, nLinIni + 0170, nColIni + 0150)   //2900)
oPrint:Say(nLinIni + 0090, nColIni + 0060,"No.de",oFont2)  //0130
oPrint:Say(nLinIni + 0130, nColIni + 0060,"Linha",oFont2)   //0160

oPrint:box(nLinIni + 0080, nColIni + 0150, nLinIni + 0170, nColIni + 1310)
oPrint:Say(nLinIni + 0100, nColIni + 0160,"Dados Do Plano",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 1310, nLinIni + 0170, nColIni + 3390)
oPrint:Say(nLinIni + 0100, nColIni + 1320,"Total dos Itens de Despesas",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 2810, nLinIni + 0170, nColIni + 3110)
oPrint:Say(nLinIni + 0100, nColIni + 2820,"Lucro",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 3110, nLinIni + 0170, nColIni + 3210)
oPrint:Say(nLinIni + 0100, nColIni + 3120,"Ajuste",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 3210, nLinIni + 0170, nColIni + 3390)
oPrint:Say(nLinIni + 0100, nColIni + 3220,"Mensalidade",oFont2)
//***************************************************************************************************************
oPrint:box(nLinIni + 0170, nColIni + 0050, nLinIni + 0340, nColIni + 0150)

oPrint:box(nLinIni + 0170, nColIni + 0150, nLinIni + 0340, nColIni + 0550)
oPrint:Say(nLinIni + 0180, nColIni + 0160,"Nome do Plano",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 0550, nLinIni + 0340, nColIni + 0790)
oPrint:Say(nLinIni + 0180, nColIni + 0560,"No. De Registro",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 0560,"do Plano",oFont2)                   //usar funcao para centralizar

oPrint:box(nLinIni + 0170, nColIni + 0790, nLinIni + 0340, nColIni + 1010)
oPrint:Say(nLinIni + 0180, nColIni + 0800,"Faixas Etarias",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 1010, nLinIni + 0340, nColIni + 1310)
oPrint:Say(nLinIni + 0180, nColIni + 1080,"No. de",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 1080,"Beneficiarios",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 1310, nLinIni + 0340, nColIni + 2210)
oPrint:Say(nLinIni + 0180, nColIni + 1320,"Despesas nao Assistenciais por Beneficiarios",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 2210, nLinIni + 0340, nColIni + 2510)
oPrint:Say(nLinIni + 0180, nColIni + 2220,"Prestacao de",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2220,"outros",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 2220,"Servicos por",oFont2)
oPrint:Say(nLinIni + 0300, nColIni + 2220,"Beneficiario",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 2510, nLinIni + 0340, nColIni + 2810)
oPrint:Say(nLinIni + 0180, nColIni + 2520,"Despesa Total",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2520,"por",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 2520,"Beneficiario",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 2810, nLinIni + 0340, nColIni + 3110)
oPrint:Say(nLinIni + 0180, nColIni + 2820,"Valor da",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2820,"Margem de",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 2820,"Lucro por",oFont2)
oPrint:Say(nLinIni + 0300, nColIni + 2820,"Beneficiario",oFont2)

oPrint:box(nLinIni + 0170, nColIni + 3110, nLinIni + 0340, nColIni + 3210)

oPrint:box(nLinIni + 0170, nColIni + 3210, nLinIni + 0340, nColIni + 3390)
oPrint:Say(nLinIni + 0180, nColIni + 3220,"Valor",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 3220,"Comercial da",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 3220,"Mensalidade",oFont2)
//****************************************************************************************************************
oPrint:box(nLinIni + 0340, nColIni + 0050, nLinIni + 0510, nColIni + 0150)
oPrint:box(nLinIni + 0340, nColIni + 0150, nLinIni + 0510, nColIni + 0550)
oPrint:box(nLinIni + 0340, nColIni + 0550, nLinIni + 0510, nColIni + 0790)

oPrint:box(nLinIni + 0340, nColIni + 0790, nLinIni + 0510, nColIni + 900)
oPrint:Say(nLinIni + 0350, nColIni + 0800,"Idade",oFont2)
oPrint:Say(nLinIni + 0390, nColIni + 0800,"Inicial",oFont2)

oPrint:box(nLinIni + 0340, nColIni + 0900, nLinIni + 0510, nColIni + 1010)
oPrint:Say(nLinIni + 0350, nColIni + 0910,"Idade",oFont2)
oPrint:Say(nLinIni + 0390, nColIni + 0910,"Final",oFont2)

oPrint:box(nLinIni + 0340, nColIni + 1010, nLinIni + 0510, nColIni + 1310)  //No. de beneficiarios

oPrint:box(nLinIni + 0340, nColIni + 1310, nLinIni + 0510, nColIni + 1910)  // Demais despesas da carteira de Plano
oPrint:Say(nLinIni + 0350, nColIni + 1320,"Demais Despesas da Carteira de",oFont2)
oPrint:Say(nLinIni + 0390, nColIni + 1320,"Planos",oFont2)

oPrint:box(nLinIni + 0340, nColIni + 1910, nLinIni + 0510, nColIni + 2210)
oPrint:Say(nLinIni + 0350, nColIni + 1920,"Despesas",oFont2)
oPrint:Say(nLinIni + 0390, nColIni + 1920,"Administrativas",oFont2)
oPrint:Say(nLinIni + 0430, nColIni + 1920,"por",oFont2)
oPrint:Say(nLinIni + 0470, nColIni + 1920,"Beneficiario",oFont2)

oPrint:box(nLinIni + 0340, nColIni + 2210, nLinIni + 0510, nColIni + 2510)   //Prestacao de Outros Servicos por Beneficiario
oPrint:box(nLinIni + 0340, nColIni + 2510, nLinIni + 0510, nColIni + 2810)   //Despesa Total por beneficiario
oPrint:box(nLinIni + 0340, nColIni + 2810, nLinIni + 0510, nColIni + 3110)   //Valor da Margem de Lucro por Beneficiario
oPrint:box(nLinIni + 0340, nColIni + 3110, nLinIni + 0510, nColIni + 3210)   //Ajuste
oPrint:box(nLinIni + 0340, nColIni + 3210, nLinIni + 0510, nColIni + 3390)   //Valor comercial da mensalidade
//*****************************************************************************************************************
oPrint:box(nLinIni + 0510, nColIni + 0050, nLinIni + 0710, nColIni + 0150)   //No. de linha
oPrint:box(nLinIni + 0510, nColIni + 0150, nLinIni + 0710, nColIni + 0550)   //Nome do plano
oPrint:box(nLinIni + 0510, nColIni + 0550, nLinIni + 0710, nColIni + 0790)   //No. de Registro
oPrint:box(nLinIni + 0510, nColIni + 0790, nLinIni + 0710, nColIni + 0900)   //Idade Inicial
oPrint:box(nLinIni + 0510, nColIni + 0900, nLinIni + 0710, nColIni + 1010)   // Idade final
oPrint:box(nLinIni + 0510, nColIni + 1010, nLinIni + 0710, nColIni + 1310)  //No. de beneficiarios

oPrint:box(nLinIni + 0510, nColIni + 1310, nLinIni + 0710, nColIni + 1610)  // Demais despesas da carteira de Plano
oPrint:Say(nLinIni + 0520, nColIni + 1320,"Despesas de",oFont2)
oPrint:Say(nLinIni + 0560, nColIni + 1320,"Comercializacao",oFont2)
oPrint:Say(nLinIni + 0600, nColIni + 1320,"por beneficiario",oFont2)

oPrint:box(nLinIni + 0510, nColIni + 1610, nLinIni + 0710, nColIni + 1910)   //Outras Despesas da Carteira de Planos por Beneficiario
oPrint:Say(nLinIni + 0520, nColIni + 1620,"Outras",oFont2)
oPrint:Say(nLinIni + 0560, nColIni + 1620,"Despesas da",oFont2)
oPrint:Say(nLinIni + 0600, nColIni + 1620,"Carteira de",oFont2)
oPrint:Say(nLinIni + 0640, nColIni + 1620,"Planos por",oFont2)
oPrint:Say(nLinIni + 0670, nColIni + 1620,"Beneficiario",oFont2)

oPrint:box(nLinIni + 0510, nColIni + 1910, nLinIni + 0710, nColIni + 2210)   //Despesas Administrativas por Beneficiario
oPrint:box(nLinIni + 0510, nColIni + 2210, nLinIni + 0710, nColIni + 2510)   //Prestacao de outros servicos por Beneficiario
oPrint:box(nLinIni + 0510, nColIni + 2510, nLinIni + 0710, nColIni + 2810)   //Despesa Total por Beneficiario
oPrint:box(nLinIni + 0510, nColIni + 2810, nLinIni + 0710, nColIni + 3110)   //Valor da Margem de Lucro por beneficiario
oPrint:box(nLinIni + 0510, nColIni + 3110, nLinIni + 0710, nColIni + 3210)   //Ajuste
oPrint:box(nLinIni + 0510, nColIni + 3210, nLinIni + 0710, nColIni + 3390)   //Valor comercial da mensalidade
//****************************************************************************************************************

//			nLin := nLinIni + 0740    //1220   //0740   //nLinIni
nLinIni += 0710
nLin := nLinIni

R950Box(0050,0150,"",,.F.,2,oFont2,.F.)
R950Box(0150,0550,"A",,.F.,2,oFont2,.F.)
R950Box(0550,0790,"B",,.F.,2,oFont2,.F.)
R950Box(0790,0900,"C",,.F.,2,oFont2,.F.)
R950Box(0900,1010,"D",,.F.,2,oFont2,.F.)
R950Box(1010,1310,"L",,.F.,2,oFont2,.F.)
R950Box(1310,1610,"M",,.F.,2,oFont2,.F.)
R950Box(1610,1910,"N",,.F.,2,oFont2,.F.)
R950Box(1910,2210,"O",,.F.,2,oFont2,.F.)
R950Box(2210,2510,"P",,.F.,2,oFont2,.F.)
R950Box(2510,2810,"Q = K+M+N+O+P",,.F.,2,oFont2,.F.)
R950Box(2810,3110,"R",,.F.,2,oFont2,.F.)
R950Box(3110,3210,"S",,.F.,2,oFont2,.F.)
R950Box(3210,3390,"T = Q+R+S",,.F.,2,oFont2,.F.)

nLin += 70

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TamTexto | Autor ³ Luzio Tavares         ³ Data ³28/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recupera o tamanho de uma string em pixels                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabAnIIB(nLinIni,nColIni)

nLinIni := nLin
nColIni := 0

oPrint:box(nLinIni + 0080, nColIni + 0050, nLinIni + 0400, nColIni + 0150)   //2900)
oPrint:Say(nLinIni + 0130, nColIni + 0060,"No.",oFont2)  //0130
oPrint:Say(nLinIni + 0160, nColIni + 0060,"de",oFont2)   //0160
oPrint:Say(nLinIni + 0200, nColIni + 0060,"Linha",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 0150, nLinIni + 0130, nColIni + 1390)
oPrint:Say(nLinIni + 0090, nColIni + 0200,"Dados Do Plano",oFont2)

oPrint:box(nLinIni + 0080, nColIni + 1390, nLinIni + 0130, nColIni + 3310)
oPrint:Say(nLinIni + 0090, nColIni + 1400,"Total dos Itens de Despesas",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 0150, nLinIni + 0400, nColIni + 0550)
oPrint:Say(nLinIni + 0140, nColIni + 0160,"Nome do Plano",oFont2)

oPrint:Line(nLinIni + 0340, nColIni + 0150, nLinIni + 0340, nColIni + 3310)

oPrint:Say(nLinIni + 0360, nColIni + 0170,"A",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 0550, nLinIni + 0400, nColIni + 0790)
oPrint:Say(nLinIni + 0140, nColIni + 0570,"No. De Registro",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 0570,"do Plano",oFont2)    //sar funcao para centralizar
oPrint:Say(nLinIni + 0360, nColIni + 0600,"B",oFont2)

oPrint:Line(nLinIni + 0200, nColIni + 0790, nLinIni + 0200, nColIni + 1070)

oPrint:box(nLinIni + 0130, nColIni + 0790, nLinIni + 0400, nColIni + 1070)
oPrint:Say(nLinIni + 0140, nColIni + 0800,"Faixas Etarias",oFont2)

oPrint:box(nLinIni + 0200, nColIni + 0790, nLinIni + 0500, nColIni + 0930)
oPrint:Say(nLinIni + 0210, nColIni + 0800,"Idade",oFont2)
oPrint:Say(nLinIni + 0250, nColIni + 0800,"Inicial",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 0850,"C",oFont2)

oPrint:box(nLinIni + 0200, nColIni + 0930, nLinIni + 0400, nColIni + 1070)
oPrint:Say(nLinIni + 0210, nColIni + 0940,"Idade",oFont2)
oPrint:Say(nLinIni + 0250, nColIni + 0940,"Final",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 0940,"D",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1070, nLinIni + 0400, nColIni + 1390)
oPrint:Say(nLinIni + 0140, nColIni + 1080,"Despesa",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1080,"Assistencial",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 1080,"por Exposto",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 1080,"E",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1390, nLinIni + 0400, nColIni + 1710)
oPrint:Say(nLinIni + 0140, nColIni + 1400,"Recuperacao",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1400,"de Co-",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 1400,"Participacao",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 1600,"F",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 1710, nLinIni + 0400, nColIni + 2030)
oPrint:Say(nLinIni + 0140, nColIni + 1720,"Recuperacao",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 1720,"de Seguro",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 1720,"G",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2030, nLinIni + 0400, nColIni + 2350)
oPrint:Say(nLinIni + 0140, nColIni + 2040,"Recuperacao de",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 2040,"Resseguro e",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2040,"Co-seguro",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 2040,"H",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2350, nLinIni + 0400, nColIni + 2670)
oPrint:Say(nLinIni + 0140, nColIni + 2360,"Despesa",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 2360,"Assistencial",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2360,"Liquida por",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 2360,"Exposto",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 2360,"I = H / F",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2670, nLinIni + 0400, nColIni + 2990)
oPrint:Say(nLinIni + 0140, nColIni + 2680,"Margem de",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 2680,"Seguranca",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 2680,"Estatistica",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 2680,"por Exposto",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 2680,"I = H / F",oFont2)

oPrint:box(nLinIni + 0130, nColIni + 2990, nLinIni + 0400, nColIni + 3310)
oPrint:Say(nLinIni + 0140, nColIni + 3000,"Despesa Assitencial",oFont2)
oPrint:Say(nLinIni + 0180, nColIni + 3000,"Liquida por Expoxto",oFont2)
oPrint:Say(nLinIni + 0220, nColIni + 3000,"com Margem de",oFont2)
oPrint:Say(nLinIni + 0260, nColIni + 3000,"Seguranca Estatisitica",oFont2)
oPrint:Say(nLinIni + 0300, nColIni + 3000,"por Exposto",oFont2)
oPrint:Say(nLinIni + 0360, nColIni + 3000,"K = I + J",oFont2)

nLinIni += 0400
nLin := nLinIni

Return()
