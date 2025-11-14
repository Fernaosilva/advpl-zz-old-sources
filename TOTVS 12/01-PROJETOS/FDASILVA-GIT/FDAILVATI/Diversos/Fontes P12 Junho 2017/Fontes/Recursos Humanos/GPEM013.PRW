#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM013.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM013	³ Autor ³ Allyson M	                 ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ ROTINA PARA CHAMADA DO CALCULO DA DESONERACAO FOLHA	   	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Chamado   ³  Motivo da Alteracao			  	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Leandro Dr. |28/01/14|RHU210_30  |Unificao da Folha. Ver 12             	   ³±±
±±³Flavio C.   ³09/06/14³TPUOTR     ³REPLICA V11 Ajuste p/ tratar nova opcao   ³±±
±±³            ³        ³           ³preenchimento do campo X14_RECFAT.	       ³±±   
±±³Raquel Hager³16/07/14³TPXRTO     ³Replica - Integ. Faturamento.     	       ³±±
±±³Flavio Corr.³03/09/14³TQKIS1     ³Recompilar fonte - Erro Tecnologia	       ³±±
±±³Cícero Alves³26/08/15³TTF183     ³Alteração para apresentar o valor total   ³±±
±±³            ³        ³           ³com a dedução das exportações.			   ³±±
±±³Allyson M   ³14/10/15³TTLNPT     ³Ajuste p/ gravar a receita bruta na S033 e³±±
±±³            ³        ³           ³gravar a diferenca entre a receita bruta e³±±
±±³            ³        ³           ³liquida no novo campo da S033.			   ³±±
±±|Claudinei S.|30/11/16|MRH-1469   |Incluídos ajustes para empresas não estão |±±
±±|            |        |TUQEAR     |mais beneficiadas pela desoneração.       |±±
±±³Allyson M   ³20/01/17³MRH-5109   ³Ajuste p/ desoneração de 13º p/ gerar o   ³±±
±±³            ³        ³           ³registro de 13/2016 na S033 quando não    ³±±
±±³            ³        ³           ³possui integração com faturamento		   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM013() 

Local aArea			:= GetArea()
Local aButtons		:= {} 
Local aSays			:= {}
Local bProcesso 	:= { |oSelf| GPMProcessa(oSelf) }
Local cDescricao 	:= ""
Local nOpcao 		:= 0
         
Private aLog		:= {}
Private aTitle		:= {}
Private cRotSXB		:= fGetCalcRot("1") + "*" + fGetCalcRot("9") + "*" + fGetCalcRot("5") + "*" + fGetCalcRot("6") //Roteiros para filtro na consulta padroa RCHGEN
Private cPerSelSXB	:= "1" //Filtrar periodos selecionados na consulta padrao RCHGEN

cCadastro := OemToAnsi(STR0001) //"Desoneração da Folha de Pagamento"

Begin Sequence

	Pergunte("GPM013",.F.)
	cDescricao 	:= OemToAnsi(STR0002)//"Este programa atualiza, se configurado, a tabela auxiliar S033 - Faturamento Mensal com as informações da receita obtida no período. Também efetua a apuração da Contribuição Previdenciária Patronal"
	
	tNewProcess():New( "GPEM013" , cCadastro , bProcesso , cDescricao , "GPM013", , , , ,.T.,.T.  )  
	
	fMakeLog(aLog,aTitle,,,STR0006,OemToAnsi(STR0007),"M","P",,.F.) //"Desonera"##"Log de Ocorrências do Cálculo"
End Sequence

RestArea( aArea )

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ GPMProcessa ³ Autor ³ Equipe de RH    	  ³ Data ³10/09/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Confirmar as Configuracoes dos Parametros                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ GPMProcessa(oSelf)											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ Generico 												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPMProcessa(oSelf)

Local aArea			:= GetArea()
Local aAreaSM0	 	:= SM0->( GetArea() )
Local aAuxS033		:= {}
Local aCalcDes		:= {}
Local aCargFil		:= FwLoadSM0()
Local aCateg		:= {}
Local aCodFol		:= {}
Local aFilProc	 	:= {}
Local aSrcFields	:= SRC->( dbStruct() ) 
Local aSrdFields	:= SRD->( dbStruct() ) 
Local aSriFields	:= SRI->( dbStruct() ) 
Local aTab13Sal  	:= {}
Local aTabInss	 	:= {}
Local aTabS033	 	:= {}
Local aTabOner		:= {}
Local cAliasFat	 	:= ""
Local cAliasTMP 	:= "QNRO"
Local cAliasSRA		:= "SRA"
Local cAliasSRC		:= "SRC"
Local cAliasSRD		:= "SRD"
Local cAliasSRI		:= "SRI"
Local cCatQuery		:= 0
Local cProcesso		:= ""
Local cRoteiro		:= ""
Local cPeriodo		:= ""
Local cSemana		:= ""
Local cCposQuery	:= ""
Local cCateg	 	:= ""
Local cCodEmp	 	:= SM0->M0_CODIGO
Local cFilRange  	:= ""
Local cAnoMes 	 	:= ""
Local cLastFil		:= "_cLastFil"
Local cLimRef		:= Str( Val( SubStr( mv_par03, 1, 4 ) ) - 1, 4 ) + "12"
Local cMatRange	 	:= ""
Local cRecFatEmp 	:= ""
Local cRefAux		:= SubStr( mv_par03, 1, 4 ) + "11"
Local cTextoLog		:= ""
Local cTextoLog1	:= ""
Local cTipFat	 	:= ""
Local cTpC			:= ""
Local dDataPg		:= cToD("//")
Local dDataRef	 	:= cToD("//")
Local lAliqPad		:= .F.
Local lLogRec		:= .F.
Local lLogRec13		:= .F.
Local lTemClvl		:= ( SRA->( FieldPos( "RA_CLVL" ) ) != 0 )
Local lTemInssAut	:= ( SRA->( FieldPos( "RA_INSSAUT" ) ) != 0 )
Local lTemItem		:= ( SRA->( FieldPos( "RA_ITEM" ) ) != 0 )
Local cOneFol		:= ""
Local lFolha		:= .F.
Local lOnera		:= .F.
Local nPosOnera 	:= 0
Local nAliq		 	:= 0
Local nAv13Des     	:= 0
Local nAv13Resc   	:= 0
Local nBaseInss     := 0
Local nCont  		:= 0
Local nCont13		:= 0
Local nContInss		:= 0
Local nContr		:= 0
Local nContrib		:= 0
Local nFatBas    	:= 0
Local nFatExc    	:= 0
Local nFatExp    	:= 0
Local nFatRecB	 	:= 0
Local nFatRecL	 	:= 0
Local nFatRec	 	:= 0
Local nFatTot		:= 0
Local nFatTotDev	:= 0
Local nFatTotExp	:= 0
Local nFatTotLiq	:= 0
Local nField		:= 0
Local nFilial	 	:= 0
Local nPer13Sal		:= 0
Local nPerFatEmp	:= 0
Local nRecBruto		:= 0
Local nRecDes		:= 0
Local nRecOut		:= 0
Local nReg			:= 0
Local nRegProc		:= 0
Local nSalCont		:= 0
Local nSalCon13		:= 0
Local nSrcFields 	:= Len( aSrcFields )
Local nSrdFields 	:= Len( aSrdFields )
Local nSriFields 	:= Len( aSriFields )
Local nTotCLiq		:= 0
Local nTotCont		:= 0
Local nTotDev		:= 0
Local nTotExp		:= 0
Local nTotImp		:= 0
Local nTpContr	 	:= 0
Local nValor		:= 0
Local nVlAux		:= 0
Local nFatRecAux	:= 0
Local nVerFatFin 	:= 0
Local nVl13Des     	:= 0
Local nVl13Resc   	:= 0
Local nValDev 		:= 0
Local nValExp 		:= 0
Local nExpNDes 		:= 0  //exportações não desoneradas 
Local nExpDes 		:= 0  //exportações desoneradas 

