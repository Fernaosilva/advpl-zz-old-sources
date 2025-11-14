#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

Static nOrdemMult := 0
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023D ³ Autor ³ Marcia Moura                                ³ Data ³ 10/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Estabelecimentos e lotações                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023D()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |30/10/2015|                |TTHMWK   ³Integracao do registro S-1005 com o TAF    ³±±
±±³Marcia Moura |17/11/2015|                |TTHN03   ³Integracao do registro S-1020 com o TAF    ³±±
±±³Marcia Moura ³18/05/2016|                ³TVEJZM   ³Adaptacao leiaute 2.2                      ³±±
±±³Marcos Cout  ³02/05/2017|                ³DRHESOCP-214³Adaptação do leiaute do eSocial         ³±±
±±³             ³          |                ³         ³Manutenção na tabela S-1005 e S-1020       ³±±
±±³Marcia Moura ³02/06/2017³DRHESOCP-316    ³         ³Pacote para Atendimento                    ³±±
±±³Marcos Cout ³12/06/2017 ³DRHESOCP-389    ³         ³War Room + Merge                           ³±±
±±³            ³           ³                ³         ³Subir fontes para release superior (17)    ³±±
±±³Marcia Moura³29/06/2017 ³DRHESOCP-516    ³         ³Erros encontrados durante os testes FILIPI ³±±
±±³Marcia Moura³04/07/2017 ³DRHESOCP-548    ³         ³Erros no relatorio de inconsistencias S1005³±±
±±³Marcia Moura³05/07/2017 ³DRHESOCP-547    ³         ³Erros no relatorio de inconsistencias S1020³±±
±±³Oswaldo L   ³07/07/2017 ³DRHESOCP-579    ³         ³Ajuste erro de sintaxe no fonte            ³±±
±±³Marcos Cout ³28/07/2017 ³DRHESOCP-703    ³         ³Realizar ajustes estéticos e padronizados  ³±±
±±³            ³           ³                ³         ³no relatório de Carga Inicial dos Eventos  ³±±
±±³Marcos Cout ³01/08/2017 ³DRHESOCP-       ³         ³Realizar ajustes estéticos e padronizados  ³±±
±±³            ³           ³                ³         ³no relatório de Lotação, Estab e Obras     ³±±
±±³Marcos Cout ³09/08/2017 ³ DRHESOCP-32 /  ³         ³Realizar a criação dos eventos extemporaneo³±±
±±³            ³           ³   DRHESOCP-562 ³         ³dos eventos S-1005 e S-1020                ³±±
±±³Marcos Cout ³31/08/2017 ³ DRHESOCP-628   ³         ³Realizar ajustes necessários para retornar ³±±
±±³            ³           ³                ³         ³o tipo de ponto informada na tabela S-119  ³±±
±±³Marcos Cout |14/09/2017|DRHESOCP-1018    |         |Realizando o ajuste necessário para que o  ³±±
±±³            |          |                 |         |sistema realize a validação do layout dispo³±±
±±³            |          |                 |         |_nível no ambiente para fazer a integração ³±±
±±³            |          |                 |         |entre o SIGAGPE e o SIGATAF                ³±±
±±|Claudinei S.|25/09/2017|DRHESOCP-1130    |         |Ajuste em fObraX14() para preencher a tag  |±±
±±|            |          |                 |         |<regPt> com o tipo do ponto da tabela S041 |±±
±±|            |          |                 |         |ou S119 dependendo do leiaute do eSocial   |±±
±±|Marcos Cout.|03/10/2017|DRHESOCP-1329    |         |Realizar os ajustes necessários para que a |±±
±±|            |          |                 |         |filial 'MATRIZ' enviem as suas lotações e  |±±
±±|            |          |                 |         |de suas afiliadas corretamente             |±±
±±|Marcos Cout.|06/10/2017|DRHESOCP-1469    |         |Removida variavel declarada incorretamente |±±
±±|            |          |                 |         |que causava error.log ao realizar a carga  |±±
±±|            |          |                 |         |inicial do evento S-1005 - Estabelecimento |±±
±±|Eduardo V.  |20/12/2017|  DRHESOCP-2448	|         |Inclusão de condicional para validação de  |±±
±±|            |          |                 |         |campos CTT_TIPO2 e CTT_TPLOT    			  |±±
±±|Marcos Cout.|20/10/2017|DRHESOCP-2449    |         |Realizado ajustes na geração das TAGS qnd  |±±
±±|            |          |DRHESOCP-2450    |         |Tipo de Lotação é igual a "01"             |±±
±±|            |          |DRHESOCP-2452    |         |                                           |±±
±±|Marcos Cout.|03/01/2018|DRHESOCP-2655    |         |Realizando ajustes para gerar S1005 config |±±
±±|            |          |                 |         |para <tpInsc> igual a "3" - CAEPF          |±±
±±|Eduardo V.  |05/01/2018|DRHESOCP-2678	|         |Troc de valor lógico da fCar_RAIS,onde para|±±
±±|            |          |                 |         |de exibir a mensagem indevida na carga     |±±
±±|Marcos Cout.|10/01/2018|DRHESOCP-2656    |         |Realizar ajustes na geração do evento S1005|±±
±±|            |          |                 |         |Empreitada Total ou Sub-Empreitada         |±±
±±|Renan Borges|10/01/2018|DRHESOCP-2678    |         |Realizado ajustes para corrigir Filial Ma_ |±±
±±|            |          |                 |         |triz no momento do envio                   |±±
±±|Marcos Cout.|10/01/2018|DRHESOCP-2656    |         |Ajustando fluxo para geração do evento     |±±
±±|            |          |                 |         |S-1005 para Produtor Rural. Criado bloco de|±±
±±|            |          |                 |         |inconsistência para CAEPF                  |±±
±±|Marcos Cout.|26/01/2018|DRHESOCP-2928    |         |Realizando ajustes para que durante a carga|±±
±±|            |          |                 |         |inicial, o sistema não fique informando que|±±
±±|            |          |                 |         |sobre o campo matriz em reg vazios na S119 |±±
±±|            |          |                 |         |Ajustes para gerar o <fap> e <aliqRatAjust>|±±
±±|Marcos Cout.|01/02/2018|DRHESOCP-3007    |         |Realizado ajuste na leitura da tabela S120 |±±
±±³Eduardo V.  |02/02/2018| DRHESOCP-2852   |         |Inclusão de adaptações para extemporaneo	  |±±
±±|            |          |                 |         |de lotação                                 |±±
±±|Eduardo vic.|07/02/2018|DRHESOCP-2927    |         |Inclusão de validação para Entidade		  |±±
±±|Marcos Cout |16/02/2018|DRHESOCP-126     |         |Realizando ajustes para geração da integra-|±±
±±|            |          |                 |         |ção com evento S-1005 a partir da manuten- |±±
±±|            |          |                 |         |ção de tabelas.                            |±±
±±|Marcos Cout |22/02/2018|DRHESOCP-3217    |         |Ajuste no calculo do RAT, PERAC e FAP      |±±
±±|Marcos Cout.³23/02/2018³DRHESOCP-3059              ³Adicionar na carga inicial a opção         ³±±
±±|            ³          ³                           ³"Exclusão em Lote" para remover do RET os  ³±±
±±|            ³          ³                           ³eventos já integrado                       ³±±
±±|Marcos Cout.³28/02/2018³DRHESOCP-3307              ³Realizando a criação da Exclusão em lote p/³±±
±±|            ³          ³                           ³o evento S-1005 Estabelecimento e S-1020   ³±±
±±|            ³          ³                           ³Lotação                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function GPEM023D()

Local aArea		 	:= GetArea()
Local aAreaCR9  	:= {}
Local oProcesso	 	:= Nil
Local oDlgEven		:= Nil
Local cAliasTRB		:= GetNextAlias()
Local cProcesso		:= ""
Local nOpcX			:= 0
Local dDataRef		:= SToD("  /  /    ")
Local aSizeTel		:= MsAdvSize(.F.) 
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
Local oFWLayer		:= FWLayer():New()
Local aBotoes  	 	:= {}

RestArea(aArea)
Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23InSM0³ Autor ³ Alessandro Santos     ³ Data ³27/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias para Sigamat.                                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23InSM0()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23InSM0(aLogProc, aEstObras, cMsgLog,cVersEnvio)

Local aArea	 := GetArea()

//Inicia inconsistencias  
aAdd(aLogProc, OemToAnsi(STR0086) +  " -> " + aEstObras[8]) //##"Filial"
//tem que ter tipo e numero de inscricao, percetual acidente trabalho, CNAE, RAT, Contrata aprendiz e Informação de ponto

//-----------------------------------------------------------------------------------------
//| Se aEstObras[12,1] == .T. significa que NÃO É OBRA e quem alimenta o campo é o SIGAMAT
//| caso contrário, SE FOR OBRA, quem alimenta é a tabela F0F, que já é tratado la embaixo
//-----------------------------------------------------------------------------------------
If aEstObras[12,1] .AND. aEstObras[13,1]
	//Campo tipo vazio - <tpInsc>
	If Empty(aEstObras[1])
		aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0130)) //##"Sigamat" ##"Tipo de Inscrição"
		cMsgLog += " - " + OemToAnsi(STR0130) //##"Tipo de Inscrição"
	EndIf
	
	//Campo Cei2 vazio - <nrInsc>		
	If Empty(aEstObras[2])
		aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0131)) //##"Sigamat" ##"CEI"
		cMsgLog += " - " + OemToAnsi(STR0131) //##"CEI"					
	EndIf 
EndIf

//Campo Cnae vazio					
If Empty(aEstObras[4])
	aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0135)) //##"Sigamat" ##"Código CNAE"
	cMsgLog += " - " + OemToAnsi(STR0135) //##"Código CNAE"					
EndIf

//Aprendiz
If empty(aEstObras[6])
	aAdd(aLogProc,   OemToAnsi(STR0159) ) //##"PReencher os dados de Aprendiz
	cMsgLog += " - " + OemToAnsi(STR0159)	//##"PReencher os dados de Aprendiz			
EndIf

//S119 - Tipo Ponto
If empty(aEstObras[7])
	aAdd(aLogProc,   If(cVersEnvio < "2.3", OemToAnsi(STR0167),OemToAnsi(STR0158))  ) //##"O Campo Regime do Ponto está vazio e seu preenchimento é obrigatório, utilize a tabela S119"
	cMsgLog += " - " + If(cVersEnvio < "2.3", OemToAnsi(STR0167),OemToAnsi(STR0158))	//##"O Campo Regime do Ponto está vazio e seu preenchimento é obrigatório, utilize a tabela S119"	
EndIf

//S119 - Empresa é a Matriz e não está marcada como Matriz na S119
If aEstObras[9] //lEmpMatriz
	aAdd(aLogProc,   OemToAnsi(STR0192) ) //##"A empresa está configurada como matriz e o campo Empresa Matriz não foi marcado como Matriz na tabela S119"	
	cMsgLog += " - " + OemToAnsi(STR0192)	//##"A empresa está configurada como matriz e o campo Empresa Matriz não foi marcado como Matriz na tabela S119"				
Endif

//S119 - Empresa não é Matriz e está marcada como Matriz na S119
If aEstObras[10] //lFilMatriz
	aAdd(aLogProc,   OemToAnsi(STR0193) ) //##"A empresa não está configurada como matriz e o campo Empresa Matriz foi marcado como Matriz na tabela S119"	
	cMsgLog += " - " + OemToAnsi(STR0193)	//##"A empresa não está configurada como matriz e o campo Empresa Matriz foi marcado como Matriz na tabela S119"				
Endif

//S119 - Empresa não é Matriz e está marcada como Matriz na S119
If !aEstObras[11] //lTb119
	aAdd(aLogProc,   OemToAnsi(STR0194) ) //##"Tabela S119 com os dados do Estabelecimento\Obra não foi encontrada"	
	cMsgLog += " - " + OemToAnsi(STR0194)	//##"Tabela S119 com os dados do Estabelecimento\Obra não foi encontrada"				
Endif

//Erro no Complemento de Estabelecimento (OBRAS - F0F)
If !aEstObras[12,1]
	
	//Cenário#1 - Não encontrou o Registro dentro da tabela F0F - Complemento de Empresa
	If Empty(aEstObras[12,2]) .and. Empty(aEstObras[12,3])
		aAdd(aLogProc, OemToAnsi(STR0202) + " " + OemToAnsi(STR0203)) //##"A obra não está cadastrada no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
		cMsgLog += " - " + OemToAnsi(STR0202) + " " + OemToAnsi(STR0203)	//##"A obra não está cadastrada no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
	Else
		//Cenário#2 - Encontrou o Registro dentro da tabela F0F mas possui o F0F_CNO vazio
		If Empty(aEstObras[12,2])
			aAdd(aLogProc, OemToAnsi(STR0204) + " " + OemToAnsi(STR0203)) //##"A obra não possui o código de CNO preenchido no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
			cMsgLog += " - " + OemToAnsi(STR0204) + " " + OemToAnsi(STR0203)	//##"A obra não possui o código de CNO preenchido no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
		EndIf
		
		//Cenário#3 - Encontrou o Registro dentro da tabela F0F mas possui F0F_TPOBRA vazio
		If Empty(aEstObras[12,3])
			aAdd(aLogProc, OemToAnsi(STR0205) + " " + OemToAnsi(STR0203)) //##"A obra não possui o Tipo de Obra cadastrada no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
			cMsgLog += " - " + OemToAnsi(STR0205) + " " + OemToAnsi(STR0203)	//##"A obra não possui o Tipo de Obra cadastrada no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
		EndIf
		
		//Cenário#4 - Encontrou o Registro dentro da tabela F0F mas possui F0F_TPOBRA igual a "2 - Sub Empreitada"
		If (aEstObras[12,3] == "2")
			aAdd(aLogProc, OemToAnsi(STR0206) + " " + OemToAnsi(STR0203)) //##"A obra está cadastrada como 'Sub-Empreitada ou Parcial' no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
			cMsgLog += " - " + OemToAnsi(STR0206) + " " + OemToAnsi(STR0203)	//##"A obra está cadastrada como 'Sub-Empreitada ou Parcial' no Complemento de Empresa. Verifique o cadastro antes de realizar a integração"
		EndIf
	EndIf
					
