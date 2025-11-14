#INCLUDE "EXTXDEF.CH"
#INCLUDE "EXTAINTEG.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} EXTAInteg                                    
                       
	Rotina principal de integracoes do produto EXT. A partir dela sao envocadas as funcoes de integracao
	banco a banco, validacao, integracao com TSS e etc.  

	Em sua estrutura principal compreende:        

		EXTPROC0 (EXTPROC Zero)
		Busca as informações na ST1 no ERP e integra para a ST2 (EXT). 
		Alterando o flag desses registros na ST1 (STATUS=2:Integrados)
		
		EXTPROC1 (EXTPROC Um)
		Verifica os registros na  TAFST1 (STATUS=3) - Integrados para limpa-los (tornando ST1 volátil).
		
		EXTPROC2 (EXTPROC Dois)
		Realiza a integração da EXTST2 para as tabelas internas do EXT.
		Integra as informações mesmo com inconsistências alimentando o flag nas tabelas de registros.
		
		EXTPROC3 (EXTPROC Tres)
		Rotina que varre a base de dados procurando as inconsistências para apresenta-las no monitor de integrações
		
		EXTPROC4 (EXTPROC Quatro)
		Rotina verifica as informações válidas para transmissão ao TSS
		
		EXTPROC5 (EXTPROC Cinco)
		Busca retorno dos registros transmitidos ao TSS e alimentar protocolo.

	Obs.: Como fontes apendice devem sempre acompanhar:
		1 - EXTXINTEG.PRW : contem funcoes genericas por ela utilizada.
		2 - EXTXDEF.PRW   : contem constantes por ela utilizada (adicionado como include).
		3 - EXTXCLASS.PRW : contem as classes utilizadas durante o processamento

	@param:	aPar    - Parametros de Integracao onde:
			aPar[1] : Indicador do Job que sera realizado (0...5)
			aPar[2] : Indica o Database (Ex.:"MSSQL")
			aPar[3] : Indica o TOP ALIAS (Ex.: "EXTERP")
			aPar[4] : Empresa (Ex.: "01")
			aPar[5] : Filial  (Ex.: "01")

	@return: NIL 

	@author Demetrio Fontes De Los Rios (Dema) / Rodrigo dos Santos  
	@since 30/08/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function EXTAInteg(aPar) 

	Local bProcess

	Local cPerg			:= "EXTINTEG"
	Local cRpoVer
	Local cProcFun		:= ProcName()
	
	//-------------------------------------------------------------------
	// "EXTAINTEG"
	Local cProcTit		:= STR0001 
	
	//-------------------------------------------------------------------
	// "TOTVS Automação Fiscal - Esta rotina tem como objetivo realizar o 
	// processamento de acordo com os parâmetros definidos pelo usário."
	Local cProcDes		:= STR0002 
	
	//-------------------------------------------------------------------
	// Salva e Redefine InactiveTimeOut padrao
	Local cSTimeOut		:= xExtSTimeOut("0")

	Local lJob 			:= .F.  
	Local lSaveLog		:= .F.
	Local lOneMeter		:= .F.
	Local lViewExecute	:= .T.

	//-------------------------------------------------------------------
	// Quando loProcess tiver o valor atribuido como .T. irá armazenar a Fonte (TFont()) a ser utulizada para
	// Substituição em xExtPROCRedefine()
	Local oFont

	//-------------------------------------------------------------------
	// Objeto a ser utilizado para o Controle de Processamento (tNewProcess/MsNewProcess)
	Local oProcess

	BEGIN SEQUENCE

		//-------------------------------------------------------------------
		// Verifica se execucao é via JOB, a funcao IsBlind() so     funciona 
		// depois de setado o ambiente e nesse caso devemos verificar se    o  
		// processo eh via Job para abrirmos o ambiente, assim uilizamos   os 
		// parametros para identificarmos se o processamento é via Job ou nao
		lJob := ((ValType(aPar)=="A").and.(Len(aPar)>=EXT_APARELEM))   

		//-------------------------------------------------------------------
		// Valor DEFAULT de aPar, neste ponto, é um Array vazio.
		DEFAULT aPar := Array(0)
	
		//-------------------------------------------------------------------
		// Testa a versão do RPO
		IF .NOT.(xExtChkRpo(@cRpoVer))
			//-------------------------------------------------------------------
			// "Versão do RPO incompatível com a versão do EXT. Versão esperada: "###". Versão atual: "
			xExtMsgJob(STR0078+xExtRpoVer()+STR0079+cRpoVer,IF(lJob,EXT_MSGCONOUT,EXT_MSGALERT))
			BREAK
		EndIF
			
		//-------------------------------------------------------------------
		// Verifica se a Requisição veio por JOB
		IF (lJob)
			//-------------------------------------------------------------------
			// Prepara o Ambiente para a execução do Processo
			// Obs.: 
			// Qualquer interação com SGBD deverá ser feita na função EXTAProcInteg
			// pois até esse ponto, teoricamente, não existe nenhuma tabela aberta.
			xExtRpcSetEnv(aPar[EXT_APAREMP],aPar[EXT_APARFIL])
			//-------------------------------------------------------------------
			// Executa EXTAProcInteg() para efetivar o processamento.
			EXTAProcInteg(@oProcess,@lJob,@aPar,@lSaveLog)
			//-------------------------------------------------------------------
			// Limpa o ambiente.
			RpcClearEnv()
		Else
			//-------------------------------------------------------------------
			// Redefine aPar
			IF (ValType(aPar)=="A")
				aSize(aPar,0)
			Else
				aPar := Array(0)
			EndIF
			//-------------------------------------------------------------------
			// Interface REMOTE
			//-------------------------------------------------------------------
			// "Deseja salvar o LOG de Processamento?"
			lSaveLog := MsgNoYes(STR0077)
			//-------------------------------------------------------------------
			// Redefine a fonte a ser utilizada em tNewProcess()/MsNewProcess().
			// A nova fonte será atribuida aos controles pela funcao xExtPROCRedefine().  
			oFont := TFont():New("Lucida Console",NIL,IF(lSaveLog,10,12),NIL,.F.)
			//-------------------------------------------------------------------
			IF (lSaveLog)
				//-------------------------------------------------------------------
				// Utiliza tNewProcess() como interface de Processamento
				bProcess := {|oProcess|xExtPROCRedefine(@oProcess,@oFont),EXTAProcInteg(@oProcess,@lJob,@aPar,@lSaveLog)}
				oProcess := tNewProcess():New(@cProcFun,@cProcTit,@bProcess,@cProcDes,@cPerg,NIL,NIL,NIL,NIL,@lViewExecute,@lOneMeter)
			Else
				//-------------------------------------------------------------------
				// Se confirmar as Perguntas executa o Processo
				IF Pergunte(cPerg,.T.)
					//-------------------------------------------------------------------
					// Utiliza MsNewProcess() como interface de Processamento
					bProcess := {|lEnd,oProcess|xExtPROCRedefine(@oProcess,@oFont,0,400,400,.T.,.T.),EXTAProcInteg(@oProcess,@lJob,@aPar,@lSaveLog)}
					oProcess := MsNewProcess():New(bProcess,@cProcDes,@cProcTit,.T.)
					oProcess:Activate()
					IF .NOT.(oProcess:lEnd)
						oProcess:oDlg:End()
					EndIF
				EndIF	
			EndIF
			//-------------------------------------------------------------------
			// Libera os Objetos da Memória
			IF (ValType(oProcess)=="O")
				oProcess := FreeObj(oProcess)
			EndIF	
		EndIF
		
	END SEQUENCE	
	
	//-------------------------------------------------------------------
	// Restaura InactiveTimeOut padrao
	xExtSTimeOut(cSTimeOut)
	
Return(NIL)

