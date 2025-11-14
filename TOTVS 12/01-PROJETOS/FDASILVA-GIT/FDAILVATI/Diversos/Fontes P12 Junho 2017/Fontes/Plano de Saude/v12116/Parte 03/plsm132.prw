#include "PROTHEUS.CH"
#include "PLSM130.ch"
        
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLSM132  Ё Autor Ё Wagner Mobile Costa   Ё Data Ё 03/06/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Geracao do resumo para entrega do S.I.P a ANS              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLSM132()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё SIGAPLS                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSM132()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nOpca 		:= 0 
Local aDadUsr       := {}  
Local aSays 		:= {}, aButtons := {}
LOCAL aCabec        := { {"CСd. Proced.","@!",50},{"Descricao de onde o proced. nao estА cadastrado","@!",200} }
Local nInt			:= 0
Local nI			:= 0
Local aTipPlaV
Local aGruBenV
Local a,b
Private aVetTam     := {}
Private cCadastro 	:= STR0001 //"Geracao do Resumo para entrega do S.I.P a ANS"
Private cPerg       := "PLM130"
Private cArqLog     := "PLSSIP.LOG"
Private lGerarLog   := If(file(cArqLog),.T.,.F.)
Private nHorSIP     := 0
Private nHorIni     := 0
Private nHorIni2    := 0
Private nHorIni3    := 0 
Private nHorIni4    := 0
Private aAnexo3		:={}
Private aIntern		:={0,0,0,0,0}
Private aInternA3	:={0,0,0,0,0}
Private aDiaria		:={0,0,0}
Private aDiariaA3	:={0,0,0}
Private aProcBR8	:={}
Private aProcBA1
Private aProcBI3
Private aCriticas   := {}
Private cEmpIntS	:= ""
//Variaveis utilizadas para mostrar numero de exposto 
Private aCabExp       := { {"Item","@!",25},{"Grupos Cobertura","@!",0},{"Carencia","@!",0},{"Grupo1","@!",30},{"Grupo2","@!",30},{"Grupo3","@!",30},{"Grupo4","@!",30}, ;
						{"Grupo5","@!",30},{"Grupo6","@!",30},{"Grupo7","@!",30},{"Grupo8","@!",30},{"Grupo9","@!",30} }
Private aSipExpR    := {}
Private cFase		:= GetNewPar("MV_PLFSSIP","4")
Private cSituac		:= GetNewPar("MV_PLSTSIP","1")
Private nLogDad	    := 1
Private cLogDad	    := ""
Private cFimLim		:= CHR(13)+CHR(10)

cFase 	:= "'"+StrTran(cFase,",","','")+"'"
cSituac := "'"+StrTran(cSituac,",","','")+"'"

BD5->(DBSetOrder(1)) // Cabecalho de Guia Ambulatorial
BE4->(DBSetOrder(1)) // Cabecalho de Guia de Internacao
BAQ->(DBSetOrder(1)) // Especialidades Medicas
BG9->(DBSetOrder(1)) // Grupo / Empresa
BT5->(DBSetOrder(1)) // Grupo / Empresa X Contratos
BQC->(DBSetOrder(1)) // Sub Contratos

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1() //nova pergunta...
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se campos novos ja foram criados                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  BD5->(FieldPos("BD5_REGATE")) == 0 .or. ;
	BD5->(FieldPos("BD5_REGFOR")) == 0 .or. ;
	BE4->(FieldPos("BE4_GUIAIN")) == 0 .or. ;
	BE4->(FieldPos("BE4_ATENRN")) == 0
	msgalert("Campos necessarios a esta rotina nao encontrados: BD5_REGATE, BD5_REGFOR, BE4_GUIAIN, BE4_ATENRN, os mesmos serao ignorados","Campos inexistentes") 
//	Return()
Endif	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aSays,STR0002) //"Efetua a geracao do resumo mensal do S.I.P para entrega a ANS, baseado nas definicoes"
AADD(aSays,STR0003) //"da tabela de Naturezas de Saude."
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch( cCadastro, aSays, aButtons,, 160 )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa geracao do arquivo SIP                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nOpca == 1
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Parametros:																 Ё
	//Ё                										                     Ё
	//Ё mv_par01 // Data Inicio                                                  Ё
	//Ё mv_par02 // Data Fim                                                     Ё
	//Ё mv_par03 // Grupo Gerencial                                              Ё
	//Ё mv_par04 // Codigo da Operadora                                          Ё
	//Ё mv_par05 // Grupo Empresa Inicial                                        Ё
	//Ё mv_par06 // Grupo Empresa Final                                          Ё
	//Ё mv_par07 // Matricula Inicial                                            Ё
	//Ё mv_par08 // Matricula Final                                              Ё
	//Ё mv_par09 // Reprocessamento                                              Ё
	//Ё mv_par10 // Tipo de Plano                                                Ё
	//Ё mv_par11 // Grupo de Beneficiario                                        Ё
	//Ё mv_par12 // Segmentacao/Intern		                                     Ё
	//Ё mv_par13 // Empresas Intercambio	                                     Ё
	//Ё mv_par14 // Calcular ( Exposto / Valor / Ambos )                         Ё
	//Ё mv_par15 // Anexos   ( II e III / IV / Ambos )                           Ё	
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	cAnoIni  := strzero(year(dDatIni),4)
	cMesIni  := strzero(month(dDatIni),2)
	cAnoFim  := strzero(year(dDatFim),4)
	cMesFim  := strzero(month(dDatFim),2)
	cAnoMes  := cAnoFim + cMesFim
	nDiasPer := dDatFim - dDatIni
	cSegInt  := AllTrim(mv_par12)
	cEmpInt  := AllTrim(mv_par13)
	nCalcVl  := mv_par14
	nAnexos  := mv_par15
	nLogDad  := mv_par16
	 	
	nInt := len( cEmpInt )
	If nInt > 0	
		cEmpIntS  := "'"
		for nI := 1 to nInt
			If  substr(cEmpInt,nI,1)==","
				cEmpIntS += "','"
			Else 
				cEmpIntS += substr(cEmpInt,nI,1)
			Endif
		next
		cEmpIntS += "'"
	Endif	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se intervalo esta no mesmo ano								     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cAnoIni <> cAnoFim
		MsgStop("Intervalo de datas deve pertencer ao mesmo ano.")
		Return
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ja houve processamento para os parametros informados no      Ё
	//Ё BDZ - Resumo de Apuracao Mensal                                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lOk := .F.
	BDZ->(DbSetOrder(3))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria vetor com tipos de contratos                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If     nPlano == 1
		aTipPlaV := { {"1","Individual/Familiar"      } }
	ElseIf nPlano == 2
		aTipPlaV := { {"2","Coletivo sem patrocinador"} }
	ElseIf nPlano == 3
		aTipPlaV := { {"3","Coletivo com patrocinador"} }
	Else
		aTipPlaV := { {"1","Individual/Familiar"      },;
		{"2","Coletivo sem patrocinador"},;
		{"3","Coletivo com patrocinador"} }
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria vetor com grupos de beneficiarios                                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If     nGrupo == 1
		aGruBenV := { {"1","Beneficiarios expostos"    } }
	ElseIf nGrupo == 2
		aGruBenV := { {"2","Expostos nao Beneficiarios"} }
	ElseIf nGrupo == 3
		aGruBenV := { {"3","Beneficiarios nao expostos"} }
	Else
		aGruBenV := { {"1","Beneficiarios expostos"    },;
		{"2","Expostos nao Beneficiarios"},;
		{"3","Beneficiarios nao expostos"} }
	Endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa cada tipo de contrato                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For a := 1 to len(aTipPlaV)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa cada grupo de beneficiario                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For b := 1 to len(aGruBenV)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se ja houve processamento para os parametros informados         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  BDZ->(MsSeek(xFilial("BDZ")+cOper+cAnoMes+cGrupo+aTipPlaV[a,1]+aGruBenV[b,1]))	
    			lOk := .T.
                Exit
            Endif
        Next
    Next

	If  lOk
		If  nReproc == 1
			cMsg := "Rotina ja processada para os parametros informados." + chr(13)
			cMsg += chr(13)
			cMsg += "     Operadora: " + cOper + chr(13)
			cMsg += "     Mes/Ano: "   + cMesFim + "/" + cAnoFim + chr(13)
			cMsg += "     Grupo: "     + cGrupo + chr(13)
			cMsg += chr(13)
			cMsg += chr(13)
			cMsg += "O movimento gerado pelo processamento anterior sera mantido." + chr(13)
			cMsg += "E os valores ja processados serao substituidos pelo reprocessamento" + chr(13) + chr(13)
			cMsg += "Deseja confirmar o reprocessamento ?" + chr(13)
			If  MsgYesNo(cMsg,"Reprocessamento")
/*				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Exclui registros do BDZ                                            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For a := 1 to len(aTipPlaV)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Processa cada grupo de beneficiario                                      Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					For b := 1 to len(aGruBenV)
						cSql := " DELETE FROM " + RetSqlName("BDZ")
						cSql += " WHERE BDZ_FILIAL = '" + xFilial("BDZ") + "' AND "
						cSql += "       BDZ_CODOPE = '" + cOper          + "' AND "
						cSql += "       BDZ_ANOMES = '" + cAnoMes        + "' AND "
						cSql += "       BDZ_GRUGEN = '" + cGrupo         + "' "
						cSql += "       BDZ_TIPPLA = '" + aTipPlaV[a,1]  + "' "
						cSql += "       BDZ_GRUBEN = '" + aGruBenV[b,1]  + "' "
						TcSqlExec(cSql)
				    Next
				Next */ // Mantem estas linhas acima para case seja preciso deletar os registros		
			Else
				msgstop("Rotina ja processada para os parametros informados.","Processamento cancelado")
				Return
			Endif
		Else
			msgstop("Rotina ja processada para os parametros informados.","Processamento cancelado")
			Return
		Endif
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define variaveis                                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Prepara vetor aSip com estrutura do SIP 								   Ё
	//Ё Monta vetor conforme Grupo Gerencial selecionado e calcula suas Carencias  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	msAguarde( {|| Pls132Prep() }, "Preparando ambiente ...","", .T.)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se conseguiu montar o vetor aSip                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  len(aSIP) == 0
		ApMsgAlert("Nao existe estrutura SIP cadastrada. Verifique.") // mudar para str????
		Return
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa geracao do resumo do SIP                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nAnexos == 1 .or. nAnexos == 3 
		Proc2BarGauge( { || PLS132PROC()},STR0006 + cMesFim + "/" + cAnoFim,STR0007,"") //"Gerando resumo S.I.P - Mes - "  "Processando..."
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa geracao do resumo do SIP - Anexo 4                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nAnexos == 2 .or. nAnexos == 3 
		PLM132A4()
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de tempo de processamento                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cMsg := "Geracao do resumo do SIP concluido." + chr(13)
	cMsg += chr(13)
	cMsg += "     Inicio: " + hHorIni + "     Fim: " + time()
	msgalert(cMsg,"Fim do processamento")

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe tela com inconsistencias encontradas durante o processo...    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aCriticas) > 0
		PlsCriGen(aCriticas, aCabec, "Criticas...")
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()
	
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLS132PREPЁ Autor Ё Angelo Sperandio      Ё Data Ё 22/01/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Prepara ambiente para processar SIP                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLS132PREP()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLS132PREP()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

If lGerarLOG
   nHorSip := Seconds()
   nHorIni := Seconds()
   nHorIni2:= Seconds()
   nHorIni3:= Seconds()
   nHorIni4:= Seconds()
Endif

