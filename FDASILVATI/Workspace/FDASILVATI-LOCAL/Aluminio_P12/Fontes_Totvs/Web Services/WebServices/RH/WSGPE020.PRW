#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "WSGPE020.CH"

#DEFINE PAGE_LENGTH 10

#DEFINE OPERATION_INSERT		1
#DEFINE OPERATION_UPDATE		2
#DEFINE OPERATION_APPROVE	3
#DEFINE OPERATION_REPROVE	4
#DEFINE OPERATION_DELETE		5

/******************************************************************************
                          WsClient_WsRHRequest.prx
******************************************************************************/


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WSGPE020 ³ Autor ³ Rogerio Ribeiro da Cruz        ³ Data ³ 01/12/2009   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Web Service responsavel pelas Solicitacoes                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RH/Portais                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador     ³ Data       ³ FNC            ³ Motivo da Alteracao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Rogerio Ribeiro ³ 01/12/2009 ³                |                                  ³±±
±±³ Tatiane Matias  ³ 20/12/2010 ³00000023758/2010|Solicitação de novas contratações/³±±
±±³                 ³            ³                |substituições: Habilitado o       ³±±
±±³                 ³            ³                |workflow; gravação do departamen- ³±±
±±³                 ³            ³                |to e posto; junção dos fontes para³±±
±±³                 ³            ³                |solicitação de novos postos/aumen-³±±
±±³                 ³            ³                |to de quadro e novas contratações/³±±
±±³                 ³            ³                |substituições, com isso a página  ³±±
±±³                 ³            ³                |PWSA152 não será mais chamada.    ³±±
±±³ Marcelo Faria   ³ 19/06/2012 ³REQ126/001      |Atualizacao do metodo GetRequest  ³±±
±±³                 ³            ³P11.7           |para buscar somente requisicoes   ³±±
±±³                 ³            ³                |da matricula selecionada.		    ³±±
±±³Emerson Campos   ³ 11/09/2012 ³Req168-01       |Atulizando o método GetRequest p/ ³±±
±±³                 ³            ³P11.7           |inserir dados de candidato externo³±±
±±³                 ³            ³                |através das novas funções         ³±±
±±³                 ³            ³                |fGetMyReqExt() e                  ³±±
±±³                 ³            ³                |AddInscrSelectionProcExt()	     ³±±
±±³ Allyson M       ³ 28/05/2013 ³THH070          |-Ajuste na gravacao da filial da  ³±±
±±³                 ³            ³                |tabela RH4, p/ validar o modo de  ³±±
±±³                 ³            ³                |acesso de acordo com a filial do  ³±±
±±³                 ³            ³                |funcionario logado.               ³±±
±±³                 ³            ³                |-Ajuste na query das solicitacoes ³±±
±±³                 ³            ³                |p/ filtrar os registros deletados.³±±
±±³ Allyson M       ³ 29/05/2013 ³THH279          |Ajusta na busca do superior do    ³±±
±±³                 ³            ³                |funcionario p/ aprovacao da justi-³±±
±±³                 ³            ³                |ficativa de horario               ³±±
±±³ Allyson M       ³ 13/06/2013 ³THH099          |Ajuste no metodo GetRequestHistory³±±
±±³                 ³            ³                |p/ tratar a busca do historico de ³±±
±±³                 ³            ³                |acordo com a filial do funcionario³±±
±±³ Allyson M       ³ 28/06/2013 ³THNICO | THMXBY |-Ajuste na chamada do workflow, p/³±±
±±³                 ³            ³                |passar a filial do funcionario p/ ³±±
±±³                 ³            ³                |busca correta dos dados da solici-³±±
±±³                 ³            ³                |acao;							    ³±±
±±³                 ³            ³                |-Ajuste em fPutHistory() p/ gravar³±±
±±³                 ³            ³                |corretamente os dados do funciona-³±±
±±³                 ³            ³                |rio que efetuou a acao na solici- ³±±
±±³                 ³            ³                |tacao.    						    ³±±
±±³                 ³            ³                |-Ajuste em fGetAllReq() p/ somente³±±
±±³                 ³            ³                |exibir as solicitacoes da equipe  ³±±
±±³                 ³            ³                |se for o responsavel pelo departa-³±±
±±³                 ³            ³                |mento ou do nivel hierarquico.    ³±±
±±³                 ³            ³                |-Ajuste em GetRequestHistory() p/ ³±±
±±³                 ³            ³                |efetuar o filtro somente pelo co- ³±±
±±³                 ³            ³                |digo da solicitacao pois o nro. e'³±±
±±³                 ³            ³                |sequencial e independe da filial. ³±±
±±³ Allyson M       ³ 01/07/2013 ³THNLL4          |Ajuste em GetDescription() p/     ³±±
±±³                 ³            ³                |tratar modo de acesso na busca da ³±±
±±³                 ³            ³                |descricao                         ³±±
±±³ Allyson M       ³ 05/07/2013 ³THMXBY          |Ajuste em fGetAllReq() p/ trazer  ³±±
±±³                 ³            ³                |as aprovacoes pendentens de todos ³±±
±±³                 ³            ³                |os departaments de que o funciona-³±±
±±³                 ³            ³                |rio e' responsavel.				 ³±±
±±³ Allyson M       ³ 30/07/2013 ³THOMM9          |Ajusta na busca do superior do    ³±±
±±³                 ³            ³                |funcionario p/ aprovacao da acao  ³±±
±±³                 ³            ³                |salarial e da transferencia       ³±±
±±³ Fabio G.        ³ 23/08/2013 ³THRQDE          |Ajuste de correcao da query       ³±±
±±³ Marcelo Faria   ³ 26/08/2013 ³M_RH001 GSP     |Metodo para solicitacao de        ³±±
±±³                 ³            ³                |alteracao de jornada para o proj. ³±±
±±³                 ³            ³                |gestao publica - Min. Publico     ³±±
±±³ Fabio G.        ³ 22/11/2013 ³THZIBI          |Ajuste verificar Nivel de Aprova- ³±±
±±³                 ³            ³                |cao de acordo com valor informado ³±±
±±³                 ³            ³                |no campo AI8_APRVLV.              ³±±
±±³ Fabio G.        ³ 25/11/2013 ³THZIFG          |Ajuste da Variavel AI8_APRVLV.    ³±±
±±³ Fabio G.        ³ 26/02/2014 ³THZIBI          |Ajuste na funcao fGetAllReq() p/  ³±±
±±³                 ³            ³                |trazer aprovacoes pendentes para o³±±
±±³                 ³            ³                | funcionario responsavel feita por³±±
±±³                 ³            ³                | Regra de Estrut. de Departamento.³±±
±±³ Allyson M       ³ 06/03/2014 ³TIIYWP          |Ajuste em fGetAllReq() p/ trazer  ³±±
±±³                 ³            ³                |as aprovacoes pendentes de todos  ³±±
±±³                 ³            ³                |os departamentos de que o funcio- ³±±
±±³                 ³            ³                |nario e' responsavel (estrutura 	 ³±±
±±³                 ³            ³                |por departamento)			 	 ³±±
±±³ Allyson M       ³ 10/03/2014 ³TIKSEU          |Ajuste em fBuildRequest() p/      ³±±
±±³                 ³            ³                |gravar o nome do usuario em que a ³±±
±±³                 ³            ³                |solicitacao esta pendente.		 ³±±
±±³ Allyson M       ³ 11/03/2014 ³TILA22          |Ajuste em fGetAllReq() na logica  ³±±
±±³                 ³            ³                |de busca das solicitacoes.  		 ³±±
±±³ Allyson M       ³ 25/03/2014 ³TPBAFB          |Ajuste na inclusao de uma solici- ³±±
±±³                 ³            ³                |tacao de desligamento/treinamento.³±±
±±³ Gustavo M       ³ 19/05/2014 ³TPKL15          |Ajuste na busca do centro de custo³±±
±±³                 ³            ³                |na transferencia.				 ³±±
±±³ Fabio G.        ³ 18/07/2014 ³TQAHWD          |Ajuste na funcao fGetAllReq() p/  ³±±
±±³                 ³            ³                |ajustar query trazendo o filtro   ³±±
±±³                 ³            ³                |corrigido.						 ³±±
±±³ Renan Borges    ³ 18/11/2014 ³TQPLBM          |Criada função para posicionar no  ³±±
±±³                 ³            ³                |menu correto sempre que for reali-³±±
±±³                 ³            ³                |zar uma aprovação.  				 ³±±
±±³ Marcelo Faria   ³ 16/05/2014 ³M_RH001         |Atualizacao da funcao             ³±±
±±³                 ³            ³                |fAddVDFBalanceVacRequest.         ³±±
±±³ Joao Balbino    ³ 29/10/2015 ³TTS055          |Alterada o metodo GetDescription  ³±±
±±³                 ³            ³                |para validar se o motivo é um pré ³±±
±±³                 ³            ³                |abono   							 ³±±
±±³ Matheus M.      ³ 30/10/2015 TTHOGX           |Criação das funções responsáveis  ³±±
±±³                 ³            ³                |pela alteração cadastral eSocial. ³±±
±±³ Caio C. F.      ³ 23/12/2015 TUBQFY           |Ajuste na função fGetAllReq() para³±±
±±³                 ³            ³                |não visualizar as solicitações de ³±±
±±³                 ³            ³                |outras equipes.                   ³±±
±±³ Matheus M.      ³ 28/12/2015 TTSIHO		      |Realizar acompanhamento quando    ³±±
±±³                 ³            ³                |houver páginação.		         ³±±
±±³ Matheus M.      ³ 28/12/2015 TTRLIN		      |Resetar variável utilizada para a ³±±
±±³                 ³            ³                |páginação.			             ³±±
±±³ Joao Balbino    ³ 18/05/2016 TVCXH2		      |Tratamento para o campo QB_KEYINI ³±±
±±³Flavio C.        ³28/06/16    ³TVHF14	      |Marcação de Ponto via Portal	     ³±±
±±³ Joao Balbino    ³ 25/07/2016 TVQORL		      |Tratamento para o posicionamento  ³±±
±±³                 ³            ³                |correto na utilização do xFilial.       ³±±
±±³ Joao Balbino    ³ 12/09/2016 TWANLL		      |Tratamento para não alterar a cha-³±±
±±³                 ³            ³                |ve de busca na SQB.                     ³±±
±±³Renan Borges     ³21/11/2016  ³TVCQB0          ³Ajuste ao utilizar Visão por      ³±±
±±³                 ³            ³                ³ Departamento e realizar a soli-  ³±±
±±³                 ³            ³                ³tação para um membro da equipe,   ³±±
±±³                 ³            ³                ³seja carregado o aprovador cor-   ³±± 
±±³                 ³            ³                ³retamente, quando o responsável   ³±± 
±±³                 ³            ³                ³pelo departamento estiver em um   ³±± 
±±³                 ³            ³                ³departamento diferente ao do so-  ³±± 
±±³                 ³            ³                ³licitante. Conceito utilizado     ³±± 
±±³                 ³            ³                ³também para aumento de quadro e   ³±± 
±±³                 ³            ³                ³novas contratações.               ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
WSSTRUCT TRequest
	WSDATA Branch						As String				OPTIONAL	//Filial 
	WSDATA Code	 					As String				OPTIONAL	//Codigo da Solicitacao
	WSDATA Registration				As String							//Codigo da matricula            
	WSDATA RequestDate 				As Date				    OPTIONAL	//Data da requisicao
	WSDATA ResponseDate				As Date				    OPTIONAL	//Data do atendimento
	WSDATA Status    				    As TRequestStatus		OPTIONAL	//Status da solicitacao	- 1=Solicitada;2=Atendida pelo RH;3=Reprovada;4=Aguardando Efetivacao do RH
	WSDATA RequestType				As TRequestType	 	OPTIONAL 	//Tipo da Solicitacao: 1=Documentos;2=Alt.Cadastral;3=Postos;4=Transferencia;5=Admissao;6=Demissao;7=Acao Salarial
	WSDATA StarterLevel				As Integer			    OPTIONAL	//Nivel Inicial de Aprovacao
	WSDATA StarterBranch				As String				OPTIONAL	//Filial do Solicitante
	WSDATA StarterRegistration		As String				OPTIONAL	//Matricula do Solicitante
	WSDATA StarterKey				    As String				OPTIONAL	//Chave de busca do solicitante
	WSDATA ApproverLevel				As Integer			    OPTIONAL	//Nivel de aprovacao atual
	WSDATA ApproverBranch			    As String				OPTIONAL	//Filial do Aprovador
	WSDATA ApproverRegistration		As String				OPTIONAL	//Matricula do Aprovador
	WSDATA ApproverName	   			As String				OPTIONAL	//Nome do Aprovador
	WSDATA Vision						As String				OPTIONAL	//Visao para aprovacao
	WSDATA Source						As String				OPTIONAL	//Origem - Se passou pelo RH ou não
	WSDATA WFID		        		As String				OPTIONAL	//Processo do workflow
	WSDATA Observation				As String							//Observacao	
	WSDATA Items						As Array Of TRequestItem	OPTIONAL //Items
	WSDATA ParticipantRH        	    As String				OPTIONAL
    WSDATA WFAprov                    As String              OPTIONAL  //Gestao Publica - Workflow de aprovacao
    WSDATA WFStage                    As String              OPTIONAL  //Gestao Publica - Etapa Atual do Workflow de aprovacao
ENDWSSTRUCT

WSSTRUCT TRequestItem
	WSDATA Branch						As String	OPTIONAL
	WSDATA RequestCode				As String
	WSDATA Sequence					As Integer
	WSDATA FieldName				    As String
	WSDATA FieldDescription			As String	OPTIONAL	
	WSDATA PreviousValue				As String	OPTIONAL	
	WSDATA NewValue					As String
ENDWSSTRUCT

WSSTRUCT TPostRequest
	WSDATA Branch						As String	OPTIONAL	//Filial
	WSDATA Code		    			As String	OPTIONAL	//Codigo da Solicitacao de Posto
	WSDATA DepartmentCode			    As String				//Codigo do Departamento
	WSDATA CostCenterCode			    As String	OPTIONAL	//Codigo do Centro de Custo
	WSDATA RoleCode					As String	OPTIONAL	//Codigo da Funcao
	WSDATA PositionCode				As String	OPTIONAL	//Codigo do Cargo
	WSDATA ProcessCode				As String	OPTIONAL	//Codigo do Processo da Folha
	WSDATA Salary						As Float	OPTIONAL	//Salario
	WSDATA PostType					As String				//Tipo de posto: 1=Individual;2=Generico
	WSDATA ContractType				As String	OPTIONAL	//Tipo de contrato: 1=Indeterminado;2=Determinado
	WSDATA Quantity					As Integer			    //Quantidade de vagas do posto
	WSDATA JustificationCode		    As String				//Codigo da Justificativa
	WSDATA RequestType				As String	OPTIONAL	//Tipo da Solicitacao: 1=Criacao;2=Aumento
	WSDATA PostCode					As String	OPTIONAL	//Codigo do posto para solicitacao de aumento
	WSDATA NewContract				As String	OPTIONAL	//Gera Nova Contratação: 1=Sim;2=Nao
ENDWSSTRUCT

WSSTRUCT TSalaryChange
	WSDATA Branch					    As String				//Filial
	WSDATA Registration				As String				//Codigo da matricula            
	WSDATA Name     		  		    As String				//Nome do funcionario
	WSDATA ChangeType				    As String				//Tipo da alteração
	WSDATA NewRoleCode				As String	OPTIONAL	//Nova Função
	WSDATA NewPositionCode			As String	OPTIONAL	//Novo Cargo:
	WSDATA Percentage				    As Float	OPTIONAL	//Percentual de Aumento:
	WSDATA NewSalary				    As Float				//Novo Salário:
	WSDATA Category					As String	OPTIONAL	//Categoria:
ENDWSSTRUCT

WSSTRUCT TTermination
	WSDATA Type						As String				//Tipo de desligamento
	WSDATA NewHire					    As String				//Gera Nova Contratação: 1=Sim;2=Nao
ENDWSSTRUCT

WSSTRUCT TNewContract
	WSDATA DepartmentCode			    As String				//Codigo do Departamento
	WSDATA Post		 				As String				//Codigo do posto
	WSDATA Type						As String				//Tipo: 1=Nova contracao;2=Substituicao
	WSDATA ReplacedBranch			    As String				//Filial do funcionario substituido
	WSDATA ReplacedRegistration		As String				//Matricula do funcionario substituido
ENDWSSTRUCT

WSSTRUCT TTransfer
	WSDATA Company					    As String				//Empresa
	WSDATA Branch			   		    As String				//Filial
	WSDATA Registration				As String				//Codigo da matricula            
	WSDATA Name     		  		    As String				//Nome do funcionario
	WSDATA CostCenter				    As String				//Centro de Custo
	WSDATA Department				    As String				//Departamento
	WSDATA Process					    As String				//Processo
	WSDATA Post						As String				//Posto
ENDWSSTRUCT

WSSTRUCT TFieldsExibition
	WSDATA Pis							As String	     		//Data inicial da ocorrencia
	WSDATA Cpf	     		   			As String		      	//Data final da ocorrencia
	WSDATA NomMae						As String				//Hora de inicio
	WSDATA NomPai				    	As String				//Hora de termino
	WSDATA NomComp					As String				//Motivo
ENDWSSTRUCT

/*************************
 - ESTRUTURA DE GRAVAÇÃO
 - ALTERAÇÃO ESOCIAL 2.1
*************************/

WSSTRUCT TFieldsInput
	
	
	// -------------------------------
	
	// - ABA ENDEREÇO
	
	// -------------------------------
	WSDATA paisExt 			AS String OPTIONAL
	WSDATA tipoLogradouro	AS String OPTIONAL
	WSDATA descLogradouro	AS String OPTIONAL
	WSDATA logrDesc			AS String OPTIONAL
	WSDATA numLogradouro		AS String OPTIONAL
	WSDATA cep					AS String OPTIONAL 
	WSDATA codMun				AS String OPTIONAL

	// -------------------------------
	
	// - ABA CADASTRAIS
	
	// -------------------------------
	WSDATA nacionalidade		AS String OPTIONAL
	WSDATA codMunCad			AS String OPTIONAL
	WSDATA email				AS String OPTIONAL
	WSDATA emailAlt			AS String OPTIONAL
	WSDATA portDef			AS String OPTIONAL
	WSDATA obsDef				AS String OPTIONAL
	WSDATA estCiv				AS String OPTIONAL
	WSDATA grauInst			AS String OPTIONAL
	WSDATA paisOrigem			AS String OPTIONAL
	WSDATA recAposen			AS String OPTIONAL
	WSDATA numProcMenor		AS String OPTIONAL
	WSDATA dddFone			AS String OPTIONAL
	WSDATA telefone			AS String OPTIONAL
	WSDATA dddCel				AS String OPTIONAL 
	WSDATA celular			AS String OPTIONAL

	// -------------------------------
	
	// - ABA DOCUMENTOS
	
	// -------------------------------

	WSDATA habilit 			AS String OPTIONAL 
	WSDATA cnhOrg				AS String OPTIONAL
	WSDATA categoriaCnh		AS String OPTIONAL
	WSDATA dtEmCnh			AS Date   OPTIONAL
	WSDATA dtVcCnh			AS Date   OPTIONAL
	WSDATA ufCnh				AS String OPTIONAL
	
	WSDATA codigoInsc			AS String OPTIONAL
	WSDATA oCEmis				AS String OPTIONAL		
	WSDATA oCDtExp			AS Date   OPTIONAL
	WSDATA oCDtVal			AS Date   OPTIONAL

	WSDATA numCp				AS String OPTIONAL
	WSDATA serCp 				AS String OPTIONAL
	WSDATA ufCp				AS String OPTIONAL

	WSDATA numRic				AS String OPTIONAL
	WSDATA emisRic 			AS String OPTIONAL
	WSDATA ufRic				AS String OPTIONAL
	WSDATA cdMuRic			AS String OPTIONAL
	WSDATA dExPric			AS Date   OPTIONAL

	// -------------------------------
	
	// - ABA ESTRANGEIRO
	
	// -------------------------------

	WSDATA rne					AS String OPTIONAL
 	WSDATA rneOrg				AS String OPTIONAL
	WSDATA rneDexp			AS Date   OPTIONAL
	WSDATA casadBr			AS String OPTIONAL
	WSDATA filhoBr			AS String OPTIONAL
	WSDATA DatCheg			AS Date   OPTIONAL
	WSDATA claseEst			AS String OPTIONAL
	
	// -------------------------------
	
	// - ABA DEPENDENTES
	// - FUTURA IMPLEMENTAÇÃO.
	
	// -------------------------------
	
	WSDATA nome				AS String OPTIONAL
	WSDATA dtNasc				AS Date   OPTIONAL
	WSDATA sexo				AS String OPTIONAL
	WSDATA grauPar			AS String OPTIONAL
	WSDATA tpDep				AS String OPTIONAL
	WSDATA tipSf				AS String OPTIONAL
	WSDATA tipIr				AS String OPTIONAL
	WSDATA locNasc			AS String OPTIONAL
	WSDATA cartori			AS String OPTIONAL
	WSDATA nRegCar			AS String OPTIONAL
	WSDATA numLivr			AS String OPTIONAL
	WSDATA numFolh			AS String OPTIONAL
	WSDATA dtEntra			AS Date   OPTIONAL
	WSDATA dtBaixa			AS Date   OPTIONAL
	WSDATA nuMat				AS String OPTIONAL
	WSDATA cic					AS String OPTIONAL
	
