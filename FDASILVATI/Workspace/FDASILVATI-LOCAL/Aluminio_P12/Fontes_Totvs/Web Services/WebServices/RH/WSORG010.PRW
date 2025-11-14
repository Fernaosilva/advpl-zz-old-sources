#INCLUDE "WSORG010.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE PAGE_LENGTH 10

/******************************************************************************
                        WsClient_WsOrgStructure.prx
******************************************************************************/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSORG010  ³ Autor ³Tatiane Vieira Matias  ³ Data ³07.03.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Web Service responsavel pela Arquitetura Organizacional      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RH/Portais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ FNC            ³  Motivo da Alteracao           ³±± 
±±³Valdeci Lira  |17/07/08|150098          |Troca do Alias RGD para RGJ e   ³±± 
±±³              |        |                |RGG P/ RGK                      ³±±
±±³Tatiane Matias|20/12/10|00000023758/2010|Ajuste na paginação e filtro da ³±±
±±³              |        |                |lista de departamento quando não³±±
±±³              |        |                |utiliza visão.                  ³±±
±±³Gustavo M.    |20/03/12|00000006382/2012|Ajuste caso nao seja utilizado o³±±
±±³              |        |                |SigaOrg(Desligamento)           ³±±
±±³Marcelo Faria |18/04/12|P12 REQ.126/001 |Novo metodo para atualizar novo ³±±
±±³              |        |Portal Protheus |login unificado para o portal.  ³±±
±±³Allyson M.    |26/04/13|THBVDL          |-Ajuste em GetStructure() quando³±±
±±³              |        |                |TypeOrg for 0/2 p/ query fazer o³±±
±±³              |        |                |filtro na RA_FILIAL pela filial ³±±
±±³              |        |                |do funcionario responsavel pelo ³±±
±±³              |        |                |departamento.                   ³±±
±±³              |        |                |-Ajuste em fEstrutDepto() p/    ³±±
±±³              |        |                |filtrar o departamento da filial³±±
±±³              |        |                |do participante logado.         ³±±
±±³Allyson M.    |28/05/13|THH070          |-Ajuste em GetStructure(), na   ³±±
±±³              |        |                |busca do participante na RDZ, p/³±±
±±³              |        |                |validar filial do funcionario.  ³±±
±±³Allyson M.    |12/06/13|THH070          |Ajuste em fBuscaChaveFuncionario³±±
±±³              |        |                |na query do TipoOrg = 2, para   ³±±
±±³              |        |                |buscar a chave pelo departamento³±±
±±³              |        |                |e visao.                        ³±±
±±³Allyson M.    |01/07/13|THMXBY          |Ajuste em GetStructure() quando ³±±
±±³              |        |                |TypeOrg for 2 p/ query efetuar o³±±
±±³              |        |                |filtro correto de todos os de-  ³±±
±±³              |        |                |partamentos que estao abaixo do ³±±
±±³              |        |                |nivel hierarquico dos departa-  ³±±
±±³              |        |                |mentos que o funcionario e' o   ³±±
±±³              |        |                |responsavel.                    ³±±
±±³Allyson M.    |05/07/13|THMXBY          |Ajuste em GetStructure() para   ³±±
±±³              |        |                |evitar listar os funcionarios em³±±
±±³              |        |                |duplicidade.                    ³±±
±±³Marcelo Faria |20/08/13|Projeto GSP     |Novo metodo para montagem da    ³±±
±±³              |        |M_RH001         |estrutura hierarq. para o depto.³±±
±±³Allyson M.    |06/03/14|TIIYWP          |Ajuste no tipo da funcao TipoOrg³±±
±±³Allyson M.    |13/03/14|TILFZV          |Ajuste em GetStructure() quando ³±±
±±³              |        |                |TypeOrg for 2 p/ trazer apenas  ³±±
±±³              |        |                |os funcionarios subordinados    ³±±
±±³              |        |                |diretamente. Caso esses possuam ³±±
±±³              |        |                |equipe/subordinados, sera carre-³±±
±±³              |        |                |gado o campo correspondente a   ³±±
±±³              |        |                |existencia de equipe subordinada³±±
±±³Allyson M.    |06/05/14|TPHSIS          |Ajuste em GetStructure() quando ³±±
±±³              |        |                |tabela SQB nao e' compartilhada ³±±
±±³              |        |                |(TypeOrg = 2)                   ³±±
±±³Allyson M.    |20/05/14|TPJUO1          |Ajuste em GetStructure() quando ³±±
±±³              |        |                |tabela SQB nao e' compartilhada ³±±
±±³              |        |                |(TypeOrg = 0)                   ³±±
±±³Emerson Campos|22/12/14|TRFBM1          |Ajuste na consulta padrão SQB_01³±±
±±³              |        |                |Campo Depto rotina transferência³±±
±±³Henrique V.   |02/04/15|TRUJZV          |Ajuste na rotina que monta a est³±±
±±³              |        |                |rutura do Funcionário para que a³±±
±±³              |        |                |Função deste funcionário seja re³±±
±±³              |        |                |tornada corretamente quando a ta³±±
±±³              |        |                |bela SRJ for EXCLUSIVA na filial³±±
±±³Renan Borges  |08/05/15|TSBHSG          |Ajuste para filtra solicitações ³±±
±±³              |        |                |com a filial do funcionário.    ³±±
±±³Joao Balbino  |27/05/15|TSL906          |Ajuste para filtrar funcionários³±±
±±³              |        |                |corretos                        ³±±
±±³Henrique V.   |11/08/15|TSYRKV          |Ajuste na rotina para validar o ³±±
±±³              |        |                |CPF corretamente quando for de  ³±±
±±³              |        |                |outros paízes                   ³±±
±±³Cícero Alves  |10/09/15|TSKYTD          |Alteração para retornar o nome  ³±±
±±³				 |		  |		           |Completo do funcionário			³±±
±±³Matheus M.    |29/07/16|TVCQB0          |Ajuste para tratar corretamente ³±±
±±³              |        |                |a estrutura hierarquica orgcfg 0³±±
±±³Joao Balbino  |09/09/16|TWABUV          |Ajuste para tratar não perder   ³±±
±±³              |        |                |posicionamento da estrutura no  ³±±
±±³              |        |                |método GetStructure             ³±±
±±³Renan Borges  |21/11/16|TVCQB0          |Ajuste ao utilizar Visão por    ³±±
±±³              |        |                | Departamento e realizar a soli-³±±
±±³              |        |                |tação para um membro da equipe, ³±±
±±³              |        |                |seja carregado o aprovador cor- ³±± 
±±³              |        |                |retamente, quando o responsável ³±± 
±±³              |        |                |pelo departamento estiver em um ³±± 
±±³              |        |                |departamento diferente ao do so-³±± 
±±³              |        |                |licitante. Conceito utilizado   ³±± 
±±³              |        |                |também para aumento de quadro e ³±± 
±±³              |        |                |novas contratações.             ³±±
±±³Paulo O.      |10/04/17|DRHPAG-627      |Corrigido error log na inclusão ³±± 
±±³Inzonha       |        |                |de departamento em base CodBase  ±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Estrutura de Arquitetura Organizacional                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT DataEmployee
	WSDATA EmployeeFilial		   As String					   //Filial do funcionario
	WSDATA Registration		   As String					   //Codigo da matricula
	WSDATA ParticipantID	       As String 	OPTIONAL
	WSDATA Name				   As String					   //Nome do funcionario
	WSDATA AdmissionDate		   As String			    	   //Data de Admissao       
	WSDATA Department			   As String 	   			       //Departamento do Funcionario
	WSDATA DescrDepartment      AS String  	OPTIONAL 	       //Departamento
	WSDATA Item				   As String	OPTIONAL	       //Item
	WSDATA SupFilial    		   As String  	OPTIONAL          //Filial do superior   
	WSDATA SupRegistration	   As String  	OPTIONAL          //Matricula do superior   
	WSDATA NameSup				   As String 	OPTIONAL	       //Nome do superior
	WSDATA LevelSup 			   As Integer	OPTIONAL	       //Nivel hierarquico do superior
    WSDATA CatFuncSup            As String   OPTIONAL          //categoria da funcao do superior
    WSDATA CatFuncDescSup       As String   OPTIONAL          //descricao da categoria da funcao do superior
	WSDATA KeyVision			   As String	OPTIONAL	       //Chave 
	WSDATA LevelHierar		   As Integer	OPTIONAL	       //Nivel na hierarquia
	WSDATA TypeEmployee		   As String	OPTIONAL	       //Se é o proprio funcionário ("1") ou é um funcionario da equipe ("2")
	WSDATA email				   As String	OPTIONAL	       //email do funcionario
	WSDATA StatusEmployee 	   As String	OPTIONAL	       //Status do funcionario
	WSDATA PositionId	 		   As String	OPTIONAL	       //Codigo do cargo
	WSDATA Position		 	   As String	OPTIONAL	       //descricao do cargo
	WSDATA CostId 		 		   As String	OPTIONAL	       //Codigo do Centro de Custo
	WSDATA Cost 		 		   As String	OPTIONAL	       //Centro de Custo
	WSDATA FunctionId 	 	   As String	OPTIONAL	       //Codigo da funcao
	WSDATA FunctionDesc		   As String	OPTIONAL	       //Descricao Funcao
    WSDATA FunctionSubst        As Boolean  OPTIONAL          //Substituiacao para a Funcao
	WSDATA Salary			  	   As Float	OPTIONAL	       //Salario
	WSDATA Total                 As Integer 	OPTIONAL          //Total de registros para paginacao
	WSDATA Situacao              As String  	OPTIONAL          //Codigo da Situacao do funcionario
	WSDATA DescSituacao      	   As String  	OPTIONAL          //Descricao da Situacao do funcionario
	WSDATA FilialDescr       	   As String  	OPTIONAL          //Descricao da Filial
	WSDATA CatFunc		           As String  	OPTIONAL          //categoria da funcao
	WSDATA CatFuncDesc       	   As String  	OPTIONAL          //descricao da categoria da funcao
	WSDATA HoursMonth	           As String  	OPTIONAL          //Horas mensais
	WSDATA PossuiSolic       	   As Boolean 	OPTIONAL          //Possui Solicitacao para este funcionario
	WSDATA PossuiEquipe      	   As Boolean 	OPTIONAL          //Esse funcionario possui equipe?
ENDWSSTRUCT                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Estrutura de Departamentos								          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT DataDepartment
	WSDATA DepartmentEmp		 	As String						//Empresa do departamento
	WSDATA DepartmentFilial		As String						//Filial do departamento
	WSDATA Department			    As String  					//Departamento do Funcionario
	WSDATA DescrDepartment       AS String  	OPTIONAL		//Departamento
	WSDATA KeyVision	            AS String  	OPTIONAL		//Visao  
	WSDATA TotalRegistros        As Integer 	OPTIONAL      //Total de registros para paginacao
ENDWSSTRUCT                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Estrutura de Postos					 							    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT DataPostos
	WSDATA PostoEmp		 		As String						//Empresa do posto
	WSDATA PostFilial		 	    As String						//Filial do posto
	WSDATA Posto					As String 	   				    //Posto
	WSDATA CodDepto				As String 	   				    //Departamento
	WSDATA DescrDepto		   	    AS String 			 		    //Descricao do Departamento
	WSDATA Tipo				   	AS String  			 		//tipo do posto
	WSDATA DescrTipo				AS String						//Descricao do Tipo
	WSDATA Qtd				   	    AS Integer 			 		//quantidade
	WSDATA Ocupado			   	    AS Integer 			 		//Qtd ocupada
	WSDATA CodCargo			    AS String 			 		    //Codigo do Cargo
	WSDATA DescrCargo		   	    AS String 			 		    //Descricao do Cargo
	WSDATA CodFuncao		    	AS String 			 		    //Codigo da funcao
	WSDATA DescrFuncao		    AS String 			 		    //Descricao da funcao
	WSDATA CC				    	AS String 			 		    //Centro de Custo
	WSDATA DescrCC			   	    AS String 			 		    //Descricao do Centro de Custo
	WSDATA TipoContrato		    AS String 			 		    //Tipo Contrato
	WSDATA Salario			   	    AS Float 			 			//Salario
	WSDATA CodStatus		    	AS String	OPTIONAL	 		//Status
	WSDATA Status			   	    AS String	OPTIONAL	 		//Descrição Status
	WSDATA Ocupantes		    	AS Array Of TOcupantes OPTIONAL //Lista de Ocupantes do Posto
	WSDATA NovaContr    	        AS String	OPTIONAL	 		//Gera nova contratação?
	WSDATA PossuiSolic       	    AS Boolean OPTIONAL	     	//Possui Solicitacao para este posto?
ENDWSSTRUCT                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Estrutura de Postos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT TOcupantes
	WSDATA Filial		    		AS String	OPTIONAL	 		
	WSDATA Matricula	    		AS String	OPTIONAL	 		
	WSDATA Nome			    	AS String	OPTIONAL	 		
ENDWSSTRUCT                            

WSSTRUCT TDepartmentData
	WSDATA ListOfDepartment		AS Array Of DataDepartment	OPTIONAL
	WSDATA PagesTotal			    AS Integer 					OPTIONAL
ENDWSSTRUCT

WSSTRUCT TPostData
	WSDATA ListOfPosts			AS Array Of DataPostos 	OPTIONAL
	WSDATA PagesTotal			    AS Integer 					OPTIONAL
ENDWSSTRUCT

WSSTRUCT TEmployeeData
	WSDATA ListOfEmployee		    AS Array Of DataEmployee	OPTIONAL
	WSDATA PagesTotal			    AS Integer 					OPTIONAL
ENDWSSTRUCT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service de Arquitetura Organizacional                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSERVICE OrgStructure DESCRIPTION STR0001	   			            //"Arquitetura Organizacional"

	WSDATA ParticipantId		    as String OPTIONAL				//Codigo do Participante
	WSDATA TypeOrg				    as String OPTIONAL				//Verifica se a Arquitetura Organizacional é por Posto ou Departamento
	WSDATA Vision					as String OPTIONAL				//Visao  

	WSDATA EmployeeFil			as String OPTIONAL				//Filial do funcionario
	WSDATA Registration			as String OPTIONAL				//Codigo da matricula          
	WSDATA EmployeeSolFil		as String OPTIONAL				//Filial do funcionario solicitante
	WSDATA RegistSolic			as String OPTIONAL				//Codigo da matricula do Solicitante	
	WSDATA DepartmentID			as String OPTIONAL				//Codigo do Departamento
	WSDATA CompanyID				as String OPTIONAL				//Codigo do Departamento  
	WSDATA PostID					as String OPTIONAL				//Codigo do Posto
	WSDATA Page					as Integer OPTIONAL			   //Numero da Pagina, para paginacao

	WSDATA FilterField			as String OPTIONAL				//Campo para filtro
	WSDATA FilterValue			as String OPTIONAL				//Condicao de filtro das querys
	
	WSDATA EmployeeData			as TEmployeeData					//Estrutura Organizacional

	WSDATA DepartmentData		    as TDepartmentData				//Departamentos
	WSDATA PostData				as TPostData						//Postos
	
	WSDATA RequestType            as String OPTIONAL				//Tipo de solicitação

	WSDATA PrtEmpFil				as String OPTIONAL				//Filial do funcionario
	WSDATA PrtOriLogin			as String 						    //Login Original
	WSDATA PrtUnifLogin			as String 						    //Novo login unificado RD0
	WSDATA PrtAcess				as String OPTIONAL				//Campo para acesso RD0
	WSDATA KeyVision	   		as String OPTIONAL					//Visao
	WSDATA WsNull                 as String							//NULL
			
	WSMETHOD GetStructure		    DESCRIPTION STR0002 				//"Metodo de listagem da estrutura organizacional"
	WSMETHOD GetEmployee		    DESCRIPTION STR0006 				//"Metodo que retorna informacoes sobre um funcionario"
	WSMETHOD GetDepartment	    DESCRIPTION STR0009 				//"Metodo que retorna os departamentos e seus postos" 			
	WSMETHOD GetPostos			DESCRIPTION STR0010 				//"Metodo que retorna os os Postos de um departamento" 			
	WSMETHOD PutPrtULogin		    DESCRIPTION STR0012 				//"Metodo que atualiza o login unificado para o portal" 			

ENDWSSERVICE

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetStructure	 ³ Autor ³Tatiane V. Matias   ³Data ³13.03.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de listagem da estrutura organizacional                ³±±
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
WSMETHOD GetStructure WSRECEIVE ParticipantID, TypeOrg, Vision, EmployeeFil, Registration, Page, FilterValue, FilterField, RequestType, EmployeeSolFil, RegistSolic, DepartmentID, KeyVision WSSEND EmployeeData WSSERVICE OrgStructure

Local lQryResp       	:= .F.             
Local lRetorno       	:= .T.             
Local lCont          	:= .T.   
Local nPos   	     	:= 0
Local nPosItem   	   	:= 0
Local nReg		     	:= 0
Local nFunc		    := 0
Local cItem  	     	:= ""
Local cChave         	:= ""
Local cLike          	:= ""   
Local cDeptos        	:= ""
Local cRespDeptos    	:= ""
Local cNome          	:= ""  
Local cParticipantId 	:= ""
Local cRD4Alias      	:= "QRD4" 
Local cAuxAlias      	:= "QAUX"
Local cVision
Local cEmpSM0	     	:= SM0->M0_CODIGO
Local aChvItem	   		:= {}
Local aRet           	:= {}   
Local aDeptos	     	:= {}
Local aSuperior      	:= {}
Local PageLen  		:= 20 //GETMV("ES_QTITPG")  //Quantidade de itens por página no setor de produtos  (Númerico)   
Local nX 			 	:= 0
Local nJ		     	:= 1                 
Local nRecCount 	 	:= 0 
Local cWhere    	 	:= ""         
Local cAuxAlias1 	 	:= GetNextAlias()
Local cAuxAlias2      := GetNextAlias()
Local cChaveComp     	:= ""
Local nTamEmpFil	 	:= TamSX3("RDZ_FILENT")[1]	//Tamanho do campo RDZ_FILENT	
Local nTamRegist	 	:= TamSX3("RDZ_CODENT")[1]	//Tamanho do campo RDZ_CODENT
Local cCampoMat
Local cEmpFil
Local cRegist
Local cCampo
Local cChaveItem		:= ""
Local cFiltro			:= ""
Local cFilRD4			:= ""
Local cFilSQB			:= ""
Local cFilSRA			:= ""
Local cMatSup		:= ""
Local aAreaSQB		:= ""
Local cCode				:= ""
Local cSeq				:= ""
Local nPosSup			:= 0
Local cDepSol			:= "" //Departamento Para Aumento de Quadro / Nova Contratação

//O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
//Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGSP := "3"
EndIf


