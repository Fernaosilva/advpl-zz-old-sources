#define Confirma 1
#define Redigita 2
#define Abandona 3
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'GPEA320.CH'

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
±±³Mauricio T  ³14/12/04³      ³Permitir o lancamento nas tabelas de uso  ³±±
±±³            ³        ³      ³do sistema.                               ³±±
±±³Kelly Soares³20/10/05³      ³Inclusao das opcoes DUPLICAR e REAJUSTAR. ³±±
±±³Kelly Soares³03/11/05³      ³Inclusao da opcao IMPRIMIR.			      ³±±
±±³Kelly Soares³30/11/05³      ³Verificar vinculos no RG1 ao alterar ou   ³±±
±±³            ³        ³      ³excluir um registro.                      ³±±
±±³Emerson     ³30/03/06³      ³Permitir alterar valores das tabelas.     ³±±
±±³Luiz Gustavo|04/01/07³Melhor³Inclusao da funcao MenuDef() para versao  ³±± 
±±³      	   ³--------³------³9.12.                                     ³±±
±±³Kelly S.    ³07/03/07³      ³Reordenar aCols apos Aplicar alteracoes.  ³±±
±±³Kelly S.    ³15/03/07³      ³Definir criterio de arredondamento ao     ³±±
±±³            ³        ³      ³efetuar reajuste na tabela.               ³±±
±±³Natie       ³03/03/08³      ³retirada dos testes de MV_MODFOL          ³±±
±±³Erika K.    ³02/06/08³      ³Alteracao dos nomes dos perguntes para com³±±
±±³            ³        ³      ³patibilizar dicionarios Mexico e R 1.2.   ³±±
±±³Kelly       ³30/06/08³------³Funcao Gp310PTG para preencher tabelas    ³±±
±±³            ³        ³      ³padroes de Portugal.                      ³±±
±±³Kelly       ³15/08/08³150587³Funcao Gp310ARG para preencher tabelas    ³±±
±±³            ³        ³      ³padroes da Argentina.                     ³±±
±±³Tiago Malta ³11/11/08³------³Inclusao da funcao TabFilExpr().          ³±±
±±³Tiago Malta ³04/09/09³------³Inclusao Chamada da funcao Gp310ANG().    ³±±
±±³Tiago Malta ³28/04/10³004315³Transferido as rotinas de Carga de Tabelas³±±
±±³            ³        ³ /2010³Auxiliares para o Fonte GPTABCRG().       ³±±
±±³L.Trombini  ³08/09/10³019279³Ajuste devido a erro na reorganizacao da  ³±±
±±³            ³        ³ /2010³sequencia dos parametros                  ³±± 
±±³Christiane V³08/12/10³028181³Inclusao de consistencia de campo com     ³±±
±±³            ³        ³ /2010³NAOVAZIO() na validação                   ³±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data   ³    BOPS/FNC    ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo L.  |07/01/11³00000029735/2010³Ajuste de rotinas dos módulos p/ atender a ³±±  
±±³            ³        ³                ³Nova Interface Totvs 11 utilizando a funcao³±± 
±±³ 		   ³		³				 ³MsAdvSize(p/ flexibilidade da tela de      ³±±
±±³ 		   ³		³				 ³acordo com a resolução). E reescrita das   ³±±
±±³ 		   ³		³				 ³janelas que ainda possuem Barra de botoes, ³±±
±±³ 		   ³		³				 ³para utilizacao da Enchoicebar. 			 ³±±
±±³Ademar Jr.  ³18/04/11³00000009184/2011³-Compatibilizacao com Gestao Corporativa   ³±±
±±³ 		   ³		³				 ³ Funcao fPlusSeq()                         ³±±
±±³Ademar Jr.  ³12/05/11³00000007379/2011³-Compatibilizacao com Gestao Corporativa   ³±±
±±³ 		   ³		³				 ³ Funcao gp320aHead()                       ³±±
±±³Tiago Malta ³08/07/11³00000014528/2011³Alterado as telas para a versao p11.5.     ³±±
±±³Alceu P.    ³13/07/11³00000013955/2011³Ajuste realizado para validar a inclusao.  ³±±
±±³Kelly Soares³27/10/11³     TDUJOF-2011³EQU: Tabelas de layout de arquivo so podem ³±±
±±³            ³        ³                ³ser visualizadas.                          ³±±
±±³Mohanad Odeh³12/12/11³00000030141/2011³Correção de sequenciamento(RCC_SEQUEN) pela³±±
±±³            ³        ³        TEB272  ³funções fColar() e fPlusSeq() e inclusão de³±±
±±³            ³        ³                ³GP320SeqAlfa() para geração de sequência   ³±±
±±³            ³        ³                ³de valores alfanuméricos e correção de     ³±±
±±³            ³        ³                ³preenchimento de valores quando os mesmos  ³±±
±±³            ³        ³                ³excedem o tamanho do campo(fValido())      ³±±
±±³Marcelo F.  ³27/02/12³ARG116RH/REQ008 ³Acerto de sequenciamento(RCC_SEQUEN) quando³±±
±±³            ³        ³                ³existe exclusao de lancamentos.            ³±±   
±±³Raquel Hager³20/03/12³00000006572/2012³Ajuste para visualizacao de consulta padrao³±±
±±³            ³        ³          TERICQ³no campo RCC_FILIAL e substituicao da      ³±± 
±±³            ³        ³                ³funcao TudoOk por gp320TudOk.              ³±±
±±³Raquel Hager³26/03/12³00000006689/2012³Ajuste para exclusao correta dos dados das ³±±
±±³            ³        ³          TERM80³tabelas RCB e RCC.                         ³±± 
±±³Raquel Hager³27/03/12³00000006575/2012³Ajuste da rotina Copiar/Colar para corret  ³±±
±±             ³        ³          TERIFM³gravacao dos dados.                        ³±± 
±±³Raquel Hager³16/04/12³00000008461/2012³Ajuste das rotinas Copiar/Colar para corre ³±±
±±³            ³        ³          TETIK4³ta gravacao dos dados quando alias RG1 -   ³±±     
±±³            ³        ³                ³Lancamentos Fixos.                         ³±± 
±±³Raquel Hager³25/04/12³00000006852/2012³Alteracao na funcao gp320LinOk para utiliza³±±
±±³            ³        ³          TERQB2³cao do campo RCB_DESPO para mensagem de    ³±±     
±±³            ³        ³                ³aviso.                      				 ³±±
±±³Glaucia M.  ³08/05/12³00000010222/2012³Exclusao não apresenta tela, qdo item cria-³±±
±±³            ³        ³          TEWCJ3³do por sistema. Funcao Duplicar e Replicar ³±±     
±±³            ³        ³                ³ajustada. SetKeys ajuste. Retirada a opçao ³±±
±±³            ³        ³                ³Imprimir, pois a mesma é atendida em 		 ³±±
±±³            ³        ³                ³Consultas Genéricas. 						 ³±±  
±±³Raquel Hager³05/05/12³00000013913/2012³Ajuste na funcao fValido para correta vali-³±±
±±³            ³        ³          TFBUX3³cao de estouro de picture.			     ³±±
±±³Glaucia M.  ³04/01/13³00000000245/2013³Verificacao se o RHUPMOD 207 foi executado ³±±
±±³            ³        ³          TGBZB0³na localização Argentina.                  ³±±     
±±³Fabio G.    ³16/05/14³00000012632/2014³Ajuste na funcao GP320GRAVA para gravar in-³±±
±±³            ³        ³          TPJSJC³clusao e alteracao corretamente e ajuste na³±±     
±±³            ³        ³                ³ funcao fPlusSeq p/ gerar sequencia correta³±±
±±³Alf. Medrano³26/03/15³00000008265/2015³Se modifica la forma de excluir registros  ³±±
±±³            ³        ³          TRYVWI³de RCC, tomando el regno, anteriormente no ³±±     
±±³            ³        ³                ³ borraba los registros por la duplicidad de³±±
±±³            ³        ³                ³ de la secuencia. gp320Grava()             ³±±
±±³Claudinei S.³09/03/16³          TUKDRN³Ajuste na funcao GP320GRAVA para gravar    ³±±
±±³            ³        ³                ³corretamente quando o campo for do tipo    ³±±     
±±³            ³        ³                ³data e seu conteudo estiver vazio.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA320()
Local   aArea		:= GetArea()
Local   aAreaRCB	:= RCB->(GetArea())
Local   aAreaRCC	:= RCC->(GetArea())
Local 	cMsgDic		:= ""					//Mensagem para validacao de dicionario de dados

Private cCodigo 	:= CriaVar("RCB_CODIGO")
Private cDescri		:= CriaVar("RCB_DESC")
Private cFiltraRCC					//Variavel para filtro
Private aIndexRCB	:= {}			//Variavel Para Filtro
Private oBar, oBtOk, oBtCan
Private oBtnCop, oBtnPas, oBtnCalc, oBtnHlp, oBtnPrn, oBtnAplica, oBtnDupl, oBtnReaj, oBtnAg, oBtnPesq, oBtOrder, oBtnImp
Private nP := 0 
Private aButtons := {}
Private lGpea320Inc := .F.

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se há ataulizações necessarias para o ambiente em uso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
fChkUpd( @cMsgDic )
If !Empty(cMsgDic)
	MsgAlert( cMsgDic ) 
	Return()