//-------------------------------------------------------------------
/*/{Protheus.doc} EXTAProcInteg
                       
	Sub-Rotina que efetiva o processamento das integracoes do produto EXT. 
	
	@param:	oProcess - Objeto tipo tNewProcess/MsNewProcess
			lJob     - Indica se o Processamento está sendo executado via JOB
			aPar     - Quando lJOB aPar conterá os valores relativos às perguntas
			lSaveLog - Se salva o Log durante o Processamento (tNewProcess)

	@return: NIL 

	@author Demetrio Fontes De Los Rios (Dema) / Rodrigo dos Santos  
	@since 30/08/2013
	@version 1.0
/*/
Static Function EXTAProcInteg(oProcess,lJob,aPar,lSaveLog)

	//-------------------------------------------------------------------
	// Chama funcao de retorno da estrutura das tabelas compartilhadas 
	Local aTabConf 		:= xExtGetStru(EXT_ST2TAB)
	
	//-------------------------------------------------------------------
	// Define as variaveis para conexao as Tabelas do EXT
	Local cST1Alias		:= xExtGetNAlias("ST1")
	Local cST2Alias		:= xExtGetNAlias("ST2")
	Local aTABDados		:= {{EXT_ST1TAB,cST1Alias},{EXT_ST2TAB,cST2Alias}}
	
	//-------------------------------------------------------------------
	// Carrega os Parametros de Conexao
	// Parametro MV_EXTTDB - EXT TOP DATABASE DO ERP
	// Parametro MV_EXTTALI- EXT TOP ALIAS DO ERP
	Local aEXTConn		:= {;
								AllTrim(SuperGetMV("MV_EXTTDB",.F.,"")),;	
								AllTrim(SuperGetMV("MV_EXTTALI",.F.,""));
							}	
	
	//-------------------------------------------------------------------
	// Define a Quantidade Maxima de Threads. Se o parâmetro não existir
	// irá considerar, por DEFAUT, 1 (ST).
	// MV_EXTQTTH - N - Quantidade de Threads nas rotinas do EXT em IPC
	Local nMaxThr		:= GetNewPar("MV_EXTQTTH",1)
	
 	//-------------------------------------------------------------------
 	// Define a Quantidade Maxima para a Divisao em Slices. Se o parâmetro
	// não existir irá considerar, por DEFAULT, a metade do valor máximo permitido 
	// MV_EXTMSLC - N - Maximo de Divisao pela Slice nas rotinas do EXT	
	Local nMaxSlice		:= GetNewPar("MV_EXTMSLC",Int(EXT_MAXDBSLICE/2))
		
	//-------------------------------------------------------------------
	// Define a Quantidade Maxima para a Divisao em Slices. Se o parâmetro
	// não existir irá considerar, por DEFAULT, a metade do valor máximo permitido
	// MV_EXTMSLD - N - Maximo de Divisao pela Slice para Delete nas rotinas do EXT
	Local nMaxSliceD	:= GetNewPar("MV_EXTMSLD",Int(EXT_MAXDBSLICED/2))
	
	//-------------------------------------------------------------------
	// Armazena o conteúdo do parâmetro MV_SPEDURL
	Local cSPEDUrl		:= AllTrim(GetMv("MV_SPEDURL"))
	
	//-------------------------------------------------------------------
	// Variável auxiliar para armazenamento temporário das mensagens a serem apresentadas
	Local cMsg 
	
	//-------------------------------------------------------------------
	// Funcao a ser executada pela Thread
	Local cFunction
	
	//-------------------------------------------------------------------
	// Define o Conjunto de caracteres separadores das Mensagens a serem apresentadas no Console
	Local cAstReplic	:= "["+Replicate("*",40)+"]"
	
	//-------------------------------------------------------------------
	// Salva o Estado de __SetCentury e Redefine para que todas as informações de Date()
	// sejam mostradas com 4 Digitos. Seu valor será restaurado na saida do Processamento
	Local lCentury		:= __SetCentury("ON")
	
	//-------------------------------------------------------------------
	// Indica processamento em MT (MV_EXTQTTH>1, caso contrário ST).
	Local lMThread      := (nMaxThr>1)
	
	//-------------------------------------------------------------------
	// MV_EXTMSGJ - L - Se .T. Mensagens complementares no Console
	Local lMsgJob		:= GetNewPar("MV_EXTMSGJ",.F.)
	
	//-------------------------------------------------------------------
	// Salva o Valor Original de lJob que podera ser Modificado quando MT
	Local lRealJob		:= lJob
	
	//-------------------------------------------------------------------
	// Verifica se oProcess está definido.
	// Será utilizada para apresentar interface de Processamento
	Local loProcess		:= (ValType(oProcess)=="O")
	
	//-------------------------------------------------------------------
	// Tipo de Integracao: 0-Executa EXTPROC0
	//                     1-Executa EXTPROC1
	//                     2-Executa EXTPROC2
	//                     3-Executa EXTPROC3
	//                     4-Executa EXTPROC4
	//                     5-Executa EXTPROC5
	Local nInteg        := 0
	
	//-------------------------------------------------------------------
	// Array com o Conjunto de Funcoes de Validação/Consulta/etc a serem executadas quando o processamento
	// For: EXTPROC3, EXTPROC4 e EXTPROC5. O conteúdo será obtido a partir de xExtSocial()
	Local aEXTExecF
	
	//-------------------------------------------------------------------
	// Array com o Conjunto de Funções de Validação/Consulta/etc a serem executadas quando MT. Seus valores
	// serao obtidos a partir de aEXTExecF.
	Local aEXTSlice
	
	//-------------------------------------------------------------------
	// Array com os Indices validos para a montagem do Conjunto de Funções de Validação/Consulta/etc a serem 
	// executadas quando MT. Seus valores serao obtidos a partir de xExtIArray() levando em consideracao   o
	// Numero de Threads e número de elementos do Array aEXTExecF.
	Local aEXTSplit

	//-------------------------------------------------------------------
	// Bloco de Código Responsável por efetuar o "Slice" das funções a serem carregadas em aEXTSlice quando o
	// processamento for em MT.
	Local bEXTSlice
	
	//-------------------------------------------------------------------
	// Identifica o parâmetro, passado para xExtIPCControl, que receberá as informações de Slice quando MT.
	Local nEXTSlice
	
	//-------------------------------------------------------------------
	// Número máximo de Elementos Contidos em aEXTSplit. Será utilizado,quando MT, para a Carga Dinâmica das 
	// informações pela bEXTSlice 
	Local nEXTSplit
	
	//-------------------------------------------------------------------
	// Array com os Dados para Conexão ao SGBD para verificacao dos Slices Pendentes
	Local aDBMSQry
	
	//-------------------------------------------------------------------
	// Array com os Dados para montagem da Conexão em aDBMSQry e alimentado, por Referencia, pela EXTConn
	Local aTopInfo

	xExtMsgJob(cAstReplic)
	//-------------------------------------------------------------------
	// INICIANDO EXTAINTEG EXT X ESOCIAL
	cMsg := "["+STR0003+"]"
	xExtMsgJob(cMsg)
	//-------------------------------------------------------------------
	// Salva mensagem no arquivo de LOG do processo
	IF ((loProcess).and.(lSaveLog))
		oProcess:SaveLog(cMsg)
	EndIF
	xExtMsgJob(cAstReplic)  
	
	BEGIN SEQUENCE
	
		//-------------------------------------------------------------------
		// Limita em até EXT_MAXTHREAD
		// Deve Existir ao Menos uma Thread para os Processos ST
		nMaxThr := Max(Min(nMaxThr,EXT_MAXTHREAD),1)
		
		//-------------------------------------------------------------------
		// Se o Valor do Slice for menor que 10, assume 10
		// como valor minimo permitido para o Slice
		// e Limita o Máximo em até EXT_MAXDBSLICE
		nMaxSlice := Min(Max(nMaxSlice,10),EXT_MAXDBSLICE)

		//-------------------------------------------------------------------
		// Sempre Cria aPar mesmo que não JOB
		IF (Empty(aPar).or.(.NOT.(ValType(aPar)=="A").or.(Len(aPar)<EXT_APARELEM)))
			aPar := EXTIntegPrm()
		EndIF
			
		IF .NOT.(lJob)
			//-------------------------------------------------------------------
			// Altera apenas quando Nao For JOB
			nInteg := IF(aPar[EXT_APAROPC]==1,0,aPar[EXT_APAROPC])
		Else
			//-------------------------------------------------------------------
			// Quando JOB obedece a sequencia 0,1,2,3,4,5... para EXTPROC(N)
			nInteg := aPar[EXT_APAROPC]
		EndIF

		//-------------------------------------------------------------------
		// Em função de Todo Processo ser executado via IPC Redefine lJob.
		// O valor original foi salvo em lRealJob
		lJob := .T.
				
		//-------------------------------------------------------------------
		// Mensagem quando MT
		IF (lMThread)			
			//-------------------------------------------------------------------
			// MT HABILITADO
			cMsg := xExtMsgJob("["+STR0004+"]")
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
		EndIF	
		
		//-------------------------------------------------------------------
		// Verifica qual EXTPROC(n) será executada.
		Do Case                 
		Case (nInteg<=2)
			//-------------------------------------------------------------------
			// Tenta efetuar a Conexao para Criacao/Abertura das Tabelas para   a
			// Montagem de aDBMSQry
			IF .NOT.(EXTConn(1,1,@aEXTConn,@aTABDados,@aTabConf,NIL,@aPar,.T.,@lMsgJob,@aTopInfo))
				//-------------------------------------------------------------------
				// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
				cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
				xExtMsgJob(cMsg,IF(lRealJob,EXT_MSGCONOUT,EXT_MSGALERT))
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF
				BREAK
			EndIF
			//-------------------------------------------------------------------
			// Encerra a Conexao após obter aTopInfo.
			// As demais conexoes serão abertas em cada processo
			EXTConn(2,1,@aEXTConn,@aTABDados,NIL,NIL,@aPar,.T.,NIL,NIL,@lMsgJob)
			//-------------------------------------------------------------------
			// Monta aDBMSQry a ser utilizado na verificação dos "Slices"
			aDBMSQry := Array(2,3)
			//-------------------------------------------------------------------
			// ST1
			aDBMSQry[1][1] := aTopInfo[1][4]+"/"+aTopInfo[1][5]//DBMS/Alias
			aDBMSQry[1][2] := aTopInfo[1][1]//Server
			aDBMSQry[1][3] := aTopInfo[1][3]//Port
			//-------------------------------------------------------------------
			// ST2
			aDBMSQry[2][1] := aTopInfo[2][4]+"/"+aTopInfo[1][5]//DBMS/Alias
			aDBMSQry[2][2] := aTopInfo[2][1]//Server
			aDBMSQry[2][3] := aTopInfo[2][3]//Port
			Do Case
			Case (nInteg==0)
				//-------------------------------------------------------------------
				// T A F I N T E G   0   -   Z E R O                  
				//-------------------------------------------------------------------
				// Esta rotina tem como objtivo buscar as informações na ST1 no ERP e 
				// integrar para a ST2 (EXT). 
				// Alterando o flag desses registros na ST1 (STATUS=2 - Integrados)                                      
				//-------------------------------------------------------------------
				//-------------------------------------------------------------------
				// Verifica Processos Excludentes (Mutex)
				IF .NOT.(xExtPrcExc("EXTPROC0","EXTPROC1",.F.))
					//-------------------------------------------------------------------
					// Impossivel executar Processo. EXTPROC1, Otimizacao de Base, em Andamento
					cMsg := "[EXTPROC0]["+STR0010+"]"
					xExtMsgJob(cMsg,IF(lRealJob,EXT_MSGCONOUT,EXT_MSGALERT))
					//-------------------------------------------------------------------
					// Salva mensagem no arquivo de LOG do processo
					IF ((loProcess).and.(lSaveLog))
						oProcess:SaveLog(cMsg)
					EndIF
					BREAK
				EndIF
				//-------------------------------------------------------------------
				// Define a função a ser Executada via IPC
				cFunction  := "EXTPROC0"
				//-------------------------------------------------------------------
				// Verifica os Slices Pendentes
				xExtChkSlice(@oProcess,EXT_ST1TAB,@cFunction,@lMsgJob,@aDBMSQry[1])
				IF (lMThread)
					//-------------------------------------------------------------------
                    // Inicio do Processamento MT
					cMsg := "["+cFunction+"]["+STR0005+"]"
				Else
					//-------------------------------------------------------------------
                    // Inicio do Processamento ST
					cMsg := "["+cFunction+"]["+STR0007+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
				//-------------------------------------------------------------------
				// Executa o processo via IPC
				xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,/*bIPCPSlice*/,/*nIPCPSlice*/,@oProcess,@lSaveLog,/*cIDThread*/,@nMaxSlice,@aEXTConn,@aTabConf,@nInteg,@aPar,@lMsgJob,@aDBMSQry[1],@aTABDados)
				IF (lMThread)
					//-------------------------------------------------------------------
					// Final do Processamento MT
					cMsg := "["+cFunction+"]["+STR0006+"]"
				Else
					//-------------------------------------------------------------------
					// Final do Processamento ST
					cMsg := "["+cFunction+"]["+STR0009+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
				//-------------------------------------------------------------------
				// Libera Processos Excludentes (Mutex)
				xExtPrcExc("EXTPROC0","EXTPROC1",.T.)
			Case (nInteg==1)  
				//-------------------------------------------------------------------
				// T A F I N T E G   1   -   U M                  
				//-------------------------------------------------------------------
				// Esta rotina tem como objtivo                                           
				// Limpar os Registros com Status Processados na tabela EXT_ST1TAB
				//-------------------------------------------------------------------
				//-------------------------------------------------------------------
				// Verifica Processos Excludentes (Mutex)
				IF .NOT.(xExtPrcExc("EXTPROC1","EXTPROC0",.F.))
					cMsg := "[EXTPROC1]["+STR0011+"]"//Impossivel executar Processo. EXTPROC0, Importação EXT, em Andamento
					xExtMsgJob(cMsg,IF(lRealJob,EXT_MSGCONOUT,EXT_MSGALERT))
					//-------------------------------------------------------------------
					// Salva mensagem no arquivo de LOG do processo
					IF ((loProcess).and.(lSaveLog))
						oProcess:SaveLog(cMsg)
					EndIF
					BREAK
				EndIF
				cFunction := "EXTPROC1"
				IF (lMThread)
					//-------------------------------------------------------------------
                    // Inicio do Processamento MT
					cMsg := "["+cFunction+"]["+STR0005+"]"
				Else
					//-------------------------------------------------------------------
                    // Inicio do Processamento ST
					cMsg := "["+cFunction+"]["+STR0007+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
				//-------------------------------------------------------------------
				// Executa o processo via IPC
				xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,/*bIPCPSlice*/,/*nIPCPSlice*/,@oProcess,@lSaveLog,/*cIDThread*/,@nMaxSliceD,@aEXTConn,@aTabConf,@nInteg,@aPar,@lMsgJob,@aDBMSQry[1],@aTABDados)
				IF (lMThread)
					//-------------------------------------------------------------------
					// Final do Processamento MT
					cMsg := "["+cFunction+"]["+STR0006+"]"
				Else
					//-------------------------------------------------------------------
					// Final do Processamento ST
					cMsg := "["+cFunction+"]["+STR0009+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
				//-------------------------------------------------------------------
				// Libera Processos Excludentes (Mutex)
				xExtPrcExc("EXTPROC1","EXTPROC0",.T.)
			Case (nInteg==2)
				//-------------------------------------------------------------------
				// Define a função a ser Executada via IPC
				cFunction  := "EXTPROC2"	
				//-------------------------------------------------------------------
				// Verifica os Slices Pendentes
				xExtChkSlice(@oProcess,EXT_ST2TAB,@cFunction,@lMsgJob,@aDBMSQry[2])
				IF (lMThread)
					//-------------------------------------------------------------------
                    // Inicio do Processamento MT
					cMsg := "["+cFunction+"]["+STR0005+"]"
				Else
					//-------------------------------------------------------------------
                    // Inicio do Processamento ST
					cMsg := "["+cFunction+"]["+STR0007+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
				//-------------------------------------------------------------------
				// Executa o processo via IPC
				xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,/*bIPCPSlice*/,/*nIPCPSlice*/,@oProcess,@lSaveLog,/*cIDThread*/,@nMaxSlice,@aEXTConn,@aTabConf,@nInteg,@aPar,@lMsgJob,@aTABDados)
				IF (lMThread)
					//-------------------------------------------------------------------
					// Final do Processamento MT
					cMsg := "["+cFunction+"]["+STR0006+"]"
				Else
					//-------------------------------------------------------------------
					// Final do Processamento ST
					cMsg := "["+cFunction+"]["+STR0009+"]"
				EndIF
				//-------------------------------------------------------------------
				// Envia Mensagem para o Console
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF	
			EndCase			
		Case (nInteg==3)
			//-------------------------------------------------------------------
			// VALIDACAO	
			//-------------------------------------------------------------------
			// Define a função a ser Executada via IPC
			cFunction 	:= "EXTPROC3"
			//-------------------------------------------------------------------
			// Obtem as funções do EXTSocial
			aEXTExecF	:= xExtSocial()	        
			IF (lMThread)
				//-------------------------------------------------------------------
                // Inicio do Processamento MT
				cMsg := "["+cFunction+"]["+STR0005+"]"
			Else
				//-------------------------------------------------------------------
                // Inicio do Processamento ST
				cMsg := "["+cFunction+"]["+STR0007+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
			//-------------------------------------------------------------------
			// Define o "Slice" Dinâmico
			aEXTSlice := Array(0)	
			aEXTSplit := xExtIArray(Len(aEXTExecF),@nMaxThr,@nEXTSplit) 
			bEXTSlice := {|cID,nTh|aSize(aEXTSlice,aEXTSplit[nTh]),aCopy(@aEXTExecF,@aEXTSlice,xExtGetfyx(nTh-1,nEXTSplit,0),aEXTSplit[nTh]),aEXTSlice}
			nEXTSlice := 2
			//-------------------------------------------------------------------
			// Executa o processo via IPC
			xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,@bEXTSlice,@nEXTSlice,@oProcess,@lSaveLog,/*cIDThread*/,@aEXTSlice,@lMsgJob)
			IF (lMThread)
				//-------------------------------------------------------------------
				// Final do Processamento MT
				cMsg := "["+cFunction+"]["+STR0006+"]"
			Else
				//-------------------------------------------------------------------
				// Final do Processamento ST
				cMsg := "["+cFunction+"]["+STR0009+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
		Case (nInteg==4) 
			//-------------------------------------------------------------------
			// TSS
			IF Empty(cSPEDUrl)
				cMsg := "["+STR0041+"]"//O parâmetro MV_SPEDURL não está preenchido
				IF (.NOT.(lRealJob) .or. (lMsgJob))
					xExtMsgJob(cMsg,IF(lRealJob,EXT_MSGCONOUT,EXT_MSGALERT))
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF
				BREAK
			ENDIF
			//-------------------------------------------------------------------
			// Define a função a ser Executada via IPC
			cFunction 	:= "EXTPROC4"
			//-------------------------------------------------------------------
			// Obtem as funções do EXTSocial
			aEXTExecF	:= xExtSocial()
			IF (lMThread)
				//-------------------------------------------------------------------
                // Inicio do Processamento MT
				cMsg := "["+cFunction+"]["+STR0005+"]"
			Else
				//-------------------------------------------------------------------
                // Inicio do Processamento ST
				cMsg := "["+cFunction+"]["+STR0007+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
			//-------------------------------------------------------------------
			// Define o "Slice" Dinâmico
			aEXTSlice := Array(0)	
			aEXTSplit := xExtIArray(Len(aEXTExecF),@nMaxThr,@nEXTSplit)
			bEXTSlice := {|cID,nTh|aSize(aEXTSlice,aEXTSplit[nTh]),aCopy(@aEXTExecF,@aEXTSlice,xExtGetfyx(nTh-1,nEXTSplit,0),aEXTSplit[nTh]),aEXTSlice}
			nEXTSlice := 2
			//-------------------------------------------------------------------
			// Executa o processo via IPC
			xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,@bEXTSlice,@nEXTSlice,@oProcess,@lSaveLog,/*cIDThread*/,@aEXTSlice,"E",@nMaxSlice,@lMsgJob,@cSPEDUrl)
			IF (lMThread)
				//-------------------------------------------------------------------
				// Final do Processamento MT
				cMsg := "["+cFunction+"]["+STR0006+"]"
			Else
				//-------------------------------------------------------------------
				// Final do Processamento ST
				cMsg := "["+cFunction+"]["+STR0009+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
		Case (nInteg==5)
			//-------------------------------------------------------------------
			// RET TSS		
			IF Empty(cSPEDUrl)
				cMsg := "["+STR0041+"]"//O parâmetro MV_SPEDURL não está preenchido
				IF (.NOT.(lRealJob) .or. (lMsgJob))
					xExtMsgJob(cMsg,IF(lRealJob,EXT_MSGCONOUT,EXT_MSGALERT))
				EndIF
				//-------------------------------------------------------------------
				// Salva mensagem no arquivo de LOG do processo
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg)
				EndIF
				BREAK
			EndIF
			//-------------------------------------------------------------------
			// Define a função a ser Executada via IPC
			cFunction 	:= "EXTPROC5"
			//-------------------------------------------------------------------
			// Obtem as funções do EXTSocial
			aEXTExecF	:= xExtSocial()
			IF (lMThread)
				//-------------------------------------------------------------------
                // Inicio do Processamento MT
				cMsg := "["+cFunction+"]["+STR0005+"]"
			Else
				//-------------------------------------------------------------------
                // Inicio do Processamento ST
				cMsg := "["+cFunction+"]["+STR0007+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
			//-------------------------------------------------------------------
			// Define o "Slice" Dinâmico
			aEXTSlice := Array(0)	
			aEXTSplit := xExtIArray(Len(aEXTExecF),@nMaxThr,@nEXTSplit)
			bEXTSlice := {|cID,nTh|aSize(aEXTSlice,aEXTSplit[nTh]),aCopy(@aEXTExecF,@aEXTSlice,xExtGetfyx(nTh-1,nEXTSplit,0),aEXTSplit[nTh]),aEXTSlice}
			nEXTSlice := 2
			//-------------------------------------------------------------------
			// Executa o processo via IPC
			xExtIPCControl(aPar[EXT_APAREMP],aPar[EXT_APARFIL],@cFunction,@nMaxThr,@bEXTSlice,@nEXTSlice,@oProcess,@lSaveLog,/*cIDThread*/,@aEXTSlice,@nMaxSlice,@lMsgJob,@cSPEDUrl)
			IF (lMThread)
				//-------------------------------------------------------------------
				// Final do Processamento MT
				cMsg := "["+cFunction+"]["+STR0006+"]"
			Else
				//-------------------------------------------------------------------
				// Final do Processamento ST
				cMsg := "["+cFunction+"]["+STR0009+"]"
			EndIF
			//-------------------------------------------------------------------
			// Envia Mensagem para o Console
			IF (lMsgJob)
				xExtMsgJob(cMsg)
			EndIF
			//-------------------------------------------------------------------
			// Salva mensagem no arquivo de LOG do processo
			IF ((loProcess).and.(lSaveLog))
				oProcess:SaveLog(cMsg)
			EndIF	
		End Case   
		
	END SEQUENCE
	
	xExtMsgJob(cAstReplic)
	//-------------------------------------------------------------------
	// FINALIZANDO EXTAINTEG EXT X ESOCIAL
	cMsg := "["+STR0012+"]"
	xExtMsgJob(cMsg)
	//-------------------------------------------------------------------
	// Salva mensagem no arquivo de LOG do processo
	IF ((loProcess).and.(lSaveLog))
		oProcess:SaveLog(cMsg)
	EndIF
	xExtMsgJob(cAstReplic)
	
	//-------------------------------------------------------------------
	// Verifica se deve Restaurar o estado Original de __SetCentury
	IF .NOT.( lCentury )
		//-------------------------------------------------------------------
		// Restaura o Estado Original de __SetCentury
		__SetCentury("OFF") 
	EndIF