DEFAULT Self:ParticipantID  := ""
DEFAULT Self:TypeOrg 		    := ""
DEFAULT Self:Vision 	  	    := ""
DEFAULT Self:EmployeeFil	    := ""
DEFAULT Self:Registration	:= ""
DEFAULT Self:Page 			:= 1
DEFAULT Self:FilterField	    := ""
DEFAULT Self:FilterValue	    := ""
DEFAULT Self:RequestType 	:= ""
DEFAULT Self:EmployeeSolFil := Self:EmployeeFil	
DEFAULT Self:RegistSolic 	:= Self:Registration
DEFAULT Self:DepartmentID	:= ""
DEFAULT Self:KeyVision   	:= ""

cVision 		:= Self:Vision
cCampo			:= Self:FilterField
cFiltro			:= Self:FilterValue
cKeyVision		:= Self:KeyVision
aAreaSQB 		:= SQB->(GetArea())
ajustaSXB()
	//checa o tipo de estrutura - Departamentos/Postos
	If !TipoOrg(@::TypeOrg, cVision)
		SetSoapFault("GetStructure1",PorEncode(STR0003))	 //"Visao não encontrada"
		RETURN .F.
	EndIf         
	
	If ::TypeOrg == "0"
		If !Empty(::EmployeeSolFil) .and. !Empty(::RegistSolic)
			// Prepara corretamente tamanho campo para busca no RDZ
            cEmpFil := ::EmployeeSolFil  + Space(nTamEmpFil - Len(self:EmployeeSolFil))
            cRegist := ::RegistSolic + Space(nTamRegist - (Len(self:RegistSolic)+Len(cEmpFil)))
						
			dbSelectArea("RDZ")
			RDZ->( dbSetOrder(1) ) //RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0           
			If RDZ->( dbSeek(xFilial("RDZ") + cEmpSM0 + xFilial("SRA", cEmpFil) + "SRA" + cEmpFil + cRegist))
				dbSelectArea("RD0")
				RD0->( dbSetOrder(1) ) //RD0_FILIAL+RD0_CODIGO
				If RD0->( dbSeek(xFilial("RD0") + RDZ->RDZ_CODRD0) )
					cParticipantId := RD0->RD0_CODIGO
				EndIf
			EndIf 
		Else
			//Localizar o funcionário(SRA) a partir do ID logado (participante - RD0)
			cParticipantId := ::ParticipantID   
		EndIf
	Else
		If Empty(::ParticipantID)
			If !Empty(::EmployeeFil) .and. !Empty(::Registration)
				// Prepara corretamente tamanho campo para busca no RDZ
	            cEmpFil := ::EmployeeSolFil  + Space(nTamEmpFil - Len(self:EmployeeSolFil))
	            cRegist := ::Registration + Space(nTamRegist - (Len(self:Registration)+Len(cEmpFil)))
							
				dbSelectArea("RDZ")
				RDZ->( dbSetOrder(1) ) //RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0           
				If RDZ->( dbSeek(xFilial("RDZ") + cEmpSM0 + xFilial("SRA", cEmpFil) + "SRA" + cEmpFil + cRegist))
					dbSelectArea("RD0")
					RD0->( dbSetOrder(1) ) //RD0_FILIAL+RD0_CODIGO
					If RD0->( dbSeek(xFilial("RD0") + RDZ->RDZ_CODRD0) )
						cParticipantId := RD0->RD0_CODIGO
					EndIf
				EndIf    
			EndIf
		Else
			//Localizar o funcionário(SRA) a partir do ID logado (participante - RD0)
			cParticipantId := ::ParticipantID
		EndIf
	EndIf
	
	If Participant(cParticipantId , aRet, , If(::TypeOrg == "0",::RegistSolic,::Registration))
		//====================================================================================
		//= Departamento (sem visao)
		//====================================================================================
		If ::TypeOrg == "0"
			//Monta a estrutura de departamentos
			aDeptos := fEstrutDepto( aRet[3] )
				
			cItem  := ""
			cLike  := ""
			cChave := ""
			              
		#IFDEF TOP 
		//====================================================================================
		//= Visao         
		//====================================================================================
		Else
			If !ChaveRD4(::TypeOrg,@aRet,cVision,@cItem,@cChave,@cLike)
				SetSoapFault("GetStructure2", PorEncode(STR0003))	 //"Visao não encontrada"
				RETURN .F.
			EndIf       
		#ENDIF
		EndIf
                         
		DbSelectArea("SRA")
		SRA->( dbSetOrder(1) )
		SRA->( dbSeek(aRet[3] +aRet[1] ) )

	    ::EmployeeData:ListOfEmployee := {}
		aadd(::EmployeeData:ListOfEmployee,WsClassNew('DataEmployee'))
		nFunc++
		::EmployeeData:ListOfEmployee[nFunc]:EmployeeFilial 	:= aRet[3]
		::EmployeeData:ListOfEmployee[nFunc]:Registration  	:= aRet[1]
		::EmployeeData:ListOfEmployee[nFunc]:ParticipantID	:= cParticipantId
		::EmployeeData:ListOfEmployee[nFunc]:Name          	:= AllTrim(aRet[2])
		::EmployeeData:ListOfEmployee[nFunc]:AdmissionDate 	:= DTOC(aRet[5])
		::EmployeeData:ListOfEmployee[nFunc]:Department    	:= aRet[8]
		::EmployeeData:ListOfEmployee[nFunc]:DescrDepartment	:= fDesc('SQB',aRet[8],'SQB->QB_DESCRIC',,,1)
		::EmployeeData:ListOfEmployee[nFunc]:Item          	:= cItem
		::EmployeeData:ListOfEmployee[nFunc]:KeyVision       := cChave
		::EmployeeData:ListOfEmployee[nFunc]:LevelHierar		:= (len(Alltrim(cChave))/3)-1
		::EmployeeData:ListOfEmployee[nFunc]:TypeEmployee	:= "1"
		::EmployeeData:ListOfEmployee[nFunc]:Situacao			:= SRA->RA_SITFOLH
		::EmployeeData:ListOfEmployee[nFunc]:DescSituacao	:= AllTrim(fDesc("SX5", "31" + SRA->RA_SITFOLH, "X5DESCRI()", NIL, aRet[3]))
        ::EmployeeData:ListOfEmployee[nFunc]:FunctionId      := SRA->RA_CODFUNC
        ::EmployeeData:ListOfEmployee[nFunc]:FunctionDesc    := Alltrim(Posicione('SRJ',1,xFilial("SRJ",SRA->RA_FILIAL)+SRA->RA_CODFUNC,'SRJ->RJ_DESC'))
        ::EmployeeData:ListOfEmployee[nFunc]:CostId           := SRA->RA_CC
        ::EmployeeData:ListOfEmployee[nFunc]:Cost             := Alltrim(Posicione('CTT',1,xFilial("CTT",SRA->RA_FILIAL)+Alltrim(SRA->RA_CC),'CTT->CTT_DESC01'))

		::EmployeeData:ListOfEmployee[nFunc]:PositionId		:= SRA->RA_CARGO
        //Busca dados de substituto para gestao publica    
        If cGSP == "3" // Gestao Publica - MP
            BEGINSQL alias cAuxAlias2
                SELECT SQ3.Q3_DESCSUM, SQ3.Q3_SUBSTIT 
                FROM %table:SQ3% SQ3
                   WHERE SQ3.Q3_FILIAL = %xfilial:SQ3%          AND
                          SQ3.Q3_CARGO  = %exp:SRA->RA_CARGO%   AND
                          SQ3.%notDel%                   
            EndSql
                    
            If !(cAuxAlias2)->(Eof())
                ::EmployeeData:ListOfEmployee[nFunc]:Position           := (cAuxAlias2)->Q3_DESCSUM

                If (cAuxAlias2)->Q3_SUBSTIT == '1'
                    ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .T.
                Else
                    ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .F.
                EndIf
            Else
                ::EmployeeData:ListOfEmployee[nFunc]:Position            := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+SRA->RA_CARGO,'SQ3->Q3_DESCSUM'))
                ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst      := .F.
            EndIf
           (cAuxAlias2)->(dbCloseArea())       
        Else
            ::EmployeeData:ListOfEmployee[nFunc]:Position                := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+SRA->RA_CARGO,'SQ3->Q3_DESCSUM'))
            ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst          := .F.
        EndIf


		::EmployeeData:ListOfEmployee[nFunc]:Salary			:= SRA->RA_SALARIO
		::EmployeeData:ListOfEmployee[nFunc]:FilialDescr		:= Alltrim(Posicione("SM0",1,cnumemp,"M0_FILIAL"))
		::EmployeeData:ListOfEmployee[nFunc]:CatFunc		    := SRA->RA_CATFUNC
		::EmployeeData:ListOfEmployee[nFunc]:CatFuncDesc		:= Alltrim(FDESC("SX5","28"+SRA->RA_CATFUNC,"X5DESCRI()"))
		::EmployeeData:ListOfEmployee[nFunc]:HoursMonth		:= Alltrim(Str(SRA->RA_HRSMES))
		
		If ::TypeOrg == "0"
			If (nPos := aScan(aDeptos, {|x| x[1] == aRet[8]})) > 0
				cChave := aDeptos[nPos][5]
				::EmployeeData:ListOfEmployee[nFunc]:KeyVision    := cChave
				::EmployeeData:ListOfEmployee[nFunc]:LevelHierar  := (len(Alltrim(cChave))/3)-1
			EndIf
		EndIf

        // Verificar se possui alguma solicitacao para o funcionario de acordo com o tipo de requisicao(RequestType)
		::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic 		  := .F.

		If Empty(Self:DepartmentID)
			cDepSol := aRet[8]
		Else
			cDepSol := Self:DepartmentID //Usada nas gravações do tipo 3 e 5 (Aumento de Quadro e Contratação)
		EndIf
		
		Do Case
			Case Self:RequestType == "A" //Treinamento
				cCampoMat  := 'RA3_MAT'
			Case Self:RequestType == "B" //Ferias
				cCampoMat  := 'R8_MAT'
			Case Self:RequestType == "2" //Alteração Cadastral eSocial 2.1
				cCampoMat  := 'RA_MAT'
			Case Self:RequestType == "4" //Transferencia
				cCampoMat  := 'RE_MATD'
			Case Self:RequestType == "6" //Desligamento
				cCampoMat  := 'RA_MAT'
			Case Self:RequestType == "8" //Justificativa
				cCampoMat  := 'RF0_MAT'
			Case Self:RequestType == "7" //Acao Salarial
				cCampoMat  := 'RB7_MAT'

            Case Self:RequestType == "N" //Gestao Publica - alteracao de jornada
                cCampoMat  := 'PF_MAT'
            Case Self:RequestType == "O" //Gestao Publica - Saldo de ferias
                cCampoMat  := 'RA_MAT'
            Case Self:RequestType == "P" //Gestao Publica - programacao de ferias
                cCampoMat  := 'RA_MAT'
            Case Self:RequestType == "Q" //Gestao Publica - diarias
                cCampoMat  := 'RA_MAT'
            Case Self:RequestType == "R" //Gestao Publica - Licenca e afastamento
                cCampoMat  := 'RA_MAT'
            Case Self:RequestType == "S" //Gestao Publica - Certidao Funcional
                cCampoMat  := 'RA_MAT'
            Case Self:RequestType == "T" //Gestao Publica - dias de folga
                cCampoMat  := 'RA_MAT'

			OtherWise  
				cCampoMat  := ''
		EndCase

		If cCampoMat != ''
			BeginSql alias cAuxAlias1
				SELECT RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH4.RH4_CAMPO, RH4.RH4_VALNOV
				FROM  %table:RH3% RH3 
				INNER JOIN %table:RH4% RH4
					ON 	RH3.RH3_FILIAL = RH4.RH4_FILIAL AND 
						RH3.RH3_CODIGO = RH4.RH4_CODIGO
				WHERE 
					RH3.RH3_FILIAL     = %exp:aRet[3]%			AND
					RH4.RH4_CAMPO      = %exp:cCampoMat%		AND
					RH4.RH4_VALNOV     = %exp:aRet[1]%		 	AND
					RH3.RH3_STATUS    in ('1', '4')    			AND
					RH3.RH3_TIPO       = %exp:Self:RequestType% AND
					RH4.%notDel%             				    AND
					RH3.%notDel%
			EndSql
                   
			If !(cAuxAlias1)->(Eof())
				::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic := .T.
			EndIf
			(cAuxAlias1)->(dbCloseArea())
		EndIf
       
		//Busca Informacoes do superior 
		aSuperior := fBuscaSuperior(aRet[3], aRet[1], cDepSol, aDeptos, ::TypeOrg, cVision, Self:RequestType, Self:EmployeeSolFil, Self:RegistSolic)
			                                                                     
		If Len(aSuperior) > 0
			::EmployeeData:ListOfEmployee[nFunc]:SupFilial      	:= aSuperior[1][1]
			::EmployeeData:ListOfEmployee[nFunc]:SupRegistration	:= aSuperior[1][2]
			::EmployeeData:ListOfEmployee[nFunc]:NameSup      	:= aSuperior[1][3]
			::EmployeeData:ListOfEmployee[nFunc]:LevelSup      	:= aSuperior[1][4]
            ::EmployeeData:ListOfEmployee[nFunc]:CatFuncSup      := aSuperior[1][6]
            ::EmployeeData:ListOfEmployee[nFunc]:CatFuncDescSup  := Alltrim(FDESC("SX5","28"+aSuperior[1][6],"X5DESCRI()"))
		Else
			::EmployeeData:ListOfEmployee[nFunc]:SupFilial      	:= ""
			::EmployeeData:ListOfEmployee[nFunc]:SupRegistration	:= ""
			::EmployeeData:ListOfEmployee[nFunc]:NameSup      	:= ""
			::EmployeeData:ListOfEmployee[nFunc]:LevelSup      	:= 99
            ::EmployeeData:ListOfEmployee[nFunc]:CatFuncSup      := ""
            ::EmployeeData:ListOfEmployee[nFunc]:CatFuncDescSup := ""
		EndIf
      
      cMatSup := EmployeeData:ListOfEmployee[nFunc]:Registration       
			                                                                         
		//====================================================================================
		//= Dados da Equipe
		//====================================================================================
			
		//====================================================================================
		//= Departamento (sem visao)
		//====================================================================================
		If ::TypeOrg == "0"                                
			For nPos := 1 to Len(aDeptos)
				//Verifica quais departamentos o funcionario logado é responsável
				// aDeptos[nPos][2] -> Filial        
				// aDeptos[nPos][3] -> Matricula
				If aDeptos[nPos][2] == aRet[3] .and. aDeptos[nPos][3] == aRet[1]
					cChave      := aDeptos[nPos][5]
				
					//Verifica quais departamentos estão abaixo do departamento 
					//que o funcionario logado é responsável
					For nReg := 1 to Len(aDeptos)
						If aDeptos[nReg][5] == cChave
							cRespDeptos += "'" + aDeptos[nReg][1] + "',"
						ElseIf (substr(aDeptos[nReg][5],1,len(cChave)) == cChave .and. len(aDeptos[nReg][5]) == len(cChave) + 3)
							//Armazena todos os departamentos que o funcionário logado tem acesso
							cDeptos     += "'" + aDeptos[nReg][1] + "',"
						EndIf
					Next nReg
				EndIf
			Next nPos	
			
			//Verifica se tem acesso a algum departamento e
			//seleciona todos os funcionários de todos os departamentos que o 
			//funcionário loagado tem acesso
			If !Empty(cDeptos) .or. !Empty(cRespDeptos)

				//Selecionar a equipe do funcionario logado
				cWhere := "%"
				If !Empty(cFiltro) .AND. !Empty(cCampo)
				    if(cCampo == "1") 
				      //codigo
				      cWhere += " AND SRA.RA_MAT LIKE '%" + Replace(cFiltro,"'","") + "%'"
				    elseif(cCampo == "2")
				       //nome
				      cWhere += " AND SRA.RA_NOME LIKE '%" + Replace(cFiltro,"'","") + "%'"  
				    elseif(cCampo == "3")
				       //admissao
				      cWhere += " AND SRA.RA_ADMISSA LIKE '%" + Replace(dToS(cToD(cFiltro)),"'","") + "%'" 
				    elseif(cCampo == "4")
				       //admissao
				      cWhere += " AND SRA.RA_DEPTO LIKE '%" + Replace(cFiltro,"'","") + "%'" 
				    elseif(cCampo == "5")
				       //admissao
				      cWhere += " AND SRA.RA_SITFOLH LIKE '%" + Replace(cFiltro,"'","") + "%'" 
				    endif  
				EndIf	      

                //Faz validacao do modo de acesso do Departamento
                //Compartilhado: nao faz filtro da filial do SRA e traz funcionarios do departamento
                //Exclusivo: faz filtro da filial do SRA de acordo com a filial do responsavel do departamento
                If !Empty( xFilial("SQB") )
                    cWhere += " AND SRA.RA_FILIAL = '" + aRet[3] + "'"
                EndIf

				cWhere += "%"
			
				#IFDEF TOP                               
					cRespDeptos := "%(" + substr(cRespDeptos, 1, len(cRespDeptos)-1)+ ")%"
					If Empty(cDeptos)
						cDeptos := "%('')%"
					Else
						cDeptos := "%(" + substr(cDeptos, 1, len(cDeptos)-1)+ ")%"
					EndIf

					BeginSql alias cRD4Alias
					
						SELECT
							SRA.RA_SITFOLH,
							SRA.RA_FILIAL, 
							SRA.RA_MAT, 
							RD0.RD0_NOME, 
							RD0.RD0_CODIGO, 
							SRA.RA_NOMECMP,
							SRA.RA_ADMISSA, 
							SRA.RA_DEPTO, 
							SRA.RA_SITFOLH, 
							SRA.RA_CC, 
							SRA.RA_CARGO, 
							SRA.RA_CODFUNC,
							SRA.RA_SALARIO,
							SRA.RA_CATFUNC,
							SRA.RA_HRSMES
						FROM %table:SRA% SRA
						LEFT JOIN %table:RDZ% RDZ  
						ON RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
					 	   RDZ.RDZ_FILIAL = %xfilial:RDZ%        AND
					 	   RDZ.RDZ_EMPENT = %exp:cEmpSM0%        AND					
					 	   RDZ.%notdel%
						LEFT JOIN %table:RD0% RD0  
						ON RD0.RD0_CODIGO = RDZ.RDZ_CODRD0       AND
						   RD0.RD0_FILIAL = %xfilial:RD0%        AND
						   RD0.%notdel%
						WHERE SRA.RA_DEPTO in %exp:cRespDeptos%  AND
							  SRA.RA_SITFOLH <> 'D'                AND
                              SRA.RA_MAT NOT IN (%exp: cMatSup%) AND
                              SRA.%notDel%	
                              %exp:cWhere%   
					    UNION
						SELECT SRA.RA_SITFOLH,SRA.RA_FILIAL, SRA.RA_MAT, RD0.RD0_NOME, RD0.RD0_CODIGO, SRA.RA_NOMECMP, SRA.RA_ADMISSA, 
						       SRA.RA_DEPTO, SRA.RA_SITFOLH, SRA.RA_CC, SRA.RA_CARGO, SRA.RA_CODFUNC,SRA.RA_SALARIO,SRA.RA_CATFUNC,SRA.RA_HRSMES
						FROM %table:SQB% SQB
						INNER JOIN %table:SRA% SRA
						ON SQB.QB_FILRESP = SRA.RA_FILIAL AND
						   SQB.QB_MATRESP = SRA.RA_MAT
						LEFT JOIN %table:RDZ% RDZ  
						ON RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
					 	   RDZ.RDZ_FILIAL = %xfilial:RDZ%        AND
					 	   RDZ.RDZ_EMPENT = %exp:cEmpSM0%        AND					
					 	   RDZ.%notdel%
						LEFT JOIN %table:RD0% RD0  
						ON RD0.RD0_CODIGO = RDZ.RDZ_CODRD0       AND
						   RD0.RD0_FILIAL = %xfilial:RD0%        AND
						   RD0.%notdel%
						WHERE SQB.QB_DEPTO IN  %exp:cDeptos%     AND
							  SRA.RA_SITFOLH <> 'D'               AND
							  SQB.QB_FILIAL  = %xfilial:SQB%     AND
							  SRA.RA_MAT NOT IN (%exp: cMatSup%) AND
					    	  SQB.%notDel%                         AND
                           SRA.%notDel%
			                  %exp:cWhere%	
					EndSql   

                COUNT TO nRecCount
                (cRD4Alias)->(DbGoTop())

                ::EmployeeData:PagesTotal := Ceiling(nRecCount / PAGE_LENGTH)
                If ::Page > 1
                    (cRD4Alias)->(DBSkip((::Page-1) * PAGE_LENGTH))
                EndIf


				While (cRD4Alias)->( !Eof() )                        .AND.;
                   Len(::EmployeeData:ListOfEmployee) <= PAGE_LENGTH  
						cNome := alltrim(if(!Empty((cRD4Alias)->RA_NOMECMP),(cRD4Alias)->RA_NOMECMP,If(!Empty((cRD4Alias)->RD0_NOME),(cRD4Alias)->RD0_NOME,"")))
				#ELSE
					cDeptos 	:= replace(cDeptos,"',", "*") + "'"
					cRespDeptos := replace(cRespDeptos,"',", "*") + "'"
					
					dbSelectArea("SRA")
					SRA->( dbSetOrder(1) )
					SRA->( dbSeek(xFilial("SRA")) )
					cRD4Alias := "SRA"
					
					While SRA->( !Eof() ) .and. SRA->RA_FILIAL == xFilial("SRA") 
					
						If !(SRA->RA_DEPTO $ cRespDeptos) .and. !(SRA->RA_DEPTO $ cDeptos)
							SRA->( DbSkip() )						
							loop
						EndIf
					            
					   //Selecionar apenas os responsaveis pelos departamentos que estao
					   //abaixo do departamento que o funcionario logado eh responsavel.
						If !(SRA->RA_DEPTO $ cRespDeptos)
							dbSelectArea("SQB")
							SQB->( dbSetOrder(1) ) //QB_FILIAL+QB_DEPTO
							If !SQB->( dbSeek(xFilial("SQB") + SRA->RA_DEPTO) )
								SRA->( DbSkip() )						
								loop
							ElseIf !(SQB->(QB_FILRESP + QB_MATRESP) == SRA->(RA_FILIAL + RA_MAT))
								SRA->( DbSkip() )						
								loop
							EndIF
						EndIf
						
						dbSelectArea("RDZ")
						RDZ->( dbSetOrder(1) ) //RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0
						If RDZ->( dbSeek(xFilial("RDZ") + cEmpSM0 + xFilial("SRA") + "SRA" + SRA->RA_FILIAL + SRA->RA_MAT))
							dbSelectArea("RD0")
							RD0->( dbSetOrder(1) ) //RD0_FILIAL+RD0_CODIGO
							If RD0->( dbSeek(xFilial("RD0") + RDZ->RDZ_CODRD0) )
								cNome := RD0->RD0_NOME
							EndIf
						EndIf
						  
						If Empty(cNome)
							cNome := SRA->RA_NOME
						EndIf
						
						cNome    := alltrim(substr(cNome,1,28))
						   
				#ENDIF
					If (cRD4Alias)->RA_FILIAL + (cRD4Alias)->RA_MAT <> aRet[3] + aRet[1] .and.;
					   (cRD4Alias)->RA_SITFOLH <> 'D'
						nFunc++
				   		aadd(::EmployeeData:ListOfEmployee,WsClassNew('DataEmployee'))
						::EmployeeData:ListOfEmployee[nFunc]:EmployeeFilial 	:= (cRD4Alias)->RA_FILIAL
						::EmployeeData:ListOfEmployee[nFunc]:Registration  	:= (cRD4Alias)->RA_MAT
						::EmployeeData:ListOfEmployee[nFunc]:ParticipantID  	:= (cRD4Alias)->RD0_CODIGO
						
						::EmployeeData:ListOfEmployee[nFunc]:Name          	:= AllTrim(cNome)
						::EmployeeData:ListOfEmployee[nFunc]:AdmissionDate 	:= If(valtype((cRD4Alias)->RA_ADMISSA)== "D",DTOC((cRD4Alias)->RA_ADMISSA),DTOC(STOD((cRD4Alias)->RA_ADMISSA)))
						::EmployeeData:ListOfEmployee[nFunc]:Department    	:= (cRD4Alias)->RA_DEPTO
						::EmployeeData:ListOfEmployee[nFunc]:DescrDepartment	:= Alltrim(Posicione('SQB',1,xFilial("SQB")+(cRD4Alias)->RA_DEPTO,'SQB->QB_DESCRIC'))
						::EmployeeData:ListOfEmployee[nFunc]:Item          	:= ""
						::EmployeeData:ListOfEmployee[nFunc]:TypeEmployee	:= "2"
						::EmployeeData:ListOfEmployee[nFunc]:SupFilial        := ::EmployeeData:ListOfEmployee[1]:EmployeeFilial
						::EmployeeData:ListOfEmployee[nFunc]:SupRegistration	:= ::EmployeeData:ListOfEmployee[1]:Registration
						::EmployeeData:ListOfEmployee[nFunc]:NameSup    		:= aRet[2]
						::EmployeeData:ListOfEmployee[nFunc]:LevelSup      	:= ::EmployeeData:ListOfEmployee[1]:LevelHierar
                        ::EmployeeData:ListOfEmployee[nFunc]:CatFuncSup       := ::EmployeeData:ListOfEmployee[1]:CatFunc
                        ::EmployeeData:ListOfEmployee[nFunc]:CatFuncDescSup := ::EmployeeData:ListOfEmployee[1]:CatFuncDesc
						::EmployeeData:ListOfEmployee[nFunc]:Situacao			:= (cRD4Alias)->RA_SITFOLH
						::EmployeeData:ListOfEmployee[nFunc]:DescSituacao	:= AllTrim(fDesc("SX5", "31" + (cRD4Alias)->RA_SITFOLH, "X5DESCRI()", NIL, (cRD4Alias)->RA_FILIAL))
						::EmployeeData:ListOfEmployee[nFunc]:CostId			:= (cRD4Alias)->RA_CC
						::EmployeeData:ListOfEmployee[nFunc]:Cost				:= Alltrim(Posicione('CTT',1,xFilial("CTT",(cRD4Alias)->RA_FILIAL)+(cRD4Alias)->RA_CC,'CTT->CTT_DESC01'))
						::EmployeeData:ListOfEmployee[nFunc]:FunctionId		:= (cRD4Alias)->RA_CODFUNC
                        ::EmployeeData:ListOfEmployee[nFunc]:FunctionDesc    := Alltrim(Posicione('SRJ',1,xFilial("SRJ",SRA->RA_FILIAL)+(cRD4Alias)->RA_CODFUNC,'SRJ->RJ_DESC'))

                        ::EmployeeData:ListOfEmployee[nFunc]:PositionId     := (cRD4Alias)->RA_CARGO
                        //Busca dados de substituto para gestao publica    
                        If cGSP == "3" // Gestao Publica - MP
                           BEGINSQL alias cAuxAlias2
                               SELECT SQ3.Q3_DESCSUM, SQ3.Q3_SUBSTIT 
                                       FROM %table:SQ3% SQ3
                                       WHERE SQ3.Q3_FILIAL = %xfilial:SQ3%          AND
                                              SQ3.Q3_CARGO  = %exp:(cRD4Alias)->RA_CARGO%   AND
                                              SQ3.%notDel%                   
                           EndSql
                    
                           If !(cAuxAlias2)->(Eof())
                              ::EmployeeData:ListOfEmployee[nFunc]:Position           := (cAuxAlias2)->Q3_DESCSUM

                              If (cAuxAlias2)->Q3_SUBSTIT == '1'
                                  ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .T.
                              Else
                                  ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .F.
                              EndIf
                           Else
                               ::EmployeeData:ListOfEmployee[nFunc]:Position            := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
                               ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst      := .F.
                           EndIf
                          (cAuxAlias2)->(dbCloseArea())       
                        Else
                           ::EmployeeData:ListOfEmployee[nFunc]:Position                := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
                           ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst          := .F.
                        EndIf


						::EmployeeData:ListOfEmployee[nFunc]:Salary			:= (cRD4Alias)->RA_SALARIO
						::EmployeeData:ListOfEmployee[nFunc]:Total			:= 1
                        
						::EmployeeData:ListOfEmployee[nFunc]:FilialDescr		:= Alltrim(Posicione("SM0",1,cnumemp,"M0_FILIAL"))
						::EmployeeData:ListOfEmployee[nFunc]:CatFunc		    := (cRD4Alias)->RA_CATFUNC
						::EmployeeData:ListOfEmployee[nFunc]:CatFuncDesc		:= Alltrim(FDESC("SX5","28"+(cRD4Alias)->RA_CATFUNC,"X5DESCRI()"))
						::EmployeeData:ListOfEmployee[nFunc]:HoursMonth		:= Alltrim(Str((cRD4Alias)->RA_HRSMES))
				
						If (nPos := aScan(aDeptos, {|x| x[1] == (cRD4Alias)->RA_DEPTO})) > 0
							cChave := aDeptos[nPos][5]
							::EmployeeData:ListOfEmployee[nFunc]:KeyVision   := cChave
							::EmployeeData:ListOfEmployee[nFunc]:LevelHierar	:= (len(Alltrim(cChave))/3)-1
						EndIf                                                        


                   BEGINSQL alias cAuxAlias1
                   SELECT 
                       SQB.QB_DEPTO 
                       FROM %table:SQB% SQB
                       WHERE SQB.QB_FILRESP = %exp:(cRD4Alias)->RA_FILIAL% AND
                             SQB.QB_MATRESP = %exp:(cRD4Alias)->RA_MAT%   AND
                             SQB.%notDel%                   
                   EndSql
                    
                   If !(cAuxAlias1)->(Eof())
                       ::EmployeeData:ListOfEmployee[nFunc]:PossuiEquipe := .T.
                   Else
                       ::EmployeeData:ListOfEmployee[nFunc]:PossuiEquipe := .F.
                   EndIf
                   (cAuxAlias1)->(dbCloseArea())       
						
				      // Verificar se possui alguma solicitacao para o funcionario de acordo com o tipo de requisicao(RequestType)
						::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic 		:= .F.
				
						Do Case
							Case Self:RequestType == "A" //Treinamento
								cCampoMat  := 'RA3_MAT'
							Case Self:RequestType == "B" //Ferias
								cCampoMat  := 'R8_MAT'
							Case Self:RequestType == "4" //Transferencia
								cCampoMat  := 'RE_MATD'
							Case Self:RequestType == "6" //Desligamento
								cCampoMat  := 'RA_MAT'
							Case Self:RequestType == "8" //Justificativa
								cCampoMat  := 'RF0_MAT'
							Case Self:RequestType == "7" //Acao Salarial
								cCampoMat  := 'RB7_MAT'

                            Case Self:RequestType == "N" //Gestao Publica - alteracao de jornada
                                cCampoMat  := 'PF_MAT'
                            Case Self:RequestType == "O" //Gestao Publica - Saldo de ferias
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "P" //Gestao Publica - programacao de ferias
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "Q" //Gestao Publica - diaria
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "R" //Gestao Publica - Licenca e afastamento
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "S" //Gestao Publica - Certidao Funcional
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "T" //Gestao Publica - dias de folga
                                cCampoMat  := 'RA_MAT'

							OtherWise  
								cCampoMat  := ''
						EndCase
						
						If cCampoMat != ''
							BeginSql alias cAuxAlias1
								SELECT RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH4.RH4_CAMPO, RH4.RH4_VALNOV
								FROM  %table:RH3% RH3 
								INNER JOIN %table:RH4% RH4
									ON 	RH3.RH3_FILIAL = RH4.RH4_FILIAL AND 
										RH3.RH3_CODIGO = RH4.RH4_CODIGO
								WHERE 
									RH4.RH4_CAMPO      = %exp:cCampoMat%			   AND
									RH4.RH4_VALNOV     = %exp:(cRD4Alias)->RA_MAT%	AND
									RH3.RH3_STATUS    in ('1', '4')    				AND
									RH3.RH3_TIPO       = %exp:Self:RequestType% 	AND
									RH4.%notDel%             				    	   AND
									RH3.%notDel%
							EndSql
				                   
							If !(cAuxAlias1)->(Eof())
								::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic := .T.
							EndIf
							(cAuxAlias1)->(dbCloseArea())
						EndIf
					
					 EndIf
													
					 (cRD4Alias)->( DbSkip() )
				   EndDo

				(cRD4Alias)->( DbCloseArea() )
			EndIf			

		#IFDEF TOP 
		//====================================================================================
		//= Posto
		//====================================================================================
		ElseIf ::TypeOrg == "1"
			//Selecionar a equipe do funcionario logado
				cWhere := "%"
				If !Empty(cFiltro) .AND. !Empty(cCampo)
				    if(cCampo == "1") 
				      //codigo
				      cWhere += " AND SRA.RA_MAT LIKE '%" + Replace(cFiltro,"'","") + "%'"
				    elseif(cCampo == "2")
				       //nome
				      cWhere += " AND SRA.RA_NOME LIKE '%" + Replace(cFiltro,"'","") + "%'"  
				    elseif(cCampo == "3")
				       //admissao
				      cWhere += " AND SRA.RA_ADMISSA LIKE '%" + Replace(dToS(cToD(cFiltro)),"'","") + "%'" 
				    elseif(cCampo == "4")
				       //admissao
				      cWhere += " AND SRA.RA_DEPTO LIKE '%" + Replace(cFiltro,"'","") + "%'" 
				    elseif(cCampo == "5")
				       //admissao
				      cWhere += " AND SRA.RA_SITFOLH LIKE '%" + Replace(cFiltro,"'","") + "%'" 
				    endif  
				EndIf	      
				cWhere += "%"
			
			
			BEGINSQL ALIAS cRD4Alias
				SELECT 
					SRA.RA_SITFOLH,
					SRA.RA_FILIAL, 
					SRA.RA_MAT, 
					RD0.RD0_NOME, 
					RD0.RD0_CODIGO,
					SRA.RA_NOMECMP,
					SRA.RA_ADMISSA, 
					SRA.RA_DEPTO, 
					RD4.RD4_ITEM, 
					RD4.RD4_TREE, 
					RD4.RD4_CHAVE, 
					SRA.RA_CC, 
					SRA.RA_CARGO, 
					SRA.RA_CODFUNC, 
					SRA.RA_SALARIO,
					SRA.RA_CATFUNC,
					SRA.RA_HRSMES
				FROM %table:RD4% RD4
				INNER JOIN %table:RCX% RCX ON RCX.RCX_POSTO = RD4.RD4_CODIDE
				INNER JOIN %table:SRA% SRA ON RCX.RCX_FILFUN = SRA.RA_FILIAL	AND
											  RCX.RCX_MATFUN = SRA.RA_MAT
				LEFT JOIN %table:RDZ% RDZ  ON RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
				 							  RDZ.RDZ_FILIAL = %xfilial:RDZ%    AND
				 							  RDZ.RDZ_EMPENT = %exp:cEmpSM0%    AND					
				 							  RDZ.%notdel%
				LEFT JOIN %table:RD0% RD0  ON RD0.RD0_CODIGO = RDZ.RDZ_CODRD0   AND
											  RD0.RD0_FILIAL = %xfilial:RD0%    AND
											  RD0.%notdel%
				WHERE SRA.RA_SITFOLH <> 'D'              AND
				      RCX.RCX_SUBST  = '2'				 AND
					  RCX.RCX_TIPOCU = '1'               AND
				      RCX.RCX_FILIAL = %xfilial:RCX%     AND
					  RD4.RD4_TREE   = %exp:cItem%       AND
				      RD4.RD4_CODIGO = %exp:cVision%     AND
				      RD4.RD4_FILIAL = %xfilial:RD4%     AND
				      RD4.%notDel%                       AND
				      SRA.%notDel%                       AND
				      RCX.%notDel%
			          %exp:cWhere%
				ORDER BY RD4.RD4_CHAVE			                                            
				
			EndSql

		   //RD4.RD4_CHAVE LIKE %exp:cLike%    AND
	      //RD4.RD4_ITEM   <> %exp:cItem%      AND
			
			COUNT TO nRecCount
			(cRD4Alias)->(DbGoTop())

			::EmployeeData:PagesTotal     := Ceiling(nRecCount / PAGE_LENGTH)
        	If ::Page > 1
        		(cRD4Alias)->(DBSkip((::Page-1) * PAGE_LENGTH))
        	EndIf


			While (cRD4Alias)->( !Eof() ) .AND.;
				  Len(::EmployeeData:ListOfEmployee) <= PAGE_LENGTH	
				nFunc++ 
				nX++          
				aadd(::EmployeeData:ListOfEmployee,WsClassNew('DataEmployee'))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:EmployeeFilial   := (cRD4Alias)->RA_FILIAL
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Registration  	:= (cRD4Alias)->RA_MAT
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:ParticipantID 	:= (cRD4Alias)->RD0_CODIGO
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Name				:= AllTrim(if(!Empty((cRD4Alias)->RA_NOMECMP),(cRD4Alias)->RA_NOMECMP,If(!Empty((cRD4Alias)->RDO_NOME),(cRD4Alias)->RD0_NOME,"")))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:AdmissionDate 	:= DTOC(STOD((cRD4Alias)->RA_ADMISSA))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Department    	:= (cRD4Alias)->RA_DEPTO
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:DescrDepartment  := Posicione('SQB',1,xFilial("SQB")+(cRD4Alias)->RA_DEPTO,'SQB->QB_DESCRIC')
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Item          	:= (cRD4Alias)->RD4_ITEM
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:SupFilial      	:= ::EmployeeData:ListOfEmployee[1]:EmployeeFilial
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:SupRegistration	:= ::EmployeeData:ListOfEmployee[1]:Registration
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:NameSup      	   := aRet[2]
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:KeyVision      	:= (cRD4Alias)->RD4_CHAVE
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:LevelHierar		:= (len(Alltrim((cRD4Alias)->RD4_CHAVE))/3)-1
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:TypeEmployee	   := "2"
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:LevelSup      	:= ::EmployeeData:ListOfEmployee[1]:LevelHierar 
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Situacao		:= (cRD4Alias)->RA_SITFOLH
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:DescSituacao	:= AllTrim(fDesc("SX5", "31" + (cRD4Alias)->RA_SITFOLH, "X5DESCRI()", NIL, (cRD4Alias)->RA_FILIAL))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:CostId			:= (cRD4Alias)->RA_CC
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Cost			:= Alltrim(Posicione('CTT',1,xFilial("CTT",(cRD4Alias)->RA_FILIAL)+(cRD4Alias)->RA_CC,'CTT->CTT_DESC01'))

				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionId     := (cRD4Alias)->RA_CODFUNC
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionDesc   := Alltrim(Posicione('SRJ',1,xFilial("SRJ")+(cRD4Alias)->RA_CODFUNC,'SRJ->RJ_DESC'))

				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:PositionId      := (cRD4Alias)->RA_CARGO
				//Busca dados de substituto para gestao publica    
				If cGSP == "3" // Gestao Publica - MP
					   BEGINSQL alias cAuxAlias2
						   SELECT SQ3.Q3_DESCSUM, SQ3.Q3_SUBSTIT 
								   FROM %table:SQ3% SQ3
								   WHERE SQ3.Q3_FILIAL = %xfilial:SQ3%                   AND
										  SQ3.Q3_CARGO  = %exp:(cRD4Alias)->RA_CARGO%   AND
										  SQ3.%notDel%                   
					   EndSql
				
					   If !(cAuxAlias2)->(Eof())
						  ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Position           := (cAuxAlias2)->Q3_DESCSUM

						  If (cAuxAlias2)->Q3_SUBSTIT == '1'
							  ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionSubst  := .T.
						  Else
							  ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionSubst  := .F.
						  EndIf
					   Else
						   ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Position            := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
						   ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionSubst      := .F.
					   EndIf
					  (cAuxAlias2)->(dbCloseArea())       
				Else
					   ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Position                := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
					   ::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FunctionSubst          := .F.
				EndIf


				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:Salary			:= (cRD4Alias)->RA_SALARIO
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:total       	:= nRecCount 
				
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:FilialDescr	:= Alltrim(Posicione("SM0",1,cnumemp,"M0_FILIAL"))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:CatFunc		    := (cRD4Alias)->RA_CATFUNC
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:CatFuncDesc	:= Alltrim(FDESC("SX5","28"+(cRD4Alias)->RA_CATFUNC,"X5DESCRI()"))
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:HoursMonth		:= Alltrim(Str((cRD4Alias)->RA_HRSMES))

				// Verificar se possui alguma solicitação de aumento de quadro para o funcionario de acordo com o tipo de requisicao (RequestType)
				::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:PossuiSolic 		:= .F.

				Do Case
					Case Self:RequestType == "A" //Treinamento
						cCampoMat  := 'RA3_MAT'
					Case Self:RequestType == "B" //Ferias
						cCampoMat  := 'R8_MAT'
					Case Self:RequestType == "4" //Transferencia
						cCampoMat  := 'RE_MATD'
					Case Self:RequestType == "6" //Desligamento
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "8" //Justificativa
						cCampoMat  := 'RF0_MAT'
					Case Self:RequestType == "7" //Acao Salarial
						cCampoMat  := 'RB7_MAT'

					Case Self:RequestType == "N" //Gestao Publica - alteracao de jornada
						cCampoMat  := 'PF_MAT'
					Case Self:RequestType == "O" //Gestao Publica - Saldo de ferias
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "P" //Gestao Publica - programacao de ferias
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "Q" //Gestao Publica - diaria
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "R" //Gestao Publica - Licenca e afastamento
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "S" //Gestao Publica - Certidao Funcional
						cCampoMat  := 'RA_MAT'
					Case Self:RequestType == "T" //Gestao Publica - dias de folga
						cCampoMat  := 'RA_MAT'

					OtherWise  
						cCampoMat  := ''
				EndCase
				
				If cCampoMat != ''
					BeginSql alias cAuxAlias1
						SELECT 
							RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH4.RH4_CAMPO, RH4.RH4_VALNOV
						FROM 
							%table:RH3% RH3 
						INNER JOIN %table:RH4% RH4
							ON 	RH3.RH3_FILIAL	= RH4.RH4_FILIAL AND 
								RH3.RH3_CODIGO  = RH4.RH4_CODIGO
						WHERE 
							RH4.RH4_CAMPO		= %exp:cCampoMat%			AND
							RH4.RH4_VALNOV 		= %exp:(cRD4Alias)->RA_MAT% AND
							RH3.RH3_STATUS 		in ('1', '4')    			AND
							RH3.RH3_TIPO 		= %exp:Self:RequestType% 	AND
							RH4.%notDel%             				        AND
							RH3.%notDel%
					EndSql
						   
					If !(cAuxAlias1)->(Eof())
						::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:PossuiSolic := .T.
					EndIf
					(cAuxAlias1)->(dbCloseArea())
				EndIf
				
				// Verificar se o funcionario listado no array possui equipe.
				if len(alltrim((cRD4Alias)->RD4_CHAVE)) == 18
				   cChaveComp := alltrim((cRD4Alias)->RD4_CHAVE) + '01'
				Else
				   cChaveComp := alltrim((cRD4Alias)->RD4_CHAVE) + '001'
				Endif   

				BEGINSQL alias cAuxAlias1
				SELECT 
					RD4.RD4_ITEM, 
					RD4.RD4_TREE, 
					RD4.RD4_CHAVE 
					FROM %table:RD4% RD4
					WHERE RD4_CODIGO    = %exp:cVision%     AND
						  RD4.RD4_CHAVE = %exp:cChaveComp%  AND
						  RD4.%notDel%                   
				EndSql
				
				If !(cAuxAlias1)->(Eof())
					::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:PossuiEquipe := .T.
				Else
					::EmployeeData:ListOfEmployee[len(::EmployeeData:ListOfEmployee)]:PossuiEquipe := .F.
				EndIf
				(cAuxAlias1)->(dbCloseArea())		

			
				if(valtype(PageLen)) == "C"
					PageLen = val(PageLen)
				endif                  
			   
				If len(::EmployeeData:ListOfEmployee) >= PageLen .And. PageLen <> 0
					Exit
				EndIf
				(cRD4Alias)->( DbSkip() )		
			EndDo
		
			(cRD4Alias)->( DbCloseArea() )
				
		//====================================================================================
		//= Departamento (com visao)
		//====================================================================================
		ElseIf ::TypeOrg == "2"
		
			cWhere := "%"
			If !Empty(cFiltro) .AND. !Empty(cCampo)
			    if(cCampo == "1") 
			      //codigo
			      cWhere += " AND SRA.RA_MAT LIKE '%" + Replace(cFiltro,"'","") + "%'"
			    elseif(cCampo == "2")
			       //nome
			      cWhere += " AND SRA.RA_NOME LIKE '%" + Replace(cFiltro,"'","") + "%'"  
			    elseif(cCampo == "3")
			       //admissao
			      cWhere += " AND SRA.RA_ADMISSA LIKE '%" + Replace(dToS(cToD(cFiltro)),"'","") + "%'" 
			    elseif(cCampo == "4")
			       //admissao
			      cWhere += " AND SRA.RA_DEPTO LIKE '%" + Replace(cFiltro,"'","") + "%'" 
			    elseif(cCampo == "5")
			       //admissao
			      cWhere += " AND SRA.RA_SITFOLH LIKE '%" + Replace(cFiltro,"'","") + "%'" 
			    endif  
			EndIf	      
			cWhere += "%"
	
			//Faz validacao do modo de acesso do Departamento
			//Compartilhado: nao faz filtro da filial do SRA e traz funcionarios do departamento
			//Exclusivo: faz filtro da filial do SRA de acordo com a filial do responsavel do departamento
			If Empty( xFilial("SQB") )
				cFilRD4 := "%%"
				cFilSQB := "%'" + xFilial("SQB") + "'%"
				cFilSRA := "%%"
			Else
				cFilRD4 := "%RD4.RD4_FILIDE = '" + xFilial( 'SQB', aRet[3] ) + "' AND%"
				cFilSQB := "%'" + xFilial( 'SQB', aRet[3] ) + "'%"
				cFilSRA := "%SRA.RA_FILIAL  = '" + xFilial( "SRA", aRet[3] ) + "' AND%"
			EndIf

			//Busca as chaves dos departamentso que o funcionario e' responsavel para verificar
			//todos os departamentos abaixo do nivel hierarquico da chave
            BeginSQL ALIAS cRD4Alias
				SELECT RD4.RD4_ITEM
				FROM %table:SQB% SQB
				INNER JOIN %table:RD4% RD4 ON RD4.RD4_CODIDE = SQB.QB_DEPTO
				WHERE RD4.RD4_CODIGO = %exp:cVision% AND
			      	  RD4.RD4_FILIAL = %xfilial:RD4% AND
				      %exp:cFilRD4%
			      	  SQB.QB_FILRESP = %exp:aRet[3]% 	AND 
			      	  SQB.QB_MATRESP = %exp:aRet[1]% 	AND
			      	  SQB.QB_FILIAL  = %exp:cFilSQB% 	AND
			      	  RD4.%notDel%                   AND
			      	  SQB.%notDel%            
            EndSQL
            
           //Monta o filtro da instrucao Like de todos os departamentos que o funcionario e' o responsavel
           //Se nao for responsavel por nenhum, nao ira trazer de nenhum departamento
           While (cRD4Alias)->( !Eof() ) 
				If Empty(cKeyVision)
					If aScan( aChvItem, { |aChvItem| aChvItem[1] == AllTrim( (cRD4Alias)->RD4_ITEM ) } ) == 0
						aAdd( aChvItem, { AllTrim( (cRD4Alias)->RD4_ITEM )  } )
						lQryResp	:= .T.
					EndIf
				Else
					If (cKeyVision $ (cRD4Alias)->RD4_CHAVE) .AND. ( aScan( aChvItem, { |aChvItem| aChvItem[1] == AllTrim( (cRD4Alias)->RD4_ITEM ) } ) == 0 )
						aAdd( aChvItem, { AllTrim( (cRD4Alias)->RD4_ITEM ) } )
						lQryResp	:= .T.
					EndIf
				EndIf
	            (cRD4Alias)->( dbSkip() )
	   		End While
	   		If lQryResp
	   			cChaveItem := "% RD4.RD4_ITEM IN ("
	   			For nPosItem := 1 To Len(aChvItem)
		   			cChaveItem += "'" + aChvItem[nPosItem, 1] + "' ,"
	   			Next nPosItem
				cChaveItem := SubStr( cChaveItem, 1, Len(cChaveItem) - 2 )
	   			cChaveItem += ") %"
	   		Else
	   			cChaveItem := "% RD4.RD4_ITEM = 'ZZZZZZ' %"
	   		EndIf
			(cRD4Alias)->( dbCloseArea() )

			//Selecionar todos os departamentos que o funcionario logado é responsável
			BEGINSQL ALIAS cRD4Alias                  			
				SELECT 
					SRA.RA_SITFOLH,
					SRA.RA_FILIAL, 
					SRA.RA_MAT, 
					RD0.RD0_NOME, 
					RD0.RD0_CODIGO,
					SRA.RA_NOMECMP,
					SRA.RA_ADMISSA, 
					SRA.RA_DEPTO, 
					RD4.RD4_ITEM, 
					RD4.RD4_TREE, 
					RD4.RD4_CHAVE, 
					SRA.RA_CC, 
					SRA.RA_CARGO, 
					SRA.RA_CODFUNC, 
					SRA.RA_SALARIO,
					SRA.RA_CATFUNC,
					SRA.RA_HRSMES
				FROM %table:SQB% SQB
				INNER JOIN %table:RD4% RD4 ON RD4.RD4_CODIDE = SQB.QB_DEPTO
				INNER JOIN %table:SRA% SRA ON SRA.RA_FILIAL  = SQB.QB_FILRESP AND 
											  SRA.RA_MAT = SQB.QB_MATRESP
				LEFT JOIN %table:RDZ% RDZ  ON RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
			 	   							  RDZ.RDZ_FILIAL = %xfilial:RDZ%    		  AND
			 	   							  RDZ.RDZ_EMPENT = %exp:cEmpSM0%    		  AND					
			 	   							  RDZ.%notdel%
				LEFT JOIN %table:RD0% RD0  ON RD0.RD0_CODIGO = RDZ.RDZ_CODRD0   		  AND
				   							  RD0.RD0_FILIAL = %xfilial:RD0%    		  AND
											  RD0.%notdel%
				WHERE RD4.RD4_CODIGO = %exp:cVision%  AND
				      RD4.RD4_FILIAL = %xfilial:RD4%  AND
				      SRA.RA_SITFOLH <> 'D'			   AND
				      RD4.RD4_TREE IN (SELECT RD4SUP.RD4_ITEM 
										FROM %table:SQB% SQB
										INNER JOIN %table:RD4% RD4SUP ON RD4SUP.RD4_CODIDE = SQB.QB_DEPTO
										WHERE RD4SUP.RD4_CODIGO = %exp:cVision% AND
									      	  RD4SUP.RD4_FILIAL = %xfilial:RD4% AND
									      	  SQB.QB_FILRESP = %exp:aRet[3]% 	AND 
									      	  SQB.QB_MATRESP = %exp:aRet[1]% 	AND
									      	  SQB.QB_FILIAL  = %exp:cFilSQB% 	AND
									      	  RD4SUP.%notDel%                   AND
									      	  SQB.%notDel%) AND
				      SQB.QB_FILIAL  = %exp:cFilSQB% AND
				      RD4.%notdel%                   AND
				      SQB.%notdel%
				UNION
				SELECT 
					SRA.RA_SITFOLH,
					SRA.RA_FILIAL, 
					SRA.RA_MAT, 
					RD0.RD0_NOME,
					RD0.RD0_CODIGO,					 
					SRA.RA_NOMECMP,
					SRA.RA_ADMISSA, 
					SRA.RA_DEPTO, 
					RD4.RD4_ITEM, 
					RD4.RD4_TREE, 
					RD4.RD4_CHAVE, 
					SRA.RA_CC, 
					SRA.RA_CARGO, 
					SRA.RA_CODFUNC, 
					SRA.RA_SALARIO,
					SRA.RA_CATFUNC,
					SRA.RA_HRSMES
				FROM %table:RD4% RD4
				INNER JOIN %table:SRA% SRA ON %exp:cFilSRA%      		  				  
				      						  SRA.RA_DEPTO = RD4.RD4_CODIDE
				LEFT JOIN %table:RDZ% RDZ  ON RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
			 	   							  RDZ.RDZ_FILIAL = %xfilial:RDZ%    		  AND
			 	   							  RDZ.RDZ_EMPENT = %exp:cEmpSM0%    		  AND					
			 	   							  RDZ.%notdel%
				LEFT JOIN %table:RD0% RD0  ON RD0.RD0_CODIGO = RDZ.RDZ_CODRD0   		  AND
				   							  RD0.RD0_FILIAL = %xfilial:RD0%    		  AND
											  RD0.%notdel%
				WHERE RD4.RD4_CODIGO = %exp:cVision%   	AND
				      %exp:cFilRD4%
				      RD4.RD4_FILIAL = %xfilial:RD4%  	AND
					  SRA.RA_SITFOLH <> 'D'			   	AND
				      %exp:cChaveItem%	  				AND
				      SRA.%notDel%                    	AND
					  RD4.%notDel%     				  
				      %exp:cWhere%

			EndSql     

			While (cRD4Alias)->( !Eof() ) 
				If (cRD4Alias)->RA_FILIAL + (cRD4Alias)->RA_MAT <> aRet[3] + aRet[1]
					If aScan( EmployeeData:ListOfEmployee, {|x| AllTrim( x:EmployeeFilial ) == AllTrim( (cRD4Alias)->RA_FILIAL ) .And. AllTrim( x:Registration ) == AllTrim( (cRD4Alias)->RA_MAT ) } ) == 0
						nFunc++
						aadd(::EmployeeData:ListOfEmployee,WsClassNew('DataEmployee'))
						::EmployeeData:ListOfEmployee[nFunc]:EmployeeFilial  	:= (cRD4Alias)->RA_FILIAL
						::EmployeeData:ListOfEmployee[nFunc]:Registration  	:= (cRD4Alias)->RA_MAT
						::EmployeeData:ListOfEmployee[nFunc]:ParticipantID  	:= (cRD4Alias)->RD0_CODIGO
						::EmployeeData:ListOfEmployee[nFunc]:Name          	:= AllTrim(if(!Empty((cRD4Alias)->RA_NOMECMP),(cRD4Alias)->RA_NOMECMP,If(!Empty((cRD4Alias)->RD0_NOME),(cRD4Alias)->RD0_NOME,"")))
						::EmployeeData:ListOfEmployee[nFunc]:AdmissionDate 	:= DTOC(STOD((cRD4Alias)->RA_ADMISSA))
						::EmployeeData:ListOfEmployee[nFunc]:Department    	:= (cRD4Alias)->RA_DEPTO
						::EmployeeData:ListOfEmployee[nFunc]:DescrDepartment   := Alltrim(Posicione('SQB',1,xFilial("SQB")+(cRD4Alias)->RA_DEPTO,'SQB->QB_DESCRIC'))
						::EmployeeData:ListOfEmployee[nFunc]:Item          	:= (cRD4Alias)->RD4_ITEM
						::EmployeeData:ListOfEmployee[nFunc]:SupFilial      	:= ::EmployeeData:ListOfEmployee[1]:EmployeeFilial
						::EmployeeData:ListOfEmployee[nFunc]:SupRegistration	:= ::EmployeeData:ListOfEmployee[1]:Registration
						::EmployeeData:ListOfEmployee[nFunc]:NameSup      	:= aRet[2]
						::EmployeeData:ListOfEmployee[nFunc]:KeyVision       	:= (cRD4Alias)->RD4_CHAVE
						::EmployeeData:ListOfEmployee[nFunc]:LevelHierar		:= (len(Alltrim((cRD4Alias)->RD4_CHAVE))/3)-1
						::EmployeeData:ListOfEmployee[nFunc]:TypeEmployee		:= "2"
						::EmployeeData:ListOfEmployee[nFunc]:LevelSup      	:= ::EmployeeData:ListOfEmployee[1]:LevelHierar			
						::EmployeeData:ListOfEmployee[nFunc]:Situacao			:= (cRD4Alias)->RA_SITFOLH
						::EmployeeData:ListOfEmployee[nFunc]:DescSituacao		:= AllTrim(fDesc("SX5", "31" + (cRD4Alias)->RA_SITFOLH, "X5DESCRI()", NIL, (cRD4Alias)->RA_FILIAL))
						::EmployeeData:ListOfEmployee[nFunc]:CostId			:= (cRD4Alias)->RA_CC
						::EmployeeData:ListOfEmployee[nFunc]:Cost				:= Alltrim(Posicione('CTT',1,xFilial("CTT",(cRD4Alias)->RA_FILIAL)+(cRD4Alias)->RA_CC,'CTT->CTT_DESC01'))

                        ::EmployeeData:ListOfEmployee[nFunc]:FunctionId       := (cRD4Alias)->RA_CODFUNC
                        ::EmployeeData:ListOfEmployee[nFunc]:FunctionDesc     := Alltrim(Posicione('SRJ',1,xFilial("SRJ",SRA->RA_FILIAL)+(cRD4Alias)->RA_CODFUNC,'SRJ->RJ_DESC'))

                        ::EmployeeData:ListOfEmployee[nFunc]:PositionId     := (cRD4Alias)->RA_CARGO
                        //Busca dados de substituto para gestao publica    
                        If cGSP == "3" // Gestao Publica - MP
                           BEGINSQL alias cAuxAlias2
                               SELECT SQ3.Q3_DESCSUM, SQ3.Q3_SUBSTIT 
                                       FROM %table:SQ3% SQ3
                                       WHERE SQ3.Q3_FILIAL = %xfilial:SQ3%          AND
                                              SQ3.Q3_CARGO  = %exp:(cRD4Alias)->RA_CARGO%   AND
                                              SQ3.%notDel%                   
                           EndSql
                    
                           If !(cAuxAlias2)->(Eof())
                              ::EmployeeData:ListOfEmployee[nFunc]:Position           := (cAuxAlias2)->Q3_DESCSUM

                              If (cAuxAlias2)->Q3_SUBSTIT == '1'
                                  ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .T.
                              Else
                                  ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst  := .F.
                              EndIf
                           Else
                               ::EmployeeData:ListOfEmployee[nFunc]:Position            := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
                               ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst      := .F.
                           EndIf
                          (cAuxAlias2)->(dbCloseArea())       
                        Else
                           ::EmployeeData:ListOfEmployee[nFunc]:Position                := Alltrim(Posicione('SQ3',1,xFilial("SQ3")+(cRD4Alias)->RA_CARGO,'SQ3->Q3_DESCSUM'))
                           ::EmployeeData:ListOfEmployee[nFunc]:FunctionSubst          := .F.
                        EndIf


						::EmployeeData:ListOfEmployee[nFunc]:Salary			:= (cRD4Alias)->RA_SALARIO
						::EmployeeData:ListOfEmployee[nFunc]:total           := 1
	
						::EmployeeData:ListOfEmployee[nFunc]:FilialDescr		:= Alltrim(Posicione("SM0",1,cnumemp,"M0_FILIAL"))
						::EmployeeData:ListOfEmployee[nFunc]:CatFunc		    := (cRD4Alias)->RA_CATFUNC
						::EmployeeData:ListOfEmployee[nFunc]:CatFuncDesc		:= Alltrim(FDESC("SX5","28"+(cRD4Alias)->RA_CATFUNC,"X5DESCRI()"))
						::EmployeeData:ListOfEmployee[nFunc]:HoursMonth		:= Alltrim(Str((cRD4Alias)->RA_HRSMES))
							
				        // Verificar se possui alguma solicitacao para o funcionario de acordo com o tipo de requisicao(RequestType)
						::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic 		:= .F.
						
						//Busca as chaves dos departamentso que o funcionario e' responsavel para verificar
						//todos os departamentos abaixo do nivel hierarquico da chave
			            BeginSQL ALIAS cAuxAlias1
							SELECT RD4.RD4_ITEM
							FROM %table:SQB% SQB
							INNER JOIN %table:RD4% RD4 ON RD4.RD4_CODIDE = SQB.QB_DEPTO
							WHERE RD4.RD4_CODIGO = %exp:cVision% AND
						      	  RD4.RD4_FILIAL = %xfilial:RD4% AND
							      %exp:cFilRD4%
						      	  SQB.QB_FILRESP = %exp:(cRD4Alias)->RA_FILIAL% 	AND 
						      	  SQB.QB_MATRESP = %exp:(cRD4Alias)->RA_MAT% 	AND
						      	  SQB.QB_FILIAL  = %exp:cFilSQB% 	AND
						      	  RD4.%notDel%                   AND
						      	  SQB.%notDel%            
			            EndSQL
                   
	                   If !(cAuxAlias1)->(Eof())
	                       ::EmployeeData:ListOfEmployee[nFunc]:PossuiEquipe := .T.
	                   Else
	                       ::EmployeeData:ListOfEmployee[nFunc]:PossuiEquipe := .F.
	                   EndIf
	                   (cAuxAlias1)->(dbCloseArea())
	                   
						Do Case
							Case Self:RequestType == "A" //Treinamento
								cCampoMat  := 'RA3_MAT'
							Case Self:RequestType == "B" //Ferias
								cCampoMat  := 'R8_MAT'
							Case Self:RequestType == "4" //Transferencia
								cCampoMat  := 'RE_MATD'
							Case Self:RequestType == "6" //Desligamento
								cCampoMat  := 'RA_MAT'
							Case Self:RequestType == "8" //Justificativa
								cCampoMat  := 'RF0_MAT'
							Case Self:RequestType == "7" //Acao Salarial
								cCampoMat  := 'RB7_MAT'

                            Case Self:RequestType == "N" //Gestao Publica - alteracao de jornada
                                cCampoMat  := 'PF_MAT'
                            Case Self:RequestType == "O" //Gestao Publica - Saldo de ferias
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "P" //Gestao Publica - programacao de ferias
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "Q" //Gestao Publica - diaria
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "R" //Gestao Publica - Licenca e afastamento
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "S" //Gestao Publica - Certidao Funcional
                                cCampoMat  := 'RA_MAT'
                            Case Self:RequestType == "T" //Gestao Publica - dias de folga
                                cCampoMat  := 'RA_MAT'

							OtherWise  
								cCampoMat  := ''
						EndCase
						
						If cCampoMat != ''
							BeginSql alias cAuxAlias1
								SELECT RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH4.RH4_CAMPO, RH4.RH4_VALNOV
								FROM  %table:RH3% RH3 
								INNER JOIN %table:RH4% RH4
									ON 	RH3.RH3_FILIAL = RH4.RH4_FILIAL AND 
										RH3.RH3_CODIGO = RH4.RH4_CODIGO
								WHERE 
									RH4.RH4_CAMPO      = %exp:cCampoMat%			AND
									RH4.RH4_VALNOV     = %exp:(cRD4Alias)->RA_MAT%	AND
									RH3.RH3_STATUS    in ('1', '4')    				AND
									RH3.RH3_TIPO       = %exp:Self:RequestType% 	AND
									RH4.%notDel%             				    	AND
									RH3.%notDel%
							EndSql
				                   
							If !(cAuxAlias1)->(Eof())
								::EmployeeData:ListOfEmployee[nFunc]:PossuiSolic := .T.
							EndIf
							(cAuxAlias1)->(dbCloseArea())
						EndIf
					EndIf
				EndIf
											
				(cRD4Alias)->( DbSkip() )
			EndDo

			(cRD4Alias)->( DbCloseArea() )
		#ENDIF
		EndIf

	Else
		lRetorno := .F.
		SetSoapFault("GetStructure3",PorEncode(STR0004))	 //"Participante nao encontrado no cadastro de funcionários."
	EndIf
	
	RestArea(aAreaSQB)
		