EndIf

If Gp310ModComp("RCB")

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Cria e preenche tabelas auxiliares.                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	GpTABCRG()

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
	GpIniTab()	

	dbSelectArea("RCB")
	dbSeek(xFilial("RCB"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltraRCB	:=	'RCB_ORDEM == "01"'
	cFiltraRh	:= CHKRH("GPEA320","RCC","1")
	If !Empty(cFiltraRh)
		cFiltraRCB := cFiltraRCB + ".And." + cFiltraRh
	EndIf
	bFiltraBrw 	:= {|| FilBrowse("RCB",@aIndexRCB,@cFiltraRCB) }
	Eval(bFiltraBrw)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(06,01,22,75,'RCB',, , , , , fUseCor(), , , ,{|| TmBrowse(GetObjBrow())})
	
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

Local   aArea		:= GetArea()
Local   aKeys		:=GetKeys() 
Local	nOpca		:= 0
Local 	nCnt		:= 0
Local   aAreaRCC	:= RCC->( GetArea() )
Local   aAreaRCB	:= RCB->( GetArea() )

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

Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}

//-- Cria variaveis
Private cFilTab 	:= CriaVar("RCC_FIL")  
Private cChavRCC	:= CriaVar("RCC_CHAVE")

Private nOpcao 		:= nOpcx
Private oGeT
Private oCodigo, oDescri, oFil, oChave
Private oGroup1, oGroup2
Private oFont1, oFont2

//Private oMain
Private aVisual	
Private aAntes  

Private aColsBkp 
Private nBkp

nBkp := 0
aHeader := {} 
aColsBkp := {}
aVisual	:= {}  
aAntes	:= {} 
aColsBkp := {}   
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

cCodigo		:= RCB->RCB_CODIGO
cDescri		:= RCB->RCB_DESC

If cPaisLoc == "EQU"
	If ( nOpcx = 4 .or. nOpcx = 5 ) .and. ( AllTrim(cCodigo) $ "S022/S023" )
		MsgInfo( oEmToAnsi(STR0090) , oEmToAnsi(STR0014) ) 
		nOpcx	:= 2
	Endif
Endif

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
	
	aHeader	:= gp320aHead(a320nField,cAlias)  										// Array contendo header
	If Empty(aHeader)
		Exit
	EndIf
	aCols	:= gp320aCols(a320nField,cAlias,cCond,cChave,nOpcx,@aColsRec,@aColsAnt)	// Array contendo aCols
	

	IF nOpcx==3 .and.  ( Type("n") != "U" )
		n := 1
	EndIF

	DEFINE FONT oFont  NAME "Arial" SIZE 0,-11 BOLD

	SetaPilha()

	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi( cCadastro ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

		@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup1 TO aObjSize[1,3] ,aObjSize[1,4]*0.20 LABEL OemToAnsi(STR0011) OF oDlgMain PIXEL // "Codigo da Tabela:"
		oGroup1:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.21 GROUP oGroup2 TO aObjSize[1,3] ,aObjSize[1,4] LABEL OemToAnsi(STR0012) OF oDlgMain PIXEL			// "Descricao"
		oGroup2:oFont:= oFont

		@ aObjSize[1,1]+10 , aObjSize[1,2]+10 SAY cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.21+10 SAY cDescri SIZE 120,10 OF oDlgMain PIXEL FONT oFont 

		oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4], nOpcx,"gp320LinOk","gp320TudOk",,If(nOpcx=2 .Or. nOpcx=5,Nil,.T.),,,,999999)
		oGet:lf3Header := .T.																																	//Habilita o uso da Consulta F3 na GetDados

	 	bSet15 := { || nOpca := 1, If(gp320TudOk(oGet),oDlgMain:End(),nOpca:=0)}		
		bSet24 := { || 	RestKeys(aKeys,.T.), oDlgMain:End()}
		fChoBar320(oDlgMain,,,nOpcx)
		
	ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain, bSet15, bSet24, NIL, aButtons) CENTERED
	SetaPilha()

	IF nOpcA == Redigita
		Return
	ELSEIF nOpcA == Confirma .And. nOpcx # 2
		Begin Transaction
			//--Gravacao
			gp320Grava(cAlias,nOpcx,if(nOpcx = 4,aColsRec,""),if(nOpcx = 4,aColsAnt,""))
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
Local aKeys			:=GetKeys() 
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
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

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
	Return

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
aHeader := {}
aHeader	:= gp320aHead(a320nField,cAlias)  										// Array contendo cabecalho
If Empty(aHeader)
	Return
EndIf
aCols	:= gp320aCols(a320nField,cAlias,cCond,cChave,nOpcx,@aColsRec,@aColsAnt)	// Array contendo aCols 

	
DEFINE FONT oFont  NAME "Arial" SIZE 0,-11 BOLD

SetaPilha()

	DEFINE MSDIALOG oDlgMain TITLE OemToAnsi( cCadastro ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

		@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup1 TO aObjSize[1,3] ,aObjSize[1,4]*0.20 LABEL OemToAnsi(STR0011) OF oDlgMain PIXEL // "Codigo da Tabela:"
		oGroup1:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.21 GROUP oGroup2 TO aObjSize[1,3],aObjSize[1,4] LABEL OemToAnsi(STR0012) OF oDlgMain PIXEL			// "Descricao"			
		oGroup2:oFont:= oFont

		@ aObjSize[1,1]+10 , aObjSize[1,2]+10 SAY cCodigo SIZE 050,10 OF oDlgMain PIXEL FONT oFont
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.21+10 SAY cDescri SIZE 120,10 OF oDlgMain PIXEL FONT oFont 
		
		//--oGetDados := MsGetDados():New(nT,nL, nB, nR ,nOpc ,cLinhaOk   ,cTudoOk   ,cIniCpos ,lDeleta ,aAlter      ,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas ,cDelOk,oWnd)
		oGet := MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,"",,,,,,,999999) 

		bSet15 := { || nOpca := 1,RestKeys(aKeys,.T.),oDlgMain:End(),.F.}
		bSet24 := { || RestKeys(aKeys,.T.), oDlgMain:End()}
		
		fChoBar320(oDlgMain,,,nOpcx)
	ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain, bSet15, bSet24, NIL, aButtons) CENTERED    

SetaPilha()

If nOpcA == Confirma  .and. nOpcx = 5  //-- Confirma Exclusao 
	Begin Transaction  
	// Exclusao na RCC
		dbSelectArea( "RCB" )
		dbSetOrder(1)   
		If dbSeek( cFilRCB + cCodigo )
			While cFilRCB + cCodigo == RCC->RCC_FILIAL+RCC->RCC_CODIGO .And. !Eof()
				RecLock("RCB",.F.,.T.)
				dbDelete()
				MsUnlock()
				DbSkip()
			EndDo
		EndIf
	// Exclusao na RCC
		dbSelectArea( "RCC" )
		dbSetOrder(1)   
		If dbSeek( cFilRCB + cCodigo )
			While cFilRCB + cCodigo == RCC->RCC_FILIAL+RCC->RCC_CODIGO .And. !Eof()
				RecLock("RCC",.F.,.T.)
				dbDelete()
				MsUnlock()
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function gp320Grava(cAlias,nOpcx,aColsRec,aColsAnt)

Local nPosCha 	:= 	GdFieldPos("RCC_CHAVE")        
Local nPosFil	:= 	GdFieldPos("RCC_FIL")     
Local nPosSeq	:= 	GdFieldPos("RCC_SEQUEN")
Local nMaxArray	:=	Len(aHeader)
Local nTamSeq   :=  TamSX3( "RCC_SEQUEN")[1]
Local nSeq		:=  0
Local xConteudo	:= 	""   
Local nX 		:= 	0
Local nY 		:= 	0
Local nTamAnt	:= Len(aColsAnt)
Local nCntDel 	:= 	0
Local lTudoIgual

nUsado 	:= Len(aHeader) 

dbSelectArea(cAlias)         

