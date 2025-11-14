#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEA1310.CH"
#INCLUDE "HEADERGD.CH"

#define Confirma 1
#define Redigita 2
#define Abandona 3
Static alEfd		:= {}
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA310  ³ Autor ³ R.H. - Natie          		  ³ Data ³ 19/06/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Tabelas                                        			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA310()                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( DOS e Windows )                                 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS 			 ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Abel Ribeiro³10/02/09³002455			 ³Alterado Funcao Gp310Col, para preencher   ³±±
±±³            ³        ³      			 ³os dados da tabela S027.                   ³±±  
±±³Abel Ribeiro³26/02/09³004775			 ³Criado a Funcao fnatJur(),para mostrar     ³±±
±±³            ³        ³      			 ³ opcoes , do campo NTJUR.                  ³±±  
±±³            ³        ³      			 ³Criado a Funcao ftpAport(), para mostrar   ³±± 
±±³            ³        ³      			 ³opcoes tipos de Aportantes.                ³±± 
±±³Tiago Malta ³04/09/09³      			 ³Criado Função Gp310ANG para angola         ³±±
±±³Alceu P.    ³05/06/09³00000013382/2009³Criacao de nova tabela S030 para			 ³±± 
±±³            ³        ³                ³uso na impressao Form 649 ARG.  			 ³±±
±±³Mauricio T. ³06/12/09³                ³Compatibilizacao Versao Padrao com Fase 4  ³±± 
±±³Tiago Malta ³12.01.10³00000000425/2010³Declarado a Variavel cFil para tratamento  ³±±
±±³            ³        ³                ³do tamanho da filial dos aheaders na       ³±±
±±³            ³        ³                ³geração dos arquivos de Tabela.            ³±±
±±³Mauricio T. ³22/03/12³00000006086/2010³Alteracao na validacao de Compartilhamento ³±±
±±³            ³        ³                ³das tabelas para Gestao Corporativa.       ³±± 
±±³Christiane V³07/06/10³00000013586/2010³Disponibilização da criação das tabelas    ³±±
±±³            ³        ³                ³auxiliares para o Uruguai                  ³±±
±±³Alex Fagunde³23/11/10³00000026479/2010³Atender a Nova Interface Totvs 11.5 utili- ³±±
±±³            ³        ³                ³zando a funcao MsAdvSize( p/ flexibilidade ³±±
±±³            ³        ³                ³da tela de acordo com a resolucao).        ³±±
±±³Tiago Malta ³30/11/10³00000027152/2010³Junção de todos paises no fonte do         ³±±
±±³            ³        ³                ³recursos humanos.                          ³±±
±±³Alex Fagunde³10/12/10³00000026479/2010³Atender a Nova Interface Totvs 11.5 utili- ³±±
±±³            ³        ³                ³zando a funcao MsAdvSize( p/ flexibilidade ³±±
±±³            ³        ³                ³da tela de acordo com a resolucao).        ³±±
±±³Rodrigo L.  |07/01/11³000000297352010 ³Ajuste de rotinas dos módulos p/ atender a ³±±  
±±³            ³        ³                ³Nova Interface Totvs 11 utilizando a função³±± 
±±³ 		   ³		³				 ³MsAdvSize(p/ flexibilidade da tela de      ³±±
±±³ 		   ³		³				 ³acordo com a resolução). E reescrita das   ³±±
±±³ 		   ³		³				 ³janelas que ainda possuem Barra de botões, ³±±
±±³ 		   ³		³				 ³para utilização da Enchoicebar. 			 ³±±
±±³Ademar Jr.  ³01/02/11³00000002019/2011³-MEX-Ajuste da funcao Gpea300ModComp() pra ³±±
±±³            ³        ³                ³ funciona com Gestao Corporativa.          ³±±
±±³Ademar Jr.  ³22/03/11³0000000????/2011³-Compatibilizacao do fonte da Fase 4 com a ³±±
±±³            ³        ³                ³ Fase Normal do RH.                        ³±±
±±³Ademar Jr.  ³18/04/11³00000009184/2011³-Implementado nova funcao, para compatibi- ³±±
±±³ 		   ³		³				 ³ lizar com a Versao 9.12 - Funcao fOpcAviso³±±
±±³ 		   ³		³				 ³                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC / Chamado  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Glaucia     ³03/03/11³00000012982/2011³Readequacao das telas para diversas 	     ³±±
±±³Messina     ³        ³                ³resolucoes (fSelArquivo)				     ³±±
±±³Ademar Jr.  ³13/07/11³00000017031/2011³- Alteracao para nao gravar o conteudo da  ³±±
±±³ 		   ³		³Chamado TDIBLR  ³ Filial na geracao do arquivo.             ³±±
±±³Ademar Jr.  ³17/08/11³00000020318/2011³- Alteracao devido a mensagem de variavel  ³±±
±±³ 		   ³		³Chamado TDMKZK  ³cCpoAux nao existe, variavel correta       ³±±
±±³            ³		³				 ³cCpoPesq.									 ³±±
±±³Mohanad Odeh³02/09/11³00000013478/2011³Inclusão dos países República Dominicana e ³±±
±±³            ³		³Chamado SDQN32  ³ Costa Rica								 ³±±
±±³Luis Ricardo³08/09/11³00000015268/2011³Ajuste na VAR nPosCpo das funcoes PesqDados³±±
±±³Cinalli     ³		³				 ³e GP310Ord para nao gerar error log na	 ³±±
±±³            ³		³				 ³Consulta Padrao do Codigo do Fornecedor.	 ³±±
±±³Luis Ricardo³05/10/11³00000015522/2011³Ajuste na consulta padrao dos campos RGE_  ³±±
±±³Cinalli     ³		³				 ³CODPAI, RGE_BENREN, RGE_TIPREN e RGE_FRMTRB³±±
±±³            ³		³				 ³Ordenacao dos itens da tabela na cons.padr.³±±
±±³Christiane V³19/10/11³00000026566/2011³Alterações na ordenação da consulta padrão ³±±
±±³Mohanad Odeh³23/11/11³00000030138/2011³Alterado o limite de linhas de aSXBCols,   ³±±
±±³            ³        ³          TEAZX5³antes estava limitado com 1000, agora está ³±±
±±³            ³        ³                ³com 7000(nQtdLin := 7000)                  ³±±
±±³Luis Ricardo³01/12/11³00000030433/2011³Replica do fonte alterado pelo Mauricio T. ³±±
±±³Cinalli     ³		³				 ³Na v11 ja havia o Filtro na Consulta Padrao³±±
±±³			   ³		³				 ³da Definicao de Tabelas.					 ³±±
±±³Emerson Camp³14/12/11³				 ³Encapsulamento das funcoes fMontaHeaderRCC ³±±
±±³            ³        ³                ³e MontaColsRCC respectivamente pelas       ³±±
±±³            ³        ³                ³funcoes fMontaHeaderRCC e MontaRCCCols     ³±±
±±³Mohanad Odeh³06/01/12³00000031847/2011³Inclusão de validação para as funções      ³±±
±±³            ³        ³          TEDUD7³NAOVAZIO() e PERTENCE() no campo VALIDAÇÃO,³±±
±±³            ³        ³                ³ajuste na alteração da descrição da tabela ³±±
±±³Luis Ricardo³01/03/12³ 0000004248/2012³Ajustes na consulta padrao das tabelas e na³±±
±±³Cinalli     ³        ³Chamado: TEOJGH ³montagem do aCols da RCC para permitir o   ³±±
±±³            ³        ³				 ³correto tratamento da Filial.				 ³±± 
±±³Raquel Hager³27/03/12³00000006575/2012³Remocao da rotina Copiar/Colar devido a    ³±±
±±             ³        ³          TERIFM³nao duplicacao de campos chaves.           ³±±
±±³Allyson M   ³16/04/12³00000009590/2012³Ajuste p/ chamar fMigrS033 p/ o Brasil     ³±±
±±³			   ³		³Ch.: TEVCAK	 ³pois devido alteracao na estrutura da      ³±±
±±³			   ³		³				 ³tabela S033, os  dados serao migrados.     ³±±
±±³Mohanad Odeh³04/05/12³00000007193/2012³COS: Correção de erro no retorno da função ³±±
±±³            ³        ³          TERYQI³GP310SXB(). Ao cancelar a consulta S14COS  ³±±
±±³            ³        ³                ³não mantinha o valor original.             ³±±
±±³Marcelo     ³11/05/12³00000001169/2011³Inclusao do Chile.                         ³±±
±±³            ³		³Chamado:  TEITMW³                                           ³±±
±±³Allyson M   ³19/09/12³00000023955/2012³Retirada da chamada da funcao de migracao  ³±±
±±³			   ³		³Ch.: TFUMBY	 ³fMigrS033(). 		  						 ³±±
±±³Ademar Jr.  ³15/01/13³Prj.: M12RH02   ³-BRA-Implementado tratamento para as Tab.  ³±±
±±³            ³        ³Req.: REQ127_001³     Aux. S011 e S012.                     ³±±
±±³M. Silveira ³03/04/13³          TGYBLX³Retirado o SetOrder da funcao TmBrowse.    ³±±
±±³Gustavo M.  ³05/06/13³          TH7961³Ajuste para verificar array contendo os rec³±±
±±³			   ³		³          		 ³nos na alteracao.							 ³±±
±±³Tiago Malta ³22/07/13³          THNMRS³Ajuste para filtrar tabelas S011, S012     ³±±
±±³			   ³		³          		 ³ e S013 para a versao P11.5.		         ³±±    
±±³Marcia Moura³17/09/13³          THFBY3³Ajuste para trazer corretamente a tabela   ³±± 
±±³			   ³		³          		 ³ S047										 ³±±
±±³Tiago Malta ³12/10/13³          THXCQJ³Ajuste para filtrar a tabela S052 ver P11.5³±± 
±±³Fabricio    ³04/12/13³Prj.: M_RH001   ³-GSP-Ajustes para gerar o GpeTab como GSP  ³±±
±±³Amaro       ³        ³Req.: 002098    ³     caso parametro MV_GSPUBL = 3          ³±±
±±³Renan Borges³30/06/14³          TPVHZV³Ajuste para que o sistema passe a verificar³±± 
±±³			   ³		³          		 ³ a versão existente na base de dados, e so-³±±
±±³			   ³		³          		 ³mente quando ela for igual ou inferior à   ³±±
±±³			   ³		³          		 ³existente no RPO que o sistema fara a atua-³±±
±±³			   ³		³          		 ³lização da sua estrutura.                  ³±±
±±³Luis Artuso ³02/10/14³          TQO470³Ajuste para corrigir errorlog ao cadastrar ³±± 
±±³			   ³		³          		 ³ uma tabela de usuario.                    ³±±
±±³Christiane V³27/05/15³          TII100³Adapatacao na geração de tabelas do GSP    ³±±
±±³M. Silveira ³04/08/15³          TT1716³Ajuste p/ definir a ordem correta da tabela³±±
±±³			   ³		³          		 ³SX3 p/ que o acols seja atribuido sem erro.³±±
±±³Gabriel A.  ³25/07/16³          TVEYJF³Ajuste para preencher as perguntas Agência ³±±
±±³            ³        ³                ³e Conta do pergunte GPM450.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA310()

Local   aArea		:= GetArea()
Local   aAreaRCB	:= RCB->(GetArea())
Local 	lR7     	:= GetRpoRelease() >= "R7"                       //Indica se o release e 11.8

Private	cFiltraRCB					//Variavel para filtro
Private	aIndexRCB	:= {}			//Variavel Para Filtro
Private bFiltraBrw 	:= {|| Nil}		//Variavel para Filtro
Private lGpea310Cpy	:= .F.
Private lManutence
Private cGsPubl		:= "1"  //1=BRASIL | 2=CAIXA | 3=GESTÃO PUBLICA SIGAVDF 

//Verifica se eh Gestao Publica                                 ³
cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
EndIf

alEfd  := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³So Executa se o Modo de Acesso do Cadastro de Mnemonicoa   for³
³Compartilhado												   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