Private lDissidio 	:= .F.

SetMnemonicos(xFilial("RCA"),NIL,.T.,"P_FDESFOL")
cOneFol := If(Type("P_FDESFOL") # "U", P_FDESFOL, "")

Aadd( aTitle, OemToAnsi( STR0012 ) )//"Log do Cálculo da Contribuição Previdenciária Patronal"
Aadd( aLog	, {} )
Aadd( aTitle, OemToAnsi( STR0013 ) )//"Avisos"
Aadd( aLog	, {} )
Aadd( aTitle, OemToAnsi( STR0034 ) )//"Log do Cálculo da Contribuição Previdenciária Patronal - 13º Salário"
Aadd( aLog	, {} )

cProcesso	:= mv_par01
cRoteiro	:= mv_par02
cPeriodo	:= mv_par03
cSemana		:= mv_par04
cFiliais	:= AllTrim(mv_par05)

MakeSqlExpr( "GPM013" ) //Transforma perguntas do tipo Range em expressao SQL

cFilRange  	:= mv_par05		//Range de Filiais
cMatRange	:= mv_par06		//Range de Matriculas
cCateg	 	:= mv_par07		//Categorias a serem calculadas
nVerFatFin 	:= mv_par08		//Vericar Faturamento-Financeiro (1-Nao; 2-Faturamento; 3-Financeiro; 4-Ambos)

lFolha := fGetRotOrdinar() == cRoteiro .OR. cRoteiro == fGetCalcRot("9") //Autonomo ou folha

DbSelectArea("RCH")
DbSetOrder(1)

If !(DbSeek(xFilial("RCH")+cProcesso+cPeriodo+cSemana+cRoteiro))
	Help( ,, OemToAnsi("Atenção"),, OemToAnsi("Periodo nao encontrado. Informe Processo, Roteiro, Periodo e Nro. Pagamento"), 1, 0 ) //"Atencao" ## "Periodo nao encontrado. Informe Processo, Roteiro, Periodo e Nro. Pagamento"
	Return Nil
EndIf

If !Empty(RCH->RCH_DTFECH) .or. RCH->RCH_PERSEL <> "1"
	Help( ,, OemToAnsi("Atenção"),, OemToAnsi("Periodo fechado ou  ão esta ativo. Verifique"), 1, 0 ) //"Atencao" ## "Periodo fechado ou  ão esta ativo. Verifique"
	Return Nil
EndIf

//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef := RCH->RCH_DTINI
cAnoMes	 := RCH->RCH_ANO + RCH->RCH_MES
dDataPg	 := RCH->RCH_DTPAGO

RstGpexIni()
If lFolha
	//Chama fCarrTab para carregar tabela auxiliar S033
	fCarrTab( @aTabS033, "S033", dDataRef, .T. )
Else
	//Chama fCarrTab para recarregar tabela auxiliar S033 - 13o. salario
	fCarrTab( @aTab13Sal, "S033", ,.T.,SubStr( cAnoMes, 1, 4 ) + "13" )
EndIf

//Se for calculo da folha, verificar faturamento e/ou financeiro
If lFolha .And. nVerFatFin != 1
	//Monta o array das filiais a processar.
	aEval( aCargFil, { |aCargFil| If( aCargFil[1] == cCodEmp .And. ( Empty(cFiliais) .Or. AllTrim(aCargFil[2]) $ cFiliais ), aAdd(aFilProc, { aCargFil[2] } ), Nil ) } )

	//Verifica todas as filiais que foram selecionadas no processamento, 
	//para validar se possuem registro na tabela auxiliar S033
	For nFilial := 1 To Len( aFilProc )
		//Reinicializa variaveis
		nAliq	 	:= 0
		nContr		:= 0
		nFatTot	 	:= 0
		nFatTotDev	:= 0
		nFatTotExp	:= 0
		nFatTotLiq	:= 0
		nFatRecB 	:= 0
		nFatRecL 	:= 0		
		nFatRec 	:= 0
		nFatExc 	:= 0
		nFatExp 	:= 0
		nFatBas		:= 0
		nTotCLiq 	:= 0 
		nTotCont 	:= 0 
		nTotDev 	:= 0 
		nTotExp 	:= 0 
		nTotImp 	:= 0
		nVlAux	 	:= 0 
		nFatRecAux	:= 0
		nValDev 	:= 0
		nValExp 	:= 0
		//Busca no parametro 14 se a empresa recolhe contribuicao previdenciaria sobre a receita (X14_RECFAT)
		If fInssEmp( aFilProc[nFilial, 1], @aTabInss, Nil, cAnoMes )
			//Verifica os dois tipos de contrato
			For nTpContr := 1 To 2
				cRecFatEmp 	:= aTabInss[27, nTpContr]//X14_RECFAT
				//Se recolher sobre o faturamento ou for recolhimento misto
				If cRecFatEmp $ "S*M*C"
	            	//Se nao encontrar registros para a filial, verificar as funcoes das integracoes
	            	If ( aScan( aTabS033, {|x| x[2] == aFilProc[nFilial, 1] } ) == 0 )
		            	//Se somente verifica Financeiro
		            	If nVerFatFin == 3
							//Entra na funcao do Financeiro para buscar os valores dos titulos de acordo
							//com a filial logada. A funcao nao permite passar a filial como parametro
							//entao a variavel cFilAnt sera alterada de acordo com a filial em processamento.
							//A funcao retorna o valor das receitas financeiras.					
							cSvFilAnt := cFilAnt
							cFilAnt	  := aFilProc[nFilial, 1]
							nFatTot   := FTotF100( Val( SubStr( cAnoMes, 5, 2 ) ), Val( SubStr( cAnoMes, 1, 4 ) ) )
							cFilAnt	  := cSvFilAnt
			                //Grava o registro da receito de tipo 2
							If nFatTot > 0
								fGravaS033( aFilProc[nFilial, 1], cAnoMes, Nil, "2", nFatTot, 0.00, 0.00, nFatTot, 0.00, 0.00, aTabS033 )					
							EndIf	            	
				            cTextoLog := STR0014 + SubStr( cAnoMes, 5, 2 )  +  SubStr( cAnoMes, 1, 4 ) + STR0016//"- Verifique a tabela do Financeiro FINDES"##" gravada na pasta system"
							If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
								aAdd( aLog[2], cTextoLog )
							EndIf		
		            	//Se verifica Faturamento e/ou Financeiro
		            	Else
							//Entra na funcao do Faturamento para buscar os valores das notas fiscais de saida
							//na tabela SD2 para verificar o faturamento da filial na competencia. A funcao
							//do faturamento retorna os dados gravados em um alias temporario
							cSvFilAnt := cFilAnt
							cFilAnt	  := aFilProc[nFilial, 1]
							cAliasFat := RhInssPat( SubStr(cAnoMes,5,2)+SubStr(cAnoMes,1,4), aFilProc[nFilial, 1] )
							cFilAnt	  := cSvFilAnt
							If !Empty( cAliasFat )
								dbSelectArea( cAliasFat )
								(cAliasFat)->( dbGoTop() )
								While (cAliasFat)->( !EoF() )
					                cCodAti		:= (cAliasFat)->CODATV
					                cTipFat 	:= "1"
					                nAliq		:= SpedPCCG1( cCodAti, dDataRef )
					                nFatTot 	:= (cAliasFat)->TOTAL 		// Total
					                nFatTotLiq 	:= (cAliasFat)->TOTALLIQ	// Total
					                nFatTotDev 	:= (cAliasFat)->TOTLIQDEV	// Total devolucao
					                nFatTotExp 	:= (cAliasFat)->TOTLIQEXP  	// Total exportacao
					                nFatRecB	:= (cAliasFat)->TOTCODAT	// Total do codigo de atividade bruto
					                nFatRecL	:= (cAliasFat)->TCODATLQ	// Total do codigo de atividade liquido
					                nFatExc		:= (cAliasFat)->TCATVDEV	// Total devolucoes do codigo de atividade
					                nFatExp		:= (cAliasFat)->TLQCATVEXP	// Total exportacoes do codigo de atividade
					                nFatBas 	:= (cAliasFat)->TCDEVEXP 	// Total codigo de atividade - devolucoes - exportacoes (base calculo)
                                    //Calcula a contribuicao com base na aliquota encontrada
					                If nAliq > 0
						                nContr	:= ( nFatBas * ( nAliq/100 ) )
						  			EndIf
					                //Grava a informacao do recolhimento devido na tabela auxiliar S033.
									If nFatBas > 0
										fGravaS033( aFilProc[nFilial, 1], cAnoMes, cCodAti, cTipFat, nFatBas, nAliq, nContr, nFatRecB, nFatExc, nFatExp, aTabS033, nFatRecB - nFatRecL )
										//Chama fCarrTab para recarregar tabela auxiliar S033
										aTabS033 := {}
										fCarrTab( @aTabS033, "S033", dDataRef, .T. )
									Else
									 //Senao tiver faturamento com produtos com cod atividade, mas tiver algum faturamento gravar tabela S033, com tipo 2 (produtos nao desonerados)
										If nFatTot > 0 .Or. nFatTotDev > 0 
											If Empty(cCodAti) 
												cTipFat 	:= "2"
											Else
												cTipFat 	:= "1"
											EndIf
											fGravaS033( aFilProc[nFilial, 1], cAnoMes, cCodAti, cTipFat, nFatBas, nAliq, nContr, nFatRecB, nFatExc, nFatExp, aTabS033, nFatRecB - nFatRecL )
											//Chama fCarrTab para recarregar tabela auxiliar S033
											aTabS033 := {}
											fCarrTab( @aTabS033, "S033", dDataRef, .T. )   
										EndIf
									EndIf
									
									//Caso algum Codigo de Atividade fique com valor Base zerado devido exportacoes e devolucoes, ou no caso 
									//de haver somente valores nao desonerados, o total da atividade processada sera atribuido a variavel 
									//auxiliar nFatRecAux para posterior deducao do Total Geral para que o valor da Receita Tipo 2 saia correto
									nFatRecAux += If( nFatBas == 0, nFatTotLiq, 0 )
									
									(cAliasFat)->( dbSkip() )
								End While
								//Faz a totalizacao da faturamento da filial gravadas na tabela S033
								aEval(aTabS033, {|aTabS033| If( aTabS033[2] + aTabS033[6] == aFilProc[nFilial, 1] + "1", nTotCont += aTabS033[10], Nil ) } )
								aEval(aTabS033, {|aTabS033| If( aTabS033[2] + aTabS033[6] == aFilProc[nFilial, 1] + "1", nTotCLiq += aTabS033[7], Nil ) } )
								aEval(aTabS033, {|aTabS033| If( aTabS033[2] + aTabS033[6] == aFilProc[nFilial, 1] + "1", nTotDev += aTabS033[11], Nil ) } )
								aEval(aTabS033, {|aTabS033| If( aTabS033[2] + aTabS033[6] == aFilProc[nFilial, 1] + "1", nTotExp += aTabS033[12], Nil ) } )
								If Len(aTabS033) >= 1 .And. Len(aTabS033[1]) >= 13
									aEval(aTabS033, {|aTabS033| If( aTabS033[2] + aTabS033[6] == aFilProc[nFilial, 1] + "1", nTotImp += aTabS033[13], Nil ) } )
								EndIf
								//Entra na funcao do Financeiro para buscar os valores dos titulos de acordo
								//com a filial logada. A funcao nao permite passar a filial como parametro
								//entao a variavel cFilAnt sera alterada de acordo com a filial em processamento.
								//A funcao retorna o valor da receita total.						
								If nVerFatFin == 4
									cSvFilAnt := cFilAnt
									cFilAnt	  := aFilProc[nFilial, 1]
									nVlAux    := FTotF100( Val( SubStr( cAnoMes, 5, 2 ) ), Val( SubStr( cAnoMes, 1, 4 ) ) )
									nFatTot   += nVlAux
									nFatTotLiq+= nVlAux
									cFilAnt	  := cSvFilAnt
						            cTextoLog := STR0014 + SubStr( cAnoMes, 5, 2 )  +  SubStr( cAnoMes, 1, 4 ) + STR0016//"- Verifique a tabela do Financeiro FINDES"##" gravada na pasta system"
									If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
										aAdd( aLog[2], cTextoLog )
									EndIf
								EndIf
								//Se o total de faturamento da filial for maior do que os registros gravados
								//significa que ha faturamento de atividades que nao estao enquadradas na Lei
								//Esse registro deve ser gravado na tabela auxiliar com o tipo de receita 2
								nValDev := If( nFatTotDev > nTotDev, nFatTotDev, nTotDev )
								nValExp := If( nFatTotExp > nTotExp, nFatTotExp, nTotExp )
								
								If nFatTotLiq - nFatTotDev - nFatTotExp >= nTotCLiq .And. ( ( nFatTotLiq - nTotCLiq - nFatRecAux - ( nFatTotDev - nTotDev ) - ( nFatTotExp - nTotExp ) ) > 0 .Or. ( nFatTot - nTotCont ) > 0 )
									fGravaS033( aFilProc[nFilial, 1], cAnoMes, Nil, "2", ( nFatTotLiq - nTotCLiq - nValExp - nValDev ), 0.00, 0.00, ( nFatTot - nTotCont ), ( nValDev - nTotDev ), ( nValExp - nTotExp ), aTabS033, ( nFatTot - nFatTotLiq - nTotImp ) )
								EndIf

								(cAliasFat)->( dbCloseArea() )
					            cTextoLog := STR0015 + SubStr( cAnoMes, 5, 2 )  +  SubStr( cAnoMes, 1, 4 ) + STR0016 //"- Verifique a tabela do Faturamento FATDES"##" gravada na pasta system"
								If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
									aAdd( aLog[2], cTextoLog )
								EndIf
							EndIf
						EndIf			            	
		            	//Sai do For dos tipos de contratos pois ja alimentou a S033 com os valores da competencia
		            	Exit
	            	Else
			            cTextoLog := STR0017 + aFilProc[nFilial, 1] + OemToAnsi(STR0018)//"- Filial: "##" já possui informações na tabela S033. Verifique os registros existentes."
						If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
							aAdd( aLog[2], cTextoLog )
						EndIf
	            	EndIf
				EndIf
			Next nTpContr	
		EndIf
	Next nFilial

	//Chama fCarrTab para recarregar tabela auxiliar S033
	aTabS033 := {}
	RstGpexIni()
	fCarrTab( @aTabS033, "S033", dDataRef, .T.,, .T. )
ElseIf !lFolha .And. nVerFatFin == 1 .And. Empty(aTab13Sal)
	//Faz a busca dos valores da S033 de dezembro do ano anterior até novembro do ano atual
	//para geração do registro de 13/2016 para uso no cálculo da desoneração do 13º salário
	While cRefAux >= cLimRef
		aTabS033 := {}
		fCarrTab( @aTabS033, "S033", , .T., cRefAux )
		
		For nCont := 1 To Len(aTabS033)
			If ( nPosAux := aScan(aAuxS033, {|x| x[1] + x[2] == aTabS033[nCont, 2] + aTabS033[nCont, 5] }) ) == 0
				aAdd( aAuxS033, { aTabS033[nCont, 2], aTabS033[nCont, 5], aTabS033[nCont, 7], aTabS033[nCont, 8], aTabS033[nCont, 9], aTabS033[nCont, 10], aTabS033[nCont, 11], aTabS033[nCont, 12], aTabS033[nCont, 13]  } )
			Else
				aAuxS033[nPosAux, 3] += aTabS033[nCont, 07]
				aAuxS033[nPosAux, 5] += aTabS033[nCont, 09]
				aAuxS033[nPosAux, 6] += aTabS033[nCont, 10]
				aAuxS033[nPosAux, 7] += aTabS033[nCont, 11]
				aAuxS033[nPosAux, 8] += aTabS033[nCont, 12]
				aAuxS033[nPosAux, 9] += aTabS033[nCont, 13]
			EndIf 
		Next nCont
		
		cRefAux := SubMesAno( cRefAux )	
	End While

	//Grava o registro 13/2016 na S033
	For nCont := 1 To Len(aAuxS033)
		fGravaS033( aAuxS033[nCont, 1], SubStr(cPeriodo, 1, 4) + "13", aAuxS033[nCont, 2], If(!Empty(aAuxS033[nCont, 2]), "1", "2"), aAuxS033[nCont, 3], aAuxS033[nCont, 4], aAuxS033[nCont, 5], aAuxS033[nCont, 6], aAuxS033[nCont, 7], aAuxS033[nCont, 8], aTabS033, aAuxS033[nCont, 9] )
	Next nCont	

	//Chama fCarrTab para recarregar tabela auxiliar S033 - 13o. salario
	fCarrTab( @aTab13Sal, "S033", , , SubStr( cPeriodo, 1, 4 ) + "13" )
EndIf

cAliasSRA 	:= "QSRA"
If ( Select( cAliasSRA ) > 0 )
	( cAliasSRA )->( dbCloseArea() )
EndIf 
cCposQuery 	:= "SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_CATFUNC, SRA.RA_TPCONTR"
If lTemInssAut
	cCposQuery += ", SRA.RA_INSSAUT"
EndIf
If lTemItem
	cCposQuery += ", SRA.RA_ITEM"				
EndIf
If lTemClvl
	cCposQuery += ", SRA.RA_CLVL"		
EndIf
cCposQuery := "% " + cCposQuery + " %"
cCatQuery   := "%"

For nReg := 1 to Len(cCateg) 
	If Subs(cCateg,nReg,1) # "*" .and. Subs(cCateg,nReg,1) # " "
		aAdd(aCateg,Subs(cCateg,nReg,1))
	EndIf
	cCatQuery += "'"+Subs(cCateg,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCateg)
		cCatQuery += "," 
	EndIf
Next nReg

cCatQuery += "%"

cWhere := ""

If !Empty(cFilRange)
	cWhere :=  cFilRange + " AND "
EndIf

If !Empty(cMatRange)
	cWhere += cMatRange + " AND "
EndIf

cWhere		:= "%" + cWhere + "%"

BeginSql alias cAliasSRA
	SELECT %exp:cCposQuery%
	FROM %table:SRA% SRA
	WHERE  %exp:cWhere%
		   SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) 
		       AND SRA.RA_PROCES = %exp:cProcesso%
   			   AND SRA.%notDel%
	ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