RETURN lRetorno
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fEstrutDepto	 ³ Autor ³Tatiane V. Matias   ³Data ³11.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de listagem da estrutura de departamentos qdo nao      ³±±
±±³          ³utilizado visao.                                              ³±±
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
Function fEstrutDepto( cFilMat )
Local aArea      := GetArea()
Local lCont      := .T.   
Local nChave     := 0
Local nPos		   := 0
Local cDeptos    := ""
Local cAuxDeptos := ""
Local cChave	   := ""
Local cFilResp	:= "%'" + xFilial( "SQB", cFilMat ) + "'%"
Local cNome      := ""  
Local cCatFunc   := ""  
Local cSQBAlias  := "SQB"
Local cEmpSM0	   := SM0->M0_CODIGO
Local aDeptos    := {}  
Local aRetSubst  := {}

//O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. 
//Se existir o parametro MV_VDFLOGO, eh porque eh GSP-MP (novo modelo de GSP).
Local cGSP := SuperGetMv("MV_GSPUBL",,"1")
If cGSP == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGSP := "3"
EndIf

	While lCont
		#IFDEF TOP 
			cSQBAlias := "QSQB"
			cDeptos   := if(Empty(cDeptos),"%('')%",cDeptos)
			
			BeginSql alias cSQBAlias
							
				SELECT *
				FROM %table:SQB% SQB  
				INNER JOIN %table:SRA% SRA
				ON  SQB.QB_FILRESP  = SRA.RA_FILIAL  AND
				    SQB.QB_MATRESP  = SRA.RA_MAT     AND
				    SRA.%notDel%
				LEFT JOIN %table:RDZ% RDZ    
				ON  RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
				 	RDZ.RDZ_FILIAL = %xfilial:RDZ%    AND
				 	RDZ.RDZ_EMPENT = %exp:cEmpSM0%    AND					
				 	RDZ.%notdel%
				LEFT JOIN %table:RD0% RD0    
				ON  RD0.RD0_CODIGO = RDZ.RDZ_CODRD0  AND
					RD0.RD0_FILIAL = %xfilial:RD0%    AND
					RD0.%notdel%
				WHERE SQB.QB_FILRESP <> ' '          AND
					  SQB.QB_MATRESP <> ' '			   AND
					  SQB.QB_DEPSUP IN %exp:cDeptos%  AND
					  SQB.QB_FILIAL = %exp:cFilResp%  AND
			    	  SQB.%notDel%     
		
			EndSql     
            
			cDeptos := ""
			nChave  := 0
			While (cSQBAlias)->( !Eof() )
				cNome := if(!Empty((cSQBAlias)->RA_NOMECMP),(cSQBAlias)->RA_NOMECMP,If(!Empty((cSQBAlias)->RD0_NOME),(cSQBAlias)->RD0_NOME,""))
				cDeptos += "'" + Alltrim((cSQBAlias)->QB_DEPTO) + "',"
		#ELSE
			dbSelectArea(cSQBAlias)
			(cSQBAlias)->( dbGoTop() )
			(cSQBAlias)->( dbSetOrder(1) ) //QB_FILIAL+QB_DEPTO
            
			cAuxDeptos := ""
			nChave     := 0
			While (cSQBAlias)->( !Eof() ) .and. (cSQBAlias)->QB_FILIAL == xFilial(cSQBAlias)
				If (Empty((cSQBAlias)->QB_FILRESP) .and. Empty((cSQBAlias)->QB_MATRESP)) .or.;
				   (Empty(cDeptos) .and. !Empty((cSQBAlias)->QB_DEPSUP)) .or.;
				   (!Empty(cDeptos) .and. !((cSQBAlias)->QB_DEPSUP $ cDeptos))
						(cSQBAlias)->( dbSkip() )
						loop
				EndIf
				
				dbSelectArea("RDZ")
				RDZ->( dbGoTop() )
				RDZ->( dbSetOrder(1) ) //RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0
				If RDZ->( dbSeek(xFilial("RDZ") + cEmpSM0 + xFilial("SRA") + "SRA" + (cSQBAlias)->QB_FILRESP + (cSQBAlias)->QB_MATRESP))
					dbSelectArea("RD0")
					RD0->( dbGoTop() )
					RD0->( dbSetOrder(1) ) //RD0_FILIAL+RD0_CODIGO
					If RD0->( dbSeek(xFilial("RD0") + RDZ->RDZ_CODRD0) )
						cNome := RD0->RD0_NOME
					EndIf
				EndIf    
				If Empty(cNome)
					dbSelectArea("SRA")
					SRA->( dbGoTop() )
					SRA->( dbSetOrder(1) )
					If SRA->( dbSeek((cSQBAlias)->QB_FILRESP + (cSQBAlias)->QB_MATRESP))
						if ! Empty(SRA->RA_NOMECMP)
							cNome    := SRA->RA_NOMECMP
						Else
							cNome    := SRA->RA_NOME
						EndIf
                   		cCatFunc := SRA->RA_CATFUNC
					EndIf
				EndIf
				cAuxDeptos += Alltrim((cSQBAlias)->QB_DEPTO) + "*"
		#ENDIF
			
				If (nPos := aScan(aDeptos,{|x| x[1] == (cSQBAlias)->QB_DEPSUP})) > 0
					cChave := aDeptos[nPos][5]
				Else
					cChave := ""
				EndIf       
				    
				nChave++
				
				//Verifica se haverá duplicidade de keyini.
				While (nPos := aScan(aDeptos,{|x| x[5] == cChave + StrZero(nChave, 3) })) > 0 
					nChave++
				EndDo
				
				If (cSQBAlias)->(FieldPos("QB_KEYINI")) > 0
					If Empty((cSQBAlias)->QB_KEYINI)
						cChave := cChave + StrZero(nChave, 3)
					Else 
						cChave := Alltrim((cSQBAlias)->QB_KEYINI) 
					EndIf 
				Else
					cChave = cChave + StrZero(nChave, 3)
				EndIf
				aAdd(aDeptos, {	(cSQBAlias)->QB_DEPTO,;
      								(cSQBAlias)->QB_FILRESP,;
		    						(cSQBAlias)->QB_MATRESP,;
			    					cNome,;
				    				(cChave ),;
					    			(cSQBAlias)->QB_DESCRIC,;
                            cCatFunc} )
                            
				(cSQBAlias)->( dbSkip() )
			EndDo         
		         
		#IFDEF TOP 
			If !(Empty(cDeptos))
				cDeptos := "%(" + substr(cDeptos, 1, len(cDeptos)-1)+ ")%"
			Else
				lCont := .F.
			EndIf
		#ELSE
			If !(Empty(cAuxDeptos))
				cDeptos := "'" + substr(cAuxDeptos, 1, len(cAuxDeptos)-1) + "'"
			Else
				lCont := .F.
			EndIf
		#ENDIF
		(cSQBAlias)->( dbCloseArea() )
   	EndDo

   //Busca dados de substituto do responsavel para gestao publica    
   If cGSP == "3" // Gestao Publica - MP
      For nPos := 1 to Len(aDeptos)
          aRetSubst := fVerRI8(aDeptos[nPos][2], aDeptos[nPos][3], dDataBase, dDataBase, .T., .F., .F., .T., .F., .T.)
          If ValType( aRetSubst ) != "A"
              aRetSubst  := {}
          EndIf

          If Len(aRetSubst) > 0
             aDeptos[nPos][2] := aRetSubst[1][7]                                              		  //Filial
             aDeptos[nPos][3] := aRetSubst[1][8]                                                	  //Matricula
            
            If ! Empty(Posicione("SRA",1,aRetSubst[1][7] + aRetSubst[1][8],"RA_NOMECMP"))
            	aDeptos[nPos][4] := SRA->RA_NOMECMP //Nome	
            Else
            	aDeptos[nPos][4] := SRA->RA_NOME	//Nome
            EndIf
            
          EndIf
      Next nPos   
   EndIf

	RestArea(aArea)