Return(NIL)

//-------------------------------------------------------------------
/*{Protheus.doc} EXTPROC0

	Busca as informações na ST1 no ERP e integra para a ST2 (EXT). 
	Alterando o flag desses registros na ST1 (STATUS=2-Integrados)

	@param:	
	
	cIDThread - ID que identifica a Thread em Processamento
	nMaxSlice - Numero máximo de registros a serem processados por Thread
	aEXTConn  - Parâmetros para conexão do SGBD
	aTabConf  - Informações da estrutuda das tabelas do EXT
	nInteg    - Tipo de Integração
	aPar      - Parâmetros referentes às Perguntas do Processamento
	lMsgJob   - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console

	@return: 
	
	lEXTPROC0 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento)

	@author Rodrigo dos Santos  
	@since 06/12/2013
	@version 1.0
*/ 
//-------------------------------------------------------------------   
Function EXTPROC0(cIDThread,nMaxSlice,aEXTConn,aTabConf,nInteg,aPar,lMsgJob,aDBMSQry,aTABDados)

	Local aErros		:= Array(0)
	Local aFieldPos
	Local adbQuery

	Local bEXTConn      := {||lEXTConn:=EXTConn(1,@nInteg,@aEXTConn,@aTABDados,@aTabConf,@aErros,@aPar,.T.,@lMsgJob)}
	Local bxExtSlice	:= {||xExtSlice(EXT_ST1TAB,@cTopSelect,@cIDThread,NIL,NIL,.F.,@lMsgJob,@aDBMSQry),Eval(bEXTConn)}
	
	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lEXTConn      := .T.
	Local lEXTPROC0     := .F.
	Local lST1Exists	:= .F.
	Local lST2AddNew	:= .F.
	
	Local nAT1
	Local nAT2
 	Local nField
    Local nFields 
 
    Local nST1RecNo		:= 0 

	Local cMsg
	Local cField
	Local cQuery
	Local cST1Alias     := aTABDados[1][2]
	Local cST2Alias     := aTABDados[2][2]
	Local cST1TAlias	:= ("ST1T"+SubStr(cST1Alias,5))
	Local cTopSelect	:= cEXT_NToS(nMaxSlice)
	Local cST2KeySeek
	
	//-------------------------------------------------------------------
	// Campos que as informacoes nao deverao ser gravadas.
	Local cFldsNotPut	:= "EXTIDTHRD" 
	
	Local cProcName		:= ProcName()
	
	//-------------------------------------------------------------------
	// Obtem o "Status" para Leitura.
	Local cSTSReady		:= xExtStsReady()
	
	//-------------------------------------------------------------------
	// Obtem o "Status" em Processamento.
	Local cSTSProc		:= xExtStsProc()

	//-------------------------------------------------------------------
	// Obtem o "Status" Final.
	Local cSTSFinal		:= xExtStsFinal()
	
	Local cFRecNo
	Local cFDeleted

	Local xCnt

	DEFAULT lMsgJob    	:= .F.
	
	//-------------------------------------------------------------------
	// Verifica se esta executando via xExtBark
	IsInEXTBark()

	//-------------------------------------------------------------------
	// Verifica Processos Excludentes (Mutex)
	IF .NOT.(xExtPrcExc("EXTPROC0","EXTPROC1",.F.))
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###". EXTPROC1, Otimizacao de Base, em Andamento
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0021+"]"
		UserException(cMsg)
	EndIF

	IF (lMsgJob)
		//-------------------------------------------------------------------
		// "Conectando a Base de Dados..."
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0022+"]")
	EndIF
	Eval(bEXTConn)

	//-------------------------------------------------------------------
	// Verifica se conectou
	IF .NOT.(lEXTConn)
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
		xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cIDThread,cMsg)
		xExtPutGlbValue("EXTERRORSTK"+cIDThread,cProcName)
		IF .NOT.(Empty(aErros))
			BEGIN TRANSACTION
				GravaCU0(1,@aErros,@lMsgJob,.T.)
			END TRANSACTION
		EndIF
		UserException(cMsg)
	ENDIF

	//-------------------------------------------------------------------
	// Executa o "Slice" para seleção dos registros a serem   processados
	// Pela Thread em Questão: cIDThread
	IF (lMsgJob)
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0024+"]")//"Selecionando Registros..."
	EndIF
	Eval(bxExtSlice)

	//-------------------------------------------------------------------
	// Uma nova verificacao após "Slice"
	IF .NOT.(lEXTConn)
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
		xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cIDThread,cMsg)
		xExtPutGlbValue("EXTERRORSTK"+cIDThread,cProcName)
		IF .NOT.(Empty(aErros))
			BEGIN TRANSACTION
				GravaCU0(1,@aErros,@lMsgJob,.T.)
			END TRANSACTION
		EndIF
		UserException(cMsg)
	ENDIF

	//-------------------------------------------------------------------
	// Obtem os campos para Gravacao
	aFieldPos := Array(0)
	nFields   := Len(aTabConf[1])
	For nField := 1 To nFields
		aAdd(aFieldPos,Array(3))
		aFieldPos[nField][1] := (cST1Alias)->(FieldPos(aTabConf[1][nField][1]))
		aFieldPos[nField][2] := (cST2Alias)->(FieldPos(aTabConf[1][nField][1]))				
		aFieldPos[nField][3] := AllTrim(Upper(aTabConf[1][nField][1]))
	Next nField

	//-------------------------------------------------------------------
	// Elimina Campos Invalidos ou que nao serao gravados
	While ((nField:=aScan(aFieldPos,{|f|((f[1]==0).or.(f[2]==0).or.(f[3]$cFldsNotPut))}))>0)
		aSize(aDel(aFieldPos,nField),--nFields)
	End While

	//-------------------------------------------------------------------
	// Resolver o Campo R_E_C_N_O_ quando AS/400 para a tabela TAFST1
	cFRecNo 	:= IF(lAs400,"RRN("+EXT_ST1TAB+")","R_E_C_N_O_")
	
	//-------------------------------------------------------------------
	// Resolver o Campo D_E_L_E_T_ quando AS/400
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	//-------------------------------------------------------------------
	// Elabora Query para obtenção dos Registros para a ST1
	cQuery := "SELECT ST1."+cFRecNo+" NRECNO"
	cQuery += "  FROM "+EXT_ST1TAB+" ST1"
	cQuery += " WHERE ST1.EXTSTATUS='"+cSTSProc+"'"
	cQuery += "   AND ST1.EXTIDTHRD='"+cIDThread+"'"
	cQuery += "   AND ST1."+cFDeleted+"<>'*'"
	cQuery += " ORDER BY ST1.EXTSTATUS,ST1.EXTIDTHRD"

	//-------------------------------------------------------------------
	// Abre a View com os Dados da Tabela EXTST2
	lST1Exists := xExtdbQuery(@adbQuery,@cQuery,@cST1TAlias,.F.,@aDBMSQry)
	
	//-------------------------------------------------------------------
	// Seleciona a Ordem para a Tabela EXTST2
	// EXTFIL+EXTCODMSG+EXTSEQ+EXTTPREG+EXTKEY
	(cST2Alias)->(dbSetOrder(1))

	BEGIN TRANSACTION

		IF (lST1Exists)
			//-------------------------------------------------------------------
			// Percorre a  View para Obter os Registros a serem Gravados
			While (cST1TAlias)->(.NOT.(Eof()))
				//-------------------------------------------------------------------
				// Obtem o Recno e Posiciona na tabela TAFST1
				nST1RecNo := (cST1TAlias)->NRECNO
				(cST1Alias)->(dbGoTo(nST1RecNo))
				//-------------------------------------------------------------------
				// Tenta obter o Lock na TAFST1
				IF (cST1Alias)->(RecLock(cST1Alias,.F.))
					cST2KeySeek := (cST1Alias)->EXTFIL
					cST2KeySeek += (cST1Alias)->EXTCODMSG
					cST2KeySeek += (cST1Alias)->EXTSEQ
					cST2KeySeek += (cST1Alias)->EXTTPREG
					cST2KeySeek += (cST1Alias)->EXTKEY
					//-------------------------------------------------------------------
					// Verifica se o Registro já Existe na EXTST2
					lST2AddNew 	:= .NOT.((cST2Alias)->(dbSeek(cST2KeySeek,.F.)))
					//-------------------------------------------------------------------
					// Tenta obter o Lock na EXTST2
					IF (cST2Alias)->(RecLock(cST2Alias,lST2AddNew))
						For nField := 1 To nFields                              
							nAT1 	:= aFieldPos[nField][1]
							nAT2 	:= aFieldPos[nField][2] 
							cField	:= aFieldPos[nField][3]
							xCnt 	:= IF(cField$"EXTSTATUS",cSTSReady,(cST1Alias)->(FieldGet(nAT1)))
							(cST2Alias)->(FieldPut(nAT2,xCnt))
						Next nField
						//-------------------------------------------------------------------
						// Libera o LOCK da EXTST2
						(cST2Alias)->(MSUnLock())
						//-------------------------------------------------------------------
						// Atualiza o Status da TAFST1
						(cST1Alias)->EXTSTATUS := cSTSFinal
					Else
						//-------------------------------------------------------------------
						// Se nao conseguiu o LOCK libera o Registro
						// 1 - Volta o Status para em Leitura;
						// 2 - Limpa a Thread para Processamento Futuro.
						(cST1Alias)->EXTSTATUS := cSTSReady
						(cST1Alias)->EXTIDTHRD := " "
					EndIF
					//-------------------------------------------------------------------
					// Libera o LOCK da TAFST1
					(cST1Alias)->(MSUnLock())
				Else
					//-------------------------------------------------------------------
					// Se nao conseguiu, ao menos 1 LOCK, aborta o Processo e Deixa para a
					// Proxima Thread Processar.
					// "Tabela"###"Impossível Obter o Lock do registro: "
					cMsg := "["+STR0075+"]"
					cMsg += "["+EXT_ST1TAB+"]"
					cMsg += "["+aDBMSQry[1]+"]"
					cMsg += "["+aDBMSQry[2]+"]"
					cMsg += "["+cEXT_NToS(aDBMSQry[3])+"]"
					cMsg += "["+STR0076+cEXT_NToS(nST1RecNo)+"]"
					UserException(cMsg)
				EndIF
				//-------------------------------------------------------------------
				// Vai para o próximo registro da tabela "Clone"
				(cST1TAlias)->(dbSkip())
			End While
		EndIF

		//-------------------------------------------------------------------
		// Se chegou até aqui Todo o Processamento foi OK
		lEXTPROC0 := .T.

	END TRANSACTION

	//-------------------------------------------------------------------
	// Libera Processos Excludentes (Mutex)
	xExtPrcExc("EXTPROC0","EXTPROC1",.T.)

	//----------------------------------------------------------------------------
	// Encerra a Conexao 		
	EXTConn(2,@nInteg,@aEXTConn,@aTABDados,NIL,NIL,NIL,.T.,@lMsgJob)

	//-------------------------------------------------------------------
	// Processamento realizado com sucesso
	xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0029+"]",EXT_MSGCONOUT)

	//-------------------------------------------------------------------
	// Libera todos os LOCKS pendentes
	MSUnLockAll()
	
	//-------------------------------------------------------------------
	// Limpa os Alias Temporarios
	xExtCdbQuery(@adbQuery)
	
