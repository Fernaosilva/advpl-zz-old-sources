#include "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLTIPATO º Autor ³ Thiago Machado Correa º Data ³ 19/09/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para retornar tipo de ato cfe regras do	  º±±
±±º          ³ cliente.							                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Unimed Tubarao                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAlteracoes³ Inclusao do tratamento a taxa administrativa divida pelos  º±±
±±º          ³ tipos de atos e tipos de serviços prestados.               º±±
±±º          ³ Roger Cangianeli - 23/01/07.                               º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//aRetCOV[6]no fonte original e igual ao  aRetVlr[6] no pltipato
//If BDH->(FieldPos("BDH_VALOR3")) > 0 .And. aRetCOV[6] > 0
//    BDH->BDH_VALOR3  := BDH->BDH_VALOR3 - aRetCOV[6]= aRetVlr[6]
//Endif

User Function PLTIPATO()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cAto 		:= PARAMIXB[1]
//LOCAL cCodPad   := PARAMIXB[2]
//LOCAL cCodPro	:= PARAMIXB[3]
LOCAL aRet		:= PARAMIXB[4]
//LOCAL nPercen	:= PARAMIXB[5]
//LOCAL nDif		:= round(PARAMIXB[6],2)		//PARAMIXB[6]
//LOCAL dDataPro	:= PARAMIXB[7]
//LOCAL cTipoVlr	:= Iif(Len(PARAMIXB)>7, PARAMIXB[8], '1') //PARAMIXB[8] se for igual a 1 identifica custo operacional se for igual a 2 idenitifica co-participação

LOCAL aRetVlr 	:= {}
LOCAL aRetTxa 	:= {}
LOCAL cTipInt	:= GetNewPar("MV_PLSTPIN","OPE")
LOCAL cEmpInt	:= GetNewPar("MV_PLSGEIN","9999")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A primeira vez que entrar no ponto de entrada, irei redefinir a estrutura padrao do Array aRet |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aRet[1]) <> "A"
	aRetVlr := aClone(aRet)
	aRetTxa := aClone(aRet)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Auxiliar para o valor do custo / co-participacao                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetVlr := aClone(aRet[1])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Auxiliar para o valor da taxa administrativa.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetTxa := aClone(aRet[2])
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no BA3-Familia                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->( dbSetorder(01) )
If  ! BA3->( dbSeek(xFilial("BA3")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC)) )
	//	Return({cAto,aRet,.F.})
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh pessoa juridica - se nao for, retorna  por que o objetivo e diferencia a base do inss e isso so existe para PJ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  BA3->BA3_TIPOUS <> '2'
	//	Return({cAto,aRet,.F.})
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no BA1-Usuario                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->( dbSetorder(02) )
If  ! BA1->( dbSeek(xFilial("BA1")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)) )
	//	Return({cAto,aRet,.F.})
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no BT5-Contrato                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BT5->( dbSetorder(01) )
If  ! BT5->( dbSeek(xFilial("BT5")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_CONEMP+BA1->BA1_VERCON) )
	//	Return({cAto,aRet,.F.})
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Procedimento na Tabela Padrao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BR8->(dbSetorder(03))
If  !BR8->(dbSeek(xFilial("BR8")+BD6->BD6_CODPRO))
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Classifica o item                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e atendimento odontologico                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If BD6->BD6_CODOPE+BD6->BD6_CODTAB ="0055014"
	// 155  CUSTOS EM SERV.ODONTO(CO-P.)
	aRetVlr[12] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
	aRetTxa[12] += BD7->BD7_VLRTAD 
	Return({cAto,{aRetVlr,aRetTxa},.T.})
EndIf
If BA1->BA1_CODEMP = cEmpInt
	Do Case
		// Cooperado
		Case BAU->BAU_COPCRE == "1" 
			cAto := "1" //Servicos Medicos
			If  Alltrim(BD7->BD7_TIPRDA) == 'F'
				// 149  Serviços Cooperados PF Outras Operadoras(CO-
				aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[6] += BD7->BD7_VLRTAD
			Else
				// 150  Serviços Cooperados PJ Outras Operadoras (CO-
				aRetVlr[7] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[7] += BD7->BD7_VLRTAD
			Endif
			// Credenciado
		Case BAU->BAU_COPCRE == "2"
			cAto := "0" //Servicos Auxiliares
			If  BAU->BAU_TIPPRE == cTipInt 
				if BR8->BR8_ATOCOP == "1"
					// 149 - Ato Principal de Outras Operadoras
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD                    
				Else
					// 142 - Ato Auxiliar de Outras Operadoras
					aRetVlr[9] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[9] += BD7->BD7_VLRTAD                    
				Endif
			Else
				//141 SADT
				aRetVlr[8] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[8] += BD7->BD7_VLRTAD                    
			Endif
			// Nao cooperado
		Case BAU->BAU_COPCRE == "4"
			cAto := "2" //Outros Servicos
			// 154  Prod.Nao Coop Outras Operadoras (C.O.)
			aRetVlr[11] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
			aRetTxa[11] += BD7->BD7_VLRTAD
	EndCase