If lGerarLog
   PlsLogFil(Space(03)+"-> Preparacao inicio -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena arquivos		                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
BR8->(DbSetOrder(1))
BSB->(DbSetOrder(1))
BQU->(DbSetOrder(1))
BG1->(DbSetOrder(1))
BG3->(DbSetOrder(1))
BR4->(DbSetOrder(1))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BSB - Grupo Gerencial                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BSB->(msSeek(xFilial("BSB")+cGrupo))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Prepara variaveis de Controle para todos tipos de Tabela...              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQryBr4 := " SELECT BR4_CODPAD FROM " + cNameBR4
cQryBr4 += " WHERE BR4_FILIAL = '" + xFilial("BR4")+ "' AND "
cQryBr4 += " D_E_L_E_T_ <> '*' "
cQryBr4 += " GROUP BY  BR4_CODPAD"
cQryBr4 += " ORDER BY BR4_CODPAD "
PLSQuery(cQryBr4,"BR4QRY")

If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BR4 346 " + cQryBr4,"LOGQRY.SIP")
Endif

While ! BR4QRY->(Eof())

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis...     								             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodIte := "0"
	aVetTmp := {}
	nTot    := 0
	nCtI    := 0
	nCtF    := 0
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria estrutura do tipo de procedimento no array...                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Modificado vetor para utilizar na sequencia...                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

If lGerarLog
   PlsLogFil(Space(03)+"-> Preparacao parte 1    -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mensagem de processamento                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
msProcTxt("Carregando estrutura do SIP ...")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta vetor com estrutura do SIP                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aSIP := {} 
//aadd(aSIP,{"","","","","","",0,"",0,0,0,0,0,0,0,.F.,0,0,""})
//i := len(aSIP)
//aSIP[i,iSeq] := i
BF0->(DbSetOrder(1)) 	// Naturezas de Saude - cabecalho
BF0->(MsSeek(xFilial("BF0")+cGrupo))

While ! BF0->(Eof()) .and. BF0->BF0_FILIAL == xFilial("BF0") .and. BF0->BF0_GRUGEN == cGrupo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	msProcTxt("Carregando estrutura: " + BF0->BF0_CODIGO)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Busca procedimentos deste subgrupo                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  BF0->BF0_NIVEL <> "3" 
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Adiciona Grupo/SubGrupo ao vetor                                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Adiciona Item ao vetor  			                                  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Mensagem de processamento                                                Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				msProcTxt("Carregando estrutura: " + BF0->BF0_CODIGO + " / " + BFA->BFA_CODPSA)
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Salta registros: Codigo da Tabela Padrao vazio ou                     Ё
				//Ё                  registro nao ativo                                   Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  Empty(BFA->BFA_CODPSA) .or. BFA->BFA_ATIVO <> "1"
					BFA->(DbSkip())
					Loop
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acessa BR8 - Tabela Padrao                                            Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If ! BR8->(MsSeek(xFilial("BR8")+BFA->(BFA_CODPAD+BFA_CODPSA)))
					BFA->(DbSkip())
					Loop
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica posicao no vetor cfe tipo de tabela...                       Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nPosTam := aScan(aVetTam,{|u| u[1] == BR8->BR8_CODPAD})
				If nPosTam == 0
					BFA->(DbSkip())
					Loop
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se for item grava, senao procura item em BR8                          Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Procura a maior carencia para este grupo/sub-grupo					  Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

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
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava carencia para este grupo/sub-grupo					  		  Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nPosSip := aScan(aSip,{|x| x[iCodigo] == BF0->BF0_CODIGO .and.;
						                        x[iCodPsa] == BFA->BFA_CODPSA})						                           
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
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                               Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BF0->(DbSkip())
Enddo

If lGerarLog
   PlsLogFil(Space(03)+"-> Preparacao parte 2    -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva posicao do codigo superior para agilizar atualizacao de qtd/vlr    Ё
//Ё nos codigos superiores nas demais rotinas do programa                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to len(aSIP)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	msProcTxt("Otimizando estrutura do SIP: " + aSIP[i,iCodigo])
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o codigo superior                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	If AllTrim(aSIP[i,iCodigo]) =  "1"
		aSIP[i,iProxSup] := 0	
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula carencia do procedimento em dias                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to len(aSIP)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	msProcTxt("Calculando carencia: " + aSIP[i,iCodigo] + " / " + aSIP[i,iCodPsa])
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula a carencia para o procedimento                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nDiasCar := aSIP[i,iQtdCar]
	cUnCar   := aSIP[i,iUniCar]
	If  cUnCar $ "2,3,4" // Dias,Meses,Anos
		nDiasCar := PLSCarDias(nDiasCar,cUnCar) // Transforma em dias
	Else
		nDiasCar := 0
	Endif          
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Salva carencia do procedimento na tabema aSIP              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aSIP[i,iDiasCar] := nDiasCar
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores nos niveis superiores...                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  aSIP[i,iProxSup] <> 0
		x := aSIP[i,iProxSup]
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se carencia do procedimento atual eh maior que    Ё
		//Ё a carencia do nivel superior                               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  aSIP[x,iDiasCar] <  aSIP[i,iDiasCar]
			aSIP[x,iDiasCar] := aSIP[i,iDiasCar]
		Endif
	EndIf
Next

If lGerarLog
   PlsLogFil(Space(03)+"-> Preparacao parte 3    -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPls132ProcЁ Autor Ё Wagner Mobile Costa   Ё Data Ё 03.06.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Processa geracao do resumo SIP                             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Pls132Proc()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PLS132PROC()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local a,b,c
Local aGruBenA3
Local nIndiceE := 3
Local i

If lGerarLog
   PlsLogFil(Space(03)+"-> Processamento inicio    -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria vetor com tipos de contratos                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aTipPla
If     nPlano == 1
	aTipPla := { {"1","Individual/Familiar"      } }
ElseIf nPlano == 2
	aTipPla := { {"2","Coletivo sem patrocinador"} }
ElseIf nPlano == 3
	aTipPla := { {"3","Coletivo com patrocinador"} }
Else
	aTipPla := { {"1","Individual/Familiar"      },;
	{"2","Coletivo sem patrocinador"},;
	{"3","Coletivo com patrocinador"} }
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria vetor com grupos de beneficiarios                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aGruBen
If     nGrupo == 1
	aGruBen := { {"1","Beneficiarios expostos"    } }
ElseIf nGrupo == 2
	aGruBen := { {"2","Expostos nao Beneficiarios"} }
ElseIf nGrupo == 3
	aGruBen := { {"3","Beneficiarios nao expostos"} }
Else
	aGruBen := { {"1","Beneficiarios expostos"    },;
	{"2","Expostos nao Beneficiarios"},;
	{"3","Beneficiarios nao expostos"} }
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private nTotBenef := 0
Private nQtdBenef := 0
Private nExpostos := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Array com os procedimentos do BR8 para verificacao de usuarios expostos  Ё
//Ё Posicao 1		BR8_FILIAL                              			     	   Ё
//Ё Posicao 2       BR8_CODPAD        						                 	   Ё
//Ё Posicao 3		BR8_CODPSA												 	   Ё
//Ё Posicao 4       BR8_NIVEL                       					     	   Ё
//Ё Posicao 5       BR8_CLASIP						                         	   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BR8_CODPAD,BR8_CODPSA,BR8_NIVEL,BR8_CLASP2 "
cFiltro += " FROM "+ RetSQLName("BR8")
cFiltro += " WHERE BR8_FILIAL = '"+xFilial('BR8')+"' "
cFiltro += " AND D_E_L_E_T_ = ' ' "
cFiltro += " ORDER BY BR8_FILIAL,BR8_CODPAD,BR8_CODPSA" 
PLSQuery(cFiltro,"BR8QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BR8 732 " + cFiltro,"LOGQRY.SIP")
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BR8 para carregar o arrey aProcBR8                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BR8QRY->(dbEval({ || aadd(aProcBR8,{BR8QRY->BR8_CODPAD,BR8QRY->BR8_CODPSA,BR8QRY->BR8_NIVEL,BR8QRY->BR8_CLASP2}) }))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BR8QRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Array Anexo 3						                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT X5_CHAVE "
cFiltro += " FROM "+ RetSQLName("SX5")
cFiltro += " WHERE X5_FILIAL = '" + xFilial("SX5") + "' AND X5_TABELA = 'BS' "
PLSQuery(cFiltro,"SX5QRY")                                                   
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry SX5 750 " + cFiltro,"LOGQRY.SIP")
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa SX5 para carregar o arrey aAnexo3                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX5QRY->(dbEval({ || aadd(aAnexo3,{SX5QRY->X5_CHAVE,0}) }))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX5QRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta tamanho da regua                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BarGauge1Set(9)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa cada tipo de contrato                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For a := 1 to len(aTipPla)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa cada grupo de beneficiario                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For b := 1 to len(aGruBen)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Mensagem de processamento                                                Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IncProcG1("Processando: " + alltrim(aTipPla[a,2]) + " / " + alltrim(aGruBen[b,2]))
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Calcula qtd de expostos                                                  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nQtdBenef := 0 
		If nCalcVl == 1 .or. nCalcVl == 3
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Ponto de entrada para permitir calculo de exposto de acordo com regra do cliente Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nIndiceE += 1
		    aSipExpR := {}
			If ExistBlock("PL130EXP")
			    aSipExpR := ExecBlock("PL130EXP",.F.,.F.,{cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2],cEmpIntS,nIndiceE,aSipExpR,aSip})
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula valores...		                                   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For i := 1 to len(aSipExpR)
					nPos := aScan(aSip,{|x| AllTrim(x[iCodigo]) == AllTrim(aSipExpR[i,1])})
					If  nPos > 0
						aSip[nPos,iDiasExp] += aSipExpR[i,4]
					Endif					
				Next  
			Else
				PLS132EXP(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])				
    		Endif
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Calcula valores de acordo com as movimentacoes                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nCalcVl == 2 .or. nCalcVl == 3
        //If  nCalcVl == 1 .and. nQtdBenef > 0
			PLS132VLR(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava expostos/valores calculados                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLS132GRV(aTipPla[a,1],aTipPla[a,2],aGruBen[b,1],aGruBen[b,2])
	Next
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula valores de acordo com as movimentacoes para internacao           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nCalcVl == 2 .or. nCalcVl == 3
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria vetor com grupos de beneficiarios                                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aGruBenA3 := { {"1","Beneficiarios expostos"    },;
				 {"2","Expostos nao Beneficiarios"} }
    
    aInternA3 := {0,0,0,0,0}		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa cada grupo de beneficiario para o anexo 3 (internacoes)         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nHorIni := Seconds()
	For c := 1 to len(aGruBenA3)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё OBS so executa se for diferente de Beneficiarios nao expostos            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF aGruBenA3[c,1] <> "3" // Beneficiarios nao expostos
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Totaliza valores de internacoes Anexo 3                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ExistBlock("PLS130IN")
			   aIntern := ExecBlock("PLS130IN",.F.,.F.,{cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aGruBenA3[c,1]})
			   aInternA3[1] += aIntern[1]
			   aInternA3[2] += aIntern[2]
			   aInternA3[3] += aIntern[3]
			   aInternA3[4] += aIntern[4]
			   aInternA3[5] += aIntern[5]
			Else
			   aIntern := PLS132A3I(cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aGruBenA3[c,1])
			   aInternA3[1] += aIntern[1]
			   aInternA3[2] += aIntern[2]
			   aInternA3[3] += aIntern[3]
			   aInternA3[4] += aIntern[4]
			   aInternA3[5] += aIntern[5]
			EndIf                        
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Totaliza valores de Diarias Anexo 3                          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ExistBlock("PLS130DI")
			   aDiaria := ExecBlock("PLS130DI",.F.,.F.,{cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aGruBenA3[c,1]})
			   aDiariaA3[1] += aDiaria[1]
			   aDiariaA3[2] += aDiaria[2]
			   aDiariaA3[3] += aDiaria[3]
			Else
			   aDiaria := PLS132A3D(cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,aGruBenA3[c,1])
			   aDiariaA3[1] += aDiaria[1]
			   aDiariaA3[2] += aDiaria[2]
			   aDiariaA3[3] += aDiaria[3]
			EndIf
		EndIf	
	Next
	//log    
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Ponto de Entrada ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGPE.SIP")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava registros no BDZ pro Anexo3                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nHorIni := Seconds()
	PLM132A3GRV()
	
	//log    
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] BDZ A3 Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBDZ.SIP")
	Endif
Endif	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Zera Variaveis						                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

If lGerarLog
   PlsLogFil(Space(03)+"-> Processamento fim -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
   nHorSip := Seconds()
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLS132EXP Ё Autor Ё Wagner Mobile Costa   Ё Data Ё 03.06.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Identifica qtd de expostos por natureza de saude           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLS132EXP(cTipPla,dTipPla,cGruBen,dGruBen)                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ cTipPla: indica o tipo de plano                            Ё╠╠
╠╠Ё          Ё          Ex: 1-Individual/Familiar                         Ё╠╠
╠╠Ё          Ё              2-Coletivo sem patrocinador                   Ё╠╠
╠╠Ё          Ё              3-Coletivo com patrocinador                   Ё╠╠
╠╠Ё          Ё cGruBen: indica o grupo de beneficiarios                   Ё╠╠
╠╠Ё          Ё          Ex: 1-Beneficiarios expostos                      Ё╠╠
╠╠Ё          Ё              2-Expostos nao beneficiarios                  Ё╠╠
╠╠Ё          Ё              3-Beneficiarios nao expostos                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLS132EXP(cTipPla,dTipPla,cGruBen,dGruBen,lGrpEmp,dDtCalcI,dDtCalcF,nOpcao, cSgInt)
Local nTemp, cChave, lContinua, aRet, lTemCob, aStruCod, nTmp, nTempor

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tabelas envolvidas:                                                      Ё
//Ё    BA1 - Usuarios                                                        Ё
//Ё    BA3 - Familias                                                        Ё
//Ё    BG9 - Grupo Empresa                                                   Ё
//Ё    BQC - Sub-Contrato                                                    Ё
//Ё    BCA - Historico de Bloqueios do usuario                               Ё
//Ё    BSB - Grupos Gerenciais                                               Ё
//Ё    BF0 - Naturezas de Saude (Cabecalho)                                  Ё
//Ё    BFA - Detalhes/Classificacao Saude (Detalhe)                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros para processamento ...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё From ...                                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFrom   := " FROM " + cNameBA1 + ", " + cNameBA3
If lGrpEmp
	cFrom   += ", " + cNameBG9
	If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
		cFrom   += ", " + cNameBQC
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Where BA1-Usuarios ...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Beneficiarios expostos                                                   Ё
		//Ё Beneficiarios da operadora que esta enviando as informacoes e tem o      Ё
		//Ё servico fornecido majoriatariamente pela mesma                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "1" // Beneficiarios expostos
			cWhere  += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cWhere  += " BA1_INFANS <> '0' "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Expostos nao beneficiarios                                               Ё
			//Ё Beneficiarios de outra operadora mas que tem o servico fornecido         Ё
			//Ё majoritariamente pela operadora que esta enviando as informacoes         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "2" // Expostos nao beneficiarios
			cWhere  += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Beneficiarios nao expostos                                               Ё
			//Ё Beneficiarios da operadora que esta enviando as informacoes que tem o    Ё
			//Ё servico fornecido majoriatariamente por outra operadora                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "3" // Beneficiarios nao expostos
			cWhere  += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cWhere  += " BA1_INFANS <> '0' "		
	EndCase
EndIf

cWhere  +=       " AND BA1_DATADM <= '" + Dtos(dDatFim) + "' AND "
cWhere  +=         cNameBa1 + ".D_E_L_E_T_ <> '*' AND "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Where BA3-Familias/Usuarios ...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cWhere  +=       " BA3_FILIAL = '" + xFilial("BA3") + "' AND "
cWhere  +=       " BA3_CODINT = BA1_CODINT AND "
cWhere  +=       " BA3_CODEMP = BA1_CODEMP AND "
cWhere  +=       " BA3_MATRIC = BA1_MATRIC AND "
If nOpcao == 1
   cWhere  +=    " ( (BA1_CODPLA =  '    ' AND BA3_CODPLA =  '" + cProdIni + "') OR (BA1_CODPLA = '" + cProdIni + "') ) AND "
EndIf
cWhere  +=         cNameBA3 + ".D_E_L_E_T_ <> '*' "
If lGrpEmp
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Where BG9-Grupo/Empresa ...                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cWhere  +=       " AND BG9_FILIAL = '" + xFilial("BG9") + "' AND "
	cWhere  +=       " BG9_CODINT = BA1_CODINT AND "
	cWhere  +=       " BG9_CODIGO = BA3_CODEMP AND "
	cWhere  +=         cNameBG9 + ".D_E_L_E_T_ <> '*' AND "
	If  alltrim(cTipPla) == "1" // Tipo Plano = Individual/Familiar
		cWhere  +=   " BG9_TIPO = '1' " // Pessoa Fisica
	Else
		cWhere  +=   " BG9_TIPO = '2' " // Pessoa Juridica
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Where BQC-SubContrato ...                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros ...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := "SELECT BA1_NOMUSR, " +cNameBA1 
cFiltro += ".R_E_C_N_O_ AS REGBA1, " + cNameBA3 + ".R_E_C_N_O_ AS REGBA3 "
cFiltro += cFrom
cFiltro += cWhere
PLSQuery(cFiltro,"BA1QRY")

If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BA1 1051 " + cFiltro,"LOGQRY.SIP")
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta tamanho da regua                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nQtd:=0
BA1QRY->(DBEval( { | | nQtd ++ }))

BA1QRY->(DbGoTop())

BarGauge2Set(nQtd)
IncProcG2(STR0008)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa registros selecionados                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BA1QRY->(Eof())
	nHorIni := Seconds()
	nHorIni2 := Seconds()
	nHorIni3:= Seconds()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IncProcG2("Calculando expostos - verificando usuario: " + BA1QRY->BA1_NOMUSR)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona BA1                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    BA1->(dbGoTo(BA1QRY->REGBA1))    
    BA3->(dbGoTo(BA1QRY->REGBA3))    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o numero de beneficiАrios RDC 28                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If 	nOpcao = 1
		PL135BENEF(aProcRDCV,cOper,cTipPla,dTipPla,cGruBen,dGruBen)
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se nao existe historico de bloqueio do Usuario e                      Ё
	//Ё    a data de bloqueio do usuario eh anterior ao periodo do SIB        Ё
	//Ё    -> despreza o usuario                                              Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  !empty(BA1->BA1_DATBLO) .and. ;
	    dtos(BA1->BA1_DATBLO) < dtos(dDatFim)
    	
    	BA1QRY->(DbSkip())
        Loop                   
        
    Endif        
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se no fim do periodo o beneficiario estava bloqueado.        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lTemCob   := .F.
	lBenBlo := .F.
	lBlqAns := .F.
	dDatBlo := StoD("")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa historico de bloqueio                                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula qtd e inicializa variaveis                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nTotBenef ++
	nQtdBenef ++
	nDiasCar1 := 0
	aSipAux := array(len(aSip))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Zera vetor Auxiliar ...                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa vetor aSIP ...                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While i <= len(aSIP) 
		//log para controle de usuarios processados para rasterar cada procedimento
		If lGerarLog
			PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"]  Proced. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni3,10,3))+"] Segundo(s)","LOGUSU.SIP")
			nHorIni3 := Seconds()
		Endif	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica somente os que possuem procedimento relacionado...	Ё
		//Ё e qdo for <> de internacao 									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  val(aSip[i,iCodPsa]) = 0 .and. aSIP[i,iTipGui] = "  " //(AllTrim(aSip[i,2]) <> "15" .and. AllTrim(aSip[i,2]) <> "1.5")
			i++
			Loop
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Calcula exposto...						                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se for item da internacao 15 ou 1.5 verifica cobertura no produto do usuario	Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            lValBI3 := .F.                                                                              
			nOldi := i
            If aSIP[i,iTipGui] = "  "
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona Tabela Padrao...									Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				 nLBr8 := aScan(aProcBR8,{ |x| x[1]+x[2] == aSIP[i,iCodPad]+aSIP[i,iCodPsa] })
				//log para controle de usuarios processados para rasterar cada procedimento
				If lGerarLog
					PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] ascan 1. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
					nHorIni2 := Seconds()
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica cobertura...									   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  aSIP[i,iNivel] <> "9"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona tipo da Tabela...		   				           Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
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

				    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Processa tabela padrao...         				           Ё
					    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
					    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						    //Ё Posiciona o BI3 para buscar o BI3_APOSRG 0=Nao;1=Sim       Ё
						    //Ё Caso o plano seja regulamentado e considerado q o usuario  Ё
						    //Ё tenha cobertura ao procedimento                            Ё
						    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica o Item...					                       Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aRet      := {}
					cChave    := aSip[i,iCodPad] + aSip[i,iCodPsa]
					lTemCob   := .F.
					//log para controle de usuarios processados para rasterar cada procedimento
					If lGerarLog
						PlsLogFil(Space(03)+"		-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] ascan 3. ["+aSip[i,iCodPad]+aSip[i,iCodPsa]+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGUSU.SIP")
						nHorIni2 := Seconds()	
	                Endif
			    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				    //Ё Verifica se usuario tem cobertura para determinado procedimento... Ё
				    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					If  nLBr8 <> 0
						lValBI3 := .F.

						nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+aProcBR8[nLBr8,1]+aProcBR8[nLBr8,2] })					

						If nPos == 0
					    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						    //Ё Posiciona o BI3 para buscar o BI3_APOSRG 0=Nao;1=Sim       Ё
						    //Ё Caso o plano seja regulamentado e considerado q o usuario  Ё
						    //Ё tenha cobertura ao procedimento                            Ё
						    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acumula valores no item...			                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aSIPAux[i] := nDiasExp
		
		//FunГЦo especМfica para calculo RDC 28 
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
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acumula valores nos niveis superiores...                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pula para proxima ocorrencia do vetor aSIP                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lTemCob
			i := nOldi
		Else
			i++
		Endif
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Zera vetor Auxiliar ...                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nCt := 1
	While nCt <= len(aSIP)
		If  aSipAux[nCt] = 9999
			aSipAux[nCt] := 0
		Endif
		nCt++
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores...		                                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1QRY->(DbSkip())
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1QRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLS132VLR Ё Autor Ё Wagner Mobile Costa   Ё Data Ё 03.06.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Identifica valores por natureza de saude                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLS132VLR(cTipPla,dTipPla,cGruBen,dGruBen)                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ cTipPla: indica o tipo de plano                            Ё╠╠
╠╠Ё          Ё          Ex: 1-Individual/Familiar                         Ё╠╠
╠╠Ё          Ё              2-Coletivo sem patrocinador                   Ё╠╠
╠╠Ё          Ё              3-Coletivo com patrocinador                   Ё╠╠
╠╠Ё          Ё cGruBen: indica o grupo de beneficiarios                   Ё╠╠
╠╠Ё          Ё          Ex: 1-Beneficiarios expostos                      Ё╠╠
╠╠Ё          Ё              2-Expostos nao beneficiarios                  Ё╠╠
╠╠Ё          Ё              3-Beneficiarios nao expostos                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLS132VLR(cTipPla,dTipPla,cGruBen,dGruBen)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cNameBA1  := RetSQLName("BA1")
Local cNameBA3  := RetSQLName("BA3")
Local cNameBG9  := RetSQLName("BG9")
Local cNameBQC  := RetSQLName("BQC")
Local cNameBD5  := RetSQLName("BD5")
Local cNameBD6  := RetSQLName("BD6")
Local cNameBE4  := RetSQLName("BE4")
Local cNameBR8  := RetSQLName("BR8")
Local cNameBT5  := RetSQLName("BT5")
Local cFiltroSel 
Local cFiltro
Local cFiltro1 
Local cFiltro2
Local cFiltroBD6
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
Local cFilIA
Local aRetAux   := {} 
Local aGuint	:= {}
Local cTpProc	:= GetNewPar("MV_PLTPSIP","")
Local cTpPsa
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Conta registros para montagem da regua                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltroSel := " SELECT COUNT(*) QTD "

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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
cFiltro += "AND  BA1_DIGITO = BD6_DIGITO AND "
                   
cFiltro1 := " " 
cFiltro2 := " "                                                                                       
If ExistBlock("PL130BEN")
	cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
Else
	Do Case
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Beneficiarios expostos                                                   Ё
		//Ё Beneficiarios da operadora que esta enviando as informacoes e tem o      Ё
		//Ё servico fornecido majoriatariamente pela mesma                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "1" // Beneficiarios expostos
			cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cFiltro2 += "BA1_INFANS <> '0' "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Expostos nao beneficiarios                                               Ё
			//Ё Beneficiarios de outra operadora mas que tem o servico fornecido         Ё
			//Ё majoritariamente pela operadora que esta enviando as informacoes         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "2" // Expostos nao beneficiarios
			cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Beneficiarios nao expostos                                               Ё
			//Ё Beneficiarios da operadora que esta enviando as informacoes que tem o    Ё
			//Ё servico fornecido majoriatariamente por outra operadora                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Case cGruBen == "3" // Beneficiarios nao expostos
			cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cFiltro2 += "BA1_INFANS <> '0' "		
	EndCase
EndIf
cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "

cFiltro2 += "GROUP BY BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, "
cFiltro2 += "         BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, "
cFiltro2 += "         BD6_VERSUB, BD6_PROREL,BD6_BLOCPA "
If BD6->(FieldPos("BD6_ESPEDI")) > 0 
	cFiltro2 += ", BD6_ESPEDI "
EndIf
cFiltro2 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, "
cFiltro2 += "		 BD6_SUBCON, BD6_VERSUB, BD6_CODPAD, BD6_CODPRO "

//log bd6
nHorIni := Seconds()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Totaliza valores por procedimento - Ambulatorial                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nHorIni := Seconds()

cFiltroSel := "SELECT BD6_CODPAD, BD6_CODPRO, BD6_TIPGUI, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, "
cFiltroSel += "SUM(BD6_QTDPRO) BD6_QTDPRO, "
cFiltroSel += "SUM(BD6_VLRPAG) VLRPAG, "
cFiltroSel += "SUM(BD6_VLRTPF) VLRPF, "
cFiltroSel += "BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BD6_PROREL,BD6_BLOCPA "
If BD6->(FieldPos("BD6_ESPEDI")) > 0 
	cFiltroSel += ", BD6_ESPEDI "
EndIf


PLSQuery(cFiltroSel + cFiltro + cFiltro1 + cFiltro2,"BD6QRY")

//Grava Logs
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 1674 " + cFiltroSel + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
Endif
//log    
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Valor Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
Endif

//Altera o filtro para buscar as guias digitadas em regime de intenacao
cFiltroBD6 := cFiltroSel + cFiltro + cFiltro1 + cFiltro2

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta tamanho da regua - Ambulatorial                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nQtd:=1
BD6QRY->(DBEval( { | | nQtd ++ }))

BD6QRY->(DbGoTop())

BarGauge2Set(nQtd)
IncProcG2("Acumulando valores")
      
aProcSip := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BD6 totalizado por produto - Ambulatorial                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BD6QRY->(eof())

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Where BQC-SubContrato ...                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If sBQC <> xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)     //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
	   BQC->(MsSeek(xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
	   sBQC := xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
	Endif
	If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
	
		If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
			If BQC->BQC_PATROC <> '0' // sem patrocinador
				BD6QRY->(DbSkip())
				Loop
			Endif
		Else
			If BQC->BQC_PATROC <> '1' // com patrocinador
				BD6QRY->(DbSkip())
				Loop
			Endif
		Endif
	Endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se a guia e do tipo internacao e nao processa a mesma        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BD5->(FieldPos("BD5_REGATE")) <> 0 .and. BD5->(FieldPos("BD5_REGFOR")) <> 0  //caso o campo nao exista ele nao executa esse item
		If BD5->(msSeek(xFilial("BD5")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			cFilIA := IIf(Empty(BD5->BD5_REGFOR),BD5->BD5_REGATE,BD5->BD5_REGFOR)
			If cFilIA == "1" //1=Internacao ou 2=Ambulatorial
				BD6QRY->(DbSkip())
				Loop
			Endif
		Endif
	Endif
		
	nHorIni := Seconds()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IncProcG2("Acumulando valores para o procedimento: " + BD6QRY->BD6_CODPRO)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodPad := BD6QRY->BD6_CODPAD
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o procedimento tem procedimento relacionado				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(BD6QRY->BD6_PROREL)
		cCodPsa := BD6QRY->BD6_CODPRO
	Else
		cCodPsa := BD6QRY->BD6_PROREL	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Salva valores                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nEventos := BD6QRY->BD6_QTDPRO
	nCusto   := BD6QRY->VLRPAG
	If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1"
		nRecupe  := BD6QRY->VLRPF        
	Else
		nRecupe  := 0
	Endif
	
	nGrp     := 0
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores para o Anexo 3, somente qdo Grupo de Beneficiarios for  Ё
	//Ё	1-Beneficiarios expostos                  								Ё
	//Ё	2-Expostos nao beneficiarios                  							Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cGruBen == "1"  .or. cGruBen == "2"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acumula valores arrey Anexo 3			                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona o BR8 de acordo com o Procedimento			   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  aProcBR8[nLBr8,2] <> cCodPsa           
			nLBr8 := aScan(aProcBR8,{ |x| x[1]+x[2] == cCodPad+cCodPsa })
			If  nLBr8 <> 0
				cClaSip := aProcBR8[nLBr8,4]
			Else
				cClaSip := ""
				nLBr8	:= 1
	        Endif
		Else
			If  nLBr8 <> 0
				cClaSip := aProcBR8[nLBr8,4]
			Else
				cClaSip := ""
				nLBr8	:= 1       
	        Endif
		Endif
		If  ALLTRIM(cClaSip) == "1"
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se ja carregou a guia uma vez e busca o resultado para melhorar desempenho   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    nPos := Ascan(aProcSip,{ |x| x[1] == BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    If nPos == 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se Tipo da Guia e diferente de 3 e busca a especialide no BD5   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  BD6QRY->BD6_TIPGUI <> "03" 
					BD5->(msSeek(xFilial("BD5")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
					sCodEsp := BD5->BD5_CODESP
		        Else 
		     	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				    //Ё Se Tipo de Guia for = 3 busca a especialidade no BE4	                 Ё
				    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				    BE4->(msSeek(xFilial("BE4")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				    sCodEsp := BE4->BE4_CODESP
		        Endif   
		        
		        If BD6->(FieldPos("BD6_ESPEDI")) > 0 .AND. BAQ->(FieldPos("BAQ_INTERC")) > 0 .and. !Empty(BD6QRY->BD6_ESPEDI)
		        	sCodEsp := Posicione("BAQ",5,xFilial("BAQ")+AllTrim(BD6QRY->BD6_ESPEDI),"BAQ_CODESP") 
		        EndIf
	     	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    //Ё Busca no BAQ de acordo com a especialidade da Guia a Classif SIP para o anexo 3   Ё
			    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BAQ->(DbSetOrder(1))
				BAQ->(msSeek(xFilial("BAQ")+BD6QRY->BD6_CODOPE+sCodEsp))
				sClaSip := BAQ->BAQ_ESPSP2                             
	     	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    //Ё Caso nao ache a especialidade ou nao tenha a classif sip ele pega do BR8 Ё
			    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
				If empty(sClaSip) .or. sClaSip == nil
					sClaSip := cClaSip 
				EndIf			
 			    aadd(aProcSip,{BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO),sCodEsp,sClaSip})
	        Else 
				sClaSip := aProcSip[nPos,3]
	        Endif
				
		Else
			sClaSip := cClaSip   
		EndIf		 
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona o arrey anexo3 de acordo com a Classe SIP        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPos := aScan(aAnexo3,{|x| AllTrim(x[1]) == AllTrim(sClaSip)})
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acumula valores arrey Anexo 3			                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  nPos == 0
			//Verifica se o procedimento ja foi gravado uma vez e nao duplica
			nPosaCri := aScan(aCriticas,{|u| u[1] == cCodPad+cCodPsa})    
			If  nPosaCri == 0	
				//grava log para conferencia
				PlsLogFil(Space(03)+"-> Procedimento nao encontrado Anexo 3-> "+cCodPad+cCodPsa,"LOGPRO.SIP")				
    		Endif
		Else
		    aAnexo3[nPos,2] += nEventos
	    	If nLogDad = 2
			    cLogDad := "CODOPE:"+BD6QRY->BD6_CODOPE+";"
			    cLogDad += "LDP:"+BD6QRY->BD6_CODLDP+";"
			    cLogDad += "PEG:"+BD6QRY->BD6_CODPEG+";"
			    cLogDad += "NUMERO:"+BD6QRY->BD6_NUMERO+";"
			    cLogDad += "Proc:"+cCodPad+"/"+cCodPsa+";"
			    cLogDad += "Item:"+sClaSip+";"
			    cLogDad += "Eventos:"+StrZero(nEventos,4)			    
				PlsLogFil(cLogDad,"ANEXO_III.SIP")					
			EndIf	
		Endif

	Endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona no array dos tipos de tabelas.... 						  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPosVet := aScan(aVetTam,{|u| u[1] == cCodPad})

	If nPosVet == 0
		BD6QRY->(DbSkip())
		Loop
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura todos os niveis cfe tipo de procedimento...					  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nTmp:=1 to len(aVetTam[nPosVet][3])
	
		cTpPsa := Posicione("BR8",1,xFilial("BR8")+AllTrim(cCodPad+cCodPsa),"BR8_TPPROC")
		If !Empty(cTpProc) .and. !cTpPsa $ cTpProc
			nEventos := 0
		EndIf		
		
		cCdPsaAnt := cCodPsa
		
		If ExistBlock("PL130PSA") 		
			cCodPsa := ExecBlock("PL130PSA",.F.,.F.,{BD6QRY->BD6_CODOPE,BD6QRY->BD6_CODLDP,BD6QRY->BD6_CODPEG,BD6QRY->BD6_NUMERO,cCodPad,cCodPsa})    
		EndIf
		
		i := aScan(aSip,{|x| x[iCodPsa]	 == cCodPsa })
				
	    If  i > 0
	    	nGrp := i                 
	    	If aSip[i,iTipGui] == "  " // Se for == "  " eh ambulatorial
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula valores no procedimento                            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aSIP[i,iEventos] += nEventos
				aSIP[i,iCusto]   += nCusto
				aSIP[i,iRecupe]  += nRecupe
				If nLogDad = 2
				    cLogdad := "Tipo Atd: Ambulatorial;"
					cLogDad += "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
				    cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
				    cLogDad += "CODOPE:"+BD6QRY->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6QRY->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6QRY->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6QRY->BD6_NUMERO+";"
				    cLogDad += "Proc Guia:"+cCodPad+"/"+cCdPsaAnt+";"
				    cLogDad += "Proc Analisado:"+aSIP[i,iCodPad]+"/"+aSIP[i,iCodPsa]+";"
				    cLogDad += "Nat:"+aSIP[i,iCodigo]+";"
				    cLogDad += "Eventos:"+StrZero(nEventos,4)+";"
				    cLogDad += "Custo:"+TRANSFORM(nCusto,"@E 999999.99")+";"
				    cLogDad += "Recuperacao:"+TRANSFORM(nRecupe,"@E 999999.99")
					PlsLogFil(cLogDad,"ANEXO_IIVLR.SIP")					
				EndIf	
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula valores nos niveis superiores...                   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				While .T.
					If  aSIP[i,iProxSup] == 0
						nTmp:= len(aVetTam[nPosVet][3])+1				
						Exit
					Endif
					i := aSIP[i,iProxSup]
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Acumula valores para o nivel superior                      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aSIP[i,iEventos] += nEventos
					aSIP[i,iCusto]   += nCusto
					aSIP[i,iRecupe]  += nRecupe
				EndDo
	        Endif       
        Endif
	Next
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona vetor somente qdo for ambulatorial                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desfaz controle criado anteriormente                                  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	y := 0    
	While .T.
		y := aScan(aSip,{|x| x[iCodPsa] == "XYZ"})
	    If  y == 0
	    	exit
	    Else
			aSip[y,iCodPsa] := cCodPsa
	    Endif
	EndDo

	//log    
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proced. [" + BD6QRY->BD6_CODPRO + " " + cCodPad + " Eventos = " + STR(nEventos) + " Custo = " + STR(nCusto) + " nRecupe = " + STR(nRecupe) + "]Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
	Endif

	If  nGRP == 0
		//Verifica se o procedimento ja foi gravado uma vez e nao duplica
		nPosaCri := aScan(aCriticas,{|u| u[1] == cCodPad+cCodPsa})    
		If  nPosaCri == 0	
			Aadd(aCriticas, {cCodPad+cCodPsa,"Procedimento nao encontrado em Natureza de Saude"} ) 									
			//grava log para conferencia
			PlsLogFil(Space(03)+"-> Procedimento nao encontrado em Natureza de Saude-> "+cCodPad+cCodPsa,"LOGPRO.SIP")			
        Endif
		BD6QRY->(dbSkip())
		Loop
	Endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BD6QRY->(dbSkip())

EndDo                                   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Totaliza valores de internacoes                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta vetor com tipos de internacao                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aInt := {}
aadd(aInt,{"01",""})                       // Internacoes
aadd(aInt,{"02"," BE4_TIPPAR = '1' AND "}) // Parto Normal
aadd(aInt,{"03"," BE4_TIPPAR = '2' AND "}) // Parto cesarea
aadd(aInt,{"04"," BE4_ATENRN = '1' AND "}) // Atendimento ao RN na sala de parto
aadd(aInt,{"05"," BE4_TIPNAS = '3' AND "}) // Nascido prematuro
aadd(aInt,{"06"," BE4_TIPNAS = '4' AND "}) // Nascido vivo a termo
aadd(aInt,{"07"," BE4_TIPNAS = '5' AND "}) // Nascido morto
aadd(aInt,{"14"," BE4_DTALTA <> '        ' AND "}) // Atendimentos com atИ 24 Horas
aadd(aInt,{"15"," BE4_DTALTA <> '        ' AND "}) // Atendimentos com atИ 24 Horas
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trata tipos de internacoes                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For y := 1 to len(aInt) 
	nCusto   := 0
	nRecupe  := 0
	nEventos := 0
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Localiza identificador no vetor aSip                                  Ё
	//Ё Se nao encontrar, nao considera este identificador                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	i := aScan(aSip,{|x| x[iTipGui] == aInt[y,1]})
	If  i == 0
		Loop
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Totaliza quantidades                                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltro := "SELECT COUNT(DISTINCT BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE) QTD, "
	cFiltro += "SUM(BD6_VLRPAG) VLRPAG, SUM(BD6_VLRPF) VLRPF, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, "
	cFiltro += "BD6_SUBCON, BD6_VERSUB, BD6_BLOCPA, BE4_DATPRO, BE4_HORPRO, BE4_DTALTA, BE4_HRALTA, BE4.R_E_C_N_O_ RECBE4 "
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
	cFiltro += " AND BD6_SITUAC IN ("+cSituac+") AND "
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	cFiltro += "AND  BA1_DIGITO = BD6_DIGITO AND "	

	cFiltro1 :=" "
	cFiltro2 :=" "
	
	If ExistBlock("PL130BEN")
		cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
	Else
		Do Case
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Beneficiarios expostos                                                   Ё
			//Ё Beneficiarios da operadora que esta enviando as informacoes e tem o      Ё
			//Ё servico fornecido majoriatariamente pela mesma                           Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "1" // Beneficiarios expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Expostos nao beneficiarios                                               Ё
				//Ё Beneficiarios de outra operadora mas que tem o servico fornecido         Ё
				//Ё majoritariamente pela operadora que esta enviando as informacoes         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "2" // Expostos nao beneficiarios
				cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Beneficiarios nao expostos                                               Ё
				//Ё Beneficiarios da operadora que esta enviando as informacoes que tem o    Ё
				//Ё servico fornecido majoriatariamente por outra operadora                  Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "3" // Beneficiarios nao expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
		EndCase
	EndIf
	cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "
	
	cFiltro3 := "GROUP BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, "
	cFiltro3 += "BD6_BLOCPA, BE4_DATPRO, BE4_HORPRO, BE4_DTALTA, BE4_HRALTA, BE4.R_E_C_N_O_ "
	cFiltro3 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB"
		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa query                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nHorIni := Seconds()

	PLSQuery(cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 2082 " + cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"LOGQRY.SIP")
	Endif
	
	//log    
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Qtd Interna ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
	Endif
	
	While !BD6QRY->(eof())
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
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BQC-SubContrato ...                                                		 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If sBQC <> xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)  //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
		   BQC->(MsSeek(xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
		   sBQC := xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
		Endif
		If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
			If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
				If BQC->BQC_PATROC <> '0' // sem patrocinador
					BD6QRY->(DbSkip())
					Loop
				Endif
			Else
				If BQC->BQC_PATROC <> '1' // com patrocinador
					BD6QRY->(DbSkip())
					Loop
				Endif
			Endif
		Endif
		IncProcG2("Acumulando valores de InternaГУes")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Salva valores                                              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nEventos += BD6QRY->QTD
		If  y <= 3 .or. aInt[y,1] $ "14,15"
			nCusto   += BD6QRY->VLRPAG 
			If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1" 
				nRecupe  += BD6QRY->VLRPF
			Endif
		Endif	     
		If nLogDad = 2
		    BE4->(DbGoTo(BD6QRY->RECBE4))
		    cLogdad := "Tipo Atd: Internacao;"
			cLogDad += "Tipo Pln:"+IIf(cTipPla = "1","IND",IIF(cTipPla = "2","CSP",IIF(cTipPla = "3","CCP","   ")))+";"				   
		    cLogDad += "Tipo Usr:"+IIf(cGruBen = "1","EXP",IIF(cGruBen = "2","ENB",IIF(cGruBen = "3","BNE","   ")))+";"
		    cLogDad += "CODOPE:"+BE4->BE4_CODOPE+";"
		    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
		    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
		    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
		    cLogDad += "Proc Guia:;"
		    cLogDad += "Proc Analisado:;"
		    cLogDad += "Nat:"+aSIP[i,iCodigo]+";"
		    cLogDad += "Eventos:"+StrZero(BD6QRY->QTD,4)+";"
		    cLogDad += "Custo:"+TRANSFORM(BD6QRY->VLRPAG,"@E 999999.99")+";"
		    cLogDad += "Recuperacao:"+TRANSFORM(BD6QRY->VLRPF,"@E 999999.99")
			PlsLogFil(cLogDad,"ANEXO_IIVLR.SIP")					
		EndIf	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa proximo registro                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6QRY->(DbSkip())
	Enddo

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha area de trabalho                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BD6QRY->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa query considerando as guias que nao interessam ao SIP 			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nHorIni := Seconds()
	//Filtro para tratar se as guias interassam ao SIP 1=Sim;0=Nao
	IF BE4->(FieldPos("BE4_GUIAIN")) <> 0
	
		cFiltro1 := " BE4_GUIAIN = '0' AND "
	
		PLSQuery(cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"BD6QRY")
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 2142 " + cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"LOGQRY.SIP")
		Endif
		
		//log    
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Qtd Interna ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
		Endif
		
		While ! BD6QRY->(eof())
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё BQC-SubContrato ...                                                		 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If sBQC <> xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)  //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
			   BQC->(MsSeek(xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
			   sBQC := xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			Endif
			If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
				If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
					If BQC->BQC_PATROC <> '0' // sem patrocinador
						BD6QRY->(DbSkip())
						Loop
					Endif
				Else
					If BQC->BQC_PATROC <> '1' // com patrocinador
						BD6QRY->(DbSkip())
						Loop
					Endif
				Endif
			Endif
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Salva valores                                              Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  y <= 3 .or. aInt[y,1] $ "14,15"
				nCusto   += BD6QRY->VLRPAG
				If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1" 
					nRecupe  += BD6QRY->VLRPF
				Endif
			Endif	     
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BD6QRY->(DbSkip())
		Enddo
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha area de trabalho                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6QRY->(DbCloseArea())
	Endif
	 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa as guias que foram marcadas como regime de internacao, BD5_REGATE (1=Ambulatorial;2=Internacao)Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nHorIni := Seconds()
	
	If BD5->(FieldPos("BD5_REGATE")) <> 0 .and. BD5->(FieldPos("BD5_REGFOR")) <> 0  //caso o campo nao exista ele nao executa esse item
	
		PLSQuery(cFiltroBD6,"BD6QRY")
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 2205 " + cFiltroBD6,"LOGQRY.SIP")
		Endif
		
		//log    
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Qtd Interna ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
		Endif
		
		While ! BD6QRY->(eof())
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё BQC-SubContrato ...                                                		 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If sBQC <> xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)  //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
			   BQC->(MsSeek(xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
			   sBQC := xFilial("BQC")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			Endif
			If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
				If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
					If BQC->BQC_PATROC <> '0' // sem patrocinador
						BD6QRY->(DbSkip())
						Loop
					Endif
				Else
					If BQC->BQC_PATROC <> '1' // com patrocinador
						BD6QRY->(DbSkip())
						Loop
					Endif
				Endif
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se a guia o tipo internacao				       Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BD5->(msSeek(xFilial("BD5")+BD6QRY->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				cFilIA := IIf(Empty(BD5->BD5_REGFOR),BD5->BD5_REGATE,BD5->BD5_REGFOR)
				If cFilIA <> "1" //1=Internacao ou 2=Ambulatorial
					BD6QRY->(DbSkip())
					Loop
				Endif
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Salva valores                                              Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  y <= 3 .or. aInt[y,1] $ "14,15"
				nCusto   += BD6QRY->VLRPAG 
				If BD6QRY->VLRPF > 0 .AND. BD6QRY->BD6_BLOCPA <> "1" 
					nRecupe  += BD6QRY->VLRPF
				Endif
			Endif	     
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BD6QRY->(DbSkip())
		Enddo
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha area de trabalho                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6QRY->(DbCloseArea())
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores no procedimento                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aSIP[i,iEventos] += nEventos
	aSIP[i,iCusto]   += nCusto
	aSIP[i,iRecupe]  += nRecupe
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores nos niveis superiores (somente o item Internacoes)      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  y = 1
		While .T.
			If  aSIP[i,iProxSup] == 0
				Exit
			Endif
			i := aSIP[i,iProxSup]
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acumula valores para o nivel superior                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aSIP[i,iEventos] += nEventos
		EndDo
	Endif	
	
Next

i := aScan(aSip,{|x| x[iTipGui] == "08" .OR. x[iTipGui] == "12" .OR. x[iTipGui] == "13"})

If i > 0 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Totaliza UTI e CTI Neonatal				                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltro := "SELECT SUM(BD6_QTDPRO) QTD, SUM(BD6_VLRPAG) VLRPAG, SUM(BD6_VLRPF) VLRPF, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BD6_BLOCPA "
	cFiltro += "FROM " + RetSQLName("BD6") + " BD6, " + RetSQLName("BE4") + " BE4, " + RetSQLName("BR8") + " BR8, " + RetSQLName("BA3") + " BA3, " + RetSQLName("BA1") + " BA1 " 
	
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
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Diarias - Uti Adulto            								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Beneficiarios expostos                                                   Ё
			//Ё Beneficiarios da operadora que esta enviando as informacoes e tem o      Ё
			//Ё servico fornecido majoriatariamente pela mesma                           Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "1" // Beneficiarios expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Expostos nao beneficiarios                                               Ё
				//Ё Beneficiarios de outra operadora mas que tem o servico fornecido         Ё
				//Ё majoritariamente pela operadora que esta enviando as informacoes         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "2" // Expostos nao beneficiarios
				cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Beneficiarios nao expostos                                               Ё
				//Ё Beneficiarios da operadora que esta enviando as informacoes que tem o    Ё
				//Ё servico fornecido majoriatariamente por outra operadora                  Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "3" // Beneficiarios nao expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
		EndCase
	EndIf
	cFiltro2 += "AND  BD6.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BE4.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BR8.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA3.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "
	
	cFiltro2 += "GROUP BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BD6_BLOCPA "
	cFiltro2 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB"
	
	nHorIni := Seconds()

	i := aScan(aSip,{|x| x[iTipGui] == "08"})
	
	If i > 0 
		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"CTIQRY")
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry CTI 2381 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
		Endif
		
		//log    
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Uti ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
		Endif
		
		nTotUti := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! CTIQRY->(eof())
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё BQC-SubContrato ...                                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If sBQC <> xFilial("BQC")+CTIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)  //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
			   BQC->(MsSeek(xFilial("BQC")+CTIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
		   sBQC := xFilial("BQC")+CTIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			Endif
			If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
				If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
					If BQC->BQC_PATROC <> '0' // sem patrocinador
						CTIQRY->(DbSkip())
						Loop
					Endif
				Else
					If BQC->BQC_PATROC <> '1' // com patrocinador
						CTIQRY->(DbSkip())
						Loop
					Endif
				Endif
			Endif
			
			IncProcG2("Acumulando valores de DiАrias")
			
			nTotUti += CTIQRY->QTD
			nCusto  += CTIQRY->VLRPAG
			If CTIQRY->VLRPF > 0 .AND. CTIQRY->BD6_BLOCPA <> "1" 
				nRecupe += CTIQRY->VLRPF
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			CTIQRY->(DbSkip())
		Enddo
	
		aSIP[i,iEventos] += nTotUti
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe	
		
		CTIQRY->(DbCloseArea())
	EndIf

	i := aScan(aSip,{|x| x[iTipGui] == "12"})
	
	If i > 0
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Diarias - Uti NeoNatal          								 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cFiltro1 := "AND  BR8_TIPDIA = '1' AND "
		
		nHorIni := Seconds()
		
		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"QUAQRY")
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry QUA 2444 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
		Endif
		
		//log    
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc enfermaria ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
		Endif
		
		nTotQua := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! QUAQRY->(eof())
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё BQC-SubContrato ...                                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If sBQC <> xFilial("BQC")+QUAQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)   //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
			   BQC->(MsSeek(xFilial("BQC")+QUAQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
			   sBQC := xFilial("BQC")+QUAQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			Endif
			If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
				If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
					If BQC->BQC_PATROC <> '0' // sem patrocinador
						QUAQRY->(DbSkip())
						Loop
					Endif
				Else
					If BQC->BQC_PATROC <> '1' // com patrocinador
						QUAQRY->(DbSkip())
						Loop
					Endif
				Endif
			Endif
			
			IncProcG2("Acumulando valores de DiАrias")
			
			nTotQua += QUAQRY->QTD
			nCusto  += QUAQRY->VLRPAG
			If QUAQRY->VLRPF > 0 .AND. QUAQRY->BD6_BLOCPA <> "1" 
				nRecupe += QUAQRY->VLRPF
			Endif
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			QUAQRY->(DbSkip())
		Enddo
		
		aSIP[i,iEventos] += nTotQua
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe		
		
		QUAQRY->(DbCloseArea())
	EndIf
	
	i := aScan(aSip,{|x| x[iTipGui] == "13"})
	
	If i > 0 
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Diarias - UTI Infantil                 	   				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cFiltro1 := "AND  BR8_TIPDIA = '2' AND "
		
		nHorIni := Seconds()
		
		PLSQuery(cFiltro + cFiltro1 + cFiltro2,"STIQRY")
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry STI 2507 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
		Endif
		
		//log    
		If lGerarLog
			PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Und Semi ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
		Endif
		
		nTotSti := 0
		nCusto  := 0
		nRecupe := 0
		
		While ! STIQRY->(eof())
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё BQC-SubContrato ...                                                		 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If sBQC <> xFilial("BQC")+STIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)   //BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
			   BQC->(MsSeek(xFilial("BQC")+STIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)))
			   sBQC := xFilial("BQC")+STIQRY->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			Endif
			If  alltrim(cTipPla) <> "1" // Tipo Plano = Coletivo
				If  alltrim(cTipPla) == "2" // Tipo Plano = Coletivo sem patrocinador
					If BQC->BQC_PATROC <> '0' // sem patrocinador
						STIQRY->(DbSkip())
						Loop
					Endif
				Else
					If BQC->BQC_PATROC <> '1' // com patrocinador
						STIQRY->(DbSkip())
						Loop
					Endif
				Endif
			Endif
			
			IncProcG2("Acumulando valores de DiАrias")
			
			nTotSti += STIQRY->QTD
			nCusto  += STIQRY->VLRPAG
			If STIQRY->VLRPF > 0 .AND. STIQRY->BD6_BLOCPA <> "1" 
				nRecupe += STIQRY->VLRPF
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			STIQRY->(DbSkip())
		Enddo
		
		aSIP[i,iEventos] += nTotSti
		aSIP[i,iCusto]   += nCusto
		aSIP[i,iRecupe]  += nRecupe
				
		STIQRY->(DbCloseArea())
	EndIf
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLS132GRV Ё Autor Ё Angelo Sperandio      Ё Data Ё 07.02.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Grava arquivo resumo por natureza de saude                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLS132GRV(cTipPla,dTipPla,cGruBen,dGruBen)                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ cTipPla: indica o tipo de plano                            Ё╠╠
╠╠Ё          Ё          Ex: 1-Individual/Familiar                         Ё╠╠
╠╠Ё          Ё              2-Coletivo sem patrocinador                   Ё╠╠
╠╠Ё          Ё              3-Coletivo com patrocinador                   Ё╠╠
╠╠Ё          Ё cGruBen: indica o grupo de beneficiarios                   Ё╠╠
╠╠Ё          Ё          Ex: 1-Beneficiarios expostos                      Ё╠╠
╠╠Ё          Ё              2-Expostos nao beneficiarios                  Ё╠╠
╠╠Ё          Ё               3-Beneficiarios nao expostos                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PLS132GRV(cTipPla,dTipPla,cGruBen,dGruBen)
Local cStatus,i
LOCAL IQTD
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta tamanho da regua                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BarGauge2Set(len(aSIP)+1)

nPaciObst := 0
nObitoMat := 0
nNasciVivo:= 0
nTmm 	  := 0
nCmm 	  := 0
nQtdBen   := 0
nTxMort   := 0
nCfMort   := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa vetor aSIP                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IQTD := 0           
nHorIni2 := Seconds()
For i := 1 to len(aSIP)
	//log bdz
	nHorIni := Seconds()
	iqtd++
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava BDZ-Resumo SIP...                                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodigo   := aSIP[i,iCodigo]
	cCodPsa   := aSIP[i,iCodPad]+aSIP[i,iCodPsa]
	If  i == 1
		nQtdBen   := nQtdBenef
		nTxMort   := nTmm
		nCfMort   := nCmm
	Else
		nQtdBen   := 0
		nTxMort   := 0
		nCfMort   := 0
	Endif
	nExpostos := aSIP[i,iDiasExp] / nDiasPer
	nEventos  := aSIP[i,iEventos]
	nCusto    := aSIP[i,iCusto]
	nRecupe   := aSIP[i,iRecupe]
	cStatus   := aSIP[i,iNivel]
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IncProcG2("Gravando natureza/procedimento: " + cCodigo + " / " + cCodPsa)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava BDZ-Resumo                                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PL132GRAVA(cOper,cAnoMes,cGrupo,cTipPla,cGruBen,cCodigo,cCodPsa,nQtdBen,nTxMort,nCfMort,nExpostos,nEventos,nCusto,nRecupe,cStatus)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Prepara vetor para proximo Tipo de Plano/Grupo de Beneficiarios...       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aSIP[i,iQtdCar]   := 0
	aSIP[i,iUniCar]   := ""
	aSIP[i,iDiasExp]  := 0
	aSIP[i,iDiasCar]  := 0
	aSIP[i,iQtdBen]   := 0
	aSIP[i,iExpostos] := 0
	aSIP[i,iEventos]  := 0
	aSIP[i,iCusto]    := 0
	aSIP[i,iRecupe]   := 0
	aSIP[i,iProc]     := .F.

	//log bdz
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Grava BDZ ["+cCodPad+cCodPsa+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBDZ.SIP")
	Endif
Next
//log bdz
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] BDZ com ["+str(iqtd)+"] gravado Tempo ["+AllTrim(Str(Seconds()-nHorIni2,10,3))+"] Segundo(s)","LOGBDZ.SIP")
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPL132GRAVAЁ Autor Ё Angelo Sperandio      Ё Data Ё 22/01/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Grava registro no BDZ-Resumo para SIP                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PL132GRAVA()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PL132GRAVA(cOper,cAnoMes,cGrupo,cTipPla,cGruBen,cCodigo,cCodPsa,nQtdBen,nTxMort,nCfMort,nExpostos,nEventos,nCusto,nRecupe,cStatus)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava BDZ-Resumo para SIP                                                Ё
//Ё Verifica se e para atualizar ou e para gravar novo registro              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  BDZ->(MsSeek(xFilial("BDZ")+cOper+cAnoMes+cGrupo+cTipPla+cGruBen+cCodigo+cCodPsa))	
	BDZ->(RecLock("BDZ", .F.))
Else
	BDZ->(RecLock("BDZ", .T.))
	BDZ->BDZ_FILIAL := xFilial("BDZ")
	BDZ->BDZ_CODOPE := cOper
	BDZ->BDZ_ANOMES := cAnoMes
	BDZ->BDZ_GRUGEN := cGrupo
	BDZ->BDZ_TIPPLA := cTipPla
	BDZ->BDZ_GRUBEN := cGruBen
	BDZ->BDZ_CODIGO := cCodigo
	BDZ->BDZ_CODPSA := cCodPsa
Endif

BDZ->BDZ_TXMORT := nTxMort
BDZ->BDZ_CFMORT := nCfMort

//Grava somente qdo for processo de exposto
If nCalcVl == 1 .or. nCalcVl == 3
	BDZ->BDZ_VIDAS  := nExpostos
	BDZ->BDZ_QTDBEN := nQtdBen
Endif                                      
//Grava somente qdo for processo de valor
If nCalcVl == 2 .or. nCalcVl == 3
	BDZ->BDZ_EVENTO := nEventos
	BDZ->BDZ_CUSTO  := nCusto
	BDZ->BDZ_RECUPE := nRecupe
Endif
Do Case
	Case val(cCodPsa) > 0
		BDZ->BDZ_STATUS := "P"
	Case cStatus = "1"
		BDZ->BDZ_STATUS := "G"
	Case cStatus = "2"
		BDZ->BDZ_STATUS := "S"
	Otherwise
		BDZ->BDZ_STATUS := "I"
EndCase
BDZ->(MsUnLock())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLM132A3GRV Ё Autor Ё Helio F. R. Lecchi	  Ё Data Ё 30/09/05 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Grava Registro no BDZ - para uso no SIP Anexo3               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                 	    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLM132A3GRV()

Local nTmp    := 0                     
Local nTmp1    := 0                     

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava o anexo 3 relatorio...											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ja foi processado e delela os registros para gravacao de novos Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While BDZ->(MsSeek(xFilial("BDZ")+cOper+cAnoMes+cGrupo+"8"))	
	BDZ->(RecLock("BDZ",.F.))
	BDZ->(dbDelete())
	BDZ->(msUnLock())
Enddo

For nTmp := 1 to Len(aAnexo3)
	BDZ->(RecLock("BDZ", .T.))
	BDZ->BDZ_FILIAL := xFilial("BDZ")
	BDZ->BDZ_CODOPE := cOper
	BDZ->BDZ_GRUGEN := cGrupo
	BDZ->BDZ_ANOMES := cAnoMes
	BDZ->BDZ_TIPPLA := "8"
	BDZ->BDZ_CODIGO := aAnexo3[nTmp,1]
	BDZ->BDZ_QTDBEN := aAnexo3[nTmp,2]
	BDZ->BDZ_EVENTO := nTmp
	BDZ->(MsUnLock())
Next

//Grava o resultado no BDZ
nTmp1    := 0
For nTmp1 := 1 to 6
	nTmp += 1
	BDZ->(RecLock("BDZ", .T.))
	BDZ->BDZ_FILIAL := xFilial("BDZ")
	BDZ->BDZ_CODOPE := cOper
	BDZ->BDZ_GRUGEN := cGrupo
	BDZ->BDZ_ANOMES := cAnoMes
	BDZ->BDZ_TIPPLA := "8"
	If nTmp1 == 1
		BDZ->BDZ_CODIGO := "4"
		BDZ->BDZ_QTDBEN := 0
	ElseIf nTmp1 == 2
		BDZ->BDZ_CODIGO := "4.01"
		BDZ->BDZ_QTDBEN := aInternA3[1] // Cirurgica
	ElseIf nTmp1 == 3
		BDZ->BDZ_CODIGO := "4.02"
		BDZ->BDZ_QTDBEN := aInternA3[2] // Clinica
	ElseIf nTmp1 == 4
		BDZ->BDZ_CODIGO := "4.03"
		BDZ->BDZ_QTDBEN := aInternA3[3] // Obstetrica
	ElseIf nTmp1 == 5
		BDZ->BDZ_CODIGO := "4.04"
		BDZ->BDZ_QTDBEN := aInternA3[4] // Pediatrica
	ElseIf nTmp1 == 6
		BDZ->BDZ_CODIGO := "4.05"
		BDZ->BDZ_QTDBEN := aInternA3[5] // Psiquiatrica
	EndIf
	BDZ->BDZ_EVENTO := nTmp
	BDZ->(MsUnLock())
Next

//Grava o resultado no BDZ
nTmp1    := 0
For nTmp1 := 1 to 4
	nTmp += 1
	BDZ->(RecLock("BDZ", .T.))
	BDZ->BDZ_FILIAL := xFilial("BDZ")
	BDZ->BDZ_CODOPE := cOper
	BDZ->BDZ_GRUGEN := cGrupo
	BDZ->BDZ_ANOMES := cAnoMes
	BDZ->BDZ_TIPPLA := "8"
	If nTmp1 == 1
		BDZ->BDZ_CODIGO := "5"
		BDZ->BDZ_QTDBEN := 0
	ElseIf nTmp1 == 2
		BDZ->BDZ_CODIGO := "5.01"
		BDZ->BDZ_QTDBEN := aDiariaA3[1] // Cirurgica
	ElseIf nTmp1 == 3
		BDZ->BDZ_CODIGO := "5.02"
		BDZ->BDZ_QTDBEN := aDiariaA3[2] // Clinica
	ElseIf nTmp1 == 4
		BDZ->BDZ_CODIGO := "5.03"
		BDZ->BDZ_QTDBEN := aDiariaA3[3] // Obstetrica
	EndIf
	BDZ->BDZ_EVENTO := nTmp
	BDZ->(MsUnLock())
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Microsiga - PLS      Ё Data Ё 27.01.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"04"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+"15"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	
	Endif
Endif

If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"03"))
		If Alltrim(SX1->X1_F3) == "BSB" 
			   If SX1->(msSeek(cPerg+"15"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	
	Endif
Endif

//VEFIRICA ALTERACAO DO SX1 E DELETA A ULTIMA PERGUNTA PARA QUE SEJA CRIADO NOVAMENTE
If  SX1->(msSeek(cPerg+"12"))
	If Alltrim(SX1->X1_DEF01) == "Calcula Valores    ?"
		   If SX1->(msSeek(cPerg+"14"))	
	           SX1->(RecLock("SX1",.F.))
    	       SX1->(dbDelete())
        	   SX1->(msUnLock())
           Endif
    Endif
Endif

If  ! SX1->(msSeek(cPerg+"15"))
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

aadd(aRegs,{cPerg,"01","Data Inicial       ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Data Final         ?","","","mv_ch2","D", 8,0,0,"G","","mv_par02",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Grupo Gerencial    ?","","","mv_ch3","C", 4,0,0,"G","","mv_par03",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BSBPLS","BSB"),""})
aadd(aRegs,{cPerg,"04","Operadora          ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"05","Grupo Empr. De     ?","","","mv_ch5","C", 4,0,0,"G","","mv_par05",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"06","Grupo Empr. Ate    ?","","","mv_ch6","C", 4,0,0,"G","","mv_par06",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"07","Matricula De       ?","","","mv_ch7","C", 6,0,0,"G","","mv_par07",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Matricula Ate      ?","","","mv_ch8","C", 6,0,0,"G","","mv_par08",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Reprocessamento    ?","","","mv_ch9","N", 1,0,0,"C","","mv_par09","Sim"       	,"","","","","Nao"      	 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"10","Tipo de Plano      ?","","","mv_cha","N", 1,0,0,"C","","mv_par10","Individual/Fam","","","","","Colet Sem Patr","","","","","Colet Com Patr"	,"","","","","Todos"  ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"11","Grupo de Benef.    ?","","","mv_chb","N", 1,0,0,"C","","mv_par11","Benef Exposto" ,"","","","","Exp Nao Benef" ,"","","","","Benef Nao Exp"  ,"","","","","Todos"  ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"12","Segmentacao/Intern.?","","","mv_chc","C",99,0,0,"G","","mv_par12",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"13","Empresas Intercambio","","","mv_chd","C",99,0,0,"G","","mv_par13",""       		,"","","","",""       		 ,"","","","",""         		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"14","Calcular           ?","","","mv_che","N", 1,0,0,"C","","mv_par14","Exposto"  	,"","","","","Valor"       	 ,"","","","","Ambos"      		,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"15","Anexos             ?","","","mv_chf","N", 1,0,0,"C","","mv_par15","II e III"  	,"","","","","IV"       	 ,"","","","","Ambos"        	,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"16","Log de Dados       ?","","","mv_chg","N", 1,0,0,"C","","mv_par16","Nao"  	    ,"","","","","Sim"       	 ,"","","","",""          	    ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )
    
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PlsCalCar Ё Autor Ё Thiago Machado Correa Ё Data Ё 15.08.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Calcula carencia padrao do sistema                          Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLM132A4 Ё Autor Ё Thiago Machado Correa Ё Data Ё 28.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Relatorio SIP - Anexo IV		                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLM132A4		                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLM132A4()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL wnrel     := ""
LOCAL tamanho	:= "M"
LOCAL titulo	:= "RelatСrio Gerencial SIP - Anexo IV"
LOCAL cDesc1	:= "RelatСrio demonstrativo para entrega de dados a ANS."
LOCAL cDesc2	:= ""
LOCAL cDesc3	:= ""
Local aArea		:= GetArea()

Private aReturn  := { "Zebrado",1,"Administracao",2,2,1,"",1 }
Private aLinha	 := { }
Private nLastKey := 0
Private nQtdBen  := 0  
Private nTaxMor  := 0
Private nCoeMor  := 0

Private cOper   	:= ""
Private dDatIni 	:= StoD("")
Private dDatFim 	:= StoD("")
Private cMes    	:= ""
Private cAno    	:= ""
Private nDiasPer    := 0
Private cFileLogo	:= ""
Private cStartPath	:= GetSrvProfString("Startpath","")
Private nLinMax		:= 3150
Private nColMax		:= 2350
Private nColIni		:= 50
Private li 			:= 30
Private nLin        := 0
Private nLi8		:= 0
Private aVetSip		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Private aVetSipCod	:= {"1.1","1.1.1","1.1.2","1.1.3","1.1.4","1.1.5",;
						"2.1","2.1.1","2.1.2","2.1.3",;
						"2.2","2.2.1","2.2.2","2.2.3","2.2.4","2.2.5","2.2.5.1","2.2.6","2.2.6.1",;
						"3.1","3.1.1",;
						"3.2","3.2.1","3.2.2","3.2.2.1","3.2.3","3.2.3.1","3.2.4","3.2.5","3.2.5.1","3.2.6","3.2.6.1",;
						"4","4.1","4.2","4.3","4.4","4.5",;
						"5","5.1","5.2"}
Private aVetExp		:= {999999,999999,999999,999999,999999,999999}
Private aDescri		:= {}
Private aTmpExp		:= {}
Private i1_1	:= 1
Private i1_1_1	:= 2
Private i1_1_2	:= 3
Private i1_1_3	:= 4
Private i1_1_4	:= 5
Private i1_1_5	:= 6
Private i2_1	:= 7
Private i2_1_1	:= 8
Private i2_1_2	:= 9
Private i2_1_3	:= 10
Private i2_2	:= 11
Private i2_2_1	:= 12
Private i2_2_2	:= 13
Private i2_2_3	:= 14
Private i2_2_4	:= 15
Private i2_2_5	:= 16
Private i2_2_5_1:= 17
Private i2_2_6	:= 18
Private i2_2_6_1:= 19
Private i3_1	:= 20
Private i3_1_1	:= 21
Private i3_2	:= 22
Private i3_2_1	:= 23
Private i3_2_2	:= 24
Private i3_2_2_1:= 25
Private i3_2_3	:= 26
Private i3_2_3_1:= 27
Private i3_2_4	:= 28
Private i3_2_5	:= 29
Private i3_2_5_1:= 30
Private i3_2_6	:= 31
Private i3_2_6_1:= 32
Private i4		:= 33
Private i4_1	:= 34
Private i4_2	:= 35
Private i4_3	:= 36
Private i4_4	:= 37
Private i4_5	:= 38
Private i5		:= 39
Private i5_1	:= 40
Private i5_2	:= 41
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Altera o Set Epch para 1910...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nEpoca := SET( 5,1910)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOper   	:= mv_par04
dDatIni 	:= mv_par01
dDatFim 	:= mv_par02
cMes    	:= Substr(DtoS(dDatFim),5,2)
cAno    	:= Substr(DtoS(dDatFim),1,4)
nDiasPer    := dDatFim - dDatIni
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula Anexo IV - Quantidades...										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( {|| Ane4Qtd() }, "SIP - Anexo IV...","", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula Expostos....													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Processa({|| CalcExp()},"SIP - Anexo IV...")

PLM132A4GRV()                           

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё Ane4Qtd  Ё Autor Ё Thiago Machado Correa Ё Data Ё 28/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calcula qtdades do Anexo IV								  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Ane4Qtd()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cFiltro := ""
Local cCodTmp := ""
Local cCampo  := ""
Local cTmp    := ""
Local lTmp    := .T.
Local aTmp    := {}
Local aRetAux := {}
Local nTmp    := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mensagem de processamento                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 msProcTxt("Calculando quantidades...")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona operadora para impressao...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(msSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Tipo de Parto...													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BE4_TIPPAR,BE4_ATENRN, R_E_C_N_O_ RECBE4 FROM " + RetSqlName("BE4") 
cFiltro += " WHERE BE4_FILIAL = '" + xFilial("BE4") + "' AND "
cFiltro += " BE4_OPEUSR = '" + cOper + "' AND
cFiltro += " BE4_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BE4_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BE4_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BE4_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BE4_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
cFiltro += " (BE4_ANOPAG > '" + cAnoIni + "' OR ( BE4_ANOPAG = '" + cAnoIni + "' AND BE4_MESPAG  >= '" + cMesIni + "' )) AND "
cFiltro += " (BE4_ANOPAG < '" + cAnoFim + "' OR ( BE4_ANOPAG = '" + cAnoFim + "' AND BE4_MESPAG  <= '" + cMesFim + "' ))  AND"
cFiltro += " BE4_TIPPAR <> '' AND BE4_FASE IN ("+cFase+") AND BE4_SITUAC IN ("+cSituac+")  AND "
cFiltro += " D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BE4QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BE4 3134 " + cFiltro,"LOGQRY.SIP")
Endif

 While ! BE4QRY->(Eof())

	Do Case
		Case AllTrim(BE4QRY->BE4_TIPPAR) == "1" //Parto Normal
			aVetSip[i2_2_1] += 1 //BE4QRY->QTD
		Case AllTrim(BE4QRY->BE4_TIPPAR) == "2" //Parto Cesareo
			aVetSip[i2_2_2] += 1 //BE4QRY->QTD
	EndCase
	If nLogDad = 2
		BE4->(DbGoTo(BE4QRY->RECBE4))
	    cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
	    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
	    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
	    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
	    cLogDad += "Tipo de Parto:"+AllTrim(BE4QRY->BE4_TIPPAR)
	    			    
		PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
	EndIf
	BE4QRY->(DbSkip())
EndDo

BE4QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Tipo de Nascimento...												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BE4_TIPNAS, COUNT(BE4_TIPNAS) QTD, R_E_C_N_O_ RECBE4 FROM " + RetSqlName("BE4") 
cFiltro += " WHERE BE4_FILIAL = '" + xFilial("BE4") + "' AND BE4_OPEUSR = '" + cOper + "' AND "
cFiltro += " BE4_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BE4_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BE4_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BE4_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BE4_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
cFiltro += " (BE4_ANOPAG > '" + cAnoIni + "' OR ( BE4_ANOPAG = '" + cAnoIni + "' AND BE4_MESPAG  >= '" + cMesIni + "' )) AND "
cFiltro += " (BE4_ANOPAG < '" + cAnoFim + "' OR ( BE4_ANOPAG = '" + cAnoFim + "' AND BE4_MESPAG  <= '" + cMesFim + "' ))  AND"
cFiltro += " BE4_TIPNAS <> '' AND BE4_FASE IN ("+cFase+") AND BE4_SITUAC IN ("+cSituac+")  AND "
cFiltro += " D_E_L_E_T_ = ' ' "
cFiltro += " GROUP BY BE4_TIPNAS, R_E_C_N_O_ "
PLSQuery(cFiltro,"BE4QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BE4 3172 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BE4QRY->(Eof())

	Do Case
		Case AllTrim(Str(Val(BE4QRY->BE4_TIPNAS))) = "3"  //"1.04" //Nascido Vivo Prematuro
			aVetSip[i1_1_1] += BE4QRY->QTD
		Case AllTrim(Str(Val(BE4QRY->BE4_TIPNAS))) == "4"  //"1.05" //Nascido Vivo a Termo
			aVetSip[i1_1_2] += BE4QRY->QTD
		Case AllTrim(Str(Val(BE4QRY->BE4_TIPNAS))) == "5"  //"1.06" //Nasciso Morto
			aVetSip[i1_1_3] += BE4QRY->QTD
	EndCase
	If nLogDad = 2
		BE4->(DbGoTo(BE4QRY->RECBE4))
	    cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
	    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
	    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
	    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
	    cLogDad += "Tipo de Nascto:"+AllTrim(Str(Val(BE4QRY->BE4_TIPNAS)))
	    			    
		PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
	EndIf

	
	BE4QRY->(DbSkip())
EndDo

BE4QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Tipo de Internacao...												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BE4_INTSIP, COUNT(BE4_INTSIP) QTD, R_E_C_N_O_ RECBE4 FROM " + RetSqlName("BE4") 
cFiltro += " WHERE BE4_FILIAL = '" + xFilial("BE4") + "' AND BE4_OPEUSR = '" + cOper + "' AND "
cFiltro += " BE4_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BE4_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BE4_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BE4_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BE4_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
cFiltro += " (BE4_ANOPAG > '" + cAnoIni + "' OR ( BE4_ANOPAG = '" + cAnoIni + "' AND BE4_MESPAG  >= '" + cMesIni + "' )) AND "
cFiltro += " (BE4_ANOPAG < '" + cAnoFim + "' OR ( BE4_ANOPAG = '" + cAnoFim + "' AND BE4_MESPAG  <= '" + cMesFim + "' ))  AND"
cFiltro += " BE4_INTSIP <> '' AND BE4_FASE IN ("+cFase+") AND BE4_SITUAC IN ("+cSituac+")  AND "
cFiltro += " D_E_L_E_T_ = ' ' "
cFiltro += " GROUP BY BE4_INTSIP, R_E_C_N_O_ "
PLSQuery(cFiltro,"BE4QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BE4 3209 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BE4QRY->(Eof())

	Do Case
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "1" 
			aVetSip[i1_1_4] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "2" 
			aVetSip[i1_1_5] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "3" 
			aVetSip[i2_2_3] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "4" 
			aVetSip[i2_2_4] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "5" 
			aVetSip[i2_2_5] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "6" 
			aVetSip[i2_2_6] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "7" 
			aVetSip[i3_2_1] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "8" 
			aVetSip[i3_2_2] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "9" 
			aVetSip[i3_2_2_1] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "10"
			aVetSip[i3_2_3] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "11"
			aVetSip[i3_2_3_1] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "12"
			aVetSip[i3_2_4] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "13"
			aVetSip[i3_2_5] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "14"
			aVetSip[i3_2_6] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "15"
			aVetSip[i5_1] += BE4QRY->QTD
		Case Alltrim(Str(val(BE4QRY->BE4_INTSIP))) == "16"
			aVetSip[i5_2] += BE4QRY->QTD
	EndCase
	If nLogDad = 2
		BE4->(DbGoTo(BE4QRY->RECBE4))
	    cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
	    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
	    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
	    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
	    cLogDad += "Intern. SIP:"+Alltrim(Str(val(BE4QRY->BE4_INTSIP)))
	    			    
		PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
	EndIf
	BE4QRY->(DbSkip())
EndDo

BE4QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Exame de pesquisa de Sangue Oculto...								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))

cCodTmp := GetNewPar("MV_PLSIP08","0128030176")
cCampo  := "BD6_CODPRO"
cTmp	:= "" 
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_QTDPRO, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += " D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3320 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		nTmp := Calc_Idade(BD6QRY->BD6_DATPRO,BA1->BA1_DATNAS)
		
		If nTmp >= 50 .and. nTmp <= 69
			aVetSip[i3_1_1] += BD6QRY->BD6_QTDPRO
			If nLogDad = 2
				BD6->(DbGoTo(BD6QRY->RECBD6))
			    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
			    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
			    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
			    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
				cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
			    cLogDad += "Item 3.1.1:"+Str(BD6QRY->BD6_QTDPRO,4)			    
	    			    
				PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
			EndIf

		Endif
		
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Exame Colpocitopatologico...										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))

cCodTmp := GetNewPar("MV_PLSIP09","0145050015")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_MATVID, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += " D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3410 " + cFiltro,"LOGQRY.SIP")
Endif

aTmp := {}

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		nTmp := Calc_Idade(BD6QRY->BD6_DATPRO,BA1->BA1_DATNAS)
		
		If nTmp >= 25 .and. nTmp <= 59
			
			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
				aVetSip[i2_1_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 2.1.1:"+Str(BD6->BD6_QTDPRO,4)			    
		    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
			Endif
			
		Endif
		
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Mamografia...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))

cCodTmp := GetNewPar("MV_PLSIP10","0132080050")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += " D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3507 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		If BA1->BA1_SEXO == "2" //Feminino

			nTmp := Calc_Idade(BD6QRY->BD6_DATPRO,BA1->BA1_DATNAS)
			
			If nTmp >= 50 .and. nTmp <= 69
				aVetSip[i2_1_2] += 1
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 2.1.2:"+Str(BD6->BD6_QTDPRO,4)			    
		    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
			Endif
		
		Endif
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca Teste de HIV...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTmp := GetNewPar("MV_PLSIP11","0127040024")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6.R_E_C_N_O_ RECBD6 "
If  BD5->(FieldPos("BD5_GESTAN")) <> 0 
	cFiltro += ", BD5_GESTAN " 
EndIf
cFiltro += " FROM "+RetSqlName("BD6")+" BD6 "
If  BD5->(FieldPos("BD5_GESTAN")) <> 0 
	cFiltro += ", "+ RetSqlName("BD5")+" BD5 "  
EndIf
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cFiltro += " BD6_OPEUSR = '" + cOper + "' AND
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias est ornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += "BD6.D_E_L_E_T_ = ' ' "

If  BD5->(FieldPos("BD5_GESTAN")) <> 0 
	cFiltro += " AND BD5_FILIAL = BD6_FILIAL AND "
	cFiltro += " BD5_CODOPE = BD6_CODOPE AND "
	cFiltro += " BD5_CODLDP = BD6_CODLDP AND "
	cFiltro += " BD5_CODPEG = BD6_CODPEG AND "
	cFiltro += " BD5_NUMERO = BD6_NUMERO AND "
	cFiltro += " (BD5_GESTAN = '1' OR (BD6_CID >= 'O00' AND BD6_CID <= 'O99')) AND "
	cFiltro += "BD5.D_E_L_E_T_ = ' ' "	
else
	cFiltro += " AND BD6_CID >= 'O00' AND BD6_CID <= 'O99' "
EndIf

PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3935 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	aVetSip[i2_1_3] += 1
	If nLogDad = 2
		BD6->(DbGoTo(BD6QRY->RECBD6))
	    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
	    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
	    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
	    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
		cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
	    cLogDad += "Item 2.1.3:"+Str(1,4)			    
    			    
		PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
	EndIf
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())
//continuar daqui
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mulheres com Cancer de Mama submetidas a procedimentos selecionados
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTmp := GetNewPar("MV_PLSIP12","0130602190/0145090068")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_MATVID, BD6_CID, R_E_C_N_O_ RECBD6 "
cFiltro += " FROM "+RetSqlName("BD6")
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += RetSqlName("BD6") +".D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 4015 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		If BA1->BA1_SEXO == "2" .and. SubStr(BD6QRY->BD6_CID,1,3) >= 'C50'.AND. BD6QRY->BD6_CID <= 'D05' //Feminino 
			
			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
				
				aVetSip[i2_2_5_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 2.2.5.1:"+Str(1,4)			    
    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf				
			Endif			
		
		Endif
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mulheres com Cancer de Colo de Зtero submetidas a procedimentos selecionaods
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTmp := GetNewPar("MV_PLSIP13","0145050066/0145050074/0145050112/0145050163")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_CID, BD6_MATVID, R_E_C_N_O_ RECBD6 "
cFiltro += " FROM "+RetSqlName("BD6")
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += RetSqlName("BD6") +".D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 4015 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		If BA1->BA1_SEXO == "2" .and. Substr(BD6QRY->BD6_CID,1,3) >= 'C53'.AND. Substr(BD6QRY->BD6_CID,1,3) <= 'D06' //Feminino 

			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
				
				aVetSip[i2_2_6_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 2_2_6_1:"+Str(1,4)			    
    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
			Endif			
		
		Endif
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pessoas com cancer de colon e reto submetidas a procedimentos selecionados  
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTmp := GetNewPar("MV_PLSIP14","0131003010/0143030076/0157020051/0143030220/0143030327/0143030254")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_CID, BD6_MATVID, R_E_C_N_O_ RECBD6 "
cFiltro += " FROM "+RetSqlName("BD6")
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += RetSqlName("BD6") +".D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 4015 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		If 	((Substr(BD6QRY->BD6_CID,1,3) >= 'C18'.AND. Substr(BD6QRY->BD6_CID,1,3) <= 'C20') .OR.;
			(BD6QRY->BD6_CID >= 'D010'.AND. BD6QRY->BD6_CID <= 'D012')) 

			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
				
				aVetSip[i3_2_5_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 3.2.5.1:"+Str(1,4)			    
    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
			Endif			
		
		Endif
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Homens Internados por cancer de prostata submetidos a procedimentos selecionados
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTmp := GetNewPar("MV_PLSIP15","0131201113/0156070039")
cCampo  := "BD6_CODPRO"
cTmp	:= ""
aTmp	:= {}
lTmp    := .T.

For nTmp := 1 to Len(cCodTmp)
	cTmp += substr(cCodTmp,nTmp,1)
	If lTmp
		If Len(cTmp) == 2
			Aadd(aTmp,cTmp)
			cTmp := ""
			lTmp := .F.
		Endif
	Else
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
			cTmp := ""
			lTmp := .T.
		Endif
	Endif
Next

If ! Empty(cTmp)
	Aadd(aTmp,cTmp)
Endif

cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_CID, BD6_MATVID, R_E_C_N_O_ RECBD6 "
cFiltro += " FROM "+RetSqlName("BD6")
cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
cFiltro += "("
For nTmp := 1 to Len(aTmp)
	If cCampo == "BD6_CODPRO"
		cCampo := "BD6_CODPAD"
		cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
	Else
		cCampo := "BD6_CODPRO"
		cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
		If nTmp <> Len(aTmp)
			cFiltro += "OR"
		Endif
	Endif
Next
cFiltro += ") AND "
cFiltro += RetSqlName("BD6") +".D_E_L_E_T_ = ' ' "
PLSQuery(cFiltro,"BD6QRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 4015 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BD6QRY->(Eof())

	If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
		
		If 	BA1->BA1_SEXO == "1" .and. Substr(BD6QRY->BD6_CID,1,3) = 'C61'

			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
				
				aVetSip[i3_2_6_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 3.2.6.1:"+Str(1,4)			    
    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
				
			Endif			
		
		Endif
	Endif
	
	BD6QRY->(DbSkip())
EndDo

BD6QRY->(DbCloseArea())

If GetNewPar("MV_PLATIOD","0") = '1'
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pessoas submetidas a Fluorterapia                                               
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodTmp := GetNewPar("MV_PLSIP16","030650")
	cCampo  := "BD6_CODPRO"
	cTmp	:= ""
	aTmp	:= {}
	lTmp    := .T.
	
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If lTmp
			If Len(cTmp) == 2
				Aadd(aTmp,cTmp)
				cTmp := ""
				lTmp := .F.
			Endif
		Else
			If substr(cTmp,Len(cTmp),1) == "/"
				Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
				cTmp := ""
				lTmp := .T.
			Endif
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmp,cTmp)
	Endif
	
	cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_CID, BD6_MATVID, R_E_C_N_O_ RECBD6 "
	cFiltro += " FROM "+RetSqlName("BD6")
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
	cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
	cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "	
	cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
	cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
	cFiltro += "("
	For nTmp := 1 to Len(aTmp)
		If cCampo == "BD6_CODPRO"
			cCampo := "BD6_CODPAD"
			cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
		Else
			cCampo := "BD6_CODPRO"
			cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
			If nTmp <> Len(aTmp)
				cFiltro += "OR"
			Endif
		Endif
	Next
	cFiltro += ") AND "
	cFiltro += RetSqlName("BD6") +".D_E_L_E_T_ = ' ' "
	PLSQuery(cFiltro,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 4015 " + cFiltro,"LOGQRY.SIP")
	Endif
	
	While ! BD6QRY->(Eof())
	
		If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
			
			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
					
				aVetSip[i4_1] += 1
				Aadd(aTmp,BD6QRY->BD6_MATVID)
				If nLogDad = 2
					BD6->(DbGoTo(BD6QRY->RECBD6))
				    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
				    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
				    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
				    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
					cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
				    cLogDad += "Item 4.1:"+Str(1,4)			    
    			    
					PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
				EndIf
				
			Endif			
			
		Endif
		
		BD6QRY->(DbSkip())
	EndDo
	
	BD6QRY->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pessoas submetidas a terapia periodontal bАsica...      				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1->(DbSetOrder(2))
	
	cCodTmp := GetNewPar("MV_PLSIP17","033020")
	cCampo  := "BD6_CODPRO"
	cTmp	:= "" 
	aTmp	:= {}
	lTmp    := .T.
	
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If lTmp
			If Len(cTmp) == 2
				Aadd(aTmp,cTmp)
				cTmp := ""
				lTmp := .F.
			Endif
		Else
			If substr(cTmp,Len(cTmp),1) == "/"
				Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
				cTmp := ""
				lTmp := .T.
			Endif
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmp,cTmp)
	Endif
	
	cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_QTDPRO, BD6_MATVID, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
	cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
	cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
	cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
	cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
	cFiltro += "("
	For nTmp := 1 to Len(aTmp)
		If cCampo == "BD6_CODPRO"
			cCampo := "BD6_CODPAD"
			cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
		Else
			cCampo := "BD6_CODPRO"
			cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
			If nTmp <> Len(aTmp)
				cFiltro += "OR"
			Endif
		Endif
	Next
	cFiltro += ") AND "
	cFiltro += " D_E_L_E_T_ = ' ' "
	PLSQuery(cFiltro,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3320 " + cFiltro,"LOGQRY.SIP")
	Endif
	
	While ! BD6QRY->(Eof())
	
		If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
			
			nTmp := Calc_Idade(BD6QRY->BD6_DATPRO,BA1->BA1_DATNAS)
			
			If nTmp >= 15 .AND. aScan(aTmp,BD6QRY->BD6_MATVID) == 0
						
					aVetSip[i4_2] += 1
					Aadd(aTmp,BD6QRY->BD6_MATVID)
					If nLogDad = 2
						BD6->(DbGoTo(BD6QRY->RECBD6))
					    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
					    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
					    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
					    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
						cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
					    cLogDad += "Item 4.2:"+Str(1,4)			    
	    			    
						PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
					EndIf
					
			Endif
			
		Endif
		
		BD6QRY->(DbSkip())
	EndDo
	
	BD6QRY->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dente com Tratamento Endodontico concluido              				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1->(DbSetOrder(2))
	
	cCodTmp := GetNewPar("MV_PLSIP18","032010/032020/032030")
	cCampo  := "BD6_CODPRO"
	cTmp	:= "" 
	aTmp	:= {}
	lTmp    := .T.
	
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If lTmp
			If Len(cTmp) == 2
				Aadd(aTmp,cTmp)
				cTmp := ""
				lTmp := .F.
			Endif
		Else
			If substr(cTmp,Len(cTmp),1) == "/"
				Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
				cTmp := ""
				lTmp := .T.
			Endif
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmp,cTmp)
	Endif
	
	cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_QTDPRO, BYT_CODIGO, BD6_MATVID, BD6.R_E_C_N_O_ RECBD6 
	cFiltro += " FROM " + RetSqlName("BD6")+" BD6, "+ RetSqlName("BYT")+" BYT "
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	cFiltro += " BD6_OPEUSR = '" + cOper + "' AND
	cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
	cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "	
	cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
	cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	cFiltro += " BYT_FILIAL = BD6_FILIAL AND "
	cFiltro += " BYT_CODOPE = BD6_CODOPE AND "
	cFiltro += " BYT_CODLDP = BD6_CODLDP AND "
	cFiltro += " BYT_CODPEG = BD6_CODPEG AND "
	cFiltro += " BYT_NUMERO = BD6_NUMERO AND "
	cFiltro += " BYT_SEQUEN = BD6_SEQUEN AND "
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
	cFiltro += "("
	For nTmp := 1 to Len(aTmp)
		If cCampo == "BD6_CODPRO"
			cCampo := "BD6_CODPAD"
			cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
		Else
			cCampo := "BD6_CODPRO"
			cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
			If nTmp <> Len(aTmp)
				cFiltro += "OR"
			Endif
		Endif
	Next
	cFiltro += ") AND "
	cFiltro += RetSqlName("BD6")+".D_E_L_E_T_ = ' ' AND "
	cFiltro += RetSqlName("BYT")+".D_E_L_E_T_ = ' '
	PLSQuery(cFiltro,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3320 " + cFiltro,"LOGQRY.SIP")
	Endif
	
	While ! BD6QRY->(Eof())
	
		If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
			
			If aScan(aTmp,BD6QRY->BD6_MATVID) == 0
						
					aVetSip[i4_3] += 1
					Aadd(aTmp,BD6QRY->BD6_MATVID)
					If nLogDad = 2
						BD6->(DbGoTo(BD6QRY->RECBD6))
					    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
					    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
					    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
					    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
						cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
					    cLogDad += "Item 4.3:"+Str(1,4)			    
	    			    
						PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
					EndIf
					
			Endif
			
		Endif
		
		BD6QRY->(DbSkip())
	EndDo
	
	BD6QRY->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pessoas que receberam selantes (menores de 15 anos)     				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1->(DbSetOrder(2))
	
	cCodTmp := GetNewPar("MV_PLSIP19","030620/030630")
	cCampo  := "BD6_CODPRO"
	cTmp	:= "" 
	aTmp	:= {}
	lTmp    := .T.
	
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If lTmp
			If Len(cTmp) == 2
				Aadd(aTmp,cTmp)
				cTmp := ""
				lTmp := .F.
			Endif
		Else
			If substr(cTmp,Len(cTmp),1) == "/"
				Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
				cTmp := ""
				lTmp := .T.
			Endif
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmp,cTmp)
	Endif
	
	cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_QTDPRO, BD6_MATVID, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
	cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
	cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
	cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
	cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
	cFiltro += "("
	For nTmp := 1 to Len(aTmp)
		If cCampo == "BD6_CODPRO"
			cCampo := "BD6_CODPAD"
			cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
		Else
			cCampo := "BD6_CODPRO"
			cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
			If nTmp <> Len(aTmp)
				cFiltro += "OR"
			Endif
		Endif
	Next
	cFiltro += ") AND "
	cFiltro += " D_E_L_E_T_ = ' ' "
	PLSQuery(cFiltro,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3320 " + cFiltro,"LOGQRY.SIP")
	Endif
	
	While ! BD6QRY->(Eof())
	
		If BA1->(msSeek(xFilial("BA1")+BD6QRY->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))	
			
			nTmp := Calc_Idade(BD6QRY->BD6_DATPRO,BA1->BA1_DATNAS)
			
			If nTmp <= 15 .AND. aScan(aTmp,BD6QRY->BD6_MATVID) == 0
						
					aVetSip[i4_4] += 1
					Aadd(aTmp,BD6QRY->BD6_MATVID)
					If nLogDad = 2
						BD6->(DbGoTo(BD6QRY->RECBD6))
					    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
					    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
					    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
					    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
						cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
					    cLogDad += "Item 4.4:"+Str(1,4)			    
	    			    
						PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
					EndIf
					
			Endif
			
		Endif
		
		BD6QRY->(DbSkip())
	EndDo
	
	BD6QRY->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Odontalgia Aguda                                        				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1->(DbSetOrder(2))
	
	cCodTmp := GetNewPar("MV_PLSIP20","032040/032050/032060/032080")
	cCampo  := "BD6_CODPRO"
	cTmp	:= "" 
	aTmp	:= {}
	lTmp    := .T.
	
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If lTmp
			If Len(cTmp) == 2
				Aadd(aTmp,cTmp)
				cTmp := ""
				lTmp := .F.
			Endif
		Else
			If substr(cTmp,Len(cTmp),1) == "/"
				Aadd(aTmp,substr(cTmp,1,(Len(cTmp)-1)))
				cTmp := ""
				lTmp := .T.
			Endif
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmp,cTmp)
	Endif
	
	cFiltro := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_QTDPRO, R_E_C_N_O_ RECBD6 FROM " + RetSqlName("BD6") 
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BD6_OPEUSR = '" + cOper + "' AND "
	cFiltro += " BD6_CODEMP >= '" + cEmpIni + "' AND "
	cFiltro += " BD6_MATRIC >= '" + cMatIni + "' AND "
	cFiltro += " BD6_CODEMP <= '" + cEmpFim + "' AND "
	cFiltro += " BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	cFiltro += " AND BD6_FASE IN ("+cFase+") AND BD6_SITUAC IN ("+cSituac+")  AND "
	cFiltro += "("
	For nTmp := 1 to Len(aTmp)
		If cCampo == "BD6_CODPRO"
			cCampo := "BD6_CODPAD"
			cFiltro += " (" + cCampo + " = '" + aTmp[nTmp] + "' AND "
		Else
			cCampo := "BD6_CODPRO"
			cFiltro += cCampo + " = '" + aTmp[nTmp] + "' ) "
			If nTmp <> Len(aTmp)
				cFiltro += "OR"
			Endif
		Endif
	Next
	cFiltro += ") AND "
	cFiltro += " D_E_L_E_T_ = ' ' "
	PLSQuery(cFiltro,"BD6QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BD6 3320 " + cFiltro,"LOGQRY.SIP")
	Endif
	
	While ! BD6QRY->(Eof())
		
		aVetSip[i4_5] += 1
		If nLogDad = 2
			BD6->(DbGoTo(BD6QRY->RECBD6))
		    cLogDad := "CODOPE:"+BD6->BD6_CODOPE+";"
		    cLogDad += "LDP:"+BD6->BD6_CODLDP+";"
		    cLogDad += "PEG:"+BD6->BD6_CODPEG+";"
		    cLogDad += "NUMERO:"+BD6->BD6_NUMERO+";"
			cLogDad += "Procedimento"+BD6->BD6_CODPAD+"/"+BD6->BD6_CODPRO+";"
		    cLogDad += "Item 4.5:"+Str(1,4)			    
    			    
			PlsLogFil(cLogDad,"ANEXO_IV.SIP")					
		EndIf
		BD6QRY->(DbSkip())
	EndDo
	
	BD6QRY->(DbCloseArea())

EndIf	

Return 

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLM132A4 Ё Autor Ё Thiago Machado Correa Ё Data Ё 28/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLM132A4GRV()

Local nTmp    := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ja foi processado e delela os registros para gravacao de novos Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While BDZ->(MsSeek(xFilial("BDZ")+cOper+cAnoMes+cGrupo+"9"))	
	BDZ->(RecLock("BDZ",.F.))
	BDZ->(dbDelete())
	BDZ->(msUnLock())
Enddo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime corpo do relatorio...											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nTmp := 1 to Len(aVetSipCod)

	BDZ->(RecLock("BDZ", .T.))
	BDZ->BDZ_FILIAL := xFilial("BDZ")
	BDZ->BDZ_CODOPE := cOper
	BDZ->BDZ_GRUGEN := cGrupo
	BDZ->BDZ_ANOMES := cAnoMes
	BDZ->BDZ_TIPPLA := "9"
	BDZ->BDZ_CODIGO := aVetSipCod[nTmp]
	BDZ->BDZ_QTDBEN := aVetSip[nTmp]
	BDZ->BDZ_EVENTO := nTmp
	
	Do Case
		Case nTmp == i3_1_1
			BDZ->BDZ_VIDAS  := aVetExp[1]
		Case nTmp == i2_1_1
			BDZ->BDZ_VIDAS  := aVetExp[2]
		Case nTmp == i2_1_2
			BDZ->BDZ_VIDAS  := aVetExp[3]
		Case nTmp == i4_2
			BDZ->BDZ_VIDAS  := aVetExp[4]
		Case nTmp == i4_4
			BDZ->BDZ_VIDAS  := aVetExp[5]
		Case nTmp == i1_1_5
			BDZ->BDZ_VIDAS  := aVetExp[6]
	EndCase

	BDZ->(MsUnLock())

Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .t.

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё CalcExp  Ё Autor Ё Thiago Machado Correa Ё Data Ё 28/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calcula usuarios expostos			                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CalcExp()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cCodTmp := ""
Local cTmp	  := ""                                 
Local cCodPad := ""
Local cCodPro := ""
Local nTmp    := 0
Local nTemp   := 0
Local aRetCar := {}
Local aRetPro := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta vetor com procedimentos		                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nTemp := 1 to Len(aVetExp)

	Do Case
		Case nTemp == 1
			cCodTmp := GetNewPar("MV_PLSIP08","0128030176")
		Case nTemp == 2
			cCodTmp := GetNewPar("MV_PLSIP09","0145050015")
		Case nTemp == 3
			cCodTmp := GetNewPar("MV_PLSIP10","0132080050")
		Case nTemp == 4
			cCodTmp := GetNewPar("MV_PLSIP17","033020")
		Case nTemp == 5
			cCodTmp := GetNewPar("MV_PLSIP19","030620/030630/")
		Case nTemp == 6
			cCodTmp := GetNewPar("MV_PLSIP21","0180010008")
    EndCase

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis...												  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTmp	:= "" 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria array com Tabela + Procedimento...								  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nTmp := 1 to Len(cCodTmp)
		cTmp += substr(cCodTmp,nTmp,1)
		If substr(cTmp,Len(cTmp),1) == "/"
			Aadd(aTmpExp,{nTemp,substr(cTmp,1,(Len(cTmp)-1)),0,0})
		Endif
	Next
	
	If ! Empty(cTmp)
		Aadd(aTmpExp,{nTemp,cTmp,0,0})
	Endif
	
Next

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula carencia...													  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nTmp := 1 to Len(aTmpExp)

	//Busca carencia para Procedimento
	If BR8->(msSeek(xFilial("BR8")+aTmpExp[nTmp][2]))
		aRetCar := PlsCalCarA4()    
	
		If aRetCar[1]
			aTmpExp[nTmp][3] := aRetCar[2]
		Else

			//Alimenta variaveis
			cCodPad := substr(aTmpExp[nTmp][2],1,2)
			cCodPro := substr(aTmpExp[nTmp][2],3,(Len(aTmpExp[nTmp][2])-2))
			
			//Busca carencia para Grupo/Sub-Grupo
			aRetPro := PLSESPNIV(cCodPad)
			
			For nTemp := 1 to Len(aRetPro[2])

				cTmp := Substr(cCodPro,aRetPro[2,nTemp,1],aRetPro[2,nTemp,2])
				cTmp += Replicate("0",16)
				cTmp := Substr(cTmp,1,(Len(cCodPro)-1))
			
				If BR8->(msSeek(xFilial("BR8")+cCodPad+cTmp))
					aRetCar := PlsCalCarA4()
					If aRetCar[1]
						aTmpExp[nTmp][3] := aRetCar[2]
						Exit
					Endif
			    Endif

		    Next
		Endif
	Endif
Next        

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula exposto...													  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Calcula()
	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura o menor exposto...											  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nTmp := 1 to Len(aTmpExp)

	If aVetExp[aTmpExp[nTmp][1]] == 999999 .or.;
	   (aTmpExp[nTmp][4] > 0 .and. aTmpExp[nTmp][4] < aVetExp[aTmpExp[nTmp][1]])
		aVetExp[aTmpExp[nTmp][1]] := aTmpExp[nTmp][4]
	Endif
	
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё Calcula  Ё Autor Ё Thiago Machado Correa Ё Data Ё 28.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calcula qtd de expostos							          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Calcula

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cNameBA3  := RetSQLName("BA3")
Local cNameBA1  := RetSQLName("BA1")
Local cNameBCA  := RetSQLName("BCA")
Local cFiltro   := ""
Local cQryBloq  := ""
Local lBenBlo   := .F.
Local lBlqAns   := .F.
Local dDatBlo   := StoD("")
Local nCt       := 0
Local nIdade    := 0
Local nIdaMin   := 0
Local nIdaMax   := 0                          
Local nRecBA3   := BA3->(Recno())
Local nOrdBA3   := BA3->(IndexOrd())
Local bRest     := { || BA3->(DbSetOrder(nOrdBA3)), BA3->(DbGoTo(nRecBA3)) }
Local cCodPla   := ""
Local cVersao   := ""
Local nPosBI3	:= 1
Local lValBI3	:= .F.
Local nPos		:= 0
Local nQtd		:= 0
Local cSexo		:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena arquivos		                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BR8->(DbSetOrder(1))
BQU->(DbSetOrder(1))
BG1->(DbSetOrder(1))
BG3->(DbSetOrder(1))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros para processamento ...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := "SELECT " + cNameBA1 + ".R_E_C_N_O_ AS REGBA1 
cFiltro += " FROM " + cNameBA1 + ", "+cNameBA3+" "
cFiltro += " WHERE BA3_FILIAL = '" + xFilial("BA3") + "' AND "
cFiltro += " BA3_CODINT =  '" + cOper   + "' AND "
cFiltro += " BA3_CODEMP >= '" + cEmpIni + "' AND "
cFiltro += " BA3_MATRIC >= '" + cMatIni + "' AND "
cFiltro += " BA3_CODEMP <= '" + cEmpFim + "' AND "
cFiltro += " BA3_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BA3_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif
cFiltro += cNameBa3 + ".D_E_L_E_T_ = ' ' AND "
cFiltro += " BA1_FILIAL = '" + xFilial("BA1") + "' AND "
cFiltro += " BA1_CODINT = BA3_CODINT AND "
cFiltro += " BA1_CODEMP = BA3_CODEMP AND "
cFiltro += " BA1_MATRIC = BA3_MATRIC AND "
cFiltro += " BA1_DATINC <= '" + dtos(dDatFim) + "' AND "
cFiltro += " BA1_DATADM <= '" + Dtos(dDatFim) + "' AND "
If ExistBlock("PL130BEN")
	cFiltro += ExecBlock("PL130BEN",.F.,.F.,{"1",cOper})
Else 
	cFiltro += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
	cFiltro += " BA1_INFANS <> '0' "		
EndIf
cFiltro += 	" AND "+cNameBa1 + ".D_E_L_E_T_ = ' ' "
cFiltro += "ORDER BY BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG "

PLSQuery(cFiltro,"BA1QRY") 

nQtd:=1
BA1QRY->(DBEval( { | | nQtd ++ }))

ProcRegua(nQtd)

BA1QRY->(DbGoTop())

If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BA1 3861 " + cFiltro,"LOGQRY.SIP")
Endif

While ! BA1QRY->(Eof())
	
   	nHorIni := Seconds()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona BA1                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    BA1->(dbGoTo(BA1QRY->REGBA1))                                     
    BA3->(DbSetOrder(1))
    BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
	
	If Empty(BA1->BA1_CODPLA)
   	   cCodPla := BA3->BA3_CODPLA
	   cVersao := BA3->BA3_VERSAO
	Else
   	   cCodPla := BA1->BA1_CODPLA
	   cVersao := BA1->BA1_VERSAO
	Endif

	IncProc("Calculando Expostos. UsuАrio: "+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG))

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se no fim do periodo o beneficiario estava bloqueado.        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cQryBloq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cNameBCA
	cQryBloq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_MATRIC = '" + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_MATRIC + "' AND"
	cQryBloq  += " BCA_TIPREG = '" + BA1->BA1_TIPREG + "' AND"
	cQryBloq  += " BCA_DATA <= '" + dtos(dDatFim) + "' AND "	
	cQryBloq  += cNameBCA + ".D_E_L_E_T_ = ' ' "
	cQryBloq  += " ORDER BY BCA_DATA, R_E_C_N_O_"
	PLSQuery(cQryBloq,"BCAQRY")
	//Log querys
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BCA 3896 " + cQryBloq,"LOGQRY.SIP")
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Despreza usuario bloqueado sem historico de bloqueio...				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  BCAQRY->(eof()) .and. ! empty(BA1->BA1_DATBLO) .and. dtos(BA1->BA1_DATBLO) < dtos(dDatIni)
    	BCAQRY->(DbCloseArea())
        BA1QRY->(DbSkip())
        Loop          
    Endif        
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lValBI3	:= .F.
	lBenBlo := .F.
	lBlqAns := .F.
	dDatBlo := StoD("")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa historico de bloqueio                                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		If  lBlqAns .and. BCAQRY->BCA_TIPO == "0" // Bloqueio
			lBenBlo := .T.
			dDatBlo := BCAQRY->BCA_DATA
		Else
			lBenBlo := .F.
			dDatBlo := StoD("")
		Endif 
		BCAQRY->(dbSkip())
	Enddo
	BCAQRY->(DbCloseArea())
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Despreza usuario bloqueado antes da data inicial                      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  ! empty(dDatBlo) .and. dDatBlo < dDatIni
		BA1QRY->(dbSkip())
		Loop
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula exposto...						                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nCt := 1 to Len(aTmpExp)
		
		nIdade := Calc_Idade(dDatFim,BA1->BA1_DATNAS)		
		
		Do Case
			Case aTmpExp[nCt][1] == 1
				nIdaMin := 50
				nIdaMax := 69
				cSexo	:= '1,2'
			Case aTmpExp[nCt][1] == 2
				nIdaMin := 25
				nIdaMax := 59
				cSexo	:= '2'
			Case aTmpExp[nCt][1] == 3
				nIdaMin := 50
				nIdaMax := 69
				cSexo	:= '2'
			Case aTmpExp[nCt][1] == 4
				nIdaMin := 15
				nIdaMax := 999
				cSexo	:= '1,2'
			Case aTmpExp[nCt][1] == 5
				nIdaMin := 1
				nIdaMax := 15
				cSexo	:= '1,2'
			Case aTmpExp[nCt][1] == 6
				nIdaMin := 0
				nIdaMax := 5
				cSexo	:= '1,2'
		EndCase
		
		If nIdade >= nIdaMin .and. nIdade <= nIdaMax .and. BA1->BA1_SEXO $ cSexo

			nDiasCar := aTmpExp[nCt][3]
			dAuxIni  := Max(BA1->BA1_DATCAR + nDiasCar,dDatIni)
			dAuxFim  := Min(If(Empty(dDatBlo),dDatFim,dDatBlo),dDatFim)
			If  dAuxFim > dAuxIni
				nDiasExp := dAuxFim - dAuxIni
			Else
				nDiasExp := 0
			Endif
			
			If  nDiasExp > 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica cobertura...									   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BR8->(msSeek(xFilial("BR8")+aTmpExp[nCt][2]))

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica para nao haver reprocessamento...				   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				    nPos := Ascan(aProcBA1,{ |x| x[1] == BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+BR8->(BR8_CODPAD+BR8_CODPSA)})
				    
				    If nPos == 0
			    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				    //Ё Posiciona o BI3 para buscar o BI3_APOSRG 0=Nao;1=Sim       Ё
				    //Ё Caso o plano seja regulamentado e considerado q o usuario  Ё
				    //Ё tenha cobertura ao procedimento                            Ё
				    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
										      dDatFim,"",BR8->BR8_CODPAD,BR8->BR8_CODPSA,;
										      cCodPla,cVersao)
							If  aRet[1]
								lTemCob := .T.
							Else
								lTemCob := .F.
							Endif
  						    aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+BR8->(BR8_CODPAD+BR8_CODPSA),lTemCob,.F.})
   					    Else
						   lTemCob := .T.
  						   aadd(aProcBA1,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)+cCodPla+cVersao+BR8->(BR8_CODPAD+BR8_CODPSA),lTemCob,.F.})						   
                        Endif
					Else
					   lTemCob   := aProcBA1[nPos,2]
					Endif   
				Else
					lTemCob := .F.
				Endif	
				If ! lTemCob
					nDiasExp := 0
				Endif
		    Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acumula valores...					                       Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aTmpExp[nCt][4] += (nDiasExp/nDiasPer)
			
		Endif
	Next

	//log para controle de usuarios processados
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Usr ["+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)+"] Tempo ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGUSUA4.SIP")		
    Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA1QRY->(DbSkip())
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1QRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Eval(bRest)
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   ЁPlsCalCarA4Ё Autor Ё Thiago Machado Correa Ё Data Ё 15.08.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Calcula carencia padrao do sistema                          Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PlsCalCarA4()

Local cUniCar := ""
Local nTmpCar := 0
Local lTemBG8 := .F.
Local lTemBR8 := .F.
Local aRet    := {.F.,0}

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
			lTemBG8 := .T.
			Exit
		Else
			If ! Empty(BG8->BG8_CLACAR)
				If BDL->(msSeek(xFilial("BDL")+cOper+BG8->BG8_CLACAR))
					nTmpCar := BDL->BDL_CARENC
					cUniCar := BDL->BDL_UNCAR 
					lTemBG8 := .T.
					Exit
				Endif
			Endif
		Endif
				
		BG8->(DbSkip())
	EndDo
	
Endif

If lTemBR8 .or. lTemBG8
	nTmpCar := PLSCarDias(nTmpCar,cUniCar)
	aRet[1] := .T.
	aRet[2] := nTmpCar
Endif

Return aRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Objeto     Ё PLS132A3I  Ё Autor Ё HELIO  F. R. LECCHI  Ё Data Ё 17.10.2005 Ё╠╠
╠╠цддддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o  Ё Busca qtde de internacoes para o anexo 3					   Ё╠╠
╠╠цддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso        Ё Advanced Protheus                                             Ё╠╠
╠╠цддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё             ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL               Ё╠╠
╠╠цдддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                         Ё╠╠
╠╠цдддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юдддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLS132A3I(cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,cGruBen)

Local nHorIni   := Seconds()
Local nCir := 0
Local nCli := 0
Local nObs := 0
Local nPed := 0
Local nPsi := 0
Local lGerLog   := If(file("PLSSIP.LOG"),.T.,.F.)
Local aGrpTpInt := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Totaliza valores por procedimento - Ambulatorial                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nHorIni := Seconds()
If lGerLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] processo inicio ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGPE.SIP")
Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Totaliza quantidades                                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltro := "SELECT COUNT(DISTINCT BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE) QTD, "
	cFiltro += " BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BE4_GRPINT, BE4_TIPINT, BE4.R_E_C_N_O_ RECBE4 "
	cFiltro += " FROM " + RetSQLName("BD6") + " BD6, " + RetSQLName("BE4") + " BE4, " + RetSQLName("BA3") + " BA3, " + RetSQLName("BA1") + " BA1 "
	cFiltro += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
	cFiltro += "AND  BD6_OPEUSR =  '" + cOper   + "' "
	cFiltro += "AND  BD6_CODEMP >= '" + cEmpIni + "' "
	cFiltro += "AND  BD6_MATRIC >= '" + cMatIni + "' "	
	cFiltro += "AND  BD6_CODEMP <= '" + cEmpFim + "' "
	cFiltro += "AND  BD6_MATRIC <= '" + cMatFim + "' AND "
	If ! empty(cEmpIntS)
		cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Desconsidera guias estornadas										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	//-GIH
	cFiltro += "AND  BE4_FILIAL = '" + xFilial("BE4") + "' "
	cFiltro += "AND  BE4_CODOPE = BD6_CODOPE "
	cFiltro += "AND  BE4_CODLDP = BD6_CODLDP "
	cFiltro += "AND  BE4_CODPEG = BD6_CODPEG "
	cFiltro += "AND  BE4_NUMERO = BD6_NUMERO "	
	
	//-- FAMILIA
	cFiltro += "AND  BA3_FILIAL = '" + xFilial("BA3") + "' "
	cFiltro += "AND  BA3_CODINT = BD6_OPEUSR "
	cFiltro += "AND  BA3_CODEMP = BD6_CODEMP "
	cFiltro += "AND  BA3_MATRIC = BD6_MATRIC "

	//-- USUARIO
	cFiltro += "AND  BA1_FILIAL = '" + xFilial("BA1") + "' "
	cFiltro += "AND  BA1_CODINT = BA3_CODINT "
	cFiltro += "AND  BA1_CODEMP = BA3_CODEMP "
	cFiltro += "AND  BA1_MATRIC = BA3_MATRIC "
	cFiltro += "AND  BA1_TIPREG = BD6_TIPREG "
	cFiltro += "AND  BA1_DIGITO = BD6_DIGITO AND "
	
	//Filtro para tratar se as guias interassam ao SIP 1=Sim;0=Nao
	IF BE4->(FieldPos("BE4_GUIAIN")) == 0
		cFiltro1 := ""
	Else 
		cFiltro1 := " BE4_GUIAIN <> '0' AND "	
	Endif                                    
	
	cFiltro2 := ""
	If ExistBlock("PL130BEN")
		cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})	
	Else
		Do Case
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Beneficiarios expostos                                                   Ё
			//Ё Beneficiarios da operadora que esta enviando as informacoes e tem o      Ё
			//Ё servico fornecido majoriatariamente pela mesma                           Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "1" // Beneficiarios expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Expostos nao beneficiarios                                               Ё
				//Ё Beneficiarios de outra operadora mas que tem o servico fornecido         Ё
				//Ё majoritariamente pela operadora que esta enviando as informacoes         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "2" // Expostos nao beneficiarios
				cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Beneficiarios nao expostos                                               Ё
				//Ё Beneficiarios da operadora que esta enviando as informacoes que tem o    Ё
				//Ё servico fornecido majoriatariamente por outra operadora                  Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Case cGruBen == "3" // Beneficiarios nao expostos
				cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
				cFiltro2 += "BA1_INFANS <> '0' "
		EndCase
	EndIf
	cFiltro2 += "AND  BD6.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BE4.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA3.D_E_L_E_T_ = ' ' "
	cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "
	
	cFiltro3 := "GROUP BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BE4_GRPINT, BE4_TIPINT, BE4.R_E_C_N_O_ "
	cFiltro3 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BE4_GRPINT, BE4_TIPINT "
		
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa query                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	PLSQuery(cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"BE4QRY")
	If lGerarLog
		PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry BE4 4505 " + cFiltro + cFiltro1 + cFiltro2 + cFiltro3,"LOGQRY.SIP")
	Endif
	
	While ! BE4QRY->(eof())
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Salva valores                                              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ExistBlock("PL130INT")
			aGrpTpInt := ExecBlock("PL130INT",.F.,.F.,{BE4QRY->BE4_GRPINT,BE4QRY->BE4_TIPINT,BE4QRY->QTD})
			nCir += aGrpTpInt[1]
			nObs +=	aGrpTpInt[2]
			nCli += aGrpTpInt[3]
			nPsi += aGrpTpInt[4] 
			nPed += aGrpTpInt[5]
        Else
		   	Do Case
		      Case BE4QRY->BE4_GRPINT == "2" .and. BE4QRY->BE4_TIPINT == "01" // // CIRURGICA
		           nCir += BE4QRY->QTD
		      Case BE4QRY->BE4_GRPINT == "2" .and. BE4QRY->BE4_TIPINT == "02" // // OBSTETRICA
		           nObs += BE4QRY->QTD                                                        
		      Case BE4QRY->BE4_GRPINT == "1" .and. BE4QRY->BE4_TIPINT == "01" // CLINICA
		           nCli += BE4QRY->QTD
		      Case BE4QRY->BE4_GRPINT == "1" .and. BE4QRY->BE4_TIPINT == "02" // PSIQUIATRICA
		           nPsi += BE4QRY->QTD         
		      Case BE4QRY->BE4_GRPINT == "1" .and. BE4QRY->BE4_TIPINT == "03" // PEDIATRICA
		           nPed += BE4QRY->QTD
		   	EndCase        
	    EndIf
		If nLogDad = 2
				BE4->(DbGoTo(BE4QRY->RECBE4))
			    cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
			    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
			    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
			    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
			    cLogDad += "Proc:;"
			    cLogDad += "Item:;"
			    cLogDad += "Eventos:"+StrZero(BE4QRY->QTD,4)+";"
			    cLogDad += "Grp Int:"+BE4QRY->BE4_GRPINT+";"
			    cLogDad += "Tip Int:"+BE4QRY->BE4_TIPINT
			    			    
				PlsLogFil(cLogDad,"ANEXO_III.SIP")					
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa proximo registro                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BE4QRY->(DbSkip())
	Enddo

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha area de trabalho                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BE4QRY->(DbCloseArea())

If lGerLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] processo fim ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGPE.SIP")
Endif

Return({nCir,nCli,nObs,nPed,nPsi})

Static Function PLS132A3D(cOper,cEmpIni,cEmpFim,cMatIni,cMatFim,dDatIni,dDatFim,cGruBen)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Totaliza UTI e CTI Neonatal				                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := "SELECT BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, SUM(BD6_QTDPRO) QTD, BE4.R_E_C_N_O_ RECBE4  "
cFiltro += "FROM " + RetSQLName("BD6") + " BD6, " + RetSQLName("BE4") + " BE4, " + RetSQLName("BR8") + " BR8, " + RetSQLName("BA3") + " BA3, " + RetSQLName("BA1") + " BA1 " 

cFiltro += "WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
cFiltro += "AND  BD6_OPEUSR =  '" + cOper   + "' "
cFiltro += "AND  BD6_CODEMP >= '" + cEmpIni + "' "
cFiltro += "AND  BD6_MATRIC >= '" + cMatIni + "' "
cFiltro += "AND  BD6_CODEMP <= '" + cEmpFim + "' "
cFiltro += "AND  BD6_MATRIC <= '" + cMatFim + "' AND "
If ! empty(cEmpIntS)
	cFiltro += " BD6_CODEMP NOT IN (" + cEmpIntS + ") AND "	
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desconsidera guias estornadas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//-GIH 
cFiltro += "AND  BE4_FILIAL = '" + xFilial("BE4") + "' "
cFiltro += "AND BE4_CODOPE = BD6_CODOPE "
cFiltro += "AND BE4_CODLDP = BD6_CODLDP "
cFiltro += "AND BE4_CODPEG = BD6_CODPEG "
cFiltro += "AND BE4_NUMERO = BD6_NUMERO "
//Filtro para tratar se as guias interassam ao SIP 1=Sim;0=Nao
IF BE4->(FieldPos("BE4_GUIAIN")) <> 0 //somente filtra se o campo existir
	cFiltro += "AND BE4_GUIAIN <> '0' "
endif

//--tABELA PADRцO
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
cFiltro += "AND  BA1_CODINT = BD6_OPEUSR "
cFiltro += "AND  BA1_CODEMP = BD6_CODEMP "
cFiltro += "AND  BA1_MATRIC = BD6_MATRIC "
cFiltro += "AND  BA1_TIPREG = BD6_TIPREG "
cFiltro += "AND  BA1_DIGITO = BD6_DIGITO "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Diarias - Uti Adulto            								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro1 := "AND  BR8_TIPDIA = '3' AND "

cFiltro2 := ""

If ExistBlock("PL130BEN")
	cFiltro2 += ExecBlock("PL130BEN",.F.,.F.,{cGruBen,cOper})
Else
	Do Case
		Case cGruBen == "1" // Beneficiarios expostos
			cFiltro2 += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') AND "
			cFiltro2 += "BA1_INFANS <> '0' "		
		Case cGruBen == "2" // Expostos nao beneficiarios
			cFiltro2 += " (BA1_OPEORI <> '" + cOper + "' AND BA1_OPEDES = '" + cOper + "') "
		Case cGruBen == "3" // Beneficiarios nao expostos
			cFiltro2  += " (BA1_OPEORI = '" + cOper + "' AND BA1_OPEDES <> '" + cOper + "') AND "
			cFiltro2  += " BA1_INFANS <> '0' "		
	EndCase
EndIf

cFiltro2 += "AND  BD6.D_E_L_E_T_ = ' ' "
cFiltro2 += "AND  BE4.D_E_L_E_T_ = ' ' "
cFiltro2 += "AND  BR8.D_E_L_E_T_ = ' ' "
cFiltro2 += "AND  BA3.D_E_L_E_T_ = ' ' "
cFiltro2 += "AND  BA1.D_E_L_E_T_ = ' ' "

cFiltro2 += "GROUP BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB, BE4.R_E_C_N_O_ "
cFiltro2 += "ORDER BY BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_SUBCON, BD6_VERSUB"

nHorIni := Seconds()

PLSQuery(cFiltro + cFiltro1 + cFiltro2,"CTIQRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry CTI 2381 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
Endif

//log    
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Uti ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
Endif

nTotUti := 0
	While ! CTIQRY->(eof())
		nTotUti += CTIQRY->QTD
		If nLogDad = 2
			BE4->(DbGoTo(CTIQRY->RECBE4))
		    cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
		    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
		    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
		    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
		    cLogDad += "Proc:;"
		    cLogDad += "Item:;"
		    cLogDad += "UTI Adulto:"+StrZero(CTIQRY->QTD,4)+";"
		    			    
			PlsLogFil(cLogDad,"ANEXO_III.SIP")					
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa proximo registro                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		CTIQRY->(DbSkip())
	Enddo

	CTIQRY->(DbCloseArea())
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Diarias - Uti NeoNatal          								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro1 := "AND  BR8_TIPDIA = '1' AND "

nHorIni := Seconds()

PLSQuery(cFiltro + cFiltro1 + cFiltro2,"QUAQRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry QUA 2444 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
Endif

//log    
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc enfermaria ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
Endif

nTotQua := 0

While ! QUAQRY->(eof())
	nTotQua += QUAQRY->QTD
	If nLogDad = 2
		BE4->(DbGoTo(QUAQRY->RECBE4))
		cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
	    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
	    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
	    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
	    cLogDad += "Proc:;"
	    cLogDad += "Item:;"
	    cLogDad += "UTI NeoNatal:"+StrZero(QUAQRY->QTD,4)+";"
	    			    
		PlsLogFil(cLogDad,"ANEXO_III.SIP")					
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	QUAQRY->(DbSkip())
Enddo

QUAQRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Diarias - UTI Infantil                 	   				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro1 := "AND  BR8_TIPDIA = '2' AND "

nHorIni := Seconds()

PLSQuery(cFiltro + cFiltro1 + cFiltro2,"STIQRY")
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] qry STI 2507 " + cFiltro + cFiltro1 + cFiltro2,"LOGQRY.SIP")
Endif

//log    
If lGerarLog
	PlsLogFil(Space(03)+"-> Hora ["+Time()+"] Proc Und Semi ["+AllTrim(Str(Seconds()-nHorIni,10,3))+"] Segundo(s)","LOGBD6.SIP")
Endif

nTotSti := 0

While ! STIQRY->(eof())
	nTotSti += STIQRY->QTD
	If nLogDad = 2
		BE4->(DbGoTo(STIQRY->RECBE4))
		cLogDad := "CODOPE:"+BE4->BE4_CODOPE+";"
	    cLogDad += "LDP:"+BE4->BE4_CODLDP+";"
	    cLogDad += "PEG:"+BE4->BE4_CODPEG+";"
	    cLogDad += "NUMERO:"+BE4->BE4_NUMERO+";"
	    cLogDad += "Proc:;"
	    cLogDad += "Item:;"
	    cLogDad += "UTI Infantil:"+StrZero(STIQRY->QTD,4)+";"
	    			    
		PlsLogFil(cLogDad,"ANEXO_III.SIP")					
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	STIQRY->(DbSkip())
Enddo

STIQRY->(DbCloseArea())

Return({nTotQua,nTotSti,nTotUti})