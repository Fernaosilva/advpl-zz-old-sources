#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA001.CH"

Static __oModelCopy
Static oRHNModel
Static cEmpChg
Static lIntTAF		:= SuperGetMv("MV_RHTAF",, .F.) == .T. //Integracao com TAF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPEA001    ³ Autor ³ Mauricio Takakura     	      ³ Data ³ 24/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Controle de Planos Ativos - Ass. Medica e Odontologica       			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEA001()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo ³28/11/2011³00000030433/2011³Replica do Fonte. Inclusao de bloqueio caso³±±
±±³Cinalli		³		   ³				³nao exista a tabela RHK - Planos de Saude	³±±
±±³				³		   ³				³Ativos.									³±±
±±³Luis Ricardo ³11/01/2012³00000000565/2012³Ajustes no X3_PYME de todas as tabelas do	³±±
±±³Cinalli		³		   ³		TEHGAW  ³novo plano de saude para permitir a utili-	³±±
±±³				³		   ³				³zacao pelo Protheus Serie 3.				³±±
±±³Luis Ricardo	³15/02/2012³00000003849/2012³Ajuste na picture dos campos Verbas para	³±±
±±³Cinalli		³		   ³Chamado: TENRU7 ³permitir caracteres alfanumericos. 		³±±
±±³Allyson M    ³17/02/2012³00000001360/2012³Transferencia em Lote de Planos de Saude.  ³±±
±±³             ³		   ³TEJDXK  	    ³Replica do ch TECX50                       ³±±
±±³Allyson M .  ³05/04/2012³00000008855/2012³Ajuste na linha unica da tabela RHL, para  ³±±
±±³             ³		   ³		 TETXKP ³permitir o cadastro de mais de uma linha   ³±±
±±³             ³		   ³		   	    ³p/ dependente. Ex: mudanca de plano.       ³±±
±±³Luis Ricardo ³13/04/2012³00000009341/2012³Ajuste no retorno da funcao Gp001Commit p/	³±±
±±³Cinalli		³		   ³Chamado: TEUS64 ³True para nao apresentar tela de help em	³±±
±±³				³		   ³				³branco e correcao no commit dos model's de	³±±
±±³				³		   ³				³plano de saude e respectivos historicos.	³±±
±±³				³		   ³				³Ajustes referentes a var oRHNModel utiliza-³±±
±±³				³		   ³				³da para a rotina GPEA002 (historico de pla-³±±
±±³				³		   ³				³no de saude), retirada do bloco de	codigo	³±±
±±³				³		   ³				³de ativacao do model do historico da funcao³±±
±±³				³		   ³				³modeldef para a funcao Gp001PosValid.		³±±
±±³Allyson M .  ³08/05/2012³00000009999/2012³Ajuste no relacionamento entre a tabela do ³±±
±±³             ³		   ³		 TEVU02 ³titular e as tabelas de dependente e agre- ³±±
±±³             ³		   ³		   	    ³gado, p/ tambem considerar o tipo do plano.³±±
±±³Luis Ricardo ³22/05/2012³00000013292/2012³Inclusao do botao Manut. Calculo chamando	³±±
±±³Cinalli		³		   ³Chamado: TFATCL ³a rotina GPEM008 para manutencao dos valo-	³±±
±±³				³		   ³				³res calculados do Funcionario e da Empresa.³±±
±±³				³		   ³				³Somente poderao ser alterados os valores do³±±
±±³				³		   ³				³Mes Aberto conforme MV_Folmes. Bloqueio da	³±±
±±³				³		   ³				³rotina se nao existir os campos RHR_TIPO e	³±±
±±³				³		   ³				³RHS_TIPO. Retirada da Obrigatoriedade dos	³±±
±±³				³		   ³				³campos RHR_TPPLAN e RHR_PLANO da Tabela de	³±±
±±³				³		   ³				³Calculo de Planos Saude no AjustSX3 para	³±±
±±³				³		   ³				³permitir a manutencao dos valores.			³±±
±±³Luis Ricardo ³25/06/2012³00000015040/2012³Retirado o relacionamento entre a tabela do³±±
±±³Cinalli		³		   ³Chamado: TFDSIH ³titular e as tabelas de dep./agreg. para	³±±
±±³				³		   ³				³nao considerar o tipo do plano conforme o 	³±±
±±³				³		   ³				³ch.: TEVU02 acima, pois em ambientes DBF	³±±
±±³				³		   ³				³os dep./agreg. desapareciam da tela, mas	³±±
±±³				³		   ³				³continuavam a existir em suas tabelas e nos³±±
±±³				³		   ³				³ambientes TOP os Dep./Agreg. assumiam o Tp.³±±
±±³				³		   ³				³do Plano do Titular ao gravar qq alteracao.³±±
±±³				³		   ³				³O relacionamento original e oficial DEVE	³±±
±±³				³		   ³				³permitir Tipos de Planos diferentes do ti-	³±±
±±³				³		   ³				³tular, desde que sejam do mesmo Fornecedor.³±±
±±³				³		   ³				³Retirado o SetUniqueLine da tab. RHK para	³±±
±±³				³		   ³				³tratar duplicidade de linha do titular na	³±±
±±³				³		   ³				³RHK_LinhaOK atraves dos campos Tipo e Cod.	³±±
±±³				³		   ³				³do Fornecedor e nao permitir registro com	³±±
±±³				³		   ³				³mesmo Tipo e Cod. Fornecedor para o titular³±±
±±³				³		   ³				³independente do Inicio e Fim do Plano.		³±±
±±³				³		   ³				³Inclusao de RemoveField do campo Matricula	³±±
±±³				³		   ³				³das tab. RHL e RHM p/ nao aparecer em tela.³±±
±±³				³		   ³				³Inclusao de Validacao das Verbas de Titular³±±
±±³				³		   ³				³e Dep./Agreg. para nao serem iguais. 	 	³±±
±±³Luis Ricardo ³01/08/2012³00000019635/2012³Ajuste na gravacao do Periodo Final da Ta-	³±±
±±³Cinalli		³		   ³Chamado: TFMSZL ³bela de Hist. Alteracao (RHN) na rotina de	³±±
±±³				³		   ³				³Transf. Em lote.							³±±
±±³Luis Ricardo ³09/10/2012³00000025844/2012³Ajuste na validacao do Periodo Final para	³±±
±±³Cinalli		³		   ³Chamado: TFXSQ6 ³ser Igual ou Maior ao Mes Anterior da Folha³±±
±±³				³		   ³				³(MV_FOLMES).								³±±
±±³Igor Franzoi ³09/10/2012³00000024724/2012³Ajuste para quando ocorrer troca de empresa³±±
±±³				³		   ³Chamado: TFVS18 ³sem sair do sistema						³±±
±±³Luis Ricardo ³22/11/2012³00000029761/2012³Ajuste nas mensagens da validacao do Perio-³±±
±±³Cinalli		³		   ³Chamado: TGDSWN ³do Final para melhorar a informacao ao		³±±
±±³				³		   ³				³cliente.									³±±
±±³Luis Ricardo ³09/01/2013³00000000671/2013³Tratamento de ambiente configurado com 2	³±±
±±³Cinalli		³		   ³Chamado: TGKYHH ³Digitos no Ano da Data. Este ajuste eh com-³±±
±±³				³		   ³				³plementar ao ch.:TFSLCO e regras do Frame.	³±±
±±³Claudinei S. ³15/03/2013³00000004895/2013³Inclusao da funcao Gp001ChkDl para que seja³±±
±±³      		³		   ³Chamado: TGSXXO ³verificada a exclusao do plano ativo, caso ³±±
±±³				³		   ³				³existam calculos do plano sera gerado log. ³±±
±±³Cecilia H.Y.C³09/05/2013³Chamado: TGYSVP	³Alteracoes efetuadas para corrigir errorlog³±±
±±³				³		   ³				³ao acionar F3 nos planos dos dependentes,  ³±±
±±³				³		   ³				³na inclusao, exclusao e para trazer os     ³±± 
±±³				³		   ³				³nomes dos dependentes.                     ³±±   
±±³Cecilia H.Y.C³31/05/2013³Chamado: THIFTV	³Ajuste efetuado para gravar corretamente o ³±±
±±³				³		   ³				³historico das alteracoes.                  ³±±
±±³Cecilia H.Y.C³04/06/2013³Chamado: THIFP0	³Ajuste efetuado, criacao de funcoes de pre-³±±
±±³				³		   ³				³validacao para verificar se existe calculo ³±±
±±³				³		   ³				³para o titular/dependente/agregado e nao   ³±±
±±³				³		   ³				³permitir excluir nesse caso.               ³±±
±±³Luis Artuso  ³15/07/2013³Chamado: THNJ30	³Ajuste em Gp001Calc() para restaurar o     ³±±
±±³				³		   ³				³alias original da tabela RHR.              ³±±
±±³Luis Artuso  ³29/07/2013³Chamado: THPLD7	³Ajuste em Gp001Calc() para restaurar o     ³±±
±±³				³		   ³				³alias original da tabela RHR.              ³±±
±±³				³		   ³				³Devido erro de ferramenta, o fonte nao foi ³±±
±±³				³		   ³				³atualizado no RPO.                         ³±±
±±³Luis Artuso  ³17/09/2013³Chamado: THRYR6	³Ajuste para gravar a filial correta ao uti-³±±
±±³				³		   ³				³lizar a funcao de avancar registro.		³±±
±±³Fabio G.     ³23/09/2013³Chamado: THUQOE ³Ajuste para verificar apenas campo filial  ³±±
±±³				³		   ³				³ no array aRelation.						³±±
±±³Antonio C.   ³21/10/2013³Chamado: THXWQS ³Solução do problema de error.log com o es- ³±±
±±³				³		   ³				³ touro do array validando o contador.       ±±
±±³Caio C. F.   ³29/11/2013³Chamado: TIA843 ³Ajuste para efetuar a gravação do histórico³±±
±±³				³		   ³				³ corretamente.       						³±±
±±³Gustavo M.   ³25/03/2014³Chamado: TPBIXA ³Ajuste no relacionamento da RHK com a SRA. ³±±
±±³Allyson M.   ³23/05/2014³Chamado: TPQENP ³Ajuste na validacao do plano devido criacao³±±
±±³				³		   ³				³das tabelas S059 e S060.			        ³±±
±±³José Cunha   ³30/06/2014³Chamado: TPRPAJ	³Ajuste na função RHK_LinhaOK, 	para        ³±±
±±³				³		   ³				³permitir a inclusão de planos diferentes,  ³±±
±±³				³		   ³				³para o mesmo fornecedor.                   ³±±
±±³Allyson M.   ³02/07/2014³Chamado: TPUZLS ³Ajuste p/ permitir transferencia em lote do³±±
±±³				³		   ³				³plano de faixa salarial/etaria.			³±±
±±³Mariana M.   ³24/09/2014³Chamado: TQKIAX ³Ajuste no filtro da consulta padrão da SRB ³±±
±±³				³		   ³				³para que não gere mensagem no console   	³±±
±±³Allyson M.   ³26/01/2015³Chamado: TRLCVM ³Ajuste na validacao da transferencia em    ³±±
±±³				³		   ³				³lote p/ apenas verificar os planos que 	³±±
±±³				³		   ³				³estao dentro do range da parametrizacao.	³±±
±±³M. Silveira  ³30/04/2015³Chamado: TSEFWY ³Ajuste na transferencia em lote p/ gravar a³±±
±±³				³		   ³				³exclusao da vigencia na alteracao do plano.³±±
±±³Mick Silva   ³29/05/2015³Chamado: TQLJV9 ³Ajuste para permitir cadastrar mais de um	³±±
±±³				³		   ³				³plano de saúde do mesmo tipo e com o mesmo ³±±
±±³				³		   ³				³fornecedor, mas com periodos diferentes	³±±
±±³Cícero Alves ³29/06/2015³Chamado: TQLJV9 ³Retirada alterações realizadas no chamado	³±±
±±³				³		   ³				³TQLJV9										³±±
±±³Renan Borges ³20/10/2015³Chamado: TTHAM9 ³Ajuste na montagem da query para corrigir 	³±±
±±³				³		   ³				³error.log em banco Postgres.    			³±±
±±³Allyson M.   ³17/03/2016³Chamado: TUFXPC ³Ajuste no relacionamento entre as tabelas  ³±±
±±³				³		   ³				³RHL e RHM com a RHL.						³±±
±±³M. Silveira  ³18/03/2016³Chamado: TURKXJ ³Ajustes p/ nao gerar erro base em Codebase.³±±
±±³Matheus M.   ³12/04/2016³Chamado: TUYALN ³Ajuste para não gerar error.log ao excluir ³±±
±±³             ³          ³                ³os Planos Ativos do funcionário e seus  de-³±±
±±³             ³          ³                ³pendentes.								    ³±±
±±³Marcia Moura ³23/06/2016³Chamado: TVKVQ0 ³Geracao do registro S2200 leiaute 2.2.3    ³±±
±±³Marcia Moura ³09/08/2016³Chamado: TVMRZU ³Geracao do registro S2205 leiaute 2.2.3    ³±±
±±³Marcia Moura ³19/08/2016³Chamado: TVMRZU ³Utilizacao do codigo unico do SRA para     ³±±
±±³             ³          ³                ³indentificacao do funcionario no TAf       ³±±
±±³Marcia Moura ³26/08/2016³Chamado: TVMRZU ³Tratamento para o Novo Status da TafGetStat³±±
±±³             ³          ³                ³-1, que significa registro não encontrado  ³±±
±±³Cícero Alves ³29/08/2016³Chamado: TVV711 ³Ajuste para verificar o período de inicio  ³±±
±±³             ³          ³                ³do plano ao excluir um registro 			³±±
±±³Allyson M.   ³15/09/2016³Chamado: TVSVQO ³Ajuste no relacionamento entre as tabelas  ³±±
±±³				³		   ³				³RHL e RHM com a RHK.						³±±
±±³Leanndro Dr  ³20/10/2016³Chamado: TWEGTZ ³Retirado setrelation dos campos tipo e cod.³±±
±±³				³		   ³				³do plano pois um titular com um único plano³±±
±±³				³		   ³				³pode possuir dois dependentes com tipos de ³±±
±±³				³		   ³				³planos diferentes, e ambos devem aparecer  ³±±
±±³				³		   ³				³na GRID. 									³±±
±±³Raquel Hager ³27/01/2017³MRH-5333 	    ³Ajuste para validar cadastro de plano      ³±±
±±³             ³          ³                ³com mesmo fornecedor e periodo.			³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEA001()

	Local oMBrowse
	Local cFiltraRh

	// Tratamento de ambiente configurado com 2 Digitos no Ano da Data.
	// Se "on"  indica 4 digitos e __SetCentury( ) retorna .T.	- Neste caso, nao ha necessidade de alteracao na configuracao.
	// Se "off" indica 2 digitos e __SetCentury( ) retorna .F.	- Neste caso, sera efetuada a alteracao na configuracao.
	Private lSetCentury := __SetCentury( )	// Guarda Configuracao original do ambiente.
	Private lAltTaf := .F. 
	
	If ! lSetCentury			// __SetCentury( ) retornou .F. - Neste caso, SERA efetuada a alteracao na configuracao.
		__SetCentury( "on" )	// Forca a utilizacao do Ano com 4 Digitos.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica existencia da nova tabela de Planos de Saude Ativos - RHK		³
	//³ Se Nao Existir apresenta mensagem informando a necessidade da execucao	³
	//³ do update para criacao e aborta o acesso ate que o update seja executado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( RetTableName( "RHK" ) )
		Aviso( STR0028, STR0029, { STR0030 } ) // "Atenção"## "Execute a opção do compatibilizador referente ao Novo Plano de Saúde. Para maiores informações, verifique respectivo Boletim Técnico." ## "OK"
		Return
	EndIf
              
	// Ajusta todos os campos de todos os Arquivos do Novo Plano de Saude para atender Pyme
	AjustSX3()
	AjustSX9()
	AjustSXB()
	
	// Verifica existencia dos novos Campos RHR_Tipo e RHS_Tipo
	If RHR->( FieldPos( "RHR_TIPO" ) ) == 0 .or. RHS->( FieldPos( "RHS_TIPO" ) ) == 0
		Help( ,, STR0028,, OemToAnsi( STR0050 ), 1, 0 )	//"Atencao" ## "Execute a opção do compatibilizador referente à criação dos novos campos TIPO nas tabelas de Cálculo e de Histórico de planos de saúde. Para maiores informações verifique respectivo Boletim Técnico."
		Return
	EndIf

	oMBrowse := FWMBrowse():New()
	
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //"Controle dos Planos Médico e Odontológico Ativos"
	
	GpLegMVC(@oMBrowse)	// Adicionar a Legenda no Browse
	
	oMBrowse:ForceQuitButton()								//"Incluir botao de sair" 
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cFiltraRh := CHKRH("GPEA001","SRA","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	                           
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
	
	If ! lSetCentury			// __SetCentury( ) retornou .F. - Neste caso, FOI efetuada a alteracao na configuracao e
		__SetCentury( "off" )	// DEVE retornar configuracao original do ambiente.
	EndIf

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Mauricio Takakura³ Data ³24/08/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Criacao do Menu do Browse.                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE OemToAnsi(STR0002)  ACTION "PESQBRW"         		OPERATION 1 ACCESS 0 DISABLE MENU 	//'Pesquisar' 
	ADD OPTION aRotina TITLE OemToAnsi(STR0003)  ACTION "VIEWDEF.GPEA001" 		OPERATION 2 ACCESS 0 				//'Visualizar'
	ADD OPTION aRotina TITLE OemToAnsi(STR0004)  ACTION "VIEWDEF.GPEA001" 		OPERATION 4 ACCESS 0				//'Planos Ativos'
	ADD OPTION aRotina TITLE OemToAnsi(STR0005)  ACTION "VIEWDEF.GPEA001" 		OPERATION 5 ACCESS 0			   	//'Excluir'	
	ADD OPTION aRotina TITLE OemToAnsi(STR0006)  ACTION "VIEWDEF.GPEA002" 		OPERATION 2 ACCESS 0				//'Historico de Alteracoes'
	ADD OPTION aRotina TITLE OemToAnsi(STR0021)  ACTION "fViewCalc()" 			OPERATION 2 ACCESS 0				//'Consultar Calculo'
	ADD OPTION aRotina TITLE OemToAnsi(STR0051)  ACTION "fManutCalc()"			OPERATION 4 ACCESS 0				//"Manut. Cálculo"
	ADD OPTION aRotina TITLE OemToAnsi(STR0044)  ACTION "fTransfLote()" 		OPERATION 2 ACCESS 0				//'Transf. Lote'

Return aRotina
	
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ModelDef 		³Autor³  Mauricio Takakura³ Data ³24/08/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Modelagem da gravacao.                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ModelDef()

	Local oModel
	Local oStructSRA
	Local oStructRHK	// Titulares
	Local oStructRHL	// Dependentes 
	Local oStructRHM	// Agregados 
	
	Local bActivate := { |oModel| fActiv_Model(oModel) }
	
	// Criacao do Objeto de Modelagem de dados //	
	oModel     := MPFormModel():New("GPEA001",,{ |oModel| Gp001PosValid(oModel) }, { |oModel| Gp001Commit(oModel) })
	oModel:SetDescription( OemToAnsi(STR0001) ) //"Controle dos Planos Médico e Odontológico Ativos"
    
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cabecalho de dados - SRA (Funcionario)		                         ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oStructSRA := FWFormStruct(1, "SRA",  { |cCampo| Gpa001SRAStru(cCampo) })
	oModel:AddFields("GPEA001_MSRA", NIL, oStructSRA)
	oModel:GetModel( "GPEA001_MSRA" ):SetDescription( OemToAnsi(STR0001) ) //"Controle dos Planos Médico e Odontológico Ativos"
	oModel:GetModel('GPEA001_MSRA'):SetOnlyQuery(.T.)
	oModel:GetModel('GPEA001_MSRA'):SetOnlyView(.T.)

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Estrutura de campos do Model - RHK - Planos Ativos do Funcionario      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oStructRHK := FWFormStruct(1, "RHK")
	oStructRHK:SetProperty( "RHK_TPFORN", MODEL_FIELD_WHEN, { |oModel| When_NotEdit(oModel, "GPEA001_MRHK") } )
	oModel:AddGrid("GPEA001_MRHK", "GPEA001_MSRA", oStructRHK,{ |oModel,nLine,cAcao,cCampo| RHK_VlDel( oModel, nLine, cAcao, cCampo ) }, { |oModel| RHK_LinhaOK(oModel) },, { |oModel| RHK_TudoOK(oModel) } )
	
	oModel:GetModel( "GPEA001_MRHK" ):SetDescription( OemToAnsi(STR0007) ) //"Planos Ativos do Titular"
	oModel:GetModel( "GPEA001_MRHK" ):SetOptional( .T. )
	oModel:SetRelation( "GPEA001_MRHK", { { "RHK_FILIAL", 'xFilial("RHK",SRA->RA_FILIAL)' }, { "RHK_MAT", 'RA_MAT' }}, RHK->( IndexKey( 1 ) ) )
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Estrutura de campos do Model (RHL)Planos Ativos Dependentes 			 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oStructRHL := FWFormStruct(1, "RHL")
	oStructRHL:SetProperty( "RHL_CODIGO", MODEL_FIELD_WHEN, { |oModel| When_NotEdit(oModel, "GPEA001_MRHL") } )
	oModel:AddGrid("GPEA001_MRHL", "GPEA001_MRHK", oStructRHL,{ |oModel,nLine,cAcao,cCampo| RHL_VlDel( oModel, nLine, cAcao, cCampo ) }, { |oModel| RHL_LinhaOK(oModel) } )
	oModel:GetModel( "GPEA001_MRHL" ):SetDescription( OemToAnsi(STR0008) ) //"Planos Ativos dos Dependentes"
	oModel:GetModel( "GPEA001_MRHL" ):SetOptional( .T. )
	oModel:GetModel( "GPEA001_MRHL" ):SetUniqueLine( { 'RHL_CODIGO', 'RHL_TPPLAN', 'RHL_PLANO' } )
	oModel:SetPrimaryKey({"RHL_MAT", "RHL_CODIGO"})
	//NAO INCLUIR TIPO E CÓDIGO DO PLANO NO SETRELATION POIS IMPEDIRÁ QUE SEJA CADASTRADO PLANO DIFERENTE PRO TITULAR E DEPENDENTE, E ISTO É ALGO PERMITIDO.
	oModel:SetRelation( "GPEA001_MRHL", { { "RHL_FILIAL", 'xFilial( "RHK" )' }, { "RHL_MAT", 'RHK_MAT' }, { "RHL_TPFORN", 'RHK_TPFORN' }, { "RHL_CODFOR", 'RHK_CODFOR' } }, RHL->( IndexKey( 1 ) ) )
		
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Estrutura de campos do Model (RHM)Planos Ativos Agregados				 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oStructRHM := FWFormStruct(1, "RHM")
	oStructRHM:SetProperty( "RHM_CODIGO", MODEL_FIELD_WHEN, { || .F. } )
	oModel:AddGrid("GPEA001_MRHM", "GPEA001_MRHK", oStructRHM,{ |oModel,nLine,cAcao,cCampo| RHM_VlDel( oModel, nLine, cAcao, cCampo ) }, { |oModel| RHM_LinhaOK(oModel) })
	oModel:GetModel( "GPEA001_MRHM" ):SetDescription( OemToAnsi(STR0009) ) //"Planos Ativos dos Agregados"
	oModel:GetModel( "GPEA001_MRHM" ):SetOptional( .T. )
	oModel:SetPrimaryKey({"RHM_MAT", "RHM_CODIGO"})
	oModel:SetRelation( "GPEA001_MRHM", { { "RHM_FILIAL", 'xFilial( "RHK" )' }, { "RHM_MAT", 'RHK_MAT' }, { "RHM_TPFORN", 'RHK_TPFORN' }, { "RHM_CODFOR", 'RHK_CODFOR' } }, RHM->( IndexKey( 1 ) ) )
		
	oModel:SetActivate( bActivate )
	
Return( oModel )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ViewDef  		³Autor³  Mauricio Takakura³ Data ³24/08/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Interface com o Usuario                           ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ViewDef()
	Local oView 
	Local oModel
	Local oStructSRA
	Local oStructRHK
	Local oStructRHL
	Local oStructRHM

	// Vincular o View ao Model //
	oModel := FWLoadModel("GPEA001")

	// Criacao da Interface //
	oView := FWFormView():New()
	oView:SetModel(oModel)

	// Criacao do Cabecalho - SRA (Funcionario) //
	oStructSRA := FWFormStruct(2, "SRA", { |cCampo| Gpa001SRAStru(cCampo) })
	oStructSRA:SetNoFolder()
	oView:AddField("GPEA001_VSRA", oStructSRA, "GPEA001_MSRA" )
	
	// Criacao do Cabecalho - RHK (Planos Ativos do Titular) //
	oStructRHK := FWFormStruct(2, "RHK")
	oStructRHK:RemoveField( "RHK_MAT" )
	oView:AddGrid("GPEA001_VRHK", oStructRHK, "GPEA001_MRHK" )

	// Criacao do Cabecalho - RHK (Planos Ativos dos Dependentes e Agregados) //
	oStructRHL := FWFormStruct(2, "RHL")
	oView:AddGrid("GPEA001_VRHL", oStructRHL, "GPEA001_MRHL" )
	oStructRHL:RemoveField( "RHL_MAT" )
	oStructRHL:RemoveField( "RHL_TPFORN" )
	oStructRHL:RemoveField( "RHL_CODFOR" )
	
	oStructRHM := FWFormStruct(2, "RHM")
	oView:AddGrid("GPEA001_VRHM", oStructRHM, "GPEA001_MRHM" )
	oView:AddIncrementField( "GPEA001_VRHM", "RHM_CODIGO" )
	oStructRHM:RemoveField( "RHM_MAT" )
	oStructRHM:RemoveField( "RHM_TPFORN" )
	oStructRHM:RemoveField( "RHM_CODFOR" )
    
	// Desenho da Tela //
	oView:CreateHorizontalBox("SRA_HEAD", 12)
	oView:CreateHorizontalBox("RHK_PLFUNC", 25)
	oView:CreateHorizontalBox("PLDEPAGR", 63)

	oView:CreateVerticalBox( 'RHL_PLDEP', 50, 'PLDEPAGR' )
	oView:CreateVerticalBox( 'RHM_PLAGR', 50, 'PLDEPAGR' )
	
	oView:SetOwnerView( "GPEA001_VSRA", "SRA_HEAD" )
	oView:SetOwnerView( "GPEA001_VRHK", "RHK_PLFUNC" )
	oView:SetOwnerView( "GPEA001_VRHL", "RHL_PLDEP" )
	oView:SetOwnerView( "GPEA001_VRHM", "RHM_PLAGR" )
	
	oView:EnableTitleView( "GPEA001_VRHK", OemToAnsi(STR0007) ) //"Planos Ativos do Titular"
	oView:EnableTitleView( "GPEA001_VRHL", OemToAnsi(STR0008) ) //"Planos Ativos dos Dependentes"
	oView:EnableTitleView( "GPEA001_VRHM", OemToAnsi(STR0009) ) //"Planos Ativos dos Agregados"
		
Return oView

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fActiv_Model	³Autor³Mauricio Takakura  ³ Data ³22/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Replicando o Model para comparacao dos dados                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fActiv_Model(oModel)
	Local nOperation	:= oModel:GetOperation()
	
	__oModelCopy:= FWLoadModel("GPEA001")
	__oModelCopy:SetOperation(nOperation)
	__oModelCopy:SetActivate({|| .T.}) 
	__oModelCopy:Activate() 
	
Return( .T. )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ Gp001PosValid	³Autor³  Mauricio Takakura³ Data ³21/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Pos Valid do Model para geracao do Historico 				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function Gp001PosValid(oModel )

	Local aAreaGPE 		:= GetArea()
	Local aRHKFields
	Local aRHLFields
	
	Local cTpDIRF
	Local lAltera
	
	Local lRet 		:= .T.
	Local lRHKDelet := .F.
	Local lResult 	:= .F.

	Local nI
	Local nP
	Local nJ
	Local nLinha		:= 1
	Local nRHKNLines
	Local nRHKCpyLines
	Local nRHLLine
	Local nRHLCpyLines
	Local nRHMLine
	Local nRHMCpyLines

	Local oRHNStruct
	Local oRHKStruct
	Local oRHLStruct
	Local oRHMStruct
	Local oCpyRHKStru
	Local oCpyRHLStru
	Local oCpyRHMStru
	Local oRHKStru
	Local oRHLStru
	Local oRHMStru                   
	Local oMdlAtual
	Local cFilGrava

	oMdlAtual := FWModelActive()

	oRHNModel := NIL
	oRHNModel := FWLoadModel("GPEA002")
	oRHNModel:SetOperation(3)
	oRHNModel:SetActivate({|| .T.}) 
	oRHNModel:Activate()        

	FWModelActive( oMdlAtual )

	oRHNStruct	:= oRHNModel:GetModel( "GPEA002_MRHN" )
	oRHKStruct	:= oModel:GetModel( "GPEA001_MRHK" )
	oRHLStruct	:= oModel:GetModel( "GPEA001_MRHL" )
	oRHMStruct	:= oModel:GetModel( "GPEA001_MRHM" )
	oCpyRHKStru := __oModelCopy:GetModel( "GPEA001_MRHK" )

	// Verificar necessidade de geracao de historico //
	nRHKNLines	:= oRHKStruct:Length()
	nRHKCpyLines:= oCpyRHKStru:Length()
	
	For nI := 1 To nRHKNLines
		oRHKStruct:GoLine( nI )        

		// Comparacao somente com registros ja gravados no banco - Comparar com __oModelCopy // 
		lRHKDelet := .F.
		uTypeoper := ""
		If nI <= nRHKCpyLines
			oCpyRHKStru:GoLine( nI )
			If !oCpyRHKStru:IsInserted()
			
				oRHKStru 	:= oRHKStruct:GetStruct()
				aRHKFields	:= oRHKStru:GetFields()
				If oRHKStruct:IsUpdated()
					For nP := 1 To Len(aRHKFields)
						cCampo := aRHKFields[nP, MODEL_FIELD_IDFIELD ]
						If oRHKStruct:GetValue( cCampo ) <> oCpyRHKStru:GetValue( cCampo )
						
							// Gerar o Codigo para Gravacao do Tipo para DIRF //
							If cCampo == "RHK_CODFOR"
								cTpDIRF := "01"
							ElseIf cCampo == "RHK_PLANO" .and. Empty(cTpDIRF)
								cTpDIRF := "03"
							ElseIf cCampo == "RHK_TPPLAN" .and. Empty(cTpDIRF)
								cTpDIRF := "02"
							ElseIf (cCampo == "RHK_PERINI" .Or. cCampo == "RHK_PERFIM")  .and. Empty(cTpDIRF)
								cTpDIRF := "04"
							ElseIf Empty(cTpDIRF)
								cTpDIRF := "05"
							EndIf
							uTypeoper := "1"
						EndIf
					Next nP
					
				//Geracao do historico para Registros Deletados //
				ElseIf oRHKStruct:IsDeleted() .Or. oModel:GetOperation() == 5
					lResult := 	Gp001ChkDl()
					If lResult
						cTpDIRF := "01"
						uTypeoper := "2" 
						lRHKDelet := .T.
					Else
					    Help( ,, STR0028,, OemToAnsi( STR0064 + STR0065 ), 1, 0 )
					    Return lResult
					EndIF
				EndIf
			EndIf
			
			// Geracao na tabela de historicos //
			If !Empty( uTypeoper )
				If nLinha > 1
					oRHNStruct:AddLine()
				EndIf
				nLinha++
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_FILIAL"	, SRA->RA_FILIAL )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_MAT"		, SRA->RA_MAT )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_DATA"		, dDataBase )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_OPERAC"	, uTypeOper )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_ORIGEM"	, "1" )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPALT"	, cTpDIRF )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPFORN"	, oRHKStruct:GetValue( "RHK_TPFORN" ) )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_CODFOR"	, oRHKStruct:GetValue( "RHK_CODFOR" ) )  
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_NOME"		, SRA->RA_NOME )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPPLAN"	, oRHKStruct:GetValue( "RHK_TPPLAN" ) )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PLANO"	, oRHKStruct:GetValue( "RHK_PLANO" ) ) 
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PD"		, oRHKStruct:GetValue( "RHK_PD" ) )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PDDAGR"	, oRHKStruct:GetValue( "RHK_PDDAGR" ) )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERINI"	, oRHKStruct:GetValue( "RHK_PERINI" ) )
				oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERFIM"	, oRHKStruct:GetValue( "RHK_PERFIM" ) )
			EndIf
		EndIf
		
		// Gravacao do historio dos Dependentes //
		oCpyRHLStru := __oModelCopy:GetModel( "GPEA001_MRHL" )
		nRHLLine 	:= oRHLStruct:Length()
		nRHLCpyLines:= oCpyRHLStru:Length()
		If cTpDIRF <> "01"
			cTpDIRF := "" 
		EndIf
		For nJ := 1 To nRHLLine
			oRHLStruct:GoLine( nJ )
			
			uTypeoper := ""
			if nRHLLine > nRHLCpyLines
				lAltTaf := .T.
			Endif
			If nJ <= nRHLCpyLines
				oCpyRHLStru:GoLine( nJ )
				If !oCpyRHLStru:IsInserted()
					oRHLStru 	:= oRHLStruct:GetStruct()
					aRHLFields 	:= oRHLStru:GetFields()
					If oRHLStruct:IsUpdated()
						For nP := 1 To Len(aRHLFields)
							cCampo := aRHLFields[nP, MODEL_FIELD_IDFIELD ]
							If oRHLStruct:GetValue( cCampo ) <> oCpyRHLStru:GetValue( cCampo )
								If cCampo == "RHL_PLANO" .and. Empty(cTpDIRF)
									cTpDIRF := "03"
			 					ElseIf cCampo == "RHL_TPPLAN" .and. Empty(cTpDIRF)
									cTpDIRF := "02"
								ElseIf (cCampo == "RHL_PERINI" .Or. cCampo == "RHL_PERFIM")  .and. Empty(cTpDIRF)
									cTpDIRF := "04"
								ElseIf (cCampo == "RHL_PERFIM")
									lAltTaf := .T.
								ElseIf Empty(cTpDIRF)
									cTpDIRF := "05"
								EndIf
								uTypeoper := "1"
							EndIf
						Next nP
					ElseIf oRHLStruct:IsDeleted() .Or. lRHKDelet
						uTypeoper := "2"
						lAltTaf := .T.
					EndIf
				Else
					lAltTaf := .T.
				Endif
								
				// Geracao na tabela de historicos //
				If !Empty( uTypeoper )
					If nLinha > 1
						oRHNStruct:AddLine()
					EndIf
					nLinha++
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_FILIAL"	, SRA->RA_FILIAL )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_MAT"		, SRA->RA_MAT )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_DATA"		, dDataBase )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_OPERAC"	, uTypeOper )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_ORIGEM"	, "2" )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPALT"	, cTpDIRF )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_CODIGO"	, oRHLStruct:GetValue( "RHL_CODIGO" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_NOME"		, oRHLStruct:GetValue( "RHL_NOME" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPFORN"	, oRHKStruct:GetValue( "RHK_TPFORN" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_CODFOR"	, oRHKStruct:GetValue( "RHK_CODFOR" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPPLAN"	, oRHLStruct:GetValue( "RHL_TPPLAN" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PLANO"	, oRHLStruct:GetValue( "RHL_PLANO" ) )
   				    oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PD"    	, oRHKStruct:GetValue( "RHK_PD" ) ) 
				    oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PDDAGR"	, oRHKStruct:GetValue( "RHK_PDDAGR" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERINI"	, oRHLStruct:GetValue( "RHL_PERINI" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERFIM"	, oRHLStruct:GetValue( "RHL_PERFIM" ) )	
				EndIf
			EndIf
		Next nJ
		
		// Gravacao do historio dos Agregados //
		oCpyRHMStru := __oModelCopy:GetModel( "GPEA001_MRHM" )
		nRHMLine 		:= oRHMStruct:Length()
		nRHMCpyLines	:= oCpyRHMStru:Length()
		If cTpDIRF <> "01"
			cTpDIRF := "" 
		EndIf
		For nJ := 1 To nRHMLine
		
			oRHMStruct:GoLine( nJ )
			
			uTypeoper := ""
			If nJ <= nRHMCpyLines
				oCpyRHMStru:GoLine( nJ )
				If !oCpyRHMStru:IsInserted()
					oRHMStru := oRHMStruct:GetStruct()
					aRHMFields := oRHMStru:GetFields()
					If oRHMStruct:IsUpdated()
						For nP := 1 To Len(aRHMFields)
							cCampo := aRHMFields[nP, MODEL_FIELD_IDFIELD ]
							If oRHMStruct:GetValue( cCampo ) <> oCpyRHMStru:GetValue( cCampo )
								If cCampo == "RHM_PLANO" .and. Empty(cTpDIRF)
									cTpDIRF := "03"
								ElseIf cCampo == "RHM_TPPLAN" .and. Empty(cTpDIRF)
									cTpDIRF := "02"
								ElseIf (cCampo == "RHM_PERINI" .Or. cCampo == "RHM_PERFIM")  .and. Empty(cTpDIRF)
									cTpDIRF := "04"
								ElseIf Empty(cTpDIRF)
									cTpDIRF := "05"
								EndIf
								uTypeoper := "1"
							EndIf
						Next nP
					ElseIf oRHMStruct:IsDeleted() .Or. lRHKDelet
						uTypeoper := "2" 
					EndIf
				EndIf
				
				// Geracao na tabela de historicos //
				If !Empty( uTypeoper )
					If nLinha > 1
						oRHNStruct:AddLine()
					EndIf
					nLinha++
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_FILIAL"	, SRA->RA_FILIAL )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_MAT"		, SRA->RA_MAT )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_DATA"		, dDataBase )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_OPERAC"	, uTypeOper )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_ORIGEM"	, "3" )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPALT"	, cTpDIRF )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPFORN"	, oRHKStruct:GetValue( "RHK_TPFORN" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_CODFOR"	, oRHKStruct:GetValue( "RHK_CODFOR" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_CODIGO"	, oRHMStruct:GetValue( "RHM_CODIGO" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_NOME"		, oRHMStruct:GetValue( "RHM_NOME" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_TPPLAN"	, oRHMStruct:GetValue( "RHM_TPPLAN" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PLANO"	, oRHMStruct:GetValue( "RHM_PLANO" ) )
				    oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PD"		, oRHKStruct:GetValue( "RHK_PD" ) )
				    oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PDDAGR"	, oRHKStruct:GetValue( "RHK_PDDAGR" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERINI"	, oRHMStruct:GetValue( "RHM_PERINI" ) )
					oRHNModel:LoadValue( "GPEA002_MRHN", "RHN_PERFIM"	, oRHMStruct:GetValue( "RHM_PERFIM" ) )
				EndIf
			EndIf
		Next nJ
	Next nI

	RestARea(aAreaGPE)

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ Gp001Commit	³Autor³  Mauricio Takakura³ Data ³31/10/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gravacao dos dados do MODEL                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA030                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function Gp001Commit(oModel)
Local cStatus
Local cStat1
Local cTrabVincu	:= "101|102|103|104|105|106|301|302|303|306|309" //Trabalhador com vinculo

	FwFormCommit( oModel )
	FwFormCommit( oRHNModel )

	__oModelCopy:DeActivate()

	fActiv_Model(oModel)
	
	If lIntTAF .AND. !(EMPTY(SRA->RA_CIC)) .and. lAltTaf
		if empty(SRA->RA_CODUNIC) 
			MsgAlert(OemToAnsi(STR0082)) //Funcionario sem codigo unico gerado. Acessar o Cad. Funcionario ou Realizar Carga Inicial
		Else
			cStatus := TAFGetStat( "S-2200", AllTrim(SRA->RA_CIC) + ";" + AllTrim(SRA->RA_CODUNIC) )
			cStat1	 := TAFGetStat( "S-2100", AllTrim(SRA->RA_CIC) + ";" + AllTrim(SRA->RA_CODUNIC) )
			if cStatus == "-1" .and. cStat1 <> "-1" // nao existe o registro S-2200 mas existe o S-2100 entao trata-se de uma alteracao
				fIntAdmiss("SRA",,,"S2205")
			Elseif  cStatus  $ " |0|1|3"
				fIntAdmiss("SRA",,,)
			elseif cStatus == "4" // registro s-2200 foi enviado ao ret com sucesso  
				fIntAdmiss("SRA",,,"S2205")
			elseif cStatus == "2"
				MsgAlert(OemToAnsi(STR0081))
			Endif
		Endif
	Endif