Endif

//Erro no Complemento de Estabelecimento (PRODUTOR RURAL - F0F)
If !aEstObras[13,1]
	
	//Cenário#0 - Registro no SIGAMAT está preenchido incorretamente.
	If aEstObras[13,4] $ "2|3"
		aAdd(aLogProc, OemToAnsi(STR0211) ) //##"Caso opte por CEI, o produtor rural deve estar cadastrado como '1 - Pessoa Física' no campo Produtor Rural dentro do SIGAMAT"
		cMsgLog += " - " + OemToAnsi(STR0211) + " " + OemToAnsi(STR0203)	//##"Caso opte por CEI, o produtor rural deve estar cadastrado como '1 - Pessoa Física' no campo Produtor Rural dentro do SIGAMAT". Verifique o cadastro antes de realizar a integração"
	Else
		//Cenário#1 - Não encontrou o Registro dentro da tabela F0F - Complemento de Empresa 
		If Empty(aEstObras[13,2]) .and. Empty(aEstObras[13,3])
			aAdd(aLogProc, OemToAnsi(STR0207) ) //##"O produtor rural não está cadastrada no Complemento de Empresa (F0F)."
			cMsgLog += " - " + OemToAnsi(STR0207) + " " + OemToAnsi(STR0203)	//##"O produtor rural não está cadastrada no Complemento de Empresa (F0F). Verifique o cadastro antes de realizar a integração"
		Else
			//Cenário#2 - Encontrou o Registro dentro da tabela F0F mas possui o F0F_CAEPF vazio
			If Empty(aEstObras[13,2])
				aAdd(aLogProc, OemToAnsi(STR0208) ) //##"O produtor rural não possui o código de CAEPF preenchido no Complemento de Empresa (F0F)."
				cMsgLog += " - " + OemToAnsi(STR0208) + " " + OemToAnsi(STR0203)	//##"O produtor rural não possui o código de CAEPF preenchido no Complemento de Empresa (F0F). Verifique o cadastro antes de realizar a integração"
			EndIf
			
			//Cenário#3 - Encontrou o Registro dentro da tabela F0F mas possui F0F_TPCAEP vazio
			If Empty(aEstObras[13,3])
				aAdd(aLogProc, OemToAnsi(STR0209) ) //##"O produtor rural não possui o Tipo de CAEPF cadastrada no Complemento de Empresa (F0F)."
				cMsgLog += " - " + OemToAnsi(STR0209) + " " + OemToAnsi(STR0203)	//##"O produtor rural não possui o Tipo de CAEPF cadastrada no Complemento de Empresa (F0F)."
			EndIf
			
			//Cenário#4 - Encontrou o Registro dentro da tabela F0F mas possui F0F_TPCAEP diferente de "2 - Produtor Rural"
			If (aEstObras[13,3] <> "2" .AND. !Empty(aEstObras[13,3]))
				aAdd(aLogProc, OemToAnsi(STR0210) ) //##"O produtor rural deve estar cadastrado como 'Produtor Rural' no Tipo de CAEPF no Complemento de Empresa (F0F)."
				cMsgLog += " - " + OemToAnsi(STR0210) + " " + OemToAnsi(STR0203)	//##"O produtor rural deve estar cadastrado como 'Produtor Rural' no Tipo de CAEPF no Complemento de Empresa (F0F)."
			EndIf
			
			//Cenário#5 - Encontrou o Registro dentro da tabela F0F mas no SIGAMAT esta como CEI e PRODUTOR RURAL igual a 2 (PJ) ou 3 (ESPECIAL)
			If (aEstObras[13,4] $ "2|3")
				aAdd(aLogProc, OemToAnsi(STR0211) ) //##"Caso opte por CEI, o produtor rural deve estar cadastrado como '1 - Pessoa Física' no campo Produtor Rural dentro do SIGAMAT"
				cMsgLog += " - " + OemToAnsi(STR0210) + " " + OemToAnsi(STR0203)	//##"Caso opte por CEI, o produtor rural deve estar cadastrado como '1 - Pessoa Física' no campo Produtor Rural dentro do SIGAMAT"
			EndIf
		EndIf	
		aAdd(aLogProc, OemToAnsi(STR0203) ) //##""Verifique o cadastro antes de realizar a integração"
	EndIf
					
Endif

//Pula linha
aAdd(aLogProc, "")

RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fObraX14  ³ Autor ³ Alessandro Santos     ³ Data ³02/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Obras para o TAF               ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargObras()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fObraX14(cMesAnoP, nOpcAP, aLogProc, aDados, aArrayFilP, dPar7, cVersEnvio, aDdsX14, nOpcAux, aRegsManut, aRegS119, aRegS120, cFilRCC, lPeriod, cCodigo)
Local aArea		 	:= GetArea()
Local cMenIni    	:= "" 
Local cInscric   	:= ""
Local cTpInscr   	:= ""
Local cResumo		:= ""
Local cMsgLog		:= ""
Local cLayout		:= ""
Local cTpReg 		:= ""
Local cTpPcd 		:= ""
Local cNrPcd 		:= ""
Local cTpApr 		:= ""
Local cNrApr 		:= ""
Local cTpEEn 		:= ""
Local cAnoMes		:= AnoMes(dPar7)
Local cSub			:= "" 
Local cEmpMat		:= ""

Local nFAP			:= 0
Local nRAT			:= 0
Local nAcident		:= 0 
Local nI			:= 0
Local nCont			:= 0   
Local z1 			:= 0
Local nPos 			:= 0
Local nPos1 		:= 0
Local nS119			:= 0
Local nS120			:= 0
Local lContinua		:= .T.
Local cStatus		:= ""
Local cFPAS 		:= ""
Local aInfoFil   	:= {}
Local aEstObras  	:= {}
Local aErros		:= {}
Local aFilEnv		:= {}
Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local aX14			:= {}
Local aTabS119		:= {}
Local aTabS120		:= {}
Local aEstEd		:= {}
Local aArrayP 		:= {}	
Local aAreaRA0
Local dDataRef 
Local nX			:= 0
Local nHrInicio 
Local nContador		:= 0
Local nContErr		:= 0
Local nHrFim 	
Local nPosInco		:= 0
Local lPonto		:= .T. 

Local cFilEnv		:= ""
Local lEntEduc		:= .F.
Local lEmpMatriz	:= .F. //Verificar se é Matriz e não está informada na S119
Local lFilMatriz    := .F. //Verificar se não é Matriz e está informada como Matriz na S119
Local lTb119		:= .F. //Se encontrou a filial da tabela S119        
Local lCAEPF		:= .F.
Local cCAEPF		:= ""
Local cTpCAEPF		:= ""
Local aCAEPFF0F		:= {.T.,"","",""} //Valor inicial indiferente do cenário (Adequa a validacao)
Local cSGMTCAEPF	:= ""
Local lOBRA			:= .F.
Local cCEIObra		:= ""
Local cTpObra		:= ""
Local aObrasF0F		:= {.T.,"",""} //Valor inicial indiferente do cenário (Adequa a validacao)
Local lMatriz		:= .F.
Local aResumo		:= {}
Local aTabS119		:= {}
Local aTabS120		:= {}
Local lExtS119		:= .F.
Local lExtS120		:= .F.
Local lExtemp		:= .F.
Local cChave		:= ""
Local nOpcao		:= 0
Local nCol			:= 0
Local lIgual		:= .F.
Local lRccCompart	:= .F.
Local nManut		:= 0
Local lContinua		:= .T.
Local aColsManut	:= {}
Local lExtS037		:= .F.
Local aCodTer		:= {}
Local nPos2 		:= 0
Local nS137 		:= 0
               
Default cMesAnoP 	:= ""
Default nOpcAP 		:= 1               
Default aArrayFilP 	:= {}
Default cVersEnvio	:= "2.2" //Responsavel por armazenar a versão do layout de envio
Default nOpcAux     := 3   
Default aDdsX14     := {}
Default aRegsManut  := {}
Default aRegS119	:= {}
Default aRegS120	:= {}
Default cFilRCC		:= xFilial("RCC")
Default lPeriod     := .F.
Default cCodigo		:= ""

Private aInfRAIS 	:= {}

cFilEnv				:= aArrayFilP[2]
aFilEnv				:= aArrayFilP[3]
If Len(aArrayFilP) > 3
	lMatriz := aArrayFilP[4]
EndIf

If( Len(aRegS119) > 0 ) .OR. ( Len(aRegS120) > 0 ) .OR. ( Len(aDdsX14) )
	lExtemp := .T.
EndIf

If Empty(xFilial("RCC"))
	lRccCompart := .T.
EndIf

//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef			:= cToD( "01/" + SubStr( cMesAnoP, 1, 2 ) + "/" + SubStr( cMesAnoP, 3, 4 ) )

//Se for exclusão em Lote
If nOpcAP == 5
	nOpcAux := 5
EndIf

nOpcao := nOpcAux
 