EndSql

BeginSql alias cAliasTMP
	SELECT COUNT(*) as NROREG 
	FROM %table:SRA% SRA
	WHERE  %exp:cWhere%
		   SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		       AND SRA.RA_PROCES = %exp:cProcesso%
   			   AND SRA.%notDel%
EndSql

While (cAliasTMP)->( !Eof() )
	nRegProc += (cAliasTMP)->(NROREG)
	(cAliasTMP)->( dbSkip() )
EndDo

( cAliasTMP )->( dbCloseArea() )

//Inicia a regua de processamento
oSelf:SaveLog( STR0001 + " - " + STR0008 ) //"Desoneração da Folha de Pagamento"##"Inicio do processamento"
oSelf:SetRegua1(nRegProc) 

Begin Sequence
	//Faz o While dos funcionarios selecionadas na parametrizacao
	While ( cAliasSRA )->( !EoF() )
		//Aborta o Calculo
		If oSelf:lEnd 
			Break 
		EndIf

	    //Atualiza regua de processamento
		oSelf:IncRegua1( OemToAnsi(STR0019) + ( cAliasSRA )->RA_FILIAL + " - " + ( cAliasSRA )->RA_MAT + " - " + ( cAliasSRA )->RA_NOME )//"Verificando o funcionário: "

        //Se a filial for diferente da interior, carrega codigo de verbas e parametro 14
		If cLastFil != ( cAliasSRA )->RA_FILIAL
			cLastFil := ( cAliasSRA )->RA_FILIAL
			If !FP_CODFOL( @aCodFol, ( cAliasSRA )->RA_FILIAL )
				( cAliasSRA )->( dbSkip() )
				Loop
			EndIf
			fInssEmp( ( cAliasSRA )->RA_FILIAL, @aTabInss, Nil, cAnoMes )
		EndIf
        
		If Empty(aCodFol)
			( cAliasSRA )->( dbSkip() )
		   	Loop
		EndIf
		
		//Reinicializa variaveis
		cTpC		:= If( ( cAliasSRA )->RA_TPCONTR $ " *1", "1", "2" )
		cRecFatEmp 	:= aTabInss[27, Val( cTpC )]//X14_RECFAT
		nAv13Des 	:= 0
		nAv13Resc	:= 0
		nBaseINSS	:= 0
		nSalCont    := 0
		nSalCon13	:= 0
		nValBasInss	:= 0
		nVl13Des	:= 0
		nVl13Resc	:= 0

      //Somente faz o calculo quando recolher a contribuicao previdenciaria sobre o faturamento
		If cRecFatEmp $ "S*M*C" .Or. (cPeriodo > cOneFol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cPeriodo,1,4) )

			cAliasSRC 	:= "QSRCDES"
			If ( Select( cAliasSRC ) > 0 )
				( cAliasSRC )->( dbCloseArea() )
			EndIf 
			cCposQuery := "% "
	  		For nField := 1 To nSrcFields
				cCposQuery += aSrcFields[ nField , 01 ] + ", "
			Next nField
			cCposQuery += "R_E_C_N_O_ RECNO %"
			cWhere		:=	" ( SRC.RC_FILIAL = '" + ( cAliasSRA )->RA_FILIAL + "' AND SRC.RC_MAT = '" + ( cAliasSRA )->RA_MAT + "' AND " +;
							" SRC.RC_PROCES = '" + cProcesso + "' AND SRC.RC_PERIODO = '" + cPeriodo + "' AND SRC.RC_ROTEIR = '" + cRoteiro + "' AND SRC.RC_SEMANA = '" + cSemana + "' AND " +;
							" SRC.RC_PD IN ('" + aCodFol[013,1] + "', '" + aCodFol[014,1] + "', '" + aCodFol[019,1] + "', '" + aCodFol[020,1] + "', '" + aCodFol[024,1] + "', '" +;
											aCodFol[114,1] + "', '" + aCodFol[221,1] + "', '" + aCodFol[225,1] + "', '" + aCodFol[318,1] + "', '" +;
											aCodFol[350,1] + "', '" + aCodFol[353,1] + "', '" + aCodFol[991,1] + "', '" + aCodFol[1385,1] + "' ) ) "
			cWhere		:= "%" + cWhere + "%"
			
			BeginSql alias cAliasSRC
				SELECT %exp:cCposQuery%
				FROM %table:SRC% SRC
				WHERE  %exp:cWhere%
	   				   AND SRC.%notDel%
				ORDER BY SRC.RC_FILIAL, SRC.RC_MAT, SRC.RC_PD 
			EndSql

			For nField := 1 To nSrcFields
				If !( aSrcFields[ nField , 02 ] == "C" )
					TcSetField(cAliasSRC,aSrcFields[nField,01],aSrcFields[nField,02],aSrcFields[nField,03],aSrcFields[nField,04])
				EndIf
			Next nField 
       
			//Faz o While dos lancamentos mensais do funcionario para encontrar a base de calculo
			//para apuracao da contribuicao previdenciaria
			While ( cAliasSRC )->( !EoF() )
				If lFolha
					If ( cAliasSRC )->RC_PD == aCodFol[013,1]//Sal Contr. Ate Limite Base
					    nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[014,1]//Sal Contr. Acima Limite Base
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[114,1]//13§ na Indenizacao Rescisao
						nAv13Resc  :=  Int( ( cAliasSRC )->RC_HORAS )
						nVl13Resc  :=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[221,1]//Base Inss Aut./Pro-Labore 15%
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[225,1]//Base Inss Aut./Pro-Labore 20%
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[318,1]//Salario do Mes
						dDataPg := ( cAliasSRC )->RC_DATA
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[350,1]//Base do INSS P.FISICA
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[353,1]//Base de INSS P.JURIDICA
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
						nAv13Des  :=  Int( ( cAliasSRC )->RC_HORAS )
						nVl13Des  :=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[1385,1]//Base Inss Antes Oneracao p/ 13o. Sal.
						nVl13Des +=  ( cAliasSRC )->RC_VALOR    
						lOnera := .T.                
					EndIf
				Else
					If ( cAliasSRC )->RC_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[024,1]//Parcela Final 13§ Sal
						dDataPg := ( cAliasSRC )->RC_DATA
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
						nAv13Des  :=  Int( ( cAliasSRC )->RC_VALOR )
						nVl13Des  :=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[1385,1]//Base Inss Antes Oneracao p/ 13o. Sal.
						nVl13Des +=  ( cAliasSRC )->RC_VALOR
						lOnera := .T.                    
					EndIf
				EndIf
				( cAliasSRC )->( !dbSkip() )
			End While
			
			If ( cAliasSRA )->RA_CATFUNC == "S"
				cAliasSRD 	:= "QSRDDES"
				If ( Select( cAliasSRD ) > 0 )
					( cAliasSRD )->( dbCloseArea() )
				EndIf 
				cCposQuery := "% "
		  		For nField := 1 To nSrdFields
					cCposQuery += aSrdFields[ nField , 01 ] + ", "
				Next nField
				cCposQuery += "R_E_C_N_O_ RECNO %"
				cWhere		:=	" ( SRD.RD_FILIAL = '" + ( cAliasSRA )->RA_FILIAL + "' AND SRD.RD_MAT = '" + ( cAliasSRA )->RA_MAT + "' AND "+;
								" SRD.RD_PROCES = '" + cProcesso + "' AND SRD.RD_PERIODO = '" + cPeriodo + "' AND SRD.RD_ROTEIR = '" + cRoteiro + "' AND "+;
								" SRD.RD_PD IN ('" + aCodFol[013,1] + "', '" + aCodFol[014,1] + "', '" + aCodFol[019,1] + "', '" + aCodFol[020,1] + "', '" + aCodFol[024,1] + "', '" +;
												aCodFol[114,1] + "', '" + aCodFol[221,1] + "', '" + aCodFol[225,1] + "', '" + aCodFol[318,1] + "', '" +;
												aCodFol[350,1] + "', '" + aCodFol[353,1] + "', '" + aCodFol[991,1] + "' ) ) "
				cWhere		:= "%" + cWhere + "%"
				
				BeginSql alias cAliasSRD
					SELECT %exp:cCposQuery%
					FROM %table:SRD% SRD
					WHERE  %exp:cWhere%
		   				   AND SRD.%notDel%
					ORDER BY SRD.RD_FILIAL, SRD.RD_MAT, SRD.RD_PD 
				EndSql
	
				For nField := 1 To nSrdFields
					If !( aSrdFields[ nField , 02 ] == "C" )
						TcSetField(cAliasSRD,aSrdFields[nField,01],aSrdFields[nField,02],aSrdFields[nField,03],aSrdFields[nField,04])
					EndIf
				Next nField 
				
				//Faz o While dos lancamentos mensais do funcionario para encontrar a base de calculo
				//para apuracao da contribuicao previdenciaria
				While ( cAliasSRD )->( !EoF() )
					If lFolha
						If ( cAliasSRD )->RD_PD == aCodFol[013,1]//Sal Contr. Ate Limite Base
						    nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[014,1]//Sal Contr. Acima Limite Base
							nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
							nSalCon13 +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
							nSalCon13 +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[114,1]//13§ na Indenizacao Rescisao
							nAv13Resc  :=  Int( ( cAliasSRD )->RD_HORAS )
							nVl13Resc  :=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[221,1]//Base Inss Aut./Pro-Labore 15%
							nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[225,1]//Base Inss Aut./Pro-Labore 20%
							nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[350,1]//Base do INSS P.FISICA
							nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[353,1]//Base de INSS P.JURIDICA
							nSalCont +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
							nAv13Des  :=  Int( ( cAliasSRD )->RD_HORAS )
							nVl13Des  :=  ( cAliasSRD )->RD_VALOR
						EndIf
					Else
						If ( cAliasSRD )->RD_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
							nSalCon13 +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
							nSalCon13 +=  ( cAliasSRD )->RD_VALOR
						ElseIf ( cAliasSRD )->RD_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
							nAv13Des  :=  Int( ( cAliasSRD )->RD_VALOR )
							nVl13Des  :=  ( cAliasSRD )->RD_VALOR
						EndIf
					EndIf
					( cAliasSRD )->( !dbSkip() )
				End While
			EndIf

			If lFolha	
				//Calcula a aliquota reduzida que sera aplicada na base do INSS e os valores das receitas
				aCalcDes := fPerFatEmp( cRecFatEmp, 0, aTabInss[ 1, Val( cTpC ) ], aTabS033, dDataRef )
	           	nPerFatEmp 	:= aCalcDes[1]//Aliquota reduzida
				nRecOut		:= aCalcDes[2]//Receitas de outras atividades
				nRecBruto	:= aCalcDes[3]//Receita bruta
				nRecDes		:= aCalcDes[4]//Receitas de atividades desoneradas
				nExpDes		:= aCalcDes[9]//total das exportações tipo 1
				nExpNDes	:= aCalcDes[10]//total das exportações tipo 2
				lAliqPad	:= nPerFatEmp == aTabInss[ 1, Val( cTpC ) ] //Indica que sera aplicada a aliquota padrao

				If lOnera .Or. (cRecFatEmp $ "S*M*C" .And. (cPeriodo <= cOneFol .Or. Empty(cOneFol) ))
					If cPeriodo > cOnefol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cPeriodo,1,4)
						//Carrega a tabela S033 com a data do mnemonico P_FDESFOL para encontrar o cRecFatEmp da epoca.
						fCarrTab( @aTabOner, "S033", ,.T.,cOneFol )
						nPosOnera := Ascan(aTabOner, { |X| X[6] == "2" })
						If nPosOnera > 0
							cRecFatEmp := "oM"
						Else
							cRecFatEmp := "oS"
						Endif			
					EndIf
				Endif //remover				
				
					//Cria o resumo das bases de calculo utilizadas para encontrar a aliquota reduzida no calculo misto
					If cRecFatEmp $ "M*C*oM" .And. !lLogRec
						lLogRec := .T.
						//Valida se o percentual reduzido e' maior do que zero e exibe o calculo efetuado para encontrar o %
						If nPerFatEmp > 0
							aAdd( aLog[1], OemToAnsi(STR0020) )//"Composição do cálculo para apurar a alíquota reduzida: "
							aAdd( aLog[1], OemToAnsi(STR0021) + cValToChar( Transform( nRecOut, "@E 99,999,999,999.99" ) ) )//" - Receitas de outras atividades (Tipo 2): R$ "
							aAdd( aLog[1], OemToAnsi(STR0022) + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0023) + cValToChar( Transform( nRecOut, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecOut/nRecBruto ) )//" - Receitas de outras atividades / Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0024) + cValToChar( nRecOut/nRecBruto ) )//" - Coeficiente de redução: "
							aAdd( aLog[1], OemToAnsi(STR0025) + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " %" )//" - Alíquota padrão: "
	
							If lAliqPad .And. nRecBruto == 0
								aAdd( aLog[1], OemToAnsi(STR0041) )//" - Será aplicada a Alíquota Padrão, pois não há receita bruta no mês." 
							ElseIf lAliqPad
								aAdd( aLog[1], OemToAnsi(STR0040) )//" - Será aplicada a Alíquota Padrão, pois as Receitas de atividades não desoneradas ultrapassaram o limite de 95%" 
							Else
								aAdd( aLog[1], OemToAnsi(STR0026) + cValToChar( nRecOut/nRecBruto ) + " X " + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " % = " + cValToChar( Round( nPerFatEmp * 100, 6 ) ) + " %" )//" - Coeficiente de redução X Alíquota Padrão: "
								aAdd( aLog[1], OemToAnsi(STR0027) + cValToChar( Round( nPerFatEmp * 100, 6 ) ) + " %" )//" - Alíquota reduzida: "
							EndIf
	
						//Exibe a mensagem que nao sera efetuado o calculo da contribuicao patronal sobre a folha devido o %
						Else
							nRecBruto := nRecBruto - ( nExpDes + nExpNDes )
							nRecDes   := nRecDes   - nExpDes
							aAdd( aLog[1], OemToAnsi(STR0028) + " " + OemToAnsi(STR0032) )//"Cálculo sobre a folha de pagamento NÃO será efetuado"##"pois a receita desonerada ultrapassou o limite de 95%"
							aAdd( aLog[1], OemToAnsi(STR0033) )//"em relação a receita total:"
							aAdd( aLog[1], OemToAnsi(STR0029) + cValToChar( Transform( nRecDes, "@E 99,999,999,999.99" ) ) )//" - Receitas de atividades desoneradas (Tipo 1): R$ "
							aAdd( aLog[1], OemToAnsi(STR0022) + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0030) + cValToChar( Transform( nRecDes, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecDes/nRecBruto ) )//" - Receitas de atividades desoneradas / Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0031) + cValToChar( ( nRecDes/nRecBruto ) * 100 ) + " %" )//" - Percentual: "
						EndIf
					EndIf
				
			        //Quando a empresa tiver faturamento misto, deve aplicar a aliquota reduzida no salario do mes 
			        //+ os avos de 13 adquiridos apos o inicio da desoneracao da folha
			        If cRecFatEmp $ "M*C*oM*oS" 
				        nBaseINSS := Round( nSalCont + ( nSalCon13 - nVl13Des ), 2 )
			        //Quando a empresa tiver faturamento exclusivo sobre o faturamento, nao deve calcular a
			        //contribuicao sobre a folha
			        Else
				        nBaseINSS := 0.00	        
			        EndIf

					If cRecFatEmp == "oS" .Or. cRecFatEmp == "oM"
						If cRecFatEmp == "oM"
							//Aplica a base do salario do mes na aliquota padrao
							nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
							//O valor dos avos de 13o. adquiridos na desoneracao, que tera a aliquota reduzida
							nCont13  :=  Round( nVl13Des * nPerFatEmp, 2)       
							//A contribuicao previdenciaria sera a soma dos dois calculos        
							nContrib := ( nContInss + nCont13 )
						Else
							//Caso a empresa era desonerada exclusivamente pelo faturamento o valor da contribuicao sera somente o nBaseINSS (subtrai o ID 1385)
							//Aplica a base do salario do mes na aliquota padrao
							nContrib := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
						Endif 
					Else
						//Aplica a base do salario do mes na aliquota reduzida
						nContInss := Round( nBaseINSS * nPerFatEmp, 2)
						//O valor dos avos de 13o. adquiridos antes do inicio da desoneracao tem tributacao antiga
						nCont13  :=  Round( nVl13Des * aTabInss[1, Val( cTpC )], 2 )       
						//A contribuicao previdenciaria sera a soma dos dois calculos        
						nContrib := ( nContInss + nCont13 )
					Endif
		
			        //Aplica a base do salario do mes na aliquota reduzida
					nContInss := Round( nBaseINSS * nPerFatEmp, 2)
			Else //Se for calculo sobre 2a parcela do 13o salário














				//Calcula a aliquota reduzida que sera aplicada na base do INSS e os valores das receitas
				aCalc13 	:= fPerFatEmp( cRecFatEmp, 0, aTabInss[ 1, Val( cTpC ) ], aTab13Sal, dDataRef, .T. )
	          	nPer13Sal 	:= aCalc13[5]//Aliquota reduzida
				nRecOut13	:= aCalc13[6]//Receitas de outras atividades
				nRecBru13	:= aCalc13[7]//Receita bruta
				nRecDes13	:= aCalc13[8]//Receitas de atividades desoneradas
				
				If cPeriodo > cOnefol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cPeriodo,1,4)
					//Carrega a tabela S033 com a data do parametro P_FDESFOL para encontrar o cRecFatEmp da epoca.
					fCarrTab( @aTabOner, "S033",,.T., cOneFol )
					nPosOnera := Ascan(aTabOner, { |X| X[6] == "2" })
					If nPosOnera > 0
						cRecFatEmp := "oM"
					Else
						cRecFatEmp := "oS"
					Endif			
				Endif
				
				//Cria o resumo das bases de calculo utilizadas para encontrar a aliquota reduzida no calculo misto
				If cRecFatEmp $ "M*C*oM" .And. !lLogRec13
					lLogRec13 := .T.
					//Valida se o percentual reduzido e' maior do que zero e exibe o calculo efetuado para encontrar o %
					If nPer13Sal > 0
						aAdd( aLog[3], OemToAnsi(STR0020) )//"Composição do cálculo para apurar a alíquota reduzida: "
						aAdd( aLog[3], OemToAnsi(STR0021) + cValToChar( Transform( nRecOut13, "@E 99,999,999,999.99" ) ) )//" - Receitas de outras atividades (Tipo 2): R$ "
						aAdd( aLog[3], OemToAnsi(STR0022) + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
						aAdd( aLog[3], OemToAnsi(STR0023) + cValToChar( Transform( nRecOut13, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecOut13/nRecBru13 ) )//" - Receitas de outras atividades / Receita bruta total: R$ "
						aAdd( aLog[3], OemToAnsi(STR0024) + cValToChar( nRecOut13/nRecBru13 ) )//" - Coeficiente de redução: "
						aAdd( aLog[3], OemToAnsi(STR0025) + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " %" )//" - Alíquota padrão: "
						aAdd( aLog[3], OemToAnsi(STR0026) + cValToChar( nRecOut13/nRecBru13 ) + " X " + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " % = " + cValToChar( Round( nPer13Sal * 100, 6 ) ) + " %" )//" - Coeficiente de redução X Alíquota Padrão: "
						aAdd( aLog[3], OemToAnsi(STR0027) + cValToChar( Round( nPer13Sal * 100, 6 ) ) + " %" )//" - Alíquota reduzida: "
					//Exibe a mensagem que nao sera efetuado o calculo da contribuicao patronal sobre a folha devido o %
					Else
						nRecBru13 := nRecBru13 - ( nExpDes + nExpNDes )
						nRecDes13 := nRecDes13 - nExpDes
						
						aAdd( aLog[3], OemToAnsi(STR0028) + " " + OemToAnsi(STR0032) )//"Cálculo sobre a folha de pagamento NÃO será efetuado"##"pois a receita desonerada ultrapassou o limite de 95%"
						aAdd( aLog[3], OemToAnsi(STR0033) )//"em relação a receita total:"
						aAdd( aLog[3], OemToAnsi(STR0029) + cValToChar( Transform( nRecDes13, "@E 99,999,999,999.99" ) ) )//" - Receitas de atividades desoneradas (Tipo 1): R$ "
						aAdd( aLog[3], OemToAnsi(STR0022) + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
						aAdd( aLog[3], OemToAnsi(STR0030) + cValToChar( Transform( nRecDes13, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecDes13/nRecBru13 ) )//" - Receitas de atividades desoneradas / Receita bruta total: R$ "
						aAdd( aLog[3], OemToAnsi(STR0031) + cValToChar( ( nRecDes13/nRecBru13 ) * 100 ) + " %" )//" - Percentual: "
					EndIf
				EndIf
	
		       //Quando a empresa tiver faturamento misto, deve aplicar a aliquota reduzida no salario do mes 
		       //+ os avos de 13 adquiridos apos o inicio da desoneracao da folha
		       If cRecFatEmp $ "M*C*oM" 
			    	nBaseINSS := Round( nSalCon13 - nVl13Des, 2 )
		       	//Quando a empresa tiver faturamento exclusivo sobre o faturamento, nao deve calcular a
		        	//contribuicao sobre a folha
		      	Else
			    	nBaseINSS := 0.00	        
		      	EndIf

				If cRecFatEmp == "oM" .Or. cRecFatEmp == "oS"
					//Se a desoneracao era M ou C
					If cRecFatEmp == "oM"
						//Aplica a base do salario do mes na aliquota padrao
						nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
						//O valor dos avos de 13o. adquiridos na desoneracao, que tera a aliquota reduzida
						nCont13  :=  Round( nVl13Des * nPer13Sal, 2)       
						//A contribuicao previdenciaria sera a soma dos dois calculos        
						nContrib := ( nContInss + nCont13 )
					// Se a desoneracao era S
					Else
						//Aplica a base do salario do mes na aliquota padrao
						nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
						//Contribuicao previdenciaria
						nContrib := nContInss
					Endif
				Else
					//Aplica a base do salario do mes na aliquota reduzida
					nContInss := Round( nBaseINSS * nPer13Sal, 2)
					//O valor dos avos de 13o. adquiridos antes do inicio da desoneracao tem tributacao antiga
					nCont13  :=  Round( nVl13Des * aTabInss[1, Val( cTpC )], 2 )       
					//A contribuicao previdenciaria sera a soma dos dois calculos        
					nContrib := ( nContInss + nCont13 )
	          	EndIf
	
		        //Aplica a base do salario do mes na aliquota reduzida
				nContInss := Round( nBaseINSS * nPer13Sal, 2)
			EndIf

	    	//Somente gera o ID 148 se estiver configurado para calcular a contribuicao previdenciaria
	    	If nContrib > 0 .And. ( !lTemInssAut .Or. ( lTemInssAut .And. ( cAliasSRA )->RA_INSSAUT != "N" ) )
	    		SRC->(DbSetOrder(RetOrder("SRC","RC_FILIAL+RC_PROCES+RC_MAT+RC_PERIODO+RC_SEMANA+RC_ROTEIR+RC_PD+RC_CC+RC_SEQ+DTOS(RC_DTREF)")))
				If !( SRC->( dbSeek( ( cAliasSRA )->RA_FILIAL + cProcesso + ( cAliasSRA )->RA_MAT + cPeriodo + cSemana + cRoteiro + aCodFol[148,1] ) ) )
                 	If SRC->( Reclock("SRC", .T., .T.) )
                 		SRC->RC_FILIAL 	:= ( cAliasSRA )->RA_FILIAL
                 		SRC->RC_MAT		:= ( cAliasSRA )->RA_MAT   
                 		SRC->RC_PD		:= aCodFol[148,1]
                 		SRC->RC_TIPO1 	:= "V"
                 		SRC->RC_VALOR	:= nContrib
                 		SRC->RC_DATA	:= dDataPg
                 		SRC->RC_DTREF	:= dDataPg
                 		SRC->RC_CC		:= ( cAliasSRA )->RA_CC
                 		SRC->RC_TIPO2	:= "C"
                 		If lTemItem
                 			SRC->RC_ITEM	:= ( cAliasSRA )->RA_ITEM
                 		EndIf
                 		If lTemClvl
                 			SRC->RC_CLVL   	:= ( cAliasSRA )->RA_CLVL
                 		EndIf
                 		SRC->RC_PROCES	:= cProcesso
                 		SRC->RC_ROTEIR	:= cRoteiro
                 		SRC->RC_PERIODO	:= cPeriodo
                 		SRC->RC_SEMANA	:= cSemana
                 		SRC->( MsUnlock() )
                 	EndIf
                 Else
                 	If SRC->( Reclock("SRC", .F., .T.) )
                 		SRC->RC_VALOR := nContrib
                 		SRC->RC_DATA	:= dDataPg
                 		SRC->RC_DTREF	:= dDataPg
                 		SRC->( MsUnlock() )
                 	EndIf                 
                 EndIf
	    	EndIf
		Else
            cTextoLog := '- Filial: ' + ( cAliasSRA )->RA_FILIAL + " configurada para não recolher contribuição sobre o faturamento." 
			If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
				aAdd( aLog[2], cTextoLog )
			EndIf		
		EndIf
		( cAliasSRA )->( dbSkip() )	
	End While
	
End Sequence

( cAliasSRA )->( dbCloseArea() )

//Atualiza o log com a mensagem do termino do processamento
oSelf:SaveLog( STR0001 + " - " + STR0009 ) //"Desoneração da Folha de Pagamento"##"Termino do processamento"

RestArea(aArea)
RestArea(aAreaSM0)

Return()