Return aDeptos
      
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fBuscaSuperior ³ Autor ³Tatiane V. Matias   ³Data ³11.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao que ira retornar as informacoes do superior conforme   ³±±
±±³          ³parametros passados.                                          ³±±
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
Function fBuscaSuperior(cFilFun, cMatFun, cDepto, aDeptos, cTipoOrg, cVisao, cTpRequest,cFilSol, cMatSol)

	Local lCont        := .T.
	Local nSupLevel	   := 0  
	Local nPos         := 0 
	Local cSupFilial    := ""
	Local cSupMat	      := ""
	Local cSupNome     := ""
   Local cSupCateg    := ""
	Local cChave       := ""  
	Local cTree        := ""
	Local cSupAlias    := "QSUP"
	Local cAuxAlias    := "QAUX"
	Local cEmpSM0	      := SM0->M0_CODIGO    
	Local aSuperior    := {}
	Local aSupRD4		:= {}
	Local nPosSup		:= 0
	Local aArea 		:= getArea()
	                                                            
	DEFAULT cFilFun    := ""
	DEFAULT cMatFun    := ""
	DEFAULT cDepto     := ""
	DEFAULT cVisao     := ""                                                      
	DEFAULT cTpRequest := ""
	DEFAULT cFilSol    	:= cFilFun
	DEFAULT cMatSol    	:= cMatFun	
	//====================================================================================
	//= Departamento (sem visao)
	//====================================================================================
	If cTipoOrg == "0"
		DEFAULT aDeptos := fEstrutDepto()
		
		cSupFilial 	:= ""
		cSupMat		:= ""
		cSupNome   	:= ""
		nSupLevel	:= 99
			
		If (nPos := aScan(aDeptos, {|x| x[1] == cDepto})) > 0
			cChave := aDeptos[nPos][5]
                             
			lCont := .T.
			While lCont              
				If (nPos := aScan(aDeptos, {|x| x[5] == cChave})) > 0	 
					If	!( aDeptos[nPos][2] == cFilSol .and. aDeptos[nPos][3] == cMatSol )									
						cSupFilial 	:= aDeptos[nPos][2]
						cSupMat		:= aDeptos[nPos][3]
						cSupNome	   := aDeptos[nPos][4]
	                	cSupCateg    := aDeptos[nPos][7]
						nSupLevel	   := (len(cChave)/3)-1
						lCont        := .F.
					Else
						cChave := substr(cChave,1,len(cChave)-3)
						cSupFilial 	:= "" 
						cSupMat		:= ""
						cSupNome	   := ""
	                    cSupCateg    := ""
						nSupLevel	   := 99
						lCont        := .F.
					EndIf
				EndIf
			EndDo
		EndIf

		aAdd( aSuperior, { cSupFilial,;
		                  cSupMat   ,;
		                  cSupNome  ,;
	    		            nSupLevel ,;
	    		            cChave    ,;
                        cSupCateg   ;
						 })

	#IFDEF TOP 
	//====================================================================================
	//= Posto
	//====================================================================================
	ElseIf cTipoOrg == "1" 
		
		BeginSql alias cSupAlias
		
			SELECT SUP.RD4_CHAVE, RCXSUP.RCX_FILFUN, RCXSUP.RCX_MATFUN, SRA.RA_NOME, SRA.RA_NOMECMP, SRA.RA_CATFUNC, RD0.RD0_NOME
			FROM %table:RCX% RCX
			INNER JOIN %table:RD4% RD4    ON RD4.RD4_CODIDE   = RCX.RCX_POSTO
			INNER JOIN %table:RD4% SUP    ON SUP.RD4_FILIAL   = RD4.RD4_FILIAL    AND
			                                 SUP.RD4_CODIGO   = RD4.RD4_CODIGO    AND
			                                 SUP.RD4_ITEM     = RD4.RD4_TREE      
			INNER JOIN %table:RCX% RCXSUP ON RCXSUP.RCX_POSTO = SUP.RD4_CODIDE
			INNER JOIN %table:SRA% SRA    ON SRA.RA_FILIAL    = RCXSUP.RCX_FILFUN AND
		                                     SRA.RA_MAT       = RCXSUP.RCX_MATFUN
			INNER JOIN %table:RDZ% RDZ    ON RDZ.RDZ_CODENT   = SRA.RA_FILIAL || SRA.RA_MAT
			INNER JOIN %table:RD0% RD0    ON RD0.RD0_CODIGO   = RDZ.RDZ_CODRD0
			WHERE RD0.RD0_FILIAL    = %xfilial:RD0%     AND
				  RDZ.RDZ_EMPENT    = %exp:cEmpSM0%     AND					
				  RDZ.RDZ_FILIAL    = %xfilial:RDZ%  AND
				  SRA.RA_SITFOLH    <> 'D'           AND
			      RCXSUP.RCX_FILIAL = %xfilial:RCX%  AND
				  RD4.RD4_FILIAL    = %xfilial:RD4%  AND
				  RD4.RD4_CODIGO    = %exp:cVisao%   AND 
				  RCX.RCX_MATFUN    = %exp:cMatFun%  AND
				  RCX.RCX_FILFUN    = %exp:cFilFun%  AND
			      RCX.RCX_SUBST     = '2'            AND
				  RCX.RCX_TIPOCU    = '1'            AND
				  RCX.RCX_FILIAL    = %xfilial:RCX%  AND
		    	  RCXSUP.%notDel%                    AND
				  RD0.%notdel%						 AND
				  RDZ.%notdel%						 AND
				  SRA.%notdel%						 AND
		    	  SUP.%notDel%                       AND
		    	  RD4.%notDel%                       AND
		    	  RCX.%notDel%                 

		EndSql     
		
		If (cSupAlias)->( !Eof() )
			aAdd( aSuperior, { (cSupAlias)->RCX_FILFUN,;
			                  (cSupAlias)->RCX_MATFUN   ,;
			                  if(!Empty((cSupAlias)->RA_NOMECMP),(cSupAlias)->RA_NOMECMP,If(!Empty((cSupAlias)->RD0_NOME),(cSupAlias)->RD0_NOME,"")),;
		    	              (len(Alltrim((cSupAlias)->RD4_CHAVE))/3)-1,;
		    	              (cSupAlias)->RD4_CHAVE,;
                           If(!Empty((cSupAlias)->RA_NOME),(cSupAlias)->RA_CATFUNC,"");
							 })
		EndIf
		
		(cSupAlias)->( dbCloseArea() )
	
	//====================================================================================
	//= Departamento (com visao)
	//====================================================================================
	ElseIf cTipoOrg == "2"                                                       
	
		BeginSql alias cSupAlias
		
			SELECT SQB.QB_FILRESP, SQB.QB_MATRESP, SRA.RA_NOME, SRA.RA_NOMECMP, SRA.RA_CATFUNC, RD0.RD0_NOME, RD4.RD4_TREE, RD4_CHAVE
			FROM %table:SQB% SQB                          
			INNER JOIN %table:SRA% SRA ON  SQB.QB_FILRESP  = SRA.RA_FILIAL  AND
			                               SQB.QB_MATRESP  = SRA.RA_MAT     
			INNER JOIN %table:RDZ% RDZ ON  RDZ.RDZ_CODENT  = SRA.RA_FILIAL || SRA.RA_MAT
			INNER JOIN %table:RD0% RD0 ON  RD0.RD0_CODIGO  = RDZ.RDZ_CODRD0
			INNER JOIN %table:RD4% RD4 ON RD4.RD4_CODIDE = SQB.QB_DEPTO
			WHERE RD4.RD4_CODIGO = %exp:cVisao%   AND
				  RD4.RD4_FILIAL = %xfilial:RD4%  AND
				  RD0.RD0_FILIAL = %xfilial:RD0%  AND
			 	  RDZ.RDZ_FILIAL = %xfilial:RDZ%  AND
			 	  RDZ.RDZ_EMPENT = %exp:cEmpSM0%  AND					
				  SQB.QB_DEPTO   = %exp:cDepto%   AND
				  SQB.QB_FILIAL  = %xfilial:SQB%  AND
			      RD4.%notDel%                 AND
				  RD0.%notdel%					   AND
			 	  RDZ.%notdel%  				     AND
			      SRA.%notDel%					  AND
		    	  SQB.%notDel%                 

		EndSql     

		If (cSupAlias)->( !Eof() )
				aAdd( aSupRD4, { (cSupAlias)->QB_FILRESP,;
				                   (cSupAlias)->QB_MATRESP,;
				                   if(!Empty((cSupAlias)->RA_NOMECMP),(cSupAlias)->RA_NOMECMP,If(!Empty((cSupAlias)->RD0_NOME),(cSupAlias)->RD0_NOME,"")),;
		    		               (len(Alltrim((cSupAlias)->RD4_CHAVE))/3)-1,;
		    		               (cSupAlias)->RD4_CHAVE,;
                               If(!Empty((cSupAlias)->RA_NOME),(cSupAlias)->RA_CATFUNC,"");		    		               
								 })

				cTree := (cSupAlias)->RD4_TREE

				lCont := .T.
				While lCont
					BeginSql alias cAuxAlias
						SELECT SRA.RA_FILIAL , SRA.RA_MAT, SRA.RA_NOME, SRA.RA_NOMECMP, SRA.RA_CATFUNC, RD0.RD0_NOME, RD4.RD4_CHAVE, RD4.RD4_TREE
						FROM %table:RD4% RD4
						INNER JOIN %table:SQB% SQB ON  SQB.QB_DEPTO   = RD4.RD4_CODIDE AND
						                               SQB.QB_FILIAL  = %xfilial:SQB%  AND
					    	                           SQB.%notDel%
						INNER JOIN %table:SRA% SRA ON  SQB.QB_FILRESP = SRA.RA_FILIAL  AND
						                               SQB.QB_MATRESP = SRA.RA_MAT     AND
						                               SRA.%notDel%
						LEFT JOIN %table:RDZ% RDZ  ON  RDZ.RDZ_CODENT = SRA.RA_FILIAL || SRA.RA_MAT AND
						 	                           RDZ.RDZ_FILIAL = %xfilial:RDZ%  AND
						 	                           RDZ.RDZ_EMPENT = %exp:cEmpSM0%  AND					
						 	                           RDZ.%notdel%
						LEFT JOIN %table:RD0% RD0  ON  RD0.RD0_CODIGO = RDZ.RDZ_CODRD0 AND
							                           RD0.RD0_FILIAL = %xfilial:RD0%  AND
							                           RD0.%notdel%
						WHERE RD4.RD4_ITEM   = %exp:cTree%   AND
						      RD4.RD4_CODIGO = %exp:cVisao% AND
						      RD4.RD4_FILIAL = %xfilial:RD4% AND
						      RD4.%notDel%

					EndSql 


					If (cAuxAlias)->( Eof() ) 
						lCont := .F. 
					Else
						aAdd( aSupRD4, { (cAuxAlias)->RA_FILIAL,;
						                   (cAuxAlias)->RA_MAT   ,;
		    		    		           if(!Empty((cAuxAlias)->RA_NOMECMP),(cAuxAlias)->RA_NOMECMP,If(!Empty((cAuxAlias)->RD0_NOME),(cAuxAlias)->RD0_NOME,"")),;
		    		    		           (len(Alltrim((cAuxAlias)->RD4_CHAVE))/3)-1,;
				    		               (cAuxAlias)->RD4_CHAVE,;
                                     If(!Empty((cAuxAlias)->RA_NOME),(cAuxAlias)->RA_CATFUNC,"");
										 })

						cTree := (cAuxAlias)->RD4_TREE
						(cAuxAlias)->( DbCloseArea() )
					EndIf
				EndDo                 
				(cAuxAlias)->( DbCloseArea() )
		EndIf
		(cSupAlias)->( dbCloseArea() )
		If Len(aSupRD4) > 0
			nPosSup := aScan(aSupRD4, {|x| x[1] == cFilSol .And. x[2] == cMatSol}) + 1
			While nPosSup <= Len(aSupRD4) .And. (aSupRD4[nPosSup][1] == cFilSol .AND. aSupRD4[nPosSup][2] == cMatSol)
				nPosSup++
			EndDo
			If nPosSup <= Len(aSupRD4)
				aadd(aSuperior,aSupRD4[nPosSup])
			EndIf
		EndIf

	#ENDIF
	EndIf
	RestArea(aArea)
	
