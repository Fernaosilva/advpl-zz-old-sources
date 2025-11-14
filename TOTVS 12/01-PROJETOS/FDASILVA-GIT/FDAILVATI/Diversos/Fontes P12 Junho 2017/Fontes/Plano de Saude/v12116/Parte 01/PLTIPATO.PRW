#include "RWMAKE.CH"

/*/{Protheus.doc} PLTIPATO
Ponto de entrada para retornar tipo de ato cfe regras do cliente.
@type function
@author TOTVS
@since 19/09/05
@version 1.0
/*/
User Function PLTIPATO()
LOCAL cAto 		:= PARAMIXB[1]
LOCAL aRet		:= PARAMIXB[4]
LOCAL aRetVlr 	:= {}
LOCAL aRetTxa 	:= {}
LOCAL cTipInt	:= GetNewPar("MV_PLSTPIN","OPE")
LOCAL cEmpInt	:= GetNewPar("MV_PLSGEIN","9999")

//A primeira vez que entrar no ponto de entrada, irei redefinir a estrutura padrao do Array aRet 
If ValType(aRet[1]) <> "A"
	aRetVlr := aClone(aRet)
	aRetTxa := aClone(aRet)
Else

	//Auxiliar para o valor do custo / co-participacao                    
	aRetVlr := aClone(aRet[1])
	
	//Auxiliar para o valor da taxa administrativa.                       
	aRetTxa := aClone(aRet[2])
	
Endif

//Posiciona no BA3-Familia                                            
BA3->( dbSetorder(01) )
If  ! BA3->( dbSeek(xFilial("BA3")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC)) )
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//Verifica se eh pessoa juridica - se nao for, retorna  por que o objetivo e diferencia a base do inss e isso so existe para PJ 
If  BA3->BA3_TIPOUS <> '2'
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//Posiciona no BA1-Usuario                                            
BA1->( dbSetorder(02) )
If  ! BA1->( dbSeek(xFilial("BA1")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)) )
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//Posiciona no BT5-Contrato                                           
BT5->( dbSetorder(01) )
If  ! BT5->( dbSeek(xFilial("BT5")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_CONEMP+BA1->BA1_VERCON) )
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif

//Posiciona no Procedimento na Tabela Padrao                          
BR8->(dbSetorder(03))
If  !BR8->(dbSeek(xFilial("BR8")+BD6->BD6_CODPRO))
	Return({cAto,{aRetVlr,aRetTxa},.T.})
Endif                  

//Classifica o item                                                   
//Verifica se e atendimento odontologico                              

// 155  CUSTOS EM SERV.ODONTO(CO-P.)
If BD6->BD6_CODOPE+BD6->BD6_CODTAB == "0055014"

	aRetVlr[12] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
	aRetTxa[12] += BD7->BD7_VLRTAD 
	
	Return({cAto,{aRetVlr,aRetTxa},.T.})
	
EndIf

If BA1->BA1_CODEMP = cEmpInt

	Do Case

		// Cooperado
		Case BAU->BAU_COPCRE == "1" 
			
			//Servicos Medicos
			cAto := "1" 

			// 149  Serviços Cooperados PF Outras Operadoras(CO-
			If  Alltrim(BD7->BD7_TIPRDA) == 'F'
			
				aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[6] += BD7->BD7_VLRTAD
			
			// 150  Serviços Cooperados PJ Outras Operadoras (CO-
			Else
			
				aRetVlr[7] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[7] += BD7->BD7_VLRTAD
				
			Endif
			
		// Credenciado
		Case BAU->BAU_COPCRE == "2"
		
			//Servicos Auxiliares
			cAto := "0"
			 
			If  BAU->BAU_TIPPRE == cTipInt 
			
				// 149 - Ato Principal de Outras Operadoras
				if BR8->BR8_ATOCOP == "1"
				
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD
					                    
				// 142 - Ato Auxiliar de Outras Operadoras
				Else
				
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
			//Outros Servicos
			cAto := "2" 
			
			// 154  Prod.Nao Coop Outras Operadoras (C.O.)
			aRetVlr[11] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
			aRetTxa[11] += BD7->BD7_VLRTAD
			
	EndCase
	
Else

	Do Case

		// Cooperado
		Case BAU->BAU_COPCRE == "1" .Or. BAU->BAU_TIPPRE == "PAT"
			
			//Servicos Medicos
			cAto := "1" 
			
			If  BAU->BAU_TIPPRE == cTipInt 
			
				// 149  Serviços Cooperados PF Outras Operadoras (CO-
				If  Alltrim(BD7->BD7_TIPRDA) == 'F'
				
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD
				
				// 150  Serviços Cooperados PJ Outras Operadoras(CO-
				Else
				
					aRetVlr[7] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[7] += BD7->BD7_VLRTAD
					
				Endif
			Else
				// 147  Produção de Cooperados/Pessoa Física - Pega toda producao de consultas locais executadas por credenciados de PF.
				If  BAU->BAU_CALIMP == "3" .OR. BAU->BAU_TIPPRE == "PAT"
				
					if BAU->BAU_TIPPRE <> "PAT"
				
						aRetVlr[4] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
						aRetTxa[4] += BD7->BD7_VLRTAD
				
					Else 
						// Se o procedimento for ato principal coloco ele como ato medico
						if BR8->BR8_ATOCOP == "1"
						 
							aRetVlr[12] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
							aRetTxa[12] += BD7->BD7_VLRTAD
							
						// Se nao coloco ele como sadt							
						Else
						 
							aRetVlr[2] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
							aRetTxa[2] += BD7->BD7_VLRTAD
							
						Endif
						
					Endif
				
				// 148  Produção de Cooperados/Pessoa juridica - Pega toda producao de consultas locais executadas por credenciados de PJ.	
				Else
					
					aRetVlr[5] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[5] += BD7->BD7_VLRTAD
					
				Endif
				
			Endif
			
		// Credenciado
		Case BAU->BAU_COPCRE == "2" .And. BAU->BAU_TIPPRE <> "PAT"
			//Servicos Auxiliares
			cAto := "0" 
			
			// 152  Serviços SADT de outras Unimeds
			If  BAU->BAU_TIPPRE == cTipInt
			
				// 149 - Ato Principal de Outras Operadoras
				if BR8->BR8_ATOCOP == "1"
				
					aRetVlr[6] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[6] += BD7->BD7_VLRTAD
					                    
				// 142 - Ato Auxiliar de Outras Operadoras
				Else
				
					aRetVlr[9] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
					aRetTxa[9] += BD7->BD7_VLRTAD
					                    
				Endif

			// 151  Serviços Auxiliares de Diagn. E Terapia (SADT)
			Else
				aRetVlr[8] += (BD7->BD7_VLRTPF - BD7->BD7_VLRTAD)
				aRetTxa[8] += BD7->BD7_VLRTAD
			Endif
			
		// Nao cooperado
		Case BAU->BAU_COPCRE == "4" .And. BAU->BAU_TIPPRE <> "PAT"
			//Outros Servicos
			cAto := "2" 
			
			If  BAU->BAU_TIPPRE == cTipInt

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