If len(aColsRec) <> 0
	For nX	:=	1 to Len(aCols)
		lTudoIgual := .T.
		If nX <= nTamAnt 
			For nY := 1 To Len(aHeader)
				If aCols[nX,nY] # aColsAnt[nX,nY]
					lTudoIgual := .F.
					Exit
				Endif
			Next nY
		Else		                 
			lTudoIgual := .F.
		EndIf	
		If lTudoIgual .And. aCols[nX,nUsado+1] = .F.
			Loop
		Endif
		/*
		If dbSeek(xFilial("RCC")+cCodigo+aCols[nX,nPosFil]+RCC->RCC_CHAVE+Alltrim( aCols[nX,nPosSeq] )  )
			RecLock(cAlias,.F.)
		Else
			RecLock(cAlias,.T.)
		Endif
		*/
		
		If aScanX( aColsRec, { |X,Y|  y == nX}) != 0
			dbgoto(aColsRec[nX])
			RecLock(cAlias,.F.)
		Else
			RecLock(cAlias,.T.)
		Endif
		
		If aCols[nX,nUsado+1] = .T.
			nCntDel ++
			dbDelete( )
		Else
			RCC->RCC_FILIAL 	:= xFilial(cAlias)
			RCC->RCC_CODIGO 	:= cCodigo
			RCC->RCC_CHAVE		:= substr(aCols[nX,nPosCha],3,4) + substr(aCols[nX,nPosCha],1,2)
			RCC->RCC_FIL  		:= aCols[nX,nPosFil]
			RCC->RCC_SEQUEN		:= aCols[nX,nPosSeq]
			//-- Grava  os Campos definidos no RCB no campo RCC_CONTEU
			For ny := 4 To nMaxArray
				cCampo    := Trim(aHeader[nY][2])
				If a320Transf(aCols[nX,nY],aHeader[nY][8],aHeader[nY][4],aHeader[nY][5]) == "  /  /    " 
					xConteudo += Space(8)
				Else 
					xConteudo += a320Transf(aCols[nX,nY],aHeader[nY][8],aHeader[nY][4],aHeader[nY][5])
				EndIf
			Next ny
			//-Nao permite alterar a Descricao dos Fornecedores 001 a 004, da tabela S018
			RCC->RCC_CONTEU := xConteudo
			//-- Reinicia variavel
			xConteudo	:= ""
			RCC->(MsUnlock())
		EndIf	
	Next nX
Else
	gp320GRINC( cAlias ,1 )
Endif
	
If nCntDel > 0
	//Reordena sequencia da tabela atualizada.
	Begin Transaction
		dbSelectArea( cAlias )
		dbSetOrder(1)
		If dbSeek( xFilial(cAlias) + cCodigo )
			While xFilial(cAlias) + cCodigo == RCC->RCC_FILIAL+RCC->RCC_CODIGO .And. !Eof()
	 		    RecLock(cAlias,.F.)
			    nSeq ++
			    Replace RCC->RCC_SEQUEN With StrZero(nSeq,nTamSeq)
				MsUnlock()
				
				DbSkip()
			EndDo
		EndIf
	End Transaction
Endif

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

Local aArea		:= GetArea()                                                     
Local aRetorno 	:= {}				// Array de retorno
Local aExclRCB  := { 'RCB_FILIAL','RCB_CODIGO','RCB_DESC'} 	// Array de exclusao de campos
Local aExclRCC	:= { 'RCC_FILIAL','RCC_CODIGO','RCC_CONTEU'}
Local cValid

Private aHeader:={} , nUsado :=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array dos campos do arquivo de pesquisa.							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx2")
dbSeek(cAlias)        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array dos campos do arquivo de pesquisa.							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( 'SX3' )
dbSeek( 'RCC' )
Do While !Eof() .and. ( x3_arquivo == 'RCC' )
	If x3uso(x3_usado) .AND. cNivel >= x3_nivel .and.;
		ASCAN(aExclRCC,{ |x| x == Trim(x3_campo) } ) == 0
	
		nUsado ++
		Aadd(aHeader,{ TRIM(x3Titulo()), x3_campo  , x3_picture,;
							x3_tamanho , x3_decimal, x3_valid  ,;
							x3_usado   , x3_tipo   , x3_F3,;
							x3_context } )
		If alltrim(x3_campo) =="RCC_CHAVE"      
			cValid := alltrim(aHeader[len(aHeader),6])
			aHeader[len(aHeader),6] := if(!empty(cValid),cValid+" .and. ",cValid)+ "Gp320Mov( .T. )"
		EndIf	
	EndIf		
	dbSkip()
EndDo

dbSelectArea("RCB")
dbSetOrder(1)
If !dbSeek(xFilial(cAlias) + cCodigo,.F.)
	MsgAlert(OemToAnsi(STR0089), OemToAnsi(STR0083))	//-"Nao existe esta tabela para a Empresa/Un.Negocio/Filial selecionada !"###"Atenção"
	aHeader := {}
EndIf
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

Private nUsado	:= Len(aheader)
Private aCols	:={}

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

ElseIf nOpcx = 3

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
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
Local nUsado	:= Len(aHeader)
Local nUsaCols  := 0
Local cChaveGet	:= ""
Local aCopyCols	:= aClone(aCols)			
Local lEmpty		:= .T.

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

	If aCopyCols[n,nUsado+1]  = .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Muda a Sequencia da Tabela de acordo com  a chave            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		aSort( aCopyCols,,,{ |x,y,z| x[nPosFil] +x[nPosCha ]+x[nPosSeq] < y[nPosFil]+y[nPosCha]+y[nPosSeq]} )		//-- Ordena para acertar a sequencia
		fPlusSeq(@aCopyCols,cChaveGet,nUsado)

		RCB->(DbSetOrder(1))
		RCB->(DbSeek(xFilial("RCB")+cCodigo))
		While RCB->RCB_CODIGO == cCodigo .and. lTudoOk
			If !aCopyCols[n,Len(aCopyCols[n])]       //nao é deletado
				If "NAOVAZIO" $ RCB->RCB_VALID
					If Empty(aCopyCols[n,Val(RCB->RCB_ORDEM)+3])
						lTudoOk := .F.
						Aviso(STR0014,STR0087+ RCB->RCB_DESCPO +STR0088,{"OK"})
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

	Else

   	  	fPlusSeq(@aCopyCols,cChaveGet,nUsado)

		If Empty(AcopyCols)
			aCols := {}
			Eval(oGet:oBrowse:badd)
		Else	
			aCols	:= aClone(aCopyCols)
		Endif	                  	

		oGet:oBrowse:nAt 	:= n
		oGet:oBrowse:Refresh(.T.)
		fAtualizaBkp2()

		SX3->( DbSelectArea("SX3") )
		SX3->( DbSetOrder(1) )
		If SX3->( DbSeek("RG1") )

   			If !fExcluirOk2()
				aCols[n,nUsado+1] := .F.
				lTudoOk := .F.
				Alert(STR0076)  // ###"Exclusao negada. Existe um ou mais lançamentos fixos para esta Tabela, Linha e Coluna."
			Endif		

		Endif
	Endif

	oGet:oBrowse:nAt 	:= n
	oGet:oBrowse:Refresh(.T.)
	
EndIf              

If lTudoOk == .T.
	lGpea320Inc := .T.
Endif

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
                   
Local lTudoOk  := .T.

lTudoOk := Gp320LinOk()
Return lTudoOk



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FchoBar320³ Autor ³R.H.-Natie             ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ carrega abuttons, para enchoicebar						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FchoBar320(oDlg,cGrupos,lEnable,nOpcx)

Local bCopy		:= { || NIL }			//-- Botao Copiar
Local bPaste	:= { || NIL }			//-- Botao Colar 
Local bReOrder	:= { || NIL }
Local bDuplicar	:= { || Duplicar() }
Local bReaj		:= { || Reajustar() }
Local bPesq		:= { || Pesq() }
Local bAplicar  := { || Aplicar(aCols) }
Local aCopyTab	:= {}
  
DEFAULT lEnable		:= .T.

aButtons	:= {}
If nOpcx == 4 .or. nOpcx == 3
	bReOrder := { || fReorder() }
	
	aAdd(aButtons, { NIL, { || Eval( bReOrder )  } ,  OemToAnsi(STR0068) } )// Atualizar
	SetKey( VK_F8 , bReOrder )   
Endif                
	
IF nOpcx == 4

	aAdd(aButtons, { NIL, { || Eval( bDuplicar )  } ,  OemToAnsi(STR0034)  } )//"Duplicar" 
	
	aAdd(aButtons, { NIL, { || Eval( bReaj )  } ,  OemToAnsi(STR0041) } )//"Reajustar"
	
Endif	

IF nOpcx == 2 .or. nOpcx == 4
	aAdd(aButtons, { NIL, { || Eval( bPesq )  } ,  OemToAnsi(STR0064) } )//"Pesquisar"
Endif	

IF ( lEnable ) .AND. (nOpcx == 3 .OR. nOpcx == 4)
	bCopy		:= { || aCopyTab := fCopia(oGet:oBrowse:nAt) }
	bPaste		:= { || fColar( aCopyTab , .T.,oGet:oBrowse:nAt,.f.) }

	aAdd(aButtons, { NIL, { || Eval( bCopy )  } ,  OemToAnsi(STR0016)} )// "Copiar"
	SetKey( VK_F4 , bCopy )

	If Empty(aCopyTab)
		aAdd(aButtons, { NIL, { || Eval( bPaste )  } ,  OemToAnsi(STR0017) } )//"Colar"
		SetKey( VK_F5 , bPaste ) 
	EndIf 
EndIf

IF nOpcx == 3
	aAdd(aButtons, { NIL, { || Eval( bAplicar )  } ,  OemToAnsi(STR0044) } )//"Aplicar"
Endif

Return Nil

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

Local aMarks := {}

aMarks	:=	{	                                    	 	 ;
				{ "Substr(RCB->RCB_CODIGO,1,1)=='U'" , "BR_VERDE"	}	,;
				{ "Substr(RCB->RCB_CODIGO,1,1)$'S*G'", "BR_AZUL"	}	 ;
			 }

Return( aClone( aMarks ) )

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

Local aLegenda	:= {}

aLegenda := {;
				{ "BR_AZUL"  , OemToAnsi( STR0008 ) } ,; //"Tabela Definida Pela Microsiga"
				{ "BR_VERDE" , OemToAnsi( STR0009 ) }  ; //"Tabela Definida Pelo Usuario" 
			}