Return aSuperior


Function fGetEmployee(cVisao, cChave)
	Local cHierarquia	:= Posicione("RDK", 1, xFilial("RDK")+cVisao, "RDK_HIERAR")
	Local cQuery		:= GetNextAlias()
	Local aReturn
	Local aArea      	:= GetArea()        
	Local lQuery		:= .F.

	If cHierarquia = "1"	//Deptos
		BEGINSQL ALIAS cQuery
			SELECT
				RCX.RCX_FILFUN,
				RCX.RCX_MATFUN
			FROM %table:RD4% RD4 
			INNER JOIN %table:RCL% RCL
				ON RCL.RCL_DEPTO = RD4.RD4_CODIDE			 
			INNER JOIN %table:RCX% RCX
				ON RCL.RCL_POSTO = RCX.RCX_POSTO
			WHERE
				RD4.RD4_FILIAL = %xFilial:RD4% AND
				RD4.RD4_CODIGO = %exp:cVisao% AND 
				RCX.RCX_FILIAL = %xFilial:RCX% AND
				RD4.RD4_CHAVE = %exp:cChave% AND
				RCX.RCX_SUBST  = '2' AND
				RCX.RCX_TIPOCU = '1' AND
				RCL.RCL_FILIAL = %xFilial:RCL% AND
				RCX.%NotDel% AND
				RD4.%NotDel% AND
				RCL.%NotDel%
		ENDSQL  
		lQuery := .T.
	ElseIf cHierarquia = "2"	//Postos
		BEGINSQL ALIAS cQuery
			SELECT
				RCX.RCX_FILFUN,
				RCX.RCX_MATFUN
			FROM %table:RD4% RD4
			INNER JOIN %table:RCX% RCX
				 ON RD4.RD4_CODIDE = RCX.RCX_POSTO
			WHERE
			   RD4.RD4_CODIGO = %exp:cVisao% AND 
			   RD4.RD4_FILIAL = %xFilial:RD4% AND
			   RD4.RD4_CHAVE = %exp:cChave% AND
			   RCX.RCX_SUBST  = '2' AND
			   RCX.RCX_TIPOCU = '1' AND
			   RCX.RCX_FILIAL = %xFilial:RCX% AND
			   RCX.%NotDel% AND
			   RD4.%NotDel%
		ENDSQL
		lQuery := .T.
	EndIf		   

	If lQuery
		If !(cQuery)->(Eof())
			aReturn:= {(cQuery)->RCX_FILFUN, (cQuery)->RCX_MATFUN}
		EndIf
	
		(cQuery)->( dbCloseArea() ) 
	
		RestArea(aArea)
	Endif