Return(lEXTPROC0)

//-------------------------------------------------------------------
/*{Protheus.doc} EXTPROC1

	Verifica os registros na TAFST1 (STATUS=3) - Integrados para limpa-los (tornando ST1 volátil).
	
	@param:	
	
	cIDThread  - ID que identifica a Thread em Processamento
	nMaxSliceD - Numero máximo de registros a serem processados por Thread
	aEXTConn   - Parâmetros para conexão do SGBD
	aTabConf   - Informações da estrutuda das tabelas do EXT
	nInteg     - Tipo de Integração
	aPar       - Parâmetros referentes às Perguntas do Processamento
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console

	@return: 
	
	lEXTPROC1 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento) 
	
	@author Rodrigo dos Santos  
	@since 06/12/2013
	@version 1.0
*/ 
//-------------------------------------------------------------------   
Function EXTPROC1(cIDThread,nMaxSliceD,aEXTConn,aTabConf,nInteg,aPar,lMsgJob,aDBMSQry,aTABDados)
	
	LocaL aErros		:= Array(0)
	
	Local bEXTConn      := {||lEXTConn:=EXTConn(1,@nInteg,@aEXTConn,@aTABDados,@aTabConf,@aErros,@aPar,.T.,@lMsgJob)}
	Local bxExtSlice	:= {||xExtSliceDel(@cTableDel,@cTopSelect,@cIDThread,@cStatusD,@lMsgJob,@aDBMSQry),Eval(bEXTConn)}
	
	Local lPack			:= .T.
	Local lEXTConn      := .T.
	Local lEXTPROC1 	:= .F.
	
	Local cMsg
	Local cWhere
	Local cStatusD		:= xExtStsFinal()
	Local cTableDel		:= EXT_ST1TAB
	Local cST1Alias     := aTABDados[1][2]
	Local cST2Alias     := aTABDados[2][2]
	Local cProcName		:= ProcName()
	Local cTopSelect	:= cEXT_NToS(nMaxSliceD)

	DEFAULT lMsgJob    	:= .F.

	//-------------------------------------------------------------------
	// Verifica se esta executando via xExtBark
	IsInEXTBark()

	//-------------------------------------------------------------------
	// Verifica Processos Excludentes (Mutex)
	IF .NOT.(xExtPrcExc("EXTPROC1","EXTPROC0",.F.))
		//-------------------------------------------------------------------
		// "Impossivel executar Processo: "###. EXTPROC0, Importação EXT, em Andamento
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0030+"]"
		UserException(cMsg)
	EndIF

	//-------------------------------------------------------------------
	// Abertura das Tabelas (DEVEM ESTAR FORA DA TRANSACAO) 
	IF (lMsgJob)
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0022+"]")//"Conectando a Base de Dados..."
	EndIF
	Eval(bEXTConn)

	//-------------------------------------------------------------------
	// Verifica se conectou
	IF .NOT.(lEXTConn)
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
		xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cIDThread,cMsg)
		xExtPutGlbValue("EXTERRORSTK"+cIDThread,cProcName)
		IF .NOT.(Empty(aErros))
			BEGIN TRANSACTION
				GravaCU0(1,@aErros,@lMsgJob,.T.)
			END TRANSACTION
		EndIF
		UserException(cMsg)
	ENDIF

	IF (lMsgJob)
		//-------------------------------------------------------------------
		// Iniciando Processo de Otimizacao de Base
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0031+"]")
	EndIF

	IF (lMsgJob)
		//-------------------------------------------------------------------
		// "Selecionando Registros para Otimização"
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0032+"]")
	EndIF
	Eval(bxExtSlice)

	cWhere := "EXTSTATUS='"+cStatusD+"'"

	//-------------------------------------------------------------------
	// Efetiva a Eliminação dos Registros
	xExtSQLDelete(@cTableDel,@cWhere,@lPack,@nMaxSliceD,NIL,aDBMSQry)

	//-------------------------------------------------------------------
	// Se chegou até aqui Todo o Processamento foi OK
	lEXTPROC1 := .T.

	//-------------------------------------------------------------------
	// Libera Processos Excludentes (Mutex)
	xExtPrcExc("EXTPROC1","EXTPROC0",.T.)

	//----------------------------------------------------------------------------
	// Encerra a Conexao 		
	EXTConn(2,@nInteg,@aEXTConn,@aTABDados,NIL,NIL,NIL,.T.,@lMsgJob)

	//-------------------------------------------------------------------
	// Processamento realizado com sucesso
	xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0029+"]",EXT_MSGCONOUT)

Return(lEXTPROC1)