BrwLegenda(	cCadastro ,	oEmToAnsi(STR0010) , aLegenda )			 //Legenda do Cadastro de Paramentros
Return( NIL )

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

If Empty(nLin)
   nLin := n  
EndIf   
// O tratamento do MsNewGetDados e diferente do MSGetDados 
//Copia Linha inteira        
If AllTrim(Upper(oGet:cClassName)) == "MSGETDADOS"
   aCopyTab := ( aClone ( aCols[nLin] ) )
Else
   aCopyTab := ( aClone ( oGet:aCols[ nLin ] ) )  
EndIf


Return aCopyTab

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fColar    | Autor ³Mohanad Odeh           ³ Data ³12/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cola registro na posicao atual                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function fColar(aCopyTab,lLinha,nLin, lMsNewGetDados)
Local cSeq	:= ""
Local aAux	:= aClone(aCols)
Local nPosSeq
Local nPosCha 
Local nPosFil	
Local cChaveGet	:= ""
Local nTamAux	
Local nTCpoFil	
Local nTCpoCha
Local aString	:= {}
Local nX := 0     
Local aCampos := {"RCC_SEQUEN","RCC_CHAVE","RCC_FIL"}
Local lRCC   := .F.                                                
Local nPos1:= aScan(aHeader,{|x| AllTrim(x[2]) == aCampos[1]}) 
Local nPos2:= aScan(aHeader,{|x| AllTrim(x[2]) == aCampos[2]})
Local nPos3:= aScan(aHeader,{|x| AllTrim(x[2]) == aCampos[3]})  
Local nTamSeq 
Local nSeq  

If(nPos1 <> 0 .and. nPos2 <> 0 .and. nPos3 <> 0, lRCC := .T., lRCC) 

DEFAULT lLinha 	:= .T.
DEFAULT lMsNewGetDados := .F.
/*
MsNewGetDados - A variavel n deixa de ser atualizada pelo objeto, o que nos obriga a recuperar o conteudo de oGet:nAT
MSGetDados - A variavel n continua a ser atualizada
*/
If Empty(nLin)
	nLin := n
ENDIF  

If (lRCC)   
	nPosSeq	:= GdFieldPos("RCC_SEQUEN")
	nPosCha := GdFieldPos("RCC_CHAVE")
	nPosFil	:= GdFieldPos("RCC_FIL")   //-- Posicao Campo Filial da tabela no Acols 
	nTamAux	:= Len(cFilRCC + cCodigo)  
	nTCpoFil	:= aHeader[nPosFil][4]  
	nTCpoCha	:= aHeader[nPosCha][4]
	If !Empty(aCopyTab)
		// Chave da sequência
		cChaveGet	:= cFilRCC+ cCodigo + aCopyTab[nPosFil]+ aCopyTab[nPosCha]+ aCopyTab[nPosSeq]
		// Cria array(aString) com registros que tenham a mesma chave para obter a sequência
		For nx := 1 To Len(aAux)
			cString := cFilRCC+ cCodigo+ aAux[nx,nPosFil]+ aAux[nx,nPosCha]
	
			If Len(cString) > 0 .And. !Empty(aAux[nx,nPosSeq]) .And. ;
				Substr(cChaveGet,01,(nTamAux+nTCpoFil+nTCpoCha)) == cString
				Aadd(aString,{cString,aAux[nx,nPosSeq]})
			Endif
		Next
	
		If !Empty(aString)
			cSeq:= GP320SeqAlfa(aString[Len(aString)][2])
		EndIf
	
		aCopyTab[nPosSeq] := cSeq
	EndIf 
EndIf           

If(Upper(FunName()) == "GPEA550") // Atualiza ordem alias RG1 - Lancamentos Fixos	
	nTamSeq   :=  TamSX3( "RG1_ORDEM")[1]  	
	nSeq      := Val(oGet:aCols[Len(oGet:aCols)-1][2])+1		
	aCopyTab[2] := StrZero(nSeq,nTamSeq)  
EndIf 

If !Empty(aCopyTab)  
	If  lLinha
		// O tratamento do MsNewGetDados e diferente do MSGetDados
		IF lMsNewGetDados
			oGet:aCols[nLin] := aClone( aCopyTab )
		ELSE
			For nX := 1 To Len( aHeader )
				aCols[nLin, nX] := aCopyTab[nX]	
			Next nX 
		ENDIF
	Else
		For nX := 1 To Len( aHeader )
			aCols[nLin, nX] := aCopyTab[nX]	
		Next nX 	
    Endif       
    n := nLin
    oGet:lNewLine := .F.
    oGet:lEditLine := .T.
    oGet:oBrowse:Refresh(.T.)
EndIF

Return (nil)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fReorder  | Autor ³Mauricio Takakura      ³ Data ³29/08/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reordenar os Registros da Tabela                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function fReorder()

Local nPosCha 	:= GdFieldPos("RCC_CHAVE") //-- Posicao Campo chave no Acols
Local nPosFil	:= GdFieldPos("RCC_FIL")   //-- Posicao Campo Filial da tabela no Acols
Local nPosSeq	:= GdFieldPos("RCC_SEQUEN")//-- Posicao Campo Sequencia no aCols 

aSort( aCols,,,{ |x,y,z| x[nPosFil] + Right(x[nPosCha],4) + Left(x[nPosCha],2) +x[nPosSeq] < y[nPosFil] + Right(y[nPosCha],4) + Left(y[nPosCha],2) +y[nPosSeq]} )		//-- Ordena para acertar a sequencia

oGet:oBrowse:nAt := n
oGet:oBrowse:Refresh(.T.)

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
Function  fPlusSeq(aAux,cChaveAux,nUsado)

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
	cString :=  cFilRCC+cCodigo + aAux[nLin,nPosFil] + aAux[nLin,nPosCha]
	If Len(cString) > 0 .and. Alltrim(cString) $ substr(cChaveAux,1,nTamChave)
		Aadd(aString,{cString,aAux[nLin,nPosSeq]})
	Endif
Next          

nIniChave := GetSx3Cache("RCC_FILIAL", "X3_TAMANHO") + GetSx3Cache("RCC_CODIGO", "X3_TAMANHO") +1
nFimChave := GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO")
If (nPos:=(Ascan(aAux,{|x| x[1]+x[2]= substr(cChaveAux,nIniChave,nFimChave)}))) >0
	//-- procura a ultima sequencia da chave
	For nLin := nPos to len(aString)
		If aAux[nLin,nPosFil]+ aAux[nLin,nPosCha]==substr(cChaveAux,nIniChave,nFimChave) .and. aAux[nLin,nUsado+1] == .F.
			cSeq	:= aString[nLin,2]
		Endif
	Next nLin
EndIF

nFimChave := GetSx3Cache("RCC_FIL", "X3_TAMANHO") + GetSx3Cache("RCC_CHAVE", "X3_TAMANHO") + GetSx3Cache("RCC_SEQUEN", "X3_TAMANHO")
If (nPos:=(Ascan(aAux,{|x| x[1]+x[2]+x[3]= substr(cChaveAux,nIniChave,nFimChave)}))) >0
	If Empty( aAux[nPos][nPosSeq] )
		aAux[nPos][nPosSeq]	:= Soma1(cSeq)
	   //	aSort( aAux,,,{ |x,y,z| x[nPosFil] +x[nPosCha ]+x[nPosSeq] < y[nPosFil]+y[nPosCha]+y[nPosSeq]} )		//-- Ordena para acertar a sequencia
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

//aSort( aAux,,,{ |x,y,z| x[nPosFil] +x[nPosCha ]+x[nPosSeq] < y[nPosFil]+y[nPosCha]+y[nPosSeq]} )		//-- Ordena para acertar a sequencia
oGet:oBrowse:nAt := n
oGet:oBrowse:Refresh(.T.)
	  
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp320GRINC³ Autor ³ Andreia dos Santos    ³ Data ³ 11.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os registros Incluidos na GetDados                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPA320GRAVA                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function gp320GRINC( cAlias , nIniciar )

Local nX 		:= 	1
Local nY
Local nPosCha 	:= 	GdFieldPos("RCC_CHAVE")        
Local nPosFil	:= 	GdFieldPos("RCC_FIL")     
Local nPosSeq	:= 	GdFieldPos("RCC_SEQUEN")
Local nMaxArray	:=	Len(aHeader)
Local cCampo
Local xConteudo	:= 	""

For nX	:=	nIniciar TO Len(aCols)
	If aCols[nX,nUsado+1]  = .F.
		RCC->( RecLock(cAlias,.T.,.T.) )			//Inclusao
		RCC->RCC_FILIAL 	:= xFilial(cAlias)
		RCC->RCC_CODIGO 	:= cCodigo
		RCC->RCC_CHAVE		:= substr(aCols[nX,nPosCha],3,4) + substr(aCols[nX,nPosCha],1,2)
		RCC->RCC_FIL  		:= aCols[nX,nPosFil]
		RCC->RCC_SEQUEN		:= aCols[nX,nPosSeq]
		For nY := 4 To nMaxArray
			cCampo    := Trim(aHeader[nY][2])
			xConteudo += a320Transf(aCols[nX,nY],aHeader[nY][8],aHeader[nY][4],aHeader[nY][5])
		Next nY 
		RCC->RCC_CONTEU := xConteudo
		
		xConteudo	:= ""
		RCC->( MsUnlock() )
	EndIf	