Return aReturn


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |fBuscaChaveFunc³ Autor ³Rogerio Ribeiro     ³Data ³11.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao que ira retornar a chave do funcionario em determinada ³±±
±±³          ³visao.                                                        ³±±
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
Function fBuscaChaveFuncionario(cFilFun, cMatFun, cVisao, cDepartment)
	Local aArea		:= GetArea()
	Local cRD4Alias	:= GetNextAlias()
	Local cChave	:= ""
	Local cFilRD4	:= ""
	Local cFilRDK	:= ""
	Local cFilSQB	:= ""
	Local cTypeOrg
	Local aDeptos, cDepto
	DEFAULT cDepartment := ""

	TipoOrg(@cTypeOrg, cVisao)
	    	
	If cTypeOrg == "0"
		aDeptos	:= fEstrutDepto()
		cDepto	:= FDesc("SRA", cMatFun, "SRA->RA_DEPTO", NIL, cFilFun, 1)
			
		If (nPos := aScan(aDeptos, {|x| x[1] == cDepto})) > 0
			cChave:= aDeptos[nPos][5]
		EndIf
	//====================================================================================
	//= Postos 
	//====================================================================================
	ElseIf cTypeOrg == "1"
		//Selecionar dados do funcionario logado
		BeginSql alias cRD4Alias
												 
			SELECT
				RD4.RD4_CHAVE
			FROM %table:RD4% RD4
			INNER JOIN %table:RCX% RCX
				 ON RD4.RD4_CODIDE = RCX.RCX_POSTO
			INNER JOIN %table:RDK% RDK
				 ON RD4.RD4_FILIAL = RDK.RDK_FILIAL
				AND RD4.RD4_CODIGO = RDK.RDK_CODIGO
			WHERE
			   RDK.RDK_HIERAR = '2' AND
			   RDK.RDK_TIPO   = '1' AND
			   RD4.RD4_CODIGO = %exp:cVisao% AND 
			   RD4.RD4_FILIAL = %xfilial:RD4% AND
   			   RCX.RCX_FILFUN = %exp:cFilFun% AND
			   RCX.RCX_MATFUN = %exp:cMatFun% AND
			   RCX.RCX_SUBST  = '2' AND
			   RCX.RCX_TIPOCU = '1' AND
			   RCX.RCX_FILIAL = %xfilial:RCX% AND
			   RDK.%notDel% AND
			   RCX.%notDel% AND
			   RD4.%notDel%
		EndSql
     

		If (cRD4Alias)->( !Eof() )
			cChave := (cRD4Alias)->RD4_CHAVE        
		EndIf

		(cRD4Alias)->( DbCloseArea() )		
	ElseIf cTypeOrg == "2"
		//====================================================================================
		//= Departamento (com visao)
		//====================================================================================
		If Empty(cDepartment)
			cDepto	:= FDesc("SRA", cMatFun, "SRA->RA_DEPTO", NIL, cFilFun, 1)
		Else
			cDepto := cDepartment
		EndIf
		cFilRD4 :=  xFilial("RD4", cFilFun )		
		cFilRDK :=  xFilial("RDK", cFilFun )		
		cFilSQB :=  xFilial("SQB", cFilFun )		
		//Selecionar dados do funcionario logado
		BeginSql alias cRD4Alias	
			SELECT 
				RD4.RD4_CHAVE
			FROM %Table:RD4% RD4 
			INNER JOIN %Table:RDK% RDK
				 ON RD4.RD4_CODIGO = RDK.RDK_CODIGO
			WHERE
				RD4.RD4_FILIAL = %exp:cFilRD4% AND
				RD4.RD4_FILIDE = %exp:cFilSQB% AND 
				RD4.RD4_CODIDE = %exp:cDepto% AND 
				RDK.RDK_FILIAL = %exp:cFilRDK% AND
				RDK.RDK_CODIGO = %exp:cVisao% AND 
				RDK.RDK_HIERAR = '1' AND
				RDK.RDK_TIPO   = '1' AND
				RD4.%notDel% AND
				RDK.%notDel%
		EndSql
	
		If (cRD4Alias)->( !Eof() )
			cChave := (cRD4Alias)->RD4_CHAVE        
		EndIf

		(cRD4Alias)->( DbCloseArea() )
	EndIf  	
	
	RestArea(aArea)
