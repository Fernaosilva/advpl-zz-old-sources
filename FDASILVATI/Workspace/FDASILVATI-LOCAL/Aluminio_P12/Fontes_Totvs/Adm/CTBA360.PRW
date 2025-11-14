#Include "CTBA360.Ch"
#Include "PROTHEUS.Ch"
#DEFINE MAXPASSO 16
Static __lBlind  := IsBlind()
//AMARRACAO gerar pacote novamente
//Atualização CTC e CT6
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBA360  ³ Autor ³ Simone Mie Sato       ³ Data ³ 31/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os saldos compostos.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA360()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360()
Local nOpca 	:= 0
Local aSays 	:= {}, aButtons := {}
Local cFilBack	:= cFilAnt
Local oProcess
#IFDEF TOP
	Local lDatabase     := If( TcGetDB()$"MSSQL|MSSQL7|ORACLE|DB2|DB2/400|INFORMIX", .T., .F. )
	Local lprocedure    := .F.
	Local cMoedaEsp     := ''
	Local cMoeda        := ''
	Local aResult       := {}
	Local lDelFisico    := GetNewPar('MV_CTB360D',.T.)
	Local cQuery        := ''
	Local nFKInUse      := 0
	Local nProx         := 1
	Local aProc         := {}
	Local cArqTrb       := ""
	Local cArq          := ""
	Local cExec         := ""
	Local iX            := 1
	Local iRet          := 0
	Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
	Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
	Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
	Local cDataDe       := ""
	Local cDataAte      := ""
#ENDIF

Local aSM0 		:= Iif( FindFunction( "AdmAbreSM0" ) , AdmAbreSM0() , {} )
Local nContFil	:= 0

Private cCadastro := STR0001  //"Atualizacao de Saldos Compostos"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

IF Len( aSM0 ) <= 0
	Help(" ",1,"NOFILIAL")
	Return
Endif

#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a integridade referencial está ativa                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TcSrvType() != "AS/400"
		cQuery := "SELECT count(*) TOTAL FROM TOP_PARAM WHERE PARAM_NAME = 'FKINUSE" + SM0->M0_CODIGO + "'"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'INTEGR', .F., .T.)
		nFKInUse := INTEGR->TOTAL
		INTEGR->( dbCloseArea() )
	EndIf
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Filial De?                                       ³
//³ mv_par02 // Filial Ate?                                      ³
//³ mv_par03 // Tipo de Saldo? Via F3 - SLD                      ³
//³ mv_par04 // Moedas? Todas / Especifica                       ³
//³ mv_par05 // Qual Moeda?                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjtSx1_360()
Pergunte("CTB360",.f.)