Next nX

Return Nil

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Duplicar  ºKelly  ³                    º Data ³  20/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Duplicar uma tabela ja existente                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpea320                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Duplicar()

Local aKeys		:=GetKeys() 
Local nX, nY
Local oDlg              
Local oFont1

// variaveis para controle de coordenadas da janela //
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}
Local aObjCoords		:= {}

Local bSet15		:= { || NIL }		// Bloco com as validacoes do botao OK
Local bSet24		:= { || NIL }		// Bloco com as validacoes do botao Cancelar   

Local cConsPad      := "XM0"            // Consulta padrao do campo RCC_FILIAL

Private lChkBox1 := .F.
Private oChkBox1, oNovaFilOrig, oNovoMesAnoOrig, oFilDest, oMesAnoDest
Private cNovaFilOrig
Private cNovoMesAnoOrig
Private cFilOrig	:= CriaVar("RCC_FILIAL")
Private cMesAnoOrig	:= CriaVar("RCC_CHAVE")
Private cFilDest 	:= CriaVar("RCC_FILIAL")
Private cMesAnoDest := CriaVar("RCC_CHAVE")

cFilOrig 		:= aCols[n][1]
cMesAnoOrig 	:= aCols[n][2]
cNovaFilOrig 	:= cFilOrig
cNovoMesAnoOrig := cMesAnoOrig

FiltraDados(cFilOrig,cMesAnoOrig)

oGet:Goto(1)
oGet:oBrowse:Refresh(.T.)

	DEFINE FONT oFont1  NAME "Arial" SIZE 0,-13
	DEFINE FONT oFont2  NAME "Arial" SIZE 0,-13 BOLD
	DEFINE FONT oFont3  NAME "Arial" SIZE 0,-11
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]		:=	460 //horizontal
	aAdvSize[3]		:=	230 // LARGURA
	aAdvSize[4]		:=	130  // ALTURA	
	aAdvSize[6]		:=  250 //Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 070 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
 
    DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0035) OF GetWndDefault() STYLE DS_MODALFRAME PIXEL  //"Manutencao de Tabelas"

   		@aObjSize[1,1],aObjSize[1,2] TO aObjSize[1,3],aObjSize[1,4] LABEL OemToAnsi(STR0039) OF oDlg PIXEL //"Origem"
		
		@aObjSize[1,1]+10,aObjSize[1,2]+5 SAY OemToAnsi(STR0037) SIZE 030,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE	//"Filial:"
		@aObjSize[1,1]+10,aObjSize[1,2]+50 SAY cFilOrig SIZE 030,007 OF oDlg  PIXEL FONT oFont2 COLOR CLR_BLUE	
				
		@aObjSize[1,1]+10,aObjSize[1,2]+100  SAY OemToAnsi(STR0038) SIZE 033,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE	//"Mes/Ano:"
		@aObjSize[1,1]+10,aObjSize[1,2]+150  SAY SubStr(cMesAnoOrig,1,2) + " / " + SubStr(cMesAnoOrig,3,4);
									 			SIZE 030,007 OF oDlg PIXEL FONT oFont2 COLOR CLR_BLUE	

		@aObjSize[1,1]+25,aObjSize[1,2]+5 TO aObjSize[1,3]-5,aObjSize[1,4]-5 OF oDlg PIXEL  //"Alterar Origem"
	
		@aObjSize[1,1]+30,aObjSize[1,2]+10 CHECKBOX oChkBox1 VAR lChkBox1 PROMPT STR0043 PIXEL SIZE 70,7 OF oDlg ON CHANGE ( fChkBox() ) 

		@aObjSize[1,1]+50,aObjSize[1,2]+10 SAY OemToAnsi(STR0037) SIZE 030,007	OF oDlg PIXEL FONT oFont1 	//"Filial:"
		@aObjSize[1,1]+50,aObjSize[1,2]+50 MSGET oNovaFilOrig VAR cNovaFilOrig SIZE 015,007 OF oDlg PIXEL FONT oFont3	F3 cConsPad
		
		@aObjSize[1,1]+50,aObjSize[1,2]+100 SAY OemToAnsi(STR0038) SIZE 033,007	OF oDlg PIXEL  FONT oFont1	//"Mes/Ano:"
		@aObjSize[1,1]+50,aObjSize[1,2]+150 MSGET oNovoMesAnoOrig VAR cNovoMesAnoOrig	SIZE 030,007	OF oDlg PIXEL  FONT oFont3

		@aObjSize[2,1], aObjSize[2,2] TO aObjSize[2,3],aObjSize[2,4] LABEL OemToAnsi(STR0040)						OF oDlg PIXEL //"Destino"
                         
        @aObjSize[2,1]+10, aObjSize[2,2]+10 SAY OemToAnsi(STR0037) SIZE 030,007 OF oDlg PIXEL  FONT oFont1	//"Filial:"
		@aObjSize[2,1]+10, aObjSize[2,2]+50 MSGET oFilDest VAR cFilDest SIZE 015,007 OF oDlg PIXEL  FONT oFont3  F3 cConsPad
		
		@aObjSize[2,1]+10, aObjSize[2,2]+100 SAY OemToAnsi(STR0038) SIZE 033,007 OF oDlg PIXEL FONT oFont1	//"Mes/Ano:"
		@aObjSize[2,1]+10, aObjSize[2,2]+150 MSGET oMesAnoDest VAR cMesAnoDest SIZE 030,007 OF oDlg PIXEL FONT oFont3

		If lChkbox1
			oNovaFilOrig:Enable()
			oNovoMesAnoOrig:Enable()
		Else
			oNovaFilOrig:Disable()
			oNovoMesAnoOrig:Disable()
		Endif	
		
		bSet15 := { || nOpcA := 1 , If(!fJaExiste(cFilOrig,cMesAnoOrig,cNovaFilOrig,cNovoMesAnoOrig,cFilDest,cMesAnoDest,lChkBox1),   oDlg:End(),)}
		bSet24 := { || nOpcA := 2 , Aplicar(aVisual) , fReorder() , RestKeys(aKeys,.T.), oDlg:End()}        
		
		oDlg:lEscClose := .F. //Nao permite sair ao se pressionar a tecla ESC.
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChkBox  ³ Autor ³ Kelly                 ³ Data ³ 24/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita/Desabilita os campos de origem, de acordo com a   ³±±
±±|          | marcacao do CheckBox                                       |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Duplicar                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChkBox()

If lChkBox1
	oNovaFilOrig:Enable()
	oNovoMesAnoOrig:Enable()
	oNovaFilOrig:SetFocus()
Else
	oNovaFilOrig:Disable()
	oNovoMesAnoOrig:Disable()
EndIf

oNovaFilOrig:Refresh()
oNovoMesAnoOrig:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GeraRegs        ³Kelly  |                    º Data ³  20/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera os novos registros a partir da tabela origem indicada        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³fJaExiste                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GeraRegs(cFil, cChav)

Local aTabela	:= {}
Local nReg		:= len(aCols)
Local nCols		:= len(aHeader)
Local nX		:= 0
Local nY        := 0
Local nCont := 1

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Alimenta a array temporaria com os registros que deverao ser duplicados.  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/


FOR nX := 1 to nReg
	if (aCols[nX][1] == cFil .and. aCols[nX][2] == cChav) .and. (aCols[nX,nCols+1] == .F.)
		aAdd(aTabela,Array(nCols+1))
		for nY := 1 to nCols+1
			if nY == nCols+1
				aTabela[nCont][nY] := .F.
			else				
				aTabela[nCont][nY] := aCols[nX][nY]
			endif
		next nY
		nCont++
	endif	
Next nX 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Atualiza aCols com os novos registros.                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If (len(aTabela)>0)
	nCont := nReg + 1
	
	FOR nX := 1 to len(aTabela)
		aAdd(aCols,Array(nCols+1))
		aCols[nCont][1] := cFilDest
		aCols[nCont][2] := cMesAnoDest
		FOR nY := 3 to nCols+1	
			aCols[nCont][nY] := aTabela[nX][nY]
		NEXT nY	
		nCont++
	NEXT nX	
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Atualiza os registros de origem caso o usuario tenha marcado a opcao ALTERAR ORIGEM.  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If lChkBox1
		FOR nX := 1 to nReg
			if (aCols[nX][1] = cFil .and. aCols[nX][2] = cChav) .and. (aCols[nX,nCols+1] = .F.)
				aCols[nX][1] := cNovaFilOrig
				aCols[nX][2] := cNovoMesAnoOrig		
			endif
		Next nX
	Endif	
	
	Aplicar(aCols)
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Aplicar   ³Kelly  |                    º Data ³  25/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Aplicar as alteracoes efetuadas, atualizando o aCols        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpea320                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Aplicar(aArray)

Local nRegAntes	:= len(aAntes)
Local nRegACols := len(aArray)
Local nCont
Local nX, nY

Private nCols := len(aHeader)