ENDWSSTRUCT

WSSTRUCT TScheduleJustification
	WSDATA InitialDate				As Date	     			//Data inicial da ocorrencia
	WSDATA FinalDate				    As Date		      		//Data final da ocorrencia
	WSDATA InitialTime				As Float				//Hora de inicio
	WSDATA FinalTime				    As Float				//Hora de termino
	WSDATA Reason					    As String				//Motivo
ENDWSSTRUCT

WSSTRUCT TFieldsESoc
	WSDATA InitialDate				As Date	     			//Data inicial da ocorrencia
	WSDATA FinalDate				    As Date		      		//Data final da ocorrencia
	WSDATA InitialTime				As Float				//Hora de inicio
	WSDATA FinalTime				    As Float				//Hora de termino
	WSDATA Reason					    As String				//Motivo
ENDWSSTRUCT

WSSTRUCT TDescription
	WSDATA Value						AS String Optional	
	WSDATA Alias						AS String Optional
	WSDATA Registration					As String Optional
ENDWSSTRUCT

WSSTRUCT TTrainingReservation
	WSDATA Branch					    AS String
	WSDATA Registration				AS String
	WSDATA CalendarCode				AS String
	WSDATA CourseCode				    AS String
	WSDATA CourseClass				AS String
ENDWSSTRUCT	

WSSTRUCT TRequestStatus 
	WSDATA Code      				    As String 
	WSDATA Description				As String OPTIONAL
ENDWSSTRUCT 

WSSTRUCT TRequestType
	WSDATA Code				  		As String
	WSDATA Description  			    As String
	WSDATA Link						As String OPTIONAL
ENDWSSTRUCT 

WSSTRUCT TRequestHistory
	WSDATA Code	 					As String 	OPTIONAL	//Codigo da Solicitacao
	WSDATA TypeCode					As String 	OPTIONAL	//Tipo da Solicitacao
	WSDATA DescriptionType			As String 	OPTIONAL	//Descricao Tipo da Solicitacao
	WSDATA StatusCode				    As String 	OPTIONAL	//Status atual da Solicitacao
	WSDATA DescriptionStatus		    As String 	OPTIONAL	//Descricao Atual da Solicitacao
	WSDATA PetitionerBranch			As String				   //Filial de quem solicitou
	WSDATA PetitionerRegistration	As String				   //matricula de quem solicitou           
	WSDATA PetitionerName			    As String				   //nome de quem solicitou
	WSDATA Branch					    As String		   		   //Filial solicitado
	WSDATA Registration				As String			    	//Codigo da matricula solicitado           
	WSDATA Name						As String				   //nome do Funcionario solicitado
	WSDATA ListOfReqHistory     	    As Array of DataReqHistory OPTIONAL	//Lista do histórico
ENDWSSTRUCT

WSSTRUCT DataReqHistory
	WSDATA Sequence     			    As String	OPTIONAL	//Sequencia
	WSDATA ChangeDate   			    As Date 	OPTIONAL	//Data da modificacao
	WSDATA ApproverBranch			    As String	OPTIONAL	//Filial do Aprovador
	WSDATA ApproverRegistration		As String	OPTIONAL	//Matricula do Aprovador
	WSDATA ApproverName				As String	OPTIONAL	//Nome do Aprovador
	WSDATA ContentCode				As String	OPTIONAL	//codigo do conteudo
	WSDATA Content					    As String	OPTIONAL	//conteudo
	WSDATA Operation				    As String	OPTIONAL	//operacao
ENDWSSTRUCT

WSSTRUCT TRequestData
	WSDATA ListOfRequest			   AS Array Of TRequest 	OPTIONAL
	WSDATA PagesTotal				   AS Integer				OPTIONAL
ENDWSSTRUCT

WSSTRUCT TInscrSelectionProc
	WSDATA Code		     			As String
	WSDATA Description  			    As String
	WSDATA ParticipantID 			    As String OPTIONAL
	
	//Exclusivo para candidatos externos
	WSDATA CPF 						As String OPTIONAL  //Doc de CPF do candidato externo	
	WSDATA Curriculum	 			    As String OPTIONAL	//Cod. do Curriculo
	WSDATA Name			 			As String OPTIONAL	//Nome do candidato externo	
	WSDATA Test			 			As String OPTIONAL	//Cod. do teste aplicado obs.: Se for o caso, poderá não haver teste.	
	WSDATA Score		 			    As String OPTIONAL	//Nota obtida no teste obs.: Se for o caso, poderá não haver teste.	
	WSDATA Situation	 			    As String OPTIONAL  //Aprovado ou reprovado no teste obs.: Se for o caso, poderá não haver teste.	
ENDWSSTRUCT 

WSSTRUCT TVacation
	WSDATA Branch			    	    As String		//Filial 
	WSDATA Registration				As String		//Codigo da matricula            
	WSDATA Name      				    As String		//Nome do funcionário
	WSDATA InitialDate 				As String	  	//Data de Inicio do Periodo
	WSDATA FinalDate 				    As String	  	//Data de Termino do Periodo
	WSDATA Days 					    As Integer	//Dias
	WSDATA PecuniaryAllowance   	    As String		//Abono Pecuniário
	WSDATA ThirteenthSalary1stInstall	As String	//1a Parcela 13o Salario
ENDWSSTRUCT

WSSTRUCT TAttendControl
	WSDATA Branch				    				As String				//Filial
	WSDATA Registration								As String				//Codigo da matricula
	WSDATA Name     		  	    				As String				//Nome do funcionario
	WSDATA Date										AS String				//Data da Marcação
	WSDATA Hour										AS String				//Hora da Marcação 
	WSDATA Observation								AS String				//Justificativa da Marcação
	WSDATA codeRequest								AS String				//Codigo da requisicao (update)
ENDWSSTRUCT

WSSERVICE RHRequest DESCRIPTION "Solicitacoes"
	WSDATA WsNull   	    		         As String	            OPTIONAL	//NULL
	WSDATA Operation				         As Integer

	WSDATA ParticipantId			         AS String	            OPTIONAL
	WSDATA EnrolmentId     	             	 As String             	OPTIONAL	//Matricula do Participando logado
	WSDATA RequestID				         AS String	            OPTIONAL
	WSDATA Branch					         AS String	            OPTIONAL
	WSDATA Registration			         	 AS String	            OPTIONAL
	WSDATA Observation			         	 AS String	            OPTIONAL
	WSDATA ChaveFunc			         	 AS String	            OPTIONAL
		
	WSDATA RequestType			           AS String	            OPTIONAL
	WSDATA MyRequest				       As Integer 	        	OPTIONAL
    WSDATA Ordem                           As String             	OPTIONAL
    WSDATA Pendentes                       As boolean            	OPTIONAL
    WSDATA Aprovadas                       As boolean            	OPTIONAL
    WSDATA Reprovadas                      As boolean            	OPTIONAL

	WSDATA Request							AS TRequest
	WSDATA FieldsParti						AS TFieldsExibition     	OPTIONAL
	WSDATA FieldsESoc						AS TFieldsInput				OPTIONAL
	WSDATA PostRequest					 	AS TPostRequest				OPTIONAL
	WSDATA SalaryChangeRequest				AS TSalaryChange			OPTIONAL
	WSDATA TerminationRequest		   		AS TTermination				OPTIONAL
	WSDATA NewContractRequest				AS TNewContract				OPTIONAL
	WSDATA TransferRequest					AS TTransfer				OPTIONAL
	WSDATA ScheduleJustificationRequest 	AS TScheduleJustification 	OPTIONAL
	WSDATA FieldsInputESoc					AS TFieldsInput				OPTIONAL
	WSDATA InscrSelectionProc   			AS TInscrSelectionProc		OPTIONAL
	WSDATA TrainingReservationRequest		AS TTrainingReservation		OPTIONAL
	WSDATA VacationRequest         		    As TVacation				OPTIONAL
  	WSDATA AttendControlRequest    		 	As TAttendControl			OPTIONAL
    	
	WSDATA WFData 		 	    			As DataWorkFlow 			OPTIONAL 
	WSDATA RequestData						AS TRequestData
	WSDATA RequestHistory					AS TRequestHistory
	
	WSDATA ObjectBrowse   					As TObjectBrowse
	WSDATA CurrentPage						AS Integer 			    	OPTIONAL
	WSDATA FilterField  					AS String 				    OPTIONAL
	WSDATA FilterValue						AS String 				    OPTIONAL

	WSDATA TableSearch		    			As String					OPTIONAL	
	WSDATA TableIndex						As String					OPTIONAL	
	WSDATA KeyField							As String					OPTIONAL	
	WSDATA FieldResponse					As String					OPTIONAL	
	WSDATA FieldDescription					AS String 				    OPTIONAL
	
	WSDATA HasRequest	        			AS Boolean OPTIONAL
	
	WSDATA NewNameFile						AS String   OPTIONAL
	WSDATA PatchObject						AS String   OPTIONAL
	WSDATA DescObject						AS String   OPTIONAL
	
	WSDATA Descriptions						As TDescription Optional
	WSDATA Value							AS String	 	Optional	
	WSDATA Alias							AS String		Optional
	WSDATA Cpo								As String 		Optional
	WSDATA isX5								As Boolean 		Optional
			
	WSMETHOD AddPostRequest						DESCRIPTION STR0010 //"Método que Inclui uma solicitacao de aumento de postos ao RH"
	WSMETHOD AddSalaryChangeRequest			    DESCRIPTION STR0011 //"Método que Inclui uma solicitacao de acao salarial"
	WSMETHOD AddTerminationRequest				DESCRIPTION STR0012 //"Método que Inclui uma solicitacao de desligamento"
	WSMETHOD AddNewContractRequest				DESCRIPTION STR0013 //"Método que Inclui uma solicitacao de nova contratacao ou substituicao"
	WSMETHOD AddTransferRequest				    DESCRIPTION STR0014 //"Método que Inclui uma solicitacao de transferencia"
	WSMETHOD AddAlteracaoESocial				DESCRIPTION STR0041 //'Método que inclui uma solicitação de alteração eSocial.'
	WSMETHOD AddScheduleJustificationRequest	DESCRIPTION STR0015 //"Método que Inclui uma solicitacao de justificativa de horario"
	WSMETHOD AddInscrSelectionProc				DESCRIPTION STR0016 //"Método que Inclui uma solicitacao de participação do processo seletivo (Inscrição à uma vaga disponível)"
	WSMETHOD AddInscrSelectionProcExt			DESCRIPTION STR0017 //"Método que Inclui uma solicitacao de um candidato externo ao processo seletivo (Inscrição à uma vaga disponível)"
	WSMETHOD AddTrainingReservationRequest	    DESCRIPTION STR0018 //"Método que Inclui uma solicitacao de reserva para um treinamento."
	WSMETHOD AddVacationRequest				    DESCRIPTION STR0019 //"Método que Inclui uma solicitacao de ferias"
	WSMETHOD AddAttendControlRequest			DESCRIPTION STR0034	//"Método que incluir uma marcação de ponto"
	WSMETHOD DelAttendControlRequest			DESCRIPTION STR0035	//"Método para excluir uma requisiçao de marcaçao de ponto"

	WSMETHOD ApproveRequest						DESCRIPTION STR0020 //"Método que aprova a solicitacao ao RH"
	WSMETHOD ReproveRequest						DESCRIPTION STR0021 //"Método que reprova a solicitacao ao RH"
	
	WSMETHOD PutIDWFRequest    				    DESCRIPTION STR0022 //"Método que atualiza o ID do workflow das solicitacoes via portal"
	
	WSMETHOD GetRequest	 						DESCRIPTION STR0023 //"Método que busca solicitacoes"		                 
	WSMETHOD GetRequestHistory					DESCRIPTION STR0024 //"Método que busca historico das solicitações"		                 
	WSMETHOD GetDescription						DESCRIPTION STR0025 //"Método que busca descricao de objetos"
	WSMETHOD GetParticipanteSoc					DESCRIPTION STR0042 //'Método que busca os dados do participante, para cabeçalho do eSocial.'
	WSMETHOD GetRecExt							DESCRIPTION STR0043 //'Método que verifica o conteúdo do campo RA_RESEXT para habilitar ou não o campo RA_PAISEXT.'
	WSMETHOD GetForeign							DESCRIPTION STR0044 //'Método que verifica se o participante é Estrangeiro.
	WSMETHOD GetFieldsESoc						DESCRIPTION STR0045 //'Método que retorna os dados do funcionário para visualização no PORTAL GCH.'
	WSMETHOD GetMnemonic						DESCRIPTION STR0046 //'Método que verifica se a base possui o mnemonico do esocial ESOCIALVRS.'
	WSMETHOD SetAnexoESoc						DESCRIPTION STR0048 //'Método que inclui um anexo na base de conhecimento do funcionário.'	
	WSMETHOD GetDesc							DESCRIPTION STR0049 //'Método que busca determinadas descrições.'
		
	WSMETHOD RequestTraining 					DESCRIPTION STR0031 //"Método para gravar o interesse por um treinamento sem novas turmas abertas."
	WSMETHOD ValidRequestTraining				DESCRIPTION STR0032 //"Método responsável por avaliar se já há solicitação para este treinamento."
	WSMETHOD DelRequestTraining					DESCRIPTION STR0033 //"Método para cancelar o interesse por um treinamento sem novas turmas abertas."		                 
	WSMETHOD RetChaveFuncionario				DESCRIPTION STR0031 //"Retorna chave do funcionario"

ENDWSSERVICE                                                                                                     