Else
	Do Case
		// Cooperado
		Case BAU->BAU_COPCRE == "1" .Or. BAU->BAU_TIPPRE == "PAT"
			cAto := "1" //Servicos Medicos
			If  BAU->BAU_TIPPRE == cTipInt  //
				If  Alltrim(BD7->BD7_TIPRDA) == 'F'
					// 149  Serviços Cooperados PF Outras Operadoras (CO-
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD
				Else
					// 150  Serviços Cooperados PJ Outras Operadoras(CO-
					aRetVlr[7] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[7] += BD7->BD7_VLRTAD
				Endif
			Else
				If  BAU->BAU_CALIMP == "3" .OR. BAU->BAU_TIPPRE == "PAT"
					// 147  Produção de Cooperados/Pessoa Física - Pega toda producao de consultas locais executadas por credenciados de PF.
					if BAU->BAU_TIPPRE <> "PAT"
						aRetVlr[4] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
						aRetTxa[4] += BD7->BD7_VLRTAD
					Else 
						if BR8->BR8_ATOCOP == "1" // Se o procedimento for ato principal coloco ele como ato medico
							aRetVlr[12] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
							aRetTxa[12] += BD7->BD7_VLRTAD
						Else // Se nao coloco ele como sadt
							aRetVlr[2] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
							aRetTxa[2] += BD7->BD7_VLRTAD
						Endif
					Endif
				Else
					// 148  Produção de Cooperados/Pessoa juridica - Pega toda producao de consultas locais executadas por credenciados de PJ.
					aRetVlr[5] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[5] += BD7->BD7_VLRTAD
				Endif
			Endif
			
			// Credenciado
		Case BAU->BAU_COPCRE == "2" .And. BAU->BAU_TIPPRE <> "PAT"
			cAto := "0" //Servicos Auxiliares
			If  BAU->BAU_TIPPRE == cTipInt  // ??? COMO SABER SE EH OPERADORA ???
				// 152  Serviços SADT de outras Unimeds
				if BR8->BR8_ATOCOP == "1"
					// 149 - Ato Principal de Outras Operadoras
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD                    
				Else
					// 142 - Ato Auxiliar de Outras Operadoras
					aRetVlr[9] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[9] += BD7->BD7_VLRTAD                    
				Endif
			Else
				// 151  Serviços Auxiliares de Diagn. E Terapia (SADT)
				aRetVlr[8] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[8] += BD7->BD7_VLRTAD
			Endif
			
			// Nao cooperado
		Case BAU->BAU_COPCRE == "4" .And. BAU->BAU_TIPPRE <> "PAT"
			cAto := "2" //Outros Servicos
			If  BAU->BAU_TIPPRE == cTipInt // ??? COMO SABER SE EH OPERADORA ???
				// 154  Prod. Nao Coop. Outras Operadoras (C.O.)
				aRetVlr[11] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[11] += BD7->BD7_VLRTAD
			Else
				// 153  Prod. Nao Cooperado (C.O-P.)
				aRetVlr[10] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[10] += BD7->BD7_VLRTAD
			Endif
			
	EndCase
EndIf
//Return({cAto,aRet,.T.})
Return({cAto,{aRetVlr,aRetTxa},.T.})