nCont := nRegAntes + 1
                      
// Adiciona os novos registros na matriz dos dados mantidos
FOR nX := 1 to nRegACols
	aAdd(aAntes,Array(nCols+1))
	FOR nY := 1 to nCols+1	
		aAntes[nCont][nY] := aArray[nX][nY]
	NEXT nY	
	nCont++
	nRegAntes++
NEXT nX	

// Limpa o aCols
aCols := {}
aCols := Array (0,0)
                
// Atualiza o aCols de acordo com a matriz anterior
FOR nX := 1 To nRegAntes
	aAdd(aCols,Array(nCols+1))
	FOR nY := 1 to nCols+1
		aCols[nX][nY] := aAntes[nX][nY]
	NEXT nY
NEXT nX

//oGet:oBrowse:Refresh(.T.)
fReOrder()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Reajustar ³Kelly  |                    º Data ³  25/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Aplicar um percetual ou somar um valor nos dados da tabela  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpea320                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Reajustar()

Local aArea		:= GetArea() 
Local aKeys		:= GetKeys() 
Local aAreaRCB	:= RCB->( GetArea() )

Local nX
Local oDlg              
Local oFont1
Local oRadio
Local bBlock := { || NIL }
Local nRegVis
Local nReg	:= len(aCols)
Local nCont	:= 1
Local nCont2:= 1
Local cFilOrig		:= CriaVar("RCC_FILIAL")
Local cMesAnoOrig	:= CriaVar("RCC_CHAVE")   

// variaveis para controle de coordenadas da janela //
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}
Local aObj2Size			:= {}
Local aObjCoords		:= {}
Local aObj2Coords := {} 

Local bSet15		:= { || NIL }		
Local bSet24		:= { || NIL }		

Private lChkPerc := .F.
Private lChkSomar:= .F.
Private nPerc := 0
Private nSomar:= 0
Private oPerc, oSomar
Private nItem := 1
Private oLbx,cLbx
Private aLbx	 := {}
Private cFilial1 := aCols[n][1]
Private cChave1	 := aCols[n][2]
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private nCampos := 0
Private nRadio	:= 0
     
cFilOrig	:= aCols[n][1]
cMesAnoOrig	:= aCols[n][2]

FiltraDados(cFilOrig,cMesAnoOrig)     

oGet:Goto(1)
oGet:oBrowse:Refresh(.T.)

          
dbSelectArea( "RCB" )
dbSetOrder(1)
dbSeek(xFilial("RCB") + cCodigo)
nX := 1
While !eof() .and. RCB->RCB_CODIGO == cCodigo
	If RCB->RCB_TIPO == "N"
		aAdd(aLbx, { .F. , RCB->RCB_DESCPO , nX })
	Endif	
	nX++
	nCampos++
	dbSkip()
Enddo

// Se nao existir campo numerico nem apresenta a tela de reajuste
If len(aLbx) == 0
	oGet:oBrowse:Refresh(.T.)
	AVISO(OemToAnsi(STR0014),OemToAnsi(STR0074),{'OK'},,STR0014)  //"Atencao" ### "Nao ha campos a serem reajustados."
Else

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]		:=	543 //horizontal
	aAdvSize[3]		:=	270 // LARGURA
	aAdvSize[4]		:=	140  // ALTURA	
	aAdvSize[6]		:=  375 //Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 025 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 090 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 045 , .T. , .F. } )		
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	

	aAdd( aObj2Coords , { 000 , 025 , .T. , .F. } )
	aAdd( aObj2Coords , { 000 , 090 , .T. , .F. , .T. } )
	aAdd( aObj2Coords , { 000 , 050 , .T. , .F. } )		
	aObj2Size		:= MsObjSize( aInfoAdvSize , aObj2Coords )	
 
    DEFINE FONT oFont1  NAME "Arial" SIZE 0,-13
	DEFINE FONT oFont2  NAME "Arial" SIZE 0,-13 BOLD
	DEFINE FONT oFont3  NAME "Arial" SIZE 0,-11

	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0042) OF GetWndDefault() STYLE DS_MODALFRAME PIXEL  //"Manutencao de Tabelas"
	
		@aObjSize[1,1],aObjSize[1,2] TO aObjSize[1,3],aObjSize[1,4] LABEL "" OF oDlg PIXEL
		
		@aObjSize[1,1]+10,aObjSize[1,2]+5 SAY OemToAnsi(STR0037) SIZE 030,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE //"Filial:"
		@aObjSize[1,1]+10,aObjSize[1,2]+50 SAY cFilial1			 SIZE 030,007 OF oDlg PIXEL FONT oFont2 COLOR CLR_BLUE	
				
		@aObjSize[1,1]+10,aObjSize[1,2]+100 SAY OemToAnsi(STR0038)	SIZE 033,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE	//"Mes/Ano:"
		@aObjSize[1,1]+10,aObjSize[1,2]+150 SAY SubStr(cChave1,1,2) + " / " + SubStr(cChave1,3,4) SIZE 030,007 OF oDlg PIXEL FONT oFont2 COLOR CLR_BLUE
		
		@aObjSize[2,1],aObjSize[2,2] TO aObjSize[2,3],aObjSize[2,4] LABEL "" OF oDlg PIXEL 
		                                
		@aObjSize[2,1]+10,aObjSize[2,2]+10 TO aObjSize[2,3]*0.65,aObjSize[2,4]*0.50 LABEL "" OF oDlg PIXEL
				
	  	@aObjSize[2,1]+20,aObjSize[2,2]+20 CHECKBOX oChkPerc VAR lChkPerc PROMPT "" PIXEL SIZE 7,7 OF oDlg;  //"Aplicar Percentual:"
		ON CHANGE ( fChkPerc() ) 
        @aObjSize[2,1]+20,aObjSize[2,2]+30 SAY OemToAnsi(STR0046) SIZE 030,009 OF oDlg FONT oFont1 PIXEL
        @aObjSize[2,1]+20,aObjSize[2,2]+70 MSGET oPerc VAR nPerc SIZE 030,007 OF oDlg PICTURE "@E 999.99" FONT oFont3 PIXEL HASBUTTON
		                                   
		@aObjSize[2,3]*0.66,aObjSize[2,2]+10 TO aObjSize[2,3]-10, aObjSize[2,4]*0.50 LABEL "" OF oDlg PIXEL
		
		@(aObjSize[2,3]*0.66)+10,aObjSize[2,2]+20 CHECKBOX oChkSomar VAR lChkSomar PROMPT "" PIXEL SIZE 7,7 OF oDlg;  //"Somar:"
	    ON CHANGE ( fChkSomar() )
        @aObjSize[2,3]*0.66+10,aObjSize[2,2]+30 SAY OemToAnsi(STR0047) SIZE 030,007 OF oDlg  FONT oFont1 PIXEL
        @aObjSize[2,3]*0.66+10,aObjSize[2,2]+70 MSGET oSomar VAR nSomar SIZE 030,007 OF oDlg PIXEL	PICTURE "@E 9,999.99" FONT oFont3 HASBUTTON

	   	If lChkPerc
			oPerc:Enable()
		Else
			oPerc:Disable()
		Endif	

		If lChkSomar
			oSomar:Enable()
		Else
			oSomar:Disable()
		Endif	

		@aObj2Size[2][1]+10, aObj2Size[2][2]+132 LISTBOX oLbx VAR cLbx FIELDS HEADER  "", OemtoAnsi(STR0048); //"Colunas"
		         SIZE aObj2Size[2][3]/2.2 ,aObj2Size[2][4]-20 ON DBLCLICK (aLbx:=fSelLbx(oLbx:nAt,aLbx),oLbx:Refresh()) PIXEL
		oLbx:SetArray(aLbx)
		oLbx:LHSCROLL := .F.
		oLbx:LVSCROLL := .T.
		oLbx:nFreeze  := 1
		oLbx:bLine    := { || {If(aLbx[oLbx:nAt,1],oOk,oNo),aLbx[oLbx:nAt,2]}}
	   	oLbx:nAt      := Max(nItem,1)
		oLbx:nRowPos  := 1   
		                                                      
		@ aObjSize[3,1],aObjSize[3,2] GROUP oGroup TO aObjSize[3,3],aObjSize[3,4] PROMPT OemtoAnsi(STR0078) OF oDlg; //"Arredondamento"
						       PIXEL COLOR CLR_BLUE
		oGroup:SetFont(oFont1)                     
		                             
		bBlock	:= { |x| If(ValType(x)=='U', nRadio , nRadio := x ) }
		oRadio	:= TRadMenu():New( aObjSize[3,1]+10,aObjSize[3,2]+10, {oEmToAnsi(STR0079), oEmToAnsi(STR0080), oEmToAnsi(STR0081)},bBlock,oDlg,,,,,,,,80,10)	//"Nenhum"###"Padrao"###"Acima"
		nRadio	:= oRadio:nOption

		bSet15 := { || nOpcA := 1 , If(fValido(),  oDlg:End() , )}
		bSet24 := { || nOpcA := 2 , Aplicar(aVisual) , fReorder() , 	RestKeys(aKeys,.T.), oDlg:End() }        

		oDlg:lEscClose := .F. //Nao permite sair ao se pressionar a tecla ESC.	

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED
		
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChkPerc ³ Autor ³ Kelly                 ³ Data ³ 26/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita/Desabilita os campos de "Aplicar Percentual"      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Reajustar                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChkPerc()

