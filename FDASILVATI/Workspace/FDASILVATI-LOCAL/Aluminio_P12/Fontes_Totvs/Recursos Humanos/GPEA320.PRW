#define Confirma 1
#define Redigita 2
#define Abandona 3
 
#INCLUDE 'FIVEWIN.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'GPEA320.CH'

Static lIncluir:= .F.
Static lPeMenu  := ExistBlock( "GPE320Menu" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA320  ³ Autor ³ R.H. - Natie          ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±                                                          
±±³Descri‡…o ³ Manutencao de Parametros                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA320()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( DOS e Windows )                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson     ³21/09/02³      ³Ajuste na exclusao dos registros do RCC.  ³±±
±±³Mauro       ³22/09/02³      ³quando deletar todos criar um vazio para  ³±±
±±³            ³        ³      ³nao dar erro de acols vazio.              ³±±
±±³Emerson     ³23/09/02³      ³ Retirar Exclusao de filtro quando TOP.   ³±±
±±³Andreia     ³13/11/02³------³ Acerto na delecao de linhas na getDados. ³±±
±±³            ³        ³      ³ Acerto na mensagem quando clicar na opcao³±±
±±³            ³        ³      ³alteracao e nao tiver registros no arquivo³±±
±±³            ³        ³      ³Inclusao de validacao no campo RCC_CHAVE  ³±±
±±³            ³        ³      ³para o cursor nao se posicionar no campo  ³±±
±±³            ³        ³      ³RCC_SEQUEN.                               ³±±
±±³Mauro       ³06/02/03³      ³Alterado para limpar filtro para carregar ³±±
±±³            ³        ³      ³registro e efetuar filtro qdo volta Browse³±± 
±±³Luiz Gustavo|07/12/06 ³Melho³ Inclusao da funcao MenuDef() para        ³±±  
±±³    	       ³--------³------| versao 9.12                              |±±
±±³Luiz Gustavo³08/05/07³123935³Retirada funcao UPPER para possibilitar   ³±± 
±±³            ³        ³      ³que sejam gravados caracteres minusculos  ³±±
±±³            ³        ³      ³na variavel cCampo. 					  ³±±
±±³Renata      ³15/04/07³122215³Alterado processo de gravacao,inclusao	  ³±±
±±³			   ³		³	   ³na funcao gp320Grava. Excluida funcao	  ³±±
±±³			   ³		³	   ³gp320GRINC 				  			      ³±±
±±³Pedro Eloy  ³10/09/07³131816³Acertado a rotina para tratar quando for  ³±± 
±±³            ³        ³      ³inclusao de item na tabela.               ³±±
±±³Alexandre J.³23/10/07³134733³Implementado na MSGETDADOS(), nas rotinas ³±± 
±±³Conselvan   ³        ³      ³o aumento da quantidade de linhas libera- ³±±
±±³            ³        ³      ³das para Incluir/alterar e Excluir.       ³±±
±±³Ademar Jr.  ³05/11/07³135489³Acertado o Nr.Opcao de Inclusao no MenuDef³±±
±±³Jonatas     ³01/02/08³140181³Habilita pesquisa na opcao de inclusao do ³±±
±±³            ³        ³      ³menu funcional.                       	  ³±±
±±³Marcelo     ³23/12/08³007168³Inclusao da funcao AjustaSX para realizar ³±±
±±³            ³        ³      ³manutencao nos dicionarios de dados.      ³±±
±±³Mauricio T. ³06/12/09³      ³Compatibilizacao Versao Padrao com Fase 4 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC           ³  Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alceu P.    ³14/09/10³000000211542010³Ajuste para restricao de acesso  ³±±
±±³            ³        ³               ³na tabela RCB.                   ³±±
±±³Ademar Jr   ³20/10/10³0000024301/2010³-Tratamento HomologNet - Brasil  ³±±
±±³Alessandro  ³20/12/10³000000269142010³Tratamento para novas tabelas do ³±±
±±³            ³        ³               ³rateio dos dependentes de Assis- ³±±
±±³            ³        ³               ³tencia Medica e Odontologica.    ³±±
±±³Mauricio MR ³25/02/11³0000004692/2011³Alterada a picture dos campos re-³±±
±±³            ³        ³      			³ferentes a filial das tabelas RCB³±±
±±³            ³        ³      			³/RCC para permitir caracteres al-³±±
±±³            ³        ³      			³fanumericos.				  	  ³±±
±±³Alex Fagunde³10/03/11³0000005523/2011³Bloquear o acionamento do Help   ³±±
±±³            ³        ³               ³para os campos das Tabelas.      ³±±
±±³Tiago Malta ³10/06/11³0000012888/2011³Ajustes de tela para versao 11.5.³±±
±±³Emerson     ³05/07/11³0000014532/2011³Necessario alterar as funcoes:   ³±±
±±³Campos      ³        ³               ³FCOPIA inserindo o parametro nLin³±±
±±³            ³        ³               ³FCOLAR inserindo o terceiro para-³±±
±±³            ³        ³               ³metro nLin para atender as       ³±±
±±³            ³        ³               ³necessidades do MsNewGetDados -  ³±±
±±³            ³        ³               ³A variavel n deixa de ser        ³±±
±±³            ³        ³               ³atualizada pelo objeto, o que nos³±± 
±±³            ³        ³               ³obriga a recuperar o conteudo de ³±±
±±³            ³        ³               ³oGet:nAT                         ³±±
±±³            ³        ³               ³quarto parametro lMsNewGetDados  ³±±
±±³            ³        ³               ³Para setar qual procedencia      ³±±
±±³            ³        ³               ³removido duas varíaveis em desuso³±±
±±³            ³        ³               ³lTudoIgual e nCntDel             ³±±
±±³Tiago Malta ³05/07/11³0000014261/2011³Alterado a chamada das funções   ³±±
±±³            ³        ³               ³fcopia e fcola.                  ³±± 
±±³Glaucia M.  ³15/09/11³0000023785/2011³Ajuste na chamada função fcopia  ³±±
±±³            ³        ³TDRCOG			³e fcola.	  					  ³±± 
±±³Luis Ricardo³01/03/12³0000004248/2012³Ajustes na validacao da inclusao ³±±
±±³Cinalli     ³        ³Chamado:TEOJGH ³ou alteracao de registros das ta-³±±
±±³            ³        ³				³belas.							  ³±±
±±³Mohanad Odeh³07/03/12³0000003671/2012³URU: Correção na verificação de  ³±±
±±³            ³        ³		  TENJNZ³conteúdo (If Empty) dos campos de³±±
±±³            ³        ³		        ³uma tabela auxiliar na função    ³±±
±±³            ³        ³		        ³Gp320LinOk                       ³±±
±±³Gustavo M.  ³17/08/12³TFOUPN    		|Ajuste para permitir que seja alt³±±
±±³			   ³	    ³		   		|um registro da filial n corrente.³±±
±±³Allyson M   ³26/11/12³TGEEZO   		³Alteracao no valid do campo      ³±±
±±³            ³        ³		   	    ³RCC_CHAVE p/ permitir informar   ³±±
±±³            ³        ³				³mes '13', apenas na tabela S033  ³±±
±±³            ³        ³				³do Brasil.  					  ³±±
±±³Ademar Jr.  ³15/01/13³Prj.: M12RH02  ³-BRA-Implementado tratamento pras³±±
±±³            ³        ³Req.: REQ127_01³      Tab.Aux. S011/S012/S018.   ³±±
±±³Adilson     ³04/04/13³Chm.: TGZ182   ³-BRA-Acerto na validacao especifi³±±
±±³Silva       ³        ³               ³      ca da Tabela S018.         ³±±
±±³Tiago Malta ³22/07/13³THNMRS         ³Ajuste para filtrar tabelas S011,³±±
±±³			   ³		³          		³ S012 e S013 para a versao P11.5.³±±
±±³Tiago Malta ³12/10/13³THXCQJ         ³Filtro tabela S052 ver P11.5.    ³±±
±±³Claudinei S.³15/10/13³000000244552013³Ajuste na gp320tudOk() p/ validar³±±
±±³			   ³		³         THVDU4³corretamente os registros quando ³±±
±±³			   ³		³               ³existirem linhas deletadas.      ³±±
±±³Renan Borges³23/05/14³		  TPQCTZ³Ajuste para incluir corretamente ³±±
±±³			   ³		³			    ³os registros da tabela S018	  ³±±
±±³M. Silveira ³25/04/14³		  TPRMEE³Ajuste para impedir a gravacao de³±±
±±³			   ³		³			    ³de codigo de Filial invalido.    ³±±
±±³Allyson M   ³23/12/14³		  TRCKBP³Alteracao p/ nao remontar todas  ³±±
±±³            ³        ³		   	    ³sequencias ao realizar o tudOk() ³±±
±±³            ³        ³				³pois esse processo e' desnecessa-³±±
±±³             ³        ³				³rio uma vez que ja e' realizado  ³±±
±±³            ³        ³				³no linOk() da alteracao da linha.³±±
±±³Allyson M   ³26/02/15³		  TRNHKF³Alteracao na validacao de filial ³±±
±±³            ³        ³		   	    ³p/ tambem efetuar a busca em todo³±±
±±³            ³        ³		   	    ³o SIGAMAT. 					  ³±±
±±³Allyson M   ³27/02/15³		  TRONBL³Alteracao na ordenacao de mes/ano³±±
±±³            ³        ³		   	    ³para ano/mes					  ³±±
±±³Allyson M   ³31/03/15³		  TRTHCF³Alteracao na ordenacao da SX3 na ³±±
±±³            ³        ³		   	    ³montagem do aCols da inclusao    ³±±
±±³Allyson M   ³24/03/16³		  TUMJB3³Valicadao de alteracao/exclusao  ³±±
±±³            ³        ³		   	    ³nas tabelas S016, S017, S018 e   ³±±
±±³            ³        ³		   	    ³S020 p/ verificar se o registro  ³±±
±±³            ³        ³		   	    ³esta em uso  					  ³±±
±±³Marcia Moura³11/05/16³ TUYNYQ      ³Adaptacoes carga inicial 1005a1080 ³±±
±±³Eduardo Vicent.³03/04/2017³ MRH-8170³Saneamento eSocial para versao 2.2³±±
±±³Oswaldo L   ³10/07/17³DHRESOCP-583 ³Replica tratativas S119(e-social)  ³±±
±±³Oswaldo L   ³10/07/17³DHRESOCP-583 ³para V11                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß     
*/
Function GPEA320

Local   aArea		:= GetArea()
Local   aAreaRCB	:= RCB->(GetArea())
Local   aAreaRCC	:= RCC->(GetArea())
Local 	lR7     	:= GetRpoRelease() >= "R7"                       //Indica se o release e 11.8
Local 	lGestPubl 	:= .F.

Private cCodigo 	:= CriaVar("RCB_CODIGO")
Private cDescri		:= CriaVar("RCB_DESC")
Private cFiltraRCC					//Variavel para filtro
Private aIndexRCB	:= {}			//Variavel Para Filtro
Private oBar, oBtOk, oBtCan
Private oBtnCop, oBtnPas, oBtnCalc, oBtnHlp, oBtnPrn, oBtnAplica, oBtnDupl, oBtnReaj, oBtnAg, oBtnPesq, oBtOrder, oBtnImp
Private nP := 0
Private lGpea320Inc := .F.

Public Desabilitado := .F.

//Executa um pack na RCC
Chk_Pack("RCC",10)

//Ajusta dicionarios de dados
AjustaSXB()
AjustaSX()
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se eh Gestao Publica                                 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If GetMv( "MV_GSPUBL",, "1" ) == "2" // Gestao Publica 1=Nao; 2=Sim
	lGestPubl := .T.
EndIf

If Gp310ModComp("RCB")
	Private bFiltraBrw 	:= {|| Nil}		//Variavel para Filtro
	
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
								
	Private cCadastro := OemToAnsi(STR0001) //'Cadastro de Tabelas'
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Atualizar a Tabela de Definicao de Calculo.                            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	// Inicializar somente para os paises que utilizam a nova folha - As tabelas do Brasil serão carregadas de forma diferenciadas,
	// considerando GSP e Brasil padrao.
	If cPaisloc $ "ANG/ARG/BOL/COL/MEX/PTG/VEN/HAI/BRA" 
		GpIniTab()

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Enviar as Manutencaoes de Tabelas Preenchidas aos clientes     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GpTABCRG()

	EndIf
	
	dbSelectArea("RCB")
	dbSeek(xFilial("RCB"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltraRCB	:=	'RCB_ORDEM == "01"'
	If !lGestPubl .and. cPaisLoc == "BRA"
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
	
	cFiltraRh	:= CHKRH("GPEA320","RCB","1")   
	If !Empty(cFiltraRh)
		cFiltraRCB := cFiltraRCB + " .And. " + cFiltraRh
	EndIf
	
	bFiltraBrw 	:= {|| FilBrowse("RCB",@aIndexRCB,@cFiltraRCB) }
	Eval(bFiltraBrw)
	
	SetBrwCHGAll( .T. )          
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(06,01,22,75,'RCB',, , , , , fUseCor() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("RCB",aIndexRCB)
Endif	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
RestArea( aAreaRCC)      
RestArea( aAreaRCB)      
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ gpe320alt³ Autor ³ R.H - Natie           ³ Data ³ 13/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de Estrutura do Parametro                        ³±±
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
Function gpe320Alt(cAlias,nReg,nOpcx)

Local	aKeys		:= Getkeys()
Local	nOpca		:= 0
Local 	nCnt		:= 0
Local   aArea		:= GetArea()
Local   aAreaRCC	:= RCC->( GetArea() )
Local   aAreaRCB	:= RCB->( GetArea() )
Local 	aButtons	:= {}
Local 	aCopyTab	:= {}

// Private da Getdados
Local   a320nField	:= {}
Local 	aColsRec	:= {}  		    		//--Array que contem o Recno() dos registros da aCols
Local 	aColsAnt	:= {}
Local 	cCond		:= "", cChave:= ""
Local   cPict		:= "99"
Local 	oFont
Local 	oDlgMain

//-- Variaveis dimensoes do objeto tela 
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Local aAdv1Size		:= {}
Local aInfo1AdvSize	:= {}
Local aObj1Size		:= {}
Local aObj1Coords	:= {}

Local bCopy			:= { || }
Local bPaste		:= { || }

//-- Cria variaveis 
Private cCodigo 	:= CriaVar("RCB_CODIGO")
Private cDescri		:= CriaVar("RCB_DESC")
Private cFilTab 	:= CriaVar("RCC_FIL")  
Private cChavRCC	:= CriaVar("RCC_CHAVE")

Private nOpcao 		:= nOpcx
Private oGeT
Private oCodigo, oDescri, oFil, oChave
Private oGroup1, oGroup2
Private oFont1, oFont2
//Private oMain
Private aVisual[0][0]
Private aAntes[0][0]    

Private aColsBkp := {}
Private aCargFil := FwLoadSm0()
Private nBkp
Private aAlter119 := {}

If lIncluir
	nOpcx := 3
	lIncluir :=.F.
Endif

cCodigo		:= RCB->RCB_CODIGO
cDescri		:= RCB->RCB_DESC

//-- Verifica a existencia da estrutura do parametro
DbSelectArea(cAlias)
dbSeek( xFilial(cAlias) )
If (eof() .and. bof())
	Help(" ",1,"A320SPAR")
	Return 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("RCB",aIndexRCB)
aIndexRcb := {}

cAlias		:= "RCC"
dbSetOrder(1)
Dbseek( xFilial(cAlias)+ cCodigo)
Do while .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos Nao editaveis no aCols                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	a320nField	:= {"RCC_FILIAL","RCC_CODIGO","RCC_CONTEU"}
	cFilRCC		:= xFilial(cAlias)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica existencia de registro qdo for alteracao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias)
	dbSetOrder(1)
	dbSeek( cFilRCC + cCodigo )
	While !eof() .and. cFilRCC + cCodigo = RCC->RCC_FILIAL+RCC->RCC_CODIGO
		nCnt++
		dbSkip()
	Enddo
	
    If nCnt > 0  .And. nOpcx = 3    		//--Quando Inclusao e existir Registro
		If lGpea320Inc			
			lGpea320Inc := .F.	
			Exit
		EndIf
		Help(" ",1,"A310REG")
		Exit
	ElseIf nCnt = 0 .And. nOpcx # 3  		//--Quando Nao for Inclusao e nao existir Registro
		Aviso(STR0014,STR0026,{'OK'}) //"Atencao"###"Nao existem registros cadastrados para esta tabela. Utilize a opcao 'Incluir'."
		Exit
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCond	:= "RCC_FILIAL + RCC_CODIGO"
	cChave	:= xFilial("RCC")+ cCodigo
	cFilTab	:= RCC->RCC_FIL
	cChavRCC:= RCC->RCC_CHAVE
	aHeader	:= gp320aHead(a320nField,cAlias)  								 // Array contendo header
	aCols	:= gp320aCols(a320nField,cAlias,cCond,cChave,nOpcx,@aColsRec,@aColsAnt)  // Array contendo aCols
	
	IF nOpcx==3 .and.  ( Type("n") != "U" )
		n := 1
	EndIF

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
	aAdd( aObjCoords , { 000 , 028 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
		
	aAdv1Size		:= aClone(aObjSize[1])
	aInfo1AdvSize	:= { aAdv1Size[2] , aAdv1Size[1] , aAdv1Size[4] , aAdv1Size[3] , 1 , 1 }
	aAdd( aObj1Coords , { 070 , 000 , .F. , .T. } )
	aAdd( aObj1Coords , { 000 , 000 , .T. , .T. } )
	aObj1Size		:= MsObjSize( aInfo1AdvSize , aObj1Coords,,.T. )

	DEFINE FONT oFont  NAME "Arial" SIZE 0,-11 BOLD
	
	SetaPilha()						

	Help := .T.

	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi( cCadastro ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 

		If nOpcx <> 2			//Não ativa tecla de atalho qdo visualiza itens																		
			bCopy		:= { || aCopyTab := fCopia() }
			bPaste		:= { || fColar( aCopyTab,.T. ) }
			aAdd(aButtons, { NIL, { || aCopyTab := fCopia() } , OemToAnsi(STR0028) } )		// "Copiar"
			SetKey( VK_F4 , bCopy )
			aAdd(aButtons, { NIL, { || fColar( aCopyTab,.T. ) }, OemToAnsi( STR0029 ) } )	// "Colar"
			SetKey( VK_F5 , bPaste ) 
		Endif

		@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup1 TO aObj1Size[1,3] ,aObj1Size[1,4] LABEL OemToAnsi(STR0011) OF oDlgMain PIXEL // "Codigo da Tabela:"
		oGroup1:oFont:= oFont
		@ aObj1Size[2,1] , aObj1Size[2,2] GROUP oGroup2 TO aObj1Size[2,3] ,aObj1Size[2,4] LABEL OemToAnsi(STR0012) OF oDlgMain PIXEL			// "Descricao"			
		oGroup2:oFont:= oFont

		@ aObj1Size[1,1]+12 , aObj1Size[1,2]+10 SAY cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont
	 	@ aObj1Size[2,1]+12 , aObj1Size[2,2]+10 SAY cDescri SIZE 120,10 OF oDlgMain PIXEL FONT oFont 
		
		If cCodigo == "S119" .or. cCodigo ==  "S120"
			oGet := MSGetDados():New(aObjSize[2,1], aObjSize[2,2], aObjSize[2,3], aObjSize[2,4], nOpcx, "gp320LinOk", "gp320TudOk", Nil, If(nOpcx=2 .Or. nOpcx=5,Nil,.T.), aAlter119, Nil, Nil, 999999, "gp320CpoOk", Nil, Nil, "gp320DelOk")
		Else
			oGet := MSGetDados():New(aObjSize[2,1], aObjSize[2,2], aObjSize[2,3], aObjSize[2,4], nOpcx, "gp320LinOk", "gp320TudOk", Nil, If(nOpcx=2 .Or. nOpcx=5,Nil,.T.), Nil, Nil, Nil, 999999, "gp320CpoOk", Nil, Nil, "gp320DelOk")
		EndIf
		
		oGet:lf3Header := .T.																																	//Habilita o uso da Consulta F3 na GetDados

		ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain,{|| nOpca := 1, If(oGet:TudoOk(),(RestKeys(aKeys,.T.),oDlgMain:End()),(RestKeys(aKeys,.T.),nOpca:=0))},{||RestKeys(aKeys,.T.),oDlgMain:End()},,aButtons,nOpcx ) CENTERED
		
	SetaPilha()

	Help := .F.

	IF nOpcA == Redigita
		Return
	ELSEIF nOpcA == Confirma .And. nOpcx # 2
		Begin Transaction
			//--Gravacao
			gp320Grava(cAlias,nOpcx,if(nOpcx = 4,aColsRec,""),if(nOpcx = 4,aColsAnt,""),aCols)
			If nOpcx = 3
				lGpea320Inc	:= .T.
			EndIf
			//--Processa Gatilhos
			EvalTrigger()
		End Transaction
	Endif
	Exit
Enddo	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o filtro RCB utilizando a funcao FilBrowse                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bFiltraBrw)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
RestArea( aAreaRCC)           
RestArea( aAreaRCB)
RestKeys(aKeys,.T.)

Return(Nil)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Gpe320Exc ³ Autor ³ R.H. -  Natie         ³ Data ³ 23/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Gpe300Excl(cAlias,nReg,nOpca)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nREg  = Numero do registro                                 ³±±
±±³          ³ nOpca = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpe320Exc(cAlias,nReg,nOpcx,aAcho,aCpos,nColMens,cMensagem,cTudoOk)

//-- Cria variaveis 
Local	nOpca		:= 0
Local 	nCnt		:= 0
Local   aArea		:= GetArea()
Local   aAreaRCC	:= RCC->( GetArea() )
Local   aAreaRCB	:= RCB->( GetArea() )


Local   a320nField	:= {}
Local 	aColsRec	:= {}  		    		//--Array que contem o Recno() dos registros da aCols
Local 	aColsAnt	:= {}
Local 	cCond		:= "", cChave:= ""
Local   cPict		:= "99"
Local 	oFont
Local 	oDlgMain

//-- Variaveis dimensoes do objeto tela 
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Local aAdv1Size		:= {}
Local aInfo1AdvSize	:= {}
Local aObj1Size		:= {}
Local aObj1Coords	:= {}

Private cCodigo 	:= CriaVar("RCB_CODIGO")
Private cDescri		:= CriaVar("RCB_DESC")
Private cFilTab    	:= CriaVar("RCC_FIL")  
Private cChavRCC	:= CriaVar("RCC_CHAVE")

Private nOpcao 		:= nOpcx
Private oGet
Private oCodigo
Private oDescri
Private oFil
Private oChave
Private oGroup1
Private oGroup2

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
aAdd( aObjCoords , { 000 , 028 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
aAdv1Size		:= aClone(aObjSize[1])
aInfo1AdvSize	:= { aAdv1Size[2] , aAdv1Size[1] , aAdv1Size[4] , aAdv1Size[3] , 1 , 1 }
aAdd( aObj1Coords , { 070 , 000 , .F. , .T. } )
aAdd( aObj1Coords , { 000 , 000 , .T. , .T. } )
aObj1Size		:= MsObjSize( aInfo1AdvSize , aObj1Coords,,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Nao editaveis                                              	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a320nField	:= {"RCC_FILIAL","RCC_CODIGO","RCC_CONTEU"}

cFilRCB		:= RCB->RCB_FILIAL
cCodigo		:= RCB->RCB_CODIGO
cDescri		:= RCB->RCB_DESC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite exclusao de Parametro  padrao do Sistema                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !fChkUser()
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Se for um Parametro Definido Pela Microsiga Altera a Opcao ³
	³ para Visualizacao											 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsgInfo( oEmToAnsi(STR0015) + CRLF + oEmToAnsi(STR0014) )
	nOpcx := 2
Endif

cAlias		:= "RCC"               
DbSelectArea(cAlias)
dbSetOrder(1)
dbSeek( xFilial(cAlias)+ cCodigo )
If RCC->( eof() )
	Help(" ",1,"A320NPAR")						//Nao existe tabela para o parametro solicitado
	Return 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("RCB",aIndexRCB)
aIndexRcb := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCond	:= "RCC_FILIAL+ RCC_CODIGO"
cChave	:= xFilial("RCC")+ cCodigo
aHeader	:= gp320aHead(a320nField,cAlias)  								// Array contendo cabecalho
aCols	:= gp320aCols(a320nField,cAlias,cCond,cChave,nOpcx,@aColsRec,@aColsAnt)  // Array contendo aCols 

DEFINE FONT oFont  NAME "Arial" SIZE 0,-11 BOLD

SetaPilha()

	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi( cCadastro ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
		
		@ aObj1Size[1,1] , aObj1Size[1,2] GROUP oGroup1 TO aObj1Size[1,3] ,aObj1Size[1,4]  LABEL OemToAnsi(STR0011) OF oDlgMain PIXEL 			// "Codigo da Tabela:"
		oGroup1:oFont:= oFont
		@ aObj1Size[2,1] , aObj1Size[2,2] GROUP oGroup2 TO aObj1Size[2,3] ,aObj1Size[2,4] LABEL OemToAnsi(STR0012) OF oDlgMain PIXEL			// "Descricao"	
		oGroup2:oFont:= oFont

		@ aObj1Size[1,1]+12 , aObj1Size[1,2]+10      SAY cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont
	 	@ aObj1Size[2,1]+12 , aObj1Size[2,2]+10 SAY cDescri SIZE 120,10 OF oDlgMain PIXEL FONT oFont 
		
		//--oGetDados := MsGetDados():New(nT,nL, nB, nR ,nOpc ,cLinhaOk   ,cTudoOk   ,cIniCpos ,lDeleta ,aAlter      ,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas ,cDelOk,oWnd)
		oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,"",,,,,,,999999 ) 

	ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain,{|| nOpca := 1,oDlgMain:End(),.F. },{||oDlgMain:End()},,,nOpcx ) CENTERED

SetaPilha()

If nOpcA == Confirma  .and. nOpcx = 5  //-- Confirma Exclusao 
	Begin Transaction
		dbSelectArea( cAlias )
		dbSetOrder(1)
		If dbSeek( cFilRCB + cCodigo )
			While cFilRCB + cCodigo == RCC->RCC_FILIAL+RCC->RCC_CODIGO .And. !Eof()
				RecLock(cAlias,.F.,.T.)
				dbDelete()
				MsUnlock()
				WRITESX2(cAlias,1)
				DbSkip()
			EndDo
		EndIf
	End Transaction
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o filtro RCB utilizando a funcao FilBrowse                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bFiltraBrw)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
RestArea( aAreaRCC)                      
RestArea( aAreaRCB)

Return(Nil)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp320Grava³ Autor ³ Natie                 ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo de Parametros                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp320Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gp320Grava(cAlias,nOpcx,aColsRec,aColsAnt,aCols)

Local nPosCha 	:= 	GdFieldPos("RCC_CHAVE")        
Local nPosFil	:= 	GdFieldPos("RCC_FIL")     
Local nPosSeq	:= 	GdFieldPos("RCC_SEQUEN")
Local nMaxArray	:=	Len(aHeader)
Local xConteudo	:= 	""   
Local nX 		:= 	0
Local nY 		:= 	0
Local nRecno	:= 0.00
Local aCods     := {}
Local c001Forn	:= ""
Local c002Forn	:= ""
Local c003Forn	:= ""
Local c004Forn	:= ""

nUsado 	:= Len(aHeader) 

dbSelectArea(cAlias)         

If len(aColsRec) <> 0 .Or. !Empty(aCols)

 	IF !fCompArray( aCols , aColsAnt ) 

		For nRecno := 1 To Len(	aColsAnt )
			RCC->( dbGoto( aColsRec[ nRecno ] ) )
			If Ascan(aCods,RCC->RCC_CODIGO) == 0
				Aadd(aCods,RCC->RCC_CODIGO)
			EndIf
			RecLock( "RCC" , .F. , .F. )
			//-Guarda o Nome dos Fornecedores
			If SubStr(RCC->RCC_CONTEU,01,03) == "001"
				c001Forn	:= SubStr(RCC->RCC_CONTEU,04,30)
			ElseIf SubStr(RCC->RCC_CONTEU,01,03) == "002"
				c002Forn	:= SubStr(RCC->RCC_CONTEU,04,30)
			ElseIf SubStr(RCC->RCC_CONTEU,01,03) == "003"
				c003Forn	:= SubStr(RCC->RCC_CONTEU,04,30)
			ElseIf SubStr(RCC->RCC_CONTEU,01,03) == "004"
				c004Forn	:= SubStr(RCC->RCC_CONTEU,04,30)
			EndIf
			RCC->( dbDelete() )
			RCC->( MsUnLock() )	
		Next nRecno
		//apaga a tabela que está na memória
		For nx := 1 to Len(aCods)
			fDelTabM( aCods[nx])
		Next nX

		For nX	:=	1 to Len(aCols)
			If aCols[nX,nUsado+1]  = .F.
				RCC->( RecLock(cAlias,.T.,.T.) )			//Inclusao
				RCC->RCC_FILIAL 	:= xFilial(cAlias)
				RCC->RCC_CODIGO 	:= cCodigo
				RCC->RCC_CHAVE		:= substr(aCols[nX,nPosCha],3,4) + substr(aCols[nX,nPosCha],1,2)
				RCC->RCC_FIL  		:= aCols[nX,nPosFil]
				RCC->RCC_SEQUEN		:= aCols[nX,nPosSeq]
				//-- Grava  os Campos definidos no RCB no campo RCC_CONTEU
					For ny := 4 To nMaxArray
						cCampo    := Trim(aHeader[nY][2])
						xConteudo += a320Transf(aCols[nX,nY],aHeader[nY][8],aHeader[nY][4],aHeader[nY][5])
					Next ny
				
				//-Nao permite alterar a Descricao dos Fornecedores 001 a 004, da tabela S018
				If ( cPaisLoc == "BRA" .And. cCodigo == "S018" .And. aCols[nX,nPosSeq] $ "001*002*003*004" )
					If aCols[nX,nPosSeq] == "001"
						RCC->RCC_CONTEU := SubStr(xConteudo,01,03)+If(nOpcx == 3 .OR. nOpcx == 4,SubStr(xConteudo,04,30),c001Forn)+SubStr(xConteudo,34)
					ElseIf aCols[nX,nPosSeq] == "002"
						RCC->RCC_CONTEU := SubStr(xConteudo,01,03)+If(nOpcx == 3 .OR. nOpcx == 4,SubStr(xConteudo,04,30),c002Forn)+SubStr(xConteudo,34)
					ElseIf aCols[nX,nPosSeq] == "003"
						RCC->RCC_CONTEU := SubStr(xConteudo,01,03)+If(nOpcx == 3 .OR. nOpcx == 4,SubStr(xConteudo,04,30),c003Forn)+SubStr(xConteudo,34)
					ElseIf aCols[nX,nPosSeq] == "004"
						RCC->RCC_CONTEU := SubStr(xConteudo,01,03)+If(nOpcx == 3 .OR. nOpcx == 4,SubStr(xConteudo,04,30),c004Forn)+SubStr(xConteudo,34)
					EndIf
				Else
					RCC->RCC_CONTEU := xConteudo
				EndIf
				
				//-- Reinicia variavel
				xConteudo	:= ""
				RCC->( MsUnlock() )
			EndIf	
   		Next nX
	EndIf    		
EndIf	

Return  
        

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a320Transf³ Autor ³ Natie                 ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ a320Transf                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function a320Transf(xCampo,cTipo,nTam,nDecima)


If cTipo = "C"
	cCampo := Upper(xCampo)
ElseIf cTipo = "N"
	cCampo := Str(xCampo,nTam,nDecima)
ElseIf cTipo = "D"
	cCampo := If( empty(xcampo) , DTOC(xCampo), DTOS(xCampo) )
Endif
Return (cCampo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³gp320aHeadºAutor  ³Ricardo             º Data ³  17/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao gp320aHead() - Monta o array de header - SRB        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function gp320aHead(aFields,cAlias)

Local aRetorno 	:= {}				// Array de retorno
Local aExclRCB  := { 'RCB_FILIAL','RCB_CODIGO','RCB_DESC'} 	// Array de exclusao de campos
Local aExclRCC	:= { 'RCC_FILIAL','RCC_CODIGO','RCC_CONTEU'}
Local aArea		:= GetArea()
Local aSX3Area	:= SX3->(GetArea())

Private aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array dos campos do arquivo de pesquisa.							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx2")
dbSeek(cAlias)        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array dos campos do arquivo de pesquisa.							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( 'SX3' )
SX3->(DbsetOrder(1))
dbSeek( 'RCC' )
Do While !Eof() .and. ( x3_arquivo == 'RCC' )
	If x3uso(x3_usado) .AND. cNivel >= x3_nivel .and.;
		ASCAN(aExclRCC,{ |x| x == Trim(x3_campo) } ) == 0
	
		nUsado ++
		Aadd(aHeader,{ TRIM(x3_titulo), x3_campo  , x3_picture,;
							x3_tamanho , x3_decimal, x3_valid  ,;
							x3_usado   , x3_tipo   , x3_F3,;
							x3_context } )
		If AllTrim(X3_Campo) == "RCC_CHAVE" .And. cPaisLoc == "BRA" .And. cCodigo == "S033"
			cValid := 'iIf( !Empty(Substr(M->RCC_CHAVE,1,2) ) , ENTRE( "01","13",Substr(M->RCC_CHAVE,1,2) ) ,.t.)'
			aHeader[len(aHeader),6] := if(!empty(cValid),cValid+" .and. ",cValid)+ "Gp320Mov( .T. )"			
		ElseIf alltrim(x3_campo) =="RCC_CHAVE"  
			cValid := alltrim(aHeader[len(aHeader),6])
			aHeader[len(aHeader),6] := if(!empty(cValid),cValid+" .and. ",cValid)+ "Gp320Mov( .T. )"
		EndIf	
	EndIf		
	dbSkip()
EndDo

dbSelectArea("RCB")
dbSetOrder(1)
dbSeek(xFilial(cAlias) + cCodigo)

Do While !Eof() .and. xFilial("RCB")+ cCodigo  = (RCB->RCB_FILIAL + RCB->RCB_CODIGO)
		nUsado ++                                               
						
		Aadd(aHeader,{  Trim(RCB_DESCPO),RCB_CAMPOS ,RCB_PICTUR,;
					    RCB_TAMAN        ,RCB_DECIMA ,RCB_VALID ,;
						'X'              ,RCB_TIPO   ,RCB_PADRAO,;
						' '} )
				
	dbSkip()
EndDo

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea(aSX3Area)
RestArea( aArea )
Return aHeader

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp320aCols³ Autor ³ Natie                 ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criar os Arrays do aCols dos arquivos                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Gpea320                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gp320aCols(aFields,cAlias,cCond,cChave,nOpcx,aColsRec,aColsAnt)

Local cAnoMes	:= ""
Local nCntFor 	:= 0
Local nAcols  	:= 0
Local nusar 	:= 0          
Local nTamCpo	:= 0
Local nPosicao := 0

Local aArea		:= GetArea()
Local aConteu	:= {"RCC_FILIAL","RCC_CODIGO","RCC_FIL","RCC_CHAVE","RCC_SEQUEN"}   //--Array com  os cpos q estao fora do Conteudo 
Local nPosDum   := 0
Local nCnt      := 0
Private nUsado	:= Len(aheader)
Private aCols[0][0]

//--Quando for Inclusao criar com 1 elemento
If nOpcx = 3                      	//Inclusao
	nCnt := 1
	aCols := Array( nCnt , nUsado+1 )
Endif

dbSelectArea(cAlias)

If dbSeek(cCHAVE) .and. nOpcx # 3
	While !Eof() .And. &cCond == cChave
		aadd(aCols,Array(nUsado+If(nOpcx#1,1,0)))
		nAcols 		:= Len(aCols)     
		nPosicao	:= 1
		cConteu	:= FieldGet(FieldPos( "RCC_CONTEU" ) )
		cAnoMes	:= FieldGet(FieldPos( "RCC_CHAVE" ) )
		For nCntFor := 1 To Len(aHeader)
			nTamCpo	:= aHeader[nCntFor][4]  				//-- Tamanho do Campo
			cCampo  := Trim(aHeader[nCntFor][2])
						
			If	ASCAN(aConteu,{ |x| x == cCampo } ) > 0                          
			   	If cCampo ="RCC_CHAVE"       
			   		//-- Carrega como Mes/Ano 
					aCols[nAcols][nCntFor] := Substr(cAnoMes,5,2) + substr(cAnoMes,1,4)
 				Else
					aCols[nAcols][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
				Endif	
			Else		
				//-- Carrega o conteudo do RCC_CONTEU na aCols 		
				If aHeader[nCntFor,8] = "C"						// tipo Caracter
					aCols[nAcols][nCntFor] := Substr(cConteu,nPosicao,nTamCpo)
				ElseIf  aHeader[nCntFor,8] = "N"				// tipo Numerico
					aCols[nAcols][nCntFor] := VAL( Substr(cConteu,nPosicao,nTamCpo) )
				ElseIf aHeader[nCntFor,8] = "D"					// tipo Data
					aCols[nAcols][nCntFor] := Stod(Substr(cConteu,nPosicao,nTamCpo) )
				Endif                                                                
				nPosicao	+= nTamCpo
			Endif
		Next nCntFor
		If nOpcx # 1
			aCols[nAcols][nUsado+1] := .F.
		EndIf
		dbSelectArea(cAlias)
		Aadd(aColsRec,Recno())
		dbSkip()
	EndDo
ElseIf nOpcx =3

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("Sx3")
	dbSetOrder(1)
	dbseek(cAlias)				//-- RCC
	nUsado:=0
	//--afields:={"RCC_FILIAL","RCC_CODIGO","RCC_CONTEU"} campos nao editaveis no aCols
	While !EOF() .And. (x3_arquivo == cAlias)
		IF x3uso(x3_usado) .AND. cNivel >= x3_nivel .and. ASCAN(aFields,{|x| x == Trim(x3_campo)}) == 0
			nUsado++
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta Array do 1§ Elemento Vazio. Se Inclusao                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF x3_tipo == "C"
				aCOLS[1][nUsado] := SPACE(x3_tamanho)
			ELSEIF x3_tipo == "N"
				aCOLS[1][nUsado] := 0
			ELSEIF x3_tipo == "D"
				aCOLS[1][nUsado] := CTOD("  /  /  ")
			Endif
		Endif                 
		dbSkip()
	EndDo
	dbSelectArea("RCB")
	dbSetOrder(1)
	dbSeek( cChave)
	While !EOF() .and.  cChave = xFilial("RCB") + RCB->RCB_CODIGO
	    nUsado ++ 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Array do 1§ Elemento Vazio utilizando RCB              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If RCB_TIPO = "C"
			aCOLS[1][nUsado] := SPACE(RCB_TAMAN)
		ElseIf RCB_TIPO = "N"
			aCOLS[1][nUsado] := 0
		ElseIf RCB_TIPO = "D"
			aCOLS[1][nUsado] := CTOD("  /  /  ")
		ELSE
			aCOLS[1][nUsado] := .F.
		Endif
		RCB->( dbSkip() )
	Enddo
	aCOLS[1,nUsado+1] := .F.
Endif

If cCodigo == "S119"
    //a remoção desta coluna so foi possivel por se tratar da "ultima" coluna do browse.
    //caso contrario, devido ao sistema gravar todos os dados concatenados em um unico campo da RCC
    //seria preciso rodar uma re-estruturação dos dados da S119 gravados na RCC!
	nPosDum	:=	Ascan(aHeader,{|x| AllTrim(x[2]) == "CTRDEF"})
	If nPosDum > 0 .And. Len(aHeader) == nPosDum //confirmo se é ultima coluna mesmo
		aDel(aHeader,nPosDum)
		aSize(aHeader,Len(aHeader)-1)
			
		For nCnt := 1 to Len(aCols)	
			aDel(aCols[nCnt],nPosDum)
			aSize(aCols[nCnt],Len(aCols[nCnt])-1)
		Next
	Endif

	If IsInCallStack("Gpe320Alt")
		For nCnt := 1 to Len(aHeader)	
			If Alltrim(aHeader[nCnt][2]) != "COD" .And. Alltrim(aHeader[nCnt][2]) != "RCC_SEQUEN" 
				Aadd(aAlter119,aHeader[nCnt][2])
			EndIf
		Next
	EndIf
EndIf
	
If cCodigo == "S120"
	If IsInCallStack("Gpe320Alt")
		For nCnt := 1 to Len(aHeader)	
			If Alltrim(aHeader[nCnt][2]) != "COD" .And. Alltrim(aHeader[nCnt][2]) != "RCC_SEQUEN" 
				Aadd(aAlter119,aHeader[nCnt][2])
			EndIf
		Next
	EndIf
EndIf
	
aCols[1][GdFieldPos("RCC_SEQUEN")] := '001'					//-- Inicia Ordem com 1

// Copia o vetor aCols
If nOpcx == 4
	aColsAnt := Aclone(aCols)
EndIf

aColsBkp := Aclone(aCols)
nBkp     := Len(aColsBkp)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Restaura Area e Ordem de Entrada                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aArea )
Return aCols

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp320LinOk³ Autor ³ Natie                 ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function Gp320LinOk(o)
			              
Local lTudoOk  	:= .T.
Local nX		:= 0
Local nPosSeq	:= GdFieldPos("RCC_SEQUEN")
Local nPosCha 	:= GdFieldPos("RCC_CHAVE")
Local nPosFil	:= GdFieldPos("RCC_FIL")   //-- Posicao Campo Filial da tabela no Acols
Local nPosCod	:= GdFieldPos("CODIGO")   //-- Posicao Campo Codigo da tabela no Acols
Local nPosIda	:= GdFieldPos("IDADEATE")   //-- Posicao Campo Descricao da tabela no Acols
Local nUsado	:= Len(aHeader)
Local nUsaCols  := 0
Local cChaveGet	:= ""
Local aCopyCols	:= aClone(aCols)			
Local lEmpty		:= .T.
Local lCriticar := .F.
Local nIndice   :=  0
Local nY        :=  0

nUsaCols  := Len(aCols)                                                        
//-- Salva Chave atual 
cChaveGet	:= cFilRCC+ cCodigo + aCopyCols[ n,nPosFil]+ aCopyCols[n,nPosCha]+ aCopyCols[n,nPosSeq]

//--Verifica se tem alguma coluna preenchida alem da chave
For nX := 1 to len(aCopyCols[n])
    If nX == nPosFil .or. nX == nPosCha .or. nX == nPosSeq .or.;
      (nX ==(nUsado+1) .and. aCopyCols[n,nX]==.F.)  
    	Loop
    EndIf
    
    lEmpty := Empty(aCopyCols[n,nX])
    If !lEmpty	
    	exit
    EndIf	 	
Next

If lEmpty
	Aviso(STR0014,STR0027,{'OK'}) //"Atencao" ##"Preencha os dados da tabela."
	lTudoOk := .F.
Else
	If !IsInCallStack("gp320tudOk") .And. aCopyCols[n,nUsado+1]  = .F. 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Muda a Sequencia da Tabela de acordo com  a chave            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodigo == "S009"
			aSort( aCopyCols,,,{ |x,y,z| x[nPosFil] +x[nPosCha]+x[nPosCod]+x[nPosIda] < y[nPosFil]+y[nPosCha]+y[nPosCod]+y[nPosIda]} )		//-- Ordena para acertar a sequencia
		Else
			aSort( aCopyCols,,,{ |x,y,z| x[nPosFil] +x[nPosCha]+x[nPosSeq] < y[nPosFil]+y[nPosCha]+y[nPosSeq]} )		//-- Ordena para acertar a sequencia
		EndIf
		fPlusSeq(@aCopyCols,cChaveGet,nUsado)
	Endif

	RCB->(DbSetOrder(1))
	RCB->(DbSeek(xFilial("RCB")+cCodigo))
	While RCB->RCB_CODIGO == cCodigo .and. lTudoOk
		
		//-Validacao especial pro Brasil (Beneficios) - Apenas para a Tabela S018
		If cPaisLoc == "BRA"  .And. cCodigo == "S018" .And. aCopyCols[n,4] <= "004"
			If aCopyCols[n,Len(aCopyCols[n])]       //esta deletado
				lTudoOk := .F.
				Aviso(STR0014, STR0115, {"OK"})
				Exit
			EndIf
		EndIf
		
		If !aCopyCols[n,Len(aCopyCols[n])]       //nao eh deletado

			If cPaisLoc == "BRA"  .And. cCodigo == "S119" 
				If !(Alltrim(RCB->RCB_CAMPOS) $ "REND3|ALIQ3|DED3|REND4|ALIQ4|DED4" .And. fDtIR34(aCopyCols[n]) )
					If Empty(aCopyCols[n,Val(RCB->RCB_ORDEM)+3])//coluna esta vazia
								
						lCriticar := .F.
								
						If Len(aHeader) >= ( Val(RCB->RCB_ORDEM)+3 )
									
							If AllTrim( aHeader[Val(RCB->RCB_ORDEM)+3][2] ) == "TPAPD"
								lCriticar := .T.
							EndIf
									
							If lCriticar == .F. .And. AllTrim( aHeader[Val(RCB->RCB_ORDEM)+3][2] ) == "TPCTAPD"
								nIndice := Ascan(aHeader,{|x| AllTrim(x[2]) == "TPAPD"})
										
								If nIndice > 0
									If Alltrim(aCopyCols[n,nIndice]) != "0"
										lCriticar := .T.
									EndIf
								EndIf
							EndIf
									
						EndIf
								
						If lCriticar
							lTudoOk := .F.
							Aviso(STR0014,STR0087+ AllTrim(RCB->RCB_DESCPO) +STR0088,{ "OK" })// "Atencao"###"O campo "###""nao pode estar vazio."
						EndIf
								
					EndIf
				EndIf
			EndIf
					
			If "NAOVAZIO()" $ RCB->RCB_VALID
				If Empty(If(ValType(aCopyCols[n,Val(RCB->RCB_ORDEM)+3]) == "C", AllTrim(aCopyCols[n,Val(RCB->RCB_ORDEM)+3]), aCopyCols[n,Val(RCB->RCB_ORDEM)+3]))
					lTudoOk := .F.
					Aviso(STR0014,STR0087+ RCB->RCB_CAMPOS +STR0088,{"OK"})
				EndIf
			EndIf
			If !Empty( aCopyCols[n,nPosFil] )
				If !ExistCpo("SM0", cEmpAnt + aCopyCols[n,nPosFil] )
					If aScan( aCargFil, {|aCargFil| aCargFil[2] == aCopyCols[n,nPosFil] } ) == 0
						lTudoOk := .F.
						Aviso(STR0014,STR0118,{"OK"}) //Atençäo ! ## "Filial inválida. Verifique o código informado."
						Exit
					EndIf
				EndIf
			EndIf
		EndIf
		
		RCB->(DbSkip())
	EndDo
	If Empty(AcopyCols)
		aCols := {}
		Eval(oGet:oBrowse:badd)
	Else	
		aCols	:= aClone(aCopyCols)
	Endif	
	oGet:oBrowse:nAt 	:= n
	oGet:oBrowse:Refresh(.T.)
	
	If cPaisLoc == "BRA"  .And. cCodigo == "S119"  .And. Type("lFimTdOk") == "L"
	
		If  lTudoOk .And. lFimTdOk 
			nIndice := Ascan(aHeader,{|x| AllTrim(x[2]) == "TPCON"})
			
			If nIndice > 0			
				For nX := 1 to Len(aCopyCols)
					If aCopyCols[nX,nUsado+1]  = .F.  // Linha Incluida/Alterada
						If !Empty (aCopyCols[nX, nIndice ] ) 
							nY += 1
			
							If nY > 1
								Aviso(STR0014, STR0141,{"OK"}) //Atençäo ! ## "Filial inválida. Verifique o código informado."
								lTudoOk := .F.
								Exit
							EndIf
						EndIf
					EndIf
				Next
			EndIf
			
		EndIf
	EndIf
	
EndIf

Return lTudoOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³gp320TudoOk³ Autor ³ Natie                ³ Data ³ 25/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta as getdados dos arquivos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias                                              ³±±
±±³          ³ ExpN1 : Registro                                           ³±±
±±³          ³ ExpN2 : Opcao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA160                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp320tudOk(o)

Local lTudoOk	:= .T.
Private lFimTdOk := .T.

ProcGpe( {|lEnd| lTudoOk := fAuxValid()}, STR0121, "", .F. )//"Atualização no TSA"

Return(lTudoOk)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fAuxValid³ Autor ³ Allyson M              ³ Data ³ 23/12/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a validadao das linhas                            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA320                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAuxValid()
Local lTudoOk	:= .T.
Local nRegs 	:= 0
Local nX		:= 0
Local aColsRCB	:= aClone(aCols)
Local nSavN		:= n

nRegs := Len(aColsRCB)

If Len(aColsRCB) > 0
	GPProcRegua( nRegs/25 )	
	For nX := 1 To nRegs
		If !aColsRCB[nX,Len(aColsRCB[nX])] // Se nao esta Deletado
			If nX == 1 .Or. Mod( nX, 25 ) == 0
				GPIncProc(STR0119 + cValToChar(nX) + STR0120 + cValToChar(nRegs) + ".")//"Validação do registro "##
			EndIf
			n := nX		
			lTudoOk := Gp320LinOk()
			lFimTdOk := Nil//atribui nulo para a variavel evitando que o metodo de validação da linha seja chamado outras vezes, uma vez que o fAuxValid invoca novamente o Gp320LinOk
	
			If !lTudoOk
				Exit
			EndIf
		EndIf
	Next nX
	
EndIf

n := nSavN

Return(lTudoOk)   

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fUseCor  | Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function fUsecor()
	Local aMarks :=	{;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='U'" , "BR_VERDE"	},;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='S'" , "BR_AZUL"	},;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='A'" , "BR_PRETO"	};				
					 }
Return aMarks

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gpe320Leg| Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda de Cores                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea260                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function Gpe320Leg()
	Local aLegenda := {;
				{ "BR_AZUL"  , OemToAnsi( STR0008 ) } ,; //"Tabela Definida Pela Microsiga"
				{ "BR_VERDE" , OemToAnsi( STR0009 ) } ,; //"Tabela Definida Pelo Usuario" 
				{ "BR_PRETO" , OemToAnsi( STR0084 ) }  ; //"Tabela comum a todos os países"
						}

	BrwLegenda(	cCadastro ,	oEmToAnsi(STR0010) , aLegenda )			 //Legenda do Cadastro de Paramentros
Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCopia    | Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³efetua copia do registro atual                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function fCopia(nLin)

Local aCopyTab	:= {}
/*
MsNewGetDados - A variavel n deixa de ser atualizada pelo objeto, o que nos obriga a recuperar o conteudo de oGet:nAT
MSGetDados - A variavel n continua a ser atualizada
*/
IF Empty(nLin)                     	
	nLin := n
ENDIF
//Copia Linha inteira
aCopyTab	:= ( aClone( aCols[ nLin ] ) )
 
Return aCopyTab

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fColar    | Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cola registro na posicao atual                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function fColar(aCopyTab,lLinha,nLin, lMsNewGetDados)
Local nPosSeq

DEFAULT lLinha 	:= .T.
DEFAULT lMsNewGetDados := .F.
/*
MsNewGetDados - A variavel n deixa de ser atualizada pelo objeto, o que nos obriga a recuperar o conteudo de oGet:nAT
MSGetDados - A variavel n continua a ser atualizada
*/
IF Empty(nLin)
	nLin := n
ENDIF

IF !Empty( aCopyTab )
	If  lLinha
		// O tratamento do MsNewGetDados e diferente do MSGetDados 
		IF lMsNewGetDados
			oGet:aCols[nLin] := aClone( aCopyTab )
		ELSE 
			aCols[nLin] := aClone( aCopyTab )
			//Aqui evitaremos que o campo RCC_SEQUEN seja copiado, assim permitir a efetivação da cópia 
			If IsInCallStack("GPEA320")							
				nPosSeq	:= 	GdFieldPos("RCC_SEQUEN")			
				IIF (!EMPTY(nPosSeq),aCols[n,nPosSeq]:='','')			
			End If
			
			
		ENDIF
	Else	
		aCols[nLin,2] := aCopytab[2]
		aCols[nLin,3] := aCopytab[3]
		aCols[nLin,4] := aCopytab[4]
		aCols[nLin,5] := aCopytab[5]
		aCols[nLin,6] := aCopytab[6]
		aCols[nLin,7] := aCopytab[7]
		aCols[nLin,8] := aCopytab[8]
		aCols[nLin,9] := aCopytab[9]
		aCols[nLin,10]:= aCopytab[10] 
    Endif
    oGet:oBrowse:Refresh(.T.)
EndIF

Return (nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fPlusSeq  | Autor ³Natie                  ³ Data ³ 30/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controla a Sequencia de acordo com  a Chave digitada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function fPlusSeq(aAux,cChaveAux,nUsado)

Local cSeq		:= ""  			//-- Variavel sequencia
Local cSeqIni	:= "001"
Local nLin 		:= 0
Local nPosCha 	:= GdFieldPos("RCC_CHAVE") //-- Posicao Campo chave no Acols
Local nPosFil	:= GdFieldPos("RCC_FIL")   //-- Posicao Campo Filial da tabela no Acols
Local nPosSeq	:= GdFieldPos("RCC_SEQUEN")//-- Posicao Campo Sequencia no aCols 
Local nTamChave	:= 0
Local nIniChave := 0 
Local nFimChave := 0

Local aString	:= {}
Local nX

//cChaveGet	:= cFilRCC+ cCodigo + aCopyCols[ n,nPosFil]+ aCopyCols[n,nPosCha]+ aCopyCols[n,nPosSeq]

nTamChave 		:= GetSx3Cache("RCC_FILIAL", "X3_TAMANHO") + GetSx3Cache("RCC_CODIGO", "X3_TAMANHO") + GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO")
For nLin := 1 To Len(aAux)
	cString := cFilRCC+cCodigo + aAux[nLin,nPosFil] + aAux[nLin,nPosCha]
	If Len(cString) > 0 .and. substr(cChaveAux,1,nTamChave) == cString .And.  aAux[nLin,nUsado+1] == .F.
		Aadd(aString,{cString,aAux[nLin,nPosSeq]})
	Else 
		Aadd(aString,{cString,"000"})
	Endif
Next          

nIniChave := GetSx3Cache("RCC_FILIAL", "X3_TAMANHO") + GetSx3Cache("RCC_CODIGO", "X3_TAMANHO") +1
nFimChave := GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO")

//-- procura a ultima sequencia da chave
cSeq	:= aString[Len(aString),2]

nFimChave := GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO") + GetSx3Cache("RCC_SEQUEN", "X3_TAMANHO")
If (nPos:=(Ascan(aAux,{|x| x[1]+x[2]+x[3]= substr(cChaveAux,nIniChave,nFimChave)}))) >0
	If Empty( aAux[nPos][nPosSeq] )
		aAux[nPos][nPosSeq]	:= Soma1(cSeq)
		aSort( aAux,,,{ |x,y,z| x[nPosFil] +x[nPosCha ]+x[nPosSeq] < y[nPosFil]+y[nPosCha]+y[nPosSeq]} )		//-- Ordena para acertar a sequencia
   	EndIF
EndIF
cSeq 	:= "000"	


nFimChave := GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO")
//-- Implementa 001 na sequencia, caso nao tenha Sequencia registrada 
If (  nPos :=(Ascan(aAux,{|x| x[1]+x[2]= substr(cChaveAux,nIniChave,nFimChave).and. x[nUsado+1] = .F.}))  ) > 0 			//procura o registro a ser sequenciada
	For nX := nPos to Len(aAux)
		If aAux[nX,nPosFil]+ aAux[nX,nPosCha]==substr(cChaveAux,nIniChave,nFimChave) .and. aAux[nX,nUsado+1] ==.F.
			cSeq				:= Soma1(cSeq)
			aAux[nX][nPosSeq]	:= cSeq
		EndIF	
	Next	
Endif

aSort( aAux, Nil, Nil, { |x, y, z| x[nPosFil] + SubStr(x[nPosCha], 3, 4) + SubStr(x[nPosCha], 1, 2) + x[nPosSeq] < y[nPosFil] + SubStr(y[nPosCha], 3, 4) + SubStr(y[nPosCha], 1, 2) + y[nPosSeq] } )//-- Ordena para acertar a sequencia
oGet:oBrowse:nAt := n
oGet:oBrowse:Refresh(.T.)
	  
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GPEA320MovºAutor  ³Andreia dos Santos  º Data ³  13/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Movimenta o cursor para nao parar na coluna sequencia       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp320Mov( lMov )
         
Local ni		:= 0.00
Local nPosicao	:= 0.00
Local nPosTip	:= 0.00
Local nStep		:= 0.00
Local nPulos	:= 0.00
Local cCampo	:= cCampo := &(ReadVar())

DEFAULT lMov := .F.

If !lMov
	Return( .T. )
Endif

nPosTip		:= GdFieldPos( "RCC_CHAVE" )
nPosicao	:= GdFieldPos( "RCC_SEQUEN" )
nPosicao ++

nStep  := IF(nPosTip > nPosicao , -1 , 1)
nPulos := Abs( nPosicao - nPosTip )

If nStep > 0
	nPulos --
Else
	If nPostip != Len(aHeader)
		nPulos ++
	Endif
Endif

IF Alltrim(Substr(readvar(),4)) == "RCC_CHAVE"

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Garante o Posicionamento na Coluna Chamadora da Funcao.       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	While oGet:oBrowse:nColPos <> nPosTip
   		  IF oGet:oBrowse:nColPos > nPosTip
			  	oGet:oBrowse:GoLeft()
		  ElseIF oGet:oBrowse:nColPos < nPosTip
				oGet:oBrowse:GoRight()
		  EndIF
	End While

EndIF

For ni := 1 to nPulos
	If nStep > 0
		oGet:oBrowse:GoRight()
	Else
		oGet:oBrowse:GoLeft()
	Endif
Next

IF nPulos <= 0
	oGet:oBrowse:bEditCol:= { || Alwaystrue() }		
EndIF	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFiltroAsMed   ³ Autor: Kelly Soares     ³ Data ³ 02.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o filtro para a consulta "S008" de acordo com o    ³±±
±±³          ³ conteudo do campo TIPO ASS. MEDICA                         ³±±
±±³          ³ 1 = Faixa Salarial ...... Tabela S008                      ³±±
±±³          ³ 2 = Faixa Etaria   ...... Tabela S009	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SXB = grupo "S008"                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fFiltroAsMed()

Local cTabela := If ( Empty(AllTrim(M->RA_TIPAMED)) , ;
				      "XXXX" , ;
 	                  If ( M->RA_TIPAMED == "1" , "S008" , "S009" ) )

Local cFiltro :=  &( "RCC->RCC_CODIGO="+CHR(34)+cTabela+CHR(34) )
    	    	             	             
Return cFiltro

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³07/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA320                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()

Private aRotina := {}    

  	aAdd( aRotina , { STR0002   , 'PesqBrw'    , 0 , 1})   			//'Pesquisar' 
  	aAdd( aRotina , { STR0003   , 'Gpe320Alt'  , 0 , 2})  			//'Visualizar'
  	aAdd( aRotina , { STR0004   , 'Gpe320Aux'  , 0 , 4, , , .T.})  	//'Incluir'
  	aAdd( aRotina , { STR0005   , 'Gpe320Alt'  , 0 , 4})   			//'Alterar' 
  	aAdd( aRotina , { STR0006   , 'Gpe320Exc'  , 0 , 5})  	    	//'Excluir'
  	aAdd( aRotina , { STR0007   , 'Gpe320Leg'  , 0 , 6, ,.F.})		//'Legenda'  
  	
If lPeMenu
	aRotina := ExecBlock("GPE320Menu",.F.,.F. )
Endif

Return aRotina                                 

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ FilterExpr		³Autor³  Tiago Malta      ³ Data ³04/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³     														³
³          ³ 														    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA320                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Function TabFilExpr(Alias,Campo)

Local lValid := .T.

IF !FunName() == "GPEA310M"
	IF MsgYesNo("Deseja Alterar o Filtro?", "Atenção")
		&(Campo) := ALLTRIM(&(Campo))
		&(Campo) := BUILDEXPR(Alias,,&(Campo),,,,,,,,,,) 
	ENDIF
	
	IF SUBSTR(Alias,1,1)='S'
		 IF   AT(Alias, &(Campo) ) >0
				&(Campo) := STRTRAN( &(Campo) , Alias + "->", "")
				&(Campo) := STRTRAN( &(Campo) , SUBSTR(Alias,2,2), ALIAS+"->"+SUBSTR(Alias,2,2) )
		 ELSE
				&(Campo) :=	STRTRAN( &(Campo) , SUBSTR(Alias,2,2) , ALIAS+"->"+SUBSTR(Alias,2,2) )		
		 ENDIF
	ELSE
	     IF   AT(Alias, &(Campo) ) >0
 				&(Campo) := STRTRAN( &(Campo) , Alias + "->", "")
				&(Campo) := STRTRAN( &(Campo) , Alias, ALIAS+"->"+Alias )
	     ENDIF )
 	ENDIF

ENDIF

Return lValid

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Marcelo Silveira    º Data ³  23/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajustes nos dicionarios de dados.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
	Local aCampos 	:= {}
	Local nX
	
	SXB->( DbSetorder(1) )
	
	If SXB->( ! dbSeek( "SX3SRA" ) )	
		aAdd( aCampos, {"SX3SRA", "1", "01", "DB", "Campos do Funcionario",	"Campos del Empleado",	"Employee Fields",	"SX3",						""})
		aAdd( aCampos, {"SX3SRA", "2", "01", "01", "C¾digo",				"Codigo",				"Code",				"",							""})
		aAdd( aCampos, {"SX3SRA", "4", "01", "01", "Campo",					"Campo",				"Field",			"X3_CAMPO",					""})
		aAdd( aCampos, {"SX3SRA", "4", "01", "02", "Descricao",				"Descripción",			"File",				"X3Descric()",				""})
		aAdd( aCampos, {"SX3SRA", "5", "01", "",   "",						"",						"",					"SX3->X3_CAMPO", 			""})
		aAdd( aCampos, {"SX3SRA", "6", "01", "01", "",						"",						"",					"SX3->X3_ARQUIVO == 'SRA'",	""})
			
		For nX := 1 To Len( aCampos )
			SXB->( Reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			SXB->XB_WCONTEM := aCampos[nX, 9]
			SXB->( MsUnlock() )
		Next nX	
	Endif	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Marcelo Silveira    º Data ³  23/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajustes nos dicionarios de dados.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

Local aArea 	:= GetArea()
Local aAreaSX3	:= SX3->( GetArea() ) 

SX3->( dbSetOrder(2)) 
If SX3->( dbSeek("RCB_FILIAL") )
	If AllTrim( SX3->X3_PICTURE ) # '@!'
		Reclock( "SX3", .F.)
			SX3->X3_PICTURE := '@!'
		SX3->(MsUnlock())
	EndIf
EndIf	

If SX3->( dbSeek("RCC_FIL") )
	If AllTrim( SX3->X3_PICTURE ) # '@!'
		Reclock( "SX3", .F.)
			SX3->X3_PICTURE := '@!'
		SX3->(MsUnlock())
	EndIf
EndIf

If SX3->( dbSeek("RCC_FILIAL") )
	If AllTrim( SX3->X3_PICTURE ) # '@!'
		Reclock( "SX3", .F.)
			SX3->X3_PICTURE := '@!'
		SX3->(MsUnlock())
	EndIf
EndIf            

RestArea( aAreaSX3 )
RestArea( aArea )

Return


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ Gpe320Aux		³Autor³  Gustavo M.	      ³ Data ³17/08/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Utilizada para identificar quando é selecionado a opçao de  ³
³          ³incluir    													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA320                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Gpe320Alt													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function Gpe320Aux(cAlias,nReg,nOpcX)

lIncluir := .T.

Return(Gpe320Alt(cAlias,nReg,nOpcX))       

/*{Protheus.doc} gp320DelOk

Funcao que verifica se a linha pode ser deletada
 
@author Allyson Mesashi
@since 24/03/2015
@version P11 R8
@Return lDelOk Retorna se a linha pode ser deletada
*/
Function gp320DelOk()

Local aArea	:= GetArea()
Local aAreaSRV	:= SRV->( GetArea() )
Local cTabs 	:= ""
Local lDelOk 	:= .T.
Local nCod		:= 4

// Esta variavel eh utilizada para nao realizar a mesma validacao de exclusao
// duas vezes sequidas, pois a tela de mensagem aparecia duas vezes
Static __lExeDel	:= .F.

__lExeDel := !__lExeDel

If __lExeDel .And. !aCols[n, Len(aCols[n])]
	If cCodigo == "S016"//Fornecedor assistencia medica
		If fPosTab( "S008", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= "S008"
			lDelOk := .F.			
		EndIf	
		
		If fPosTab( "S009", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S009", "S009" )
			lDelOk := .F.			
		EndIf	
		
		If fPosTab( "S028", aCols[n, nCod], "=", 12 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S028", "S028" )
			lDelOk := .F.			
		EndIf	
		
		If fPosTab( "S029", aCols[n, nCod], "=", 15 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S029", "S029" )
			lDelOk := .F.			
		EndIf	
		
		If fPosTab( "S059", aCols[n, nCod], "=", 14 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S059", "S059" )
			lDelOk := .F.			
		EndIf
		
		If !lDelOk
			Aviso(STR0014, STR0125 + cTabs, {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na(s) tabela(s): "		
		EndIf
	ElseIf cCodigo == "S017"//Fornecedor assistencia odontologica
		If fPosTab( "S013", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S013", "S013" )
			lDelOk := .F.	
		EndIf	
		
		If fPosTab( "S014", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S014", "S014" )
			lDelOk := .F.	
		EndIf	
		
		If fPosTab( "S030", aCols[n, nCod], "=", 12 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S030", "S030" )
			lDelOk := .F.	
		EndIf	
		
		If fPosTab( "S031", aCols[n, nCod], "=", 15 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S031", "S031" )
			lDelOk := .F.	
		EndIf	
		
		If fPosTab( "S060", aCols[n, nCod], "=", 14 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S060", "S060" )
			lDelOk := .F.	
		EndIf	

		If !lDelOk
			Aviso(STR0014, STR0125 + cTabs, {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na(s) tabela(s): "		
		EndIf
	ElseIf cCodigo == "S018"//Fornecedor beneficios
		If fPosTab( "S011", aCols[n, nCod], "=", 6 ) > 0
			lDelOk := .F.
			Aviso(STR0014, STR0125 + "S011", {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na(s) tabela(s): "
		EndIf	
	ElseIf cCodigo == "S020"//Rubrica Homolognet
		SRV->( GetArea() )
		SRV->( dbSetOrder( RetOrdem( "SRV", "RV_FILIAL+RV_HOMOLOG+STR(RV_PERC,7,3)+RV_COD" ) ) )
		If SRV->( dbSeek( xFilial( "SRV", aCols[n, 1] ) + aCols[n, nCod] ) )
			lDelOk := .F.
			Aviso(STR0014, STR0126 + "SRV", {"OK"}) //"Atencao"###"Alteração/Exclusão da rúbrica não permitida pois está em uso na tabela: "
		EndIf
		RestArea( aAreaSRV )	
	EndIf
EndIf

RestArea( aArea )

Return lDelOk

/*{Protheus.doc} gp320CpoOk

Funcao que verifica se o campo pode ser alterado
 
@author Allyson Mesashi
@since 24/03/2016
@version P11 R8
@Return lCpoOk Retorna se o campo pode ser alterado
*/
Function gp320CpoOk()

Local aArea	:= GetArea()
Local aAreaSRV	:= SRV->( GetArea() )
Local cTabs 	:= ""
Local cVar		:= Alltrim( ReadVar() )
Local nCod		:= 4
Local lCpoOk	:= .T.

If ( ( cCodigo $ "S016/S017" .And. cVar == "M->CODIGO" ) .Or. ( cCodigo == "S018" .And. cVar == "M->BRA_S01801" ) .Or. ( cCodigo == "S020" .And. cVar == "M->COD" ) ) .And. !Empty( aCols[n, nCod] )
	If cCodigo == "S016"//Fornecedor assistencia medica
		If fPosTab( "S008", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= "S008"
			lCpoOk := .F.			
		EndIf	
		
		If fPosTab( "S009", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S009", "S009" )
			lCpoOk := .F.			
		EndIf	
		
		If fPosTab( "S028", aCols[n, nCod], "=", 12 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S028", "S028" )
			lCpoOk := .F.			
		EndIf	
		
		If fPosTab( "S029", aCols[n, nCod], "=", 15 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S029", "S029" )
			lCpoOk := .F.			
		EndIf	
		
		If fPosTab( "S059", aCols[n, nCod], "=", 14 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S059", "S059" )
			lCpoOk := .F.			
		EndIf
		
		If !lCpoOk
			Aviso(STR0014, STR0125 + cTabs, {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na(s) tabela(s): "		
		EndIf
	ElseIf cCodigo == "S017"//Fornecedor assistencia odontologica
		If fPosTab( "S013", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S013", "S013" )
			lCpoOk := .F.	
		EndIf	
		
		If fPosTab( "S014", aCols[n, nCod], "=", 13 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S014", "S014" )
			lCpoOk := .F.	
		EndIf	
		
		If fPosTab( "S030", aCols[n, nCod], "=", 12 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S030", "S030" )
			lCpoOk := .F.	
		EndIf	
		
		If fPosTab( "S031", aCols[n, nCod], "=", 15 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S031", "S031" )
			lCpoOk := .F.	
		EndIf	
		
		If fPosTab( "S060", aCols[n, nCod], "=", 14 ) > 0
			cTabs	+= If( !Empty(cTabs), ", S060", "S060" )
			lCpoOk := .F.	
		EndIf	

		If !lCpoOk
			Aviso(STR0014, STR0125 + cTabs, {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na(s) tabela(s): "		
		EndIf
	ElseIf cCodigo == "S018"//Fornecedor beneficios
		If fPosTab( "S011", aCols[n, nCod], "=", 6 ) > 0
			lCpoOk := .F.
			Aviso(STR0014, STR0125 + "S011", {"OK"}) //"Atencao"###"Alteração/Exclusão do fornecedor não permitida pois está em uso na tabela: "
		EndIf	
	ElseIf cCodigo == "S020"//Rubrica Homolognet
		SRV->( GetArea() )
		SRV->( dbSetOrder( RetOrdem( "SRV", "RV_FILIAL+RV_HOMOLOG+STR(RV_PERC,7,3)+RV_COD" ) ) )
		If SRV->( dbSeek( xFilial( "SRV", aCols[n, 1] ) + aCols[n, nCod] ) )
			lCpoOk := .F.
			Aviso(STR0014, STR0126 + "SRV", {"OK"}) //"Atencao"###"Alteração/Exclusão da rúbrica não permitida pois está em uso na tabela: "
		EndIf
		RestArea( aAreaSRV )	
	EndIf
Endif

RestArea( aArea )
	
Return lCpoOk