IF Gp310ModComp("RCB")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Opcao para gerar o programa com as Tabelas Padroes. Uso Siga ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	lManutence := ( FunName() == "GPEA310M" )

	IF lManutence
		aAdd(aRotina, { STR0041 , "Gpe310Alt" , 0 , 8 } ) // "Gerar Tabela"
	Else
		Private lImpTabela	:= .T.
	EndIF

	Private cCadastro := OemToAnsi(STR0001) //"DEFINICAO DE TABELAS"

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Analisar a carga da Definicao de Tabelas                               ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	// Inicializar somente para os paises que utilizam a nova folha - As tabelas do Brasil e do Uruguai serão carregadas de forma diferenciadas
	If cPaisloc $ "ANG/ARG/BOL/COL/MEX/PTG/VEN/HAI/BRA/PER/EQU/URU/DOM/COS/CHI"
		If lImpTabela
			GpIniTab()
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Enviar as Manutencaoes de Tabelas Preenchidas aos clientes     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GpTABCRG()

	EndIf

	dbSelectArea("RCB")
	dbGotop() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltraRCB	:=	'RCB_ORDEM == "01"'
	If cGsPubl == "1" .and. cPaisLoc == "BRA"
		cFiltraRCB	+=	' .And. ( RCB_CODIGO == "S008"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S009"'     
		
		IF lR7
			cFiltraRCB	+=	' .Or. RCB_CODIGO == "S011"'
			cFiltraRCB	+=	' .Or. RCB_CODIGO == "S012"'
		ENDIF
		
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S013"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S014"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S015"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S016"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S017"'
		
		IF lR7
			cFiltraRCB	+=	' .Or. RCB_CODIGO == "S018"'
		ENDIF
		
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S019"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S020"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S021"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S022"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S023"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S024"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S025"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S026"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S027"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S028"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S029"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S030"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S031"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S032"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S033"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S034"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S035"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S036"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S037"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S038"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S039"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S040"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S041"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S042"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S043"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S044"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S045"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S046"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S047"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S048"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S049"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S050"'
		cFiltraRCB	+=	' .Or. RCB_CODIGO == "S051"'
		
		IF lR7
			cFiltraRCB	+=	' .Or. RCB_CODIGO == "S052"'
		ENDIF
		
		cFiltraRCB	+=	' .Or. RCB_CODIGO >= "S053")'
	EndIf

	cFiltraRh 	:= CHKRH(FunName(),"RCB","1")
	If !Empty(cFiltraRh)
		cFiltraRCB := cFiltraRCB + " .And. " + cFiltraRh
	EndIf

	bFiltraBrw 	:= {|| FilBrowse("RCB",@aIndexRCB,@cFiltraRCB) }
	Eval(bFiltraBrw) 
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(06,01,22,75,'RCB',, , , , , fUseCor(), , , ,{|| TmBrowse(GetObjBrow())}) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse            	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("RCB",aIndexRCB)
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
RestArea( aAreaRCB)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ gpe310alt³ Autor ³ R.H - Natie           ³ Data ³ 13/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao da Estrutura do Parametro                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := AxAltera(ExpC1,ExpN2,ExpN3,ExpA1,ExpA2)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao devolvida pela funcao                        ³±±
±±³          ³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN2 = Numero do registro                                 ³±±
±±³          ³ ExpN3 = Numero da opcao selecionada                        ³±±
±±³          ³ ExpA1 = Array contendo campos a serem mostrados            ³±±
±±³          ³ ExpA2 = Array limitando campos a serem aceitos com Get     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gpe310Alt(cAlias, nReg, nOpcx, aAcho, aCpos, nColMens, cMensagem, cTudoOk, lEnable)

//-- Variaveis dimensoes do objeto tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aArea			:= GetArea()
Local aAreaRCB		:= RCB->( GetArea() )
Local a310nField	:= {}
Local aColsRec		:= {}  		    		//--Array que contem o Recno() dos registros da aCols
Local aSvCols		:= {}
Local aKeys			:= GetKeys()

Local cProxNum	:= GetMV('MV_PROXNUM')
Local cCond		:= "", cChave:= ""
Local cCodCpy	:= ""					// Codigo a Ser copiado
Local lGpDel	:= If(nOpcx=1,.F.,.T.)
Local nOpca		:= 0

Local oFont
Local oDlgMain
Local bSet15	:= { || NIL }
Local bSet24	:= { || NIL }
Local aCopyTab	:= {}
Local aButtons	:= {}

Private cFilRCB		:= CriaVar("RCB_FILIAL")
Private cCodigo		:= CriaVar("RCB_CODIGO")
Private cDescRCB	:= CriaVar("RCB_DESC")
Private nOpcao 		:= nOpcx
Private nCnt		:= 0
Private lCancel		:= .F.
Private oGeT
Private oCodigo, oDescri
Private oGroup1, oGroup2
Private aColsBkp := {}
Private nBkp    