Return .T.

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ Gpa001SRAStru	³Autor³  Mauricio Takakura³ Data ³31/10/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Selecionar os campos para a estrutura do SRA                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA030                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function Gpa001SRAStru( cCampo )
	Local lRet := .F.
	 
	cCampo := AllTrim( cCampo )
	If cCampo $ 'RA_MAT*RA_NOME*RA_ADMISSA' 
		lRet := .T.
	EndIf
	
Return lRet

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ RHK_LinhaOK	³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao da Linha OK                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHK_LinhaOK(oRHKStruct)

	Local aLog		:= { {}, {} }
	
	Local cLog
	Local cPerIni
	Local cPerFim
	Local cTpForn
	Local cCodFor
	Local cCodPlano
	
	Local lRet 		:= .T.
	
	Local nI
	Local nLines
	
	Local oModel		:= FWModelActive()
	Local oRHLStruct	:= oModel:GetModel( "GPEA001_MRHL" )
	Local oRHMStruct	:= oModel:GetModel( "GPEA001_MRHM" )
	Local nLinAtual		:= 0

	Local cFolMes		:= GetMv( "MV_FOLMES",, Space(08) )
	Local cMesAntes		:= ""

	If ! Empty( cFolMes )
		If Substr( cFolMes, 5, 2 ) == "01"
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 4 ) ) - 1 ) + "12" )
		Else
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 6 ) ) - 1 ) )
		EndIf
	EndIf

	// Validacao do Plano de Saude para o Titular //
	cTpForn 	:= oRHKStruct:GetValue( "RHK_TPFORN" )
	cCodFor	:= oRHKStruct:GetValue( "RHK_CODFOR" )
	cTpPlano	:= oRHKStruct:GetValue( "RHK_TPPLAN" )
	cCodPlano	:= oRHKStruct:GetValue( "RHK_PLANO"  )
	
	lRet := fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano)
	
	If ! lRet 
		Return( lRet )
	EndIf

	// Validacao das Verbas do titular e Dep. / Agreg.
	cVerbaTit	:= oRHKStruct:GetValue( "RHK_PD" )
	cVerbaDeAg	:= oRHKStruct:GetValue( "RHK_PDDAGR" )

	If cVerbaTit == cVerbaDeAg
		Help( , , 'HELP', , OemToAnsi( STR0053 ), 1, 0 )		// "As Verbas do Titular e dos Dep./Agreg. não podem ser iguais!"
		lRet := .F.
	EndIf

	// Validacao do Periodo de Validade do Plano //
	cPerIni		:= oRHKStruct:GetValue( "RHK_PERINI" )
	cPerFim		:= oRHKStruct:GetValue( "RHK_PERFIM" )
	
	If ! Empty( cPerFim )
		If Ctod( "01/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4) ) < Ctod( "01/"+Substr(cPerIni,1,2)+"/"+Substr(cPerIni,3,4) )
			Help(,,'HELP',,OemToAnsi(STR0010),1,0)				//'Periodo Final menor que o Periodo Inicial!'
			lRet := .F.
		ElseIf Substr( cPerFim, 3, 4 ) + Substr( cPerFim, 1, 2 ) < cMesAntes
			Help( , , 'HELP', , OemToAnsi( STR0054 + CRLF + STR0055 + CRLF+CRLF + STR0056  ), 1, 0 )	// 'Periodo Final deve ser Igual ou Maior ao Mês Anterior da Folha (MV_FOLMES)!' ### "Caso queira reativar o plano, retire o Período Final e altere os dados se for necessário. Novos registros devem ser informados apenas em caso de novo Fornecedor de Plano de saúde."
			lRet := .F.
		EndIf
	EndIf
	
	If Substr(cPerIni,3,4) + Substr(cPerIni,1,2) < Substr(Dtos(SRA->RA_ADMISSA),1,6)
		Help(,,'HELP',,OemToAnsi(STR0027),1,0)	//'Periodo Inicial menor que o Mês da Admissão do Funcionário!'
		lRet := .F.
	EndIf
	
	// Analisar Tipo de Fornecedor e Codigo Fornecedor em duplicidade para o titular
	If lRet
		cLog		:= ""
		nLinAtual	:= oRHKStruct:GetLine()
		nLines		:= oRHKStruct:Length()
		
		For nI := 1 To nLines
		oRHKStruct:GoLine( nI )
			If 	oRHKStruct:GetValue( "RHK_TPFORN" ) == cTpForn .and. oRHKStruct:GetValue( "RHK_CODFOR" ) == cCodFor .and. ;
			   oRHKStruct:GetLine( ) <> nLinAtual	 .and. ! oRHKStruct:IsDeleted()
				
				Help( , , 'HELP', , OemToAnsi( STR0052 + CRLF + STR0055 + CRLF+CRLF + STR0056 ), 1, 0 )	// 'Periodo Final deve ser Igual ou Maior ao Mês Anterior da Folha (MV_FOLMES)!' ### "Caso queira reativar o plano, retire o Período Final e altere os dados se for necessário. Novos registros devem ser informados apenas em caso de novo Fornecedor de Plano de saúde."
				lRet := .F.
				Exit
				
	       EndIf
		Next nI
		oRHKStruct:GoLine( nLinAtual )
	EndIf

	If lRet
		cLog := ""
		// Analisar e Compatibilizar Codigo Fornecedor com os Registros Filhos // 
		nLinAtual	:= oRHLStruct:GetLine( )
		nLines		:= oRHLStruct:Length()
		For nI := 1 To nLines 
			oRHLStruct:GoLine( nI )
			
			If !Empty(oRHLStruct:GetValue( "RHL_CODIGO" ))
				cTpPlano	:= oRHLStruct:GetValue( "RHL_TPPLAN" )
				cCodPlano	:= oRHLStruct:GetValue( "RHL_PLANO" )
	
				If !fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano, .F.)
					aAdd( aLog[1], nI )
        		EndIf
            EndIf
		Next nI
		oRHLStruct:GoLine( nLinAtual )
		
		nLinAtual	:= oRHMStruct:GetLine( )
		nLines		:= oRHMStruct:Length()
		For nI := 1 To nLines 
			oRHMStruct:GoLine( nI )
			
			If !Empty(oRHMStruct:GetValue( "RHM_CODIGO" )) .And.!Empty(oRHMStruct:GetValue( "RHM_NOME" ))
				cTpPlano	:= oRHMStruct:GetValue( "RHM_TPPLAN" )
				cCodPlano	:= oRHMStruct:GetValue( "RHM_PLANO" )
	
				If !fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano, .F. )
					aAdd( aLog[2], nI )
        		EndIf
    		EndIf
		Next nI
		oRHMStruct:GoLine( nLinAtual )
		
		If Len( aLog[1] ) > 0 .Or. Len( aLog[2] ) > 0
			If Len( aLog[1] ) > 0
				cLog := OemToAnsi( STR0016 ) + CRLF // 'Inconsistências nas Informações do Plano dos Dependentes: '
				For nI := 1 To Len( aLog[1] )
					cLog += OemToAnsi( STR0017 ) + Str( aLog[1, nI], 3, 0 ) + CRLF  // "Linha: "
				Next
			EndIf 
		
			If Len( aLog[2] ) > 0                  
				If !Empty(cLog)
					cLog += CRLF
				EndIf
				cLog += OemToAnsi( STR0018 ) + CRLF // 'Inconsistências nas Informações do Plano dos Agregados: '
				For nI := 1 To Len( aLog[2] )
					cLog += OemToAnsi( STR0017 ) + Str( aLog[2, nI], 3, 0 ) + CRLF  // "Linha: "
				Next
			EndIf
			
			AutoGrLog( cLog )
			
			MostraErro()
			
			lRet := .F.
			
		EndIf
	EndIf

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ RHK_TudoOK		³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao do Tudo OK                                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHK_TudoOK(oModel)

	Local aTpPD	:= {}
	
	Local cPDAnt:= "" 
	Local cTipo	:= ""
	
	Local lRet 	:= .T.
	
	Local nI
	Local nLines := oModel:Length()
	
	aAdd( aTpPD, { "1", "" } ) // Assistencia Medica
	aAdd( aTpPD, { "2", "" } ) // Assistencia Medica
	
	For nI := 1 To nLines 
		oModel:GoLine( nI )
		
	    If !oModel:IsDeleted()
			cPDAnt 	:= oModel:GetValue( "RHK_PDDAGR" )
			If !Empty(cPDAnt)
				cTipo	:= oModel:GetValue( "RHK_TPFORN" )
				nPos := aScan( aTpPD, { |x| x[1] == cTipo .and. x[2] == cPDAnt } )
				If cTipo == "1"
					If nPos == 0
						aAdd( aTpPD, { "1", cPDAnt } ) // Assistencia Medica
					EndIf
					cTipo := "2"
				Else
					If nPos == 0
						aAdd( aTpPD, { "2", cPDAnt } ) // Assistencia Medica
					EndIf
					cTipo := "1"
				EndIf
		
				nPos := aScan( aTpPD, { |x| x[1] == cTipo .and. x[2] == cPDAnt } )
				If nPos > 0
					Help(,,'HELP',,OemToAnsi(STR0015),1,0)	//'As verbas entre Planos de Assist. Medica e Odontologica nao podem ser repetidas!'
					lRet := .F.
				EndIf
			EndIf
	    EndIf
		
	Next nI
	
Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ RHL_LinhaOK	³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao da Linha OK                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHL_LinhaOK(oModel)
	Local cPerIni
	Local cPerFim
	Local cTitPerIni
	Local cTitPerFim
	Local cTpForn
	Local cCodFor
	Local cCodPlano
	Local cPDDAGR
	
	Local lRet := .T.
	
	Local oModelRHK
	Local oStructRHK

	Local cFolMes		:= GetMv( "MV_FOLMES",, Space(08) )
	Local cMesAntes		:= ""

	If ! Empty( cFolMes )
		If Substr( cFolMes, 5, 2 ) == "01"
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 4 ) ) - 1 ) + "12" )
		Else
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 6 ) ) - 1 ) )
		EndIf
	EndIf

	// Validacao do Plano de Saude //
	oModelRHK 	:= FWModelActive()
	oStructRHK	:= oModelRHK:GetModel( "GPEA001_MRHK" )
	cTpForn		:= oStructRHK:GetValue("RHK_TPFORN")
	cCodFor		:= oStructRHK:GetValue("RHK_CODFOR")
	cTitPerIni	:= oStructRHK:GetValue("RHK_PERINI")
	cTitPerFim	:= oStructRHK:GetValue("RHK_PERFIM")
	cPDDAGR		:= oStructRHK:GetValue("RHK_PDDAGR")
	
	cTpPlano	:= oModel:GetValue( "RHL_TPPLAN" )
	cCodPlano	:= oModel:GetValue( "RHL_PLANO" )
	
	lRet := fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano)
	
	// Validacao dos Periodos //
	cPerIni := oModel:GetValue( "RHL_PERINI" )
	cPerFim := oModel:GetValue( "RHL_PERFIM" )
	
	If ! Empty( cPerFim )
		If Ctod( "01/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4) ) < Ctod( "01/"+Substr(cPerIni,1,2)+"/"+Substr(cPerIni,3,4) )
			Help(,,'HELP',,OemToAnsi(STR0010),1,0)				//'Periodo Final menor que o Periodo Inicial!'
			lRet := .F.
		ElseIf Substr( cPerFim, 3, 4 ) + Substr( cPerFim, 1, 2 ) < cMesAntes
			Help( , , 'HELP', , OemToAnsi( STR0054 + CRLF + STR0055 + CRLF+CRLF + STR0056 ), 1, 0 )	// 'Periodo Final deve ser Igual ou Maior ao Mês Anterior da Folha (MV_FOLMES)!' ### "Caso queira reativar o plano, retire o Período Final e altere os dados se for necessário. Novos registros devem ser informados apenas em caso de novo Fornecedor de Plano de saúde."
			lRet := .F.
		EndIf
	EndIf
	
	// Validacao do Periodo do Dependente em relacao ao Periodo do Titular
	If lRet .and. Ctod( "01/"+Substr(cPerIni,1,2)+"/"+Substr(cPerIni,3,4) ) < Ctod( "01/"+Substr(cTitPerIni,1,2)+"/"+Substr(cTitPerIni,3,4) )
		Help(,,'HELP',,OemToAnsi(STR0013),1,0)	//'Periodo Inicial deve ser maior ou igual ao Periodo Inicial do Titular'
		lRet := .F.
	EndIf
	
	If lRet .and. !Empty( cTitPerFim )
		If (Ctod( "01/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4) ) > Ctod( "01/"+Substr(cTitPerFim,1,2)+"/"+Substr(cTitPerFim,3,4) )) .Or. Empty( cPerFim )
			Help(,,'HELP',,OemToAnsi(STR0014),1,0)	//'Periodo Final deve ser menor ou igual ao Periodo Final do Titular'
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .and. Empty(cPDDAGR)
		Help(,,'HELP',,OemToAnsi(STR0019),1,0)	//'Existem lançamentos para Agregados/Dependentes. Obrigatorio o lançamento da Verba!'
		lRet := .F.
	EndIf		
		
Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ RHM_LinhaOK	³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao da Linha OK                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHM_LinhaOK(oModel)
	Local cPerIni
	Local cPerFim
	Local cTitPerIni
	Local cTitPerFim
	Local cTpForn
	Local cCodFor
	Local cCodPlano
	Local cPDDAGR
	Local dDtNasc
	Local cCPF
	
	Local nAge
	
	Local lRet := .T.
	
	Local oModelRHK
	Local oStructRHK

	Local cFolMes		:= GetMv( "MV_FOLMES",, Space(08) )
	Local cMesAntes		:= ""

	If ! Empty( cFolMes )
		If Substr( cFolMes, 5, 2 ) == "01"
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 4 ) ) - 1 ) + "12" )
		Else
			cMesAntes := AllTrim( Str( Val( Substr( cFolMes, 1, 6 ) ) - 1 ) )
		EndIf
	EndIf
	
	// Validacao do Plano de Saude //
	oModelRHK 	:= FWModelActive()
	oStructRHK	:= oModelRHK:GetModel( "GPEA001_MRHK" )
	cTpForn		:= oStructRHK:GetValue("RHK_TPFORN")
	cCodFor		:= oStructRHK:GetValue("RHK_CODFOR")
	cTitPerIni	:= oStructRHK:GetValue("RHK_PERINI")
	cTitPerFim	:= oStructRHK:GetValue("RHK_PERFIM")
	cPDDAGR		:= oStructRHK:GetValue("RHK_PDDAGR")
	
	cTpPlano	:= oModel:GetValue( "RHM_TPPLAN" )
	cCodPlano	:= oModel:GetValue( "RHM_PLANO" )
	
	lRet := fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano)
	
	// Validacao dos Periodos //
	cPerIni := oModel:GetValue( "RHM_PERINI" )
	cPerFim := oModel:GetValue( "RHM_PERFIM" )

	If ! Empty( cPerFim )
		If Ctod( "01/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4) ) < Ctod( "01/"+Substr(cPerIni,1,2)+"/"+Substr(cPerIni,3,4) )
			Help(,,'HELP',,OemToAnsi(STR0010),1,0)				//'Periodo Final menor que o Periodo Inicial!'
			lRet := .F.
		ElseIf Substr( cPerFim, 3, 4 ) + Substr( cPerFim, 1, 2 ) < cMesAntes
			Help( , , 'HELP', , OemToAnsi( STR0054 + CRLF + STR0055 + CRLF+CRLF + STR0056 ), 1, 0 )	// 'Periodo Final deve ser Igual ou Maior ao Mês Anterior da Folha (MV_FOLMES)!' ### "Caso queira reativar o plano, retire o Período Final e altere os dados se for necessário. Novos registros devem ser informados apenas em caso de novo Fornecedor de Plano de saúde."
			lRet := .F.
		EndIf
	EndIf
	
	// Validacao do Periodo do Dependente em relacao ao Periodo do Titular
	If lRet .and. Ctod( "01/"+Substr(cPerIni,1,2)+"/"+Substr(cPerIni,3,4) ) < Ctod( "01/"+Substr(cTitPerIni,1,2)+"/"+Substr(cTitPerIni,3,4) )
		Help(,,'HELP',,OemToAnsi(STR0013),1,0)	//'Periodo Inicial deve ser maior ou igual ao Periodo Inicial do Titular'
		lRet := .F.
	EndIf
	
	If lRet .and. !Empty( cTitPerFim )
		If (Ctod( "01/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4) ) > Ctod( "01/"+Substr(cTitPerFim,1,2)+"/"+Substr(cTitPerFim,3,4) )) .Or. Empty( cPerFim )
			Help(,,'HELP',,OemToAnsi(STR0014),1,0)	//'Periodo Final deve ser menor ou igual ao Periodo Final do Titular'
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .and. Empty(cPDDAGR)
		Help(,,'HELP',,OemToAnsi(STR0019),1,0)	//'Existem lançamentos para Agregados/Dependentes. Obrigatorio o lançamento da Verba!'
		lRet := .F.
	EndIf
	
	// Validar idade do Agregado para CPF
	dDtNasc		:= oModel:GetValue("RHM_DTNASC")
	cCPF		:= oModel:GetValue("RHM_CPF")

	If lRet .and. Empty( cCPF )
		nAge := DateDiffYear( dDataBase , dDtNasc )
		If nAge > 18
			Help(,,'HELP',,OemToAnsi(STR0020),1,0)	//"É necessario informar o CPF para maiores de 18 anos para Planos de Saúde."
		EndIf	
	EndIf
		
Return( lRet )


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fVldSRB		³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao dos Dependentes                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fVldSRB()

	Local lRet := .F.
	Local oModel 
	Local aArea	:= getArea()
	
	DbSelectArea( "SRB" )
	DbSetOrder( 1 )
	DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
	While !Eof() .and. (SRB->RB_FILIAL + SRB->RB_MAT == SRA->RA_FILIAL + SRA->RA_MAT)
		If SRB->RB_COD == M->RHL_CODIGO
			lRet := .T.
			Exit
		EndIf
		DbSkip()
	EndDo
	
	If Eof() .and. !lRet
		Help(,,'HELP',,OemToAnsi(STR0011),1,0)	//"Sequencia do Beneficiario nao cadastrado!" 
	Else
		oModel 		:= FWModelActive()
	
		oModel:LoadValue("GPEA001_MRHL", "RHL_NOME", SRB->RB_NOME)
	EndIf

	RestArea(aArea)
	
Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fInitSRB		³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Carga do Inicializador Padrao de Nome da tabela SRB         ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fInitSRB(cCodSeq)
	Local cRet 
	Local lRet 			:= .F.
	Local oModel 		:= FWModelActive()
	Local oStructRHL	:= oModel:GetModel( "GPEA001_MRHL" )
	Local nRegRHL		:= oStructRHL:Length()
	Local aArea			:= {}
	
	DEFAULT cCodSeq := ""
	
	If nRegRHL == 0
		
		aArea := getArea()
		DbSelectArea( "SRB" )
		DbSetOrder( 1 )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
		While !Eof() .and. (SRB->RB_FILIAL + SRB->RB_MAT == SRA->RA_FILIAL + SRA->RA_MAT)
			If SRB->RB_COD == cCodSeq
				lRet := .T.
				Exit
			EndIf
			DbSkip()
		EndDo
		If Eof() .Or. !lRet
			cRet := ""
		Else
			cRet := SRB->RB_NOME
		EndIf
		RestArea(aArea)
	Else
		cRet := ""
	EndIf
	
Return( cRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ When_NotEdit   ³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Permite somente digitacao em inclusao                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function When_NotEdit(oStruct, cModel)
	Local lRet	:= .T.
	
	Local nCpyLines
	
	Local oCpyStru := __oModelCopy:GetModel( cModel )
	
	nCpyLines	:= oCpyStru:Length()
	                                   
	If oStruct:GetLine() <= nCpyLines .And. !oStruct:IsInserted()
		lRet := .F.
	EndIf

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fVldPlano		³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao do Plano de Saude                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fVldPlano()

	Local cVar := Alltrim(ReadVar())
	Local cTpForn
	Local cCodFor
	Local cTpPlano
	Local cCodPlano
	
	Local lRet := .T.
	
	Local oModel
	Local oStructRHK
	Local oStructRHN
	
	oModel 		:= FWModelActive()
	
	If cVar <> "M->RHN_PLANO"
		oStructRHK	:= oModel:GetModel( "GPEA001_MRHK" )
		cTpForn		:= oStructRHK:GetValue("RHK_TPFORN")
		cCodFor		:= oStructRHK:GetValue("RHK_CODFOR")
	Else
		oStructRHN	:= oModel:GetModel( "GPEA002_MRHN" )
		cTpForn		:= oStructRHN:GetValue("RHN_TPFORN")
		cCodFor		:= oStructRHN:GetValue("RHN_CODFOR")
	EndIf
	
	If cVar == "M->RHK_PLANO"
		cTpPlano := oStructRHK:GetValue("RHK_TPPLAN")
		cCodPlano := oStructRHK:GetValue("RHK_PLANO")
	ElseIf cVar == "M->RHL_PLANO"
		oStructRHL	:= oModel:GetModel( "GPEA001_MRHL" )
		cTpPlano := oStructRHL:GetValue("RHL_TPPLAN")
		cCodPlano := oStructRHL:GetValue("RHL_PLANO")
	ElseIf cVar == "M->RHM_PLANO"
		oStructRHM	:= oModel:GetModel( "GPEA001_MRHM" )
		cTpPlano := oStructRHM:GetValue("RHM_TPPLAN")
		cCodPlano := oStructRHM:GetValue("RHM_PLANO")
	ElseIf cVar == "M->RHN_PLANO"
		cTpPlano := oStructRHN:GetValue("RHN_TPPLAN")
		cCodPlano := oStructRHN:GetValue("RHN_PLANO")
	EndIf
	
	lRet := fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano)

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fValidPlano	³Autor³  Mauricio Takakura³ Data ³04/09/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao do Plano de Saude                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fValidPlano(cTpForn, cCodFor, cTpPlano, cCodPlano, lHelp)
	Local cCodTab := "" 
	
	Local lRet 	  := .T.
	
	Local nColFor := 0
	Local nPosTab
	Local lChange := .F.
	
	DEFAULT lHelp	:= .T.

	If Type("cEmpChg") == "U"
		cEmpChg := cEmpAnt
	ElseIf ( cEmpChg != cEmpAnt )
		lChange := lChange
	EndIf
	     
	If cTpForn == "1"
		If cTpPlano == "1" 
			cCodTab := "S008"
			nColFor := 13
		ElseIf cTpPlano == "2" 
			cCodTab := "S009"
			nColFor := 13
		ElseIf cTpPlano == "3" 
			cCodTab := "S028" 
			nColFor := 12
		ElseIf cTpPlano == "4"
			cCodTab := "S029"
			nColFor := 15
		ElseIf cTpPlano == "5" 
			cCodTab := "S059" 
			nColFor := 14
		EndIf	
	ElseIf cTpForn == "2"
		If cTpPlano == "1" 
			nColFor := 13
			cCodTab := "S013"
		ElseIf cTpPlano == "2" 
			cCodTab := "S014"
			nColFor := 13
		ElseIf cTpPlano == "3" 
			cCodTab := "S030" 
			nColFor := 12
		ElseIf cTpPlano == "4"
			cCodTab := "S031"
			nColFor := 15
		ElseIf cTpPlano == "5" 
			cCodTab := "S060" 
			nColFor := 14
		EndIf	
	EndIf	
	
	nPosTab := fPosTab( cCodTab,cCodFor,"=",nColFor,cCodPlano,"=",4,,,,lChange)
	
	If nPosTab <= 0 
		If lHelp
			Help(,,'HELP',,OemToAnsi(STR0012),1,0)	//'Codigo do Plano nao cadastrado!'
		EndIf
		lRet := .F.
	EndIf

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fViewCalc		³Autor³  Mauricio Takakura³ Data ³23/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Visualizar o Calculo do Plano                               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fViewCalc()

	Private cCompFil := "" 
	
	If Pergunte("GPA001",.T.)
	
		cCompFil := Substr(MV_PAR01,3,4) + Substr(MV_PAR01,1,2)
	
		FWExecView(OemToAnsi(STR0021), "GPEM008" )

	EndIf

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GpLegMVC		³Autor³  Mauricio Takakura³ Data ³24/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Cria uma janela contendo a legenda da mBrowse               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GpLegMVC(oBrowse)

	oBrowse:AddLegend( "SRA->RA_RESCRAI$'30/31'"	, 'PINK'	, OemToAnsi(STR0022) ) //"Transferido 
	oBrowse:AddLegend( "SRA->RA_SITFOLH==' '"		, 'GREEN'	, OemToAnsi(STR0023) ) //Situacao Normal
	oBrowse:AddLegend( "SRA->RA_SITFOLH=='D'"		, 'RED'		, OemToAnsi(STR0024) ) //Demitido
	oBrowse:AddLegend( "SRA->RA_SITFOLH=='A'"		, 'YELLOW'	, OemToAnsi(STR0025) ) //Afastado
	oBrowse:AddLegend( "SRA->RA_SITFOLH=='F'"		, 'BLUE'	, OemToAnsi(STR0026) ) //Ferias

Return( .T. )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fTrans			³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Transferencia em Lote de Planos de Saude                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fTransfLote()

	Local aSays			:= {}
	Local aButtons		:= {}

	Local bProcesso		:= {|oSelf| GPMProc_Trans(oSelf)}
	
	Local cPergCal  
	Local cDesc1		:= OemToAnsi(STR0037)	//"Transferencia em Lote de Planos de Saude"
	Local cDescricao	:= OemToAnsi(STR0038)	//"Este Programa realizara a transferencia entre Planos de Saude" 
	
	Local nOpca := 0

	Private lVersao101 	:= (GetRpoRelease("R1.1"))
	Private lAbortPrint := .F.
	Private aLog		:= {}
	Private aTitle		:= {}
	
	AjustaSX()

	cPergCal 	:= "GPA001T"
	Pergunte(cPergCal,.F.)
                          
	If lVersao101
		tNewProcess():New( "GPEA001", cDesc1, bProcesso, cDescricao, cPergCal, , , , , .T., .T.  )  
	Else
		aAdd(aSays, cDescricao )

		aAdd(aButtons, { 5,.T.,{|| Pergunte(cPergCal,.T. ) } } )
		aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
		aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

		FormBatch( cDesc1, aSays, aButtons )
	
		If nOpca == 1
			Processa({|lEnd| GPMProc_Trans()},OemToAnsi(STR0037)) //"Transferencia em Lote de Planos de Saude"
			
		EndIf
	EndIf
	
	If Len(aLog) > 0 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Apresenta com Log de erros                              ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		fMakeLog(aLog,aTitle,,.T.,"TRFLOTE",STR0036,"M","P",,.F.)  //"LOG de Transferencia em Lote do Plano de Saude" 
	EndIf

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GPMProc_Trans	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Processamento da transferencia                              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPMProc_Trans(oSelf)
	Local cAliasSRA 	:= "SRA"
	Local cCposQuery	:= ""
	
	Local aRecRHK		:= {}
	Local aRecRHL		:= {}
	Local aRecRHM		:= {}
	
	Local lAllTransf
	Local lTransf
	Local lFound

	Local cCodPlano

	Local nI
	Local nRecno
	Local cPerEncerr	:= ""	// Periodo de Encerramento Padrao para Planos de Saude

	// Leitura dos parametros
	cFilDe 		:= mv_par01
	cFilAte		:= mv_par02
	cMatrDe		:= mv_par03
	cMatrAte	:= mv_par04
	cCCDe		:= mv_par05
	cCCAte		:= mv_par06
	cCatQuery	:= mv_par07
	cSitQuery	:= mv_par08
	cTpForn		:= StrZero(mv_par09,1)
	cCodForDe	:= mv_par10
	cCodForPara	:= mv_par11
	cFxSalDe	:= mv_par12
	cFxSalPara	:= mv_par13
	cFxEtaDe	:= mv_par14
	cFxEtaPara	:= mv_par15
	cVlFxDe		:= mv_par16
	cVlFxPara	:= mv_par17
	cPerSalDe	:= mv_par18
	cPerSalPara	:= mv_par19
	cSalEtaDe	:= mv_par20
	cSalEtaPara	:= mv_par21
	cPerIni		:= mv_par22
	cPerFim		:= mv_par23	

	// O Per. Encerramento Padrao sera igual ao novo Per. Inicial (cPerIni) menos
	// 1 Mes e sera utilizado na gravacao do Hist. Alteracao do plano de saude.
	If Substr( cPerIni, 1, 2 ) == '01'
		cPerEncerr := '12' + AllTrim(Str(Val(Substr(cPerIni,3,4))-1))
	Else
		cPerEncerr := StrZero(Val(Substr(cPerIni,1,2))-1,2) + Substr(cPerIni,3,4)
	EndIf

	// Filtrar os funcionarios que serao processados //
	dbSelectArea( "SRA" )
	dbSetOrder( 1 )
	dbSeek( cFilDe + cMatrDe , .T. )

	#IFDEF TOP
		If !ExeInAs400()
			cAliasSRA 	:= "QSRA"
			If ( Select( cAliasSRA ) > 0 )
				( cAliasSRA )->( dbCloseArea() )
			EndIf 
			cCposQuery 	:= "%SRA.RA_FILIAL, SRA.RA_MAT%"
			cCatQuery 	:= Upper("%" + fSqlIN( cCatQuery, 1 ) + "%")
			cSitQuery	:= Upper("%" + fSqlIN( cSitQuery, 1 ) + "%")

			BeginSql alias cAliasSRA   
				SELECT %exp:cCposQuery%
				FROM %table:SRA% SRA
				WHERE  SRA.RA_FILIAL BETWEEN %exp:cFilDe% AND %exp:cFilAte% 
					   AND SRA.RA_MAT BETWEEN %exp:cMatrDe% AND %exp:cMatrAte%
					   AND SRA.RA_CC BETWEEN %exp:cCCDe% AND %exp:cCCAte% 
					   AND SRA.RA_CATFUNC IN (%exp:cCatQuery%) 
					   AND SRA.RA_SITFOLH IN (%exp:cSitQuery%) 
	   				   AND SRA.%notDel%
			EndSql
		EndIf
	#ENDIF
	
    If lVersao101
		oSelf:SetRegua1(SRA->(RecCount()))
		oSelf:SaveLog( STR0037 + " - " + STR0039) //"Transferencia em Lote de Planos de Saude"##"Inicio do processamento"
	Else
		ProcRegua(SRA->(RecCount()))
	EndIf

	If SRA->( Eof()	 )
		Aadd(aTitle, OemToAnsi(STR0040))  //"Nenhum funcionário a processar!"
		Aadd( aLog,{} )
	Else
		Aadd(aTitle, OemToAnsi(STR0041))  //"Inconsistência na Transferência dos Planos de Saúde!" 
		Aadd(aLog,{} )
		Aadd(aTitle, OemToAnsi(STR0071))  //"Aviso - registro(s) que não foi(foram) transferido(s)"
		Aadd(aLog,{} )
	EndIf
	
	// Processar a transferencia dos planos de saude //
	While (cAliasSRA)->( !Eof() ) 
	
		If lVersao101
			If oSelf:lEnd 
				Break
			EndIf
		Else
			If lAbortPrint
				Break
			Endif
        EndIf
        
		If Eof() .Or. ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT > cFilAte + cMatrAte )
			Exit
		Endif

		#IFNDEF TOP
		
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Consiste o De / Ate 										   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    		If ((cAliasSRA)->RA_CC < cCcDe .or. (cAliasSRA)->RA_CC > cCCAte ) .or. ; 
				!( (cAliasSRA)->RA_SITFOLH $ cSituacao ) .or. !( (cAliasSRA)->RA_CATEGORIA $ cCategoria )
				dbSelectArea(cAliasSRA)
				dbSkip()
				Loop
			EndIf
		#ELSE
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Posiciona na tabela SRA - Fisica                    	 	   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			DbSelectArea( "SRA" )
			DbSetOrder( RetOrder( "SRA", "RA_FILIAL+RA_MAT" ))
			DbSeek( (cAliasSRA)->(RA_FILIAL+RA_MAT),.F.)
		#ENDIF
         
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Consiste Filiais e Acessos                                             ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF !( (cAliasSRA)->RA_FILIAL $ fValidFil() )
			dbSelectArea(cAliasSRA)
			dbSkip()
			Loop
		EndIF
		
		If lVersao101
			oSelf:IncRegua1(OemToAnsi(STR0042) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME) //"Transferindo o Plano de Saude de:"
		Else
			IncProc( (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME )
		EndIf

		aRecRHK		:= {}
		aRecRHL		:= {}
		aRecRHM		:= {}
		lAllTransf  := .T.
			
		DbSelectArea( "RHK" )
		DbSetOrder( RetOrder( "RHK", "RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR" ) )
		DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe, .F. )
		While !Eof() .and. RHK->( RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR ) == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe

		    lFound 	:= .F.
		    lTransf := .F.
			If RHK->RHK_TPPLAN == "1" //Faixa Salarial
				If RHK->RHK_PLANO == cFxSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHK->RHK_TPPLAN, cFxSalPara, .F.)
				EndIf
				cCodPlano := cFxSalPara
			ElseIf RHK->RHK_TPPLAN == "2" // Faixa Etaria
				If RHK->RHK_PLANO == cFxEtaDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHK->RHK_TPPLAN, cFxEtaPara, .F.)
				EndIf
				cCodPlano := cFxEtaPara
			ElseIf RHK->RHK_TPPLAN == "3" // Valor Fixo
				If RHK->RHK_PLANO == cVlFxDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHK->RHK_TPPLAN, cVlFxPara, .F.)
				EndIf
				cCodPlano := cVlFxPara
			ElseIf RHK->RHK_TPPLAN == "4" // % Sobre Salario
				If RHK->RHK_PLANO == cPerSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHK->RHK_TPPLAN, cPerSalPara, .F.)
				EndIf
				cCodPlano := cPerSalPara
			ElseIf RHK->RHK_TPPLAN == "5" // % Sobre Salario
				If RHK->RHK_PLANO == cSalEtaDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHK->RHK_TPPLAN, cSalEtaPara, .F.)
				EndIf
				cCodPlano := cSalEtaPara
			EndIf
            
            nRecno := RHK->(Recno())
			If lFound .and. lTransf 
				aAdd( aRecRHK, { nRecno, cCodPlano } )
			EndIf
			
			If !Empty(cCodPlano) .and. lTransf .and. !lFound
				lAllTransf  := .F.

				aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[1], Space(6) + OemToAnsi(STR0046) + " - " + OemToAnsi(STR0032) + " " + ;										//"Titular" ##"Plano não cadastrado: " 
								OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
								OemToAnsi(STR0034) + " " + RHK->RHK_TPPLAN + " / " +; 	// "Tipo Plano: "
								OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
			ElseIf !Empty(cCodPlano) .and. !lTransf
				aAdd( aLog[2], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[2], Space(6) + OemToAnsi(STR0046) + " - " + ;										//"Titular" 
								OemToAnsi(STR0033) + " " + RHK->RHK_CODFOR + " / " + ; 							//"Fornecedor: " 
								OemToAnsi(STR0034) + " " + RHK->RHK_TPPLAN + " / " +; 	// "Tipo Plano: "
								OemToAnsi(STR0035) + " " + RHK->RHK_PLANO )				 
			EndIf
			
			// Tratamento para Chave Duplicada //
			DbSelectArea( "RHK" )
			DbSetOrder( RetOrder( "RHK", "RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR" ) )	
			DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForPara, .F. )
			While !Eof() .and. RHK->( RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR ) == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForPara
				If RHK->RHK_PLANO == cCodPlano 
					lAllTransf  := .F.
    	
					aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
					aAdd( aLog[1], Space(6) + OemToAnsi(STR0046) + " - " + OemToAnsi(STR0049) + " " + ;										//"Titular" ##"Chave Duplicada: " 
									OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
									OemToAnsi(STR0034) + " " + RHK->RHK_TPPLAN + " / " +; 						// "Tipo Plano: "
									OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
				EndIf
				
				RHK->( DbSkip() )
            
			EndDo 
			DbGoTo( nRecno )
		 	DbSelectArea( "RHK" )
		 	DbSkip()
		EndDo

		DbSelectArea( "RHL" )
		DbSetOrder( RetOrder( "RHL", "RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO") )
		DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe, .F. )
		While !Eof() .and. RHL->( RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR ) == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe
						  
			lFound 	:= .F.
			lTransf := .F.
			If RHL->RHL_TPPLAN == "1" //Faixa Salarial
				If RHL->RHL_PLANO == cFxSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHL->RHL_TPPLAN, cFxSalPara, .F.)
				EndIf
				cCodPlano := cFxSalPara
			ElseIf RHL->RHL_TPPLAN == "2" // Faixa Etaria
				If RHL->RHL_PLANO == cFxEtaDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHL->RHL_TPPLAN, cFxEtaPara, .F.)
				EndIf
				cCodPlano := cFxEtaPara
			ElseIf RHL->RHL_TPPLAN == "3" // Valor Fixo
				If RHL->RHL_PLANO == cVlFxDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHL->RHL_TPPLAN, cVlFxPara, .F.)
				EndIf
				cCodPlano := cVlFxPara
			ElseIf RHL->RHL_TPPLAN == "4" // % Sobre Salario
				If RHL->RHL_PLANO == cPerSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHL->RHL_TPPLAN, cPerSalPara, .F.)
				EndIf
				cCodPlano := cPerSalPara
			EndIf
				
			nRecno := RHL->( Recno() )
			If lFound .and. lTransf 
				aAdd( aRecRHL, { nRecno, cCodPlano } )
			EndIf
			
			If lTransf .and. !lFound
				lAllTransf  := .F.

				aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[1], Space(6) + OemToAnsi(STR0047) + " - " + OemToAnsi(STR0032) + " " + ;										//"Dependente" ## "Plano não cadastrado: " 
							OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
							OemToAnsi(STR0034) + " " + RHL->RHL_TPPLAN + " / " +; 						// "Tipo Plano: "
							OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
			ElseIf !Empty(cCodPlano) .and. !lTransf
				aAdd( aLog[2], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[2], Space(6) + OemToAnsi(STR0047) + " - " +;										//"Dependente" 
								OemToAnsi(STR0033) + " " + RHL->RHL_CODFOR + " / " + ; 							//"Fornecedor: " 
								OemToAnsi(STR0034) + " " + RHL->RHL_TPPLAN + " / " +; 	// "Tipo Plano: "
								OemToAnsi(STR0035) + " " + RHL->RHL_PLANO )				 
			EndIf
			
			// Tratamento para Chave Duplicada //
			DbSelectArea( "RHL" )
			DbSetOrder( RetOrder( "RHL", "RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO") )
			DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForPara + cCodPlano, .F. )
			If RHL->( !Eof() )
				lAllTransf  := .F.

				aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[1], Space(6) + OemToAnsi(STR0047) + " - " + OemToAnsi(STR0049) + " " + ;										//"Dependente" ## "Chave Duplicada: " 
							OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
							OemToAnsi(STR0034) + " " + RHL->RHL_TPPLAN + " / " +; 						// "Tipo Plano: "
							OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
			EndIf
		
			DbGoTo( nRecno )
			DbSelectArea( "RHL" )
			DbSkip()
		EndDo

		DbSelectArea( "RHM" )
		DbSetOrder( RetOrder( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO") )
		DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe, .F. )
		While !Eof() .and. RHM->( RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR ) == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForDe

			lFound 	:= .F.
			lTransf := .F.
			If RHM->RHM_TPPLAN == "1" //Faixa Salarial
				If RHM->RHM_PLANO == cFxSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHM->RHM_TPPLAN, cFxSalPara, .F.)
				EndIf
				cCodPlano := cFxSalPara
			ElseIf RHM->RHM_TPPLAN == "2" // Faixa Etaria
				If RHM->RHM_PLANO == cFxEtaDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHM->RHM_TPPLAN, cFxEtaPara, .F.)
				EndIf
				cCodPlano := cFxEtaPara
			ElseIf RHM->RHM_TPPLAN == "3" // Valor Fixo
				If RHM->RHM_PLANO == cVlFxDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHM->RHM_TPPLAN, cVlFxPara, .F.)
				EndIf
				cCodPlano := cVlFxPara
			ElseIf RHM->RHM_TPPLAN == "4" // % Sobre Salario
				If RHM->RHM_PLANO == cPerSalDe
					lTransf := .T.
					lFound := fValidPlano(cTpForn, cCodForPara, RHM->RHM_TPPLAN, cPerSalPara, .F.)
				EndIf
				cCodPlano := cPerSalPara
			EndIf

			nRecno := RHM->( Recno() )
			If lFound .and. lTransf 
				aAdd( aRecRHM, { nRecno, cCodPlano } )
			EndIf

			If lTransf .and. !lFound
				lAllTransf  := .F.

				aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[1], Space(6) + OemToAnsi(STR0048) + " - " + OemToAnsi(STR0032) + " " + ;										//"Agregado" ## "Plano não cadastrado: " 
							OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
							OemToAnsi(STR0034) + " " + RHM->RHM_TPPLAN + " / " +; 						// "Tipo Plano: "
							OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
			ElseIf !Empty(cCodPlano) .and. !lTransf
				aAdd( aLog[2], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[2], Space(6) + OemToAnsi(STR0048) + " - " + ;										//"Agregado" 
								OemToAnsi(STR0033) + " " + RHM->RHM_CODFOR + " / " + ; 							//"Fornecedor: " 
								OemToAnsi(STR0034) + " " + RHM->RHM_TPPLAN + " / " +; 	// "Tipo Plano: "
								OemToAnsi(STR0035) + " " + RHM->RHM_PLANO )				 
			EndIf
			
			// Tratamento para Chave Duplicada //
			DbSelectArea( "RHM" )
			DbSetOrder( RetOrder( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO") )
			DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTpForn + cCodForPara + cCodPlano, .F. )
			If RHM->( !Eof() )
				lAllTransf  := .F.

				aAdd( aLog[1], OemToAnsi(STR0031) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME ) //"Functionario: " 
				aAdd( aLog[1], Space(6) + OemToAnsi(STR0048) + " - " + OemToAnsi(STR0049) + " " + ;										//"Dependente" ## "Chave Duplicada: " 
							OemToAnsi(STR0033) + " " + cCodForPara + " / " + ; 							//"Fornecedor: " 
							OemToAnsi(STR0034) + " " + RHL->RHL_TPPLAN + " / " +; 						// "Tipo Plano: "
							OemToAnsi(STR0035) + " " + cCodPlano ) 										// "Codigo do Plano: "
			EndIf
		
			DbGoTo( nRecno )
			DbSelectArea( "RHM" )
			DbSkip()		
		EndDo		

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Transferencia realizada com Sucesso - Realizar a Gravacao				 ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If lAllTransf
        	Begin Transaction
        		For nI := 1 To Len( aRecRHK )
        			RHK->( DbGoTo( aRecRHK[nI, 1] ) )
        			
        			RecLock( "RHN", .T. )
        			RHN->RHN_FILIAL 	:= (cAliasSRA)->RA_FILIAL
					RHN->RHN_MAT		:= (cAliasSRA)->RA_MAT
					RHN->RHN_DATA		:= dDataBase 
					RHN->RHN_OPERAC		:= "1"
					RHN->RHN_ORIGEM		:= "1"
					RHN->RHN_TPALT		:= "05"
					RHN->RHN_TPFORN		:= cTpForn
					RHN->RHN_CODFOR		:= cCodForDe
					RHN->RHN_TPPLAN		:= RHK->RHK_TPPLAN
					RHN->RHN_PLANO		:= RHK->RHK_PLANO
					RHN->RHN_PD			:= RHK->RHK_PD
					RHN->RHN_PDDAGR		:= RHK->RHK_PDDAGR
					RHN->RHN_PERINI		:= RHK->RHK_PERINI
					RHN->RHN_PERFIM		:= cPerEncerr
					RHN->( MsUnlock() )
					
					RecLock( "RHK", .F. )
					RHK->RHK_CODFOR		:= cCodForPara
					RHK->RHK_PLANO		:= aRecRHK[nI, 2]
					RHK->RHK_PERINI		:= cPerIni
					RHK->RHK_PERFIM		:= cPerFim
        			RHK->( MsUnlock() )
        			
        		Next nI
        		
        		For nI := 1 To Len( aRecRHL )
        			RHL->( DbGoTo( aRecRHL[nI, 1] ) )
        			
        			RecLock( "RHN", .T. )
        			RHN->RHN_FILIAL 	:= (cAliasSRA)->RA_FILIAL
					RHN->RHN_MAT		:= (cAliasSRA)->RA_MAT
					RHN->RHN_DATA		:= dDataBase 
					RHN->RHN_OPERAC		:= "1"
					RHN->RHN_ORIGEM		:= "2"
					RHN->RHN_TPALT		:= "05"
					RHN->RHN_TPFORN		:= cTpForn
					RHN->RHN_CODFOR		:= cCodForDe
					RHN->RHN_TPPLAN		:= RHL->RHL_TPPLAN
					RHN->RHN_PLANO		:= RHL->RHL_PLANO
					RHN->RHN_CODIGO		:= RHL->RHL_CODIGO
					RHN->RHN_PERINI		:= RHL->RHL_PERINI
					RHN->RHN_PERFIM		:= cPerEncerr
					RHN->( MsUnlock() )
					
					RecLock( "RHL", .F. )
					RHL->RHL_CODFOR		:= cCodForPara
					RHL->RHL_PLANO		:= aRecRHL[nI, 2]
					RHL->RHL_PERINI		:= cPerIni
					RHL->RHL_PERFIM		:= cPerFim
        			RHL->( MsUnlock() )
        			
        		Next nI

        		For nI := 1 To Len( aRecRHM )
        			RHM->( DbGoTo( aRecRHM[nI, 1] ) )
        			
        			RecLock( "RHN", .T. )
        			RHN->RHN_FILIAL 	:= (cAliasSRA)->RA_FILIAL
					RHN->RHN_MAT		:= (cAliasSRA)->RA_MAT
					RHN->RHN_DATA		:= dDataBase 
					RHN->RHN_OPERAC		:= "1"
					RHN->RHN_ORIGEM		:= "3"
					RHN->RHN_TPALT		:= "05"
					RHN->RHN_TPFORN		:= cTpForn
					RHN->RHN_CODFOR		:= cCodForDe
					RHN->RHN_TPPLAN		:= RHM->RHM_TPPLAN
					RHN->RHN_PLANO		:= RHM->RHM_PLANO
					RHN->RHN_CODIGO		:= RHM->RHM_CODIGO
					RHN->RHN_NOME		:= RHM->RHM_NOME
					RHN->RHN_PERINI		:= RHM->RHM_PERINI
					RHN->RHN_PERFIM		:= cPerEncerr
					RHN->( MsUnlock() )

					RecLock( "RHM", .F. )
					RHM->RHM_CODFOR		:= cCodForPara
					RHM->RHM_PLANO		:= aRecRHM[nI, 2]
					RHM->RHM_PERINI		:= cPerIni
					RHM->RHM_PERFIM		:= cPerFim
        			RHM->( MsUnlock() )
        			
        		Next nI
        		
        	End Transaction
		EndIf

		DbSelectArea( cAliasSRA )
		DbSkip()

	EndDo

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fValFor		³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validar Fornecedor 			                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fValFor(nItem)
	Local cCodTab 

	Local nPosTab

	Local lRet
	
	If MV_PAR09 == 1
		cCodTab := "S016" 
	Else
		cCodTab := "S017" 
	EndIf
	  
	nPosTab := fPosTab( cCodTab, If(nItem==1, MV_PAR10, MV_PAR11),"=",4)

	If nPosTab <= 0 
		Help(,,'HELP',,OemToAnsi(STR0045),1,0)	//"Fornecedor não cadastrado!"
		lRet := .F.
	EndIf

	If lRet
		If MV_PAR10 == MV_PAR11
			Help(,,'HELP',,OemToAnsi(STR0043),1,0)	//"Codigo de Fornecedor De/Para devem ser diferentes!" 
			lRet := .F.
		EndIf
	EndIf
	
Return( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fValPlano		³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validar Planos     			                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fValPlano(nItem, nTipo)
	Local lRet := .T.  
	Local cTpForn
	Local cCodForn
	Local cTpPlan
	Local cPlano
	                       
	cTpForn := StrZero(MV_PAR09,1)
	
	If nTipo == 1
		cCodForn := MV_PAR10
	Else
		cCodForn := MV_PAR11
	EndIf         
	
	If nItem == 1
		cTpPlan := "1" 
		If nTipo == 1
			cPlano := MV_PAR12
		Else
			cPlano := MV_PAR13
		EndIf
	ElseIf nItem == 2
		cTpPlan := "2" 
		If nTipo == 1
			cPlano := MV_PAR14
		Else
			cPlano := MV_PAR15
		EndIf
	ElseIf nItem == 3
		cTpPlan := "3" 
		If nTipo == 1
			cPlano := MV_PAR16
		Else
			cPlano := MV_PAR17
		EndIf
	ElseIf nItem == 4
		cTpPlan := "4" 
		If nTipo == 1
			cPlano := MV_PAR18
		Else
			cPlano := MV_PAR19
		EndIf
	ElseIf nItem == 5
		cTpPlan := "5" 
		If nTipo == 1
			cPlano := MV_PAR20
		Else
			cPlano := MV_PAR21
		EndIf
	EndIf
		
	lRet := fValidPlano(cTpForn, cCodForn, cTpPlan, cPlano)	

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_MEDODO	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_MEDODO()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S016"	
	Else
		cCons := "S017"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_FXSAL	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_FXSAL()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S008"	
	Else
		cCons := "S013"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_FXETA	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_FXETA()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S009"	
	Else
		cCons := "S014"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_VLRFX	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_VLRFX()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S028"	
	Else
		cCons := "S030"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_PESAL	³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_PESAL()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S029"	
	Else
		cCons := "S031"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP001_SALETA	³Autor³  Allyson Mesashi  ³ Data ³02/07/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Direcionar para o Grupo de Perguntas                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GP001_SALETA()
	Local xRet
	Local cCons := ""
	Local cCpoRet
	
	If MV_PAR09 == 1
		cCons := "S059"	
	Else
		cCons := "S060"
	EndIf
                        
 	cCpoRet := "CODIGO"
	xRet := Gp310SXB(cCons, cCpoRet )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	Endif
		    
	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ AjustaSX		³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Criacao do Grupo de Perguntas                               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function AjustaSX()
	Local aSX1Cpos 	:= {}
	Local aSXBCpos	:= {}
	Local aHelpP	:= {}
	Local aHelpE	:= {}
	Local aHelpI	:= {}

	// Grupo de Perguntas para a Transferencia em Lote
	aAdd( aSX1Cpos, {'GPA001T','01','Filial De ?'			,'¿De sucursal ?'				,'From Branch ?'			,'MV_CH1','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILDE.'} )
	aAdd( aSX1Cpos, {'GPA001T','02','Filial Ate ?'			,'¿A Sucursal ?'				,'To Branch ?'				,'MV_CH2','C',FWGETTAMFILIAL,0,0,'G','NaoVazio()'	,'mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILAT.'} )
	aAdd( aSX1Cpos, {'GPA001T','03','Matricula De ?'		,'¿De Matricula ?'				,'From Registration ?'		,'MV_CH3','C',6,0,0,'G',''				,'mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATD.'} )
	aAdd( aSX1Cpos, {'GPA001T','04','Matricula Ate ?'		,'¿A Matricula ?'				,'To Registration ?'		,'MV_CH4','C',6,0,0,'G','NaoVazio()'	,'mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATA.'} )
	aAdd( aSX1Cpos, {'GPA001T','05','Centro de Custo de ?'	,'¿De Centro de Costo ?'		,'From Cost Center ?'		,'MV_CH5','C',9,0,0,'G',''				,'mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCDE.'} )
	aAdd( aSX1Cpos, {'GPA001T','06','Centro de Custo Ate ?'	,'¿A Centro de Costo ?'			,'To Cost Center ?'			,'MV_CH6','C',9,0,0,'G','NaoVazio()'	,'mv_par06','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCAT.'} )
	aAdd( aSX1Cpos, {'GPA001T','07','Categorias ?'			,'¿Categorias por Calc. ?'		,'Categories to Calculate ?','MV_CH7','C',15,0,0,'G','fCategoria()','mv_par07','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHCATEG.'} )
	aAdd( aSX1Cpos, {'GPA001T','08','Situações ?'			,'¿Situaciones ?'				,'Status ?'					,'MV_CH8','C',5,0,1,'G'	,'fSituacao()'	,'mv_par08','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHSITUA.'} )
	
	aHelpP:= {	"Selecione o Tipo do Plano de Saude." }
	aHelpE:= {	"Selecione o Tipo do Plano de Saude." }
	aHelpI:= {	"Selecione o Tipo do Plano de Saude." }
	
	aAdd( aSX1Cpos, {'GPA001T','09','Tipo ?'					,'¿Tipo ?'						,'Tipo ?'					,'MV_CH9','C',1,0,1,'C'	,'NaoVazio()'	,'mv_par09','Assist. Medica','Assist. Medica','Assist. Medica','','','Assist. Odontologica','Assist. Odontologica','Assist. Odontologica','','','','','','','','','','','','','','','','',''	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Fornecedor a ser " ,;
			 	"transferido." 						}
	aHelpE:= {	"Informe o Codigo do Fornecedor a ser " ,;
				"transferido." 						}
	aHelpI:= {	"Informe o Codigo do Fornecedor a ser " ,;
				"transferido." 						}
	
	aAdd( aSX1Cpos, {'GPA001T','10','Fornecedor De: ?'		,'¿Fornecedor De ?'				,'Fornecedor De ?'			,'MV_CHA','C',3,0,1,'G'	,'fValFor(1)'	,'mv_par10','','','','','','','','','','','','','','','','','','','','','','','','','S0FOR'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Fornecedor para " ,;
				"o qual sera transferido." 				}
	aHelpE:= {	"Informe o Codigo do Fornecedor para " ,;
				"o qual sera transferido." 				}
	aHelpI:= {	"Informe o Codigo do Fornecedor para " ,;
				"o qual sera transferido." 				}
	
	aAdd( aSX1Cpos, {'GPA001T','11','Fornecedor Para: ?'		,'¿Fornecedor Para ?'			,'Fornecedor Para ?'		,'MV_CHB','C',3,0,1,'G'	,'fValFor(2)'	,'mv_par11','','','','','','','','','','','','','','','','','','','','','','','','','S0FOR'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial De." 							}
	aHelpE:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial De." 							}
	aHelpI:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial De." 							}
	
	aAdd( aSX1Cpos, {'GPA001T','12','Plano Faixa Salarial De ?'		,'¿Plano Faixa Salarial De ? '				,'Plano Faixa Salarial De ?'			,'MV_CHC','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(1, 1)'	,'mv_par12','','','','','','','','','','','','','','','','','','','','','','','','','SFXSAL'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial Para." 						}
	aHelpE:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial Para." 						}
	aHelpI:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial Para." 						}
	
	aAdd( aSX1Cpos, {'GPA001T','13','Plano Faixa Salarial Para ?'		,'¿Plano Faixa Salarial Para ? '				,'Plano Faixa Salarial Para ?'			,'MV_CHD','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(1, 2)'	,'mv_par13','','','','','','','','','','','','','','','','','','','','','','','','','SFXSAL'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria De." 							}
	aHelpE:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria De." 							}
	aHelpI:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria De." 							}
	
	aAdd( aSX1Cpos, {'GPA001T','14','Plano Faixa Etaria De ?'		,'¿Plano Faixa Etaria De ? '				,'Plano Faixa Etaria De ?'			,'MV_CHE','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(2, 1)'	,'mv_par14','','','','','','','','','','','','','','','','','','','','','','','','','SFXETA'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria Para." 							}
	aHelpE:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria Para." 							}
	aHelpI:= {	"Informe o Codigo do Plano de Faixa ",;
				"Etaria Para." 							}
	
	aAdd( aSX1Cpos, {'GPA001T','15','Plano Faixa Etaria Para ?'		,'¿Plano Faixa Etaria Para ? '				,'Plano Faixa Etaria Para ?'			,'MV_CHF','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(2, 2)'	,'mv_par15','','','','','','','','','','','','','','','','','','','','','','','','','SFXETA'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo De." 								}
	aHelpE:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo De." 								}
	aHelpI:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo De." 								}
	
	aAdd( aSX1Cpos, {'GPA001T','16','Plano Valor Fixo De ?'		,'¿Plano Valor Fixo De ? '				,'Plano Valor Fixo De ?'			,'MV_CHG','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(3, 1)'	,'mv_par16','','','','','','','','','','','','','','','','','','','','','','','','','SVLRFX'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo Para." }
	aHelpE:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo Para." }
	aHelpI:= {	"Informe o Codigo do Plano de Valor ",;
				"Fixo Para." }
	
	aAdd( aSX1Cpos, {'GPA001T','17','Plano Valor Fixo Para ?'		,'¿Plano Valor Fixo Para ? '				,'Plano Valor Fixo Para ?'			,'MV_CHH','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(3, 2)'	,'mv_par17','','','','','','','','','','','','','','','','','','','','','','','','','SVLRFX'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario De." }
	aHelpE:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario De." }
	aHelpI:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario De." }
	
	aAdd( aSX1Cpos, {'GPA001T','18','Plano % Sobre Salario De ?'		,'¿Plano % Sobre Salario De ? '				,'Plano % Sobre Salario De ?'			,'MV_CHI','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(4, 1)'	,'mv_par18','','','','','','','','','','','','','','','','','','','','','','','','','SPESAL'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario Para." }
	aHelpE:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario Para." }
	aHelpI:= {	"Informe o Codigo do Plano de % Sobre ",;
				"Salario Para." }
	
	aAdd( aSX1Cpos, {'GPA001T','19','Plano % Sobre Salario Para ?'		,'¿Plano % Sobre Salario Para ? '				,'Plano % Sobre Salario Para ?'			,'MV_CHJ','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(4, 2)'	,'mv_par19','','','','','','','','','','','','','','','','','','','','','','','','','SPESAL'	,''		,'S',aHelpP,aHelpI,aHelpE,''} )
	
	aHelpP:= {	"Informe o Codigo do Plano de Faixa" ,;
				"Salarial/Etaria De." }
	
	aAdd( aSX1Cpos, {'GPA001T','20','Plano Salarial/Etaria De ?'		,'¿Plano Salarial/Etaria De ? '				,'Plano Salarial/Etaria De ?'			,'MV_CHK','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(5, 1)'	,'mv_par20','','','','','','','','','','','','','','','','','','','','','','','','','SSALET'	,''		,'S',aHelpP,aHelpP,aHelpP,''} )

	aHelpP:= {	"Informe o Codigo do Plano de Faixa " ,;
				"Salarial/Etaria Para." }
	
	aAdd( aSX1Cpos, {'GPA001T','21','Plano Salarial/Etaria Para ?'		,'¿Plano Salarial/Etaria Para ? '				,'Plano Salarial/Etaria Para ?'			,'MV_CHL','C',2,0,1,'G'	,'Vazio() .Or. fValPlano(5, 2)'	,'mv_par21','','','','','','','','','','','','','','','','','','','','','','','','','SSALET'	,''		,'S',aHelpP,aHelpP,aHelpP,''} )

	aHelpP:= {	"Informe o novo Periodo de Inicio de ",;
				"vigencia do Plano." }
	aHelpE:= {	"Informe o novo Periodo de Inicio de ",;
				"vigencia do Plano." }
	aHelpI:= {	"Informe o novo Periodo de Inicio de ",;
				"vigencia do Plano." }
	
	aAdd( aSX1Cpos, {'GPA001T','22','Per. Inicio (MMAAAA)?'			,'¿Per. Inicio (MMAAAA) ?'				,'Per. Inicio (MMAAAA)?'			,'MV_CHM','C',6,0,1,'G'	,'NAOVAZIO() .AND. fVldMesAno( MV_PAR22, 1)','mv_par22','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',aHelpP,aHelpI,aHelpE,''} )

	aHelpP:= {	"Informe o novo Periodo Final de vigencia ",;
				"do Plano." }
	aHelpE:= {	"Informe o novo Periodo Final de vigencia ",;
				"do Plano." }
	aHelpI:= {	"Informe o novo Periodo Final de vigencia ",;
				"do Plano." }
	
	aAdd( aSX1Cpos, {'GPA001T','23','Per. Final (MMAAAA)?'			,'¿Per. Final (MMAAAA) ?'				,'Per. Final (MMAAAA)?'				,'MV_CHN','C',6,0,1,'G'	,'VAZIO() .OR. fVldMesAno( MV_PAR23, 1)','mv_par23','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',aHelpP,aHelpI,aHelpE,''} )
	
	ValidPerg(aSX1Cpos,"GPA001T")

	Aadd(aSXBCpos,{"S0FOR", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"S0FOR", "2", "01", "01", "", "","","GP001_MEDODO()"})
	Aadd(aSXBCpos,{"S0FOR", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })

	GravaSXB(aSXBCpos)

	Aadd(aSXBCpos,{"SFXSAL", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"SFXSAL", "2", "01", "01", "", "","","GP001_FXSAL()"})
	Aadd(aSXBCpos,{"SFXSAL", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })
	
	GravaSXB(aSXBCpos)

	Aadd(aSXBCpos,{"SFXETA", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"SFXETA", "2", "01", "01", "", "","","GP001_FXETA()"})
	Aadd(aSXBCpos,{"SFXETA", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })
	
	GravaSXB(aSXBCpos)

	Aadd(aSXBCpos,{"SVLRFX", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"SVLRFX", "2", "01", "01", "", "","","GP001_VLRFX()"})
	Aadd(aSXBCpos,{"SVLRFX", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })
	
	GravaSXB(aSXBCpos)

	Aadd(aSXBCpos,{"SPESAL", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"SPESAL", "2", "01", "01", "", "","","GP001_PESAL()"})
	Aadd(aSXBCpos,{"SPESAL", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })
	
	GravaSXB(aSXBCpos)

	Aadd(aSXBCpos,{"SSALET", "1", "01", "RE", "Assist Medica e Odon","Assist Medica e Odon","Assist Medica e Odon","RCC"})
	Aadd(aSXBCpos,{"SSALET", "2", "01", "01", "", "","","GP001_SALETA()"})
	Aadd(aSXBCpos,{"SSALET", "5", "01", "  ", "	  ", "  ", "  ","VAR_IXB" })
	
	GravaSXB(aSXBCpos)

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GravaSXB		³Autor³  Mauricio Takakura³ Data ³06/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gravacao das Consultas padroes                              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GravaSXB(aSXBCpos)

	Local aSXBEstr	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
	
	Local i			:= 0
	Local j			:= 0

	dbSelectArea("SXB")
	dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
	For i:= 1 To Len(aSXBCpos)
		If !Empty(aSXBCpos[i][1])
			cPergSxb := aSXBCpos[i,1] + Space(Len(XB_ALIAS) - Len(aSXBCpos[i,1]))
		
			If !dbSeek(cPergSxb+aSXBCpos[i,2]+aSXBCpos[i,3]+aSXBCpos[i,4])	
				RecLock("SXB",.T.)
			Else
	    		RecLock("SXB",.F.)
			Endif
	  	
			For j:=1 To Len(aSXBCpos[i])		
				If !Empty(FieldName(FieldPos(aSXBEstr[j])))
					FieldPut(FieldPos(aSXBEstr[j]),aSXBCpos[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
	Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ AjustSX3		³ Autor ³ Luis Ricardo Cinalli ³ Data ³ 17/09/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Ajusta Campos para Express com x3_pyme = "S" e corrige a		 º±±
±±º			 ³ picture dos campos de Verbas para permitir caracteres alfanum.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ GPEA001                                                     	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustSX3()
Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->( GetArea() )
Local aTabPlano	:= { }
Local aCposCodPl:= { }
Local n			:= 0

// Carrega array com todas as tabelas do novo plano de saude
aadd( aTabPlano, "RHK" )
aadd( aTabPlano, "RHL" )
aadd( aTabPlano, "RHM" )
aadd( aTabPlano, "RHN" )
aadd( aTabPlano, "RHO" )
aadd( aTabPlano, "RHP" )
aadd( aTabPlano, "RHR" )
aadd( aTabPlano, "RHS" )

// Carrega array com os campos referentes a Codigo de Plano
aadd( aCposCodPl, "RHK_PD" )
aadd( aCposCodPl, "RHK_PDDAGR" )

DbSelectArea( "SX3" )
DbSetOrder( 1 )

// Torna campos disponiveis para Serie 3
For n := 1 to Len( aTabPlano )

	SX3->( dbSeek( aTabPlano[ n ] ) )

	While SX3->X3_ARQUIVO == aTabPlano[ n ]
		If SX3->X3_Pyme <> "S"
			RecLock( "SX3", .F. )
			   SX3->X3_PYME := "S"
		SX3->( MsUnLock() )
		Endif
		SX3->( DbSkip() )
	EndDo
Next

DbSetOrder( 2 ) // Campo

// Altera a picture dos campos de verba do plano
For n := 1 to Len( aCposCodPl )

	If SX3->( dbSeek( aCposCodPl[ n ] ) ) .and. SX3->X3_PICTURE <> "@!"
		RecLock( "SX3", .F. )
		   SX3->X3_PICTURE := "@!"
		SX3->( MsUnLock() )
	Endif
Next 

// Retira Obrigatoriedade dos Campos RHR_TPPLAN e RHR_PLANO da Tabela de Calculo de 
// Planos de Saude para permitir a manutencao dos valores na Manut. de Calculo
If SX3->( dbSeek( "RHR_TPPLAN" ) ) .and. SX3->X3_OBRIGAT <> " "
	RecLock( "SX3", .F. )
	   SX3->X3_OBRIGAT := " "
	SX3->( MsUnLock() )
Endif

If SX3->( dbSeek( "RHR_PLANO" ) ) .and. SX3->X3_OBRIGAT <> " "
	RecLock( "SX3", .F. )
	   SX3->X3_OBRIGAT := " "
	SX3->( MsUnLock() )
Endif

RestArea( aAreaSX3 )
RestArea( aArea ) 

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fManutCalc		³Autor³ TOTVS			  ³ Data ³18/05/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³ Manutencao do Calculo do Plano                             ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >								³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ GPEA001                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³ aRotina													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >								³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fManutCalc()

Local cPerg			:= "GPA001"
Private cCompFil 	:= "" 

If Pergunte( cPerg, .T. )

	cCompFil := Substr( MV_PAR01, 3, 4 ) + Substr( MV_PAR01, 1, 2 )

	FWExecView( OemToAnsi( STR0051 ), "GPEM008", MODEL_OPERATION_UPDATE )	// "Manut. Cálculo"

EndIf

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gp001ChkDl   	³Autor³Claudinei Soares   ³ Data ³15/03/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se um registro pode ser excuido                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >		 						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA001		                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >       					     	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function Gp001ChkDl()

Local aArea		:= GetArea()
Local aAreas	:= Array( 04 , 04 )
Local aLog		:= {}
Local aLogTitle := {}
Local cFilRHK	:= xFilial( "RHK" )
Local cChave	:= ""
Local cChaveAux := ""
Local cArqInd	:= ""
Local cCondDel	:= ""
Local cVerba	:= FwFldGet('RHK_PD') 
Local cMat		:= FwFldGet('RHK_MAT')
Local cPerIni	:= Substr(FwFldGet('RHK_PERINI'), 3, 4) + Substr(FwFldGet('RHK_PERINI'), 1, 2) //-- AAAAMM
  	
Local cUseAlias	:= ""
Local cMsg		:= ""
Local lDelOk	:= .T.
Local lRet		:= .T.
Local nArea		:= 0.00
Local nAreas	:= 0.00	
Local lResult	:= .F.

Private cFilAux	:= ""
Private lGpea040AUT := .F.

// Garantir que não será gerado errorLog caso 
// A verba e matrícula do Titular possuam o 
// Valor NIL.
Default cVerba := ""
Default cMat := ""

aAreas[01,1] := SRC->( GetArea() )
If Empty( cFilRHK )
	aAreas[01,2] := 'RC_PD == "'+cVerba+'"+ RC_MAT == "'+cMat+'"'
	aAreas[01,3] := "RC_PD+RC_MAT"                
Else
	aAreas[01,2] := 'RC_FILIAL == cFilAux .and. RC_PD == "'+cVerba+'" .and. RC_MAT == "'+cMat+'"'
	aAreas[01,3] := "RC_FILIAL + RC_PD + RC_MAT"
EndIf

aAreas[02,1] := SRD->( GetArea() )
aAreas[02,4] := "RD_DATARQ"
If Empty( cFilRHK )
	aAreas[02,2] := 'RD_PD == "'+cVerba+'"+ RD_MAT == "'+cMat+'"' 
	aAreas[02,3] := "RD_PD+RD_MAT"
Else
	aAreas[02,2] := 'RD_FILIAL == cFilAux .and. RD_PD == "'+cVerba+'" .and. RD_MAT == "'+cMat+'"'
	aAreas[02,3] := "RD_FILIAL + RD_PD + RD_MAT"
EndIf

aAreas[03,1] := RHR->( GetArea() )
aAreas[03,4] := "RHR_COMPPG"
If Empty( cFilRHK )
	aAreas[03,2] := 'RHR_PD == "'+cVerba+'"+ RHR_MAT == "'+cMat+'"' 
	aAreas[03,3] := "RHR_PD+RHR_MAT"
Else
	aAreas[03,2] := 'RHR_FILIAL == cFilAux .and. RHR_PD == "'+cVerba+'" .and. RHR_MAT == "'+cMat+'"'
	aAreas[03,3] := "RHR_FILIAL + RHR_PD + RHR_MAT"
EndIf

aAreas[04,1] := RHS->( GetArea() )
aAreas[04,4] := "RHS_COMPPG"
If Empty( cFilRHK )
	aAreas[04,2] := 'RHS_PD == "'+cVerba+'"+ RHS_MAT == "'+cMat+'"' 
	aAreas[04,3] := "RHS_PD+RHS_MAT"
Else
	aAreas[04,2] := 'RHS_FILIAL == cFilAux .and. RHS_PD == "'+cVerba+'" .and. RHS_MAT == "'+cMat+'"'
	aAreas[04,3] := "RHS_FILIAL + RHS_PD + RHS_MAT"
EndIf

If lRet
		
	Begin Sequence
	
		nAreas := Len( aAreas )
		For nArea := 1 To nAreas
			cFilAux		:= xFilial( aAreas[ nArea , 1 , 1 ] )
			cFilAux		:= IF( !Empty( cFilAux ) , cFilAux , IF( Empty( cFilAux ) , cFilAux , cFilRHK ) )
			cCondDel	:= aAreas[ nArea , 2 ]
			cArqInd 	:= CriaTrab( "" , .F. )
			cChave		:= aAreas[ nArea , 3 ]
			cChaveAux   := If( Empty(cFilRHK), cVerba+cMat, cFilAux + cVerba + cMat )
			IndRegua( aAreas[ nArea , 1 , 1 ] , cArqInd , cChave , NIL , cCondDel , STR0063 ) //"Criando Indice no Servidor..."
			IF !( lDelOk := !( aAreas[ nArea , 1 , 1 ] )->( dbSeek( cChaveAux , .F. ) ) )
				If ( aAreas[ nArea , 1 , 1 ] ) == "SRC" .OR. cPerIni <= ( aAreas[ nArea , 1 , 1 ] ) -> &( aAreas[ nArea, 4 ] )
					IF Empty( aLog )
						aAdd( aLog , STR0060  + STR0062 ) //"O Plano deste funcionário nao pode ser excluido, Esta sendo utilizada pelos arquivos abaixo"
						aAdd( aLog , "" )
						aAdd( aLog , "" )
					EndIF
					While ( aAreas[ nArea , 1 , 1 ] )->( !Eof() .and. &( cChave ) == cChaveAux )
						aAdd( aLog , aAreas[ nArea , 1 , 1 ] + Space( 05 ) + ( aAreas[ nArea , 1 , 1 ] )->( StrZero( Recno() , 10 )))
						( aAreas[ nArea , 1 , 1 ] )->( dbSkip() )
					End While	
				EndIf
			EndIF
			cArqInd := ( cArqInd + OrdBagExt() )
			IF File( cArqInd )
				fErase( cArqInd )
			EndIF
			RetIndex( aAreas[ nArea , 1 , 1 ] )
			RestArea( aAreas[ nArea , 1 ] )
		Next nAreas
		
	End Sequence
		
	IF !Empty( aLog ) 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gera e Mostra o Log 										  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				10        20       30        40        50        60        70        80        90       100       110...
		1234567890123456789023456789012345678901234567890123456789012345678901234567890123456789012345678901234567890...
		Arquivo Registro   Conteudo
		XXX     9999999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX*/
		aAdd( aLogTitle , STR0058 )	//"Arquivo Registro"
		MsAguarde( { || fMakeLog( { aLog } , aLogTitle , NIL , NIL , FunName() , STR0059 ) } , STR0059 ) //"Log de Ocorrencias na Exclusao de Plano de Saude Ativo"
        Help( ,, STR0064,, OemToAnsi( STR0064 ), 1, 0 )
	Else
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Executa a Delecao   										  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		lResult:= .T.
	EndIF
	
EndIf

RestArea( aArea )

Return( lResult )           
          
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHK_VlDel   	³Autor³Equipe RH          ³ Data ³06/06/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se um titular pode ser excuido                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >		 						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA001		                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >       					     	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHK_VlDel( oModelGrid, nLinha, cAcao, cCampo )
Local lRet       := .T.
Local oModel     := oModelGrid:GetModel()
 
// Se o dependente possuir calculo nao pode deletar
If cAcao == 'DELETE' .And. Gp001Calc(1, oModel, nLinha, cCampo) == .T. 
	lRet := .F.  
	Help( ,, STR0028,, OemToAnsi( STR0068 ), 1, 0 )	//"Atencao" ## "Há valores calculados para o titular e por isso não é permitido excluÍ-lo do plano ativo. Aconselhamos o preenchimento do campo (Per. Final) nos planos activos ao invés da eliminação do plano."
EndIf
Return lRet
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHL_VlDel   	³Autor³Equipe RH          ³ Data ³06/06/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se um dependente pode ser excuido                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >		 						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA001		                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >       					     	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHL_VlDel( oModelGrid, nLinha, cAcao, cCampo )
Local lRet       := .T.
Local oModel     := oModelGrid:GetModel()
 
// Se o dependente possuir calculo nao pode deletar
If cAcao == 'DELETE' .And. Gp001Calc(2, oModel, nLinha, cCampo) == .T. 
	lRet := .F.  
	Help( ,, STR0028,, OemToAnsi( STR0066 ), 1, 0 )	//"Atencao" ## "Há valores calculados para o dependente e por isso não é permitido excluÍ-lo do plano ativo. Aconselhamos o preenchimento do campo (Per. Final) nos planos activos ao invés da eliminação do plano."
EndIf
Return lRet
    
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHM_VlDel   	³Autor³Equipe RH          ³ Data ³06/06/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se um agregado pode ser excuido                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >		 						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA001		                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >       					     	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function RHM_VlDel( oModelGrid, nLinha, cAcao, cCampo )
Local lRet       := .T.
Local oModel     := oModelGrid:GetModel()

// Se o dependente possuir calculo nao pode deletar
If cAcao == 'DELETE' .And. Gp001Calc(3, oModel, nLinha, cCampo) == .T.
	lRet := .F.
	Help( ,, STR0028,, OemToAnsi( STR0067 ), 1, 0 )	//"Atencao" ## "Há valores calculados para o agregado e por isso não é permitido excluÍ-lo do plano ativo. aconselhamos o preenchimento do campo (Per. Final) nos planos activos ao invés da eliminação do plano."
EndIf
Return lRet                                                                                                                                   
   
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gp001Calc   	³Autor³Equipe RH          ³ Data ³06/06/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Verificar se existe calculo efetuado                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >		 						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA001		                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >       					     	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function Gp001Calc( nTipo, oModelGrid, nLinha, cCampo)
Local lRet       := .F. 
Local cPesqFil   := ""
Local cPesqMat   := ""   
Local cPesqOri   := ""
Local cPesqCod   := ""
Local cPesqTpF 	 := ""
Local cPesqCodF	 := ""
Local cPesqTpP	 := ""
Local cPesqCodP	 := ""
Local cPesqDe    := ""
Local cPesqAte   := ""
Local cCposQuery := ""    
Local cAliasRHR  := "RHR"         
Local aArea		 := RHR->(GetArea())                 
     
Local oModel
Local oStructRHK
Local oStructRHL
Local oStructRHM
	
oModel 		:= FWModelActive()
oStructRHK	:= oModel:GetModel( "GPEA001_MRHK" )
oStructRHL	:= oModel:GetModel( "GPEA001_MRHL" )
oStructRHM	:= oModel:GetModel( "GPEA001_MRHM" )
           
cPesqFil  := SRA->RA_FILIAL
cPesqMat  := SRA->RA_MAT
cPesqTpF  := oStructRHK:GetValue( "RHK_TPFORN" )
cPesqCodF := oStructRHK:GetValue( "RHK_CODFOR" )
                     
If nTipo == 1 //titular
    cPesqOri   := "1"
    cPesqCod   := "  "
	cPesqTpP   := oStructRHK:GetValue( "RHK_TPPLAN" )
	cPesqCodP  := oStructRHK:GetValue( "RHK_PLANO"	 )
    cPesqDe    := oStructRHK:GetValue( "RHK_PERINI" )
    cPesqAte   := oStructRHK:GetValue( "RHK_PERFIM" ) 
ElseIf nTipo == 2 //dependente      
    cPesqOri   := "2"
    cPesqCod   := oStructRHL:GetValue( "RHL_CODIGO" )
	cPesqTpP   := oStructRHL:GetValue( "RHL_TPPLAN" )
	cPesqCodP  := oStructRHL:GetValue( "RHL_PLANO"	 )
    cPesqDe    := oStructRHL:GetValue( "RHL_PERINI" )
    cPesqAte   := oStructRHL:GetValue( "RHL_PERFIM" ) 
Else //agregado      
    cPesqOri   := "3"                               
    cPesqCod   := oStructRHM:GetValue( "RHM_CODIGO" )
	cPesqTpP   := oStructRHM:GetValue( "RHM_TPPLAN" )
	cPesqCodP  := oStructRHM:GetValue( "RHM_PLANO"	 )
    cPesqDe    := oStructRHM:GetValue( "RHM_PERINI" )
    cPesqAte   := oStructRHM:GetValue( "RHM_PERFIM" )
EndIf                                                
cPesqDe := Substr(cPesqDe,3,4)+Substr(cPesqDe,1,2)
If Empty(cPesqAte)
    cPesqAte := '999999'     
Else
    cPesqAte := Substr(cPesqAte,3,4)+Substr(cPesqAte,1,2)    
EndIf

#IFDEF TOP
	If !ExeInAs400()
		If ( Select( cAliasRHR ) > 0 )
			( cAliasRHR )->( dbCloseArea() )
		EndIf 
		cCposQuery 	:= "%RHR.RHR_FILIAL, RHR.RHR_MAT, RHR_CODIGO, RHR_TPPLAN, RHR_TPFORN, RHR_CODFOR, RHR_PLANO, RHR_COMPPG%"

		BeginSql alias cAliasRHR   
			SELECT %exp:cCposQuery%
			FROM %table:RHR% RHR
			WHERE  RHR.RHR_FILIAL = %exp:cPesqFil% 
				   AND RHR.RHR_ORIGEM = %exp:cPesqOri%
				   AND RHR.RHR_MAT = %exp:cPesqMat%
				   AND RHR.RHR_CODIGO = %exp:cPesqCod%
				   AND RHR.RHR_TPFORN = %exp:cPesqTpF%
				   AND RHR.RHR_CODFOR = %exp:cPesqCodF%
				   AND RHR.RHR_TPPLAN = %exp:cPesqTpP%
				   AND RHR.RHR_PLANO = %exp:cPesqCodP%
				   AND RHR.RHR_COMPPG BETWEEN %exp:cPesqDe% AND %exp:cPesqAte%
   				   AND RHR.%notDel%
		EndSql
	EndIf
#ENDIF    
If !(cAliasRHR)->( Eof()	 )
    lRet := .T.
EndIf  

( cAliasRHR )->( dbCloseArea() )

RHR->(RestArea(aArea))  

Return lRet                                                                                                                                   



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustSX9	 ³ Autor ³ Gustavo Maranho      ³ Data ³25.03.14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza relacionamentos da RHK.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA001                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function AjustSX9()

Local aArea 	:= GetArea()
Local aAreaSx9	:= SX9->(GetArea()) 

dbSelectArea("SX9")
dbSetOrder(2)


If dbseek("SRARHK")
	RecLock( "SX9" , .F. )
	X9_DOM 		:= "SRA"
	X9_IDENT 	:= "157"
	X9_CDOM 	:= "RHK"
	X9_EXPDOM 	:= "RA_MAT"
	X9_EXPCDOM	:= "RHK_MAT"
	SX9->( MsUnlock() )
EndIf

RestArea( aAreaSx9 ) 
RestArea( aArea )

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³AjustSXB  ³ Autor ³Mariana Moraes         ³ Data ³24/09/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Ajusta o filtro da consulta SRB								. ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³AjustSXB()					                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ Generico													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function AjustSXB()
	Local aArea := getArea()
	
	DbSelectArea("SXB")
	SXB->(DbSetOrder(1))
	If (SXB->(DbSeek("SRB   " + "6" + "01")))
		RecLock("SXB", .F.)	
				SXB->XB_CONTEM := "SRB->RB_FILIAL == SRA->RA_FILIAL .AND. SRB->RB_MAT == SRA->RA_MAT"
		SXB->(MsUnlock())
	EndIf		
				
	RestArea(aArea)
Return Nil