//-------------------------------------------------------------------
/*{Protheus.doc} EXTPROC2

	Realiza a integração da EXTST2 para as tabelas internas do EXT. 
	Integra as informações mesmo com inconsistências alimentando o flag nas tabelas de registros.

	@param:	
	
	cIDThread  - ID que identifica a Thread em Processamento
	nMaxSlice  - Numero máximo de registros a serem processados por Thread
	aEXTConn   - Parâmetros para conexão do SGBD
	aTabConf   - Informações da estrutuda das tabelas do EXT
	nInteg     - Tipo de Integração
	aPar       - Parâmetros referentes às Perguntas do Processamento
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console

	@return: 
	
	lEXTPROC2 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento)

	@author Demetrio Fontes De Los Rios / Rodrigo dos Santos  
	@since 30/08/2013
	@version 1.0
*/ 
//-------------------------------------------------------------------   
Function EXTPROC2(cIDThread,nMaxSlice,aEXTConn,aTabConf,nInteg,aPar,lMsgJob,aTABDados)
				  
	Local aMsg
	Local aRet 			:= Array(0)
	Local aErros		:= Array(0)
	Local aIncons		:= Array(0) 
	Local adbQuery

    Local bEXTConn   	:= {||lEXTConn:=EXTConn(1,@nInteg,@aEXTConn,@aTABDados,@aTabConf,@aErros,@aPar,.T.,@lMsgJob)}
	Local bxExtSlice	:= {||xExtSlice(EXT_ST2TAB,@cTopSelect,@cIDThread,NIL,NIL,.F.,@lMsgJob)}

	Local cXml			:= ""  
	Local cErro			:= ""
	Local cEvent		:= ""               
	Local cChave		:= ""
	Local cTopSelect	:= cEXT_NToS(nMaxSlice)
	
	//-------------------------------------------------------------------
	// Layouts cadastrais
	Local cEvCad		:= "1000|1010|1020|1030|1040|1050|1060|1070|1080" 
	
	//-------------------------------------------------------------------
	// Layouts mensais
	Local cEvMen		:= "1100|1200|1310|1320|1330|1340|1350|1360|1370|1400"
	
	//-------------------------------------------------------------------
	//Layouts Eventuais
	Local cEvEve		:= "2100|2200|2220|2240|2260|2280|2300|2320|2325|2330|2340|2345|"+; 
						   "2360|2365|2400|2405|2420|2440|2600|2620|2680|2800|2820|2900|"
	
	Local cLayout 		:= ""    
	Local cTagEvt		:= ""
	Local cTagRetif		:= ""
	Local cNewLayOut
	
	Local cMsg
	Local cCRLF			:= CRLF

	Local cFRecNo
	Local cFDeleted

	Local cST2Alias     := aTABDados[2][2]
	Local cST2TAlias	:= ("ST2T"+SubStr(cST2Alias,5))
	
	Local cQuery
	Local cProcName		:= ProcName()

	Local cFunction		:= ""
	Local lFunction		:= .F.
	Local cLFunction

	//-------------------------------------------------------------------
	// Obtem o "Status" para Leitura.
	Local cSTSReady		:= xExtStsReady()
	
	//-------------------------------------------------------------------
	// Obtem o "Status" em Processamento.
	Local cSTSProc		:= xExtStsProc()

	//-------------------------------------------------------------------
	// Obtem o "Status" Final.
	Local cSTSFinal		:= xExtStsFinal()
	
	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lInteg		:= .F.    
	Local lEXTConn  	:= .F.
	Local lEXTPROC2 	:= .F.
	Local lST2Exists	:= .F.	

	Local nOpc			:= 3     
	Local nCont	    	:= 0  
	Local nST2RecNo

	Local oXML			:= tXmlManager():New()

	DEFAULT lMsgJob    	:= .F.

	//-------------------------------------------------------------------
	// Verifica se esta executando via xExtBark
	IsInEXTBark()

	//-------------------------------------------------------------------
	// Abertura das Tabelas (DEVEM ESTAR FORA DA TRANSACAO) 
	IF (lMsgJob)
		//-------------------------------------------------------------------
		//"Conectando a Base de Dados..."
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0022+"]")
	EndIF
	Eval(bEXTConn)

	//-------------------------------------------------------------------
	// Verifica se conectou
	IF .NOT.(lEXTConn)
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
		xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cIDThread,cMsg)
		xExtPutGlbValue("EXTERRORSTK"+cIDThread,cProcName)
		IF .NOT.(Empty(aErros))
			BEGIN TRANSACTION
				GravaCU0(1,@aErros,@lMsgJob,.T.)
			END TRANSACTION
		EndIF
		UserException(cMsg)
	ENDIF

	//-------------------------------------------------------------------
	// Executa o "Slice" para seleção dos registros a serem   processados
	// Pela Thread em Questão: cIDThread
	IF (lMsgJob)
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0024+"]")//"Selecionando Registros..."
	EndIF
	Eval(bxExtSlice)

	//-------------------------------------------------------------------
	// Uma nova verificacao após "Slice"
	IF .NOT.(lEXTConn)
		//-------------------------------------------------------------------
		// Impossivel executar Processo:###. Nao foi possivel a abertura das Tabelas
		cMsg := "[IDThread]["+cIDThread+"]["+STR0020+cProcName+STR0023+"]"
		xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cIDThread,cMsg)
		xExtPutGlbValue("EXTERRORSTK"+cIDThread,cProcName)
		IF .NOT.(Empty(aErros))
			BEGIN TRANSACTION
				GravaCU0(1,@aErros,@lMsgJob,.T.)
			END TRANSACTION
		EndIF
		UserException(cMsg)
	ENDIF

	//-------------------------------------------------------------------
	// Resolver o Campo R_E_C_N_O_ quando AS/400 para a tabela EXTST2
	cFRecNo 	:= IF(lAs400,"RRN("+EXT_ST2TAB+")","R_E_C_N_O_")

	//-------------------------------------------------------------------
	// Resolver o Campo D_E_L_E_T_ quando AS/400
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	//-------------------------------------------------------------------
	// Elabora Query para obtenção dos Registros para a ST2
	cQuery := "SELECT ST2."+cFRecNo+" NRECNO"
	cQuery += "  FROM "+EXT_ST2TAB+" ST2"
	cQuery += " WHERE ST2.EXTSTATUS='"+cSTSProc+"'"
	cQuery += "   AND ST2.EXTIDTHRD='"+cIDThread+"'"
	cQuery += "   AND ST2."+cFDeleted+"<>'*'"
	cQuery += " ORDER BY ST2.EXTSTATUS,ST2.EXTIDTHRD"
	
	//-------------------------------------------------------------------
	// Abre a View com os Dados da Tabela EXTST2
	lST2Exists := xExtdbQuery(@adbQuery,@cQuery,@cST2TAlias,.F.)

	BEGIN TRANSACTION
		
		IF (lST2Exists)
			
			//-------------------------------------------------------------------
			// Percorre a  View para Obter os Registros a serem Gravados
			While (cST2TAlias)->(.NOT.(Eof()))

				//-------------------------------------------------------------------
				// Obtem o Recno e Posiciona na tabela EXTST2
				nST2RecNo := (cST2TAlias)->NRECNO
				(cST2Alias)->(dbGoTo(nST2RecNo))
				
				//-------------------------------------------------------------------
				// Tenta obter o Lock na EXTST2
				IF (cST2Alias)->(RecLock(cST2Alias,.F.))
							
					lInteg		:= .F. 
					cTagEvt		:= ""    
					
					aSize(aIncons,0)
					
					//-------------------------------------------------------------------
					// Verifico se trocou o layout, para chamar funcao xExtFunLay 
					cNewLayOut := Right(AllTrim((cST2Alias)->EXTTPREG),4)
					If cLayout<>cNewLayOut
						cLayout		:= cNewLayOut
						cFunction  	:= xExtFunLay(cLayout,NIL,@cTagEvt)    
					EndIf
					
					cXml := AllTrim((cST2Alias)->EXTMSG)
					
					//-------------------------------------------------------------------
					// Verifica se a função está compilada no RPO
					IF .NOT.(cLFunction==cFunction)
						lFunction	:= FindFunction(cFunction)
						cLFunction	:= cFunction
					EndIF
	
					//-------------------------------------------------------------------
					// Verifica se a funcao existe 
					If (lFunction)
	
						If !Empty(cXml) .AND. oXML:Parse(cXml)
	
							//-------------------------------------------------------------------
							// Para layouts cadastrais
							// "1000|1010|1020|1030|1040|1050|1060|1070|1080"      
							If cLayout$cEvCad  		
								//-------------------------------------------------------------------
								// **** Tomar cuidado, pois e' Case Sensitive.
								If oXml:XPathHasNode("/"+oXML:cPath+"/infEvento"+cTAGEvt+"/inclusao") 
									nOpc := 3     
								ElseIf oXml:XPathHasNode("/"+oXML:cPath+"/infEvento"+cTAGEvt+"/alteracao") 
									nOpc := 4
								ElseIf oXml:XPathHasNode("/"+oXML:cPath+"/infEvento"+cTAGEvt+"/exclusao") 
									nOpc := 5
								EndIf  
							ElseIf (cLayout$cEvMen) .Or. (cLayout$cEvEve) 
								//-------------------------------------------------------------------
								// Para os eventos mensais e eventuais, o que indica que é uma alteração ou inclusão
								// é a tag indRetificacao, então faço as devidas verificações para atribuir valor ao nOpc.
								// Importante: Para esses eventos, a exclusão é feita através do evento S-2900. 
								cTagRetif := "/"+oXML:cPath+"/infEvento/ideEvento/indRetificacao"
							   If oXml:XPathHasNode(cTagRetif) 
									If oXml:XPathGetNodeValue( cTagRetif,"value" )== '1'
										nOpc := 3
									ElseIf oXml:XPathGetNodeValue( cTagRetif,"value" )== '2'
										nOpc := 4
									EndIf
								EndIf          
							EndIf 
							//-------------------------------------------------------------------
							// Processa Integracao 
							aRet 	:= &cFunction.(cLayout,nOpc,(cST2Alias)->EXTFIL,oXml)
							lInteg  := aRet[01]
							aIncons := aRet[02]   
						Else 
							//-------------------------------------------------------------------
							// Erro 
							aAdd(aIncons,oXML:Error())
						EndIf 
					
					Else
						      
						//-------------------------------------------------------------------
						// "Função "###" não encontrada."
						aAdd(aIncons,STR0033+cFunction+STR0034) 

					EndIf                                       
					
					//-------------------------------------------------------------------
					// Inconsistencias 
					If !Empty(aIncons)
						cErro := cCRLF
						//-------------------------------------------------------------------
						// "Registro:"
						cErro += STR0035
						cErro += StrZero((cST2Alias)->(RecNo()),18)
						cErro += cCRLF
						For nCont:=1 To Len(aIncons)
							cErro+= StrZero(nCont,10)+".->"+aIncons[nCont]+cCRLF
						Next nCont                      
						aAdd(aErros,{"",0,"1","","",cErro,"2"})
					EndIf    
							   
					//-------------------------------------------------------------------
					// Verifica se Ocorreu a Integração e atualiza o Status da EXTST2
					IF (lInteg)
						(cST2Alias)->EXTSTATUS := cSTSFinal
					Else
						//-------------------------------------------------------------------
						// Se nao efetivou a Integração libera o Registro
						// 1 - Volta o Status para em Leitura;
						// 2 - Limpa a Thread para Processamento Futuro.
						(cST2Alias)->EXTSTATUS := cSTSReady
						(cST2Alias)->EXTIDTHRD := " "
					EndIF

					//-------------------------------------------------------------------
					// Libera o LOCK da EXTST2
					(cST2Alias)->(MSUnLock())
				
				Else
				
					//-------------------------------------------------------------------
					// Se nao conseguiu, ao menos 1 LOCK, aborta o Processo e Deixa para a
					// Proxima Thread Processar.
					// "Tabela"###"Impossível Obter o Lock do registro: "
					cMsg := "["+STR0075+"]"
					cMsg += "["+EXT_ST2TAB+"]"
					cMsg += "["+STR0076+cEXT_NToS(nST1RecNo)+"]"
					UserException(cMsg)
									
				EndIF	
				
				(cST2TAlias)->(dbSkip())
			
			End While

		EndIf      
		
		//----------------------------------------------------------------------------
		// Loga as inconsistencias.		
		IF .NOT.( Empty(aErros) )
			GravaCU0(1,@aErros,@lMsgJob,.T.)
		EndIF

		//-------------------------------------------------------------------
		// Se chegou até aqui Todo o Processamento foi OK
		lEXTPROC2 := .T.

	END TRANSACTION

	//----------------------------------------------------------------------------
	// Encerra a Conexao 		
	EXTConn(2,@nInteg,@aEXTConn,@aTABDados,NIL,NIL,NIL,.T.,@lMsgJob)

	//-------------------------------------------------------------------
	// Processamento realizado com sucesso
	xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0029+"]",EXT_MSGCONOUT)

	//-------------------------------------------------------------------
	// Libera todos os LOCKS pendentes
	MSUnLockAll()
    
	//-------------------------------------------------------------------
	// Limpa os Alias Temporarios
	xExtCdbQuery(@adbQuery)

	//-------------------------------------------------------------------
	// Libera os Objetos da Memória
	oXML	:= FreeObj(oXML)

Return(lEXTPROC2)