AADD(aSays,STR0002+" "+STR0003 )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o log de processamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcLogIni( aButtons )

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB360",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons ,,,580)

                                        
If nOpca == 1
	If FindFunction("CTBSERIALI")
		If !CTBSerialI("CTBPROC","OFF")
			Return
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("INICIO")

	#IFNDEF TOP
		For nContFil := 1 to Len(aSM0)
			If aSM0[nContFil][SM0_CODFIL] < mv_par01 .Or. aSM0[nContFil][SM0_CODFIL] > mv_par02 .Or. aSM0[nContFil][SM0_GRPEMP] != cEmpAnt  
				Loop
			EndIf 

			cFilAnt := aSM0[nContFil][SM0_CODFIL]
			oProcess := MsNewProcess():New({|lEnd| Ctb360Proc(oProcess,cFilAnt)},"","",.F.)
			oProcess:Activate()		//

			// Se o arquivo e' compartilhado, so devera ser lido apenas uma vez!!
			If Empty(FWFilial("CT2"))
				Exit
			Endif
		Next nContFil

		cFilAnt := cFilBack
	#ELSE                                                      		
		If TcSrvType() != "AS/400"
			If lDatabase
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Criacao de procedure de dinamica  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				/*  1.CTBA360A   - Procedure pai - Ctb360SlCmp() - Atualiza os Saldos Compostos...... aProc[9]
				    1.1.CTBA360B - Ct360Del() - Apaga Slds da tabela destino ( CTU/CTV/CTW/CTX/CTY ). aProc[8]
			        1.2.CTBA360C - SLDANTCTU  - Recuperar slds anteriores a data inicial do CTU...... aProc[7]
			        1.2.CTBA360D - SLDANTCTV  - Recuperar slds anteriores a data inicial do CTV...... aProc[6]
			        1.2.CTBA360E - SLDANTCTW  - Recuperar slds anteriores a data inicial do CTW...... aProc[5]
			        1.2.CTBA360F - SLDANTCTX  - Recuperar slds anteriores a data inicial do CTX...... aProc[4]
			        1.2.CTBA360G - SLDANTCTY  - Recuperar slds anteriores a data inicial do CTY...... aProc[3]
			        1.2.CTBA360H - Ct360Flag  - Atualiza flag de slds compostos...................... aProc[2]
			        0.CallXFilial- Cria a procedure xfilial - Atender a gestao corporativa    ....... aProc[1] */ 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria CallXFilial - xfilial  - Cria procedure xfilial cm Gestao Corporativa ....... aProc[1] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    		nProx:= 1
		        aProc:= {}
				cArqTrb := CriaTrab(,.F.)
				cArq    := cArqTRB+StrZero(nProx,2)
				AADD( aProc, cArq+"_"+cEmpAnt)          //  aProc[1]
				lProcedure  := CallXFilial(cArq)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360H - Ct360Flag  - Atualiza flag de slds compostos...................... aProc[2] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
		    		nProx:= nProx + 1
					cArqTrb := CriaTrab(,.F.)
					cArq    := cArqTRB+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           //  aProc[2]
					lProcedure  := CTBA360H(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360G - SLDANTCTY  - Recuperar slds anteriores a data inicial do CTY...... aProc[3] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[3]
					lProcedure := CTBA360G(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360F - SLDANTCTX  - Recuperar slds anteriores a data inicial do CTX...... aProc[4] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[4]
					lProcedure := CTBA360F(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360E - SLDANTCTW  - Recuperar slds anteriores a data inicial do CTW...... aProc[5] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[5]
					lProcedure := CTBA360E(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360D - SLDANTCTV  - Recuperar slds anteriores a data inicial do CTV...... aProc[6] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[6]
					lProcedure := CTBA360D(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360C - SLDANTCTU  - Recuperar slds anteriores a data inicial do CTU...... aProc[7] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[7]
					lProcedure := CTBA360C(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360B - Ct360Del() - Apaga Slds da tabela destino ( CTU/CTV/CTW/CTX/CTY ). aProc[8] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[8]
					lProcedure := CTBA360B(cArq)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ cria CTBA360A - Procedure pai - Ctb360SlCmp() - Atualiza os Saldos Compostos...... aProc[9] ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					nProx:= nProx+1
					cArq := cArqTrb+StrZero(nProx,2)
					AADD( aProc, cArq+"_"+cEmpAnt)           // aProc[9]
					lProcedure := CTBA360A(cArq, aProc)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Execucao da procedure de Atualizacao de Saldos     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lProcedure
					cMoedaEsp := If(mv_par04 = 1, '0','1')    //1 todas as moedas
					cMoeda    := If(cMoedaEsp = '0','00',Trim(mv_par05))
					cFilDe    := If(Empty(FWFilial("CT2")),"  ", mv_par01)
					cFilAte   := mv_par02
					cTpSald   := Trim(mv_par03)
 					cDataDe   := Dtos(mv_par06)
					cDataAte  := Dtos(mv_par07)
 					
					MsgRun( STR0026 , STR0027 , {|| aResult := TCSPExec( xProcedures(cArq),;   //"Atualizando Saldos compostos";"Atualizacao de Saldos compostos"
					cFilDe,    			 cFilAte,;
					cDataDe,             cDataAte,;
					Iif(lCusto,'1','0'), Iif(lItem,'1','0'),;
					Iif(lClVl,'1','0'),  cMoedaEsp,;
					cMoeda,              cTpSald,;
					If(nFKInUse > 0, '1' , '0' ),;
					If(lDelFisico, '1', '0')) })
					
					if Empty(aResult) .or. aResult[1] = "0"
				    	MsgAlert(STR0028)  //'Erro na chamada do processo - Atualizacao de saldos compostos será realizado pelo processo padrão'
				    	lProcedure := .F.
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclusao das procedures dinamicas criadas no Banco ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For iX = 1 to Len(aProc)   // exclusao de aProc
					If TCSPExist(aProc[iX])
						cExec := "Drop procedure "+aProc[iX]
						iRet := TcSqlExec(cExec)
						If iRet <> 0
							MsgAlert(STR0029+aProc[iX] + STR0030)  //"Erro na exclusao da Procedure: "; ". Excluir manualmente no banco"
						Endif
					EndIf
				Next iX
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao existir procedure ou ocorrer erro em sua criacao, faz pelo processo padrao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lProcedure
				For nContFil := 1 to Len(aSM0)
					If aSM0[nContFil][SM0_CODFIL] < mv_par01 .Or. aSM0[nContFil][SM0_CODFIL] > mv_par02 .Or. aSM0[nContFil][SM0_GRPEMP] != cEmpAnt  
						Loop
					EndIf 
					cFilAnt := cFilAnt := aSM0[nContFil][SM0_CODFIL]
					oProcess := MsNewProcess():New({|lEnd| Ctb360Proc(oProcess,cFilAnt)},"","",.F.)
					oProcess:Activate()
					If Empty(FWFilial("CT2"))//Se o arquivo e' compartilhado, so devera ser lido apenas uma vez!!
						Exit
					Endif
				Next nContFil	
			EndIf
			dbSelectArea("CT1")
			cFilAnt := cFilBack	
		Else
			For nContFil := 1 to Len(aSM0)
				If aSM0[nContFil][SM0_CODFIL] < mv_par01 .Or. aSM0[nContFil][SM0_CODFIL] > mv_par02 .Or. aSM0[nContFil][SM0_GRPEMP] != cEmpAnt  
					Loop
				EndIf 
				cFilAnt := cFilAnt := aSM0[nContFil][SM0_CODFIL]
				oProcess := MsNewProcess():New({|lEnd| Ctb360Proc(oProcess,cFilAnt)},"","",.F.)
				oProcess:Activate()
				// Se o arquivo e' compartilhado, so devera ser lido apenas uma vez!!
				If Empty(FWFilial("CT2"))
					Exit
				Endif
			Next nContFil
			dbSelectArea("CT1")
			cFilAnt := cFilBack	
		EndIf	
	#ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("FIM")
	If FindFunction("CTBSERIALI")
		CTBSerialF("CTBPROC","OFF")
	EndIf
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb360Proc³ Autor ³ Simone Mie Sato       ³ Data ³ 31.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a rotina de atualizacao de saldos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb360Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto utilizado na regua de processamento.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb360Proc(oObj,cFilAnt)

Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
Local lAtSldBase	:= Iif(GetMv("MV_ATUSAL")== "S",.T.,.F.)//Define se devera atualizar os saldos basicos. 
Local nInicio		:= 0 
Local nFinal		:= 0
Local cTpSald		:= mv_par03
Local cFilDe	 	:= cFilAnt
Local cFilAte		:= cFilAnt
Local lMoedaEsp		:= Iif(mv_par04 == 1, .F., .T.)

#IFDEF TOP
	Local nMax			:= 0
	Local nMin			:= 0
#ENDIF

If Empty(FwFilial("CT2"))
	cFilDe	:= "  "
	cFilAte	:= "  "
EndIf

If lMoedaEsp					// Moeda especifica
	aCtbMoeda := CtbMoeda(mv_par05)
	If Empty(aCtbMoeda[1])
		Help(" ",1,"NOMOEDA")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("ERRO","NOMOEDA",Ap5GetHelp("NOMOEDA"))

		Return
	EndIf
	nInicio := val(mv_par05)
	nFinal	:= val(mv_par05)
Else
	nInicio	:= 1
	nFinal	:= __nQuantas
EndIf

#IFDEF TOP	                     
	If TcSrvType() != "AS/400"
		
		If !lAtSldBase
			//Zerar os saldos Base antes de atualizar
			Ct360ZBase (nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,mv_par06,mv_par07, oOBj)
			//Chama Rotina de Atualizacao de Saldos Basicos.
			Ct190SlBse(nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,mv_par06,mv_par07,.F.,oObj,nMin,nMax)
		EndIf	
		//Chama Rotina de Atualizacao de Saldos Compostos.
		Ct360SlCmp(nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj,,cFilAnt)
	Else
#ENDIF

	//Chama rotina para refazer os saldos basicos.Foi criado outra rotina porque 
	//nao tenho data inicial nem data final para passar como parametro.
	If !lAtSldBase
		Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)			
	EndIf	
	//Chama Rotina de Atualizacao de Saldos Compostos.
	Ct360SlCmp(nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj,,cFilAnt)

#IFDEF TOP
	EndIf
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct360Query³ Autor ³ Simone Mie Sato       ³ Data ³ 31.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta as querys a partir dos saldos basicos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Monta as querys a partir dos saldos basicos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Arquivo que ira originar os saldos compostos.       ³±±
±±³          ³ExpC2 = Arquivo que ira ser atualizado.                     ³±±
±±³          ³ExpC3 = Filial Inicial.                                     ³±±
±±³          ³ExpC4 = Filial Final.                                       ³±±
±±³          ³ExpC5 = Tipo de Saldo                                       ³±±
±±³          ³ExpC6 = Moeda Inicial                                       ³±±
±±³          ³ExpC7 = Moeda Final                                         ³±±
±±³          ³ExpL1 = Define se a rotina foi chamada via relatorio.	      ³±±
±±³          ³ExpL2 = Define se utiliza centro de custo                   ³±±
±±³          ³ExpL3 = Define se utiliza item                              ³±±
±±³          ³ExpL4 = Define se utiliza classe de valor.	              ³±±
±±³          ³ExpD1 = Data Inicial a ser processada.    	              ³±±
±±³          ³ExpO1 = Objeto utilizado na regua de processamento.	      ³±±
±±³          ³ExpN1 = Menor registros a ser atualizado.          	      ³±±
±±³          ³ExpN2 = Maior registro a ser atualizado.            	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Query(cOrigem,cDestino,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,lCusto,lItem,lClVl,dMinData,oObj,cProg,cFilX,aSelFil,lTodasFil,aTmpFil)
Local cTmpCT4Fil
Local cTmpCTIFil
Local cTmpOriFil
Local cQryFilCTI

#IFDEF TOP
	Local aStru			:= ""                                      
	Local cCond			:= ""	
	Local cCondUnion  := ""
	Local cIniDest		:= ""
	Local cIniOrig		:= ""	
	Local cQuery		:= ""	
	Local cSelect		:= ""	
	Local cSldComp		:= ""       	
	Local cGroupBy		:= ""                               	
	Local ni
#ENDIF	

Default aSelFil	    := {}
Default lTodasFil   := .F.
Default aTmpFil	    := {}

cDestino			:= Iif(cDestino == Nil,"",cDestino)
cProg				:= Iif(cProg == Nil,"",cProg)

#IFDEF TOP    
	If TcSrvType() != "AS/400"
		cIniOrig := cOrigem + "_" 
		cIniDest := cDestino + "_"
			
		Do Case		         
		Case cOrigem == 'CT3'
			cSelect	:=  "ARQ.CT3_CUSTO CUSTO, ' ' ITEM, ' ' CLVL, "
			cCond	:=  "ARQ.CT3_CUSTO <> ' ' AND "
			cGroupBy:=  "ARQ.CT3_FILIAL, ARQ.CT3_MOEDA,ARQ.CT3_TPSALD,ARQ.CT3_CUSTO,ARQ.CT3_DATA,ARQ.CT3_DTLP,ARQ.CT3_LP" 
			If !Empty(dMinData)
				Ct360Del(cDestino,"CTT",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)
			EndIf
		Case cOrigem == 'CT4'
			If cDestino == 'CTV'
				cSelect	:= "ARQ.CT4_CUSTO CUSTO, ARQ.CT4_ITEM ITEM, ' ' CLVL, "			
				cCond	:= "ARQ.CT4_CUSTO <> ' ' AND ARQ.CT4_ITEM <> ' ' AND "
				cGroupBy:= "ARQ.CT4_FILIAL, ARQ.CT4_MOEDA,ARQ.CT4_TPSALD,ARQ.CT4_ITEM,ARQ.CT4_CUSTO,ARQ.CT4_DATA,ARQ.CT4_DTLP,ARQ.CT4_LP" 
				If !Empty(dMinData)
					Ct360Del("CTV",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)			
				EndIf
			Else //Se cDestino estiver em bco ou for CTU
				cDestino:= 'CTU'
				cSelect	:= " ' ' CUSTO, ARQ.CT4_ITEM ITEM, ' ' CLVL, "
				cCond	:= "ARQ.CT4_ITEM <> ' ' AND "
				cGroupBy:= "ARQ.CT4_FILIAL, ARQ.CT4_MOEDA,ARQ.CT4_TPSALD,ARQ.CT4_ITEM,ARQ.CT4_DATA,ARQ.CT4_DTLP,ARQ.CT4_LP"  
				If !Empty(dMinData)
					Ct360Del("CTU","CTD",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)							
				EndIf
			EndIf
			//Se for chamado pela Rotina de Atualizacao de Saldos, ira montar uma unica
			//query por arquivo. 			
			If lCusto
				cCondUnion := " UNION "
				If TCGetDb() == "POSTGRES"						                                                                                                                                                
					cCondUnion += "SELECT ARQ.CT4_FILIAL FILIAL, CHAR(3) 'CTV' IDENT, ARQ.CT4_MOEDA MOEDA, ARQ.CT4_TPSALD TPSALD,  ARQ.CT4_CUSTO CUSTO, ARQ.CT4_ITEM ITEM, ' ' CLVL, ARQ.CT4_DATA DDATA, ARQ.CT4_LP LP,"									
				Else
					cCondUnion += "SELECT ARQ.CT4_FILIAL FILIAL, 'CTV' IDENT, ARQ.CT4_MOEDA MOEDA, ARQ.CT4_TPSALD TPSALD,  ARQ.CT4_CUSTO CUSTO, ARQ.CT4_ITEM ITEM, ' ' CLVL, ARQ.CT4_DATA DDATA, ARQ.CT4_LP LP,  "					
				EndIf
				cCondUnion += "SUM(ARQ.CT4_DEBITO) DEBITO, SUM(ARQ.CT4_CREDIT) CREDITO, " 					
				cCondUnion += " ARQ.CT4_DTLP DTLP "
				cCondUnion += "FROM "+RetSqlName("CT4")+ " ARQ "
				If lTodasFil
					cCondUnion += "WHERE "
				Else
					If Empty(aSelFil)
						cCondUnion += "WHERE " +"ARQ.CT4_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCondUnion += "WHERE " +"ARQ.CT4_FILIAL " + GetRngFil( aSelFil, "CT4", .T., @cTmpCT4Fil ) + " AND "
						aAdd(aTmpFil, cTmpCT4Fil)
					Endif
				Endif
				cCondUnion += "ARQ.CT4_TPSALD='"+cTpSald+"' AND "
				cCondUnion += "ARQ.CT4_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
				cCondUnion += "ARQ.CT4_CUSTO <> ' ' AND "  
				cCondUnion += "ARQ.CT4_DATA >=  '"+DTOS(dMinData)+ "' AND "
				cCondUnion += "D_E_L_E_T_ <> '*'"                               
				cCondUnion += "GROUP BY ARQ.CT4_FILIAL, ARQ.CT4_MOEDA,ARQ.CT4_TPSALD,ARQ.CT4_ITEM,ARQ.CT4_CUSTO,ARQ.CT4_DATA,ARQ.CT4_DTLP,ARQ.CT4_LP"  
				If !Empty(dMinData)
					Ct360Del("CTV",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)			
				EndIf					
			EndIf
		Case cOrigem =='CTI'                    
			cQryFilCTI  := GetRngFil( aSelFil, "CTI", .T., @cTmpCTIFil )
			aAdd(aTmpFil, cTmpCTIFil)
			If cDestino == 'CTW'
				cSelect	:= "ARQ.CTI_CUSTO CUSTO, ' ' ITEM, ARQ.CTI_CLVL CLVL,  "
				cCond	:= "ARQ.CTI_CLVL <> ' ' AND ARQ.CTI_CUSTO <> ' ' AND "			
				cGroupBy:= "ARQ.CTI_FILIAL,ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_CUSTO,ARQ.CTI_DATA,ARQ.CTI_DTLP,ARQ.CTI_LP" 
				If !Empty(dMinData)
					Ct360Del("CTW",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)							
				EndIf
			ElseIf cDestino == 'CTX'
				cSelect	:= "' ' CUSTO, ARQ.CTI_ITEM ITEM, ARQ.CTI_CLVL CLVL, "
				cCond	:= "ARQ.CTI_CLVL <> ' ' AND ARQ.CTI_ITEM <> ' ' AND "			
				cGroupBy:= "ARQ.CTI_FILIAL, ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_ITEM,ARQ.CTI_DATA,ARQ.CTI_DTLP,ARQ.CTI_LP" 
				If !Empty(dMinData)
					Ct360Del("CTX",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)							
				EndIf
			ElseIf cDestino == 'CTY'
				cSelect 	:= " ARQ.CTI_CUSTO CUSTO, ARQ.CTI_ITEM ITEM, ARQ.CTI_CLVL CLVL, "
				cCond		:= " ARQ. CTI_CLVL <> ' ' AND ARQ.CTI_ITEM <> ' ' AND ARQ.CTI_CUSTO <> ' ' AND "
				cGroupBy	:= " ARQ.CTI_FILIAL, ARQ.CTI_MOEDA, ARQ.CTI_TPSALD, ARQ.CTI_CLVL, ARQ.CTI_ITEM, ARQ.CTI_CUSTO, ARQ.CTI_DATA, ARQ.CTI_DTLP, ARQ.CTI_LP"
			Else //Se cDestino estiver em bco ou for CTU
				cSelect	:= "' ' CUSTO, ' ' ITEM, ARQ.CTI_CLVL CLVL, "		
				cCond	:= "ARQ.CTI_CLVL <> ' ' AND "
				cGroupBy:= "ARQ.CTI_FILIAL, ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_DATA,ARQ.CTI_DTLP,ARQ.CTI_LP"  
				cDestino:= 'CTU'
				If !Empty(dMinData)
					Ct360Del("CTU","CTH",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)			
				EndIf
			EndIf
			If lCusto
				cCondUnion += " UNION "
				If TCGetDb() == "POSTGRES"						                                                                                                                                                				
					cCondUnion += "SELECT ARQ.CTI_FILIAL FILIAL, CHAR(3) 'CTW' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "
				Else
					cCondUnion += "SELECT ARQ.CTI_FILIAL FILIAL, 'CTW' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "				
				EndIf
				cCondUnion += " ARQ.CTI_CUSTO CUSTO,  ' ' ITEM, ARQ.CTI_CLVL CLVL, ARQ.CTI_DATA DDATA, ARQ.CTI_LP LP,"
				cCondUnion += "SUM(ARQ.CTI_DEBITO) DEBITO, SUM(ARQ.CTI_CREDIT) CREDITO, " 
				cCondUnion += " ARQ.CTI_DTLP DTLP "
				cCondUnion += "FROM "+RetSqlName('CTI')+ " ARQ "
				If lTodasFil
					cCondUnion += "WHERE "
				Else
					If Empty(aSelFil)
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL " + cQryFilCTI + " AND "
					Endif
				Endif
				cCondUnion += "ARQ.CTI_TPSALD='"+cTpSald+"' AND "
				cCondUnion += "ARQ.CTI_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
				cCondUnion += "ARQ.CTI_CUSTO <> ' ' AND "                    
				cCondUnion += "ARQ.CTI_DATA >=  '"+DTOS(dMinData)+ "' AND "					
				cCondUnion += "D_E_L_E_T_ <> '*'"
				cCondUnion += "GROUP BY ARQ.CTI_FILIAL, ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_CUSTO,ARQ.CTI_DATA, ARQ.CTI_DTLP, ARQ.CTI_LP "				
				If !Empty(dMinData)
					Ct360Del("CTW",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)												
				EndIf
			EndIf
			If lItem
				cCondUnion += " UNION "
				If TCGetDb() == "POSTGRES"						                                                        
					cCondUnion += "SELECT  ARQ.CTI_FILIAL FILIAL, CHAR(3) 'CTX' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "                                                                                        								
				Else
					cCondUnion += "SELECT  ARQ.CTI_FILIAL FILIAL, 'CTX' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "
				EndIf
				cCondUnion += " ' ' CUSTO, ARQ.CTI_ITEM ITEM, ARQ.CTI_CLVL CLVL, ARQ.CTI_DATA DDATA, ARQ.CTI_LP LP, "
				cCondUnion += "SUM(ARQ.CTI_DEBITO) DEBITO, SUM(ARQ.CTI_CREDIT) CREDITO, " 
				cCondUnion += " ARQ.CTI_DTLP DTLP "				
				cCondUnion += "FROM "+RetSqlName('CTI')+ " ARQ "
				If lTodasFil
					cCondUnion += "WHERE "
				Else
					If Empty(aSelFil)
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL " + cQryFilCTI + " AND "
					Endif
				Endif
				cCondUnion += "ARQ.CTI_TPSALD='"+cTpSald+"' AND "
				cCondUnion += "ARQ.CTI_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
				cCondUnion += "ARQ.CTI_ITEM <> ' ' AND "
				cCondUnion += "ARQ.CTI_DATA >=  '"+DTOS(dMinData)+ "' AND "					
				cCondUnion += "D_E_L_E_T_ <> '*'"
				cCondUnion += "GROUP BY ARQ.CTI_FILIAL, ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_ITEM,ARQ.CTI_DATA,ARQ.CTI_DTLP,ARQ.CTI_LP "								
				If !Empty(dMinData)
					Ct360Del("CTX",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)												
				EndIf
			EndIf
			If lCusto .And. lItem
				cCondUnion += " UNION "
				If TCGetDb() == "POSTGRES"						                                                        				
					cCondUnion += "SELECT  ARQ.CTI_FILIAL FILIAL, CHAR(3) 'CTY' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "				
				Else
					cCondUnion += "SELECT  ARQ.CTI_FILIAL FILIAL, 'CTY' IDENT, ARQ.CTI_MOEDA MOEDA, ARQ.CTI_TPSALD TPSALD, "
				EndIf
				cCondUnion += " ARQ.CTI_CUSTO CUSTO, ARQ.CTI_ITEM ITEM, ARQ.CTI_CLVL CLVL, ARQ.CTI_DATA DDATA, ARQ.CTI_LP LP,"
				cCondUnion += "SUM(ARQ.CTI_DEBITO) DEBITO, SUM(ARQ.CTI_CREDIT) CREDITO, " 
				cCondUnion += " ARQ.CTI_DTLP DTLP "				
				cCondUnion += "FROM "+RetSqlName('CTI')+ " ARQ "
				If lTodasFil
					cCondUnion += "WHERE "
				Else
					If Empty(aSelFil)
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCondUnion += "WHERE " +"ARQ.CTI_FILIAL " + cQryFilCTI + " AND "
					Endif
				Endif
				cCondUnion += "ARQ.CTI_TPSALD='"+cTpSald+"' AND "
				cCondUnion += "ARQ.CTI_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
				cCondUnion += "ARQ.CTI_CUSTO <> ' ' AND "
				cCondUnion += "ARQ.CTI_ITEM <> ' ' AND "
				cCondUnion += "ARQ.CTI_DATA >=  '"+DTOS(dMinData)+ "' AND "					
				cCondUnion += "D_E_L_E_T_ <> '*'"
				cCondUnion += "GROUP BY ARQ.CTI_FILIAL, ARQ.CTI_MOEDA,ARQ.CTI_TPSALD,ARQ.CTI_CLVL,ARQ.CTI_ITEM,ARQ.CTI_CUSTO,ARQ.CTI_DATA,ARQ.CTI_DTLP,ARQ.CTI_LP "								
				If !Empty(dMinData)
					Ct360Del("CTY",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,,cProg,,,cFilX,aSelFil,lTodasFil)												
				EndIf			
			EndIf
		EndCase	
	
		cSldComp := "cSldComp"
		If TCGetDb() == "POSTGRES"						                                                                                                                                                						
			cQuery := "SELECT  ARQ."+cIniOrig+"FILIAL FILIAL, CHAR(3) '" + cDestino + "' IDENT , ARQ."+cIniOrig+"MOEDA MOEDA, ARQ."+cIniOrig+"TPSALD TPSALD, "
		Else
			cQuery := "SELECT  ARQ."+cIniOrig+"FILIAL FILIAL, '" + cDestino + "' IDENT , ARQ."+cIniOrig+"MOEDA MOEDA, ARQ."+cIniOrig+"TPSALD TPSALD, "
		EndIf
		cQuery += cSelect                       
		cQuery += "ARQ."+cIniOrig+"DATA DDATA, ARQ."+cIniOrig+"LP LP, "		
		cQuery += "SUM(ARQ."+cIniOrig+ "DEBITO) DEBITO, SUM(ARQ."+cIniOrig+ "CREDIT) CREDITO, "
		cQuery += "ARQ."+cIniOrig+"DTLP DTLP "		
		cQuery += "FROM "+RetSqlName(cOrigem)+ " ARQ "
		If lTodasFil
			cQuery += "WHERE "
		Else
			If Empty(aSelFil)
				cQuery += "WHERE " +"ARQ."+cIniOrig+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
			Else
				cQuery += "WHERE " +"ARQ."+cIniOrig+ "FILIAL " + GetRngFil( aSelFil, cOrigem, .T., @cTmpOriFil ) + " AND "
				aAdd(aTmpFil, cTmpOriFil)
			Endif
		Endif
		cQuery += "ARQ."+cIniOrig+"TPSALD='"+cTpSald+"' AND "
		cQuery += "ARQ."+cIniOrig+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
		cQuery += "ARQ."+cIniOrig+"DATA >=  '"+DTOS(dMinData)+ "' AND "
		cQuery += cCond
		cQuery += "D_E_L_E_T_ <> '*'"     
		cQuery += " GROUP BY "
		cQuery += cGroupBy
		cQuery += cCondUnion      
		cQuery += " ORDER BY "
		IF TCGetDb() == "INFORMIX"
			cQuery += "1,2,3,4,5,6,7,8,9"
		Else
			cQuery += "FILIAL, IDENT, MOEDA, TPSALD, CUSTO, ITEM, CLVL, DDATA, LP"
		Endif                                 
		cQuery := ChangeQuery(cQuery)   
			
		If ( Select ( "cSldComp" ) <> 0 )
			dbSelectArea ( "cSldComp" )
			dbCloseArea ()
		Endif
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cSldComp,.T.,.F.)
			
		aStru := (cOrigem)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'  
				Do Case
				Case Subs(aStru[ni,1],5,6) == "DEBITO"					
					TCSetField(cSldComp,"DEBITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				Case  Subs(aStru[ni,1],5,6) == "CREDIT"									
					TCSetField(cSldComp,"CREDITO", aStru[ni,2],aStru[ni,3],aStru[ni,4])								
				Case Subs(aStru[ni,1],5,4) == "DATA"
					TCSetField(cSldComp,"DDATA", aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Case Subs(aStru[ni,1],5,4) == "DTLP"
					TCSetField(cSldComp,"DTLP", aStru[ni,2],aStru[ni,3],aStru[ni,4])					
				EndCase
			EndIF
		Next ni          
	
	EndIf		
#ENDIF
		
Return		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360GrSld³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Varre o arquivo temporario para gravar os saldos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct360GrSld(nInicio,nFinal)       						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Numero da Moeda Inicial							  ³±±
±±³          ³ExpN2 = Numero da Moeda Final								  ³±±
±±³          ³ExpC1 = Tipo de Saldo        								  ³±±
±±³          ³ExpC2 = Codigo da Moeda Inicial							  ³±±
±±³          ³ExpC3 = Codigo da Moeda Final								  ³±±
±±³          ³ExpC4 = Filial Inicial         							  ³±±
±±³          ³ExpC5 = Filial Final         								  ³±±
±±³          ³ExpO1 = Objeto utilizado na regua de processamento.		  ³±±
±±³          ³ExpC6 = Arquivo que ira originar os saldos compostos.		  ³±±
±±³          ³ExpC7 = Arquivo que sera atualizado.                 		  ³±±
±±³          ³ExpD1 = Data Inicial a ser processada.    	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,cOrigem,cDestino,dMinData,dDataLP,cFilX,cRotina,aSelFil,lTodasFil)

Local cChaveAnt		:= ""
Local aSldAnt		:= {0,0,0,0,0,0,0,0}
Local nAntDeb		:= 0
Local nAntCrd		:= 0 
Local cChave		:= ""
Local nRecno		:= 0
Local cFilialAnt	:= ""
Local cCustoAnt		:= ""
Local cItemAnt		:= ""
Local cClVlAnt		:= ""
Local cTpSldAnt		:= ""
Local cMoedaAnt		:= ""
Local cIndOri		:= ""	
Local cArqTrb		:= ""
Local cChaveAtu		:= ""
Local cLpAnt		:= "" //Diferenciar a conta de apuracao da conta de receita/despesa.
Local lSaldoAnt		:= .F.//Define se ira gravar o saldo anterior(codebase). 
Local lFirstSLDZ	:= .T.//Indica se devera gravar saldo anterior do registro de apuracao (LP = "Z")
Local cIdent		:= ''

#IFDEF TOP
	Local cIdentAnt		:= ""         
	Local dDataAnt		:= ""	
#ENDIF

cOrigem		:= Iif(cOrigem == Nil,"",cOrigem)
cDestino	:= Iif(cDestino == Nil,"",cDestino)
dMinData	:= Iif(dMindata == Nil,CTOD("  /  /  "),dMinData)

DEFAULT cRotina := ""
DEFAULT aSelFil   := {}
DEFAULT lTodasFil := .F.

If oObj <> Nil
	oObj:SetRegua2(MAXPASSO)
Endif

#IFDEF TOP		               
	If TcSrvType() != "AS/400"
		//Percorre arquivo temporario para gravar os saldos 
		dbSelectArea("cSldComp")
		dbGotop()
		            
		While !Eof()    
			cIdent := AllTrim(cSldComp->IDENT)
			If cChaveAnt <> cSldComp->(FILIAL+IDENT+MOEDA+TPSALD+CUSTO+ITEM+CLVL) 		
				Do Case
				Case cIdent == 'CTU'          
					If !Empty(cSldComp->CUSTO)
						aSldAnt	:= SaldoCTU('CTT',cSldComp->CUSTO,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,cRotina,.F.) // SALDO ANTERIOR (DATA -1)						
					ElseIf !Empty(cSldComp->ITEM)                                                                           
						aSldAnt	:= SaldoCTU('CTD',cSldComp->ITEM,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,cRotina,.F.)						
					ElseIf !Empty(cSldComp->CLVL)
						aSldAnt	:= SaldoCTU('CTH',cSldComp->CLVL,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,cRotina,.F.)												
					EndIF										
				Case cIdent == 'CTV'
					aSldAnt		:= SldCmpEnt(cSldComp->CUSTO,cSldComp->ITEM,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,2,'CTT',cIdent,,,.F.,,cRotina)
				Case cIdent == 'CTW'
					aSldAnt		:= SldCmpEnt(cSldComp->CUSTO,cSldComp->CLVL,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,2,'CTT',cIdent,,,.F.,,cRotina)
				Case cIdent == 'CTX'                                          
					aSldAnt 	:= SldCmpEnt(cSldComp->CLVL,cSldComp->ITEM,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,2,'CTH',cIdent,,,.F.,,cRotina)
				Case cIdent == 'CTY'
					aSldAnt 	:= SldCmpEnt(cSldComp->CLVL,cSldComp->ITEM,(cSldComp->DDATA)-1,cSldComp->MOEDA,cTpSald,1,'CTH',cIdent,'CTT',cSldComp->CUSTO,.F.,,cRotina)
				EndCase
				nAntDeb	:= aSldAnt[4]
				nAntCrd	:= aSldAnt[5]
			Endif		 
		     
			cChave	:= ""
			Do Case
			Case cIdent == 'CTU'          
				If !Empty(cSldComp->CUSTO)
					cChave	:=	"CTT"+cSldComp->MOEDA+cTpSald+cSldComp->CUSTO+DTOS(cSldComp->DDATA)+cSldComp->LP
				ElseIf !Empty(cSldComp->ITEM)                                                                           
					cChave	:=	"CTD"+cSldComp->MOEDA+cTpSald+cSldComp->ITEM+DTOS(cSldComp->DDATA)+cSldComp->LP
				ElseIf !Empty(cSldComp->CLVL)
					cChave	:="CTH"+cSldComp->MOEDA+cTpSald+cSldComp->CLVL+DTOS(cSldComp->DDATA)+cSldComp->LP
				EndIF										
			Case cIdent == 'CTV'
				cChave	:=cSldComp->MOEDA+cTpSald+cSldComp->ITEM+cSldComp->CUSTO+DTOS(cSldComp->DDATA)+cSldComp->LP
			Case cIdent == 'CTW'
				cChave	:=cSldComp->MOEDA+cTpSald+cSldComp->CLVL+cSldComp->CUSTO+DTOS(cSldComp->DDATA)+cSldComp->LP
			Case cIdent == 'CTX'                                          
				cChave	:=cSldComp->MOEDA+cTpSald+cSldComp->ITEM+cSldComp->CLVL+DTOS(cSldComp->DDATA)+cSldComp->LP
			Case cIdent == 'CTY'
				cChave	:=cSldComp->MOEDA+cTpSald+cSldComp->CLVL+cSldComp->ITEM+cSldComp->CUSTO+DTOS(cSldComp->DDATA)+cSldComp->LP
			EndCase
							
			If !Empty(cChave)		         			
				Ct360Grava(@nAntDeb,@nAntCrd,cTpSald,cChave,@nRecno)	//Grava saldos 
			EndIf		

			cChaveAnt 	:= cSldComp->(FILIAL+IDENT+MOEDA+TPSALD+CUSTO+ITEM+CLVL) 
			cFilialAnt	:= cSldComp->FILIAL
			cCustoAnt	:= cSldComp->CUSTO
			cItemAnt	:= cSldComp->ITEM
			cClVlAnt	:= cSldComp->CLVL
			cIdentAnt	:= AllTrim(cSldComp->IDENT)
			cTpSldAnt	:= cSldComp->TPSALD
			cMoedaAnt	:= cSldComp->MOEDA
			dDataAnt	:= cSldComp->DDATA
			dbSelectArea("cSldComp")
			dbSkip()         

			//Quando mudar de chave, verificar se tem algum dia posterior a ser 
			//atualizado.
			If cChaveAnt <> cSldComp->(FILIAL+IDENT+MOEDA+TPSALD+CUSTO+ITEM+CLVL) 
				nAntDeb	:= 0
				nAntCrd := 0
				Do Case
				Case cIdentAnt   == 'CTU'	
					dbSelectArea("CTU")   
					dbGoto(nRecno)    
					dbSkip()
					If !Empty(cCustoAnt)
						GRVSLDCTU("CTT",cCustoAnt,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTU',,cCustoAnt,,,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt,'CTT')
						EndIf
					ElseIf !Empty(cItemAnt)
						GRVSLDCTU("CTD",cItemAnt,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)												
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTU',,,cItemAnt,,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt,'CTD')
						EndIf						
					ElseIf !Empty(cClVlAnt)                                                                                                                
						GRVSLDCTU("CTH",cClVlAnt,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)						
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTU',,,,cClVlAnt,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt,'CTH')
						EndIf												
					EndIf
					dbSelectArea("cSldComp")			
					Case cIdentAnt   == 'CTV'
						dbSelectArea("CTV")  
						dbGoto(nRecno)    
						dbSkip()						
						GRVSLDCTV(cItemAnt,cCustoAnt,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)						
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTV',,cCustoAnt,cItemAnt,,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt)
						EndIf																		
						dbSelectArea("cSldComp")				
					Case cIdentAnt   == 'CTW'	
						dbSelectArea("CTW")					
						dbGoto(nRecno)    
						dbSkip()						
						GRVSLDCTW(cClVlAnt,cCustoant,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)						
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTW',,cCustoAnt,,cClVlAnt,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt)
						EndIf																								
						dbSelectArea("cSldComp")				
					Case cIdentAnt	== 'CTX'
						dbSelectArea("CTX")					
						dbGoto(nRecno)    
						dbSkip()						
						GRVSLDCTX(cClVlAnt,cItemAnt,cMoedaAnt,cTpSald,nAntDeb,nAntCrd,.F.,cFilialAnt)						
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTX',,,cItemAnt,cClvlAnt,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt)
						EndIf																														
						dbSelectArea("cSldComp")				                                                            
					Case cIdentAnt == 'CTY'
						dbSelectArea("CTY")
						dbGoto(nRecno)
						dbSkip()
						GRVSLDCTY(cClVlAnt,cItemAnt,cCustoAnt,cMoedaAnt,cTpsald,nAntDeb,nAntCrd,.f.,cFilialAnt)
						//Atualiza os flags ref. lucros/perdas                              
						If !Empty(dDataLP) .And. cRotina <> 'CTBA215'
							Ct190FlgLP(cFilialAnt,'CTY',,cCustoAnt,cItemAnt,cClvlAnt,dDataAnt,cTpSldAnt,dDataLP,cMoedaAnt)
						EndIf																														
						dbSelectArea("cSldComp")				                                                            						
					EndCase
			EndIf                         		
			If oObj <> Nil
				oObj:IncRegua1(STR0006)//Atualizando saldos... 
			Endif
		End                      
	Else //Se for Code-Base ou AS/400
#ENDIF
	//Chave para criacao de indice temporario
	If cOrigem == 'CT3'
		cChaveAtu := "CT3_FILIAL+CT3_TPSALD+CT3_MOEDA+CT3_CUSTO+DTOS(CT3_DATA)"		
		cIndOri	  := "CT3_FILIAL+CT3_MOEDA+CT3_TPSALD+DTOS(CT3_DATA)+CT3_CUSTO+CT3_LP+CT3_CONTA"
	ElseIf cOrigem == 'CT4'
//		cIndOri	 	:= "CT4_FILIAL+CT4_MOEDA+CT4_TPSALD+DTOS(CT4_DATA)+CT4_ITEM+CT4_CUSTO+CT4_CONTA"			
		cIndOri	 	:= "CT4_FILIAL+CT4_MOEDA+CT4_TPSALD+DTOS(CT4_DATA)+CT4_ITEM+CT4_LP+CT4_CUSTO+CT4_CONTA"			
		Do Case
		Case cDestino == 'CTU'                                                
			cChaveAtu	:= "CT4_FILIAL+CT4_TPSALD+CT4_MOEDA+CT4_ITEM+DTOS(CT4_DATA)"			
		Case cDestino == 'CTV'                                         
			cChaveAtu	:= "CT4_FILIAL+CT4_TPSALD+CT4_MOEDA+CT4_ITEM+CT4_CUSTO+DTOS(CT4_DATA)"
		EndCase	
	ElseIf cOrigem == 'CTI'                                                
//		cIndOri	  	:= "CTI_FILIAL+CTI_MOEDA+CTI_TPSALD+DTOS(CTI_DATA)+CTI_CLVL+CTI_ITEM+CTI_CUSTO+CTI_CONTA"
		cIndOri	  	:= "CTI_FILIAL+CTI_MOEDA+CTI_TPSALD+DTOS(CTI_DATA)+CTI_CLVL+CTI_LP+CTI_ITEM+CTI_CUSTO+CTI_CONTA"
		Do Case
		Case cDestino == 'CTU'
			cChaveAtu	:= "CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+DTOS(CTI_DATA)"			
		Case cDestino == 'CTW'                                                                        
			cChaveAtu	:= "CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_CUSTO+DTOS(CTI_DATA)"	
		Case cDestino == 'CTX'
			cChaveAtu	:= "CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_ITEM+DTOS(CTI_DATA)"			
		Case cDestino == 'CTY'
			cChaveAtu	:= "CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_ITEM+CTI_CUSTO+DTOS(CTI_DATA)"
		EndCase		
	EndIf                        
	
	//Crio indice temporario
	cArqTrb := CriaTrab(NIL,.F.)
	IndRegua(cOrigem,cArqTrb,cIndOri,,,STR0007) //"Selecionando Registros..."
	nIndex:=RetIndex(cOrigem)
	dbSelectArea(cOrigem)
	#IFNDEF TOP
		dbSetIndex(cArqTrb+OrdBagExt())	
	#ENDIF
	dbSetOrder(nIndex+1)	     	
	If Empty(FwFilial())
		cFilX := xFilial()
	Endif
	MsSeek(cFilX+cMoedaIni+cTpSald+Dtos(dMinData),.T.)			
	
	//Procuro pela menor data	
	While !Eof() .And. &(cOrigem+"->"+cOrigem+"_FILIAL")= cFilX .And.;
			&(cOrigem+"->"+cOrigem+"_MOEDA") >= cMoedaIni .And. ;
			&(cOrigem+"->"+cOrigem+"_MOEDA") <= cMoedaFim
			
		If &(cOrigem+"->"+cOrigem+"_DATA") < dMinData
			dbSkip()
			Loop
		EndIf
	
		If &(cOrigem+"->"+cOrigem+"_TPSALD") <> cTpSald
			dbSkip()
			Loop
		EndIf		
					
		If cOrigem == 'CT3'
			cChave	:=	'CTT'+CT3->CT3_MOEDA+cTpSald+CT3->CT3_CUSTO+DTOS(CT3->CT3_DATA)+CT3->CT3_LP	
		ElseIf cOrigem == 'CT4'
			Do Case
			Case cDestino == 'CTU'                                                
				cChave	:='CTD'+CT4->CT4_MOEDA+cTpSald+CT4->CT4_ITEM+DTOS(CT4->CT4_DATA)+CT4->CT4_LP	
			Case cDestino == 'CTV'                                         
				If Empty(CT4->CT4_CUSTO)
					dbSkip()
					Loop
				Else
					cChave	:= CT4->CT4_MOEDA+cTpSald+CT4->CT4_ITEM+CT4->CT4_CUSTO+DTOS(CT4->CT4_DATA)+CT4->CT4_LP					
				EndIf
			EndCase	
		ElseIf cOrigem == 'CTI'
			Do Case
			Case cDestino == 'CTU'
				cChave	:='CTH'+CTI->CTI_MOEDA+cTpSald+CTI->CTI_CLVL+DTOS(CTI->CTI_DATA)+CTI->CTI_LP	
			Case cDestino == 'CTW'
				If Empty(CTI->CTI_CUSTO)
					dbSkip()
					Loop
				Else			                                                                        
					cChave	:=CTI->CTI_MOEDA+cTpSald+CTI->CTI_CLVL+CTI->CTI_CUSTO+DTOS(CTI->CTI_DATA)+CTI->CTI_LP	
				EndIf
			Case cDestino == 'CTX'
				If Empty(CTI->CTI_ITEM)
					dbSkip()
					Loop
				Else			
					cChave	:=CTI->CTI_MOEDA+cTpSald+CTI->CTI_ITEM+CTI->CTI_CLVL+DTOS(CTI->CTI_DATA)+CTI->CTI_LP	
				EndIf   
			Case cDestino == 'CTY'
				If Empty(CTI->CTI_ITEM) .Or. Empty(CTI->CTI_CUSTO)
					dbSkip()
					Loop
				Else
					cChave	:=CTI->CTI_MOEDA+cTpSald+CTI->CTI_CLVL+CTI->CTI_ITEM+CTI->CTI_CUSTO+DTOS(CTI->CTI_DATA)+CTI->CTI_LP	
				EndIf   
			EndCase		
		EndIf                

		If cChaveAnt <> (cOrigem)->&(cChaveAtu)
			dbSelectArea(cDestino)
			dbSetOrder(1)
//			MsSeek(xFilial()+cChave,.T.)
			MsSeek(cFilX+cChave,.T.)
			Do Case
			Case cDestino == 'CTU'          			
				If cOrigem == 'CT3'
					aSldAnt		:= SaldoCTU('CTT',CT3->CT3_CUSTO,CT3->CT3_DATA,CT3->CT3_MOEDA,cTpSald,cRotina,.F.)						
				ElseIf cOrigem == 'CT4'
					aSldAnt		:= SaldoCTU('CTD',CT4->CT4_ITEM,CT4->CT4_DATA,CT4->CT4_MOEDA,cTpSald,cRotina,.F.)						
				ElseIf cOrigem == 'CTI'
					aSldAnt		:= SaldoCTU('CTH',CTI->CTI_CLVL,CTI->CTI_DATA,CTI->CTI_MOEDA,cTpSald,cRotina,.F.)						
				EndIF										
			Case cDestino == 'CTV'
				aSldAnt			:= SldCmpEnt(CT4->CT4_CUSTO,CT4->CT4_ITEM,CT4->CT4_DATA,CT4->CT4_MOEDA,cTpSald,2,'CTT',cDestino,,,.F.,,cRotina)				
			Case cDestino == 'CTW'
				aSldAnt			:= SldCmpEnt(CTI->CTI_CUSTO,CTI->CTI_CLVL,CTI->CTI_DATA,CTI->CTI_MOEDA,cTpSald,2,'CTT',cDestino,,,.F.,,cRotina)				
			Case cDestino == 'CTX'                                          
				aSldAnt			:= SldCmpEnt(CTI->CTI_CLVL,CTI->CTI_ITEM,CTI->CTI_DATA,CTI->CTI_MOEDA,cTpSald,2,'CTH',cDestino,,,.F.,,cRotina)								
			Case cDestino == 'CTY'
				aSldAnt 		:= SldCmpEnt(CTI->CTI_CLVL,CTI->CTI_ITEM,CTI->CTI_DATA,CTI->CTI_MOEDA,cTpSald,1,'CTH',cDestino,'CTT',CTI->CTI_CUSTO,.F.,,cRotina)
			EndCase                                                         
			lSaldoAnt	:= .T.			
			nAntDeb	:= aSldAnt[4]
			nAntCrd	:= aSldAnt[5]          
			lFirstSLDZ	:= .T.
			dbSelectArea(cOrigem)
		Else                                                     
			//If cOrigem == "CT3"
			//	If &(cOrigem+"->"+cOrigem+"_LP") == 'Z'
			//		lSaldoAnt	:= .T.				                     
			//	EndIf				
			//Else                                                          
				If &(cOrigem+"->"+cOrigem+"_LP") == 'Z' .And. lFirstSLDZ .And. cLpAnt <> &(cOrigem+"->"+cOrigem+"_LP")				
					lSaldoAnt	:= .T.				                     
					lFirstSLDZ	:= .F.
				EndIf				
			//EndIf
		Endif		          		                                                                           
	
		dbSelectArea(cOrigem)		
		Ct360Grava(@nAntDeb,@nAntCrd,cTpSald,cChave,@nRecno,cOrigem,cDestino,lSaldoAnt,cFilX)	//Grava saldos 		   
		lSaldoAnt	:= .F.
		cFilialAnt	:=	&(cOrigem+"->"+cOrigem+"_FILIAL")		
		cCustoAnt	:=	&(cOrigem+"->"+cOrigem+"_CUSTO") 
		cTpSldAnt	:=	&(cOrigem+"->"+cOrigem+"_TPSALD")
		cMoedaAnt	:=	&(cOrigem+"->"+cOrigem+"_MOEDA")

		Do Case
		Case cOrigem == 'CT3'      			
			cChaveAnt := CT3_FILIAL+CT3_TPSALD+CT3_MOEDA+CT3_CUSTO+DTOS(CT3_DATA)
		Case cOrigem == 'CT4'      
			cItemAnt	:= CT4->CT4_ITEM
			If cDestino == 'CTU'
				cChaveAnt := CT4_FILIAL+CT4_TPSALD+CT4_MOEDA+CT4_ITEM+DTOS(CT4_DATA)
			ElseIf cDestino == 'CTV'
				cChaveAnt := CT4_FILIAL+CT4_TPSALD+CT4_MOEDA+CT4_ITEM+CT4_CUSTO+DTOS(CT4_DATA)						
			EndIF			
		Case cOrigem =='CTI'
			cItemAnt	:=	CTI->CTI_ITEM
			cClVlAnt	:=	CTI->CTI_CLVL
			If cDestino == 'CTU'
				cChaveAnt := CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+DTOS(CTI_DATA)
			ElseIf cDestino == 'CTW'
				cChaveAnt := CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_CUSTO+DTOS(CTI_DATA)	
			ElseIf cDestino == 'CTX'
				cChaveAnt := CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_ITEM+DTOS(CTI_DATA)
			ElseIf cDestino == 'CTY'
				cChaveAnt := CTI_FILIAL+CTI_TPSALD+CTI_MOEDA+CTI_CLVL+CTI_ITEM+CTI_CUSTO+DTOS(CTI_DATA)				
			EndIf			
		EndCase                
		//Atualizo flag de saldo composto no arquivo de saldos origem.
		dbSelectArea(cOrigem)
		Reclock(cOrigem,.F.)
		&(cOrigem+"->"+cOrigem+"_SLCOMP")		:= "S"			
		MsUnlock()		
		cLpAnt		:= &(cDestino+"->"+cDestino+"_LP")
		dbSkip()                                       
		
		If oObj <> Nil
			oObj:IncRegua1(STR0006)//Atualizando saldos... 
		Endif
   	End
   	//Apaga indice temporario
   	Ferase(cArqTrb + OrdBagExt()) 
#IFDEF TOP
	EndIf   	
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360Grava³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os saldos .							                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct360Grava(nAntDeb,nAntCrd)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Saldo Anterior debito							  ³±±
±±³          ³ ExpN2 = Saldo Anterior credito                             ³±±
±±³          ³ ExpC1 = Tipo de Saldo                                      ³±±
±±³          ³ ExpC2 = Chave a ser procuarada no arquivo.                 ³±±
±±³          ³ ExpN3 = Numero do Registrodito                             ³±±
±±³          ³ ExpC3 = Arquivo que ira originar os saldos compostos.	  ³±±
±±³          ³ ExpC4 = Arquivo que sera atualizado.                 	  ³±±
±±³          ³ ExpL1 = Define se ira gravar o saldo anterior.       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Grava(nAntDeb,nAntCrd,cTpSald,cChave,nRecno,cOrigem,cDestino,lSaldoAnt,cFilX)

Local aSaveArea	:= GetArea()     
Local lAchou	:= .F.

#IFDEF TOP
	Local cArquivo	:= ""
#ENDIF
	
cOrigem 	:= Iif(cOrigem == Nil,"",cOrigem)
cDestino 	:= Iif(cDestino == Nil,"",cDestino)
lSaldoAnt	:= Iif(lSaldoAnt == Nil,.F.,lSaldoAnt)//Usado somente para CodeBase
cFilX		:= Iif(cFilX == Nil,cFilAnt,cFilX)


#IFDEF TOP 
	If TcSrvType() != "AS/400"
		cArquivo 		:= AllTrim(cSldComp->IDENT)			
		dbSelectArea(cArquivo)//Seleciono o arquivo de saldos a ser atualizado
		dbSetOrder(1)
		If Right(cChave,1) <> "Z"
			cChave	:= Left(cChave,Len(cChave)-1)
			lAchou := MsSeek(cSldComp->FILIAL+cChave)
			If &(cArquivo+"->"+cArquivo+"_LP")	== "Z"
				lAchou := .F.
			EndIf
		Else
			lAchou := MsSeek(cSldComp->FILIAL+cChave)		
		EndIf

		
		If !lAchou
			Reclock(cArquivo,.T.)
			&(cArquivo+"->"+cArquivo+"_FILIAL")		:= cSldComp->FILIAL
			&(cArquivo+"->"+cArquivo+"_MOEDA")			:= cSldComp->MOEDA
			&(cArquivo+"->"+cArquivo+"_TPSALD")		:= cTpSald
			&(cArquivo+"->"+cArquivo+"_DATA")			:= cSldComp->DDATA
			&(cArquivo+"->"+cArquivo+"_STATUS")		:= '1'
			&(cArquivo+"->"+cArquivo+"_LP")			:= cSldComp->LP
			&(cArquivo+"->"+cArquivo+"_DTLP")			:= cSldComp->DTLP
			Do Case
			Case cArquivo == 'CTU'	//Se for Saldo so por Entidade
				If !Empty(cSldComp->CUSTO)      //Se for Saldo por C.Custo
					CTU->CTU_IDENT 		:= 'CTT'
					CTU->CTU_CODIGO 	:= cSldComp->CUSTO				
				ElseIf !Empty(cSldComp->ITEM)	//Se for Saldo por Item
					CTU->CTU_IDENT 		:= 'CTD'
					CTU->CTU_CODIGO 	:= cSldComp->ITEM
				ElseIf !Empty(cSldComp->CLVL)	//Se for Saldo por Cl. Valor
					CTU->CTU_IDENT 		:= 'CTH'
					CTU->CTU_CODIGO 	:= cSldComp->CLVL
				EndIf
			Case cArquivo == 'CTV'
				CTV->CTV_ITEM	:= cSldComp->ITEM
				CTV->CTV_CUSTO	:= cSldComp->CUSTO			
			Case cArquivo == 'CTW'
				CTW->CTW_CLVL	:= cSldComp->CLVL
				CTW->CTW_CUSTO	:= cSldComp->CUSTO		
			Case cArquivo == 'CTX'         
				CTX->CTX_CLVL	:= cSldComp->CLVL
				CTX->CTX_ITEM	:= cSldComp->ITEM		
			Case cArquivo == 'CTY'
				CTY->CTY_CLVL	:= cSldComp->CLVL
				CTY->CTY_ITEM	:= cSldComp->ITEM		
				CTY->CTY_CUSTO	:= cSldComp->CUSTO		
			EndCase
			&(cArquivo+"->"+cArquivo+"_ANTDEB")		:= nAntDeb
			&(cArquivo+"->"+cArquivo+"_ANTCRD")		:= nAntCrd			
		Else
			Reclock(cArquivo,.F.)
		EndIf
		&(cArquivo+"->"+cArquivo+"_DEBITO")		+= cSldComp->DEBITO
		&(cArquivo+"->"+cArquivo+"_CREDIT")		+= cSldComp->CREDITO
		&(cArquivo+"->"+cArquivo+"_ATUDEB")		:= &(cArquivo+"->"+cArquivo+"_ANTDEB")+&(cArquivo+"->"+cArquivo+"_DEBITO")
		&(cArquivo+"->"+cArquivo+"_ATUCRD")		:= &(cArquivo+"->"+cArquivo+"_ANTCRD")+&(cArquivo+"->"+cArquivo+"_CREDIT")
		&(cArquivo+"->"+cArquivo+"_SLCOMP")		:= "S"
		&(cArquivo+"->"+cArquivo+"_LP")			:= cSldComp->LP
		&(cArquivo+"->"+cArquivo+"_DTLP")			:= cSldComp->DTLP		
		MsUnlock()
		nAntDeb	:= &(cArquivo+"->"+cArquivo+"_ATUDEB")
		nAntCrd	:= &(cArquivo+"->"+cArquivo+"_ATUCRD")

		nRecno	:= &(cArquivo+"->"+"(Recno())")
	Else //Se for AS/400 ou CodeBase		
#ENDIF
	
	dbSelectArea(cDestino)//Seleciono o arquivo de saldos a ser atualizado
	dbSetOrder(1)
	If Empty(FwFilial())
		cFilX := xFilial()
	Endif
	If Right(cChave,1) <> "Z"
		cChave	:= Left(cChave,Len(cChave)-1)
		lAchou := MsSeek(cFilX+cChave)
		If &(cDestino+"->"+cDestino+"_LP") == "Z"
			lAchou	:= .F.
		EndIf
	Else
		lAchou := MsSeek(cFilX+cChave)	
	EndIf
	
	If !lAchou
		Reclock(cDestino,.T.)
		&(cDestino+"->"+cDestino+"_FILIAL")		:= cFilX
		&(cDestino+"->"+cDestino+"_MOEDA")		:= &(cOrigem+"->"+cOrigem+"_MOEDA")
		&(cDestino+"->"+cDestino+"_TPSALD")		:= cTpSald
		&(cDestino+"->"+cDestino+"_DATA")		:= &(cOrigem+"->"+cOrigem+"_DATA")
		&(cDestino+"->"+cDestino+"_STATUS")		:= '1'
		Do Case
		Case cDestino == 'CTU'	//Se for Saldo so por Entidade
			If cOrigem == 'CT3'     //Se for Saldo por C.Custo
				CTU->CTU_IDENT 		:= 'CTT'
				CTU->CTU_CODIGO 	:= CT3->CT3_CUSTO				
			ElseIf cOrigem == 'CT4'	//Se for Saldo por Item
				CTU->CTU_IDENT 		:= 'CTD'
				CTU->CTU_CODIGO 	:= CT4->CT4_ITEM
			ElseIf cOrigem == 'CTI'	//Se for Saldo por Cl. Valor
				CTU->CTU_IDENT 		:= 'CTH'
				CTU->CTU_CODIGO 	:= CTI->CTI_CLVL
			EndIf
		Case cDestino == 'CTV'
			CTV->CTV_ITEM	:= CT4->CT4_ITEM
			CTV->CTV_CUSTO	:= CT4->CT4_CUSTO			
		Case cDestino == 'CTW'
			CTW->CTW_CLVL	:= CTI->CTI_CLVL
			CTW->CTW_CUSTO	:= CTI->CTI_CUSTO		
		Case cDestino == 'CTX'         
			CTX->CTX_CLVL	:= CTI->CTI_CLVL
			CTX->CTX_ITEM	:= CTI->CTI_ITEM		
		Case cDestino == 'CTY'
			CTY->CTY_CLVL	:= CTI->CTI_CLVL
			CTY->CTY_ITEM	:= CTI->CTI_ITEM		
			CTY->CTY_CUSTO	:= CTI->CTI_CUSTO				
		EndCase
		&(cDestino+"->"+cDestino+"_ANTDEB")	:= nAntDeb
		&(cDestino+"->"+cDestino+"_ANTCRD")	:= nAntCrd
	Else
		Reclock(cDestino,.F.)
	EndIf

	&(cDestino+"->"+cDestino+"_DEBITO")		+= &(cOrigem+"->"+cOrigem+"_DEBITO")
	&(cDestino+"->"+cDestino+"_CREDIT")		+= &(cOrigem+"->"+cOrigem+"_CREDIT")
	&(cDestino+"->"+cDestino+"_SLCOMP")		:= "S"	
	&(cDestino+"->"+cDestino+"_LP")			:= &(cOrigem+"->"+cOrigem+"_LP")
	&(cDestino+"->"+cDestino+"_DTLP")			:= &(cOrigem+"->"+cOrigem+"_DTLP")	
	If lSaldoAnt//Se grava o saldo anterior. 
		&(cDestino+"->"+cDestino+"_ATUDEB")	:= nAntDeb+&(cDestino+"->"+cDestino+"_DEBITO")
		&(cDestino+"->"+cDestino+"_ATUCRD")	:= nAntCrd+&(cDestino+"->"+cDestino+"_CREDIT")
	Else
		&(cDestino+"->"+cDestino+"_ATUDEB")	:= &(cDestino+"->"+cDestino+"_ATUDEB")+&(cOrigem+"->"+cOrigem+"_DEBITO")
		&(cDestino+"->"+cDestino+"_ATUCRD")	:= &(cDestino+"->"+cDestino+"_ATUCRD")+&(cOrigem+"->"+cOrigem+"_CREDIT")	
	EndIf
	MsUnlock()
	nAntDeb	:= &(cDestino+"->"+cDestino+"_ATUDEB")
	nAntCrd	:= &(cDestino+"->"+cDestino+"_ATUCRD")

	nRecno	:= &(cDestino+"->"+"(Recno())")
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360Flag  ³ Autor ³ Simone Mie Sato       ³ Data ³ 01.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza os flags dos arquivos de saldos basicos.			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct360Flag()                  		  						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Arquivo a ser atualizado.						  	   ³±±
±±³          ³ExpD1 = Data Inicial a ser processada.    	               ³±±
±±³          ³ExpC2 = Codigo da Moeda Inicial							   ³±±
±±³          ³ExpC3 = Codigo da Moeda Final								   ³±±
±±³          ³ExpC4 = Tipo de Saldo        								   ³±±
±±³          ³ExpL1 = Define se eh moeda especifica.					   ³±±
±±³          ³ExpC5 = Filial Inicial         							   ³±±
±±³          ³ExpC6 = Filial Final         								   ³±±
±±³          ³ExpO1 = Objeto utilizado na regua de processamento.		   ³±±
±±³          ³ExpN1 = Menor registros a ser atualizado.          	       ³±±
±±³          ³ExpN2 = Maior registro a ser atualizado.            	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Flag(cAlias,cDestino,dMinData,cMoedaIni,cMoedaFim,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj,aSelFil,lTodasFil)

Local cQuery		:= ""              
Local cChave		:= ""
Local cInicial		:= cAlias + "_"
Local cFlagRegs		:= ""
Local nMin			:= 0
Local nMax			:= 0
Local cIniOrig		:= ""
Local cTmpFil1
Local cTmpFil2

DEFAULT cDestino	:= ""
DEFAULT aSelFil	    := {}
DEFAULT lTodasFil   := .F.

cIniOrig := cAlias + "_" 

Do Case		         
Case cAlias == 'CT3'
	cCond	:=  "ARQ.CT3_CUSTO <> ' ' AND "
Case cAlias == 'CT4'
	If cDestino == 'CTV'
		cCond	:= "ARQ.CT4_CUSTO <> ' ' AND ARQ.CT4_ITEM <> ' ' AND "
	Else //Se cDestino estiver em bco ou for CTU
		cCond	:= "ARQ.CT4_ITEM <> ' ' AND "
	EndIf
Case cAlias =='CTI'                    
	If cDestino == 'CTW'
		cCond	:= "ARQ.CTI_CLVL <> ' ' AND ARQ.CTI_CUSTO <> ' ' AND "			
	ElseIf cDestino == 'CTX'
		cCond	:= "ARQ.CTI_CLVL <> ' ' AND ARQ.CTI_ITEM <> ' ' AND "			
	ElseIf cDestino == 'CTY'
		cCond		:= " ARQ. CTI_CLVL <> ' ' AND ARQ.CTI_ITEM <> ' ' AND ARQ.CTI_CUSTO <> ' ' AND "
	Else //Se cDestino estiver em bco ou for CTU
		cCond	:= "ARQ.CTI_CLVL <> ' ' AND "
	EndIf
EndCase	

//Query para guardar o menor e o maior registro, para posterior atualizacao do 
//flag de saldos compostos nos arquivos de saldos basicos. 
cFlagRegs	:= "cFlagRegs"
	
cQuery := "SELECT  R_E_C_N_O_ RECNO "
cQuery += "FROM "+RetSqlName(cAlias)+ " ARQ "
If lTodasFil
	cQuery += "WHERE "
Else
	If Empty(aSelFil)
		cQuery += "WHERE " +"ARQ."+cIniOrig+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
	Else
		cQuery += "WHERE " +"ARQ."+cIniOrig+ "FILIAL " + GetRngFil( aSelFil, cAlias, .T., @cTmpFil1 ) + " AND "
	Endif
Endif
cQuery += "ARQ."+cIniOrig+"TPSALD='"+cTpSald+"' AND "
cQuery += "ARQ."+cIniOrig+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
cQuery += "ARQ."+cIniOrig+"DATA >=  '"+DTOS(dMinData)+ "' AND "
cQuery += cCond
cQuery += "D_E_L_E_T_ <> '*' "     
cQuery += " ORDER BY R_E_C_N_O_ "
cQuery := ChangeQuery(cQuery)   
	
If ( Select ( "cFlagRegs" ) <> 0 )
	dbSelectArea ( "cFlagRegs" )
	dbCloseArea ()
Endif
			
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cFlagRegs,.T.,.F.)
		

cQuery := "UPDATE "
cQuery += RetSqlName(cAlias)+" "	
cQuery += "SET "
cQuery += cInicial + "SLCOMP = 'S' "
If lTodasFil
	cQuery += " WHERE "
Else
	If Empty(aSelFil)
		cQuery += " WHERE "+cInicial+"FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
	Else
		cQuery += " WHERE "+cInicial+"FILIAL " + GetRngFil( aSelFil, cAlias, .T., @cTmpFil2 ) + " AND "
	Endif
Endif
cQuery += cInicial+"MOEDA BETWEEN '" +cMoedaIni+"' AND '"+cMoedaFim+"' AND "
cQuery += cInicial+"DATA >= '"+DTOS(dMinData)+"' AND "
cQuery += cInicial +"TPSALD='"+cTpSald+"' AND "
cQuery += "D_E_L_E_T_<>'*' AND  "

If oObj <> Nil
	oObj:SetRegua2(Int(nMax/1024)+1)
Endif

While cFlagRegs->(!EOF())
		
	nMin := (cFlagRegs)->RECNO
				
	nCountReg := 0
				
	While cFlagRegs->(!EOF()) .and. nCountReg <= 4096
				
		nMax := (cFlagRegs)->RECNO
		nCountReg++
		cFlagRegs->(DbSkip())
	End
	
	cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
	TcSqlExec(cQuery+cChave)
	
	If oObj <> Nil
		oObj:IncRegua2(STR0004)//Atualizando flags de lancamentos... 
	Endif
End

CtbTmpErase(cTmpFil1)
CtbTmpErase(cTmpFil2)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct360SlCmp³ Autor ³ Simone Mie Sato       ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualizacao ref. os saldos compostos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CTBA360/CTBA190/Relatorios.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Numero da Moeda Inicial							  ³±±
±±³          ³ExpN2 = Numero da Moeda Final								  ³±±
±±³          ³ExpL1 = Define se utiliza classe de valor 	              ³±±
±±³          ³ExpL2 = Define se utiliza item                              ³±±
±±³          ³ExpL3 = Define se utiliza centro de custo                   ³±±
±±³          ³ExpC1 = Tipo de Saldo        								  ³±±
±±³          ³ExpL4 = Define se utiliza moeda especifica                  ³±±
±±³          ³ExpC2 = Filial Inicial         							  ³±±
±±³          ³ExpC3 = Filial Final         								  ³±±
±±³          ³ExpO1 = Objeto utilizado na regua de processamento.		  ³±±
±±³          ³ExpL5 = Define se foi chamado pelo relatorio.	   		      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360SlCmp(nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj,dDataLP,cFilX,dDataIni,cRotina)

Local aSaveArea	:= GetArea()
Local cMoedaIni		:= Strzero(nInicio,2)
Local cMoedaFim		:= StrZero(nFinal,2)                           
Local dMinData	                       
Local cProg	:= FunName()
dDataLP	:= Iif(dDataLP == Nil,CTOD("  /  /  "),dDataLP)
DEFAULT dDataIni := CTOD("  /  /  ")
DEFAULT cRotina		:= ""

#IFDEF TOP 
	If TcSrvType() != "AS/400"					
	
		//Refaz Saldos por Centro de Custo                                                      
		If lCusto	                     
			dMinData := CTOD("  /  /  ")
			//Verifica qual a data inicial (menor data) a ser processada                                        
			Ct360Data("CT3","CTU",@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
			If !Empty(dMinData)
				Ct360Query("CT3","CTU",cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,lCusto,lItem,lClVl,dMinData,oObj,cProg,cFilX)	
				Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,,,,dDataLP,cFilX,cRotina)						
				Ct360Flag("CT3","CTU",dMinData,cMoedaIni,cMoedaFim,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj)
			EndIf
		EndIf

		//Refaz Saldos por Item                                                                        
		If lItem
			dMinData := CTOD("  /  /  ")
			//Verifica qual a data inicial (menor data) a ser processada
			Ct360Data("CT4",,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
			If !Empty(dMinData)
				Ct360Query("CT4",,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,lCusto,lItem,lClVl,dMinData,oObj,cProg,cFilX)	
				Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,,,,dDataLP,cFilX,cRotina)						
				Ct360Flag("CT4",,dMinData,cMoedaIni,cMoedaFim,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj)
			EndIf                  
		Endif
		
   		//Refaz Saldos por Cl.Valor
		If lClVl                                                        
			//Verifica qual a data inicial (menor data) a ser processada)
			dMinData := CTOD("  /  /  ")
			Ct360Data("CTI",,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
			If !Empty(dMinData)
				Ct360Query("CTI",,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,lCusto,lItem,lClVl,dMinData,oObj,cProg,cFilX)	
				Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,,,,dDataLP,cFilX,cRotina)						
				Ct360Flag("CTI",,dMinData,cMoedaIni,cMoedaFim,cTpSald,lMoedaEsp,cFilDe,cFilAte,oObj)
			EndIF                                               
		EndIf
	Else //Se for AS/400 ou CodeBase
#ENDIF
	//Refaz Saldos por Centro de Custo                                                      
	If lCusto	                                                    
		dMinData := CTOD("  /  /  ")
		//Verifica qual a data inicial (menor data) a ser processada
		Ct360Data("CT3","CTU",@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
		//Zera os registros a serem atualizados
		If !Empty(dMinData)
			Ct360Del("CTU","CTT",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,3,cProg,,,cFilX)			
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CT3","CTU",dMinData,dDataLP,cFilX,cRotina)						
			Ct360Fim("CTU","CTT",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)
		EndIf                        
	EndIf
	
	//Refaz Saldos por Item                                                                        
	If lItem
		dMinData := CTOD("  /  /  ")
		//Verifica qual a data inicial (menor data) a ser processada
		Ct360Data("CT4",,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
		//Zera os registros a serem atualizados
		If !Empty(dMinData)
			Ct360Del("CTU","CTD",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,3,cProg,,,cFilX)			
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CT4","CTU",dMinData,dDataLP,cFilX,cRotina)								
			Ct360Fim("CTU","CTD",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)			
			Ct360Del("CTV",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,5,cProg,,,cFilX)			
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CT4","CTV",dMinData,dDataLP,cFilX,cRotina)										
			Ct360Fim("CTV",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)			
		EndIf
	EndIf                  
	
   	//Refaz Saldos por Cl.Valor
	If lClVl                                                        
		dMinData := CTOD("  /  /  ")
		//Verifica qual a data inicial (menor data) a ser processada)
		Ct360Data("CTI",,@dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,cMoedaIni,cMoedaFim,oObj,cProg,,,,,,,,cFilX,dDataIni)							
		//Zera os registros a serem atualizados			
		If !Empty(dMinData)
			Ct360Del("CTU","CTH",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,3,cProg,,,cFilX)			
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CTI","CTU",dMinData,dDataLP,cFilX,cRotina)											
			Ct360Fim("CTU","CTH",cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)			
			Ct360Del("CTW",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,5,cProg,,,cFilX)			
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CTI","CTW",dMinData,dDataLP,cFilX,cRotina)								
			Ct360Fim("CTW",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)						
			Ct360Del("CTX",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,5,cProg,,,cFilX)								
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CTI","CTX",dMinData,dDataLP,cFilX,cRotina)											
			Ct360Fim("CTX",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)			
			Ct360Del("CTY",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,5,cProg,,,cFilX)								
			Ct360GrSld(nInicio,nFinal,cTpSald,cMoedaIni,cMoedaFim,cFilDe,cFilAte,oObj,"CTI","CTY",dMinData,dDataLP,cFilX,cRotina)											
			Ct360Fim("CTY",,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,2,cFilX)						
		EndIf			
	EndIf	
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)
Return
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct360Del  ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apaga os registros a serem a serem atualizados.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CTBA360/CTBA190/Relatorios.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Arquivo a ser atualizado.							  ³±±
±±³          ³ExpC2 = Identificador            							  ³±±
±±³          ³ExpC3 = Filial Inicial           							  ³±±
±±³          ³ExpC4 = Filial Final             							  ³±±
±±³          ³ExpC5 = Moeda Inicial            							  ³±±
±±³          ³ExpC6 = Moeda Final              							  ³±±
±±³          ³ExpC7 = Tipo de Saldo            							  ³±±
±±³          ³ExpD1 = Data Inicial             							  ³±±
±±³          ³ExpO1 = Objeto a ser utilizado na Regua de Processamento	  ³±±
±±³          ³ExpN1 = Numero do Indice         							  ³±±
±±³          ³dLimite   = Data Limite para atualizacao					  ³±±
±±³          ³aRangeEnt = Range inicial e final das entidades			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Del(	cDestino,cIdent,cFilDe,cFilAte,cMoedaIni,cMoedaFim,cTpSald,;
					dMinData,oObj,nOrder,cProg,dLimite,aRangeEnt,cFilX,aSelFil,lTodasFil)

Local lDelFisico:=	GetNewPar('MV_CTB360D',.T.)
Local cIniDest  := cDestino + "_" 
Local cChave	:= ""       
Local nX
Local cTmp1DstFil
Local cTmp2DstFil

#IFDEF TOP
	Local cCustoIni, cCustoFim, cItemIni, cItemFim, cClVlIni, cClVlFim
	Local cCondCTU	:= ""         	
	Local cCondFlg	:= ""	
	Local cRecno	:= ""	
	Local cQuery	:= ""		
	Local nMinRecno	:= 0
	Local nMaxRecno	:= 0 
	Local nCont
#ENDIF

Default aSelFil	    := {}
Default lTodasFil   := .F.
cIdent	:= Iif(cIdent == Nil, "",cIdent)  

#IFDEF TOP           
	If TcSrvType() != "AS/400" .And. lDelFisico
		cIniDest := cDestino + "_"
		If cDestino == 'CTU'
			cCondCTU := "ARQ.CTU_IDENT = '" + cIdent + "' AND "
		EndIf		 

		//Verifica o flag de Saldos Compostos se nao for chamado pelo Reprocessamento
		//Sefor chamado pelo reprocessamento, apaga todos os registros que 
		//atendam a condicao solicitada independente do campo _SLCOMP
//		If cProg <> 'CTBA190'
		/*If !(cProg $ 'CTBA190/CTBA210/CTBA215')
			cCondFlg	:= "ARQ."+cIniDest+"SLCOMP<> 'S' AND "		
        EndIf*/
        
        If aRangeEnt <> Nil
        	cCustoIni := aRangeEnt[1]
        	cCustoFim := aRangeEnt[2]
        	cItemIni  := aRangeEnt[3]
        	cItemFim  := aRangeEnt[4]
        	cClVlIni  := aRangeEnt[5]
        	cClVlFim  := aRangeEnt[6]
        Endif

		//Verifico o menor registro e maior registro da tabela a ser atualizada		
		cRecno := "cRecno"  						
		cQuery := "SELECT MIN(R_E_C_N_O_) MINRECNO,"
		cQuery += "MAX(R_E_C_N_O_) MAXRECNO "
		cQuery += "FROM "+RetSqlName(cDestino)+ " ARQ "
		If lTodasFil
			cQuery += "WHERE "
		Else
			If Empty(aSelFil)
				cQuery += "WHERE " +"ARQ."+cIniDest+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
			Else
				cQuery += "WHERE " +"ARQ."+cIniDest+ "FILIAL " + GetRngFil( aSelFil, cDestino, .T., @cTmp1DstFil ) + " AND "
			Endif
		Endif
		cQuery += cCondCTU
		cQuery += cCondFlg
		cQuery += "ARQ."+cIniDest+"TPSALD='"+cTpSald+"' AND "
		cQuery += "ARQ."+cIniDest+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
		cQuery += "ARQ."+cIniDest+"DATA >= '"+DTOS(dMinData)+"' AND "
		If dLimite <> Nil
			cQuery += "ARQ."+cIniDest+"DATA <= '"+DTOS(dLimite)+"' AND "
		Endif

		If cDestino = "CTV"		
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTV_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTV_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTV_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTV_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTW"	
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTW_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTW_CLVL <= '" + cClVlFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTW_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTW_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTX"	
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTX_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTX_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTX_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTX_CLVL <= '" + cClVlFim + "' AND "
			Endif             
		ElseIf cDestino == "CTY"
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTY_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTY_CUSTO <= '" + cCustoFim + "' AND "			
			EndIf
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTY_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTY_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTY_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTY_CLVL <= '" + cClVlFim + "' AND "
			Endif             			
		Endif
		
		cQuery += "D_E_L_E_T_ <> '*'"
		cQuery := ChangeQuery(cQuery)
		
		If ( Select ( "cRecno" ) <> 0 )
			dbSelectArea ( "cRecno" )
			dbCloseArea ()
		Endif
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cRecno,.T.,.F.)
		
		nMaxRecno := (cRecno)->MAXRECNO
		nMinRecno := (cRecno)->MINRECNO

		If cDestino == 'CTU'
			cCondCTU := "CTU_IDENT = '" + cIdent + "' AND "
		EndIf	

		//Verifica o flag de Saldos Compostos se nao for chamado pelo Reprocessamento
		//Sefor chamado pelo reprocessamento, apaga todos os registros que 
		//atendam a condicao solicitada independente do campo _SLCOMP
//		If cProg <> 'CTBA190'
/*		If !(cProg $ 'CTBA190/CTBA210/CTBA215')
			cCondFlg	:= cIniDest+"SLCOMP<> 'S' AND "				   
        EndIf*/
		
		cQuery := "DELETE FROM "
		cQuery += RetSqlName(cDestino) + "  "
		If lTodasFil
			cQuery += "WHERE "
		Else
			If Empty(aSelFil)
				cQuery += "WHERE " +cIniDest+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
			Else
				cQuery += "WHERE " +cIniDest+ "FILIAL " + GetRngFil( aSelFil, cDestino, .T., @cTmp2DstFil ) + " AND "
			Endif
		Endif
		cQuery += cCondCTU     
		cQuery += cCondFlg
		cQuery += cIniDest+"TPSALD='"+cTpSald+"' AND "     
		cQuery += cIniDest+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "		
		cQuery += cIniDest+"DATA >='"+DTOS(dMinData)+"' AND "
		If dLimite <> Nil
			cQuery += cIniDest+"DATA <= '"+DTOS(dLimite)+"' AND "
		Endif

		If cDestino = "CTV"		
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " CTV_ITEM >= '" + cItemIni + "' AND "
				cQuery += " CTV_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " CTV_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " CTV_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTW"	
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " CTW_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " CTW_CLVL <= '" + cClVlFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " CTW_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " CTW_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTX"	
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " CTX_ITEM >= '" + cItemIni + "' AND "
				cQuery += " CTX_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " CTX_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " CTX_CLVL <= '" + cClVlFim + "' AND "
			Endif             
		ElseIf cDestino = "CTY"
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " CTY_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " CTY_CUSTO <= '" + cCustoFim + "' AND "
			Endif		
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " CTY_ITEM >= '" + cItemIni + "' AND "
				cQuery += " CTY_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " CTY_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " CTY_CLVL <= '" + cClVlFim + "' AND "
			Endif             		
		Endif			

		If oObj <> Nil
			oObj:SetRegua2(Int(nMaxRecno/1024)+1)
		Endif
		
		For nCont := nMinRecno To nMaxRecno STEP 1024
			cChave := "R_E_C_N_O_>="+Str(nCont,10,0)+" AND R_E_C_N_O_<="+Str(nCont+1023,10,0)+""
			TcSqlExec(cQuery+cChave)
			If oObj <> Nil
				oObj:IncRegua2(STR0008)//Apagando registros a serem atualizados... 
			Endif
		Next nCont                                                  
		
		If ( Select ( "cRecno" ) <> 0 )
			dbSelectArea ( "cRecno" )
			dbCloseArea ()
		Endif		
	Else	//Se for AS/400 ou CodeBase
#ENDIF
	If oObj <> Nil
		oObj:SetRegua2(MAXPASSO)
	Endif
	cIniDest := cDestino + "->" + cDestino + "_"
	If cDestino == 'CTU'
		cChave		:= cIdent+cTpSald+cMoedaIni+Dtos(dMinData)
	Else
		cChave	:= cTpSald+cMoedaIni+Dtos(dMinData)
	EndIf                  
	
	dbSelectArea(cDestino)
	dbSetOrder(nOrder)
	If Empty(FWFilial())
		cFilX := xFilial()
	Endif
	If Empty(aSelFil)
		aSelFil := {cFilX}
	Endif
	For nX:=1 to Len(aSelFil)
		MsSeek(aSelFil[nX]+cChave,.T.)
		While !Eof() .And. &(cIniDest+"FILIAL") == aSelFil[nX]
		If cDestino == 'CTU'
			If cIdent <> &(cIniDest+"IDENT")
				dbSkip()
				Loop
			EndIf			
		EndIf
			
		If &(cIniDest+"MOEDA") < cMoedaIni .Or. ;
			&(cIniDest+"MOEDA") > cMoedaFim
			dbSkip()
			Loop
		EndIf
		
		If &(cIniDest+"DATA") < dMinData
			dbSkip()
			Loop
		EndIf
		
		If cTpSald <> '4'						// Tipo do Saldo
			If &(cIniDest+"TPSALD") != cTpSald
				dbSkip()
				Loop
			EndIf
		EndIf
/*		
		RecLock(cDestino)
		&(cIniDest+"ANTDEB")	:= 0
		&(cIniDest+"ANTCRD")	:= 0
		&(cIniDest+"ATUDEB")	:= 0
		&(cIniDest+"ATUCRD")	:= 0
		&(cIniDest+"DEBITO")	:= 0
		&(cIniDest+"CREDIT")	:= 0
		MsUnlock()
*/
		Reclock(cDestino)
		dbDelete()
		MsunLock()		
		dbSkip()
		If oObj <> Nil
			oObj:IncRegua2(STR0008+ " - " + cDestino )//Apagando registros a serem atualizados... 
		Endif
	EndDo           
	Next
#IFDEF TOP 
	EndIf
#ENDIF

CtbTmpErase(cTmp1DstFil)
CtbTmpErase(cTmp2DstFil)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct360Data ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica qual a data inicial a ser processada.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CTBA360/CTBA190/Relatorios.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Arquivo que ira originar os saldos compostos		  ³±±
±±³          ³ExpC2 = Arquivo que sera atualizado                 		  ³±±
±±³          ³ExpD1 = Data Inicial                                		  ³±±
±±³          ³ExpL1 = Define se utiliza centro de custo           		  ³±±
±±³          ³ExpL2 = Define se utiliza item                      		  ³±±
±±³          ³ExpL3 = Define se utiliza centro de custo           		  ³±±
±±³          ³ExpC3 = Filial Inicial                              		  ³±±
±±³          ³ExpC4 = Filial Final                                		  ³±±
±±³          ³ExpC5 = Tipo de Saldo                               		  ³±±
±±³          ³ExpC6 = Moeda Inicial                               		  ³±±
±±³          ³ExpC7 = Moeda Final                                 		  ³±±
±±³          ³ExpO1 = Objeto utilizado na regua de processamento  		  ³±±
±±³          ³ExpL4 = Define se foi chamado por relatorio         		  ³±±
±±³          ³dLimite = Data Limite para verificacao de atualizacao saldo ³±±
±±³          ³cCustoIni = Centro custo inicial para atualizacao        	  ³±±
±±³          ³cCustoFim = Centro custo final   para atualizacao           ³±±
±±³          ³cItemIni = Item Conta      inicial para atualizacao         ³±±
±±³          ³cItemFim = Item Conta      final   para atualizacao         ³±±
±±³          ³cClVlIni = Classe de Valor inicial para atualizacao         ³±±
±±³          ³cClVlFim = Classe de Valor final   para atualizacao         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Data(	cOrigem,cDestino,dMinData,lCusto,lItem,cFilDe,cFilAte,cTpSald,;
					cMoedaIni,cMoedaFim,oObj,cProg,dLimite,cCustoIni,cCustoFim,;
					cItemIni,cItemFim,cClVlIni,cClVlFim,cFilX,dDataIni,aSelFil,lTodasFil)

Local cIniDest  := ""
Local cCondCTU	:= ""
Local nVezes	:= 0 //Define qtos arq. serao verificados qual a menor data.
Local nOrdOri	:= 0 //Indice Origem
Local nOrdDest	:= 0 //Indice Destino
Local cIdent	:= ""                                       
Local cChave	:= ""
Local nCont
Local cTmpCTVFil
Local cTmpCTWFil
Local cTmpCTXFil
Local cTmpCTYFil
Local cTmpDstFil			
Local cTmpOriFil
Local aTmpFil := {}
Local nX

#IFDEF TOP
	Local cCond := ""
	Local cCondFlg1	:= ""
	Local cCondFlg2	:= ""
	Local cIniOrig  := cOrigem + "_" 	
	Local cMinData	:= ""	
	Local cQuery	:= ""	
	Local ni
#ENDIF

DEFAULT dDataIni	:= CTOD("  /  /  ")
DEFAULT aSelFil	    := {}
DEFAULT lTodasFil   := .F.

cDestino	:= Iif(cDestino == Nil, "CTU",cDestino)
cIniDest  	:= cDestino + "_"
cProg		:= Iif(cProg == Nil,"",cProg)

#IFDEF TOP
	If TcSrvType() != "AS/400" .And. TcGetDb() <> "MYSQL"
		If cDestino == "CTU"     
			Do Case
			Case cOrigem == "CT3"                          
				cCondCtu := " ARQ.CTU_IDENT = 'CTT' AND "		
			Case cOrigem == "CT4"
				cCondCtu := " ARQ.CTU_IDENT = 'CTD' AND "	
			Case cOrigem == "CTI"                          
				cCondCtu := " ARQ.CTU_IDENT = 'CTH' AND "		
			EndCase
		EndIf                
		
		//Verifica o flag de Saldos Compostos se nao for chamado pelo Reprocessamento
		//Sefor chamado pelo reprocessamento, apaga todos os registros que 
		//atendam a condicao solicitada independente do campo _SLCOMP
		If cProg <> 'CTBA190'
			cCondFlg1	:= " ARQ."+cIniDest+"SLCOMP<> 'S' AND "
			cCondFlg2	:= " ARQ."+cIniOrig+"SLCOMP<> 'S' AND "
		Else	//Se for reprocessamento, respeita os parametros passados
			cCondFlg1	:= " ARQ."+cIniDest+"DATA >= '" +DTOS(dDataIni)+"' AND "
			cCondFlg2	:= " ARQ."+cIniOrig+"DATA >= '" +DTOS(dDataIni)+"' AND "			
        EndIf        

		//Se for Rotina de Atualizacao de Saldos, verifica a menor data entre todas as
		//tabelas envolvidas.
		Do Case
		Case cOrigem == 'CT4'   
			If lItem              
				cCond := " UNION "
				cCond += "SELECT MIN(CTV_DATA) MINDATA "
				cCond += "FROM "+RetSqlName("CTV")+ " ARQ "
				cCond += "WHERE "
				If !lTodasFil
					If Empty(aSelFil)
						cCond += "ARQ.CTV_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCond += "ARQ.CTV_FILIAL " + GetRngFil( aSelFil, "CTV", .T., @cTmpCTVFil ) + " AND "
						aAdd(aTmpFil, cTmpCTVFil)
					Endif
				Endif
				If cProg <> 'CTBA190'
					cCond	+= "ARQ.CTV_SLCOMP <> 'S' AND "
				EndIf
				cCond += "ARQ.CTV_TPSALD='"+cTpSald+"' AND "
				cCond += "ARQ.CTV_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
				If dLimite <> Nil
					cCond += " ARQ.CTV_DATA <= '" + Dtos(dLimite) + "' AND "
				Endif
				If cItemIni <> Nil .And. cItemFim <> Nil
					cCond += " ARQ.CTV_ITEM >= '" + cItemIni + "' AND "
					cCond += " ARQ.CTV_ITEM <= '" + cItemFim + "' AND "
				Endif
				If cCustoIni <> Nil .And. cCustoFim <> Nil
					cCond += " ARQ.CTV_CUSTO >= '" + cCustoIni + "' AND "
					cCond += " ARQ.CTV_CUSTO <= '" + cCustoFim + "' AND "
				Endif
				cCond += "D_E_L_E_T_ <> '*'"                                                   
			EndIf
		Case cOrigem == 'CTI'    
			If lCusto
				cCond += " UNION "
				cCond += "SELECT MIN(CTW_DATA) MINDATA "
				cCond += "FROM "+RetSqlName("CTW")+ " ARQ "
				cCond += "WHERE "
				If !lTodasFil
					If Empty(aSelFil)
						cCond += "ARQ.CTW_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCond += "ARQ.CTW_FILIAL " + GetRngFil( aSelFil, "CTW", .T., @cTmpCTWFil ) + " AND "
						aAdd(aTmpFil, cTmpCTWFil)
					Endif
				Endif
				If cProg <> 'CTBA190'
					cCond	+= "ARQ.CTW_SLCOMP <> 'S' AND "
				EndIf				
				cCond += "ARQ.CTW_TPSALD='"+cTpSald+"' AND "                          
				cCond += "ARQ.CTW_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "		
				If dLimite <> Nil
					cCond += " ARQ.CTW_DATA <= '" + Dtos(dLimite) + "' AND "
				Endif
				If cClVlIni <> Nil .And. cClVlFim <> Nil
					cCond += " ARQ.CTW_CLVL >= '" + cClVlIni + "' AND "
					cCond += " ARQ.CTW_CLVL <= '" + cClVlFim + "' AND "
				Endif
				If cCustoIni <> Nil .And. cCustoFim <> Nil
					cCond += " ARQ.CTW_CUSTO >= '" + cCustoIni + "' AND "
					cCond += " ARQ.CTW_CUSTO <= '" + cCustoFim + "' AND "
				Endif
				cCond += "D_E_L_E_T_ <> '*'"                            			
			EndIf
			If lItem
				cCond += " UNION "
				cCond += "SELECT MIN(CTX_DATA) MINDATA "
				cCond += "FROM "+RetSqlName("CTX")+ " ARQ "
				cCond += "WHERE "
				If cProg <> 'CTBA190'
					cCond	+= "ARQ.CTX_SLCOMP <> 'S' AND "
				EndIf								
				If !lTodasFil
					If Empty(aSelFil)
						cCond += "ARQ.CTX_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCond += "ARQ.CTX_FILIAL " + GetRngFil( aSelFil, "CTX", .T., @cTmpCTXFil ) + " AND "
						aAdd(aTmpFil, cTmpCTXFil)
					Endif
				Endif
				cCond += "ARQ.CTX_TPSALD='"+cTpSald+"' AND "                          
				cCond += "ARQ.CTX_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "		
				If dLimite <> Nil
					cCond += " ARQ.CTX_DATA <= '" + Dtos(dLimite) + "' AND "
				Endif
				If cItemIni <> Nil .And. cItemFim <> Nil
					cCond += " ARQ.CTX_ITEM >= '" + cItemIni + "' AND "
					cCond += " ARQ.CTX_ITEM <= '" + cItemFim + "' AND "
				Endif
				If cClVlIni <> Nil .And. cClVlFim <> Nil
					cCond += " ARQ.CTX_CLVL >= '" + cClVlIni + "' AND "
					cCond += " ARQ.CTX_CLVL <= '" + cClVlFim + "' AND "
				Endif
				cCond += "D_E_L_E_T_ <> '*'"                            				
			EndIf              
			If lCusto .And. lItem
				cCond += " UNION "
				cCond += "SELECT MIN(CTY_DATA) MINDATA "
				cCond += "FROM "+RetSqlName("CTY")+ " ARQ "
				cCond += "WHERE "
				If cProg <> 'CTBA190'
					cCond	+= "ARQ.CTY_SLCOMP <> 'S' AND "
				EndIf								
				If !lTodasFil
					If Empty(aSelFil)
						cCond += "ARQ.CTY_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
					Else
						cCond += "ARQ.CTY_FILIAL " + GetRngFil( aSelFil, "CTY", .T., @cTmpCTYFil ) + " AND "
						aAdd(aTmpFil,cTmpCTYFil)
					Endif
				Endif
				cCond += "ARQ.CTY_TPSALD='"+cTpSald+"' AND "                          
				cCond += "ARQ.CTY_MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "		
				If dLimite <> Nil
					cCond += " ARQ.CTY_DATA <= '" + Dtos(dLimite) + "' AND "
				Endif                 
				If cCustoIni <> Nil .And. cCustoFim <> Nil
					cCond += " ARQ.CTY_CUSTO >= '" + cCustoIni + "' AND "
					cCond += " ARQ.CTY_CUSTO <= '" + cCustoFim + "' AND "
				Endif				
				If cItemIni <> Nil .And. cItemFim <> Nil
					cCond += " ARQ.CTY_ITEM >= '" + cItemIni + "' AND "
					cCond += " ARQ.CTY_ITEM <= '" + cItemFim + "' AND "
				Endif
				If cClVlIni <> Nil .And. cClVlFim <> Nil
					cCond += " ARQ.CTY_CLVL >= '" + cClVlIni + "' AND "
					cCond += " ARQ.CTY_CLVL <= '" + cClVlFim + "' AND "
				Endif
				cCond += "D_E_L_E_T_ <> '*'"			
			EndIf
		EndCase

		//Verifico qual a data inicial de Processamento.
		//Primeiro registro com _SLCOMP <> 'S', no arquivo de destino e origem.  		
		//Guardo a menor data entre as duas.
		cMinData := "cMinData"  				
		
		cQuery := "SELECT MIN("+cIniDest+"DATA) MINDATA "
		cQuery += " FROM "+RetSqlName(cDestino)+ " ARQ "
		cQuery += " WHERE " 
		If !lTodasFil
			If Empty(aSelFil)
				cQuery += "ARQ."+cIniDest+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
			Else
				cQuery += "ARQ."+cIniDest+ "FILIAL " + GetRngFil( aSelFil, cDestino, .T., @cTmpDstFil ) + " AND "
				aAdd(aTmpFil, cTmpDstFil)
			Endif
		Endif
		cQuery += cCondFlg1
		cQuery += cCondCTU       
		cQuery += "ARQ."+cIniDest+"TPSALD='"+cTpSald+"' AND "             
		cQuery += "ARQ."+cIniDest+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "
		If dLimite <> Nil
			cQuery += " ARQ."+cIniDest+ "DATA <= '" + Dtos(dLimite) + "' AND "
		Endif
		
		If cDestino = "CTV"		
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTV_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTV_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTV_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTV_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTW"	
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTW_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTW_CLVL <= '" + cClVlFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTW_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTW_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cDestino = "CTX"	
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTX_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTX_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTX_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTX_CLVL <= '" + cClVlFim + "' AND "
			Endif
		ElseIf cDestino == "CTY"
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTY_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTY_CUSTO <= '" + cCustoFim + "' AND "
			Endif		
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTY_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTY_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTY_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTY_CLVL <= '" + cClVlFim + "' AND "
			Endif		
		Endif
		
		cQuery += "D_E_L_E_T_ <> '*'"                            
		cQuery += cCond
		cQuery += " UNION "
		cQuery += "SELECT MIN("+cIniOrig+"DATA) MINDATA "
		cQuery += " FROM "+RetSqlName(cOrigem)+ " ARQ "
		cQuery += " WHERE " 
		cQuery += cCondFlg2
		If !lTodasFil
			If Empty(aSelFil)
				cQuery += "ARQ."+cIniOrig+ "FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' AND "
			Else
				cQuery += "ARQ."+cIniOrig+ "FILIAL " + GetRngFil( aSelFil, cOrigem, .T., @cTmpOriFil ) + " AND "
				aAdd(aTmpFil, cTmpOriFil)
			Endif
		Endif
		cQuery += "ARQ."+cIniOrig+"TPSALD='"+cTpSald+"' AND "                          
		cQuery += "ARQ."+cIniOrig+"MOEDA BETWEEN '"+cMoedaIni+ "' AND '"+cMoedaFim+"' AND "		
		If dLimite <> Nil                                                         
		
			cQuery += " ARQ."+cIniOrig+ "DATA <= '" + Dtos(dLimite) + "' AND "
		
		Endif

		If cOrigem = "CT3"
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CT3_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CT3_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cOrigem = "CT4"
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CT4_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CT4_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CT4_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CT4_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		ElseIf cOrigem = "CTI"
			If cClVlIni <> Nil .And. cClVlFim <> Nil
				cQuery += " ARQ.CTI_CLVL >= '" + cClVlIni + "' AND "
				cQuery += " ARQ.CTI_CLVL <= '" + cClVlFim + "' AND "
			Endif
			If cItemIni <> Nil .And. cItemFim <> Nil
				cQuery += " ARQ.CTI_ITEM >= '" + cItemIni + "' AND "
				cQuery += " ARQ.CTI_ITEM <= '" + cItemFim + "' AND "
			Endif
			If cCustoIni <> Nil .And. cCustoFim <> Nil
				cQuery += " ARQ.CTI_CUSTO >= '" + cCustoIni + "' AND "
				cQuery += " ARQ.CTI_CUSTO <= '" + cCustoFim + "' AND "
			Endif
		Endif
		
		cQuery += "D_E_L_E_T_ <> '*'"                            		
		cQuery := ChangeQuery(cQuery)   
			
		If ( Select ( "cMinData" ) <> 0 )
			dbSelectArea ( "cMinData" )
			dbCloseArea ()
		Endif
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cMinData,.T.,.F.)

		aStru := (cDestino)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'  
				Do Case
				Case Subs(aStru[ni,1],5,4) == "DATA"
					TCSetField(cMinData,"MINDATA", aStru[ni,2],aStru[ni,3],aStru[ni,4])
				EndCase
			EndIF
		Next ni          

		dbSelectarea(cMinData)
		While !Eof()				
			If (cMinData->MINDATA <> NIL) .And. (Empty(dMinData).Or. (!Empty(dMinData) .And. (!Empty(cMinData->MINDATA) .And. cMinData->MINDATA < dMinData))) 
				dMinData := cMinData->MINDATA
			EndIf
			dbSkip()				
		End		

		If ( Select ( "cMinData" ) <> 0 )
			dbSelectArea ( "cMinData" )
			dbCloseArea ()
		Endif

	  	For nX := 1 TO Len(aTmpFil)
			CtbTmpErase(aTmpFil[nX])
	    Next
		
	Else //Se for AS/400 ou CodeBase ou MYSQL
#ENDIF
    Do Case
	Case cOrigem == 'CT3'
		nOrdOri	:=	7
		cIdent	:= 'CTT'
		If cDestino == 'CTU'
			nOrdDest	:= 2		
			cCondCTU	:= " CTU->CTU_IDENT == 'CTT'"
		Else
			nOrdDest	:= 3
			cCondCTU	 := ".T."
		Endif
	Case cOrigem == 'CT4'
		nOrdOri :=	5   
		cIdent	:= 'CTD'
		If cDestino == 'CTU'
			nOrdDest:= 2		                     
			cCondCTU	:= " CTU->CTU_IDENT == 'CTD' "			
		Else
			nOrdDest := 3		
			cCondCTU	 := ".T."
		EndIf		
	Case cOrigem == 'CTI'
		nOrdOri	:=	5   
		cIdent	:= 'CTH'        
		If cDestino == 'CTU'
			nOrdDest	:= 2                       
			cCondCTU	:= " CTU->CTU_IDENT == 'CTH' "			
		Else
			nOrdDest	:= 3
			cCondCTU	 := ".T."
		EndIf		
	EndCase

	If Empty(FWFilial(cOrigem))
		cFilX := xFilial(cOrigem)
	Endif
	//Verifica qual a chave de procura 
	If cDestino == 'CTU'
		cChave	:= cFilX+cIdent+SPACE(01)+cTpsald+cMoedaIni 		
	Else 
		cChave	:= cFilX+SPACE(01)+cTpsald+cMoedaIni 
	EndIf
		
	//Verifico a menor data no arquivo origem	
	dbSelectArea(cOrigem)
	dbSetOrder(nOrdOri)
	MsSeek(cFilX+SPACE(01)+cTpSald+cMoedaIni,.T.)
	While !Eof() .And. cFilX == &(cOrigem+"->"+cOrigem+"_FILIAL") .And.;
		&(cOrigem+"->"+cOrigem+"_SLCOMP")	<> 'S'	
	
		If &(cOrigem+"->"+cOrigem+"_MOEDA") < cMoedaIni .Or. ;
		   &(cOrigem+"->"+cOrigem+"_MOEDA") > cMoedaFim
		   dbSkip()
		   Loop                           		   
		EndIf                             
		dMinData := &(cOrigem+"->"+cOrigem+"_DATA")
		Exit	   	
	End

	//Verifico a menor data no arquivo destino	
	dbSelectArea(cDestino)	
	dbSetOrder(nOrdDest)
	MsSeek(cChave,.T.)	
	//Se nao for chamado pelo relatorio, ira verificar tudo de uma unica vez.        
	While !Eof() .And. cFilX == &(cDestino+"->"+cDestino+"_FILIAL") .And.;
		&(cDestino+"->"+cDestino+"_SLCOMP")  <> 'S'	.And. &(cCondCTU)
	    
		If &(cDestino+"->"+cDestino+"_MOEDA") < cMoedaIni .Or. ;
		   &(cDestino+"->"+cDestino+"_MOEDA") > cMoedaFim
		   dbSkip()
		   Loop                           		   
		EndIf                                                     
		
		If &(cDestino+"->"+cDestino+"_TPSALD") <> cTpSald
		   dbSkip()
		   Loop                           		   
		EndIf                                                     
		
		//So considerar a data se for menor que a data armazenada. 		
		If Empty(dMinData) .Or. (!Empty(dMinData) .And. &(cDestino+"->"+cDestino+"_DATA") < dMinData) 					
			dMinData := &(cDestino+"->"+cDestino+"_DATA")
		EndIf
		//Se armazenou alguma data, sai do While
		Exit	   	
	End	

	//Se nao tiver sido chamado pelo relatorio, verifica a menor data em todos
	//os arquivos envolvidos. 	
	Do Case
	Case cOrigem == 'CT4'
		nVezes	:= 1  			
	Case cOrigem ==	'CTI'
		nVezes	:= 3          	
	EndCase
	
	For nCont := 1 to nVezes
		Do Case
		Case cOrigem == 'CT4'
			cDestino := 'CTV'
		Case cOrigem == 'CTI'
			If nCont == 1
				cDestino := 'CTW'	
			ElseIf nCont == 2                
				cDestino := 'CTX'					
			ElseIf nCont == 3
				cDestino := 'CTY'
			EndIf
		EndCase			
			
		dbSelectArea(cDestino)	
		dbSetOrder(3)
		MsSeek(cFilX+SPACE(01)+cTpsald+cMoedaIni,.T.)	
		While !Eof() .And. cFilX == &(cDestino+"->"+cDestino+"_FILIAL") .And.;
			&(cDestino+"->"+cDestino+"_SLCOMP")  <> 'S'	
			
    
			If &(cDestino+"->"+cDestino+"_MOEDA") < cMoedaIni .Or. ;
			   &(cDestino+"->"+cDestino+"_MOEDA") > cMoedaFim
			   dbSkip()
			   Loop                           		   
			EndIf                                                      
		
			//So considerar a data se for menor que a data armazenada. 		
			If Empty(dMinData) .Or. (!Empty(dMinData) .And. &(cDestino+"->"+cDestino+"_DATA") < dMinData) 		
				dMinData := &(cDestino+"->"+cDestino+"_DATA")
			EndIf
			//Se armazenou alguma data, sai do While
			Exit	   	
		End	
	Next
#IFDEF TOP
	Endif
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360RDbf ³ Autor ³ Simone Mie Sato       ³ Data ³ 20.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Refaz Saldos Basicos - CodeBaseodebase.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct360RDbf()                                  		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Moeda Inicial                                       ³±±
±±³          ³ExpN2 = Moeda Final                                         ³±±
±±³          ³ExpL1 = Indica se utiliza Classe de Valor                   ³±±
±±³          ³ExpL2 = Indica se utiliza Item                              ³±±
±±³          ³ExpL3 = Indica se utiliza c.Custo	                          ³±±
±±³          ³ExpC1 = Tipo de Saldo                                       ³±±
±±³          ³ExpO1 = Objeto utilizado no Reprocessamento                 ³±±
±±³          ³ExpL4 = Define se atualiza o saldo basico digit/rotina      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360RDbf(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)	


lAtSldBase 	:= Iif(lAtSldBase == Nil,.F.,lAtSldBase)

//Debito
Ct360RdbfD(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)

//Credito
Ct360RdbfC(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360RDbfD³ Autor ³ Simone Mie Sato       ³ Data ³ 20.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Refaz Saldos Basicos Debito                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct360RDbfD()                                 		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Moeda Inicial                                       ³±±
±±³          ³ExpN2 = Moeda Final                                         ³±±
±±³          ³ExpL1 = Indica se utiliza Classe de Valor                   ³±±
±±³          ³ExpL2 = Indica se utiliza Item                              ³±±
±±³          ³ExpL3 = Indica se utiliza c.Custo	                          ³±±
±±³          ³ExpC1 = Tipo de Saldo                                       ³±±
±±³          ³ExpO1 = Objeto utilizado no Reprocessamento                 ³±±
±±³          ³ExpL4 = Define se atualiza o saldo basico digit/rotina      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360RDbfD(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)	

Local aSaveArea := GetArea()
Local cArqTrb 	:= ""                                           
Local cFiltro	:= "" 
Local nIndex	:= 0       
Local cContaAnt	:= ""
Local cCustoAnt	:= ""
Local cItemant	:= ""
Local cClvlAnt	:= ""
Local cMoedaAnt	:= ""
Local cIndCT2	:= ""               
Local dDataAnt	                          
cArqTrb 	:= CriaTrab(NIL,.F.)
//Cria indice temporario com filtro filtrando pelo flag de saldo.
cIndCT2		:= "CT2_FILIAL+CT2_TPSALD+CT2_DEBITO+CT2_CCD+CT2_ITEMD+CT2_CLVLDB+CT2_MOEDLC+DTOS(CT2_DATA)"
cFiltro		:= "CT2_SLBASE <> 'S' .And. (CT2_DC == '1' .Or. CT2_DC == '3') .And. CT2_MOEDLC >= '" + StrZero(nInicio,2) + "' .And. CT2_MOEDLC <= '"+StrZero(nFinal,2)+"' "

IndRegua("CT2",cArqTrb,cIndCT2,,cFiltro,STR0007) //"Selecionando Registros..."

nIndex:=RetIndex("CT2")
dbSelectArea("CT2")
#IFNDEF TOP
	dbSetIndex(cArqTrb+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

If oObj <> Nil
	oObj:SetRegua1(MAXPASSO)
Endif

// Inicia Reprocessamento tomando como base os lancamentos contabeis
dbSelectArea("CT2")
dbGotop()

While !Eof() .and. CT2->CT2_FILIAL == xFilial() 
		
		IF CT2->CT2_DC $ "4 "
			dbSkip()
			Loop
		EndIF
			
		If cTpSald <> '4'						// Tipo do Saldo
			If CT2->CT2_TPSALD != cTpsald
				dbSkip()
				Loop
			EndIf
		EndIf	
					
		cMoeda	:= CT2->CT2_MOEDLC
		nValor := CT2->CT2_VALOR
		// Reprocessa DEBITO
		If CT2->CT2_DC $ "13" .And. CT2->CT2_CRCONV <> "5"
			
			// Saldos do Plano de Contas
			If cContaAnt <> CT2->CT2_DEBITO .Or. dDataAnt <> CT2->CT2_DATA .Or. cMoedaAnt	<> CT2->CT2_MOEDLC
				GRAVACT7(4/*nOpc*/,CT2->CT2_DEBITO,""/*cContaCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,,"+"/*cOperacao*/)
			Else
				GRAVACT7(4/*nOpc*/,CT2->CT2_DEBITO,""/*cContaCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,,"+"/*cOperacao*/)
			EndIf                        
				
			// Saldos de Centro de Custo
			If lCusto
				If (cCustoAnt <> CT2->CT2_CCD .Or. cContaAnt <> CT2->CT2_DEBITO) .Or. ;
					dDataAnt <> CT2->CT2_DATA	.Or. cMoedaAnt	<> CT2->CT2_MOEDLC					
					GravaCT3(CT2->CT2_DEBITO,CT2->CT2_CCD,""/*cContaCrd*/,""/*cCustoCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else
					GravaCT3(CT2->CT2_DEBITO,CT2->CT2_CCD,""/*cContaCrd*/,""/*cCustoCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf					
			EndIf
			
			// Saldos de Item Contabil
			If lItem
				If cItemAnt <> CT2->CT2_ITEMD .Or. cCustoAnt <> CT2->CT2_CCD .Or. ;
					cContaAnt <> CT2->CT2_DEBITO .Or. dDataAnt <> CT2->CT2_DATA .Or. ;
					cMoedaAnt	<> CT2->CT2_MOEDLC
					GravaCT4(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else
					GravaCT4(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,"1",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf							
			EndIf
				
			// Saldos de Classe de Valor
			If lCLVL
				If cClvlAnt <> CT2->CT2_CLVLDB .Or. cItemAnt <> CT2->CT2_ITEMD .Or. ;
					cCustoAnt <> CT2->CT2_CCD .Or. cContaAnt <> CT2->CT2_DEBITO .Or. ;
					dDataAnt <> CT2->CT2_DATA .Or. cMoedaAnt	<> CT2->CT2_MOEDLC
					GravaCTI(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,""/*cClVlrCrd*/,"1",;
					CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else                                                                        
					GravaCTI(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,""/*cClVlrCrd*/,"1",;
					CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf
			EndIf
		EndIf				
		
		dbSelectArea("CT2")         
		Reclock("CT2",.F.)
		//Atualiza Flag somente dos lancamentos que sao tipo '1', pois
		//se for tipo '3' ira atualizar no processamento do credito
		If CT2->CT2_DC == '1' 
			CT2->CT2_SLBASE := "S"
		EndIf
		MsUnlock()   
		cContaAnt	:= CT2->CT2_DEBITO
		cCustoAnt	:= CT2->CT2_CCD
		cItemAnt	:= CT2->CT2_ITEMD
		cClvlAnt	:= CT2->CT2_CLVLDB               
		cMoedaAnt	:= CT2->CT2_MOEDLC
		dDataAnt	:= CT2->CT2_DATA	
		dbSkip()
		If oObj <> Nil
			oObj:IncRegua1(STR0006)//Atualizando saldos... 
		Endif
	EndDo

	//Apaga indice temporario
	Ferase(cArqTrb + OrdBagExt())
	
RestArea(aSaveArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360RDbfC³ Autor ³ Simone Mie Sato       ³ Data ³ 20.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Refaz Saldos Basicos Credito                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct360RDbfD()                                 		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Moeda Inicial                                       ³±±
±±³          ³ExpN2 = Moeda Final                                         ³±±
±±³          ³ExpL1 = Indica se utiliza Classe de Valor                   ³±±
±±³          ³ExpL2 = Indica se utiliza Item                              ³±±
±±³          ³ExpL3 = Indica se utiliza c.Custo	                          ³±±
±±³          ³ExpC1 = Tipo de Saldo                                       ³±±
±±³          ³ExpO1 = Objeto utilizado no Reprocessamento                 ³±±
±±³          ³ExpL4 = Define se atualiza o saldo basico digit/rotina      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360RDbfC(nInicio,nFinal,lClVl,lItem,lCusto,cTpSald,oObj,lAtSldBase)	

Local aSaveArea := GetArea()
Local cArqTrb 	:= ""                                           
Local cFiltro	:= "" 
Local nIndex	:= 0       
Local cContaAnt	:= ""
Local cCustoAnt	:= ""
Local cItemant	:= ""
Local cClvlAnt	:= ""
Local cMoedaAnt	:= ""
Local cIndCT2	:= ""
Local dDataAnt

cArqTrb 	:= CriaTrab(NIL,.F.)
cIndCT2		:= "CT2_FILIAL+CT2_TPSALD+CT2_CREDIT+CT2_CCC+CT2_ITEMC+CT2_CLVLCR+CT2_MOEDLC+DTOS(CT2_DATA)"
cFiltro		:= "CT2_SLBASE <> 'S' .And.(CT2_DC == '2' .Or. CT2_DC == '3').And. CT2_MOEDLC >= '"+StrZero(nInicio,2)+"' .And. CT2_MOEDLC <= '"+StrZero(nFinal,2)+"' "

IndRegua("CT2",cArqTrb,cIndCT2,,cFiltro,STR0007) //"Selecionando Registros..."

nIndex:=RetIndex("CT2")
dbSelectArea("CT2")
#IFNDEF TOP
	dbSetIndex(cArqTrb+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

If oObj <> Nil
	oObj:SetRegua1(MAXPASSO)
Endif

// Inicia Reprocessamento tomando como base os lancamentos contabeis
dbSelectArea("CT2")
dbGotop()

While !Eof() .and. CT2->CT2_FILIAL == xFilial() 
		
		IF CT2->CT2_DC $ "4 "
			dbSkip()
			Loop
		EndIF
			
		If cTpSald <> '4'						// Tipo do Saldo
			If CT2->CT2_TPSALD != cTpsald
				dbSkip()
				Loop
			EndIf
		EndIf		

		cMoeda := CT2->CT2_MOEDLC
		nValor := CT2->CT2_VALOR
		// Reprocessa CREDITO
		If CT2->CT2_DC $ "23" .and. CT2->CT2_CRCONV <> '5'
			// Saldos de Conta
			If cContaAnt <> CT2->CT2_CREDIT .Or. dDataAnt	<> CT2->CT2_DATA	.Or. cMoedaAnt	<> CT2->CT2_MOEDLC
				GravaCT7(4/*nOpc*/,""/*cContaDeb*/,CT2->CT2_CREDIT,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,,"+"/*cOperacao*/)
			Else
				GravaCT7(4/*nOpc*/,""/*cContaDeb*/,CT2->CT2_CREDIT,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,,"+"/*cOperacao*/)	
			EndIf
			
			// Saldos de Centro de Custo
			If lCusto             
				If cCustoAnt <> CT2->CT2_CCC .Or. cContaAnt <> CT2->CT2_CREDIT ;	
					.Or.  dDataAnt	<> CT2->CT2_DATA	.Or. cMoedaAnt	<> CT2->CT2_MOEDLC
					GravaCT3(""/*cContaDeb*/,""/*cCustoDeb*/,CT2->CT2_CREDIT,CT2->CT2_CCC,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else
					GravaCT3(""/*cContaDeb*/,""/*cCustoDeb*/,CT2->CT2_CREDIT,CT2->CT2_CCC,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf	
			EndIf
			
			// Saldos de Item Contabil
			If lItem
				If cItemAnt <> CT2->CT2_ITEMC .Or. cCustoAnt <> CT2->CT2_CCC ; 
					.Or. cContaAnt <> CT2->CT2_CREDIT .Or.  dDataAnt	<> CT2->CT2_DATA ;
					.Or. cMoedaAnt	<> CT2->CT2_MOEDLC						
					GravaCT4(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,CT2->CT2_CREDITO,CT2->CT2_CCC,CT2->CT2_ITEMC,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else						
					GravaCT4(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,CT2->CT2_CREDITO,CT2->CT2_CCC,CT2->CT2_ITEMC,"2",CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf					
			EndIf   
			
			// Saldos de Classe de Valor
			If lCLVL                                                                         
				If cClvlAnt <> CT2->CT2_CLVLCR .Or. cItemAnt <> CT2->CT2_ITEMC .Or. ;
					cCustoAnt <> CT2->CT2_CCC .Or. cContaAnt <> CT2->CT2_CREDIT .Or.;
					 dDataAnt	<> CT2->CT2_DATA	.Or. cMoedaAnt	<> CT2->CT2_MOEDLC
					GravaCTI(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,""/*cClVlrDeb*/,CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR,"2",;
					CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.T.,,4/*nOpc*/,,"+"/*cOperacao*/)
				Else
					GravaCTI(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,""/*cClVlrDeb*/,CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR,"2",;
					CT2->CT2_DATA,cMoeda,nValor,CT2->CT2_TPSALD,.T.,.T.,.F.,,4/*nOpc*/,,"+"/*cOperacao*/)
				EndIf
			EndIf
		EndIf
			
		dbSelectArea("CT2")         
		//Atualiza Flag
		Reclock("CT2",.F.)
		CT2->CT2_SLBASE := "S"
		MsUnlock()
		dDataAnt	:= CT2->CT2_DATA	
		cContaAnt	:= CT2->CT2_CREDIT
		cCustoAnt	:= CT2->CT2_CCC
		cItemAnt	:= CT2->CT2_ITEMC
		cClvlAnt	:= CT2->CT2_CLVLCR
		cMoedaAnt	:= CT2->CT2_MOEDLC
		dDataAnt	:= CT2->CT2_DATA
		dbSkip()
		If oObj <> Nil
			oObj:IncRegua1(STR0006)//Atualizando saldos... 
		Endif
	EndDo

//Apaga indice temporario
Ferase(cArqTrb + OrdBagExt())
                             
RestArea(aSaveArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360Fim  ³ Autor ³ Simone Mie Sato       ³ Data ³ 27.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se ficou algum registro zerado, devido a alguma    ³±±
±±³          ³exclusao de lancamento contabil. Somente para CodeBase.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct360Fim()                                    		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Arquivo a ser atualizado                            ³±±
±±³          ³ExpC2 = Identificador                                       ³±±
±±³          ³ExpC3 = Filial Inicial						              ³±±
±±³          ³ExpC4 = Filial Final                                        ³±±
±±³          ³ExpC5 = Moeda Inicial                                       ³±±
±±³          ³ExpC6 = Moeda Final                                         ³±±
±±³          ³ExpC7 = Tipo de Saldo                                       ³±±
±±³          ³ExpD1 = Data Inicial             	                          ³±±
±±³          ³ExpO1 = Objeto utilizado no Reprocessamento                 ³±±
±±³          ³ExpN1 = Numero do Indice                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct360Fim(cDestino,cIdent,cFilde,cFilAte,cMoedaIni,cMoedaFim,cTpSald,dMinData,oObj,nOrdem,cFilX,aSelFil,lTodasFil)			

Local aSaveArea	:= GetArea()                                                  
Default aSelFil	  := {}
Default lTodasFil := .F.

If oObj <> Nil
	oObj:SetRegua2(MAXPASSO)
Endif

cIdent := Iif(cIdent == Nil, '',cIdent)

dbSelectArea(cDestino)
dbSetOrder(nOrdem)
If Empty(FWFilial())
	cFilX := xFilial()
Endif
If cDestino == 'CTU'
	MsSeek(cFilX+cIdent+Space(01)+cTpSald+cMoedaIni+dtos(dMinData),.T.)
Else            
	MsSeek(cFilX+Space(01)+cTpSald+cMoedaIni+dtos(dMinData),.T.)							
EndIf        

While !Eof()  .And. cFilX == &(cDestino+"->"+cDestino+"_FILIAL")
	If cDestino == 'CTU'
		If &(cDestino+"->"+cDestino+"_IDENT") <> cIdent
			dbSkip()
			Loop
		EndIf			
	EndIf

	If &(cDestino+"->"+cDestino+"_MOEDA") > cMoedaFim .Or. ; 
		&(cDestino+"->"+cDestino+"_MOEDA") < cMoedaIni
		dbSkip()
		Loop
	EndIf

	If &(cDestino+"->"+cDestino+"_TPSALD") <> cTpSald 
		dbSkip()
		Loop
	EndIf

	If &(cDestino+"->"+cDestino+"_DATA") < dMinData
		dbSkip()
		Loop
	EndIf
             

	//Se o movimento debito e o movimento credito estiver em branco, deletar o registro
	If &(cDestino+"->"+cDestino+"_DEBITO") == 0 .And. &(cDestino+"->"+cDestino+"_CREDIT") == 0
		Reclock(cDestino,.F.)
		dbDelete()
		MsUnlock()
	EndIf
	dbSkip()
	If oObj <> Nil
		oObj:IncRegua2(STR0009)//Apagando registros zerados... 
	Endif
End

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360H  ³ Autor ³                       ³ Data ³ 20.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³cria CTBA360H - Ct360Flag  - Atualiza flag de slds compos-  ³±±
±±³          ³tos ............................................aProc[1]    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360H(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CT3->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery := "Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT3_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery += "   @IN_FILDE       "+cTipo+CRLF
cQuery += "   @IN_FILATE      "+cTipo+CRLF
cQuery += "   @IN_TABELA      Char(03),"+CRLF
cQuery += "   @IN_DATA        Char(08),"+CRLF
cQuery += "   @IN_DATAATE     Char(08),"+CRLF
cQuery += "   @IN_LMOEDAESP   Char(01),"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT3_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery += "   @IN_MOEDA       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT3_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery += "   @IN_TPSALDO     "+cTipo+CRLF
cQuery += " )"+CRLF
cQuery += "as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Atualiza flag de slds compostos </d>
    Entrada         - <ri> @IN_FILDE        - Filial De
                           @IN_FILATE       - Filial Ate
                           @IN_TABELA       - Tabela
                           @IN_DATA         - Data
                           @IN_LMOEDAESP    - Moeda Especifica - '1', todas '0'
                           @IN_MOEDA        - Moeda escolhida  - se '0' todas ou especifica
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
    Saida           - <o>  </o>
   -------------------------------------------------------------------------------------- */
cQuery += "declare @iMin Integer"+CRLF
cQuery += "declare @iMax Integer"+CRLF

cQuery += "begin"+CRLF
   /*---------------------------------------------------------------
     Atualizacao do CT3
   --------------------------------------------------------------- */
cQuery += "   If @IN_TABELA = 'CT3' begin"+CRLF
cQuery += "      Select @iMin = IsNull(Min(R_E_C_N_O_),0), @iMax = IsNull(Max(R_E_C_N_O_),0)"+CRLF
cQuery += "        From "+RetSqlName("CT3")+CRLF
cQuery += "       Where CT3_FILIAL  between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "         and CT3_DATA   between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "         and ( ( CT3_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery += "         and CT3_TPSALD  = @IN_TPSALDO"+CRLF
cQuery += "         and D_E_L_E_T_  = ' '"+CRLF
      
cQuery += "      If @iMin > 0 begin"+CRLF
cQuery += "         While @iMin <= @iMax begin"+CRLF
cQuery += "            begin tran"+CRLF
cQuery += "            Update "+RetSqlName("CT3")+CRLF
cQuery += "      		   Set CT3_SLCOMP = 'S'"+CRLF
cQuery += "      		 Where CT3_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "               and CT3_DATA  between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "               and ( ( CT3_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery += "               and CT3_TPSALD = @IN_TPSALDO"+CRLF
cQuery += "               and R_E_C_N_O_  between @iMin and @iMin + 20000"+CRLF
cQuery += "      		  and D_E_L_E_T_ = ' '"+CRLF
cQuery += "            commit tran"+CRLF
cQuery += "            select @iMin = @iMin + 20000"+CRLF
cQuery += "         end"+CRLF
cQuery += "      end"+CRLF
cQuery += "   End"+CRLF
   
   /*---------------------------------------------------------------
     Atualizacao do CT4
   --------------------------------------------------------------- */
cQuery += "   If @IN_TABELA = 'CT4' begin"+CRLF
cQuery += "      Select @iMin = IsNull(Min(R_E_C_N_O_),0), @iMax = IsNull(Max(R_E_C_N_O_),0)"+CRLF
cQuery += "        From "+RetSqlName("CT4")+CRLF
cQuery += "       Where CT4_FILIAL   between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "         and CT4_DATA   between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "         and ( ( CT4_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery += "         and CT4_TPSALD  = @IN_TPSALDO"+CRLF
cQuery += "         and D_E_L_E_T_  = ' '"+CRLF
      
cQuery += "      If @iMin > 0 begin"+CRLF
cQuery += "         While @iMin <= @iMax begin"+CRLF
cQuery += "            begin tran"+CRLF
cQuery += "            Update "+RetSqlName("CT4")+CRLF
cQuery += "      		   Set CT4_SLCOMP = 'S'"+CRLF
cQuery += "      		 Where CT4_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "               and CT4_DATA  between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "               and ( ( CT4_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP ='1') or @IN_LMOEDAESP <> '1')"+CRLF
cQuery += "               and CT4_TPSALD = @IN_TPSALDO"+CRLF
cQuery += "               and R_E_C_N_O_  between @iMin and @iMin + 20000"+CRLF
cQuery += "      		  and D_E_L_E_T_ = ' '"+CRLF
cQuery += "            commit tran"+CRLF
cQuery += "            select @iMin = @iMin + 20000"+CRLF
cQuery += "          end"+CRLF
cQuery += "      end"+CRLF
cQuery += "   End"+CRLF
   /*---------------------------------------------------------------
     Atualizacao do CTI
   --------------------------------------------------------------- */
cQuery += "   If @IN_TABELA = 'CTI' begin"+CRLF
cQuery += "      Select @iMin = IsNull(Min(R_E_C_N_O_),0), @iMax = IsNull(Max(R_E_C_N_O_),0)"+CRLF
cQuery += "        From "+RetSqlName("CTI")+CRLF
cQuery += "       Where CTI_FILIAL  between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "         and CTI_DATA   between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "         and ( (CTI_MOEDA = @IN_MOEDA  and @IN_LMOEDAESP = '1') or @IN_LMOEDAESP <> '1')"+CRLF
cQuery += "         and CTI_TPSALD  = @IN_TPSALDO"+CRLF
cQuery += "         and D_E_L_E_T_  = ' '"+CRLF
      
cQuery += "      If @iMin > 0 begin"+CRLF
cQuery += "         While @iMin <= @iMax begin"+CRLF
cQuery += "            begin tran"+CRLF
cQuery += "            Update "+RetSqlName("CTI")+CRLF
cQuery += "      		   Set CTI_SLCOMP = 'S'"+CRLF
cQuery += "      		 Where CTI_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery += "               and CTI_DATA  between @IN_DATA and @IN_DATAATE"+CRLF
cQuery += "               and ( (CTI_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1')"+CRLF
cQuery += "               and CTI_TPSALD = @IN_TPSALDO"+CRLF
cQuery += "               and R_E_C_N_O_  between @iMin and @iMin + 20000"+CRLF
cQuery += "      		  and D_E_L_E_T_ = ' '"+CRLF
cQuery += "            commit tran"+CRLF
cQuery += "            select @iMin = @iMin + 20000"+CRLF
cQuery += "         end"+CRLF
cQuery += "      end"+CRLF
cQuery += "   End"+CRLF
cQuery += "end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0010+cProc)  //'CTBA360H - A query Atualiza flag de slds compostos nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0011+cProc)  //"CTBA360H - Erro na criacao da proc Atualiza flag de slds compostos: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf
RestArea(aSaveArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360G  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CTBA360G - SLDANTCTY  - Recuperar slds anteriores a data    ³±±
±±³          ³inicial do CTY.................................... aProc[3] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360G(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CTY->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery :="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILIAL       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_CUSTO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CUSTO        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_ITEM" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_ITEM         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_CLVL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CLVL         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTY_LP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_LP           "+cTipo+CRLF
cQuery +="   @IN_DATA         Char(08),"+CRLF
cQuery +="   @OUT_ANTDEB      Float OutPut,"+CRLF
cQuery +="   @OUT_ANTCRD      Float OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Recuperar slds anteriores a debito e credito a data informada </d>
    Entrada         - <ri> @IN_FILIAL       - Filial Corrente onde buscar o sld anterior
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_CUSTO        - Custo
                           @IN_ITEM         - Item
                           @IN_CLVL         - ClVl
                           @IN_LP           - Lancto de apuracao
                           @IN_DATA         - Data
    Saida           - <o>  @OUT_ANTDEB      - sald anterior a debito
                           @OUT_ANTCRD      - sald anterior a credito  </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF
   
cQuery +="   Select @OUT_ANTDEB = CTY_ATUDEB, @OUT_ANTCRD = CTY_ATUCRD"+CRLF
cQuery +="     From "+RetSqlName("CTY")+" CTY"+CRLF
cQuery +="    Where CTY.CTY_FILIAL = @IN_FILIAL"+CRLF
cQuery +="      and CTY.CTY_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="      and CTY.CTY_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="      and CTY.CTY_CLVL   = @IN_CLVL"+CRLF
cQuery +="      and CTY.CTY_ITEM   = @IN_ITEM"+CRLF
cQuery +="      and CTY.CTY_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="      and CTY.D_E_L_E_T_ = ' '"+CRLF
cQuery +="      and CTY.CTY_DATA = (Select Max(CTY_DATA)"+CRLF
cQuery +="                           From "+RetSqlName("CTY")+" CTY2"+CRLF
cQuery +="                          Where CTY2.CTY_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                            and CTY2.CTY_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                            and CTY2.CTY_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                            and CTY2.CTY_DATA   < @IN_DATA"+CRLF
cQuery +="                            and CTY2.CTY_CLVL   = @IN_CLVL"+CRLF
cQuery +="                            and CTY2.CTY_ITEM   = @IN_ITEM"+CRLF
cQuery +="                            and CTY2.CTY_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                            and CTY2.D_E_L_E_T_ = ' ')"+CRLF
cQuery +="      and CTY.CTY_LP = (Select MAX(CTY_LP)"+CRLF
cQuery +="                          from "+RetSqlName("CTY")+" CTY3"+CRLF
cQuery +="                         Where CTY3.CTY_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                           and CTY3.CTY_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                           and CTY3.CTY_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                           and CTY3.CTY_CLVL   = @IN_CLVL"+CRLF
cQuery +="                           and CTY3.CTY_ITEM   = @IN_ITEM"+CRLF
cQuery +="                           and CTY3.CTY_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                           and CTY3.CTY_DATA   = (Select MAX(CTY_DATA) "+CRLF
cQuery +="                                                    From "+RetSqlName("CTY")+" CTY4 "+CRLF
cQuery +="                                                   Where CTY4.CTY_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                                                     and CTY4.CTY_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                                                     and CTY4.CTY_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                                                     and CTY4.CTY_CLVL   = @IN_CLVL"+CRLF
cQuery +="                                                     and CTY4.CTY_ITEM   = @IN_ITEM"+CRLF
cQuery +="                                                     and CTY4.CTY_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                                                     and CTY4.CTY_DATA   < @IN_DATA"+CRLF
cQuery +="                                                     and CTY4.D_E_L_E_T_ = ' ' )"+CRLF
cQuery +="                             and CTY3.D_E_L_E_T_ = ' ')"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   If @OUT_ANTDEB is null select @OUT_ANTDEB = 0"+CRLF
cQuery +="   If @OUT_ANTCRD is null select @OUT_ANTCRD = 0"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0012+cProc)  //'CTBA360G - A query para recuperar slds anteriores do CTY nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0013+cProc)  //"CTBA360G - Erro na criacao da proc recuperar slds anteriores do CTY: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360F  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CTBA360F - SLDANTCTX  - Recuperar slds anteriores a data    ³±±
±±³          ³inicial do CTX.................................... aProc[4] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360F(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CTX->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery :="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILIAL       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_ITEM" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_ITEM         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_CLVL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CLVL         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTX_LP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_LP           "+cTipo+CRLF
cQuery +="   @IN_DATA         Char(08),"+CRLF
cQuery +="   @OUT_ANTDEB      Float OutPut,"+CRLF
cQuery +="   @OUT_ANTCRD      Float OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Recuperar slds anteriores a debito e credito a data inicial </d>
    Entrada         - <ri> @IN_FILIAL       - Filial Corrente onde buscar o sld anterior
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_ITEM         - Item
                           @IN_CLVL         - ClVl
                           @IN_LP           - Lancto de Apuracao
                           @IN_DATA         - Data
    Saida           - <o>  @OUT_ANTDEB      - sald anterior a debito
                           @OUT_ANTCRD      - sald anterior a credito  </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF
   
cQuery +="   Select @OUT_ANTDEB = CTX_ATUDEB, @OUT_ANTCRD = CTX_ATUCRD"+CRLF
cQuery +="     From "+RetSqlName("CTX")+" CTX"+CRLF
cQuery +="    Where CTX.CTX_FILIAL = @IN_FILIAL"+CRLF
cQuery +="      and CTX.CTX_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="      and CTX.CTX_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="      and CTX.CTX_CLVL   = @IN_CLVL"+CRLF
cQuery +="      and CTX.CTX_ITEM   = @IN_ITEM "+CRLF
cQuery +="      and CTX.D_E_L_E_T_ = ' '"+CRLF
cQuery +="      and CTX.CTX_DATA = (Select Max(CTX_DATA)"+CRLF
cQuery +="                           From "+RetSqlName("CTX")+" CTX2"+CRLF
cQuery +="                          Where CTX2.CTX_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                            and CTX2.CTX_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                            and CTX2.CTX_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                            and CTX2.CTX_DATA   < @IN_DATA"+CRLF
cQuery +="                            and CTX2.CTX_CLVL   = @IN_CLVL"+CRLF
cQuery +="                            and CTX2.CTX_ITEM   = @IN_ITEM"+CRLF
cQuery +="                            and CTX2.D_E_L_E_T_ = ' ')"+CRLF
cQuery +="      and CTX.CTX_LP = (Select MAX(CTX_LP)"+CRLF
cQuery +="                          from "+RetSqlName("CTX")+" CTX3"+CRLF
cQuery +="                         Where CTX3.CTX_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                           and CTX3.CTX_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                           and CTX3.CTX_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                           and CTX3.CTX_CLVL   = @IN_CLVL"+CRLF
cQuery +="                           and CTX3.CTX_ITEM   = @IN_ITEM"+CRLF
cQuery +="                           and CTX3.CTX_DATA   = (Select MAX(CTX_DATA) "+CRLF
cQuery +="                                                    From "+RetSqlName("CTX")+" CTX4 "+CRLF
cQuery +="                                                   Where CTX4.CTX_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                                                     and CTX4.CTX_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                                                     and CTX4.CTX_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                                                     and CTX4.CTX_CLVL   = @IN_CLVL"+CRLF
cQuery +="                                                     and CTX4.CTX_ITEM   = @IN_ITEM"+CRLF
cQuery +="                                                     and CTX4.CTX_DATA   < @IN_DATA"+CRLF
cQuery +="                                                     and CTX4.D_E_L_E_T_ = ' ' )"+CRLF
cQuery +="                           and CTX3.D_E_L_E_T_ = ' ')"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   If @OUT_ANTDEB is null select @OUT_ANTDEB = 0"+CRLF
cQuery +="   If @OUT_ANTCRD is null select @OUT_ANTCRD = 0"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0014+cProc)  //'CTBA360F - A query para recuperar slds anteriores do CTX nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0015+cProc)  //"CTBA360F - Erro na criacao da proc recuperar slds anteriores do CTX: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360E  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CTBA360E - SLDANTCTW  - Recuperar slds anteriores a data    ³±±
±±³          ³inicial do CTW.................................... aProc[5] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360E(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CTW->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery :="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILIAL       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_CUSTO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CUSTO        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_CLVL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CLVL         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTW_LP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_LP           "+cTipo+CRLF
cQuery +="   @IN_DATA         Char(08),"+CRLF
cQuery +="   @OUT_ANTDEB      Float  OutPut,"+CRLF
cQuery +="   @OUT_ANTCRD      Float  OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Recuperar slds anteriores a debito e credito a data inicial </d>
    Entrada         - <ri> @IN_FILIAL       - Filial Corrente onde buscar o sld anterior
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_CUSTO        - CCusto
                           @IN_CLVL         - ClVl
                           @IN_LP          - Lancto de Apuracao
                           @IN_DATA         - Data
    Saida           - <o>  @OUT_ANTDEB      - sald anterior a debito
                           @OUT_ANTCRD      - sald anterior a credito  </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF
   
cQuery +="   Select @OUT_ANTDEB = CTW_ATUDEB, @OUT_ANTCRD = CTW_ATUCRD"+CRLF
cQuery +="     From "+RetSqlName("CTW")+" CTW"+CRLF
cQuery +="    Where CTW.CTW_FILIAL = @IN_FILIAL"+CRLF
cQuery +="      and CTW.CTW_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="      and CTW.CTW_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="      and CTW.CTW_CLVL   = @IN_CLVL"+CRLF
cQuery +="      and CTW.CTW_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="      and CTW.D_E_L_E_T_ = ' '"+CRLF
cQuery +="      and CTW.CTW_DATA = (Select Max(CTW_DATA)"+CRLF
cQuery +="                           From "+RetSqlName("CTW")+" CTW2"+CRLF
cQuery +="		          			Where CTW2.CTW_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                            and CTW2.CTW_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                            and CTW2.CTW_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                            and CTW2.CTW_DATA   < @IN_DATA"+CRLF
cQuery +="                            and CTW2.CTW_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                            and CTW2.CTW_CLVL   = @IN_CLVL"+CRLF
cQuery +="                            and CTW2.D_E_L_E_T_ = ' ')"+CRLF
cQuery +="      and CTW.CTW_LP = (Select MAX(CTW_LP)"+CRLF
cQuery +="                          from "+RetSqlName("CTW")+" CTW3"+CRLF
cQuery +="                         Where CTW3.CTW_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                           and CTW3.CTW_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                           and CTW3.CTW_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                           and CTW3.CTW_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                           and CTW3.CTW_CLVL   = @IN_CLVL"+CRLF
cQuery +="                           and CTW3.CTW_DATA   = (Select MAX(CTW_DATA) "+CRLF
cQuery +="                                                    From "+RetSqlName("CTW")+" CTW4 "+CRLF
cQuery +="                                                   Where CTW4.CTW_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                                                     and CTW4.CTW_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                                                     and CTW4.CTW_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                                                     and CTW4.CTW_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                                                     and CTW4.CTW_CLVL   = @IN_CLVL"+CRLF
cQuery +="                                                     and CTW4.CTW_DATA   < @IN_DATA"+CRLF
cQuery +="                                                     and CTW4.D_E_L_E_T_ = ' ' )"+CRLF
cQuery +="                             and CTW3.D_E_L_E_T_ = ' ')"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   If @OUT_ANTDEB is null select @OUT_ANTDEB = 0"+CRLF
cQuery +="   If @OUT_ANTCRD is null select @OUT_ANTCRD = 0"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0016+cProc)  //'CTBA360E - A query para recuperar slds anteriores do CTW nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0017+cProc)  //"CTBA360E - Erro na criacao da proc recuperar slds anteriores do CTW: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360D  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CTBA360D - SLDANTCTV  - Recuperar slds anteriores a data    ³±±
±±³          ³inicial do CTV.................................... aProc[6] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360D(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CTV->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery :="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILIAL       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_CUSTO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CUSTO        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_ITEM" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_ITEM         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTV_LP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_LP           "+cTipo+CRLF
cQuery +="   @IN_DATA         Char(08),"+CRLF
cQuery +="   @OUT_ANTDEB      Float  OutPut,"+CRLF
cQuery +="   @OUT_ANTCRD      Float  OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Recuperar slds anteriores a debito e credito a data inicial </d>
    Entrada         - <ri> @IN_FILIAL       - Filial Corrente onde buscar o sld anterior
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_CUSTO        - CCusto
                           @IN_ITEM         - Item
                           @IN_LP           - Lncto de Apuracao
                           @IN_DATA         - Data
    Saida           - <o>  @OUT_ANTDEB      - sald anterior a debito
                           @OUT_ANTCRD      - sald anterior a credito  </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF
   
cQuery +="   Select @OUT_ANTDEB = CTV_ATUDEB, @OUT_ANTCRD = CTV_ATUCRD"+CRLF
cQuery +="     From "+RetSqlName("CTV")+" CTV"+CRLF
cQuery +="    Where CTV.CTV_FILIAL = @IN_FILIAL"+CRLF
cQuery +="      and CTV.CTV_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="      and CTV.CTV_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="      and CTV.CTV_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="      and CTV.CTV_ITEM   = @IN_ITEM"+CRLF
cQuery +="      and CTV.D_E_L_E_T_ = ' '"+CRLF
cQuery +="      and CTV.CTV_DATA = (Select Max(CTV_DATA)"+CRLF
cQuery +="                           From "+RetSqlName("CTV")+" CTV2"+CRLF
cQuery +="		                    Where CTV2.CTV_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                            and CTV2.CTV_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                            and CTV2.CTV_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                            and CTV2.CTV_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                            and CTV2.CTV_ITEM   = @IN_ITEM"+CRLF
cQuery +="                            and CTV2.CTV_DATA   < @IN_DATA"+CRLF
cQuery +="                            and CTV2.D_E_L_E_T_ = ' ')"+CRLF
cQuery +="      and CTV.CTV_LP = (Select MAX(CTV_LP)"+CRLF
cQuery +="                          from "+RetSqlName("CTV")+" CTV3"+CRLF
cQuery +="                         Where CTV3.CTV_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                           and CTV3.CTV_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                           and CTV3.CTV_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                           and CTV3.CTV_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                           and CTV3.CTV_ITEM   = @IN_ITEM"+CRLF
cQuery +="                           and CTV3.CTV_DATA   = (Select MAX(CTV_DATA) "+CRLF
cQuery +="                                                    From "+RetSqlName("CTV")+" CTV4 "+CRLF
cQuery +="                                                   Where CTV4.CTV_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                                                     and CTV4.CTV_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                                                     and CTV4.CTV_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                                                     and CTV4.CTV_CUSTO  = @IN_CUSTO"+CRLF
cQuery +="                                                     and CTV4.CTV_ITEM   = @IN_ITEM"+CRLF
cQuery +="                                                     and CTV4.CTV_DATA   < @IN_DATA"+CRLF
cQuery +="                                                     and CTV4.D_E_L_E_T_ = ' ' )"+CRLF
cQuery +="                             and CTV3.D_E_L_E_T_ = ' ')"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   If @OUT_ANTDEB is null select @OUT_ANTDEB = 0"+CRLF
cQuery +="   If @OUT_ANTCRD is null select @OUT_ANTCRD = 0"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0018+cProc)  //'CTBA360D - A query para recuperar slds anteriores do CTV nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0019+cProc)  //"CTBA360D - Erro na criacao da proc recuperar slds anteriores do CTV: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360C  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CTBA360C - SLDANTCTU  - Recuperar slds anteriores a data    ³±±
±±³          ³inicial do CTU.................................... aProc[7] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360C(cArq)
Local aSaveArea := GetArea()
Local cQuery    := ""
Local lRet      := .T.
Local nRet      := 0
Local cTipo     := ""
Local aCampos   := CTU->(DbStruct())
Local nPos      := 0
Local cProc     := cArq+"_"+cEmpAnt

cQuery :="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILIAL       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_CODIGO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_CODIGO       "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_IDENT" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_IDENT        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_LP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_LP           "+cTipo+CRLF
cQuery +="   @IN_DATA         Char(08),"+CRLF
cQuery +="   @OUT_ANTDEB      Float  OutPut,"+CRLF
cQuery +="   @OUT_ANTCRD      Float  OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Recuperar slds anteriores a debito e credito a data inicial </d>
    Entrada         - <ri> @IN_FILIAL       - Filial Corrente onde buscar o sld anterior
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_CUSTO        - CCusto
                           @IN_ITEM         - Item
                           @IN_LP           - Lncto de Apuracao
                           @IN_DATA         - Data
    Saida           - <o>  @OUT_ANTDEB      - sald anterior a debito
                           @OUT_ANTCRD      - sald anterior a credito  </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF
   
cQuery +="   Select @OUT_ANTDEB = CTU_ATUDEB, @OUT_ANTCRD = CTU_ATUCRD"+CRLF
cQuery +="     From "+RetSqlName("CTU")+" CTU"+CRLF
cQuery +="    Where CTU.CTU_FILIAL = @IN_FILIAL"+CRLF
cQuery +="      and CTU.CTU_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="      and CTU.CTU_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="      and CTU.CTU_CODIGO = @IN_CODIGO"+CRLF
cQuery +="      and CTU.CTU_IDENT  = @IN_IDENT"+CRLF
cQuery +="      and CTU.D_E_L_E_T_ = ' '"+CRLF
cQuery +="      and CTU.CTU_DATA = (Select Max(CTU_DATA)"+CRLF
cQuery +="                            From "+RetSqlName("CTU")+" CTU2"+CRLF
cQuery +="		                     Where CTU2.CTU_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                             and CTU2.CTU_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                             and CTU2.CTU_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                             and CTU2.CTU_CODIGO = @IN_CODIGO"+CRLF
cQuery +="                             and CTU2.CTU_IDENT  = @IN_IDENT"+CRLF
cQuery +="                             and CTU2.CTU_DATA   < @IN_DATA"+CRLF
cQuery +="                             and CTU2.D_E_L_E_T_ = ' ')"+CRLF 
cQuery +="      and CTU.CTU_LP =   (Select MAX(CTU_LP)"+CRLF
cQuery +="                            from "+RetSqlName("CTU")+" CTU3"+CRLF
cQuery +="                           Where CTU3.CTU_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                             and CTU3.CTU_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                             and CTU3.CTU_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                             and CTU3.CTU_CODIGO = @IN_CODIGO"+CRLF
cQuery +="                             and CTU3.CTU_IDENT  = @IN_IDENT"+CRLF
cQuery +="                             and CTU3.CTU_DATA   = (Select MAX(CTU_DATA) "+CRLF
cQuery +="                                                      From "+RetSqlName("CTU")+" CTU4 "+CRLF
cQuery +="                                                     Where CTU4.CTU_FILIAL = @IN_FILIAL"+CRLF
cQuery +="                                                       and CTU4.CTU_MOEDA  = @IN_MOEDA"+CRLF
cQuery +="                                                       and CTU4.CTU_TPSALD = @IN_TPSALDO"+CRLF
cQuery +="                                                       and CTU4.CTU_CODIGO = @IN_CODIGO"+CRLF
cQuery +="                                                       and CTU4.CTU_IDENT  = @IN_IDENT"+CRLF
cQuery +="                                                       and CTU4.CTU_DATA   < @IN_DATA"+CRLF
cQuery +="                                                       and CTU4.D_E_L_E_T_ = ' ' )"+CRLF
cQuery +="                             and CTU3.D_E_L_E_T_ = ' ')"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   If @OUT_ANTDEB is null select @OUT_ANTDEB = 0"+CRLF
cQuery +="   If @OUT_ANTCRD is null select @OUT_ANTCRD = 0"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0020+cProc)  //'CTBA360C - A query para recuperar slds anteriores do CTU nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0021+cProc)   //"CTBA360C - Erro na criacao da proc recuperar slds anteriores do CTU: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360B  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³cria CTBA360B - Ct360Del() - Apaga Slds da tabela destino   ³±±
±±³          ³( CTU/CTV/CTW/CTX/CTY ).......................... aProc[8]  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360B(cArq)
Local aSaveArea  := GetArea()
Local cQuery     := ""
Local lRet       := .T.
Local nRet       := 0
Local cTipo      := ""
Local aCampos    := CTU->(DbStruct())
Local nPos       := 0
Local cProc      := cArq+"_"+cEmpAnt
Local cChaveUnica:= ""

cQuery :="Create procedure "+cProc+" ("+CRLF
cQuery +="   @IN_DESTINO      char(03),"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_IDENT" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_IDENT        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_FILDE        "+cTipo+CRLF
cQuery +="   @IN_FILATE       "+cTipo+CRLF
cQuery +="   @IN_DATAMIN      Char(08),"+CRLF
cQuery +="   @IN_DATALIM      Char(08),"+CRLF
cQuery +="   @IN_LMOEDAESP    Char(01),"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery +="   @IN_TPSALDO      "+cTipo+CRLF
cQuery +="   @IN_INTEGRIDADE  Char(01),"+CRLF
cQuery +="   @IN_MVCTB190D    Char(01),"+CRLF
cQuery +="   @OUT_RESULTADO   Char(01) OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Apaga Saldos compostos das tabelas destino </d>
    Entrada         - <ri> @IN_DESTINO      - Tabela Origem dos Saldos
                           @IN_IDENT        - Identifica a tabela
                           @IN_FILDE     - Filial inicio do processamento
                           @IN_FILATE    - Filial final do processamento
                           @IN_DATAMIN      - Data Minima
                           @IN_DATALIM      - Data Limite
                           @IN_LMOEDAESP    - Moeda Especifica - '1','0' todas
                           @IN_MOEDA        - Moeda escolhida
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_INTEGRIDADE  - '1' se a integridade estiver ligada, '0' se nao estiver ligada.
                           @IN_MVCTB190D    - '1' exclui fisicamente, '0' marca como deletado </ri>
    Saida           - <o>  @OUT_RESULTADO   - Indica o termino OK da procedure </ro>
-------------------------------------------------------------------------------------- */
cQuery +="begin"+CRLF  
cQuery +="   select @OUT_RESULTADO = '0'"+CRLF
cQuery +="   If @IN_DESTINO = 'CTU' begin"+CRLF
cQuery +="      begin tran"+CRLF
cQuery +="      If @IN_MVCTB190D = '1' begin"+CRLF
         /*---------------------------------------------------------------
           Apagar os saldos a atualizar no CTU
           --------------------------------------------------------------- */
cQuery +="         If @IN_INTEGRIDADE = '1' begin"+CRLF
cQuery +="            UpDate "+RetSqlName("CTU")+CRLF
cQuery +="               Set D_E_L_E_T_ = '*'"+CRLF
cQuery +="             Where CTU_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="               and CTU_IDENT   = @IN_IDENT"+CRLF
cQuery +="               and CTU_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="               and ( ( CTU_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="               and CTU_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="               and CTU_DATA    <= @IN_DATALIM"+CRLF
cQuery +="               and D_E_L_E_T_  = ' '"+CRLF
            
cQuery +="            Delete From "+RetSqlName("CTU")+CRLF
cQuery +="                  Where CTU_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTU_IDENT   = @IN_IDENT"+CRLF
cQuery +="                    and CTU_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTU_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTU_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTU_DATA    <= @IN_DATALIM"+CRLF
cQuery +="                    and D_E_L_E_T_  = '*'"+CRLF
cQuery +="         end else begin"+CRLF
cQuery +="            Delete From "+RetSqlName("CTU")+CRLF
cQuery +="                  Where CTU_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTU_IDENT   = @IN_IDENT"+CRLF
cQuery +="                    and CTU_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTU_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTU_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTU_DATA    <= @IN_DATALIM"+CRLF
cQuery +="         End"+CRLF
cQuery +="      end else begin"+CRLF
         /*----------------------
           Marcar como deletado  
           ---------------------- */
cQuery +="         UpDate "+RetSqlName("CTU")+CRLF
cQuery +="            Set D_E_L_E_T_ = '*'"+CRLF
/* --------------------------------------------
   Verifico se existe chave unica na tabela CTU
  --------------------------------------------- */
dbSelectArea("CTU")
dbSelectArea("SX2")
dbSeek("CTU")
cChaveUnica := tcInternal(13, Alltrim(SX2->X2_ARQUIVO))
If !Empty(cChaveUnica)
	cQuery +="               , R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
EndIf
cQuery +="          Where CTU_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="            and CTU_IDENT   = @IN_IDENT"+CRLF
cQuery +="            and CTU_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="            and ( ( CTU_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="            and CTU_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="            and CTU_DATA    <= @IN_DATALIM"+CRLF
cQuery +="            and D_E_L_E_T_  = ' '"+CRLF
cQuery +="      end"+CRLF
cQuery +="      commit tran"+CRLF
cQuery +="   End"+CRLF
   
cQuery +="   If @IN_DESTINO = 'CTV' begin"+CRLF
cQuery +="      begin tran"+CRLF
cQuery +="      If @IN_MVCTB190D = '1' begin"+CRLF
         /*---------------------------------------------------------------
           Apagar os saldos a atualizar no CTV
           --------------------------------------------------------------- */
cQuery +="         If @IN_INTEGRIDADE = '1' begin"+CRLF
cQuery +="            Update "+RetSqlName("CTV")+CRLF
cQuery +="               Set D_E_L_E_T_ = '*'"+CRLF
cQuery +="             Where CTV_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="               and CTV_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="               and ( ( CTV_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="               and CTV_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="               and CTV_DATA    <= @IN_DATALIM"+CRLF
cQuery +="               and D_E_L_E_T_  = ' '"+CRLF
            
cQuery +="            Delete From "+RetSqlName("CTV")+CRLF
cQuery +="                  Where CTV_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTV_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTV_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTV_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTV_DATA    <= @IN_DATALIM"+CRLF
cQuery +="                    and D_E_L_E_T_  = '*'"+CRLF
cQuery +="         end else begin"+CRLF
cQuery +="            Delete From "+RetSqlName("CTV")+CRLF
cQuery +="                  Where CTV_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTV_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTV_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTV_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTV_DATA    <= @IN_DATALIM"+CRLF
cQuery +="         End"+CRLF
cQuery +="      end else begin"+CRLF
         /*----------------------
           Marcar como deletado  
           ---------------------- */
cQuery +="         Update "+RetSqlName("CTV")+CRLF
cQuery +="            Set D_E_L_E_T_ = '*'"+CRLF
/* --------------------------------------------
   Verifico se existe chave unica na tabela CTU
  --------------------------------------------- */
dbSelectArea("CTV")
dbSelectArea("SX2")
dbSeek("CTV")
cChaveUnica := tcInternal(13, Alltrim(SX2->X2_ARQUIVO))
If !Empty(cChaveUnica)
	cQuery +="               , R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
EndIf
cQuery +="          Where CTV_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="            and CTV_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="            and ( ( CTV_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="            and CTV_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="            and CTV_DATA    <= @IN_DATALIM"+CRLF
cQuery +="            and D_E_L_E_T_  = ' '"+CRLF
cQuery +="      end"+CRLF
cQuery +="      commit tran"+CRLF
cQuery +="   End"+CRLF
cQuery +="   If @IN_DESTINO = 'CTW' begin"+CRLF
cQuery +="      begin tran"+CRLF
cQuery +="      If @IN_MVCTB190D = '1' begin"+CRLF
         /*---------------------------------------------------------------
           Apagar os saldos a atualizar no CTW
           --------------------------------------------------------------- */
cQuery +="         If @IN_INTEGRIDADE = '1' begin"+CRLF
cQuery +="            UpDate "+RetSqlName("CTW#")+CRLF
cQuery +="               Set D_E_L_E_T_ = '*'"+CRLF
cQuery +="             Where CTW_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="               and CTW_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="               and ( ( CTW_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="               and CTW_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="               and CTW_DATA    <= @IN_DATALIM"+CRLF
cQuery +="               and D_E_L_E_T_  = ' '"+CRLF
            
cQuery +="            Delete From "+RetSqlName("CTW")+CRLF
cQuery +="                  Where CTW_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTW_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTW_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTW_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTW_DATA    <= @IN_DATALIM"+CRLF
cQuery +="                    and D_E_L_E_T_  = '*'"+CRLF
cQuery +="         end else begin"+CRLF
cQuery +="            Delete From "+RetSqlName("CTW")+CRLF
cQuery +="                  Where CTW_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTW_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTW_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTW_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTW_DATA    <= @IN_DATALIM"+CRLF
cQuery +="         end"+CRLF
cQuery +="      end else begin"+CRLF
         /*----------------------
           Marcar como deletado  
           ---------------------- */
cQuery +="         UpDate "+RetSqlName("CTW")+CRLF
cQuery +="            Set D_E_L_E_T_ = '*'"+CRLF
/* --------------------------------------------
   Verifico se existe chave unica na tabela CTU
  --------------------------------------------- */
dbSelectArea("CTW")
dbSelectArea("SX2")
dbSeek("CTW")
cChaveUnica := tcInternal(13, Alltrim(SX2->X2_ARQUIVO))
If !Empty(cChaveUnica)
	cQuery +="               , R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
EndIf
cQuery +="          Where CTW_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="            and CTW_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="            and ( ( CTW_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="            and CTW_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="            and CTW_DATA    <= @IN_DATALIM"+CRLF
cQuery +="            and D_E_L_E_T_  = ' '"+CRLF
cQuery +="      end"+CRLF
cQuery +="      commit tran"+CRLF
cQuery +="   End"+CRLF
cQuery +="   If @IN_DESTINO = 'CTX' begin"+CRLF
cQuery +="      begin tran"+CRLF
cQuery +="      If @IN_MVCTB190D = '1' begin"+CRLF
         /*---------------------------------------------------------------
           Apagar os saldos a atualizar no CTX
           --------------------------------------------------------------- */
cQuery +="         If @IN_INTEGRIDADE = '1' begin"+CRLF
cQuery +="            Update "+RetSqlName("CTX")+CRLF
cQuery +="               Set D_E_L_E_T_ = '*'"+CRLF
cQuery +="             Where CTX_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="               and CTX_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="               and ( ( CTX_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="               and CTX_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="               and CTX_DATA    <= @IN_DATALIM"+CRLF
cQuery +="               and D_E_L_E_T_  = ' '"+CRLF
            
cQuery +="            Delete From "+RetSqlName("CTX")+CRLF
cQuery +="                  Where CTX_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTX_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTX_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTX_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTX_DATA    <= @IN_DATALIM"+CRLF
cQuery +="                    and D_E_L_E_T_  = '*'"+CRLF
cQuery +="         end else begin"+CRLF
cQuery +="            Delete From "+RetSqlName("CTX")+CRLF
cQuery +="                  Where CTX_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTX_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTX_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTX_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTX_DATA    <= @IN_DATALIM"+CRLF
cQuery +="         end"+CRLF
cQuery +="      end else begin"+CRLF
         /*----------------------
           Marcar como deletado  
           ---------------------- */
cQuery +="         Update "+RetSqlName("CTX")+CRLF
cQuery +="            Set D_E_L_E_T_ = '*'"+CRLF
/* --------------------------------------------
   Verifico se existe chave unica na tabela CTU
  --------------------------------------------- */
dbSelectArea("CTX")
dbSelectArea("SX2")
dbSeek("CTX")
cChaveUnica := tcInternal(13, Alltrim(SX2->X2_ARQUIVO))
If !Empty(cChaveUnica)
	cQuery +="               , R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
EndIf
cQuery +="          Where CTX_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="            and CTX_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="            and ( ( CTX_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="            and CTX_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="            and CTX_DATA    <= @IN_DATALIM"+CRLF
cQuery +="            and D_E_L_E_T_  = ' '"+CRLF
cQuery +="      end"+CRLF
cQuery +="      commit tran"+CRLF
cQuery +="   End"+CRLF
cQuery +="   If @IN_DESTINO = 'CTY' begin"+CRLF
cQuery +="      begin tran"+CRLF
cQuery +="      If @IN_MVCTB190D = '1' begin"+CRLF
         /*---------------------------------------------------------------
           Apagar os saldos a atualizar no CTY
           --------------------------------------------------------------- */
cQuery +="         If @IN_INTEGRIDADE = '1' begin"+CRLF
cQuery +="            Update "+RetSqlName("CTY")+CRLF
cQuery +="               Set D_E_L_E_T_= '*'"+CRLF
cQuery +="             Where CTY_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="               and CTY_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="               and ( ( CTY_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="               and CTY_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="               and CTY_DATA    <= @IN_DATALIM"+CRLF
cQuery +="               and D_E_L_E_T_  = ' '"+CRLF
            
cQuery +="            Delete From "+RetSqlName("CTY")+CRLF
cQuery +="                  Where CTY_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTY_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTY_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTY_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTY_DATA    <= @IN_DATALIM"+CRLF
cQuery +="                    and D_E_L_E_T_  = '*'"+CRLF
cQuery +="         end else begin"+CRLF
cQuery +="            Delete From "+RetSqlName("CTY")+CRLF
cQuery +="                  Where CTY_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="                    and CTY_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="                    and ( ( CTY_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="                    and CTY_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="                    and CTY_DATA    <= @IN_DATALIM"+CRLF
cQuery +="         end"+CRLF
cQuery +="      end else begin"+CRLF
         /*----------------------
           Marcar como deletado  
           ---------------------- */
cQuery +="         Update "+RetSqlName("CTY")+CRLF
cQuery +="            Set D_E_L_E_T_= '*'"+CRLF
/* --------------------------------------------
   Verifico se existe chave unica na tabela CTU
  --------------------------------------------- */
dbSelectArea("CTY")
dbSelectArea("SX2")
dbSeek("CTY")
cChaveUnica := tcInternal(13, Alltrim(SX2->X2_ARQUIVO))
If !Empty(cChaveUnica)
	cQuery +="               , R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
EndIf
cQuery +="          Where CTY_FILIAL between @IN_FILDE and @IN_FILATE"+CRLF
cQuery +="            and CTY_TPSALD  = @IN_TPSALDO"+CRLF
cQuery +="            and ( ( CTY_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP <> '1' )"+CRLF
cQuery +="            and CTY_DATA    >= @IN_DATAMIN"+CRLF
cQuery +="            and CTY_DATA    <= @IN_DATALIM"+CRLF
cQuery +="            and D_E_L_E_T_  = ' '"+CRLF
cQuery +="      end"+CRLF
cQuery +="      commit tran"+CRLF
cQuery +="   End"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery +="   select @OUT_RESULTADO = '1'"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.F., cQuery)

If Empty( cQuery )
	MsgAlert(MsParseError(),STR0022+cProc)   //'CTBA360B - A query exclusao de saldos compostos nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0023+cProc)  //"CTBA360B - Erro na criacao da proc de exclusao de Saldos compostos: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBA360A  ³ Autor ³                       ³ Data ³ 21.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³cria CTBA360A Procedure pai - Ctb360SlCmp()                 ³±±
±±³          ³Atualiza os Saldos Compostos .................... aProc[9]  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome da procedure a ser criada                      ³±±
±±³          ³ExpCA = Nome das procedures dependentes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA360A(cArq, aProc)
Local aSaveArea  := GetArea()
Local cQuery     := ""
Local lRet       := .T.
Local nRet       := 0
Local cTipo      := ""
Local aCampos    := CTU->(DbStruct())
Local aCampos1   := CTI->(DbStruct())
Local nPos       := 0
Local cProc      := cArq+"_"+cEmpAnt
Local cChaveUnica:= ""
Local nPTratRec  := 0
Local nPosFim    := 0
Local cRecnotext := ""
Local nPosFim2   := 0
Local cInsertText:= ""
Local cBufferAux := ""
Local nPos3      := 0
Local xProc      :=""
Local nCaracter  := 0
Local nCnt01     := 0
Local iTrataRecno:= 0

cQuery:="Create procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIALCOR    "+cTipo+CRLF
cQuery+="   @IN_FILIALATE    "+cTipo+CRLF
cQuery+="   @IN_DATADE       Char(08),"+CRLF
cQuery+="   @IN_DATAATE      Char(08),"+CRLF
cQuery+="   @IN_LCUSTO       Char(01),"+CRLF
cQuery+="   @IN_LITEM        Char(01),"+CRLF
cQuery+="   @IN_LCLVL        Char(01),"+CRLF
cQuery+="   @IN_LMOEDAESP    Char(01),"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_TPSALDO      "+cTipo+CRLF
cQuery+="   @IN_INTEGRIDADE  Char(01),"+CRLF
cQuery+="   @IN_MVCTB190D    Char(01),"+CRLF
cQuery+="   @OUT_RESULTADO   Char(01) OutPut )"+CRLF
cQuery+="as"+CRLF
/* ------------------------------------------------------------------------------------
    Descricao       - <d>  Atualizacao de Slds Compostos </d> 
    Funcao do Siga  -      CT360SlCmp - Gravar slds compostos --> ct360grava --> GRVSLDCTU
                    -      Os slds compostos CTU, CTV, CTW, CTX e CTY são gerados a partir dos slds base ( CT3, CT4, CT7, CTI )
                           CTU - Saldos totais por entidades contábeis
                           CTV - Saldos item/ccusto
                           CTW - Saldos classe de valor/ccusto
                           CTX - Saldos classe de valor/item
                           CTY - Saldos ccusto/item
                           CT3 - Saldo base ccusto
                           CT4 - Saldo base item
                           CT7 - saldo base contas
                           CTI - saldo base classe de valor
    Entrada         - <ri> @IN_FILIALCOR    - Filial Corrente
                           @IN_FILIALATE    - Filial final do processamento
                           @IN_DATADE       - Data inico da atualizacao
                           @IN_DATAATE      - Data fim para atualizacao
                           @IN_LCUSTO       - Centro de Custo em uso
                           @IN_LITEM        - Item em uso
                           @IN_LCLVL        - Classe de Valor em uso
                           @IN_LMOEDAESP    - Moeda Especifica - '1', todas, exceto orca/o - '0'
                           @IN_MOEDA        - Moeda escolhida  - se '0', todas exceto orcamento
                           @IN_TPSALDO      - Tipos de Saldo a Repropcessar - ('1','2',..)
                           @IN_INTEGRIDADE  - '1' se a integridade estiver ligada, '0' se nao estiver ligada.
                           @IN_MVCTB190D    - '1' exclui fisicamente, '0' marca como deletado </ri>
    Saida           - <ro>  @OUT_RESULTADO   - Indica o termino OK da procedure </ro>
					1.CTBA360A   - Procedure pai - Ctb360SlCmp() - Atualiza os Saldos Compostos...... aProc[9]
				    1.1.CTBA360B - Ct360Del() - Apaga Slds da tabela destino ( CTU/CTV/CTW/CTX/CTY ). aProc[8]
			        1.2.CTBA360C - SLDANTCTU  - Recuperar slds anteriores a data inicial do CTU...... aProc[7]
			        1.2.CTBA360D - SLDANTCTV  - Recuperar slds anteriores a data inicial do CTV...... aProc[6]
			        1.2.CTBA360E - SLDANTCTW  - Recuperar slds anteriores a data inicial do CTW...... aProc[5]
			        1.2.CTBA360F - SLDANTCTX  - Recuperar slds anteriores a data inicial do CTX...... aProc[4]
			        1.2.CTBA360G - SLDANTCTY  - Recuperar slds anteriores a data inicial do CTY...... aProc[3]
			        1.2.CTBA360H - Ct360Flag  - Atualiza flag de slds compostos...................... aProc[2]
-------------------------------------------------------------------------------------- */
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cFilial_CT3 "+cTipo+CRLF
cQuery+="declare @cFilial_CT4 "+cTipo+CRLF
cQuery+="declare @cFilial_CTI "+cTipo+CRLF
cQuery+="declare @cFilial_CTU "+cTipo+CRLF
cQuery+="declare @cFilial_CTV "+cTipo+CRLF
cQuery+="declare @cFilial_CTW "+cTipo+CRLF
cQuery+="declare @cFilial_CTX "+cTipo+CRLF
cQuery+="declare @cFilial_CTY "+cTipo+CRLF
cQuery+="declare @cFILIALXX   "+cTipo+CRLF
cQuery+="declare @cFilAnt     "+cTipo+CRLF
cQuery+="declare @cAux        Char(03)"+CRLF
cQuery+="declare @cAux2       Char(03)"+CRLF
cQuery+="declare @cData       Char(08)"+CRLF
cQuery+="declare @lExec       Char(01)"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_MOEDA" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cMOEDAXX    "+cTipo+CRLF
cQuery+="declare @cMOEDAAnt   "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_TPSALD" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cTPSALDOXX  "+cTipo+CRLF
cQuery+="declare @cTPSALDOAnt "+cTipo+CRLF
nPos := Ascan( aCampos1, {|x| Alltrim(x[1]) == "CTI_CUSTO" } )
cTipo := " Char( "+StrZero(aCampos1[nPos][3],3)+" )"
cQuery+="declare @cCUSTOXX    "+cTipo+CRLF
cQuery+="declare @cCUSTOAnt   "+cTipo+CRLF
cQuery+="declare @cDATAXX     Char(08)"+CRLF
nPos := Ascan( aCampos1, {|x| Alltrim(x[1]) == "CTI_LP" } )
cTipo := " Char( "+StrZero(aCampos1[nPos][3],3)+" )"
cQuery+="declare @cLPXX       "+cTipo+CRLF
cQuery+="declare @cDTLPXX     Char(08)"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_IDENT" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cIDENTXX    "+cTipo+CRLF
cQuery+="declare @cIDENTAnt   "+cTipo+CRLF
nPos := Ascan( aCampos1, {|x| Alltrim(x[1]) == "CTI_ITEM" } )
cTipo := " Char( "+StrZero(aCampos1[nPos][3],3)+" )"
cQuery+="declare @cITEMXX     "+cTipo+CRLF
cQuery+="declare @cITEMAnt    "+cTipo+CRLF
nPos := Ascan( aCampos1, {|x| Alltrim(x[1]) == "CTI_CLVL" } )
cTipo := " Char( "+StrZero(aCampos1[nPos][3],3)+" )"
cQuery+="declare @cCLVLXX     "+cTipo+CRLF
cQuery+="declare @cCLVLAnt    "+cTipo+CRLF
cQuery+="declare @nDEBITO     Float"+CRLF
cQuery+="declare @nCREDIT     Float"+CRLF
cQuery+="declare @nAntDeb     Float"+CRLF
cQuery+="declare @nAntCrd     Float"+CRLF
cQuery+="declare @nAtuDeb     Float"+CRLF
cQuery+="declare @nAtuCrd     Float"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_STATUS" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cStatus     "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTU_SLCOMP" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cSlComp     "+cTipo+CRLF
cQuery+="declare @iRecno      Integer"+CRLF
cQuery+="declare @cDataDel    Char(08)"+CRLF
cQuery+="declare @iNroRegs    Integer"+CRLF
cQuery+="declare @iTranCount  Integer"+CRLF     // --Var.de ajuste para SQLServer e Sybase. Será trocada por Commit no CFGX051 após passar pelo Parse
cQuery+=CRLF
cQuery+="begin"+CRLF
   
cQuery+="   select @OUT_RESULTADO = '0'"+CRLF
cQuery+="   select @iNroRegs = 0"+CRLF
cQuery+="   select @lExec    = '0'"+CRLF
cQuery+="   select @cAux = 'CTU'"+CRLF
cQuery+="   exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTU OutPut"+CRLF
   /*----------------------------------------------------------------------------
     No reprocessa/o tenho só a data mínina
     ---------------------------------------------------------------------------- */
cQuery+="   If @IN_LCUSTO = '1' begin"+CRLF
cQuery+="      select @cData = @IN_DATADE"+CRLF
cQuery+="      select @cAux = 'CT3'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CT3 OutPut"+CRLF
      
cQuery+="      select @cAux  = 'CTU'"+CRLF
cQuery+="      select @cAux2 = 'CTT'"+CRLF
      /*----------------------------------------------------------------------------
        Ct360Del() - Apaga Saldos compostos das tabelas destino - EXCLUSÃO de dados do   destino ( CTT )
        ----------------------------------------------------------------------------- */
cQuery+="      EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTU, @IN_FILIALATE, @cData, @IN_DATAATE,"+CRLF
cQuery+="                     @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      select @cFilAnt     = ' '"+CRLF
cQuery+="      select @cMOEDAAnt   = ' '"+CRLF
cQuery+="      select @cTPSALDOAnt = ' '"+CRLF
cQuery+="      select @cCUSTOAnt   = ' '"+CRLF
      /*---------------------------------------------------------------
        Atualizacao das entidades do CTU - Atualizacao dos slds das Entidades
        --------------------------------------------------------------- */
cQuery+="      Declare CUR_CT360SLCMP insensitive cursor for"+CRLF
cQuery+="      Select CT3_FILIAL, CT3_MOEDA, CT3_TPSALD, CT3_CUSTO, CT3_DATA, CT3_LP, CT3_DTLP, SUM(CT3_DEBITO),  SUM( CT3_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CT3")+CRLF
cQuery+="       Where CT3_FILIAL Between @cFilial_CT3 and @IN_FILIALATE"+CRLF
cQuery+="         and ( ( CT3_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )   "+CRLF
cQuery+="         and CT3_TPSALD = @IN_TPSALDO"+CRLF
cQuery+="         and CT3_DATA  BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and CT3_CUSTO  != ' '"+CRLF
cQuery+="         and D_E_L_E_T_  = ' '"+CRLF
cQuery+="      Group by CT3_FILIAL,  CT3_MOEDA, CT3_TPSALD, CT3_CUSTO, CT3_DATA, CT3_LP, CT3_DTLP"+CRLF
cQuery+="      Order by CT3_FILIAL,  CT3_MOEDA, CT3_TPSALD, CT3_CUSTO, CT3_DATA, CT3_LP, CT3_DTLP"+CRLF
cQuery+="      for read only"+CRLF
cQuery+="      open CUR_CT360SLCMP"+CRLF
cQuery+="      fetch CUR_CT360SLCMP into @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cDATAXX, @cLPXX, @cDTLPXX, @nDEBITO, @nCREDIT"+CRLF
      
cQuery+="      select @cIDENTXX   = 'CTT'"+CRLF
cQuery+="      while (@@fetch_status = 0) begin"+CRLF
cQuery+="         If @cFilAnt = @cFILIALXX and @cMOEDAAnt = @cMOEDAXX and @cTPSALDOAnt = @cTPSALDOXX and @cCUSTOAnt = @cCUSTOXX begin"+CRLF
cQuery+="            select @nAntDeb = @nAtuDeb"+CRLF
cQuery+="            select @nAntCrd = @nAtuCrd"+CRLF
cQuery+="            select @lExec = '0'"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @lExec = '1'"+CRLF
cQuery+="            select @nAntDeb = 0"+CRLF
cQuery+="            select @nAntCrd = 0"+CRLF
cQuery+="         end"+CRLF

cQuery+="         select @iNroRegs = @iNroRegs + 1"+CRLF
cQuery+="         select @nAtuDeb = 0"+CRLF
cQuery+="         select @nAtuDeb = 0"+CRLF
cQuery+="         select @cStatus = '1'"+CRLF
cQuery+="         select @cSlComp = 'S'"+CRLF
         
cQuery+="         If @cFILIALXX = ' ' select @cFILIALXX = @cFilial_CTU"+CRLF
         /*----------------------------------------------------------------------------
           Traz o Saldo Anterior do CTU
           ---------------------------------------------------------------------------- */
cQuery+="         If @lExec = '1' begin"+CRLF
cQuery+="            Exec "+aProc[7]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cIDENTXX, @cLPXX, @cDATAXX, @nAntDeb OutPut, @nAntCrd OutPut  "+CRLF
cQuery+="         End"+CRLF
cQuery+="         select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="         select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="         select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="         select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="         select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="         select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="         select @iRecno    = 0"+CRLF
         /*------------------------------------------------------------------------------
           Atualizaçãode Saldos  no CTU
           ------------------------------------------------------------------------------ */
cQuery+="         Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="           From "+RetSqlName("CTU")+CRLF
cQuery+="          Where CTU_FILIAL = @cFILIALXX"+CRLF
cQuery+="            and CTU_IDENT  = 'CTT'"+CRLF
cQuery+="            and CTU_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="            and CTU_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="            and CTU_CODIGO = @cCUSTOXX"+CRLF
cQuery+="            and CTU_DATA   = @cDATAXX"+CRLF
cQuery+="            and CTU_LP     = @cLPXX"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF
         /*-----------------------------------
           ct360grava  - Insert/Update
           ----------------------------------- */
cQuery+="         If @iNroRegs = 1 begin"+CRLF
cQuery+="            Begin transaction"+CRLF
cQuery+="            Select @iNroRegs = @iNroRegs"+CRLF
cQuery+="         end"+CRLF
         /*-----------------------------------
           Verificar o tamanho do campo
           ----------------------------------- */
cQuery+="         If @iRecno = 0 or @iRecno is null begin"+CRLF
cQuery+="            Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTU")+CRLF
cQuery+="            select @iRecno = @iRecno + 1"+CRLF
cQuery+="            if @iRecno is Null select @iRecno = 1"+CRLF
cQuery+="            ##TRATARECNO @iRecno\"+CRLF
cQuery+="            insert into "+RetSqlName("CTU")+" ( CTU_FILIAL, CTU_IDENT,  CTU_MOEDA,  CTU_TPSALD,  CTU_CODIGO, CTU_DATA,   CTU_LP,  CTU_DTLP, CTU_STATUS, CTU_SLCOMP,"+CRLF
cQuery+="                                 CTU_DEBITO, CTU_CREDIT, CTU_ANTDEB, CTU_ANTCRD,  CTU_ATUDEB, CTU_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                       values (  @cFILIALXX, @cIDENTXX,  @cMOEDAXX,  @cTPSALDOXX, @cCUSTOXX,  @cDATAXX,   @cLPXX, @cDTLPXX,  @cStatus,  @cSlComp,"+CRLF
cQuery+="                                 @nDEBITO,   @nCREDIT,   @nAntDeb,   @nAntCrd,    @nAtuDeb,   @nAtuCrd,    @iRecno)"+CRLF
cQuery+="            ##FIMTRATARECNO"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            Update "+RetSqlName("CTU")+CRLF
cQuery+="               Set CTU_DATA   = @cDATAXX, CTU_LP     = @cLPXX,   CTU_DTLP   = @cDTLPXX, CTU_STATUS = @cStatus, CTU_SLCOMP = @cSlComp,"+CRLF
cQuery+="                   CTU_DEBITO = @nDEBITO, CTU_CREDIT = @nCREDIT, CTU_ANTDEB = @nAntDeb, CTU_ANTCRD = @nAntCrd, CTU_ATUDEB = @nAtuDeb, CTU_ATUCRD = @nAtuCrd"+CRLF
cQuery+="             Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="         end"+CRLF
cQuery+="         If @iNroRegs >= 5000 begin"+CRLF
cQuery+="            Commit Tran"+CRLF
cQuery+="            select @iNroRegs = 0"+CRLF
cQuery+="         End"+CRLF

cQuery+="         select @cFilAnt     = @cFILIALXX"+CRLF
cQuery+="         select @cMOEDAAnt   = @cMOEDAXX"+CRLF
cQuery+="         select @cTPSALDOAnt = @cTPSALDOXX"+CRLF
cQuery+="         select @cCUSTOAnt   = @cCUSTOXX"+CRLF

cQuery+="         fetch CUR_CT360SLCMP into @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cDATAXX, @cLPXX, @cDTLPXX, @nDEBITO, @nCREDIT"+CRLF
cQuery+="      End"+CRLF
cQuery+="      close CUR_CT360SLCMP"+CRLF
cQuery+="      deallocate CUR_CT360SLCMP"+CRLF
cQuery+="      If @iNroRegs > 0 begin"+CRLF
cQuery+="         select @iTranCount = 0"+CRLF
cQuery+="         Commit Tran"+CRLF
cQuery+="      End"+CRLF
      /*---------------------------------------------------------------
          - Ct360Flag - Atualiza flag de slds compostos
        --------------------------------------------------------------- */
cQuery+="      select @cAux2 = 'CT3'"+CRLF
cQuery+="      exec "+aProc[2]+" @cFilial_CT3, @IN_FILIALATE, @cAux2, @cData, @IN_DATAATE, @IN_LMOEDAESP, @IN_MOEDA, @IN_TPSALDO"+CRLF
cQuery+="   End"+CRLF
   
cQuery+="   If @IN_LITEM = '1' begin"+CRLF
cQuery+="      select @cData = @IN_DATADE"+CRLF
cQuery+="      select @cAux = 'CT4'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CT4 OutPut"+CRLF
cQuery+="      select @cAux = 'CTV'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTV OutPut"+CRLF

cQuery+="      select @cFilAnt     = ' '"+CRLF
cQuery+="      select @cMOEDAAnt   = ' '"+CRLF
cQuery+="      select @cTPSALDOAnt = ' '"+CRLF
cQuery+="      select @cCUSTOAnt   = ' '"+CRLF
cQuery+="      select @cITEMAnt   = ' '"+CRLF
cQuery+="      select @cIDENTAnt   = ' '"+CRLF
      
cQuery+="      select @cAux  = 'CTU'"+CRLF
cQuery+="      select @cAux2 = 'CTD'"+CRLF
      /*----------------------------------------------------------------------------
        EXCLUSÃO de dados do   destino ( CTU )
        ----------------------------------------------------------------------------- */
cQuery+="      EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTU, @IN_FILIALATE, @cData, @IN_DATAATE, @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      If @IN_LCUSTO = '1' begin"+CRLF
         /*----------------------------------------------------------------------------
           Se tiver Item e Centro de custo 
           EXCLUSÃO de dados do   destino ( CTV )
           ----------------------------------------------------------------------------- */
cQuery+="         select @cAux  = 'CTV'"+CRLF
cQuery+="         select @cAux2 = ' '"+CRLF
cQuery+="         EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTV, @IN_FILIALATE, @cData, @IN_DATAATE,@IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      End"+CRLF
      
cQuery+="      select @iNroRegs = 0"+CRLF
cQuery+="      Declare CUR_CT360ITEM insensitive cursor for"+CRLF
cQuery+="      Select CT4_FILIAL, 'CTU' , CT4_MOEDA, CT4_TPSALD, ' ',  CT4_ITEM, CT4_DATA, CT4_LP, CT4_DTLP, SUM(CT4_DEBITO), SUM(CT4_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CT4")+CRLF
cQuery+="       Where CT4_FILIAL between @cFilial_CT4 and @IN_FILIALATE"+CRLF
cQuery+="         and CT4_TPSALD = @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CT4_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )   "+CRLF
cQuery+="         and CT4_DATA  BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and CT4_ITEM != ' '"+CRLF
cQuery+="         and D_E_L_E_T_ = ' '"+CRLF
cQuery+="      Group By  CT4_FILIAL,  CT4_MOEDA, CT4_TPSALD, CT4_ITEM, CT4_DATA, CT4_LP, CT4_DTLP"+CRLF
cQuery+="      Union"+CRLF
cQuery+="      Select CT4_FILIAL, 'CTV', CT4_MOEDA, CT4_TPSALD, CT4_CUSTO, CT4_ITEM, CT4_DATA, CT4_LP, CT4_DTLP, SUM( CT4_DEBITO), SUM( CT4_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CT4")+CRLF
cQuery+="       Where CT4_FILIAL between @cFilial_CT4 and @IN_FILIALATE"+CRLF
cQuery+="         and CT4_TPSALD = @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CT4_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )   "+CRLF
cQuery+="         and CT4_DATA   BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and CT4_CUSTO  != ' '"+CRLF
cQuery+="         and D_E_L_E_T_  = ' '"+CRLF
cQuery+="      Group By CT4_FILIAL, CT4_MOEDA, CT4_TPSALD, CT4_ITEM, CT4_CUSTO, CT4_DATA, CT4_LP, CT4_DTLP"+CRLF
cQuery+="      Order By 1,2,3,4,5,6,7,8,9"+CRLF
cQuery+="      for read only"+CRLF
cQuery+="      open CUR_CT360ITEM"+CRLF
cQuery+="      fetch CUR_CT360ITEM into @cFILIALXX, @cIDENTXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cDATAXX, @cLPXX, @cDTLPXX, @nDEBITO, @nCREDIT"+CRLF
      
cQuery+="      while (@@fetch_status = 0) begin"+CRLF
cQuery+="         If @cFilAnt = @cFILIALXX and @cIDENTAnt = @cIDENTXX and @cMOEDAAnt = @cMOEDAXX and @cTPSALDOAnt = @cTPSALDOXX and @cCUSTOAnt = @cCUSTOXX and "+CRLF
cQuery+="            @cITEMAnt = @cITEMXX begin"+CRLF
cQuery+="            select @nAntDeb = @nAtuDeb"+CRLF
cQuery+="            select @nAntCrd = @nAtuCrd"+CRLF
cQuery+="            select @lExec = '0'"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @nAntDeb = 0"+CRLF
cQuery+="            select @nAntCrd = 0"+CRLF
cQuery+="            select @lExec = '1'"+CRLF
cQuery+="         end"+CRLF

cQuery+="         select @iNroRegs = @iNroRegs + 1"+CRLF
cQuery+="         select @cStatus = '1'"+CRLF
cQuery+="         select @cSlComp = 'S'"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTU') select @cFILIALXX = @cFilial_CTU"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTV') select @cFILIALXX = @cFilial_CTV"+CRLF
cQuery+="         If @iNroRegs = 1 begin"+CRLF
cQuery+="            Begin Transaction"+CRLF
cQuery+="            Select @iNroRegs = @iNroRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         If @cIDENTXX = 'CTU' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTU
              SLDANTCTU  - Recuperar slds a debito e credito anteriores a data inicial
              ---------------------------------------------------------------------------- */
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="            	select @cAux = 'CTD'"+CRLF
cQuery+="            	Exec "+aProc[7]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cITEMXX, @cAux, @cLPXX, @cDATAXX, @nAntDeb OutPut, @nAntCrd OutPut"+CRLF	
cQuery+="            end"+CRLF
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            /*------------------------------------------------------------------------------
              Atualizaçãode Saldos  no CTU
              ------------------------------------------------------------------------------ */
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTU")+CRLF 
cQuery+="             Where CTU_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTU_IDENT  = 'CTD'"+CRLF
cQuery+="               and CTU_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTU_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTU_CODIGO = @cITEMXX"+CRLF
cQuery+="               and CTU_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTU_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            /*-----------------------------------
              ct360grava  - Insert/Update
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTU")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               select @cAux = 'CTD'"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTU")+" ( CTU_FILIAL, CTU_IDENT,  CTU_MOEDA,  CTU_TPSALD,  CTU_CODIGO, CTU_DATA,   CTU_LP,   CTU_DTLP, CTU_STATUS, CTU_SLCOMP,"+CRLF
cQuery+="                                    CTU_DEBITO, CTU_CREDIT, CTU_ANTDEB, CTU_ANTCRD,  CTU_ATUDEB, CTU_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cAux,      @cMOEDAXX,  @cTPSALDOXX, @cITEMXX,   @cDATAXX,   @cLPXX,   @cDTLPXX, @cStatus,  @cSlComp,"+CRLF
cQuery+="                                    @nDEBITO,   @nCREDIT,   @nAntDeb,   @nAntCrd,    @nAtuDeb,   @nAtuCrd,   @iRecno )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTU")+CRLF
cQuery+="                  Set CTU_DATA = @cDATAXX, CTU_LP = @cLPXX, CTU_DTLP = @cDTLPXX, CTU_STATUS = @cStatus, CTU_SLCOMP = @cSlComp, CTU_DEBITO = @nDEBITO,"+CRLF
cQuery+="                      CTU_CREDIT = @nCREDIT, CTU_ANTDEB = @nAntDeb, CTU_ANTCRD = @nAntCrd, CTU_ATUDEB = @nAtuDeb, CTU_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
         /*------------------------------------------------------------------------------
           Atualizaçãode Saldos  no CTV
           ------------------------------------------------------------------------------ */
cQuery+="         If @cIDENTXX = 'CTV' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTV
              ---------------------------------------------------------------------------- */
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="               Exec "+aproc[6]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cLPXX, @cDATAXX, @nAntDeb OutPut, @nAntCrd OutPut"+CRLF
cQuery+="            end"+CRLF
            
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTV")+CRLF
cQuery+="             Where CTV_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTV_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTV_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTV_ITEM   = @cITEMXX"+CRLF
cQuery+="               and CTV_CUSTO  = @cCUSTOXX"+CRLF
cQuery+="               and CTV_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTV_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            /*-----------------------------------
              ct360grava  - Insert/Update
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTV")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTV")+" ( CTV_FILIAL, CTV_MOEDA,  CTV_TPSALD,  CTV_CUSTO,  CTV_ITEM,   CTV_DATA,   CTV_LP, CTV_DTLP, CTV_STATUS, CTV_SLCOMP,"+CRLF
cQuery+="                                    CTV_DEBITO, CTV_CREDIT, CTV_ANTDEB,  CTV_ANTCRD, CTV_ATUDEB, CTV_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cMOEDAXX,  @cTPSALDOXX, @cCUSTOXX,  @cITEMXX,   @cDATAXX,   @cLPXX, @cDTLPXX,   @cStatus,  @cSlComp,"+CRLF
cQuery+="                                    @nDEBITO,   @nCREDIT,   @nAntDeb,    @nAntCrd,   @nAtuDeb,   @nAtuCrd,   @iRecno  )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTV")+CRLF
cQuery+="                  Set CTV_DATA   = @cDATAXX,CTV_LP     = @cLPXX,   CTV_DTLP   = @cDTLPXX, CTV_STATUS = @cStatus, CTV_SLCOMP = @cSlComp, CTV_DEBITO = @nDEBITO,"+CRLF
cQuery+="                      CTV_CREDIT = @nCREDIT,CTV_ANTDEB = @nAntDeb, CTV_ANTCRD = @nAntCrd, CTV_ATUDEB = @nAtuDeb, CTV_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
cQuery+="         If @iNroRegs >= 5000 begin"+CRLF
cQuery+="            Commit Tran"+CRLF
cQuery+="            select @iNroRegs = 0"+CRLF
cQuery+="         End"+CRLF

cQuery+="         select @cFilAnt     = @cFILIALXX"+CRLF
cQuery+="         select @cMOEDAAnt   = @cMOEDAXX"+CRLF
cQuery+="         select @cTPSALDOAnt = @cTPSALDOXX"+CRLF
cQuery+="         select @cCUSTOAnt   = @cCUSTOXX"+CRLF
cQuery+="         select @cITEMAnt    = @cITEMXX"+CRLF
cQuery+="         select @cIDENTAnt   = @cIDENTXX"+CRLF

cQuery+="         fetch CUR_CT360ITEM into @cFILIALXX, @cIDENTXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cDATAXX, @cLPXX, @cDTLPXX, @nDEBITO, @nCREDIT"+CRLF
cQuery+="      end"+CRLF
cQuery+="      close CUR_CT360ITEM"+CRLF
cQuery+="      deallocate CUR_CT360ITEM"+CRLF
      
cQuery+="      If @iNroRegs > 0 begin"+CRLF
cQuery+="         select @iTranCount = 0"+CRLF
cQuery+="         Commit Tran"+CRLF
cQuery+="      End"+CRLF
      /*---------------------------------------------------------------
         - Ct360Flag - Atualiza flag de slds compostos
        --------------------------------------------------------------- */
cQuery+="      select @cAux2 = 'CT4'"+CRLF
cQuery+="      exec "+aproc[2]+" @cFilial_CT4, @IN_FILIALATE, @cAux2, @cData, @IN_DATAATE, @IN_LMOEDAESP, @IN_MOEDA, @IN_TPSALDO"+CRLF
cQuery+="   End"+CRLF
   
cQuery+="   If @IN_LCLVL = '1' begin
cQuery+="      select @cData = @IN_DATADE"+CRLF
cQuery+="      select @cAux = 'CTI'
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTI OutPut
cQuery+="      select @cAux = 'CTX'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTX OutPut"+CRLF
cQuery+="      select @cAux = 'CTY'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTY OutPut"+CRLF
cQuery+="      select @cAux = 'CTW'"+CRLF
cQuery+="      exec "+aProc[1]+" @cAux, @IN_FILIALCOR, @cFilial_CTW OutPut"+CRLF
       
cQuery+="      select @cAux  = 'CTU'"+CRLF
cQuery+="      select @cAux2 = 'CTH'"+CRLF
cQuery+="      select @iNroRegs = 0"+CRLF
      /*----------------------------------------------------------------------------
        EXCLUSAO de dados do   destino ( CTU )
        ----------------------------------------------------------------------------- */
cQuery+="      EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTU, @IN_FILIALATE, @cData, @IN_DATAATE,"+CRLF
cQuery+="                     @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
      /*----------------------------------------------------------------------------
        EXCLUSÃO de dados do   destino ( CTW )
        Se existir Clvl e Custo zero CTW
        ----------------------------------------------------------------------------- */
cQuery+="      If @IN_LCUSTO = '1' begin"+CRLF
cQuery+="         select @cAux  = 'CTW'"+CRLF
cQuery+="         select @cAux2 = ' '"+CRLF
cQuery+="         EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTW, @IN_FILIALATE, @cData, @IN_DATAATE,"+CRLF
cQuery+="                        @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      End"+CRLF
      /*----------------------------------------------------------------------------
        EXCLUSÃO de dados do   destino ( CTX )
        Se existir Clvl e item zero CTX
        ----------------------------------------------------------------------------- */
cQuery+="      If @IN_LITEM = '1' begin"+CRLF
cQuery+="         select @cAux  = 'CTX'"+CRLF
cQuery+="         select @cAux2 = ' '"+CRLF
cQuery+="         EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTX, @IN_FILIALATE, @cData, @IN_DATAATE,"+CRLF
cQuery+="                        @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      End"+CRLF
      /*----------------------------------------------------------------------------
        EXCLUSÃO de dados do   destino ( CTY )
        Se existir Clvl, Custo e Item zero CTY
        ----------------------------------------------------------------------------- */
cQuery+="      If @IN_LCUSTO = '1' AND @IN_LITEM = '1' begin"+CRLF
cQuery+="         select @cAux  = 'CTY'"+CRLF
cQuery+="         select @cAux2 = ' '"+CRLF
         
cQuery+="         EXEC "+aProc[8]+" @cAux, @cAux2, @cFilial_CTY, @IN_FILIALATE, @cData, @IN_DATAATE,"+CRLF
cQuery+="                        @IN_LMOEDAESP,@IN_MOEDA, @IN_TPSALDO, @IN_INTEGRIDADE, @IN_MVCTB190D, @OUT_RESULTADO OutPut"+CRLF
cQuery+="      End"+CRLF
cQuery+="      select @cFilAnt     = ' '"+CRLF
cQuery+="      select @cMOEDAAnt   = ' '"+CRLF
cQuery+="      select @cTPSALDOAnt = ' '"+CRLF
cQuery+="      select @cCUSTOAnt   = ' '"+CRLF
cQuery+="      select @cITEMAnt    = ' '"+CRLF
cQuery+="      select @cCLVLAnt    = ' '"+CRLF
cQuery+="      select @cIDENTAnt   = ' '"+CRLF
      /*---------------------------------------------------------------
        Atualizacao das entidades do CTU
           - Atualizacao dos slds das Entidades
        --------------------------------------------------------------- */
cQuery+="      Declare CUR_CT360CLVL insensitive cursor for"+CRLF
cQuery+="      Select CTI_FILIAL, 'CTU', CTI_MOEDA, CTI_TPSALD, ' ', ' ',"+CRLF
cQuery+="             CTI_CLVL, CTI_DATA, CTI_LP, CTI_DTLP, SUM(CTI_DEBITO), SUM(CTI_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CTI")+CRLF
cQuery+="       Where CTI_FILIAL between @cFilial_CTI and @IN_FILIALATE"+CRLF
cQuery+="         and CTI_TPSALD= @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CTI_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )"+CRLF
cQuery+="         and CTI_DATA  BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and CTI_CLVL != ' '"+CRLF
cQuery+="         and D_E_L_E_T_ = ' '"+CRLF
cQuery+="      Group by CTI_FILIAL, CTI_MOEDA,CTI_TPSALD,CTI_CLVL,CTI_DATA,CTI_DTLP,CTI_LP"+CRLF
cQuery+="      Union"+CRLF
cQuery+="      Select CTI_FILIAL, 'CTW', CTI_MOEDA, CTI_TPSALD, CTI_CUSTO, ' ',"+CRLF
cQuery+="             CTI_CLVL, CTI_DATA, CTI_LP, CTI_DTLP, SUM(CTI_DEBITO), SUM(CTI_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CTI")+CRLF
cQuery+="       Where CTI_FILIAL between @cFilial_CTI and @IN_FILIALATE"+CRLF
cQuery+="         and CTI_TPSALD= @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CTI_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )"+CRLF
cQuery+="         and CTI_CUSTO != ' '"+CRLF
cQuery+="         and CTI_DATA  BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and D_E_L_E_T_ = ' '"+CRLF
cQuery+="      Group by CTI_FILIAL, CTI_MOEDA,CTI_TPSALD,CTI_CLVL,CTI_CUSTO,CTI_DATA, CTI_DTLP, CTI_LP"+CRLF
cQuery+="      Union"+CRLF
cQuery+="      Select CTI_FILIAL, 'CTX', CTI_MOEDA, CTI_TPSALD, ' ', CTI_ITEM,"+CRLF
cQuery+="             CTI_CLVL, CTI_DATA,CTI_LP, CTI_DTLP, SUM(CTI_DEBITO), SUM(CTI_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CTI")+CRLF
cQuery+="       Where CTI_FILIAL between @cFilial_CTI and @IN_FILIALATE"+CRLF
cQuery+="         and CTI_TPSALD= @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CTI_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )"+CRLF
cQuery+="         and CTI_ITEM != ' '"+CRLF
cQuery+="         and CTI_DATA  BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and D_E_L_E_T_ = ' '"+CRLF
cQuery+="      Group by CTI_FILIAL, CTI_MOEDA,CTI_TPSALD,CTI_CLVL,CTI_ITEM,CTI_DATA,CTI_DTLP,CTI_LP"+CRLF
cQuery+="      Union"+CRLF
cQuery+="      Select CTI_FILIAL, 'CTY', CTI_MOEDA, CTI_TPSALD, CTI_CUSTO, CTI_ITEM,"+CRLF
cQuery+="             CTI_CLVL, CTI_DATA, CTI_LP, CTI_DTLP, SUM(CTI_DEBITO), SUM(CTI_CREDIT)"+CRLF
cQuery+="        From "+RetSqlName("CTI")+CRLF
cQuery+="       Where CTI_FILIAL between @cFilial_CTI and @IN_FILIALATE"+CRLF
cQuery+="         and CTI_TPSALD= @IN_TPSALDO"+CRLF
cQuery+="         and ( ( CTI_MOEDA = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP != '1' )"+CRLF
cQuery+="         and CTI_CUSTO != ' '"+CRLF
cQuery+="         and CTI_ITEM != ' '"+CRLF
cQuery+="         and CTI_DATA BETWEEN @IN_DATADE AND @IN_DATAATE"+CRLF
cQuery+="         and D_E_L_E_T_ = ' '"+CRLF
cQuery+="      Group by CTI_FILIAL, CTI_MOEDA,CTI_TPSALD,CTI_CLVL,CTI_ITEM,CTI_CUSTO,CTI_DATA,CTI_DTLP,CTI_LP"+CRLF
cQuery+="      Order by  1,2,3,4,5,6,7,8,9,10"+CRLF
cQuery+="      for read only"+CRLF
cQuery+="      open CUR_CT360CLVL"+CRLF
cQuery+="      fetch CUR_CT360CLVL into @cFILIALXX, @cIDENTXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cCLVLXX, @cDATAXX,"+CRLF
cQuery+="                               @cLPXX,     @cDTLPXX,  @nDEBITO,  @nCREDIT"+CRLF
      
cQuery+="      while (@@fetch_status = 0) begin"+CRLF

cQuery+="         If @cFilAnt = @cFILIALXX and @cIDENTAnt = @cIDENTXX and @cMOEDAAnt = @cMOEDAXX and @cTPSALDOAnt = @cTPSALDOXX and @cCUSTOAnt = @cCUSTOXX and "+CRLF
cQuery+="            @cITEMAnt = @cITEMXX and @cCLVLAnt = @cCLVLXX begin"+CRLF
cQuery+="            select @nAntDeb = @nAtuDeb"+CRLF
cQuery+="            select @nAntCrd = @nAtuCrd"+CRLF
cQuery+="            select @lExec = '0'"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @nAntDeb = 0"+CRLF
cQuery+="            select @nAntCrd = 0"+CRLF
cQuery+="            select @lExec = '1'"+CRLF
cQuery+="         end"+CRLF

cQuery+="         select @iNroRegs = @iNroRegs + 1"+CRLF
cQuery+="         select @cStatus = '1'"+CRLF
cQuery+="         select @cSlComp = 'S'"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTU') select @cFILIALXX = @cFilial_CTU"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTW') select @cFILIALXX = @cFilial_CTW"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTX') select @cFILIALXX = @cFilial_CTX"+CRLF
cQuery+="         If (@cFILIALXX = ' ' and @cIDENTXX = 'CTY') select @cFILIALXX = @cFilial_CTY"+CRLF
         
cQuery+="         If @iNroRegs = 1 Begin"+CRLF
cQuery+="            Begin Transaction"+CRLF
cQuery+="            Select @iNroRegs = @iNroRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         If @cIDENTXX = 'CTU' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTU
              SLDANTCTU  - Recuperar slds a debito e credito anteriores a data inicial
              ---------------------------------------------------------------------------- */
cQuery+="            select @cAux = 'CTH'"+CRLF
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="               Exec "+aProc[7]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCLVLXX, @cAux, @cLPXX, @cDATAXX,"+CRLF
cQuery+="                           @nAntDeb OutPut, @nAntCrd OutPut"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            /*------------------------------------------------------------------------------
              Atualizaçãode Saldos  no CTU
              ------------------------------------------------------------------------------ */
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTU")+CRLF
cQuery+="             Where CTU_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTU_IDENT  = 'CTH'"+CRLF
cQuery+="               and CTU_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTU_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTU_CODIGO = @cCLVLXX"+CRLF
cQuery+="               and CTU_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTU_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            /*-----------------------------------
               ct360grava  - Insert/Update
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTU")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               select @cAux = 'CTH'"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTU")+" ( CTU_FILIAL, CTU_IDENT,  CTU_MOEDA,  CTU_TPSALD, CTU_CODIGO, CTU_DATA,   CTU_LP,"+CRLF
cQuery+="                                    CTU_DTLP,   CTU_STATUS, CTU_SLCOMP, CTU_DEBITO, CTU_CREDIT, CTU_ANTDEB, CTU_ANTCRD,"+CRLF
cQuery+="                                    CTU_ATUDEB, CTU_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cAux,     @cMOEDAXX, @cTPSALDOXX, @cCLVLXX, @cDATAXX, @cLPXX,"+CRLF
cQuery+="                                    @cDTLPXX,   @cStatus,  @cSlComp,  @nDEBITO,    @nCREDIT,  @nAntDeb, @nAntCrd,"+CRLF
cQuery+="                                    @nAtuDeb,   @nAtuCrd,  @iRecno )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTU")+CRLF
cQuery+="                  Set CTU_DATA   = @cDATAXX, CTU_LP     = @cLPXX,   CTU_DTLP   = @cDTLPXX,"+CRLF
cQuery+="                      CTU_STATUS = @cStatus, CTU_SLCOMP = @cSlComp, CTU_DEBITO = @nDEBITO, CTU_CREDIT = @nCREDIT,"+CRLF
cQuery+="                      CTU_ANTDEB = @nAntDeb, CTU_ANTCRD = @nAntCrd, CTU_ATUDEB = @nAtuDeb, CTU_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
         /*------------------------------------------------------------------------------
           Atualizaçãode Saldos  no CTW
           ------------------------------------------------------------------------------ */
cQuery+="         If @cIDENTXX = 'CTW' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTW
              ---------------------------------------------------------------------------- */
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="               Exec "+aproc[5]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cCLVLXX, @cLPXX, @cDATAXX,"+CRLF
cQuery+="                                 @nAntDeb OutPut, @nAntCrd OutPut"+CRLF
cQuery+="            End"+CRLF
            
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTW")+CRLF
cQuery+="             Where CTW_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTW_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTW_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTW_CLVL   = @cCLVLXX"+CRLF
cQuery+="               and CTW_CUSTO  = @cCUSTOXX"+CRLF
cQuery+="               and CTW_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTW_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            /*-----------------------------------
              ct360grava  - Insert/Update - CTW
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTW")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTW")+" ( CTW_FILIAL, CTW_MOEDA,  CTW_TPSALD, CTW_CUSTO,  CTW_CLVL,   CTW_DATA,   CTW_LP,"+CRLF
cQuery+="                                    CTW_DTLP,   CTW_STATUS, CTW_SLCOMP, CTW_DEBITO, CTW_CREDIT, CTW_ANTDEB, CTW_ANTCRD,"+CRLF
cQuery+="                                    CTW_ATUDEB, CTW_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cCLVLXX,  @cDATAXX, @cLPXX,"+CRLF
cQuery+="                                    @cDTLPXX,   @cStatus,  @cSlComp,    @nDEBITO,  @nCREDIT,  @nAntDeb, @nAntCrd,"+CRLF
cQuery+="                                    @nAtuDeb,   @nAtuCrd,  @iRecno  )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTW")+CRLF
cQuery+="                  Set CTW_DATA   = @cDATAXX, CTW_LP     = @cLPXX,   CTW_DTLP   = @cDTLPXX,"+CRLF
cQuery+="                      CTW_STATUS = @cStatus, CTW_SLCOMP = @cSlComp, CTW_DEBITO = @nDEBITO,   CTW_CREDIT = @nCREDIT,"+CRLF
cQuery+="                      CTW_ANTDEB = @nAntDeb, CTW_ANTCRD = @nAntCrd, CTW_ATUDEB = @nAtuDeb,   CTW_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
         /*------------------------------------------------------------------------------
           Atualizaçãode Saldos  no CTX
           ------------------------------------------------------------------------------ */
cQuery+="         If @cIDENTXX = 'CTX' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTX - Clvl/Item
              ---------------------------------------------------------------------------- */
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="               Exec "+aproc[4]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cITEMXX, @cCLVLXX, @cLPXX, @cDATAXX,"+CRLF
cQuery+="                              @nAntDeb OutPut, @nAntCrd OutPut"+CRLF
cQuery+="            End"+CRLF
            
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTX")+CRLF
cQuery+="             Where CTX_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTX_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTX_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTX_CLVL   = @cCLVLXX"+CRLF
cQuery+="               and CTX_ITEM   = @cITEMXX"+CRLF
cQuery+="               and CTX_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTX_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            
            /*-----------------------------------
              ct360grava  - Insert/Update - CTX
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTX")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTX")+" ( CTX_FILIAL, CTX_MOEDA,  CTX_TPSALD, CTX_ITEM,   CTX_CLVL  , CTX_DATA,   CTX_LP,"+CRLF
cQuery+="                                    CTX_DTLP,   CTX_STATUS, CTX_SLCOMP, CTX_DEBITO, CTX_CREDIT, CTX_ANTDEB, CTX_ANTCRD,"+CRLF
cQuery+="                                    CTX_ATUDEB, CTX_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cITEMXX, @cCLVLXX,  @cDATAXX, @cLPXX,"+CRLF
cQuery+="                                    @cDTLPXX,   @cStatus,  @cSlComp,    @nDEBITO,  @nCREDIT,  @nAntDeb, @nAntCrd,"+CRLF
cQuery+="                                    @nAtuDeb,   @nAtuCrd,  @iRecno  )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTX")+CRLF
cQuery+="                  Set CTX_DATA   = @cDATAXX, CTX_LP     = @cLPXX,   CTX_DTLP   = @cDTLPXX,"+CRLF
cQuery+="                      CTX_STATUS = @cStatus, CTX_SLCOMP = @cSlComp, CTX_DEBITO = @nDEBITO, CTX_CREDIT = @nCREDIT,"+CRLF
cQuery+="                      CTX_ANTDEB = @nAntDeb, CTX_ANTCRD = @nAntCrd, CTX_ATUDEB = @nAtuDeb, CTX_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
         /*------------------------------------------------------------------------------
           Atualizaçãode Saldos  no CTY
           ------------------------------------------------------------------------------ */
cQuery+="         If @cIDENTXX = 'CTY' begin"+CRLF
            /*----------------------------------------------------------------------------
              Traz o Saldo Anterior do CTY - Custo/Item/ClVl
              ---------------------------------------------------------------------------- */
cQuery+="            If @lExec = '1' begin"+CRLF
cQuery+="               Exec "+aproc[3]+" @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cCLVLXX, @cLPXX, @cDATAXX,"+CRLF
cQuery+="                              @nAntDeb OutPut, @nAntCrd OutPut"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @nAntDeb = Round(@nAntDeb, 2)"+CRLF
cQuery+="            select @nAntCrd = Round(@nAntCrd, 2)"+CRLF
cQuery+="            select @nDEBITO = Round(@nDEBITO, 2)"+CRLF
cQuery+="            select @nCREDIT = Round(@nCREDIT, 2)"+CRLF
cQuery+="            select @nAtuDeb = Round(@nAntDeb + @nDEBITO, 2)"+CRLF
cQuery+="            select @nAtuCrd = Round(@nAntCrd + @nCREDIT, 2)"+CRLF
cQuery+="            select @iRecno    = 0"+CRLF
            
cQuery+="            Select @iRecno = IsNull(Min(R_E_C_N_O_), 0)"+CRLF
cQuery+="              From "+RetSqlName("CTY")+CRLF
cQuery+="             Where CTY_FILIAL = @cFILIALXX"+CRLF
cQuery+="               and CTY_MOEDA  = @cMOEDAXX"+CRLF
cQuery+="               and CTY_TPSALD = @cTPSALDOXX"+CRLF
cQuery+="               and CTY_CLVL   = @cCLVLXX"+CRLF
cQuery+="               and CTY_ITEM   = @cITEMXX"+CRLF
cQuery+="               and CTY_CUSTO  = @cCUSTOXX"+CRLF
cQuery+="               and CTY_DATA   = @cDATAXX"+CRLF
cQuery+="               and CTY_LP     = @cLPXX"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
            
            /*-----------------------------------
              ct360grava  - Insert/Update - CTY
              ----------------------------------- */
cQuery+="            If @iRecno = 0 begin"+CRLF
cQuery+="               Select @iRecno = Max(R_E_C_N_O_) From "+RetSqlName("CTY")+CRLF
cQuery+="               select @iRecno = @iRecno + 1"+CRLF
cQuery+="               if @iRecno is Null or @iRecno = 0 select @iRecno = 1"+CRLF
cQuery+="               ##TRATARECNO @iRecno\"+CRLF
cQuery+="               insert into "+RetSqlName("CTY")+" ( CTY_FILIAL, CTY_MOEDA,  CTY_TPSALD, CTY_CUSTO,  CTY_ITEM,   CTY_CLVL  , CTY_DATA,   CTY_LP,"+CRLF
cQuery+="                                    CTY_DTLP,   CTY_STATUS, CTY_SLCOMP, CTY_DEBITO, CTY_CREDIT, CTY_ANTDEB, CTY_ANTCRD,"+CRLF
cQuery+="                                    CTY_ATUDEB, CTY_ATUCRD, R_E_C_N_O_ )"+CRLF
cQuery+="                           values ( @cFILIALXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cCLVLXX,  @cDATAXX, @cLPXX,"+CRLF
cQuery+="                                    @cDTLPXX,   @cStatus,  @cSlComp,    @nDEBITO,  @nCREDIT,  @nAntDeb, @nAntCrd,"+CRLF
cQuery+="                                    @nAtuDeb,   @nAtuCrd,  @iRecno )"+CRLF
cQuery+="               ##FIMTRATARECNO"+CRLF
cQuery+="            end else begin"+CRLF
cQuery+="               Update "+RetSqlName("CTY")+CRLF
cQuery+="                  Set CTY_DATA   = @cDATAXX, CTY_LP     = @cLPXX,   CTY_DTLP   = @cDTLPXX,"+CRLF
cQuery+="                      CTY_STATUS = @cStatus, CTY_SLCOMP = @cSlComp, CTY_DEBITO = @nDEBITO, CTY_CREDIT = @nCREDIT,"+CRLF
cQuery+="                      CTY_ANTDEB = @nAntDeb, CTY_ANTCRD = @nAntCrd, CTY_ATUDEB = @nAtuDeb, CTY_ATUCRD = @nAtuCrd"+CRLF
cQuery+="                Where R_E_C_N_O_ = @iRecno"+CRLF
cQuery+="            end"+CRLF
cQuery+="         End"+CRLF
cQuery+="         If @iNroRegs >= 5000 begin"+CRLF
cQuery+="            Commit Tran"+CRLF
cQuery+="            select @iNroRegs = 0"+CRLF
cQuery+="         End"+CRLF

cQuery+="         select @cFilAnt     = @cFILIALXX"+CRLF
cQuery+="         select @cMOEDAAnt   = @cMOEDAXX"+CRLF
cQuery+="         select @cTPSALDOAnt = @cTPSALDOXX"+CRLF
cQuery+="         select @cCUSTOAnt   = @cCUSTOXX"+CRLF
cQuery+="         select @cITEMAnt    = @cITEMXX"+CRLF
cQuery+="         select @cCLVLAnt    = @cCLVLXX"+CRLF
cQuery+="         select @cIDENTAnt   = @cIDENTXX"+CRLF

cQuery+="         fetch CUR_CT360CLVL into @cFILIALXX, @cIDENTXX, @cMOEDAXX, @cTPSALDOXX, @cCUSTOXX, @cITEMXX, @cCLVLXX, @cDATAXX,"+CRLF
cQuery+="                                  @cLPXX,     @cDTLPXX,  @nDEBITO,  @nCREDIT"+CRLF
cQuery+="      end"+CRLF
cQuery+="      close CUR_CT360CLVL"+CRLF
cQuery+="      deallocate CUR_CT360CLVL"+CRLF
      
cQuery+="      If @iNroRegs > 0 begin"+CRLF
cQuery+="         select @iTranCount = 0"+CRLF
cQuery+="         Commit Tran"+CRLF
cQuery+="      End"+CRLF
      /*---------------------------------------------------------------
        - Ct360Flag - Atualiza flag de slds compostos
        --------------------------------------------------------------- */
cQuery+="      select @cAux2 = 'CTI'"+CRLF
cQuery+="      exec "+aproc[2]+" @cFilial_CTI, @IN_FILIALATE, @cAux2, @cData, @IN_DATAATE, @IN_LMOEDAESP, @IN_MOEDA, @IN_TPSALDO"+CRLF
cQuery+="   End"+CRLF
   /*---------------------------------------------------------------
     Se a execucao foi OK retorna '1'
     --------------------------------------------------------------- */
cQuery+="   select @OUT_RESULTADO = '1'"+CRLF
cQuery+="end"+CRLF

cQuery := CtbAjustaP(.T., cQuery, @iTrataRecno)
cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.f., cQuery, iTrataRecno)
If Empty( cQuery )
	MsgAlert(MsParseError(),STR0024+cProc)  //'CTBA360A - A query de atualiacao de saldos compostos nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		nRet := TcSqlExec(cQuery) // Cria procedure
		If nRet != 0
			If !__lBlind
				MsgAlert(STR0025+cProc)   //"CTBA360A - Erro na criacao da proc de atualizacao de Saldos compostos: "
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)
Return(lRet)
/* --------------------------------------------------------------------
Funcao xFilial para uso dentro do corpo das procedures dinamicas
Recebe como parametro as strings das variaveis da procedure a serem
utilizadas : Alias, Filial atual ou default, e filial de retorno
Retorna o corpo da xfilial a ser executado.
OUTRA OBSERVACAO : Deu erro no AS400 , nao sabemos por que. Reclama de passagem de valores null como parametro.
Nao achamos onde era, e trocamos pela query direta. Funciona, sem erro, e torna esse programa 
totalmente independente da aplicacao de procedures do padrao.
-------------------------------------------------------------------- */
STATIC Function CallXFilial(cArq)
Local aSaveArea := GetArea()
Local cProc   := cArq+"_"+cEmpAnt
Local cQuery  := ""
Local lRet    := .T.
Local aCampos := CT2->(DbStruct())
Local nPos    := 0
Local cTipo   := ""

cQuery :="Create procedure "+cProc+CRLF
cQuery +="( "+CRLF
cQuery +="  @IN_ALIAS        Char(03),"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery +="  @IN_FILIALCOR    "+cTipo+","+CRLF
cQuery +="  @OUT_FILIAL      "+cTipo+" OutPut"+CRLF
cQuery +=")"+CRLF
cQuery +="as"+CRLF

/* -------------------------------------------------------------------
    Versão      -  <v> Genérica </v>
    Assinatura  -  <a> 010 </a>
    Descricao   -  <d> Retorno o modo de acesso da tabela em questao </d>

    Entrada     -  <ri> @IN_ALIAS        - Tabela a ser verificada
                        @IN_FILIALCOR    - Filial corrente </ri>

    Saida       -  <ro> @OUT_FILIAL      - retorna a filial a ser utilizada </ro>
                   <o> brancos para modo compartilhado @IN_FILIALCOR para modo exclusivo </o>

    Responsavel :  <r> Alice Yaeko </r>
    Data        :  <dt> 14/12/10 </dt>
   
   X2_CHAVE X2_MODO X2_MODOUN X2_MODOEMP X2_TAMFIL X2_TAMUN X2_TAMEMP
   -------- ------- --------- ---------- --------- -------- ---------
   CT2      E       E         E          3.0       3.0        2.0       
      X2_CHAVE   - Tabela
      X2_MODO    - Comparti/o da Filial, 'E' exclusivo e 'C' compartilhado
      X2_MODOUN  - Comparti/o da Unidade de Negócio, 'E' exclusivo e 'C' compartilhado
      X2_MODOEMP - Comparti/o da Empresa, 'E' exclusivo e 'C' compartilhado
      X2_TAMFIL  - Tamanho da Filial
      X2_TAMUN   - Tamanho da Unidade de Negocio
      X2_TAMEMP  - tamanho da Empresa
   
   Existe hierarquia no compartilhamento das entidades filial, uni// de negocio e empresa.
   Se a Empresa for compartilhada as demais entidades DEVEM ser compartilhadas
   Compartilhamentos e tamanhos possíveis
   compartilhaemnto         tamanho ( zero ou nao zero)
   EMP UNI FIL             EMP UNI FIL
   --- --- ---             --- --- ---
    C   C   C               0   0   X   -- 1 - somente filial
    E   C   C               0   X   X   -- 2 - filial e unidade de negocio
    E   E   C               X   0   X   -- 3 - empresa e filial
    E   E   E               X   X   X   -- 4 - empresa, unidade de negocio e filial
------------------------------------------------------------------- */
cQuery +="Declare @cModo    Char( 01 )"+CRLF
cQuery +="Declare @cModoUn  Char( 01 )"+CRLF
cQuery +="Declare @cModoEmp Char( 01 )"+CRLF
cQuery +="Declare @iTamFil  Integer"+CRLF
cQuery +="Declare @iTamUn   Integer"+CRLF
cQuery +="Declare @iTamEmp  Integer"+CRLF

cQuery +="begin"+CRLF
  
cQuery +="  Select @OUT_FILIAL = ' '"+CRLF
cQuery +="  Select @cModo = ' ', @cModoUn = ' ', @cModoEmp = ' '"+CRLF
cQuery +="  Select @iTamFil = 0, @iTamUn = 0, @iTamEmp = 0"+CRLF
  
cQuery +="  Select @cModo = X2_MODO,   @cModoUn = X2_MODOUN, @cModoEmp = X2_MODOEMP,"+CRLF
cQuery +="         @iTamFil = X2_TAMFIL, @iTamUn = X2_TAMUN, @iTamEmp = X2_TAMEMP"+CRLF
cQuery +="    From SX2"+cEmpAnt+"0"+CRLF
cQuery +="   Where X2_CHAVE = @IN_ALIAS"+CRLF
cQuery +="     and D_E_L_E_T_ = ' '"+CRLF
  
  /*   SITUACAO -> 1 somente FILIAL */
cQuery +="  If ( @iTamEmp + @iTamUn + @iTamFil ) = 2 begin"+CRLF   //  -- so tem filial tam 2 sem gestao
cQuery +="    If @cModo = 'C' select @OUT_FILIAL = '  '"+CRLF
cQuery +="    else select @OUT_FILIAL = @IN_FILIALCOR"+CRLF
cQuery +="  end else begin"+CRLF
    /*  SITUACAO -> 2 UNIDADE DE NEGOCIO e FILIAL  */
cQuery +="    If @iTamEmp = 0 begin"+CRLF
cQuery +="      If @cModoUn = 'E' begin"+CRLF
cQuery +="        If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamUn)||Substring( @IN_FILIALCOR, @iTamUn + 1, @iTamFil )"+CRLF
cQuery +="        else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamUn)"+CRLF
cQuery +="      end"+CRLF
cQuery +="    end else begin"+CRLF
      /* SITUACAO -> 4 EMPRESA, UNIDADE DE NEGOCIO e FILIAL */
cQuery +="      If @iTamUn > 0 begin"+CRLF
cQuery +="        If @cModoEmp = 'E' begin"+CRLF
cQuery +="          If @cModoUn = 'E' begin"+CRLF
cQuery +="            If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring(@IN_FILIALCOR, @iTamEmp+1, @iTamUn)||Substring( @IN_FILIALCOR, @iTamEmp+@iTamUn + 1, @iTamFil )"+CRLF
cQuery +="            else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring(@IN_FILIALCOR, @iTamEmp+1, @iTamUn)"+CRLF
cQuery +="          end else begin"+CRLF
cQuery +="            select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)"+CRLF
cQuery +="          end"+CRLF
cQuery +="        end"+CRLF
cQuery +="      end else begin"+CRLF
        /*  SITUACAO -> 3 EMPRESA e FILIAL */
cQuery +="        If @cModoEmp = 'E' begin"+CRLF
cQuery +="          If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring( @IN_FILIALCOR, @iTamEmp+1, @iTamFil )"+CRLF
cQuery +="          else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)"+CRLF
cQuery +="        end"+CRLF
cQuery +="      end"+CRLF
cQuery +="    end"+CRLF
cQuery +="  end"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse( cQuery, If( Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB()) ) )
cQuery := CtbAjustaP(.F., cQuery, 0)

If Empty( cQuery )
	MsgAlert(MsParseError(),'A query da filial nao passou pelo Parse '+cProc)
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery)
		If cRet <> 0
			If !__lBlind
				MsgAlert("Erro na criacao da proc filial: "+cProc)
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf
RestArea(aSaveArea)

Return(lRet)
Static function AjtSx1_360()
Local cPergunta := "CTB360"	
Local aPergs	 := {}
	
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

Aadd(aHelpPor,"Data Incial ")		
Aadd(aHelpPor,"para o processo ")
aAdd(aPergs,{	"Da Data ?","¨De Fecha                     ","From Date                   ?","mv_ch6","D",8,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Data final para ")		
Aadd(aHelpPor,"o processo ")
aAdd(aPergs,{	"Ate a Data ?","¨A Fecha              ?","To Date              ?","mv_ch7","D",8,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

// faz o ajuste no sx1 dos arquivos
AjustaSx1( cPergunta , aPergs )

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct360ZBase  ³ Autor ³                       ³ Data ³        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ct360ZBase -Zeram Saldos                                   Ä´±±                                   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct360ZBase(nInicio,nFinal,lClvl,lItem,lCusto,cTpSald,lMoedaEsp,cFilDe,cFilAte,dDataIni,dDataFim, oObj )
Local cMoeda := If(lMoedaEsp ,Trim(mv_par05), '00')
Local iX     := 1

If lMoedaEsp  // Moeda especifica
	nInicio := 1 
	nFinal  := 1
EndIf

For iX := nInicio to nFinal
	If !lMoedaEsp
		cMoeda := StrZero(iX, 2)
	Endif
	//Chama Rotina para Zerar de Saldos Basicos.
	CtbZeraTod("CT7",lMoedaEsp,cMoeda,cTpSald,cFilDe,cFilAte,dDataIni,dDataFim,4,.f.,,oObj)
		
	// Zera Saldos de Centro de Custo
	If lCusto
		CtbZeraTod("CT3",lMoedaEsp,cMOeda,cTpSald,cFilDe,cFilAte,dDataIni,dDataFim,3,.f.,,oObj)
	EndIf
		
	// Zera Saldos de Item Contabil
	If lItem
		CtbZeraTod("CT4",lMoedaEsp,cMoeda,cTpSald,cFilDe,cFilAte,dDataIni,dDataFim,3,.f.,,oObj)
	EndIf
		
	// Zera Saldos de Classe de Valor
	If lCLVL
	CtbZeraTod("CTI",lMoedaEsp,cMoeda,cTpSald,cFilDe,cFilAte,dDataIni,dDataFim,3,.f.,,oObj)
	EndIf
		
	// Zera Saldos dos Documentos
	CtbZeraTod("CTC",lMoedaEsp,cMoeda,cTpSald,cFilDe,cFilAte,dDataIni,dDataFim,1,.F.,.T.,oObj)
	
	// Zera Saldos do Lote
	CtbZeraTod("CT6",lMoedaEsp,cMoeda,cTpsald,cFilDe,cFilAte,dDataIni,dDataFim,1,.F.,.T.,oObj)
Next

Return