If Len(aFilEnv) > 0
	lTb119 := .F.
	//Inicio de Operação
	nHrInicio := Seconds()

	For nI := 1 To Len(aFilEnv)
    	//Limpa para proxima carga de filial
    	aEstEd := {}
    	
    	//Reseta valor para o padrão da tela
    	nOpcAux := nOpcao

    	lIgual := .F.
	
		//Inicializa regua de processamento
		ProcRegua(nI)

		//Verifica a filial da tabela RCC logada e se for a mesma da filial que esta sendo enviada
		//o fluxo segue, se não volta para o topo
		If lExtemp .and. !lRccCompart
			If !AllTrim(xFilial("RCC", aFilEnv[nI])) $ Alltrim(cFilRCC)
				lLog := .F.
				Loop
			EndIf
		EndIf
  	    	    	   																           	              		                                              		           		           		           	
		//Busca informacoes detalhadas da filial pois FWLoadSM0 nao traz todas necessarias 
		fInfo(aInfoFil, aFilEnv[nI], cEmpAnt)

	    //Limpa variaveis       	
		cInscric := ""
		cTpInscr := "" 

       //Busca CNPJ ou CEI da Filial e Tipo de Inscricao
		If Valtype(aInfoFil[15]) <> "N" 
       	//--------------------------------------
       	//| Gera Obra | Se for CEI e Produtor 
       	//| 1 ->CEI   | Rural for vazio
       	//----------------------------------------
			If Val(aInfoFil[15]) == 1 .AND. Empty(aInfoFil[12]) 
				//Realiza a busca pela OBRA na tabela F0F
				lOBRA := fBuscaOBRA( aFilEnv[nI], @cCEIObra, @cTpObra )
				aObrasF0F := {lOBRA, cCEIObra, cTpObra}
				
				//Se não encontrar na F0F, segue o fluxo normal
				If lOBRA
					cInscric := cCEIObra //CEI
					cTpInscr := "4"
				EndIf

       	//--------------------------------------
       	//| Gera Empresa | Se for CNPJ/CGC 
       	//| 2 ->CNPJ     | 
       	//----------------------------------------
			ElseIf val(aInfoFil[15]) == 2 
				cInscric := aInfoFil[8] //CGC
				cTpInscr := "1"

       	//--------------------------------------------
       	//| Gera CAEPF               | Se for CEI mas 
       	//| 1 ->CEI + 1 ->Prod Rural | estiver cadastrado
       	//| 3 ->CPF                  | como Produtor Rural
       	//|                          | ou se for CPF
       	//-------------------------------------------------
			ElseIf val(aInfoFil[15]) == 3 .OR. ( val(aInfoFil[15]) == 1 .AND. !Empty(aInfoFil[12]) )
				//Realiza a busca pelo CAEPF na tabela F0F
				lCAEPF := fBuscaCAEPF( aFilEnv[nI], @cCAEPF, @cTpCAEPF )

				//Caso SIGAMAT esteja como CEI e Produtor Rural for diferente de "1 - Pessoa Física" = Bloqueia
				If ( val(aInfoFil[15]) == 1 .AND. aInfoFil[12] $ "2|3" )
					cSGMTCAEPF = aInfoFil[12]
					lCAEPF := .F.
				EndIf
				
				//Se não encontrar na F0F, segue o fluxo normal
				If lCAEPF
					cInscric := cCAEPF //CAEPF
					cTpInscr := "3"
				EndIf
				
				aCAEPFF0F := {lCAEPF, cCAEPF, cTpCAEPF, cSGMTCAEPF}
				
			EndIf 
       Else
       	//--------------------------------------
       	//| Gera Obra | Se for CEI e Produtor 
       	//| 1 ->CEI   | Rural for vazio
       	//---------------------------------------- 
			If aInfoFil[15] == 1 .AND. Empty(aInfoFil[12])
				//Realiza a busca pela OBRA na tabela F0F
				lOBRA := fBuscaOBRA( aFilEnv[nI], @cCEIObra, @cTpObra )
				aObrasF0F := {lOBRA, cCEIObra, cTpObra}
				
				If lOBRA
					cInscric := cCEIObra //CEI
					cTpInscr := "4"
				EndIf

       	//--------------------------------------
       	//| Gera Empresa | Se for CNPJ/CGC 
       	//| 2 ->CNPJ     | 
       	//----------------------------------------
			ElseIf aInfoFil[15] == 2 
				cInscric := aInfoFil[8] //CGC
				cTpInscr := "1"

       	//--------------------------------------------
       	//| Gera CAEPF               | Se for CEI mas 
       	//| 1 ->CEI + 1 ->Prod Rural | estiver cadastrado
       	//| 3 ->CPF                  | como Produtor Rural
       	//|                          | ou se for CPF
       	//-------------------------------------------------
			ElseIf aInfoFil[15] == 3 .OR. ( aInfoFil[15] == 1 .AND. !Empty(aInfoFil[12]) )
				
				//Realiza a busca pelo CAEPF na tabela F0F
				lCAEPF := fBuscaCAEPF( aFilEnv[nI], @cCAEPF, @cTpCAEPF )

				//Caso SIGAMAT esteja como CEI e Produtor Rural for diferente de "1 - Pessoa Física" = Bloqueia
				If ( aInfoFil[15] == 1 .AND. aInfoFil[12] $ "2|3" )
					cSGMTCAEPF = aInfoFil[12]
					lCAEPF := .F.
				EndIf
				
				//Se não encontrar na F0F, segue o fluxo normal
				If lCAEPF
					cInscric := cCAEPF //CAEPF
					cTpInscr := "3"
				EndIf
				
				aCAEPFF0F := {lCAEPF, cCAEPF, cTpCAEPF, cSGMTCAEPF}
				
			EndIf
		EndIf       
		
		//Busca informacoes do Parametro45 // ponto		           	     
		fCar_RAIS(@aInfRAIS, aFilEnv[nI],.T., substr(cAnoMes,1,4))
		
		//Busca informacoes da tabela S037		           	     
		If Len(aDdsX14) == 0
			fInssEmp(aFilEnv[nI],@aX14,.F.,cAnoMes)
		Else
			lExtS037 := .T.
			
			aX14 := aClone(aDdsX14)
			//"Empurrra" todos para baixo e adiciona a STRING "S119" ou "S120" -> Compatibilidade
			For nX := 1 To Len(aX14)
				If lPeriod //Caso use mês/ano, empurra somente 1
					aSize( aX14[nX], Len(aX14[nX])+1 )
					AIns( aX14[nX], 1 )
					aX14[nX,1] := cCodigo
				Else //Caso não use mês/ano, empurra 2 para ajustar
					//Ajusta o aCols com o mesmo resultado do fCarrTab
					aSize( aX14[nX], Len(aX14[nX])+2 )
					AIns( aX14[nX], 1 )
					aX14[nX,1] := cCodigo
					AIns( aX14[nX], 3 )
					aX14[nX,3] := "      " //Adiciona uma 'data vazia'
				EndIf
			Next
		EndIf

		//carrega dados de contratacao pessoa com deficiencia             
		If( Len(aRegS119) == 0 )
			fCarrTab( @aTabS119, "S119",/*dDataRef*/,.T.,/*cAnoMes*/,/*lCarNew*/,aFilEnv[nI])
		Else
			lExtS119 := .T.
			
			aTabS119 := aClone(aRegS119)
			
			//"Empurrra" todos para baixo e adiciona a STRING "S119" ou "S120" -> Compatibilidade
			For nX := 1 To Len(aTabS119)
				If lPeriod //Caso use mês/ano, empurra somente 1
					aSize( aTabS119[nX], Len(aTabS119[nX])+1 )
					AIns( aTabS119[nX], 1 )
					aTabS119[nX,1] := cCodigo
				Else //Caso não use mês/ano, empurra 2 para ajustar
					//Ajusta o aCols com o mesmo resultado do fCarrTab
					aSize( aTabS119[nX], Len(aTabS119[nX])+2 )
					AIns( aTabS119[nX], 1 )
					aTabS119[nX,1] := cCodigo
					AIns( aTabS119[nX], 3 )
					aTabS119[nX,3] := "      " //Adiciona uma 'data vazia'
				EndIf
			Next				
		EndIf
		
		//carrega as entidades de ensino dos tomadores 
		If( Len(aRegS120) == 0 )
			fCarrTab( @aTabS120, "S120",/*dDataRef*/,.T.,/*cAnoMes*/,/*lCarNew*/,aFilEnv[nI])
		Else
			lExtS120 := .T.
			
			aTabS120 := aClone(aRegS120)

			For nX := 1 To Len(aTabS120)
				If lPeriod
					aSize( aTabS120[nX], Len(aTabS120[nX])+1 )
					AIns( aTabS120[nX], nCol )
					aTabS120[nX,1] := cCodigo
				Else
					aSize( aTabS120[nX], Len(aTabS120[nX])+2 )
					AIns( aTabS120[nX], 1 )
					aTabS120[nX,1] := cCodigo
					AIns( aTabS120[nX], 3 )
					aTabS120[nX,3] := "      "              
				EndIf 
			Next
		EndIf
		
		//Se for extemporâneo vindo da Manutenção de Tabelas
		//Se não possuir mes/ano, devemos ajustar o array contendo somente as alteraçoes
		If lExtemp
			aColsManut := aClone(aRegsManut)
			If !lPeriod
				For nManut := 1 to Len(aColsManut)
					aSize( aColsManut[nManut], Len(aColsManut[nManut])+1 )
					AIns( aColsManut[nManut], 3 )
					aColsManut[nManut,3] := "      "
				Next
			EndIf
		EndIf
		
		If ExistFunc("fChav119") .and. lExtS037
			nPos2 := 0
			nS137 := 0
			While nPos2 == 0 .And. nS137 <= 4 
				nS137++
				nPos2 := Ascan(aX14,{|x| AllTrim(x[2]) + AllTrim(x[3]) == fChav119(nS137, .F., Alltrim(aFilEnv[nI]),Iif(lPeriod, AllTrim(cAnoMes),"")) })
			EndDo
			
			If lExtS037 .And. nPos2 > 0
				For nX := 1 To Len(aColsManut)
					If fCompArray(aColsManut[nX],aX14[nPos2])
						lIgual := .T.
						Exit
					EndIf
				Next
				
				If !lIgual
					nPos2 := 0
				EndIf
				
				If nPos2 == 0
					Loop
				EndIf
			Elseif nPos2 == 0
				Loop
			EndIf
		EndIf
		
		If ExistFunc("fChav119")
			//Busca o registro da tabela S120 
			nPos1 := 0
			nS120 := 0
			While nPos1 == 0 .And. nS120 <= 4 
				nS120++
				nPos1 := Ascan(aTabS120,{|x| AllTrim(x[2]) + AllTrim(x[3]) + AllTrim(x[6]) == fChav119(nS120, .F., Alltrim(aFilEnv[nI]),Iif(lPeriod, AllTrim(cAnoMes),"")) })
			EndDo

			If lExtS120 .And. nPos1 > 0
				For nX := 1 To Len(aColsManut)
					If fCompArray(aColsManut[nX],aTabS120[nPos1])
						lIgual := .T.
						Exit
					EndIf
				Next
				
				If !lIgual
					nPos1 := 0
				EndIf
				
				If nPos1 == 0
					Loop
				EndIf 
			EndIf
		Else
			nPos1	:= Ascan(aTabS120,{|x| x[2] == aFilEnv[nI] }) // registro da filial
		EndIf   
	
		If Len(aEstEd) == 0  // so deve carregar uma vez este array	   
			If nPos1 > 0 
            If (Alltrim(aTabS120[nPos1,2]) == Alltrim(aFilEnv[nI]) .Or. Empty(aTabS120[nPos1, 2]) ).And. Empty(aTabS120[nPos1,6])
                Aadd(aEstEd, {aTabS120[nPos1,7], aTabS120[nPos1,2]} )
            Endif
			EndIf	 	    	                                                                                      				           	    									
		EndIf	
		
		//Busca somente o campo 30 (Sub Patronal) , que nao consta no fInssEmp.
		If cTpInscr == "4" 
			If FpHist82(aFilEnv[nI],"14",RhTamFilial(aFilEnv[nI])+cAnoMes+Str(1,1)+"4" ) .Or.;
					FpHist82(aFilEnv[nI],"14",RhTamFilial(Space(FWGETTAMFILIAL))+cAnoMes+Str(1,1)+"4" ) .or.;
					Fphist82(aFilEnv[nI],"14",RhTamFilial(aFilEnv[nI])+ "      " +Str(1,1)+"4" ) .or. ;
					Fphist82(aFilEnv[nI],"14",RhTamFilial(Space(FWGETTAMFILIAL))+"      " +Str(1,1)+"4") 
					cSub := IIf(SubStr(SRX->RX_TXT,49,01)=='3',"",SubStr(SRX->RX_TXT,49,01))
			EndIf
		EndIf
						
		If Len(aX14) > 0 .Or. Len(aDdsX14) > 0    
			// Dados da Filial 
			cNrPcd := cTpPcd := cTpReg := cTpApr := cNrApr := cTpEEn := cEmpMat := ""
			
			lEmpMatriz := .F.
			lFilMatriz := .F.

			If ExistFunc("fChav119")
				nS119 := 0
				nPos  := 0
				//Busca o registro da tabela S119 
				While nPos == 0 .And. nS119 <= 8 
					nS119++
					nPos := Ascan(aTabS119,{|x| AllTrim(x[2]) + AllTrim(x[3]) + AllTrim(x[8]) == fChav119(nS119, .F., alltrim(aFilEnv[nI]), Iif(lPeriod, AllTrim(cAnoMes),"")) })
				EndDo

				If lExtS119 .And. nPos > 0
					For nX := 1 To Len(aColsManut)
					
						//Ajustando o array com registros alterados
					
						If fCompArray(aColsManut[nX],aTabS119[nPos])
							lIgual := .T.
							Exit
						EndIf						
					Next
					If !lIgual
						nPos := 0
					EndIf
					
					If nPos == 0
						Loop
					EndIf 
				EndIf

				If nPos > 0
					cTpReg := AllTrim(aTabS119[nPos][9])
					cTpApr := aTabS119[nPos][10]
					cNrApr := aTabS119[nPos][11]
					cTpEEn := aTabS119[nPos][12]
					cTpPcd := aTabS119[nPos][6]
					cNrPcd := aTabS119[nPos][7]
					If Len(aTabS119[nPos]) >= 13
						cEmpMat:= IIF(ValType(aTabS119[nPos][13]) =="N",CValToChar(aTabS119[nPos][13]),aTabS119[nPos][13])// Empresa Matriz					
					Endif
				EndIf			
			Else
				nPos	:= Ascan(aTabS119,{|x| alltrim(x[2])== alltrim(aFilEnv[nI])+"" })
			   If nPos > 0
					cTpReg := AllTrim(aTabS119[nPos][9])
					cTpApr := aTabS119[nPos][10]
					cNrApr := aTabS119[nPos][11]
					cTpEEn := aTabS119[nPos][12]
					cTpPcd := aTabS119[nPos][6]
					cNrPcd := aTabS119[nPos][7]
					If Len(aTabS119[nPos]) >= 13
						cEmpMat:= aTabS119[nPos][13] // Empresa Matriz
					EndIf			   
			   Else
					nPos1	:= Ascan(aTabS119,{|x| alltrim(x[2]) == ""+"" })
					If nPos1 > 0
						cTpReg := AllTrim(aTabS119[nPos1][9])
						cTpApr := aTabS119[nPos1][10]
						cNrApr := aTabS119[nPos1][11]
						cTpEEn := aTabS119[nPos1][12]
						cTpPcd := aTabS119[nPos1][6]
						cNrPcd := aTabS119[nPos1][7]
						If Len(aTabS119[nPos1]) >= 13
							cEmpMat:= aTabS119[nPos1][13] // Empresa Matriz
						EndIf
					EndIf
				EndIf	
			EndIf

			//Se a filial que está sendo lida é a matriz, se sim verifica se foi preenchido o campo empresa matriz da tabela S119
			If nPos > 0 .Or. nPos1 > 0
				lEmpMatriz:= If(cFilEnv == aFilEnv[nI] .AND. lMatriz, If(cEmpMat == "2", .T., .F.),.F.)
				lFilMatriz:= If(cFilEnv <> aFilEnv[nI], If(cEmpMat == "1", .T., .F.),.F.)
				lTb119 := .T.
			Else
				lTb119 := .F.
			Endif	
			
			If Len(aX14) > 0 .AND. !lExtS037
				nRAT     := Round(aX14[29,1]*100,2)
				cCodTerc := aX14[25,1]
				nPercAc  := aX14[3,1]*100
				nFAP 	 := nPercAc / (aX14[29,1]*100)
			ElseIf Len(aX14) > 0 .AND. lExtS037
				//Inicializa variavel aX14 para recuperar o CodTerceiro
				fInssEmp(aFilEnv[nI],@aCodTer,.F.,cAnoMes)

				nRAT     := Round(aX14[nPos2,8]*100,2)
				cCodTerc := aCodTer[25,1]
				nPercAc  := aX14[nPos2,7]*100
				nFAP     := nPercAc / (aX14[nPos2,8]*100)
				
				//Reseta os valores do aX14 para não influenciar extemporâneo
				aCodTer := {}
			EndIf
			cFPAS := alltrim(str(val(aInfoFil[17])))
			lPonto := If(cVersEnvio < "2.3", Empty(aInfRAIS[14]), Empty(cTpReg))
			
			// tem que ter tipo e numero de inscricao, percetual acidente trabalho, CNAE, RAT, Contrata aprendiz e Informação de ponto
			If !(Empty(cTpInscr)) .AND. !(Empty(cInscric)) .AND. !(Empty(aInfoFil[16])) .AND. !(Empty(cTpApr)) .AND. !lPonto .AND. !lEmpMatriz .AND. !lFilMatriz .AND. lTb119
				
				//Montando chave de pesquisa do evento no TAF
				cChave := cTpInscr + ";" + cInscric + ";" + cMesAnoP
				
				//Se for Extemporâneo ou Exclusão em Lote, consulta o Status
				If ( FunName() == "GPEA320" .And. lExtemp ) .OR. nOpcAux == 5
					nOpcAux := fVerExtemp( "S-1005", cChave, nOpcAux, @cStatus, lContinua, cFilEnv, @aErros )
					
					//Se status 2 ou 4 -> Segue o fluxo | Se for diferente, aborta processo 
					If nOpcAP == 5
						If ( cStatus $ " |1|3|-1" )
							Loop
						EndIf

					//Se for Extemporâneo, gera a mensagem auxiliar
					ElseIf FunName() == "GPEA320" .And. lExtemp
						If cStatus == "2"
							aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(OemToAnsi(STR0086) + " " + aFilEnv[nI], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
							aAdd( aDados, aErros[1])
							aAdd( aDados, "")
							nContErr++
						EndIf
						aErros := {}
					EndIf					
				EndIf

				Aadd(aEstObras, {cTpInscr,;								//1  - Tipo da inscrição da Obra/Estabelecimento
					cInscric,;				    						//2  - Número da Inscrição da Obra/Estabelecimento
					cFPAS,;												//3  - FPAS
					cCodTerc,;			 					  			//4  - cod terceiro !
					aInfoFil[16],;				   						//5  - CNAE
					nRAT,;							   					//6  - RAT
					nPercAc,;								  			//7  - Perc Acidente
					aFilEnv[nI],;								   		//8  - Codigo Filial
					cSub ,;												//9  - Sub Patronal
					nFAP ,;												//10 - FAP
			 		Iif(cVersEnvio >= '2.3', cTpReg ,aInfRAIS[14]),;	//11 - Tipo de Registro de Ponto
					cTpApr,;											//12 - Contrata aprendiz
					cNrApr,;											//13 - Numero de Processo
					cTpEEn,;											//14 - Tipo de entidade educacional
					cTpPcd,;											//15 - Tipo de PCD
					cNrPcd,;											//16 - Processo PCD
					cMesAnoP,;											//17 - MesAno de Processamento
					nOpcAux,;											//18 - Armazena o nOpc do extemporâneo
					aEstEd})											//19 - Entidade Educativas da Filial

			Else 
				//Impressao
				If Empty(cMenIni)
					cMenIni := OemToAnsi(STR0060) //##"Inconsistências de Estabelecimento/Obra - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"                                                                                                                                                                                                                                                                                                                                                                                           						
						
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf
				
				//Mensagem de log que sera gravado
				cMsgLog := OemToAnsi(STR0086) //##"Filial"																																	
				
				//Mensagem de log
				cMsgLog += " " + aFilEnv[nI] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
				
				//Busca campos incosistentes
				fGp23InSM0(aLogProc, {cTpInscr,cInscric, /*aX14[3,1]*/,aInfoFil[16],/*nRAT*/,cTpApr,Iif(cVersEnvio >= "2.3",cTpReg, aInfRAIS[14]),aFilEnv[nI], lEmpMatriz, lFilMatriz, lTb119, aObrasF0F, aCAEPFF0F}, @cMsgLog,cVersEnvio)
				
				//------------------------------------------------------------------------------------------------------------------------------------
				//Estabelecimentos/Obras    XYZABC1230                                                                    Nâo Enviada ao TAF         "
				//Comentario do erro
				//
				//------------------------------------------------------------------------------------------------------------------------------------
				aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(OemToAnsi(STR0086) + " " + aFilEnv[nI], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
				nContErr++
				
				nPosInco:= aScan(aLogProc, "Filial -> "+ aFilenv[nI])
				
				//Tratando looping para pegar somente os registros uteis e não as sujeiras
				For nX := nPosInco + 1 To Len(aLogProc)-1
					aAdd(aDados, aLogProc[nX] )
				Next
				nPosInco := 0
				//Pula linha para deixar esteticamente melhor
				aAdd(aDados, "" )		 		 					 			 
			EndIf
			
			//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " + aFilEnv[nI]+" - "+ cInscric) //##"Gerando o registro de: "
		EndIf	
	Next nI
	
	If Len(aDdsX14) > 0 .And. !Empty(cMsgLog)
        aAdd( aDados, "" )
        aAdd( aDados, cMsgLog )
    EndIf	

	//Carga do parametro 14 no TAF	    
	For nI := 1 To Len(aEstObras)
		lContinua:= .T.
		
      If FunName() $ "GPEA320"
          nOpcAux:= aEstObras[nI,18]
      EndIf
      
		If ( nOpcAP == 1 .OR. nOpcAP == 5) .and. nOpcAux > 0 //Evita gerar qualquer integração de registro em transito "2"
		
			Begin Transaction
				cXml := '<eSocial>'
				cXml += '	<evtTabEstab>' 					 										
				cXml += '		<infoEstab>'

				If nOpcAux == 3 
					cXml += '		<inclusao>'
				ElseIf nOpcAux == 4
					cXml += '		<alteracao>'
				ElseIf nOpcAux == 5
					cXml += '		<exclusao>'
				EndIf

				cXml += '				<ideEstab>'
				cXml += '					<tpInsc>' + cValToChar( aEstObras[nI, 1] ) + '</tpInsc>'
				cXml += '					<nrInsc>' + aEstObras[nI, 2] + '</nrInsc>'
				cXml += '					<iniValid>' + substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2) + '</iniValid>'
				cXml += '					<fimValid>' + '' + '</fimValid>' 
		     	cXml += '				</ideEstab>'
		     	
				If nOpcAux <> 5
					cXml += '			<dadosEstab>'
					cXml += '				<cnaePrep>' + aEstObras[nI, 5] 		+ '</cnaePrep>'
					cXml += '				<aliqGilrat>'
					cXml += '					<aliqRat>' + AllTrim(Str(aEstObras[nI, 6])) + '</aliqRat>'
			     	
					If cValToChar( aEstObras[nI, 1] ) $ "1|4"
						cXml += '				<fap>' + alltrim(StrTran(Str(NoRound( aEstObras[nI, 10], 4 )), ".",",")) + '</fap>'
						cXml += '				<aliqRatAjust>' + AllTrim(StrTran(Str(aEstObras[nI, 7]), ".",",")) + '</aliqRatAjust>'
					Endif
			     	cXml += '				</aliqGilrat>'     	
	
					//Informando que é um Produtor Rural "2"
					If ( cValToChar( aEstObras[nI, 1] ) == "3" ) 
						cXml += '			<infoCaepf>'
						cXml += '				<tpCaepf>' + "2" + '</tpCaepf>'
						cXml += '			</infoCaepf>'
			     	Endif

					If !Empty(aEstObras[nI, 9]) 
						cXml += '			<infoObra>'
						cXml += '				<indSubstPatrObra>' + aEstObras[nI, 9] + '</indSubstPatrObra>'
						cXml += '			</infoObra>'
					Endif

					cXml += '				<infoTrab>'
					cXml += '					<regPt>'+ aEstObras[nI, 11] + '</regPt>'
					cXml += '					<infoApr>' 
					cXml += '						<contApr>' + cValToChar( aEstObras[nI, 12] ) + '</contApr>'
					cXml += '						<nrProcJud>' + AllTrim( cValToChar( aEstObras[nI, 13] ) ) + '</nrProcJud>'

					If aEstObras[nI, 14] == "1"
						cXml += '					<contEntEd>S</contEntEd>'
					Else
						cXml += '					<contEntEd>N</contEntEd>'
					Endif

					//Entidade Educativa
					If Val(aEstObras[nI, 14]) == 1
						aAreaRA0 := GetArea()
						lEntEduc	:= .F.
						
						For z1 := 1 to len(aEstObras[nI,19]) //aEstEd -> Ent Educ para esta filial
							dbSelectArea("RA0")
							RA0->(DbSetOrder(1))

							If RA0->(MsSeek(FwxFilial("RA0",aEstObras[nI, 8]) + aEstObras[nI,19,1,1])) .And. ( aEstObras[nI, 8] == aEstObras[nI,19,1,2] .Or. Empty(aEstObras[nI,19,1,2]) )
								If !Empty(RA0->RA0_CGC)
									cXml += '		<infoEntEduc><nrInsc>' + RA0->RA0_CGC + '</nrInsc></infoEntEduc>'
								Else
									aAdd( aErros, StrTran(OemToAnsi(STR0215),"(#)","("+aEstEd[z1,1]+")"))
									lContinua:= .F.
								EndIf
							ElseIf !lEntEduc
								cXml += '			<infoEntEduc></infoEntEduc>'
								lEntEduc := .T.
							Endif
						Next z1
						RestArea(aAreaRA0)
					Endif

					cXml += '					</infoApr>' 
					cXml += '					<infoPCD>' 

					If !(Empty( aEstObras[nI, 15] ))
						cXml += '					<contPCD>' + cValToChar( aEstObras[nI, 15] )	+ '</contPCD>'
						cXml += '					<nrProcJud>' + AllTrim( cValToChar( aEstObras[nI, 16] ) ) 	+ '</nrProcJud>'
					Else
						cXml += '					<contPCD></contPCD>'
						cXml += '					<nrProcJud></nrProcJud>'
					Endif

					cXml += '					</infoPCD>' 
					cXml += '				</infoTrab>'
					cXml += '			</dadosEstab>'
				EndIf
				
				If nOpcAux == 3 
					cXml += '		</inclusao>'
				ElseIf  nOpcAux == 4
					cXml += '		</alteracao>'
				ElseIf  nOpcAux == 5
					cXml += '		</exclusao>'
				Endif

				cXml += '		</infoEstab>'
	 			cXml += '	</evtTabEstab>'						
	 			cXml += '</eSocial>'

				If lContinua	 				 			
    				//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
    			 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1005")		 			
    			 	GrvTxtArq(cXml) // Geração do XML na System (Mediante o MV_XMLGPE)
		 		EndIf

			 	If Len( aErros ) <= 0
					//--------------------------------------------------------------
					//| Os erros serão impressos alinhados | Tamanho cabecalho: 132
					//| Colunas: Eventos (25+1) | Item/Registro (77+1) | Status (26)
					//| PADR("Eventos", 25) + " " + PADR("ITEM/REGISTRO", 77) + " " + PADR("STATUS", 26))
					//------------------------------------------------------------------------------------------------------------------------------------
					//Estabelecimentos/Obras    XYZABC1230                                                                    Enviada ao TAF com sucesso."
					If( Empty( aEstObras[nI ,8] ) )
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI, 2], 77) + " " + PADR(OemToAnsi(STR0030), 26) )
					Else
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI ,8] + " - " + aEstObras[nI, 2], 77) + " " + PADR(OemToAnsi(STR0030), 26) )
					EndIf

					//Se o percentual RAT ou Acidente de trabalho estiverem vazios, permite a carga mas avisa.
					If aEstObras[nI, 6] == 0 .Or. aEstObras[nI,7] == 0
						aAdd( aDados, "" )
						aAdd( aDados,  SUBSTR(OemToAnsi(STR0060),43,76) ) // Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatório:
					
						//Campo percentual Acidente de Trabalho Zerado
						If aEstObras[nI, 7] == 0
							aAdd(aDados,   OemToAnsi(STR0155) + " - " + OemToAnsi(STR0137)) // Tabela S037 Percentual Acidente de Trabalho
						EndIf 

						//Campo percentual RAT zerado					
						If aEstObras[nI, 6] == 0
							aAdd(aDados,   OemToAnsi(STR0155) + " - " + OemToAnsi(STR0136)) // Tabela S037 % RAT
						EndIf

						aAdd( aDados,  OemToAnsi(STR0214) ) // A menos que exista um processo permitindo os valores zerados para esse(s) campo(s), por este motivo a carga será realizada .
						aAdd( aDados, "" )
					Endif
					
					nContador++
					
   			ElseIf Len( aErros ) > 0
  					//Varrendo array de erro para envio de msg para log
  					cResumo	:= ""
  					for nCont:= 1 to len(aErros)
  						cResumo += aErros[nCont]
  					next
  					
  					aResumo := FWTxt2Array( cResumo, 125)
  					 
					//------------------------------------------------------------------------------------------------------------------------------------
					//Estabelecimentos/Obras    XYZABC1230                                                                    Nâo Enviada ao TAF         "
					//Comentario do erro
					//
					//------------------------------------------------------------------------------------------------------------------------------------
					If( Empty( aEstObras[nI ,8] ) )
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI, 2] + " " + OemToAnsi(STR0032), 77) + " " + PADR(OemToAnsi(STR0029), 26) )
					Else
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI ,8] + " - " + aEstObras[nI, 2] + " " + OemToAnsi(STR0032), 77) + " " + PADR(OemToAnsi(STR0029), 26) )
					EndIf
					
					For nCont := 1 To Len(aResumo)
						AaDD( aDados, aResumo[nCont] )
					Next
					
					AaDD( aDados, "" )
					nContErr++
  				EndIf						       	
    			
    			//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI, 2]) //##"Gerando o registro de: "
    		End Transaction	
       EndIf
	Next nI				