If lChkPerc
	oPerc:Enable()
	oPerc:Setfocus()
Else
	oPerc:Disable()
EndIf
oPerc:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChkSomar³ Autor ³ Kelly                 ³ Data ³ 26/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita/Desabilita os campos de "Somar"                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Reajustar                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChkSomar()

If lChkSomar
	oSomar:Enable()
	oSomar:Setfocus()
Else
	oSomar:Disable()
EndIf
oSomar:Refresh()

Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fSelLbx  ³ Autor ³ Kelly                 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca itens da ListBox						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Reajustar                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSelLbx(nAt,aArray)

aArray[nAt,1]   := If(aArray[nAt,1], .F., .T.)

Return aArray


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FiltraDados ³ Autor ³ Kelly                 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra a grade apresentando apenas os dados da tabela         ³±±
±±³          | selecionada						                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FiltraDados(cFilDe, cMesAnoDe)

Local nX, nY
Local nCont := 1
Local nCont2 := 1
Local nCols := len(aHeader)
Local nReg	:= len(aCols)
Local nRegVis

aVisual := {}
aAntes := {}

// Alimenta a array de visualizacao apenas com os registros da tab. selecionada.
FOR nX := 1 to nReg
	If (aCols[nX][1] = cFilDe .and. aCols[nX][2] = cMesAnoDe) .and. (aCols[nX][nCols+1] = .F.)
		aAdd(aVisual,Array(nCols+1))
		for nY := 1 to nCols+1
			aVisual[nCont][nY]	:= aCols[nX][nY]		
		next nY
		nCont++    
	Else
		aAdd(aAntes,Array(nCols+1))
		for nY := 1 to nCols+1
			aAntes[nCont2][nY]	:= aCols[nX][nY]
		next nY	
		nCont2++
	Endif
Next nX 

nRegVis := len(aVisual)

// Limpa o aCols
aCols := {}
aCols := Array( 0 , 0 )

// Alimenta o aCols com os dados da array de visualizacao.
FOR nX := 1 to nRegVis
	aAdd(aCols,Array(nCols+1))
	for nY := 1 to nCols+1
		aCols[nX][nY] := aVisual[nX][nY]
	next nY
Next nX 

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fValido        ³ Autor ³ Kelly                 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida as opcoes e os campos e faz o reajuste                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Reajustar                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fValido()

Local lOk := .T.
Local nP, nX, nY
Local nReg		:= len(aCols)
Local nCols		:= len(aHeader)
Local nRSoma, nRPerc
Local nAux
Local nEstouro := 0

// Verifica se alguma opcao foi marcada e se o valor ou o % foi informado
If !lChkPerc .and. !lChkSomar
	lOk := .F.
	AVISO(OemToAnsi(STR0014),OemToAnsi(STR0049),{'OK'},,STR0053)  //"Atencao" ### "Selecione pelo menos uma opcao de reajuste"
Elseif (lChkPerc .and. nPerc == 0)
	lOk := .F.
	AVISO(OemToAnsi(STR0014),OemToAnsi(STR0051),{'OK'},,STR0053)  //"Atencao" ### "Informe o percentual de reajuste."
Elseif (lChkSomar .and. nSomar == 0)
	lOk := .F.
	AVISO(OemToAnsi(STR0014),OemToAnsi(STR0052),{'OK'},,STR0053)  //"Atencao" ### "Informe o valor do reajuste"
Endif

nP := Ascan( aLbx, { |x| x[1] == .T. } )
If (nP = 0) .and. (lOk)
	lOk := .F.
	AVISO(OemToAnsi(STR0014),OemToAnsi(STR0050),{'OK'},,STR0053)  //"Atencao" ### "Selecione pelo menos uma coluna a ser reajustada"
	
Endif

// Estando tudo ok, aplica o reajuste
If lOk
	For nY := 1 to nCols
		If aScan(aLbx,{ |x| (Upper(AllTrim(x[2])) == Upper(AllTrim(aHeader[nY][1])) .and. (x[1] == .T.)) } ) > 0
			For nX := 1 to nReg	 
				nRSoma := aCols[nX][nY] + nSomar
				If nRadio == 1
					nRPerc := NoRound(aCols[nX][nY] * (nPerc/100))
				Elseif nRadio == 2
					nRPerc := Round(aCols[nX][nY] * (nPerc/100),MsDecimais(1))
				Else
					nAux := aCols[nX][nY] * (nPerc/100)
					If nAux - Round(nAux,MsDecimais(1)) > 0.00
						nAux := NoRound((nAux + .01),MsDecimais(1))
					Else
						nAux := Round(nAux,MsDecimais(1))
					Endif				
					nRPerc := nAux
				Endif
				If 	Len(Transform((nRSoma + nRPerc),aHeader[nY][3])) > aHeader[nY][4] 			
					nEstouro := nEstouro + 1
					aCols[nX][nY] := Val(aHeader[nY][3])
				Else
					aCols[nX][nY] := nRSoma + nRPerc
				EndIf
			Next nX
		Endif
	Next nY
	If nEstouro > 0
		MsgAlert(OemToAnsi(STR0091) + AllTrim(STR(nEstouro)) + OemToAnsi(STR0092), OemToAnsi(STR0083)) // "O Valor do reajuste excedeu em " ### " campo(s)" ### "Atenção"
	EndIf
Endif

oGet:oBrowse:Refresh(.T.)

If lOk
	Aplicar(Acols)
Endif

Return lOk


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fJaExiste      ³ Autor ³ Kelly                 ³ Data ³ 28.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica no aCols e no aAntes a existencia de registros com      ³±±
±±³          ³ a filial e o mes/ano indicados.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFil01 = Filial Origem                                           ³±±
±±³          ³ cChave01 = Mes/Ano Origem                                        ³±±
±±³          ³ cFil02 = Nova Filial Origem                                      ³±±
±±³          ³ cChave02 = Novo Mes/Ano Origem                                   ³±±
±±³          ³ cFil03 = Filial Destino                                          ³±±
±±³          ³ cChave03 = Mes/Ano Destino                                       ³±±
±±³          ³ lAltOrig = CheckBox "ALTERA ORIGEM"                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Duplicar                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                                                                 
Function fJaExiste(cFil01,cChave01,cFil02,cChave02,cFil03,cChave03,lAltOrig)

Local nA := 0
Local nB := 0
Local nC := 0
Local nD := 0
Local lExiste := .F.
local cOk := fCamposOk(cFil02,cChave02,cFil03,cChave03,lAltOrig)
          
If cOk <> ""
	lExiste := .T.
	AVISO(OemToAnsi(STR0014),OemToAnsi(cOk),{'OK'},,STR0014)
Else
	If lAltOrig
		nA := ( Ascan( aCols, { |x| x[1] == cFil02 .and. x[2] == cChave02 } ) )
		nB := ( Ascan( aAntes,{ |x| x[1] == cFil02 .and. x[2] == cChave02 } ) )
	Else
		nC := ( Ascan( aCols, { |x| x[1] == cFil03 .and. x[2] == cChave03 } ) )
		nD := ( Ascan( aAntes,{ |x| x[1] == cFil03 .and. x[2] == cChave03 } ) )
	Endif
	
	If (nA > 0) .or. (nB > 0) .or. (nC > 0) .or. (nD > 0)
		lExiste := .T.
		AVISO(OemToAnsi(STR0014),OemToAnsi(STR0054),{'OK'},,STR0014)  //"Atencao" ### "Já existe(m) registro(s) com Filial e Mês/Ano indicados."
	Endif
	
	If !lExiste
		GeraRegs(cFil01,cChave01)
	Endif	
Endif

Return lExiste


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fCamposOk      ³ Autor ³ Kelly                 ³ Data ³ 31.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida os campos digitados                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFilOk1 = Filial Origem                                          ³±±
±±³          ³ cChaveOk1 = Mes/Ano Orige                                        ³±±
±±³          ³ cFilOk2 = Nova Filial Origem                                     ³±±
±±³          ³ cChaveOk2 = Novo Mes/Ano Origem                                  ³±±
±±³          ³ lOrigem = CheckBox "ALTERA ORIGEM"                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ fJaExiste                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                                                                 
Function fCamposOk(cFilOk1,cChaveOk1,cFilOk2,cChaveOk2,lOrigem)
      
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea())

Local cExibeAviso := ""

dbSelectArea("SM0")
dbSetOrder(1)

If lOrigem
	If (AllTrim(cFilOk1) <> "") .and. (!dbSeek(cEmpAnt + AllTrim(cFilOk1)))
		cExibeAviso := STR0055	// Filial Origem Invalida
	ElseIf (AllTrim(cChaveOk1) <> "") .and. (Len(AllTrim(cChaveOk1)) < 6)
		cExibeAviso := STR0057	// Mes/Ano Origem Invalido
	Elseif (AllTrim(cChaveOk1) <> "") .and. ((VAL(SubStr(cChaveOk1,1,2)) < 1) .or. (VAL(SubStr(cChaveOk1,1,2)) > 12))
		cExibeAviso := STR0059	// Mes Origem Invalido	
	Elseif (AllTrim(cChaveOk1) <> "") .and. (VAL(SubStr(cChaveOk1,3,4)) < 1900)
		cExibeAviso := STR0060	// Ano Origem Invalido	
	Endif