/*
Ponto de entrada PLTIPATO.
Objetivo: Poder definir o tipo do ato da guia, de acordo com as definições contábeis e fiscais da operadora.

Parâmetros de entrada: 
[1] - Tipo do ato definido por padrão pelo sistema, baseado em regras do escopo.
[2] - Código do tipo de tabela do procedimento.
[3] - Procedimento da guia.
[4] - Matriz com duas posições: [1] - Valor já acumulado pelo PLTIPATO referente a Co-participação/Custo operacional e [2] - Valor já acumulado pelo PLTIPATO referente a taxa administrativa.
[5] - Percentual que o valor do procedimento representa sobre o valor total da guia.
[6] - A diferença encontrada caso os percentuais de cada procedimento não feche em 100% com o valor total da guia.
[7] - Tipo de valores da guia: 1 = Custo Operacional, 2 = Co-Participação.

Retorno do ponto de entrada: O PLTTIPATO retorna uma matriz com a seguinte estrutura: {cAto,{aRetVlr,aRetTxa},lOk} 
Onde : cAto = Tipo do ato definido para a guia.
	aRetVlr = Matriz contendo os valores da co-participação / custo operacional.
	aRetTxa = Matriz contendo os valores da taxa administrativa.
	lOk = Parâmetro lógico que indica se o procedimento executando no ponto de entrada ocorreu como esperado ou não. 


Execução do ponto de entrada: O PLTIPATO será executado durante o processamento da consolidação do custo operacional / co-participação (PLSM180), pouco antes de gravar a tabela BDH- Participação financeira do usuário. A rotina de consolidação analisa guia por guia, de acordo com o filtro, e processa todos os itens dos procedimentos contidos na guia, e com base em definições da operadora, o valor da participação financeira e da taxa administrativa porão ser distribuídas da seguinte forma:

Para Co-participação - É a guia onde o percentual de participação é menor que 100%.
Item da matriz (Retorno do PLTIPATO.)	Campo gravado no BDH	Lancamento de faturamento responsavel.
aRetVlr [1]	BDH_VALOR	116
aRetVlr [4]	BDH_VALOR1	147
aRetVlr [5]	BDH_VALOR2	148
aRetVlr [6]	BDH_VALOR3	149
aRetVlr [7]	BDH_VALOR4	150
aRetVlr [8]	BDH_VALOR5	151
aRetVlr [9]	BDH_VALOR6	152
aRetVlr [10]	BDH_VALOR7	153
aRetVlr [11]	BDH_VALOR8	154
aRetVlr [12]	BDH_VALOR9	155

Para Custo Operacional - É a guia onde o percentual de participação é de 100%.
Item da matriz (Retorno do PLTIPATO.)	Campo gravado no BDH	Lancamento de faturamento responsavel.
aRetVlr [1]	BDH_VLRCOP	104
aRetVlr [2]	BDH_VLRCP2	127
aRetVlr [3]	BDH_VLRCP3	134
aRetVlr [4]	BDH_VLRCP4	137
aRetVlr [5]	BDH_VLRCP5	138
aRetVlr [6]	BDH_VLRCP6	139
aRetVlr [7]	BDH_VLRCP7	140
aRetVlr [8]	BDH_VLRCP8	141
aRetVlr [9]	BDH_VLRCP9	142
aRetVlr [10]	BDH_VLRCPA	143
aRetVlr [11]	BDH_VLRCPB	144
aRetVlr [12]	BDH_VLRCPC	145

Para a Taxa Administrativa.

Quando a taxa for de uma guia de Co-participação
Item da matriz (Retorno do PLTIPATO.)	Campo gravado no BDH	Lancamento de faturamento responsavel.
aRetTxa [1]	BDH_VLRT21	168
aRetTxa [4]	BDH_VLRT24	169
aRetTxa [5]	BDH_VLRT25	170
aRetTxa [6]	BDH_VLRT26	171
aRetTxa [7]	BDH_VLRT27	172
aRetTxa [8]	BDH_VLRT28	173
aRetTxa [9]	BDH_VLRT29	174
aRetTxa [10]	BDH_VLRT2A	175
aRetTxa [11]	BDH_VLRT2B	176
aRetTxa [12]	BDH_VLRT2C	177

Quando a taxa for de uma guia de Custo Operacional.
Item da matriz (Retorno do PLTIPATO.)	Campo gravado no BDH	Lancamento de faturamento responsavel.
aRetTxa [1]	BDH_VLRT11	156
aRetTxa [2]	BDH_VLRT12	157
aRetTxa [3]	BDH_VLRT13	158
aRetTxa [4]	BDH_VLRT14	159
aRetTxa [5]	BDH_VLRT15	160
aRetTxa [6]	BDH_VLRT16	161
aRetTxa [7]	BDH_VLRT17	162
aRetTxa [8]	BDH_VLRT18	163
aRetTxa [9]	BDH_VLRT19	164
aRetTxa [10]	BDH_VLRT1A	165
aRetTxa [11]	BDH_VLRT1B	166
aRetTxa [12]	BDH_VLRT1C	167

*/