//-------------------------------------------------------------------
/*{Protheus.doc} EXTPROC3

	Rotina que varre a base de dados procurando as inconsistências para apresenta-las no monitor de integrações

	@param:	

	cIDThread  - ID que identifica a Thread em Processamento
	aEXTSlice  - Array contendo as Funcoes de Validacao a serem executadas por Thread
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console

	@return: 
	
	lEXTPROC3 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento)

	@author Felipe C. Seolin / Rodrigo dos Santos  
	@since 04/11/2013
	@version 1.0
*/ 
//-------------------------------------------------------------------   
Function EXTPROC3(cIDThread,aEXTSlice,lMsgJob)

	Local aGrava
	Local aLogErro  	:= Array(0)
	Local adbQuery		:= Array(0)
	
	Local cMsg
	Local cAlias    	:= ""
	Local cQuery    	:= ""
	Local cSQLName
	Local cAliasQry 	:= GetNextAlias()
	Local cFunction 	:= ""
	Local cLFunction
	Local cProcName		:= ProcName()

	Local nI
	Local nRecno
	Local nCount
	Local nRegua1
	
	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lFunction     := .F.

	DEFAULT lMsgJob    	:= .F.

	//-------------------------------------------------------------------
	// Verifica se esta executando via xExtBark
	IsInEXTBark()

	IF (lMsgJob)
		//-------------------------------------------------------------------
		// Selecionando registros para validação
		xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0037+"]")
	EndIF	
        
	nCount	:= Len(aEXTSlice)

	//-------------------------------------------------------------------
	// Resolver o Campo D_E_L_E_T_ quando AS/400
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	For nI := 1 TO nCount

		cAlias    := aEXTSlice[nI][4]
		cFunction := aEXTSlice[nI][2]
	
		IF .NOT.( nI == 1 )
			cQuery += " UNION ALL "
		EndIF
	
		cSQLName	:= RetSQLName(cAlias)

		//-------------------------------------------------------------------
		// Resolver o Campo R_E_C_N_O_ quando AS/400 para a tabela
		cFRecNo		:= IF(lAs400,"RRN("+cSQLName+")","R_E_C_N_O_")
	
		cQuery += "SELECT '"+cAlias+"' ALIAS "
		cQuery += "       ,"+cAlias+"."+cFRecNo+" REG "
		cQuery += "       ,'"+cFunction+"' VALIDA "
		cQuery += "  FROM "+cSQLName+" "+cAlias
		cQuery += " WHERE "+cAlias+"."+cAlias+"_STATUS=''"
		cQuery += "   AND "+cAlias+"."+cFDeleted+"<>'*'"
	
	Next nI

	//-------------------------------------------------------------------
	// Tenta abrir a a "View" para Processamento
	IF xExtdbQuery(@adbQuery,@cQuery,@cAliasQry,.F.)
	
		While (cAliasQry)->(.NOT.( Eof() ) )

			cAlias		:= (cAliasQry)->ALIAS
			nRecno		:= (cAliasQry)->REG
			cFunction	:= (cAliasQry)->VALIDA

			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Função###"Tabela"###Registro
				cMsg	:= "[IDThread]["+cIDThread+"]["+STR0038+"]["+cFunction+"]["+STR0015+"]["+cAlias+"]["+STR0039+"]["+StrZero(nRecno,24)+"]"
				xExtMsgJob(cMsg)
			EndIF	
            
			//-------------------------------------------------------------------
			// Verifica se a função está compilada no RPO
			IF .NOT.(cLFunction==cFunction)
				lFunction	:= FindFunction(cFunction)
				cLFunction	:= cFunction
			EndIF
			
			IF ChkFile(cAlias) .and. lFunction
				( cAlias )->(dbGoTo(nRecno))
				aLogErro := ( cAlias )->( &cFunction.(cAlias,nRecno,NIL,.T.) )
				(cAlias)->(dbCloseArea())
				nCount := Len(aLogErro)
				IF (lMsgJob)
					//-------------------------------------------------------------------
					// Gravando ocorrências de inconsistências
					cMsg := "[IDThread]["+cIDThread+"]["+STR0040+"]"
					xExtMsgJob(cMsg)
				EndIF	
				For nI := 1 To nCount
					aGrava := {{aLogErro[nI][3],aLogErro[nI][4],"1",aLogErro[nI][2],xValStrEr(aLogErro[nI][2]),"","3"}}
					BEGIN TRANSACTION
						GravaCU0(1,@aGrava,@lMsgJob)
					END TRANSACTION
				Next nI
			Else
				IF .NOT.(lFunction)
					//-------------------------------------------------------------------
					// Função###não encontrada
					cMsg := STR0038+" ["+cFunction+"] "+STR0042
				Else
					//-------------------------------------------------------------------
					// "Problemas na abertura da tabela: "
					cMsg := STR0067+cAlias
				EndIF
				//-------------------------------------------------------------------
				// Adiciona a Mensagem de Erro para a GravaCU0
				aGrava := {"",0,"1","","",cMsg,"3"}
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF	
				BEGIN TRANSACTION
					GravaCU0(1,@aGrava,@lMsgJob)
				END TRANSACTION
			EndIF
		
			(cAliasQry)->(dbSkip())
		
		End While
	
	EndIF

	//-------------------------------------------------------------------
	// Se chegou até aqui Todo o Processamento foi OK
	lEXTPROC3 := .T.

	//-------------------------------------------------------------------
	// Processamento realizado com sucesso
	xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0029+"]",EXT_MSGCONOUT)

	//-------------------------------------------------------------------
	// Limpa os Alias Temporarios
	xExtCdbQuery(@adbQuery)

Return(lEXTPROC3)
  
//---------------------------------------------------------------------------
/*/{Protheus.doc} EXTPROC4 
	
	Processo responsavel por verificar os registros que devem ser transmitidos
	e consultados.
	
	@param:	
	
	cIDThread - ID que identifica a Thread em Processamento
	aEXTSlice - Array contendo as Funcoes de Verificação a serem executadas por Thread
	cEvOrCon  - Determina se está sendo executado um envio ou uma consulta 
				E = Envio(Transmissão);
				C = Consulta
	nMaxSlice - Numero máximo de registros a serem processados por Thread	
	lMsgJob   - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	cSPEDUrl  - Conteúdo do parametro MV_SPEDURL

	@return: 
	
	lEXTPROC4 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento)

	@author Evandro dos Santos Oliveira / Rodrigo dos Santos  
	@since 07/11/2013
	@version 1.0
/*/
//---------------------------------------------------------------------------    
Function EXTPROC4(cIDThread,aEXTSlice,cEvOrCon,nMaxSlice,lMsgJob,cSPEDUrl)
                                             
	Local aXmls			:= Array(0) 
	Local adbQuery		:= Array(0)    
	
	Local cId 			:= ""
	Local cXml 			:= ""
	Local cMsg
	Local cQuery 		:= ""
	Local cAmbte		:= "2" 
	Local cBanco		:= Upper(AllTrim(TcGetDB())) 
	Local cLayout		:= ""   
	Local cStatus		:= ""
	Local cTabsEXT		:= GetNextAlias()
	Local cAliasTB		:= "" 
	Local cMaxRegs		:= ""   
	Local cFunction 	:= ""
	Local cProcName		:= ProcName()
	Local cLFunction

	Local cFRecNo
	Local cSQLName
	Local cFDeleted
	
	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lEXTPROC4		:= .F.
	Local lFunction		:= .F.

	Local nX
	Local nXs			:= Len(aEXTSlice)
	Local nRecno
	Local nRegua2

	Local oXML 			:= tXmlManager():New()
	Local oSocial		:= WSTSSWSSOCIAL():New()

	DEFAULT lMsgJob    	:= .F. 
    DEFAULT cEvOrCon	:= "E"

	//-------------------------------------------------------------------
	// Resolver o Campo D_E_L_E_T_ quando AS/400
	cFDeleted			:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	//-------------------------------------------------------------------
	// Verifica se esta executando via xExtBark
	IsInEXTBark()

	cStatus := IIf(cEvOrCon=='E','0','2')

	For nX := 1 To nXs
	
		aSize(aXmls,0)

		cFunction := aEXTSlice[nX][3]
		cAliasTB  := aEXTSlice[nX][4] 
		cLayout	  := aEXTSlice[nX][5]
		cMaxRegs  := cEXT_NToS(nMaxSlice)
		
		//-------------------------------------------------------------------
		// Verifica se a função está compilada no RPO
		IF .NOT.(cLFunction==cFunction)
			lFunction	:= FindFunction(cFunction)
			cLFunction	:= cFunction
		EndIF
		
		//-------------------------------------------------------------------
		// Se a função não foi encontrada, manda mensagem para o Console
		// e vai para o Proximo Registro
		IF .NOT.(lFunction)
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Função###não encontrada
				cMsg := "[IDThread]["+cIDThread+"]["+STR0038+"]["+cFunction+"]["+STR0042+"]"
				xExtMsgJob(cMsg)
			EndIF	
			Loop
		EndIF
		
		IF (lMsgJob)
			//-------------------------------------------------------------------
			//Verificando itens pendentes para transmissao na tabela
			cMsg := "[IDThread]["+cIDThread+"]["+STR0043+"]["+cAliasTB+"]"
			xExtMsgJob(cMsg)
		EndIF	

		cMaxRegs	:=  IF(!(cBanco$"INFORMIX"),"TOP "+cMaxRegs,"")
		cSQLName	:= RetSqlName(cAliasTB)
		
		//-------------------------------------------------------------------
		// Resolver o Campo R_E_C_N_O_ quando AS/400 para a tabela
		cFRecNo		:= IF(lAs400,"RRN("+cSQLName+")","R_E_C_N_O_")
	
		cQuery := "SELECT "+cMaxRegs+" "+cAliasTB+"_ID ID" 
		cQuery += "      ,"+cAliasTB+"_VERSAO VERSAO"
		cQuery += "      ,"+cFRecNo+" RECTAB"
		cQuery += "  FROM "+cSQLName
		cQuery += " WHERE "+cAliasTB+"_STATUS='"+cStatus+"'"
		cQuery += "   AND "+cAliasTB+"_ATIVO='1'" 
		cQuery += "   AND "+cAliasTB+"_FILIAL='"+xFilial(cAliasTB)+"'"
		cQuery += "   AND "+cFDeleted+"<>'*'"
		
		//-------------------------------------------------------------------
		// Tenta abrir a a "View" para Processamento
		IF xExtdbQuery(@adbQuery,@cQuery,@cTabsEXT,.F.)

			While (cTabsEXT)->(.NOT.(Eof()))
		   		nRecno := (cTabsEXT)->RECTAB
		   		(cAliasTB)->(dbGoTo(nRecno))
		   		IF .NOT.((cAliasTB)->(Eof().and.Bof()))
					cXml := &cFunction.(cAliasTB,nRecno,NIL,.T.) 
					oXML:Parse(cXml) 
					IF oXml:XPathHasNode(oXML:cPath+"/infEvento")  
						cId := oXML:XPathGetAtt(oXML:cPath+"/infEvento" ,"idEvento" ) 
				   		aAdd(aXmls,{IF(cEvOrCon=="E",cXml,""),cId,nRecno})  
				   	Else
				   		IF (lMsgJob)
				   			//-------------------------------------------------------------------
				   			// Erro na Identificação do IdEvento###"Tabela"
				   			xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0044+"]["+cLayout+"]["+STR0015+"]["+cAliasTB+"][RecNo]["+cEXT_NToS(nRecno)+"]")  
				   		EndIF
				   	EndIf 
				Else
					IF (lMsgJob)
						//-------------------------------------------------------------------
						// "Tabela"###não encontrado
						xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0015+"]["+cAliasTB+"][RecNo]["+cEXT_NToS(nRecno)+"]["+STR0045+"]")
					EndIF
				EndIF
				(cTabsEXT)->(dbSkip())
			End While
			
			If cEvOrCon == "E" .And. Len(aXmls) > 0  
		   		EXTEvXml(oSocial,cSPEDUrl,aXmls,cLayout,cAliasTB,cAmbte,lMsgJob)
		 	ElseIf cEvOrCon == "C" .And. Len(aXmls) > 0
		 	  	EXTConRg(oSocial,cSPEDUrl,aXmls,cLayout,cAliasTB,cAmbte,lMsgJob)
		 	ElseIf Len(aXmls) > 0
				IF (lMsgJob)
					//-------------------------------------------------------------------
					// Erro ao determinar o tipo de transação com o TSS. Favor entrar em contato com o fornecedor do Software.
					xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0046+"]") 
		 		EndIF
		 	EndIf
		 	
		EndIf

	Next nX

	//-------------------------------------------------------------------
	// Se chegou até aqui Todo o Processamento foi OK
	lEXTPROC4	:= .T.
	
	//-------------------------------------------------------------------
	// Processamento realizado com sucesso	
	xExtMsgJob("[IDThread]["+cIDThread+"]["+STR0029+"]",EXT_MSGCONOUT)

	//-------------------------------------------------------------------
	// Libera os Objetos da Memória
	oXML 	:= FreeObj(oXML)
	oSocial	:= FreeObj(oSocial)

	//-------------------------------------------------------------------
	// Limpa os Alias Temporarios
	xExtCdbQuery(@adbQuery)	
		
Return(lEXTPROC4)

//---------------------------------------------------------------------------
/*/{Protheus.doc} EXTPROC5
	
	Busca retorno dos registros transmitidos ao TSS e alimentar protocolo.
	
	@param:	
	
	cIDThread - ID que identifica a Thread em Processamento
	aEXTSlice - Array contendo as Funcoes de Verificação a serem executadas por Thread
	nMaxSlice - Numero máximo de registros a serem processados por Thread	
	lMsgJob   - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	cSPEDUrl  - Conteúdo do parametro MV_SPEDURL

	@return: 
	
	lEXTPROC5 - .T. Processamento OK, caso contrário .F. (Problemas no Processamento)	
	
	@author Rodrigo dos Santos  
	@since 17/12/2013
	@version 1.0
/*/
//---------------------------------------------------------------------------    
Function EXTPROC5(cIDThread,aEXTSlice,nMaxSlice,lMsgJob,cSPEDUrl)
Return(EXTPROC4(@cIDThread,@aEXTSlice,"C",@nMaxSlice,@lMsgJob,@cSPEDUrl))