Return AllTrim(cChave)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetEmployee    ³ Autor ³Tatiane V. Matias   ³Data ³28.03.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo que retorna informacoes sobre determinado funcionario  ³±±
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
WSMETHOD GetEmployee WSRECEIVE ParticipantId, EmployeeFil, Registration, Vision WSSEND EmployeeData WSSERVICE OrgStructure
	Local nI			:= 0
	Local lRet			:= .T.
	Local aDados			:= {}
	Local aRet			:= {}
	Local aRetSup			:= {}

	DEFAULT Self:ParticipantId	:= ""
	DEFAULT Self:EmployeeFil	:= ""
	DEFAULT Self:Registration	:= ""
	DEFAULT Self:Vision		:= ""

	::EmployeeData:ListOfEmployee := {}

	If !Empty(Self:ParticipantID) .AND. Empty(Self:EmployeeFil) .AND. Empty(Self:Registration)
		If MatParticipant(SELF:ParticipantID, aRet)	            

			For nI := 1 to len(aRet)
				Self:EmployeeFil	:= aRet[nI,3]
				Self:Registration	:= aRet[nI,1]

				If fGetFunc(Self:EmployeeFil, Self:Registration, @aDados)
					AAdd(::EmployeeData:ListOfEmployee, WsClassNew('DataEmployee'))

					::EmployeeData:ListOfEmployee[nI]:EmployeeFilial	:= Self:EmployeeFil
					::EmployeeData:ListOfEmployee[nI]:Registration		:= Self:Registration
					::EmployeeData:ListOfEmployee[nI]:ParticipantID		:= aDados[1][5]
					::EmployeeData:ListOfEmployee[nI]:Department			:= aDados[1][2]
					::EmployeeData:ListOfEmployee[nI]:AdmissionDate		:= aDados[1][1]
					::EmployeeData:ListOfEmployee[nI]:DescrDepartment	:= fDesc('SQB',aDados[1][2],'SQB->QB_DESCRIC',,,1)
					::EmployeeData:ListOfEmployee[nI]:Name						:= AllTrim(aDados[1][3])
					::EmployeeData:ListOfEmployee[nI]:email					:= aDados[1][4]
			
					::EmployeeData:ListOfEmployee[nI]:Situacao				:= SRA->RA_SITFOLH
					::EmployeeData:ListOfEmployee[nI]:DescSituacao		:= AllTrim(fDesc("SX5", "31" + SRA->RA_SITFOLH, "X5DESCRI()", NIL, SELF:EmployeeFil))
			        
					If !Empty(Self:Vision)
						aRetSup := fBuscaSuperior(Self:EmployeeFil, Self:Registration, SRA->RA_DEPTO, NIL, NIL, Self:Vision)
					Else
						aRetSup := {}
					EndIf
					
					If Len(aRetSup) > 0
						::EmployeeData:ListOfEmployee[nI]:SupFilial      	:= aRetSup[1][1]
						::EmployeeData:ListOfEmployee[nI]:SupRegistration	:= aRetSup[1][2]
						::EmployeeData:ListOfEmployee[nI]:NameSup      		:= aRetSup[1][3]
						::EmployeeData:ListOfEmployee[nI]:LevelSup      	:= aRetSup[1][4]
					Else
						::EmployeeData:ListOfEmployee[nI]:SupFilial      	:= ""
						::EmployeeData:ListOfEmployee[nI]:SupRegistration	:= ""
						::EmployeeData:ListOfEmployee[nI]:NameSup      		:= ""
						::EmployeeData:ListOfEmployee[nI]:LevelSup      	:= 99
					EndIf	
				EndIf

			Next
		EndIf
	Else
		//Busca Matricula selecionada pelo usuario	
		If MatParticipant(SELF:ParticipantID, aRet)	            

			For nI := 1 to len(aRet)
				If Self:Registration	== aRet[nI,1]
					Self:EmployeeFil	:= aRet[nI,3]
				
					If fGetFunc(Self:EmployeeFil, Self:Registration, @aDados)
						AAdd(::EmployeeData:ListOfEmployee, WsClassNew('DataEmployee'))
	
						::EmployeeData:ListOfEmployee[1]:EmployeeFilial	:= Self:EmployeeFil
						::EmployeeData:ListOfEmployee[1]:Registration		:= Self:Registration
						::EmployeeData:ListOfEmployee[1]:ParticipantID	:= aDados[1][5]
						::EmployeeData:ListOfEmployee[1]:Department			:= aDados[1][2]
						::EmployeeData:ListOfEmployee[1]:AdmissionDate	:= aDados[1][1]
						::EmployeeData:ListOfEmployee[1]:DescrDepartment:= fDesc('SQB',aDados[1][2],'SQB->QB_DESCRIC',,,1)
						::EmployeeData:ListOfEmployee[1]:Name					:= AllTrim(aDados[1][3])
						::EmployeeData:ListOfEmployee[1]:email					:= aDados[1][4]
				
						::EmployeeData:ListOfEmployee[1]:Situacao				:= SRA->RA_SITFOLH
						::EmployeeData:ListOfEmployee[1]:DescSituacao		:= AllTrim(fDesc("SX5", "31" + SRA->RA_SITFOLH, "X5DESCRI()", NIL, SELF:EmployeeFil))
				        
						If !Empty(Self:Vision)
							aRetSup := fBuscaSuperior(Self:EmployeeFil, Self:Registration, SRA->RA_DEPTO, NIL, NIL, Self:Vision)
						Else
							aRetSup := {}
						EndIf
						
						If Len(aRetSup) > 0
							::EmployeeData:ListOfEmployee[1]:SupFilial      	:= aRetSup[1][1]
							::EmployeeData:ListOfEmployee[1]:SupRegistration	:= aRetSup[1][2]
							::EmployeeData:ListOfEmployee[1]:NameSup      		:= aRetSup[1][3]
							::EmployeeData:ListOfEmployee[1]:LevelSup      		:= aRetSup[1][4]
						Else
							::EmployeeData:ListOfEmployee[1]:SupFilial      	:= ""
							::EmployeeData:ListOfEmployee[1]:SupRegistration	:= ""
							::EmployeeData:ListOfEmployee[1]:NameSup      		:= ""
							::EmployeeData:ListOfEmployee[1]:LevelSup      		:= 99
						EndIf	
					Else
						SetSoapFault("GetEmployee", PorEncode(STR0004))
						lRet := .F.
					EndIf
				EndIf
			Next
		EndIf

	EndIf
	
	SRA->( DbCloseArea())
	RD0->( DbCloseArea())
	RDZ->( DbCloseArea())	
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetDepartment  ³ Autor ³Flavio S. Correa    ³Data ³24.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de listagem dos departamentos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
//Alex Adriano - 15/12/2009
//Paginacao dos resultados
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
WSMETHOD GetDepartment WSRECEIVE ParticipantID, Vision, FilterValue,Page, FilterField WSSEND DepartmentData WSSERVICE OrgStructure
	Local aArea		:= GetArea()
	Local aRet		:= {}
	Local lRet		:= .T.   
	Local cItem		:= ""
	Local cChave	:= ""
	Local cLike		:= ""
	Local cTipoOrg	:= ""
	Local cTabela	:= ""
	Local cWhere	:= ""   
	Local cAuxAlias := "QRD4"
	Local cAuxAlias1 := "QSQB"
	Local cVision	:= ::Vision  
	Local nI		:= 1
	Local nQtd		:= 0
	Local aDeptos	:= {}
   	Local nPosIni   := 1
	Local cFiltroCod   := ""
	Local cFiltroDescr := ""

	DEFAULT Self:Page:= 1
	DEFAULT Self:FilterField := ""
	DEFAULT Self:FilterValue := ""
	
	If Empty(::ParticipantID)
		SetSoapFault("GetStructure4",PorEncode(STR0004))	 //"Participante nao encontrado no cadastro de funcionários."
		Return .F.
	EndIf
	
	If Participant(::ParticipantID , aRet )
		If Len(aRet) > 0		
			If TipoOrg(@cTipoOrg, cVision)
				If cTipoOrg != "0"
					If !ChaveRD4(cTipoOrg, aRet, cVision, @cItem, @cChave, @cLike)
						SetSoapFault("GetStructure5",PorEncode(STR0003))	 //"Visao não encontrada"
						Return .F.
					EndIf       
				EndIf
			Else 
				SetSoapFault("GetStructure6",PorEncode(STR0003))	 //"Visao não encontrada"
				Return .F.
			EndIf	
		Else
			SetSoapFault("GetStructure7",PorEncode(STR0004))	 //"Participante nao encontrado no cadastro de funcionários."
			Return .F.
		EndIf	
	Else
		SetSoapFault("GetStructure8",PorEncode(STR0004))	 //"Participante nao encontrado no cadastro de funcionários."
		Return .F.
	EndIf      
	
	cWhere := "%"
	If !Empty(::FilterValue) .AND. !Empty(::FilterField)
	    if(::FilterField == "1")
	      cWhere += " AND SQB.QB_DEPTO LIKE '%" + Replace(::FilterValue,"'","") + "%'"
	    else
	      cWhere += " AND SQB.QB_DESCRIC LIKE '%" + Replace(::FilterValue,"'","") + "%'"
	    endif  
	EndIf	      
	cWhere += "%"
		
	If cTipoOrg == "1" //postos
		BeginSql alias cAuxAlias
			SELECT RD4.RD4_EMPIDE,RD4.RD4_FILIDE,RCL.RCL_DEPTO
			FROM %table:RD4% RD4
			INNER JOIN %table:RCX% RCX ON RCX.RCX_POSTO = RD4.RD4_CODIDE
			INNER JOIN %table:SRA% SRA ON RCX.RCX_FILFUN = SRA.RA_FILIAL	AND
										  RCX.RCX_MATFUN = SRA.RA_MAT
			INNER JOIN  %table:RCL% RCL ON RD4.RD4_FILIDE = RCL.RCL_FILIAL AND RD4.RD4_CODIDE = RCL.RCL_POSTO AND RCL.%notDel%
			INNER JOIN  %table:SQB% SQB ON SQB.QB_DEPTO = RCL.RCL_DEPTO AND SQB.%notDel%
			WHERE SRA.RA_SITFOLH <> 'D'              AND
			      RCX.RCX_SUBST  = '2'				 AND
				  RCX.RCX_TIPOCU = '1'               AND
			      RCX.RCX_FILIAL = %xfilial:RCX%     AND
				  RD4.RD4_CHAVE LIKE %exp:cLike%     AND
			      RD4.RD4_CODIGO = %exp:cVision%     AND
			      RD4.RD4_FILIAL = %xfilial:RD4%     AND                       
			      SQB.QB_FILIAL  = %xfilial:SQB%     AND
			      RD4.%notDel%                       AND
			      SRA.%notDel%                       AND
			      RCX.%notDel% 
			      %exp:cWhere%
			GROUP BY RD4.RD4_EMPIDE,RD4.RD4_FILIDE,RCL.RCL_DEPTO
			ORDER BY RD4.RD4_EMPIDE,RD4.RD4_FILIDE,RCL.RCL_DEPTO
		EndSql
		While !(cAuxAlias)->(Eof())
			aadd(aDeptos,{(cAuxAlias)->RD4_EMPIDE,(cAuxAlias)->RD4_FILIDE,(cAuxAlias)->RCL_DEPTO,''})
			(cAuxAlias)->(dbSkip())
		EndDo
		(cAuxAlias)->(dbCloseArea())
		
	ElseIf cTipoOrg == "2" //departamento com visao
		BeginSql alias cAuxAlias
			SELECT RD4.RD4_EMPIDE, RD4.RD4_FILIDE, RD4.RD4_CODIDE, RD4.RD4_CHAVE, RD4.RD4_CODIGO, RD4.RD4_ITEM
			FROM %table:RD4% RD4
			INNER JOIN  %table:SQB% SQB ON SQB.QB_FILIAL = RD4.RD4_FILIDE AND SQB.QB_DEPTO = RD4.RD4_CODIDE AND SQB.%notDel%
			WHERE RD4.RD4_CODIGO = %exp:cVision%  AND
			      RD4.RD4_FILIAL = %xfilial:RD4%  AND
				((SQB.QB_FILRESP  = %exp:aRet[3]%   AND
				SQB.QB_MATRESP = %exp:aRet[1]%  AND
				SQB.QB_FILIAL  = %exp:xFilial("SQB", aRet[3])%) OR
				(RD4.RD4_CHAVE LIKE %exp:cLike%))  AND
				RD4.%notDel%                 	  AND
				SQB.%notDel%
			      %exp:cWhere%
		EndSql 
		While !(cAuxAlias)->(Eof())
			aadd(aDeptos,{	(cAuxAlias)->RD4_EMPIDE,;
							(cAuxAlias)->RD4_FILIDE,;
							(cAuxAlias)->RD4_CODIDE,;
							(cAuxAlias)->RD4_CHAVE})
			(cAuxAlias)->(dbSkip())
		EndDo
		(cAuxAlias)->(dbCloseArea())
		
	Else //departamento sem visao
		If !Empty(::FilterValue) .AND. !Empty(::FilterField)
		    if(::FilterField == "1")
		      cFiltroCod   := Replace(::FilterValue,"'","")
		    else
		      cFiltroDescr := Replace(::FilterValue,"'","")
		    endif  
		EndIf	      

		aDeptos := GetDepto(aRet,cFiltroCod, cFiltroDescr)
	EndIf	
	
	::DepartmentData 				  := WsClassNew('TDepartmentData')
	::DepartmentData:PagesTotal       := Ceiling(Len(aDeptos) / PAGE_LENGTH)
	::DepartmentData:ListOfDepartment := {}

	If ::Page > 1
		nPosIni := ((Self:Page-1) * PAGE_LENGTH) + 1
	EndIf

	For nI := nPosIni To Len(aDeptos) 
		//estrutura de departamentos
		cTabela := "%SQB" + aDeptos[nI][1] + "0%"
			
		BeginSql alias cAuxAlias1
			SELECT SQB.*
			FROM %exp:cTabela% SQB
			WHERE SQB.QB_DEPTO = %exp:aDeptos[nI][3]%  AND
		      SQB.QB_FILIAL = %xfilial:SQB% AND
			      SQB.%notDel%			      
			      %exp:cWhere%
		EndSql 
	
		If !(cAuxAlias1)->(Eof())
		   	aadd(::DepartmentData:ListOfDepartment,WsClassNew('DataDepartment'))
			::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:DepartmentEmp	:= aDeptos[nI][1]
			::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:DepartmentFilial	:= (cAuxAlias1)->QB_FILIAL
			::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:Department		:= (cAuxAlias1)->QB_DEPTO
			::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:DescrDepartment	:= (cAuxAlias1)->QB_DESCRIC
			::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:KeyVision		:= aDeptos[nI][4] 
		    ::DepartmentData:ListOfDepartment[len(::DepartmentData:ListOfDepartment)]:TotalRegistros	:= Len(aDeptos)
	     	nQtd++
		EndIf
		(cAuxAlias1)->(dbCloseArea())    
		
		If len(::DepartmentData:ListOfDepartment) >= PAGE_LENGTH
			Exit
		EndIf
	Next nI
	
	If nQtd == 0
		SetSoapFault("GetDepartament",PorEncode(STR0011))
		Return .F.
	EndIf

	RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetPostos		 ³ Autor ³Flavio S. Correa    ³Data ³25.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Método de listagem dos Postos de um departamento     			³±±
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
WSMETHOD GetPostos WSRECEIVE CompanyID, DepartmentID, PostID, Page, FilterField, FilterValue, RequestType WSSEND PostData WSSERVICE OrgStructure
Local aArea		:= GetArea()
Local lRet		:= .T.   
Local nI		:= 1                 
Local nJ		:= 1                 
Local cDepto	:= Self:DepartmentID
Local cAuxAlias	:= "QRCL"
Local cAuxAlias1:= "QRCX"
Local cTabela 	:= ""//"%RCL" + ::CompanyId + "0%"
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "RCL_TPOSTO", "X3CBox()" ),,, 1 )	
Local aSx3Box1  := RetSx3Box( Posicione("SX3", 2, "RCL_STATUS", "X3CBox()" ),,, 1 )	
Local cWhere	:= ""

DEFAULT Self:Page:= 1
DEFAULT Self:CompanyId := cEmpAnt
DEFAULT Self:FilterField:= ""
DEFAULT Self:FilterValue:= ""
DEFAULT Self:RequestType:= ""

cTabela := "%" + GetTableName("RCL", Self:CompanyId) + "%"

cWhere := "%"
If !Empty(Self:PostID)
	cWhere += " AND RCL.RCL_POSTO = '" + Self:PostID + "'"
Else
	cWhere += " AND RCL.RCL_DEPTO = '" + cDepto + "'"
	
	If !Empty(Self:FilterField) .AND. !Empty(Self:FilterValue)
		cWhere += " AND RCL." + Self:FilterField + " LIKE '%" + Self:FilterValue + "%'"
	EndIf		
EndIf
cWhere += "%"

