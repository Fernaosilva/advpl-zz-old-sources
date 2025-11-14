#INCLUDE "plsm135.ch"
#include "PROTHEUS.CH"
        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSM135  ³ Autor ³ HELIO F R LECCHI      ³ Data ³ 13/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do resumo para entrega do RDC 28 a ANS             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSM135()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSM135()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   nOpca 		:= 0 
Local   i
Local   aDadUsr     := {}  
Local   aSays 		:= {}, aButtons := {}
LOCAL   aCabec      := {	{"Idade.","@!",40},;						//01
							{"Consultas","@!",150},;			//02
							{"* Exames Compl. (grupo 1)","@!",150},;	//03
							{"* Exames Compl. (grupo 2)","@!",150},;	//04
							{"* Terapias (grupo 1)","@!",150},;			//05
							{"* Terapias (grupo 2)","@!",150},;			//06
							{"Outros Proc. Ambulatoriais","@!",150},;	//07
							{"Internacoes","@!",150},;					//08
							{"Demais Desp. Assistenciais","@!",150},;	//09
							{"Co-Partic","@!",100},;					//10
							{"Num Benef","@!",100} }					//11

LOCAL   aCabecR     := {	{"Idade.","@!",40},;						//01
							{"Num Benef","@!",100},;					//02
							{"Receitas","@!",100},;						//03
							{"Despesas","@!",100} }						//04