//-------------------------------------------------------------------
/*{Protheus.doc} GravaCU0

	Gravar informações na Tabela CU0

	@param:

	nOpc       - Opcoes para GravaCuo:
				 1-Inclusão de Registros;
				 2-Alteração de Registros;
				 3-Exclusão de Registros;
	aDados	   - Array com as informações a serem Gravacas	
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	lErrEstrut - Força uma Exclusão de Registros quando erro na estrutura.

	@return:
	
	NIL

	@author Felipe C. Seolin / Rodrigo dos Santos  
	@since 04/11/2013
	@version 1.0
*/ 
//-------------------------------------------------------------------   
Static Function GravaCU0(nOpc,aDados,lMsgJob,lErrEstrut)

	Local aDelete
	Local adbQuery		:= Array(0)

	Local cID     		:= ""
	Local cMsg			:= ""
	Local cAlias  		:= ""
	Local cQuery		:= ""
	Local cFRecNo
	Local cFDeleted
	Local cCU0Alias		:= xExtGetNAlias("CU0")
	Local cCU0Filial	:= xFilial("CU0")
	Local cCU0SQLName	:= RetSQLName("CU0")
	
	Local nI      		:= 0
	Local nRecno  		:= 0
	Local nDados		:= Len(aDados)
	Local nCU0Recno	
	Local nCU0CODSEQ 	:= GetSx3Cache("CU0_CODSEQ","X3_TAMANHO")
	Local cCU0CODSEQ	:= Replicate("0",nCU0CODSEQ)

	Local lAs400		:= (TcSrvType()=="AS/400")
	
	DEFAULT lMsgJob    	:= .F.
	DEFAULT lErrEstrut	:= .F.

	//-------------------------------------------------------------------
	// Resolver o Campo R_E_C_N_O_ quando AS/400 para a tabela TAFST1
	cFRecNo 			:= IF(lAs400,"RRN("+cCU0SQLName+")","R_E_C_N_O_")

	//-------------------------------------------------------------------
	// Resolver o Campo D_E_L_E_T_ quando AS/400
	cFDeleted			:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	Do Case
	
		Case (nOpc==1)
	
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Inclusão de registros 
				cMsg := "["+STR0013+"]"
				xExtMsgJob(cMsg)
			EndIf

			For nI := 1 TO nDados

				IF (lMsgJob)
					//-------------------------------------------------------------------
					// Incluindo Ocorrência###Tabela
					cMsg := "["+STR0014+"]["+aDados[nI][4]+"]["+STR0015+"]["+aDados[nI][1]+"]"
				EndIF                

				IF (lMsgJob)					
					xExtMsgJob(cMsg)
				EndIF

				If cAlias <> aDados[nI][1] .OR. nRecno <> aDados[nI][2] .Or. lErrEstrut
					cQuery := "SELECT CU0."+cFRecNo+" NRECNO"
					cQuery += "  FROM "+cCU0SQLName+" CU0"
					cQuery += " WHERE CU0."+cFDeleted+"<>'*'"
					cQuery += "   AND CU0.CU0_FILIAL='"+cCU0Filial+"'"
					cQuery += "   AND CU0.CU0_ALIAS='"+aDados[nI][1]+"'"
					cQuery += "   AND CU0.CU0_RECNO="+cEXT_NToS(aDados[nI][2])+""
					cQuery += " ORDER BY CU0.CU0_FILIAL,CU0.CU0_ALIAS,CU0.CU0_RECNO"
					IF xExtdbQuery(@adbQuery,@cQuery,@cCU0Alias,.F.)
						aDelete := {aDados[nI]}
						GravaCU0(3,@aDelete,@lMsgJob,@lErrEstrut)
					EndIf
					cID := GetSX8Num("CU0","CU0_ID")
					CU0->(ConfirmSX8())
					cCU0CODSEQ	:= Replicate("0",nCU0CODSEQ-1)+"1"
				Else
					cCU0CODSEQ := __Soma1(cCU0CODSEQ)
				EndIf

				If RecLock("CU0",.T.)
					CU0->CU0_FILIAL := cCU0Filial
					CU0->CU0_ID     := cID
					CU0->CU0_CODSEQ := cCU0CODSEQ
					CU0->CU0_DTOCOR := dDataBase
					CU0->CU0_ALIAS  := aDados[nI][1]
					CU0->CU0_RECNO  := aDados[nI][2]
					CU0->CU0_STATUS := aDados[nI][3]
					CU0->CU0_CODERR := aDados[nI][4]
					CU0->CU0_DCODER := aDados[nI][5]
					CU0->CU0_XML    := aDados[nI][6]
					CU0->CU0_PROC   := aDados[nI][7]
					CU0->(MSUnLock())
				EndIf
	
				cAlias := aDados[nI][1]
				nRecno := aDados[nI][2]
	
			Next nI
	
		Case (nOpc==2)

			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Alteração de registros 
				cMsg := "["+STR0016+"]"
				xExtMsgJob(cMsg)
			EndIf

			For nI := 1 TO nDados
				IF (lMsgJob)
					//-------------------------------------------------------------------
					// Alterando Ocorrência###"Tabela"
					cMsg := "["+STR0017+"]["+aDados[nI][4]+"]["+STR0015+"]["+aDados[nI][1]+"]"
				EndIF
				IF (lMsgJob)					
					xExtMsgJob(cMsg)
				EndIF	
				cQuery := "SELECT CU0."+cFRecNo+" NRECNO"
				cQuery += "  FROM "+cCU0SQLName+" CU0"
				cQuery += " WHERE CU0."+cFDeleted+"<>'*'"
				cQuery += "   AND CU0.CU0_FILIAL='"+cCU0Filial+"'"
				cQuery += "   AND CU0.CU0_ALIAS='"+aDados[nI][1]+"'"
				cQuery += "   AND CU0.CU0_RECNO="+cEXT_NToS(aDados[nI][2])+""
				cQuery += " ORDER BY CU0.CU0_FILIAL,CU0.CU0_ALIAS,CU0.CU0_RECNO"
				IF xExtdbQuery(@adbQuery,@cQuery,@cCU0Alias,.F.)
					nCU0Recno := (cCU0Alias)->NRECNO
					CU0->( dbGoTo(nCU0Recno))
					If RecLock("CU0",.F.)
						CU0->CU0_DTOCOR := dDataBase
						CU0->CU0_ALIAS  := aDados[nI][1]
						CU0->CU0_RECNO  := aDados[nI][2]
						CU0->CU0_STATUS := aDados[nI][3]
						CU0->CU0_CODERR := aDados[nI][4]
						CU0->CU0_DCODER := aDados[nI][5]
						CU0->CU0_XML    := aDados[nI][6]
						CU0->CU0_PROC   := aDados[nI][7]
						CU0->(MSUnLock())
					EndIf
				EndIF
			Next nI
	
		Case (nOpc==3)

			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Exclusão de registros
				cMsg := "["+STR0018+"]"
				xExtMsgJob(cMsg)
			EndIf

			For nI := 1 TO nDados
				IF (lMsgJob)
					//-------------------------------------------------------------------
					// Excluindo ocorrências###"Tabela"
					cMsg := "["+STR0019+"]["+STR0015+"]["+aDados[nI][1]+"][Recno]["+cEXT_NToS(aDados[nI][2])+"]"
				EndIF
				IF (lMsgJob)
					xExtMsgJob(cMsg)
				EndIF	
				cQuery := "SELECT CU0."+cFRecNo+" NRECNO"
				cQuery += "  FROM "+cCU0SQLName+" CU0"
				cQuery += " WHERE CU0."+cFDeleted+"<>'*'"
				cQuery += "   AND CU0.CU0_FILIAL='"+cCU0Filial+"'"
				cQuery += "   AND CU0.CU0_ALIAS='"+aDados[nI][1]+"'"
				cQuery += "   AND CU0.CU0_RECNO="+cEXT_NToS(aDados[nI][2])+""
				cQuery += " ORDER BY CU0.CU0_FILIAL,CU0.CU0_ALIAS,CU0.CU0_RECNO"
				IF xExtdbQuery(@adbQuery,@cQuery,@cCU0Alias,.F.)
					While (cCU0Alias)->(.NOT.(Eof()))
						nCU0Recno := (cCU0Alias)->NRECNO
						CU0->(dbGoTo(nCU0Recno))
						IF CU0->( RecLock("CU0",.F.) )
							CU0->(dbDelete())
							CU0->(MSUnLock())
						EndIf
						(cCU0Alias)->(dbSkip())
					End While	
				EndIF
			Next nI
	EndCase

	//-------------------------------------------------------------------
	// Limpa os Alias Temporarios
	xExtCdbQuery(@adbQuery)

Return(NIL)

//---------------------------------------------------------------------------
/*/{Protheus.doc} EXTConRg 

	Realiza consulta dos registros transmitidos.

	@param:	
	
	oSocial     - WS do tipo WSTSSWSSOCIAL
	cSPEDUrl	- Conteúdo do parâmetro MV_SPEDURL	
	_aXmls  	- Array com os dados do Xml (não se aplica a essa função)  
	_cLay		- Layout dos Arquivos 
	_cAliasTB	- Alias da Tabela	      
	_cAmbte		- Ambiente de Transmissão/Consulta        

	@return: NIL 

	@author Evandro dos Santos Oliveira / Rodrigo dos Santos  
	@since 19/11/2013
	@version 1.0
/*/
//---------------------------------------------------------------------------    
Static Function EXTConRg(oSocial,cSPEDUrl,_aXmls,_cLay,_cAliasTB,_cAmbte,lMsgJob)

	Local nY 		:= 1  
	Local lRet		:= .F.
	Local cStatus   := ""
	Local cIdEnt	:= ""
	Local cUserTk	:= ""
	
	DEFAULT _cLay  		:= ""
	DEFAULT _cAliasTB 	:= ""
	DEFAULT _cAmbte		:= ""
	DEFAULT _aXmls  	:= {}
	DEFAULT lMsgJob		:= .F. 
	
	cIdEnt  := RetIdEnti()
	cUserTk := "TOTVS" 

	oSocial:_Url 						:= cSPEDUrl
	oSocial:oWSENTCONSDADOS:cAMBIENTE	:= _cAmbte
	oSocial:oWSENTCONSDADOS:cID_ENT   	:= cIdEnt
	oSocial:oWSENTCONSDADOS:cUSERTOKEN  := cUserTk
   
	oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS := WsClassNew("TSSWSSOCIAL_ARRAYOFENTCONSDOC")
	IF (ValType(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC)=="A")
		aSize(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC,0)
	Else
		oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC := Array(0)
	EndIF	
	
	For nY := 1 To Len(_aXmls)
		IF (lMsgJob)
			//-------------------------------------------------------------------
			// Layout###Iniciando Consulta
			xExtMsgJob("["+STR0047+"]["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]") 
    	EndIF
    	aAdd(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC,WsClassNew("TSSWSSOCIAL_ENTCONSDOC"))
		oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC[nY]:CCODIGO	:= _cLay
		oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC[nY]:CID		:= _aXmls[nY][2] 
	Next nY   
	
	lRet := oSocial:consultarDocumentos() 
	lRet := (ValType(lRet)=="L")
	If (lRet)
		For nY := 1 To Len(_aXmls)
			(_cAliasTB)->(dbGoTo(_aXmls[nY][3]))
			IF (_cAliasTB)->(RecLock((_cAliasTB),.F.))
				If oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:lSucesso 
					
					//-------------------------------------------------------------------
					// |Status de Retorno dos Documentos	 
					// |
					// |1 - Documento recebido
					// |2 - Documento aguardando transmissão
					// |3 - Documento transmitido aguardando retorno
					// |4 - Documento com erro de schema
					// |5 - Documento rejeitado
					// |6 - Documento autorizado 					
					
					cStatus :=  oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:cStatus 
					
					Do Case
					
						Case cStatus == "1"
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento recebido
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0048+"]")
							EndIF
							//-------------------------------------------------------------------
							// ******** Estou gravando o Status 4 por que esse é um método para testes e retorna sempre 1 ******
							(_cAliasTB)->&(_cAliasTB+"_STATUS") := '4' 
						Case cStatus == "2"  
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento aguardando
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0049+"]")	
							EndIF
						Case cStatus == "3"  
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento aguardando retorno
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0050+"]")		   		
							EndIF
						Case cStatus == "4"
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento com erro de schema
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0051+"]")
							EndIF
							(_cAliasTB)->&(_cAliasTB+"_STATUS") := '3'	
						Case cStatus == "5" 
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento rejeitado
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0052+"]")
							EndIF
							(_cAliasTB)->&(_cAliasTB+"_STATUS") := '3'
						Case cStatus == "6"
							IF (lMsgJob)
								//-------------------------------------------------------------------
								// Layout###Documento autorizado
								xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0053+"]")
							EndIF
							(_cAliasTB)->&(_cAliasTB+"_STATUS") := '4'
					EndCase
						
				Else
					IF (lMsgJob)
						//-------------------------------------------------------------------
						// Layout###falha na Consulta
						xExtMsgJob("["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]["+STR0054+"]")
					EndIF
				EndIf 
				(_cAliasTB)->(MSUnLock())
			EndIF	
		Next nY
	Else
		IF (lMsgJob)
			//-------------------------------------------------------------------
			// Layout###falha no envio do pacote
			xExtMsgJob("["+STR0066+"]["+_cLay+"]["+STR0055+"]")
		EndIF	
	EndIf
	