WSMETHOD AddPostRequest WSRECEIVE Request, PostRequest WSSEND RequestID WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()
	
	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code            := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "3"	//Postos	
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate      := dDataBase
	Self:Request:StarterKey	      := fBuscaChaveFuncionario(	Self:Request:Branch,;
														  Self:Request:Registration,;
																Self:Request:Vision,;
													Self:PostRequest:DepartmentCode )

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                               								
	
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddPostRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddPostRequest(Self:PostRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddPostRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddPostRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
		::RequestID := Self:Request:Code
	Else
		Return .F.
	EndIf		
Return .T.

WSMETHOD AddSalaryChangeRequest	WSRECEIVE Request, SalaryChangeRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "7"	//Acao Salarial
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)


	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                               								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddSalaryChangeRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddSalaryChangeRequest(Self:SalaryChangeRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddSalaryChangeRequest", STR0003)
			Break
		EndIf

		
		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddSalaryChangeRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T. 

WSMETHOD AddTerminationRequest	WSRECEIVE Request, TerminationRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "6"	//Desligamento
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                                								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTerminationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddTerminationRequest(Self:Request, Self:TerminationRequest, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTerminationRequest", STR0003)
			Break
		EndIf

		
		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTerminationRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T. 

WSMETHOD AddNewContractRequest	WSRECEIVE Request, NewContractRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code               := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "5"	//Admissao
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
																Self:Request:Vision,;
																Self:NewContractRequest:DepartmentCode)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                               								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddNewContractRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddNewContractRequest(Self:NewContractRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddNewContractRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddNewContractRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T. 

WSMETHOD AddTransferRequest	WSRECEIVE Request, TransferRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "4"	///Transferncia	
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                               								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTransferRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddTransferRequest(Self:Request, Self:TransferRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTransferRequest", STR0003)
			Break
		EndIf
		
		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddPostRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T. 

/******************************************************
 - SETANEXOESOC MANTIDO PARA 
 - AJUSTE NA BASE DE CONHECIMENTO DO FUNCIONÁRIO.
*******************************************************/

WSMETHOD SetAnexoESoc WSRECEIVE Branch,EnrolmentId,PatchObject,DescObject WSSEND NewNameFile WSSERVICE RHRequest
Local lRet		:= .T.
Local aAreaACB	 := ACB->(GetArea())  		//Salva a area atual
Local aAreaAC9   := AC9->(GetArea()) 		//Salva a area atual
Local cDirDocs	:= ""
Local cNameServ	:= ""
Local cFile     := ""
Local cExten   	:= ""
Local cCodObj	:= ""
Local cMsg		:= "" 
Local lMultDir  := .T.  //Ativa a gravacao em varios niveis de diretorio quando o parametro MV_MULTDIR for .T. e o campo ACB->ACB_PATH for criado.
Self:NewNameFile	:= ''

If !uFileExecut(PatchObject)
	SplitPath( PatchObject, , , @cFile, @cExten )
	
	cNameServ	:= Alltrim(DescObject)
	cNameServ	+= Alltrim(EnrolmentId)
	cNameServ	+= dToS(date())
	cNameServ	+= substr(Time(), 1, 2)+substr(Time(), 4, 2)+substr(Time(), 7, 2)
	cNameServ	+= cExten
	
	If MsMultDir()
		cDirDocs := MsRetPath( cNameServ )
	Else
		cDirDocs := MsDocPath()
	EndIf
	
	__CopyFile( PatchObject, cDirDocs + "\" + cNameServ )
	
	//If !File( cDirDocs + "\" + cNameServ )
		//lRet	:= .F.
		//STR0040 - "Falha ao localizar o arquivo!"
		//STR0041 - "Arquivo não pode ser localizado fisicamente no servidor: "
		//STR0042 - "Solu&ccedil;&atilde;o : Entre em contato com o suporte t&eacute;cnico da Totvs."
		//SetSoapFault('Falha ao localizar o arquivo!','Arquivo não pode ser localizado fisicamente no servidor: '+PatchObject+"<br><br>"+'Entre em contato com o suporte técnico da Totvs.')
	//Else
		cCodObj := GetSXENum("ACB","ACB_CODOBJ")
		
		dbSelectArea( "ACB" )
		dbSetOrder(1)
		
		RecLock("ACB",.T.)
		ACB->ACB_FILIAL  := xFilial( "ACB" ,::Branch)
		ACB->ACB_CODOBJ  := cCodObj
		ACB->ACB_OBJETO	 := Upper(cNameServ)
		ACB->ACB_DESCRI	 :=	Upper(DescObject)
		If MsMultDir()
			ACB->ACB_PATH	:= MsDocPath(lMultDir)
		EndIf
		
		ACB->(MsUnLock())
		ACB->(ConfirmSX8())
		
		dbSelectArea('AC9') 
	
		RECLOCK('AC9', .T.) 
	
		AC9->AC9_FILIAL     := xFilial('AC9',::Branch)   // Retorna a filial de acordo com as configurações do ERP Protheus	
		AC9->AC9_FILENT     := xFilial('SRA',::Branch)	
		AC9->AC9_ENTIDA     := 'SRA'	
		AC9->AC9_CODENT     := xFilial('SRA',::Branch)+AllTrim(EnrolmentId)
		AC9->AC9_CODOBJ 	:= cCodObj
		AC9->(MsUnLock())
		
		Self:NewNameFile	:= cNameServ	
	//EndIf
	
Else
	lRet	:= .F.
	//STR0046 - "Envio de arquivo incompat&iacute;vel!"
	//STR0047 - "Não &eacute; permitido enviar arquivos do tipo execut&aacute;vel, exemplo .exe"
	//STR0048 - Solu&ccedil;&atilde;o : Envie apenas arquivos dos tipos permitidos.
	SetSoapFault('Envio de arquivo incompativel!', 'Não permitido enviar arquivos do tipo executável, exemplo .exe' + "<br><br>" + ' Envie apenas arquivos dos tipos permitidos' + cMsg) //"Participante invalido"
EndIf
		
RestArea(aAreaACB)
RestArea(aAreaAC9)
Return lRet 
 
/******************************************************
 - Verifica se o funcionário reside no Exterior.
*******************************************************/ 
WSMETHOD GetRecExt WSRECEIVE EnrolmentId, Branch   WSSEND WsNull WSSERVICE RHRequest

	Local nInd := 1 		// FILIAL + MATRICULA
	Local lRet := .T.		
	
	SRA->( DBSelectArea('SRA') )
	SRA->( DBSetOrder(nInd) )
	IF SRA->( dbSeek(xFilial("SRA",::Branch) + ::EnrolmentId ) )
		IF SRA->RA_RESEXT == "1"
			lRet := .F.
		EndIF
	Else
		SetSoapFault('Registro não encontrado.')
	 	lRet := .F.
	EndIf

Return( lRet )

WSMETHOD GetForeign WSRECEIVE EnrolmentId WSSEND WsNull WSSERVICE RHRequest

	Local nInd := 1 		// FILIAL + MATRICULA
	Local lRet := .T.		
	
	SRA->( DBSelectArea('SRA') )
	SRA->( DBSetOrder(nInd) )
	IF SRA->( dbSeek(xFilial("SRA", Self:Branch ) + ::EnrolmentId ) )
		If !Empty( SRA->RA_CPAISOR ) .AND.( SRA->RA_CPAISOR != "01058" .AND. SRA->RA_NATURAL == "EX" )
			lRet := .F. // É Funcionário Estrangeiro. 
		Elseif Empty( SRA->RA_CPAISOR ) .AND.( SRA->RA_NATURAL == "EX" )
			lRet := .F.
		Elseif Empty( SRA->RA_CPAISOR )
			RecLock('SRA',.F.)
				SRA->RA_CPAISOR := '01058'
			MsUnlock()
		EndIF
	Else
		SetSoapFault('Registro não encontrado.')
	 	lRet := .F.
	EndIf

Return( lRet )

/*********************************************
 - RETORNA TODOS OS CAMPOS PARA VISUALIZAÇÃO.
*********************************************/
WSMETHOD GetFieldsESoc WSRECEIVE EnrolmentId,  Branch WSSEND FieldsESoc WSSERVICE RHRequest

	Local nInd := 1 // MATRÍCULA.
	Local lRet := .T.
	
	SRA->( DBSelectArea('SRA') )
	SRA->( DBSetOrder(nInd) )
	IF SRA->( dbSeek(xFilial("SRA", ::Branch) + ::EnrolmentId) )
			
			FieldsESoc:paisExt := Alltrim(SRA->RA_PAISEXT)
			FieldsESoc:tipoLogradouro := Alltrim(SRA->RA_LOGRTP)		
			FieldsESoc:numLogradouro := Alltrim(SRA->RA_LOGRNUM)	
			FieldsESoc:logrDesc := Alltrim(SRA->RA_LOGRDSC)	
			FieldsESoc:cep := Alltrim(SRA->RA_CEP)			
			FieldsESoc:codMun := Alltrim(SRA->RA_CODMUN)		
			FieldsESoc:nacionalidade := Alltrim(SRA->RA_NACIONC)	
			FieldsESoc:codMunCad := Alltrim(SRA->RA_CODMUNN)	
			FieldsESoc:email := Alltrim(SRA->RA_EMAIL)		
			FieldsESoc:emailAlt := Alltrim(SRA->RA_EMAIL2)
			FieldsESoc:portDef := Alltrim(SRA->RA_PORTDEF)
			FieldsESoc:obsDef := Alltrim(SRA->RA_OBSDEFI)
			FieldsESoc:estCiv := Alltrim(SRA->RA_ESTCIVI)
			FieldsESoc:grauInst := Alltrim(SRA->RA_GRINRAI)
			FieldsESoc:paisOrigem := Alltrim(SRA->RA_CPAISOR)
			FieldsESoc:recAposen := Alltrim(SRA->RA_EAPOSEN)
			FieldsESoc:numProcMenor := Alltrim(SRA->RA_NJUD14)
			FieldsESoc:dddFone := Alltrim(SRA->RA_DDDFONE)
			FieldsESoc:telefone := Alltrim(SRA->RA_TELEFON)
			FieldsESoc:dddCel := Alltrim(SRA->RA_DDDCELU)
			FieldsESoc:celular := Alltrim(SRA->RA_NUMCELU)
			FieldsESoc:habilit := Alltrim(SRA->RA_HABILIT)
			FieldsESoc:cnhOrg := Alltrim(SRA->RA_CNHORG)
			FieldsESoc:categoriaCnh := Alltrim(SRA->RA_CATCNH)
			FieldsESoc:dtEmCnh := SRA->RA_DTEMCNH
			FieldsESoc:dtVcCnh := SRA->RA_DTVCCNH
			FieldsESoc:ufCnh := Alltrim(SRA->RA_UFCNH)
			FieldsESoc:codigoInsc := Alltrim(SRA->RA_CODIGO)
			FieldsESoc:oCEmis := Alltrim(SRA->RA_OCEMIS)
			FieldsESoc:oCDtExp := SRA->RA_OCDTEXP
			FieldsESoc:oCDtVal := SRA->RA_OCDTVAL
			FieldsESoc:numCp := Alltrim(SRA->RA_NUMCP)
			FieldsESoc:serCp := Alltrim(SRA->RA_SERCP)
			FieldsESoc:ufCp := Alltrim(SRA->RA_UFCP)
			FieldsESoc:numRic:= Alltrim(SRA->RA_NUMRIC)
			FieldsESoc:emisRic := Alltrim(SRA->RA_EMISRIC)
			FieldsESoc:ufRic := Alltrim(SRA->RA_UFRIC)
			FieldsESoc:cdMuRic := Alltrim(SRA->RA_CDMURIC)
			FieldsESoc:dExPric := SRA->RA_DEXPRIC
			FieldsESoc:rne := Alltrim(SRA->RA_RNE)
			FieldsESoc:rneOrg := Alltrim(SRA->RA_RNEORG)
			FieldsESoc:rneDexp := SRA->RA_RNEDEXP
			FieldsESoc:casadBr := Alltrim(SRA->RA_CASADBR)
			FieldsESoc:filhoBr := Alltrim(SRA->RA_FILHOBR)
			FieldsESoc:DatCheg := SRA->RA_DATCHEG
			FieldsESoc:claseEst := Alltrim(SRA->RA_CLASEST)
	Else
		SetSoapFault('Erro', 'Não foi possível encontrar a Matrícula.')//"Erro" - "Usuario nao autorizado"
	 	lRet := .F.
	EndIf

Return( lRet )

/*********************************************
 - VERIFICA SE POSSUI O MNEMONICO ESOCIALVRS
 - QUE POSSUI OS CAMPOS DO LEIAUTE 2.1
*********************************************/
WSMETHOD GetMnemonic WSRECEIVE NULLPARAM WSSEND WSNULL WSSERVICE RHRequest

	Local lRet := .T.
	Local nInd := 1
		
	RCA->( DbSelectArea('RCA') )
	RCA->( dbSetOrder( nInd ) )
	IF !RCA->( dbSeek(xFilial('RCA') + 'ESOCIALVRS'  ) )
		lRet := .F.
	EndIF
Return ( lRet )

/*********************************************
- RETORNA OS DADOS PARA O PORTAL GCH
- NA OPÇÃO DE ALTERAÇÃO CADASTRAL ESOCIAL.
*********************************************/
WSMETHOD GetParticipanteSoc WSRECEIVE EnrolmentId , Branch WSSEND FieldsParti WSSERVICE RHRequest

	Local nInd := 1 // MATRÍCULA.
	Local lRet := .T.
	
	SRA->( DBSelectArea('SRA') )
	SRA->( DBSetOrder(nInd) )
	IF SRA->( dbSeek(xFilial("SRA", ::Branch) + ::EnrolmentId) )
		FieldsParti:Pis 			:= SRA->RA_PIS
		FieldsParti:Cpf 			:= SRA->RA_CIC
		FieldsParti:NomMae 		:= SRA->RA_MAE
		FieldsParti:NomPai 		:= SRA->RA_PAI
		FieldsParti:NomComp		:= SRA->RA_NOMECMP
	Else
		SetSoapFault('Erro', 'Não foi possível encontrar a Matrícula.')//"Erro" - "Usuario nao autorizado"
	 	lRet := .F.
	EndIf

Return( lRet )

/******************************
- NOVA SOLICITAÇÃO - 
- ALTERAÇÃO ESOCIAL-
******************************/
WSMETHOD AddAlteracaoESocial WSRECEIVE Request, FieldsInputESoc WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "2"	///Alteração Cadastral
	Self:Request:Status:Code			:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code				:= "4" // Inclusão
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code				:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                                  								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddAlteracaoESocial", 'Erro na transmissão da requisição')
			Break
		EndIf
		Conout(DTOC(FieldsInputESoc:dExPric))
		nReturnCode:= fAddAlteracaoESocial(Self:Request, Self:FieldsInputESoc, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddAlteracaoESocial", 'Erro na transmissão da requisição')
			Break
		EndIf
		
		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddAlteracaoESocial", 'Erro na transmissão da requisição')
			Break
		EndIf									
												//Código					Filial
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
	Else
		Return .F.
	EndIf		
Return .T.

WSMETHOD AddScheduleJustificationRequest WSRECEIVE Request, ScheduleJustificationRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "8"	///Justificativa de horario
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                                  								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddScheduleJustificationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddScheduleJustificationRequest(Self:Request, Self:ScheduleJustificationRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddScheduleJustificationRequest", STR0003)
			Break
		EndIf
		
		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddPostRequest", STR0003)
			Break
		EndIf
	
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
	Else
		Return .F.
	EndIf		
Return .T.


WSMETHOD AddInscrSelectionProc WSRECEIVE InscrSelectionProc WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()                       
	Local aRet     := {}                  
	Local oRequest 
	
	If Participant(::InscrSelectionProc:ParticipantId , aRet )
		oRequest 				:= WsClassNew('TRequest')
		oRequest:RequestType	:= WSClassNew("TRequestType")
		oRequest:Status			:= WSClassNew("TRequestStatus")

		oRequest:Branch					:= aRet[3]
		oRequest:Code	 				:= GetSX8Num("RH3", "RH3_CODIGO")	
		oRequest:Registration			:= aRet[1]
		oRequest:RequestDate        	:= dDataBase
		oRequest:StarterLevel			:= 0
		oRequest:StarterBranch			:= aRet[3]
		oRequest:StarterRegistration	:= aRet[1]
		oRequest:StarterKey				:= ""
		oRequest:ApproverLevel			:= 99
		oRequest:ApproverBranch			:= ""
		oRequest:ApproverRegistration	:= ""
		oRequest:Observation			:= STR0002 + ::InscrSelectionProc:Code + " - " + ::InscrSelectionProc:Description //"Inscrição para o processo seletivo para a vaga "
		oRequest:RequestType:Code		:= "9"	//Incrição para Processo seletivo
		oRequest:Status:Code			:= "4"

		Begin Transaction
			nReturnCode:= fPutRequest(oRequest, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)//"Registro nao encontrado"
				Break
			EndIf
	
			nReturnCode:= fAddInscrSelProc(Self:InscrSelectionProc, oRequest:Code, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)
				Break
			EndIf
	
			nReturnCode:= fPutHistory(oRequest, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)
				Break
			EndIf
		
		End Transaction
	
		If nReturnCode == 0
			While (GetSx8Len() > nSaveSx8)
				ConfirmSX8()
			EndDo
			::RequestID := oRequest:Code
		Else
			Return .F.
		EndIf		
	Else
		SetSoapFault("AddInscrSelectionProc", STR0001) //Participante não encontrado no cadastro de funcionário
		Return .F.
	EndIf	
Return .T.

WSMETHOD AddInscrSelectionProcExt WSRECEIVE InscrSelectionProc WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()        
	Local oRequest 
	
	If !Empty(::InscrSelectionProc:CPF )
		oRequest 				:= WsClassNew('TRequest')
		oRequest:RequestType	:= WSClassNew("TRequestType")
		oRequest:Status			:= WSClassNew("TRequestStatus")

		oRequest:Branch					:= xFilial('RH3')
		oRequest:Code	 				:= GetSX8Num("RH3", "RH3_CODIGO")	
		oRequest:Registration			:= ""
		oRequest:RequestDate        	:= dDataBase
		oRequest:StarterLevel			:= 0
		oRequest:StarterBranch			:= xFilial('RH3')
		oRequest:StarterRegistration	:= ""
		oRequest:StarterKey				:= ""
		oRequest:ApproverLevel			:= 99
		oRequest:ApproverBranch			:= ""
		oRequest:ApproverRegistration	:= ""
		oRequest:Observation			:= STR0002 + ::InscrSelectionProc:Code + " - " + ::InscrSelectionProc:Description //"Inscrição para o processo seletivo para a vaga "
		oRequest:RequestType:Code		:= "H"	//Incrição para Processo seletivo
		oRequest:Status:Code			:= ::InscrSelectionProc:Situation  //3=Rejeitado; 4=Aguardando efetivação do RH

		Begin Transaction
			nReturnCode:= fPutRequest(oRequest, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)//"Registro nao encontrado"
				Break
			EndIf
					
			nReturnCode:= fAddInscSelProcExt(Self:InscrSelectionProc, oRequest:Code, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)
				Break
			EndIf
			/*
			nReturnCode:= fPutHistory(oRequest, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddInscrSelectionProc", STR0003)
				Break
			EndIf
		    */
		End Transaction
	
		If nReturnCode == 0
			While (GetSx8Len() > nSaveSx8)
				ConfirmSX8()
			EndDo
			::RequestID := oRequest:Code
		Else
			Return .F.
		EndIf		
	Else
		SetSoapFault("AddInscrSelectionProc", STR0001) //Participante não encontrado no cadastro de funcionário
		Return .F.
	EndIf	
Return .T.

WSMETHOD AddTrainingReservationRequest	WSRECEIVE Request, TrainingReservationRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "A"	//Reserva Treinamento
	Self:Request:RequestDate        := dDataBase	
	Self:Request:StarterKey	        := fBuscaChaveFuncionario(	Self:Request:Branch,;
														        Self:Request:Registration,;
														        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                                								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTrainingReservationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddTrainingReservationRequest(Self:TrainingReservationRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTrainingReservationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddTrainingReservationRequest", STR0003)
			Break
		EndIf
	
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
	Else
		Return .F.
	EndIf		
Return .T. 



WSMETHOD ApproveRequest WSRECEIVE Request WSSEND WsNull WSSERVICE RHRequest
	Local oTempRequest
	Local nReturnCode

    //O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
    //Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
    Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
    If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
       cGSP := "3"
    EndIf
	
	oTempRequest            := fGetRequest(Self:Request:Branch, Self:Request:Code)
	oTempRequest:Observation := Self:Request:Observation
	
	Self:Request:Status	:= WSClassNew("TRequestStatus")


	If Empty(Self:Request:ApproverRegistration)
      If cGSP == "3" // Gestao Publica - MP
         DO CASE
            CASE Self:Request:ApproverLevel == 98 //Direcionado remote (RH) - aprovacao parcial
               Self:Request:Status:Code    := "5"
            CASE Self:Request:ApproverLevel == 99 //Direcionado remote (RH) - aprovacao final
               Self:Request:Status:Code    := "4"
         ENDCASE
      Else  
         Self:Request:Status:Code          := "4"
      EndIf   

		Self:Request:ResponseDate 		   := dDataBase
	Else
  		Self:Request:Status:Code		       := "1"
	EndIf                               								

	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_APPROVE)
		If nReturnCode > 0
			SetSoapFault("ApproveRequest", STR0003)
			Break
		EndIf
		
		nReturnCode:= fPutHistory(oTempRequest, OPERATION_APPROVE)
		If nReturnCode > 0
			SetSoapFault("ApproveRequest", STR0003)
			Break
		EndIf		
	
	End Transaction

	If nReturnCode == 0
      If cGSP == "3" // Gestao Publica - MP
         If !empty(Self:Request:ApproverRegistration)
            WFSolicPortal(OPERATION_APPROVE, Self:Request:Code, Nil, Self:Request:Branch)
         EndIf   
      Else  
    		WFSolicPortal(OPERATION_APPROVE, Self:Request:Code, Nil, Self:Request:Branch)
      EndIf  
	Else
		Return .F.
	EndIf		
Return .T.

WSMETHOD ReproveRequest WSRECEIVE Request WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local cRepTipo:= GetMV("MV_SOLICRP", NIL, "0")
	Local oTempRequest
	
	oTempRequest            := fGetRequest(Self:Request:Branch, Self:Request:Code)
	oTempRequest:Observation := Self:Request:Observation
	
	If cRepTipo == "0"
		Self:Request:ApproverLevel			:= oTempRequest:StarterLevel
		Self:Request:ApproverBranch			:= oTempRequest:StarterBranch
		Self:Request:ApproverRegistration	:= oTempRequest:StarterRegistration
	EndIf	

	Self:Request:Status	:= WSClassNew("TRequestStatus")
	Self:Request:Status:Code:= "3"

	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_REPROVE)
		If nReturnCode > 0
			SetSoapFault("ReproveRequest", STR0003)
			Break
		EndIf
		
		nReturnCode:= fPutHistory(oTempRequest, OPERATION_REPROVE)
		If nReturnCode > 0
			SetSoapFault("ReproveRequest", STR0003)
			Break
		EndIf		
	
	End Transaction

	If nReturnCode == 0
		WFSolicPortal(OPERATION_REPROVE, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T.

WSMETHOD GetDesc WSRECEIVE Value, Alias, Cpo, Registration, isX5 WSSEND Descriptions WSSERVICE RHRequest

Default Value		 	:= ""
Default Alias	   		:= ""
Default Cpo		   		:= ""
Default Registration 	:= ""
Default isX5			:= .F.

If isX5
	Descriptions:Value := Iif(!Empty(Alltrim(Value)),POSICIONE("SX5",1,XFILIAL("SX5")+Alias+Value,"X5_DESCRI"),"")
Else
	Descriptions:Value := Iif(!Empty(Alltrim(Value)),FDesc(Alias, Alltrim(Value) ,Cpo),"")
EndIf
	
Return ( .T. )

Function fGetRequest(cBranch, cRequestCode)
	Local oRequest
	Local aArea	:= GetArea()
	
	DBSelectArea("RH3")
	DBSetOrder(1)	//RH3_FILIAL, RH3_CODIGO

	If DBSeek(cBranch + cRequestCode)
		oRequest:= WSClassNew("TRequest")	
		oRequest:Code:= RH3->RH3_CODIGO
		oRequest:Branch:= RH3->RH3_FILIAL
		oRequest:Registration:= RH3->RH3_MAT
		oRequest:Status:= WSClassNew("TRequestStatus")
		oRequest:Status:Code:= RH3->RH3_STATUS
		oRequest:RequestType:= WSClassNew("TRequestType")
		oRequest:RequestType:Code:= RH3->RH3_TIPO	
		oRequest:RequestType:Description:= Porencode(AllTrim(fDesc("SX5", "JQ" + RH3->RH3_TIPO, "X5DESCRI()")))
		oRequest:RequestDate:= RH3->RH3_DTSOLI
		oRequest:ResponseDate:= RH3->RH3_DTATEN
		oRequest:StarterLevel:= RH3->RH3_NVLINI
		oRequest:StarterBranch	:= RH3->RH3_FILINI
		oRequest:StarterRegistration:= RH3->RH3_MATINI
		oRequest:Vision	:= RH3->RH3_VISAO
		oRequest:ApproverLevel:= RH3->RH3_NVLAPR
		oRequest:ApproverBranch:= RH3->RH3_FILAPR
		oRequest:ApproverRegistration:= RH3->RH3_MATAPR
		oRequest:WFID:=	RH3->RH3_WFID
		oRequest:Source:=	RH3->RH3_ORIGEM
	EndIf	

	RestArea(aArea)	
Return oRequest

Function fPutRequest(oRequest, nOperation)
	Local nReturnCode := 0
	Local aRetSubst     := {}

    //O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
    //Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
    Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
    
    If nOperation == 3
    	fPosAI8(oRequest)
    EndIf
    
    If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
       cGSP := "3"
    EndIf
	
	DBSelectArea("RH3")
	DBSetOrder(1)	//RH3_FILIAL+RH3_CODIGO
	
	Begin Sequence
		If nOperation == 1	//1 = Insert						
			Reclock("RH3", .T.)
			RH3->RH3_CODIGO	:= oRequest:Code
			RH3->RH3_FILIAL	:= oRequest:Branch
			RH3->RH3_MAT	    := oRequest:Registration
			RH3->RH3_TIPO	    := oRequest:RequestType:Code
			RH3->RH3_ORIGEM	:= STR0009
			RH3->RH3_DTSOLI	:= oRequest:RequestDate
			RH3->RH3_NVLINI	:= oRequest:StarterLevel
			RH3->RH3_FILINI	:= oRequest:StarterBranch
			RH3->RH3_MATINI	:= oRequest:StarterRegistration
			RH3->RH3_KEYINI	:= oRequest:StarterKey
			RH3->RH3_VISAO	:= oRequest:Vision			

            If cGSP == '3' // Gestao Publica - MP
                RH3->RH3_WKFAPV := oRequest:WFAprov
                IF oRequest:WFAprov != "" 
                   RH3->RH3_WKFETP := oRequest:WFStage
                Else
                   RH3->RH3_WKFETP := ""
                EndIf    
            EndIf   
			//Atualiza Chave de busca no departamento.
			If Select("SQB")>0
				If SQB->(FieldPos("QB_KEYINI")) > 0 
				 	If Empty(SQB->QB_KEYINI)  
						Reclock("SQB",.F.)
							SQB->QB_KEYINI := oRequest:StarterKey
						MsUnlock()
					EndIf
				EndIf 
			EndIf 
		Else
			If RH3->(DBSeek(oRequest:Branch + oRequest:Code) )
				Reclock("RH3", .F.)
			Else
				nReturnCode:= 1
				Break
			EndIf				
		EndIf

        // Gestao Publica MP - Atualizando etapa do workflow  
        IF cGSP == '3' .and. oRequest:Status:Code != "3" .and. nOperation != 1
           IF oRequest:WFAprov != ""
              RH3->RH3_WKFETP := oRequest:WFStage
           EndIf    
        EndIf  

        If nOperation == 3 .And. AI8->AI8_APRVLV <> 0 .And. (( RH3->RH3_NVLINI - oRequest:ApproverLevel ) > AI8->AI8_APRVLV)
            RH3->RH3_STATUS := "4"
            RH3->RH3_NVLAPR := 99
            RH3->RH3_FILAPR := ""
            RH3->RH3_MATAPR := ""
        Else
            RH3->RH3_STATUS := oRequest:Status:Code                 
            RH3->RH3_NVLAPR := oRequest:ApproverLevel
            RH3->RH3_FILAPR := oRequest:ApproverBranch
            RH3->RH3_MATAPR := oRequest:ApproverRegistration
			If cGSP == '3' // Gestao Publica - MP
               //Avaliacao de substitutos 
               IF oRequest:ApproverRegistration != ""
                  aRetSubst := fVerRI8(oRequest:ApproverBranch, oRequest:ApproverRegistration, dDataBase, dDataBase, .T., .F., .F., .T., .F., .T.)
                  If ValType( aRetSubst ) != "A"
                     aRetSubst  := {}
                  EndIf

                  If Len(aRetSubst) > 0
                     RH3->RH3_FILAPR := aRetSubst[1][7] //Filial
                     RH3->RH3_MATAPR := aRetSubst[1][8] //Matricula
                  EndIf
               EndIf
            EndIf  

        EndIf
		//Data de aprovacao da solicitacao, preenchida apenas no momento da
		//aprovacao final realizada pelo RH no remote
		//RH3->RH3_DTATEN	:= oRequest:ResponseDate

		RH3->(MsUnlock())
	End Sequence
Return nReturnCode


/*Function fPutWorkFlow()
	Local nReturnCode := 0
	
	If ::TypeApprov == "1" .or. ::TypeApprov == "3"
		dbSelectArea("WFA")
		WFA->( dbSetOrder(2) ) //WFA_FILIAL+WFA_IDENT
		If WFA->( dbSeek(xFilial("WFA")+RGJ->RGJ_IDENT) )
			Reclock("WFA",.F.)
			WFA->WFA_TIPO = '4'				
			WFA->( MsUnlock() )
		EndIf
		WFA->( DbCloseArea() )
	EndIf


	If ::TypeApprov <> "4" .and. ::TypeApprov <> "5"
		WFProgFerias(Val(::TypeApprov),, cFilFun, cMatFun, cCodigo)
	EndIf
Return nReturnCode*/
       
Function fPutHistory(oRequest, nOperation)
	Local nReturnCode := 0

	Reclock("RGK",.T.)
	RGK->RGK_FILIAL	:= oRequest:Branch
	RGK->RGK_MAT	    := oRequest:Registration
	RGK->RGK_CODIGO	:= oRequest:Code
	RGK->RGK_DATA	    := dDataBase
	RGK->RGK_SEQUEN	:= GetRGKSeq(oRequest:Code)

	If (nOperation == OPERATION_INSERT)
		RGK->RGK_FILAPR	:= oRequest:StarterBranch
		RGK->RGK_MATAPR	:= oRequest:StarterRegistration
    Else
		RGK->RGK_FILAPR	:= oRequest:ApproverBranch
		RGK->RGK_MATAPR	:= oRequest:ApproverRegistration
    EndIf
    
	RGK->RGK_OPERAC	:= AllTrim(Str(nOperation))
	ApdMsMm(RGK->RGK_CODCON, NIL, NIL, oRequest:Observation, 1, NIL, NIL, "RGK", "RGK_CODCON")		
	RGK->( MsUnlock() )
Return nReturnCode

Function GetRGKSeq(cCode,lProx)
	Local cQueryAlias := GetNextAlias()
	Local cSeq
	DEFAULT lProx		:= .T.
			                
	BEGINSQL ALIAS cQueryAlias
		SELECT MAX(RGK_SEQUEN) SEQ
		FROM %table:RGK% RGK
		WHERE RGK_CODIGO = %exp:cCode% AND
		      RGK.%notDel%
	ENDSQL            

	cSeq := If(lProx,StrZero(val((cQueryAlias)->SEQ) + 1, TamSx3("RGK_SEQUEN")[1]),StrZero(val((cQueryAlias)->SEQ), TamSx3("RGK_SEQUEN")[1]))
Return cSeq


Function fAddPostRequest(oPostRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oPostRequest:Branch)
	Local aRegs		:={	{"RBT_FILIAL",	oPostRequest:Branch},;
						{"RBT_CODMOV",	oPostRequest:Code},;
						{"RBT_DEPTO" ,	oPostRequest:DepartmentCode},;
						{"TMP_DDEPTO",	Iif(Empty(oPostRequest:DepartmentCode), "", Alltrim(Posicione('SQB',1,xFilial("SQB")+oPostRequest:DepartmentCode,'SQB->QB_DESCRIC')))},;
						{"RBT_CC"    ,  oPostRequest:CostCenterCode},;
						{"TMP_DCC"   ,  Iif(Empty(oPostRequest:CostCenterCode), "", Alltrim(Posicione('CTT',1,xFilial("CTT")+oPostRequest:CostCenterCode,'CTT->CTT_DESC01')))},;
						{"RBT_FUNCAO",	oPostRequest:RoleCode},;
						{"TMP_DFUNCA",	Iif(Empty(oPostRequest:RoleCode), "", Alltrim(Posicione('SRJ',1,xFilial("SRJ")+oPostRequest:RoleCode,'SRJ->RJ_DESC')))},;
						{"RBT_CARGO" ,	oPostRequest:PositionCode},;
						{"TMP_DCARGO",	Iif(Empty(oPostRequest:PositionCode), "", Alltrim(Posicione('SQ3',1,xFilial("SQ3")+oPostRequest:PositionCode,'SQ3->Q3_DESCSUM')))},;
						{"RBT_PROCES",	oPostRequest:ProcessCode},;
						{"RBT_REMUNE",	AllTrim(Str(oPostRequest:Salary, TamSX3("RBT_REMUNE")[1], TamSX3("RBT_REMUNE")[2]))},;
						{"RBT_TPOSTO",	oPostRequest:PostType},;
						{"RBT_TPCONT",	oPostRequest:ContractType},;
						{"RBT_QTDMOV",	AllTrim(Str(oPostRequest:Quantity))},;
						{"RBT_JUSTIF",	oPostRequest:JustificationCode},;
						{"RBT_TIPOR" ,	oPostRequest:RequestType},;
						{"RBT_CODPOS",	oPostRequest:PostCode},;
						{"TMP_NOVACO",  oPostRequest:NewContract}  }

	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())
			EndIf
		Next
	EndIf
Return nReturnCode

Function fAddTerminationRequest(oRequest, oTerminationRequest, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oRequest:Branch)
	Local aRegs		:={	{"RA_FILIAL",	oRequest:Branch},;
						{"RA_MAT",		oRequest:Registration},;	
						{"RA_NOME",     Iif(Empty(oTerminationRequest:TYPE), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
						{"RX_COD",	    oTerminationRequest:Type},;
						{"RX_TXT",      Iif(Empty(oTerminationRequest:TYPE), "", Alltrim(Posicione('SRX',1,xFilial("SRX")+'32'+oTerminationRequest:TYPE,'SubStr(SRX->RX_TXT,1,30)')))},;
						{"TMP_NOVAC",	oTerminationRequest:NewHire}  }
			
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= oRequest:Code
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode


Function fAddNewContractRequest(oNewContractRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oNewContractRequest:ReplacedBranch)
	Local aRegs		:={	{"RBT_DEPTO",   oNewContractRequest:DepartmentCode},;
	                    {"RBT_CODPOS",	oNewContractRequest:Post},;
						{"TMP_TIPO",	oNewContractRequest:Type},;
						{"TMP_FILIAL",	oNewContractRequest:ReplacedBranch},;
						{"TMP_MAT",		oNewContractRequest:ReplacedRegistration}	}
			
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode


Function fAddSalaryChangeRequest(oSalaryChangeRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oSalaryChangeRequest:Branch)

	Local aRegs		:={ {"RB7_FILIAL",	  	oSalaryChangeRequest:Branch},;
						{"RB7_MAT",  	  	oSalaryChangeRequest:Registration},;
						{"TMP_NOME",  	  	oSalaryChangeRequest:Name},;
						{"RB7_TPALT",		oSalaryChangeRequest:ChangeType},;
						{"RB7_FUNCAO",		oSalaryChangeRequest:NewRoleCode},;
						{"RB7_CARGO",		oSalaryChangeRequest:NewPositionCode},;
						{"RB7_PERCEN",		AllTrim(Str(oSalaryChangeRequest:Percentage))},;
						{"RB7_SALARI",		AllTrim(Str(oSalaryChangeRequest:NewSalary))},;
						{"RB7_CATEG",		oSalaryChangeRequest:Category}		}
			
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode


Function fAddTransferRequest(oRequest, oTransferRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oRequest:Branch)
	Local aRegs		:={ {"RE_FILIALD",	  oRequest:Branch},;
						{"RE_MATD",  	  oRequest:Registration},;
						{"RE_EMPP",		  oTransferRequest:Company},;
						{"RE_FILIALP",	  oTransferRequest:Branch},;
						{"RE_MATP",  	  oTransferRequest:Registration},;
						{"TMP_NOME",  	  oTransferRequest:Name},;
						{"RE_CCP",		  oTransferRequest:CostCenter},;
						{"TMP_DCCP",      Iif(Empty(oTransferRequest:CostCenter), "", Alltrim(Posicione('CTT',1,xFilial("CTT", PadR(oTransferRequest:Branch, FwGetTamFilial, " " ) )+oTransferRequest:CostCenter,'CTT->CTT_DESC01')))},;
						{"RE_DEPTOP",	  oTransferRequest:Department},;						
						{"TMP_DDEPTOP",	  Iif(Empty(oTransferRequest:Department), "", Alltrim(Posicione('SQB',1,xFilial("SQB")+oTransferRequest:Department,'SQB->QB_DESCRIC')))},;
						{"RE_PROCESSOP",  oTransferRequest:Process},;						
						{"TMP_DPROCP",	  Iif(Empty(oTransferRequest:Process), "", Alltrim(Posicione('RCJ',1,xFilial("RCJ")+oTransferRequest:Process,'RCJ->RCJ_DESCRI')))},;
						{"RE_POSTOP",	  oTransferRequest:Post}	}
			
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode

/********************************************
 FUNCAO QUE ADICIONA UMA
 REQUISIÇÃO DE ALTERAÇÃO CADASTRAL ESOCIAL.
********************************************/
Function fAddAlteracaoESocial(oRequest, oFieldsInputESoc, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oRequest:Branch) // Filial
	
	/************************************
	- MATRIZ COM OS CAMPOS DA REQUISIÇÃO
	- MANTIDO CAMPOS DA SRB (DEPENDENTES)
	- PARA FUTURA IMPLEMENTAÇÃO.
	*************************************/
		
	Local aRegs		:={	{"RA_FILIAL",	oRequest:Branch},;
						{"RA_MAT",  	oRequest:Registration},;
						{"RA_PAISEXT",  	oFieldsInputESoc:paisExt},;
						{"RA_LOGRTP",		oFieldsInputESoc:tipoLogradouro},;
						{"RA_LOGRDSC",	oFieldsInputESoc:logrDesc},;
						{"RA_LOGRNUM",	oFieldsInputESoc:numLogradouro},;			
						{"RA_CEP",			oFieldsInputESoc:cep},;
						{"RA_CODMUN",		oFieldsInputESoc:codMun},;
						{"RA_NACIONC",	oFieldsInputESoc:nacionalidade},;
						{"RA_CODMUNN",	oFieldsInputESoc:codMunCad},;
						{"RA_EMAIL",		oFieldsInputESoc:email},;
						{"RA_EMAIL2",		oFieldsInputESoc:emailAlt},;
						{"RA_PORTDEF",	oFieldsInputESoc:portDef},;
						{"RA_OBSDEFI",	oFieldsInputESoc:obsDef},;
						{"RA_ESTCIVI",	oFieldsInputESoc:estCiv},;
						{"RA_GRINRAI",	oFieldsInputESoc:grauInst},;
						{"RA_CPAISOR",	oFieldsInputESoc:paisOrigem},;
						{"RA_EAPOSEN",	oFieldsInputESoc:recAposen},;
						{"RA_NJUD14",		oFieldsInputESoc:numProcMenor},;
						{"RA_DDDFONE",	oFieldsInputESoc:dddFone},;
						{"RA_TELEFON",	oFieldsInputESoc:telefone},;
						{"RA_DDDCELU",	oFieldsInputESoc:dddCel},;
						{"RA_NUMCELU",	oFieldsInputESoc:celular},;
						{"RA_HABILIT",	oFieldsInputESoc:habilit},;
						{"RA_CNHORG",		oFieldsInputESoc:cnhOrg},;
						{"RA_CATCNH",		oFieldsInputESoc:categoriaCnh},;
						{"RA_DTEMCNH",	(IIF(EMPTY(oFieldsInputESoc:dtEmCnh),DTOC(oFieldsInputESoc:dtEmCnh),DTOC(oFieldsInputESoc:dtEmCnh)))},;
						{"RA_DTVCCNH",	(IIF(EMPTY(oFieldsInputESoc:dtVcCnh),,DTOC(oFieldsInputESoc:dtVcCnh)))},;
						{"RA_UFCNH",		oFieldsInputESoc:ufCnh},;
						{"RA_CODIGO",		oFieldsInputESoc:codigoInsc},;
						{"RA_OCEMIS",		oFieldsInputESoc:oCEmis},;
						{"RA_OCDTEXP",	(IIF(EMPTY(oFieldsInputESoc:oCDtExp),,DTOC(oFieldsInputESoc:oCDtExp)))},;
						{"RA_OCDTVAL",	(IIF(EMPTY(oFieldsInputESoc:oCDtVal),,DTOC(oFieldsInputESoc:oCDtVal)))},;
						{"RA_NUMCP",		oFieldsInputESoc:numCp},;
						{"RA_SERCP",		oFieldsInputESoc:serCp},;
						{"RA_UFCP",		oFieldsInputESoc:ufCp},;
						{"RA_NUMRIC",		oFieldsInputESoc:numRic},;
						{"RA_EMISRIC",	oFieldsInputESoc:emisRic},;
						{"RA_UFRIC",		oFieldsInputESoc:ufRic},;
						{"RA_CDMURIC",	oFieldsInputESoc:cdMuRic},;
						{"RA_DEXPRIC",	(IIF(EMPTY(oFieldsInputESoc:dExPric),,DTOC(oFieldsInputESoc:dExPric)))},;						
						{"RA_RNE",			oFieldsInputESoc:rne},;
						{"RA_RNEORG",		oFieldsInputESoc:rneOrg},;
						{"RA_RNEDEXP",	(IIF(EMPTY(oFieldsInputESoc:rneDexp),,DTOC(oFieldsInputESoc:rneDexp)))},;
						{"RA_CASADBR",	oFieldsInputESoc:casadBr},;
						{"RA_FILHOBR",	oFieldsInputESoc:filhoBr},;
						{"RA_DATCHEG",	(IIF(EMPTY(oFieldsInputESoc:DatCheg),,DTOC(oFieldsInputESoc:DatCheg)))},;
						{"RA_CLASEST",	oFieldsInputESoc:claseEst},;
						{"RB_NOME",		oFieldsInputESoc:nome},;
						{"RB_DTNASC",		(IIF(EMPTY(oFieldsInputESoc:dtNasc),,DTOC(oFieldsInputESoc:dtNasc)))},;
						{"RB_SEXO",		oFieldsInputESoc:sexo},;
						{"RB_GRAUPAR",	oFieldsInputESoc:grauPar},;
						{"RB_TPDEP",		oFieldsInputESoc:tpDep},;
						{"RB_TIPSF",		oFieldsInputESoc:tipSf},;
						{"RB_TIPIR",		oFieldsInputESoc:tipIr},;
						{"RB_LOCNASC",	oFieldsInputESoc:locNasc},;
						{"RB_CARTORI",	oFieldsInputESoc:cartori},;
						{"RB_NREGCAR",	oFieldsInputESoc:nRegCar},;
						{"RB_NUMLIVR",	oFieldsInputESoc:numLivr},;
						{"RB_NUMFOLH",	oFieldsInputESoc:numFolh},;
						{"RB_DTENTRA",	(IIF(EMPTY(oFieldsInputESoc:dtEntra),,DTOC(oFieldsInputESoc:dtEntra)))},;
						{"RB_DTBAIXA",	(IIF(EMPTY(oFieldsInputESoc:dtBaixa),,DTOC(oFieldsInputESoc:dtBaixa)))},;
						{"RB_NUMAT",		oFieldsInputESoc:nuMat},;
						{"RB_CIC",			oFieldsInputESoc:cic}}
				
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM		:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode


Function fAddScheduleJustificationRequest(oRequest, oScheduleJustificationRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oRequest:Branch)

	Local aRegs		:={	{"RF0_FILIAL",	oRequest:Branch},;
						{"RF0_MAT",  	oRequest:Registration},;
						{"TMP_NOME",  	Iif(Empty(oRequest:Registration), "",AllTrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'RA_NOME')))},;
						{"RF0_DTPREI",	DTOC(oScheduleJustificationRequest:InitialDate)},;
	      				{"RF0_DTPREF",	DTOC(oScheduleJustificationRequest:FinalDate)},;
						{"RF0_HORINI",	AllTrim(Str(oScheduleJustificationRequest:InitialTime, TamSX3("PK_HORINI")[1], TamSX3("PK_HORINI")[2]))},;			
						{"RF0_HORFIM",	AllTrim(Str(oScheduleJustificationRequest:FinalTime, TamSX3("PK_HORFIM")[1], TamSX3("PK_HORFIM")[2]))},;
						{"RF0_CODABO",	oScheduleJustificationRequest:Reason},;
						{"RF0_HORTAB",	Iif(Empty(oScheduleJustificationRequest:InitialTime), "S", "N") },;
						{"TMP_ABOND",	Iif(Empty(oScheduleJustificationRequest:Reason), "", Alltrim(Posicione('SP6',1,xFilial("SP6")+oScheduleJustificationRequest:Reason,'SP6->P6_DESC')))} }

	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode

Function fAddInscrSelProc(oRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4")
	Local aRegs		:={	{"TMP_VAGA", oRequest:Code},;
	                    {"TMP_DESC", oRequest:Description} }
						
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode

Function fAddInscSelProcExt(oRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4")
	Local aRegs		:={	{"QG_CIC"    , oRequest:CPF        },;
						{"QG_CURRIC" , oRequest:Curriculum },;
						{"QG_NOME"   , oRequest:Name       },;
						{"TMP_VAGA"  , oRequest:Code       },;
						{"TMP_DESC"  , oRequest:Description},;
						{"TMP_TEST"  , oRequest:Test       },;
						{"TMP_NOTA"  , oRequest:Score      },;
	                    {"TMP_SITUAC", oRequest:Situation  } }
						
	DBSelectArea("RH4")
	
	If nOperation == 1 //1 = INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf
Return nReturnCode

Function fAddTrainingReservationRequest(oRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oRequest:Branch)

	Local aRegs		:={	{"RA3_FILIAL",	oRequest:Branch},;
						{"RA3_MAT",  	oRequest:Registration},;
						{"TMP_NOME",  	Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
						{"RA3_CALEND",	oRequest:CalendarCode},;
	      				{"RA3_CURSO",	oRequest:CourseCode},;
						{"RA3_TURMA",	oRequest:CourseClass},;			
						{"RA3_DATA",	DTOC(dDataBase)} }

	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
	EndIf


/*

	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4")
	Local aRegs		:= {	{"RA3_CALEND",	oRequest:CalendarCode},;
							{"RA3_CURSO",	oRequest:CourseCode},;
		                    {"RA3_TURMA",	oRequest:CourseClass},;
		                    {"RA3_DATA",	DTOC(dDataBase)}	}
						
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())				
			EndIf
		Next
		
		Reclock("RA3", .T.)
		RA3->RA3_FILIAL	:= oRequest:Branch
		RA3->RA3_MAT	:= oRequest:Registration
		RA3->RA3_CALEND	:= oRequest:CalendarCode
		RA3->RA3_CURSO	:= oRequest:CourseCode
		RA3->RA3_TURMA	:= oRequest:CourseClass
		RA3->RA3_DATA	:= dDataBase
		RA3->RA3_RESERV	:= "S"
		RA3->RA3_NVEZAD	:= 0
		RA3->RA3_SEQ   	:= 0
		RA3->RA3_EMAIL	:= ""
		RA3->RA3_DTAVIS	:= CTOD("//")
		RA3->(MsUnlock())
	EndIf 
*/	
	
Return nReturnCode


Function fAddVDFJourneyRequest(oRequest, oVDFJourneyRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"PF_FILIAL",  oRequest:Branch},;
                       {"PF_MAT",     oRequest:Registration},;
                       {"TMP_NOME",    Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                       {"PF_JORNAPA", oVDFJourneyRequest:Journey} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode

Function fAddVDFDailyRequest(oRequest, oVDFDailyRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL", oRequest:Branch},;
                       {"RA_MAT",    oRequest:Registration},;
                       {"TMP_NOME",  Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                       {"TMP_DTINI", oVDFDailyRequest:InitialDate},;
                       {"TMP_DTFIM", oVDFDailyRequest:FinalDate} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode

Function fAddVDFVacationRequest(oRequest, oVDFVacationRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL",   oRequest:Branch},;
                          {"RA_MAT",      oRequest:Registration},;
                          {"TMP_NOME",    Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                          {"TMP_DESC",    oVDFVacationRequest:Description},;
                          {"TMP_TABELA",  oVDFVacationRequest:Table},;
                          {"TMP_TIPO",    oVDFVacationRequest:Programer},;
                          {"TMP_COD",     oVDFVacationRequest:Code},;
                          {"TMP_SEQ",     oVDFVacationRequest:Sequence},;
                          {"TMP_PD",      oVDFVacationRequest:AllowanceID},;
						  {"TMP_PDDESC",  oVDFVacationRequest:AllowanceID + " - " + fDesc( 'SRV', oVDFVacationRequest:AllowanceID, 'SRV->RV_DESC')},;
                          {"TMP_DTBINI",  oVDFVacationRequest:InitialBaseDate},;
                          {"TMP_DTBFIM",  oVDFVacationRequest:FinalBaseDate},;
                          {"TMP_DPER1",   oVDFVacationRequest:DaysofFirstPeriod},;
                          {"TMP_DPER2",   oVDFVacationRequest:DaysofSecondPeriod},;
                          {"TMP_DABONO",  oVDFVacationRequest:BonusDays},;
                          {"TMP_DOPORT",  oVDFVacationRequest:OpportuneDays},;
                          {"TMP_DTINI1",  oVDFVacationRequest:FirstInitialDate},;
                          {"TMP_DTFIM1",  oVDFVacationRequest:FirstFinalDate},;
                          {"TMP_FSUB1",   oVDFVacationRequest:FirstSubsEmployeeFil},;
                          {"TMP_MSUB1",   oVDFVacationRequest:FirstSubsRegistration},;
                          {"TMP_NSUB1",   oVDFVacationRequest:FirstSubsName},;
                          {"TMP_DTINI2",  oVDFVacationRequest:SecondInitialDate},;
                          {"TMP_DTFIM2",  oVDFVacationRequest:SecondFinalDate},;
                          {"TMP_FSUB2",   oVDFVacationRequest:SecondSubsEmployeeFil},;
                          {"TMP_MSUB2",   oVDFVacationRequest:SecondSubsRegistration},;
                          {"TMP_NSUB2",   oVDFVacationRequest:SecondSubsName} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode

Function fAddVDFBalanceVacRequest(oRequest, oVDFBalanceVacRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL",   oRequest:Branch},;
                          {"RA_MAT",      oRequest:Registration},;
                          {"TMP_NOME",    Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                          {"TMP_TIPO",    oVDFBalanceVacRequest:TypeDescSolic},;
                          {"RIA_FILSUB",  oVDFBalanceVacRequest:SubstBranch},;
                          {"RIA_MATSUB",  oVDFBalanceVacRequest:SubstRegistration},;
                          {"RIA_NMSUBS",  oVDFBalanceVacRequest:SubstName},;
						  {"RIA_DTINPA",  oVDFBalanceVacRequest:InitialBaseDate},;
                          {"RIA_DATINI",  oVDFBalanceVacRequest:ProgInitialDate},;
                          {"RIA_DATFIM",  oVDFBalanceVacRequest:ProgFinalDate},;
                          {"RIA_NRDGOZ",  AllTrim(Str(oVDFBalanceVacRequest:ProgDays))},;
                          {"RIA_NRDIND",  AllTrim(Str(oVDFBalanceVacRequest:AllowDays))},;
                          {"RIA_SEQPRG",  oVDFBalanceVacRequest:Sequence},;
                          {"RIA_PD",       oVDFBalanceVacRequest:PayrollCode},;
                          {"RI6_NUMDOC",  oVDFBalanceVacRequest:IDPublication},;
                          {"RI6_CHAVE",   oVDFBalanceVacRequest:RI6Key},;
                          {"TMP_REGID",   AllTrim(Str(oVDFBalanceVacRequest:RegID))} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf

Return nReturnCode

Function fAddVDFLicenceRequest(oRequest, oVDFLicenceRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL", oRequest:Branch},;
                          {"RA_MAT",    oRequest:Registration},;
                          {"TMP_NOME",  Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                          {"RCM_TIPO",   oVDFLicenceRequest:Licence},;
                          {"RCM_DESCRI", oVDFLicenceRequest:LicenceDesc},;
                          {"RCM_TIPODI", oVDFLicenceRequest:DaysType},;
                          {"TMP_TPDESC", oVDFLicenceRequest:DaysTypeDesc},;
                          {"TMP_DIAREQ", oVDFLicenceRequest:DaysRequest},;
                          {"TMP_DTINI",  oVDFLicenceRequest:InitialDate},;
                          {"TMP_DTFIM",  oVDFLicenceRequest:FinalDate},;
                          {"TMP_FSUBST", oVDFLicenceRequest:SubsEmployeeFil},;
                          {"TMP_MSUBST", oVDFLicenceRequest:SubsRegistration},;
                          {"TMP_NSUBST", oVDFLicenceRequest:SubsName} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode

Function fAddVDFCertificateRequest(oRequest, oVDFCertificateRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL", oRequest:Branch},;
                          {"RA_MAT",    oRequest:Registration},;
                          {"TMP_NOME",  Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                          {"TMP_DOCTO", oVDFCertificateRequest:DoctoID},;
                          {"TMP_DESC",  oVDFCertificateRequest:DoctoDesc} }

    DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode


Function fAddVDFDaysOffRequest(oRequest, oVDFVacationRequest, cRequestCode, nOperation)    
    Local nReturnCode := 0
    Local nCount
    Local nItem     := 0
    Local cFilRH4   := xFilial("RH4", oRequest:Branch)

    Local aRegs     :={ {"RA_FILIAL", oRequest:Branch},;
                          {"RA_MAT",    oRequest:Registration},;
                          {"TMP_NOME",  Iif(Empty(oRequest:Registration), "", Alltrim(Posicione('SRA',1,oRequest:Branch+oRequest:Registration,'SRA->RA_NOME')))},;
                          {"TMP_DESC",    oVDFVacationRequest:TypeDescSolic},;
                          {"TMP_COD",     oVDFVacationRequest:Code},;
                          {"TMP_PD",      oVDFVacationRequest:AllowanceID},;
                          {"TMP_PDDESC",  oVDFVacationRequest:AllowanceID + " - " + fDesc( 'SRV', oVDFVacationRequest:AllowanceID, 'SRV->RV_DESC')},;
                          {"TMP_DABONO",  oVDFVacationRequest:BonusDays},;
                          {"TMP_DTBINI",  oVDFVacationRequest:InitialBaseDate},;
                          {"TMP_DTBFIM",  oVDFVacationRequest:FinalBaseDate},;
                          {"TMP_DPER1",   oVDFVacationRequest:DaysofFirstPeriod},;
                          {"TMP_DTINI1",  oVDFVacationRequest:FirstInitialDate},;
                          {"TMP_DTFIM1",  oVDFVacationRequest:FirstFinalDate},;
                          {"TMP_FSUB1",   oVDFVacationRequest:FirstSubsEmployeeFil},;
                          {"TMP_MSUB1",   oVDFVacationRequest:FirstSubsRegistration},;
                          {"TMP_NSUB1",   oVDFVacationRequest:FirstSubsName},;
                          {"RI6_NUMDOC",  oVDFVacationRequest:IDPublication},;
                          {"RI6_CHAVE",   oVDFVacationRequest:RI6Key},;
                          {"TMP_REGID",   AllTrim(Str(oVDFVacationRequest:RegID))} }
	DBSelectArea("RH4")
    
    If nOperation == OPERATION_INSERT
        For nCount:= 1 To Len(aRegs)
            If !Empty(aRegs[nCount, 2])
                Reclock("RH4", .T.) 
                RH4->RH4_FILIAL := cFilRH4
                RH4->RH4_CODIGO := cRequestCode
                RH4->RH4_ITEM   := ++nItem
                RH4->RH4_CAMPO  := aRegs[nCount, 1]
                RH4->RH4_VALNOV := aRegs[nCount, 2]
                RH4->(MsUnlock())               
            EndIf
        Next
    EndIf
Return nReturnCode

WSMETHOD RetChaveFuncionario WSRECEIVE EnrolmentID,ParticipantId  WSSEND ChaveFunc WSSERVICE RHRequest
Local lRet	    := .T.
Local cCodMat	:= ""
Local cCodFil	:= ""
Local aRet		:= {}

::ChaveFunc := ""

If Participant(Self:ParticipantId,aRet,,Self:EnrolmentID)
	cCodMat:= aRet[1]
	cCodFil:= aRet[3]
	::ChaveFunc := fBuscaChaveFuncionario(cCodFil, cCodMat, '')
EndIf


Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetRequest	    ³ Autor ³Flavio S. Correa    ³Data ³01.12.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de listagem das Solicitacoes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
WSMETHOD GetRequest WSRECEIVE ParticipantId, EnrolmentId, RequestType, MyRequest, CurrentPage, FilterField, FilterValue, Ordem, Pendentes, Aprovadas, Reprovadas,ChaveFunc WSSEND RequestData WSSERVICE RHRequest
Local lRet	    := .T.
Local aRet      := {}
Local cCpfCExt 	:= ''
Local cCodMat
Local cCodFil
Local lGetPage 	:= Iif(CurrentPage == Nil, .T., .F.)

//O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
//Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
    cGSP := "3"
EndIf
	
   DEFAULT Self:MyRequest   := 1
   DEFAULT Self:CurrentPage := 1
   DEFAULT Self:FilterField := ""
   DEFAULT Self:FilterValue := ""

   DEFAULT Self:Ordem      := "crescente"
   DEFAULT Self:Pendentes  := .T.
   DEFAULT Self:Aprovadas  := .T.
   DEFAULT Self:reprovadas := .T.
   DEFAULT ::ChaveFunc := ""
	
	If Self:RequestType == 'H'	//Vagas Externas
		cCodFil		:= ''
		cCodMat		:= '' // Candidato Externo é identificado pelo CPF
		cCpfCExt	   := Self:ParticipantId
	Else 
		If !Empty(Self:ParticipantId)
			If Participant(Self:ParticipantId,aRet,,Self:EnrolmentID)
				cCodMat:= aRet[1]
				cCodFil:= aRet[3]
			Else
				SetSoapFault("GetRequest", STR0005)	
				Return .F.
			EndIf                                  
		EndIf
	EndIf                                  

#IFDEF TOP
	Self:FilterValue := IIF(Self:FilterField == "RH3_DTSOLI", DTOS(CTOD(Self:FilterValue)), Self:FilterValue)
#ENDIF 
    
	If Self:MyRequest == 1
		If Self:RequestType == 'H'	//Vagas Externas
			Self:RequestData:ListOfRequest := fGetMyReqExt(cCpfCExt, Self:RequestType, Self:CurrentPage,	Self:FilterField, Self:FilterValue)
			Self:RequestData:PagesTotal 	:= Ceiling(fGetMyReqExt(cCpfCExt, Self:RequestType, NIL, 		Self:FilterField, Self:FilterValue, .T.) / PAGE_LENGTH)
		Else
			Self:RequestData:ListOfRequest := fGetMyReq(cCodFil, cCodMat, Self:RequestType, Iif(lGetPage,0,Self:CurrentPage), Self:FilterField, Self:FilterValue, .F., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas)
			Self:RequestData:PagesTotal 	:= Ceiling(fGetMyReq(cCodFil, cCodMat, Self:RequestType, NIL, 	  Self:FilterField, Self:FilterValue, .T., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas) / PAGE_LENGTH)
		EndIf
	Else
      If Self:MyRequest == 4 // Gestao Publica - solicitacoes no workflow
         Self:RequestData:ListOfRequest := fGetGSPReqWKF(cCodFil, cCodMat, Self:RequestType, Self:CurrentPage, Self:FilterField, Self:FilterValue,,::ChaveFunc)
         Self:RequestData:PagesTotal    := Ceiling(fGetGSPReqWKF(cCodFil, cCodMat, Self:RequestType, NIL, Self:FilterField, Self:FilterValue, .T.,::ChaveFunc) / PAGE_LENGTH)
      Else
         If cGSP == '3' // Gestao Publica - MP
            Self:RequestData:ListOfRequest := fGetGSPAllReq(cCodFil, cCodMat, Self:RequestType, Self:CurrentPage, Self:FilterField, Self:FilterValue, .F., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas,::ChaveFunc)
            Self:RequestData:PagesTotal    := Ceiling(fGetGSPAllReq(cCodFil, cCodMat, Self:RequestType, NIL, Self:FilterField, Self:FilterValue, .T., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas,::ChaveFunc) / PAGE_LENGTH)
         Else   
			Self:RequestData:ListOfRequest := fGetAllReq(cCodFil, cCodMat, Self:RequestType, Iif(lGetPage,0,Self:CurrentPage), Self:FilterField, Self:FilterValue, .F., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas)
            Self:RequestData:PagesTotal    := Ceiling(fGetAllReq(cCodFil, cCodMat, Self:RequestType, NIL, Self:FilterField, Self:FilterValue, .T., Self:Ordem, Self:Pendentes, Self:Aprovadas, Self:Reprovadas) / PAGE_LENGTH)
         EndIf         		
    	EndIf	
	EndIf
	
Return lRet


Static Function fGetGSPAllReq( cBranch, cRegistration, cRequestType, nPage, cFilterField, cFilterValue, lCount, cOrdem, lPendentes, lAprovadas, lReprovadas,cKey)
Local aArea     := GetArea()
Local cQuery    := GetNextAlias()
Local cWhere    := "%%"
Local nSkips    := 0
Local cStatus   := ""
Local xReturn

Local cFields

DEFAULT cKey := ""
Default lCount  := .F.
   
  cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM, RH3_WKFAPV, RH3_WKFETP") + "%"
  If lPendentes
     cStatus := "'1','4','5'"
  EndIf  
  If lAprovadas
     If !empty(cStatus)
         cStatus += ","
     EndIf     
     cStatus += "'2'"
  EndIf  
  If lReprovadas
     If !empty(cStatus)
         cStatus += ","
     EndIf     
     cStatus += "'3'"
  EndIf  

  If lCount
      xReturn:= 0
  Else
      xReturn:= {}
  EndIf


  //Verifica se o usuario e o primeiro ou segundo responsavel em algum departamento
  BEGINSQL ALIAS cQuery
        SELECT
            COUNT(*) AS REGISTROS
        FROM
            %Table:SQB% SQB
        WHERE SQB.%notDel%                         AND 
             (SQB.QB_FILRESP = %exp:cBranch%        AND 
              SQB.QB_MATRESP = %exp:cRegistration% ) OR
             (SQB.QB_FILRSP2 = %exp:cBranch%        AND 
              SQB.QB_MATRSP2 = %exp:cRegistration% ) 
  ENDSQL

  If (cQuery)->REGISTROS > 0 
     (cQuery)->(dbCloseArea())  
 
	  //Busca solicitacoes da equipe
      
	  If empty(cKey)
         cWhere := "% AND RH3.RH3_MAT = '" +cRegistration + "'"
      Else
         cWhere := "% AND RH3.RH3_KEYINI LIKE '" + cKey + "%'"
      EndIf
	  
	  If !Empty(cFilterField) .AND. !Empty(cFilterValue)
          If !(Substr(cFilterField,1,1) == "@")
              cWhere += " AND RH3." + cFilterField + " LIKE '%" + cFilterValue + "%'"
          EndIf
      EndIf
    
      If !empty(cStatus)
         cWhere += " AND RH3.RH3_STATUS IN (" + cStatus + ") "
      Endif  
    
      If !lCount  
          If cOrdem == "decrescente"
              cWhere += " ORDER BY RH3.RH3_DTSOLI DESC, RH3.RH3_CODIGO "
          Else
              cWhere += " ORDER BY RH3.RH3_DTSOLI, RH3.RH3_CODIGO "
          EndIf
      EndIf  
      cWhere += "%"
    
      BEGINSQL ALIAS cQuery
            SELECT
                %Exp:cFields%
            FROM
                %Table:RH3% RH3
            WHERE 
                NOT (RH3_FILINI = %exp:cBranch%        AND 
                     RH3_MATINI = %exp:cRegistration% ) AND
                RH3.%notDel%
                %Exp:cWhere%
      ENDSQL
    
      If lCount
          xReturn+= (cQuery)->REGISTROS
      Else
          While !(cQuery)->(Eof()) .AND.;
                Len(xReturn) < PAGE_LENGTH
       
                If nSkips < ((nPage-1) * PAGE_LENGTH)
                    nSkips++
                Else
                    If aScan( xReturn, {|x| AllTrim( x:Code ) == AllTrim( (cQuery)->RH3_CODIGO ) } ) == 0
                        aAdd(xReturn, fBuildRequest(cQuery))        
                    EndIf
                EndIf
        
                (cQuery)->(dbSkip())
           EndDo
      EndIf 
        
     (cQuery)->(dbCloseArea())
  EndIf  
    
 RestArea(aArea)

Return xReturn


Static Function fGetGSPReqWKF(cBranch, cRegistration, cRequestType, nPage, cFilterField, cFilterValue, lCount,cKey)
Local aArea     := GetArea()
Local cQuery    := GetNextAlias()
Local cWhere    := "%%"
Local nSkips    := 0
Local xReturn
Local cFields
Default lCount  := .F.
Default  cKey	:= ""
    
  cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM, RH3_WKFAPV, RH3_WKFETP") + "%"

  If lCount
      xReturn:= 0
  Else
      xReturn:= {}
  EndIf

  
  cWhere := "% AND RH3.RH3_MATAPR = '" + cRegistration + "' AND RH3.RH3_FILAPR = '" + cBranch + "'"
  If !Empty(cFilterField) .AND. !Empty(cFilterValue)
      If !(Substr(cFilterField,1,1) == "@")
          cWhere += " AND RH3." + cFilterField + " LIKE '%" + cFilterValue + "%'"
      EndIf
  EndIf
  cWhere += "%"


  BEGINSQL ALIAS cQuery
        SELECT
            %Exp:cFields%
        FROM
            %Table:RH3% RH3
        WHERE 
            NOT (RH3_FILINI = %exp:cBranch%        AND 
                 RH3_MATINI = %exp:cRegistration% ) AND
            RH3.%notDel%
            %Exp:cWhere%
  ENDSQL

        If lCount
            xReturn+= (cQuery)->REGISTROS
        Else
            While !(cQuery)->(Eof()) .AND.;
                  Len(xReturn) < PAGE_LENGTH
    
                If nSkips < ((nPage-1) * PAGE_LENGTH)
                    nSkips++
                Else
                    If aScan( xReturn, {|x| AllTrim( x:Code ) == AllTrim( (cQuery)->RH3_CODIGO ) } ) == 0
                        aAdd(xReturn, fBuildRequest(cQuery))            
                    EndIf
                EndIf
    
                (cQuery)->(dbSkip())
            EndDo
        EndIf 
        
 (cQuery)->(dbCloseArea())

 RestArea(aArea)

Return xReturn


Static Function fGetAllReq(cBranch, cRegistration, cRequestType, nPage, cFilterField, cFilterValue, lCount, cOrdem, lPendentes, lAprovadas, lReprovadas)
	Local aArea	   	 := GetArea()
	Local aDeptos	 := {}
	Local aVisChav	 := {}
	Local cChaveLike := ""
	Local cChvLike   := ""
	Local cFields
	Local cFilSQB	 := ""
	Local cQuery	 := GetNextAlias()
	Local cRD4Alias  := "QRD4"
	Local cSQBAlias  := "QSQB"
    Local cStatus    := ""
    Local cTipoOrg   := ""
	Local cVisao	 := ""
	Local cWhere	 := ""
	Local lQryResp	 := .F.
	Local nCount
	Local nPos	 	 := 0
	Local nPosVis 	 := 0
	Local nSkips 	 := 0
	Local xReturn
	Local cFldSQB := '% SQB.QB_DEPTO %'
	Default lCount	 := .F.
	
	cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM") + "%"
    If lPendentes
       cStatus := "'1','4','5'"
    EndIf  
    If lAprovadas
      If !empty(cStatus)
          cStatus += ","
      EndIf     
      cStatus += "'2'"
    EndIf  
    If lReprovadas
      If !empty(cStatus)
          cStatus += ","
      EndIf     
      cStatus += "'3'"
    EndIf  

	If lCount
		xReturn:= 0
	Else
		xReturn:= {}
	EndIf

    cWhere := "%"
	If (!Empty(cRequestType))
		cWhere += " AND RH3.RH3_TIPO = '" + cRequestType + "'"
	EndIf
    If !empty(cStatus)
        cWhere += " AND RH3.RH3_STATUS IN (" + cStatus + ") "
    Endif  

    If !lCount  
       If cOrdem == "decrescente"
           cWhere += " ORDER BY  " +  "RH3." + IIF(EMPTY(cFilterField),"RH3_CODIGO",cFilterField)  + " DESC" 
       Else
           cWhere += " ORDER BY  " +  "RH3." + IIF(EMPTY(cFilterField),"RH3_CODIGO",cFilterField)
       EndIF
    EndIf  
    cWhere += "%"

	BEGINSQL ALIAS cQuery
		SELECT 
			DISTINCT RH3_VISAO,RH3_DTSOLI, RH3_CODIGO
		FROM
			%table:RH3% RH3
		WHERE
			RH3.%notDel%
			%exp:cWhere%
	ENDSQL

	While !(cQuery)->(Eof()) 	
		lQryResp := .F.
        //Verifica se ja foi efetuado busca para a visao para nao refazer o processo a cada solicitacao na tabela
		If ( ( nPosVis := aScan( aVisChav, { |aVisChav| aVisChav[1] == (cQuery)->RH3_VISAO } ) ) == 0 )
			//Faz validacao do modo de acesso do Departamento
			//Compartilhado: nao faz filtro da filial do SRA e traz funcionarios do departamento
			//Exclusivo: faz filtro da filial do SRA de acordo com a filial do responsavel do departamento
			If Empty( xFilial("SQB") )
				cFilSQB := "%'" + xFilial("SQB") + "'%"
			Else
				cFilSQB := "%'" + xFilial( 'SQB', cBranch ) + "'%"
			EndIf
			cTipoOrg := ""
			TipoOrg(@cTipoOrg, (cQuery)->RH3_VISAO)
			
			If cTipoOrg == "0"
	            //Carrega a estrutura de departamentos
				aDeptos	:= fEstrutDepto(cBranch)
				
				If SQB->(FieldPos("QB_KEYINI"))>0
					cFldSQB := '% SQB.QB_DEPTO, SQB.QB_KEYINI %'
				EndIf
				
				//Busca as chaves dos departamentso que o funcionario e' responsavel para verificar
				//todos os departamentos abaixo do nivel hierarquico da chave
		        BeginSQL ALIAS cSQBAlias
					SELECT %Exp:cFldSQB%
					FROM %table:SQB% SQB
					WHERE SQB.QB_FILIAL = %exp:cFilSQB% 	AND 
					      SQB.QB_FILRESP = %exp:cBranch% 	AND 
				      	  SQB.QB_MATRESP = %exp:cRegistration% 	AND
				      	  SQB.%notDel%            
		        EndSQL
	
			    //Monta o filtro da instrucao Like de todos os departamentos que o funcionario e' o responsavel
			    //Se nao for responsavel por nenhum, nao ira trazer de nenhum departamento
			    While (cSQBAlias)->( !Eof() ) 
					If ( nPos := aScan( aDeptos, { |aDeptos| aDeptos[1] == (cSQBAlias)->QB_DEPTO } ) ) > 0
						If SQB->(FieldPos("QB_KEYINI"))>0
				        	cChvLike 	+= " RH3_KEYINI LIKE '" + ALLTRIM((cSQBAlias)->QB_KEYINI) + "%' OR"
				        Else
				        	cChvLike 	+= " RH3_KEYINI LIKE '" + AllTrim( aDeptos[nPos][5] ) + "%' OR"
				        EndIf
			        EndIf
			        lQryResp	:= .T.
			        (cSQBAlias)->( dbSkip() )
			   	End While
			   	If lQryResp
			   		cChaveLike := "% ("
			   		cChaveLike += SubStr( cChvLike, 1, Len(cChvLike)-3 )
			   		cChaveLike += ") %"
			   	Else
			   		cChaveLike := "% RH3_KEYINI = 'ZZZZZ' %"
			   	EndIf
	
				aAdd(aVisChav, { (cQuery)->RH3_VISAO, cChaveLike } )		
				(cSQBAlias)->(dbCloseArea())	
	 			
	        ElseIf cTipoOrg $ "1*2"
		        cVisao := "%'" + (cQuery)->RH3_VISAO + "'%"
				
				//Busca as chaves dos departamentso que o funcionario e' responsavel para verificar
				//todos os departamentos abaixo do nivel hierarquico da chave
		        BeginSQL ALIAS cRD4Alias
					SELECT RD4SUP.RD4_CHAVE 
					FROM %table:SQB% SQB
					INNER JOIN %table:RD4% RD4SUP ON RD4SUP.RD4_CODIDE = SQB.QB_DEPTO
					WHERE RD4SUP.RD4_CODIGO = %exp:cVisao% AND
				      	  RD4SUP.RD4_FILIAL = %xFilial:RD4% AND
				      	  SQB.QB_FILRESP = %exp:cBranch% 	AND 
				      	  SQB.QB_MATRESP = %exp:cRegistration% 	AND
				      	  SQB.QB_FILIAL  = %exp:cFilSQB% 	AND
				      	  RD4SUP.%notDel%                   AND
				      	  SQB.%notDel%            
		        EndSQL
		
		      //Monta o filtro da instrucao Like de todos os departamentos que o funcionario e' o responsavel
		      //Se nao for responsavel por nenhum, nao ira trazer de nenhum departamento
		      While (cRD4Alias)->( !Eof() ) 
		            cChvLike 	+= " RH3_KEYINI LIKE '" + AllTrim( (cRD4Alias)->RD4_CHAVE ) + "%' OR"
		            lQryResp	:= .T.
		            (cRD4Alias)->( dbSkip() )
		   		End While
		   		If lQryResp
		   			cChaveLike := "% ("
		   			cChaveLike += SubStr( cChvLike, 1, Len(cChvLike)-3 )
		   			cChaveLike += ") %"
		   		Else
		   			cChaveLike := "% RH3_KEYINI = 'ZZZZZ' %"
		   		EndIf
		
				aAdd(aVisChav, { (cQuery)->RH3_VISAO, cChaveLike } )
		
				(cRD4Alias)->(dbCloseArea())	
		    EndIf
	    EndIf
		(cQuery)->(DBSkip())
	EndDo


	(cQuery)->(dbCloseArea())	


	If !Empty(cFilterField) .AND. !Empty(cFilterValue)
		If !(Substr(cFilterField,1,1) == "@")
			cWhere := "%AND RH3." + cFilterField + " LIKE '%" + cFilterValue + "%'%"
		EndIf
	EndIf
	
	For nCount:= 1 To Len(aVisChav)
		BEGINSQL ALIAS cQuery
			SELECT
				%Exp:cFields%
			FROM
				%Table:RH3% RH3
			WHERE 
				RH3_VISAO = %exp:aVisChav[nCount, 1]% AND 
				%exp:aVisChav[nCount, 2]% AND
				NOT (RH3_FILINI = %exp:cBranch% AND 
					 RH3_MATINI = %exp:cRegistration% ) AND
				RH3.%notDel%
				%Exp:cWhere%
		ENDSQL

		If lCount
			xReturn+= (cQuery)->REGISTROS
		Else
			If !(nPage == 0)
				While !(cQuery)->(Eof()) .AND.;
					  Len(xReturn) < PAGE_LENGTH
		
					If nSkips <	((nPage-1) * PAGE_LENGTH)
						nSkips++
					Else
						If aScan( xReturn, {|x| AllTrim( x:Code ) == AllTrim( (cQuery)->RH3_CODIGO ) } ) == 0
							aAdd(xReturn, fBuildRequest(cQuery))			
						EndIf
					EndIf
		
					(cQuery)->(dbSkip())
				EndDo
			Else
				While !(cQuery)->(Eof())
					aAdd(xReturn, fBuildRequest(cQuery))
					(cQuery)->(dbSkip())
				EndDo
			EndIF
	    EndIf 
	    
	    (cQuery)->(dbCloseArea())
	Next

	RestArea(aArea)
Return xReturn

Static Function fGetReqItems(cBranch, cCode)
	Local aArea:= GetArea()
	Local aItems:= {}
	Local cQuery:= GetNextAlias()
	
	cBranch:= xFilial("RH4", cBranch)	

	BEGINSQL ALIAS cQuery
		SELECT 
			RH4.RH4_FILIAL,
			RH4.RH4_CODIGO,
			RH4.RH4_ITEM,
			RH4.RH4_CAMPO,
			RH4.RH4_VALANT,
			RH4.RH4_VALNOV
		FROM
			%table:RH4% RH4
		WHERE
			RH4.RH4_FILIAL = %exp:cBranch% AND
			RH4.RH4_CODIGO = %exp:cCode% AND
			RH4.%notDel%
	ENDSQL

	While !(cQuery)->(Eof())
		oItem:=	WsClassNew("TRequestItem")
		oItem:Branch			:= (cQuery)->RH4_FILIAL
		oItem:RequestCode		:= Alltrim((cQuery)->RH4_CODIGO)
		oItem:FieldName			:= Alltrim((cQuery)->RH4_CAMPO)
		oItem:FieldDescription	:= Alltrim(RetTitle((cQuery)->RH4_CAMPO))
		oItem:PreviousValue		:= Alltrim((cQuery)->RH4_VALANT)
		oItem:NewValue			:= Alltrim((cQuery)->RH4_VALNOV)
		oItem:Sequence			:= (cQuery)->RH4_ITEM
                              
		If Empty(oItem:FieldDescription)
			If oItem:FieldName == "TMP_NOME"
				oItem:FieldDescription := STR0008 //"Nome"
			EndIf

			//Vagas internas
			If oItem:FieldName == "TMP_VAGA"
				oItem:FieldDescription := "Cod. Vaga" //"Cod. Vaga"
			EndIf			
			If oItem:FieldName == "TMP_DESC"
				oItem:FieldDescription := "Descricao" //"Descricao"
			EndIf
		EndIf
		
		Aadd(aItems, oItem)
		
		(cQuery)->(dbSkip())
	EndDo
	
    (cQuery)->(dbCloseArea())

	RestArea(aArea)
Return aItems


Static Function fBuildRequest(cQueryAlias)
	Local cAliasRGK	  := ""
	Local cFilApr	  := ""
	Local cMatApr	  := ""
	Local nPos
	Local oRequest    := WSClassNew("TRequest")
	Local aBoxStatus  := RetSx3Box( Posicione("SX3", 2, "RH3_STATUS", "X3CBox()" ),,, 1 )	
	Local aPages      := {{"2", "W_PWES01.APW"},;
							  {"3", "W_PWSA112.APW"},;  
     			            {"4", "W_PWSA141.APW"},; 
					        {"5", "W_PWSA112.APW"},; 
             				{"6", "W_PWSA131.APW"},; 
			             	{"7", "W_PWSA121.APW"},; 
					        {"8", "W_PWSA161.APW"},; 
                            {"9", ""               },;
				            {"A", "W_PWSA223.APW"},;
            				{"B", "W_PWSA102.APW"},;
                            {"H", ""               },;
                            {"N", "W_PWSA511.APW"},;
                            {"O", "W_PWSA521.APW"},;
                            {"P", "W_PWSA531.APW"},;
                            {"Q", "W_PWSA541.APW"},;
                            {"R", "W_PWSA551.APW"},;
                            {"S", "W_PWSA561.APW"},;
                            {"T", "W_PWSA571.APW"},;
							{"Z", "W_PWSA401.APW"},;
                         }

    //O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
    //Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
    Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
    If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
       cGSP := "3"
    EndIf

	
	oRequest:Branch				   := (cQueryAlias)->RH3_FILIAL
	oRequest:Code					   := (cQueryAlias)->RH3_CODIGO
	oRequest:Registration		   := (cQueryAlias)->RH3_MAT
	oRequest:RequestDate			   := StoD((cQueryAlias)->RH3_DTSOLI)
	oRequest:ResponseDate		   := StoD((cQueryAlias)->RH3_DTATEN)	

	oRequest:Status                  := WsClassNew("TRequestStatus")
	oRequest:Status:Code			   := (cQueryAlias)->RH3_STATUS
	oRequest:Status:Description	   := PorEncode(Alltrim(aBoxStatus[Ascan( aBoxStatus, { |aBox| aBox[2] = (cQueryAlias)->RH3_STATUS  } )][3]))
	
	oRequest:RequestType               := WsClassNew("TRequestType")
	oRequest:RequestType:Code		  := (cQueryAlias)->RH3_TIPO
	oRequest:RequestType:Description := PorEncode(AllTrim(fDesc("SX5", "JQ" + (cQueryAlias)->RH3_TIPO, "X5DESCRI()")))

	If ((nPos:= Ascan(aPages, { |aLink| aLink[1] == (cQueryAlias)->RH3_TIPO } )) > 0) 
		oRequest:RequestType:Link:= aPages[nPos, 2]
	Else
		oRequest:RequestType:Link:= ""
	EndIf
	
	oRequest:StarterLevel			:= (cQueryAlias)->RH3_NVLINI
	oRequest:StarterBranch			:= (cQueryAlias)->RH3_FILINI
	oRequest:StarterRegistration	:= (cQueryAlias)->RH3_MATINI
	oRequest:ApproverLevel			:= (cQueryAlias)->RH3_NVLAPR
	oRequest:ApproverBranch			:= (cQueryAlias)->RH3_FILAPR
	oRequest:ApproverRegistration	:= (cQueryAlias)->RH3_MATAPR

	If (cQueryAlias)->RH3_STATUS == "1"//Pendente para superior
		If ! Empty(Posicione('SRA',1,(cQueryAlias)->RH3_FILAPR+(cQueryAlias)->RH3_MATAPR,'RA_NOMECMP'))
			oRequest:ApproverName	:= Alltrim(SRA->RA_NOMECMP)
		Else
			oRequest:ApproverName	:= Alltrim(SRA->RA_NOME)
		EndIf
		
	ElseIf (cQueryAlias)->RH3_STATUS == "2"//Aprovada pelo RH
		oRequest:ApproverName	:= STR0028//RH
	ElseIf (cQueryAlias)->RH3_STATUS == "3"//Reprovada superior/RH
		If Empty( (cQueryAlias)->RH3_DTATEN )//Reprovada pelo superior
			cAliasRGK := GetNextAlias()
			BeginSql Alias cAliasRGK
				SELECT RGK.*
				FROM %table:RGK% RGK
				WHERE RGK.RGK_CODIGO = %exp:(cQueryAlias)->RH3_CODIGO% AND
				      RGK.RGK_OPERAC = '4' AND
				      RGK.%notDel%
			EndSql
			
			While !(cAliasRGK)->(Eof())
				cFilApr	  := (cAliasRGK)->RGK_FILAPR
				cMatApr	  := (cAliasRGK)->RGK_MATAPR
				(cAliasRGK)->(dbSkip())
			EndDo
			(cAliasRGK)->(dbCloseArea())

			If ! Empty(Posicione('SRA',1,cFilApr+cMatApr,'RA_NOMECMP'))
				oRequest:ApproverName	:= Alltrim(SRA->RA_NOMECMP)
			Else
				oRequest:ApproverName	:= Alltrim(SRA->RA_NOME)
			EndIf
			
		Else//Reprovada pelo RH
			oRequest:ApproverName	:= STR0028//RH
		EndIf
	ElseIf (cQueryAlias)->RH3_STATUS == "4"//Pendente RH
		oRequest:ApproverName	:= porencode(STR0029)//Aguardando Efetivacao do RH
	EndIf
	oRequest:Vision					:= (cQueryAlias)->RH3_VISAO
	oRequest:WFID					    := (cQueryAlias)->RH3_WFID
	oRequest:Source					:= (cQueryAlias)->RH3_ORIGEM
	oRequest:Observation			    := ""

   If cGSP == '3' // Gestao Publica - MP
      oRequest:WFAprov           := (cQueryAlias)->RH3_WKFAPV
      oRequest:WFStage           := (cQueryAlias)->RH3_WKFETP
   Else
      oRequest:WFAprov           := ""
      oRequest:WFStage           := ""
   EndIf 

	oRequest:Items 					:= fGetReqItems((cQueryAlias)->RH3_FILIAL, (cQueryAlias)->RH3_CODIGO)
Return oRequest


Static Function fGetMyReq(cBranch, cRegistration, cType, nPage, cFilterField, cFilterValue, lCount, cOrdem, lPendentes, lAprovadas, lReprovadas)
Local aArea		:= GetArea()
Local cRH3Alias	:= GetNextAlias()
Local cWhere    := "%"
Local cStatus   := ""
Local xReturn
Local cFields

//O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
//Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGSP := "3"
EndIf
	
	Default lCount := .F.
	
   If cGSP == '3' // Gestao Publica - RH
      cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM, RH3_WKFAPV, RH3_WKFETP") + "%"
   Else
    	cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM") + "%"
   EndIf
   
   If lPendentes
      cStatus := "'1','4','5'"
   EndIf  
   If lAprovadas
      If !empty(cStatus)
          cStatus += ","
      EndIf     
      cStatus += "'2'"
   EndIf  
   If lReprovadas
      If !empty(cStatus)
          cStatus += ","
      EndIf     
      cStatus += "'3'"
   EndIf  
         
	cWhere += "RH3.RH3_FILINI =  '" + xFilial("RH3", cBranch) + "'"
	
	//filtro por tipo de requisicao
	If !Empty(cType)
		cWhere += " AND RH3.RH3_TIPO =  '" + cType + "'"
	EndIf
	
	//filtro por matricula
	If !Empty(cRegistration)
		cWhere += " AND RH3.RH3_MATINI =  '" + cRegistration + "'"
	EndIf
	
	If !Empty(cFilterField) .AND. !Empty(cFilterValue)
		If !(Substr(cFilterField,1,1) == "@")
			cWhere += " AND RH3." + cFilterField + " LIKE '%" + cFilterValue + "%'"
		EndIf
	EndIf

   //filtro por status
   If !empty(cStatus)
      cWhere += " AND RH3.RH3_STATUS IN (" + cStatus + ") "
   Endif  

   //ordenamento
   If !lCount  
       If cOrdem == "decrescente"
           cWhere += " ORDER BY  " +  "RH3." + IIF(EMPTY(cFilterField),"RH3_CODIGO",cFilterField)  + " DESC" 
       Else
           cWhere += " ORDER BY  " +  "RH3." + IIF(EMPTY(cFilterField),"RH3_CODIGO",cFilterField)
       EndIf
   EndIf  

	cWhere += "%"
	
	BEGINSQL ALIAS cRH3Alias
		SELECT %exp:cFields%
		FROM %table:RH3% RH3
		WHERE RH3.%notDel% AND
		      %exp:cWhere%
	ENDSQL

	If lCount
		xReturn:= (cRH3Alias)->REGISTROS
	Else
		xReturn:= {}
		
		If nPage > 1
			DBSkip((nPage-1) * PAGE_LENGTH)
		EndIf
		
		If !(nPage == 0)
			While !(cRH3Alias)->(Eof()) .AND.;
				  Len(xReturn) < PAGE_LENGTH	
				AAdd(xReturn, fBuildRequest(cRH3Alias))
		
				(cRH3Alias)->(dbSkip())
			EndDo
		Else
			While !(cRH3Alias)->(Eof()) 
				AAdd(xReturn, fBuildRequest(cRH3Alias))
		
				(cRH3Alias)->(dbSkip())
			EndDo
		EndIf
	EndIf
    (cRH3Alias)->(dbCloseArea())
	           
	RestArea(aArea)
Return xReturn

/*
Candidatos Externos
*/
Static Function fGetMyReqExt(cCpfCExt, cType, nPage, cFilterField, cFilterValue, lCount)
	Local aArea			:= GetArea()
	Local cRH3Alias		:= GetNextAlias()
	Local xReturn
	Local cWhere		:= "%"
	Local cFields
	
	Default lCount		:= .F.
	
	cFields:= "%" + IIF(lCount, "COUNT(*) AS REGISTROS", "RH3_FILIAL, RH3_CODIGO, RH3_MAT, RH3_DTSOLI, RH3_DTATEN, RH3_STATUS, RH3_TIPO, RH3_NVLINI, RH3_FILINI, RH3_MATINI, RH3_NVLAPR, RH3_FILAPR, RH3_MATAPR, RH3_VISAO, RH3_WFID, RH3_ORIGEM") + "%"
    
    cWhere += "RH3.RH3_FILIAL =  '" + xFilial("RH3") + "'"    
	cWhere += " AND RH4.RH4_CAMPO = 'QG_CIC'"
	cWhere += " AND RH4.RH4_VALNOV = '" + cCpfCExt + "'"
	
	//filtro por tipo de requisicao
	If !Empty(cType)
		cWhere += " AND RH3.RH3_TIPO =  '" + cType + "'"
	EndIf
		
	If !Empty(cFilterField) .AND. !Empty(cFilterValue)
		If !(Substr(cFilterField,1,1) == "@")
			cWhere += " AND RH3." + cFilterField + " LIKE '%" + cFilterValue + "%'"
		EndIf
	EndIf

	cWhere += "%"
	
	BEGINSQL ALIAS cRH3Alias
			SELECT %exp:cFields%
			FROM %table:RH3% RH3
	  INNER JOIN %table:RH4% RH4
			  ON RH4.RH4_FILIAL = RH3.RH3_FILIAL
			 AND RH4.RH4_CODIGO = RH3.RH3_CODIGO 
			WHERE RH3.%notDel% AND
			      RH4.%notDel% AND
			      %exp:cWhere%
	ENDSQL

	If lCount
		xReturn:= (cRH3Alias)->REGISTROS
	Else
		xReturn:= {}
		
		If nPage > 1
			DBSkip((nPage-1) * PAGE_LENGTH)
		EndIf
		
		While !(cRH3Alias)->(Eof()) .AND.;
			Len(xReturn) < PAGE_LENGTH	
			AAdd(xReturn, fBuildRequest(cRH3Alias))
	
			(cRH3Alias)->(dbSkip())
		EndDo
	EndIf
	
    (cRH3Alias)->(dbCloseArea())
	           
	RestArea(aArea)
Return xReturn


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetRequestHistory³ Autor ³Flavio S. Correa  ³Data ³01.12.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de listagem das Solicitacoes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
WSMETHOD GetRequestHistory WSRECEIVE RequestId,ParticipantId,Branch WSSEND RequestHistory WSSERVICE RHRequest
	Local aArea		:= GetArea()
	Local lRet		:= .T.
	Local cAlias		:= "QRGK"
	Local cCodigo		:= ::RequestId
	Local nI			:= 1
	Local aSup			:= {}
	Local aOperacoes
  	Local aStatus 
   	Local nNivel
   	Local cFilApr
   	Local cMatApr
	Local cAliasRh4 := "QRH4"
	
	If Empty(cCodigo)
		SetSoapFault("GetRequestHistory",STR0006)	
		Return .F.
	EndIf

	::RequestHistory 					 		:= WsClassNew('TRequestHistory')
	::RequestHistory:ListOfReqHistory 			:= {}
	::RequestHistory:Code						:= cCodigo

	// Busca Solicitante
	BeginSql alias cAlias
		SELECT 	RH3.RH3_FILIAL,RH3.RH3_VISAO, RH3.RH3_MAT, RH3.RH3_FILINI, RH3.RH3_MATINI, RH3.RH3_TIPO, RH3.RH3_STATUS, RH3.RH3_NVLAPR, RH3.RH3_FILAPR, RH3.RH3_MATAPR
		FROM %table:RH3% RH3
		WHERE RH3.RH3_CODIGO = %exp:cCodigo% AND
		      RH3.%notDel%
	EndSql

	If !(cAlias)->(Eof())
		//somente o solicitante ou um dos aprovadores pode ver o historico
		If !Empty(::ParticipantId)
			If ::Branch+::ParticipantId != (cAlias)->RH3_FILIAL+(cAlias)->RH3_MAT .and. ::Branch+::ParticipantId != (cAlias)->RH3_FILAPR+(cAlias)->RH3_MATAPR
				If (cAlias)->RH3_TIPO $ "3|5"
					BeginSql alias cAliasRh4
						SELECT 	RH4.RH4_FILIAL, RH4.RH4_CODIGO, RH4.RH4_VALNOV
						FROM %table:RH4% RH4
						WHERE RH4.RH4_FILIAL = %exp:(cAlias)->RH3_FILIAL% AND
						RH4.RH4_CODIGO = %exp:cCodigo% AND
						RH4.RH4_CAMPO  = "RBT_DEPTO" AND
						RH4.%notDel%
					EndSql
					fAllSuperior((cAlias)->RH3_VISAO,(cAlias)->RH3_FILIAL,(cAlias)->RH3_MAT,@aSup,,,Alltrim((cAliasRh4)->RH4_VALNOV))
					(cAliasRh4)->(dbCloseArea())
				Else
					fAllSuperior((cAlias)->RH3_VISAO,(cAlias)->RH3_FILIAL,(cAlias)->RH3_MAT,@aSup)
				EndIf
				If Len(aSup) > 0
					If Ascan(aSup,{|x| x[1][1] == ::Branch .And. x[1][2] == ::ParticipantId}) <= 0
						SetSoapFault("GetRequestHistory",STR0038)//"Solicitação não encontrada para este usuário"
						(cAlias)->(dbCloseArea())
						Return .F.
					EndIf
				Else
					SetSoapFault("GetRequestHistory",STR0038)//"Solicitação não encontrada para este usuário"
					(cAlias)->(dbCloseArea())
					Return .F.
				EndIf
			EndIf
		EndIf
		aOperacoes:= RetSx3Box(Posicione("SX3", 2, "RH3_STATUS", "X3CBox()" ), NIL, NIL, 1)
				
		::RequestHistory:Branch					:= (cAlias)->RH3_FILIAL
		::RequestHistory:Registration			:= (cAlias)->RH3_MAT
		
		If ! Empty(Posicione('SRA',1,(cAlias)->RH3_FILIAL+(cAlias)->RH3_MAT,'RA_NOMECMP'))
			::RequestHistory:Name				  	:= Alltrim(SRA->RA_NOMECMP)
		Else 
			::RequestHistory:Name				  	:= Alltrim(SRA->RA_NOME)
		EndIf
		

	   	::RequestHistory:PetitionerBranch 		:= (cAlias)->RH3_FILINI
	   	::RequestHistory:PetitionerRegistration := (cAlias)->RH3_MATINI
	   
	   	If ! Empty(Posicione('SRA',1,(cAlias)->RH3_FILINI+(cAlias)->RH3_MATINI,'RA_NOMECMP'))
	   		::RequestHistory:PetitionerName			:= Alltrim(SRA->RA_NOMECMP)
	   	Else
	   		::RequestHistory:PetitionerName			:= Alltrim(SRA->RA_NOME)
	   	EndIf
	   													
	   

	   	::RequestHistory:TypeCode	  			:= (cAlias)->RH3_TIPO
	   	::RequestHistory:DescriptionType		:= PorEncode(AllTrim(fDesc("SX5", "JQ" + (cAlias)->RH3_TIPO, "X5DESCRI()")))

	   	::RequestHistory:StatusCode		 		:= (cAlias)->RH3_STATUS
		::RequestHistory:DescriptionStatus		:= PorEncode(Alltrim(aOperacoes[Ascan( aOperacoes, { |aBox| aBox[2] = (cAlias)->RH3_STATUS} )][3]))

      	nNivel                             := (cAlias)->RH3_NVLAPR
      	cFilApr                            := (cAlias)->RH3_FILAPR
      	cMATApr                            := (cAlias)->RH3_MATAPR
	EndIf
	(cAlias)->(dbCloseArea())
	
    // Busca Historico
	aOperacoes:= RetSx3Box(Posicione("SX3", 2, "RGK_OPERAC", "X3CBox()" ), NIL, NIL, 1)
   aStatus   := RetSx3Box(Posicione("SX3", 2, "RH3_STATUS", "X3CBox()" ), NIL, NIL, 1)
    	
	BeginSql alias cAlias
		SELECT RGK.*
		FROM %table:RGK% RGK
		WHERE RGK.RGK_CODIGO = %exp:cCodigo% AND
		      RGK.%notDel%
		ORDER BY RGK.RGK_CODIGO,RGK.RGK_SEQUEN
	EndSql
	
	While !(cAlias)->(Eof())
		aadd(::RequestHistory:ListOfReqHistory,wsClassNew("DataReqHistory"))

		::RequestHistory:ListOfReqHistory[nI]:Sequence	 		   		:= (cAlias)->RGK_SEQUENC
		::RequestHistory:ListOfReqHistory[nI]:ChangeDate   		  	 	:= StoD((cAlias)->RGK_DATA)
		::RequestHistory:ListOfReqHistory[nI]:ApproverBranch		  	:= (cAlias)->RGK_FILAPR
		::RequestHistory:ListOfReqHistory[nI]:ApproverRegistration		:= (cAlias)->RGK_MATAPR
		
		If ! Empty(Posicione('SRA',1,(cAlias)->RGK_FILAPR+(cAlias)->RGK_MATAPR,'RA_NOMECMP'))
			::RequestHistory:ListOfReqHistory[nI]:ApproverName				:= Alltrim(SRA->RA_NOMECMP)
		Else
			::RequestHistory:ListOfReqHistory[nI]:ApproverName				:= Alltrim(SRA->RA_NOME)
		EndIf
		
		::RequestHistory:ListOfReqHistory[nI]:ContentCode				:= (cAlias)->RGK_CODCON
		::RequestHistory:ListOfReqHistory[nI]:Content				    := Alltrim(ApdMsMm((cAlias)->RGK_CODCON))
		::RequestHistory:ListOfReqHistory[nI]:Operation					:= PorEncode(Alltrim(aOperacoes[Ascan( aOperacoes, { |aBox| aBox[2] = (cAlias)->RGK_OPERAC} )][3]))

		nI++
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

	
	If Len(::RequestHistory:ListOfReqHistory) == 0
		SetSoapFault("GetRequestHistory",STR0007)
		Return .F.
   Else 
       //Mostra no historico onde a solicitacao esta pendente
       If ::RequestHistory:StatusCode $ "1|4|5" 
          aadd(::RequestHistory:ListOfReqHistory,wsClassNew("DataReqHistory"))
        
          ::RequestHistory:ListOfReqHistory[nI]:Sequence            := str((val(::RequestHistory:ListOfReqHistory[nI - 1]:Sequence) + 1))
          ::RequestHistory:ListOfReqHistory[nI]:ChangeDate           := SToD("")
          ::RequestHistory:ListOfReqHistory[nI]:ApproverBranch       := ""
          ::RequestHistory:ListOfReqHistory[nI]:ApproverRegistration  := ""
          ::RequestHistory:ListOfReqHistory[nI]:ContentCode          := ""
          ::RequestHistory:ListOfReqHistory[nI]:Content              := ""
          ::RequestHistory:ListOfReqHistory[nI]:Operation            := STR0027 //"Pendente"
       
           If nNivel == 99
               ::RequestHistory:ListOfReqHistory[nI]:ApproverName            := PorEncode(Alltrim(aStatus[Ascan( aOperacoes, { |aBox| aBox[2] = "4"} )][3])) //"Aguardando efetivacao do RH"
           Else
               If nNivel == 98
                   ::RequestHistory:ListOfReqHistory[nI]:ApproverName        := PorEncode(Alltrim(aStatus[Ascan( aOperacoes, { |aBox| aBox[2] = "5"} )][3])) //"Aguardando aprovacao do RH"
               	Else

					::RequestHistory:ListOfReqHistory[nI]:ApproverBranch      := cFILAPR
                	::RequestHistory:ListOfReqHistory[nI]:ApproverRegistration := cMATAPR
                   	
                   	If ! Empty(Posicione('SRA',1,cFILAPR+cMATAPR,'RA_NOMECMP'))
                   		::RequestHistory:ListOfReqHistory[nI]:ApproverName        := Alltrim(SRA->RA_NOMECMP)
                   	Else 
                   		::RequestHistory:ListOfReqHistory[nI]:ApproverName        := Alltrim(SRA->RA_NOME)
                	EndIf  
                	 
            	EndIf
        	EndIf 
    	EndIf    
	EndIf
	
	RestArea(aArea)
Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    PutWorkflowVacProg ³ Autor ³Tatiane V. Matias³Data ³28.03.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Método que atualiza o ID do workflow da programacao de ferias ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
WSMETHOD PutIDWFRequest WSRECEIVE RequestId, WFData WSSEND WsNull WSSERVICE RHRequest
Local lRet   := .T.       
Local nField := 0

	dbSelectArea("RH3")
	RH3->( dbSetOrder(1) )

	If RH3->( dbSeek(xFilial("RH3") + ::RequestId ) )
		For nField := 1 to Len(::WFData:ListOfWorkFlow)
			If RH3->(FieldPos(::WFData:ListOfWorkFlow[nField]:FieldWF)) > 0
				If RecLock("RH3",.F.)
					&(::WFData:ListOfWorkFlow[nField]:FieldWF) := ::WFData:ListOfWorkFlow[nField]:ValueField
					MsUnLock()
				EndIf
			EndIf
		Next nField
	Else
		SetSoapFault("PutIDWFRequest", STR0003)
		lRet := .F.
	EndIf
	
	RH3->( DbCloseArea() )
Return lRet

Function GetSuperior(cFilFun, cMatFun, cVisao)
	Local cChave:= fBuscaChaveFuncionario(cFilFun, cMatFun, cVisao)
	Local aSuper

	cChave:= Left(cChave, Len(cChave)-3)
	
	While (aSuper == NIL) .AND. Len(cChave) > 0
		aSuper:= fGetEmployee(cVisao, cChave)
		
		If aSuper == NIL
			cChave:= Left(cChave, Len(cChave)-3)
		Else
			AAdd(aSuper, cChave)
			AAdd(aSuper, (len(cChave)/3)-1)			
		EndIf
	EndDo
Return aSuper

WSMETHOD AddVacationRequest	WSRECEIVE Request, VacationRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 := GetSX8Len()

	Self:Request:RequestType		:= WSClassNew("TRequestType")
	Self:Request:Status				:= WSClassNew("TRequestStatus")
	
	Self:Request:Code            := GetSX8Num("RH3", "RH3_CODIGO")	
	Self:Request:RequestType:Code	:= "B"	//Ferias
	Self:Request:Status:Code		:= "1"
	Self:Request:RequestDate      := dDataBase	
	Self:Request:StarterKey	      := fBuscaChaveFuncionario(	Self:Request:Branch,;
										      				        Self:Request:Registration,;
												    		        Self:Request:Vision)

	If Empty(Self:Request:ApproverRegistration)
		Self:Request:StarterLevel			:= 0
		Self:Request:Status:Code			:= "4"
		Self:Request:ResponseDate 			:= dDataBase
	Else
		Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
		Self:Request:Status:Code			:= "1"
		Self:Request:ResponseDate 	   		:= CTod("")
	EndIf                               								
		                               
	Begin Transaction
		nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddVacationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fAddVacationRequest(Self:VacationRequest, Self:Request:Code, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddVacationRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddVacationRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T. 

Function fAddVacationRequest(oVacationRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", oVacationRequest:Branch)
	Local aRegs		:={	{"R8_FILIAL",		oVacationRequest:Branch},;
						{"R8_MAT",  		oVacationRequest:Registration},;
						{"TMP_NOME",  		oVacationRequest:Name},;
						{"R8_DATAINI",		oVacationRequest:InitialDate},;
						{"R8_DATAFIM",		oVacationRequest:FinalDate},;
						{"R8_DURACAO",		AllTrim(Str(oVacationRequest:Days))},;
						{"TMP_ABONO",		oVacationRequest:PecuniaryAllowance},;
						{"TMP_1P13SL",		oVacationRequest:ThirteenthSalary1stInstall}}

	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				Reclock("RH4", .T.)	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())
			EndIf
		Next
	EndIf
Return nReturnCode

WSMETHOD GetDescription WSRECEIVE TableSearch, TableIndex, KeyField, FieldResponse WSSEND FieldDescription WSSERVICE RHRequest
Local lRet	:= .T.
Local cChave:= KeyField	
Local cDesc := ""	
Local cFilF	:= ""
Local nTamC	:= 0
Local nTamF	:= FWGETTAMFILIAL
Local lSP6 := .F.

//Efetua o tratamento de xFilial para a tabela SP6
If TableSearch == "SP6" 
	nTamC	:= TamSx3("P6_CODIGO")[1]
	cFilF	:= SubStr( KeyField, 1, nTamF )
	cChave  := xFilial( TableSearch, cFilF ) + SubStr( KeyField, nTamF + 1, nTamC )
	lSP6 := .T.
EndIf
cDesc := Alltrim(Posicione(TableSearch,val(TableIndex),cChave,FieldResponse))

If lSP6
	If SP6->P6_PREABO == "N"
		cDesc := ""
		lRet := .F.
	EndIF
EndIF

If cDesc == ""
	::FieldDescription := ""
Else
	::FieldDescription := cDesc
Endif
	
Return lRet

WSMETHOD RequestTraining	 WSRECEIVE Request, TrainingReservationRequest WSSEND WsNull WSSERVICE RHRequest
Local lRet		:= .T.
BEGIN TRANSACTION
	dbSelectArea("RA3")
	
	RecLock("RA3",.T.)
	RA3->RA3_FILIAL := TrainingReservationRequest:Branch
	RA3->RA3_MAT    := TrainingReservationRequest:Registration
	RA3->RA3_CURSO  := TrainingReservationRequest:CourseCode
	RA3->RA3_RESERV := "S"
	RA3->RA3_DATA   := dDataBase
	RA3->RA3_MEMINT := Request:Observation	
	//ApdMsMm(RA3->RA3_CODMEM,,,TrainingReservationRequest:Branch+TrainingReservationRequest:Registration+TrainingReservationRequest:CourseCode	,1,,,"RA#","RA3_CODMEM")
	
	RA3->(MsUnlock())
	RA3->(FkCommit())
END TRANSACTION
				
Return lRet

WSMETHOD ValidRequestTraining	 WSRECEIVE TrainingReservationRequest WSSEND HasRequest WSSERVICE RHRequest
Local lRet		:= .T.
Self:HasRequest:= .T.

dbSelectArea("RA3")
RA3->(dbSetOrder(1))

If RA3->(dbSeek(TrainingReservationRequest:Branch+TrainingReservationRequest:Registration+TrainingReservationRequest:CourseCode))
	While ! RA3->(Eof()) .AND. RA3->RA3_FILIAL+RA3->RA3_MAT+RA3->RA3_CURSO == TrainingReservationRequest:Branch+TrainingReservationRequest:Registration+TrainingReservationRequest:CourseCode   
		If Empty(RA3->RA3_TURMA) .AND. Empty(RA3->RA3_CALEND)
			Self:HasRequest:= .F.		
		EndIf
		RA3->(dbSkip())
	Enddo
EndIf	

Return lRet

WSMETHOD DelRequestTraining	 WSRECEIVE TrainingReservationRequest WSSEND HasRequest WSSERVICE RHRequest
Local lRet		:= .T.
Self:HasRequest:= .F.

DbSelectArea("RA3")
RA3->( DbSetOrder(1) )

If RA3->(DbSeek(TrainingReservationRequest:Branch+TrainingReservationRequest:Registration+TrainingReservationRequest:CourseCode))
	While ! RA3->(Eof()) .AND. RA3->RA3_FILIAL+RA3->RA3_MAT+RA3->RA3_CURSO == TrainingReservationRequest:Branch+TrainingReservationRequest:Registration+TrainingReservationRequest:CourseCode   
		If Empty(RA3->RA3_TURMA) .AND. Empty(RA3->RA3_CALEND)
			RecLock("RA3",.F.)
				RA3->(dbDelete())
			RA3->(MsUnlock())
			Self:HasRequest:= .T.			
		EndIf
		RA3->(dbSkip())
	Enddo
EndIf	

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fPosAI8³ Autor ³Renan Borges       ³ Data ³10/11/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o posicionamento na tabela AI8.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Portal                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fPosAI8(oRequest)
	Local aArea := GetArea()
	Local cPortal := "000006"
	dbSelectArea("AI8")
	dbSetOrder(4)
	
	If (RH3->RH3_TIPO == "B") 	// Ferias
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA100A.APW") 
	ElseIf (RH3->RH3_TIPO == "A") 	// Treinamento
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA220.APW") 		//Retorno HttpSession->aInfRotina
	ElseIf (RH3->RH3_TIPO == "B") 	// Ferias
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA100A.APW") 		//Retorno HttpSession->aInfRotina
	ElseIf (RH3->RH3_TIPO == "4") 	// Transferencia
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA140.APW") 		//Retorno HttpSession->aInfRotina
	ElseIf (RH3->RH3_TIPO == "6") 	// Desligamento
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA130.APW") 		//Retorno HttpSession->aInfRotina
	ElseIf (RH3->RH3_TIPO == "7") 	// Acao Salarial
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA120.APW") 		//Retorno HttpSession->aInfRotina)
	ElseIf (RH3->RH3_TIPO == "8") 	// Justificativa
		DbSeek(xFilial("AI8") + cPortal + "W_PWSA160.APW") 		//Retorno HttpSession->aInfRotina
	ElseIf (RH3->RH3_TIPO == "N")   // Gestao Publica - Alteracao de Jornada
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA510.APW")      //Retorno HttpSession->aInfRotina
   ElseIf (RH3->RH3_TIPO == "O")   // Gestao Publica - Saldo de Ferias
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA520.APW")      //Retorno HttpSession->aInfRotina
   ElseIf (RH3->RH3_TIPO == "P")   // Gestao Publica - Programacao de Ferias
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA530.APW")      //Retorno HttpSession->aInfRotina
   ElseIf	(RH3->RH3_TIPO == "Q")   // Gestao Publica - Diaria
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA540.APW")      //Retorno HttpSession->aInfRotina
   ElseIf (RH3->RH3_TIPO == "R")   // Gestao Publica - Licenca e Afastamento
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA550.APW")      //Retorno HttpSession->aInfRotina
   ElseIf (RH3->RH3_TIPO == "S")   // Gestao Publica - Certidao Funcional
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA560.APW")      //Retorno HttpSession->aInfRotina
   ElseIf (RH3->RH3_TIPO == "T")   // Gestao Publica - Saldos de Dias de Folga
       DbSeek(xFilial("AI8") + cPortal + "W_PWSA570.APW")      //Retorno HttpSession->aInfRotina
   EndIf
   
	RestArea(aArea)
Return

WSMETHOD AddAttendControlRequest	WSRECEIVE Request, AttendControlRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local nSaveSX8 	:= GetSX8Len()
	Local aArea		:= GetArea()
	Local cRequest	:= Self:AttendControlRequest:codeRequest
	Local nOperation:= OPERATION_INSERT  
	
	RestArea(aArea)
	
	If Empty(cRequest)
	
		If !fValidMarc(Self:Request:StarterBranch,Self:Request:StarterRegistration,Self:AttendControlRequest:Date)
			SetSoapFault("AddAttendControlRequest", STR0037) //"Existem afastamentos registrados no sistema nesta data. Solicitação não foi incluída."
			Return .F.
		EndIf
	
		Self:Request:RequestType		:= WSClassNew("TRequestType")
		Self:Request:Status				:= WSClassNew("TRequestStatus")
		
		Self:Request:Code            	:= GetSX8Num("RH3", "RH3_CODIGO")	
		Self:Request:RequestType:Code	:= "Z"	//Marcação de Ponto
		Self:Request:Status:Code		:= "1"
		Self:Request:RequestDate      	:= dDataBase	
		Self:Request:StarterKey	      	:= fBuscaChaveFuncionario(	Self:Request:Branch,;
											      				    Self:Request:Registration,;
													    		    Self:Request:Vision)
		
		If Empty(Self:Request:ApproverRegistration)
			Self:Request:StarterLevel			:= 0
			Self:Request:Status:Code			:= "4"
			Self:Request:ResponseDate 			:= dDataBase
		Else
			Self:Request:StarterLevel			:= Self:Request:ApproverLevel+1
			Self:Request:Status:Code			:= "1"
			Self:Request:ResponseDate 	   		:= CTod("")
		EndIf
	Else
		nOperation := OPERATION_UPDATE
		Self:Request := fGetRequest(Self:Request:Branch, cRequest)
	EndIf                               								
		                               
	Begin Transaction
		If nOperation == OPERATION_INSERT
			nReturnCode:= fPutRequest(Self:Request, OPERATION_INSERT)
			If nReturnCode > 0
				SetSoapFault("AddAttendControlRequest", STR0003)
				Break
			EndIf
		EndIf

		nReturnCode:= fAddAttendControlRequest(Self:AttendControlRequest, Self:Request:Code, nOperation)
		If nReturnCode > 0
			SetSoapFault("AddAttendControlRequest", STR0003)
			Break
		EndIf

		nReturnCode:= fPutHistory(Self:Request, OPERATION_INSERT)
		If nReturnCode > 0
			SetSoapFault("AddAttendControlRequest", STR0003)
			Break
		EndIf
	
	End Transaction

	If nReturnCode == 0
		//Grava a solicitação na tabela auxiliar
		DbSelectArea("RS3")
		DbSetOrder(1)
		If nOperation == OPERATION_INSERT
			RecLock("RS3",.T.)
			RS3_FILIAL	:= Self:AttendControlRequest:Branch
			RS3_CODIGO	:= Self:Request:Code
			RS3_MAT		:= Self:AttendControlRequest:Registration
			RS3_DATA	:= CtoD(Self:AttendControlRequest:Date)
			RS3_HORA	:= Val(StrTran(Self:AttendControlRequest:Hour,":","."))
			RS3_JUSTIF	:= Self:AttendControlRequest:Observation
			RS3_STATUS	:= "0"
			MsUnLock()
		Else //Altera apenas hora e/ou justificativa
			If DbSeek(Self:AttendControlRequest:Branch + Self:Request:Code + Self:AttendControlRequest:Registration)
				RecLock("RS3",.F.)
				RS3_HORA	:= Val(StrTran(Self:AttendControlRequest:Hour,":","."))
				RS3_JUSTIF	:= Self:AttendControlRequest:Observation
				RS3_STATUS	:= "0"
				MsUnLock()
			EndIf
		EndIf
			
		While (GetSx8Len() > nSaveSx8)
			ConfirmSX8()
		EndDo
		WFSolicPortal(OPERATION_INSERT, Self:Request:Code, Nil, Self:Request:Branch)
	Else
		Return .F.
	EndIf		
Return .T.

WSMETHOD DelAttendControlRequest	WSRECEIVE Request, AttendControlRequest WSSEND WsNull WSSERVICE RHRequest
	Local nReturnCode
	Local aArea		:= GetArea()
	Local cRequest	:= Self:AttendControlRequest:codeRequest
	
	RestArea(aArea)
	
	Self:Request := fGetRequest(Self:Request:Branch, cRequest)

	Begin Transaction
		DbSelectArea("RH3")
		DbSetOrder(1)
		If DbSeek(Self:Request:Branch + Self:Request:Code)
			If RH3->RH3_STATUS <> '2' 
				RecLock("RH3",.F.)
				RH3->(dbDelete())
				RH3->(MsUnlock())
				
				DbSelectArea("RH4")
				DbSetOrder(1)
				If DbSeek(Self:Request:Branch + Self:Request:Code)
					While RH4->(!Eof() .and. RH4_FILIAL + RH4_CODIGO == Self:Request:Branch + Self:Request:Code )
						RecLock("RH4",.F.)
						RH4->(DbDelete())
						RH4->(MsUnLock())
						RH4->(DbSkip())
					EndDo
				EndIf
				
				DbSelectArea("RS3")
				DbSetOrder(1)
				If DbSeek(Self:Request:Branch + Self:Request:Code)
					RecLock("RS3",.F.)
					RS3->(DbDelete())
					RS3->(MsUnLock())
					RS3->(DbSkip())					
				EndIf
			Else
				SetSoapFault("DelAttendControlRequest", STR0036) //"Solicitação já foi aprovada. Não poderá ser excluída."
				Return .F.
			EndIf
		EndIf
	End Transaction

Return .T.

Function fAddAttendControlRequest(oAttendControlRequest, cRequestCode, nOperation)	
	Local nReturnCode := 0
	Local nCount
	Local nItem:= 0
	Local cFilRH4	:= xFilial("RH4", 		oAttendControlRequest:Branch)
	Local aRegs		:={	{"P8_FILIAL",		oAttendControlRequest:Branch},;
						{"P8_MAT",  		oAttendControlRequest:Registration},;
						{"TMP_NOME",  		oAttendControlRequest:Name},;				
						{"P8_DATA",  		oAttendControlRequest:Date},;			//Data da Marcação						
						{"P8_HORA",  		oAttendControlRequest:Hour},;			//Hora da Marcação
						{"P8_MOTIVRG", 		oAttendControlRequest:Observation}}		//Justificativa
																
	DBSelectArea("RH4")
	
	If nOperation == OPERATION_INSERT .or. nOperation == OPERATION_UPDATE
		For nCount:= 1 To Len(aRegs)
			If !Empty(aRegs[nCount, 2])
				If nOperation == OPERATION_INSERT
					Reclock("RH4", .T.)
				Else
					RH4->(DbSeek(cFilRH4+cRequestCode+AllTrim(STR(nItem+1))))
					RecLock("RH4",.F.)
				EndIf	
				RH4->RH4_FILIAL	:= cFilRH4
				RH4->RH4_CODIGO	:= cRequestCode
				RH4->RH4_ITEM	:= ++nItem
				RH4->RH4_CAMPO	:= aRegs[nCount, 1]
				RH4->RH4_VALNOV	:= aRegs[nCount, 2]
				RH4->(MsUnlock())
			EndIf
		Next
	EndIf
	
Return nReturnCode


//-------------------------------------------------------------------
/*/{Protheus.doc} fValidMarc()
Função que retorna se existem afastamentos na data solicitada
@author Leandro Drumond
@since 26/02/2015
@version 1.0
/*/
Static Function fValidMarc(cFil,cMat,cData)
Local aArea			:= GetArea()
Local lRet 			:= .T.
Local cAliasQuery 	:= GetNextAlias()
Local dData			:= CtoD(cData)

BEGINSQL ALIAS cAliasQuery
	SELECT COUNT(*) QTDAFAST
	FROM %table:SR8% SR8
	WHERE R8_FILIAL = %exp:cFil% AND
	R8_MAT = %exp:cMat% AND (
	( R8_DATAINI <= %exp:DtoS(dData)% AND R8_DATAFIM >= %exp:DtoS(dData)% ) OR
	( R8_DATAINI <= %exp:DtoS(dData)% AND R8_DATAFIM = %exp:DtoS(CtoD(''))% )
	) AND
	SR8.%notDel%
ENDSQL

If (cAliasQuery)->(QTDAFAST) > 0
	lRet := .F.
EndIf

(cAliasQuery)->(DbCloseArea())

RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fSuperior		 ³ Autor ³Flavio S. Correa    ³Data ³09/04/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna superior								    		 	³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function fAllSuperior(cVision,cFilFun,cMatFun,aSuperior,cFilSol,cMatSol,cDepto)
Local aArea			:= GetArea()
Local aDeptos 		:= fEstrutDepto(cFilFun)
Local cTypeOrg		:= ""
Local aTemp			:= {}
Local cQry			:= GetNextAlias()
Local cSra			:= ""
DEFAULT cFilSol := cFilFun
DEFAULT cMatSol := cMatFun
DEFAULT cDepto  := ""

If Empty(cDepto)
	cSra := "%"+RetFullName("SRA",cEmpAnt)+"%"
	BeginSql alias cQry
		SELECT RA_DEPTO
		FROM %Exp:cSra% SRA
		WHERE
		SRA.RA_MAT  	 = %exp:cMatFun%  AND
		SRA.RA_FILIAL  	 = %exp:cFilFun%  AND
		SRA.%notdel%
	EndSql

	If !(cQry)->(eof())
		cDepto := (cQry)->RA_DEPTO
	EndIf
	(cQry)->(dbclosearea())
EndIf

TipoOrg(@cTypeOrg, cVision)
aTemp := fBuscaSuperior(cFilFun, cMatFun, cDepto, aDeptos, cTypeOrg, cVision,,cFilSol,cMatSol)
If Len(aTemp) > 0
	If aTemp[1][4] <> 99
		aadd(aSuperior ,aTemp)
		emp := {}
		fAllSuperior(cVision,cFilFun,cMatFun,@aSuperior,aTemp[1][1],aTemp[1][2],cDepto)
	EndIf
EndIf

RestArea(aArea)
Return aSuperior