DEFAULT lEnable		:= .T.

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega conteudo das variaveis p/executar EndFilBrw      	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cFilRCB		:= RCB->RCB_FILIAL
cCodigo		:= If( nOpcx = 3, cCodigo , RCB->RCB_CODIGO )		//-- se Inclusao,  variavel inicia vazia
cDescRCB	:= If( nOpcx = 3, cDescRCB, RCB->RCB_DESC   ) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Deleta o filtro utilizando a funcao FilBrowse            	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
EndFilBrw("RCB",aIndexRCB,.T.)
aIndexRCB	:= {}			//Variavel Para Filtro

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
aAdd( aObjCoords , { 000 , 026 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

Do while .T.

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Campos Nao editaveis                                              	 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	a310nField	:= {"RCB_CODIGO","RCB_DESC"}

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica existencia de registro qdo for alteracao                     ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	dbSelectArea("RCB")
	dbSetOrder(1)
	dbSeek( cFilRCB+cCodigo )
	If !eof()
		cCodCpy := RCB->RCB_CODIGO
	EndIf
	While !eof() .and. cFilRCB + cCodigo = RCB->RCB_FILIAL+RCB->RCB_CODIGO
		nCnt++
		dbSkip()
	Enddo
    If nCnt > 0  .And. nOpcx = 3    		//--Quando Inclusao e existir Registro
		Help(" ",1,"A310REG")
		Exit
	ElseIf nCnt = 0 .And. nOpcx # 3  		//--Quando Nao for Inclusao e nao existir Registro
		Help(" ",1,"A310NREG")
		Exit
	Endif

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica origem Parametro. Nao permite alt. origem Sistema   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	if ( nOpcx == 8 )
		MsAguarde( { || Gpea310Ger( cAlias , nReg ) } )
		Exit
	ElseIf ( nOpcx = 4 .or. nOpcx = 5 ) .and. !fChkUser() .and. ( !lManutence ) .and. ( !lGpea310Cpy ) 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Se for uma Parametro Definido Pela Microsiga Altera a Opcao  ³
		³ para Visualizacao											   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		MsgInfo( oEmToAnsi(STR0015) , oEmToAnsi(STR0014) ) 
		nOpcx	:= 2
	ElseIf lGpea310Cpy
		nOpcx := 3
	Endif

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica se as variavel esta sendo utilizada no RCC                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !fUsePar(@nOpcx)
		Exit
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Proximo Numero sequencial do Codigo qdo inclusao                  	 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nOpcx == 3
		//-- Pegar e gravar o pr¢ximo numero
		If cProxNum  # Nil
			cProxNum1 := Soma1(cProxNum)
		Else
			Break
		EndIf
		IF !( lManutence )
			cCodigo	:=  cProxNum1
		EndIF
	Endif
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta a entrada de dados do arquivo                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cCond	:= "RCB_FILIAL+RCB_CODIGO"
	If lGpea310Cpy
		nOpcX := 4
		cChave := xFilial("RCB") + cCodCpy
	Else
		cChave	:= xFilial("RCB") + cCodigo
	EndIf
	aHeader	:= gp310aHead(a310nField,cAlias)  								 	// Array contendo header
	aCols	:= gp310aCols(a310nField, cAlias, cCond, cChave, nOpcx, @aColsRec)  // Array contendo aCols
	aSvCols := aClone( aCols )
	
	If lGpea310Cpy
		nOpcX := 3
	EndIf
	
	DEFINE FONT oFont  NAME "Arial" SIZE 0,-11 BOLD
	
	SetaPilha()
	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi( cCadastro ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

		@ aObjSize[1,1], aObjSize[1,2] GROUP oGroup1 TO aObjSize[1,3], (aObjSize[1,4]*0,69) LABEL OemToAnsi(STR0011) OF oDlgMain PIXEL	//-"Cod.Tabela"
		oGroup1:oFont:= oFont
		@ aObjSize[1,1], ((aObjSize[1,2])*0,70) GROUP oGroup2 TO aObjSize[1,3], aObjSize[1,4] LABEL OemToAnsi(STR0012) OF oDlgMain PIXEL	//-"Descriçäo"
		oGroup2:oFont:= oFont
		
		If ( lManutence ) .and. nOpcx == 3
			@ aObjSize[1,1]+10, aObjSize[1,2]+10 MSGET cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont PICTURE "@! S999" VALID If( !lCancel, Gpe310Codigo( cCodigo ), .T. )
		Else
			@ aObjSize[1,1]+12, aObjSize[1,2]+10 SAY cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont
		EndIf
		
		If nOpcx == 3 .OR. nOpcx == 4						 			//Se inclusao ou alteração
			@ aObjSize[1,1]+10, aObjSize[1,2]+76	MSGET cDescRCB SIZE 120,09 OF oDlgMain PIXEL FONT oFont PICT "@!"
		Else   
		 	@ aObjSize[1,1]+12, aObjSize[1,2]+76 SAY cDescRCB  SIZE 120,10 OF oDlgMain PIXEL FONT oFont
		EndIf

	    //--oGetDados := MsGetDados():New(nT,nL, nB, nR ,nOpc,cLinhaOk,cTudoOk ,cIniCpos ,lDeleta ,aAlter      ,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas ,cDelOk,oWnd)
		oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcX,"Gp310LinOk","gp310TudOk","+RCB_ORDEM",If(nOpcx=2.Or.nOpcx=5,Nil,.T.),,,,,"Gp310CpoOk")
	       
		bSet15 := { || nOpca := 1, If(oGet:TudoOk() .and. fVLdDesc(cDescRCB), oDlgMain:End(),nOpca:=0)}
		bSet24 := { || oDlgMain:End() }

	ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain, bSet15 , bSet24 , Nil , aButtons ) CENTERED
	SetaPilha()

	IF nOpcA == Redigita
		Exit
	ElseIf nOpcA == Confirma 
		If ( nOpcx == 3 .or. nOpcx == 4) 
			Begin Transaction
				//--Gravacao
				gp310Grava(cAlias, nOpcx, aColsRec, aSvCols)
				//--Processa Gatilhos
				EvalTrigger()
			End Transaction
			//-- Armazena ultimo numero  no SX6
			If nopcx == 3 .and. !( lManutence )
				PutMV('MV_PROXNUM',"U"+Substr(cCodigo,2))
			EndIf
		ElseIf nOpcx =5  
			Begin Transaction
				dbSelectArea( cAlias )
				dbGoto(nReg)
				While !Eof() .And. &cCond == cChave
					RecLock(cAlias,.F.,.T.)
					dbDelete()
					MsUnlock()
					WRITESX2(cAlias,1)
					DbSkip()  
				EndDo	
			End Transaction 
		Endif
	Endif
	Exit
Enddo

//--Restaura o Filtro de Browse
Eval(bFiltraBrw) 
dbGoTo(nReg)
                                
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
lGpea310Cpy	:= .F.

RestArea( aArea )
RestArea( aAreaRCB )

RestKeys( aKeys,.T. )

Return(Nil)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gpe310Codigo³ Autor ³ Mauricio T. Takakura³ Data ³ 31/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do campo Codigo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gpe310Codigo                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function Gpe310Codigo( cCodigo )

Local lRet := .T.

lRet := NaoVazio() .and. ExistChav("RCB", cCodigo, 1) .and. FreeForUse( "RCB", cCodigo )

Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp310Grava³ Autor ³ Natie                 ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo de Parametros                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp310Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function gp310Grava(cAlias,nOpcx,aColsRec, aSvCols)

Local ny		:= 0
Local nX		:= 0
Local nMaxArray	:=Len(aHeader)
Local nLin		:= 0
Local aCampo	:= {"RCB_CAMPOS"}
Local nOrdem  	:= 0
Local nTamVersao:= TamSx3("RCB_VERSAO")[1]
                                                                     
nUsado 		:= Len(aHeader)

dbselectArea(cAlias)

// Se alteração atualiza a descrição da tabela
If nOpcx == 4
	For nX:=1 TO Len(aColsRec)
		RCB->( dbGoto(aColsRec[nX]) )
		RCB->( RecLock(cAlias,.F.,.T.) )
		RCB->RCB_DESC   := Upper(Alltrim(cDescRCB))
		RCB->( MsUnlock() )
	Next nX	
EndIf

// Verifica se há necessidade de gravar os itens
If fCompArray(aCols, aSvCols) .AND. !lGpea310Cpy
	Return
EndIf

For nX:=1 TO Len(aCols)
	If nX <= Len(aColsRec) .and. nOpcx # 3
		//--Verifica se esta acols esta deletado
		RCB->( dbGoto(aColsRec[nX]) ) 
		RCB->( RecLock(cAlias,.F.,.T.) ) 
		If aCols[nX,nUsado+1]  # .F.
	        RCB->( DbDelete() )
	        Loop
		Endif
	Else
		If aCols[nX,nUsado+1]  = .F. 
			RCB->( RecLock(cAlias,.T.,.T.) ) 
			RCB->RCB_FILIAL := xFilial(cAlias) 
			RCB->RCB_CODIGO := cCodigo 
			RCB->RCB_DESC   := Upper(Alltrim(cDescRCB)) 
		Else
			Loop
		Endif
	Endif
	nOrdem  ++ 
	For ny := 1 To nMaxArray 
		cCampo    := Trim(aHeader[ny][2]) 
		If cCampo == "RCB_ORDEM"
			xConteudo	:= Strzero(nOrdem ,2)					//-- Faz o Reordenacao da ordem  dos campos nos casos em  que haja delecao de algum  regitro na GetDados
		Else
			xConteudo := aCols[nX,ny]
		Endif	
		If ( ASCAN(aCampo,{|x| x == cCampo }) ) > 0
			xConteudo := StrTran( aCols[nX,ny]," ","" )			//-- Nao permite gravar nome  campo com  espacos 
		Endif
		
		If ( (ValType(&cCampo) == 'N') .AND. (ValType(aCols[nX,ny]) == 'C') )
			xConteudo	:= Val( aCols[nX,ny] )
		ElseIf ( (ValType(&cCampo) == 'C') .AND. (ValType(aCols[nX,ny]) == 'N') )
			xConteudo	:= AllTrim(Str(aCols[nX,ny]))
		EndIf			
		
		&cCampo 	:= xConteudo
	Next ny
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Alterar a Versao da Tabela - Apenas em Manutencao Gpea300M    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF ( lManutence )
		RCB->RCB_VERSAO := StrZero(Val(RCB->RCB_VERSAO)+1, nTamVersao)
	EndIF
	RCB->( MsUnlock() )
Next nx

Return

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gpea310Cpy³ Autor ³Mauricio T. Takakura   ³ Data ³03/12/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Menu para copiar uma Tabela                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³Gpea310Cpy( cAlias , nReg , nOpc )							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias = Alias do arquivo                                   ³
³          ³nReg   = Numero do registro                                 ³
³          ³nOpc   = Numero da opcao selecionada                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA310()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gpea310Cpy( cAlias , nReg , nOpc )

lGpea310Cpy := .T.

Return( Gpe310Alt( cAlias , nReg , 4 ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³gp310aHeadºAutor  ³Natie               º Data ³  17/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao gp310aHead() - Monta o array de header - SRB        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function gp310aHead(aFields,cAlias)

Local aExclui  := { 'RCB_CODIGO','RCB_DESC'} 	// Array de exclusao de campos

Private aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0

aHeader := GdMontaHeader( 	NIL			,;	//01 -> Por Referencia contera o numero de campos em Uso
						  	NIL			,;	//02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
						  	NIL			,;	//03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
							"RCB"		,;	//04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
							aExclui		,;	//05 -> Opcional, Campos que nao Deverao constar no aHeader
							NIL			,;	//06 -> Opcional, Carregar Todos os Campos
							.T.			,;	//07 -> Nao Carrega os Campos Virtuais
							NIL			,;	//08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
							NIL			,;	//09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
							.T.			,;	//10 -> Verifica se Deve Checar se o campo eh usado
							.T. 		,;	//11 -> Verifica se Deve Checar o nivel do usuario
							NIL			,;	//12 -> Utiliza Numeracao na GhostCol
							.T.			 ;	//13 -> Carrega os Campos de Usuario
					   )

DbSelectArea( cAlias )
Return aHeader

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp310aCols³ Autor ³ Natie                 ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criar os Arrays do aCols dos arquivos                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gpea310                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gp310aCols(aFields, cAlias, cCond, cChave, nOpcx, aColsRec)

Local nCntFor := 0
Local nAcols  := 0

nUsado  := Len(aHeader)

//--Quando for Inclusao criar com 1 elemento
Private aCols
If nOpcx = 3                      	//Inclusao
	nCnt := 1
	aCols := Array( nCnt , nUsado+1 )
Else 								//Visualiza Altera
	aCols := {}
Endif

dbSelectArea(cAlias)

If dbSeek(cCHAVE) .and. nOpcx # 3
	While !Eof() .And. &cCond == cChave 
		aadd(aCols,Array(nUsado+If(nOpcx#1,1,0)))
		nAcols := Len(aCols)
		For nCntFor := 1 To Len(aHeader)
			If ( aHeader[nCntFor][10] != "V")
				aCols[nAcols][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
			Else
				aCols[nAcols][nCntFor] := CriaVar(aHeader[nCntFor][2],.T.)
			EndIf        
		Next nCntFor
		If nOpcx # 1
			aCols[nAcols][nUsado+1] := .F.
		EndIf
		dbSelectArea(cAlias)
		Aadd(aColsRec,Recno())
		dbSkip()
	EndDo
Else
	dbSelectArea("Sx3")
	dbSetOrder(1)
	dbseek(cAlias)
	nUsado:=0
	While !EOF() .And. (x3_arquivo == cAlias)
		IF x3uso(x3_usado) .AND. cNivel >= x3_nivel .and. ASCAN(aFields,Trim(x3_campo)) == 0
			nUsado++
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Monta Array do 1§ Elemento Vazio. Se Inclusao                ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			IF x3_tipo == "C"
				aCOLS[1][nUsado] := SPACE(x3_tamanho)
			ELSEIF x3_tipo == "N"
				aCOLS[1][nUsado] := 0
			ELSEIF x3_tipo == "D"
				aCOLS[1][nUsado] := CTOD("  /  /  ")
			ELSE
				aCOLS[1][nUsado] := .F.
			Endif
		Endif                 
		dbSkip()
	EndDo
	aCOLS[1][nUsado+1] := .F.
Endif
aCols[1][GdFieldPos("RCB_ORDEM")] := '01'					//-- Inicia Ordem com 1

aColsBkp := Aclone(aCols)
nBkp     := Len(aColsBkp)
Return aCols

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp310CpoOk³ Autor ³ Natie                 ³ Data ³ 21/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica cpo digitado                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function Gp310CpoOk(o)

Local lCpoOk	:= .T.
Local cVar		:= Alltrim(ReadVar())
Local aNaoValido:={"<",">","%",",","(","/","$","."}			//Array caracteres nao validos para composicao do nome do campo 
Local nY

If cVar ="M->RCB_CAMPOS"
	For  nY:= 1 to Len(aNaoValido)
		If 	aNaovalido[nY] $  &cVar
			MsgAlert( OemToAnsi( STR0033 ) , OemToAnsi( STR0014 ) ) 		// caracter invalido na composicao no nome  do campo
			lCpoOk	:= .F.
		Endif
	Next
Endif
	
Return lCpoOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp310LinOk³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function Gp310LinOk(o)
			    
Local nPosTam	:= GdFieldPos("RCB_TAMAN")
Local nPosCpo	:= GdFieldPos("RCB_CAMPOS") 
Local nPosTip	:= GdFieldPos("RCB_TIPO") 
Local nPosDesc	:= GdFieldPos("RCB_DESCPO")
Local nUsado 	:= Len(aHeader)
Local lLinOk  	:= .T.
Local nTeste	:= aScan(aCols,{|X| X[nPosDesc] == aCols[n][nPosDesc]})

If  !( aCols[n,nUsado+1] )
		
	If ValType( aCols[n][nPosCpo] ) == 'N'
		aCols[n][nPosCpo]	:=	AllTrim(Str(aCols[n][nPosCpo]))
	EndIf

	If (IIF(Valtype(aCols[n][nPosCpo]) == "C", Empty(aCols[n][nPosCpo]), aCols[n][nPosCpo] == 0);
		 .or. IIF(ValType(aCols[n][nPosTam]) == "N", aCols[n][nPosTam] == 0 , Empty(aCols[n][nPosTam])) )	
		If ( Empty(aCols[n][nPosCpo]) )
			MsgAlert( oEmtoAnsi(STR0031),oEmToAnsi(STR0014) )	//--"Nome,tipo e tamanho do campo devem ser informados"
			lLinOk	:= .F.
		Else
			MsgAlert( oEmtoAnsi(STR0016),oEmToAnsi(STR0014) )  //-- "O campo Tamanho deve ter valor maior que zero"
			lLinOk	:= .F.
		EndIf		
	Else
		If nTeste <> n
			MsgAlert( oEmtoAnsi(STR0054),oEmToAnsi(STR0014) )	//--"A descrição do campo não pode ser repetida."
			lLinOk	:= .F.	
		Endif
	EndIf	
	
	fAtualizaBkp1()
	
	SX3->( DbSelectArea("SX3") )
	SX3->( DbSetOrder(1) )
	If SX3->( DbSeek("RG1") )

		If !(cPaisLoc $ "BRA") .And. !fAlterarOk1()
			aCols[n,nUsado+1] := .F.
			lTudoOk := .F.
			Alert(STR0047)  // ###"Alteração negada. Existe um ou mais lançamentos fixos para esta Tabela, Linha e Coluna."
		Endif		
		
	Endif

Else

	DbSelectArea("RCC")
	DbSetOrder(1)
	DbSeek( xFilial("RCB") + cCodigo, .F.)
	If ( RCC->( !Eof() ) ) .and. ( n <= nCnt)
		Help(" ",1,"A310DEL")	// "Existem Registros desta Tabela sendo utilizados." ## "Exclua todos os registros na Manutenção Tabela"
		If !lManutence
			lLinOK := .F.
		EndIf
	EndIf 

	fAtualizaBkp1()
	
	SX3->( DbSelectArea("SX3") )
	SX3->( DbSetOrder(1) )
	If SX3->( DbSeek("RG1") )

		If !(cPaisLoc $ "BRA") .And. !fExcluirOk1()
			aCols[n,nUsado+1] := .F.
			lTudoOk := .F.
			Alert(STR0048)  // ###"Exclusao negada. Existe um ou mais lançamentos fixos para esta Tabela, Linha e Coluna."
		Endif		

	Endif
	
Endif
oGet:oBrowse:nAt := n
oGet:oBrowse:Refresh(.T.)
Return lLinOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³gp310TudoOk³ Autor ³ Natie                ³ Data ³ 25/06/02           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta as getdados dos arquivos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias                                                        ³±±
±±³          ³ ExpN1 : Registro                                                     ³±±
±±³          ³ ExpN2 : Opcao                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA160                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Programador ³ Data   ³ BOPS 			 ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo L.  ³21/10/10³ 000000236252010³  Inclusão de verificação para não deixar ³±±
±±³            ³        ³      			 ³  criar uma tabela auxiliar, sem ao menos ³±±
±±³            ³        ³                ³  um campo de busca.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function gp310tudOk(o)

Local aString 	:= {}   

Local bBlock:=ErrorBlock(),bErro := ErrorBlock( { |e| ChecErro(e) } )

Local cTipoVar
Local cString
Local cForm	

Local lTudoOk		:= .T.

Local nLin
Local nCol
Local nX			:= 0
Local nTam			:= 0
Local nRegistros	:= 0
Local nUsado		:= Len(AHEADER)
Local nPosCpo		:= GdFieldPos("RCB_CAMPOS")
Local nPosPesq		:= GdFieldPos("RCB_PESQ")
Local nPosValid 
Local nPosTipo
Local nPosTam
Local nPosFun		:= 0
Local uValor
Local lTpBusca      := .F.
             
Begin  Sequence
	
	For nLin := 1 To Len(aCols)
		If aCols[nLin,nUsado+1]  = .T.
			Loop
		Endif
		cString := ""
		cString += cCodigo+aCols[nLin,nPosCpo]
		If Len(cString) > 0
			Aadd( aString,cString )
		Endif

		If aCols[nLin,nPosPesq] == "1"
			lTpBusca := .T.                                                        
		Endif                                                                    

	Next
        
    	If !lTpBusca                                                                
		    lTudoOk := .F.                                                       
		    Alert(STR0056)  //-"Deve existir pelo menos um campo 'Usado Pesq ?' preenchido como 'Sim' !!!"
		   	Break                                                                
		Endif
    
	ASORT(aString)
	cString := ""
	//-- verifica se ha chave duplicada 
	For nLin := 1 To Len(aString)
		If cString = aString[nLin]
			lTudoOk := .F.
			Help(" ",1,"A310CHADUP")			//-- Chave duplicada  	
			Break
		Endif
		cString := aString[nLin]
	Next

	//-- Valida o conteudo do Campo RCB_VALIDA - Validacao

	nPosValid 	:= GdFieldPos( "RCB_VALID" )
	nPosTipo	:= GdFieldPos( "RCB_TIPO" )
	nPosTam		:= GdFieldPos( "RCB_TAMAN" )

	For nLin := 1 To Len(aCols)
		cForm 	 := AllTrim(aCols[nLin, nPosValid])
		nPosForm := 0

		//-- Verifica se existe fc valida no repositorio
		If  !Empty( cForm )

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Declarar a variavel do campo, para validacoes do Campo Valid  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cTipoVar := AllTrim(aCols[nLin, nPosTipo])
			If cTipoVar == "C"
				uValor := "A"
			ElseIf cTipoVar == "N"
				uValor := 1
			ElseIf cTipoVar == "D"
				uValor := CTOD("01/01/2000")
			ElseIf cTipoVar == "L"
				uValor := .T.
			EndIf

			// Atribui o primeiro valor do conjunto para a função PERTENCE()
			If "PERTENCE(" $ cForm
				nPosFun :=	At("PERTENCE(", cForm) + 10
				uValor := Substr(cForm,nPosFun,1)
                // Inclui campo como segundo parâmetro
				For nX := nPosFun To Len(cForm)

					If Substr(cForm, nX,1) == ")"
						// Quantidade de caracteres a serem eliminados.
						nTam := Len(AllTrim(aCols[nLin, nPosCpo])) + 6 // Os 6 a mais são ", " , "M->" e ")"
						// Substitui conteúdo
						cForm := STUFF(cForm, nX, nTam ,", " + "M->" + AllTrim(aCols[nLin, nPosCpo]) + ")"  )
						Exit
					EndIf

				Next nX

			EndIf

		    If "NAOVAZIO" $ cForm
		    	cForm := STRTRAN(cForm, "NAOVAZIO()", "NAOVAZIO(" + "M->" + AllTrim(aCols[nLin, nPosCpo]) + ")"  )
		    EndIf

			&("M->" + AllTrim(aCols[nLin, nPosCpo])) := uValor

			lTudoOk := CheckExecForm( cForm, .T. )

			If !lTudoOk
				Break
			EndIf
		EndIF
    Next nLin

End Sequence

Return lTudoOk

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FchoBar310³ Autor ³R.H.-Natie             ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Poe a enchoicebar na tela                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FchoBar310(oDlg,bOk,bCancel,cGrupos,lEnable)

Local lVolta 	:=.f.                         
Local oBtnCop, oBtnPas,oBtnPrn,oBtnCalc, oBtnHlp               
Local oBar, bSet15, bSet24, lOk, oBtOk, oBtCan
Local aCopyTab	:= {}

DEFAULT lEnable		:= .T.
                                                        
DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
DEFINE BUTTON oBtnCalc 	RESOURCE "S4WB008N"	OF oBar GROUP	ACTION Calculadora()					TOOLTIP OemToAnsi(STR0022)  //"Calculadora..."
oBtnCalc:cTitle := STR0037 //"Calc"
DEFINE BUTTON 			RESOURCE "S4WB009N"	OF oBar 		ACTION Agenda()							TOOLTIP OemToAnsi(STR0023)  //"Agenda..."
DEFINE BUTTON oBtnPrn	RESOURCE "S4WB010N"	OF oBar 		ACTION OurSpool()						TOOLTIP OemToAnsi(STR0024)  //"Gerenciador de Impressao..."
oBtnPrn:cTitle := STR0038 //"Spool"
DEFINE BUTTON oBtnHlp	RESOURCE "S4WB016N"	OF oBar GROUP	ACTION HelProg()						TOOLTIP OemToAnsi(STR0025)  //"Help de Programa..."
oBtnHlp:cTitle := STR0039 //"Ajuda"

DEFINE BUTTON oBtOk 	RESOURCE "Ok" 		OF oBar GROUP	ACTION ( lLoop:=lVolta,lOk:=Eval(bOk))	TOOLTIP OemToAnsi(STR0026)  //"Ok - <Ctrl-O>"
SetKEY(15,oBtOk:bAction)
oBtOk:cTitle := "Ok"
DEFINE BUTTON oBtCan 	RESOURCE "Cancel" 	OF oBar 		ACTION ( lCancel:=.T.,lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP OemToAnsi(STR0027)  //"Cancelar - <Ctrl-X>"
SetKEY(24,oBtCan:bAction)
oBtCan:cTitle := STR0040 //"Cancelar"

oDlg:bSet15 := oBtOk:bAction
oDlg:bSet24 := oBtCan:bAction       

IF ( lEnable )
	oBtnCop:Enable()	
	If(!Empty(aCopyTab),oBtnPas:Disable(),oBtnPas:Enable() )
Else
	oBtnCop:Disable()
	oBtnPas:Disable()
EndIF	

oBar:bRClicked := {|| AllwaysTrue()}
Return nil

   
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ButtonOff| Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ButtonOff(bSet15,bSet24,lOk)
DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fUseCor   ³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Legenda de cores                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fUsecor()

Local aMarks := {}

aMarks	:=	{	                                    	 	 ;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='U'" , "BR_VERDE"	}	,;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='S'" , "BR_AZUL"	}	 ;
			 }

Return( aClone( aMarks ) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gpe310Leg ³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Legenda de Cores                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function Gpe310Leg()

Local aLegenda	:= {}

aLegenda := {;
				{ "BR_AZUL"  , OemToAnsi( STR0008 ) } ,; //"Formula Definida Pela Microsiga"
				{ "BR_VERDE" , OemToAnsi( STR0009 ) }  ; //"Formula Definida Pelo Usuario" 
			}

BrwLegenda(	cCadastro ,	oEmToAnsi(STR0010) , aLegenda )			 //Legenda do Cadastro de Paramentros

Return( NIL )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fChkUser  ³ Autor ³ R.H. -  Natie         ³ Data ³ 23/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega as variaveis p/cadastro de Parametros              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fChkUser()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                            ³±±
±±³			 ³                                                            ³±±
±±³			 ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fChkUser()

Local lUsuario := If(Substr(cCodigo,1,1) = "U",.T.,.F.)
	
Return lUsuario

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FchkTaman ³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Nao permite que tamanho RCB_CONTEU ultrapase tamanho de 250 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function FChkTaman(nCampo)

Local	nx
Local 	nMaxField	:= 250
Local 	nTamField	:= 0       
Local   nUsado 		:= Len(aHeader)
Local   nPosTam		:= GdFieldPos("RCB_TAMAN")
Local   nPosTipo	:= GdFieldPos("RCB_TIPO")
Local   nPosDec 	:= GdFieldPos("RCB_DECIMA")


//-- Valida tipo e tamanho do campo data        
If !( ValType(nCampo) == 'N' )        
	nCampo	:= Val(nCampo)
EndIf
If aCols[n][nPosTipo]="D" .and. ;
	nCampo  # 8
	MsgInfo( oEmToAnsi(STR0028) , oEmToAnsi(STR0014) ) 	
	aCols[n][nPostam]	:= 8
	aCols[n][nPosdec]	:= 0
	Return .F. 
Endif     
                    
//-- Valida tamanho dos campos que serao armazenados no RCC_CONTEU
nAcols:= If( Len(Acols)= 1 ,1, len(aCols)-1 )
For nx:= 1 to naCols
	If aCols[nx][nUsado+1]=.F. .and. (aCols[nx] # aCols[n])
		nTamField 	+=  aCols[nx][nPosTam] 	
	Endif    
Next nx	
nTamField	+= nCampo 			//-- Somatoria do tamanho dos campos 
If  nTamField > nMaxField
	//--"Tamanho m ximo de 250 excedido"
	MsgAlert( oEmToAnsi(STR0018),oEmToAnsi(STR0014) )
	Return .F.
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkDecima³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica Campo Decimal                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fChkDecima(nDecimal)

Local nPosTipo	:= GdFieldPos("RCB_TIPO")
Local lCpoOk	:= .T. 

If	aCols[n][nPosTipo]	$"DC" .and.  nDecimal > 0 	        			//-- Tipo data e caracter nao devem possuir casa decimal
	MsgAlert( oEmToAnsi(STR0017),oEmToAnsi(STR0014) )
	lCpoOk	:= .F.
Endif

Return lCpoOK

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkTipo  ³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function  fChkTipo(cTipo)

Local nPosTam	:= GdFieldPos("RCB_TAMAN")
Local nPosDec 	:= GdFieldPos("RCB_DECIMA")

If 	cTipo == "D"
	aCols[n][nPostam]	:= 8
	aCols[n][nPosdec]	:= 0
ElseIf cTipo == "C"
	aCols[n][nPosdec]	:= 0
EndIf

RETURN .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fUsePar   ³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia de tabela utilizando o parametro     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static function fUsePar(nOpcx)

Local aArea		:= GetArea()
Local aAreaRCB	:= RCB->( GetArea() ) 
Local lRet		:= .T.	//#Variavel de retorno

DbSelectArea("RCC")
dbSetOrder(1)
DbSeek(xFilial("RCC")+ cCodigo)
If !eof() .and. nOpcx = 5
	/*?
	//-- "Ja existe tabela cadastrada para este estrutura.Sera disponibilizada apenas para visualizacao
	MsgAlert(oEmToAnsi(STR0019),oEmToAnsi(STR0014) )
	nOpcx:= 2
	*/
	//# "Exclusão negada. existe um ou mais lançamentos fixos para esta tabela."
	MsgAlert(oEmToAnsi(STR0048),oEmToAnsi(STR0014))
	lRet := .F.
Endif  

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
RestArea( aAreaRCB)

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVerChav  | Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validar campo chave                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function  fVerChav(cAlias,cAuxChave)
                                        
Local nPosCpo 	:= GdFieldPos("RCB_CAMPOS")
Local aString	:= {}
Local nLin		:= 0
Local cString	:= ""
Local nUsado	:= Len(aheader)
Local lChaveOk	:= .T.

For nLin := 1 To Len(aCols)
	If aCols[nLin,nUsado+1]  = .T.
		Loop
	Endif
	cString += cCodigo + aCols[nLin,nPosCpo] 
	If Len(cString) > 0 			//-- compara o campo digitado com  o armazenado no aCols
		Aadd(aString,cString)
	Endif
	cString := ""
Next   

If Len(aString) > 0 .and.  ;
   ( Ascan(aString,{|x|cCodigo + cAuxChave == x } ) )  > 0
	Help(" ",1,"A310CHADUP")
	lChaveOk	:= .F.
Endif

Return lChaveOk

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp310ModComp | Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validar campo chave                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea310                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function Gp310ModComp(cAlias)

Local lComp := (FWModeAccess(cAlias, 3) == "C")

IF !lComp
	//"O Modo de Acesso ser COMPARTILHADO." 
	//"Altere o Modo de Acesso Atraves do Configurador."
	MsgInfo( oEmToAnsi( STR0029 ) + CRLF + oEmToAnsi( STR0030 ) )
EndIF

Return( lComp )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fConsPadra³ Autor ³ Natie                 ³ Data ³ 21/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Seleciona alias na Consulta Padrao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fConsPadra( )

Local cVar		:= Alltrim(ReadVar())
Local cAliasVar	:= ""

//-- Somente para o campo de Consulta padrao
If cVar =="M->RCB_PADRAO"
	cAliasVar	:= M->RCB_PADRAO
	//# fSeleArq(@cAliasVar,.T.)				//-- Retorna Alias escolhido na listbox
	fSeleSxb(@cAliasVar,.T.)				//-- Retorna Alias escolhido na listbox
	M->RCB_PADRAO	:= cAliasVar
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVLdDesc  ³ Autor ³ Natie                 ³ Data ³ 17/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Campo Descricao da Tabela                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fVLdDesc(cDescRCB) 

If Empty(cDescRCB)
	MsgAlert( oemToAnsi(STR0034) ) 						//"Digite o nome da tabela" 
	Return(.F.)	
Endif

Return(.T.)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gpea310Ger³ Autor ³Mauricio T. Takakura   ³ Data ³03/12/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Gerar o fonte com as tabelas padroes                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³Gpea310Ger													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA310()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function Gpea310Ger( cAlias , nReg )

Local aArea			:= GetArea()
Local aRCBMemo		:= {}				// campos memos da tabela RCB
Local aIniHdrRCB						// cabecalho da tabela RCB com os campos
Local aRCBVirtual						// campos virtuais de RCB
Local aLinesProg 	:= {}				// array com as linhas dos programas
Local aLinesFunc 	:= {}			 	// array com as linhas das funcoes dos itens RCB

Local cArquivo 		:= ""			 	// nome do arquivo a ser gerado
Local cPath 		:= ""				// Path a gravar o arquivo
Local cChaveFunc	:= ""				// chave para criacao de uma nova funcao
Local cNameFunc							// nome da funcao 
Local cProg								// string a ser enviado ao arquivo PRX
Local cMsg								// mensagem de erro na geracao do arquivo PRX
Local cTexto							// valor do campo do Header
Local cValueCampo						// montagem da string a ser enviado ao array

Local lSetCentury	:= __SetCentury("on")

Local nFuncao		:= 0				// codigo das funcoes
Local nLineMemo							// numero de linhas existentes no campo memo
Local nPosMemo							// posicao do campo memo virtual
Local nUsado							// campos utilizados
Local nArq								// situacao do arquivo
Local nX
Local nY

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Deleta o filtro utilizando a funcao FilBrowse            	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
EndFilBrw("RCB",aIndexRCB,.T.)

If cGsPubl == "3"
	cArquivo 	:= ( "GPTAB" + "GSP" + ".PRX" )
Else	
	cArquivo 	:= ( "GPTAB" + cPaisLoc + ".PRX" )
EndIf	

aIniHdrRCB	:= RCB->( GdMontaHeader( @nUsado, @aRCBVirtual, NIL, NIL, NIL, .T. ) )
Begin Sequence
			  								       // mostra drives   mostra hard disk retorna diretorio
	cPath := cGetFile("",OemToAnsi(STR0042),0,,.F.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_RETDIRECTORY) //"Selecione o Diretorio"
	If Empty(cPath)
		Break
	EndIf
	cArquivo := cPath + cArquivo

	If File(cArquivo)
		If !(MsgYesNo( OemToAnsi( STR0043 ),;	// "O Arquivo ja Existe !! Deseja Sobrescrer?"
 		 			   OemToAnsi( STR0014 ) ;	//"Aten‡„o"
					))
			Break
		EndIf
	EndIf

	nArq := MSFCREATE(cArquivo, 0)
	IF Ferror() # 0 .And. nArq = -1 
		cMsg := STR0044 + STR(Ferror(),3) //-- "Erro de Gravacao do Arquivo - Codigo DOS: "
		MsgInfo( cMsg, STR0014 ) // Atencao
		Return(.F.)
	Endif

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cabecalho da funcao                                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aAdd(aLinesProg, '#INCLUDE "PROTHEUS.CH"' + CRLF + CRLF)
	aAdd(aLinesProg, "/*/" + CRLF)
	aAdd(aLinesProg, "ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿" + CRLF)
	aAdd(aLinesProg, "³Fun‡…o    ³GpTab" + cPaisLoc + "      " + "³Autor³ Gerado pelo sistema ³ Data ³" + Substr(DtoS(date()),7,2)+"/"+Substr(DtoS(date()),5,2)+"/"+Substr(DtoS(date()),1,4) + "³" + CRLF)
	aAdd(aLinesProg, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
	aAdd(aLinesProg, "³Descri‡…o ³Definicao das Tabelas                                       ³" + CRLF)
	aAdd(aLinesProg, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
	aAdd(aLinesProg, "³Sintaxe   ³                                                            ³" + CRLF)
	aAdd(aLinesProg, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
	aAdd(aLinesProg, "³Parametros³<Vide Parametros Formais>                                   ³" + CRLF)
	aAdd(aLinesProg, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
	aAdd(aLinesProg, "³ Uso      ³Generico                                                    ³" + CRLF)
	aAdd(aLinesProg, "ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/" + CRLF)
	aAdd(aLinesProg, "Function GpTab" + If(cGsPubl == "3","GSP",cPaisLoc) + "()" + CRLF + CRLF)
	aAdd(aLinesProg, "Local aRCBHeader	:= {}" + CRLF + CRLF)
	aAdd(aLinesProg, "Local bExecFunc" + CRLF + CRLF)
	aAdd(aLinesProg, 'Local cNameFunc	:= ""' + CRLF)
	aAdd(aLinesProg, "Local lRet	  	:= .T." + CRLF)
	aAdd(aLinesProg, "Local nX 		:= 0" + CRLF)
	aAdd(aLinesProg, "Local cFil  	:= Alltrim(Str(FWGETTAMFILIAL)) " + CRLF + CRLF)
	
	aAdd(aLinesProg, "Private aPaisTab := {}" + CRLF + CRLF )

	aAdd(aLinesProg, "/*/" + CRLF)
	aAdd(aLinesProg, "ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿" + CRLF)
	aAdd(aLinesProg, "³ Cabecalho de RCB                                             ³" + CRLF)
	aAdd(aLinesProg, "ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/" + CRLF)
	
	For nX := 1 To Len(aIniHdrRCB)
		cProg := ""
		For nY := 1 To Len(aIniHdrRCB[nX])
			cTexto := If(ValType(aIniHdrRCB[nX,nY]) == "N", AllTrim(Str(aIniHdrRCB[nX,nY])),;
						   	If(ValType(aIniHdrRCB[nX,nY])=="L", Transform(aIniHdrRCB[nX, nY],"@!"),;
						   	   aIniHdrRCB[nX, nY]))
			IF "_FILIAL" $ aIniHdrRCB[nX][2] .AND. nY == __AHEADER_WIDTH__    // Tratamento para Gestão Corporativa.
				cTexto := "cFil"
				cProg  += cTexto
			ELSE
				cTexto := StrTran(cTexto, "'", '"')
				cProg  += "'" + cTexto + "'"
			Endif
			If nY < Len(aIniHdrRCB[nX])
				cProg += ","
			EndIf
		Next nY

		If !Empty(cProg)
			aAdd(aLinesProg, "aAdd(aRCBHeader, " + '{ ' + cProg + ' })' + CRLF)
		EndIf
	Next nX
	aAdd(aLinesProg, CRLF)

	aAdd(aLinesProg, "/*/" + CRLF)
	aAdd(aLinesProg, "ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿" + CRLF)
	aAdd(aLinesProg, "³ Validar a Estrutura das Tabela RCB                            ³" + CRLF)
	aAdd(aLinesProg, "ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/" + CRLF)
	aAdd(aLinesProg, 'lRet := fNewOldSx3(aRCBHeader, NIL, "RCB", NIL)' + CRLF + CRLF)

	aAdd(aLinesProg, 'If lRet' + CRLF)
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cadastro das Tabelas                                         ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	RCB->( dbSetOrder( 1 ) ) // "RCB_FILIAL+RCB_CODIGO"
	RCB->(dbGoTop())
	While RCB->( !Eof() )
	
		If Substr( RCB->( RCB_CODIGO ), 1, 1) == "U"
			RCB->( DbSkip() )
			Loop
		EndIf
	
		If cChaveFunc != RCB->( RCB_FILIAL + RCB_CODIGO )

			// Gerar as chamadas para as funcoes //
			nFuncao++
			cNameFunc := 'Tab' + StrZero( nFuncao,3 ) 
		
			aAdd(aLinesFunc, CRLF + CRLF)
			aAdd(aLinesFunc, "/*/" + CRLF)
			aAdd(aLinesFunc, "ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿" + CRLF)
			aAdd(aLinesFunc, "³Fun‡…o    ³"+cNameFunc + "      ³Autor³ Gerado pelo sistema ³ Data ³" + Substr(DtoS(date()),7,2)+"/"+Substr(DtoS(date()),5,2)+"/"+Substr(DtoS(date()),1,4) + "³" + CRLF)
			aAdd(aLinesFunc, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
			aAdd(aLinesFunc, "³Descri‡…o ³Definicao de Tabelas da tabela RCB                        ³" + CRLF)
			aAdd(aLinesFunc, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
			aAdd(aLinesFunc, "³Sintaxe   ³                                                          ³" + CRLF)
			aAdd(aLinesFunc, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
			aAdd(aLinesFunc, "³Parametros³<Vide Parametros Formais>                                 ³" + CRLF)
			aAdd(aLinesFunc, "ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´" + CRLF)
			aAdd(aLinesFunc, "³ Uso      ³Generico                                                  ³" + CRLF)
			aAdd(aLinesFunc, "ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/" + CRLF)

			cNameFunc += '( aRCBHeader )'
			aAdd(aLinesFunc, "Static Function " + cNameFunc + CRLF + CRLF)

			aAdd(aLinesFunc, "Local aRCBItens	:= {}" + CRLF + CRLF)
			aAdd(aLinesFunc, "Local cFilRCB		:= xFilial('RCB')" + CRLF)
			aAdd(aLinesFunc, 'Local cVersao		:= ""'  + CRLF)
			aAdd(aLinesFunc, "Local cCliVersao" + CRLF + CRLF)
			aAdd(aLinesFunc, "Local lGrava := .T. " + CRLF )
			aAdd(aLinesFunc, "Local lFound" + CRLF + CRLF)			
			aAdd(aLinesFunc, "Local nPosCodigo	:= 0" + CRLF + CRLF)
			aAdd(aLinesFunc, "DEFAULT aRCBHeader	:= {}" + CRLF + CRLF)

		EndIF

		cProg := "aAdd( aRCBItens, { "

		For nX := 1 To Len(aIniHdrRCB)
			cValueCampo := ""

			// campo memo normal //
			If aIniHdrRCB[nX,8] == "M" .and. (aScan(aRCBVirtual, aIniHdrRCB[nX,2]) == 0)
				nLineMemo := MlCount(aIniHdrRCB[nX,2], 80)
				
				For nY := 1 To nLineMemo
					cValueCampo += AllTrim(MemoLine(aIniHdrRCB[nX,2], 80, nY))
					If nY < nLineMemo
						cValueCampo += ' '
					EndIf
				Next nY

			// campo memo gravado em SYP - Virtual //
			ElseIf aIniHdrRCB[nX,8] == "M" .and. (aScan(aRCBVirtual, aIniHdrRCB[nX,2]) > 0)
				If ((nPosMemo := Ascan(aRCBMemo, { |x|  Upper(x[2]) == aIniHdrRCB[nX,2] })) > 0)
					cValueCampo += MSMM(&(RCB->(aRCBMemo[nPosMemo,1])),80)
					cValueCampo := StrTran(cValueCampo, CRLF, "\13\10")
				EndIf				
			
			ElseIF ( aScan(aRCBVirtual, aIniHdrRCB[nX,2]) > 0 )
				Loop
			ElseIf aIniHdrRCB[nX,8] == "N"
				cValueCampo += AllTrim(Str(&(aIniHdrRCB[nX,2])))
			ElseIf aIniHdrRCB[nX,8] == "D"
				cValueCampo += 'Ctod("' + DtoC(&(aIniHdrRCB[nX,2])) + '")'
			ElseIf aIniHdrRCB[nX,8] == "L"
				If &(aIniHdrRCB[nX,2])
					cValueCampo += ".T."
				Else
					cValueCampo += ".F."
				EndIf
			ElseIf "FILIAL" $ aIniHdrRCB[nX,2]
				cValueCampo += ""
			Else
				cValueCampo += AllTrim(&(aIniHdrRCB[nX,2]))
			EndIf
			cValueCampo := StrTran(cValueCampo, "'", '"')

			If (aIniHdrRCB[nX,8] != "N") .and. (aIniHdrRCB[nX,8] != "D") .and. (aIniHdrRCB[nX,8] != "L")
				cValueCampo := "'" + cValueCampo
				cValueCampo += "'"
			EndIF
			
			cProg += cValueCampo
			If nX < Len(aIniHdrRCB)
				cProg += ","
			EndIf
		Next nX
		cProg += "} )"
		aAdd(aLinesFunc, cProg + CRLF)
		
		cChaveFunc := RCB->( RCB_FILIAL + RCB_CODIGO)
		
		RCB->(dbSkip())

		If cChaveFunc != RCB->( RCB_FILIAL + RCB_CODIGO ) .Or. RCB->( Eof() ) .Or. ( Substr(RCB->RCB_CODIGO,1,1) == "U" )

			aAdd(aLinesFunc, CRLF)
			aAdd(aLinesFunc, "nPosCodigo	:= GdFieldPos( 'RCB_CODIGO' , aRCBHeader )" + CRLF)
			aAdd(aLinesFunc, "cVersao		:= aRCBItens[1, GdFieldPos( 'RCB_VERSAO' , aRCBHeader )]" + CRLF + CRLF)
			aAdd(aLinesFunc, 'DbSelectArea("RCB")' + CRLF)
			aAdd(aLinesFunc, "DbSetOrder(1)    // RCB_FILIAL + RCB_CODIGO" + CRLF)
			aAdd(aLinesFunc, "lFound := DbSeek( cFilRCB + aRCBItens[1, nPosCodigo])" + CRLF)
			aAdd(aLinesFunc, "If lFound" + CRLF)
			aAdd(aLinesFunc, "	cCliVersao := RCB->(RCB_VERSAO)" + CRLF)
			aAdd(aLinesFunc, "Else" + CRLF)
			aAdd(aLinesFunc, '	cCliVersao := "__New_Version__"' + CRLF)
			aAdd(aLinesFunc, "EndIF" + CRLF + CRLF)

			aAdd(aLinesFunc, "IF ( Val(cCliVersao) < Val(aRCBItens[ 1 , GdFieldPos( 'RCB_VERSAO' , aRCBHeader ) ]) ) .Or. (cCliVersao == '__New_Version__')" + CRLF)
			aAdd(aLinesFunc, "	If !Empty(aPaisTab) "  + CRLF )
			aAdd(aLinesFunc, "		If aScan( aPaisTab, { |x| x ==  aRCBItens[1, nPosCodigo] } ) == 0 " + CRLF )
			aAdd(aLinesFunc, "			lGrava := .F. " + CRLF ) 
			aAdd(aLinesFunc, "		EndIf " + CRLF ) 
			aAdd(aLinesFunc, "	EndIf " + CRLF ) 
			aAdd(aLinesFunc, "	If lGrava " + CRLF ) 			
			aAdd(aLinesFunc, "		fGravaTab( aRCBHeader, aRCBItens )" + CRLF )
			aAdd(aLinesFunc, "	EndIf" + CRLF )
			aAdd(aLinesFunc, "EndIF" + CRLF + CRLF)
			
			aAdd(aLinesFunc, 'Return( NIL )')

		EndIf
		
		If ( Substr(RCB->RCB_CODIGO,1,1) == "U" )
			Exit
		EndIF
	Enddo

	aAdd(aLinesProg, "	// Tabelas Somente para BRASIL - Padrao " + CRLF ) 
	aAdd(aLinesProg, "	// Esta definicao somente sera necessaria ate a unificacao " + CRLF )
	aAdd(aLinesProg, "	// dos Produtos Padrao e Fase 4 " + CRLF ) 
	aAdd(aLinesProg, "	If cPaisLoc == 'BRA' .and. SuperGetMv( 'MV_GSPUBL',, '1' ) == '1' .and. !(FunName() == 'GPEA310M') " + CRLF ) 
	aAdd(aLinesProg, "		aPaisTab := {	'S008', 'S009', 'S011', 'S012', 'S013', 'S014', 'S015', 'S016', 'S017', 'S018',; " + CRLF )
	aAdd(aLinesProg, "						'S019', 'S020', 'S021', 'S022', 'S023', 'S024', 'S025', 'S026', 'S027', 'S028',; " + CRLF )
	aAdd(aLinesProg, "						'S029', 'S030', 'S031', 'S032', 'S033', 'S034', 'S044', 'S047', 'S048', 'S049',; " + CRLF )
	aAdd(aLinesProg, "						'S050', 'S051', 'S053', 'S054', 'S055', 'S056', 'S057'}							 " + CRLF )                        
	aAdd(aLinesProg, "	EndIf " + CRLF + CRLF )
                            
	aAdd(aLinesProg, "	For nX := 1 To "  + AllTrim(Str(nFuncao)) + CRLF)
	aAdd(aLinesProg, '		cNameFunc := "{ || Tab" + StrZero(nX, 3) + "( aRCBHeader )" + " }"' + CRLF)
	aAdd(aLinesProg, "		bExecFunc := &cNameFunc" + CRLF)
	aAdd(aLinesProg, "		Eval(bExecFunc)" + CRLF)
	aAdd(aLinesProg, "	Next nX" + CRLF)
	aAdd(aLinesProg, 'EndIf' + CRLF + CRLF )
	aAdd(aLinesProg, 'Return( NIL )' )
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Transferir as linhas para dentro do programa                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
    For nX := 1 To Len(aLinesProg)
	    Fwrite( nArq, aLinesProg[nX] )
	Next nX

    For nX := 1 To Len(aLinesFunc)
	    Fwrite( nArq, aLinesFunc[nX] )
	Next nX
	
	FClose(nArq)
	MsgInfo( STR0045 + cArquivo + CRLF + STR0046 ) // "O Programa " #### "para Cadastro de Definicao Tabelas Padroes foi Gerado com Sucesso"
End Sequence 

//--Restaura o Filtro de Browse
Eval(bFiltraBrw) 
dbGoTo(nReg)

IF !( lSetCentury )
	__SetCentury("off")
EndIF
             
RestArea( aArea )

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
			F U N C O E S    U T I L I Z A D A S    P O R    S X 3
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function Gpea310Valid()

Local cCampo 	:= Substr(ReadVar(),4)
Local lRet		:= .T.

If (cCampo == "RCB_TIPO") .Or. (cCampo == "RCB_TAMAN") .Or. (cCampo == "RCB_DECIMA")

	DbSelectArea("RCC")
	DbSetOrder(1)
	DbSeek( xFilial("RCB") + cCodigo, .F.)
	If ( RCC->( !Eof() ) ) .and. ( n <= nCnt)
		Help(" ",1,"A310DEL")	// "Existem Registros desta Tabela sendo utilizados." ## "Exclua todos os registros na Manutenção Tabela"
		If lManutence
			lRet := .T.
		Else
			lRet := .F.
		EndIf
	EndIf 
EndIF

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAlterarOk1 ³ Autor: Kelly Soares        ³ Data ³ 30.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica integridade dos dados da Tabela com o Lancto Fixo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fAlterarOk1()

Local nX
Local lOk  := .T.

For nX := 1 to Len(aCols[n])
	If (fTemLanctoFixo( cCodigo , 0 , n+3 , "1" )) .and. (aCols[n,nX] != aColsBkp[n,nX])
		aCols[n,nX] := aColsBkp[n,nX]		
		lOk := .F.
	Endif
Next nX                     

Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fExcluirOk1 ³ Autor: Kelly Soares        ³ Data ³ 30.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica integridade dos dados da Tabela com o Lancto Fixo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fExcluirOk1()

Local lOk

lOk := !fTemLanctoFixo( cCodigo , 0 , n+3 , "1" )

Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAtualizaBkp1  ³ Autor: Kelly Soares     ³ Data ³ 30.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a array de bkp dp aCols.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fAtualizaBkp1()

Local nX

If nBkp < Len(aCols)
	aAdd(aColsBkp , Array(len(aCols[n])))
	For nX := 1 to len(aCols[n])
		aColsBkp[n,nX] := aCols[n,nX]
	Next nX
	nBkp ++                               
Endif

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³07/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA310                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 Local aRotina := {   { STR0002   , 'PesqBrw'      , 0 , 1,,.F.},; 	//'Pesquisar' 
	  				  { STR0003   , 'Gpe310Alt'    , 0 , 2},;  		//'Visualizar'
					  { STR0004   , 'Gpe310Alt'    , 0 , 3},;  		//'Incluir'
					  { STR0005   , 'Gpe310Alt'    , 0 , 4},;   	//'Alterar' 
     				  { STR0006   , 'Gpe310Alt'    , 0 , 5},;  		//'Excluir'
     				  { STR0035   , 'Gpea310Cpy'   , 0 , 6},; 		//'Copiar'
     				  { STR0007   , 'Gpe310Leg'    , 0 , 7, ,.F.} }	//'Legenda'

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GP310SXB º Autor ³ Ademar Fernandes   º Data ³  29/10/08             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe Tela de Pesquisa de tabelas do RCC                             º±±
±±º          ³                                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Consulta Padrao Especifica - SXB                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Programador ³ Data   ³ BOPS 			 ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo L.  ³21/10/10³ 000000236252010³  Verificação para tratar a função        ³±±
±±³            ³        ³      			 ³  GP3100rd() para que não ocorra um erro  ³±±
±±³            ³        ³                ³  quando uma tabela auxiliar não possuir  ³±±
±±³            ³        ³                ³  pelo menos um campo de busca.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP310SXB( cTabela, cCpoRet, cFiltro )
Local aArea		:= GetArea()

Local nOpca:=0, i,lAllOk
Local oDlg, cCampo, nX, nY, cCaption, cPict, cValid, cF3, cWhen, nLargSay, nLargGet, uConteudo, oSay, oGet
Local cBlkGet,cBlkWhen,cBlkVld, oSaveGetdad := Nil, aSvRot := Nil
Local oTop
Local oBottom
Local aObject := {}              
Local aSize := {}
Local nObject
Local nAuxWidth := 0
Local aCordW := {125,0,400,635}

Local cSvField	:= &(ReadVar())
Local nCount := 0
Local cMyCpo := ""
Local lDelGetD := .F.
Local cLineOk := "AllwaysTrue()"
Local cAllOk  := "AllwaysTrue()"
Local nOpcx	:= 7
Local aCGD	:= {}
Local lExist := .F.
Local nCpoRet := 0
Local cPesq := Space(30)
Local nCntCmb := 0
Local nMaxCmb := 5	//# Nr.Maximo de opcoes no Combo
Local nPos 		:= At("+", cCpoRet )  
Local cCpoAux	:= ""
Local cRcbCampo	:= ""
Local cRcbDescr	:= ""
Local cRetFiltro:= ""
Private cCombo  := ""
Private aCombo  := {}
Private aMyCombo:= {}
Private aSXBCols   := {}
Private aSXBHeader := {}
Private nUsado  := 0

Private cFilRCB  := ""
Private cFilRCC  := ""
Private cDescRCC := ""
Private lPesqComp := .F. //Variavel que indica se a pesquisa esta sendo feita com mais de um campo

Default cFiltro := ""

If cTabela == NIL .Or. cCpoRet == NIL
	MsgAlert(OemToAnsi(STR0049),OemToAnsi(STR0014))	// "Não é possível continuar pois faltam parametros nesta função !!!"##"Atenção !"
	Return(.F.)
EndIf

If nPos > 0
	lPesqComp := .T.
EndIf

//# Posiciona no RCB
dbSelectArea("RCB")
dbSetOrder(1)

If !dbSeek(xFilial("RCB")+cTabela,.F.)
	MsgAlert(OemToAnsi(STR0050),OemToAnsi(STR0014))	// "A Tabela informada não existe !!!"##"Atenção !"
	Return(.F.)
EndIf

cFilRCB  := xFilial("RCB")
cDescRCC := Alltrim(RCB_DESC)

//# Posiciona no RCC
dbSelectArea("RCC")
dbSetOrder(1)

If !ExistRTab(cTabela)//!dbSeek(xFilial("RCC")+cTabela,.F.)
	MsgAlert(OemToAnsi(STR0051),OemToAnsi(STR0014))	// "Não existe informações cadastradas para Tabela !!!"##"Atenção !"
	Return(.F.)
EndIf

cFilRCC := xFilial("RCC")

fMontaHeaderRCC( cTabela, cCpoRet )
MontaColsRCC( cTabela, cCpoRet, , cFiltro )

//# Variaveis inicializadas no teste
Private cTitulo := cTabela+" - "+cDescRCC //#"U014 - Teste"
Private nMax := Len(aSXBCols)
Private aC := {}
Private aColsBkp := aClone(aSXBCols)

//# Variaveis inicializadas no teste
aAdd(aC,{"cMyCpo", {15,001},"",,,,.F.,})

nCount++
__cLineOk := cLineOK
__nOpcx	 := nOpcx
If nCount > 1
	oSaveGetdad := oGetDados
	oSaveGetdad:oBrowse:lDisablePaint := .t.
EndIf

oGets := {}
If Type("aRotina") == "A"
	aSvRot := aClone(aRotina)
EndIf

aRotina := {}
For nX := 1 to nOpcX
	AADD(aRotina,{"","",0,nOpcx})
Next

aCGD:=Iif(Len(aCGD)==0,{34,5,128,315},aCGD)

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cTitulo) FROM aCordW[1],aCordW[2] TO aCordW[3],aCordW[4] PIXEL OF oMainWnd

If Len(aC) > 0
	
	//# Monta o Combo a partir do Titulo do RCB
	dbSelectArea("RCB")
	dbSeek(xFilial("RCB")+cTabela,.F.)
	
	While !Eof() .And. RCB->(RCB_FILIAL+RCB_CODIGO) == (cFilRCB+cTabela)
		
		//# Verifica se o campo ja existe
		If !lExist .And. ValType("RCB->RCB_PESQ")<>"U"
			lExist := .T.
		EndIf
		
		//# Monta o aCombo e aMyCombo
		If !lExist .Or. (lExist .And. RCB->RCB_PESQ=="1")
			nCntCmb += 1
			aAdd( aCombo, Alltrim(Capital(RCB_DESCPO)) )
			aAdd( aMyCombo, {Alltrim(Capital(RCB_DESCPO)),Alltrim(RCB_CAMPOS)} )
			If lPesqComp .And. At(Alltrim(RCB_CAMPOS), cCpoRet) > 0
				cRcbDescr += Alltrim(Substr(Capital(RCB_DESCPO),1,9)) + '+'
				cRcbCampo += Alltrim(RCB_CAMPOS) + '+'
			Endif
			If nCntCmb >= nMaxCmb
				Exit
			EndIf
		EndIf
		
		dbSkip()
	EndDo
	If lPesqComp
		cRcbDescr := Substr(cRcbDescr, 1, Len(cRcbDescr)-1)
		cRcbCampo := Substr(cRcbCampo, 1, Len(cRcbCampo)-1)
		nCntCmb += 1
		aAdd( aCombo, Alltrim(cRcbDescr) )
		aAdd( aMyCombo, {Alltrim(cRcbDescr),Alltrim(cRcbCampo)} )
	Endif       

	dbSelectArea("RCC")
	
	@ 000,000 SCROLLBOX oTop
	Aadd(aSize,aCGD[1]+13)
	Aadd(aObject,oTop)
	nObject := 2
	
	Private oCombo, oPesq, oBtn1, oCheckBox, lCheck
	
	@ 005,005 SAY OemToAnsi(STR0052) SIZE 35,07 OF oTop PIXEL	// "Pesquisar por: "
	@ 005,045 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 080,010 OF oTop PIXEL
	@ 006,140 CHECKBOX oCheckBox VAR lCheck PROMPT OemToAnsi(STR0053) VALID Iif(!Empty(cCombo),GP310Ord(),fValPesq()) SIZE 55,08 OF oTop PIXEL	// "Ordenar"
	@ 005,185 MSGET oPesq VAR cPesq PICTURE "@!" VALID Iif(!Empty(cCombo),PesqDados(cPesq),fValPesq()) SIZE 80,10 OF oTop PIXEL			
	@ 013,530 BTNBMP oBtn1 RESOURCE "btpesq" SIZE 025,025 OF oTop PIXEL ACTION ( PesqDados(cPesq) )			
	
	For i:=1 to Len(aC)
		cCampo:=aC[i,1]
		nX:=aC[i,2,1]-13
		nY:=aC[i,2,2]
		cCaption:=Iif(Empty(aC[i,3])," ",aC[i,3])
		cPict:=Iif(Empty(aC[i,4]),Nil,aC[i,4])
		cValid:=Iif(Empty(aC[i,5]),".t.",aC[i,5])
		cF3:=Iif(Empty(aC[i,6]),NIL,aC[i,6])
		cWhen    := Iif(aC[i,7]==NIL,".t.",Iif(aC[i,7],".t.",".f."))
		cWhen    := Iif(!(Str(nOpcx,1,0)$"346"),".f.",cWhen)
		cBlKSay  := "{|| OemToAnsi('"+cCaption+"')}"
		
		oSay     := TSay():New( nX+1, nY, &cBlkSay,oTop,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
		nLargSay := GetTextWidth(0,cCaption) / 1.8  // estava 2.2
		cCaption := oSay:cCaption
		
		cBlkGet  := "{ | u | If( PCount() == 0, "+cCampo+","+cCampo+":= u ) }"
		cBlKVld  := "{|| "+cValid+"}"
		cBlKWhen := "{|| "+cWhen+"}"
					
		oGet := TGet():New( nX, nY+nLargSay,&cBlKGet,oTop,,,cPict, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,cF3,(cCampo))
		AADD(oGets,oGet)
	Next
EndIf

//oGetDados :=MSGetDados():New(aCGD[1],aCGD[2],aCGD[3],aCGD[4],nOpcX,"__MOD2LineOK()","AllwaysTrue()",,lDelGetD,,,,nMax,"__Field2Ok()")
oGetDados := MsNewGetDados():New(aCGD[1],;// nTop
								 aCGD[2],;   	// nLelft
								 aCGD[3],;	// nBottom
	                             aCGD[4],;	// nRright
								 nOPCX,;	    	// controle do que podera ser realizado na GetDado - nstyle
								 "SXBMod2LOk()",;	// funcao para validar a edicao da linha - ulinhaOK
								 "AllwaysTrue()",;	// funcao para validar todas os registros da GetDados - uTudoOK
  								 NIL,;				// cIniCPOS
								 NIL,;		        // aAlter
								 0,; 				// nfreeze
								 nMax,;  			// nMax
								 NIL,;		 		// cFieldOK
								 NIL,;				// usuperdel
								 .F.,;	        	// udelOK
								 @oDlg,;        	// objeto de dialogo - oWnd
								 @aSXBHeader,;		// Vetor com Colunas - AparHeader
								 @aSXBCols;			// Vetor com Header - AparCols
					)

Aadd(aObject,oGetDados:oBrowse)
Aadd(aSize,NIL)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg,{||nOpca:=1,lAllOk:=__Mod2OK(cAllOk),Iif(lAllOk,oDlg:End(),nOpca:=0)},{||oDlg:End()},,),;
								AlignObject(oDlg,aObject,1,nObject,aSize),oGetDados:oBrowse:Refresh())

nCount--
If nCount > 0
	oGetDados := oSaveGetDad
	oGetDados:oBrowse:lDisablePaint := .f.
EndIf
If ValType(aSvRot) == "A"
	aRotina := aClone(aSvRot)
EndIf

If nOpca == 1 .and. Len(aSXBCols)>0
	If !lPesqComp
		nCpoRet := GdFieldPos(cCpoRet, aSXBHeader)
		VAR_IXB  := aSXBCols[oGetDados:nAt,nCpoRet]
		IF Funname() == 'GPEA320'
			&(ReadVar()) := VAR_IXB
		ENDIF
		If IsInCallStack("Pergunte") .And. FunName() == "GPEM450" .And. (ValType(MV_PAR31) == "C" .And. ValType(MV_PAR32) == "C")
			MV_PAR31 := aSXBCols[oGetDados:nAt, nCpoRet + 1 ]
			MV_PAR32 := aSXBCols[oGetDados:nAt, nCpoRet + 3 ]
		EndIf
	Else         
		VAR_IXB := ""	
		While lPesqComp
			cCpoAux := Substr(cCpoRet, 1, nPos - 1)
			cCpoRet := Substr(cCpoRet, nPos +1)    

			nCpoRet := GdFieldPos(cCpoAux, aSXBHeader)
			VAR_IXB += aSXBCols[oGetDados:nAt,nCpoRet]

			nPos := At("+", cCpoRet )
			lPesqComp := If (nPos > 0, .T., .F.)
			
			If nPos == 0
				nCpoRet := GdFieldPos(cCpoRet, aSXBHeader)
				VAR_IXB += aSXBCols[oGetDados:nAt,nCpoRet]
			Endif
		EndDo
		IF Funname() == 'GPEA320'
			&(ReadVar()) := VAR_IXB
		ENDIF
	Endif
Else
	VAR_IXB := cSvField
	RestArea(aArea)
	Return .T.
EndIf

RestArea( aArea )

Return(nOpca == 1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  31/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ordena o aCols de acordo com o ComboBox escolhido pelo usu-º±±
±±º          ³ ario, isso se o CheckBos for marcado                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GP310SXB                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP310Ord()
Local nCmbLin := aScan( aMyCombo, { |x| Alltrim(x[01]) == Alltrim(cCombo)} )
Local nPosCpo := 0
nPosCpo := GdFieldPos(aMyCombo[nCmbLin,02],aSXBHEADER)

If lCheck
	ASort(@aSXBCols,,,{|x,y| x[nPosCpo] < y[nPosCpo]})
	oGetDados:aCols := aClone(aSXBCols)
Else
	aSXBCols := aClone(aColsBkp)
EndIf
oGetDados:oBrowse:Refresh()
Return


Function SXBMod2LOk()
Local lRet:=.t. , ni
If Str(__nOpcx,1,0)$"346"
	lRet := &__cLineOK
	For ni:= 1 to Len(oGets)
		oGets[ni]:Refresh()
	Next
EndIf
Return lRet


Function __Mod2Ok(cAllOK)
Local lRet
lRet := SXBMod2LOk()
If lRet
	lRet := &cAllOk
EndIf
Return lRet


Static Function __Field2Ok()
Local ni
For ni:= 1 to Len(oGets)
	oGets[ni]:Refresh()
Next
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaRCCHeaderº Autor ³ Emerson Campos     º Data ³ 01/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Encapsulamento da funcao MontaHeader da Tela de Pesquisa       º±±
±±º          ³ de tabelas do RCC para utilizacao geral                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Geral                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cTabela                                                        º±±
±±º          ³ cPesqComp                                                      º±±
±±º          ³ lPsqComp - Variavel que indica se a pesq esta sendo feita      º±±
±±º          ³            com mais de um campo                                º±±
±±º          ³                                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MontaRCCHeader(cTabela, cPesqComp, lPsqComp)
Private cFilRCB  := xFilial("RCB")
 
	_SetOwnerPrvt(	"aSXBHeader" 	, {} )
	_SetOwnerPrvt(	"lPesqComp" 	, lPsqComp )
	_SetOwnerPrvt(	"nUsado" 	, 0 )
	RCB->( dbSeek(cFilRCB+cTabela) )
	fMontaHeaderRCC(cTabela, cPesqComp)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  30/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta o aHeader da Tela de Pesquisa de tabelas do RCC      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GP310SXB                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fMontaHeaderRCC(cTabela, cPesqComp)
Local aArea	  := GetArea()
Local nQtdCol := 99
Local nTamAux := 0   
Default cPesqComp := ""

dbSelectArea("RCB")

nUsado:=0
aSXBHeader:={}

//# Cria campo RCC_SEQUEN
nUsado += 1
aAdd(aSXBHeader,{ 	"Seq", ;		//# 01
				"RCC_SEQUEN", ;	//# 02
				"@!", ;			//# 03
				3, ;			//# 04
				0, ;			//# 05
				NIL, ;			//# 06
				NIL, ;			//# 07
				"C", ;			//# 08
				NIL,  ;	     	//# 09
				"R" } )			//# 10 Real ou Virtual

While !Eof() .And. RCB->(RCB_FILIAL+RCB_CODIGO) == (cFilRCB+cTabela)
						//Alltrim(RCB_VALID), ;			//# 06	
	If nUsado > nQtdCol
		Exit
	Else
		nUsado += 1
		aAdd(aSXBHeader,{Alltrim(Capital(RCB_DESCPO)), ;	//# 01
						Alltrim(RCB_CAMPOS), ;			//# 02
						Alltrim(RCB_PICTUR), ;			//# 03
						RCB_TAMAN, ;					//# 04
						RCB_DECIMA, ;					//# 05
						NIL, ;							//# 06
						NIL, ;							//# 07
						RCB_TIPO, ;						//# 08
						NIL, ;		    				//# 09
						"R", ;							//# 10 Real ou Virtual
 						NIL, ;							//# 11 cbox
						NIL, ;							//# 12 relacao
						NIL, ;							//# 13 when
						"V" ;							//# 14 visual ou altera
						} )							
		If lPesqComp .And. At(Alltrim(RCB_CAMPOS), cPesqComp) > 0
			nTamAux += RCB_TAMAN
		Endif
	Endif
	dbSkip()
EndDo
If lPesqComp
	nUsado += 1
	aAdd(aSXBHeader,{Alltrim(Capital(RCB_DESCPO)), ;	//# 01
					Alltrim(cPesqComp), ;			//# 02
					"!@", 				;			//# 03
					nTamAux, ;						//# 04
					NIL, ;							//# 05
					NIL, ;							//# 06
					NIL, ;							//# 07
					NIL, ;							//# 08
					NIL, ;		    				//# 09
					"V", ;							//# 10 Real ou Virtual
					NIL, ;							//# 11 cbox
					NIL, ;							//# 12 relacao
					NIL, ;							//# 13 when
					"V" ;							//# 14 visual ou altera
					} )							
Endif

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaRCCColsº Autor ³ Emerson Campos     º Data ³ 01/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Encapsulamento da função MontaCols da Tela de Pesquisa       º±±
±±º          ³ de tabelas do RCC para utilização geral                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Geral                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MontaRCCCols( cTabela, cCpoPesq )
Private aSXBCols := {}
Private cFilRCC  := xFilial("RCC")

	RCC->( dbSeek(cFilRCC+cTabela) )
	MontaColsRCC(cTabela, cCpoPesq, Nil, Nil)
	aCloSXBCols := aClone( aSXBCols )

Return aCloSXBCols 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  30/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta o aCols da Tela de Pesquisa de tabelas do RCC        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GP310SXB                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MontaColsRCC( cTabela, cCpoPesq, cCpoFiltro, cFiltro )
Local aArea			:= GetArea()
Local nCnt
Local nQtdLin		:= 7000
Local uValor
Local cVar			:= Alltrim(ReadVar())
Local cFOrigem		:= ""    
Local nCpoAux1		:= 1
Local nCpoAux2		:= 0
Default cCpoPesq	:= ""
Default cFiltro		:= ""  
Default cCpoFiltro	:= ""

aSXBCols:={}

If __READVAR == "M->CODFOR"           //CONSULTA F3 A PARTIR DE UMA TABELA SNNN
	cFOrigem := aCols[n][1]
Else
	cFOrigem := xFilial( "SRA", SRA->RA_FILIAL )
EndIf

nCont := 0
nCpo1 := 1
nCpo2 := 0

If !Empty( cCpoFiltro ) .And. !Empty( cFiltro )
	For nCnt := 1 to Len(aSXBHeader)
		If Alltrim(aSXBHeader[nCnt,02]) != "RCC_SEQUEN" 
			nCpoAux2 := (aSXBHeader[nCnt,04] )
			If Alltrim(aSXBHeader[nCnt,02]) == cCpoFiltro
				Exit
			Else  
				nCpoAux1 += nCpoAux2			
			Endif
		Endif
    Next nCnt
Endif

dbSelectArea( "RCC" )
RCC->( dbSetOrder( 1 ) )	// RCC_FILIAL + RCC_CODIGO + RCC_FIL + RCC_CHAVE  + RCC_SEQUEN

// Primeiro, pesquisa se ha tabela com RCC_FIL preenchida conforme cFOrigem
// Se nao encontrar, pesquisa com RCC_FIL em BRANCO
If ! RCC->( dbSeek( xFilial( "RCC" ) + cTabela  + cFOrigem ) )
	RCC->( dbSeek( xFilial( "RCC" ) + cTabela ) )
EndIF

While ! Eof() .And. RCC->(RCC_FILIAL+RCC_CODIGO) == ( cFilRCC + cTabela )

	If Empty(RCC->RCC_FIL) .or. RCC->RCC_FIL == cFOrigem

		If Empty( cFiltro ) .Or. Eval( cFiltro )		// If Empty( cFiltro ) .Or. ( SubStr( RCC_CONTEU, nCpoAux1, nCpoAux2 ) == cFiltro) 

			AADD(aSXBCols,Array(Len(aSXBHeader)+1))

			For nCnt := 1 To Len(aSXBHeader)
	
				cCampo := Alltrim(aSXBHeader[nCnt,02])
		
				If aSXBHeader[nCnt,10] == "R" .And. cCampo == "RCC_SEQUEN"
					aSXBCols[Len(aSXBCols)][nCnt] := FieldGet(FieldPos(cCampo))
				ElseIf lPesqComp .And. At("+", cCampo) > 0
					aSXBCols[Len(aSXBCols)][nCnt] := cCpoPesq //cCpoAux		
				Else
					//#aSXBCols[Len(aSXBCols)][nCnt] := CriaVar(cCampo)
					nCpo2 := (aSXBHeader[nCnt,04] )//+ aSXBHeader[nCnt,05])
					If aSXBHeader[nCnt,08] == "N"
						uValor := Val( SubStr(RCC_CONTEU,nCpo1,nCpo2) )
					ElseIf aSXBHeader[nCnt,08] == "D"
						uValor := Ctod( SubStr(RCC_CONTEU,nCpo1,nCpo2) )
					Else
						uValor := SubStr(RCC_CONTEU,nCpo1,nCpo2)
					EndIf

					aSXBCols[Len(aSXBCols)][nCnt] := uValor
					nCpo1 += nCpo2
		  		EndIf
			Next nCnt

			aSXBCols[Len(aSXBCols)][nUsado+1] := .F.

			nCont += 1
			If nCont > nQtdLin
				Exit
			EndIf

			nCpo1 := 1
		Endif
	EndIf
	dbSkip()
EndDo

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  31/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Localiza a informacao digitada pelo usuario na Tela de Pes-º±±
±±º          ³ quisa de tabelas do RCC                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GP310SXB                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PesqDados(cPesq)
Local nPosLin := 0
Local nPosCpo := 0    
Local nLenCmb := Len(Alltrim(cPesq))
Local nCmbLin := aScan( aMyCombo, { |x| Alltrim(x[01]) == Alltrim(cCombo)} )
nPosCpo := GdFieldPos(aMyCombo[nCmbLin,02],aSXBHeader) //GdFieldPos(aMyCombo[nCmbLin,02])

IF nPosCpo > 0
	nPosLin := aScan( aSXBCols, { |x| SubStr(Alltrim(UPPER(x[nPosCpo])),1,nLenCmb) == Alltrim(cPesq)} )
endif

If nPosLin >= 1
	oGetDados:oBrowse:nAt := nPosLin
	n:= nPosLin
EndIf
oGetDados:oBrowse:Refresh()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  07/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta uma ListBox com as Consultas Padroes disponiveis.    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fSeleSxb( cNomeAlias , lBranco , aLbxA , lShowDialog )
Local aArea		:= GetArea()
Local aAreaSXB	:= SXB->( GetArea() )
Local cAlias  	:= Alias()
Local cPesq   	:= Iif( !Empty( cNomeAlias ) , Padr( cNomeAlias , 20 ) , Space( 20 ) )
Local lOK     	:= .F.
Local nPosLbxA	:= 0.00
Local oPesq		:= NIL
Local oDlg		:= NIL
Local oLbxA		:= NIL
Local nOpca		:= 0

Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}     

// Variaveis para Dimensionar Tela
Local aRetcoords 	:= {}

DEFAULT lBranco		:= .F.
DEFAULT aLbxA		:= {}
DEFAULT lShowDialog	:= .T.

aLbxA := {}

IF ( lBranco )
	aAdd( aLbxA , { Space( 06 ) , Space( 30 ) } )
EndIF

dbSelectArea( "SXB" )
SET FILTER TO XB_TIPO == "1"
SXB->( dbGoTop() )
While SXB->( !Eof() )
	
	#IFDEF SPANISH
		SXB->( AADD( aLbxA, { SXB->XB_ALIAS, SXB->XB_DESCSPA } ) )
	#ELSE
		#IFDEF ENGLISH
			SXB->( AADD( aLbxA, { SXB->XB_ALIAS, SXB->XB_DESCENG } ) )
		#ELSE
			SXB->( AADD( aLbxA, { SXB->XB_ALIAS, SXB->XB_DESCRI } ) )
		#ENDIF
	#ENDIF
	SXB->( dbSkip() )
EndDo
SET FILTER TO
RestArea( aAreaSXB )

IF ( lShowDialog )
	
	aRetcoords := RetCoords(2,2,35,105,1)
	
	//Abaixo utilizamos o tamanho da janela como na versão 10, pois cada objeto tem seu posicionamento específico, 
	//o cada qual eh realocado conforme a resolução da tela do usuário 
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg FROM 150,005 TO 460,390 TITLE OemToAnsi(STR0060) PIXEL		// "Selecione o Arquivo"
    
		@ aRetcoords[1][1], aRetcoords[1][2] LISTBOX oLbxA FIELDS HEADER "" , OemToAnsi(STR0061) SIZE 175,093;	// "Bases de Dados"
		OF oDlg PIXEL ON DBLCLICK ( lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End() )
		
		oLbxA:SetArray(aLbxA)
		oLbxA:bLine := { || {aLbxA[oLbxA:nAt,1],aLbxA[oLbxA:nAt,2]}}
		
		@ aRetcoords[3][1], aRetcoords[3][2] SAY OemToAnsi(STR0002)+":" SIZE 25, 7 OF oDlg PIXEL 						// "Pesquisar:"
		@ aRetcoords[4][1], aRetcoords[4][2] MSGET oPesq VAR cPesq  SIZE 80,10 OF oDlg PIXEL PICTURE "@!" VALID VldPosArq( oLbxA , aLbxA , cPesq )
		
		bSet15 := { || nOpca := 1, lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End()}
		bSet24 := { || nOpca := 0, lOk := .F., oDlg:End() }
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg, bSet15, bSet24),;
											 VldPosArq( oLbxA , aLbxA , cNomeAlias ))
	
	If ( lOk )
		cNomeAlias := aLbxA[nPosLbxA,1]
	EndIf
	
EndIF

RestArea( aArea )
RestArea( aAreaSXB )

dbSelectArea( cAlias )
Return( lOk )


Static Function VldPosArq( oListBox , aListBox , cAliasPesq  )
Local bAscan	:= { || NIL }
Local lValidArq := .T.
Local nPosArq	:= 0.00

DEFAULT aListBox	:= {}	
DEFAULT cAliasPesq	:= ""

IF ( ValType( oListBox ) == "O" )
	IF !Empty( cAliasPesq )
		bAscan := { |z| Substr(z[1], 1, Len(cAliasPesq)) = AllTrim( cAliasPesq ) }
		IF ( lValidArq := ( nPosArq := aScan( aListBox , bAscan ) ) > 0.00 )
			oListBox:nAt := nPosArq
		Else
			MsgStop( OemtoAnsi( "Arquivo não encontrado" ) ) // "Arquivo nao encontrado"
		EndIF
		oListBox:Refresh()
	EndIF	
EndIF
	
Return( lValidArq )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Ademar Fernandes   º Data ³  24/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apresentar uma tela com as opcoes da Taxa de ARP e depois  º±±
±±º          ³ atualiza o campo TAXAARP da Tabela S021                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fTaxaARP()

Local lRet    := .F.
Local nPos    := 0
Local cMyOpc  := ""
Local aOpcoes := {}
Local cOpcoes := ""

Aadd(aOpcoes, "Minimo ")
Aadd(aOpcoes, "Inicial")
Aadd(aOpcoes, "Maximo ")
cOpcoes := "010203"

If f_Opcoes(@cMyOpc,/*cTitulo*/,aOpcoes,cOpcoes,/*nLin1*/,/*nLin1*/,.T.,2)
	lRet := .T.
	nPos := GdFieldPos("TAXAARP")
	aCols[n,nPos] := cMyOpc
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Abel Ribeiro       º Data ³  26/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apresentar uma tela com as opcoes de Tipos de Aportantes   º±±
±±º          ³ atualizar o campo TIPOAPORT da Tabela S021.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fNatJur()

Local lRet    := .F.
Local nPos    := 0
Local cMyOpc  := ""
Local aOpcoes := {}
Local cOpcoes := ""

Aadd(aOpcoes, "1-Publica")
Aadd(aOpcoes, "2-Privada")
Aadd(aOpcoes, "3-Mista")
Aadd(aOpcoes, "4-Organismos multilaterais")
Aadd(aOpcoes, "5-Entidade del derecho público no submetidos a legislacion colombiana")

cOpcoes := "12345"

If f_Opcoes(@cMyOpc,/*cTitulo*/,aOpcoes,cOpcoes,/*nLin1*/,/*nLin1*/,.T.,1)
	lRet := .T.
	nPos := GdFieldPos("NATJUR")
	aCols[n,nPos] := cMyOpc
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Abel Ribeiro       º Data ³  26/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apresentar uma tela com as opcoes de Tipos de Aportantes   º±±
±±º          ³ atualizar o campo TIPOAPORT da Tabela S021.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fTpApor()

Local lRet    := .F.
Local nPos    := 0
Local cMyOpc  := ""
Local aOpcoes := {}
Local cOpcoes := ""

Aadd(aOpcoes, "1-Empleador")
Aadd(aOpcoes, "2-Independiente")
Aadd(aOpcoes, "3-Entidades o Universidades publicas con regimen especial en Salud")
Aadd(aOpcoes, "4-Agremiações o Asociaciones")
Aadd(aOpcoes, "5-Coopertivas y Precooperativas de trabajo asociado")
Aadd(aOpcoes, "6-Misiones diplomaticas, consulares o de org.multilaterales no sometidos por la leg.Colombiana")
Aadd(aOpcoes, "7-Organizaciones administradoras del Programa de bienestar familiar   ")
Aadd(aOpcoes, "8-Pagador de aportes de los concejales municipales ")

cOpcoes := "12345678"

If f_Opcoes(@cMyOpc,/*cTitulo*/,aOpcoes,cOpcoes,/*nLin1*/,/*nLin1*/,.T.,1)
	lRet := .T.
	nPos := GdFieldPos("TIPOAPOR")
	aCols[n,nPos] := cMyOpc
EndIf

Return( lRet )   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fValPesq ºAutor  ³ IP-RH Inovacao     º Data ³  21/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apresenta mensagem de alerta quando nao existir campo pra  º±±
±±º          ³ pesquisa na tabela auxiliar.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fValPesq()

Alert(STR0055)	//-"O campo de pesquisa 'Busca por:' não pode ser vazio !!!"

Return(.F.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ExistReg ºAutor  ³ Adrianne Furtado   º Data ³ 17/11/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existem registros validos na consulta para essaº±±
±±º          ³ filial                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ P10                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExistRTab(cCodTab)
Local lRet		:= .F.
Local cVar		:= Alltrim(ReadVar())
Local cFOrigem	:= ""

alEfd 				:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )

If __READVAR == "M->CODFOR"           //CONSULTA F3 A PARTIR DE UMA TABELA SNNN
	cFOrigem := aCols[n][1]
Else
	cFOrigem := xFilial( "SRA", SRA->RA_FILIAL )
EndIf

If alEfd[1]
	/*
	* No fonte GPEM601 a funcao GPEM601V04() fecha a tabela RCC e  
	* recria outra RCC apenas com a tabela S020.  
	*/
	RCC->(DbCloseArea())
	dbSelectArea( "RCC" )
	RCC->(DbGoTop())
EndIf

RCC->( dbSetOrder( 1 ) )	// RCC_FILIAL + RCC_CODIGO + RCC_FIL + RCC_CHAVE  + RCC_SEQUEN

If RCC->(dbSeek(xFilial("RCC")+cCodTab))
	While RCC->RCC_CODIGO == cCodTab .and. !lRet		
		If Empty(RCC->RCC_FIL) .or. RCC->RCC_FIL == cFOrigem
			lRet := .T.
		EndIf
		RCC->(DbSkip())
	EndDo
EndIf

RCC->(DbGoTop())
RCC->(dbSeek(xFilial("RCC")+cCodTab))

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          º Autor ³ Equipe RH Inovacao º Data ³  22/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apresenta mensagem de alerta                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fOpcAviso()

Local lRet    := .F.
Local nPos    := 0
Local cMyOpc  := ""
Local aOpcoes := {}
Local cOpcoes := ""

Aadd(aOpcoes, STR0057)
Aadd(aOpcoes, STR0058)
Aadd(aOpcoes, STR0059)
cOpcoes := "PDT"

cMyOpc := TIPOPRE

If f_Opcoes(@cMyOpc,/*cTitulo*/,aOpcoes,cOpcoes,/*nLin1*/,/*nLin1*/,.F.,1)
	lRet := .T.
	cMyOpc := StrTran(cMyOpc,"*"," ")	
	TIPOPRE := cMyOpc
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmBrowse ³ Autor ³ Fabio Gimenez         ³ Data ³ 19/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de refresh do mbrowse                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cMBrowse -> objeto mbrowse a dar refresh                   ³±±
±±³          ³ oTimer   -> objeto timer                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmBrowse(oObjBrow)

//--Cancela Filtros Anteriores  
EndFilBrw("RCB",aIndexRCB)

//--Executa Filtro do RH mais o Filtro Adicional da Rotina 
Eval(bFiltraBrw)

oObjBrow:ResetLen()
oObjBrow:Default()
oObjBrow:Refresh()

Return .T.  