Local 	aNat		:={}
Local   nQtdMes		:= 0
Local 	nI			:= 0
Private aVetTam     := {}
Private cCadastro 	:= STR0001 //"Geracao do Resumo para entrega do RDC 28 a ANS"
Private cPerg       := "PLM135"
Private aProcBR8	:={}
Private aProcBA1
Private aProcBI3
Private aProcRDCE   := {}
Private aProcRDCV   := {} 
Private aProcRDCR   := {} //Grava as Receitas
Private aProcRes    := {}
Private aProcResR   := {} //Anexo Receita x Despesa
Private aCriticas   := {}
Private aUsuIdade   := {}
Private aUsuSip		:= {}
Private cEmpIntS	:= ""
Private nIndiceE    := 0
Private aSipExpR    := {}
Private nPosRdc     := 0
Private nCodASip    := 0
Private lGerarLog   := .F.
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
AADD(aSays,STR0002) //"Efetua a geracao do resumo mensal do RDC 28 para entrega a ANS, baseado nas definicoes"
AADD(aSays,STR0003) //"da tabela de Naturezas de Saude."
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
	cMatIni  := mv_par07
	cMatFim  := mv_par08
	nReproc  := mv_par09
	nPlano   := mv_par10
	nGrupo   := mv_par11
	nCalcVl  := mv_par12 
	cProdIni := mv_par13 
	cDir	 := mv_par14
	cCodLanc := mv_par15
	cSegInt  := AllTrim(mv_par16)
	cNatCons := mv_par17
	cNatExG1 := mv_par18
	cNatExG2 := mv_par19
	cNatTer1 := mv_par20
	cNatTer2 := mv_par21
	cNatOuPr := mv_par22
	cNatInte := mv_par23
	cNatDDes := mv_par24
	nLogDad  := mv_par25
		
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
	BF0->(DbSetOrder(3)) 	// Naturezas de Saude - cabecalho
	For nI := 1 to len(aNat)
		If BF0->(MsSeek(xFilial("BF0")+cGrupo+aNat[nI,1]))

			While !BF0->(EoF()) .and. Alltrim(xFilial("BF0")+cGrupo+aNat[nI,1]) == AllTrim(BF0->(BF0_FILIAL+BF0_GRUGEN+BF0_CODSUP))
				
				&(aNat[nI,2]) += ","+BF0->BF0_CODIGO
				
				BF0->(DbSkip())			
			EndDo	
		
		EndIf
	Next 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna a qtde de meses para fazer a divisao							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQtdMes := PLS135MES(cAnoIni,cMesIni,cAnoFim,cMesFim,"M")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ja houve processamento para os parametros informados no      ³
	//³ BDZ - Resumo de Apuracao Mensal                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lOk := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define variaveis                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    Private hHorIni := time()
	Private aSIP      := {}
	Private iCodSup   := 1
	Private iCodigo   := 2
	Private iDescri   := 3
	Private iNivel    := 4
	Private iTipGui   := 5
	Private iCodPsa   := 6
	Private iQtdCar   := 7
	Private iUniCar   := 8
	Private iDiasExp  := 9
	Private iDiasCar  := 10
	Private iQtdBen   := 11
	Private iExpostos := 12
	Private iEventos  := 13
	Private iCusto    := 14
	Private iRecupe   := 15
	Private iProc     := 16
	Private iSeq      := 17
	Private iProxSup  := 18
	Private iCodPad   := 19
	Private cCodPad   := ""
	Private cMvObtMat := GetNewPar("MV_PLOBTMT","'8 '")    // Formata parametro para uso na clausula IN
	Private cMvNasViv := GetNewPar("MV_PLNSVIV","'3','4'") // Formata parametro para uso na clausula IN
	Private cIteTbPdr := "0"  // Item na Tabela Padrao

	//inicia arrays
	aProcBA1 := {}	
	aProcBI3 := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Prepara vetor aSip com estrutura do SIP 								   ³
	//³ Monta vetor conforme Grupo Gerencial selecionado e calcula suas Carencias  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msAguarde( {|| Pls135Prep() }, STR0004,"", .T.) //"Preparando ambiente ..."
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se conseguiu montar o vetor aSip                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  len(aSIP) < 2
		ApMsgAlert(STR0005) //"Nao existe estrutura SIP cadastrada. Verifique."
		Return
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa geracao do resumo do SIP                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Proc2BarGauge( { || PLS135PROC()},STR0006 + cMesFim + "/" + cAnoFim,STR0007,"")  //"Gerando resumo RDC 28 - Mes - "###"Processando..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva estrutura aSip em arquivo txt apenas para conferencia              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStruc := {}
	aadd(aStruc,{"CAMPO","C",339,0})
	cTrb   := CriaTrab(aStruc,.T.)
	DbUseArea(.T.,,cTrb,"Dados",.T.)

	Dados->(DbAppend())
	cCampo := "          ;Consultas        ;;	            ;Exames Compl. (grupo 1);;        ;Exames Compl. (grupo 2);;        ;Terapias (grupo 1);;  	          ;Terapias (grupo 2);; 	    ;Outros Proc. Ambulatoriais;;     ;Internações;;	                ;Demais Desp. Assistenciais;;     ;Co-part    ;NumBenef"
	Dados->CAMPO := cCampo
	Dados->(MsUnLock())
	
	For i := 1 to 10
		If i = 1
			cCampo := "(0 - 18)  "
			//TRANSFORM(,"@E 9999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 2
			cCampo := "(19 - 23)  "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 3
			cCampo := "(24 - 28) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 4
			cCampo := "(29 - 33) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 5
			cCampo := "(34 - 38) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 6
			cCampo := "(39 - 43) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 7
			cCampo := "(44 - 48) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 8
			cCampo := "(49 - 53) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 9
			cCampo := "(54 - 58) "
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Elseif i = 10
			cCampo := "(59 - 999)"
			cCampo += ";" + TRANSFORM(aProcRDCE[i,2],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,2]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,3]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,3],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,4]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,5]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,4],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,6]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,7]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,5],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,8]/nQtdMes),"@E 99999999.99")  +";"+ TRANSFORM((aProcRDCV[i,9]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,6],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,10]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,11]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,7],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,12]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,13]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,8],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,14]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,15]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(aProcRDCE[i,9],"@E 999999.99") +";"+ TRANSFORM((aProcRDCV[i,16]/nQtdMes),"@E 99999999.99") +";"+ TRANSFORM((aProcRDCV[i,17]/nQtdMes),"@E 99999999.99")
			//cCampo += ";" + TRANSFORM(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
			cCampo += ";" + TRANSFORM(((aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3))/nQtdMes),"@E 99999999.99")+";"+ TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 99999999.99")
		Endif
	
		Dados->(DbAppend())
		Dados->CAMPO := cCampo
		Dados->(MsUnLock())
		cCampo := ""	
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo texto                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDir  := alltrim(cDir)
	If  len(cDir) > 0 .and. ;
	    right(cDir,1) <> "\"
	    cDir += "\"
	Endif    
	cFile := cDir+"RDC28AII.TXT"
	DbSelectArea("Dados")
	Copy To &cFile SDF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha a area e exclui o arquivo para que possa ser criado o novo	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Dados->(DbCloseArea())
	Ferase(cTrb)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva Arquivo texto com Receita x Despesa					             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStruc := {}
	aadd(aStruc,{"CAMPO","C",340,0})
	cTrb   := CriaTrab(aStruc,.T.)
	DbUseArea(.T.,,cTrb,"Dados",.T.)

	Dados->(DbAppend())
	cCampo := "Faixa Etaria         ; Nro Usuarios    ; Receitas        ; Despesas      	  "
	Dados->CAMPO := cCampo
	Dados->(MsUnLock())
	
	For i := 1 to 10
		If i = 1
			cCampo := "(0 - 18)        "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 2
			cCampo := "(9 - 23)        "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 3
			cCampo := "(24 - 28)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 4
			cCampo := "(29 - 33)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 5
			cCampo := "(34 - 38)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 6
			cCampo := "(39 - 43)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 7
			cCampo := "(44 - 48)       "                               
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 8
			cCampo := "(49 - 53)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 9
			cCampo := "(54 - 58)       "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Elseif i = 10                                       
			cCampo := "(59 - 999)      "
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,19]/nQtdMes),"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM(aProcRDCR[i,2],"@E 999999999.99")
			cCampo += "     ;" + TRANSFORM((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ; 
							     aProcRDCV[i,15]+aProcRDCV[i,17]),"@E 999999999.99")
		Endif	
	
		Dados->(DbAppend())
		Dados->CAMPO := cCampo
		Dados->(MsUnLock())
		cCampo := ""	
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo texto                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDir  := alltrim(cDir)
	If  len(cDir) > 0 .and. ;
	    right(cDir,1) <> "\"
	    cDir += "\"
	Endif    
	cFile := cDir+"RDC28RxD.TXT"
	DbSelectArea("Dados")
	Copy To &cFile SDF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha a area e exclui o arquivo para que possa ser criado o novo	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Dados->(DbCloseArea())
	Ferase(cTrb)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de tempo de processamento                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMsg := STR0008 + chr(13) //"Geracao do resumo do RDC 28 concluido."
	cMsg += chr(13)
	cMsg += STR0009 + hHorIni + STR0010 + time() //"     Inicio: "###"     Fim: "
	msgalert(cMsg,STR0011) //"Fim do processamento"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe tela com valores do processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For i := 1 to 10
		If i = 1
			aadd(aProcRes,{"0 - 18",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 2
			aadd(aProcRes,{"19 - 23",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 3
			aadd(aProcRes,{"24 - 28",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 4
			aadd(aProcRes,{"29 - 33",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 5
			aadd(aProcRes,{"34 - 38",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 6
			aadd(aProcRes,{"39 - 43",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 7
			aadd(aProcRes,{"44 - 48",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 8
			aadd(aProcRes,{"49 - 53",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 9
			aadd(aProcRes,{"54 - 58",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Elseif i = 10
			aadd(aProcRes,{"59 - 999",Str(aProcRDCE[i,2]) +"  -  "+ Str((aProcRDCV[i,2]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,3]/nQtdMes)),  ;
			Str(aProcRDCE[i,3]) +"  -  "+ Str((aProcRDCV[i,4]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,5]/nQtdMes)),   ;
			Str(aProcRDCE[i,4]) +"  -  "+ Str((aProcRDCV[i,6]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,7]/nQtdMes)),   ;
			Str(aProcRDCE[i,5]) +"  -  "+ Str((aProcRDCV[i,8]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,9]/nQtdMes)),   ;
			Str(aProcRDCE[i,6]) +"  -  "+ Str((aProcRDCV[i,10]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,11]/nQtdMes)), ;
			Str(aProcRDCE[i,7]) +"  -  "+ Str((aProcRDCV[i,12]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,13]/nQtdMes)), ;
			Str(aProcRDCE[i,8]) +"  -  "+ Str((aProcRDCV[i,14]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,15]/nQtdMes)), ;
			Str(aProcRDCE[i,9]) +"  -  "+ Str((aProcRDCV[i,16]/nQtdMes)) +"  -  "+ Str((aProcRDCV[i,17]/nQtdMes)), ;
			Str(aProcRDCV[i,18]/((aProcRDCE[i,2]+aProcRDCE[i,3]+aProcRDCE[i,4])/3)),Str((aProcRDCV[i,19]/nQtdMes)) })
		Endif
		
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe tela com valores do processamento Receita x Despesa           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i := 1 to 10
		If i = 1
			aadd(aProcResR,{"0 - 18",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 2
			aadd(aProcResR,{"19 - 23",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 3
			aadd(aProcResR,{"24 - 28",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 4
			aadd(aProcResR,{"29 - 33",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 5
			aadd(aProcResR,{"34 - 38",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 6
			aadd(aProcResR,{"39 - 43",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 7
			aadd(aProcResR,{"44 - 48",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 8
			aadd(aProcResR,{"49 - 53",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 9
			aadd(aProcResR,{"54 - 58",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Elseif i = 10
			aadd(aProcResR,{"59 - 999",Str(aProcRDCV[i,19]/nQtdMes),aProcRDCR[i,2], ;
			Str((aProcRDCV[i,3]+aProcRDCV[i,5]+aProcRDCV[i,7]+aProcRDCV[i,9]+aProcRDCV[i,11]+aProcRDCV[i,13]+ ;
			aProcRDCV[i,15]+aProcRDCV[i,17])) })
		Endif
		
	Next
	
	PlsCriGen(aProcRes, aCabec, STR0012+cProdIni) //"Resultado...Anexo II-A e II-B Produto : "
	PlsCriGen(aProcResR, aCabecR, STR0013+cProdIni) //"Resultado...Receita x Despesa Produto : "
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS135PREP³ Autor ³ HELIO F R LECCHI      ³ Data ³ 13/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara ambiente para processar SIP                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS135PREP()                                               ³±±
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

Static Function PLS135PREP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTipo	   := ""
Local cUniCar  := ""
Local cQryBr4  := ""
Local cCodIte  := "0"
Local cNameBR4 := RetSQLName("BR4")
Local nCarenc  := 0
Local nTmpCar  := 0
Local nPosTam  := 0
Local nPos	   := 0
Local nTot     := 0
Local nCtI     := 0
Local nCtF     := 0
Local aRetCar  := {}
Local aVetTmp  := {}
Local i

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
	
	Aadd(aVetTam,{BR4QRY->BR4_CODPAD,cCodIte,aVetTmp})
	
	BR4QRY->(DbSkip())
EndDo

BR4QRY->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem de processamento                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
msProcTxt(STR0014) //"Carregando estrutura do SIP ..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta vetor com estrutura do SIP                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSIP := {}
aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
i := len(aSIP)
aSIP[i,iSeq] := i
BF0->(DbSetOrder(1)) 	// Naturezas de Saude - cabecalho
BF0->(MsSeek(xFilial("BF0")+cGrupo))

While ! BF0->(Eof()) .and. BF0->BF0_FILIAL == xFilial("BF0") .and. BF0->BF0_GRUGEN == cGrupo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msProcTxt(STR0015 + BF0->BF0_CODIGO) //"Carregando estrutura: "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca procedimentos deste subgrupo                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BF0->BF0_NIVEL <> "3"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona Grupo/SubGrupo ao vetor                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
		i := len(aSIP)
		aSIP[i,iCodSup] := BF0->BF0_CODSUP
		aSIP[i,iCodigo] := BF0->BF0_CODIGO
		aSIP[i,iDescri] := BF0->BF0_DESCRI
		aSIP[i,iNivel]  := BF0->BF0_NIVEL
		aSIP[i,iTipGui] := BF0->BF0_TIPGUI
		aSIP[i,iSeq]    := i
	Else
		BFA->(DbSetOrder(1)) 	   // Detalhes/Classificacao Saude (Detalhe)
		If ! BFA->(MsSeek(xFilial("BFA")+BF0->(BF0_GRUGEN+BF0_CODIGO)))
			If BF0->BF0_IMPRIM == "1"  //1=Sim;0=Nao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adiciona Item ao vetor  			                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
				i := len(aSIP)
				aSIP[i,iCodSup] := BF0->BF0_CODSUP
				aSIP[i,iCodigo] := BF0->BF0_CODIGO
				aSIP[i,iDescri] := BF0->BF0_DESCRI
				aSIP[i,iNivel]  := "0"
				aSIP[i,iTipGui] := BF0->BF0_TIPGUI
				aSIP[i,iSeq]    := i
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
				If  Empty(BFA->BFA_CODPSA) .or. BFA->BFA_ATIVO <> "1"
					BFA->(DbSkip())
					Loop
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa BR8 - Tabela Padrao                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ! BR8->(MsSeek(xFilial("BR8")+BFA->(BFA_CODPAD+BFA_CODPSA)))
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
					
					nPosSip := aScan(aSip,{|x| x[iCodigo] == BF0->BF0_CODIGO .and.;
	  										   x[iCodPsa] == BR8->BR8_CODPSA})
				  	If nPosSip == 0
						aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
						
						aRetCar := PlsCalCar()
						
						nTmpCar := aRetCar[1]
						cUniCar := aRetCar[2]
						
						If cUniCar $ "2,3,4" // Dias,Meses,Anos
							nTmpCar := PLSCarDias(nTmpCar,cUniCar) //Transforma em dias
						Else
							nTmpCar := 0
						Endif
						
						i := len(aSIP)
						aSIP[i,iCodSup] := BF0->BF0_CODSUP
						aSIP[i,iCodigo] := BF0->BF0_CODIGO
						aSIP[i,iDescri] := BF0->BF0_DESCRI
						aSIP[i,iNivel]  := "9" // Identifica que eh Item
						aSIP[i,iTipGui] := BF0->BF0_TIPGUI
						aSIP[i,iCodPsa] := BR8->BR8_CODPSA
						aSIP[i,iQtdCar] := nTmpCar
						aSIP[i,iUniCar] := "2" //Sempre grava em dias
						aSIP[i,iSeq]    := i
						aSIP[i,iCodPad] := BR8->BR8_CODPAD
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
						
						
							
						aRetCar := PlsCalCar()
						
						nTmpCar := aRetCar[1]
						cUniCar := aRetCar[2]
						
						If  cUniCar $ "2,3,4" // Dias,Meses,Anos
							nTmpCar := PLSCarDias(nTmpCar,cUniCar) // Transforma em dias
						Else
							nTmpCar := 0
						Endif

						If  BR8->BR8_BENUTL == "1" //Ativo	

							If nTmpCar > nCarenc
								nCarenc := nTmpCar
							Endif
							
						Endif

						nPosSip := aScan(aSip,{|x| x[iCodigo] == BF0->BF0_CODIGO .and.;
						                           x[iCodPsa] == BR8->BR8_CODPSA})						                           
						If nPosSip == 0
						
							aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
							i := len(aSIP)
							aSIP[i,iCodSup] := BF0->BF0_CODSUP
							aSIP[i,iCodigo] := BF0->BF0_CODIGO
							aSIP[i,iDescri] := BF0->BF0_DESCRI
							aSIP[i,iNivel]  := "9" //Item 
							aSIP[i,iTipGui] := BF0->BF0_TIPGUI
							aSIP[i,iCodPsa] := BR8->BR8_CODPSA
							aSIP[i,iQtdCar] := nTmpCar
							aSIP[i,iUniCar] := "2" //Sempre grava em dias
							aSIP[i,iSeq]    := i
							aSIP[i,iCodPad] := BR8->BR8_CODPAD
							
						EndIf

						BR8->(DbSkip())
					EndDo
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava carencia para este grupo/sub-grupo					  		  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosSip := aScan(aSip,{|x| x[iCodigo] == BF0->BF0_CODIGO .and.;
						                        x[iCodPsa] == BR8->BR8_CODPSA})						                           
					If nPosSip = 0
						aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
						i := len(aSIP)
						aSIP[i,iCodSup] := BF0->BF0_CODSUP
						aSIP[i,iCodigo] := BF0->BF0_CODIGO
						aSIP[i,iDescri] := BF0->BF0_DESCRI
						aSIP[i,iNivel]  := "8" //Item no aSip e Grupo/SubGrupo no BR8
						aSIP[i,iTipGui] := BF0->BF0_TIPGUI
						aSIP[i,iCodPsa] := BFA->BFA_CODPSA
						aSIP[i,iQtdCar] := nCarenc
						aSIP[i,iUniCar] := "2" //Sempre grava em dias
						aSIP[i,iSeq]    := i
						aSIP[i,iCodPad] := BFA->BFA_CODPAD
					Else
						aSIP[nPosSip,iQtdCar] := nCarenc	
					EndIf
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
//³ Salva posicao do codigo superior para agilizar atualizacao de qtd/vlr    ³
//³ nos codigos superiores nas demais rotinas do programa                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to len(aSIP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msProcTxt(STR0016 + aSIP[i,iCodigo]) //"Otimizando estrutura do SIP: "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o codigo superior                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aSIP[i,iNivel] == "1"
		aSIP[i,iProxSup] := 1
	Else
		If  ! empty(aSIP[i,iCodSup])
			nPos := aScan(aSip,{|x| x[iCodigo] == aSIP[i,iCodSup]})
			If  nPos > 0
				aSIP[i,iProxSup] := nPos
			Endif
		Endif
	Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula carencia do procedimento em dias                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to len(aSIP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	msProcTxt(STR0017 + aSIP[i,iCodigo] + " / " + aSIP[i,iCodPsa]) //"Calculando carencia: "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a carencia para o procedimento                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDiasCar := aSIP[i,iQtdCar]
	cUnCar   := aSIP[i,iUniCar]
	If  cUnCar $ "2,3,4" // Dias,Meses,Anos
		nDiasCar := PLSCarDias(nDiasCar,cUnCar) // Transforma em dias
	Else
		nDiasCar := 0
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva carencia do procedimento na tabema aSIP              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSIP[i,iDiasCar] := nDiasCar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores nos niveis superiores...                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	x := i
	While .T.
		If  aSIP[x,iProxSup] == 0
			Exit
		Endif
		x := aSIP[x,iProxSup]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se carencia do procedimento atual eh maior que    ³
		//³ a carencia do nivel superior                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  aSIP[x,iDiasCar] <  aSIP[i,iDiasCar]
			aSIP[x,iDiasCar] := aSIP[i,iDiasCar]
		Endif
	EndDo
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pls135Proc³ Autor ³ HELIO F R LECCHI      ³ Data ³ 13.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa geracao do resumo RDC 28                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Pls135Proc()                                               ³±±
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

Static Function PLS135PROC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local a,b,c
Local nI := 1
Local Ix := 0
Local cNatUsada := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria vetor com tipos de contratos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTipPla

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria vetor com grupos de beneficiarios                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aGruBen

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotBenef := 0
Private nQtdBenef := 0
Private nExpostos := 0

If     nPlano == 1
	aTipPla := { {"1","Individual/Familiar"      } }
ElseIf nPlano == 2
	aTipPla := { {"2","Coletivo sem patrocinador"} }
Else
	aTipPla := {{"1","Individual/Familiar"      },;
				{"2","Coletivo sem patrocinador"}}
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria vetor com grupos de beneficiarios                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nGrupo == 1
	aGruBen := { {"1","Beneficiarios expostos"    } }
ElseIf nGrupo == 2
	aGruBen := { {"2","Expostos nao Beneficiarios"} }
Else
	aGruBen := { {"1","Beneficiarios expostos"    },;
				 {"2","Expostos nao Beneficiarios"}}
Endif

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BarGauge1Set(9)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa cada tipo de contrato                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For a := 1 to len(aTipPla)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa cada grupo de beneficiario                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For b := 1 to len(aGruBen)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem de processamento                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProcG1("Processando: " + alltrim(aTipPla[a,2]) + " / " + alltrim(aGruBen[b,2]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula qtd de expostos                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdBenef := 0
	    aSipExpR := {}
		If ExistBlock("PL135EXP")
		    aSipExpR := ExecBlock("PL135EXP",.F.,.F.,{cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2],cEmpIntS,nIndiceE,aSipExpR})
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acumula valores...		                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else
			PLS135EXP(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])
		EndIf                  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula valores de acordo com as movimentacoes                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLS135VLR(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])
		PLS135VRE(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])
	Next
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera Variaveis						                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipPla   := ""
cGruBen   := ""
cCodigo   := ""
cCodPsa   := ""
nQtdBen   := nTotBenef
nTxMort   := 0
nCfMort   := 0
nExpostos := 0
nEventos  := 0
nCusto    := 0
nRecupe   := 0
nEveInt   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS135VRE ³ Autor ³ HELIO F R LECCHI      ³ Data ³ 17.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica valores de receita			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS135VRE(cTipPla,dTipPla,cGruBen,dGruBen)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipPla: indica o tipo de plano                            ³±±
±±³          ³          Ex: 1-Individual/Familiar                         ³±±
±±³          ³              2-Coletivo sem patrocinador                   ³±±
±±³          ³              3-Coletivo com patrocinador                   ³±±
±±³          ³ cGruBen: indica o grupo de beneficiarios                   ³±±
±±³          ³          Ex: 1-Beneficiarios expostos                      ³±±
±±³          ³              2-Expostos nao beneficiarios                  ³±±
±±³          ³              3-Beneficiarios nao expostos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLS135VRE(cTipPla,dTipPla,cGruBen,dGruBen)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNameBA1  := RetSQLName("BA1")
Local cNameBM1  := RetSQLName("BM1")
Local cNameBA3  := RetSQLName("BA3")
Local cFiltro
Local aProcSip
Local nIdade    := 0
Local nQtd		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conta registros para montagem da regua                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltroSel := " SELECT COUNT(*) QTD "

cFiltro := "FROM " + cNameBM1 + " BM1, " + cNameBA1 + " BA1, " + cNameBA3 + " BA3 "

cFiltro += " WHERE BM1_FILIAL = '" + xFilial("BM1") + "' "
cFiltro += "AND  BM1_CODINT =  '" + cOper   + "' "
cFiltro += "AND  BM1_CODEMP >= '" + cEmpIni + "' "
cFiltro += "AND  BM1_CODEMP <= '" + cEmpFim + "' "
cFiltro += "AND  BM1_MATRIC >= '" + cMatIni + "' "
cFiltro += "AND  BM1_MATRIC <= '" + cMatFim + "' "
cFiltro += "AND (BM1_ANO > '" + cAnoIni + "' OR ( BM1_ANO = '" + cAnoIni + "' AND BM1_MES  >= '" + cMesIni + "' )) "
cFiltro += "AND (BM1_ANO < '" + cAnoFim + "' OR ( BM1_ANO = '" + cAnoFim + "' AND BM1_MES  <= '" + cMesFim + "' )) "
cFiltro += " AND BM1_TIPO = '1' "
If !Empty(cCodLanc)
	cFiltro += "AND  BM1_CODTIP IN (" + cCodLanc + ") "
Endif
cFiltro += "AND  BM1.D_E_L_E_T_ = ' ' "

cFiltro += "AND  BA3_FILIAL = '"   + xFilial("BA3") + "' "
cFiltro += "AND  BA3_CODINT = BA1_CODINT "
cFiltro += "AND  BA3_CODEMP = BA1_CODEMP "
cFiltro += "AND  BA3_MATRIC = BA1_MATRIC "
cFiltro += "AND  BA3.D_E_L_E_T_ = ' ' "

cFiltro += "AND  BA1_FILIAL = '"   + xFilial("BA1") + "' "
cFiltro += "AND  BA1_CODINT = BM1_CODINT "
cFiltro += "AND  BA1_CODEMP = BM1_CODEMP "
cFiltro += "AND  BA1_MATRIC = BM1_MATRIC "
cFiltro += "AND  BA1_TIPREG = BM1_TIPREG "
cFiltro += "AND  BA1_DIGITO = BM1_DIGITO "
If ExistBlock("PL130BEN")
	cFiltro += " AND "
	cFiltro += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
Else
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Beneficiarios expostos                                                   ³
		//³ Beneficiarios da operadora que esta enviando as informacoes e tem o      ³
		//³ servico fornecido majoriatariamente pela mesma                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "1" // Beneficiarios expostos
			cFiltro += " AND (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cFiltro += "BA1_INFANS <> '0' "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Expostos nao beneficiarios                                               ³
			//³ Beneficiarios de outra operadora mas que tem o servico fornecido         ³
			//³ majoritariamente pela operadora que esta enviando as informacoes         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "2" // Expostos nao beneficiarios
			cFiltro += " AND (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Beneficiarios nao expostos                                               ³
			//³ Beneficiarios da operadora que esta enviando as informacoes que tem o    ³
			//³ servico fornecido majoriatariamente por outra operadora                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "3" // Beneficiarios nao expostos
			cFiltro += " AND (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cFiltro += "BA1_INFANS <> '0' "
	EndCase
EndIf
cFiltro += "AND  ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) "
cFiltro += "AND  BA1.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza valores por procedimento - Ambulatorial                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHorIni := Seconds()

cFiltroSel := "SELECT BM1_MATRIC, BM1_VALOR, BA1_DATNAS, BA1.R_E_C_N_O_ RECBA1 "

PLSQuery(cFiltroSel + cFiltro,"BM1QRY")

BM1QRY->(DBEval( { | | nQtd ++ }))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua - Ambulatorial                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BarGauge2Set(nQtd)
IncProcG2("Acumulando valores")

aProcSip := {}
BM1QRY->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6 totalizado por produto - Ambulatorial                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BM1QRY->(eof())

	BA1->(DbGoTo(BM1QRY->RECBA1))

	nPosSip := Ascan(aUsuSip, {|x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG)})
	
	If nPosSip = 0
		BM1QRY->(DbSkip())
		Loop	
	EndIf 
	nHorIni := Seconds()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG2("Acumulando valores de Receita para a matricula: " + BM1QRY->BM1_MATRIC)
	
	nCusto   := BM1QRY->BM1_VALOR
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PRECESSO DA RDC 28 										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nIdade := Calc_Idade(dDatFim,BM1QRY->BA1_DATNAS)
	If nLogDad = 2
	    cLogDad := "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
		cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
	    cLogdad += "Matric:"+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+";"
	    cLogDad += "Nome:"+BA1->BA1_NOMUSR+";"
	    cLogDad += "Cod Emp:"+BA1->BA1_CODEMP+";"
   		cLogDad += "Idade:"+StrZero(nIdade,3)
	    cLogDad += "Recuperação:"+TRANSFORM(nCusto,"@E 999999.99")+";"
		PlsLogFil(cLogDad,"RDC28_RECEITA.RDC")					
	EndIf			

	
	If nIdade < 19
		aProcRDCR[01,2] += nCusto
	ElseIf nIdade < 24
		aProcRDCR[02,2] += nCusto
	ElseIf nIdade < 29
		aProcRDCR[03,2] += nCusto
	ElseIf nIdade < 34
		aProcRDCR[04,2] += nCusto
	ElseIf nIdade < 39
		aProcRDCR[05,2] += nCusto
	ElseIf nIdade < 44
		aProcRDCR[06,2] += nCusto
	ElseIf nIdade < 49
		aProcRDCR[07,2] += nCusto
	ElseIf nIdade < 54
		aProcRDCR[08,2] += nCusto
	ElseIf nIdade < 59
		aProcRDCR[09,2] += nCusto
	ElseIf nIdade > 58
		aProcRDCR[10,2] += nCusto
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BM1QRY->(dbSkip())
	
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BM1QRY->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS135EXP ³ Autor ³ HELIO F R LECCHI      ³ Data ³ 13.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica qtd de expostos por natureza de saude           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS135EXP(cTipPla,dTipPla,cGruBen,dGruBen)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipPla: indica o tipo de plano                            ³±±
±±³          ³          Ex: 1-Individual/Familiar                         ³±±
±±³          ³              2-Coletivo sem patrocinador                   ³±±
±±³          ³              3-Coletivo com patrocinador                   ³±±
±±³          ³ cGruBen: indica o grupo de beneficiarios                   ³±±
±±³          ³          Ex: 1-Beneficiarios expostos                      ³±±
±±³          ³              2-Expostos nao beneficiarios                  ³±±
±±³          ³              3-Beneficiarios nao expostos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLS135EXP(cTipPla,dTipPla,cGruBen,dGruBen)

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
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
local dAuxDiaIni := dDatIni		//ctod("")
local dAuxDiaFim := dDatFim		//ctod("")

Conout("Inicio em... "+time()+" ...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o numero de expostos                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLS135EXP2(cTipPla,dTipPla,cGruBen,dGruBen,.t.,dAuxDiaIni,dAuxDiaFim,1,cSegInt)				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS135VLR ³ Autor ³ HELIO F R LECCHI      ³ Data ³ 13.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica valores por natureza de saude                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS135VLR(cTipPla,dTipPla,cGruBen,dGruBen)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipPla: indica o tipo de plano                            ³±±
±±³          ³          Ex: 1-Individual/Familiar                         ³±±
±±³          ³              2-Coletivo sem patrocinador                   ³±±
±±³          ³              3-Coletivo com patrocinador                   ³±±
±±³          ³ cGruBen: indica o grupo de beneficiarios                   ³±±
±±³          ³          Ex: 1-Beneficiarios expostos                      ³±±
±±³          ³              2-Expostos nao beneficiarios                  ³±±
±±³          ³              3-Beneficiarios nao expostos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLS135VLR(cTipPla,dTipPla,cGruBen,dGruBen)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNameBA1  := RetSQLName("BA1")
Local cNameBA3  := RetSQLName("BA3")
Local cNameBG9  := RetSQLName("BG9")
Local cNameBQC  := RetSQLName("BQC")
Local cNameBD5  := RetSQLName("BD5")
Local cNameBD6  := RetSQLName("BD6")
Local cNameBE4  := RetSQLName("BE4")
Local cNameBR8  := RetSQLName("BR8")
Local cNameBT5  := RetSQLName("BT5")
Local cFiltro   := " "
Local lAchou    := .F.
Local iTmp      := 0
Local nTotUti   := 0
Local nTotQua   := 0
Local nTotSti   := 0
Local nGrp      := 0
Local nPosVet   := 0
Local nTmp,y
Local sClaSip
Local sCodEsp
Local aProcSip
Local nPos
Local nPosaCri  := 0
Local cClaSip   := ""
Local nLBr8     := 1
Local sBQC		:= ""
Local nQtd		:= 0
Local nQtdRdc   := 0
Local cTipRdc   := ""
Local nPosRdc   := 2
Local nCodASip  := 0
Local nIdade    := 0

cFiltro := "FROM " + cNameBD6 + " BD6 , " + cNameBA3 + " BA3, " + cNameBA1 + " BA1 "

cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
cFiltro += "AND  BD6_OPEUSR =  '" + cOper   + "' "
cFiltro += "AND  BD6_CODEMP >= '" + cEmpIni + "' "
cFiltro += "AND  BD6_MATRIC >= '" + cMatIni + "' "
cFiltro += "AND  BD6_CODEMP <= '" + cEmpFim + "' "
cFiltro += "AND  BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND"	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desconsidera guias estornadas										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("PlReChvEst")
	aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.,.F.,.F.)
	cFiltro  += aRetAux[1]
Endif
//Ponto de entrada para mudanca no filtro do programa de contabilizacao de guias
If  ExistBlock("PLS130CG")
    cFiltro += ExecBlock("PLS130CG",.F.,.F.)
Else
	cFiltro += " (BD6_ANOPAG > '" + cAnoIni + "' OR ( BD6_ANOPAG = '" + cAnoIni + "' AND BD6_MESPAG  >= '" + cMesIni + "' )) AND "
	cFiltro += " (BD6_ANOPAG < '" + cAnoFim + "' OR ( BD6_ANOPAG = '" + cAnoFim + "' AND BD6_MESPAG  <= '" + cMesFim + "' ))  "
Endif
cFiltro += "AND  BD6_FASE IN ("+cFase+") "
cFiltro += "AND  BD6_SITUAC IN ("+cSituac+") "
cFiltro += "AND  BD6_TIPGUI <> '03' "
cFiltro += "AND  BD6.D_E_L_E_T_ = ' ' "

cFiltro += "AND  BA3_FILIAL = '" + xFilial("BA3") + "' "
cFiltro += "AND  BA3_CODINT = BD6_OPEUSR "
cFiltro += "AND  BA3_CODEMP = BD6_CODEMP "
cFiltro += "AND  BA3_MATRIC = BD6_MATRIC "
If  alltrim(cTipPla) == "1" // Tipo Plano = Individual/Familiar
	cFiltro +=   "AND BA3_TIPOUS = '1' " // Pessoa Fisica
Else
	cFiltro +=   "AND BA3_TIPOUS = '2' " // Pessoa Juridica
Endif
cFiltro += "AND  BA3.D_E_L_E_T_ = ' ' "

cFiltro += "AND  BA1_FILIAL = '" + xFilial("BA1") + "' "
cFiltro += "AND  BA1_CODINT = BA3_CODINT "
cFiltro += "AND  BA1_CODEMP = BA3_CODEMP "
cFiltro += "AND  BA1_MATRIC = BA3_MATRIC "
cFiltro += "AND  BA1_TIPREG = BD6_TIPREG "
cFiltro += "AND  BA1_TIPREG = BD6_TIPREG "
cFiltro += "AND  BA1_DIGITO = BD6_DIGITO "
cFiltro += "AND BA1_DATADM <= '" + dtos(dDatFim) + "' "
cFiltro += "AND BA1_DATINC <= '" + dtos(dDatFim) + "' AND "
cFiltro1 := " " 
cFiltro2 := " "                                                                                       
If ExistBlock("PL130BEN")
	cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
Else
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Beneficiarios expostos                                                   ³
		//³ Beneficiarios da operadora que esta enviando as informacoes e tem o      ³
		//³ servico fornecido majoriatariamente pela mesma                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "1" // Beneficiarios expostos
			cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cFiltro2 += "BA1_INFANS <> '0' "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Expostos nao beneficiarios                                               ³
			//³ Beneficiarios de outra operadora mas que tem o servico fornecido         ³
			//³ majoritariamente pela operadora que esta enviando as informacoes         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "2" // Expostos nao beneficiarios
			cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Beneficiarios nao expostos                                               ³
			//³ Beneficiarios da operadora que esta enviando as informacoes que tem o    ³
			//³ servico fornecido majoriatariamente por outra operadora                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "3" // Beneficiarios nao expostos
			cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cFiltro2 += "BA1_INFANS <> '0' "		
	EndCase
EndIf
cFiltro2 += "AND  ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) "
cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "

cFiltro2 += "GROUP BY BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_ORIMOV,BD6_SEQUEN, "
cFiltro2 += "         BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, "
cFiltro2 += "         BD6_VERSUB, BD6_PROREL,BD6_BLOCPA, BA1_DATNAS, BA1.R_E_C_N_O_ "
cFiltro2 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, "
cFiltro2 += "		 BD6_SUBCON, BD6_VERSUB, BD6_CODPAD, BD6_CODPRO "

//log bd6
nHorIni := Seconds()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza valores por procedimento - Ambulatorial                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHorIni := Seconds()

cFiltroSel := "SELECT BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
cFiltroSel += "SUM(BD6_QTDPRO) BD6_QTDPRO, "
cFiltroSel += "SUM(BD6_VLRPAG) VLRPAG, "
cFiltroSel += "SUM(BD6_VLRTPF) VLRPF, "
cFiltroSel += "BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BD6_PROREL,BD6_BLOCPA,BA1_DATNAS, BA1.R_E_C_N_O_ RECBA1 "

PLSQuery(cFiltroSel + cFiltro + cFiltro1 + cFiltro2,"BD6QRY")

BD6QRY->(DBEval( { | | nQtd ++ }))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua - Ambulatorial                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BarGauge2Set(nQtd)
IncProcG2("Acumulando valores")

aProcSip := {}
BD6QRY->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6 totalizado por produto - Ambulatorial                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BD6QRY->(eof())
	BA1->(DbGoTo(BD6QRY->RECBA1))
	
	nPosSip := Ascan(aUsuSip, {|x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG)})
	
	If nPosSip = 0
		BD6QRY->(DbSkip())
		Loop	
	EndIf 
	
	//Trata situacao de pagamento de Rda parametrizada para nao receber
	nCusto := 0
	nCusto := BD6QRY->VLRPAG //Pl135Cus(BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,BD6QRY->BD6_ORIMOV,BD6QRY->BD6_SEQUEN)
	If nCusto == 0                        
		BD6QRY->(DbSkip())
		Loop
	Endif
	
	nHorIni := Seconds()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG2("Acumulando valores de Custo para o procedimento: " + BD6QRY->BD6_CODPRO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodPad := BD6QRY->BD6_CODPAD
	cCodPsa := BD6QRY->BD6_CODPRO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva valores                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nEventos := BD6QRY->BD6_QTDPRO
	If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1"
		nRecupe  := BD6QRY->VLRPF
	Else
		nRecupe  := 0
	Endif
	
	nGrp     := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no array dos tipos de tabelas.... 						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosVet := aScan(aVetTam,{|u| u[1] == cCodPad})
	
	If nPosVet == 0
		BD6QRY->(DbSkip())
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura todos os niveis cfe tipo de procedimento...					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nTmp:=1 to len(aVetTam[nPosVet][3])
		cPsaAnt := cCodPsa 
		If ExistBlock("PL130PSA") 
			cCodPsa := ExecBlock("PL130PSA",.F.,.F.,{BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,cCodPad,cCodPsa})    
		EndIf
				
		i := aScan(aSip,{|x| x[iCodPsa]	 == cCodPsa })
		If  i > 0
			nGrp := i
			If aSip[i,iTipGui] == "  " // Se for == "  " eh ambulatorial
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acumula valores no procedimento                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aSIP[i,iEventos] += nEventos
				aSIP[i,iCusto]   += nCusto
				aSIP[i,iRecupe]  += nRecupe
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ PRECESSO DA RDC 28 										   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nIdade := Calc_Idade(dDatFim,BD6QRY->BA1_DATNAS)
				
				If nLogDad = 2
				    cLogDad := "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
					cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
				    cLogDad += "Tipo Atd:Ambulatorial;"
				    cLogdad += "Matric:"+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+";"
				    cLogDad += "Nome:"+BA1->BA1_NOMUSR+";"
				    cLogDad += "Cod Emp:"+BA1->BA1_CODEMP+";"
				    cLogDad += "Produto:"+cProdIni+";"
   				    cLogDad += "CODOPE:"+BD6QRY->BD6_CODOPE+";"
   				    cLogDad += "CODLDP:"+BD6QRY->BD6_CODLDP+";"
   				    cLogDad += "PEG:"+BD6QRY->BD6_CODPEG+";"
   				    cLogDad += "GUIA:"+BD6QRY->BD6_NUMERO+";"
				    cLogDad += "Proc Guia:"+cPsaAnt+";"
				    cLogDad += "Proc Analisado:"+aSIP[i,iCodPad]+"/"+aSIP[i,iCodPsa]+";"
				    cLogDad += "Nat:"+aSIP[i,iCodigo]+";"
				    cLogDad += "Idade:"+StrZero(nIdade,3)
				    cLogDad += "Eventos:"+StrZero(nEventos,4)+";"
				    cLogDad += "Custo:"+TRANSFORM(nCusto,"@E 999999.99")+";"
					PlsLogFil(cLogDad,"RDC28_CUSTO.RDC")					
				EndIf			
				//nCodASip := substr(aSIP[i,iCodigo],1,4)
				nCodASip := aSIP[i,iCodigo]
				
				If nCodASip $ cNatCons
					nPosRdc := 2
				ElseIf nCodASip $ cNatExG1
					nPosRdc := 4
				ElseIf nCodASip $ cNatExG2
						nPosRdc := 6
				ElseIf nCodASip $ cNatTer1
					nPosRdc := 8
				ElseIf nCodASip $ cNatTer2
					nPosRdc := 10					
				ElseIf nCodASip $ cNatOuPr
					nPosRdc := 12
				ElseIf nCodASip $ cNatInte
					nPosRdc := 14
				ElseIf nCodASip $ cNatDDes
					nPosRdc := 16
				Endif
				
				If nIdade < 19
					aProcRDCV[1,nPosRdc]   += nEventos
					aProcRDCV[1,nPosRdc+1] += nCusto
					aProcRDCV[1,18]        += nRecupe
				ElseIf nIdade < 24
					aProcRDCV[2,nPosRdc]   += nEventos
					aProcRDCV[2,nPosRdc+1] += nCusto
					aProcRDCV[2,18]        += nRecupe
				ElseIf nIdade < 29
					aProcRDCV[3,nPosRdc]   += nEventos
					aProcRDCV[3,nPosRdc+1] += nCusto
					aProcRDCV[3,18]        += nRecupe
				ElseIf nIdade < 34
					aProcRDCV[4,nPosRdc]   += nEventos
					aProcRDCV[4,nPosRdc+1] += nCusto
					aProcRDCV[4,18]        += nRecupe
				ElseIf nIdade < 39
					aProcRDCV[5,nPosRdc]   += nEventos
					aProcRDCV[5,nPosRdc+1] += nCusto
					aProcRDCV[5,18]        += nRecupe
				ElseIf nIdade < 44
					aProcRDCV[6,nPosRdc]   += nEventos
					aProcRDCV[6,nPosRdc+1] += nCusto
					aProcRDCV[6,18]        += nRecupe
				ElseIf nIdade < 49
					aProcRDCV[7,nPosRdc]   += nEventos
					aProcRDCV[7,nPosRdc+1] += nCusto
					aProcRDCV[7,18]        += nRecupe
				ElseIf nIdade < 54
					aProcRDCV[8,nPosRdc]   += nEventos
					aProcRDCV[8,nPosRdc+1] += nCusto
					aProcRDCV[8,18]        += nRecupe
				ElseIf nIdade < 59
					aProcRDCV[9,nPosRdc]   += nEventos
					aProcRDCV[9,nPosRdc+1] += nCusto
					aProcRDCV[9,18]        += nRecupe
				ElseIf nIdade > 58
					aProcRDCV[10,nPosRdc]   += nEventos
					aProcRDCV[10,nPosRdc+1] += nCusto
					aProcRDCV[10,18]        += nRecupe
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acumula valores nos niveis superiores...                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While .T.
					If  aSIP[i,iProxSup] == 0
						nTmp:= len(aVetTam[nPosVet][3])+1
						Exit
					Endif
					i := aSIP[i,iProxSup]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acumula valores para o nivel superior                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aSIP[i,iEventos] += nEventos
					aSIP[i,iCusto]   += nCusto
					aSIP[i,iRecupe]  += nRecupe
				EndDo
			Endif
		Endif
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona vetor somente qdo for ambulatorial                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	i := 0
	iTmp := 0
	lAchou := .F.
	While .T.
		i := aScan(aSip,{|x| x[iCodPsa] == cCodPsa})
		If  i == 0
			exit
		Else
			aSip[i,iCodPsa] := "XYZ" // Sujeira para controle
			If  aSip[i,iTipGui] == "  " // Se for == "  " eh ambulatorial
				If  lAchou
					//h MsgAlert( "Procedimento " + cCodPsa + " cadastrado em duplicidade" )
				Else
					iTmp := i
				Endif
				lAchou := .T.
			Endif
		Endif
	EndDo
	i := iTmp
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz controle criado anteriormente                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	y := 0
	While .T.
		y := aScan(aSip,{|x| x[iCodPsa] == "XYZ"})
		If  y == 0
			exit
		Else
			aSip[y,iCodPsa] := cCodPsa
		Endif
	EndDo
	
	If  nGRP == 0
		//Verifica se o procedimento ja foi gravado uma vez e nao duplica
		nPosaCri := aScan(aCriticas,{|u| u[1] == cCodPad+cCodPsa})
		If  nPosaCri == 0
			//hh msgalert("Procedimento " + Alltrim(cCodPsa) + " não previsto na estrutura do SIP.")
			Aadd(aCriticas, {cCodPad+cCodPsa,"Procedimento nao encontrado em Natureza de Saude"} )
		Endif
		BD6QRY->(dbSkip())
		Loop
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza valores de internacoes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta vetor com tipos de internacao                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aInt := {}
aadd(aInt,{"01",""})                       // Internacoes
aadd(aInt,{"02"," BE4_TIPPAR = '1' AND "}) // Parto Normal
aadd(aInt,{"03"," BE4_TIPPAR = '2' AND "}) // Parto cesarea
aadd(aInt,{"04"," BE4_ATENRN = '1' AND "}) // Atendimento ao RN na sala de parto
aadd(aInt,{"05"," BE4_TIPNAS = '3' AND "}) // Nascido prematuro
aadd(aInt,{"06"," BE4_TIPNAS = '4' AND "}) // Nascido vivo a termo
aadd(aInt,{"07"," BE4_TIPNAS = '5' AND "}) // Nascido morto
//aadd(aInt,{"14"," BE4_DTALTA <> '        ' AND "}) // Atendimentos com até 24 Horas
//aadd(aInt,{"15"," BE4_DTALTA <> '        ' AND "}) // Atendimentos com até 24 Horas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata tipos de internacoes                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For y := 1 to len(aInt)
	nCusto   := 0
	nRecupe  := 0
	nEventos := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza identificador no vetor aSip                                  ³
	//³ Se nao encontrar, nao considera este identificador                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	i := aScan(aSip,{|x| x[iTipGui] == aInt[y,1]})
	If  i == 0
		Loop
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totaliza quantidades                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro := "SELECT BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
	cFiltro += "SUM(BD6_VLRPAG) VLRPAG, "
	cFiltro += "SUM(BD6_VLRTPF) VLRPF, "
	cFiltro += "BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BD6_PROREL,BD6_BLOCPA, BA1_DATNAS, BE4_DATPRO, BE4_HORPRO, BE4_DTALTA, BE4_HRALTA,BA1.R_E_C_N_O_ RECBA1 "
	cFiltro += "FROM " + RetSQLName("BD6") + " BD6, " + RetSQLName("BE4") + " BE4, " + RetSQLName("BA3") + " BA3, " + RetSQLName("BA1") + " BA1 "
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
	cFiltro += "AND  BD6_OPEUSR =  '" + cOper   + "' "
	cFiltro += "AND  BD6_CODEMP >= '" + cEmpIni + "' "
	cFiltro += "AND  BD6_CODEMP <= '" + cEmpFim + "' "
	If ! empty(cEmpIntS)
		cFiltro += "AND BD6_CODEMP NOT IN (" + cEmpIntS + ") "	
	Endif
	cFiltro += "AND  BD6_MATRIC >= '" + cMatIni + "' "
	cFiltro += "AND  BD6_MATRIC <= '" + cMatFim + "' "
	cFiltro += " AND BD6_FASE IN ("+cFase+") "
	cFiltro += " AND BD6_SITUAC IN ("+cSituac+") AND"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desconsidera guias estornadas										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("PlReChvEst")
		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.,.F.,.F.)
		cFiltro  += aRetAux[1]
	Endif
	//Ponto de entrada para mudanca no filtro do programa de contabilizacao de guias
   	If  ExistBlock("PLS130CG")
       cFiltro += ExecBlock("PLS130CG",.F.,.F.)
   	Else
		cFiltro += " (BD6_ANOPAG > '" + cAnoIni + "' OR ( BD6_ANOPAG = '" + cAnoIni + "' AND BD6_MESPAG  >= '" + cMesIni + "' )) AND "
		cFiltro += " (BD6_ANOPAG < '" + cAnoFim + "' OR ( BD6_ANOPAG = '" + cAnoFim + "' AND BD6_MESPAG  <= '" + cMesFim + "' )) "
   	Endif
	cFiltro += "AND  BD6.D_E_L_E_T_ = ' ' "
	
	cFiltro += "AND  BE4_FILIAL = '" + xFilial("BE4") + "' "
	cFiltro += "AND  BE4_CODOPE = BD6_CODOPE "
	cFiltro += "AND  BE4_CODLDP = BD6_CODLDP "
	cFiltro += "AND  BE4_CODPEG = BD6_CODPEG "
	cFiltro += "AND  BE4_NUMERO = BD6_NUMERO AND"
	//Filtro para tratar se as guias interassam ao SIP 1=Sim;0=Nao
	IF BE4->(FieldPos("BE4_GUIAIN")) == 0
		cFiltro += ""
	Else 
		cFiltro += " BE4_GUIAIN <> '0' AND "	
	Endif                                    
    cFiltro += aInt[y,2] 
   	cFiltro += " BE4.D_E_L_E_T_ = ' ' AND "
	
	//-- FAMILIA
	cFiltro += " BA3_FILIAL = '" + xFilial("BA3") + "' "
	cFiltro += "AND  BA3_CODINT = BD6_OPEUSR "
	cFiltro += "AND  BA3_CODEMP = BD6_CODEMP "
	cFiltro += "AND  BA3_MATRIC = BD6_MATRIC "
	If  alltrim(cTipPla) == "1" // Tipo Plano = Individual/Familiar
		cFiltro +=   "AND BA3_TIPOUS = '1'  " // Pessoa Fisica
	Else
		cFiltro +=   "AND BA3_TIPOUS = '2'  " // Pessoa Juridica
	Endif

	cFiltro += "AND BA3.D_E_L_E_T_ = ' ' "
	
	//-- USUARIO
	cFiltro += "AND  BA1_FILIAL = '" + xFilial("BA1") + "' "
	cFiltro += "AND  BA1_CODINT = BA3_CODINT "
	cFiltro += "AND  BA1_CODEMP = BA3_CODEMP "
	cFiltro += "AND  BA1_MATRIC = BA3_MATRIC "
	cFiltro += "AND  BA1_TIPREG = BD6_TIPREG "
	cFiltro += "AND  BA1_DIGITO = BD6_DIGITO AND"	
	cFiltro1 :=" "
	cFiltro2 :=" "
	
	If ExistBlock("PL130BEN")
		cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
	Else
		Do Case
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Beneficiarios expostos                                                   ³
			//³ Beneficiarios da operadora que esta enviando as informacoes e tem o      ³
			//³ servico fornecido majoriatariamente pela mesma                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "1" // Beneficiarios expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Expostos nao beneficiarios                                               ³
				//³ Beneficiarios de outra operadora mas que tem o servico fornecido         ³
				//³ majoritariamente pela operadora que esta enviando as informacoes         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "2" // Expostos nao beneficiarios
				cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Beneficiarios nao expostos                                               ³
				//³ Beneficiarios da operadora que esta enviando as informacoes que tem o    ³
				//³ servico fornecido majoriatariamente por outra operadora                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "3" // Beneficiarios nao expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
		EndCase
	EndIf
	cFiltro2 += "AND  ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) "
	cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "
	
	cFiltro3 := "GROUP BY BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_ORIMOV,BD6_SEQUEN, "
	cFiltro3 += "         BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, "
	cFiltro3 += "         BD6_VERSUB, BD6_PROREL,BD6_BLOCPA, BA1_DATNAS, BE4_DATPRO, BE4_HORPRO, BE4_DTALTA, BE4_HRALTA, BA1.R_E_C_N_O_ "
	cFiltro3 += "ORDER BY BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO,BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa query                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHorIni := Seconds()

	PLSQuery(cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"BD6QRY")
	
	While ! BD6QRY->(eof())
		lLoop:= .F.
		If aInt[y,1] = "14"
			If BD6QRY->BE4_DTALTA = BD6QRY->BE4_DATPRO  .OR.;
			   (BD6QRY->BE4_DTALTA = (BD6QRY->BE4_DATPRO+1) .AND. BD6QRY->BE4_HRALTA < BD6QRY->BE4_HORPRO)
				lLoop := .F.
			Else
				lLoop := .T.	
			EndIf	
		ElseIf aInt[y,1] = "15"
	        If (BD6QRY->BE4_DTALTA = (BD6QRY->BE4_DATPRO+1) .AND. BD6QRY->BE4_HRALTA >= BD6QRY->BE4_HORPRO) .OR.;
	           (BD6QRY->BE4_DTALTA > (BD6QRY->BE4_DATPRO+1))
	           lLoop := .F.
	        Else
	           lLoop := .T.	
	        Endif
		EndIf
		
		If lLoop
			BD6QRY->(DbSkip())			
			Loop		
		EndIf 
		BA1->(DbGoTo(BD6QRY->RECBA1))
		
		nPosSip := Ascan(aUsuSip, {|x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG)})
	
		If nPosSip = 0
			BD6QRY->(DbSkip())
			Loop	
		EndIf 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva valores                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BD6QRY->BD6_SEQUEN == '001'
			nEventos := 1 //= BD6QRY->QTD  
		Else
			nEventos := 0	
		EndIf
		If  y <= 3 .OR. aInt[y,1] $ "14,15"
			nCusto := 0
			
			nCusto := BD6QRY->VLRPAG//Pl135Cus(BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,BD6QRY->BD6_ORIMOV,BD6QRY->BD6_SEQUEN)
			If nCusto == 0
				BD6QRY->(DbSkip())
				Loop
			Endif		
			
			If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1"
				nRecupe  := BD6QRY->VLRPF
			Endif
			
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PRECESSO DA RDC 28 										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nIdade := Calc_Idade(dDatFim,BD6QRY->BA1_DATNAS)
		
		If nLogDad = 2
		    cLogDad := "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
			cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
		    cLogDad += "Tipo Atd:Internação;"
		    cLogdad += "Matric:"+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+";"
		    cLogDad += "Nome:"+BA1->BA1_NOMUSR+";"
		    cLogDad += "Cod Emp:"+BA1->BA1_CODEMP+";"
		    cLogDad += "Produto:"+cProdIni+";"
   			cLogDad += "CODOPE:"+BD6QRY->BD6_CODOPE+";"
   			cLogDad += "CODLDP:"+BD6QRY->BD6_CODLDP+";"
   			cLogDad += "PEG:"+BD6QRY->BD6_CODPEG+";"
   			cLogDad += "GUIA:"+BD6QRY->BD6_NUMERO+";"
		    cLogDad += "Idade:"+StrZero(nIdade,3)
		    cLogDad += "Eventos:"+StrZero(nEventos,4)+";"
		    cLogDad += "Custo:"+TRANSFORM(nCusto,"@E 999999.99")+";"
			PlsLogFil(cLogDad,"RDC28_CUSTO.RDC")					
		EndIf
		
		
		nPosRdc := 14
		
		If nIdade < 19
			aProcRDCV[1,nPosRdc]   += nEventos
			aProcRDCV[1,nPosRdc+1] += nCusto
			aProcRDCV[1,18]        += nRecupe
		ElseIf nIdade < 24
			aProcRDCV[2,nPosRdc]   += nEventos
			aProcRDCV[2,nPosRdc+1] += nCusto
			aProcRDCV[2,18]        += nRecupe
		ElseIf nIdade < 29
			aProcRDCV[3,nPosRdc]   += nEventos
			aProcRDCV[3,nPosRdc+1] += nCusto
			aProcRDCV[3,18]        += nRecupe
		ElseIf nIdade < 34
			aProcRDCV[4,nPosRdc]   += nEventos
			aProcRDCV[4,nPosRdc+1] += nCusto
			aProcRDCV[4,18]        += nRecupe
		ElseIf nIdade < 39
			aProcRDCV[5,nPosRdc]   += nEventos
			aProcRDCV[5,nPosRdc+1] += nCusto
			aProcRDCV[5,18]        += nRecupe
		ElseIf nIdade < 44
			aProcRDCV[6,nPosRdc]   += nEventos
			aProcRDCV[6,nPosRdc+1] += nCusto
			aProcRDCV[6,18]        += nRecupe
		ElseIf nIdade < 49
			aProcRDCV[7,nPosRdc]   += nEventos
			aProcRDCV[7,nPosRdc+1] += nCusto
			aProcRDCV[7,18]        += nRecupe
		ElseIf nIdade < 54
			aProcRDCV[8,nPosRdc]   += nEventos
			aProcRDCV[8,nPosRdc+1] += nCusto
			aProcRDCV[8,18]        += nRecupe
		ElseIf nIdade < 59
			aProcRDCV[9,nPosRdc]   += nEventos
			aProcRDCV[9,nPosRdc+1] += nCusto
			aProcRDCV[9,18]        += nRecupe
		ElseIf nIdade > 58
			aProcRDCV[10,nPosRdc]   += nEventos
			aProcRDCV[10,nPosRdc+1] += nCusto
			aProcRDCV[10,18]        += nRecupe
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD6QRY->(DbSkip())
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores no procedimento                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSIP[i,iEventos] += nEventos
	aSIP[i,iCusto]   += nCusto
	aSIP[i,iRecupe]  += nRecupe
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores nos niveis superiores (somente o item Internacoes)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  y = 1
		While .T.
			If  aSIP[i,iProxSup] == 0
				Exit
			Endif
			i := aSIP[i,iProxSup]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acumula valores para o nivel superior                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSIP[i,iEventos] += nEventos
		EndDo
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha area de trabalho                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD6QRY->(DbCloseArea())
Next

i := aScan(aSip,{|x| x[iTipGui] == "08" .OR. x[iTipGui] == "12" .OR. x[iTipGui] == "13"})

If i > 0 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totaliza UTI e CTI Neonatal				                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro := "SELECT BD6_QTDPRO QTD, BD6_VLRPAG VLRPAG, BD6_VLRPF VLRPF, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BA1_DATNAS, "
	cFiltro += "BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV,BD6_SEQUEN "
	cFiltro += "FROM " + RetSQLName("BD6") + ", " + RetSQLName("BE4") + ", " + RetSQLName("BR8") + ", " + RetSQLName("BA3") + ", " + RetSQLName("BA1") + " "

	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
	cFiltro += "AND  BD6_OPEUSR =  '" + cOper   + "' "
	cFiltro += "AND  BD6_CODEMP >= '" + cEmpIni + "' "
	cFiltro += "AND  BD6_MATRIC >= '" + cMatIni + "' "
	cFiltro += "AND  BD6_CODEMP <= '" + cEmpFim + "' "
	cFiltro += "AND  BD6_MATRIC <= '" + cMatFim + "' "
	If ! empty(cEmpIntS)
		cFiltro += "AND BD6_CODEMP NOT IN (" + cEmpIntS + ") "	
	Endif
	cFiltro += "AND  BD6_CODPAD = '" + cCodPad + "'  AND "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desconsidera guias estornadas										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("PlReChvEst")
		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.,.F.,.F.)
		cFiltro  += aRetAux[1]
	Endif
	//Ponto de entrada para mudanca no filtro do programa de contabilizacao de guias
	If  ExistBlock("PLS130CG")
	    cFiltro += ExecBlock("PLS130CG",.F.,.F.)
	Else
		cFiltro += " (BD6_ANOPAG > '" + cAnoIni + "' OR ( BD6_ANOPAG = '" + cAnoIni + "' AND BD6_MESPAG  >= '" + cMesIni + "' )) AND "
		cFiltro += " (BD6_ANOPAG < '" + cAnoFim + "' OR ( BD6_ANOPAG = '" + cAnoFim + "' AND BD6_MESPAG  <= '" + cMesFim + "' ))  "
	Endif		
	cFiltro += "AND  BD6_FASE IN ("+cFase+") "
	cFiltro += "AND  BD6_SITUAC IN ("+cSituac+") "
	
	//--GIH
	cFiltro += "AND  BE4_FILIAL = '" + xFilial("BE4") + "' "
	cFiltro += "AND  BE4_CODOPE = BD6_CODOPE "
	cFiltro += "AND  BE4_CODLDP = BD6_CODLDP "
	cFiltro += "AND  BE4_CODPEG = BD6_CODPEG "
	cFiltro += "AND  BE4_NUMERO = BD6_NUMERO "
	//Filtro para tratar se as guias interassam ao SIP 1=Sim;0=Nao
	IF BE4->(FieldPos("BE4_GUIAIN")) <> 0 //somente filtra se o campo existir
		cFiltro += "AND BE4_GUIAIN <> '0' "
	endif
	
	cFiltro += "AND  BR8_FILIAL = '" + xFilial("BR8") + "' "
	cFiltro += "AND  BR8_CODPAD = BD6_CODPAD "
	cFiltro += "AND  BR8_CODPSA = BD6_CODPRO "
	
	//-- FAMILIA
	cFiltro += "AND  BA3_FILIAL = '" + xFilial("BA3") + "' "
	cFiltro += "AND  BA3_CODINT = BD6_OPEUSR "
	cFiltro += "AND  BA3_CODEMP = BD6_CODEMP "
	cFiltro += "AND  BA3_MATRIC = BD6_MATRIC "
	 
	//-- USUARIO
	cFiltro += "AND  BA1_FILIAL = '" + xFilial("BA1") + "' "
	cFiltro += "AND  BA1_CODINT = BA3_CODINT  "
	cFiltro += "AND  BA1_CODEMP = BA3_CODEMP  "
	cFiltro += "AND  BA1_MATRIC = BA3_MATRIC  "
	cFiltro += "AND  BA1_TIPREG = BD6_TIPREG  "
	cFiltro += "AND  BA1_DIGITO = BD6_DIGITO  "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Diarias - Uti Adulto            								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro1 := "AND  BR8_TIPDIA = '3' AND "
	
	If  alltrim(cTipPla) == "1" // Tipo Plano = Individual/Familiar
		cFiltro2 :=   "BA3_TIPOUS = '1' AND " // Pessoa Fisica
	Else
		cFiltro2 :=   "BA3_TIPOUS = '2' AND " // Pessoa Juridica
	Endif
	If ExistBlock("PL130BEN")
		cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
	Else
		Do Case
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Beneficiarios expostos                                                   ³
			//³ Beneficiarios da operadora que esta enviando as informacoes e tem o      ³
			//³ servico fornecido majoriatariamente pela mesma                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "1" // Beneficiarios expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Expostos nao beneficiarios                                               ³
				//³ Beneficiarios de outra operadora mas que tem o servico fornecido         ³
				//³ majoritariamente pela operadora que esta enviando as informacoes         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "2" // Expostos nao beneficiarios
				cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Beneficiarios nao expostos                                               ³
				//³ Beneficiarios da operadora que esta enviando as informacoes que tem o    ³
				//³ servico fornecido majoriatariamente por outra operadora                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case cGruBen == "3" // Beneficiarios nao expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
		EndCase
	EndIf
	cFiltro2 += "AND  ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) "
	cFiltro2 += "AND  BD6.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BE4.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BR8.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA3.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "
	cFiltro2 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB"

	i := aScan(aSip,{|x| x[iTipGui] == "08"})
	If  i <> 0
		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"CTIQRY")
	
		nTotUti := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! CTIQRY->(eof())
			nCusto := 0
			nCusto := CTIQRY->VLRPAG//Pl135Cus(CTIQRY->BD6_CODOPE,CTIQRY->BD6_CODLDP,CTIQRY->BD6_CODPEG,CTIQRY->BD6_NUMERO,CTIQRY->BD6_ORIMOV,CTIQRY->BD6_SEQUEN)
			If nCusto == 0
				CTIQRY->(DbSkip())
				Loop
			Endif
			
			nTotUti += CTIQRY->QTD
			If CTIQRY->VLRPF > 0
				nRecupe += CTIQRY->VLRPF
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acessa proximo registro                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CTIQRY->(DbSkip())
		Enddo
		aSIP[i,iEventos] += nTotUti
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PRECESSO DA RDC 28 										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nIdade := Calc_Idade(dDatFim,CTIQRY->BA1_DATNAS)
		
		//nCodASip := substr(aSIP[i,iCodigo],1,4)
		nCodASip := aSIP[i,iCodigo]
		
		If nCodASip $ cNatCons
			nPosRdc := 2
		ElseIf nCodASip $ cNatExG1
			nPosRdc := 4
		ElseIf nCodASip $ cNatExG2
				nPosRdc := 6
		ElseIf nCodASip $ cNatTer1
			nPosRdc := 8
		ElseIf nCodASip $ cNatTer2
				nPosRdc := 10
		ElseIf nCodASip $ cNatOuPr
			nPosRdc := 12
		ElseIf nCodASip $ cNatInte
			nPosRdc := 14
		ElseIf nCodASip $ cNatDDes
			nPosRdc := 16
		Endif
		
		If nIdade < 19
			aProcRDCV[1,nPosRdc]   += nTotUti
			aProcRDCV[1,nPosRdc+1] += nCusto
			aProcRDCV[1,18]        += nRecupe
		ElseIf nIdade < 24
			aProcRDCV[2,nPosRdc]   += nTotUti
			aProcRDCV[2,nPosRdc+1] += nCusto
			aProcRDCV[2,18]        += nRecupe
		ElseIf nIdade < 29
			aProcRDCV[3,nPosRdc]   += nTotUti
			aProcRDCV[3,nPosRdc+1] += nCusto
			aProcRDCV[3,18]        += nRecupe
		ElseIf nIdade < 34
			aProcRDCV[4,nPosRdc]   += nTotUti
			aProcRDCV[4,nPosRdc+1] += nCusto
			aProcRDCV[4,18]        += nRecupe
		ElseIf nIdade < 39
			aProcRDCV[5,nPosRdc]   += nTotUti
			aProcRDCV[5,nPosRdc+1] += nCusto
			aProcRDCV[5,18]        += nRecupe
		ElseIf nIdade < 44
			aProcRDCV[6,nPosRdc]   += nTotUti
			aProcRDCV[6,nPosRdc+1] += nCusto
			aProcRDCV[6,18]        += nRecupe
		ElseIf nIdade < 49
			aProcRDCV[7,nPosRdc]   += nTotUti
			aProcRDCV[7,nPosRdc+1] += nCusto
			aProcRDCV[7,18]        += nRecupe
		ElseIf nIdade < 54
			aProcRDCV[8,nPosRdc]   += nTotUti
			aProcRDCV[8,nPosRdc+1] += nCusto
			aProcRDCV[8,18]        += nRecupe
		ElseIf nIdade < 59
			aProcRDCV[9,nPosRdc]   += nTotUti
			aProcRDCV[9,nPosRdc+1] += nCusto
			aProcRDCV[9,18]        += nRecupe
		ElseIf nIdade > 58
			aProcRDCV[10,nPosRdc]   += nTotUti
			aProcRDCV[10,nPosRdc+1] += nCusto
			aProcRDCV[10,18]        += nRecupe
		Endif
		CTIQRY->(DbCloseArea())
	endIf
	
	i := aScan(aSip,{|x| x[iTipGui] == "12"})
	If  i <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Diarias - Quarto e enfermaria								 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFiltro1 := "AND  BR8_TIPDIA = '1' "

		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"QUAQRY")

		nTotQua := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! QUAQRY->(eof())
			nCusto := 0
			nCusto := QUAQRY->VLRPAG//Pl135Cus(BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,BD6QRY->BD6_ORIMOV,BD6QRY->BD6_SEQUEN)
			If nCusto == 0
				QUAQRY->(DbSkip())
				Loop
			Endif
			
			
			nTotQua += QUAQRY->QTD
			If QUAQRY->VLRPF > 0
				nRecupe += QUAQRY->VLRPF
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acessa proximo registro                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			QUAQRY->(DbSkip())
		Enddo
		aSIP[i,iEventos] += nTotQua
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PRECESSO DA RDC 28 										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nIdade := Calc_Idade(dDatFim,QUAQRY->BA1_DATNAS)
		
		//nCodASip := substr(aSIP[i,iCodigo],1,4)
		nCodASip := aSIP[i,iCodigo]
		
		If nCodASip $ cNatCons
			nPosRdc := 2
		ElseIf nCodASip $ cNatExG1
			nPosRdc := 4
		ElseIf nCodASip $ cNatExG2
			nPosRdc := 6
		ElseIf nCodASip $ cNatTer1
			nPosRdc := 8
		ElseIf nCodASip $ cNatTer2
				nPosRdc := 10
		ElseIf nCodASip $ cNatOuPr
			nPosRdc := 12
		ElseIf nCodASip $ cNatInte
			nPosRdc := 14
		ElseIf nCodASip $ cNatDDes
			nPosRdc := 16
		Endif
		
		If nIdade < 19
			aProcRDCV[1,nPosRdc]   += nTotQua
			aProcRDCV[1,nPosRdc+1] += nCusto
			aProcRDCV[1,18]        += nRecupe
		ElseIf nIdade < 24
			aProcRDCV[2,nPosRdc]   += nTotQua
			aProcRDCV[2,nPosRdc+1] += nCusto
			aProcRDCV[2,18]        += nRecupe
		ElseIf nIdade < 29
			aProcRDCV[3,nPosRdc]   += nTotQua
			aProcRDCV[3,nPosRdc+1] += nCusto
			aProcRDCV[3,18]        += nRecupe
		ElseIf nIdade < 34
			aProcRDCV[4,nPosRdc]   += nTotQua
			aProcRDCV[4,nPosRdc+1] += nCusto
			aProcRDCV[4,18]        += nRecupe
		ElseIf nIdade < 39
			aProcRDCV[5,nPosRdc]   += nTotQua
			aProcRDCV[5,nPosRdc+1] += nCusto
			aProcRDCV[5,18]        += nRecupe
		ElseIf nIdade < 44
			aProcRDCV[6,nPosRdc]   += nTotQua
			aProcRDCV[6,nPosRdc+1] += nCusto
			aProcRDCV[6,18]        += nRecupe
		ElseIf nIdade < 49
			aProcRDCV[7,nPosRdc]   += nTotQua
			aProcRDCV[7,nPosRdc+1] += nCusto
			aProcRDCV[7,18]        += nRecupe
		ElseIf nIdade < 54
			aProcRDCV[8,nPosRdc]   += nTotQua
			aProcRDCV[8,nPosRdc+1] += nCusto
			aProcRDCV[8,18]        += nRecupe
		ElseIf nIdade < 59
			aProcRDCV[9,nPosRdc]   += nTotQua
			aProcRDCV[9,nPosRdc+1] += nCusto
			aProcRDCV[9,18]        += nRecupe
		ElseIf nIdade > 58
			aProcRDCV[10,nPosRdc]   += nTotQua
			aProcRDCV[10,nPosRdc+1] += nCusto
			aProcRDCV[10,18]        += nRecupe
		Endif
		QUAQRY->(DbCloseArea())
	EndIf
	i := aScan(aSip,{|x| x[iTipGui] == "13"})
	If  i <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Diarias - UTI e unidade semi-intensiva		   				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFiltro1 := "AND  BR8_TIPDIA = '2' "

		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"STIQRY")

		nTotSti := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! STIQRY->(eof())
			nCusto := 0
			nCusto := STIQRY->VLRPAG//Pl135Cus(BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,BD6QRY->BD6_ORIMOV,BD6QRY->BD6_SEQUEN)
			If nCusto == 0
				STIQRY->(DbSkip())
				Loop
			Endif
			
			
			nTotSti += STIQRY->QTD
			If STIQRY->VLRPF > 0
				nRecupe += STIQRY->VLRPF
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acessa proximo registro                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			STIQRY->(DbSkip())
		Enddo
		aSIP[i,iEventos] += nTotSti
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PRECESSO DA RDC 28 										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nIdade := Calc_Idade(dDatFim,STIQRY->BA1_DATNAS)
		
		nCodASip := aSIP[i,iCodigo]
		
		If nCodASip $ cNatCons
			nPosRdc := 2
		ElseIf nCodASip $ cNatExG1
			nPosRdc := 4
		ElseIf nCodASip $ cNatExG2
				nPosRdc := 6
		ElseIf nCodASip $ cNatTer1
			nPosRdc := 8
		ElseIf nCodASip $ cNatTer2
				nPosRdc := 10
		ElseIf nCodASip $ cNatOuPr
			nPosRdc := 12
		ElseIf nCodASip $ cNatInte
			nPosRdc := 14
		ElseIf nCodASip $ cNatDDes
			nPosRdc := 16
		Endif
		
		If nIdade < 19
			aProcRDCV[1,nPosRdc]   += nTotSti
			aProcRDCV[1,nPosRdc+1] += nCusto
			aProcRDCV[1,18]        += nRecupe
		ElseIf nIdade < 24
			aProcRDCV[2,nPosRdc]   += nTotSti
			aProcRDCV[2,nPosRdc+1] += nCusto
			aProcRDCV[2,18]        += nRecupe
		ElseIf nIdade < 29
			aProcRDCV[3,nPosRdc]   += nTotSti
			aProcRDCV[3,nPosRdc+1] += nCusto
			aProcRDCV[3,18]        += nRecupe
		ElseIf nIdade < 34
			aProcRDCV[4,nPosRdc]   += nTotSti
			aProcRDCV[4,nPosRdc+1] += nCusto
			aProcRDCV[4,18]        += nRecupe
		ElseIf nIdade < 39
			aProcRDCV[5,nPosRdc]   += nTotSti
			aProcRDCV[5,nPosRdc+1] += nCusto
			aProcRDCV[5,18]        += nRecupe
		ElseIf nIdade < 44
			aProcRDCV[6,nPosRdc]   += nTotSti
			aProcRDCV[6,nPosRdc+1] += nCusto
			aProcRDCV[6,18]        += nRecupe
		ElseIf nIdade < 49
			aProcRDCV[7,nPosRdc]   += nTotSti
			aProcRDCV[7,nPosRdc+1] += nCusto
			aProcRDCV[7,18]        += nRecupe
		ElseIf nIdade < 54
			aProcRDCV[8,nPosRdc]   += nTotSti
			aProcRDCV[8,nPosRdc+1] += nCusto
			aProcRDCV[8,18]        += nRecupe
		ElseIf nIdade < 59
			aProcRDCV[9,nPosRdc]   += nTotSti
			aProcRDCV[9,nPosRdc+1] += nCusto
			aProcRDCV[9,18]        += nRecupe
		ElseIf nIdade > 58
			aProcRDCV[10,nPosRdc]   += nTotSti
			aProcRDCV[10,nPosRdc+1] += nCusto
			aProcRDCV[10,18]        += nRecupe
		Endif
		
		STIQRY->(DbCloseArea())
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PlsCalCar ³ Autor ³ Thiago Machado Correa ³ Data ³ 15.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Calcula carencia padrao do sistema                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PlsCalCar()

Local cUniCar := ""
Local nTmpCar := 0
Local aRet    := {0,""}
Local lTemBR8 := .F.

//Ordena Arquivos
BDL->(DbSetOrder(1))
BG8->(DbSetOrder(7))

//Busca na Tabela Padrao
If ! Empty(BR8->BR8_UNCAR) .and. BR8->BR8_CARENC > 0
	nTmpCar := BR8->BR8_CARENC
	cUniCar := BR8->BR8_UNCAR
	lTemBR8 := .T.
Else
	If ! Empty(BR8->BR8_CLACAR)
		If BDL->(msSeek(xFilial("BDL")+cOper+BR8->BR8_CLACAR))
			nTmpCar := BDL->BDL_CARENC
			cUniCar := BDL->BDL_UNCAR
			lTemBR8 := .T.
		Endif
	Endif
Endif

//Busca no Grupo de Cobertura
If ! lTemBR8
	
	BG8->(msSeek(xFilial("BG8")+BR8->BR8_CODPSA))
	
	While BG8->BG8_CODPSA == BR8->BR8_CODPSA .and. ! BG8->(Eof())
		
		If ! Empty(BG8->BG8_UNCAR) .and. BG8->BG8_CARENC > 0
			nTmpCar := BG8->BG8_CARENC
			cUniCar := BG8->BG8_UNCAR
			Exit
		Else
			If ! Empty(BG8->BG8_CLACAR)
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

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLS135MES  ³ Autor ³ Helio F. R. Lecchi   ³ Data ³ 16.01.2007 ³±±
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
Static Function PLS135MES(cAnoIni,cMesini,cAnoFim,cMesFim,cModelo)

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
±±³Programa   ³ CriaSX1   ³ Autor ³ HELIO F R LECCHI     ³ Data ³ 13.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"03"))
		If Alltrim(SX1->X1_F3) == "BSB"
			If SX1->(msSeek(cPerg+"16"))
				SX1->(RecLock("SX1",.F.))
				SX1->(dbDelete())
				SX1->(msUnLock())
			Endif
		Endif
		
	Endif
Endif

If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"04"))
		If Alltrim(SX1->X1_F3) == "B89"
			If SX1->(msSeek(cPerg+"16"))
				SX1->(RecLock("SX1",.F.))
				SX1->(dbDelete())
				SX1->(msUnLock())
			Endif
		Endif
		
	Endif
Endif

If  ! SX1->(msSeek(cPerg+"16"))
	While .T.
		If  SX1->(msSeek(cPerg))
			SX1->(RecLock("SX1",.F.))
			SX1->(dbDelete())
			SX1->(msUnLock())
		Else
			Exit
		Endif
	Enddo
Endif

If  SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"13"))
	If SX1->X1_TIPO == "N"
		SX1->(RecLock("SX1",.F.))
		SX1->(dbDelete())
		SX1->(msUnLock())
	EndIf
Endif

aadd(aRegs,{cPerg,"01","Data Inicial       ?"		,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Data Final         ?"		,"","","mv_ch2","D", 8,0,0,"G","","mv_par02",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Grupo Gerencial    ?"		,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BSBPLS","BSB"),""})
aadd(aRegs,{cPerg,"04","Operadora          ?"		,"","","mv_ch4","C", 4,0,0,"G","","mv_par04",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"05","Grupo Empr. De     ?"		,"","","mv_ch5","C", 4,0,0,"G","","mv_par05",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"06","Grupo Empr. Ate    ?"		,"","","mv_ch6","C", 4,0,0,"G","","mv_par06",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"07","Matricula De       ?"		,"","","mv_ch7","C", 6,0,0,"G","","mv_par07",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Matricula Ate      ?"		,"","","mv_ch8","C", 6,0,0,"G","","mv_par08",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Reprocessamento    ?"		,"","","mv_ch9","N", 1,0,0,"C","","mv_par09","Sim"       		,"","","","","Nao"      	  	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"10","Tipo de Plano      ?"		,"","","mv_cha","N", 1,0,0,"C","","mv_par10","Individual/Fam"	,"","","","","Colet Sem Patr" 	,"","","","","Todos"	  	    ,"","","","",""	      ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"11","Grupo de Benefiario?"		,"","","mv_chb","N", 1,0,0,"C","","mv_par11","Benef Exposto" 	,"","","","","Exp Nao Benef" 	,"","","","","Todos"	    	,"","","","",""		  ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"12","Calcula Valores    ?"		,"","","mv_chc","N", 1,0,0,"C","","mv_par12","Sim"       		,"","","","","Nao"       		,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"13","Produto            ?"		,"","","mv_chd","C", 4,0,0,"G","","mv_par13",""       			,"","","","",""       		 	,"","","","",""         		,"","","","",""       ,"","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"14","Diretorio"                 	,"","","mv_che","C",30,0,0,"G","","mv_par14",""              	,"","","","",""       			,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
//Lancamentos de faturamento que serao considerados para buscar a receita, caso deixe em branco serao considerados todos os lancamentos, ex. 101,102,103
aadd(aRegs,{cPerg,"15","Lancamentos de faturamento","","","mv_chf","C",60,0,0,"G","","mv_par15","" 				,"","","","",""					,"","","","",""         	 	,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"16","Segmentacao/Intern.?"		,"","","mv_chg","C",7,0,0,"G","","mv_par16",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"17","Consultas   "		,"","","mv_chh","C",7,0,0,"G","","mv_par17",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"18","Exames Compl-grupo 1"		,"","","mv_chi","C",7,0,0,"G","","mv_par18",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"19","Exames Compl-grupo 2"		,"","","mv_chj","C",7,0,0,"G","","mv_par19",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"20","Terapias -grupo 1   "		,"","","mv_chk","C",7,0,0,"G","","mv_par20",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"21","Terapias (grupo 2)  "		,"","","mv_chl","C",7,0,0,"G","","mv_par21",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"22","Outros Proc. Amb.   "		,"","","mv_chm","C",7,0,0,"G","","mv_par22",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"23","Internações         "		,"","","mv_chn","C",7,0,0,"G","","mv_par23",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"24","Demais Desp. Assist."		,"","","mv_cho","C",7,0,0,"G","","mv_par24",""       			,"","","","","" 	      		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","","BF2PLS"   ,""})
aadd(aRegs,{cPerg,"25","Log de Dados       ?"       ,"","","mv_chp","N",1,0,0,"C","","mv_par25","Nao"  	            ,"","","","","Sim"       	     ,"","","","",""          	    ,"","","","",""       ,"","","","","","","","",""         ,""})

PlsVldPerg( aRegs )

PLSAtuSXB()

Return
             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pl135Cus  ºAutor  ³ Otacilio A. Junior º Data ³ 01/08/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Static Function Pl135Cus(cCodOPE,cCodLDP,cCodPEG,cNumero,cOriMov,cSequen)
LOCAL nCusto:= 0
LOCAL aArea := Getarea()

cQryBD7 := " SELECT SUM(BD7_VLRPAG) CUSTO FROM " + RetSqlName("BD7")
cQryBD7 += " WHERE BD7_FILIAL = '" + xFilial("BD7")+ "' AND "
cQRYBD7 += " BD7_CODOPE = '"+cCodOPE+"' AND "
cQRYBD7 += " BD7_CODLDP = '"+cCodLDP+"' AND "
cQRYBD7 += " BD7_CODPEG = '"+cCodPEG+"' AND "
cQRYBD7 += " BD7_NUMERO = '"+cNumero+"' AND "
cQRYBD7 += " BD7_ORIMOV = '"+cOriMov+"' AND "
cQRYBD7 += " BD7_SEQUEN = '"+cSequen+"' AND "
cQryBD7 += " BD7_BLOPAG <> '1' AND "
cQryBD7 += " BD7_OPELOT <> '    ' AND "
cQryBD7 += " BD7_NUMLOT <> '          ' AND "
cQryBD7 += " D_E_L_E_T_ = ' ' "
PLSQuery(cQryBD7,"BD7QRY")

nCusto := BD7QRY->CUSTO
BD7QRY->(DbClosearea())
RestArea(aArea)

Return(nCusto)
  */
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL135BENEFºAutor  ³ Otacilio A. Junior º Data ³ 03/08/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function pl135BENEF(aProcRDCV,cOper,cTipPla,dTipPla,cGruBen,dGruBen)
LOCAL nForIdade := 0 
Local nAuxIdade  := 0
Local nForAux    := 0
Local cAuxAnoIni := Subs(dtos(dDatIni),1,4)
Local cAuxMesIni := Subs(dtos(dDatIni),5,2)
Local cAuxAnoFim := Subs(dtos(dDatFim),1,4)
Local cAuxMesFim := Subs(dtos(dDatFim),5,2)
Local nMesesPar  := PLDIFANOS(cAuxAnoIni,cAuxMesini,cAuxAnoFim,cAuxMesFim,"M")
nMesesPar++
Conout("Inicio em... "+time()+" ...")

For nForAux := 1 To nMesesPar

    If nForAux == 1 //primeiro mes sempre ele
       cMesCal    := subs(dtos(dDatIni),5,2)
       cAnoCal    := subs(dtos(dDatIni),1,4)
    Else
       If cMesCal <> "12"
          cMesCal := StrZero(Val(cMesCal)+1,2)
       Else
          cMesCal := "01"
          cAnoCal := StrZero(Val(cAnoCal)+1,4)
       Endif   
    Endif   
    Conout("Processando Ano/Mes "+cAnoCal+"/"+cMesCal+" ...")
    
    cAuxDiaIni := cAnoCal+cMesCal+"01"
    cAuxDiaFim := DtoS((StoD(substr(DtoS(StoD((cAnoCal+cMesCal+"01"))+45),1,6)+"01")-1))
    
    For nForIdade := 1 To Len(aProcRDCV)
        If nForIdade < Len(aProcRDCV)               //ADICIONADO PARA EFETUAR O CONTROLE...
        	nAuxIdade := aProcRDCV[nForIdade+1,1]
        Else
			nAuxIdade := 999
		EndIf                                                
		
		Conout("    Idade "+StrZero(nAuxIdade,3))

        If BA1->BA1_DATINC <= SToD(cAuxDiaFim) .and.;
           (Empty(BA1->BA1_DATADM) .or. BA1->BA1_DATADM <= SToD(cAuxDiaFim)) .and.;
		   (Empty(BA1->BA1_DATBLO)  .or. BA1->BA1_DATBLO > SToD(cAuxDiaFim))              
         
	    	nIdade := Calc_Idade(dDatFim,BA1->BA1_DATNAS)
	    	If nIdade >= aProcRDCV[nForIdade,1] .and. nIdade < nAuxIdade	    			    		
	    		aProcRDCV[nForIdade,19] ++	    		
	    	EndIf
    	
        EndIf
    Next
Next    

Return(aProcRDCV)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL135RDC1 ºAutor  ³Otacilio A. Junior  º Data ³ 15/08/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PL135RDC1(i,aSip,dDatIni,dDatFim,nDiasExp)

local nQtdRdc 	:= 0
local nIdade  	:= 0
local nCodAsip	:= 0
local nDiasPer	:= dDatFim - dDatIni
Local cNatUsada := ""

nQtdRdc := i
			
nIdade := Calc_Idade(dDatFim,BA1->BA1_DATNAS)
		
nCodASip := aSIP[nQtdRdc,iCodigo]

If nCodASip $ cNatCons
    nPosRdc := 2
    cNatUsada := cNatCons
ElseIf nCodASip $ cNatExG1
    nPosRdc := 3
    cNatUsada := cNatExG1
ElseIf nCodASip $ cNatExG2
    nPosRdc := 4
    cNatUsada := cNatExG2  
ElseIf nCodASip $ cNatTer1
    nPosRdc := 5
    cNatUsada := cNatTer1
ElseIf nCodASip $ cNatTer2
    nPosRdc := 6
    cNatUsada := cNatTer2
ElseIf nCodASip $ cNatOuPr
    nPosRdc := 7
    cNatUsada := cNatOuPr 
ElseIf nCodASip $ cNatInte
    nPosRdc := 8
    cNatUsada := cNatInte
ElseIf nCodASip $ cNatDDes
    nPosRdc := 9
    cNatUsada := cNatDDes
Endif
				
nPosBI3 := Ascan(aUsuIdade,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG)+str(nPosRdc) })
nPosSip := Ascan(aUsuSip, {|x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG)})
If 	nPosBI3 == 0 .AND.;
 	(nPosSip = 0 .or. !nCodASip $ aUsuSip[nPosSip,2]  ) .and.;
 	(nPosRDC >= 2 .AND. nPosRdc <=9)
   //Adciona ao vetor para nao buscar os mesmos dados
   aadd(aUsuIdade,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)+STR(nPosRdc) })
   
   If nPosSip = 0
	aadd(aUsuSip,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),cNatUsada })      
   Else
	aUsuSip[nPosSip,2] += ","+cNatUsada
   EndIf 
				
  If nIdade < 19   //0 - 18
   	  aProcRDCE[1,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 24 // 19 - 23
	  aProcRDCE[2,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 29 // 24 - 28
	  aProcRDCE[3,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 34 // 29 - 33
	  aProcRDCE[4,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 39 // 34 - 38
	  aProcRDCE[5,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 44 // 39 - 43
	  aProcRDCE[6,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 49 // 44 - 48
	  aProcRDCE[7,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 54 // 49 - 53
	  aProcRDCE[8,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade < 59 // 54 - 58
	  aProcRDCE[9,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   ElseIf nIdade > 58 // 59 - 999
	  aProcRDCE[10,nPosRdc] += Iif(nDiasExp / nDiasPer < 0.5,round(nDiasExp / nDiasPer,0),nDiasExp / nDiasPer)
   EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Geraldo Felix Junior  ³ Data ³ 23/08/06 ³±±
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

// Encontra o gatilho que atualiza o bairro do usuario de acordo com a Vida e altera a REGRA.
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


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLS135EXP2³ Autor ³ Wagner Mobile Costa   ³ Data ³ 03.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica qtd de expostos por natureza de saude           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLS135EXP2(cTipPla,dTipPla,cGruBen,dGruBen)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipPla: indica o tipo de plano                            ³±±
±±³          ³          Ex: 1-Individual/Familiar                         ³±±
±±³          ³              2-Coletivo sem patrocinador                   ³±±
±±³          ³              3-Coletivo com patrocinador                   ³±±
±±³          ³ cGruBen: indica o grupo de beneficiarios                   ³±±
±±³          ³          Ex: 1-Beneficiarios expostos                      ³±±
±±³          ³              2-Expostos nao beneficiarios                  ³±±
±±³          ³              3-Beneficiarios nao expostos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS135EXP2(cTipPla,dTipPla,cGruBen,dGruBen,lGrpEmp,dDtCalcI,dDtCalcF,nOpcao, cSgInt)
Local nTemp, cChave, lContinua, aRet, lTemCob, aStruCod, nTmp, nTempor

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
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNameBA1  := RetSQLName("BA1")
Local cNameBA3  := RetSQLName("BA3")
Local cNameBG9  := RetSQLName("BG9")
Local cNameBQC  := RetSQLName("BQC")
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
LOCAL nPos
Local nPosBI3   := 1
LOCAL cCodPla   := ""
LOCAL cVersao   := ""
LOCAL cKey		:= ""
Local lValBI3	:= .F.
Local nLBr8		:= 1
Local nPosAux   := 0
Default nOpcao	:= 0
Default dDtCalcI:= CtoD("")
Default dDtCalcF:= CtoD("")
Default lGrpEmp := .T.
Default cSgInt  := ""

If !Empty(dDtCalcI)
	dDatIni := dDtCalcI
EndIf

If !Empty(dDtCalcF)
	dDatFim := dDtCalcF
EndIf

If !Empty(cSgInt)
	cSegInt := cSgInt
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros para processamento ...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ From ...                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFrom   := " FROM " + cNameBA1 + ", " + cNameBA3
If lGrpEmp
	cFrom   += ", " + cNameBG9
	If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
		cFrom   += ", " + cNameBQC
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Where BA1-Usuarios ...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  := " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND "
cWhere  +=       " BA1_CODINT =  '" + cOper   + "' AND "
cWhere  +=       " BA1_CODEMP >= '" + cEmpIni + "' AND "
cWhere  +=       " BA1_MATRIC >= '" + cMatIni + "' AND "
cWhere  +=       " BA1_CODEMP <= '" + cEmpFim + "' AND "
cWhere  +=       " BA1_MATRIC <= '" + cMatFim + "' AND "
If !empty(cEmpIntS)
	cWhere  +=       " BA1_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
cWhere  +=       " BA1_DATINC <= '" + dtos(dDatFim) + "' AND "
If ExistBlock("PL130BEN")
	cWhere += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
Else
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Beneficiarios expostos                                                   ³
		//³ Beneficiarios da operadora que esta enviando as informacoes e tem o      ³
		//³ servico fornecido majoriatariamente pela mesma                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "1" // Beneficiarios expostos
			cWhere  += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cWhere  += " BA1_INFANS <> '0' "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Expostos nao beneficiarios                                               ³
			//³ Beneficiarios de outra operadora mas que tem o servico fornecido         ³
			//³ majoritariamente pela operadora que esta enviando as informacoes         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "2" // Expostos nao beneficiarios
			cWhere  += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Beneficiarios nao expostos                                               ³
			//³ Beneficiarios da operadora que esta enviando as informacoes que tem o    ³
			//³ servico fornecido majoriatariamente por outra operadora                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cGruBen == "3" // Beneficiarios nao expostos
			cWhere  += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cWhere  += " BA1_INFANS <> '0' "		
	EndCase
EndIf

cWhere  +=       " AND BA1_DATADM <= '" + Dtos(dDatFim) + "' AND "
cWhere  +=         cNameBa1 + ".D_E_L_E_T_ <> '*' AND "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Where BA3-Familias/Usuarios ...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  +=       " BA3_FILIAL = '" + xFilial("BA3") + "' AND "
cWhere  +=       " BA3_CODINT = BA1_CODINT AND "
cWhere  +=       " BA3_CODEMP = BA1_CODEMP AND "
cWhere  +=       " BA3_MATRIC = BA1_MATRIC AND "
If nOpcao == 1
   cWhere  +=    " ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) AND "
EndIf
cWhere  +=         cNameBA3 + ".D_E_L_E_T_ <> '*' "
If lGrpEmp
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Where BG9-Grupo/Empresa ...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere  +=       " AND BG9_FILIAL = '" + xFilial("BG9") + "' AND "
	cWhere  +=       " BG9_CODINT = BA1_CODINT AND "
	cWhere  +=       " BG9_CODIGO = BA3_CODEMP AND "
	cWhere  +=         cNameBG9 + ".D_E_L_E_T_ <> '*' AND "
	If  alltrim(cTipPla) == "1" // Tipo Plano = Individual/Familiar
		cWhere  +=   " BG9_TIPO = '1' " // Pessoa Fisica
	Else
		cWhere  +=   " BG9_TIPO = '2' " // Pessoa Juridica
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Where BQC-SubContrato ...                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
		cWhere  +=   " AND  "
		cWhere  +=   " BQC_FILIAL = '" + xFilial("BQC") + "' AND "
		cWhere  +=   " SUBSTRING(BQC_CODIGO,1,4) = BA3_CODINT AND "
		cWhere  +=   " SUBSTRING(BQC_CODIGO,5,4) = BA3_CODEMP AND "
		cWhere  +=   " BQC_NUMCON = BA3_CONEMP AND "
		cWhere  +=   " BQC_VERCON = BA3_VERCON AND "
		cWhere  +=   " BQC_SUBCON = BA3_SUBCON AND "
		cWhere  +=   " BQC_VERSUB = BA3_VERSUB AND "
		cWhere  +=     cNameBQC + ".D_E_L_E_T_ <> '*' AND "
		If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
			cWhere  +=   " BQC_PATROC = '0' " // sem patrocinador
		Else
			cWhere  +=   " BQC_PATROC = '1' " // com patrocinador
		Endif
	Endif              
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros ...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "SELECT BA1_NOMUSR, " +cNameBA1 
cFiltro += ".R_E_C_N_O_ AS REGBA1, " + cNameBA3 + ".R_E_C_N_O_ AS REGBA3 "
cFiltro += cFrom
cFiltro += cWhere
PLSQuery(cFiltro,"BA1QRY")

If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BA1 1051 " + cFiltro,"LOGQRY.SIP")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tamanho da regua                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtd:=0
BA1QRY->(DBEval( { | | nQtd ++ }))

BA1QRY->(DbGoTop())

BarGauge2Set(nQtd)
IncProcG2(STR0008)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa registros selecionados                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BA1QRY->(Eof())
	nHorIni := Seconds()
	nHorIni2 := Seconds()
	nHorIni3:= Seconds()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem de processamento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProcG2("Calculando expostos - verificando usuario: " + BA1QRY->BA1_NOMUSR)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BA1                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    BA1->(dbGoTo(BA1QRY->REGBA1))    
    BA3->(dbGoTo(BA1QRY->REGBA3))    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o numero de beneficiários RDC 28                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	nOpcao = 1
		PL135BENEF(aProcRDCV,cOper,cTipPla,dTipPla,cGruBen,dGruBen)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao existe historico de bloqueio do Usuario e                      ³
	//³    a data de bloqueio do usuario eh anterior ao periodo do SIB        ³
	//³    -> despreza o usuario                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !empty(BA1->BA1_DATBLO) .and. ;
	    dtos(BA1->BA1_DATBLO) < dtos(dDatFim)
    	
    	BA1QRY->(DbSkip())
        Loop                   
        
    Endif        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se no fim do periodo o beneficiario estava bloqueado.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQryBloq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cNameBCA
	cQryBloq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_MATRIC = '" + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_MATRIC + "' AND"
	cQryBloq  += " BCA_TIPREG = '" + BA1->BA1_TIPREG + "' AND"
	cQryBloq  += " BCA_DATA >= '" + dtos(dDatIni) + "' AND "
	cQryBloq  += " BCA_DATA <= '" + dtos(dDatFim) + "' AND "	
	cQryBloq  += " BCA_TIPO = '0' AND "
	cQryBloq  += cNameBCA + ".D_E_L_E_T_ <> '*' "
	cQryBloq  += " ORDER BY BCA_DATA, R_E_C_N_O_"
	PLSQuery(cQryBloq,"BCAQRY")
	//Log de querys 
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BCA 1081 " + cQryBloq,"LOGQRY.SIP")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTemCob   := .F.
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
	nTotBenef ++
	nQtdBenef ++
	nDiasCar1 := 0
	aSipAux := array(len(aSip))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera vetor Auxiliar ...                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	i := 1
	While i <= len(aSIP)
		aSipAux[i] := 9999
		i++                
	EndDo 
	If Empty(BA1->BA1_CODPLA)
   	   cCodPla := BA3->BA3_CODPLA
	   cVersao := BA3->BA3_VERSAO
	Else
   	   cCodPla := BA1->BA1_CODPLA
	   cVersao := BA1->BA1_VERSAO
	Endif   
	i := 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa vetor aSIP ...                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While i <= len(aSIP) 
		//log para controle de usuarios processados para rasterar cada procedimento
		If lGerarLog
			PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"]  Proced. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni3,10,3))+"] Segundo(s)","LOGUSU.SIP")
			nHorIni3 := Seconds()
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica somente os que possuem procedimento relacionado...	³
		//³ e qdo for <> de internacao 									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  val(aSip[i,iCodPsa]) = 0 .and. aSIP[i,iTipGui] = "  " //(AllTrim(aSip[i,2]) <> "15" .and. AllTrim(aSip[i,2]) <> "1.5")
			i++
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula exposto...						                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lTemCob  := .F.
		cKey     := aSIP[i][2]
		nDiasCar := aSIP[i,iDiasCar]
		dAuxIni  := Max(BA1->BA1_DATCAR + nDiasCar,dDatIni)
		dAuxFim  := Min(If(Empty(dDatBlo),dDatFim,dDatBlo),dDatFim)
		If  dAuxFim > dAuxIni
			nDiasExp := dAuxFim - dAuxIni
		Else
			nDiasExp := 0
		Endif
		If  nDiasExp > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se for item da internacao 15 ou 1.5 verifica cobertura no produto do usuario	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            lValBI3 := .F.                                                                              
			nOldi := i
            If aSIP[i,iTipGui] = "  "
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona Tabela Padrao...									³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 nLBr8 := aScan(aProcBR8,{ |x| x[1]+x[2] == aSIP[i,iCodPad]+aSIP[i,iCodPsa] })
				//log para controle de usuarios processados para rasterar cada procedimento
				If lGerarLog
					PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] ascan 1. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
					nHorIni2 := Seconds()
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica cobertura...									   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  aSIP[i,iNivel] <> "9"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona tipo da Tabela...		   				           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
					nPosVet := aScan(aVetTam,{|u| u[1] == aSIP[i,iCodPad]})
					
					If nPosVet == 0
						//Verifica se o procedimento ja foi gravado uma vez e nao duplica
						nPosaCri := aScan(aCriticas,{|x| x[1] == aSIP[i,iCodPad]+aSip[i,iCodPsa]})
						If nPosaCri == 0
							Aadd(aCriticas, {aSIP[i,iCodPad]+aSip[i,iCodPsa],"Nivel do Procedimento nao encontrado"} ) 						
							//grava log para conferencia
							PlsLogFil(Space(03)+"-> Nivel do Procedimento nao encontrado -> "+aSIP[i,iCodPad]+aSip[i,iCodPsa],"LOGPRO.SIP")							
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
						cChave    := aSip[i,iCodPad] + substr(aSip[i,iCodPsa],1,nPosTam) 
						lTemCob   := .F.
						lContinua := .T.

						//log para controle de usuarios processados para rasterar cada procedimento
						If lGerarLog
							PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] ascan 2. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
							nHorIni2 := Seconds()
						Endif

				    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					    //³ Processa tabela padrao...         				           ³
					    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nLBr8 := aScan(aProcBR8,{ |x| x[1]+substr(x[2],1,nPosTam) == cChave })

						While  nLBr8 <> 0 .and. nLBr8 <= len(aProcBR8) .and. (aProcBR8[nLBr8,1]+substr(aProcBR8[nLBr8,2],1,nPosTam) ) == cChave .and. lContinua
							//log para controle de usuarios processados para rasterar cada procedimento
							If lGerarLog
								PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] loop ascan 2. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
								nHorIni2 := Seconds()
							Endif
							lValBI3 := .F.

						    nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2] })

						    If nPos == 0
					    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						    //³ Posiciona o BI3 para buscar o BI3_APOSRG 0=Nao;1=Sim       ³
						    //³ Caso o plano seja regulamentado e considerado q o usuario  ³
						    //³ tenha cobertura ao procedimento                            ³
						    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						    	nHorIni4 := Seconds()

								nPosBI3 := Ascan(aProcBI3,{ |x| x[1] == xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao })

                                If nPosBI3 == 0
									BI3->(DbSetOrder(1))
									BI3->(MsSeek(xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao))
								    If Empty(BI3->BI3_APOSRG) .or. BI3->BI3_APOSRG == "1"
								   		lValBI3 := .T.
									Endif
									aadd(aProcBI3,{xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao,lValBI3,BI3->BI3_CODSEG })   
							    Else
								   lValBI3 := aProcBI3[nPosBI3,2]
							    Endif

								//log acesso ao bi3
								If lGerarLog
									PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] achou : ["+IF(lValBI3,"Sim","Nao")+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni4,10,3))+"] Segundo(s)","LOGBI3.SIP")
								Endif

								If ! lValBI3
	   							    aRet := PLSVLDCSIP(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),;
	   							    				  dDatFim,"",aProcBR8[nLBr8,1],aProcBR8[nLBr8,2],;
	   							    				  cCodPla,cVersao)
								   If  aRet[1]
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

						If ! lTemCob
							nDiasExp := 0
							nOldi := i
						Else         
							nOldi := i
							While nOldi <= len(aSip) .and. aSip[nOldi][2] == cKey
								nOldi++
							Enddo
						Endif
					Endif
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica o Item...					                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRet      := {}
					cChave    := aSip[i,iCodPad] + aSip[i,iCodPsa]
					lTemCob   := .F.
					//log para controle de usuarios processados para rasterar cada procedimento
					If lGerarLog
						PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] ascan 3. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
						nHorIni2 := Seconds()	
	                Endif
			    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				    //³ Verifica se usuario tem cobertura para determinado procedimento... ³
				    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
					If  nLBr8 <> 0
						lValBI3 := .F.

						nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2] })					

						If nPos == 0
					    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						    //³ Posiciona o BI3 para buscar o BI3_APOSRG 0=Nao;1=Sim       ³
						    //³ Caso o plano seja regulamentado e considerado q o usuario  ³
						    //³ tenha cobertura ao procedimento                            ³
						    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     				    	nHorIni4 := Seconds()

							nPosBI3 := Ascan(aProcBI3,{ |x| x[1] == xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao })

	                        If nPosBI3 == 0
								BI3->(DbSetOrder(1))
								BI3->(MsSeek(xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao))
								If Empty(BI3->BI3_APOSRG) .or. BI3->BI3_APOSRG == "1"
							   		lValBI3 := .T.
								Endif
								//Adciona ao vetor para nao buscar os mesmos dados      				       
								aadd(aProcBI3,{xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao,lValBI3,BI3->BI3_CODSEG })   
						    Else
							   lValBI3 := aProcBI3[nPosBI3,2]
						    Endif

							//log acesso ao bi3
							If lGerarLog
								PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] achou : ["+IF(lValBI3,"Sim","Nao")+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni4,10,3))+"] Segundo(s)","LOGBI3.SIP")
				            Endif

							If ! lValBI3 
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

					If  ! lTemCob
						nDiasExp := 0
						nOldi := i					
					Else            
						nOldi := i
						While nOldi <= len(aSip) .and. aSip[nOldi][2] == cKey
							nOldi++
						Enddo
					Endif
				Endif 
			Else //caso seja o tem internacao faz a verificacao no produto
    	    	nHorIni4 := Seconds()

				nPosBI3 := Ascan(aProcBI3,{ |x| x[1] == xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao })

                If nPosBI3 == 0
					BI3->(DbSetOrder(1))
					BI3->(MsSeek(xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao))
				    If Empty(BI3->BI3_CODSEG) .or. BI3->BI3_CODSEG $ AllTrim(cSegInt)
				   		lValBI3 := .T.
				   		lTemCob  := .T.
				   		nOldi    := i + 1
					Endif
					aadd(aProcBI3,{xFilial("BI3")+BA1->BA1_CODINT+cCodPla+cVersao,lValBI3,BI3->BI3_CODSEG })   
			    Else              
				   If Empty(aProcBI3[nPosBI3,3]) .or. aProcBI3[nPosBI3,3] $ AllTrim(cSegInt)
				       lValBI3 := .T.
					   lTemCob  := .T.
					   nOldi    := i + 1 //somar 1 no loop do sip
				   Endif
			    Endif

				If  ! lTemCob
					nDiasExp := 0
		        Endif

				//log acesso ao bi3
				If lGerarLog
					PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] achou : ["+IF(lValBI3,"Sim","Nao")+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni4,10,3))+"] Segundo(s)","LOGBI3.SIP")
		        Endif
			Endif
	    Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acumula valores no item...			                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSIPAux[i] := nDiasExp
		
		//Função específica para calculo RDC 28 
		If 	nOpcao = 1 .And.;
			nDiasExp > 0 .And.;
			((aSIP[i,iTipGui] = "  " .and. aSIP[i,iNivel] $ "8,9") .or.	aSIP[i,iTipGui] <> "  ")
			
		   PL135RDC1(i,aSip,dDatIni,dDatFim,nDiasExp)		 
		   
		EndIf
		
		If nLogDad = 2
		    cLogDad := "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
			cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
		    cLogdad += "Matric:"+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+";"
		    cLogDad += "Nome:"+BA1->BA1_NOMUSR+";"
		    cLogDad += "Cod Emp:"+BA1->BA1_CODEMP+";"
		    cLogDad += "Prod/Versao:"+cCodpla+"/"+cVersao+";"
		    cLogDad += "Proc:"+aSIP[i,iCodPad]+"/"+aSIP[i,iCodPsa]+";"
		    cLogDad += "Nat:"+aSIP[i,iCodigo]+";"
		    cLogDad += "Dias Exp:"+StrZero(nDiasExp,3)
			PlsLogFil(cLogDad,"ANEXO_IIBEN.SIP")					
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acumula valores nos niveis superiores...                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		x := i
		While .T.
			If  aSIP[x,iProxSup] == 0
				Exit
			Endif
			x := aSIP[x,iProxSup]
			If ((aSIPAux[x] = 9999) .or. (aSIPAux[x] > nDiasExp) )
				aSIPAux[x] := nDiasExp
			Endif
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pula para proxima ocorrencia do vetor aSIP                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTemCob
			i := nOldi
		Else
			i++
		Endif
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera vetor Auxiliar ...                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCt := 1
	While nCt <= len(aSIP)
		If  aSipAux[nCt] = 9999
			aSipAux[nCt] := 0
		Endif
		nCt++
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores...		                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	i := 1
	While i <= len(aSIP)
		If  aSipAux[i] > 0
			aSip[i,iDiasExp] += aSipAux[i]
		Endif
		i++
	EndDo  
				
	//log para controle de usuarios processados
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGUSU.SIP")
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGUSUT.SIP")		
    Endif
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