Endif	
If (AllTrim(cFilOk2) <> "") .and. (!dbSeek(cEmpAnt + AllTrim(cFilOk2)))
	cExibeAviso := STR0056	// Filial Destino Invalida
ElseIf (AllTrim(cChaveOk2) <> "") .and. (Len(AllTrim(cChaveOk2)) < 6)
	cExibeAviso := STR0058	// Mes/Ano Destino Invalido
Elseif (AllTrim(cChaveOk2) <> "") .and. ((VAL(SubStr(cChaveOk2,1,2)) < 1) .or. (VAL(SubStr(cChaveOk2,1,2)) > 12))
	cExibeAviso := STR0061	// Mes Destino Invalido	
Elseif (AllTrim(cChaveOk2) <> "") .and. (VAL(SubStr(cChaveOk2,3,4)) < 1900)
	cExibeAviso := STR0062	// Ano Destino Invalido	
Endif

RestArea( aArea )
RestArea( aAreaSM0 )      

Return cExibeAviso

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Pesq           ³ Autor ³ Kelly                 ³ Data ³ 31.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa um registro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFilOk1 = Filial Origem                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea320                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                                                                 
Function Pesq()

Local aKeys			:=GetKeys() 
Local oDlg              
Local oFont1, oFont2

//-- Variaveis dimensoes do objeto tela 
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}  

Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}     

Private oPesqFilial, oPesqChave, oChkFilial, oChkChave
Private cPesqFilial	:= CriaVar("RCC_FIL")  
Private cPesqChave	:= CriaVar("RCC_CHAVE")

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]		:=	460 //horizontal
	aAdvSize[3]		:=	230 // LARGURA
	aAdvSize[4]		:=	50  // ALTURA	
	aAdvSize[6]		:=  110 //Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	DEFINE FONT oFont1  NAME "Arial" SIZE 0,-13
	DEFINE FONT oFont2  NAME "Arial" SIZE 0,-11

	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0065) OF GetWndDefault() STYLE DS_MODALFRAME PIXEL  //"Pesquisar Registro"
	                                                                      //030
		@aObjSize[1,1]+10, aObjSize[1,2]+10 SAY OemToAnsi(STR0037) SIZE 040,007 OF oDlg PIXEL FONT oFont1 //"Filial:"
		@aObjSize[1,1]+10, aObjSize[1,2]+50 MSGET oPesqFilial VAR cPesqFilial	SIZE 050,007	OF oDlg PIXEL FONT oFont2 
		                                                                 //033
		@aObjSize[1,1]+25, aObjSize[1,2]+10 SAY OemToAnsi(STR0038) SIZE 043,007 OF oDlg PIXEL FONT oFont1	//"Mes/Ano:"
		@aObjSize[1,1]+25, aObjSize[1,2]+50 MSGET oPesqChave  VAR cPesqChave SIZE 050,007	OF oDlg PIXEL FONT oFont2 
				
		bSet15 := { || nOpcA := 1 , fFind(cPesqFilial,cPesqChave) ,  oDlg:End()}
		bSet24 := { || nOpcA := 2 , RestKeys(aKeys,.T.), oDlg:End() }
		
		oDlg:lEscClose := .F. //Nao permite sair ao se pressionar a tecla ESC.
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15 , bSet24 ) CENTERED

Return

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFind          ³ Autor ³ Kelly                 ³ Data ³ 31.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa um registro com a filial e a chave indicadas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPFil = Filial Origem                                            ³±±
±±³          ³ cPChave = Mes/Ano Orige                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Pesq                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function fFind(cPFil,cPChave)                              

nP := ( Ascan( aCols, { |x| x[1]+Right(x[2],4)+Left(x[2],2) >= cPFil+Right(cPChave,4)+Left(cPChave,2) } ) )
If nP = 0
   nP := 1
Endif

oGet:Goto( nP )
oGet:oBrowse:Refresh(.T.)

Return

         




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fExcluirOk2 ³ Autor: Kelly Soares        ³ Data ³ 30.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica integridade dos dados da Tabela com o Lancto Fixo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fExcluirOk2()

Local lOk  := .T.

lOk := !fTemLanctoFixo( cCodigo , Val(aColsBkp[Len(aColsBkp),3]) , 0 , "2" )

Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAtualizaBkp2  ³ Autor: Kelly Soares     ³ Data ³ 30.11.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a array de bkp dp aCols.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fAtualizaBkp2()

Local nX

If nBkp < Len(aCols)
	aAdd(aColsBkp , Array(len(aCols[n])))
	For nX := 1 to len(aCols[n])
		aColsBkp[Len(aColsBkp),nX] := aCols[n,nX]
	Next nX
	nBkp ++                               
Endif

Return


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
******************************************************************************
Function fFiltroAsMed()

Local cTabela := If ( Empty(AllTrim(M->RA_TIPAMED)) , ;
				      "XXXX" , ;
 	                  If ( M->RA_TIPAMED == "1" , "S008" , "S009" ) )

Local cFiltro :=  &( "RCC->RCC_CODIGO="+CHR(34)+cTabela+CHR(34) )
    	    	             	             
Return cFiltro
******************************************************************************
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³04/01/2007³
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

Local aRotina := {}

  	aAdd( aRotina , { STR0002   , 'PesqBrw'    , 0 , 1})   		//'Pesquisar' 
  	aAdd( aRotina , { STR0003   , 'Gpe320Alt'  , 0 , 2})  		//'Visualizar'
  	aAdd( aRotina , { STR0004   , 'Gpe320Alt'  , 0 , 3})  		//'Incluir'
  	aAdd( aRotina , { STR0005   , 'Gpe320Alt'  , 0 , 4})   		//'Alterar' 
  	aAdd( aRotina , { STR0006   , 'Gpe320Exc'  , 0 , 5})  	    //'Excluir'
  	aAdd( aRotina , { STR0007   , 'Gpe320Leg'  , 0 , 6, ,.F.})	//'Legenda'  

Return aRotina

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ FilterExpr		³Autor³  Tiago Malta    ³ Data ³04/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³     ³
³          ³ .      ³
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
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GP320SeqAlfa() ³Autor³  Mohanad Odeh     ³ Data ³12/12/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera sequência de valores alfanuméricos                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA320                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³cRet 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GP320SeqAlfa(cSeq)
Local nConta := 3
Local cLetra := ""
Local cRet := ""
Local nAux := 0
Local blMuda := .F.

If Val(cSeq) >= 000 .AND. Val(cSeq) <= 998
	cRet := Soma1(cSeq)
ElseIf Val(cSeq) == 999
	cRet := "AA1"
Else
	For nConta:= 3 To 1 step - 1
	         cLetra := SubStr(cSeq, nConta, 1)
	         If nConta == 3 .Or. blMuda
	                   IF (Asc(cLetra) >= 48 .and. Asc(cLetra) <= 56)
	                            cLetra := AllTrim(Str(val(cLetra) + 1))
	                            blMuda := .F.
	                   ElseIf Asc(cLetra) == 57
	                            cLetra := "A"
	                            blMuda := .F.
	                   ElseIf (Asc(cLetra) >= 65 .and. Asc(cLetra) <= 89)
	                            nAux := Asc(cLetra) + 1
	                            cLetra := CHR(nAux)
	                            blMuda := .F.
	                   ElseIf Asc(cLetra) == 90
	                            cLetra := "1"
	                            blMuda := .T. 
	                   Endif
	         Endif
	         cRet := cLetra + cRet
	Next 
EndIf

Return cRet     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmBrowse ³ Autor ³ Fabio Gimenez         ³ Data ³ 19/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de timer do mbrowse                                 ³±±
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
Local cIndex	:= RCB->(IndexKey())
//Local cConteudo	:= &cIndex  
Local nReg		:= RCB->(Recno())

nOrdPesq  := RCB->(IndexOrd())

//--Cancela Filtros Anteriores  
EndFilBrw("RCB",aIndexRCB)

//--Executa Filtro do RH mais o Filtro Adicional da Rotina 
RCB->(DbSetOrder(nOrdPesq))
Eval(bFiltraBrw)

oObjBrow:ResetLen()
oObjBrow:Default()
oObjBrow:Refresh()

Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkUpd   ³ Autor ³ EquipeRH       	    ³ Data ³ 04/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se atualizacoes foram processadas no ambiente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Impedir a execucao da rotina caso falte alguma atualizacao. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function fChkUpd( cMsg )
Local aArea		:= GetArea()

DEFAULT cMsg 	:= ""

//Retorna as informacoes sobre a atualizacao a qual é necessária via RHUPDMOD
If cPaisLoc == "ARG"
	SXB->( DbSetorder(1) )
   
	If (SXB->(MsSeek("RGMARG" + "5" + "01")) .AND. !(AllTrim(SXB->XB_CONTEM) == "RGM->RGM_CODCON"))
		cMsg := fRhUpdMsg( 207 )  
	EndIf

EndIf

RestArea(aArea)
Return(cMsg)