Return(lRet)

//---------------------------------------------------------------------------
/*/{Protheus.doc} EXTEvXml 
	
	Realiza a Transmissão dos documentos.

	@param:	
	
	oSocial     - WS do tipo WSTSSWSSOCIAL
	cSPEDUrl	- Conteúdo do parâmetro MV_SPEDURL	
	_aXmls  	- Array com os dados do Xml  
	_cLay		- Layout dos Arquivos 
	_cAliasTB	- Alias da Tabela	      
	_cAmbte		- Ambiente de Transmissão/Consulta        

	@return: NIL 

	@author Evandro dos Santos Oliveira / Rodrigo dos Santos  
	@since 07/11/2013
	@version 1.0
/*/
//---------------------------------------------------------------------------   
Static Function EXTEvXml(oSocial,cSPEDUrl,_aXmls,_cLay,_cAliasTB,_cAmbte,lMsgJob)

	Local nY 		:= 1
	Local lRet		:= .F.
	
	DEFAULT _cLay  		:= ""
	DEFAULT _cAliasTB 	:= ""
	DEFAULT _cAmbte		:= ""
	DEFAULT _aXmls  	:= {}
	DEFAULT lMsgJob		:= .F. 
	
	cIdEnt  := EXTRIdEnt()     
	cUserTk := "TOTVS" 

	If EXTConRdy(cSPEDUrl)

	 	oSocial:_Url 							:= cSPEDUrl
		oSocial:oWSENTENVDADOS:cUSERTOKEN 		:= cUserTk
		oSocial:oWSENTENVDADOS:cID_ENT    		:= cIdEnt
		oSocial:oWSENTENVDADOS:cAMBIENTE   		:= _cAmbte    
		
		oSocial:oWSENTENVDADOS:oWSENTENVDOCS 	:= WsClassNew("TSSWSSOCIAL_ARRAYOFENTENVDOC")   
		IF (ValType(oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC)=="A")
			aSize(oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC,0)
		Else
			oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC 	:= Array(0)
		EndIF	
	
		For nY := 1 To Len(_aXmls)
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Layout###Iniciando Transmissao
				xExtMsgJob("["+STR0056+"]["+STR0066+"]["+_cLay+"][ID]["+_aXmls[nY][2]+"]") 
	    	EndIF
	    	aAdd(oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC,WsClassNew("TSSWSSOCIAL_ENTENVDOC"))
			oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC[nY]:CCODIGO	:= _cLay
			oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC[nY]:CID		:= _aXmls[nY][2]
			oSocial:oWSENTENVDADOS:oWSENTENVDOCS:OWSENTENVDOC[nY]:CXML		:= Encode64(_aXmls[nY][1])    
		Next nY   
	
		lRet := oSocial:EnviarDocumentos()
		lRet := (ValType(lRet)=="L")
		If (lRet)    
			For nY := 1 To Len(_aXmls)
				(_cAliasTB)->(dbGoTo(_aXmls[nY][3]))
				IF (_cAliasTB)->(RecLock((_cAliasTB),.F.))
					If oSocial:oWSENVIARDOCUMENTOSRESULT:oWSSAIDAENVDOCS:oWSSAIDAENVDOC[nY]:lSucesso
						IF (lMsgJob)
							//-------------------------------------------------------------------
							// Layout###enviado com Sucesso
							xExtMsgJob("["+STR0066+"]["+_cLay+"[ID]["+_aXmls[nY][2]+"]["+STR0057+"]")
						EndIF
						(_cAliasTB)->&(_cAliasTB+"_STATUS") := '2' 	 	
					Else
						IF (lMsgJob)
							//-------------------------------------------------------------------
							// Layout###falha no envio
							xExtMsgJob("["+STR0066+"]["+_cLay+"[ID]["+_aXmls[nY][2]+"]["+STR0058+"]")
						EndIF
						(_cAliasTB)->&(_cAliasTB+"_STATUS") := '3'
					EndIf 
					(_cAliasTB)->(MSUnLock())
				EndIF
			Next nY
		Else
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Layout###falha no envio do pacote
				xExtMsgJob("["+STR0066+"]["+_cLay+"]["+STR0055+"]")
			EndIF
		EndIf  
			 
	EndIf
   	 	
Return (lRet)  

//-------------------------------------------------------------------
/*/{Protheus.doc} EXTConn

	Abre as Tabelas de integração do EXT

	@param:	
	
	nOpc		- Opção de Conexão:
					1 - Abre;
					2 - Fecha.
	nInteg		- Tipo de Integração
	
	aEXTConn   - Parâmetros para conexão do SGBD
	aTABDados  - Tabelas que serão abertas
	aTabConf   - Informações da estrutuda das tabelas do EXT
	aErros     - Erros durante a tentativa de abertura das Tabelas
	aPar       - Parâmetros referentes às Perguntas do Processamento
	lJob       - Identifica quando o Processo é em JOB. Quando MT lJOB sempre .T.
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console

	@return: 
	
	lEXTConn - .T. Conexão OK, caso contrário .F. (Problemas na Conexão)

	@author Demetrio Fontes De Los Rios
	@since 30/08/2013
	@version 1.0
/*/
//-------------------------------------------------------------------                
Function EXTConn(nOpc,nInteg,aEXTConn,aTABDados,aTabConf,aErros,aPar,lJob,lMsgJob,aTopInfo)
                                    
	Local aIndST		:= Array(0)
	Local aEstruST		:= Array(0)

	//-------------------------------------------------------------------
	// Parametro MV_EXTTDB - EXT TOP DATABASE DO ERP
	Local cMvEXTTDB		:= aEXTConn[1] 	
	
	//-------------------------------------------------------------------
	// Parametro MV_EXTTALI- EXT TOP ALIAS DO ERP
	Local cMvEXTTALI	:= aEXTConn[2]	

	Local lEXTConn 		:= .F.                        
	Local lConn1		:= .F.
	Local lConn2		:= .F.

	Local nCont	   		:= 0
	Local nTabDados		:= Len(aTABDados)
	
	//-------------------------------------------------------------------
	//Busca Estrutura/Configuracoes das tabelas
	DEFAULT aTabConf 	:= xExtGetStru(aTABDados[01][01])
	
	DEFAULT aErros		:= Array(0)
	DEFAULT aPar		:= EXTIntegPrm()
	DEFAULT lJob		:= .F.
	DEFAULT lMsgJob		:= .F.   
	
	aEstruST	:= aTabConf[01]
	aIndST		:= aTabConf[02]  
	 
	//-------------------------------------------------------------------
	// Abrir tabelas, criar conexoes.
	If nOpc==1                         
		//-----------------------------------------------------------------------
		// Msg Server
		IF (lMsgJob)
			//-------------------------------------------------------------------
			// Estabelecendo Conexão
			xExtMsgJob("["+STR0059+"]")  
		EndIF	
		aTopInfo		:= Array(nTabDados)
		//-----------------------------------------------------------------------
		// Base Local    
		If (nTabDados>1)  
			aTopInfo[2] := FWGetTopInfo()
			lConn2 		:= xExtCriaTB(@aTopInfo[2],@aTABDados[2][1],@aTABDados[2][2],"TOPCONN",@aEstruST,@aIndST)        
		EndIf  
		//-----------------------------------------------------------------------
		// Base ERP              
		If lConn2.AND.(nInteg<=1).AND.(!Empty(cMvEXTTDB) .Or.!Empty(aPar[2]));	
								 .AND.(!Empty(cMvEXTTALI).Or.!Empty(aPar[3]))
			aTopInfo[1] := FWGetTopInfo()
			//-------------------------------------------------------------------
			// Se o usuário preencher os campos da tela, ignoro os parâmetros MV_EXTTDB e MV_EXTTALI.					   	
			aTopInfo[1][4] := IF(aPar[2]=="",cMvEXTTDB ,aPar[2])
			aTopInfo[1][5] := IF(aPar[3]=="",cMvEXTTALI,aPar[3])
			lConn1		   := xExtCriaTB(@aTopInfo[1],@aTABDados[1][1],@aTABDados[1][2],"TOPCONN",@aEstruST,@aIndST)
		EndIf  
		//-----------------------------------------------------------------------
		// Msg Server          
		If lConn2 .AND. Iif((nInteg<=1),lConn1,.T.)
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// Conexão Estabelecida
				xExtMsgJob("["+STR0060+"]")
			EndIF	  
			lEXTConn := .T. 
		Else  
			//-------------------------------------------------------------------
			// "***ERRO***-Conexão não Estabelecida..."###"Verifique os parâmetros MV_EXTTDB e MV_EXTTALI"
			aAdd(aErros,{'',0,'1','','',STR0061+CRLF+STR0062,''})
			IF (lMsgJob)
				//-------------------------------------------------------------------
				// "***ERRO***"###Conexão não Estabelecida
				xExtMsgJob("["+STR0065+"]["+STR0063+"]")
			EndIF	
		EndIf       

	//-------------------------------------------------------------------
	// Fechar tabelas
	ElseIf nOpc==2
		IF (lMsgJob)
			//-------------------------------------------------------------------
			// Encerrando Conexão
			xExtMsgJob("["+STR0063+"]")
		EndIF	
		For nCont:=1 to nTabDados
			If (Select(aTabDados[nCont][2])>0) 
				(aTabDados[nCont][2])->(dbCloseArea())	
			EndIf 
		Next nCont
		lEXTConn := .T.
		IF (lMsgJob)
			//-------------------------------------------------------------------
			// Conexão encerrada
			xExtMsgJob("["+STR0064+"]")
		EndIF	 
	EndIf
	
Return(lEXTConn)

//-------------------------------------------------------------------
/*/{Protheus.doc} EXTIntegPrm

	Retorna Array com os valores das Perguntas do Grupo EXTINTEG

	@param:	lShow

	@return: aPar    - Parametros de Integracao onde:
			 aPar[1] : Indicador do Job que sera realizado (0...5)
			 aPar[2] : Indica o Database (Ex.:"MSSQL")
			 aPar[3] : Indica o TOP ALIAS (Ex.: "EXTERP")
			 aPar[4] : Empresa (Ex.: "01")
			 aPar[5] : Filial  (Ex.: "01")

	@author Rodrigo dos Santos  
	@since 27/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------                
Function EXTIntegPrm(lShow)
	Local aPar := Array(EXT_APARELEM)
	DEFAULT lShow := .F.
	Pergunte("EXTINTEG",lShow)
	aPar[EXT_APAROPC]	:= MV_PAR01
	aPar[EXT_APARDBMS]	:= AllTrim(MV_PAR02)
	aPar[EXT_APARALIAS]	:= AllTrim(MV_PAR03)
	aPar[EXT_APAREMP]	:= FWGrpCompany()
	aPar[EXT_APARFIL]	:= FWCodFil()
Return(aPar)

//-------------------------------------------------------------------
/*/{Protheus.doc} IsInEXTBark

	Retorna Array com os valores das Perguntas do Grupo EXTINTEG

	@param:	
	
	lForceError - Se forçara uma Exception
	lShow       - Se mostra erro no Client

	@return: .T. se estiver sendo executado em EXTBARK. Caso contrario .F.

	@author Rodrigo dos Santos  
	@since 27/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------                
Function IsInEXTBark(lForceError,lShow)
	Local cMsg
	Local cProcName
	Local cProcLine
	IF .NOT.(IsInCallStack("xExtBark"))
		cProcName := ProcName(1)
		cProcLine := cEXT_NToS(ProcLine(1))
		//-------------------------------------------------------------------
		// "Chamada de Procedimento inválido. "
		// "Este Processo deve ser executado via xExtBark"
		cMsg := "["+cProcName+"]["+cProcLine+"]["+STR0071+STR0072+"]"
		DEFAULT lForceError := .T.
		IF (lForceError)
			UserException(cMsg)
		Else
			DEFAULT lShow := .T.
			xExtMsgJob(cMsg,IF(IsBlind(),EXT_MSGCONOUT,IF(lShow,EXT_MSGALERT,EXT_MSGCONOUT)))
			Return(.F.)
		EndIF
	EndIF
Return(.T.)