//checa se existe a tabela
If tcSqlExec("SELECT RCL_FILIAL FROM RCL" + ::CompanyId + "0 WHERE RCL_FILIAL='*' ") >= 0
	Self:PostData:= WsClassNew('TPostData')
	Self:PostData:ListOfPosts:= {}

	BEGINSQL ALIAS cAuxAlias
		SELECT COUNT(*) AS REGISTROS
		FROM %exp:cTabela% RCL
		WHERE RCL.%notDel%               
	          %exp:cWhere%
		      AND RCL.RCL_STATUS IN('1','2')
	ENDSQL 

	Self:PostData:PagesTotal:=	Ceiling((cAuxAlias)->REGISTROS / PAGE_LENGTH)
	(cAuxAlias)->(dbCloseArea())
	
	BeginSql alias cAuxAlias
		SELECT RCL.*
		FROM %exp:cTabela% RCL
		WHERE RCL.%notDel%               
	          %exp:cWhere%
		      AND RCL.RCL_STATUS IN('1','2')
		ORDER BY RCL.RCL_FILIAL,RCL.RCL_POSTO
	EndSql 
		
	If Self:Page > 1
		DBSkip((Self:Page-1) * PAGE_LENGTH)
	EndIf
	
	While !(cAuxAlias)->(Eof())	 .AND.;
		  Len(Self:PostData:ListOfPosts) < PAGE_LENGTH	
		AAdd(Self:PostData:ListOfPosts, WsClassNew('DataPostos'))
	
		Self:PostData:ListOfPosts[nI]:PostoEmp		:= ::CompanyId
		Self:PostData:ListOfPosts[nI]:PostFilial	:= (cAuxAlias)->RCL_FILIAL
		Self:PostData:ListOfPosts[nI]:Posto		:= (cAuxAlias)->RCL_POSTO
		Self:PostData:ListOfPosts[nI]:CodDepto		:= (cAuxAlias)->RCL_DEPTO
		Self:PostData:ListOfPosts[nI]:DescrDepto	:= Alltrim(Posicione("SQB",1,xFilial("SQB",(cAuxAlias)->RCL_FILIAL)+(cAuxAlias)->RCL_DEPTO, "SQB->QB_DESCRIC"))
		Self:PostData:ListOfPosts[nI]:Tipo			:= (cAuxAlias)->RCL_TPOSTO 
		Self:PostData:ListOfPosts[nI]:DescrTipo	:= 	Alltrim(aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = (cAuxAlias)->RCL_TPOSTO  } )][3])
		Self:PostData:ListOfPosts[nI]:Qtd			:= (cAuxAlias)->RCL_NPOSTO
		Self:PostData:ListOfPosts[nI]:Ocupado		:= (cAuxAlias)->RCL_OPOSTO
		Self:PostData:ListOfPosts[nI]:CodCargo		:= (cAuxAlias)->RCL_CARGO
		Self:PostData:ListOfPosts[nI]:DescrCargo	:= Alltrim(Posicione("SQ3",1,xFilial("SQ3",(cAuxAlias)->RCL_FILIAL)+(cAuxAlias)->RCL_CARGO,"Q3_DESCSUM"))
		Self:PostData:ListOfPosts[nI]:CodFuncao	:= (cAuxAlias)->RCL_FUNCAO
		Self:PostData:ListOfPosts[nI]:DescrFuncao	:= Alltrim(Posicione("SRJ",1,xFilial("SRJ",(cAuxAlias)->RCL_FILIAL)+(cAuxAlias)->RCL_FUNCAO,"RJ_DESC"))
		Self:PostData:ListOfPosts[nI]:CC			:= Alltrim((cAuxAlias)->RCL_CC)
		Self:PostData:ListOfPosts[nI]:DescrCC      := Alltrim(Posicione("CTT",1,xFilial("CTT",(cAuxAlias)->RCL_FILIAL)+(cAuxAlias)->RCL_CC,"CTT_DESC01"))
		Self:PostData:ListOfPosts[nI]:TipoContrato:= Alltrim((cAuxAlias)->RCL_TPCONT)
		Self:PostData:ListOfPosts[nI]:Salario		:= (cAuxAlias)->RCL_SALAR
		Self:PostData:ListOfPosts[nI]:CodStatus	:= (cAuxAlias)->RCL_STATUS
		Self:PostData:ListOfPosts[nI]:Status		:= 	Alltrim(aSx3Box1[Ascan( aSx3Box1, { |aBox| aBox[2] = (cAuxAlias)->RCL_STATUS  } )][3])
                 
		BeginSql alias cAuxAlias1
			SELECT RCX.RCX_FILFUN,RCX.RCX_MATFUN
			FROM %table:RCX% RCX
			WHERE RCX.RCX_POSTO = %exp:(cAuxAlias)->RCL_POSTO%  
			      AND RCX.%notDel%                
			      AND RCX.RCX_FILIAL = %xfilial:RCX%
			ORDER BY RCX.RCX_FILFUN,RCX.RCX_MATFUN
		EndSql

	    Self:PostData:ListOfPosts[nI]:Ocupantes := {}
	    nJ := 1
		While !(cAuxAlias1)->(Eof())
			aadd(Self:PostData:ListOfPosts[nI]:Ocupantes,WsClassNew('TOcupantes'))
             Self:PostData:ListOfPosts[nI]:Ocupantes[nJ]:Filial		:= (cAuxAlias1)->RCX_FILFUN
             Self:PostData:ListOfPosts[nI]:Ocupantes[nJ]:Matricula	:= (cAuxAlias1)->RCX_MATFUN
             
             If ! Empty(Posicione('SRA',1,(cAuxAlias1)->RCX_FILFUN+(cAuxAlias1)->RCX_MATFUN,'RA_NOMECMP'))
             	Self:PostData:ListOfPosts[nI]:Ocupantes[nJ]:Nome		:= Alltrim(SRA->RA_NOMECMP)
             Else 
             	Self:PostData:ListOfPosts[nI]:Ocupantes[nJ]:Nome		:= Alltrim(SRA->RA_NOME)
             EndIf
                                                  
             nJ++
			(cAuxAlias1)->(dbSkip())
		EndDo
		(cAuxAlias1)->(dbCloseArea())

        // Verificar se possui alguma solicitação de aumento de quadro para o departamento/posto.
		If Self:RequestType == "3" // Aumento de Quadro
			BeginSql alias cAuxAlias1
				SELECT 
					RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH4.RH4_CAMPO, RH4.RH4_VALNOV, RH4A.RH4_CAMPO, RH4A.RH4_VALNOV
				FROM 
					%table:RH3% RH3 
				INNER JOIN %table:RH4% RH4
					ON 	RH3.RH3_FILIAL = RH4.RH4_FILIAL AND 
						RH3.RH3_CODIGO = RH4.RH4_CODIGO
				INNER JOIN %table:RH4% RH4A
					ON 	RH4.RH4_FILIAL = RH4A.RH4_FILIAL AND
						RH4.RH4_CODIGO = RH4A.RH4_CODIGO
				WHERE 
					RH4A.RH4_CAMPO = 'RBT_CODPOS'                     AND 
					RH4A.RH4_VALNOV = %exp:(cAuxAlias)->RCL_POSTO%  AND
					RH4.RH4_CAMPO = 'RBT_DEPTO'                       AND
					RH4.RH4_VALNOV = %exp:(cAuxAlias)->RCL_DEPTO%   AND
					RH3.RH3_STATUS in ('1', '4')                      AND
					RH4.%notDel%                                        AND
					RH4A.%notDel%                                       AND
					RH3.%notDel%
			EndSql
                   
			If !(cAuxAlias1)->(Eof())
				Self:PostData:ListOfPosts[nI]:PossuiSolic := .T.
			Else
				Self:PostData:ListOfPosts[nI]:PossuiSolic := .F.
			EndIf
			(cAuxAlias1)->(dbCloseArea())
			
		Else	
			Self:PostData:ListOfPosts[nI]:PossuiSolic := .F.
		EndIf
			
		(cAuxAlias)->(dbSkip())
		nI++
	EndDo
	(cAuxAlias)->(dbCloseArea())
Else
	lRet := .F.
	SetSoapFault("GetPostos",PorEncode(STR0008)) // "Departamento não possui postos"
EndIf
	
RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PutPrtULogin	 ³ Autor ³Marcelo Faria       ³Data ³18.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza novo login unificado para o portal	 					   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal Protheus                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
WSMETHOD PutPrtULogin WSRECEIVE PrtEmpFil, PrtOriLogin, PrtUnifLogin, PrtAcess WSSEND WsNull WSSERVICE OrgStructure
Local lR7                       := GetRpoRelease() >= "R7"
Local lRet                  := .T.       
Local lRetRD0                   := .F.       
Local lRetAtivo                 := .F.
Local nCount              := 0  
DEFAULT Self:PrtEmpFil  := ""
DEFAULT Self:PrtOriLogin    := ""
DEFAULT Self:PrtUnifLogin   := ""
DEFAULT Self:PrtAcess       := ""

    dbSelectArea("RD0")
    dbSetOrder(10)

    If DBSeek( xFilial("RD0")+ Padr(UPPER(AllTrim(::PrtUnifLogin)),TamSx3("RD0_LOGIN")[1]) )
        SetSoapFault("PrtULogin",PorEncode(STR0013)) // "Esse usuario ja existe! utilize outro." 
        lRet := .F.
    Else

        If lR7
                If RD0->(FieldPos("RD0_DOCID")) > 0
                        //Verifica caso a tentativa de login seja feita pela DOCID(RD0_DOCID)
                        dbSetOrder(11)              
                        If DbSeek( xFilial("RD0")+UPPER(AllTrim(::PrtOriLogin)) )
                            lRetRD0 := .T.
                            If RD0->RD0_MSBLQL == "2"
                                lRetAtivo := .T.
                            EndIf
                        EndIf
                EndIf
        EndIf           

        If !(lRetRD0)
                If ::PrtAcess == "1"
                    dbSetOrder(7)
                Else
                    dbSetOrder(6)               
                EndIf
            
                If DbSeek( xFilial("RD0")+UPPER(AllTrim(::PrtOriLogin)) )
                    lRetRD0 := .T.
                    //-- No Portal RH, pode haver mais de um participante com o mesmo CPF. 
                    //-- Incluido tratamento para procurar um participante ativo.           
                    If !::PrtAcess == "1"
                        While RD0->( !Eof() .and. RD0_FILIAL + UPPER(AllTrim(RD0_CIC)) == xFilial("RD0") + UPPER(AllTrim(::PrtOriLogin)) )
                            If RD0->RD0_MSBLQL == "2"
                                lRetAtivo := .T.
                                EXIT
                            EndIf
                            RD0->( dbSkip() )
                        End While   
               Else
                   //Verifica se existe emails iguais no cadastro de participantes
                   While RD0->( !Eof() .and. RD0_FILIAL+Alltrim(RD0_EMAIL) == xFilial("RD0")+UPPER(AllTrim(::PrtOriLogin)) )
                       nCount += 1 
                       RD0->( dbSkip() )
                   End While   

                   IF nCount == 1     
                      //Posiciona registro original
                      DbSeek( xFilial("RD0")+UPPER(AllTrim(::PrtOriLogin)) )

                      If RD0->RD0_MSBLQL == "2"
                          lRetAtivo := .T.
                      EndIf
                   Else
                      SetSoapFault("PrtULogin-X",PorEncode(STR0014)) // "Nao localizado usuario de origem ativo!" 
                      lRet := .F.
                   EndIf 
                    EndIf
                EndIf
        EndIf
                    
        If lRetRD0
            // Atualiza Login unificado RD0
            If lRetAtivo
                Reclock("RD0",.F.)
                RD0->RD0_LOGIN :=   UPPER(AllTrim(::PrtUnifLogin))
                RD0->( MsUnlock() )
            Else
                SetSoapFault("PrtULogin",PorEncode(STR0014)) // "Nao localizado usuario de origem ativo!" 
                lRet := .F.
            Endif   
        Else
            SetSoapFault("PrtULogin",PorEncode(STR0015)) // "Usuario de origem nao localizado!" 
            lRet := .F.
        EndIf

    EndIf
        
Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TipoOrg				 ³ Autor ³Flavio S. Correa    ³Data ³24.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Checa o Tipo de Estrutura - Departamentos/postos    		 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function TipoOrg(cTypeOrg, cVision)
	Local aArea := GetArea()
	
	//SE O PARAMETRO cTypeOrg ESTIVER VAZIO ENTAO OLHAMOS O TIPO DE ESTRUTURA PELA VISAO
	If Empty(cTypeOrg)
		If Empty(cVision)
			cTypeOrg := "0"
		Else
			dbSelectArea("RDK")
			If RDK->(dbSeek(xFilial("RDK")+cVision))
				//RDK->RDK_HIERAR -> 1=Departamento;2=Postos
				If RDK->RDK_HIERAR == "1"
					cTypeOrg := "2" //departamento
				Else
					cTypeOrg := "1" //posto
				EndIf 
			Else
				Return .F.
			EndIf
		EndIf
	EndIf         
	
	RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChaveRD4			 ³ Autor ³Flavio S. Correa    ³Data ³24.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Busca a Chave na tabela RD4														   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APD/RH/Portais                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChaveRD4(cTypeOrg,aRet,cVision,cItem,cChave,cLike)
	Local aArea		:= GetArea()
	Local cRD4Alias	:= "QRD4"
	
	//====================================================================================
	//= Postos 
	//====================================================================================
	If cTypeOrg == "1"
		//Selecionar dados do funcionario logado
		BeginSql alias cRD4Alias
												 
			SELECT RD4.RD4_ITEM, RD4.RD4_TREE, RD4.RD4_CHAVE
			FROM %table:RD4% RD4
			INNER JOIN %table:RCX% RCX   ON  RD4.RD4_CODIDE = RCX.RCX_POSTO
			INNER JOIN %table:RDK% RDK   ON  RD4.RD4_FILIAL = RDK.RDK_FILIAL   AND
			                                 RD4.RD4_CODIGO = RDK.RDK_CODIGO
			WHERE
			   RDK.RDK_HIERAR = '2'            AND
			   RDK.RDK_TIPO   = '1'            AND
			   RCX.RCX_FILFUN = %exp:aRet[3]%  AND
			   RCX.RCX_MATFUN = %exp:aRet[1]%  AND
			   RCX.RCX_SUBST  = '2'            AND
			   RCX.RCX_TIPOCU = '1'            AND
			   RCX.RCX_FILIAL = %xfilial:RCX%  AND
			   RD4.RD4_CODIGO = %exp:cVision%  AND 
			   RD4.RD4_FILIAL = %xfilial:RD4%  AND
			   RDK.%notDel%                    AND
			   RCX.%notDel%                    AND    
			   RD4.%notDel%
		EndSql
	ElseIf cTypeOrg == "2"
		//====================================================================================
		//= Departamento (com visao)
		//====================================================================================
	
		//Selecionar dados do funcionario logado
		BeginSql alias cRD4Alias
	
			SELECT RD4.RD4_ITEM, RD4.RD4_TREE, RD4.RD4_CHAVE
			FROM %table:RD4% RD4
			INNER JOIN %table:RDK% RDK ON RD4.RD4_FILIAL = RDK.RDK_FILIAL   AND
			   							  RD4.RD4_CODIGO = RDK.RDK_CODIGO
			WHERE RD4.RD4_CODIGO = %exp:cVision% AND
			      RD4.RD4_FILIAL = %xfilial:RD4% AND
			      RD4.RD4_CODIDE = %exp:aRet[8]% AND
			      RDK.RDK_HIERAR = '1'          AND
			      RDK.RDK_TIPO   = '1'          AND
			      RDK.%notDel%			      AND
			      RD4.%notDel%
		EndSql
	EndIf  
	
	If (cRD4Alias)->( Eof() )
		(cRD4Alias)->( DbCloseArea() )
		RETURN .F.
	EndIf       
	
	cItem  := (cRD4Alias)->RD4_ITEM
	cChave := (cRD4Alias)->RD4_CHAVE        
	If Empty((cRD4Alias)->RD4_CHAVE)
		cLike  := ''   
	Else
		cLike  := Alltrim((cRD4Alias)->RD4_CHAVE) + '%'   
	EndIf
	
	(cRD4Alias)->( DbCloseArea() )
	
	RestArea(aArea)
Return .T.

Function WSORG010
RETURN

Static Function GetDepto(aRet, cFiltroCod, cFiltroDescr)
	Local nPOs	   		:= 1 
	Local nReg	   		:= 1
	Local aDeptos		:= {}
	Local aTemp			:= {}
	Local cChave		:= ""       
	Local cWhere		:= ""
	                                 
	If !Empty(cFiltroCod)
		cWhere += "('" + cFiltroCod + "' $ cCodDepto) "	
	EndIf
	
	If !Empty(cFiltroDescr)
		cWhere += "('" + cFiltroDescr + "' $ cDescrDepto) "	
	EndIf
                  
	If Empty(cWhere)
		cWhere := ".T."
	EndIf                                                               

	aDeptos := fEstrutDepto()
	For nPos := 1 to Len(aDeptos)
		//Verifica quais departamentos o funcionario logado é responsável
		// aDeptos[nPos][2] -> Filial        
		// aDeptos[nPos][3] -> Matricula
		If aDeptos[nPos][2] == aRet[3] .and. aDeptos[nPos][3] == aRet[1]
			cChave      := aDeptos[nPos][5]
		
			//Verifica quais departamentos estão abaixo do departamento 
			//que o funcionario logado é responsável
			For nReg := 1 to Len(aDeptos)                  
				cCodDepto   := aDeptos[nReg][1]
				cDescrDepto := aDeptos[nReg][6]
				If &cWhere
					If aDeptos[nReg][5] == cChave .or. ((substr(aDeptos[nReg][5],1,len(cChave)) == cChave .and. len(aDeptos[nReg][5]) == len(cChave) + 3))
				  		If aScan(aTemp, {|x| x[3] == aDeptos[nReg][1]}) <= 0
					  		aadd(aTemp,{SM0->M0_CODIGO,aDeptos[nReg][2],aDeptos[nReg][1],aDeptos[nReg][5]})
					  	EndIf
					EndIf
				EndIf	
			Next nReg
		EndIf
	Next nPos	
                           
Return aClone(aTemp)

Function fGetFunc(cFilFunc, cMatFunc, aDadosFunc)
	Local lRet := .F.         
	Local lRD0 := .T.
	Local lSRA := .T.

	aDadosFunc := {}
	
	DbSelectArea("RDZ")
	RDZ->( dbSetOrder(1) ) //RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0
	If RDZ->( dbSeek(xFilial("RDZ")+ SM0->M0_CODIGO + cFilFunc + "SRA" + cFilFunc + cMatFunc) )
		DbSelectArea("RD0")
		RD0->( dbSetOrder(1) )
		If RD0->( dbSeek(xFilial("RD0")+RDZ->RDZ_CODRD0) )
			lRD0 := .T.
		EndIf
	EndIf 
	
	DbSelectArea("SRA")
	SRA->( dbSetOrder(1) )
	If SRA->( dbSeek(cFilFunc + cMatFunc) )                        
		lSRA := .T.
	EndIf

	If lSRA .or. lRD0
		aAdd(aDadosFunc, {DTOC(SRA->RA_ADMISSA),;
		                SRA->RA_DEPTO        ,;
		                If(!Empty(SRA->RA_NOMECMP),SRA->RA_NOMECMP,If(!Empty(RD0->RD0_NOME),RD0->RD0_NOME,SRA->RA_NOME)),;
		                Iif(!Empty(RD0->RD0_EMAIL),RD0->RD0_EMAIL,SRA->RA_EMAIL),;
		                IIf(lRD0, RD0->RD0_CODIGO, "")})
		lRet := .T.
	EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ajustaSXB		 ³ Autor ³  Emerson Campos    ³Data ³22/12/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³   Ajuste na consulta padrao SQB_01              			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ajustaSXB()
Local aCampos 	:= {} 	// Array para receber a Nova Estrutura da SXB
Local nX	 		:= 0	// Variavel auxiliar utilizada no For-Next 
Local lFound		:= .F. 
Local cKey			:= ""
	
	SXB->( DbSetorder(1) )
	
	If !SXB->( dbSeek( "SQB_01202" ) )		
		//******************************************************************************************************************
		// Nova Estrutura da Consutla SXB SQB_01
		//******************************************************************************************************************
		aAdd( aCampos, {"SQB_01","1","01","DB"	,"Departamento" 		,"Departamento"			,"Departament"			,"SQB"						})
		aAdd( aCampos, {"SQB_01","2","01","01"	,"Depto"	         	,"Sector"	       		,"Depart"					,""							})
		aAdd( aCampos, {"SQB_01","2","02","02"	,"Descricao"			,"Descripcion"			,"Description"			,""							})
		aAdd( aCampos, {"SQB_01","4","01","01"	,"Departamento"		,"Sector"					,"Departament"			,"SQB->QB_DEPTO"			})	
		aAdd( aCampos, {"SQB_01","4","01","02"	,"Descricao"			,"Descripcion"			,"Description"			,"SQB->QB_DESCRIC"		})
		aAdd( aCampos, {"SQB_01","4","02","01"	,"Departamento"		,"Sector"					,"Departament"			,"SQB->QB_DEPTO"			})	
		aAdd( aCampos, {"SQB_01","4","02","02"	,"Descricao"			,"Descripcion"			,"Description"			,"SQB->QB_DESCRIC"		})
		aAdd( aCampos, {"SQB_01","5","01",""	,""						,""							,""							,"SQB->QB_DEPTO"			})	
		aAdd( aCampos, {"SQB_01","5","02",""	,""						,""							,""							,"SQB->QB_DESCRIC"		})
				
		For nX := 1 To Len( aCampos )
			
			cKey	:= "SQB_01" + aCampos[ nX, 02 ] + aCampos[ nX, 03 ] + aCampos[ nX, 04 ]
			lFound	:= SXB->( dbSeek( cKey ) )
	                                                         
			SXB->( Reclock("SXB", !lFound ) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			SXB->( MsUnlock() )
				
		Next nX
	EndIf

	//Acerta os indices da consulta padrão	
	If !SXB->( dbSeek( "RCL   20203" ) )
		If SXB->( dbSeek( "RCL   20202" ) )
			SXB->( Reclock("SXB", .F. ) )
			SXB->XB_COLUNA  := "03"
			SXB->( MsUnlock() )
		EndIf
		If SXB->( dbSeek( "RCL   20101" ) )
			SXB->( Reclock("SXB", .F. ) )
			SXB->XB_COLUNA  := "02"
			SXB->( MsUnlock() )
		EndIf
	EndIf

Return (Nil)