EndIf

RestArea(aArea)

//----------------------
//| Monta rodapé de LOG
//----------------------
If nOpcAP == 1 .AND. (!lExtemp) .OR. (Len(aEstObras) > 0 .and. Len(aDados) > 1)
	aAdd(aDados,"")
	aAdd(aDados,(OemToAnsi(STR0111)+" "+ OemToAnsi(STR0110) + " " + OemToAnsi(STR0025) ))	//"Resumo" ###"Carga Inicial" Estabelecimento/Obra
	aAdd(aDados, OemToAnsi(STR0009)+": " +  SecsToTime(nHrInicio))							//Inicio Processamento: A
	nHrFim 	:= SecsToTime(Seconds())
	aAdd(aDados,+OemToAnsi(STR0010)+":    " + nHrFim)											//Fim Processamento:    A   
	aAdd(aDados,"")
	aAdd(aDados,OemToAnsi(STR0077)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
	aAdd(aDados,OemToAnsi(STR0078)+": "+ ALLTRIM(STR(nContador)))						//Quantidade Registro(s) enviado(s) ao TAF
	aAdd(aDados,OemToAnsi(STR0151)+": "+ ALLTRIM(STR(nContErr)))						//Quantidade Registros Não Enviados ao TAF
	aAdd(aDados,"")
	aAdd(aDados,"")
EndIf

Return()        
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fObraCTT  ³ Autor ³ Glaucia Messina       ³ Data ³11/06/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Obras para o TAF via CTT       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fObraCTT()                                            	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fObraCTT(cMesAno, nOpcA, aLogProc, aDados, aFilInTaf, dDataRef, cVersEnvio, aDdsX14, nOpcAux, aRegsManut, aRegS119, aRegS120, cFilRCC, lPeriod, cCodigo)

//Váriáveis Strings
Local cMenIni		:= "" 
Local cCnae			:= ""
Local cMsgLog		:= ""
Local cSubPat		:= ""
Local cXml			:= ""
Local cLayout		:= ""
Local aFilEnv		:= ""
Local cFilEnv		:= ""
Local cQryWhere		:= "%"    
Local cMesAnoP 		:= ""
Local cTpReg 		:= ""
Local cTpApr 		:= "" 
Local cNrApr 		:= ""
Local cTpEEn 		:= ""
Local cAnoMes    	:= AnoMes(dDataRef)
Local cResumo		:= ""

//Variáveis numéricas
Local nI          	:= 0
Local z1 			:= 0
Local nOpcAP 		:= 1               
Local nPos  		:= 0
Local nPos1 		:= 0
Local nS119			:= 0

//Váriaveis Lógicas
Local lSemFilial 	:= .F.
Local lAchou		:= .F.
Local lContinua		:= .T.
Local lConsolid		:= .T.

//Váriaveis de Data
Local dDataRef 

//Alias/Arrays/Structs
Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local cAliasCTT  	:= GetNextAlias()
Local aResumo		:= {}
Local aLogCNPJ    	:= {}
Local aInfoFil    	:= {}
Local aEstObras   	:= {}
Local aErros		:= {}
Local aArrayP 		:= {}
Local aTabS119		:= {}
Local aTabS120		:= {}
Local aEstEd		:= {}
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local aAreaRA0
Local nCont         := 0
Local nContErr		:= 0
Local nContador		:= 0
Local nValor		:= 0
Local aArrayFilP	:= {}
Local nOpcao        := 0
Local lExtemp       := .F.
Local lExtS119      := .F.
Local lExtS120      := .F.
Local cChave        := ""
Local cStatus       := ""
Local aErros        := {}
Local nX            := 1
Local lIgual		:= .F.
Local nManut		:= 0
Local lContinua		:= .T.
Local aColsManut	:= {}
Local lExtS037		:= .F.
Local aCodTer		:= {}
Local nPos2 		:= 0
Local nS137 		:= 0
Local aX14			:= {}
Local lRccCompart	:= .F.

default cMesAno		:= ""
default nOpcA		:= 1               
default aFilInTaf	:= {}
Default cVersEnvio	:= "2.2"
Default aRegsManut  := {}
Default aRegS119	:= {}
Default aRegS120 	:= {}
Default cFilRCC		:= xFilial("RCC")
Default lPeriod     := .F.
Default aDdsX14 	:= {}
Default cCodigo		:= ""
Default nOpcAux		:= 3

//Se for exclusão em Lote
If nOpcA == 5
	nOpcAux := 5
EndIf

nOpcao := nOpcAux

cMesAnoP	:= cMesAno
nOpcAP		:= nOpcA               
aArrayFilP	:= aFilInTaf
  
cFilEnv		:= aArrayFilP[2]
lConsolid	:= aArrayFilP[1]

If( Len(aRegS119) > 0 ) .OR. ( Len(aRegS120) > 0 ) .OR. ( Len(aDdsX14) )
	lExtemp := .T.
EndIf

If Empty(xFilial("RCC"))
	lRccCompart := .T.
EndIf

//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf

//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef := cToD( "01/" + SubStr( cMesAnoP, 1, 2 ) + "/" + SubStr( cMesAnoP, 3, 4 ) )

//Limpa variaveis           
cInscric := ""
cTpInscr := "" 

//Busca informacoes da tabela S037		           	     
If Len(aDdsX14) > 0
	lExtS037 := .T.
	
	aX14 := aClone(aDdsX14)
	//"Empurrra" todos para baixo e adiciona a STRING "S119" ou "S120" -> Compatibilidade
	For nX := 1 To Len(aX14)
		If lPeriod //Caso use mês/ano, empurra somente 1
			aSize( aX14[nX], Len(aX14[nX])+1 )
			AIns( aX14[nX], 1 )
			aX14[nX,1] := cCodigo
		Else //Caso não use mês/ano, empurra 2 para ajustar
			//Ajusta o aCols com o mesmo resultado do fCarrTab
			aSize( aX14[nX], Len(aX14[nX])+2 )
			AIns( aX14[nX], 1 )
			aX14[nX,1] := cCodigo
			AIns( aX14[nX], 3 )
			aX14[nX,3] := "      " //Adiciona uma 'data vazia'
		EndIf
	Next
EndIf

//carrega dados de contratacao pessoa com deficiencia
If( Len(aRegS119) == 0 )
	fCarrTab( @aTabS119, "S119",/*dDataRef*/,.T.,/*cAnoMes*/,/*lCarNew*/,cFilEnv)
Else
	lExtS119 := .T.
	
	aTabS119 := aClone(aRegS119)
	
	//"Empurrra" todos para baixo e adiciona a STRING "S119" ou "S120" -> Compatibilidade
	For nX := 1 To Len(aTabS119)
		If lPeriod //Caso use mês/ano, empurra somente 1
			aSize( aTabS119[nX], Len(aTabS119[nX])+1 )
			AIns( aTabS119[nX], 1 )
			aTabS119[nX,1] := "S119"
		Else //Caso não use mês/ano, empurra 2 para ajustar
			//Ajusta o aCols com o mesmo resultado do fCarrTab
			aSize( aTabS119[nX], Len(aTabS119[nX])+2 )
			AIns( aTabS119[nX], 1 )
			aTabS119[nX,1] := "S119"
			AIns( aTabS119[nX], 3 )
			aTabS119[nX,3] := "      " //Adiciona uma 'data vazia'
		EndIf
	Next
 EndIf

//carrega as entidades de ensino dos tomadores 
If( Len(aRegS120) == 0 )
	fCarrTab( @aTabS120, "S120",/*dDataRef*/,.T.,/*cAnoMes*/,/*lCarNew*/,cFilEnv)
Else
	lExtS120 := .T.
	
	aTabS120 := aClone(aRegS120)

	For nX := 1 To Len(aTabS120)
	    If lPeriod
			aSize( aTabS120[nX], Len(aTabS120[nX])+1 )
			AIns( aTabS120[nX], nCol )
			aTabS120[nX,1] := "S120"
      Else
			aSize( aTabS120[nX], Len(aTabS120[nX])+2 )
			AIns( aTabS120[nX], 1 )
			aTabS120[nX,1] := "S120"
			AIns( aTabS120[nX], 3 )
			aTabS120[nX,3] := "      "              
      EndIf 
	Next
EndIf 

//Se for extemporâneo vindo da Manutenção de Tabelas
//Se não possuir mes/ano, devemos ajustar o array contendo somente as alteraçoes
If lExtemp
	aColsManut := aClone(aRegsManut)
	If !lPeriod
		For nManut := 1 to Len(aColsManut)
			aSize( aColsManut[nManut], Len(aColsManut[nManut])+1 )
			AIns( aColsManut[nManut], 3 )
			aColsManut[nManut,3] := "      "
		Next
	EndIf
EndIf   

cQryWhere:= "%(CTT_FILIAL in " + fTratWre(aArrayFilP,"CTT") + ")%"


if FunName() == "GPEA320" .AND. cCodigo $ "S037|S038"
    cQryWhere := StrTran(cQryWhere,"%","")
    
    cQryWhere:= "%"+cQryWhere+ " and (CTT_PERCAC = 0 AND CTT_PERRAT = 0)%"
endif

nHrInicio := Seconds()
 
#IFDEF TOP
	If !ExeInAs400()       		          			                      				                                                                                                              
		BeginSql alias cAliasCTT
			SELECT 
				CTT_FILIAL, CTT_TIPO2, CTT_CEI2, CTT_FPAS, CTT_CODTER, CTT_CNAE, CTT_PERRAT, CTT_FAP,  
				CTT_PERCAC, CTT_CUSTO, CTT_TPLOT, CTT_ICTPAT, CTT_CLASSE
			FROM 
				%table:CTT% CTT                                            
			WHERE 
				CTT.%notDel% AND %exp:cQryWhere%                  
           ORDER BY 
           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
		EndSql
                
		dbSelectArea(cAliasCTT)
	EndIf
#ELSE
	cAliasCTT := "CTT"
	dbSelectArea(cAliasCTT)       	
#ENDIF
           			
(cAliasCTT)->(dbGoTop()) //Posiciona no inicio do arquivo	
aEstObras := {}

While (cAliasCTT)->(!EOF())
	lIgual 		:= .F.
	aEstEd		:= {}
	
	//Verifica a filial da tabela RCC logada e se for a mesma da filial que esta sendo enviada
	//o fluxo segue, se não volta para o topo
	If lExtemp .and. !lRccCompart
		If !AllTrim(xFilial("RCC", cFilEnv)) $ Alltrim(cFilRCC)
			(cAliasCTT)->(dbSkip())
			Loop
		EndIf
	EndIf

   //Reseta valor para o padrão da tela
	nOpcAux := nOpcao
			
	If lSemFilial //Compartilhada
		lContinua := .T.
	ElseIf aScan(aArrayFilP[3], {|X| FwxFilial("CTT", X) == (cAliasCTT)->CTT_FILIAL}) > 0 //Exclusiva				
		lContinua := .T.
	Else
		lContinua := .F.		
	EndIf 
		    	    	    	 	    	    	
	If  lContinua .AND. (cAliasCTT)->CTT_TPLOT 	== "01" .And.;
						(cAliasCTT)->CTT_TIPO2	== "4" 	.And.;
						(cAliasCTT)->CTT_CLASSE == "2"
						
		If ExistFunc("fChav119") .and. lExtS037
			nPos2 := 0
			nS137 := 0
			While nPos2 == 0 .And. nS137 <= 4 
				nS137++
				nPos2 := Ascan(aX14,{|x| AllTrim(x[2]) + AllTrim(x[3]) == fChav119(nS137, .T., Alltrim(cFilEnv),Iif(lPeriod, AllTrim(cAnoMes),"")) })
			EndDo
			
			If lExtS037 .And. nPos2 > 0
				For nX := 1 To Len(aColsManut)
					If fCompArray(aColsManut[nX],aX14[nPos2])
						lIgual := .T.
						Exit
					EndIf
				Next
				
				If !lIgual
					nPos2 := 0
				EndIf
				
				If nPos2 == 0
					Loop
				EndIf
			Elseif nPos2 == 0
				(cAliasCTT)->(dbSkip())
				Loop
			EndIf
		EndIf
						
       If ExistFunc("fChav119")
			nS120 := 0
			nPos1 := 0
			//Busca o registro da tabela S120 
			While nPos1 == 0 .And. nS120 <= 8 
				nS120++
				nPos1 := Ascan(aTabS120,{|x| If(lSemFilial,AllTrim(x[2]),AllTrim(xFilial("CTT",x[2])))+ AllTrim(x[3])+ AllTrim(x[6])== fChav119(nS120, .T., If(lSemFilial, Alltrim(cFilEnv), AllTrim((cAliasCTT)->CTT_FILIAL)), AllTrim(cAnoMes), AllTrim((cAliasCTT)->CTT_CUSTO)) })
			EndDo
			
			If lExtS120 .and. nPos1 > 0
				For nX := 1 To Len(aColsManut)
					If fCompArray(aColsManut[nX],aTabS120[nPos1])
						lIgual := .T.
						Exit
					EndIf
				Next

				If !lIgual
					nPos1 := 0
				EndIf

				If nPos1 == 0
					(cAliasCTT)->(dbSkip())
					Loop
				EndIf
			EndIf			
       Else 
			// alimenta a tabela S120
			If lSemFilial
				nPos1	:= Ascan(aTabS120,{|x| ALLTRIM(x[6]) == ALLTRIM((cAliasCTT)->CTT_CUSTO) })
			Else
				nPos1	:= Ascan(aTabS120,{|x| AllTrim(xFilial("CTT",x[2]))+ ALLTRIM(x[6]) == alltrim((cAliasCTT)->CTT_FILIAL) + ALLTRIM((cAliasCTT)->CTT_CUSTO) })
			EndIf
       EndIf
       
		If Len(aEstEd) == 0  // so deve carregar uma vez este array	   
			If nPos1 > 0 
           If Alltrim(aTabS120[nPos1,6]) == Alltrim((cAliasCTT)->CTT_CUSTO)
           		Aadd(aEstEd, {aTabS120[nPos1,6], aTabS120[nPos1,7]})
           Endif
			EndIf	 	    	                                                                                      				           	    									
		EndIf	
	
		//Procura dados na tabela S119
		cTpReg :=  cTpApr := cNrApr := cTpEEn := ""
		
		If ExistFunc("fChav119")
			nPos := 0
			nS119:= 0
			//Busca o registro da tabela S119 
			While nPos == 0 .And. nS119 <= 8 
				nS119++
				nPos := Ascan(aTabS119, {|x| If(lSemFilial,AllTrim(x[2]),AllTrim(xFilial("CTT",x[2])))+ AllTrim(x[3])+ AllTrim(x[8]) == fChav119(nS119, .T., If(lSemFilial, Alltrim(cFilEnv), AllTrim((cAliasCTT)->CTT_FILIAL)), AllTrim(cAnoMes), AllTrim((cAliasCTT)->CTT_CUSTO))})
			EndDo			
			
			If lExtS119 .AND. nPos > 0
				For nX := 1 To Len(aColsManut)
					If fCompArray(aColsManut[nX],aTabS119[nPos])
						lIgual := .T.
						Exit
					EndIf						
				Next

				If !lIgual
					nPos := 0
				EndIf

				If nPos == 0
					(cAliasCTT)->(dbSkip())
					Loop
				EndIf
			EndIf						
	   Else 	
			If lSemFilial
				nPos	:= Ascan(aTabS119,{|x| alltrim(x[8])== alltrim((cAliasCTT)->CTT_CUSTO) })
			Else
				nPos	:= Ascan(aTabS119,{|x| AllTrim(xFilial("CTT",x[2]))+ alltrim(x[8]) == alltrim((cAliasCTT)->CTT_FILIAL) +  alltrim ((cAliasCTT)->CTT_CUSTO) })
			Endif
		EndIf

		If nPos > 0
			cTpReg := AllTrim(aTabS119[nPos][9])
			cTpApr := aTabS119[nPos][10]
			cNrApr := aTabS119[nPos][11]
			cTpEEn := aTabS119[nPos][12] 
		EndIf
		
		//Tratamento para remover caracteres do campo CNAE
		cCnae := AllTrim(StrTran(StrTran((cAliasCTT)->CTT_CNAE, "-",""), "/",""))
		
		//Busca informacao SubPatronal 
		cSubPat := ""
		
		If (cAliasCTT)->CTT_TIPO2 == "4" 						
			cSubPat := (cAliasCTT)->CTT_ICTPAT 				
		EndIf		
		
	    nRat      :=  (cAliasCTT)->CTT_PERRAT
        cCodTerc  :=  (cAliasCTT)->CTT_CODTER 
        nPercAc   :=  (cAliasCTT)->CTT_PERCAC
        nFap      :=  (cAliasCTT)->CTT_FAP
       
		If Len(aX14) > 0 .AND. lExtS037 
			//Inicializa variavel aCodTer para recuperar o CodTerceiro
			fInssEmp(aFilEnv[nI],@aCodTer,.F.,cAnoMes)
			
			//Verifica se foi preenchido pelo registro da CTT,
			//Se for, continua com ele, se não, recebe valor da S037 e S038
			nRat     := Iif( Empty(nRat)     , Round(aX14[nPos2,8]*100,2), nRat )                   
			cCodTerc := Iif( Empty(cCodTerc) , aCodTer[25,1]         , cCodTerc )
			nPercAc  := Iif( Empty(nPercAc)  , Round(aX14[nPos2,7]*100,2), nPercAc )
			nFap     := Iif( Empty(nFap)     , nPercAc/(aX14[nPos2,8]*100), nFap )
           
			//Reseta os valores do aCodTer para não influenciar extemporâneo
			aCodTer := {}
		EndIf

		cChave := (cAliasCTT)->CTT_TIPO2 + ";" + (cAliasCTT)->CTT_CEI2 + ";" + cMesAnoP			  	  		

		If( FunName() == "GPEA320"  .and. lExtemp ) .OR. nOpcAux == 5
			nOpcAux := fVerExtemp( "S-1005", cChave, nOpcAux, @cStatus, lContinua, cFilEnv, @aErros )
			
			If nOpcA == 5
				If ( cStatus $ " |1|3|-1" )
					(cAliasCTT)->(dbSkip())
					Loop
				EndIf
				
			ElseIf ( FunName() == "GPEA320"  .and. lExtemp )
				If cStatus == "2"
					aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(OemToAnsi(STR0086) + " " + aFilEnv[nI], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
					aAdd( aDados, aErros[1])
					aAdd( aDados, "")
					nContErr++
				EndIf
				aErros := {}
			Endif
			
		EndIf

		//Adiciona Obras	
		Aadd(aEstObras, {	(cAliasCTT)->CTT_FILIAL,; 
						  		(cAliasCTT)->CTT_TIPO2,;
						  		(cAliasCTT)->CTT_CEI2,;
						  		(cAliasCTT)->CTT_FPAS,;
						  		cCodTerc,;
					  	  		cCnae,;								  
					  	  		nRat,;
					  	  		nFAP,;
					  	  		npercAc,; 
					  	  		(cAliasCTT)->CTT_CUSTO,;
					  	  		cSubPat,;
					  	 		cTpReg,;			
					  	 		cTpApr,;			
					 	 		cNrApr,;			
					  	  		cTpEEn,;
					  	  		cMesAnoP,;
								nOpcAux })
	EndIf
	nS119 := 0
	nS120 := 0	
	(cAliasCTT)->(dbSkip())
EndDo
	
//Inicializa regua de processamento
ProcRegua(Len(aEstObras))
	
//Verifica as obras de Centro de Custo
For nI := 1 To Len(aEstObras)	
	//--------------
	//| Gerar Carga
	//-------------- 
	If nOpcAP == 1 .OR. nOpcAP == 5						   		   			   			 
		If !Empty(aEstObras[nI, 2]) .And. !Empty(aEstObras[nI, 3]) .And. !Empty(aEstObras[nI, 13]) .and.; 
   			!Empty(aEstObras[nI, 6]) .and. !Empty(aEstObras[nI, 12]) .And.; 
   			fGp23VlFil(nI, aEstObras, aLogCNPJ, nOpcAP, lSemFilial, lConsolid, 1) 

			nValor := nI

			 If FunName() $ "GPEA320"
				nOpcAux:= aEstObras[nI,17]
			 EndIf
         
			lRet := fCarrCTT( aEstObras, cMesAnoP, aEstEd, @aErros, cFilEnv, nOpcAux, nValor )
			
			If Len( aErros ) <= 0
				//--------------------------------------------------------------
				//| Os erros serão impressos alinhados | Tamanho cabecalho: 132
				//| Colunas: Eventos (25+1) | Item/Registro (77+1) | Status (26)
				//| PADR("Eventos", 25) + " " + PADR("ITEM/REGISTRO", 77) + " " + PADR("STATUS", 26))
				//------------------------------------------------------------------------------------------------------------------------------------
				//Estabelecimentos/Obras    XYZABC1230 123456789-0001 456487877787                                        Enviada ao TAF com sucesso."
					If( Empty( aEstObras[nI ,1] ) )
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0030), 26) )
					Else
						aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI ,1]+" - " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0030), 26) )
					EndIf

					//Se o percentual RAT ou Acidente de trabalho estiverem vazios, permite a carga mas avisa.
					If aEstObras[nI, 9] == 0 .Or. aEstObras[nI, 7] == 0
						aAdd( aDados, "" )
						aAdd( aDados,  SUBSTR(OemToAnsi(STR0060),43,76) ) // Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatório:
					
						//Campo percentual Acidente de Trabalho Zerado
						If aEstObras[nI, 9] == 0
							aAdd(aDados, SUBSTR(OemToAnsi(STR0156),9,10)  + " - " + OemToAnsi(STR0137)) // CTT_PERCAC - Percentual Acidente de Trabalho
						EndIf 
	
						//Campo percentual RAT zerado					
						If aEstObras[nI, 7] == 0
							aAdd(aDados,   SUBSTR(OemToAnsi(STR0154),9,10)  + " - " + OemToAnsi(STR0136)) // CTT_PERRAT % RAT
						EndIf
	
						aAdd( aDados,  OemToAnsi(STR0214) ) //A menos que exista um processo permitindo os valores zerados para esse(s) campo(s), por este motivo a carga será realizada.
						aAdd( aDados, "" )
					Endif
				
				nContador++
   			Else
				//Estabelecimentos/Obras    XYZABC1230                                                                    Nâo Enviada ao TAF         "
				If( Empty( aEstObras[nI ,1] ) )
					aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
				Else
					aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI ,1]+ " - " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
				EndIf
				
				//Varrendo array de erro para envio de msg para log
				cResumo := ""
				for nCont:= 1 to len(aErros)
					cResumo += aErros[nCont]
				next

				aResumo := FWTxt2Array( cResumo, 125)
				For nCont := 1 To Len(aResumo)
					aAdd( aDados, aResumo[nCont] )
				Next

				AaDD( aDados, "" )
   				nContErr++
   			EndIf		
                     	           
	 		//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI ,1] + " - " + aEstObras[nI, 3]) //##"Gerando o registro de: "
    	Else
			//------------------------------------------------------------------------------------------------------------------------------------
			//Estabelecimentos/Obras    XYZABC1230                                                                    Nâo Enviada ao TAF         "
			//Descricao dos erros diversos
			If( Empty( aEstObras[nI ,1] ) )
				aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
			Else
				aAdd( aDados, PADR(OemToAnsi(STR0025), 25) + " " + PADR(aEstObras[nI ,1]+" - " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3], 77) + " " + PADR(OemToAnsi(STR0029), 26) )
			EndIf
   		
	    	nContErr++
	    	If( Empty(aEstObras[nI, 2]) )
	    		aAdd(aDados, OemToAnsi(STR0152) ) //"O campo CTT_TIPO2 (Tipo Tomador eSocial) está vazio e seu preenchimento é obrigatório."
	    	EndIf
	    		
	    	If( Empty(aEstObras[nI, 3]) )
	    		aAdd(aDados, OemToAnsi(STR0153) ) //"O campo CTT_CEI2 (Inscr. Tomador eSocial) está vazio e seu preenchimento é obrigatório." 
			EndIf

	    	If empty(aEstObras[nI, 6])	
	    		aAdd(aDados, OemToAnsi(STR0157) ) //"O campo CTT_CNAE (CNAE) está vazio e seu preenchimento é obrigatório."
	    	Endif

	    	If empty(aEstObras[nI, 12])	
	    		aAdd(aDados, OemToAnsi(STR0158) ) //"O Campo Regime do Ponto está vazio e seu preenchimento é obrigatório, utilize a tabela S119"
	    	Endif	 

	    	If empty(aEstObras[nI, 13])	
	    		aAdd(aDados, OemToAnsi(STR0159) ) //"O Campo Contrata Aprendiz está vazio e seu preenchimento é obrigatório, utilize a tabela S11
	    	Endif
	    	aAdd(aDados, "")
	    	
    	EndIf	    	    		           		           	           	           	    							
	Else //Impressao			 	      						
		//Verifica campos vazios ou zerados
		
		
		If Empty(aEstObras[nI, 2]) .Or. Empty(aEstObras[nI, 3]) .Or. Empty(aEstObras[nI, 6]) .Or.;  
   				aEstObras[nI, 8] == 0 .And.;   					 
   				fGp23VlFil(nI, aEstObras, aLogCNPJ, nOpcAP, lSemFilial, lConsolid, 1) //Validacao CNPJ								  	    				
				
			If Empty(cMenIni) .And. Len(aLogProc) == 0
				cMenIni := OemToAnsi(STR0060) //##"Inconsistências de Estabelecimento/Obra - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"                                                                                                                                                                                                                                                                                                                                                                                           						
					
				aAdd(aLogProc, cMenIni)
				aAdd(aLogProc, "")
				aAdd(aLogProc, "")
			EndIf
			
			//Mensagem de log que sera gravado
			cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo"
					
			//Verifica inconsistencias								
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Posiciona na tabela CTT - Fisica                    	 	   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			CTT->(dbSetOrder(1))
			CTT->(MsSeek(aEstObras[nI, 1] + aEstObras[nI, 10]))										
			
			//Mensagem de log
		 	cMsgLog += " " + aEstObras[nI, 10] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
									 						 						 	
			//Busca campos incosistentes
			fGp23Inco(aLogProc, 3, "CTT", @cMsgLog)
			If empty(aEstObras[nI, 12])	
	    		cMsgLog += " " + OemToAnsi(STR0158) // rregime do ponto em branco
	    	Endif	 

	    	If empty(aEstObras[nI, 13])	
	    		cMsgLog += " " + OemToAnsi(STR0159) // rregime do ponto em branco
	    	Endif	 
			
			cMsgLog += " " + aEstObras[nI, 10] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
		EndIf
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI ,1] + " - " + aEstObras[nI, 2]) //##"Gerando o registro de: "			
	EndIf
Next nI
	
//Se impressao, adiciona Log de Inconsistencias do CNPJ
If nOpcAP == 2 
	For nI := 1 To Len(aLogCNPJ)		
		aAdd(aLogProc, OemToAnsi(STR0025)+" "+ aLogCNPJ[nI, 1] +" "+OemToAnsi(STR0061)) //##"Estabelecimentos/Obras"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_FPAS, CTT_CODTER"		
		aAdd(aLogProc, OemToAnsi(STR0062)) //##"CTT_CNAE, CTT_PERRAT, CTT_FAT ou CTT_PERCAC"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
		aAdd(aLogProc, "")
	Next nI
Else
	//Grava log
	//cMsgLog := OemToAnsi(STR0025) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Estabelecimentos/Obras" ##"Falha no envio ao TAF: "
	//fGp23GrLog(aFilEnv[1], "S1005", cMsgLog, "2")		
EndIf    

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

//----------------------
//| Monta rodapé de LOG
//----------------------
If nOpcAP == 1 .AND. (!lExtemp) .OR. (Len(aEstObras) > 0 .and. Len(aDados) > 1)
	aAdd(aDados,"")
	aAdd(aDados,(OemToAnsi(STR0111)+" "+ OemToAnsi(STR0110) + " " + OemToAnsi(STR0025) ))	//"Resumo" ###"Carga Inicial" Estabelecimento/Obras
	aAdd(aDados, OemToAnsi(STR0009)+": " +  SecsToTime(nHrInicio))							//Inicio Processamento: A
	nHrFim 	:= SecsToTime(Seconds())
	aAdd(aDados,+OemToAnsi(STR0010)+":    " + nHrFim)											//Fim Processamento:    A   
	aAdd(aDados,"")
	aAdd(aDados,OemToAnsi(STR0077)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
	aAdd(aDados,OemToAnsi(STR0078)+": "+ ALLTRIM(STR(nContador)))						//Quantidade Registro(s) enviado(s) ao TAF
	aAdd(aDados,OemToAnsi(STR0151)+": "+ ALLTRIM(STR(nContErr)))						//Quantidade Registros Não Enviados ao TAF
	aAdd(aDados,"")
	aAdd(aDados,"")
EndIf

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23VlFil³ Autor ³ Alessandro Santos     ³ Data ³24/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao se CNPJ esta cadastrado para mais de 1 filial   ³±± 
±±³          ³e se RAT, FAP e RAT Alterado estao diferentes - Consolidado ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23VlFil()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Estabelecimentos e Obras/2-Portuarios          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23VlFil(nPosAtu, aDados, aLogCNPJ, nOpcA, lSemFilial, lConsolid, nTpCarga)

Local nI   := 0
Local nPos 	:= 0
Local lRet 	:= .T.
Local aArea := GetArea()

//Tratamento para inconsistenacia de CNPJ repetido - Apenas para consolidado
If lConsolid .And. !lSemFilial
	For nI := 1 To Len(aDados)						
		//CNPJ repetido e com divergencias
		If nTpCarga == 1 //Estabelecimentos/Obras 
			If nI <> nPosAtu .And. (aDados[nI, 2] == aDados[nPosAtu, 2] .And. aDados[nI, 3] == aDados[nPosAtu, 3]) .And.; 
				(aDados[nI, 5] <> aDados[nPosAtu, 5] .Or.aDados[nI, 6] <> aDados[nPosAtu, 6])
				
				
				If nOpcA == 2 // Se impressao adiciona informacao de divergencia no CNPJ				 
					nPos := aScan(aLogCNPJ, {|X| X[1] == aDados[nI, 3]})
				
					If nPos == 0				 				
			 			Aadd(aLogCNPJ, {aDados[nI, 3]})
			 		EndIf 						       	 							  	    						  	  				 
				EndIf
			
				lRet := .F.
			EndIf
		Endif
	Next nI
EndIf

RestArea(aArea)

Return(lRet)	


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargLota ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de lotacoes para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargLota()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fCargLota(cMesAnoP, nOpcAP, aLogProc, aDados, aArrayFilP,dPar7, cVersEnvio, lSM0, cCodTerc, nOpcAux)

Local oModel     	:= Nil

//Variáveis String
Local cMenIni     	:= ""
Local cMsgLog		:= "" 
Local cXml			:= ""
Local cLayout		:= ""
Local cLotInsc		:= "02|03|04|05|06|07|08|09"
Local cFilEnv		:= ""   
Local cQryWhere		:= "%(CTT_FILIAL >= '"+ Space(TamSx3("CTT_FILIAL")[1])+ "')%"
Local cAliasCTT  	:= GetNextAlias()
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local cFPAS
Local cChaveTAF		:= ""

//Variáveis Numerico
Local nIndex     	:= 5
Local nOpc       	:= 3
Local nTerc
             
//Variáveis Array
Local aArrayP 		:= {}
Local aErros		:= {}
Local aParam 		:= Array(4)
Local aRet      	:= {}
Local aExclu	  	:= {}
Local aInfoFil    	:= {}
Local aX14			:= {}

//Variáveis Lógicas
Local lSemFilial 	:= .F.
Local lContinua		:= .T.
Local lGeraSM0		:= .F.

//Variaveis de Auxilio de Erro
Local aAuxErro		:= {}
Local aConcat		:= ""
Local nX 			:= 0 

Local nHrInicio 
Local nContador	:= 0
Local nContErr	:= 0
Local nHrFim 	
Local nStep     := If (FunName() <> "GPEA320",2,1)
Local cAnoMesP	:= ""

Local cStatus := ""

default cMesAnoP := ""
default nOpcAP	:= 1               
default aArrayFilP	:= {}
Default cVersEnvio	:= "2.2"
Default lSM0		:= .F.
default cCodTerc  := ""
default nOpcAux   := nOpc

cFilEnv		:= aArrayFilP[2]

cAnoMesP  := SUBSTR(cMesAnoP,3) + SUBSTR(cMesAnoP,1,2)

//Se for exclusão em Lote
If nOpcAP == 1
	nOpcAux := 3
ElseIf nOpcAP == 5
	nOpcAux := 5
EndIf

//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf	

If !Empty(cFilEnv)

	fInfo(aInfoFil, cFilEnv, cEmpAnt)
	fInssEmp(cFilEnv,@aX14,.F.,cAnoMesP)

	//Inicio de Operação
	nHrInicio := Seconds()

	//Busca informacoes CTT - Centro de Custo
	If !ExeInAs400()       		                                                                                                                                    
		BeginSql alias cAliasCTT
			SELECT 
				CTT_FILIAL, CTT_CUSTO, CTT_NOME, CTT_TPLOT, CTT_TIPO, CTT_CEI, CTT_FPAS, CTT_CODTER, 
				CTT_TPINCT,	CTT_NRINCT, CTT_TPINPR, CTT_NRINPR, CTT_TIPO2, CTT_CEI2, CTT_CLASSE
			FROM 
				%table:CTT% CTT                                            
			WHERE 
				CTT.%notDel% AND %exp:cQryWhere% 	           	 
			ORDER BY 
				CTT.CTT_FILIAL, CTT.CTT_CUSTO
			EndSql
		dbSelectArea(cAliasCTT)
   EndIf
    
	//Posiciona no inicio do arquivo
	(cAliasCTT)->(dbGoTop())

	//Inicializa regua de processamento
	ProcRegua((cAliasCTT)->(RecCount()))   
    
	While (cAliasCTT)->(!EOF())    	
		//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aArrayFilP[3], {|X| Alltrim(FwxFilial("CTT", X)) == Alltrim((cAliasCTT)->CTT_FILIAL)}) > 0       //Exclusiva
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf         
 
 		If lContinua .and. (cAliasCTT)->CTT_CLASSE == "2"

			cCodLot := IIf(lSemFilial,(cAliasCTT)->CTT_CUSTO, (cAliasCTT)->CTT_FILIAL+(cAliasCTT)->CTT_CUSTO)
			aAuxErro := {}
			
			//--------------------------------
			//| Realizando a geração da carga 
			//--------------------------------			
	 		If nOpcAP == 1 .OR. nOpcAP == 5
				CTT->(dbSetOrder(1))
				CTT->(MsSeek((cAliasCTT)->CTT_FILIAL + (cAliasCTT)->CTT_CUSTO)) 
				
				//Se for extemporâneo ou Exclusão em Lote
				If lSM0 .Or. FunName() == "GPEA320" .Or. nOpcAP == 5
					cChaveTAF := cCodLot + ";" + cMesAnoP
					nOpcAux := fVerExtemp( "S-1020", cChaveTAF, nOpcAP, @cStatus, lContinua, cFilEnv, @aErros )
					
					//Se status 2 ou 4 -> Segue o fluxo | Se for diferente, aborta processo 
					If nOpcAP == 5
						If ( cStatus $ " |1|3|-1" )
							(cAliasCTT)->(dbSkip())
							Loop
						EndIf
					EndIf
				Endif				

	    		lContinua := fGp23Inco(aLogProc, 2, "CTT", @cMsgLog, .F., aAuxErro)
	    		
    			If lContinua  .and. (cAliasCTT)->CTT_CLASSE == "2"
					If !Empty((cAliasCTT)->CTT_TPLOT) .or. (((cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. !Empty((cAliasCTT)->CTT_TIPO2) .AND. !Empty((cAliasCTT)->CTT_CEI2)))
		
						cFPAS:=(cAliasCTT)->CTT_FPAS 
						nTerc:=(cAliasCTT)->CTT_CODTER
							
						If (cAliasCTT)->CTT_TPLOT $ "01" 
							If empty(cFPAS)  
								cFPAS := AllTrim(Str(Val(aInfoFil[17])))
								lGeraSM0 := .T.
							Else
								lGeraSM0 := .F.
							EndIf
							If Empty(nTerc) 
								if !Empty(cCodTerc) 
									nTerc := CVALTOCHAR(cCodTerc)
								Else
									nTerc := aX14[25,1]
								EndIf
							EndIf
						Else
							lGeraSM0 := .F.
						Endif

						Begin Transaction
							If (lSM0 .And. lGeraSM0) .Or. !lSM0
								lRet := fCarrLot(cCodLot,cMesAnoP,(cAliasCTT)->CTT_TPLOT ,cLotInsc,(cAliasCTT)->CTT_TIPO2,(cAliasCTT)->CTT_CEI2,cFPAS,nTerc,(cAliasCTT)->CTT_TPINCT,(cAliasCTT)->CTT_NRINCT, (cAliasCTT)->CTT_TPINPR,(cAliasCTT)->CTT_NRINPR,nOpcAux, @aErros,cFilEnv,.F.)
							Endif
								
							If Len( aErros ) <= 0
								//--------------------------------------------------------------
								//| Os erros serão impressos alinhados | Tamanho cabecalho: 132
								//| Colunas: Eventos (25+1) | Item/Registro (77+1) | Status (26)
								//| PADR("Eventos", 25) + " " + PADR("ITEM/REGISTRO", 77) + " " + PADR("STATUS", 26))
								//------------------------------------------------------------------------------------------------------------------------------------
								//Lotacao                   XYZABC1230                                                                    Enviada ao TAF com sucesso."
								If FunName() <> "GPEA320"
								    aAdd( aDados, PADR(OemToAnsi(STR0052), 25) + " " + PADR(cCodLot, 77) + " " + PADR(OemToAnsi(STR0030), 26) )
								EndIf
								nContador++
							Else
								aConcat := {}
								
								//Le o erro e quebra num array de acordo com a quantidade de enter
								aConcat := FWTxt2Array( aErros[1], 125)//StrTokArr(, chr(13)+chr(10))
		   				
								//Adiciona cabeçalho do erro (Lotação: XYS - Não enviado ao TAF)
								//Lotacao                   XYZABC1230                                                                    Nâo Enviada ao TAF         "
								aAdd( aDados, PADR(OemToAnsi(STR0052), 25) + " " + PADR(cCodLot, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
								nContErr++
								If( Len(aConcat) == 1 )
									aAdd( aDados, aConcat[1] )
								EndIf
		   						
								//Atribui o erro no aDados para impressão em tela
								For nX := nStep To len(aConcat) step nStep 
									aAdd( aDados, aConcat[nX] )
								Next
								aAdd( aDados, "" )
							EndIf

							//Incrementa regua
							IncProc(OemToAnsi(STR0069) + " " + cCodLot + " " + AllTrim((cAliasCTT)->CTT_NOME))
						End Transaction	
			    	Else
			    		
	   				//Lotacao                   XYZABC1230                                                                    Nâo Enviada ao TAF         "
	   				aAdd( aDados, PADR(OemToAnsi(STR0052), 25) + " " + PADR(cCodLot, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
	    				If( Empty((cAliasCTT)->CTT_TPLOT) )
	    					aAdd(aDados, OemToAnsi(STR0163) ) //"Campo Vazio: O Campo CTT_TPLOT deve ser preenchido"
	    				ElseIf( (cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. !Empty((cAliasCTT)->CTT_TIPO2) .AND. !Empty((cAliasCTT)->CTT_CEI2) )
	    					aAdd(aDados, OemToAnsi(STR0164) ) //"Dados Inválidos: Se o campo CTT_TPLOT for igual a '02|03|04|05|06|07|08|09', os campos CTT_TIPO2 e CTT_CEI2 não podem ser preenchidos."
	    				EndIf
	    				aAdd(aDados, "" )
			    	EndIf
    			Else
    				If( !lContinua )
	   				//Lotacao                   XYZABC1230                                                                    Nâo Enviada ao TAF         "
	   				aAdd( aDados, PADR(OemToAnsi(STR0052), 25) + " " + PADR(cCodLot, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
						For nX := 1 To Len( aAuxErro )
							aAdd(aDados, aAuxErro[nX])
						Next
    				ElseIf( (cAliasCTT)->CTT_CLASSE == "2" )
	    				aAdd( aDados, PADR(OemToAnsi(STR0052), 25) + " " + PADR(cCodLot, 77) + " " + PADR(OemToAnsi(STR0029), 26) )
	    				aAdd(aDados, OemToAnsi(STR0165) ) //Tipo Inválido: A lotação não foi enviada ao TAF, pois é do tipo Sintético 
    				EndIF
    				//Pula Linha
					aAdd(aDados, "")
					nContErr++
    			EndIf
			
			//------------------------------------
			//| Realizando a geração do Relatório
			//------------------------------------
			Else	    		    	 	    											
				If (((cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. (Empty((cAliasCTT)->CTT_TIPO2) .OR. Empty((cAliasCTT)->CTT_CEI2)))) .OR. Empty((cAliasCTT)->CTT_TPLOT)
				
					If Empty(cMenIni)
						cMenIni := OemToAnsi(STR0051) //##"Inconsistências de Lotações - Os campos abaixo estão vazios e são de preenchimento obrigatórios:"						
							
						aAdd(aLogProc, cMenIni)
						aAdd(aLogProc, "")
						aAdd(aLogProc, "")
					EndIf
					
					//Mensagem de log que sera gravado
					cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo" 
					
					//Verifica inconsistencias								
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Posiciona na tabela CTT - Fisica                    	 	   ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					CTT->(dbSetOrder(1))
					CTT->(MsSeek((cAliasCTT)->CTT_FILIAL + (cAliasCTT)->CTT_CUSTO))										
					
					//Mensagem de log
			 		cMsgLog += " " + (cAliasCTT)->CTT_CUSTO + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
						 									 						 						 				 												 						 						 	
					//Busca campos incosistentes
					fGp23Inco(aLogProc, 2, "CTT", @cMsgLog, .F.)

					//Incrementa regua
					IncProc(OemToAnsi(STR0069) + " " + cCodLot + " " + AllTrim((cAliasCTT)->CTT_NOME))
				EndIf
			EndIf
		EndIf
		(cAliasCTT)->(dbSkip())
	EndDo
EndIf                                                                                    

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

//----------------------
//| Monta rodapé de LOG
//----------------------
If nOpcAP == 1
	 If FunName() <> "GPEA320"
        	aAdd(aDados,"")
        	aAdd(aDados,(OemToAnsi(STR0111)+" "+ OemToAnsi(STR0110) + " " + OemToAnsi(STR0052) ))	//"Resumo" ###"Carga Inicial" Lotação
        	aAdd(aDados, OemToAnsi(STR0009)+": " +  SecsToTime(nHrInicio))							//Inicio Processamento: A
        	nHrFim 	:= SecsToTime(Seconds())
        	aAdd(aDados,+OemToAnsi(STR0010)+":    " + nHrFim)											//Fim Processamento:    A   
        	aAdd(aDados,"")
        	aAdd(aDados,OemToAnsi(STR0077)+": " + SecsToTime(Seconds() - nHrInicio))		//Duracao do Processamento
        	aAdd(aDados,OemToAnsi(STR0078)+": "+ ALLTRIM(STR(nContador)))						//Quantidade Registro(s) enviado(s) ao TAF
        	aAdd(aDados,OemToAnsi(STR0151)+": "+ ALLTRIM(STR(nContErr)))						//Quantidade Registros Não Enviados ao TAF
        	aAdd(aDados,"")
        	aAdd(aDados,"")
	EndIf
EndIf

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCarrLot    ºAutor  ³Marcia Moura        º Data ³  06/11/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega Lotacoes                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023-                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrLot(cCodLot, cMesAnoP, cTpLot, cLotInsc, cTp2, cInsEsoc, cFPAS, nTerc, cTpInsCo, cNrInsCo, cTpInsPr, cNrInsPr, nOpc, aErros, cFilEnv, lAviso)

Local cXml 			:= ""
Local lGravou 		:= .T.
Local aIncons		:= {}

Local nPos			:= 0

Default cFilEnv	:= ""

default cCodLot 	:= "" //M->CTT_FILIAL + M->CTT_CUSTO
default cMesAnoP 	:= "" //Mes+Ano
default cTpLot		:= "" //CTT_TPLOT - Tipo Lotacao
default cLotInsc 	:= "" //Tipos de Lotação cLotInsc
default cTp2		:= "" //CTT_TIPO2 - Tipo 2
default cInsEsoc 	:= "" //CTT_CEI2  - Tipo Inscricao eSocial 
default cFPAS 		:= "" //CTT_FPAS 
default nTerc 		:= "" //CTT_CODTER - Codigo de Terceiro
default cTpInsCo 	:= "" //CTT_TPINCT- Tipo Inscrição Contratante
default cNrInsCo 	:= "" //CTT_NRINCT - Nro Inscricao Contratante
default cTpInsPr 	:= "" //CTT_TPINPT - Tipo Inscricao Proprietario 
default cNrInsPr 	:= "" //CTT_NRINPT - Nro Inscricao Proprietario
default nOpc 		:= 3  //Identificador de Processo
Default lAviso		:= .T.

cXml := '<eSocial>'
cXml += '	<evtTabLotacao>'
cXml += '		<infoLotacao>'

If nOpc == 3 
	cXml += '		<inclusao>'
	
ElseIf  nOpc == 4
	cXml += '		<alteracao>'
	
ElseIf  nOpc == 5
	cXml += '		<exclusao>'
Endif

cXml += '				<ideLotacao>'
cXml += '					<codLotacao>' + cCodLot + '</codLotacao>'
cXml += '					<iniValid>' + substr(cMesAnoP,3,4) + '-' + substr(cMesAnoP,1,2) + '</iniValid>'
cXml += '					<fimValid>' + '' + '</fimValid>' 
cXml += '				</ideLotacao>'

If nOpc <> 5
	cXml += '			<dadosLotacao>'
	cXml += '				<tpLotacao>' + cTpLot + '</tpLotacao>'
	
	If (cTpLot $ cLotInsc)
		cXml += '			<tpInsc>' + cTp2 + '</tpInsc>'
		cXml += '			<nrInsc>' + cInsEsoc + '</nrInsc>'
	EndIf
	
	cXml += '				<fpasLotacao>'
	cXml += '					<fpas>' + cFPAS + '</fpas>'
	cXml += '					<codTercs>' + nTerc + '</codTercs>'
	cXml += '				</fpasLotacao>' 
	//Dados de Subempreitada
	If cTpLot == "02" 
	 	cXml += '			<infoEmprParcial>'
	 	cXml += '				<tpInscContrat>' + cTpInsCo + '</tpInscContrat>'
	 	cXml += '				<nrInscContrat>' + cNrInsCo + '</nrInscContrat>'
	 	cXml += '				<tpInscProp>' + cTpInsPr + '</tpInscProp>'
	 	cXml += '				<nrInscProp>' + cNrInsPr + '</nrInscProp>'						     	
	 	cXml += '			</infoEmprParcial>'				              	
	EndIf						     	
	cXml += '			</dadosLotacao>'
EndIf

If nOpc == 3 
	cXml += '		</inclusao>'
ElseIf  nOpc == 4
	cXml += '		</alteracao>'
ElseIf  nOpc == 5
	cXml += '		</exclusao>'
EndIf

cXml += '		</infoLotacao>'
cXml += '	</evtTabLotacao>'						
cXml += '</eSocial>'	

GrvTxtArq(cXml) // Geração do XML na System (Mediante o MV_XMLGPE)			 			
aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1020")

If Len( aErros ) > 0
	If lAviso
		Aviso(OemtoAnsi(STR0001), aErros[1],{"Ok"},3) //"Integração - TAF"
	EndIf
	lGravou := .F.
Endif

Return lGravou

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCarrCTT  ³ Autor ³ Marcos Coutinho       ³ Data ³05/07/2017³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza a criação do XML da tabelas Obras para o TAF via CTT³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCarrCTT()                                            	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023	         	                                      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fCarrCTT( aEstObras, cMesAnoP, aEstEd, aErros, cFilEnv, nOpc, nValor )
Local z1 := 0
Local lGravou	:= .T.
Local lContinua := .T.
Local aAreaRA0  := RA0->(GetArea())
Local cValFil   := ""
Default nValor	:= 1

	cXml := '<eSocial>'
	cXml += '	<evtTabEstab>' 					 										
	cXml += '		<infoEstab>'

	If ( nOpc == 3 )
		cXml += '		<inclusao>'
	ElseIf ( nOpc == 4 )
		cXml += '		<alteracao>'
	ElseIf ( nOpc == 5 )
		cXml += '		<exclusao>'
	EndIf

	cXml += '				<ideEstab>'
	cXml += '					<tpInsc>' + aEstObras[nValor,2] + '</tpInsc>'
	cXml += '					<nrInsc>' + aEstObras[nValor, 3] + '</nrInsc>'
	cXml += '					<iniValid>' 	   + substr(cMesAnoP,3,4) + "-" + substr(cMesAnoP,1,2)	+ '</iniValid>'
	cXml += '					<fimValid>'	       + ''        				+ '</fimValid>'
 	cXml += '				</ideEstab>'

 	//Somente se for inclusão ou alteração, cria toda a estrutura abaixo
 	If ( nOpc <> 5 )
	 	cXml += '			<dadosEstab>'
	 	cXml += '				<cnaePrep>' + aEstObras[nValor,6] + '</cnaePrep>'
	 	cXml += '					<aliqGilrat>'
	 	cXml += '						<aliqRat>' + StrTran( Transform(aEstObras[nValor, 7],"@E 9.9999") , ",", "." ) + '</aliqRat>'
	 	
	 	If Alltrim( aEstObras[nValor, 2] ) $ "1|4"
			cXml += '						<fap>' + StrTran ( Transform(aEstObras[nValor, 8],"@E 9.9999") , ",", ".") + '</fap>'
			cXml += '						<aliqRatAjust>' + StrTran ( Transform( (aEstObras[nValor, 7] ) ,"@E 9.9999"), ",", ".") + '</aliqRatAjust>'
	 	EndIf
	 	
	 	cXml += '					</aliqGilrat>'
	 	
	 	If !Empty(aEstObras[nValor, 11])
	 		cXml += '				<infoObra>'
	 		cXml += '					<indSubstPatrObra>' + aEstObras[nValor, 11] + '</indSubstPatrObra>'
	 		cXml += '				</infoObra>'
	 	Endif

		cXml += '					<infoTrab>'
		cXml += '						<regPt>' + aEstObras[nValor, 12] + '</regPt>'
		cXml += '						<infoApr>'
		cXml += '							<contApr>' + aEstObras[nValor, 13]	+ '</contApr>'
		cXml += '							<nrProcJud>' + aEstObras[nValor, 14] + '</nrProcJud>'
		cXml += '							<contEntEd>' + aEstObras[nValor, 15] + '</contEntEd>'
		
		//Entidade Educativa
		If Val(aEstObras[nValor, 13]) > 0
			DbSelectArea("RA0") 
			RA0->(DbSetOrder(1))
			
			cXml += '						<infoEntEduc>'
			For z1=1 To Len(aEstEd)
				If AllTrim(aEstEd[z1,1]) == AllTrim(aEstObras[nValor, 10])
					cValFil:= IIF(Empty(aEstObras[nValor, 1]),cFilEnv,aEstObras[nValor, 1])
					
					If RA0->(MsSeek(FwxFilial("RA0",cValFil) + aEstEd[z1,2]))
						If !Empty(RA0->RA0_CGC)                                                
							cXml += '			<infoEntEduc> <nrInsc>' + RA0->RA0_CGC + '</nrInsc> </infoEntEduc>'
						Else
							aAdd( aErros, StrTran(OemToAnsi(STR0215),"(#)","("+aEstEd[z1,2]+")"))
							lContinua:= .F.
						EndIf
						
					EndIf
				EndIf
			Next z1
			cXml += '						</infoEntEduc>'
		Endif
	
		cXml += '					</infoApr>'
		cXml += '				</infoTrab>'
		cXml += '			</dadosEstab>'
	EndIf
	
	If ( nOpc == 3 )
		cXml += '		</inclusao>'
	ElseIf ( nOpc == 4 )
		cXml += '		</alteracao>'
	ElseIf ( nOpc == 5 )
		cXml += '		</exclusao>'
	EndIf
													 								 			
	cXml += '		</infoEstab>'
	cXml += '	</evtTabEstab>'						
	cXml += '</eSocial>'
	
	If lContinua
		//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1005")   	
		GrvTxtArq(cXml) // Geração do XML na System (Mediante o MV_XMLGPE)
	EndIf
	
	If Len( aErros ) > 0
		If FunName() <> "GPEM023"
			Aviso(OemtoAnsi(STR0001), aErros[1],{"Ok"},3) //"Integração - TAF"
		Endif
		lGravou := .F.
	Endif
	
RestArea(aAreaRA0)
Return lGravou

/*/{Protheus.doc}fBuscaCAEPF( aFilEnv, cCAEPF )
Função responsável por pesquisar dentro da F0F se a filial é CAEPF ou simplesmente PF

@author: 	Marcos.Coutinho
@since:	03/01/2017
@param: cFilEnv -> Filial de envio para consulta
@param: cCAEPF -> Variavel passada por referencia (@) que armazenará o retorno do F0F_CAEPF
@version: 	1.0
/*/
Function fBuscaCAEPF( cFilEnv, cCAEPF, cTpCAEPF )
Local lRet := .F.
Local aArea	:= GetArea()

Default cFilEnv := ""
Default cCAEPF := ""
Default cTpCAEPF := ""

//Verifica se existe F0F e se possui conteudo
If ChkFile("F0F")
	dbSelectArea( "F0F" )
	dbGoTop()
	lRet := F0F->(!EOF())
Endif

//Se existir F0F, pesquisa a filial lá dentro
//Se existir, recupera o valor de F0F_CAEPF
If lRet
	DbSelectArea("F0F")
	DbSetOrder(1)
	lRet := DbSeek(xFilial("F0F") + cFilEnv)
	
	//Se existir na F0F e tiver os campos CAEPF e TPCAEPF for igual a Produtor Rural
	If lRet
		cCAEPF := F0F->F0F_CAEPF
		cTpCAEPF := F0F_TPCAEP
		
		If Empty(cCAEPF) .OR. cTpCAEPF # "2"
			lRet := .F.
		EndIf
		
	Else
		lRet := .F.
	EndIf
	
EndIf
RestArea( aArea)
Return lRet

/*/{Protheus.doc} fBuscaOBRA
Função responsável por pesquisar dentro da F0F se a filial é de Empreitada Total ou Sub Empreitada
@type function
@author marcos.coutinho
@since 10/01/2018
@version 1.0
@param cFilEnv, character, Filial que está sendo enviada/processada
@param cCEIObra, character, Passado por referência e recebe o valor da tabela F0F (F0F_TPOBRA)
@return lRet - Se encontrou ou não a filial dentro da F0F
@example
lRet := fBuscaOBRA( cFilEnv, cCEIObra, cTpObra )
/*/
Function fBuscaOBRA( cFilEnv, cCEIObra, cTpObra )
Local lRet			:= .F.
Local aArea			:= GetArea()

Default cFilEnv		:= ""
Default cCEIObra	:= ""
Default cTpObra		:= ""

//Verifica se existe F0F e se possui conteudo
If ChkFile("F0F")
	dbSelectArea( "F0F" )
	dbGoTop()
	lRet := F0F->(!EOF())
Endif

//Se existir F0F, pesquisa a filial lá dentro
//Se existir, recupera o valor de F0F_CAEPF
If lRet
	DbSelectArea("F0F")
	DbSetOrder(1)
	lRet := DbSeek(xFilial("F0F") + cFilEnv)

	//Se existir
	If lRet
		cCEIObra := F0F->F0F_CNO
		cTpObra  := F0F->F0F_TPOBRA
		If Empty(cCEIObra) .OR. cTpObra $ " |2"
			lRet := .F.
		EndIf
	//Se não existir
	Else
		lRet := .F.
	EndIf
EndIf
RestArea( aArea)
Return lRet

/*/{Protheus.doc} fTratWre
Responsável pela montagem do where do código de filiais
@type function
@author Eduardo
@since 26/01/2018
@version 1.0
@param aFils, array, Posição 3 do array de filiais 
@param cTab, String, Tabela a ser processada
@return cWhere, String, Where a ser devolvido.
/*/
Function fTratWre(aFil,cTab)
Local cWhere    := ""
Local nI        := 0

Default aFIl	:= {}
Default cTab    := "CTT"

for nI:= 1 to Len(aFil[3])
    cWhere += xFilial(cTab,aFil[3][nI]) + "|"
next nI

If !Empty(cWhere)
    cWhere := FormatIn(Substr(cWhere,1,len(cWhere)-1),"|")
Else
    cWhere:=FormatIn(aFil[2],"|")  
EndIf

Return cWhere

