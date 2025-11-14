#Include "Protheus.ch"
#Include "TOPCONN.ch"
#Include "RwMake.ch"
#Include "FILEIO.CH"
#Include "SPEDXDEF.CH"
#Include "Totvs.ch"

#DEFINE cST1TAB	 "TAFST1"	// Nome DEFINIDO da tabela compartilhada no dominio do ERP
#DEFINE cST2TAB	 "TAFST2"	// Nome DEFINIDO da tabela compartilhada no dominio do TAF
#DEFINE cTAFXERP "TAFXERP"	// Nome DEFINIDO da tabela de controle de integrações ( TICKET )

Static aParSX6      // Array contendo conteudo dos parametros usados
Static aAliIndic    // Array contendo AliasIndic das tabelas
Static aFieldPos    // Array contendo FieldPos dos campos

//STATIC aLayOut    //  Layout de integracao TAF   
//STATIC aLayDel    //  Layout de exclusao TAF 
//STATIC lLoadCache := .F.


//------------------------------------------------------------------
/*/{Protheus.doc} DocFisxTAF

Rotina acionada pela funcao MaFisAtuSF3() do MATXFIS atravez de
StartJob para proporcionar a integracao NATIVA entre 
ERP PROTHEUS x TAF quando o parametro MV_INTTAF estiver acionado.
A funcao recebe como parametro o array aDocSFT contendo o documento
fiscal que esta sendo incluido no momento para gerar-lo na TAFST1.

@Return ( Nil )

@author Alexandre Inacio Lemes
@since  26/02/2016
@version 1.0       

/*/
//-------------------------------------------------------------------
Function DocFisxTAF(cEmpresa,cFil,aDocSFT)

// Seta job para nao consumir licensas
RpcSetType(3)
// Seta job para empresa filial desejadas
RPCSetEnv(cEmpresa,cFil)

ExtFisxTaf(aDocSFT)

Return


//------------------------------------------------------------------
/*/{Protheus.doc} ExtFisxTaf

Esta rotina tem como Objetivo Extrair os dados do Protheus para importacao
no TAF

VERSAO ATUAL DO LAYOUT TAF 2.3

@Return ( Nil )

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0  

/*/
//-------------------------------------------------------------------
Function ExtFisxTaf(aDocSFT)
	
Local cNomWiz    := ""
Local cNomeAnt   := " "
Local cPerJob    := ""
Local cPerMensal := ""

Local lJob       := .F.
Local aWizard    := {}
Local aWizJob    := {}
Local aFilJob    := {}
Local aAux       := {}
Local aLayJob    := {}
Local aLayMensal := {}
Local aProdutos  := {}

Local nI         := 0

DEFAULT aDocSFT  := {}

Private cHorIni := ""
Private lConcFil   :=  SuperGetMV("MV_COFLSPD",,.T.) 


Private oProcess := Nil
Private cTafKeyOld := ""
Private cInc := "000001"
Private lDocSFT    := !Empty(aDocSFT)
Private cEntSaiSFT := Iif( !Empty(aDocSFT) , aDocSFT[5] , "" )
Private lIntTAF    := FindFunction("TAFExstInt") .AND. TAFExstInt() // Verifica Intergacao NATIVA Protheus x TAF
Private lGeraST2TAF:= lDocSFT .And. lIntTAF .And. IsBlind() .And. alltrim( ProcName(1) ) == "DOCFISXTAF" //Indica se a chamada é da integração online
Private lExtTAFContr := .T. //Indica que será executada a extração de registros mauro 
Private aRegExtTaf 	:= {}  //Array contendo os registros gerados no SPED Contribuíçoes  mauro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for chamado via JOB, as informacoes do WIZARD serao passadas como pergunte³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lJob := IsBlind() )
	
	If Empty(aDocSFT)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 1 da Wizard. De/Para dos perguntes do Combo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 1 to 9
			Do Case
				Case nI == 5
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Sim", "2-Nao" )
				Case nI == 6
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "0-Mensal", "1-Decendial" )
				Case nI == 7
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Regime não-cumulativo", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 2, "2-Regime cumulativo", "3-Regimes não-cumulativo e cumulativo" ) )
				Case nI == 8
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Sim", "2-Não" )
				Case nI == 9
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Sim", "2-Nao" )
				OtherWise
					cAux := &("MV_PAR" + StrZero(nI,2))
			EndCase
			
			aAdd(aAux,cAux)
		Next nI
		
		aAdd(aWizJob,aAux)
		aAux := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 2 da Wizard. De/Para dos perguntes do Combo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 10 to 18
			Do Case
				Case nI == 14
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Sim", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 2, "2-Não", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 3, "3-De Terceiros", "4-Em Terceiros" ) ) )
				Case nI == 15
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "1-Sim", "2-Nao" )
				Case nI == 16
					cAux := Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 1, "01-Final do período", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 2, "02-Mudança de trib. da mercadoria (ICMS)", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 3, "03-Solic. da baixa cad., paral. temp. e outras", Iif( &("MV_PAR" + StrZero( nI,2 ) ) == 4, "04-Na alteração de regime de pagamento", "05-Por determinação dos fiscos" ) ) ) )
				OtherWise
					cAux := &("MV_PAR" + StrZero(nI,2))
			EndCase
			
			aAdd(aAux,cAux)
		Next nI

		aAdd(aAux,"1-Sim") // Reg0210 Bloco K
		
		aAdd(aWizJob,aAux)
		aAux := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 3 da Wizard³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 19 to 20
			aAdd(aAux,&("MV_PAR" + StrZero(nI,2)))
		Next nI
		
		aAdd(aWizJob,aAux)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Job: 1-Diario ou 2-Mensal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPerJob := Iif(MV_PAR21 == 1,"1","2")
		
		If cPerJob == "1"
			aWizJob[1,3] := dDataBase
			aWizJob[1,4] := dDataBase
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para Job Diario, necessario retirar os Layouts de Registros Mensais³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLayJob := LoadLayTaf()
			aLayMensal := RetLayTAF("1")
			For nI := 1 to Len(aLayMensal)
				DelPosLay(aLayJob,aLayMensal[nI])
			Next nI
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Periodo Mensal:                   ³
			//³1 - Considera Data De/Ate         ³
			//³2 - Primeiro Dia ate Data Corrente³
			//³3 - Mes anterior                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPerMensal := Iif( MV_PAR22 == 1, "1", Iif( MV_PAR22 == 2, "2", "3") )
			
			If cPerMensal == "2"
				aWizJob[1,3] := FirstDay(dDataBase)
				aWizJob[1,4] := dDataBase
			ElseIf cPerMensal == "3"
				aWizJob[1,3] := FirstDay( FirstDay( dDataBase ) - 1 )
				aWizJob[1,4] := LastDay( FirstDay( dDataBase ) - 1 )
			EndIf
			
			aLayJob := LoadLayTaf()
		EndIf
		
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 1 da Wizard.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aAux,"")                // Diretorio do Arquivo Destino		 
		aAdd(aAux,"")                // Nome do Arquivo Destino
		aAdd(aAux,aDocSFT[6])        // Data de	
		aAdd(aAux,aDocSFT[6])        // Data Ate
		aAdd(aAux,"2-Nao")           // Seleciona Filiais
		aAdd(aAux,"0-Mensal")        // Periodo da Apuracao de IPI
		aAdd(aAux,"1-Regime não-cumulativo") //Incidencia Tributaria no periodo
		aAdd(aAux,"1-Sim")           // Inicio Obrigacao Escrituracao Fiscal CIAP
		aAdd(aAux,"2-Nao")           // Seleciona Layouts
		aAdd(aAux,"2-Banco-a-banco") // Tipo de Saida
		aAdd(aAux,aDocSFT[1])        // Nota Fiscal De
		aAdd(aAux,aDocSFT[1])        // Nota Fiscal Ate
		aAdd(aAux,aDocSFT[2])        // Série da Nota Fiscal De
		aAdd(aAux,aDocSFT[2])        // Série da Nota Fiscal Ate
		aAdd(aAux,"")        		 // Compatibilidade FIS8ExtTAF()
		aAdd(aAux,"")        		 // Compatibilidade FIS8ExtTAF()	
				
		aAdd(aWizJob,aAux)
		aAux := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 2 da Wizard.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aAux,"")                    // Produto Inicial              	 
		aAdd(aAux,"zzzzzzzzzzzzzzz")     // Produto Final             
		aAdd(aAux,"")                    // Armazem Inicial 
		aAdd(aAux,"zz")                  // Armazem Final 
		aAdd(aAux,"1-Sim")               // Considera o Saldo de/em Poder de terceiros
		aAdd(aAux,"1-Sim")               // Considera o Saldo em Processo 
		aAdd(aAux,"01-Final do Período") // Motivo do Inventario
		aAdd(aAux,"")                    // Nome do Arquivo gerado no Reg.Inv. Modelo7
		aAdd(aAux,dDataBase)             // Data de Fechamento do Estoque
		aAdd(aAux,"1-Sim")               // Reg. 0210 por Mov.Bloco K
				
		aAdd(aWizJob,aAux)
		aAux := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes do Painel 3 da Wizard³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aAux,"")     // Codigo da receita para prestacao de servicos              	 
		aAdd(aAux,"")     // Codigo da receita para demais operacoes             
		
		aAdd(aWizJob,aAux)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Retirar os Layouts de Registros Mensais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aLayJob := LoadLayTaf()
		aLayMensal := RetLayTAF("0")
		For nI := 1 to Len(aLayMensal)
			DelPosLay(aLayJob,aLayMensal[nI])
		Next nI
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Informacao da Filial corrente indicada pelo Schedule³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aFilJob,{.T.,cFilAnt})
	
	PtInternal(1,"1- Extrator (Execucao Automática) - Emp: " + cEmpAnt + " - Filial: " + cFilAnt)
	
	aWizard := aWizJob
	MsgJobExt( "Início do processamento!" )

EndIf

cNomWiz := Iif( !lJob, "EXTPROT" + FWGETCODFILIAL, "" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao for Job monta o aWizard³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If lJob 
	MsgJobExt( "Processando Extrator..." )
	ExtProc( cNomWiz, @oProcess, aWizard, lJob, aFilJob, aLayJob )
	MsgJobExt( "Fim do processamento..." )
	
else          		
	if ExtCriaWz( cNomWiz, cNomeAnt )
		oProcess := FisProgress():New( { || ExtProc( cNomWiz, @oProcess, aWizard, lJob, aFilJob, aLayJob ) }, "Processando Extrator...", .T. ) // STR0001 - "Processando Extrator..."
		oProcess:Activate()
	EndIf
EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtProc

Realiza o Processamento da geracao do Arquivo TXT com as informacoes do
Protheus

@Param  cNomWiz  -> Nome da Wizard
oProcess -> Objeto de Criacao do Extrator Fiscal
aWizard  -> Array com informacoes da Wizard
lJob     -> Indica se foi chamado por Job
aFilJob  -> Array com Filiais selecionadas
aLayJob  -> Array com Layouts selecionados

@Return ( Nil )

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ExtProc( cNomWiz, oProcess, aWizard, lJob, aFilJob, aLayJob )
	
Local cFileDest	 := ""
Local cDir       := ""
Local cDirSystem := ""
Local cFilBkp    := ""
Local cMvDImpTaf := ""
Local cLayMensal := ""
Local cLayOutros := ""
Local cTCBuild   := "TCGetBuild" // Nome da funcao para verificao da Build    
Local cMvTAFTDB	 :=	"" 
Local cMvTAFTALI :=	"" 
Local nMvTAFPort :=	"" 
Local lBlocoK    := .F.

Local nHdlTaf    := 0
Local nFil       := 0
Local nX		 := 0
Local nI		 := 0
Local nLay		 := 0
Local nCont		 := 0

Local aPar       := {}
Local aErros     := {}
Local aTABDados  := {}
Local aFilSel	 := {}
Local aLisFil	 := {}
Local aLaySel	 := {}
Local aLisLay	 := {}
Local aArq		 := {}
Local aLayTaf    := {}
Local nHdlTot    := 0
Local nHdlAux    := 0
Local nHdlT007:= 0
Local nHdlT003:= 0
Local cTxtTot    := ""
Local nHdlTxt02  := ""
Local cTxtSys    := ""
Local cBarra	 := "" 

Local aArqGer	 := {} // Armazena todos os nomes de arquivos que são gerados durante o processamento do arquivo principal;
Local cMsgLay    := "" //Utilizada para montar alertas para o usuário em relação a seleção de layouts x SPED
Local lDefLayout := .F.  // Define Layout - Se na wizard o usuário escolher a opção de definir os layouts essa variável recebe True para posteriores verificações.

Local lOpenST1 	:= .F.
Local cAliasST1	:= ""

Local aLivros := {}
Local aParticip   := {} 
Local aProdutos   := {}

// ----------------------------------------------------
// Demetrio Fontes De Los Rios - 21/10/2014
// Controle de funcionamento em MT 
Local oMTProc 		:= NIL 							// Objeto de Processamento em MT.
Local nQtdThr		:= SuperGetMV("MV_EXTQTHR",,0)	// Quantidade de Threads
Local lMultiThr		:= .F.								//	
Local lRegXThr		:= .F.								//
Local cSemaphore	:= "EXTRATOR"						// Semaforo das multithreads 
Local nTimeOut		:= 100000							// TimeOut 
Local cQueryMT		:= "" 								// Query contando as quantidades de registros 
Local aJobControl	:= {} 								// Array para controle das threads
Local cJobCtr		:= ""								// Variavel para receber o nome da variavel  
Local nContJob		:= 0
Local cNotaDe		:= "" 								// Variaveis para filtro de notas 
Local cNotaAte		:= ""
Local aEntSai		:= {"E","S"} 						// Array para controle de entrada e Saida
Local cBanco 		:= Upper(AllTrim(TcGetDB())) 	// Banco de dados utilizado
Local cConcat		:= Iif("MSSQL"$cBanco,"+","||")	// Variavel determina caracter de concatenação do banco 
Local cFunction 	:= "RegT013"							// Função / semaphoro a ser executado 

Local aRegT022AB     := {}
Local aVlrMovST      := {}
Local aIcmPago       := {}
Local aLanCDA2		:= {}
Local aInfRgE313		:= {}	

Local cFilCentral   := ""
Local lFilCentral   := .F.
Local lContinue     := .T.
Local lSpedNat      := GetNewPar('MV_SPEDNAT', .F.)
Local cQryVer			:= 'select first 1 dbinfo("version", "full") as ver from systables' // Query específica para obter versão do Informix 

// ----------------------------------------------------
// Demetrio Fontes De Los Rios - 21/10/2014
// MT -> Inicia as Threads

// Tratamento para numero maximo de threads 
//nQtdThr	:= Iif(nQtdThr>5,5,nQtdThr)

//Verifica se o banco de dados em uso é Oracle, caso sim, verifica se a Qtd de Threads é maior que "1", se sim,
//exibe uma mensagem informando que em banco de dados Oracle o sistema deve ser executado em Mono Threat.
If cBanco == "ORACLE" .OR. cBanco == "DB2"

	If nQtdThr > 1
	
		Aviso( "Atenção!", "Para banco de dados Oracle/DB2, a extração dos dados será sempre realizada como Mono Thread independente da configuração do parâmetro MV_EXTQTHR, clique em 'Continuar' para seguir com o processamento.", {"Continuar"}, 3 )
	
		nQtdThr := 0
	
	EndIf
	
ElseIf cBanco == "INFORMIX"

	If nQtdThr > 1
		dbUseArea(.T., 'TOPCONN', TCGenQry(,,cQryVer),'TRB', .F., .T.)
		
		If !Eof()      
			If "11.5" $ TRB->ver
	
				Aviso( "Atenção!", "Para banco de dados Informix versão 11.5, a extração dos dados será sempre realizada como Mono Thread independente da configuração do parâmetro MV_EXTQTHR, clique em 'Continuar' para seguir com o processamento.", {"Continuar"}, 3 )
	
				nQtdThr := 0
	
			EndIf
		EndIf
		dbCloseArea()
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para integracao Nativa que correponde a incluir uma Nota Fiscal no ERP chamando  ³
//³via job o Extrator para incluir esta nota na TAFST1. Desligo o MultiThr.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDocSFT 
	nQtdThr := 0
EndIf

lMultiThr 	:= Iif(nQtdThr > 1,.T.,.F.) //Verifica se é Multi Thread

If lMultiThr
	oMTProc := FWIPCWait():New(cSemaphore,nTimeOut)
	oMTProc:SetThreads(nQtdThr*2) // Multiplico por 2 para quebrar entradas e saidas.
	oMTProc:SetEnvironment(FWGrpCompany(),FWCodFil())
	oMTProc:Start(cFunction)
	Sleep(2500)
EndIf 

cBarra := IIf (IsSrvUnix(), "/","\")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta aWizard ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	If !XFUNLoadProf( cNomWiz , @aWizard )
		Help( ,,"NOWIZARD",, "Ocorreu um Erro ao Carregar as informações da Wizard, Processamento Abortado!", 1, 0 ) //STR0002
		Return ( Nil )
	EndIf
EndIf

PRIVATE cTpSaida := "3"	// Nativo
PRIVATE aDadosST1 := {}
PRIVATE cST1Alias := ""
PRIVATE cST2Alias := ""
PRIVATE cXERPAlias:= ""

cTpSaida := If(!lJob,SubStr(aWizard[1][10],1,1),"2") //"1-TXT MILE","2-Banco-a-banco","3-Nativo"

// -------------------------------------------------------
// Demetrio Fontes De Los Rios - 21/10/2014
// Carrega Layout TOTVS para modelo de integração nativa -  online 
/* -- Retirado por solitação no chamado TSJKE8 
If cTpSaida == "2" .And. !FindFunction( "TAFLoadLay" )// banco a banco
	MsgAlert( "Para utilizar a integração banco a banco o TAF deve ser atualizado para a última versão disponível no portal do cliente" )
	Return ( Nil )

ElseIf cTpSaida == "2" .And. FindFunction( "TAFLoadLay" )// banco a banco
	If !lJob
		MsgRun ( "Carregando Layout TOTVS...","Aguarde...", {|| lLoadCache :=	IIf( (aLayOut==Nil) .And. (aLayDel==Nil), TAFLoadLay() , .F. )      } )   
	Else
		xTAFMsgJob("Carregando Layout TOTVS em memória....")
		lLoadCache :=	IIf( (aLayOut==Nil) .And. (aLayDel==Nil), TAFLoadLay() , .F. )    
	EndIf
EndIf
*/

If cTpSaida == "2" //"2-Banco-a-banco"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A variavel lGeraST2TAF eh uma PRIVATE do programa EXTFISXTAF.PRW que indica que o extratator fiscal esta sendo executado de forma NATIVA ³
	//³atraves de STARTJOB acionado pelo ERP Protheus, quando isso ocorre o extrator NAO gravara os registros do layout na tabela TAFST1 e sim  ³
	//³na tabela TAFST2 direto, em seguida também chamara o integrador e gravara as informacoes diretamente nas tabelas do TAF, no termino do   ³
	//³processo gravara um FLAG no ERP na tabela SFT campo FT_TAFKEY indicando que a nota fiscal foi integrada no TAF, caso ocorra inconsistenci³
	//³as o flag NAO sera gravado para que a nota apos ajustada, seja importada manualmente pelo extratator.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If lGeraST2TAF

		//-----------------------------------------------------------------------
		// Prepara informacoes das tabelas compartilhadas
		cST1Alias	:= GetNextAlias()
		cST2Alias	:= GetNextAlias()
		cXERPAlias	:= GetNextAlias()
		aTABDados	:= { { cST1TAB, cST1Alias }, { cST2TAB, cST2Alias }, { cTAFXERP, cXERPAlias } }

		aTabConf    := xTAFGetStru(cST2TAB) 	// Chama funcao de retorno da estrutura das tabelas compartilhadas 

		// -----------------------------------------------------
		// Verficia Banco 
		cBancoDB  := Upper(AllTrim(TcGetDB()))

		cMvTAFTDB := GetNewPar( "MV_TAFTDB", "" ) //Parâmetro MV_TAFTDB - TAF TOP DATABASE DO ERP
		cMvTAFTALI:= GetMV( "MV_TAFTALI" ) //Parâmetro MV_TAFTALI - TAF TOP ALIAS DO ERP
		nMvTAFPort:= GetNewPar( "MV_TAFPORT", 7890 ) //Parâmetro MV_TAFPORT - PORTA DO DBACCESS - DEFAULT PORTA CORRENTE
		aPar      := { 2, cMvTAFTALI, cMvTAFTDB, "", "", nMvTAFPort }

		// -----------------------------------------------------
		// Verificação da Build  para tratamento de campo CLOB            
		If FindFunction(cTCBuild)
			cTopBuild := &cTCBuild.()
		EndIf

		//-----------------------------------------------------------------------
		// Verifica Conexoes/Tabela atraves da funcao TAFCONN()
		xTAFMsgJob( "Conectando as bases de dados para integração ON LINE..." )
		lTAFConn := TAFConn( 1, 2, aTABDados, aTabConf, @aErros, aPar, cTopBuild, cBancoDB, lJob, @nHdlTaf,  cMvTAFTALI, cMvTAFTDB, nMvTAFPort )
		IF !lTAFConn
			Return ( Nil )
		Endif				
	Else
		
		dbUseArea( .T.,"TOPCONN","TAFST1","TAFST1",.T.,.F.) //Abre Exclusivo
		
		lOpenST1 := Select("TAFST1") > 0
		
		If !lOpenST1
			If lJob
				MsgJobExt( " Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!" )
			Else
				MsgAlert( " Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!" )
			EndIf
			Return ( Nil )
		Endif
	    
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimento a variavel com o conteudo do parametro referente ao caminho³
//³de importacao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMvDImpTaf := AllTrim( GetNewPar( "MV_DIMPTAF", "" ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrego as Variaveis com as Informacoes passadas na Wizard ou do parametro para importacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDir :=	Iif( !lJob, AllTrim( aWizard[1][1]), cMvDImpTaf )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Linux onde a barra eh invertida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetRemoteType() == 2
	If !Empty( cDir ) .And. ( SubStr( cDir, Len( cDir ), 1 ) <> "/" )
		cDir +=	"/"
	EndIf
Else
	If !Empty(cDir) .And. ( SubStr( cDir, Len( cDir ), 1 ) <> "\" )
		cDir +=	"\"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monto nome do Arquivo que sera gerado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob .OR. !Empty(aWizard[1][2])
	cFileDest := cDir + AllTrim( aWizard[1][2] )
Else
	If FwMakeDir( cDir )
		
		cFileDest := cDir + StrTran( AllTrim( cEmpAnt ), " ", "") + "_" + StrTran( AllTrim( cFilAnt ), " ", "") + "_" + DToS( dDataBase ) + "_" + StrTran( AllTrim( Time() ), ":", "")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para a extensao do arquivo destino³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Upper( Right( Alltrim( cFileDest ), 4 ) ) <> ".TXT"
			cFileDest := ( cFileDest + ".TXT" )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso nao seja possivel criar o diretorio sera gravada informacao do erro do³
		//³Server via ConOut                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		MsgJobExt( "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para a extensao do arquivo destino³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Upper( Right( Alltrim( cFileDest ), 4 ) ) <> ".TXT"
	cFileDest := ( cFileDest + ".TXT" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao de Data Inicial e Final Preenchidos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( DToS( aWizard[1][3] ) ) .Or. Empty( DToS( aWizard[1][4] ) )
	If lJob
		MsgJobExt( " Não foram informadas datas de inicio e fim para processamento!" )
	Else
		MsgAlert( " Não foram informadas datas de inicio e fim para processamento!" ) //STR0003 - " Não foram informadas datas de inicio e fim para processamento!"
	EndIf
	Return ( Nil )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarada Filial Corrente da Rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilBkp := cFilAnt

//Verifico se o usuário irá selecionar os layouts para geração do arquivo;
If !lJob
	If "1" $ aWizard[1][09]
		aLisLay := SelLayout(cTpSaida)
		lDefLayout := .T.
	else
		aLisLay := LoadLayTaf()
		lDefLayout := .T.		
	endif

Else
	aLisLay := aLayJob
	lDefLayout := .T.
EndIf

cTimeIni := Time()
Conout( "***********" + cTimeIni )

//Se aLaySel estiver vazio significa que o usuário cancelou o processamento do arquivo durante a escolha dos layouts
If Empty( aLisLay )	.And. lDefLayout
	oProcess:nCancel := 1
Else
	For nLay := 1 To Len( aLisLay)
		If ( aLisLay[nLay,1] )
			Aadd( aLaySel, Alltrim( aLisLay[nLay,2] ) )
		EndIf
	Next

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monto string com os Layouts que devem ser gerados apenas mensalmente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLayTaf := RetLayTAF("1")
	For nX := 1 to Len(aLayTaf)
		cLayMensal += aLayTaf[nX] + "|"
	Next nX
	
	//Os layouts verificados abaixo devem ser gerados com informações mensais para fins de geração do SPED.
	//Caso um ou mais deles esteja selecionado e o período não for um mês fiscal, não permite a geração do arquivo.
	If	!lJob .and. ((!lDefLayout) .Or. (aScan(aLaySel, {|x| x $ cLayMensal}) > 0))
		
		// Verifica se o período é um mês fiscal
		If (( FirstDay(aWizard[1][3]) <> aWizard[1][3] ) .Or. ( LastDay(aWizard[1][4]) <> aWizard[1][4] )) .Or.;
				(Month(aWizard[1][3]) <> Month(aWizard[1][4]))
			
			//Prepara mensagem para informar ao usuário quais layouts estão influenciando na geração do arquivo.
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T001AH"}) > 0), cMsgLay + "T001AH - REC. BRUTA MENSAL RATEIO CRED.  " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T004"}) > 0),	cMsgLay + "T004 - REG AP CONTRIB PREV REC BRUTA	    " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T030"}) > 0),   cMsgLay + "T030 - DEMAIS DOCS NAO VINCULADOS		" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T031"}) > 0),	cMsgLay + "T031 - BENS INCORP. ATIVO IMOBILIZADO - DEPRECIAÇÃO / AMORTIZAÇÃO " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T032"}) > 0),	cMsgLay + "T032 - BENS INCORP. ATIVO IMOBILIZADO - AQUISIÇÃO / CONTRIBUIÇÃO	 " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T034"}) > 0),	cMsgLay + "T034 - CONTRIBUICAO RETIDA NA FONTE   	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T035"}) > 0),	cMsgLay + "T035 - DEDUCOES DIVERSAS              	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T037"}) > 0),	cMsgLay + "T037 - CREDITO PRES ESTOQUE ABERTURA  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T045"}) > 0),	cMsgLay + "T045 - CONTROLE DE ESTOQUE E PRODUÇÃO    " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T050"}) > 0),	cMsgLay + "T050 - CRED.ICMS SOBRE ATIVO PERMAN.  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T065"}) > 0),	cMsgLay + "T065 - CONTR.CRD PIS/PASEP/COFINS     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T067"}) > 0),	cMsgLay + "T067 - CONTROLE DOS CREDITOS FISCAIS  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T072"}) > 0),	cMsgLay + "T072 - INFO SOBRE VALORES AGREGADOS   	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T073"}) > 0),	cMsgLay + "T073 - TOTAIS OPER CARTAO DE CRED/DEB 	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T079"}) > 0),	cMsgLay + "T079 - INVENTARIO                     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T082"}) > 0),	cMsgLay + "T082 - CONTRIB PREV RECEITA BRUTA     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T083"}) > 0),	cMsgLay + "T083 - CONS. CONTR. PREV. REC. BRUTA  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T020"}) > 0), 	cMsgLay + "T020 - APURAÇÃO DO ICMS PRÓPRIO          " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T021"}) > 0), 	cMsgLay + "T021 - APURAÇÃO DO ICMS - ST             " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T022"}) > 0), 	cMsgLay + "T022 - APURAÇÃO DO IPI                   " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T051"}) > 0), 	cMsgLay + "T051 - APURAÇÃO DO DIFAL/FECP            " + CRLF  , cMsgLay )
			cMsgLay := Substr(cMsgLay, 1, Len(cMsgLay) - 1)//Retira a última vírgula que ficou armazenada.
			
			Aviso("Atenção!","Não será possível seguir com a extração ! " + CRLF + CRLF +"Os layouts listados abaixo devem ser gerados obrigatoriamente de acordo com um " +;
				  "período fiscal de um mês"   + CRLF + CRLF + cMsgLay , {"Encerrar"}, 3 ) 
				
			oProcess:Inc1Progress( "Processamento Cancelado!" )
			oProcess:Inc2Progress( "Processamento Cancelado!" )

			If cTpSaida == "2" .And. !lGeraST2TAF
				If lOpenST1
					TAFST1->(DbCloseArea())
					DbSelectArea("SF3")
				EndIf
			EndIf

			Return(Nil)			
		EndIf
	EndIf		      
	
	//Verifico se o usuário deseja centralizar as informações de apuração em uma única filial do TAF ( Multiplos processamento de filiais com a mesma chave )
	lFilCentral	:= iif( !lJob .and. ( "2" $ aWizard[1][17] ), .T., .F. )
	
	//Caso o usuário for selecionar mais de uma filial para processamento
	if "1" $ aWizard[1][05]
	
		//Alimento array com as filiais selecionadas pelo usuário
		aLisFil  :=	Iif( lJob, aFilJob, FCheckFilTaf( lFilCentral, @aLisFil, @lContinue ) )		
		
		//Caso o usuário tenha cancelado o processamento
		if !lContinue
		
			If lJob
				MsgJobExt( "Processamento cancelado com sucesso" )
			Else
				MsgAlert( OemToAnsi( "Processamento cancelado com sucesso" ) )
			EndIf
				
			Return(Nil)	
		endif

		//Caso não tenha sido selecionada nenhuma filial para processamento 
		if empty( aLisFil )  

			If lJob
				MsgJobExt( "Nenhuma filial foi selecionada para o processamento. Processamento cancelado" )
				
			Else
				MsgAlert( OemToAnsi( "Nenhuma filial foi selecionada para o processamento. Processamento cancelado" ) )
				
			EndIf
			
			Return(Nil)			
		endif
		
		//Busco as filiais que foram selecionadas pelo usuário
		For nFil := 1 To Len( aLisFil )
			If ( aLisFil[nFil,1] )
				Aadd( aFilSel, aLisFil[nFil,2] )
			EndIf
		Next				
	else
		//Processo somente a filial corrente
		Aadd( aFilSel, cFilAnt )
		
	endif	

	//Quando o usuário selecionou a opção de centralização de filiais eu preciso setar a filial logada como
	//a ultima a ser processada, para considerar as apurações e totalizadores
	if lFilCentral   
			
		cFilCentral := cFilAnt
		
		nPos := aScan( aFilSel, { |x| alltrim(x) == alltrim(cFilCentral) } )
		if nPos > 0
			aDel( aFilSel, nPos ) 	
			aFilSel[len(aFilSel)] := cFilCentral
		else
			MsgAlert( OemToAnsi( "Na extração CENTRALIZADA a filial logada deve obrigatoriamente estar entre as filiais selecionadas para processamento." ) )
			Return(Nil)
				
		endif
	endif 
	
	If cTpSaida == "1" //"1-TXT MILE"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Crio o arquivo final para consolidacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxtTot	:= Iif(!lJob, cDir + AllTrim(aWizard[1][2]), cFileDest )
		nHdlTot :=  MsFCreate( cTxtTot )
	EndIf
		                                                                     
	//--------------------------------------------------------------------
	//Passo por todas as filiais selecionadas para processamento chamando
	//a execução dos layouts existentes para processamento
	//--------------------------------------------------------------------
	For nFil := 1 To Len( aFilSel )
		
		cFilAnt := aFilSel[ nFil ]
		
		If !lJob
			oProcess:Set1Progress( 28 )
			oProcess:Set2Progress( 28 )
			oProcess:Inc1Progress( "Gerando Arquivo Magnético - Filial " + cFilAnt )
		Else
			MsgJobExt( "Gerando Arquivo Magnético - Filial " + cFilAnt )
		EndIf
		
		//---------------------------------------------------------------
		//Chamada da Funcao que carrega todas as validacoes de dicionario
		//necessarias para o processamento da rotina                     
		//---------------------------------------------------------------
		TAFLoadDic()
        
        //-------------------------
		//Geração via arquivo texto
		//-------------------------
		If cTpSaida == "1" 

			//--------------------------------------------------
			//Realizando a criacao dos Diretorios na Root Path
			//--------------------------------------------------
			FCrDirSys( aWizard, @cDirSystem, lJob )

			//-----------------------------------------------------------------------
			//Tratamento para quando ocorre algum erro na criacao dos diretorios no
			//System                                                               
			//-----------------------------------------------------------------------
			If Empty( cDirSystem )
				Exit
			EndIf
			
			//--------------------------------------------------
			//Tratamento para a extensao do arquivo destino
			//--------------------------------------------------
			If Upper( Right( Alltrim( cTxtTot ), 4 ) ) <> ".TXT"
				cTxtTot := ( cTxtTot + ".TXT" )
			EndIf
			
		EndIf
		
		//-----------------------------------
		//Verifica se bloco K foi selecionado
		//-----------------------------------
		lBlocoK  := IIf( aScan(aLaySel, {|x| x == "T045"}) > 0 , .T. , .F. )

		If lJob
			MsgJobExt( "Gerando Registro " + "T001 - Estabelecimento..." )
		Else
			oProcess:Inc1Progress()
			oProcess:Inc2Progress( "Gerando Registro " + "T001 - Estabelecimento..." )
		EndIf
		
		RegT001( aWizard, cDirSystem, aArqGer )
		
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AB"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AB - Processos Referenciados..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AB - Processos Referenciados..." )
			EndIf
			RegT001AB( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
				
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AC"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AC - Veículos..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AC - Veículos..." )
			EndIf
			RegT001AC( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AD"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AD - ECF/SAT-CF..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AD - ECF/SAT-CF..." )
			EndIf
			RegT001AD( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AE"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AE - Documento de Arrecadação..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AE - Documento de Arrecadação..." )
			EndIf
			RegT001AE( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf	
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AH"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AH - Receita Bruta..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AH - Receita Bruta..." )
			EndIf
			RegT001AH( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AK"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AK - Informações Complementares..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AK - Informações Complementares..." )
			EndIf
			RegT001AK( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AL"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AL - Observações do Livro Fiscal..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AL - Observações do Livro Fiscal..." )
			EndIf
			RegT001AL( aWizard, cDirSystem, aArqGer )
		EndIf

		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T002"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T002 - Contabilista..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T002 - Contabilista..." )
			EndIf
			RegT002( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T003"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			If lJob
				MsgJobExt( "Gerando Registro " + "T003 - Participantes..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T003 - Participantes..." )
			EndIf
						
			RegT003( aWizard, cDirSystem, aArqGer, aLaySel, @nHdlT003, lBlocoK, aParticip)
				
			If lGeraST2TAF //apenas se não for on-line
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava todo os participantes no TXT 									³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//If !lBlocoK
					For nI := 1 to Len(aParticip)
						FConcTxt( aParticip[nI], nHdlT003 )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cTpSaida == "2"
							FConcST1()
						EndIf
					Next nI			
				//EndIf
			EndIf					
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T005"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T005 - Unidade de Medida..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T005 - Unidade de Medida..." )
			EndIf
			RegT005( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T007"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			If lJob
				MsgJobExt( "Gerando Registro " + "T007 - Produtos..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T007 - Produtos..." )
			EndIf
		
			RegT007( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, @nHdlT007, lBlocoK, aProdutos)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava todo os produtos no TXT se bloco K não estiver selecionado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If lGeraST2TAF
				//If !lBlocoK
					For nI := 1 to Len(aProdutos)
						FConcTxt( aProdutos[nI], nHdlT007 )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cTpSaida == "2"
							FConcST1()
						EndIf
					Next nI			
				//EndIf
			EndIf
						
			//-----------------------------------
			//Controle do cancelamento da rotina
			//-----------------------------------
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. (aScan(aLaySel, {|x| x == "T009"}) > 0 .And. aScan(aLaySel, {|x| x == "T013"}) == 0 )// Resolvendo a gravação duplicada do T009 na TAFST1, o T009 é gerado novamente na excrituração do T015 filho do T013
			If lJob
				MsgJobExt( "Gerando Registro " + "T009..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T009 - Natureza da Operação..." )
			EndIf
			RegT009( aWizard, cDirSystem, aArqGer, nil, lSpedNat )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T010"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0)
			If lJob
				MsgJobExt( "Gerando Registro " + "T010 - Plano de Contas..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T010 - Plano de Contas..." )
			EndIf
			RegT010( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T011"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T011 - Centro de Custo..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T011 - Centro de Custo..." )
			EndIf
			RegT011( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		//-------------------------------------------------------------------------
		//Os layouts TAFA029, TAFA063 e TAFA188 são dependentes do TAFA062,
		// portanto todos são gerados quando ao menos um deles estiver selecionado
		//-------------------------------------------------------------------------
		If	(!lDefLayout) .Or. (aScan(aLaySel, {|x| x == "T013"}) > 0) .Or.;
				(aScan(aLaySel, {|x| x == "T012"}) > 0) .Or.;
				(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
				(aScan(aLaySel, {|x| x == "T021"}) > 0) .or.;
				(aScan(aLaySel, {|x| x == "T022"}) > 0) .or.;
				(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T013 - Documentos Fiscais..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T013 - Documentos Fiscais..." )
			EndIf
			
			
			// -----------------------
			// Chamada da Funcao T013
			// -----------------------
			If !lJob .Or. lDocSFT
				cNotaDe 	:= AllTrim(aWizard[1][11])
				cNotaAte 	:= AllTrim(aWizard[1][12])
				If lDocSFT
					aEntSai		:= {cEntSaiSFT} // Array para controle de entrada e Saida
				Endif
			EndIf
			
			// ----------------------------------------------------------------------------
			// Processa primeiro Entradas e depois Saídas para utilização exata do indice
			//-----------------------------------------------------------------------------			
			cHorIni := Time()
				
			For nCont := 1 To Len(aEntSai)
 
				If lMultiThr

					// ---------------------------
					// Preparação para as threads 
					// ---------------------------					
					aThreads := FPrepT013( nQtdThr , aWizard, cNotaDe , cNotaAte , aEntSai[nCont], @cQueryMT , cBanco, @cConcat)
				
					//-----------------------------------------------------
					//Verifica se existe dois ou mais registros por Thread 
					//-----------------------------------------------------					
					lRegXThr := Iif ( (aThreads[nQtdThr][3] / nQtdThr) < 1, .F., .T. )
				
				EndIf
				
				//------------------------------------------------------------------------------------------------
				//A geração do registro T013 foi alterada, devido problemas na geração do arquivo e performance,
				//o registro será executado em multThread somente quando houver um ou mais registros por Thread 			
				//------------------------------------------------------------------------------------------------
				If lRegXThr
					
					Sleep(2500)

					For nX := 1 To nQtdThr
	
						// ----------------------
						// Controle das Threads
						// ----------------------						
						cJobCtr := "_Ext"+aEntSai[nCont]+AllTrim(StrZero(nX,2))
						PutGlbValue( cJobCtr , "0" )
						GlbUnLock()
						
						aAdd(aJobControl,cJobCtr )
             		   	
             		   	Conout("    ---- Chamou a thread " + cJobCtr )
             		   	
             		   	oMTProc:Go( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout , cNotaDe , cNotaAte ,; 
             		   				{ aEntSai[nCont]	, .T. , aThreads[nX] , cQueryMT, cConcat, cTpSaida,;
             		   				 cJobCtr , StrZero( nX , 4 ) + aEntSai[ nCont ],@aRegT022AB, @aVlrMovST,;
             		   				 @aIcmPago, @aLanCDA2, @aInfRgE313  }  )
             		   	
             		   	cTxtSys := cDirSystem + IIf(isSrvUnix(),"/","\") + "T013" + StrZero( nX , 4 ) + aEntSai[ nCont ] + ".TXT"
						
						//------------------------------------------------------
						//DEVE ESTAR FORA DA FUNÇÃO POR SE TRATAR DE MULT THREAD
						//------------------------------------------------------						
						Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.  		   		   		 
   		   		   		   				
   		   				Sleep(1000)
   		   				
					Next nX 

				Else 	
					
					&cFunction.( 		aWizard, cDirSystem, @aArqGer, aLaySel, lDefLayout , cNotaDe , cNotaAte,;
             					{ 	aEntSai[nCont]	, .F. , 0 , "" , "" , cTpSaida, "", "", @aRegT022AB, @aVlrMovST, @aIcmPago, @aLanCDA2, @aInfRgE313 } )             		   				           		   				
             		   								
				EndIf 		
				
			Next nCont

			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf    
						
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T030"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T030 - Demais Documentos..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T030 - Demais Documentos..." )
			EndIf
			RegT030( aWizard, cDirSystem, aArqGer , nHdlT003 , @aParticip )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T031"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T031 - Bens/Ativo Imobilizado..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T031 - Bens/Ativo Imobilizado..." )
			EndIf
			RegT031( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T032"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T032 - Bens/Ativo Imobilizado..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T032 - Bens/Ativo Imobilizado..." )
			EndIf
			RegT032( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
				
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T035"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T035 - Deduções Diversas..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T035 - Deduções Diversas..." )
			EndIf
			RegT035( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If findFunction("FIS8ExtTAF") .and. ( (!lDefLayout) .Or.;
			aScan(aLaySel, {|x| x == "T037"}) > 0 .Or.;
			aScan(aLaySel, {|x| x == "T033"}) > 0 .Or.;
			aScan(aLaySel, {|x| x == "T084"}) > 0 .Or.;
			aScan(aLaySel, {|x| x == "T034"}) > 0 .Or.;
			aScan(aLaySel, {|x| x == "T085"}) > 0 )
			
			If lJob
				MsgJobExt( "Gerando Registros " + "T033/T037/T084/T085/T034" )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registros " + "T033/T037/T084/T085/T034" )
			EndIf
			
			FIS8ExtTAF(aWizard,'BlocoF')
			ExtSPEDContr(aWizard, cDirSystem, aArqGer)
			aRegExtTAF	:=	{}
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
			
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T045"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T045 - Controle de Estoque e Produção..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T045 - Controle de Estoque e Produção..." )
			EndIf
			
			ExtT045(aWizard, cDirSystem, aArqGer,aLaySel, lDefLayout, @nHdlT003, @nHdlT007, aProdutos, aParticip)

			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
				
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T065"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T065 - Controle de Créditos(PIS/Cofins)..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T065 - Controle de Créditos(PIS/Cofins)..." )
			EndIf
			RegT065( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
						
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T072"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T072 - Valor Agregado..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T072 - Valor Agregado..." )
			EndIf
			RegT072( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T073"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T073 - Totais - Cartão de Crédito/Débito..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T073 - Totais - Cartão de Crédito/Débito..." )
			EndIf
			RegT073( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T078"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T078 - Movimentos ECF..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T078 - Movimentos ECF..." )
			EndIf
			RegT078( aWizard, cDirSystem, aArqGer )
			
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf				
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T082"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T082 - CPRB..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T082 - CPRB..." )
			EndIf

			RegT082( aWizard, cDirSystem, aArqGer,aLaySel, lDefLayout )
		EndIf         
		If !lGeraST2TAF //apenas se não for on-line
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava todo os participantes no TXT 									³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//If !lBlocoK
				For nI := 1 to Len(aParticip)
					FConcTxt( aParticip[nI], nHdlT003 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
				Next nI			
			//EndIf
		EndIf
				
		//Fecha o Handle do registro T003
		FClose( nHdlT003 )
		nHdlT003 := 0
		aParticip := {}
		
		If !lGeraST2TAF //apenas se não for on-line
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava todo os produtos no TXT se bloco K não estiver selecionado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//If !lBlocoK
				For nI := 1 to Len(aProdutos)
					FConcTxt( aProdutos[nI], nHdlT007 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
				Next nI			
			//EndIf
		EndIf	
		//Fecha o Handle do registro T007
		FClose( nHdlT007 )	
		nHdlT007 := 0
		aProdutos := {}			
		
		//------------------------------------------------------------------------------------
		//Quando o processamento é centralizado apenas executo a apuração para quando a filial
		//seja igual a centralizadora
		//------------------------------------------------------------------------------------
		if !lFilCentral .or. ( lFilCentral  .and. cFilCentral == cFilAnt )	

			lTabComp := .F.
	 		lTabCDT  := .F.	 
 			lTabCD0  := .F.	 
 			lIntTMS  := .F.	 	
 			lCmpsVld := .F. 	
 			lTabCE5  := .F.  	
 			lTabCD1  := .F.	 	
			
			//---------------------------------------------------
			//Funcao de Inicializacao do Ambiente Fiscal/Apuração
			//---------------------------------------------------
			SPEDOpenEnv( @lTabComp, @lTabCDT, @lTabCD0, @lIntTMS, @lCmpsVld, @lTabCE5, @lTabCD1 )
			
			IF !lDefLayout .Or. aScan( aLaySel, { |x| x == "T020" } ) > 0 .or. aScan( aLaySel, { |x| x == "T021" } ) > 0 .or. ;
				aScan( aLaySel, { |x| x == "T022" } ) > 0 .or. aScan( aLaySel, { |x| x == "T051" } ) > 0 
			
				//----------------------------------------------------------------------------
				//Realiza a busca dos valores referentes a apuração de ICMS e IPI do Protheus
				//---------------------------------------------------------------------------- 
				cTxtSys := cDirSystem + cBarra	
				
				ExtIcmIpi( @aArqGer, cTxtSys, aWizard, @aRegT022AB, aVlrMovST, aIcmPago, aLanCDA2, cTpSaida, lJob, lDefLayout, aLaySel, aInfRgE313, lTabComp )
			Endif
			
			If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T050"}) > 0 .or. aScan( aLaySel, { |x| x == "T008" } ) > 0
	
				//----------------------------------------------------------------------------
				//Realiza a busca dos valores referentes a apuração de ICMS e IPI do Protheus
				//---------------------------------------------------------------------------- 
				cTxtSys := cDirSystem + cBarra
					
				If lJob
					MsgJobExt( "Gerando Registro " + "T050 - Movimentação CIAP..." )
				Else
					oProcess:Inc1Progress()
					oProcess:Inc2Progress( "Gerando Registro " + "T050 - Movimentação CIAP..." )
				EndIf   
				
				ExtGeraCIAP( cTpSaida, cTxtSys, aWizard, lDefLayout, aLaySel, lJob, aArqGer, aLisFil )
				                                    
				If !lJob .and. oProcess:Cancel()
					Exit
				EndIf
			EndIf                    
			
			If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T066"}) > 0
				
				If lJob
					MsgJobExt( "Gerando Registro " + "T066 - Exportação..." )
				Else
					oProcess:Inc1Progress()
					oProcess:Inc2Progress( "Gerando Registro " + "T066 - Exportação..." )
				EndIf 
				
				ExtInfoExp( aWizard, aArqGer, cTxtSys, cTpSaida, aArqGer, aLisFil, lTabComp, aParSX6 )
				
				If !lJob .and. oProcess:Cancel()
					Exit
				EndIf
				
			EndIf	  
			
			If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T067"}) > 0
				If lJob
					MsgJobExt( "Gerando Registro " + "T067 - Controle de Créditos(ICMS)..." )
				Else
					oProcess:Inc1Progress()
					oProcess:Inc2Progress( "Gerando Registro " + "T067 - Controle de Créditos(ICMS)..." )
				EndIf
				
				ExtCtrCred( aWizard, aArqGer, cTxtSys, cTpSaida, aArqGer, aLisFil, lTabComp )
				
				If !lJob .and. oProcess:Cancel()
					Exit
				EndIf
			EndIf					
			
			If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T079"}) > 0
				If lJob
					MsgJobExt( "Gerando Registro " + "T079 - Inventário..." )
				Else
					oProcess:Inc1Progress()
					oProcess:Inc2Progress( "Gerando Registro " + "T079 - Inventário..." )
				EndIf   
				
				RegT079( aWizard, cDirSystem, aArqGer, aLisFil )
				
				If !lJob .and. oProcess:Cancel()
					Exit
				EndIf
			EndIf		
			
			If findFunction("FIS8ExtTAF") .and. ( (!lDefLayout) .Or. ( aScan(aLaySel, {|x| x == "T023"}) > 0 .Or. aScan(aLaySel, {|x| x == "T024"}) > 0 ) .and. findFunction("FIS8ExtTAF") )
				If lJob
					MsgJobExt( "Gerando Registros " + "T023 e T024 - Apuração PIS e COFINS" )
				Else
					oProcess:Inc1Progress()
					oProcess:Inc2Progress( "Gerando Registros " + "T023 e T024 - Apuração PIS e COFINS" )	// "Gerando Registro "
				EndIf
				FIS8ExtTAF(aWizard,'BlocoM')
				
				If !lJob .and. oProcess:Cancel()
					Exit
				EndIf
				
				ExtSPEDContr(aWizard, cDirSystem, aArqGer)
				aRegExtTAF	:=	{}
				
			Endif					
						 
		endif		
			
		//--------------------------
		//Consolidação dos arquivos
		//--------------------------
		If cTpSaida == "1" //"Arquivo texto"
	
			aArq := Directory( cDirSystem + "\*.txt" )
			
			If lJob
				MsgJobExt( "Gerando arquivo de integração..." )
			Else
				oProcess:Set2Progress( Len(aArq) )
			EndIf
					
			For nX := 1 to Len(aArq)
				
				If !lJob
					oProcess:Inc2Progress( "Gerando arquivo de final. Processando[ " + aArq[nX,1] + "]." )
				EndIf
				
				If aArq[nX,2] > 0
					
					//--------------------------------------------------------------------
					//Garanto que seja colocado no arquivo apenas os txt que foram gerados 
					//nesse ultimo processamento.
					//--------------------------------------------------------------------					
					If ASCAN(aArqGer, {|x| x == cDirSystem+ "\" + aArq[nX,1]}) > 0
						nHdlAux  := FOpen(cDirSystem+ "\" + aArq[nX,1])
						
						FSeek(nHdlAux,0,0)
						FT_FUse(cDirSystem+ "\" + aArq[nX,1])
						FT_FGoTop()
						
						While !FT_FEof() .And. nHdlAux <> -1
							
							cStrTxt := FT_FReadLn()
							cStrTxt += CRLF

							WrtStrTxt( nHdlTot , @cStrTxt )
							
							FT_FSkip()
						EndDo
						FClose(nHdlAux)						
					EndIf
					
				EndIf
				
			Next nX
			
		EndIf		
	Next
	
	If cTpSaida == "1" //"Arquivo Texto"				
		FClose(nHdlTot)
	EndIF	
	
	//---------------------------------------
	//Volto para a filial Original da Rotina 
	//---------------------------------------
	cFilAnt := cFilBkp
	
EndIf


If lMultiThr

	For nContJob := 1 To Len( aJobControl )
		
		//------------------------
		// Informacoes do semaforo
		//------------------------		
		cJobCtr	:=	aJobControl[ nContJob ]		
		
		While .T.
		
			If Val( GetGlbValue( cJobCtr ) ) < 4
				Conout( Replicate( '-' , 65 ) )
				Conout( 'EXTRATOR: ' + 'StartJob em processamento ( ' + GetGlbValue( cJobCtr ) + ' ) : ' + cJobCtr + ' -> Thread: ' + StrZero(nContJob,6) + Time() )
				Conout( Replicate( '-' , 65 ) )				
				
			ElseIf GetGlbValue( cJobCtr ) == '4'
				
				Conout( Replicate( '-' , 65 ) )
				Conout( 'EXTRATOR: ' + 'JOB FINALIZADO( ' + GetGlbValue( cJobCtr ) + ' ) : ' + cJobCtr + ' -> Thread: ' + StrZero(nContJob,6) )
				Conout( Replicate( '-' , 65 ) ) 
				
				ClearGlbValue( cJobCtr )
				
			    Exit
			EndIf
			
			Sleep(10000)
		EndDo
		
	Next nContJob   

	If	!lJob
		oProcess:Inc2Progress( "Encerrando o processamento..." )
	EndIf
	
	Conout("Parando as threads" + TIME() )
	PtInternal(1, "Parando as threads" + TIME())
	
	oMTProc:Stop()
	oMTProc := NIL
	 
	Conout("Depois DO STOP" + TIME() )
	PtInternal(1, "Depois DO STOP" + TIME())
	
EndIf 

Conout(Replicate("=",30))
If !Empty(cHorIni)
	Conout(" TEMPO DO T013 " + ElapTime(cHorIni,Time()) )
EndIf
Conout(Replicate("=",30))
										

If cTpSaida == "2" .And. !lGeraST2TAF
	If lOpenST1
		TAFST1->(DbCloseArea())
		DbSelectArea("SF3")
	EndIf
EndIf

Conout( "INICIO " + cTimeIni )
Conout( "FIM " 	+ Time() )

//------------------------------------
//Controle do cancelamento da rotina
//------------------------------------
If lJob
	MsgJobExt( "Processamento Finalizado!" )
Else
	If oProcess:Cancel()
		oProcess:Inc1Progress( "Processamento Cancelado pelo usuário!" )
		oProcess:Inc2Progress( "Processamento Cancelado pelo usuário!" )
		MsgAlert( "Processamento Cancelado pelo usuário!" )  
	Else
		oProcess:Inc1Progress( "Arquivo Gerado com Sucesso!"  )
		oProcess:Inc2Progress( "Arquivo Gerado com Sucesso!"  )
		MsgAlert( "Extração realizada com sucesso !" + chr(13) + chr(10) + chr(13) + chr(10) + "ATENÇÃO : Antes de executar a integração das informações com o TAF é necessário configurar o cadastro de complemento de empresas !"  )   
	EndIf
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFLoadDic

Alimenta as variaveis STATIC para cachear as chamadas de
funcoes de uso generico para evitar processamento recursivo

aParSX6   - Todos os parametros Utilizados na MATXFIS
aExistPe  - Todos os Pontos de Entradas Utilizados n MATXFIS
aFieldPos - Todos os FiledPos a serem executados na MATXFIS
aAliIndic - Todos os AliasinDic executados na MATXFIS

@Return ( Nil )

@author Rodrigo Aguilar
@since  10/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAFLoadDic()
	
	aParSX6 	:= GParMxExt() // Parametros
	aAliIndic 	:= GAiMxExt()  // AliasIndic
	aFieldPos 	:= GFPMxExt()  // FieldPos
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001

Realiza a geracao do registro T001 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT001( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local aTAF      := {}
Local aERP      := {}
Local aUF	    := UfCodIBGE( "", .F. )
Local cMVSUBTRIB:= SpedPrSeq( "MV_SUBTRIB" )
Local cReg      := "T001"
Local cFilialTAF:= ""
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local nPosI	    := 0
Local nPosF	    := 0
Local nX	    := 0
Local lGeraT001 := .T.
Local cNomeFant := ""
Local cRetPE	:= ""
Local aSPDSX6   := SpedLoadX6()
Local lUsaXX8	:= aSPDSX6[MV_USAXX8] //Parametro define se as informacoes da empresa virao do XX8
Local aExistBloc:= SPDFRetPEs()
Local aAreaSM0	:= SM0->( getArea() )

SM0->(MsSeek (cEmpAnt+cFilAnt, .T.))

//Alteração realizada para obter o nome fantasia da empresa
If Len(SM0->M0_CODFIL) > 2
	If lUsaXX8	//Tabela XX8
		aEval(aSM0,{|x| cNomeFant := Iif(x[SM0_GRPEMP]==cEmpAnt .And. x[SM0_CODFIL]==cFilAnt .And. x[SM0_USEROK], x[SM0_NOMRED], cNomeFant)})	
	Else
		cNomeFant := SM0->M0_FILIAL
	EndIf
Else
	cNomeFant := SM0->M0_NOME
EndIf

If aExistBloc[25]
	//-- PE usado para alterar campo 02-FANTASIA
	cRetPE := ExecBlock("SPEDFANT",.F.,.F.)
	If  ValType(cRetPE) == "C"
		cNomeFant := cRetPE
	EndIf
EndIf


DbSelectArea("C1E")    
C1E->(DbSetOrder(1))

DbSelectArea("C1F")    
C1F->(DbSetOrder(1))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

If lIntTAF .and. cTpSaida <> "1"

	cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1E" )
	
	lGeraT001 := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se no TAF o registro existe e não ha alteracoes. ³
	//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
	//³o registro na TAFST1 para a integracao.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If C1E->( MsSeek( cFilialTAF + allTrim( cEmpAnt ) + allTrim( cFilAnt ) ))
		
		If C1E->C1E_CODFIL == PadR( allTrim(cEmpAnt) + allTrim(cFilAnt) , TAMSX3("C1E_CODFIL")[1] )
			
			If C1F->( MsSeek( xFilial("C1F") + C1E->C1E_ID ) )
				
				While C1F->(!Eof()) .And. C1F->C1F_FILIAL == xFilial( "C1F" ) .And. C1F->C1F_ID == C1E->C1E_ID
					
					If C09->( MsSeek( xFilial("C09") + C1F->C1F_UFST ) )
						
						Aadd( aTAF , C09->C09_UF + C1F->C1F_IEST )
						
					EndIf
					
					C1F->(DbSkip())
					
				EndDo
				
			EndIf
			
			If !Empty(cMVSUBTRIB)
			
				For nX := 1 TO Len(aUF)
					
					If AT(aUF[nX][1],cMVSUBTRIB)>0	//Se tiver inscricao no estado
						nPosI	:=	At (aUf[nX][1], cMVSUBTRIB)+2
						nPosF	:=	At ("/", SubStr (cMVSUBTRIB, nPosI))-1
						nPosF	:=	IIf(nPosF<=0,len(cMVSUBTRIB),nPosF)
						
						Aadd( aERP , aUF[nX][1] + SubStr( cMVSUBTRIB, nPosI, nPosF)  )
					EndIf
					
				Next nX
				
				For nX := 1 To Len(aERP)
					If aScan( aTAF ,{ |x| AllTrim(x) == Alltrim(aERP[nX]) } ) > 0
						lGeraT001 := .F.
					ELse
						lGeraT001 := .T.
						Exit
	   				EndIf
				Next nX
				
			Else

				lGeraT001 := .F.
			
			EndIf
			
		Endif
		
	EndIf
	
EndIf
	
If lGeraT001
	
	aRegs := {}
	Aadd( aRegs, {  cReg, allTrim( cEmpAnt ) + allTrim( cFilAnt ), "", "", "", "", cNomeFant } )
	
	FConcTxt( aRegs, nHdlTxt )
	
	RegT001AA( nHdlTxt )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2"
		FConcST1()
	EndIf
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf

restArea( aAreaSM0 )

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AA

Realiza a geracao do registro T001AA do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  17/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT001AA( nHdlTxt )

Local aRegs     := {}
Local aUf		:= UfCodIBGE( "", .F. )
Local cMVSUBTRIB:= SpedPrSeq( "MV_SUBTRIB" )
Local cReg      := "T001AA"
Local nPosI	    := 0
Local nPosF	    := 0
Local nX	    := 0

For nX := 1 to Len( aUf )
	
	If At( aUf[nX][1], cMVSUBTRIB ) > 0	//Se tiver inscricao no estado
		aRegs := {}
		
		nPosI	:=	At (aUf[nX][1], cMVSUBTRIB)+2
		nPosF	:=	At ("/", SubStr (cMVSUBTRIB, nPosI))-1
		nPosF	:=	IIf(nPosF<=0,len(cMVSUBTRIB),nPosF)
		
		Aadd( aRegs, {  cReg,;
		aUf[nX][1],;
		SubStr( cMVSUBTRIB, nPosI, nPosF),;
		"" } )
		
		FConcTxt( aRegs, nHdlTxt )
		
	EndIf
Next

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AB

Realiza a geracao do registro T001AB do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System
aArqGer   -> Quando informado o array ja esta populado com os dados a serem gerados no TAF

@Alter Rodrigo Aguilar (08/09/2016) - Implementada busca dos processos referenciados utilizados
no registro  E112 do Sped Fiscal

@Return ( Nil )

@author Rodrigo Aguilar
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT001AB( aWizard, cDirSystem, aArqGer )
	
Local aRegs    := {}
Local cReg     := "T001AB"
Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cSelect  := ""
Local cSelect2 := ""
Local cFrom    := ""
Local cWhere   := ""
Local cWhere2  := ""
Local cUnion   := ""
Local cDataDe  := DToS( aWizard[1][3] )
Local cDataAte := DToS( aWizard[1][4] )
Local cAliasQry:= GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1G" ) , "" )
Local lGeraT1AB := .T.

DbSelectArea("C1G")   
C1G->(DbSetOrder(1))

DbSelectArea("C18")   
C18->(DbSetOrder(3))

DbSelectArea("C19")   
C19->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual. //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//-----------------------------
//Montando a Estrutura da Query
//-----------------------------
cSelect += "CCF_NUMERO, CCF_IDSEJU, CCF_IDVARA, CCF_NATJU, CCF_DESCJU, CCF_DTSENT, "
cSelect += "CCF_TIPO,CCF_NATAC, CCF_DTADM, CDG_TPPROC "

cFrom   += 	RetSqlName( "SFT" ) + " SFT "
cFrom   += "JOIN "
cFrom   += 	RetSqlName( "CDG" ) + " CDG ON (CDG_FILIAL= '" + xFilial( "CDG" ) + "' AND CDG_DOC = FT_NFISCAL AND "
cFrom   +=  "CDG_SERIE = FT_SERIE AND CDG_CLIFOR =  FT_CLIEFOR AND CDG_LOJA = FT_LOJA AND CDG.D_E_L_E_T_ = '' ) "
cFrom   +=  "JOIN "
cFrom   +=  RetSqlName( "CCF" ) + " CCF ON ( CCF_FILIAL= '" + xFilial( "CCF" ) + "' AND CCF_NUMERO = CDG_PROCES AND CCF_TIPO = CDG_TPPROC AND CCF.D_E_L_E_T_ = '' ) "

cWhere  += "FT_FILIAL = '" + xFilial( "SFT" ) + "' AND FT_ENTRADA >= '" + cDataDe + "' AND "
cWhere  += "FT_ENTRADA <= '" + cDataAte + "' AND SFT.D_E_L_E_T_ = '' "

//Buscando os processos utilizados na guia de recolhimento ( E112 )
//-----------------------------------------------------------------
cSelect2  := "SF6.F6_NUMPROC, '', '', '', SF6.F6_DESCOMP, '', SF6.F6_INDPROC, '', '', '' "
cUnion 	:= RetSqlName( "SF6" ) + " SF6	 "
cWhere2 	:= " SF6.F6_NUMPROC <> '' AND SF6.D_E_L_E_T_ = '' AND "
cWhere2 	:= " SF6.F6_FILIAL = '" + xFilial( "SF6" ) + "' AND F6_MESREF = '" + Substring( cDataDe, 5, 2 ) + "' AND F6_ANOREF = '" + Left( cDataDe, 4 ) + "' "

////--------------------------------------------
//Definindo Estrutura para Execucao do BeginSql
//----------------------------------------------
cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"
cSelect2  := "%" + cSelect2  + "%"
cWhere2   := "%" + cWhere2   + "%"
cUnion   := "%" + cUnion   + "%"
	
BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
	UNION
	SELECT
	%Exp:cSelect2%
	FROM
	%Exp:cUnion%
	WHERE
	%Exp:cWhere2%		
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->( !Eof() )
	
	If lIntTAF
		
		lGeraT1AB := .T.
		//------------------------------------------------------------
		//Verifica se no TAF o registro existe e não ha alteracoes. 
		//Caso exista e nao haja alteracoes nos campos,NAO geramos  
		//o registro na TAFST1 para a integracao.                   
		//------------------------------------------------------------	
		If C1G->( MsSeek( cFilialTAF + PadR( UPPER( (cAliasQry)->CCF_NUMERO ) , TAMSX3("C1G_NUMPRO")[1] ) + (cAliasQry)->CCF_TIPO ))
			
			If C1G->C1G_DESCRI  == PadR( UPPER((cAliasQry)->CCF_DESCJU ), TAMSX3("C1G_DESCRI")[1]).And. ;
				Substr(C1G->C1G_SECJUD,1,TAMSX3("CCF_IDSEJU")[1]) == UPPER((cAliasQry)->CCF_IDSEJU) .And. ;
				C1G->C1G_VARA   == PadR( UPPER((cAliasQry)->CCF_IDVARA), TAMSX3("C1G_VARA")[1])  .And. ;
				C1G->C1G_DTSENT == SToD((cAliasQry)->CCF_DTSENT).And. ;
				C1G->C1G_DTADM  == SToD((cAliasQry)->CCF_DTADM)
				
				If !Empty((cAliasQry)->CCF_NATJU)
					If C18->( MsSeek( xFilial("C18") + C1G->C1G_ACAJUD ) )
						If C18->C18_CODIGO == PadR( UPPER( (cAliasQry)->CCF_NATJU ) , TAMSX3("C18_CODIGO")[1])
							lGeraT1AB := .F.
						EndIf
					EndIf
				Else
					lGeraT1AB := .F.
				EndIf
				
				If !Empty((cAliasQry)->CCF_NATAC )
					If C19->( MsSeek( xFilial("C19") + C1G->C1G_INRCFE ) )
						If C19->C19_CODIGO == PadR( UPPER( (cAliasQry)->CCF_NATAC ) , TAMSX3("C19_CODIGO")[1])
							lGeraT1AB := .F.
						EndIf
					EndIf
				Else
					lGeraT1AB := .F.
				EndIf
				
			Endif
			
		EndIf
		
	EndIf
	
	If lGeraT1AB
	
		if !empty( (cAliasQry)->CCF_NUMERO )

			aRegs := {}
			(cAliasQry)->( Aadd( aRegs, {  cReg,;
			CCF_NUMERO,;
			CCF_TIPO,;
			CCF_DESCJU,;
			CCF_IDSEJU,;
			CCF_IDVARA,;
			CCF_NATJU,;
			CCF_DESCJU,;
			CCF_DTSENT,;
			CCF_NATAC,;
			CCF_DTADM } ) )
			
			FConcTxt( aRegs, nHdlTxt )
			
			//---------------------------------------------------------------
			//Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.
			//---------------------------------------------------------------
			If cTpSaida == "2"
				FConcST1()
			EndIf
			
		endif
		
	EndIf
	
	(cAliasQry)->( DbSkip() )	

EndDo

(cAliasQry)->( DbCloseArea() )

//-------------------------
//Libero Handle do Arquivo
//------------------------- 
If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AC

Realiza a geracao do registro T001AC do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio Vessoni
@since  03/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT001AC( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local cSelect	:= ""
Local cFrom 	:= ""

Local cReg      := "T001AC"
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cAliasQry := GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C0Q" ) , "" )
Local lGeraT1AC := .T.

DbSelectArea("C0Q")  
C0Q->(DbSetOrder(1))

DbSelectArea("C07")   
C07->(DbSetOrder(3))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect := "DA3_COD, DA3_DESC, DA3_PLACA, DA3_MUNPLA, DA3_ESTPLA, DA3_CHASSI, DA3_TIPVEI "

cFrom   := 	RetSqlName( "DA3" ) + " DA3 "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	If lIntTAF
	
		lGeraT1AC := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C0Q->( MsSeek( cFilialTAF + PadR( UPPER( (cAliasQry)->DA3_COD ) , TAMSX3("C0Q_CODIGO")[1] ) ) )
			
			If C0Q->C0Q_PLACA   == PadR( UPPER( (cAliasQry)->DA3_PLACA ) , TAMSX3("C0Q_PLACA")[1]) .And. ;
				C0Q->C0Q_DESCRI == PadR( UPPER( (cAliasQry)->DA3_DESC  ) , TAMSX3("C0Q_DESCRI")[1]).And. ;
				C0Q->C0Q_CHASSI == PadR( UPPER( (cAliasQry)->DA3_CHASSI) , TAMSX3("C0Q_CHASSI")[1])   
								
				If !Empty((cAliasQry)->DA3_ESTPLA )
					If C09->( MsSeek( xFilial("C09") + C0Q->C0Q_UF ) )
						If C09->C09_UF == PadR( UPPER( (cAliasQry)->DA3_ESTPLA ) , TAMSX3("C09_UF")[1])
							lGeraT1AC := .F.
						EndIf
					EndIf
				Else
					lGeraT1AC := .F.
				EndIf
								
			Endif
			
		EndIf
		
	EndIf
	
	If lGeraT1AC
		
		aRegs := {}
		(cAliasQry)->( Aadd( aRegs, {  cReg,;
		DA3_COD,;
		DA3_PLACA,;
		DA3_ESTPLA,;
		'',;
		DA3_DESC,;
		AllTrim(DA3_CHASSI),;
		"",;
		"",;
		"",;
		"",;
		"" } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf
		
	(cAliasQry)->( DbSkip() )

EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AD

Realiza a geracao do registro T001AD do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT001AD( aWizard, cDirSystem, aArqGer )

Local aParametros:= {}
Local aRegs      := {}
Local cReg       := "T001AD"
Local cTxtSys    := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	 := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cAliasSFI  := "SFI"
Local cDataDe    := DToS( aWizard[1][3] )
Local cDataAte   := DToS( aWizard[1][4] )
Local cFilialTAF := IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C0W" ) , "" )
Local lGeraT1AD  := .T.

DbSelectArea("C0W")  
C0W->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

DbSelectArea( "SLG" )
SLG->(MsSeek( cFilAnt, .T. ) )
While SLG->( !Eof() .And. cFilAnt == LG_FILIAL )
	
	aParametros	:=	{}
	aAdd( aParametros, cDataDe )
	aAdd( aParametros, cDataAte )
	aAdd( aParametros, SLG->LG_PDV )
	aAdd( aParametros, SLG->LG_SERPDV )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existe Movimento para o ECF no Periodo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SpedFFiltro( 1, "SFI", @cAliasSFI , aParametros, , 1 )
		
		If lIntTAF
		
			lGeraT1AD := .T.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se no TAF o registro existe e não ha alteracoes. ³
			//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
			//³o registro na TAFST1 para a integracao.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C0W->( MsSeek( cFilialTAF + PadR( UPPER(SLG->LG_CODIGO) , TAMSX3("C0W_CODIGO")[1] ) ) )
				
				If C0W->C0W_DESCRI  == PadR( UPPER(SLG->LG_NOME)   , TAMSX3("C0W_DESCRI")[1]) .And. ;
					C0W->C0W_ECFFAB == PadR( UPPER(SLG->LG_SERPDV) , TAMSX3("C0W_ECFFAB")[1]) .And. ;
					C0W->C0W_ECFCX  == PadR(Substr( UPPER(SLG->LG_PDV) ,1,3), TAMSX3("C0W_ECFCX")[1])   
					
					lGeraT1AD := .F.
									
				Endif
				
			EndIf
			
		EndIf
	
		If lGeraT1AD
			
			aRegs := {}
			SLG->( Aadd( aRegs, {  cReg,;
			LG_CODIGO,;
			"2D",;
			LG_SERPDV,;
			AllTrim( LG_PDV ),;
			Alltrim( LG_NOME ) } ) )
			
			FConcTxt( aRegs, nHdlTxt )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
			
		EndIf
		
	EndIf
	
	SLG->( DbSkip() )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AE

Realiza a geracao do registro T013AE do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT001AE( aWizard, cDirSystem, aArqGer )

Local aRegs      	:= {}
Local cSelect	 	:= ""
Local cFrom 	 	:= ""
Local cWhere 	 	:= ""
Local cCodProd   	:= ""
Local cMVSubTrib	:= ""
Local cReg       	:= "T001AE"
Local cTxtSys    	:= cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	 	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cAliasQry  	:= GetNextAlias()

Local cMesRefIni 	:= Substr( DToS( aWizard[1][3] ), 5, 2 )
Local cMesRefFim 	:= Substr( DToS( aWizard[1][4] ), 5, 2 )
Local cAnoRefIni 	:= Substr( DToS( aWizard[1][3] ), 1, 4 )
Local cAnoRefFim 	:= Substr( DToS( aWizard[1][4] ), 1, 4 )
Local cCodPart   	:= ""
Local cTipoDoc	:= ""
Local cSubTrib	:= ""
Local cFilialTAF 	:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C0R" ) , "" )
Local lGeraT1AE 	:= .T.

DbSelectArea("C0R")   
C0R->(DbSetOrder(7))

DbSelectArea("C09")    
C09->(DbSetOrder(3))

DbSelectArea("C6R")     
C6R->(DbSetOrder(3))

DbSelectArea("C6U")     
C6U->(DbSetOrder(3))

DbSelectArea("C1H")     
C1H->(DbSetOrder(5))

DbSelectArea("C1V")     
C1V->(DbSetOrder(3))

DbSelectArea("SF3") 
SF3->(dbSetOrder(4))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
//-----------------------------
//Montando a Estrutura da Query
//-----------------------------
cSelect += "F6_NUMERO, F6_EST, F6_CODREC, F6_DOCOR, F6_MESREF, F6_ANOREF, F6_REF, F6_VALOR, F6_ATMON , F6_JUROS, F6_MULTA, "
cSelect += "F6_AUTENT, F6_DTVENC, F6_DTPAGTO, F6_CODPROD, F6_NUMCONV, F6_CLIFOR, F6_DESCOMP, F6_BANCO, F6_AGENCIA, F6_OPERNF, F6_LOJA, F6_TIPODOC, "
cSelect += "F6_NUMPROC, F6_INDPROC, F6_COBREC, F6_TIPOIMP, F6_DOC, F6_SERIE, F6_INF, A6_NUMBCO "


cFrom   += 	RetSqlName( "SF6" ) + " SF6 "
cFrom   += "LEFT JOIN " + RetSqlName( "SA6" ) + " SA6 "
cFrom   += "ON ( A6_FILIAL = '" + xFilial("SA6") + "' AND A6_COD = F6_BANCO AND SA6.D_E_L_E_T_ <> '*' ) "   

cWhere  += "( F6_MESREF >= " + cMesRefIni + " AND F6_MESREF <= " + cMesRefFim + " ) AND "
cWhere  += "( F6_ANOREF >= " + cAnoRefIni + " AND F6_ANOREF <= " + cAnoRefFim + " ) AND "
cWhere  += "SF6.D_E_L_E_T_ = '' AND F6_FILIAL = '" + xFilial( "SF6" ) + "'"

IF lGeraST2TAF
	cWhere  += "AND F6_DOC ='" + aWizard[1][11] + "' AND F6_SERIE ='" + aWizard[1][13] + "'"
else
	if !empty( aWizard[1][12] )
		cWhere  += "AND F6_DOC >='" + aWizard[1][11] + "' AND F6_DOC <='" + aWizard[1][12] + "'"
	endif
Endif

//---------------------------------------------
//Definindo Estrutura para Execucao do BeginSql
//--------------------------------------------- 
cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
EndSql

cMVSubTrib:= IIf(FindFunction("GETSUBTRIB"), GetSubTrib(), SuperGetMv("MV_SUBTRIB"))

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	//-------------------------------------------------------------------
	//Realizado tratamento pois no Protheus o campo referente ao codigo
	//do produto eh numerico                                           
	//-------------------------------------------------------------------
	If Empty( (cAliasQry)->F6_CODPROD )
		cCodProd := ""
	Else
		cCodProd := Alltrim(Str( (cAliasQry)->F6_CODPROD ) )
	EndIf
	
	If !Empty((cAliasQry)->F6_CLIFOR)
		If ( (cAliasQry)->F6_OPERNF == "1" .And. !(cAliasQry)->F6_TIPODOC$"BD" ) .Or. ;
		   ( (cAliasQry)->F6_OPERNF == "2" .And. (cAliasQry)->F6_TIPODOC$"BD" )       
			cCodPart  :=  "F" + (cAliasQry)->F6_CLIFOR + (cAliasQry)->F6_LOJA
		Else
			cCodPart  :=  "C" + (cAliasQry)->F6_CLIFOR + (cAliasQry)->F6_LOJA
		EndIf
	EndIf
	
	SF3->(MsSeek(xFilial("SF3")+SF6->F6_CLIFOR+SF6->F6_LOJA+SF6->F6_DOC+SF6->F6_SERIE))
	
	cSubTrib := Alltrim(SubStr(SF6->F6_EST,1,2)+SF6->F6_INSC) //Verificar se existe inscrição para nao ficar somente com a UF
	
	IF SF3->(MsSeek(xFilial("SF3")+SF6->F6_CLIFOR+SF6->F6_LOJA+SF6->F6_DOC+SF6->F6_SERIE))
		cTipoDoc := gnreTpDoc(SF6->F6_CODREC,SF6->F6_DOC,cSubTrib$cMVSubTrib,SF3->F3_ESPECIE,SF6->F6_EST,SF6->F6_TIPODOC)
	Endif
	
	If lIntTAF
	
		lGeraT1AE := .T.
		
		//-------------------------------------------------------------------
		//Verifica se no TAF o registro existe e não ha alteracoes. 
		//Caso exista e nao haja alteracoes nos campos,NAO geramos  
		//o registro na TAFST1 para a integracao.                   
		//-------------------------------------------------------------------
		If C0R->( MsSeek( cFilialTAF+"1"+PadR( UPPER((cAliasQry)->F6_NUMERO) , TAMSX3("C0R_NUMDA")[1] )) )
			If C0R->C0R_DOCORI == PadR((cAliasQry)->F6_DOC , TAMSX3("C0R_DOCORI")[1]) .And. ;
			   C0R->C0R_PERIOD == PadR(Alltrim(Strzero((cAliasQry)->F6_MESREF,2))+Alltrim(Str((cAliasQry)->F6_ANOREF)) , TAMSX3("C0R_PERIOD")[1]) .And. ; 
			   C0R->C0R_REFERE == PadR(IIf(!Empty((cAliasQry)->F6_REF),Alltrim(Str(Val((cAliasQry)->F6_REF)-1)),"") , TAMSX3("C0R_REFERE")[1]) .And. ; 
			   C0R->C0R_VLRPRC == (cAliasQry)->F6_VALOR .And. ; 
			   C0R->C0R_ATUMON == (cAliasQry)->F6_ATMON .And. ; 
			   C0R->C0R_JUROS  == (cAliasQry)->F6_JUROS .And. ; 
			   C0R->C0R_MULTA  == (cAliasQry)->F6_MULTA .And. ; 
			   C0R->C0R_CODAUT == PadR( UPPER((cAliasQry)->F6_AUTENT) , TAMSX3("C0R_CODAUT")[1]) .And. ; 
			   C0R->C0R_DTVCT  == SToD((cAliasQry)->F6_DTVENC) .And. ; 
			   C0R->C0R_DTPGT  == SToD((cAliasQry)->F6_DTPAGTO).And. ; 
			   C0R->C0R_CONVEN == PadR( UPPER((cAliasQry)->F6_NUMCONV) , TAMSX3("C0R_CONVEN")[1]).And. ; 
   			   C0R->C0R_DESDOC == PadR( UPPER( Alltrim( (cAliasQry)->F6_EST ) ) + " / " + Alltrim( F6_NUMERO ) , TAMSX3("C0R_DESDOC")[1]) .And. ;  
			   C0R->C0R_CODAGE == PadR( UPPER((cAliasQry)->F6_AGENCIA) , TAMSX3("C0R_CODAGE")[1])  
				
				If !Empty((cAliasQry)->F6_EST )
					If C09->( MsSeek( xFilial("C09") + C0R->C0R_UF ) )
						If C09->C09_UF == PadR( UPPER((cAliasQry)->F6_EST) , TAMSX3("C09_UF")[1])
							lGeraT1AE := .F.
						EndIf
					EndIf
				Else
					lGeraT1AE := .F.
				EndIf

				If !Empty((cAliasQry)->F6_CODREC )
					If C6R->( MsSeek( xFilial("C6R") + C0R->C0R_CODREC ) )
						If C6R->C6R_CODIGO == PadR( UPPER((cAliasQry)->F6_CODREC) , TAMSX3("C6R_CODIGO")[1])
							lGeraT1AE := .F.
						EndIf
					EndIf
				Else
					lGeraT1AE := .F.
				EndIf

				If !Empty((cAliasQry)->F6_CODPROD )
					If C6U->( MsSeek( xFilial("C6U") + C0R->C0R_CODPRD ) )
						If C6U->C6U_CODIGO == PadR( (cAliasQry)->F6_CODPROD , TAMSX3("C6U_CODIGO")[1])
							lGeraT1AE := .F.
						EndIf
					EndIf
				Else
					lGeraT1AE := .F.
				EndIf

				If !Empty((cAliasQry)->A6_NUMBCO)
					If C1V->( MsSeek( xFilial("C1V") + C0R->C0R_CODBAN) )
						If C1V->C1V_CODIGO == PadR((cAliasQry)->A6_NUMBCO, TAMSX3("C1V_CODIGO")[1])
							lGeraT1AE := .F.
						EndIf
					EndIf
				Else
					lGeraT1AE := .F.
				EndIf

			Endif
			
		EndIf
		
	EndIf
  
 	If lGeraT1AE
		aRegs := {}
		(cAliasQry)->( Aadd( aRegs, {  cReg,;
		IIF((cAliasQry)->(F6_TIPOIMP)=="0","0","1"),;
		F6_NUMERO,;
		F6_EST,;
		F6_CODREC,;
		cTipoDoc,;
		F6_DOC,; //F6_DOCOR,;
		Alltrim( Strzero( F6_MESREF, 2 ) )+ Alltrim(Str( F6_ANOREF ) ),;
		"",;
		If( !Empty( F6_REF ), Alltrim( Str( Val( F6_REF ) - 1 )) , "" ) ,; //A Referencia do Codigo no Protheus eh 1+ com relacao ao LAYOUT TAF
		Val2Str( F6_VALOR, 16, 2 ),;
		Val2Str( F6_ATMON, 16, 2 ),;
		Val2Str( F6_JUROS, 16, 2 ),;
		Val2Str( F6_MULTA, 16, 2 ),;
		Val2Str( ( F6_VALOR + F6_ATMON + F6_JUROS + F6_MULTA ), 16, 2 ),;
		F6_AUTENT,;
		F6_DTVENC ,;
		F6_DTPAGTO,;
		"",;
		cCodProd,;
		F6_NUMCONV,;
		cCodPart,;
		Alltrim( F6_EST ) + " / " + Alltrim( F6_NUMERO ),;
		A6_NUMBCO,;
		F6_AGENCIA,;
		"",;
		"",;
		"",;
		"",;
		Iif(!F6_COBREC$"",F6_COBREC,"000"),;
		F6_NUMPROC,;
		F6_INDPROC } ) ) 
		
		RegT001AF(aRegs,cAliasQry)
			
		FConcTxt( aRegs, nHdlTxt )
			
		//--------------------------------------------------------------
		//Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.
		//--------------------------------------------------------------
		If cTpSaida == "2"
			FConcST1()
		EndIf

	EndIf
			
	(cAliasQry)->( DbSkip() )
EndDo

(cAliasQry)->( DbCloseArea() )

//------------------------
//Libero Handle do Arquivo  
//------------------------
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AH

Realiza a geracao do registro T001AH do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  03/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT001AH( aWizard, cDirSystem, aArqGer )

Local cReg         := "T001AH"
Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )

Local nlI          := 0
Local nTotF  	   := 0

Local dDataDe      := aWizard[1][3]
Local dDataAte     := aWizard[1][4]

Local cRegime      := SubStr( aWizard[1][7], 1, 1 )
Local lApropDir    := aParSX6[06]
Local nMVM996TPR   := aParSX6[07]

Local aCFOPs	   := XFUNCFRec() // Funcao que retorna array com CFOPS / [1]-Considera Receita / [2]-NAO considera como Receita
Local aValor0111   := {}
Local aPeriodo     := {}
Local aRegT001AH   := {}
Local cFilBkp	   := cFilAnt

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

aPeriodo := FGerPerTAF( dDataDe, dDataAte )

For nlI:=1 To Len( aPeriodo )
	
	aRegT001AH := {}
	dDataDe  := FirstDay( aPeriodo[nlI] )
	dDataAte := aPeriodo[nlI]
	
	If !cRegime == "2" .And. !lApropDir
		
		aValor0111 := NwRecBrut(dDataDe,dDataAte,cEmpAnt,cFilAnt,aWizard,{},cFilAnt,aCFOPs,nMVM996TPR,cRegime, @nTotF, .t.,.t.)
		
		Reg0111( @aRegT001AH, aValor0111, cRegime, .T. )
		
		If Len( aRegT001AH ) > 0
			If aRegT001AH[1][3] > 0 .Or. aRegT001AH[1][4] > 0 .Or. aRegT001AH[1][5] > 0 .Or. aRegT001AH[1][6] > 0 .Or. aRegT001AH[1][7] > 0
				
				aRegT001AH[1][2] :=  DToS( dDataDe )
				FConcTxt( aRegT001AH, nHdlTxt )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTpSaida == "2"
					FConcST1()
				EndIf
				
			EndIf
		EndIf
	EndIf
Next

cFilAnt := cFilBkp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf


Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AK

Realiza a geracao do registro T001AK do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  25/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT001AK( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local cSelect   := ""
Local cWhere    := ""
Local cUnion    := ""
Local cWhere2   := ""
Local cJoin     := ""
Local cReg      := "T001AK"
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cAliasQry := GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C3Q" ) , "" )
Local lGeraT1AK := .T.

DbSelectArea("C3Q")    
C3Q->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³        
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += " CCE_COD, CCE_DESCR "
cJoin   :=  RetSqlName( "SD2" ) + " SD2	 "
cJoin 	+=	" JOIN " + RetSqlName('CDT') + " CDT ON (CDT.CDT_FILIAL  = '" + xFilial( "CDT" ) + "' AND SD2.D2_DOC = CDT.CDT_DOC AND SD2.D2_SERIE = CDT.CDT_SERIE AND SD2.D2_CLIENTE = CDT.CDT_CLIFOR AND SD2.D2_LOJA = CDT.CDT_LOJA AND CDT.D_E_L_E_T_= ' ') "
cJoin 	+=	" JOIN " + RetSqlName('CCE') + " CCE ON (CCE.CCE_FILIAL  = '" + xFilial( "CCE" ) + "' AND CCE.CCE_COD = CDT.CDT_IFCOMP AND CCE.D_E_L_E_T_= ' ') "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Saida ( SD2 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := " SD2.D2_EMISSAO >= '" + cDataDe + "' AND SD2.D2_EMISSAO <='" + cDataAte + "' "
cWhere += " AND SD2.D2_FILIAL = '" + xFilial("SD2") + "' "
cWhere += " AND SD2.D_E_L_E_T_ = '' "

cUnion := RetSqlName( "SD1" ) + " SD1	 "
cUnion +=	" JOIN " + RetSqlName('CDT') + " CDT ON (CDT.CDT_FILIAL  = '" + xFilial( "CDT" ) + "' AND SD1.D1_DOC = CDT.CDT_DOC AND SD1.D1_SERIE = CDT.CDT_SERIE AND SD1.D1_FORNECE = CDT.CDT_CLIFOR AND SD1.D1_LOJA = CDT.CDT_LOJA AND CDT.D_E_L_E_T_= ' ') "
cUnion +=	" JOIN " + RetSqlName('CCE') + " CCE ON (CCE.CCE_FILIAL  = '" + xFilial( "CCE" ) + "' AND CCE.CCE_COD = CDT.CDT_IFCOMP AND CCE.D_E_L_E_T_= ' ') "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Entrada ( SD1 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere2 := " SD1.D1_DTDIGIT >= '" + cDataDe + "' AND SD1.D1_DTDIGIT <='" + cDataAte + "' "
cWhere2 += " AND SD1.D1_FILIAL = '" + xFilial("SD1") + "' "
cWhere2 += " AND SD1.D_E_L_E_T_ = '' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cJoin     := "%" + cJoin    + "%"
cWhere    := "%" + cWhere   + "%"
cUnion    := "%" + cUnion   + "%"
cWhere2   := "%" + cWhere2  + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cJoin%
	WHERE
	%EXP:cWhere%
	UNION
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cUnion%
	WHERE
	%Exp:cWhere2%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	If lIntTAF
 
 		lGeraT1AK := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C3Q->( MsSeek( cFilialTAF + PadR( UPPER((cAliasQry)->CCE_COD) , TAMSX3("C3Q_CODINF")[1] ) ) )
			If C3Q->C3Q_TXTCOM  == PadR( UPPER((cAliasQry)->CCE_DESCR)  , TAMSX3("C3Q_TXTCOM")[1])
				lGeraT1AK := .F.
			EndIf
		EndIf
	EndIf
	
	If lGeraT1AK
		
		aRegs := {}
		
		(cAliasQry)->( Aadd( aRegs, { cReg,CCE_COD,CCE_DESCR } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT001AL

Realiza a geracao do registro T001AL do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  25/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT001AL( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local cSelect   := ""
Local cWhere    := ""
Local cUnion    := ""
Local cWhere2   := ""
Local cJoin     := ""
Local cReg      := "T001AL"
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cAliasQry := GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C3R" ) , "" )
Local lGeraT1AL := .T.

DbSelectArea("C3R")   
C3R->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += " CCE_COD, CCE_DESCR "

cJoin := 	RetSqlName( "SD2" ) + " SD2	 "
cJoin +=	" JOIN " + RetSqlName('CDA') + " CDA ON (CDA.CDA_FILIAL  = '" + xFilial( "CDA" ) + "' AND SD2.D2_DOC = CDA.CDA_NUMERO AND SD2.D2_SERIE = CDA.CDA_SERIE AND SD2.D2_CLIENTE = CDA.CDA_CLIFOR AND SD2.D2_LOJA = CDA.CDA_LOJA AND CDA.D_E_L_E_T_= ' ') "
cJoin +=	" JOIN " + RetSqlName('CCE') + " CCE ON (CCE.CCE_FILIAL  = '" + xFilial( "CCE" ) + "' AND CCE.CCE_COD = CDA.CDA_IFCOMP AND CCE.D_E_L_E_T_= ' ') "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Saida ( SD2 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := " SD2.D2_EMISSAO >= '" + cDataDe + "' AND SD2.D2_EMISSAO <='" + cDataAte + "' "
cWhere += " AND SD2.D2_FILIAL = '" + xFilial("SD2") + "' "
cWhere += " AND SD2.D_E_L_E_T_ = '' "

cUnion := RetSqlName( "SD1" ) + " SD1	 "
cUnion +=	" JOIN " + RetSqlName('CDA') + " CDA ON (CDA.CDA_FILIAL  = '" + xFilial( "CDA" ) + "' AND SD1.D1_DOC = CDA.CDA_NUMERO AND SD1.D1_SERIE = CDA.CDA_SERIE AND SD1.D1_FORNECE = CDA.CDA_CLIFOR AND SD1.D1_LOJA = CDA.CDA_LOJA AND CDA.D_E_L_E_T_= ' ') "
cUnion +=	" JOIN " + RetSqlName('CCE') + " CCE ON (CCE.CCE_FILIAL  = '" + xFilial( "CCE" ) + "' AND CCE.CCE_COD = CDA.CDA_IFCOMP AND CCE.D_E_L_E_T_= ' ') "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Entrada ( SD1 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere2 := " SD1.D1_DTDIGIT >= '" + cDataDe + "' AND SD1.D1_DTDIGIT <='" + cDataAte + "' "
cWhere2 += " AND SD1.D1_FILIAL = '" + xFilial("SD1") + "' "
cWhere2 += " AND SD1.D_E_L_E_T_ = '' "
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cJoin     := "%" + cJoin    + "%"
cWhere    := "%" + cWhere   + "%"
cUnion    := "%" + cUnion   + "%"
cWhere2   := "%" + cWhere2  + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cJoin%
	WHERE
	%EXP:cWhere%
	UNION
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cUnion%
	WHERE
	%Exp:cWhere2%
EndSql
     
DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	If lIntTAF

		lGeraT1AL := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C3R->( MsSeek( cFilialTAF + PadR( UPPER((cAliasQry)->CCE_COD), TAMSX3("C3R_CODIGO")[1]) ) )
			If C3R->C3R_DESCRI  == PadR( UPPER((cAliasQry)->CCE_DESCR)  , TAMSX3("C3R_DESCRI")[1])
				lGeraT1AL := .F.
			EndIf
		EndIf
	EndIf
	
	If lGeraT1AL
		
		aRegs := {}
		
		(cAliasQry)->( Aadd( aRegs, { cReg,CCE_COD,CCE_DESCR } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT002

Realiza a geracao do registro T002 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )           admin

@author Rodrigo Aguilar
@since  17/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT002( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local cSelect   := ""
Local cFrom     := ""
Local cWhere    := ""
Local cTpEstab  := ""
Local cAliasQry := GetNextAlias()
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cReg      := "T002"
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C2J" ) , "" )
Local nHdlTxt   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local lGeraT002 := .T.

DbSelectArea("C2J")  
C2J->(DbSetOrder(1))

DbSelectArea("C07")   
C07->(DbSetOrder(3))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += "CVB_CGC, CVB_CPF, CVB_NOME, CVB_CRC, CVB_CEP, CVB_END, CVB_COMPL, CVB_BAIRRO, "
cSelect += "CVB_TEL, CVB_FAX, CVB_EMAIL, CVB_UF, CVB_CODMUN "

cFrom   += 	RetSqlName( "CVB" ) + " CVB "

cWhere  += "( CVB_FILIAL = '" + xFilial( "CVB" ) + "' AND "
cWhere  += "(( '" + cDataDe + "' BETWEEN CVB_DTINI AND CVB_DTFIM) OR CVB_DTINI = '' ) AND "
cWhere  += "(( '" + cDataAte + "' BETWEEN CVB_DTINI AND CVB_DTFIM) OR CVB_DTFIM = '' ) AND "
cWhere  += "CVB.D_E_L_E_T_ = '' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->( !Eof() )
	
	aRegs := {}
	
	If !Empty( (cAliasQry)->CVB_CGC )
		cTpEstab := "2"
	Else
		cTpEstab := "1"
	EndIf
	
	If lIntTAF
		
		lGeraT002 := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C2J->( MsSeek( cFilialTAF + PadR( UPPER((cAliasQry)->CVB_CRC) , TAMSX3("C2J_CRC")[1] ) + (cAliasQry)->CVB_CPF + (cAliasQry)->CVB_CGC ) )
			
			If C2J->C2J_TPESTA  == PadR( cTpEstab               , TAMSX3("C2J_TPESTA")[1]) .And. ;
				C2J->C2J_NOME   == PadR( UPPER((cAliasQry)->CVB_NOME)   , TAMSX3("C2J_NOME")[1])  .And. ;
				C2J->C2J_CEP    == PadR((cAliasQry)->CVB_CEP    , TAMSX3("C2J_CEP")[1])   .And. ;
				C2J->C2J_COMPL  == PadR( UPPER((cAliasQry)->CVB_COMPL)  , TAMSX3("C2J_COMPL")[1]) .And. ;
				C2J->C2J_BAIRRO == PadR( UPPER((cAliasQry)->CVB_BAIRRO) , TAMSX3("C2J_BAIRRO")[1]).And. ;
				C2J->C2J_FONE   == PadR((cAliasQry)->CVB_TEL    , TAMSX3("C2J_FONE")[1])  .And. ;
				C2J->C2J_FAX    == PadR((cAliasQry)->CVB_FAX    , TAMSX3("C2J_FAX")[1])   .And. ;
				C2J->C2J_EMAIL  == PadR( UPPER((cAliasQry)->CVB_EMAIL)  , TAMSX3("C2J_EMAIL")[1]) .And. ;
				C2J->C2J_END    == PadR(FisGetEnd( UPPER((cAliasQry)->CVB_END),(cAliasQry)->CVB_UF )[1] , TAMSX3("C2J_END")[1]) .And. ;
				C2J->C2J_NUM    == PadR(FisGetEnd( UPPER((cAliasQry)->CVB_END),(cAliasQry)->CVB_UF )[3] , TAMSX3("C2J_NUM")[1])
				
				If !Empty( (cAliasQry)->CVB_CODMUN )
					If C07->( MsSeek( xFilial("C07") + C2J->C2J_CODMUN ) )
						If C07->C07_CODIGO == PadR((cAliasQry)->CVB_CODMUN , TAMSX3("C07_CODIGO")[1])
							lGeraT002 := .F.
						EndIf
					EndIf
				Else
					lGeraT002 := .F.
				EndIf
				
				If !Empty( (cAliasQry)->CVB_UF )
					If C09->( MsSeek( xFilial("C09") + C2J->C2J_UF ) )
						If C09->C09_UF == PadR( UPPER((cAliasQry)->CVB_UF) , TAMSX3("C09_UF")[1])
							lGeraT002 := .F.
						EndIf
					EndIf
				Else
					lGeraT002 := .F.
				EndIf
								
			Endif
			
		EndIf
		
	EndIf
	
	If lGeraT002
		
		(cAliasQry)->( Aadd( aRegs, {  cReg,;
		cTpEstab,;
		CVB_NOME,;
		CVB_CPF,;
		CVB_CRC,;
		CVB_CGC,;
		CVB_CEP,;
		"",;
		FisGetEnd( CVB_END,CVB_UF )[1],;
		FisGetEnd( CVB_END,CVB_UF )[3],;
		CVB_COMPL,;
		"",;
		CVB_BAIRRO,;
		"",;
		CVB_TEL,;
		"",;
		CVB_FAX,;
		CVB_EMAIL,;
		CVB_UF,;
		CVB_CODMUN,;
		"" } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf
	
	(cAliasQry)->( DbSkip() )
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT003

Realiza a geracao do registro T003 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
@Param cDirSystem -> Nome da Pasta do System
@Param xCompat    -> Mantido por compatibilidade
@Param nHdlT003	  -> handle do arquivo T003
@param xCompat    -> Mantido por compatibilidade
@Param aParticip  -> Array que sera preenchido com todos os participantes encontrados no T003
@Param cCdPart	  -> Código do participante específico a ser gerado

@Return ( Nil )

@obs Os parametros aParticip e cCdPart foram criados inicialmente para contemplar a geração do Bloco K
apenas. Contudo foi identificado a necessidade de ampliar a utilização desses parâmetros
na geração de outros registros. Devido a isso, a utilização da função RegT003 ficou da
seguinte forma:
  - Quando chamada a função sem envio do parâmetro cCdPart, ela irá processar os participantes
  	previstos nos JOINS da função ( documentos fiscais e seus complementos ), alimentando no final
  	o parametro aParticip
  - Quando chamada a função enviando o parâmetro cCdPart, a função entenderá que deverá ser alimentado
  	o array aParticip apenas para o participante desejado.
  - No final do processamento da função principal do extrator, antes da consolidação dos arquivos, o
  	array aParticip será descarregado no Handle do registro T003. Quando utilizado modelo banco a banco,
  	a tabela TAFST1 será gravada por demanda ( o TAF se encarrega de ordenar os registros corretamente
  	na integração ).

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT003( aWizard, cDirSystem, aArqGer, xCompat, nHdlT003, xCompat, aParticip, cCdPart )

Local cCampo	 := ""
Local cCodPart   := ""
Local cCgc       := ""
Local cAliasAIF  := ""
Local cChave     := ""
Local cCodAIF	 := ""
Local cTpPessoa  := ""
Local cCodMun    := ""
Local cClient	 := ""
Local cFornec	 := ""
Local cSql       := ""

Local cReg       := "T003"
Local cTxtSys    := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt    := IIf( nHdlT003 == 0, IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 ), nHdlT003 )

Local cMesRefIni := Substr( DToS( aWizard[1][3] ), 5, 2 )
Local cMesRefFim := Substr( DToS( aWizard[1][4] ), 5, 2 )
Local cAnoRefIni := Substr( DToS( aWizard[1][3] ), 1, 4 )
Local cAnoRefFim := Substr( DToS( aWizard[1][4] ), 1, 4 )
Local cDataDe    := DToS( aWizard[1][3] )
Local cDataAte   := DToS( aWizard[1][4] )

Local aRegs      := {}
Local cAliasQry  := GetNextAlias()
Local nCnt       := Len(aParticip) + 1
Local cTipoDB    := AllTrim(Upper(TcGetDb()))// Tipo do banco de dados

//LePrado
Local cSec := "01"

Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1H" ) , "" )
Local lGeraT003 := .T.

Local cBanco := Upper(AllTrim(TcGetDB())) 	// Banco de dados utilizado

Default nHdlT003 := 0

Default aParticip   := {}
Default cCdPart     := ''

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

DbSelectArea("C1H")   
C1H->(DbSetOrder(1))

DbSelectArea("C07")   
C07->(DbSetOrder(3))

DbSelectArea("C08")   
C08->(DbSetOrder(3))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

DbSelectArea("AIF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Verifica se esta sendo chamado pelo bloco K
If Empty(cCdPart)

	cSql := " SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, " 
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, "
	cSql += " A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR "
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL= '" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' "
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' " 
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' " 
	cSql += " AND SF3.F3_CLIEFOR=SA1.A1_COD "
	cSql += " AND SF3.F3_LOJA=SA1.A1_LOJA "
	cSql += " AND SF3.F3_TIPO NOT IN('D','B') "
	cSql += " AND SF3.F3_CFO>'4' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "	
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, "
	cSql += " A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, "
	cSql += " A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, "
	cSql += " A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR "
	cSql += " FROM " + RetSqlName('SA2') + " SA2 "
	cSql += " WHERE SA2.A2_FILIAL='" + xFilial('SA2') + "' AND SA2.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' " 
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA2.A2_COD "
	cSql += " AND SF3.F3_LOJA=SA2.A2_LOJA "
	cSql += " AND SF3.F3_CFO>'4' "
	cSql += " AND SF3.F3_TIPO IN('D','B') "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
		cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "	
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, "
	cSql += " A1_TEL TEL, A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR "
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' " 
	cSql += " AND SA1.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF6') + " SF6 "
	cSql += " WHERE SF6.F6_FILIAL='" + xFilial('SF6') + "' " 
	cSql += " AND SF6.F6_EST=SA1.A1_EST "
	cSql += " AND SF6.F6_CLIFOR=SA1.A1_COD "
	cSql += " AND SF6.F6_LOJA=SA1.A1_LOJA "
	cSql += " AND SF6.F6_ANOREF>='" + cAnoRefIni + "' "
	cSql += " AND SF6.F6_ANOREF<='" + cAnoRefFim + "' " 
	cSql += " AND SF6.F6_MESREF>='" + cMesRefIni + "' " 
	cSql += " AND SF6.F6_MESREF>='" + cMesRefFim + "' " 
	cSql += " AND SF6.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, 	A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, "
	cSql += " A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR "
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('CDD') + " CDD "
	cSql += " ON CDD.CDD_FILIAL=SF3.F3_FILIAL "
	cSql += " AND CDD.CDD_TPMOV='S' "
	cSql += " AND CDD.CDD_DOC=SF3.F3_NFISCAL "
	cSql += " AND CDD.CDD_SERIE=SF3.F3_SERIE "
	cSql += " AND CDD.CDD_CLIFOR=SF3.F3_CLIEFOR "
	cSql += " AND CDD.CDD_LOJA=SF3.F3_LOJA "
	cSql += " AND CDD.D_E_L_E_T_ <> '*' "
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' "
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA1.A1_COD "
	cSql += " AND SF3.F3_LOJA=SA1.A1_LOJA "
	cSql += " AND SF3.F3_CFO>'4' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "	
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, "
	cSql += " A1_TEL TEL, A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR "
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('CDF') + " CDF  "
	cSql += " ON CDF.CDF_FILIAL=SF3.F3_FILIAL "
	cSql += " AND CDF.CDF_TPMOV='S' "
	cSql += " AND CDF.CDF_SERIE=SF3.F3_SERIE "
	cSql += " AND CDF.CDF_DOC=SF3.F3_NFISCAL "
	cSql += " AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR "
	cSql += " AND CDF.CDF_LOJA=SF3.F3_LOJA "
	cSql += " AND CDF.D_E_L_E_T_ <> '*' "  
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' "
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA1.A1_COD "
	cSql += " AND SF3.F3_LOJA=SA1.A1_LOJA "
	cSql += " AND SF3.F3_CFO>'4' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "	
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
	
					
	cSql += " UNION "
	cSql += " SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, "
	cSql += " A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, "
	cSql += " A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, "
	cSql += " A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR "
	cSql += " FROM " + RetSqlName('SA2') + " SA2 "
	cSql += " WHERE SA2.A2_FILIAL='" + xFilial('SA2') + "' "
	cSql += " AND SA2.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA2.A2_COD " 
	cSql += " AND SF3.F3_LOJA=SA2.A2_LOJA "
	cSql += " AND SF3.F3_CFO<'5' "
	cSql += " AND SF3.F3_TIPO NOT IN('D','B') "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, "
	cSql += " A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR "
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA1.A1_COD "
	cSql += " AND SF3.F3_LOJA=SA1.A1_LOJA "
	cSql += " AND SF3.F3_CFO <'5' "
	cSql += " AND SF3.F3_TIPO IN('D','B') "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, "
	cSql += " A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, "
	cSql += " A2_END ENDER, A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, "
	cSql += " A2_CEP CEP, A2_DDD DDD, A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, "
	cSql += " A2_TIPO PESSOA, 'FOR' CLIFOR "
	cSql += " FROM " + RetSqlName('SA2') + " SA2 "
	cSql += " WHERE SA2.A2_FILIAL='" + xFilial('SA2') + "' "
	cSql += " AND SA2.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('CDD') + " CDD "
	cSql += " ON CDD.CDD_FILIAL=SF3.F3_FILIAL "
	cSql += " AND CDD.CDD_TPMOV='E' "
	cSql += " AND CDD.CDD_SERIE=SF3.F3_SERIE "
	cSql += " AND CDD.CDD_DOC=SF3.F3_NFISCAL "
	cSql += " AND CDD.CDD_CLIFOR=SF3.F3_CLIEFOR "
	cSql += " AND CDD.CDD_LOJA=SF3.F3_LOJA "
	cSql += " AND CDD.D_E_L_E_T_ <> '*' "  
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA2.A2_COD 
	cSql += " AND SF3.F3_LOJA=SA2.A2_LOJA 
	cSql += " AND SF3.F3_CFO <'5'
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif 
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION
	cSql += " SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
	cSql += " A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
	cSql += " A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
	cSql += " A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
	cSql += " FROM " + RetSqlName('SA2') + " SA2 "
	cSql += " WHERE SA2.A2_FILIAL='" + xFilial('SA2') + "' "
	cSql += " AND SA2.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('CDF') + " CDF "
	cSql += " ON CDF.CDF_FILIAL=SF3.F3_FILIAL "
	cSql += " AND CDF.CDF_TPMOV='E' " 
	cSql += " AND CDF.CDF_SERIE=SF3.F3_SERIE "
	cSql += " AND CDF.CDF_DOC=SF3.F3_NFISCAL "
	cSql += " AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR "
	cSql += " AND CDF.CDF_LOJA=SF3.F3_LOJA "
	cSql += " AND CDF.D_E_L_E_T_ <> '*' "  
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' " 
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CLIEFOR=SA2.A2_COD "
	cSql += " AND SF3.F3_LOJA=SA2.A2_LOJA "
	cSql += " AND SF3.F3_CFO <'5' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
					
	cSql += " UNION "
	cSql += " SELECT A4_FILIAL FILIAL, A4_COD COD, ' ' LOJA, A4_NOME NOME, A4_CODPAIS PAIS, "
	cSql += " A4_CGC CGC, A4_INSEST INSCR, A4_COD_MUN CODMUN, A4_SUFRAMA SUFRAMA, "
	cSql += " A4_END ENDER, A4_COMPLEM COMPLEM, A4_BAIRRO BAIRRO, A4_EST EST, A4_CEP CEP, "
	cSql += " A4_DDD DDD, A4_TEL TEL, ' ' FAX, A4_EMAIL EMAIL, ' ' PESSOA, 'TRA' CLIFOR "
	cSql += " FROM " + RetSqlName('SA4') + " SA4 "
	cSql += " WHERE SA4.A4_FILIAL='" + xFilial('SA4') + "' "
	cSql += " AND SA4.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('SF2') + " SF2  "
	cSql += " ON SF2.F2_FILIAL=SF3.F3_FILIAL " 
	cSql += " AND SF2.F2_SERIE=SF3.F3_SERIE "
	cSql += " AND SF2.F2_DOC=SF3.F3_NFISCAL "
	cSql += " AND SF2.F2_CLIENT=SF3.F3_CLIEFOR "
	cSql += " AND SF2.F2_LOJA=SF3.F3_LOJA "
	cSql += " AND SF2.D_E_L_E_T_ <> '*' "  
	cSql += " JOIN " + RetSqlName('CD6') + " CD6  "
	cSql += " ON CD6.CD6_FILIAL=SF2.F2_FILIAL "
	cSql += " AND CD6.CD6_TPMOV='S' "
	cSql += " AND CD6.CD6_SERIE=SF2.F2_SERIE "
	cSql += " AND CD6.CD6_DOC=SF2.F2_DOC "
	cSql += " AND CD6.CD6_CLIFOR=SF2.F2_CLIENT "
	cSql += " AND CD6.CD6_LOJA=SF2.F2_LOJA "
	cSql += " AND CD6.D_E_L_E_T_ <> '*' "  
	cSql += " WHERE SF3.F3_FILIAL='" + xFilial('SF3') + "' "
	cSql += " AND SF3.F3_ENTRADA>='" + cDataDe + "' "
	cSql += " AND SF3.F3_ENTRADA<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CFO >'4' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif
	cSql += " AND SF3.D_E_L_E_T_ <> '*' ) "
			
	cSql += " UNION "
	cSql += " SELECT A4_FILIAL FILIAL, A4_COD COD, ' ' LOJA, A4_NOME NOME, A4_CODPAIS PAIS, "
	cSql += " A4_CGC CGC, A4_INSEST INSCR, A4_COD_MUN CODMUN, A4_SUFRAMA SUFRAMA, A4_END ENDER, "
	cSql += " A4_COMPLEM COMPLEM, A4_BAIRRO BAIRRO, A4_EST EST, A4_CEP CEP, A4_DDD DDD, "
	cSql += " A4_TEL TEL, ' ' FAX, A4_EMAIL EMAIL, ' ' PESSOA, 'TRA' CLIFOR "
	cSql += " FROM " + RetSqlName('SA4') + " SA4 "
	cSql += " WHERE SA4.A4_FILIAL='" + xFilial('SA4') + "' "
	cSql += " AND SA4.D_E_L_E_T_ <> '*' " 
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF3') + " SF3 "
	cSql += " JOIN " + RetSqlName('SF1') + " SF1  "
	cSql += " ON SF1.F1_FILIAL=SF3.F3_FILIAL "
	cSql += " AND SF1.F1_SERIE=SF3.F3_SERIE "
	cSql += " AND SF1.F1_DOC=SF3.F3_NFISCAL "
	cSql += " AND SF1.F1_FORNECE=SF3.F3_CLIEFOR "
	cSql += " AND SF1.F1_LOJA=SF3.F3_LOJA "
	cSql += " AND SF1.D_E_L_E_T_ <> '*' "  
	cSql += " JOIN " + RetSqlName('CD6') + " CD6  "
	cSql += " ON CD6.CD6_FILIAL=SF1.F1_FILIAL "
	cSql += " AND CD6.CD6_TPMOV='E' "
	cSql += " AND CD6.CD6_SERIE=SF1.F1_SERIE "
	cSql += " AND CD6.CD6_DOC=SF1.F1_DOC "
	cSql += " AND CD6.CD6_CLIFOR=SF1.F1_FORNECE "
	cSql += " AND CD6.CD6_LOJA=SF1.F1_LOJA "
	cSql += " AND CD6.D_E_L_E_T_ <> '*' "  
	cSql += " WHERE SF1.F1_FILIAL='" + xFilial('SF1') + "' "
	cSql += " AND SF1.F1_EMISSAO>='" + cDataDe + "' "
	cSql += " AND SF1.F1_EMISSAO<='" + cDataAte + "' "
	cSql += " AND SF3.F3_CFO <'5' "
	if lGeraST2TAF
		cSql += " AND SF3.F3_NFISCAL = '" + aWizard[1][11] + "' "
		cSql += " AND SF3.F3_SERIE   = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND SF3.F3_NFISCAL >= '" + aWizard[1][11] + "' "
			cSql += " AND SF3.F3_NFISCAL <= '" + aWizard[1][12] + "' "
		endif
	endif
	cSql += " AND SF1.D_E_L_E_T_ <> '*' ) "
		
	cSql += " UNION "
	cSql += " SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, "
	cSql += " A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLISL4' CLIFOR
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' "  
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SL4') + " SL4 , " + RetSqlName('SL1') + " SL1 "
	cSql += " WHERE SL4.L4_FILIAL = SL1.L1_FILIAL "
	cSql += " AND SL1.L1_FILIAL = '" + xFilial('SL1') + "' "
	cSql += " AND SL4.L4_NUM 	= SL1.L1_NUM "
	cSql += " AND SL1.L1_EMISNF >='" + cDataDe + "' "
	cSql += " AND SL1.L1_EMISNF <='" + cDataAte + "' "
	cSql += " AND SL1.L1_DOC <> ' ' "
	cSql += " AND (SL1.L1_CARTAO > 0 OR SL1.L1_VLRDEBI > 0 ) "
	cSql += " AND (SL4.L4_FORMA = 'CC' OR SL4.L4_FORMA = 'CD' ) "
	cSql += " AND SL4.D_E_L_E_T_ = ' ' "
	cSql += " AND SL1.D_E_L_E_T_ = ' ' "
	
	If cTipoDB $ "ORACLE|DB2"
        cSql += " AND SUBSTR(SL4.L4_ADMINIS,1,3) = RTrim(SA1.A1_COD) ) "
    ElseIf cTipoDB == "INFORMIX"
        cSql += " AND SL4.L4_ADMINIS[1,3] = SA1.A1_COD ) "
    Else
        cSql += " AND SUBSTRING(SL4.L4_ADMINIS,1,3) = SA1.A1_COD ) "
    EndIf

	cSql += " UNION "
	cSql += " SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, "
	cSql += " A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, "
	cSql += " A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, "
	cSql += " A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
	cSql += " FROM " + RetSqlName('SA1') + " SA1 "
	cSql += " WHERE SA1.A1_FILIAL='" + xFilial('SA1') + "' "
	cSql += " AND SA1.D_E_L_E_T_ <> '*' "  
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF9') + " SF9  "
	cSql += " WHERE SF9.F9_FILIAL = '" + xFilial('SF9') + "' "
	cSql += " AND SF9.F9_CLIENTE = SA1.A1_COD  "
	cSql += " AND SF9.F9_LOJACLI = SA1.A1_LOJA "
	if lGeraST2TAF
		cSql += " AND ( (SF9.F9_DTEMINE >='" + cDataDe + "' "
		cSql += " AND SF9.F9_DTEMINE <='" + cDataAte + "' "
		cSql += " AND SF9.F9_DOCNFE = '" + aWizard[1][11] + "' "
		cSql += " AND SF9.F9_SERNFE = '" + aWizard[1][13] + "' ) "
		cSql += " OR ( SF9.F9_DTEMINS >='" + cDataDe + "' "
		cSql += " AND SF9.F9_DTEMINS <='" + cDataAte + "' "
		cSql += " AND SF9.F9_DOCNFS = '" + aWizard[1][11] + "' "
		cSql += " AND SF9.F9_SERNFS = '" + aWizard[1][13] + "' ) ) "
	else
		if !empty( aWizard[1][12] )
			cSql += " AND ( ( SF9.F9_DOCNFE >= '" + aWizard[1][11] + "' "
			cSql += " AND SF9.F9_DOCNFE <= '" + aWizard[1][12] + "') "
			cSql += " OR ( SF9.F9_DOCNFS >= '" + aWizard[1][11] + "' "
			cSql += " AND SF9.F9_DOCNFS <= '" + aWizard[1][12] + "')) "
		endif
	endif
	cSql += " AND SF9.D_E_L_E_T_ = ' ' ) "
	
	cSql += " UNION "
	cSql += " SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
	cSql += " A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
	cSql += " A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
	cSql += " A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
	cSql += " FROM " + RetSqlName('SA2') + " SA2 "
	cSql += " WHERE SA2.A2_FILIAL='" + xFilial('SA2') + "' "
	cSql += " AND SA2.D_E_L_E_T_ <> '*' "  
	cSql += " AND EXISTS( SELECT 1 FROM " + RetSqlName('SF9') + " SF9  "
	cSql += " WHERE SF9.F9_FILIAL = '" + xFilial('SF9') + "' "
	cSql += " AND SF9.F9_FORNECE = SA2.A2_COD  "
	cSql += " AND SF9.F9_LOJAFOR = SA2.A2_LOJA  "
	if lGeraST2TAF
		cSql += " AND ( ( SF9.F9_DTEMINE >='" + cDataDe + "' "
		cSql += " AND SF9.F9_DTEMINE <='" + cDataAte + "' "
		cSql += " AND SF9.F9_DOCNFE = '" + aWizard[1][11] + "' "
		cSql += " AND SF9.F9_SERNFE = '" + aWizard[1][13] + "' ) "
		cSql += " OR ( SF9.F9_DTEMINS >='" + cDataDe + "' "
		cSql += " AND SF9.F9_DTEMINS <='" + cDataAte + "' "
		cSql += " AND SF9.F9_DOCNFS = '" + aWizard[1][11] + "' "
		cSql += " AND SF9.F9_SERNFS = '" + aWizard[1][13] + "' ) ) "
	else
	
		cSql += " AND SF9.F9_DTEMINE >='" + cDataDe + "' "
		cSql += " AND SF9.F9_DTEMINE <='" + cDataAte + "' "
			
		if !empty( aWizard[1][12] )
			cSql += " AND ( ( SF9.F9_DOCNFE >= '" + aWizard[1][11] + "' "
			cSql += " AND SF9.F9_DOCNFE <= '" + aWizard[1][12] + "') "
			cSql += " OR ( SF9.F9_DOCNFS >= '" + aWizard[1][11] + "' "
			cSql += " AND SF9.F9_DOCNFS <= '" + aWizard[1][12] + "')) "
		endif
	endif
	cSql += " AND SF9.D_E_L_E_T_ = ' ' ) "

	DBUseArea( .T., "TOPCONN", TCGenQry( ,, cSql ), cAliasQry )

//Desvio para quando enviado o parâmetro cCdPart, neste caso fazer uma pesquisa exata pelo participante
Else

	if Substr(Upper(cCdPart), 1, 1) == "C"
		cClient  := Padr( Substr(cCdPart,2) , TamSX3( "A1_COD" )[1] )
	elseif Substr(Upper(cCdPart), 1, 1) == "F"
		cFornec	 := Padr( Substr(cCdPart,2) , TamSX3( "A2_COD" )[1] )
	endif
	
	BeginSql Alias cAliasQry
		SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
			A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
			A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, 
			A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
			FROM %Table:SA1% SA1
			WHERE SA1.A1_FILIAL=%xFilial:SA1% 
			AND SA1.A1_COD = %Exp:cClient%	
			AND SA1.%NotDel% 
			
		UNION
		
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
			A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
			A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
			A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
			FROM %Table:SA2% SA2
			WHERE SA2.A2_FILIAL=%xFilial:SA2% 
			AND SA2.A2_COD = %Exp:cFornec%
			AND SA2.%NotDel%
	EndSql

Endif

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	cCodPart  := ""
	cCpf      := ""
	cCgc      := ""
	cTpPessoa := ""
	cCodMun   := ""
	
	If AllTrim((cAliasQry)->CLIFOR) == "CLI"
		cCodPart  :=  "C" + (cAliasQry)->COD + (cAliasQry)->LOJA
		cAliasAIF := "SA1"
	ElseIf AllTrim((cAliasQry)->CLIFOR) == "CLISL4"
		cCodPart  :=  "C" + Padr( (cAliasQry)->COD , TamSX3( "A1_COD" )[1] ) + (cAliasQry)->LOJA
		cAliasAIF := "SA1"
	ElseIf AllTrim((cAliasQry)->CLIFOR) == "TRA"
		cCodPart  :=  "T" + (cAliasQry)->COD + (cAliasQry)->LOJA
		cAliasAIF := "SA4"
	Else
		cCodPart  :=  "F" + (cAliasQry)->COD + (cAliasQry)->LOJA
		cAliasAIF := "SA2"
	EndIf
	
	cCodAIF := (cAliasQry)->COD
	
	// Verificar qual o Tipo de Pessoa e CPF/CGC
	If AllTrim((cAliasQry)->CLIFOR) $ "CLI|FOR|CLISL4" .And. AllTrim((cAliasQry)->PESSOA) <> "X" //Se tipo X(Outros), deve verificar se eh CPF ou CNPJ
		If AllTrim((cAliasQry)->PESSOA) == "F"
			cCpf := (cAliasQry)->CGC // CPF
			cTpPessoa := "1"
		ElseIf AllTrim((cAliasQry)->PESSOA) == "J"
			cCgc := (cAliasQry)->CGC // CGC
			cTpPessoa := "2"
		EndIf
	Else
		If Len(AllTrim((cAliasQry)->CGC)) == 11
			cCpf := (cAliasQry)->CGC // CPF
			cTpPessoa := "1"
		ElseIf Len(AllTrim((cAliasQry)->CGC)) == 14
			cCgc := (cAliasQry)->CGC // CGC
			cTpPessoa := "2"
		EndIf
	EndIf
	
	If (cAliasQry)->EST == "EX"
		cCodMun := "99999"
	Else
		cCodMun := (cAliasQry)->CODMUN
	EndIf
	
	If lIntTAF

		dbSelectArea(cAliasQry)
		lGeraT003 := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1H->( MsSeek( cFilialTAF + PadR( UPPER(cCodPart) , TAMSX3("C1H_CODPAR")[1] ) ) )

			If  C1H->C1H_PPES   == PadR(cTpPessoa     , TAMSX3("C1H_PPES")[1])  .And. ;
				C1H->C1H_NOME   == PadR(UPPER(NOME)   , TAMSX3("C1H_NOME")[1])  .And. ;
				C1H->C1H_END    == PadR(FisGetEnd(UPPER(ENDER),EST)[1] , TAMSX3("C1H_END")[1]) .And. ;
				C1H->C1H_NUM    == PadR(IIf(!Empty( FisGetEnd( ENDER, EST )[2] ), FisGetEnd( ENDER, EST )[3], "SN" ) , TAMSX3("C1H_NUM")[1]) .And. ;
				C1H->C1H_COMPL  == PadR(UPPER(COMPLEM), TAMSX3("C1H_COMPL")[1]) .And. ;
				C1H->C1H_BAIRRO == PadR(UPPER(BAIRRO) , TAMSX3("C1H_BAIRRO")[1]).And. ;
				C1H->C1H_CEP    == PadR(CEP           , TAMSX3("C1H_CEP")[1])   .And. ;
				C1H->C1H_DDD    == PadR(DDD           , TAMSX3("C1H_DDD")[1])   .And. ;
				C1H->C1H_FONE   == PadR(TEL           , TAMSX3("C1H_FONE")[1])  .And. ;
				C1H->C1H_FAX    == PadR(FAX           , TAMSX3("C1H_FAX")[1])   .And. ;
				C1H->C1H_EMAIL  == PadR(UPPER(EMAIL)  , TAMSX3("C1H_EMAIL")[1]) .And. ;
				C1H->C1H_CNPJ   == PadR(cCGC          , TAMSX3("C1H_CNPJ")[1])  .And. ;
				C1H->C1H_CPF    == PadR(cCPF          , TAMSX3("C1H_CPF")[1])   .And. ;
				C1H->C1H_IE     == PadR(INSCR         , TAMSX3("C1H_IE")[1])    .And. ;
				C1H->C1H_SUFRAM == PadR(UPPER(SUFRAMA), TAMSX3("C1H_SUFRAM")[1]) 

				If !Empty(cCodMun)
					If C07->( MsSeek( xFilial("C07") + C1H->C1H_CODMUN ) )
						If C07->C07_CODIGO == PadR(cCodMun , TAMSX3("C07_CODIGO")[1])
		   					lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf
				
				If !Empty(PAIS)
					If C08->( MsSeek( xFilial("C08") + C1H->C1H_CODPAI ) )
						If C08->C08_CODIGO == PadR( PAIS , TAMSX3("C08_CODIGO")[1])
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf

				If !Empty(EST)
					If C09->( MsSeek( xFilial("C09") + C1H->C1H_UF ) )
						If C09->C09_UF == PadR(EST , TAMSX3("C09_UF")[1])
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf

            EndIf

      	EndIf
		
	EndIf
	        
	If lGeraT003
		
		(cAliasQry)->( Aadd( aParticip, { {cReg,;
		cCodPart,;
		NOME,;
		PAIS,;
		cCgc,;
		cCpf,;
		INSCR,;
		cCodMun,;
		SUFRAMA,;
		"",;
		FisGetEnd( ENDER, EST )[1],;
		Iif( !Empty( FisGetEnd( ENDER, EST )[2] ), FisGetEnd( ENDER, EST )[3], "SN" ),;
		COMPLEM,;
		"",;
		BAIRRO,;
		EST,;
		CEP,;
		DDD,;
		TEL,;
		DDD,;
		FAX,;
		EMAIL,;
		DToS( dDataBase ),;
		cTpPessoa }} ) )	
		
		//Tratamento para geração do participante para os itens do bloco k
		nHdlT003 := nHdlTxt	
		
		If cAliasAIF == "SA4"
			AIF->(DbSetOrder(3))
			AIF->(dbGoTop())
			
			If 	AIF->(MsSeek( cFilAnt+(cAliasQry)->FILIAL+cAliasAIF+cCodAIF) , .T. )
				
				cChave := cFilAnt+(cAliasQry)->FILIAL+cAliasAIF+cCodAIF
				cSec := "01"
				While AIF->( !Eof() .And. cChave == AIF->AIF_FILIAL+AIF->AIF_FILTAB+AIF->AIF_TABELA+AIF->AIF_TRANSP)
					
					cCampo := FDeParaTAF("SA4_AIF", {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU})
					
					If AllTrim(cCampo) <> ""

						//LePrado
						cSec := Soma1(cSec)
						//Conout("cSec 1 ------->>>>>" + cSec)
						AIF->( Aadd( aParticip[len(aParticip)], {  "T003AA",;
						DtoS(AIF_DATA),;
						AIF_HORA+":" + cSec,;
						cCampo,;
						AIF_CONTEU } ) )
												
					EndIf
					AIF->( DbSkip() )
				EndDo
			EndIf
		Else
			AIF->(DbSetOrder(1))
			AIF->(dbGoTop())
			
			If 	AIF->(MsSeek( cFilAnt+(cAliasQry)->FILIAL+cAliasAIF+cCodAIF+AllTrim((cAliasQry)->LOJA) , .T. ) )
				
				cChave := cFilAnt+(cAliasQry)->FILIAL+cAliasAIF+cCodAIF+AllTrim((cAliasQry)->LOJA)
				cSec := "01"
				While AIF->( !Eof() .And. cChave == AIF->AIF_FILIAL+AIF->AIF_FILTAB+AIF->AIF_TABELA+AIF->AIF_CODIGO+AllTrim(AIF->AIF_LOJA))
					
					cCampo := FDeParaTAF("SA1_AIF", {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU})
					If AllTrim(cCampo) <> ""
						/*AIF->( Aadd( aRegs, {  "T003AA",;
						DtoS(AIF_DATA),;
						AIF_HORA+":00",;
						cCampo,;
						AIF_CONTEU } ) )
						*/
						//LePrado
						cSec := Soma1(cSec)
						//Conout("cSec 1 ------->>>>>" + cSec)
						AIF->( Aadd( aParticip[len(aParticip)], {  "T003AA",;
						DtoS(AIF_DATA),;
						AIF_HORA+":" + cSec,;
						cCampo,;
						AIF_CONTEU } ) )
						
					EndIf
					AIF->( DbSkip() )
				EndDo
			EndIf
		EndIf
		
		
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )


Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT004

Realiza a geracao do registro T004 do TAF

@Param cDirSystem -> Caminho de Destino
aRegT004   -> Array com informacoes do registro

@Return ( Nil )

@author Rodrigo Aguilar
@since  25/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT004( cDirSystem, aRegT004, aArqGer )
	
	Local cReg     := "T004"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local nlI  := 0
	
	Local aRegs := {}
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	For nlI := 1 To Len( aRegT004 )
		Aadd( aRegs, { cReg,;
			aRegT004[nlI][3],;
			aRegT004[nlI][4],;
			aRegT004[nlI][5],;
			aRegT004[nlI][6],;
			aRegT004[nlI][7] } )
	Next
	
	FConcTxt( aRegs, nHdlTxt )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2" .And. Len(aRegT004) > 0
		FConcST1()
	EndIf
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT005

Realiza a geracao do registro T005 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  21/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT005( aWizard, cDirSystem, aArqGer )

Local cSelect	   := ""
Local cFrom 	   := ""
Local cWhere 	   := ""

Local cReg         := "T005"
Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )

Local aRegs    := {}

Local cAliasQry  := GetNextAlias()
Local cFilialTAF := IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1J" ) , "" )
Local lGeraT005  := .T.

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

DbSelectArea("C1J")    
C1J->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += "DISTINCT AH_UNIMED, AH_UMRES "
cFrom   += RetSqlName( "SAH" ) + " SAH	 "
cWhere  += " AH_FILIAL = '" + xFilial( "SAH" ) + "' AND "
cWhere	+= "SAH.D_E_L_E_T_ = ''"

If lGeraST2TAF
	If cEntSaiSFT == 'E' //cEntSaiSFT variável private, estará preenchida apenas na integração on-line
		cWhere  += " AND EXISTS ( SELECT D1_COD FROM " + RetSqlName( "SD1" ) + " SD1 "
		cWhere  += " 		  JOIN " + RetSqlName( "SB1" ) + " SB1 ON( B1_FILIAL = '" + xFilial( "SB1" ) + "' AND SB1.D_E_L_E_T_ = '' AND "	
		cWhere  += " 		  SB1.B1_COD = SD1.D1_COD  )"
		cWhere  += "		  WHERE SAH.AH_UNIMED = B1_UM  AND SD1.D_E_L_E_T_ = '' AND "
		cWhere  += " 		  SD1.D1_FILIAL = '" + xFilial( "SD1" ) + "' AND SD1.D1_DOC = '" + aWizard[1][11] + "' AND SD1.D1_SERIE='" + aWizard[1][13] + "' )"
	Else
		cWhere  += " AND EXISTS ( SELECT SD2.D2_COD FROM " + RetSqlName( "SD2" ) + " SD2 "
		cWhere  += " 		  JOIN " + RetSqlName( "SB1" ) + " SB1 ON( B1_FILIAL = '" + xFilial( "SB1" ) + "' AND SB1.D_E_L_E_T_ = '' AND "	
		cWhere  += " 		  SB1.B1_COD = SD2.D2_COD  )"
		cWhere  += "		  WHERE SAH.AH_UNIMED = B1_UM  AND SD2.D_E_L_E_T_ = '' AND "
		cWhere  += " 		  SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' AND SD2.D2_DOC = '" + aWizard[1][11] + "' AND SD2.D2_SERIE='" + aWizard[1][13] + "' )"
	EndIf
else
	
		cWhere  += " AND ((EXISTS ( SELECT SD1.D1_COD FROM " + RetSqlName( "SD1" ) + " SD1 "
		cWhere  += " 		  JOIN " + RetSqlName( "SB1" ) + " SB1 ON( SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' AND SB1.D_E_L_E_T_ = '' AND "
		cWhere  += " 		  SB1.B1_COD = SD1.D1_COD  )"
		cWhere  += "		  WHERE SAH.AH_UNIMED = SB1.B1_UM  AND SD1.D_E_L_E_T_ = '' AND SD1.D1_FILIAL = '" + xFilial( "SD1" ) + "' "
		If !empty( aWizard[1][12] )
			cWhere  += " 		AND  SD1.D1_DOC >= '" + aWizard[1][11] + "' AND SD1.D1_DOC <='" + aWizard[1][12] + "' )"	
		Else
			cWhere  += " )"
		EndiF
		
		cWhere  += ") OR "
		
		cWhere  += "  (EXISTS ( SELECT SD2.D2_COD FROM " + RetSqlName( "SD2" ) + " SD2 "
		cWhere  += " 		  JOIN " + RetSqlName( "SB1" ) + " SB1 ON( B1_FILIAL = '" + xFilial( "SB1" ) + "' AND SB1.D_E_L_E_T_ = '' AND "
		cWhere  += " 		  SB1.B1_COD = SD2.D2_COD  )"
		cWhere  += "		  WHERE SAH.AH_UNIMED = SB1.B1_UM  AND SD2.D_E_L_E_T_ = '' AND SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' "
		If !empty( aWizard[1][12] )
			cWhere  += " 		AND  SD2.D2_DOC >= '" + aWizard[1][11] + "' AND SD2.D2_DOC <='" + aWizard[1][12] + "' )))"	
		Else
			cWhere  += " )))"
		EndIF
	

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cFrom     := "%" + cFrom    + "%"
cWhere    := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
EndSql

dbSelectArea( cAliasQry )

While (cAliasQry)->(!Eof())
	
	If lIntTAF
		
		lGeraT005 := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1J->( MsSeek( cFilialTAF + PadR( UPPER((cAliasQry)->AH_UNIMED ), TAMSX3("C1J_CODIGO")[1]) ) )
			If C1J->C1J_DESCRI == PadR( UPPER((cAliasQry)->AH_UMRES) , TAMSX3("C1J_DESCRI")[1])
				lGeraT005 := .F.
			EndIf
		EndIf
		
	EndIf
	
	If lGeraT005
		aRegs := {}
		
		(cAliasQry)->( Aadd( aRegs, { cReg ,(cAliasQry)->AH_UNIMED, (cAliasQry)->AH_UMRES, " " } ))
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} RegT007

Realiza a geracao do registro T007 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
@Param cDirSystem -> Nome da Pasta do System
@Param aArqGer
@Param aLaySel
@Param lDefLayout
@Param nHdlT007   -> Handle do arquivo T007
@Param xCompat    -> Mantido por compatibilidade
@Param aProdutos  -> Array que sera preenchido com todos os produtos encontrados no T007
@Param cCodProd	  -> Código do produto a ser gerado(parâmetro para bloco K)
   
@Return ( Nil )

@obs Os parametros aProdutos e cCodProd foram criados inicialmente para contemplar a geração do Bloco K
apenas. Contudo foi identificado a necessidade de ampliar a utilização desses parâmetros
na geração de outros registros. Devido a isso, a utilização da função RegT007 ficou da
seguinte forma:
  - Quando chamada a função sem envio do parâmetro cCodProd, ela irá processar os produtos
  	previstos nos JOINS da função ( documentos fiscais e seus complementos ), alimentando no final
  	o parametro aProdutos
  - Quando chamada a função enviando o parâmetro cCodProd, a função entenderá que deverá ser alimentado
  	o array aProdutos apenas para o produto desejado.
  - No final do processamento da função principal do extrator, antes da consolidação dos arquivos, o
  	array aProdutos será descarregado no Handle do registro T003. Quando utilizado modelo banco a banco,
  	a tabela TAFST1 será gravada por demanda ( o TAF se encarrega de ordenar os registros corretamente
  	na integração ).

@author Rodrigo Aguilar
@since  22/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT007( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, nHdlT007, xCompat, aProdutos, cCodProd )

Local aRegs     := {}
Local aRegT006  := {}
Local aReg0210  := {}
Local aSpedProd := {} 

Local cSelect   := ""
Local cFrom     := ""
Local cWhere    := ""
Local cChave    := ""
Local cCampo    := ""
Local cTipoPrd  := ""
Local cCodGen   := ""
Local cReg      := "T007"
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cAliasQry := GetNextAlias()
Local cSec 	    := "01"
Local cCmpIncB1 := SuperGetMV("MV_DTINCB1")
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1L" ) , "" )

Local nHdlTxt   := IIf( nHdlT007 == 0, IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 ), nHdlT007 )
Local nICMPAD   := SuperGetMV("MV_ICMPAD",,18)
Local nAlqProd  := 0

Local lSpedProd := ExistBlock("SPEDPROD")
Local lGeraT007 := .T.
Local cCodIss   := ""

Default nHdlT007 := 0

Default aProdutos   := {}
Default cCodProd    := ""

DbSelectArea("C1L")
C1L->(DbSetOrder(1))

DbSelectArea("C1J") 
C1J->(DbSetOrder(3))

DbSelectArea("C2M")  
C2M->(DbSetOrder(3))
 
DbSelectArea("C3Z")  
C3Z->(DbSetOrder(3))

DbSelectArea("C0B")   
C0B->(DbSetOrder(3))

DbSelectArea("C03")   
C03->(DbSetOrder(3))

DbSelectArea("C0A")     
C0A->(DbSetOrder(3))

DbSelectArea("C3V")      
C3V->(DbSetOrder(3))

DbSelectArea("C3X")      
C3X->(DbSetOrder(3))

DbSelectArea("CDN")      
CDN->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

DbSelectArea("AIF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += " B1_COD, B1_DESC, B1_CODBAR, B1_UM, B1_TIPO, "
cSelect += " B1_CODISS, B1_ORIGEM, B1_PICM, B1_IPI, B1_SEGUM ,B1_CONV, B1_FILIAL FILIAL, "
cSelect += " B1_POSIPI, B1_EX_NCM, B5_CODGRU, B5_TABINC "
If !Empty(cCmpIncB1)
	cSelect += ", " + AllTrim(cCmpIncB1) + " INCB1"
Else
	cSelect += ", '' INCB1"
EndIf
cFrom   += RetSqlName( "SB1" ) + " SB1	 "
cFrom	 += " LEFT JOIN " + RetSqlName('SB5') + "  SB5 "
cFrom  += " ON SB5.B5_FILIAL  = '" + xFilial( "SB5" ) + "'"
cFrom  += " AND SB5.B5_COD=SB1.B1_COD "
cFrom  += " AND SB5.D_E_L_E_T_= ' '"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Entrada ( SFT )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  += " SB1.B1_FILIAL='" + xFilial( "SB1" ) + "' "
cWhere  += " AND SB1.D_E_L_E_T_=' ' "

If Empty(cCodProd)
	//- TRATAMENTO PARA AS NOTAS FISCAIS DE ENTRADA
	cWhere  += " AND (EXISTS ( SELECT FT_PRODUTO FROM " + RetSqlName( "SFT" ) + " SFT "
	cWhere  += " WHERE SFT.FT_FILIAL = '" + xFilial( "SFT" ) + "'"
	cWhere  += " AND SFT.FT_TIPOMOV = 'E' "
	cWhere  += " AND SFT.FT_PRODUTO=SB1.B1_COD "
	cWhere  += " AND SFT.FT_ENTRADA >= '" + cDataDe + "'"
	cWhere  += " AND SFT.FT_ENTRADA <= '" + cDataAte + "'"
	If lGeraST2TAF
		cWhere  += " AND SFT.FT_NFISCAL = '" + aWizard[1][11] + "' AND SFT.FT_SERIE = '" + aWizard[1][13] + "'"
	else
		if !empty( aWizard[1][12] )
			cWhere  += " AND SFT.FT_NFISCAL >= '" + aWizard[1][11] + "' AND SFT.FT_NFISCAL <= '" + aWizard[1][12] + "'"
		endif
	Endif	
	cWhere  += " AND SFT.D_E_L_E_T_ = ' ' )  "
	//- TRATAMENTO PARA AS NOTAS FISCAIS DE SAIDA
	cWhere  += " OR EXISTS ( SELECT FT_PRODUTO FROM " + RetSqlName( "SFT" ) + " SFT "
	cWhere  += " WHERE SFT.FT_FILIAL = '" + xFilial( "SFT" ) + "'"
	cWhere  += " AND SFT.FT_TIPOMOV = 'S' "
	cWhere  += " AND SFT.FT_PRODUTO=SB1.B1_COD "
	cWhere  += " AND SFT.FT_ENTRADA >= '" + cDataDe + "'"
	cWhere  += " AND SFT.FT_ENTRADA <= '" + cDataAte + "'"
	If lGeraST2TAF
		cWhere  += " AND SFT.FT_NFISCAL = '" + aWizard[1][11] + "' AND SFT.FT_SERIE = '" + aWizard[1][13] + "'"
	else
		if !empty( aWizard[1][12] )
			cWhere  += " AND SFT.FT_NFISCAL >= '" + aWizard[1][11] + "' AND SFT.FT_SERIE <= '" + aWizard[1][12] + "'"
		endif
	Endif	
	cWhere  += " AND SFT.D_E_L_E_T_ = ' ' ) ) "
Else

	//SE T045 ESTIVER SELECIONADO E EXISTIR UM PRODUTO NO PARAMETRO cCODPROD
	cWhere  += " AND B1_COD = '" + cCodProd +"'"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cFrom     := "%" + cFrom    + "%"
cWhere    := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao De/Para referente ao titulo do Produto do Protheus para o TAF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSpedProd
		aSpedProd	:= Execblock("SPEDPROD", .F., .F., {"SB1",""})
		cTipoPrd 	:= 	aSpedProd[6]
	Else
		cTipoPrd := FDeParaTAF( "SB1", { (cAliasQry)->B1_TIPO, (cAliasQry)->B1_CODISS } )
	EndIf
	
	
	If Empty( (cAliasQry)->B1_CODISS )
		cCodGen := Left( (cAliasQry)->B1_POSIPI, 2 )
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para servico, utilizo sempre "00"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodGen := "00"
	Endif
	
	//LePrado
	If (cAliasQry)->B1_PICM > 0
		nAlqProd	:=	(cAliasQry)->B1_PICM
	Else
		nAlqProd	:=	nICMPAD
	EndIf
	
	If !Empty((cAliasQry)->INCB1)
		cDtIncB1 := (cAliasQry)->INCB1
	Else
		cDtIncB1 := DToS( dDataBase )
	EndIf
	           
	If lIntTAF

		dbSelectArea(cAliasQry)
		lGeraT007 := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1L->( MsSeek( cFilialTAF + PadR( (cAliasQry)->B1_COD , TAMSX3("C1L_CODIGO")[1] ) ) )

			If  C1L->C1L_DESCRI       == PadR((cAliasQry)->B1_DESC  ,TAMSX3("C1L_DESCRI")[1]) .And. ;
				C1L->C1L_CODBAR       == PadR((cAliasQry)->B1_CODBAR,TAMSX3("C1L_CODBAR")[1]) .And. ;
				DtoS(C1L->C1L_DTINCL) == cDtIncB1 .And. ;
				C1L->C1L_ALQICM       == nAlqProd .And. ;
				C1L->C1L_ALQIPI       == (cAliasQry)->B1_IPI         
	
				If C1J->( MsSeek( xFilial("C1J") + C1L->C1L_UM ) )
					If C1J->C1J_CODIGO == PadR((cAliasQry)->B1_UM , TAMSX3("C1J_CODIGO")[1])
						lGeraT007 := .F.
					EndIf
				EndIf
				
				If C2M->( MsSeek( xFilial("C2M") + C1L->C1L_TIPITE ) )
					If C2M->C2M_CODIGO == PadR( cTipoPrd , TAMSX3("C2M_CODIGO")[1])
						lGeraT007 := .F.
					EndIf
				EndIf

				If C3Z->( MsSeek( xFilial("C3Z") + C1L->C1L_CODGEN ) )
					If C3Z->C3Z_CODIGO == PadR( cCodGen , TAMSX3("C3Z_CODIGO")[1])
						lGeraT007 := .F.
					EndIf
				EndIf

				If C0B->( MsSeek( xFilial("C0B") + C1L->C1L_CODSER ) )
					If C0B->C0B_CODIGO == PadR( (cAliasQry)->B1_CODISS , TAMSX3("C0B_CODIGO")[1])
						lGeraT007 := .F.
					EndIf
				EndIf

				If C03->( MsSeek( xFilial("C03") + C1L->C1L_ORIMER ) )
					If C03->C03_CODIGO == PadR( (cAliasQry)->B1_ORIGEM , TAMSX3("C03_CODIGO")[1])
						lGeraT007 := .F.
					EndIf
				EndIf

				If C3X->( MsSeek( xFilial("C3X") + C1L->C1L_CODIND ) )
					If C3V->( MsSeek( xFilial("C3V") + C3X->C3X_CODTAB ) )
						If C3X->C3X_CODGRU == PadR( UPPER((cAliasQry)->B5_CODGRU) , TAMSX3("C3X_CODGRU")[1]) .And. ;
						   C3V->C3V_CODIGO == PadR( UPPER((cAliasQry)->B5_TABINC) , TAMSX3("C3V_CODIGO")[1])
							lGeraT007 := .F.
						EndIf
					EndIf
				EndIf

			EndIf
			
	    EndIf
	
	EndIf
	
	If lGeraT007
		
		//aSalAtu := CalcEst("0001503","GA",cDataDe,Nil) -- Chamado TTDXKB

		//---------------------------------------------------------------------------------------
		//Obtendo o codigo do ISS atraves do cadastro da tabela CDN. Este codigo deverah            
		//estar conforme LC 116/03                                                                  
		//Tratamento para considerar também mais de um Cod LST por Cod ISS, conforme a legislação   
		//existe a possibilidade de ser n / n
		//---------------------------------------------------------------------------------------
		cCodIss  := SubStr ( (cAliasQry)->B1_CODISS, 1, 5) 
		cProdCDN := Alltrim( (cAliasQry)->B1_COD )		

		If CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8) + cProdCDN ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )
			
		Elseif CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8 ) ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )
			
		else
			cCodIss := ''
			
		EndIf		      
		
		//Tiro todos os pontos que estiverem no cadastro.
		cCodIss := StrTran(cCodIss,".","")
					
		(cAliasQry)->( Aadd( aProdutos, { { cReg,;
		B1_COD,;
		B1_DESC,;
		B1_CODBAR,;
		B1_UM,;
		cTipoPrd,;
		B1_POSIPI,;
		B1_EX_NCM,;
		cCodGen,;
		cCodIss,;
		"",;
		B5_TABINC,;
		B5_CODGRU,;
		B1_ORIGEM,;
		cDtIncB1,;
		Val2Str( nAlqProd, 6, 2 ),;
		"",;
		Val2Str( B1_IPI, 5, 2 ),;
		""	 }} ) )
		
		//Tratamento para geração do produto para os itens do bloco k
		nHdlT007 := nHdlTxt
	
		AIF->(DbSetOrder(2))
		AIF->(dbGoTop())
		
		If 	AIF->(MsSeek( cFilAnt+(cAliasQry)->FILIAL+"SB1"+(cAliasQry)->B1_COD) , .T. )
			
			cChave := cFilAnt+(cAliasQry)->FILIAL+"SB1"+(cAliasQry)->B1_COD
			cSec := "01"
			While AIF->( !Eof() .And. cChave == AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODPRO)
				
				cCampo := FDeParaTAF("SB1_AIF", {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU})
				//LePrado
				cSec := Soma1(cSec)
			
				AIF->( Aadd( aProdutos[len(aProdutos)], {  "T007AA",;
				DtoS(AIF_DATA),;
				cCampo,;
				AIF_CONTEU,;
				AIF_HORA + ":" + cSec } ) )
				
				AIF->( DbSkip() )
			EndDo
		EndIf
		
	EndIf

	If !Empty((cAliasQry)->B1_UM) .And. !Empty((cAliasQry)->B1_SEGUM)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|Tratamento para evitar duplicidade de informacoes|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPos := aScan(aRegT006,{|aX| aX[1]==(cAliasQry)->B1_UM}))==0
			
			aAdd(aRegT006, {})
			nPos	:=	Len(aRegT006)
			aAdd(aRegT006[nPos], UPPER((cAliasQry)->B1_UM) )
			aAdd(aRegT006[nPos], UPPER((cAliasQry)->B1_SEGUM) )
			aAdd(aRegT006[nPos], Val2Str((cAliasQry)->B1_CONV, 8, 2 ))
			
		EndIF
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao dos registros T006 e T006AA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T006"}) > 0
	RegT006( aWizard, cDirSystem ,aRegT006, aArqGer )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT006

Realiza a geracao do registro T006 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  09/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT006( aWizard, cDirSystem ,aRegT006, aArqGer )

Local aRegs		:= {}
Local aRegsAA   := {}
Local cReg     	:= "T006"
Local cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1K" ) , "" )

Local nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local nX 		:= 0

Local lGeraT006 := .T.

DbSelectArea("C1J")  
C1J->(DbSetOrder(1))

DbSelectArea("C1K") 
C1K->(DbSetOrder(2))

DbSelectArea("C6X")  
C6X->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

For nX := 1 to Len(aRegT006)
	                         
	If lIntTAF
		
		lGeraT006 := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1J->( MsSeek( cFilialTAF + PadR( aRegT006[nX][01] , TAMSX3("C1J_CODIGO")[1] ) ) )
			
			If C1K->( MsSeek( cFilialTAF + PadR( C1J->C1J_ID , TAMSX3("C1K_CODIGO")[1] ) ) )
				
				If C6X->( MsSeek( cFilialTAF + PadR( C1K->C1K_ID , TAMSX3("C6X_ID")[1] ) ) )
					
					If C1J->( MsSeek( cFilialTAF + PadR( aRegT006[nX][02] , TAMSX3("C1J_CODIGO")[1] ) ) )
						
						If C1J->C1J_CODIGO == PadR( aRegT006[nX][02] , TAMSX3("C1J_CODIGO")[1]) .And. ;
						   C6X->C6X_FATCON == Val(aRegT006[nX][03])
							
							lGeraT006 := .F.
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		EndIf
		
	EndIf
		
	If lGeraT006
		
		aRegs := {}
		aAdd(aRegs, {})
		nPos	:=	Len(aRegs)
		aAdd(aRegs[nPos], "T006" )
		aAdd(aRegs[nPos], aRegT006[nX][01] )
		
		FConcTxt( aRegs, nHdlTxt )
		
		aRegsAA := {}
		aAdd(aRegsAA, {})
		nPos	:=	Len(aRegsAA)
		aAdd(aRegsAA[nPos], "T006AA" )
		aAdd(aRegsAA[nPos], aRegT006[nX][02] )
		aAdd(aRegsAA[nPos], aRegT006[nX][03] )
		
		FConcTxt( aRegsAA, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf
		
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT009

Realiza a geracao do registro T009 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  22/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT009( aWizard, cDirSystem, aArqGer, aNatOper, lSpedNat )

Local aRegs     := {}
Local cReg      := "T009"
Local cSelect	:= ""
Local cFrom 	:= ""
Local cWhere 	:= ""
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	:= IIf( cTpSaida == "1" , IIf(file(cTxtSys),Fopen(cTxtSys,FO_READWRITE+FO_EXCLUSIVE),MsFCreate( cTxtSys )) , 0 )
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cAliasQry := GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1N" ) , "" )
Local lGeraT009 := .T.
Local cObjOper  := ''
Local cCodigo	  := ''
Local cTexto    := ''

Default aNatOper := {}
Default lSpedNat := .F.

If !(Len(aNatOper) > 0)

	DbSelectArea("C1N")   
	C1N->(DbSetOrder(1))

	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando a Estrutura da Query³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect += " CD1_CODNAT, CD1_DESCR "

	cFrom   += RetSqlName( "CD1" ) + " CD1	 "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Movimento de Saida ( SD2 )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere  += " EXISTS ( SELECT D2_COD FROM " + RetSqlName( "SD2" ) + " SD2 "
	cWhere  += " 		  JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
	cWhere  += " 		  SF4.F4_CODIGO = SD2.D2_TES ) "
	cWhere  += "		  WHERE CD1.CD1_CODNAT = SF4.F4_NATOPER  AND SD2.D_E_L_E_T_ = '' AND "
	cWhere  += " 		  SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' AND SD2.D2_EMISSAO >= '" + cDataDe + "' AND SD2.D2_EMISSAO <= '" + cDataAte + "'"
	If lGeraST2TAF
		cWhere  += " 		  AND SD2.D2_DOC ='" + aWizard[1][11] + "' AND SD2.D2_SERIE = '" + aWizard[1][13] + "' "
	else
	   if !empty( aWizard[1][12] )
	   		cWhere  += " 		  AND SD2.D2_DOC >='" + aWizard[1][11] + "' AND SD2.D2_DOC <= '" + aWizard[1][12] + "' "
	   endif
	Endif
	cWhere  += " ) OR "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Movimento de Entrada ( SD1 )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere  += " EXISTS ( SELECT D1_COD FROM " + RetSqlName( "SD1" ) + " SD1 "
	cWhere  += " 		  JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
	cWhere  += " 		  SF4.F4_CODIGO = SD1.D1_TES ) "
	cWhere  += "		  WHERE CD1.CD1_CODNAT = SF4.F4_NATOPER  AND SD1.D_E_L_E_T_ = '' AND "
	cWhere  += " 		  SD1.D1_FILIAL = '" + xFilial( "SD1" ) + "' AND SD1.D1_DTDIGIT >= '" + cDataDe + "' AND SD1.D1_DTDIGIT <= '" + cDataAte + "'"

	If lGeraST2TAF
		cWhere  += "		  AND SD1.D1_DOC = '" + aWizard[1][11] + "' AND SD1.D1_SERIE = '" + aWizard[1][13] + "' "
	else
		if !empty( aWizard[1][12] )
			cWhere  += "		  AND SD1.D1_DOC >= '" + aWizard[1][11] + "' AND SD1.D1_DOC <= '" + aWizard[1][12] + "' "
		endif
	Endif
	cWhere  += " ) "
	
	IF lGeraST2TAF
		//Procurando documento de saída
		cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
		cWhere  += " JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
		cWhere  += " SF4.F4_CODIGO = SD2.D2_TES ) "
		cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC = '" + aWizard[1][11] + "'" 
		cWhere  += " AND SD2.D_E_L_E_T_= ' ')  " 
		
		//Procurando documento de entrada
		cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
		cWhere  += " JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
		cWhere  += " SF4.F4_CODIGO = SD1.D1_TES ) "
		cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC = '" + aWizard[1][11] + "'" 
		cWhere  += " AND SD1.D_E_L_E_T_= ' '))" 
		
	else
		if !empty( aWizard[1][12] )
			//Procurando documento de saída
			cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
			cWhere  += " JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
			cWhere  += " SF4.F4_CODIGO = SD2.D2_TES ) "
			cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC >= '" + aWizard[1][11] + "'" 
			cWhere  += " AND SD2.D2_DOC <= '" + aWizard[1][12] + "' AND SD2.D_E_L_E_T_= ' ')  " 
			
			//Procurando documento de entrada
			cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
			cWhere  += " JOIN " + RetSqlName( "SF4" ) + " SF4 ON( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
			cWhere  += " SF4.F4_CODIGO = SD1.D1_TES ) "
			cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC >= '" + aWizard[1][11] + "'" 
			cWhere  += " AND SD1.D1_DOC <= '" + aWizard[1][12] + "' AND SD1.D_E_L_E_T_= ' '))" 		
		endif
	Endif	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definindo Estrutura para Execucao do BeginSql ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect   := "%" + cSelect  + "%"
	cFrom     := "%" + cFrom    + "%"
	cWhere    := "%" + cWhere   + "%"
	
	BeginSql Alias cAliasQry
		SELECT
		%Exp:cSelect%
		FROM
		%Exp:cFrom%
		WHERE
		%Exp:cWhere%
	EndSql
	
	DbSelectArea( cAliasQry )

	If (cAliasQry)->(!Eof())
		While (cAliasQry)->(!Eof())
		
			If lIntTAF
		
				lGeraT009 := .T.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se no TAF o registro existe e não ha alteracoes. ³
				//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
				//³o registro na TAFST1 para a integracao.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C1N->( MsSeek( cFilialTAF + PadR( UPPER((cAliasQry)->CD1_CODNAT) , TAMSX3("C1N_CODNAT")[1] ) ) )
					If C1N->C1N_DESNAT == PadR( UPPER((cAliasQry)->CD1_DESCR) , TAMSX3("C1N_DESNAT")[1] ) 
						lGeraT009 := .F.
					EndIf
				EndIf
				
			EndIf
			    
			If lGeraT009
				
				aRegs := {}
				(cAliasQry)->( Aadd( aRegs, {  cReg,;
				CD1_CODNAT,;
				CD1_DESCR,;
				" " } ) )
				
				FConcTxt( aRegs, nHdlTxt )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTpSaida == "2"
					FConcST1()
				EndIf
				
			EndIf
					
			(cAliasQry)->( DbSkip())
	
		EndDo
		
		(cAliasQry)->( DbCloseArea() )
		
	Else
		// Fecha o alias retornado pela query
		(cAliasQry)->( DbCloseArea() )
	
		cSelect	   := ""
		cFrom 	   := ""
		cWhere 	   := ""

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Montando a Estrutura da Query³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSelect += " DISTINCT SF4.F4_CODIGO, SF4.F4_TEXTO, SF4.F4_CONSUMO, SF4.F4_CF "
		
		cFrom   += RetSqlName( "SF4" ) + " SF4	 "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Movimento de Saida ( SD2 )³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cWhere  += " ( SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' ) "
	
		IF lGeraST2TAF
			//Procurando documento de saída
			cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
			cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC = '" + aWizard[1][11] + "'" 
			cWhere  += " AND SD2.D2_TES = SF4.F4_CODIGO AND SD2.D_E_L_E_T_= ' ')  " 
		
			//Procurando documento de entrada
			cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
			cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC = '" + aWizard[1][11] + "'" 
			cWhere  += " AND SD1.D1_TES = SF4.F4_CODIGO AND SD1.D_E_L_E_T_= ' '))" 
		
		else
			if !empty( aWizard[1][12] )
				//Procurando documento de saída
				cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
				cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC >= '" + aWizard[1][11] + "'" 
				cWhere  += " AND SD2.D2_DOC <= '" + aWizard[1][12] + "' AND SD2.D2_TES = SF4.F4_CODIGO AND SD2.D_E_L_E_T_= ' ')  " 
				
				//Procurando documento de entrada
				cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
				cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC >= '" + aWizard[1][11] + "'" 
				cWhere  += " AND SD1.D1_DOC <= '" + aWizard[1][12] + "' AND SD1.D1_TES = SF4.F4_CODIGO AND SD1.D_E_L_E_T_= ' '))" 		
			endif
		Endif	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definindo Estrutura para Execucao do BeginSql ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSelect   := "%" + cSelect  + "%"
		cFrom     := "%" + cFrom    + "%"
		cWhere    := "%" + cWhere   + "%"
		
		BeginSql Alias cAliasQry
			SELECT
			%Exp:cSelect%
			FROM
			%Exp:cFrom%
			WHERE
			%Exp:cWhere%
		EndSql
		
		DbSelectArea( cAliasQry )
		
		While (cAliasQry)->(!Eof())
	
			//-----------------------------------------------------------
			//Identifico se a TES é de uso e consumo, para mandar ao TAF
			//-----------------------------------------------------------
			cObjOper := ''
			if (cAliasQry)->F4_CONSUMO == "S"
				cObjOper := '01'
			endif
					
			If lIntTAF
			
				lGeraT009 := .T.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se no TAF o registro existe e não ha alteracoes. ³
				//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
				//³o registro na TAFST1 para a integracao.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C1N->( MsSeek( cFilialTAF + PadR( (cAliasQry)->F4_CODIGO , TAMSX3("C1N_CODNAT")[1] ) ) )
					If C1N->C1N_DESNAT == PadR( UPPER((cAliasQry)->F4_TEXTO), TAMSX3("C1N_DESNAT")[1] )
						lGeraT009 := .F.
					EndIf
				EndIf
				
			EndIf
		
			If lGeraT009
				If lSpedNat
					If SX5->( MsSeek( xFilial( "SX5" ) + "13" + ( cAliasQry )->F4_CF ) )
						cCodigo := ( cAliasQry )->F4_CF
						cTexto  := allTrim( SX5->X5_DESCRI )
					Else
						cCodigo := ( cAliasQry )->F4_CODIGO
						cTexto := ( cAliasQry )->F4_TEXTO
					EndIf
				Else
					cCodigo := ( cAliasQry )->F4_CODIGO
					cTexto := ( cAliasQry )->F4_TEXTO					
				EndIf
				aRegs := {}
				(cAliasQry)->( Aadd( aRegs, {  cReg,;
				cCodigo,;
				cTexto,;
				" "	 } ) )
				
				FConcTxt( aRegs, nHdlTxt )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTpSaida == "2"
					FConcST1()
				EndIf
			
			EndIf
		
			(cAliasQry)->( DbSkip())
			
		EndDo
		
		(cAliasQry)->( DbCloseArea() )
	EndIf
Else
	//Irá gerar o registro ou alterar assim que for processado os itens do registro EXTT015, chamado no registro EXTT013
	lGeraT009 := .T.
	If C1N->( MsSeek( cFilialTAF + PadR( aNatOper[1] , TAMSX3("C1N_CODNAT")[1] ) ) )
		If C1N->C1N_DESNAT == PadR( UPPER(aNatOper[2]), TAMSX3("C1N_DESNAT")[1] )
			lGeraT009 := .F.
		EndIf
	EndIf
	If lGeraT009
		aRegs := {}
	
		Aadd( aRegs, {  cReg,aNatOper[1],UPPER(aNatOper[2]),	" "	 } ) 
		
		FConcTxt( aRegs, nHdlTxt )
	
		If cTpSaida == "2"
			FConcST1()
		EndIf
	EndIf
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT010

Realiza a geracao do registro T010 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  25/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT010( aWizard, cDirSystem, aArqGer )

Local cReg      := "T010"
Local cSelect	:= ""
Local cFrom 	:= ""
Local cWhere 	:= ""
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local aRegs    	:= {}
Local cAliasQry := GetNextAlias()
Local lDtExis	:= CT1->( FieldPos("CT1_DTEXIS" ) ) > 0
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1O" ) , "" )
Local lGeraT010 := .T.
Local dDtAlt	:= CTOD('\\')
Local cOrdBy := ""

DbSelectArea("C1O") 
C1O->(DbSetOrder(1))

DbSelectArea("C2R")  
C2R->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += "CT1_NTSPED, CT1_CLASSE, CT1_CONTA, CT1_DESC01, CT1_CTASUP, CT1_DTEXIS "

cFrom   += RetSqlName( "CT1" ) + " CT1	 "

cWhere  += "CT1.D_E_L_E_T_ = '' AND CT1_FILIAL = '" + xFilial( "CT1" ) + "'"

cOrdBy  := "CT1_CONTA"

//Se estiver vazio o aWizard[11] o cliente esta executando o extrator e assim deve ser levado todo o plano de contas
IF lGeraST2TAF  
	//Procurando documento de saída
	cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
	cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC = '" + aWizard[1][11] + "'" 
	cWhere  += " AND SD2.D2_CONTA = CT1_CONTA AND SD2.D_E_L_E_T_= ' ')  " 
	
	//Procurando documento de entrada
	cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
	cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC = '" + aWizard[1][11] + "'" 
	cWhere  += " AND SD1.D1_CONTA = CT1_CONTA AND SD1.D_E_L_E_T_= ' '))" 
else
	if !empty( aWizard[1][12] )
		//Procurando documento de saída
		cWhere  += "AND ( EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
		cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC >= '" + aWizard[1][11] + "'" 
		cWhere  += " AND SD2.D2_DOC <= '" + aWizard[1][12] + "' AND SD2.D2_CONTA = CT1_CONTA AND SD2.D_E_L_E_T_= ' ')  " 
		
		//Procurando documento de entrada
		cWhere  += "OR EXISTS( SELECT 1 FROM " + RetSqlName("SD1") +" SD1 "
		cWhere  += " WHERE SD1.D1_FILIAL= '" + xFilial("SD1") + "' AND SD1.D1_DOC >= '" + aWizard[1][11] + "'" 
		cWhere  += " AND SD1.D1_DOC <= '" + aWizard[1][12] + "' AND SD1.D1_CONTA = CT1_CONTA AND SD1.D_E_L_E_T_= ' '))" 	
	endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cFrom     := "%" + cFrom    + "%"
cWhere    := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
	ORDER BY
	%Exp:cOrdBy%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	aRegs := {}     
	
	If lDtExis
		If (cAliasQry)->( !empty( CT1_DTEXIS ) .and. STOD( CT1_DTEXIS ) >= CTOD("01/01/2000") )
			dDtAlt	:= STOD((cAliasQry)->( CT1_DTEXIS ))
		Else
			dDtAlt	:= CTOD("01/01/2000")
		Endif
	Else	
		dDtAlt	:= CTOD("01/01/2000")
	Endif	
	

	If lIntTAF
	
		lGeraT010 := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1O->( MsSeek( cFilialTAF + UPPER((cAliasQry)->CT1_CONTA) ) )
			
			If C1O->C1O_CODIGO == PadR( UPPER((cAliasQry)->CT1_CONTA)  , TAMSX3("C1O_CODIGO")[1] ) .And. ;
				C1O->C1O_DESCRI == PadR( UPPER((cAliasQry)->CT1_DESC01), TAMSX3("C1O_DESCRI")[1] ) .And. ;
				DToS(C1O->C1O_DTALT)  == DToS( dDtAlt ) .And. ;
				AllTrim(C1O->C1O_NIVEL) == UPPER( AllTrim(Str(CtbNivCta((cAliasQry)->CT1_CONTA))) ) .And. ;
				C1O->C1O_INDCTA == IIf( (cAliasQry)->CT1_CLASSE == '1' , '0' , '1' )
				
				If !Empty( C1O->C1O_CODNAT )
					If C2R->( MsSeek( xFilial( "C2R" ) + C1O->C1O_CODNAT ) )
						If C2R->C2R_CODIGO == PadR( UPPER( (cAliasQry)->CT1_NTSPED) , TAMSX3("C2R_CODIGO")[1] )
							lGeraT010 := .F.
						EndIf
					EndIf
				Else
					lGeraT010 := .F.
				EndIf
				
			Endif
			
		EndIf
		
	EndIf
		
	If lGeraT010

		(cAliasQry)->( Aadd( aRegs, { cReg,;
		dDtAlt,;
		CT1_NTSPED,;
		IIf(CT1_CLASSE=='1','0','1'),;
		AllTrim(Str(CtbNivCta(CT1_CONTA))),;
		CT1_CONTA,;
		CT1_DESC01,;
		"",;
		"",;
		CT1_CTASUP,;
		dDtAlt  } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndIf 
	
	(cAliasQry)->(dbSkip())

EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT011

Realiza a geracao do registro T011 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  25/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT011( aWizard, cDirSystem, aArqGer )

Local cSelect	   := ""
Local cFrom 	   := ""
Local cWhere 	   := ""
Local cReg         := "T011"
Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local aRegs    	   := {}
Local cAliasQry    := GetNextAlias()
Local cFilialTAF   := IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1P" ) , "" )
Local lGeraT011    := .T.

DbSelectArea("C1P")  
C1P->(DbSetOrder(1))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += " CTT_CUSTO, CTT_DESC01, CTT_DTEXIS "

cFrom   += RetSqlName( "CTT" ) + " CTT	 "

cWhere  += "CTT.D_E_L_E_T_ = '' AND CTT_FILIAL = '" + xFilial( "CTT" ) + "'"

If lIntTAF
	cWhere  += "AND EXISTS( SELECT 1 FROM " + RetSqlName("SD2") +" SD2 "
	cWhere  += " WHERE SD2.D2_FILIAL= '" + xFilial("SD2") + "' AND SD2.D2_DOC = '" + aWizard[1][11] + "'" 
	cWhere  += " AND SD2.D2_CCUSTO = CTT_CUSTO AND SD2.D_E_L_E_T_= ' ')" 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo Estrutura para Execucao do BeginSql ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect   := "%" + cSelect  + "%"
cFrom     := "%" + cFrom    + "%"
cWhere    := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
	%Exp:cSelect%
	FROM
	%Exp:cFrom%
	WHERE
	%Exp:cWhere%
EndSql

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	aRegs := {}

	If lIntTAF
		
		lGeraT011 := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1P->( MsSeek( cFilialTAF + UPPER((cAliasQry)->CTT_CUSTO) ) )
			
			If C1P->C1P_CODCUS == PadR( UPPER((cAliasQry)->CTT_CUSTO) , TAMSX3("C1P_CODCUS")[1] ) .And. ;
				C1P->C1P_CCUS  == PadR( UPPER((cAliasQry)->CTT_DESC01), TAMSX3("C1P_CCUS")[1] ) .And. ;
				DToS(C1P->C1P_DTALT) == (cAliasQry)->CTT_DTEXIS 
								
				lGeraT011 := .F.
				
			Endif
			
		EndIf
		
	EndIf
		
	If lGeraT011
		
		(cAliasQry)->( Aadd( aRegs, {  cReg,;
		Iif( Valtype(CTT_DTEXIS) == "D", DToS( CTT_DTEXIS ), CTT_DTEXIS) ,;
		CTT_CUSTO,;
		CTT_DESC01,;
		Iif( Valtype(CTT_DTEXIS) == "D", DToS( CTT_DTEXIS ), CTT_DTEXIS) } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
	EndIf
	
	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT012

Realiza a geracao do registro RegT012 do TAF

@Param nHdlTxt    -> Handle de Gravacao do Arquivo

@Return ( Nil )

@author Fabio V Santana
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT012(aRegs,aRegT012,aRegT012AA,cSituaDoc,cEspecie)
	Local	lRet		:=	.T.
	Local	cDisp		:=	""
	Local	nPosT012	:=	0
	Local	aAidf		:=	{}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Utilizo a funcao do MATXMAG para retornar o dispositivo AIDF do documento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAidf 		:= 	RetAidf(aRegs[1,9],aRegs[1,7])
	
	If !Empty(aAidf[1])
		Do Case
		Case Alltrim(aAidf[2]) == "1"
			cDisp :="04"
		Case Alltrim(aAidf[2]) == "2"
			cDisp :="03"
		Case Alltrim(aAidf[2]) == "3"
			cDisp :="00"
		Case Alltrim(aAidf[2]) == "4"
			cDisp :="05"
		Case Alltrim(aAidf[2]) == "6"
			cDisp :="02"
		Case Alltrim(aAidf[2]) == "7"
			cDisp :="01"
		EndCase
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³aRegT012(DOCUMENTOS FISCAIS UTILIZADOS)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPosT012 := aScan(aRegT012,{|aX| aX[2]==cDisp .And. aX[3] == aAidf[1]}))==0
			aAdd(aRegT012, {})
			nPos	:=	nPosT012	:=	Len (aRegT012)
			aAdd (aRegT012[nPos], "T012")						//01 - REG
			aAdd (aRegT012[nPos], cDisp)						//02 - COD_DIST
			aAdd (aRegT012[nPos], aAidf[1])					//03 - NUM_AUT
			aAdd (aRegT012[nPos], aAidf[5])					//04 - DATA AUT
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|aRegT012AA(DOCUMENTOS FISCAIS CANCELADOS/INUTILIZADOS)                            ³
		//|                                                                                  |
		//|Este registro deve ser geradoo conforme a combinacao acima dos campo 02, 03 e 04. |
		//|Ao gerar o arquivo texto, eles devem manter a hierarquia, para isso faco o        |
		//|  relacionamento atraves do primeiro campo do registro aRegT012AA.                |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//Verifico se ja existe T012AA para este registro T012
		nPos := aScan(aRegT012AA,{|aX|aX[1]==nPosT012})
		
		//Se nao possuir registro aRegT012AA ainda ou se a numeracao nao for continua, devo criar um registro aRegT012AA novo
		If (nPos == 0) .Or. (Val(aRegs[1,9]) <> Val(aRegT012AA[nPos,7]) + 1)
			aAdd(aRegT012AA, {})
			nPos	:=	Len (aRegT012AA)
			aAdd (aRegT012AA[nPos], nPosT012)										//01 - RELACIONAMENTO COM T012
			aAdd (aRegT012AA[nPos], "T012AA")										//02 - REG
			aAdd (aRegT012AA[nPos], cEspecie)										//03 - COD_MOD
			aAdd (aRegT012AA[nPos], aRegs[1,7])									//04 - SER
			aAdd (aRegT012AA[nPos], "")												//05 - SUB
			aAdd (aRegT012AA[nPos], aRegs[1,9])									//06 - NUM_DOC_INI
			aAdd (aRegT012AA[nPos], aRegs[1,9])									//07 - NUM_DOC_FIN
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O tratamento abaixo eh para quando jah existir um relacionamento, poder ser ³
			//³ verificado se o proximo documento estah dentro do range dos campos 02 e 03.³
			//³                                                                            ³
			//³Este tratamento leva em consideracao que os documentos apresentados no      ³
			//³  periodo, de emissao propria, seguem a ordem normal de emissao, um numero  ³
			//³  de documento crescente e sequencial.                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			//Verifico se eh um numero maior que o ultimo lido
			If Val(aRegs[1,1])>Val(aRegT012AA[nPos,7])
				aRegT012AA[nPos,7]	:=	aRegs[1,9]
			EndIf
			
			//Verifico se eh um numero menor que o ultimo lido
			If Val(aRegs[1,1])<Val(aRegT012AA[nPos,6])
				aRegT012AA[nPos,6]	:=	aRegs[1,9]
			EndIf
		EndIf
	EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT012R

Realiza a gravação do registro RegT012 do TAF

@Return ( Nil )

@author Fabio V Santana
@since  03/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------

Function RegT012R(aRegT012, aRegT012AA, aWizard, cDirSystem , aArqGer)
	
	Local 	nX := 0
	Local 	nY := 0
	Local 	aRegAux := {}
	Local 	nPos	:= 0
	Local 	cReg	:= "T012"
	Local 	cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local lExist		:= IIf(File(cTxtSys),fErase(cTxtSys) < 0 ,.F.)
	Local nHdlTxt		:= IIf( cTpSaida == "1" ,MsFCreate( cTxtSys ), 0 )

	If ascan(aArqGer,cTxtSys) == 0
		Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.		
	EndIf
	
	For nX := 1 to Len(aRegT012)
		
		aRegAux := {}
		
		AAdd(aRegAux,{})
		nPos	:=	Len (aRegAux)
		aAdd (aRegAux[nPos], aRegT012[nX,1])
		aAdd (aRegAux[nPos], aRegT012[nX,2])
		aAdd (aRegAux[nPos], aRegT012[nX,3])
		aAdd (aRegAux[nPos], aRegT012[nX,4])
		aAdd (aRegAux[nPos], "")
		
		For nY := 1 to Len(aRegT012AA)
			
			If aRegT012AA[nY,1] == nX
				
				AAdd(aRegAux,{})
				nPos	:=	Len (aRegAux)
				aAdd (aRegAux[nPos], aRegT012AA[nY,2])
				aAdd (aRegAux[nPos], aRegT012AA[nY,3])
				aAdd (aRegAux[nPos], aRegT012AA[nY,4])
				aAdd (aRegAux[nPos], aRegT012AA[nY,5])
				aAdd (aRegAux[nPos], aRegT012AA[nY,6])
				aAdd (aRegAux[nPos], aRegT012AA[nY,7])
				
			EndIf
			
		Next nY
		
		FConcTxt( aRegAux, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	Next Nx
	
	If cTpSaida == "1"
		FClose( nHdlTxt )
	EndIf
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtIcmIpi
Realiza a geração dos registros referentes a apuração de ICMS e IPI

@Param nHdlTxt    -> Handle de Geracao do Arquivo
		aWizard    -> Wizard com os dados de geração do extrator fiscal
		aRegT022AB -> Informações populadas com os ajustes vinculados ao documento fiscal ( DA )
		aVlrMovST  -> Array com os valores populados através dos documentos fiscais 
		aIcmPago   -> Valores de ICMS pagos retirados dos movimentos fiscais
		aLanCDA2   -> Array com os lançamentos vinculados aos movimentos fiscais
		cTpSaida   -> Tipo de geração solicitada na wizard do extrator
		lTabComp   -> tabela complementar da geração do Sped Fiscal        

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ExtIcmIpi( aArqGer, cTxtSys, aWizard, aRegT022AB, aVlrMovST, aIcmPago, aLanCDA2, cTpSaida, lJob, lDefLayout, aLaySel, aInfRgE313, lTabComp )

local cMVEstado	as Character  				
local cMVSubTrib	as Character   
local cMVStnIeUf	as Character
local cFilDe		as Character //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código
local cFilAte 	as Character //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código 
local cAlias  	as Character //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código

local nI, nY, nK 	as Numeric 
local nZ, nW 		as Numeric
local nIniReg 	as Numeric

local lOldLan  	as Logical
local lTop		 	as Logical //Para utilizar o TAF deve possuir ambiente TOP
local lDifal	as Logical

local aLanCDA    as Array //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código
local aReg0200   as Array //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código
local aReg0190   as Array //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código
local aReg0220   as Array //variável não é utilizado na função BlocoE, declarado apenas para melhor entendimento do código

local aRegT020   as Array
local aRegT020AA as Array
local aRegT020AB as Array
local aRegT020AC as Array
local aRegT020AD as Array
local aRegT020AE as Array

local aRegT021Est as Array
local aRegT021Val as Array
local aRegT021AA  as Array
local aRegT021AB  as Array
local aRegT021AC  as Array
local aRegT021AD  as Array
local aRegT021AE  as Array

local aRegT051    as Array
local aRegT051ax  as Array
local aRegT051AA  as Array
local aRegT051AB  as Array
local aRegT051AC  as Array
local aRegT051AD  as Array

local aRegT022    as Array
local aRegT022AA  as Array 
local aMvRLCSPD	  	as Array
local aLiv1900    	as Array
local aT020Fmt    	as Array
local aRegsT020   	as Array

Default aInfRgE313 := {}

//--------------------------------------------------------
//Atribuição de valores iniciais para as variáveis criadas
//--------------------------------------------------------
cMVEstado  := aParSX6[01] 				
cMVSubTrib := SpedPrSeq( 'MV_SUBTRI' )  
cMVStnIeUf := aParSX6[ 10 ]
cFilDe		 := '' 
cFilAte 	 := ''  
cAlias  	 := ''

nI		 := 0
nY      := 0
nK      := 0  
nZ		:= 0
nW		:= 0
nIniReg := 0

lOldLan  := aFieldPos[ 67 ]
lTop     := .T.
lDifal	 := AliasInDic("F0I") .And. SFT->( ColumnPos("FT_DIFAL") )

aLanCDA    := {} 
aReg0200   := {} 
aReg0190   := {} 
aReg0220   := {} 

aRegT020   := {}
aRegT020AA := {}
aRegT020AB := {}
aRegT020AC := {}
aRegT020AD := {}
aRegT020AE := {}
aRegT020AG := {}

aRegT051	:= {}
aRegT051ax	:= {}
aRegT051AA	:= {}
aRegT051AB	:= {}
aRegT051AC	:= {}
aRegT051AD	:= {}

aRegT021Est := {}
aRegT021Val := {}  
aRegT021AA  := {}
aRegT021AB  := {}
aRegT021AC  := {}
aRegT021AD  := {}
aRegT021AE  := {}
aRegsT020   := {}

aRegT022   := {}
aRegT022AA := {}     
aMvRLCSPD  := {}
aLiv1900   := {}
aT020Fmt   := Array(17)

//------------------------------------------------------------------------------				
//Realiza a execução do bloco E do sped fiscal para levar as informações ao TAF
//------------------------------------------------------------------------------		
BlocoE( lTabComp, aWizard, cFilDe, cFilAte, cAlias, cMVEstado, lTop, cMVSUBTRIB, @aRegT022AB,;
		 @oProcess, aVlrMovST, aIcmPago, aLanCDA, aLanCDA2, cMVStnIeUf, lOldLan, aReg0200, ;
		 aReg0190 , aReg0220 , aInfRgE313, lDifal , {}, .T., @aRegT020, @aRegT020AA, @aRegT020AB, @aRegT020AC,;
		 @aRegT020AD, @aRegT020AE, @aRegT020AG, @aRegT021Val, @aRegT021Est, @aRegT021AA, @aRegT021AB,;
		 @aRegT021AC, @aRegT021AD, @aRegT022, @aRegT022AA, @aRegT051, @aRegT051ax, @aRegT051AA, @aRegT051AB,;
		 @aRegT051AC, @aRegT051AD   )

//-------------------------------------------------------------------------------------
//INICO DA GERAÇÃO DAS INFORMAÇÕES REFERENTES A APURAÇÃO DE ICMS PRÓPRIO

//Realizar a emissão dos registros T020 ( Apuração de ICMS ) e seus respectivos filhos 
//de acordo com o retorno de geração do registro E100 do Sped Fiscal do Protheus
//-------------------------------------------------------------------------------------
If !lDefLayout .Or. aScan( aLaySel, { |x| x == "T020" } ) > 0
	
	If lJob
		MsgJobExt( "Gerando Registro " + "T020 - Apuração de ICMS..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T020 - Apuração de ICMS..." )
	EndIf
    	
    if len( aRegT020 ) > 0

    	nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T020.TXT" ) , 0 )     
    	Aadd(aArqGer, ( cTxtSys + "T020.TXT" ) )
        
        //--------------------------
		//Geração da Apuração
		//--------------------------    
		RegT020( nHdlTxt, aWizard, aRegT020, "0" )
		
		for nI := 1 to len( aRegT020AA )
			
			//--------------------------
			//Geração do registro T020AA
			//--------------------------
			RegT020AA( nHdlTxt, aRegT020AA[nI], cMVEstado )
			
			//------------------------------------
			//Laço para Geração do registro T020AB
			//------------------------------------
			nIniReg := aScan( aRegT020AB, {|x| x[1] == nI })		
			if nIniReg > 0
				for nY := nIniReg to len( aRegT020AB )
					if aRegT020AB[ny][1] == nI
						RegT020AB( nHdlTxt, aRegT020AB[nY] )						
					else
						exit
					endif					
				next
			endif
			
			//------------------------------------
			//Laço para Geração do registro T020AC
			//------------------------------------
			nIniReg := aScan( aRegT020AC, {|x| x[1] == nI })
			if nIniReg > 0
				for nY := nIniReg to len( aRegT020AC )
					if aRegT020AC[ny][1] == nI
						RegT020AC( nHdlTxt, aRegT020AC[nY] )
					else
						exit						
					endif
				next	
			endif		
		next
		
		//--------------------------
		//Geração do registro T020AD
		//--------------------------
		RegT020AD( nHdlTxt, aRegT020AD )
		
		//--------------------------
		//Geração do registro T020AE
		//--------------------------
		RegT020AE( nHdlTxt, aRegT020AE )
		
		//--------------------------
		//Geração do registro T020AF
		//--------------------------
		RegT020AF( nHdlTxt, aWizard )	
		
		//--------------------------
		//Geração do registro T020AG
		//--------------------------
		RegT020AG( nHdlTxt, aRegT020AG )
		
		//-----------------------------------
		//Grava o registro na TABELA TAFST1 
		//-----------------------------------
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
		//---------------------------------------------------------------------------				
		//Processamento das subApurações do ICMS pelo registro 1900 e filhos
		//---------------------------------------------------------------------------	
			 
		If !cMVEstado$"RS"
			aMvRLCSPD := &(SuperGetMV("MV_RLCSPD",,.T.))
			For nI := 1 to Len(aMVRLCSPD)
				Aadd(aLiv1900,{aMvRLCSPD[nI,1],aMvRLCSPD[nI,2] , aMvRLCSPD[nI,3]})    
			Next nI
			If !Empty(aLiv1900)			
				StaticCall(SPEDFISCAL,Grupo1900,lTabComp,aWizard,cFilDe,cFilAte,cAlias,cMVEstado,lTop,@oProcess,aLanCDA,@aLanCDA2,aLiv1900,lOldLan,.T.,aRegsT020)
			Endif
			
			//--------------------------------------------------
			//	aRegsT020[nx][1] -> T020   - 1900/1910/1920 
			//	aRegsT020[nx][2] -> T020AA - 1921
			//	aRegsT020[nx][3] -> T020AB - 1922
			//	aRegsT020[nx][4] -> T020AC - 1923
			//	aRegsT020[nx][5] -> T020AD - 1925
			//	aRegsT020[nx][6] -> T020AE - 1926
			//-------------------------------------------------- 
			
			//--------------------------
			//Geração da Sub-Apuração
			//-------------------------- 
			For nZ := 1 to len(aRegsT020)
				
				//Formata a estrutura dos Regs
				aT020Fmt[1]  := 'T020'
				aT020Fmt[2]  := aRegsT020[nZ][1][1][3]
				aT020Fmt[3]  := 0
				aT020Fmt[4]  := aRegsT020[nZ][1][1][4]
				aT020Fmt[5]  := aRegsT020[nZ][1][1][5]
				aT020Fmt[6]  := aRegsT020[nZ][1][1][6]
				aT020Fmt[7]  := 0
				aT020Fmt[8]  := aRegsT020[nZ][1][1][7]
				aT020Fmt[9]  := aRegsT020[nZ][1][1][8]
				aT020Fmt[10] := aRegsT020[nZ][1][1][9]
				aT020Fmt[11] := aRegsT020[nZ][1][1][10]
				aT020Fmt[12] := aRegsT020[nZ][1][1][11]
				aT020Fmt[13] := aRegsT020[nZ][1][1][12]
				aT020Fmt[14] := aRegsT020[nZ][1][1][13]
				aT020Fmt[15] := aRegsT020[nZ][1][1][14]
				aT020Fmt[16] := aRegsT020[nZ][1][1][15]
				aT020Fmt[17] := aRegsT020[nZ][1][1][16]
							   
				RegT020( nHdlTxt, aWizard, aT020Fmt, "1" )		
						
				//Limpa array usado nas formatação
				aT020Fmt   := Array(17)
						
				for nI := 1 to len( aRegsT020[nZ][2] )
					
					//--------------------------
					//Geração do registro T020AA
					//--------------------------
					RegT020AA( nHdlTxt, aRegsT020[nZ][2][nI], cMVEstado )
					
					//------------------------------------
					//Laço para Geração do registro T020AB
					//------------------------------------
					If len( aRegsT020[nZ][3]) > 0
						nIniReg := aScan( aRegsT020[nZ][3], {|x| x[1] == nI })		
						if nIniReg > 0
							for nY := nIniReg to len( aRegsT020[nZ][3][nY] )
								if aRegsT020[nZ][3][nY][1] == nI
									RegT020AB( nHdlTxt, aRegsT020[nZ][3][nY] )						
								else
									exit
								endif					
							next
						endif
					EndIf
					//------------------------------------
					//Laço para Geração do registro T020AC
					//------------------------------------
					If len( aRegsT020[nZ][4]) > 0
						nIniReg := aScan( aRegsT020[nZ][4], {|x| x[1] == nI })
						if nIniReg > 0
							for nY := nIniReg to len( aRegsT020[nZ][4][nY] )
								if aRegsT020[nZ][4][nY][1] == nI
									RegT020AC( nHdlTxt, aRegsT020[nZ][4][nY] )
								else
									exit						
								endif
							next	
						endif
					EndIf		
				next
				
				//--------------------------
				//Geração do registro T020AD
				//--------------------------
				If len( aRegsT020[nZ][5]) > 0
					//Altera a ordem das informações
					aRegsT020[nZ][5][1][2] := aRegsT020[nZ][5][1][3]
					aRegsT020[nZ][5][1][3] := aRegsT020[nZ][5][1][4]	
					aRegsT020[nZ][5][1][4] := aRegsT020[nZ][5][1][5]					
					RegT020AD( nHdlTxt, aRegsT020[nZ][5])
				EndIf
				//--------------------------
				//Geração do registro T020AE
				//--------------------------
				If len( aRegsT020[nZ][6]) > 0
					
					//Formata o T20AE para o reg 1926
					For nW := 1 to len( aRegsT020[nZ][6] )
						aRegsT020[nZ][6][nW][11] :=  aRegsT020[nZ][6][nW][12]
						aRegsT020[nZ][6][nW][12] :=  aRegsT020[nZ][6][nW][13]		
					Next
					
					RegT020AE( nHdlTxt, aRegsT020[nZ][6] )
					
				EndIf
				//--------------------------
				//Geração do registro T020AF
				//--------------------------
				If len( aRegT020AF) > 0
					RegT020AF( nHdlTxt, aWizard )	
				EndIf
	
				//-----------------------------------
				//Grava o registro na TABELA TAFST1 
				//-----------------------------------
				If cTpSaida == "2"
					FConcST1()
				EndIf	
			Next 
		EndIf			 
		
		If cTpSaida == "1" 
			FClose( nHdlTxt )
		EndIf
	
	endif
endif

//-------------------------------------------------------------------------------------
//INICO DA GERAÇÃO DAS INFORMAÇÕES REFERENTES A APURAÇÃO DE ICMS ST

//Realizar a emissão dos registros T021 ( Apuração de ICMS/ST ) e seus respectivos filhos 
//de acordo com o retorno de geração do registro E200 do Sped Fiscal do Protheus
//------------------------------------------------------------------------------------- 

//--------------------------------------------------------------
//Laço para geração de cada Estado que possue valores de ICMS/ST
//--------------------------------------------------------------
If !lDefLayout .Or. aScan( aLaySel, { |x| x == "T021" } ) > 0
	
	If lJob
		MsgJobExt( "Gerando Registro " + "T021 - Apuração de ICMS-ST..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T021 - Apuração de ICMS-ST..." )
	EndIf
	
	if len( aRegT021Est ) > 0
		nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T021.TXT" ) , 0 )     
	    Aadd(aArqGer, ( cTxtSys + "T021.TXT" ) )
	endif
	
	for nI := 1 to len( aRegT021Est )
		
		//------------------------------------------------------------
		//Geração do Registro T021( Apuração de ICMS/ST
		//Somente pode existir uma linha no array aRegT021Val com as 
		//informações do período, faço o aScan abaixo para garantir 
		//que será passada para a função os valores corretos de acordo
		//com o Estado e Período
		//------------------------------------------------------------
		nIniReg := aScan( aRegT021Val, {|x| x[1] == nI })
		
		if nIniReg > 0
			RegT021( nHdlTxt, aWizard, aRegT021Est[nI], aRegT021Val[nIniReg] )
		
			//------------------------------------
			//Laço para Geração do registro T021AA
			//------------------------------------
			nIniReg := aScan( aRegT021AA, {|x| x[1] == nI })
			
			if nIniReg > 0
				for nY := nIniReg to len( aRegT021AA )
					if aRegT021AA[ny][1] == nI
						RegT021AA( nHdlTxt, aRegT021AA[nY] )
						
						//------------------------------------
						//Laço para Geração do registro T021AB
						//------------------------------------
						nIniReg := aScan( aRegT021AB, {|x| x[1] == nY })
						
						if nIniReg > 0
							for nK := nIniReg to len( aRegT021AB )
								if aRegT021AB[nK][1] == nY
									RegT021AB( nHdlTxt, aRegT021AB[nK] )
								else
									exit						
								endif
							next		
						
							//------------------------------------
							//Laço para Geração do registro T021AC
							//------------------------------------
							nIniReg := aScan( aRegT021AC, {|x| x[1] == nY })
							
							if nIniReg > 0
								for nK := nIniReg to len( aRegT021AC )
									if aRegT021AC[nK][1] == nY
										RegT021AC( nHdlTxt, aRegT021AC[nK] )
									else
										exit						
									endif
								next
							endif
						endif	
							
					else
						exit						
					endif
				next		
			
			endif
			
			//------------------------------------
			//Laço para Geração do registro T021AD
			//------------------------------------
			nIniReg := aScan( aRegT021AD, {|x| x[1] == nI })
			
			if nIniReg > 0
				for nY := nIniReg to len( aRegT021AD )
					if aRegT021AD[ny][1] == nI
						RegT021AD( nHdlTxt, aRegT021AD[nY] )	
					else
						exit						
					endif
				next
			endif
			
			RegT021AE( nHdlTxt, aWizard )
		
			//-----------------------------------
			//Grava o registro na TABELA TAFST1 
			//----------------------------------- 
			If cTpSaida == "2"
				FConcST1()
			EndIf
		endif			
	next
	
	If cTpSaida == "1" .And. len( aRegT021Est ) > 0
		FClose( nHdlTxt )
	EndIf
Endif

//-------------------------------------------------------------------------------------
//INICO DA GERAÇÃO DAS INFORMAÇÕES REFERENTES A APURAÇÃO DE ICMS DIFAL / FECP
//Realizar a emissão dos registros T051 ( Apuração de ICMS DIFAL / FECP ) e seus 
//respectivos filhos de acordo com o retorno de geração do registro E300 do Sped Fiscal
//do Protheus
//-------------------------------------------------------------------------------------
If !lDefLayout .Or. aScan( aLaySel, { |x| x == "T051" } ) > 0
	
	If lJob
		MsgJobExt( "Gerando Registro " + "T051 - Apuração DIFAL/FCP..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T051 - Apuração DIFAL/FCP..." )
	EndIf
	
	if len( aRegT051 ) > 0
		nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T051.TXT" ) , 0 ) 
		Aadd(aArqGer, ( cTxtSys + "T051.TXT" ) )    
		RegT051( nHdlTxt , aWizard , cTpSaida , aRegT051, aRegT051ax, aRegT051AA, aRegT051AB, aRegT051AC, aRegT051AD )	
	endif
	
endif

//-------------------------------------------------------------------------------------
//INICO DA GERAÇÃO DAS INFORMAÇÕES REFERENTES A APURAÇÃO DE IPI

//Realizar a emissão dos registros T022 ( Apuração de IPI ) e seus respectivos filhos 
//de acordo com o retorno de geração do registro E500 do Sped Fiscal do Protheus
//-------------------------------------------------------------------------------------
If !lDefLayout .Or. aScan( aLaySel, { |x| x == "T022" } ) > 0
	
	If lJob
		MsgJobExt( "Gerando Registro " + "T022 - Apuração de IPI..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T022 - Apuração de IPI..." )
	EndIf

	nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T022.TXT" ) , 0 )     
	Aadd(aArqGer, ( cTxtSys + "T022.TXT" ) )
	
	if len( aRegT022 ) > 0	
		RegT022( nHdlTxt, aWizard, aRegT022 )
		RegT022AA( nHdlTxt, aRegT022AA )
		RegT022AB( nHdlTxt, aRegT022AB )
	
		//-----------------------------------
		//Grava o registro na TABELA TAFST1 
		//----------------------------------- 
		If cTpSaida == "2"
			FConcST1()
		EndIf	
	
		If cTpSaida == "1" 
			FClose( nHdlTxt )
		EndIf
	endif
		
Endif

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020
Realiza a geracao do registro T020 do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aWizard    -> Wizard com as informações escohidas pelo usuário
		aRegT020 -> Array com informacoes do registro T020
		cTipoApur -> Contém o tipo de apuração (0-Apuração/1-SubApuração)		

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020( nHdlTxt, aWizard, aRegT020, cTipoApur )
	
local aRegs as Array

aRegs := {}

Aadd( aRegs, {  'T020',;
				  cTipoApur,;
				  dTos( aWizard[1][3] ),;
				  dToS( aWizard[1][4] ),;
				  '',;
				  '',;
				  Val2Str( aRegT020[2], 16, 2  ),;
				  Val2Str( aRegT020[3], 16, 2  ),;
				  Val2Str( aRegT020[4], 16, 2  ),;
				  Val2Str( aRegT020[5], 16, 2  ),;
				  Val2Str( aRegT020[6], 16, 2  ),;
				  Val2Str( aRegT020[7], 16, 2  ),;
				  Val2Str( aRegT020[8], 16, 2  ),;
				  Val2Str( aRegT020[9], 16, 2  ),;
				  Val2Str( aRegT020[10], 16, 2 ),;
				  Val2Str( aRegT020[11], 16, 2 ),;
				  Val2Str( aRegT020[12], 16, 2 ),;
				  Val2Str( aRegT020[13], 16, 2 ),;
				  Val2Str( aRegT020[14], 16, 2 ),;
				  Val2Str( aRegT020[15], 16, 2 ) } )
	
//Tratamento para SubApuração
If	cTipoApur == '1'
	aRegs[1][5] := aRegT020[16]
	aRegs[1][6] := aRegT020[17]
EndIf			  
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AA
Realiza a geracao do registro T020AA do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT020AA -> Array com informacoes do registro T020AA
		cMVEstado  -> Conteúdo do parâmetro MV_ESTADO

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AA( nHdlTxt, aRegT020AA, cMVEstado )
	
Local cReg     := "T020AA"
local cSubItem := aRegT020AA[06]

local aRet := { '', '' }

//--------------------------------------------------------------------------
//Busco o código do motivo e subitem que devo enviar no registro da apuração
//--------------------------------------------------------------------------
aRet := FSubItRegras( cMVEstado, , , cSubItem )
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT020AA[03],;
				  aRegT020AA[04],;
				  Val2Str( aRegT020AA[05], 16, 2 ),;
				  StrTran( Alltrim( aRet[1] ), ".", "" ),;
				  aRet[2] })
		
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AB
Realiza a geracao do registro T020AB do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT020AB -> Array com informacoes do registro T020AG

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AB( nHdlTxt, aRegT020AB )
	
Local cReg := "T020AB"

aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT020AB[8],; //COD_DA
				  aRegT020AB[3],; //NUM_DA
				  aRegT020AB[4],; //NUM_PROC
				  aRegT020AB[5]} ) //IND_PROC
				 
FConcTxt( aRegs, nHdlTxt )
		
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AC
Realiza a geracao do registro T020AC do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT020AC -> Array com informacoes do registro T020AC

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AC( nHdlTxt, aRegT020AC )
	
Local cReg := "T020AC"
		
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT020AC[03],;
				  aRegT020AC[04],;
				  aRegT020AC[05],;
				  aRegT020AC[06],;
				  aRegT020AC[07],;  
				  Right( aRegT020AC[08], 4 ) + Substr( aRegT020AC[08], 3, 2 ) + Left( aRegT020AC[08], 2 ),;
				  aRegT020AC[09],;
				  Val2Str( aRegT020AC[10], 16, 2 ),;
				  Right( aRegT020AC[08], 4 ) + Substr( aRegT020AC[08], 3, 2 ) + Left( aRegT020AC[08], 2 ) } )

FConcTxt( aRegs, nHdlTxt )
			
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AD
Realiza a geracao do registro T020AD do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT020AD -> Array com informacoes do registro T020AD

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AD( nHdlTxt, aRegT020AD )
	
Local cReg := "T020AD"
Local nlX  := 0
	
For nlX := 1 To Len( aRegT020AD )
		
	aRegs := {}
	Aadd( aRegs, {  cReg,;
					  aRegT020AD[nlX][02],;
					  Val2Str( aRegT020AD[nlX][3], 16, 2 ),;
					  aRegT020AD[nlX][04] } )
	
	FConcTxt( aRegs, nHdlTxt )
		
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AE
Realiza a geracao do registro T020AE do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT020AE -> Array com informacoes do registro T020AE

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AE( nHdlTxt, aRegT020AE )
	
Local cReg := "T020AE"
Local nlX  := 0
	
For nlX := 1 To Len( aRegT020AE )
	
	aRegs := {}
	Aadd( aRegs, {  cReg,;
					  aRegT020AE[nlX][12],;//COD_DA
					  aRegT020AE[nlX][11] } )//NUM_DA

	FConcTxt( aRegs, nHdlTxt )
	
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AF

Realiza a geracao do registro RegT020AF do TAF

@Param nHdlTxt -> Handle de geracao do Arquivo
		aWizard -> Wizard do extrator
@Return ( Nil )

@author Rodrigo Aguilar
@since  17/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AF( nHdlTxt, aWizard )
	
Local cSelect 	:= ""
Local cFrom   	:= ""
Local cWhere  	:= ""
Local cGrpBy  	:= ""
Local cAliasSFT	:= GetNextAlias()
Local cDataDe   	:= DToS( aWizard[1][3] )
Local cDataAte  	:= DToS( aWizard[1][4] )
Local cReg     	:= "T020AF"
Local aRegs    	:= {}
	
//³Montando a Estrutura da Query³
cSelect += " MAX( FT_CONTA ) FT_CONTA, MAX( FT_CFOP ) FT_CFOP, SUM( FT_VALCONT ) FT_VALCONT, SUM( FT_BASEICM ) FT_BASEICM, "
cSelect += " SUM( FT_VALICM ) FT_VALICM, SUM( FT_ISENICM ) FT_ISENICM, SUM( FT_OUTRICM ) FT_OUTRICM	 "
	
cFrom   += 	RetSqlName( "SFT" ) + " SFT "
	
cWhere  += " FT_FILIAL = '" + xFilial( "SFT" ) + "'  AND ( FT_ENTRADA >= '" + cDataDe + "' AND FT_ENTRADA <= '" + cDataAte + "' ) "
cWhere  += " AND SFT.FT_DTCANC = '' "
cWhere  += " AND SFT.FT_CODISS = '" + Space( TamSx3( 'FT_CODISS' )[ 1 ] ) + "' "
cWhere  += " AND SFT.D_E_L_E_T_ = ''  "
	
cGrpBy  += " FT_CONTA, FT_CFOP "
	
//³Definindo Estrutura para Execucao do BeginSql ³
cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"
cGrpBy   := "%" + cGrpBy   + "%"
	
BeginSql Alias cAliasSFT
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
	GROUP BY
		%Exp:cGrpBy%
EndSql
	
DbSelectArea( cAliasSFT )
While (cAliasSFT)->( !Eof() )
		
	aRegs := {}
	(cAliasSFT)->( Aadd( aRegs, {  cReg,;
		FT_CONTA,;
		FT_CFOP,;
		Val2Str( FT_VALCONT, 16, 2 ),;
		Val2Str( FT_BASEICM, 16, 2 ),;
		Val2Str( FT_VALICM, 16, 2 ),;
		Val2Str( FT_ISENICM, 16, 2 ),;
		Val2Str( FT_OUTRICM, 16, 2 ) } ) )
	
	FConcTxt( aRegs, nHdlTxt )
	
	(cAliasSFT)->( DbSkip() )
EndDo
	
(cAliasSFT)->( DbCloseArea() )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT020AG

Realiza a geracao do registro RegT020AG do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT020AG -> Array com informacoes do registro T020AG
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AG( nHdlTxt, aRegT020AG )

Local cReg := "T020AG"
Local nlX  := 0
	
For nlX := 1 To Len( aRegT020AG )
		
	aRegs := {}
	Aadd( aRegs, {  cReg,;
					  aRegT020AG[nlX][01],;
					  aRegT020AG[nlX][02] })
	
	FConcTxt( aRegs, nHdlTxt )
		
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021
Realiza a geracao do registro T021 do TAF

@Param	 nHdlTxt     -> Handle para geração do arquivo texto
		 aWizard     -> Informações da Wizard de geração do Extrator Fiscal
		 aRegT021Est -> Estado que possue valores de ICMS/ST calculados na apuração
		 aRegT021Val -> Valores calculados para o Estado do array aRegT021Est
		  
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT021( nHdlTxt, aWizard, aRegT021Est, aRegT021Val )

local aRegs as Array
aRegs := {}

Aadd( aRegs, {  'T021',;
				  aRegT021Est[2],;
				  dTos( aWizard[1][3] ),;
				  dToS( aWizard[1][4] ),;
				  aRegT021Val[3],;
				  Val2Str( aRegT021Val[4], 16, 2 ),;
				  Val2Str( aRegT021Val[5], 16, 2 ),;
				  Val2Str( aRegT021Val[6], 16, 2 ),;
				  Val2Str( aRegT021Val[7], 16, 2 ),;
				  Val2Str( aRegT021Val[8], 16, 2 ),;
				  Val2Str( aRegT021Val[9], 16, 2 ),;
				  Val2Str( aRegT021Val[10], 16, 2 ),;
				  Val2Str( aRegT021Val[11], 16, 2 ),;
				  Val2Str( aRegT021Val[12], 16, 2 ),;
				  Val2Str( aRegT021Val[13], 16, 2 ),;
				  Val2Str( aRegT021Val[14], 16, 2 ),;
				  Val2Str( aRegT021Val[15], 16, 2 ),;
				  Val2Str( aRegT021Val[16], 16, 2 ) } )
				  				  
FConcTxt( aRegs, nHdlTxt )	

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021AA
Realiza a geracao do registro RegT021AA do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT021AA -> Array com as informações do registro T021AA
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT021AA( nHdlTxt, aRegT021AA )

Local cReg := "T021AA"
Local nlX  := 0
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT021AA[03],;
				  aRegT021AA[04],;
				  aRegT021AA[05],;
				  aRegT021AA[06],;
				  "" })

FConcTxt( aRegs, nHdlTxt )
			
Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021AB
Realiza a geracao do registro RegT021AB do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT021AB -> Array com as informações do registro T021AB
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT021AB( nHdlTxt, aRegT021AB )

Local cReg := "T021AB"
Local nlX  := 0
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT021AB[08],; //COD_DA
				  aRegT021AB[03],; //NUM_DA
				  aRegT021AB[04],; //NUM_PROC
				  aRegT021AB[05] })//IND_PROC

FConcTxt( aRegs, nHdlTxt )
			
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021AC
Realiza a geracao do registro RegT021AC do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT021AC -> Array com as informações do registro T021AC
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT021AC( nHdlTxt, aRegT021AC )

Local cReg := "T021AC"
Local nlX  := 0
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT021AC[03],;
				  aRegT021AC[04],;
				  aRegT021AC[05],;
				  aRegT021AC[06],;
				  aRegT021AC[07],;
				  Right( aRegT021AC[08], 4 ) + Substr( aRegT021AC[08], 3, 2 ) + Left( aRegT021AC[08], 2 ),;
				  aRegT021AC[09],;
				  Val2Str( aRegT021AC[10], 16, 2 ),;
				  '',;
				  Right( aRegT021AC[08], 4 ) + Substr( aRegT021AC[08], 3, 2 ) + Left( aRegT021AC[08], 2 ) } )

FConcTxt( aRegs, nHdlTxt )
			
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021AD
Realiza a geracao do registro RegT021AD do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT021AD -> Array com as informações do registro T021AD
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT021AD( nHdlTxt, aRegT021AD )

Local cReg := "T021AD"
Local nlX  := 0

//Tratamento para que não seja gerado o registro quando não existir informação
if !empty( aRegT021AD[13] ) .or. !empty( aRegT021AD[12] )  .or. !empty( aRegT021AD[07] ) .or. !empty( aRegT021AD[08] )			

	aRegs := {}
	Aadd( aRegs, {  cReg,;
					  aRegT021AD[13],;  //COD_DA
					  aRegT021AD[12],;  //NUM_DA
					  aRegT021AD[07],;  //NUM_PROC
					  aRegT021AD[08] } )//IND_PROC
	
	FConcTxt( aRegs, nHdlTxt )

endif
			
Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT021AE
Realiza a geracao do registro RegT021AE do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
	
@Return ( Nil )

@author Paulo Sérgio V.B. Santana
@since  25/11/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT021AE( nHdlTxt, aWizard )

Local dDtIni		as Date
Local dDtFim		as Date
Local cFilDe		as character 
Local cFilAte		as character
Local nX			as numeric 
Local aEntrada	as Array
Local aSaida		as Array
Local aApurICST	as Array
Local aRegs		as Array	
Local lImpCrdST	as Logical 
Local lQbUfCfop	as Logical 

dDtIni		:= aWizard[1][3]			// Data Inicial do período de Apuração
dDtFim		:= aWizard[1][4]			// Data Final do período de Apuração
cFilDe		:= ''						// variável não é utilizado na função ResumeF3, declarado apenas para melhor entendimento do código
cFilAte	:= ''						// variável não é utilizado na função ResumeF3, declarado apenas para melhor entendimento do código
lImpCrdST	:= .T.
lQbUfCfop	:= .T.
lConsUF	:= .F. 					// Indica se, quando a apuracao for consolidada, apenas as filiais estabelecidas no mesmo estado do consolidador sejam processadas
aEntrada	:= {}
aSaida		:= {}
aRegs		:= {}
nX			:= 0

aApurICST	:= ResumeF3("IC",	dDtIni,dDtFim,'*',.F.,.F.,0,.F.,1,cFilAnt,cFilAnt,@aEntrada,@aSaida,,,,.T.,,,lImpCrdST,,/*lCrdEst*/,;
						/*aEstimulo*/,lQbUfCfop,lConsUf,/*@aApurCDA*/,/*@aApurF3*/,/*@aCDAIC*/,/*@aCDAST*/,/*"F3_MATRAPR"*/,/*nParPerg*/,/*aLisFil*/,,/*lICMDes*/,/*@aIcmPago*/,,/*@aCDADE*/,;
						/*@aRetEsp*/,,/*Mv_Par20*/,3,,/*@aConv139*/,/*@aRecStDif*/,/*@aDifal*/,/*@aCDADifal*/)		

For nX:= 1 To len(aApurICST)  
	
	//verifico se existe valor a ser gerado
	if ( aApurICST[nX][07] + aApurICST[nX][08] + aApurICST[nX][05] + aApurICST[nX][06] ) > 0	
		
		aRegs := {}
		Aadd( aRegs, {  "T021AE",;
			aApurICST[nX][19],;		//UF
			aApurICST[nX][01],;		//CFOP
			aApurICST[nX][07],;		//BASE
			aApurICST[nX][08],;		//IMPOSTO
			aApurICST[nX][05],;		//ISENTO_NTRIB	
			aApurICST[nX][06] } )	//OUTROS
		
		FConcTxt( aRegs, nHdlTxt )
	endif
Next

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT022
Realiza a geracao do registro RegT022 do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aWizard    -> Wizard com as ifnromações de seleção pelo usuário
		aRegT022  -> Array com as informações do registro T022
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT022( nHdlTxt, aWizard, aRegT022 )
	
local aRegs as Array

aRegs := {}

Aadd( aRegs, {  'T022',;
				  '0',;
				  dTos( aWizard[1][3] ),;
				  dToS( aWizard[1][4] ),;
				  Val2Str( aRegT022[1,2], 16, 2  ),;
				  Val2Str( aRegT022[1,3], 16, 2  ),;
				  Val2Str( aRegT022[1,4], 16, 2  ),;
				  Val2Str( aRegT022[1,5], 16, 2  ),;
				  Val2Str( aRegT022[1,6], 16, 2  ),;
				  Val2Str( aRegT022[1,7], 16, 2  ),;
				  Val2Str( aRegT022[1,8], 16, 2  )} )
	
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT022AA
Realiza a geracao do registro RegT022AA do TAF

@Param nHdlTxt      -> Handle de geracao do Arquivo
		aRegT022AA  -> Array com as informações do registro T022AA
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT022AA( nHdlTxt, aRegT022AA )
	
local aRegs as Array
local nlX := 1

aRegs := {}

For nlX := 1 To Len( aRegT022AA )
	
	aRegs := {}
	Aadd( aRegs, {  'T022AA',;
					  aRegT022AA[nlX][4],;
					  aRegT022AA[nlX][7],;
					  Val2Str( aRegT022AA[nlX][3], 16, 2 ),;
					  aRegT022AA[nlX][2],;
					  aRegT022AA[nlX][5],;
					  aRegT022AA[nlX][6] } )
	
	FConcTxt( aRegs, nHdlTxt )
	
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT022AB
Realiza a geracao do registro RegT022AB do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT022AB  -> Array com as informações do registro T022AB
		
@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT022AB( nHdlTxt, aRegT022AB )
	
local aRegs as Array
local nlX := 1

aRegs := {}

For nlX := 1 To Len( aRegT022AB )
	
	aRegs := {}
	Aadd( aRegs, {  'T022AB',;
					  aRegT022AB[nlX][2],;
					  aRegT022AB[nlX][3],;
					  Val2Str( aRegT022AB[nlX][4], 16, 2 ),;
					  Val2Str( aRegT022AB[nlX][5], 16, 2 ),;
					  Val2Str( aRegT022AB[nlX][6], 16, 2 ) } )
	
	FConcTxt( aRegs, nHdlTxt )
	
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT030

Realiza a geracao do registro T030 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V. Santana
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT030( aWizard, cDirSystem, aArqGer, nHdlT003 , aParticip )
	
	Local cReg     := "T030"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cIndOper		:= ""
	Local nPos			:= 0
	Local nPosF100		:= 0
	Local cCodPart  	:= ""
	Local cAlsSA    	:= ""
	Local cIndOrig		:= ""
	Local cAliasCF8 	:= ""
	Local cLoja      	:= ""
	Local cProd      	:= ""
	Local cDescCF8 		:= ""
	Local cDescr		:= ""
	Local cNumTit		:= ""
	Local cInfComp		:= ""
	
	Local lAchouCF8 	:= .F.
	
	Local cCstCred  	:= "50#51#52#53#54#55#56#60#61#62#63#64#65#66"  //CSTs de crédito
	Local cCstTrib  	:= "01#02#03#05"  //CSts tributáveis
	Local cCstNTrib 	:="04#06#07#08#09#49#99" //CSts não tributáveis
	
	Local dDataDe		:= aWizard[1][3]
	Local dDataAte  	:= aWizard[1][4]
	
	Local aF100Aux		:= {}
	Local aPartT030	:= {}
	Local aRegs		:= {}
	Local aParFil		:= {}
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao Que realiza a obtencao dos valores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aF100Aux   := FinSpdF100(Month(dDataDe),Year(dDataAte))
	
	For nPosF100 :=1 to Len(aF100Aux)
		
		cCodPart	:= aF100Aux[nPosF100][17]
		aPartT030	:= {}
		cAlsSA		:= ""
		
		If aF100Aux[nPosF100][3] $ cCstCred
			cIndOper := "0"
		ElseIf aF100Aux[nPosF100][3] $ cCstTrib
			cIndOper := "1"
		ElseIf aF100Aux[nPosF100][3] $ cCstNTrib
			cIndOper := "2"
		EndIF
		
		IF cIndOper == "0" // Movimentação de entrada, irei buscar na SA2 - Fornecedor
			cAlsSA   := "SA2"
		Else // Se for venda, irei buscar cliente na SA1
			cAlsSA   := "SA1"
		EndIF
		
		IF !Empty(cCodPart)
			
			(cAlsSA)->( DbSetOrder( 1 ) )
			
			If (cAlsSA)->(MsSeek (xFilial(cAlsSA)+cCodPart))
				
				cCodPart := iif( cAlsSA == "SA1", "C", iif( cAlsSA == "SA2", "F", "T" ) ) + cCodPart
				
				RegT003( aWizard, cDirSystem, aArqGer, , @nHdlT003, , @aParticip, cCodPart )
				
				if cAlsSA == "SA1"
					cIndOrig:= iif( (cAlsSA)->A1_CODPAIS == "01058" , "0" , "1" )
				else
					cIndOrig:= iif( (cAlsSA)->A2_CODPAIS == "01058" , "0" , "1" )
				endif
				
			EndIf
		Else
			cCodPart := ""
			cIndOrig := ""
		EndIf   
		
		IF aF100Aux[nPosF100][15] == "SE1"
			SE1->(dbGoto( aF100Aux[nPosF100][16]))
			If IntTms () .AND. DT6->(MsSeek (xFilial("DT6")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_TIPO))
				cNumTit := "referente o CTe : " + DT6->DT6_DOC
			Else
				cNumTit 	:="referente o Título :" + SE1->E1_NUM
    		EndIF
		ElseIF aF100Aux[nPosF100][15] == "SE5"
			SE5->(dbGoto( aF100Aux[nPosF100][16]))
			cNumTit 	:="referente o Título :" + SE5->E5_NUMERO
		ElseIF aF100Aux[nPosF100][15] == "SEI"
			SEI->(dbGoto( aF100Aux[nPosF100][16]))
			cNumTit 	:="referente a Aplicação :" + SEI->EI_NUMERO
		EndIF
		If !Empty(Alltrim(cNumTit))
			cInfComp	:= "Operação " + cNumTit
		EndIf
		
		IF len(aF100Aux[nPosF100]) >=29
			cDescr	:= aF100Aux[nPosF100][29]
		EndIF
		
		If !Empty(cInfComp)
			cDescr	:= cDescr + Iif(!Empty(cDescr),' - ','')  +  cInfComp
		EndIF		
				
		aAdd(aRegs, {})
		nPos := Len(aRegs)
		aAdd (aRegs[nPos], cReg)										//01 - REG
		aAdd (aRegs[nPos], cIndOper)				   					//02 - IND_OPER
		aAdd (aRegs[nPos], cCodPart)				   					//03 - COD_PART
		aAdd (aRegs[nPos], "")											//04 - COD_ITEM
		aAdd (aRegs[nPos], Substr( aF100Aux[nPosF100][1],1,4) + Substr( aF100Aux[nPosF100][1],5,2) + Substr( aF100Aux[nPosF100][1],7,2))	 //05 - DT_OPER
		aAdd (aRegs[nPos], aF100Aux[nPosF100][2])				   		//06 - VL_OPER
		aAdd (aRegs[nPos], aF100Aux[nPosF100][3])				   		//07 - CST_PIS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][4])				   		//08 - VL_BC_PIS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][5])				   		//09 - ALIQ_PIS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][6])				   		//10 - VL_PIS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][7])				   		//11 - CST_COFINS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][8])				   		//12 - VL_BC_COFINS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][9])				   		//13 - ALIQ_COFINS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][10])		    		   	//14 - VL_COFINS
		aAdd (aRegs[nPos], aF100Aux[nPosF100][11])				   		//15 - NAT_BC_CRED
		aAdd (aRegs[nPos], cIndOrig )							   		//16 - IND_ORIG_CRED
		aAdd (aRegs[nPos], aF100Aux[nPosF100][23]) 	    				//17 - COD_CTA
		aAdd (aRegs[nPos], aF100Aux[nPosF100][24]) 	    				//18 - COD_CCUS
		aAdd (aRegs[nPos], cDescr )										//DESC_DOC_OPER
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zerar array para reutiliza-lo nos registros filhos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegs := {}
		
		IF len(aF100Aux[nPosF100]) > 27 .AND. !Empty(aF100Aux[nPosF100][27]) .AND. !Empty(aF100Aux[nPosF100][28])
			aAdd(aRegs, {})
			nPos	:=	Len (aRegs)
			aAdd (aRegs[nPos], "T030AA") 												//01-REG
			aAdd (aRegs[nPos], aF100Aux[nPosF100][27]) 			   					//02-NUM_PROC
			aAdd (aRegs[nPos], aF100Aux[nPosF100][28]) 			   					//03-IND_PROC
			
			FConcTxt( aRegs, nHdlTxt )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zerar array para reutiliza-lo nos registros filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRegs := {}
		EndIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	Next nPosF100
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir a tabela CF8, a rotina irá gerar o registro F100 com as informações cadastradas manualmente pelo usuário.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aAliIndic[05]
		
		aAdd(aParFil,DTOS(dDataDe))
		aAdd(aParFil,DTOS(dDataAte))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Função que irá retornar alias com valores da tabela CF8 referente ao período e filial corrente.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (lAchouCF8    :=            SPEDFFiltro(1,"CF8",@cAliasCF8,aParFil))
			
			ProcRegua ((cAliasCF8)->(RecCount ()))
			Do While !(cAliasCF8)->(Eof ())
				
				If !Empty((cAliasCF8)->CF8_INDOPE) .And. !Empty((cAliasCF8)->CF8_CLIFOR) .And. !Empty((cAliasCF8)->CF8_LOJA)
					
					cCodPart         :=            ""
					aPartDoc         :=            {}
					cLoja            :=            ""
					cProd            :=            ""
					cCodPart         :=            (cAliasCF8)->CF8_CLIFOR
					cLoja            :=            (cAliasCF8)->CF8_LOJA
					cDtOperCF8       :=            ""
					
					If !Empty((cAliasCF8)->CF8_ITEM)
						cProd    := (cAliasCF8)->CF8_ITEM 
					Endif
					
					cDescCF8 := Formula((cAliasCF8)->CF8_DESCPR)
					
					aAdd(aRegs, {})
					nPos := Len(aRegs)
					aAdd (aRegs[nPos], "T030")                                                              //01 - REG
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_INDOPE)                                            //02 - IND_OPER
					aAdd (aRegs[nPos], cCodPart)                                                            //03 - COD_PART
					aAdd (aRegs[nPos], cProd)                                                               //04 - COD_ITEM
					aAdd (aRegs[nPos], DTOS((cAliasCF8)->CF8_DTOPER))                                      //05 - DT_OPER
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_VLOPER)                                            //06 - VL_OPER
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_CSTPIS)                                            //07 - CST_PIS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_BASPIS)                                            //08 - VL_BC_PIS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_ALQPIS)                                            //09 - ALIQ_PIS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_VALPIS)                                            //10 - VL_PIS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_CSTCOF)                                            //11 - CST_COFINS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_BASCOF)                                            //12 - VL_BC_COFINS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_ALQCOF)                                            //13 - ALIQ_COFINS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_VALCOF)                                            //14 - VL_COFINS
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_CODBCC)                                            //15 - NAT_BC_CRED
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_INDORI)                                            //16 - IND_ORIG_CRED
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_CODCTA)                                            //17 - COD_CTA
					aAdd (aRegs[nPos], (cAliasCF8)->CF8_CODCCS)                                            //18 - COD_CCUS
					aAdd (aRegs[nPos], Iif(cDescCF8<>Nil,cDescCF8,(cAliasCF8)->CF8_DESCPR))				//19 - DESC_DOC_OPER
					
					FConcTxt( aRegs, nHdlTxt )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
					
				EndIf
				
				(cAliasCF8)->(DbSkip ())
				
			EndDo
		Endif
		
		If lAchouCF8
			SPEDFFiltro(2,,cAliasCF8)
		EndIf
		
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT031

Realiza a geracao do registro T031 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V. Santana
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT031( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	 := "T031"
	Local cTxtSys  	 := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	 := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local aRegF120 	 := {}
	Local aRegF129 	 := {}
	Local aProcItem	 := {}
	Local aF120Aux	 := {}
	Local cAliasF120 := ""
	
	Local nPos 		:= 0
	Local cCSTCRED	:= "50/51/52/53/54/55/56/60/61/62/63/64/65/66"  //CSTs que dão direito a crédito, e que são considerados para M100 e M500.
	Local lReferen	:= .F.
	
	Local dDataDe   := aWizard[1][3]
	Local dDataAte  := aWizard[1][4]
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	//³Parametros que serao enviados para a DeprecAtivo()	³
	aAdd(aProcItem,"") 			//Ativo Inicial
	aAdd(aProcItem,"zz") 		//Ativo Final
	aAdd(aProcItem,CToD("")) 	//Data Inicial da aquisição
	aAdd(aProcItem,dDataAte) 	//Data Final da aquisição
	aAdd(aProcItem,"ATI")      	//Tabela Temporaria
	
	If FindFunction("_DeprecAtivo")
		
		aF120Aux := _DeprecAtivo(dDatade,dDataAte,.T.,.F.,aProcItem,,.F.,"09/11",cFilAnt,.F.)
		
		DbSelectArea("ATI")
		ATI->(DbSetOrder(1))
		ATI->(dbGoTop())
		
		IF !ATI->(EOF()) .and. ATI->(FieldPos("NATBCCRED"))>0
			
			cAliasF120 := aF120Aux[1,2]
			
			lReferen := (cAliasF120)->(FieldPos("INDPRO"))>0 .And. (cAliasF120)->(FieldPos("NUMPRO"))>0
			
			DbSelectArea(cAliasF120)
			(cAliasF120)->(DbGoTop())
			Do While !(cAliasF120)->(Eof ())
				
				If Val2Str((cAliasF120)->CSTPIS) $ cCSTCRED .Or. Val2Str((cAliasF120)->CSTCOFINS) $ cCSTCRED
					
					aAdd(aRegF120, {})
					nPos	:=	Len (aRegF120)
					aAdd (aRegF120[nPos], "T031")
					aAdd (aRegF120[nPos], (cAliasF120)->DTAPR)
					aAdd (aRegF120[nPos], (cAliasF120)->NATBCCRED)
					aAdd (aRegF120[nPos], (cAliasF120)->INDBEMIMOB)
					aAdd (aRegF120[nPos], (cAliasF120)->INDORIGCRD)
					aAdd (aRegF120[nPos], (cAliasF120)->INDUTILBEM)
					aAdd (aRegF120[nPos], (cAliasF120)->VRET)
					aAdd (aRegF120[nPos], 0)
					aAdd (aRegF120[nPos], (cAliasF120)->CSTPIS)
					aAdd (aRegF120[nPos], (cAliasF120)->VLRBCPIS)
					aAdd (aRegF120[nPos], (cAliasF120)->ALIQPIS)
					aAdd (aRegF120[nPos], (cAliasF120)->VLRPIS)
					aAdd (aRegF120[nPos], (cAliasF120)->CSTCOFINS)
					aAdd (aRegF120[nPos], (cAliasF120)->VLRBCCOFIN)
					aAdd (aRegF120[nPos], (cAliasF120)->ALIQCOFINS)
					aAdd (aRegF120[nPos], (cAliasF120)->VLRCOFINS)
					aAdd (aRegF120[nPos], (cAliasF120)->CODCONTA)
					aAdd (aRegF120[nPos], (cAliasF120)->CODCCUSTO)
					aAdd (aRegF120[nPos], (cAliasF120)->DESCBEMIMO)
					
					FConcTxt( aRegF120, nHdlTxt )
					
					If lReferen .And. !Empty((cAliasF120)->NUMPRO) .And. !Empty((cAliasF120)->INDPRO) .And. !(Alltrim((cAliasF120)->INDPRO)$"0|2")
						
						aAdd(aRegF129, {})
						nPos	:=	Len (aRegF129)
						aAdd (aRegF129[nPos], "T031AA")
						aAdd (aRegF129[nPos], (cAliasF120)->NUMPRO)
						aAdd (aRegF129[nPos], (cAliasF120)->INDPRO)
						
						FConcTxt( aRegF129, nHdlTxt )
						
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
					
				Endif
				(cAliasF120)->(DbSkip ())
			EndDo
			
		EndIF
		
		DbSelectArea(aF120Aux[1,2])
		dbCloseArea()
		Ferase(aF120Aux[1,1]+GetDBExtension())
		Ferase(aF120Aux[1,1]+OrdBagExt())
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT032

Realiza a geracao do registro T032 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V. Santana
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT032( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	 := "T032"
	Local cTxtSys  	 := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	 := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local aRegF130 	 := {}
	Local aRegF139 	 := {}
	Local aResult	 := {}
	Local cAliasF130 := ""
	
	Local nPos 		:= 0
	Local lReferen	:= .F.
	
	Local dDataDe   := aWizard[1][3]
	Local dDataAte  := aWizard[1][4]
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	If  FindFunction("_AtfRegF130")
		
		cAliasF130 	:= GetNextAlias()
		aResult 	:= _AtfRegF130(cFilAnt,dDataDe,dDataAte,"0000000","ZZZZZZZZZ",cAliasF130,.T.,"10")
		
		If Len(aResult) > 0
			
			cAliasF130 := aResult[1,2]
			
			lReferen := (cAliasF130)->(FieldPos("INDPRO"))>0 .And. (cAliasF130)->(FieldPos("NUMPRO"))>0
			
			DbSelectArea(cAliasF130)
			(cAliasF130)->(DbGoTop())
			Do While !(cAliasF130)->(Eof ())
				
				aAdd(aRegF130, {})
				nPos	:=	Len (aRegF130)
				aAdd (aRegF130[nPos], "T032")
				aAdd (aRegF130[nPos], FirstDay(aWizard[1][3]))
				aAdd (aRegF130[nPos], (cAliasF130)->NAT_BC_CRE)
				aAdd (aRegF130[nPos], strzero((cAliasF130)->IDENT_BEM,2))
				aAdd (aRegF130[nPos], Val2Str((cAliasF130)->IND_ORIG_C))
				aAdd (aRegF130[nPos], cvaltochar((cAliasF130)->IND_UTIL_B))
				aAdd (aRegF130[nPos], Val2Str(strzero((cAliasF130)->MES_OPER_A,6)))
				aAdd (aRegF130[nPos], (cAliasF130)->VL_OPER_AQ)
				aAdd (aRegF130[nPos], (cAliasF130)->PARC_OPER)
				aAdd (aRegF130[nPos], (cAliasF130)->VL_BC_CRED)
				aAdd (aRegF130[nPos], cvaltochar((cAliasF130)->IND_NR_PAR))
				aAdd (aRegF130[nPos], cvaltochar((cAliasF130)->CST_PIS))
				aAdd (aRegF130[nPos], (cAliasF130)->VL_BC_PIS)
				aAdd (aRegF130[nPos], (cAliasF130)->ALIQ_PIS)
				aAdd (aRegF130[nPos], (cAliasF130)->VL_PIS)
				aAdd (aRegF130[nPos], cvaltochar((cAliasF130)->CST_COFINS))
				aAdd (aRegF130[nPos], (cAliasF130)->VL_BC_COFIN)
				aAdd (aRegF130[nPos], (cAliasF130)->ALIQ_COFIN)
				aAdd (aRegF130[nPos], (cAliasF130)->VL_COFINS)
				aAdd (aRegF130[nPos], (cAliasF130)->COD_CTA)
				aAdd (aRegF130[nPos], (cAliasF130)->COD_CCUS)
				aAdd (aRegF130[nPos], (cAliasF130)->DESC_BEM_I)
				
				FConcTxt( aRegF130, nHdlTxt )
				
				If lReferen .And. !Empty((cAliasF130)->NUMPRO) .And. !Empty((cAliasF130)->INDPRO) .And. !(Alltrim((cAliasF130)->INDPRO)$"0|2")
					
					aAdd(aRegF139, {})
					nPos	:=	Len (aRegF139)
					aAdd (aRegF139[nPos], "T032AA")
					aAdd (aRegF139[nPos], (cAliasF130)->NUMPRO)
					aAdd (aRegF139[nPos], (cAliasF130)->INDPRO)
					
					FConcTxt( aRegF139, nHdlTxt )
					
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTpSaida == "2"
					FConcST1()
				EndIf
				
				(cAliasF130)->(DbSkip ())
			EndDo
		EndIf
	EndIf
	
	FERASE(cAliasF130)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT034

Realiza a geracao do registro T034 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V. Santana
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT034( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	 := "T034"
	Local cTxtSys  	 := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	 := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local aRegT034 	 := {}
	Local aT034Aux 	 := {}
	Local cRegime 	 := ""
	
	Local nPosT034	 := 0
	Local nPos 		 := 0
	
	Local nCont 	 := 0
	Local nX		 := 0
	
	Local dDataDe    := aWizard[1][3]
	Local dDataAte   := aWizard[1][4]
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	If  FindFunction("FinSpdF600")
		
		aT034Aux:= FinSpdF600(Month(dDataDe),Year(dDataAte))
		
		If Len(aT034Aux) > 0
			
			For nCont:=1 to Len(aT034Aux)
				
				cRegime := ""
				
				If aT034Aux[nCont][5] == "0"
					cRegime := "1"
				ElseIf aT034Aux[nCont][5] == "1"
					cRegime := "0"
				EndIF
				
				nPosT034 := aScan (aRegT034, {|aX| aX[2]==aT034Aux[nCont][1]  .AND. ax[3] == Substr(aT034Aux[nCont][2],7,2) + Substr(aT034Aux[nCont][2],5,2)  + Substr(aT034Aux[nCont][2],1,4)   .AND. ax[7] == cRegime .AND. ax[8] == aT034Aux[nCont][6]  .AND. ax[11] == aT034Aux[nCont][9]})
				
				If nPosT034 ==0
					aAdd(aRegT034, {})
					nPos := Len(aRegT034)
					aAdd (aRegT034[nPos], cReg)
					aAdd (aRegT034[nPos], aT034Aux[nCont][1])
					aAdd (aRegT034[nPos], aT034Aux[nCont][2])
					aAdd (aRegT034[nPos], aT034Aux[nCont][3])
					aAdd (aRegT034[nPos], aT034Aux[nCont][4])
					aAdd (aRegT034[nPos], Iif(Len(aT034Aux[nCont])>11,aT034Aux[nCont][12],""))
					
					aAdd (aRegT034[nPos], cRegime)
					aAdd (aRegT034[nPos], aT034Aux[nCont][6])
					aAdd (aRegT034[nPos], aT034Aux[nCont][7])
					aAdd (aRegT034[nPos], aT034Aux[nCont][8])
					aAdd (aRegT034[nPos], aT034Aux[nCont][9])
				Else
					aRegT034[nPosT034][4]  += aT034Aux[nCont][3]
					aRegT034[nPosT034][5]  += aT034Aux[nCont][4]
					aRegT034[nPosT034][9]  += aT034Aux[nCont][7]
					aRegT034[nPosT034][10] += aT034Aux[nCont][8]
				EndIF
				
			Next nCont
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava os registros no arquivo texto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FConcTxt( aRegT034, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
			
		EndIf
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT035

Realiza a geracao do registro T035 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V. Santana
@since  22/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT035( aWizard, cDirSystem, aArqGer )
	
	Local   cReg     	:= "T035"
	Local   cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
	Local   nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local   cAliasCF2   := "CF2"
	Local   nPos        := 0
	Local   lAchouCF2   := .F.
	Local   cRegime     := SubStr(aWizard[1][7],1,1)
	Local   cPeriodo    := SubStr(DTOS(aWizard[1][3]),5,2) + SubStr(DTOS(aWizard[1][3]),1,4)
	Local   aParCF2     := {Iif(cRegime=="1","0",Iif(cRegime=="2","1","")),cPeriodo}
	Local   nX          := 0
	Local   aReg		:= {}
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	If aAliIndic[02]
		
		If (lAchouCF2	:=	SPEDFFiltro(1,"CF2",@cAliasCF2,aParCF2))
			
			While !(cAliasCF2)->(Eof())
				
				If (nPos := aScan(aReg,{|aX| aX[2]==(cAliasCF2)->CF2_ORIDED .And. aX[3]==(cAliasCF2)->CF2_INDNAT .And. aX[7]==(cAliasCF2)->CF2_CNPJ})) == 0
					aAdd(aReg, {})
					nPos := Len(aReg)
					aAdd (aReg[nPos], "T035")
					aAdd (aReg[nPos], SubStr((cAliasCF2)->CF2_PER,3,4)+SubStr((cAliasCF2)->CF2_PER,1,2)+"01")
					aAdd (aReg[nPos],(cAliasCF2)->CF2_ORIDED)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_INDNAT)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_DEDPIS)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_DEDCOF)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_BASE)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_CNPJ)
					aAdd (aReg[nPos],(cAliasCF2)->CF2_INFORM)
				Else
					aReg[nPos][4] += (cAliasCF2)->CF2_DEDPIS
					aReg[nPos][5] += (cAliasCF2)->CF2_DEDCOF
					aReg[nPos][6] += (cAliasCF2)->CF2_BASE
				Endif
				
				(cAliasCF2)->(DbSkip ())
			EndDo
			
			FConcTxt( aReg, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
						
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT037

Realiza a geracao do registro T037 do TAF

Busca-se nos ultimos Doze Meses do periodo Informado nos parametros De/Para
os valores de creditos referentes a mercadorias do estoque.

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  25/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT037( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	:= "T037"
	Local cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local dDataDe   := aWizard[1][3]
	Local dDataAte  := aWizard[1][4]
	
	Local aRegT037  := {}
	Local aReg0500  := {}
	Local aRegs     := {}
	Local aPeriodo  := {}
	
	Local nlI := 0
	Local nlY := 0
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	aPeriodo := FGerPerTAF( dDataDe, dDataAte )
	
	For nlI := 1 To Len( aPeriodo )
		
		aRegT037 := {}
		aRegs    := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chamo a Funcao padrao do Sped Pis Cofins para geracao do bloco F150³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegF150( aPeriodo[nlI], @aRegT037, @aReg0500, {}, {}, "", "", {} , .T. )
		
		For nlY := 1 To Len( aRegT037 )
			Aadd( aRegs, {	 cReg,;
				DToS( aPeriodo[nlI] ),;
				aRegT037[nlY][02],;
				aRegT037[nlY][03],;
				aRegT037[nlY][04],;
				aRegT037[nlY][05],;
				aRegT037[nlY][06],;
				aRegT037[nlY][07],;
				aRegT037[nlY][08],;
				aRegT037[nlY][09],;
				aRegT037[nlY][10],;
				aRegT037[nlY][11],;
				aRegT037[nlY][12],;
				aRegT037[nlY][13],;
				aRegT037[nlY][14] } )
			
		Next
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" .And. Len( aRegT037 ) > 0  
			FConcST1()
		EndIf
		
	Next
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT065

Realiza a geracao do registro T065 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  25/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static  Function RegT065( aWizard, cDirSystem, aArqGer )

Local cReg		   := "T065"
Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local nTotContrb   := 0
Local nlI          := 0

Local dDataDe      := aWizard[1][3]
Local dDataAte     := aWizard[1][4]

Local aPeriodo     := {}
Local aRegT065     := {}
Local aRegT065AA   := {}
Local aRegT065AB   := {}

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

aPeriodo := FGerPerTAF( dDataDe, dDataAte )

For nlI:=1 To Len( aPeriodo )
	
	dDataDe  := FirstDay( aPeriodo[nlI] )
	dDataAte := aPeriodo[nlI]
	
	If aAliIndic[04]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chamo a função 2 vezes, a primeira vez aglutinara as informações para a geração do registro T065³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegT065AA(@aRegT065,@aRegT065AA,@aRegT065AB,@nTotContrb,.F.,dDataDe, dDataAte, dDataAte, cTxtSys, nHdlTxt, .T.)
		
		RegT065AA(@aRegT065,@aRegT065AA,@aRegT065AB,@nTotContrb,.F.,dDataDe, dDataAte, dDataAte, cTxtSys, nHdlTxt, .F.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" .And. Len(aRegT065) > 0 .And. Len(aDadosST1) > 0
			FConcST1()
		EndIf

	EndIf
	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return ( Nil )

/*ÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  RegT065AA   ºAutor  ³Vitor Felipe        º Data ³  02/01/2012 º±±
*/
Function RegT065AA(aRegT065,aRegT065AA,aRegT065AB,nTotContrb,lMesAtual,dDataDe, dDataAte, cPer, cTxtSys, nHdlTxt , lRegT065)
	
	Local cAliasCF6 := "CF6"
	Local nPos		:= 0
	Local nPos02	:= 0
	Local dPriDia	:= FirstDay(cPer)-1
	Local cPerAnt 	:= Val2Str(strzero(month(dPriDia),2)) + SubStr(Val2Str(year(dPriDia )),1,4 )
	Local cPerAtu 	:= Val2Str(strzero(month((cPer) ) ,2)) + SubStr(Val2Str(year((cPer) )),1,4)
	Local cFilCF	:=	""
	Local nCredUti	:= 0  //Credito Utilizado
	Local cChavePa	:= ""
	Local cCodCred	:= ""
	Local nPosExt	:= 0
	Local cCusto	:= ""
	Local cConta	:= ""
	Local cCNPJExt	:=	""
	Local aParFil	:=	{}
	Local lAchouCF6	:=	.F.
	
	aAdd(aParFil,DTOS(dDataDe))
	aAdd(aParFil,DTOS(dDataAte))
	
	If (lAchouCF6	:=	SPEDFFiltro(1,"CF6",@cAliasCF6,aParFil))
		
		Do While !(cAliasCF6)->(Eof ())
			If (cAliasCF6)->CF6_VALPIS > 0
				
				IF aFieldPos[ 30 ]
					cFilCF		:=	Alltrim(SM0->M0_CODFIL)
					cCNPJExt	:=	SM0->M0_CGC
				Endif
				
				cChavePa	:= ""
				cCusto 		:= ""
				cConta		:= ""
				If !Empty((cAliasCF6)->CF6_TIPONF) .AND. !Empty((cAliasCF6)->CF6_CLIFOR)
					cChavePa := Iif(Alltrim((cAliasCF6)->CF6_TIPONF) == "0","F"+(cAliasCF6)->CF6_CLIFOR,"C"+(cAliasCF6)->CF6_CLIFOR)
				EndIf
				cCodCred := (cAliasCF6)->CF6_CODCRE
				IF !Empty((cAliasCF6)->CF6_CODCCS)
					cCusto	 := (cAliasCF6)->CF6_CODCCS
				EndIF
				IF !Empty((cAliasCF6)->CF6_CODCTA)
					cConta	 := (cAliasCF6)->CF6_CODCTA
				EndIF
				
				If lRegT065
					RegT065R(@aRegT065,cPerAnt,cCNPJExt,(cAliasCF6)->CF6_CODCRE,0,0,@nTotContrb,@nCredUti,cPerAtu,lMesAtual,(cAliasCF6)->CF6_VALPIS,@nPosExt,cPerAnt)
				EndIf
				
				If !lRegT065
					
					If (nPos := aScan(aRegT065AA,{|aX| aX[2] == cChavePa .And. aX[3] == AModNot((cAliasCF6)->CF6_CODMOD) .And. aX[4] == (cAliasCF6)->CF6_SERIE .And.  aX[6] == (cAliasCF6)->CF6_NUMDOC }))==0
						
						If Len(aRegT065AA) > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ao encontrar um novo registro, gravo o anterior³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							FConcTxt( aRegT065AA, nHdlTxt )
							
							If Len(aRegT065AB) > 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Ao encontrar um novo registro, gravo o anterior³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								FConcTxt( aRegT065AB, nHdlTxt )
							EndIf
						Else
							aRegT065AA := {}
							aAdd(aRegT065AA, {})
							nPos := Len(aRegT065AA)
							aAdd(aRegT065AA[nPos], "T065AA")								//01 - REG
							aAdd(aRegT065AA[nPos], cChavePa)								//02 - COD_PART
							aAdd(aRegT065AA[nPos], AModNot((cAliasCF6)->CF6_CODMOD)) 		//03 - COD_MOD
							aAdd(aRegT065AA[nPos],(cAliasCF6)->CF6_SERIE)   				//04 - SERIE
							aAdd(aRegT065AA[nPos], "")					  					//05 - SUB_SER
							aAdd(aRegT065AA[nPos],(cAliasCF6)->CF6_NUMDOC)  				//06 - NUM_DOC
							aAdd(aRegT065AA[nPos],(cAliasCF6)->CF6_DTOPER)  				//07 - DT_OPER
							aAdd(aRegT065AA[nPos], AllTrim((cAliasCF6)->CF6_CHVNFE)) 		//08 - CHV_NFE
							aAdd(aRegT065AA[nPos], cConta)									//09 - COD_CTA
							aAdd(aRegT065AA[nPos], cCusto)				  					//10 - COD_CCUS
							aAdd(aRegT065AA[nPos], AllTrim((cAliasCF6)->CF6_DESCCO))		//11 - DESC_COMPL
							aAdd(aRegT065AA[nPos],(cAliasCF6)->CF6_PERESC)  				//12 - PER_ESCRIT
							aAdd(aRegT065AA[nPos], cCNPJExt)  								//13 - CNPJ
							
							cChvReg := cChavePa + AModNot((cAliasCF6)->CF6_CODMOD) + (cAliasCF6)->CF6_SERIE + (cAliasCF6)->CF6_NUMDOC
							aAdd(aRegT065AB, {})
						EndIf
					EndIf
					
					If cChvReg == cChavePa + AModNot((cAliasCF6)->CF6_CODMOD) + (cAliasCF6)->CF6_SERIE + (cAliasCF6)->CF6_NUMDOC
						
						nPos02 := Len(aRegT065AB)
						aAdd(aRegT065AB[nPos02],"T065AB")
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_ITEM)					//02 - COD_ITEM
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_VLOPER)				//03 - VL_OPER
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_CFOP)	   				//04 - CFOP
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_NATBCC)  				//05 - NAT_BC_CRED
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_ORICRE)  				//06 - IND_ORIG_CRED
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_CSTPIS)  				//07 - CST_PIS
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_BASPIS)  				//08 - VL_BC_PIS
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_ALQPIS)  				//09 - ALIQ_PIS
						aAdd(aRegT065AB[nPos02],(cAliasCF6)->CF6_VALPIS)  				//10 - VL_PIS
						aAdd(aRegT065AB[nPos02],0)
						aAdd(aRegT065AB[nPos02],0)
						aAdd(aRegT065AB[nPos02],0)
						
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava detalhamento do Registro 1102 apenas para os CST's 53, 54, 55, 56, 63, 64, 65 ou 66 (Mais de uma receita).  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (cAliasCF6)->CF6_CSTPIS $ "53|54|55|56|63|64|65|66"
						
						Do Case
						Case SubStr(cCodCred,1,1) = "1" //Receita Tributada no Mercado Interno.
							aRegT065AB[nPos02][11] += (cAliasCF6)->CF6_VALPIS
						Case SubStr(cCodCred,1,1) = "2" //Receita Nao Tributada no Mercado Interno.
							aRegT065AB[nPos02][12] += (cAliasCF6)->CF6_VALPIS
						Case SubStr(cCodCred,1,1) = "3" //Receita de Exportação.
							aRegT065AB[nPos02][13] += 	(cAliasCF6)->CF6_VALPIS
						EndCase
						
					EndIf
				EndIf
			EndIf
			(cAliasCF6)->(dbSkip())
		EndDo
	Endif
	
	If lRegT065
		FConcTxt( aRegT065, nHdlTxt )
		
	ElseIf Len(aRegT065AA) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo o ultimo registro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FConcTxt( aRegT065AA, nHdlTxt )
		
		If Len(aRegT065AB) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravo o ultimo registro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FConcTxt( aRegT065AB, nHdlTxt )
		EndIf

		If cTpSaida == "1" 
			FClose( nHdlTxt )
		EndIf
		
	EndIf
	
	If lAchouCF6
		SPEDFFiltro(2,,cAliasCF6)
	EndIf
	
Return

/* ÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RegT065R  ºAutor  | Fabio V Santana    º Data ³  12/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
*/

Function RegT065R(aRegT065,cPer,cCnpj,cCodCred,nValCred,nValDesc,nTotContrb,nCredUti,cPerAtu,lMesAtual,nCredExt,nPosExt,cRefer,nRessar,nComp,nRessaAnt,nCompAnt)
	
	Local nPos			:= 0
	Local nPosT065  	:= 0
	Local nTotCpo8		:= 0
	Local nTotCpo12		:= 0
	Local nTotCpo13		:= 0
	Local nTotCpo18		:= 0
	Local cMV_BCCR		:= aParSX6[ 14 ]
	Local cMV_BCCC		:= aParSX6[ 15 ]
	Local nCpo14		:= 0
	Local nCpo15		:= 0
	Local nCrdMesAtu	:= 0
	Local nCrdMesAnt	:= 0
	
	DEFAULT lMesAtual	:= .F.
	DEFAULT nValCred	:= 0
	DEFAULT nCredExt	:= 0
	DEFAULT nPosExt		:= 0
	DEFAULT cRefer		:= ""
	DEFAULT nRessar		:= 0
	DEFAULT nComp		:= 0
	DEFAULT nRessaAnt	:= 0
	DEFAULT nCompAnt	:= 0
	
	If Empty(cRefer)
		cRefer := cPer
	EndIf
	
	If lMesAtual
		nCrdMesAtu	:= nValDesc
	Else
		nCrdMesAnt	:= nValDesc
	EndIF
	
	If nValCred > 0 .Or. nCredExt > 0
		
		nPosT065 := aScan (aRegT065, {|aX| aX[4]==cRefer })
		nPosExt := nPosT065
		
		If nPosT065 ==0
			aAdd(aRegT065, {})
			nPos := Len(aRegT065)
			nPosExt := nPos
			aAdd (aRegT065[nPos], "T065")						   	//01 - REG
			aAdd (aRegT065[nPos], cPer)							   	//02 - REG 02
			aAdd (aRegT065[nPos], "1")							   	//03 - Tipo de Tributo 03
			aAdd (aRegT065[nPos], cRefer)				   			//04 - PER_APU_CRED 04
			aAdd (aRegT065[nPos], "01")						   		//05 - ORIG_CRED 05
			aAdd (aRegT065[nPos], cCnpj)						   	//06 - CNPJ_SUC 06
			aAdd (aRegT065[nPos], cCodCred)						   	//07 - COD_CRED 07
			aAdd (aRegT065[nPos], nValCred)					   		//08 - VL_CRED_APU 08
			aAdd (aRegT065[nPos], nCredExt)						   	//09 - VL_CRED_EXT_APU 09
			
			nTotCpo8 := nValCred + nCredExt
			aAdd (aRegT065[nPos], nTotCpo8)					   		//10 - VL_TOT_CRED_APU 10
			
			aAdd (aRegT065[nPos], nCrdMesAnt)					   		//11 - VL_CRED_DESC_PA_ANT 11
			aAdd (aRegT065[nPos], Iif(cCodCred$cMV_BCCR,nRessaAnt,""))		//12 - VL_CRED_PER_PA_ANT 12
			aAdd (aRegT065[nPos], Iif(cCodCred$cMV_BCCC,nCompAnt,""))		//13 - VL_CRED_DCOMP_PA_ANT 13
			
			nTotCpo12:= nTotCpo8 - nCrdMesAnt - nRessaAnt - nCompAnt
			aAdd (aRegT065[nPos], nTotCpo12)				   		//14 - SD_CRED_DISP_EFD 14
			
			If nTotContrb > 0 .AND. !lMesAtual
				
				If  nTotCpo12  <= nTotContrb // Total de credito do mes anterior for menor que a contribuição deste mes, utiliza o credito
					nTotCpo13  := nTotCpo12	 //Utiliza todo o credito
					nCredUti   += nTotCpo13
					nTotContrb -= nTotCpo13
				Else
					nTotCpo13  := nTotCpo12 - nTotContrb
					nTotCpo13  := nTotCpo12 - nTotCpo13
					nCredUti   += nTotCpo13
					nTotContrb := 0
				EndIf
				
			ElseIF lMesAtual
				nTotCpo13 := nCrdMesAtu
			EndIF
			
			aAdd (aRegT065[nPos], nTotCpo13)						 //15 - VL_CRED_DESC_EFD 15
			nTotCpo18 := nTotCpo12 - nTotCpo13
			
			If (nRessar+nComp) <= nTotCpo18
				nTotCpo18   -= ( nRessar + nComp)
				nCpo14		:= nRessar
				nCpo15		:= nComp
			Else
				nCpo14		:= 0
				nCpo15		:= 0
			EndIf
			
			aAdd (aRegT065[nPos], nCpo14)					   		//16 - VL_CRED_PER_EFD 16
			aAdd (aRegT065[nPos], nCpo15)					   		//17 - VL_CRED_DCOMP_EFD 17
			aAdd (aRegT065[nPos], 0)						   		//18 - VL_CRED_TRANS 18
			aAdd (aRegT065[nPos], 0)						   		//19 - VL_CRED_OUT 19
			aAdd (aRegT065[nPos], nTotCpo18)						//20 - SLD_CRED_FIM 20
			
		Else
			If !lMesAtual
				aRegT065[nPosT065][08]	+= nValCred
				aRegT065[nPosT065][09]	+= nCredExt
				
				nTotCpo8 := nValCred + nCredExt
				aRegT065[nPosT065][10]	+= nTotCpo8
				
				aRegT065[nPosT065][11]	+= nCrdMesAnt
				aRegT065[nPosT065][12]	+= Iif(cCodCred$cMV_BCCR,nRessaAnt,"")
				aRegT065[nPosT065][13]	+= Iif(cCodCred$cMV_BCCC,nCompAnt,"")
				
				nTotCpo12:= nTotCpo8 - nCrdMesAnt - nRessaAnt - nCompAnt
				aRegT065[nPosT065][14]	+= nTotCpo12
				
				If nTotContrb > 0 .AND. !lMesAtual
					
					If  nTotCpo12  <= nTotContrb
						nTotCpo13  := nTotCpo12
						nCredUti   += nTotCpo13
						nTotContrb -= nTotCpo13
					Else
						nTotCpo13  := nTotCpo12 - nTotContrb
						nTotCpo13  := nTotCpo12 - nTotCpo13
						nCredUti   += nTotCpo13
						nTotContrb := 0
					EndIf
					
				ElseIF lMesAtual
					nTotCpo13 := nCrdMesAtu
				EndIF
				
				aRegT065[nPosT065][15] += nTotCpo13
				nTotCpo18 := nTotCpo12 - nTotCpo13
				
				If ( nRessar + nComp) <= nTotCpo18
					nTotCpo18         -= ( nRessar + nComp )
					nCpo14		      := nRessar
					nCpo15		      := nComp
				Else
					nCpo14		      := 0
					nCpo15		      := 0
				EndIf
				
				aRegT065[nPosT065][16] += nCpo14
				aRegT065[nPosT065][17] += nCpo15
				aRegT065[nPosT065][18] += 0
				aRegT065[nPosT065][19] += 0
				aRegT065[nPosT065][20] += nTotCpo18
				
			EndIf
		EndIF
	EndIF
	
Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT072

Realiza a geracao do registro T072 do TAF

@Param cDirSystem    -> Caminho Destino para a geracao dos registros
aRegT072      -> Array com informacoes do Registro T072

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT072( aWizard, cDirSystem , aArqGer)
	
Local cReg    := "T072"
Local cTxtSys := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )

Local cDataDe := DToS( aWizard[1][3] )
Local cDataAte := DToS( aWizard[1][4] )

Local cUf      := ""
Local cCodMun      := ""

Local lF4_VLAGREG  := aFieldPos[ 42 ]

Local nlI := 0
Local nlY := 0

Local cAliasQry	:=	GetNextAlias()

Local aRegs     := {}
Local aPeriodo  := {}
Local cChave	:= ""
Local cMVEstado := aParSX6[ 01 ]
Local cCodExt	:= "9999999"
Local cQuery	:= ""

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

aPeriodo := FGerPerTAF( SToD( cDataDe ), SToD( cDataAte ) )
	
For nlY := 1 To Len( aPeriodo )
		
		cDataDe  :=  StrZero( Year( aPeriodo[nlY] ), 4 ) + StrZero( Month( aPeriodo[nlY] ), 2 ) + "01"
		cDataAte :=  StrZero( Year( aPeriodo[nlY] ), 4 ) + StrZero( Month( aPeriodo[nlY] ), 2 ) + Right( DToS( LastDay( aPeriodo[nlY] ) ), 2 )
		
		If lF4_VLAGREG
			BeginSql Alias cAliasQry
				
				SELECT
				FT_TIPOMOV, FT_TIPO, FT_PRODUTO,SUM(FT_VALCONT) FT_VALCONT,VLAGREG, EST, COD_MUN
				FROM (
				SELECT
				SFT.FT_TIPOMOV, SFT.FT_TIPO, SFT.FT_PRODUTO,SFT.FT_VALCONT,
			CASE
				WHEN SFT.FT_TIPOMOV ='S'
				THEN ( SELECT F4_VLAGREG FROM %Table:SF4% SF4_SD2 WHERE SF4_SD2.F4_FILIAL=%xFilial:SF4% AND SF4_SD2.F4_CODIGO=SD2.D2_TES AND SF4_SD2.%NotDel% )
				WHEN SFT.FT_TIPOMOV ='E'
				THEN ( SELECT F4_VLAGREG FROM %Table:SF4% SF4_SD1 WHERE SF4_SD1.F4_FILIAL=%xFilial:SF4% AND SF4_SD1.F4_CODIGO=SD1.D1_TES AND SF4_SD1.%NotDel% )
			END VLAGREG,
		CASE
			WHEN ( SFT.FT_TIPOMOV ='S' AND SFT.FT_TIPO NOT IN('D','B'))  OR (  SFT.FT_TIPOMOV ='E' AND SFT.FT_TIPO IN('D','B') )
			THEN ( SELECT A1_EST FROM %Table:SA1% SA1 WHERE SA1.A1_FILIAL =%xFilial:SA1% AND SA1.A1_COD = SFT.FT_CLIEFOR AND SA1.A1_LOJA = SFT.FT_LOJA AND SA1.%NotDel% )
			WHEN ( SFT.FT_TIPOMOV ='E' AND SFT.FT_TIPO NOT IN('D','B')) OR (SFT.FT_TIPOMOV ='S' AND SFT.FT_TIPO IN('D','B'))
			THEN ( SELECT A2_EST FROM %Table:SA2% SA2 WHERE SA2.A2_FILIAL =%xFilial:SA2% AND SA2.A2_COD = SFT.FT_CLIEFOR AND SA2.A2_LOJA = SFT.FT_LOJA AND SA2.%NotDel% )
		END EST,
	CASE
		WHEN ( SFT.FT_TIPOMOV ='S' AND SFT.FT_TIPO NOT IN('D','B'))  OR (  SFT.FT_TIPOMOV ='E' AND SFT.FT_TIPO IN('D','B') )
		THEN ( SELECT A1_COD_MUN FROM %Table:SA1% SA1 WHERE SA1.A1_FILIAL =%xFilial:SA1% AND SA1.A1_COD = SFT.FT_CLIEFOR AND SA1.A1_LOJA = SFT.FT_LOJA AND SA1.%NotDel% )
		WHEN ( SFT.FT_TIPOMOV ='E' AND SFT.FT_TIPO NOT IN('D','B')) OR (SFT.FT_TIPOMOV ='S' AND SFT.FT_TIPO IN('D','B'))
		THEN ( SELECT A2_COD_MUN FROM %Table:SA2% SA2 WHERE SA2.A2_FILIAL =%xFilial:SA2% AND SA2.A2_COD = SFT.FT_CLIEFOR AND SA2.A2_LOJA = SFT.FT_LOJA AND SA2.%NotDel% )
	END COD_MUN
	FROM
	%Table:SFT% SFT
	LEFT JOIN %Table:SD1% SD1 ON( SD1.D1_FILIAL =%xFilial:SD1% AND SD1.D1_DOC = SFT.FT_NFISCAL AND SD1.D1_SERIE = SFT.FT_SERIE AND SD1.D1_FORNECE = SFT.FT_CLIEFOR AND SD1.D1_LOJA = SFT.FT_LOJA AND SD1.D1_ITEM = SFT.FT_ITEM AND SD1.%NotDel% )
	LEFT JOIN %Table:SD2% SD2 ON( SD2.D2_FILIAL =%xFilial:SD2% AND SD2.D2_DOC = SFT.FT_NFISCAL AND SD2.D2_SERIE = SFT.FT_SERIE AND SD2.D2_CLIENTE = SFT.FT_CLIEFOR AND SD2.D2_LOJA = SFT.FT_LOJA AND SD2.D2_ITEM = SFT.FT_ITEM AND SD2.%NotDel% )
	
	WHERE
	SFT.FT_FILIAL=%xFilial:SFT% AND
	SFT.FT_ENTRADA>=%Exp:cDataDe% AND
	SFT.FT_ENTRADA<=%Exp:cDataAte% AND
	((SFT.FT_TIPOMOV='E' AND SFT.FT_FORMUL='S') OR SFT.FT_TIPOMOV='S') AND
	SFT.FT_DTCANC=' ' AND
	SFT.%NotDel%
	) A
	WHERE
	EST = %Exp:cMVEstado% AND
	COD_MUN <> %Exp:cCodExt% AND
	(VLAGREG IS NOT NULL AND VLAGREG <> ' ')
	GROUP BY
	FT_TIPOMOV, FT_TIPO, FT_PRODUTO,VLAGREG, EST, COD_MUN
	ORDER BY
	FT_PRODUTO, EST, COD_MUN
	
	EndSql

		aRegT072 := {}
		aRegs    := {}
		
		(cAliasQry)->(DbGoTop())
		While (cAliasQry)->( !Eof() )
			
			cChave  := Alltrim((cAliasQry)->FT_PRODUTO) + Alltrim((cAliasQry)->EST) + Alltrim((cAliasQry)->COD_MUN)
			
			aRegs	:= {}
			
			aAdd(aRegs, { 	"T072",;
			cDataDe,;
			AllTrim((cAliasQry)->FT_PRODUTO),;
			Alltrim((cAliasQry)->EST ),;
			Alltrim((cAliasQry)->COD_MUN ),;
			0} )
			
			
			
			While (cAliasQry)->( !Eof() ) .And. cChave == Alltrim((cAliasQry)->FT_PRODUTO) + Alltrim((cAliasQry)->EST) + Alltrim((cAliasQry)->COD_MUN)
				
				
				If (nPos := aScan (aRegs, {|aX| aX[3]+aX[4]+aX[5]== Alltrim((cAliasQry)->FT_PRODUTO)+Alltrim((cAliasQry)->EST)+Alltrim((cAliasQry)->COD_MUN)}))> 0
					
					If (cAliasQry)->VLAGREG=="D"
						aRegs[nPos][6] -= (cAliasQry)->FT_VALCONT
					Else
						aRegs[nPos][6] += (cAliasQry)->FT_VALCONT
					EndIf
					
					
				Endif
				
				(cAliasQry)->( DbSkip() )
				
				
			Enddo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realizo a geracao do Registro T072   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FConcTxt( aRegs, nHdlTxt )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
			
		EndDo
		
	(cAliasQry)->( DbCloseArea() )

	EndIf
	
Next

If cTpSaida == "1"
	FClose( nHdlTxt )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT073

Realiza a geracao do registro RegT073 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System
@Return ( Nil )

@author Fabio Vessoni
@since  03/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT073( aWizard, cDirSystem , aArqGer )
	
	Local cReg         := "T073"
	Local cTxtSys      := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local nlI          := 0
	
	Local dDataDe      := aWizard[1][3]
	Local dDataAte     := aWizard[1][4]
	
	Local aPeriodo     := {}
	Local aRegT073     := {}
	Local aRegAux      := {}
	Local lExtrat	   := .T.
	Local nX 		   := 0
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	aPeriodo := FGerPerTAF( dDataDe, dDataAte )
	
	For nlI:=1 To Len( aPeriodo )
		
		dDataDe  := FirstDay( aPeriodo[nlI] )
		
		SPDFGr1600(@aRegT073,,dDataDe,dDataAte,,,lExtrat)
		
		For nX := 1 to Len(aRegT073)
			
			aAdd(aRegAux, {})
			nPos	:=	Len ( aRegAux )
			aAdd (aRegAux[nPos], cReg )
			aAdd (aRegAux[nPos], DToS( dDataDe) )
			aAdd (aRegAux[nPos], aRegT073[nX,2] )
			aAdd (aRegAux[nPos], aRegT073[nX,4] )
			aAdd (aRegAux[nPos], aRegT073[nX,5] )
			
			FConcTxt( aRegAux, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
			
		Next nX
		
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078

Realiza a geracao do registro T078 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078( aWizard, cDirSystem, aArqGer )
	
	Local cReg     := "T078"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cCodEcf  := ""
	
	Local cDataDe  := DToS( aWizard[1][3] )
	Local cDataAte := DToS( aWizard[1][4] )
	
	Local nRecSFI  := 0
	
	Local aRegs      := {}
	Local aRegT078AG := {}
	Local aRegT078AH := {}
	Local aRegT078AI := {}
	Local aRegT001AJ := {}
	
	Local cAliasQry := GetNextAlias()
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	BeginSql alias cAliasQry
		SELECT
		LG_CODIGO
		,SFI.R_E_C_N_O_ SFIRECNO
		,FI_DTMOVTO
		,FI_CRO
		,FI_NUMREDZ
		,FI_NUMFIM
		,FI_GTFINAL
		,FI_VALCON
		,FI_ISS
		,FI_DESC
		,FI_CANCEL
		,FI_PDV
		FROM
		%Table:SLG% SLG, %Table:SFI% SFI
		WHERE
		SFI.FI_FILIAL = %xfilial:SFI% AND
		SFI.FI_PDV = LG_PDV AND
		SFI.FI_SERPDV = LG_SERPDV AND
		SFI.%notDel% AND
		SFI.FI_DTMOVTO >= %Exp:cDataDe% AND
		SFI.FI_DTMOVTO <= %Exp:cDataAte% AND
		SLG.LG_FILIAL = %xfilial:SLG% AND
		SLG.%notDel%
		ORDER BY SLG.LG_CODIGO, SFI.FI_DTMOVTO, SFI.FI_PDV, SFI.FI_NUMREDZ
	EndSql
	
	DbSelectArea( cAliasQry )
	While (cAliasQry)->( !Eof() )
		
		cCodEcf := (cAliasQry)->LG_CODIGO
		
		aRegs := {}
		(cAliasQry)->( Aadd( aRegs, {  cReg,;
			LG_CODIGO } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		aRegT078AG := {}
		
		While (cAliasQry)->( !Eof() ) .And. cCodEcf == (cAliasQry)->LG_CODIGO
			
			RegT078AA( nHdlTxt, cAliasQry )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Devo posicionar na tabela fisica para utilizar a funcao TotalizSFT|
			//³padrao no fonte SPEDXFUN											 |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRecSFI := (cAliasQry)->SFIRECNO
			If SpedSeek( "SFI", , , nRecSFI )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego todos os codigos e valores que foram contabilizados no SFI³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aTotaliz := TotalizSFI( nRecSFI, .T. )
				
				RegT078AB( nHdlTxt, aTotaliz, cAliasQry, @aRegT001AJ, cDirSystem, aArqGer )
				
			EndIf
			
			RegT078AD( nHdlTxt, cAliasQry, @aRegT078AG, @aRegT078AH, @aRegT078AI )
			
			RegT078AH( nHdlTxt, @aRegT078AH )
			
			RegT078AI( nHdlTxt, @aRegT078AI )
			
			RegT078AJ( nHdlTxt, cAliasQry )
			
			(cAliasQry)->( DbSkip() )
		EndDo
		
		RegT078AG( nHdlTxt, aRegT078AG )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
	EndDo
	(cAliasQry)->( DbCloseArea() )
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AA

Realiza a geracao do registro T078AA do TAF

@Param nHdlTxt    -> Handle para gravacao do Registro
cAliasQry  -> Alias de Execucao da Query

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AA( nHdlTxt, cAliasQry )
	
	Local cReg := "T078AA"
	
	Local aRegs := {}
	
	aRegs := {}
	(cAliasQry)->( Aadd( aRegs, {  cReg,;
		FI_DTMOVTO,;
		Val2Str( FI_CRO, 3 ),;
		Val2Str( FI_NUMREDZ, 6 ),;
		Val2Str( FI_NUMFIM, 6 ),;
		Val2Str( FI_GTFINAL, 16, 2 ),;
		Val2Str( FI_VALCON + FI_ISS + FI_DESC + FI_CANCEL, 16, 2 ),;
		Val2Str( 0, 16, 2 ),;
		Val2Str( 0, 16, 2 ),;
		Val2Str( 0, 16, 2 ),;
		Val2Str( 0, 16, 2 ) } ) )
	
	FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AB

Realiza a geracao do registro T078AB do TAF

@Param nHdlTxt    -> handle para gravacao do Registro
aTotaliz   -> Array com dados da Contabilizacao SFI
cAliasQry  -> Alias da Query do registro PAI

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AB( nHdlTxt, aTotaliz, cAliasQry, aRegT001AJ , cDirSystem, aArqGer )
	
	Local cReg 	:= "T078AB"
	Local nlI 	:= 1
	Local nPos 	:= 0
	
	Local cTxtSys     := cDirSystem + "\" + "T001AJ" + ".TXT"
	Local nHdlT001AJ  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local AregAux	  := {}
	Local aDadosBak   := {}

	Local aRegs := {}
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	For nlI:=1 To Len( aTotaliz )
		
		aRegs := {}
		Aadd( aRegs, {  cReg,;
			aTotaliz[nlI][1],;
			Val2Str( aTotaliz[nlI][2], 16, 2 ),;
			Val2Str( aTotaliz[nlI][3], 2 ),;
			"" } )
		
		FConcTxt( aRegs, nHdlTxt )
		
		RegT078AC( nHdlTxt, cAliasQry, aTotaliz[nlI][1] )
		
		If (nPos := aScan(AregAux ,{|aX| aX[2] == aTotaliz[nlI][2]}))==0
			
			aAdd(AregAux, {})
			nPos	:=	Len(AregAux)
			aAdd(AregAux[nPos], "T0001AJ")
			aAdd(AregAux[nPos], aTotaliz[nlI][2])
			aAdd(AregAux[nPos], "")
			aAdd(AregAux[nPos], "")
			aAdd(AregAux[nPos], "")
			
            aDadosBak := aClone(aDadosST1)

			aDadosST1 := {}

			FConcTxt( AregT001AJ, nHdlT001AJ )

			aDadosST1 := aClone(aDadosBak)
			
			AregT001AJ := {}
			aAdd(AregT001AJ, {})
			nPos	:=	Len(AregT001AJ)
			aAdd(AregT001AJ[nPos], "T0001AJ")
			aAdd(AregT001AJ[nPos], aTotaliz[nlI][2])
			aAdd(AregT001AJ[nPos], "")
			aAdd(AregT001AJ[nPos], "")
			aAdd(AregT001AJ[nPos], "")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf

		EndIf
		
	Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AC

Realiza a geracao do registro T078AC do TAF

@Param nHdlTxt    -> handle para gravacao do Registro
cAliasQry  -> Alias ds Query do Registro PAI
cSitTrib   -> Relacao com o PAI


@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AC( nHdlTxt, cAliasQry, cSitTrib )
	
	Local cReg := "T078AC"
	
	Local aRegs		:= {}
	Local aProdB1	:=  {}
	
	Local cDataMov := (cAliasQry)->FI_DTMOVTO
	Local cPdv     := (cAliasQry)->FI_PDV
	
	Local cTemp	:= GetNextAlias()
	
	BeginSql alias cTemp
		SELECT SFT.FT_PRODUTO ,
		SUM(FT_VALCONT) FT_VALCONT , SUM(FT_VALPIS) FT_VALPIS ,
		SUM(FT_VALCOF) FT_VALCOF ,SUM(FT_QUANT) FT_QUANT, SD2.D2_SITTRIB
		
		FROM %table:SFT% SFT  , %table:SD2% SD2
		WHERE   SFT.FT_FILIAL   = %xfilial:SFT%  		AND
		SFT.FT_TIPOMOV  = 'S'   				AND
		SFT.FT_ENTRADA  = %exp:cDataMov% AND
		SFT.FT_PDV      = %exp:cPdv%			AND
		SFT.FT_ESPECIE	= 'CF'					AND
		SFT.FT_DTCANC	= ' '					AND
		SFT.%notDel%       						AND
		SFT.FT_FILIAL   = SD2.D2_FILIAL  		AND
		SFT.FT_PDV      = SD2.D2_PDV     		AND
		SFT.FT_NFISCAL	= SD2.D2_DOC        	AND
		SFT.FT_SERIE	= SD2.D2_SERIE			AND
		SFT.FT_ITEM 	= SD2.D2_ITEM			AND
		SD2.D2_SITTRIB  = %exp:cSitTrib%       AND
		SD2.%notDel%
		
		GROUP BY FT_PRODUTO,FT_FILIAL,FT_TIPOMOV,SD2.D2_SITTRIB
		ORDER BY FT_FILIAL
	EndSql
	
	While (cTemp)->( !Eof() )
		
		aRegs := {}
		(cTemp)->( Aadd( aRegs, {  cReg,;
			FT_PRODUTO,;
			Val2Str( FT_QUANT, 16, 3),;
			RetUMProd( @aProdB1, (cTemp)->FT_PRODUTO)[1],;
			Val2Str( FT_VALCONT, 16, 2 ),;
			Val2Str( FT_VALPIS, 16, 2 ),;
			Val2Str( FT_VALCOF, 16, 2 ) } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		(cTemp)->( DbSkip() )
	EndDo
	(cTemp)->(DbCloseArea())
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AD

Realiza a geracao do registro T078AD do TAF

@Param nHdlTxt    -> handle para gravacao do Registro
cAliasQry  -> Alias ds Query do Registro PAI
aRegT078AG -> Array com informacoes do registro T078AG
aRegT078AH -> Array com informacoes do registro T078AH

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AD( nHdlTxt, cAliasQry, aRegT078AG, aRegT078AH, aRegT078AI )
	
	Local cReg := "T078AD"
	
	Local cDataMov := (cAliasQry)->FI_DTMOVTO
	Local cPdv     := (cAliasQry)->FI_PDV
	
	Local cCpfCNPJ  := ""
	Local cSituaDoc := ""
	Local cChave    := ""
	Local cCmp      := "%%"
	
	Local lAchouCDG	:= .F.
	
	Local nPisPauta := 0
	Local nQtdBPis  := 0
	Local nAlqPis	:= 0
	Local nBasePis	:= 0
	Local nValPis	:= 0
	Local nPos      := 0
	
	Local aInfPart   := {}
	Local aClasFis   := {}
	Local aRegT078AE := {}
	Local aRegT078AF := {}
	Local aRegs      := {}
	Local aBaseAlqUn := {}
	
	Local lCmpNRecFT := .F.
	Local lCmpNRecB1 := .F.
	Local lCmpNRecF4 := .F.
	Local lCmpPisUni := aFieldPos[ 43 ]
	Local lCmpCofUni := aFieldPos[ 44 ]
	Local lCmpMarj   := aFieldPos[ 45 ] .And. aFieldPos[ 46 ]
	
	Local cSFTTemp	:= GetNextAlias()
	
	If aFieldPos[ 47 ] .And. aFieldPos[ 48 ]  .And.;
			aFieldPos[ 49 ] .And. aFieldPos[ 50 ]
		lCmpNRecFT := .T.
	EndIF
	
	IF aFieldPos[ 51 ]  .And. aFieldPos[ 52 ]  .And.;
			aFieldPos[ 53 ]  .And. aFieldPos[ 54 ]
		lCmpNRecB1 := .T.
	EndIF
	
	IF aFieldPos[ 55 ] .And. aFieldPos[ 56 ] .And.;
			aFieldPos[ 57 ] .And. aFieldPos[ 58 ]
		lCmpNRecF4 := .T.
	EndIF
	
	If lCmpMarj
		cCmp := "%FT_MALQCOF, FT_MVALCOF,%"
	EndIf
	
	BeginSql alias cSFTTemp
		SELECT 	SFT.FT_FILIAL, SFT.FT_NFISCAL 	, SFT.FT_ENTRADA , SFT.FT_VALCONT, SFT.FT_VALPIS  , SFT.FT_VALCOF,
		SFT.FT_VALCONT 	, SFT.FT_QUANT 	 , SFT.FT_ITEM	 , SFT.FT_PRODUTO , SFT.FT_PRCUNIT 	,
		SFT.FT_CFOP 	, SFT.FT_ALIQICM , SFT.FT_LOJA	 , SFT.FT_CLIEFOR , SFT.FT_TIPO		,
		SFT.FT_CLASFIS  , SFT.FT_CTIPI 	 , SFT.FT_TIPOMOV, SFT.FT_DTCANC  , SFT.FT_BASEICM  ,
		SFT.FT_VALICM 	, SFT.FT_FORMUL	 , SFT.FT_ESPECIE, SFT.FT_SERIE	  , SD2.D2_SITTRIB	, SD2.D2_TES,
		SFT.FT_CONTA    , SFT.FT_DESCONT , SFT.FT_DESPESA, SFT.FT_CSTPIS , SFT.FT_ALIQPS3,
		SFT.FT_BASEPS3  , SFT.FT_VALPS3  , SFT.FT_ALIQPIS, SFT.FT_BASEPIS, SFT.FT_VALPIS,
		SFT.FT_TOTAL    , SFT.FT_PAUTPIS , SFT.FT_PAUTCOF, SFT.FT_CSTCOF,  SFT.FT_ALIQCF3,
		SFT.FT_BASECF3  , SFT.FT_VALCF3  , SFT.FT_ALIQCOF, SFT.FT_BASECOF, SFT.FT_VALCOF,
		SFT.FT_CODISS   , SFT.FT_ISENICM , SFT.FT_OUTRICM, SFT.FT_ICMSCOM, SFT.FT_ICMSRET,
		SFT.FT_ALIQIPI  , SFT.FT_BASEIRR , SFT.FT_BASEINS,	SB1.B1_VLR_PIS, SB1.B1_VLR_COF, SB1.B1_ORIGEM,
		SFT.FT_BASERET  , SFT.FT_OUTRRET , SFT.FT_ISENRET, SFT.FT_BASEIPI, SFT.FT_VALIPI,
		SFT.FT_ISENIPI  , SFT.FT_OUTRIPI , SFT.FT_VALIRR , SFT.FT_VALINS,
		%exp:cCmp%
		
		(SELECT SUM(LX_QTDE)
		FROM  %table:SLX% SLX
		WHERE 	SLX.LX_FILIAL 	= SFT.FT_FILIAL  AND
		SLX.LX_PDV 		= SFT.FT_PDV 	 AND
		SLX.LX_CUPOM 	= SFT.FT_NFISCAL AND
		SLX.LX_SERIE 	= SFT.FT_SERIE 	 AND
		SLX.LX_DTMOVTO	= SFT.FT_ENTRADA AND
		SLX.LX_PRODUTO  = SFT.FT_PRODUTO AND
		SLX.LX_ITEM		= SFT.FT_ITEM    AND
		SLX.%notDel% ) AS LX_QTDCANC,
		
		(SELECT SUM(LX_VALOR)
		FROM  %table:SLX% SLX
		WHERE 	SLX.LX_FILIAL 	= SFT.FT_FILIAL  AND
		SLX.LX_PDV 		= SFT.FT_PDV 	 AND
		SLX.LX_CUPOM 	= SFT.FT_NFISCAL AND
		SLX.LX_SERIE 	= SFT.FT_SERIE 	 AND
		SLX.LX_DTMOVTO	= SFT.FT_ENTRADA AND
		SLX.LX_PRODUTO  = SFT.FT_PRODUTO AND
		SLX.LX_ITEM		= SFT.FT_ITEM    AND
		SLX.%notDel% ) AS LX_VALOR
		
		FROM %table:SFT% SFT LEFT JOIN %table:SD2% SD2 ON
		SD2.D2_FILIAL = %xfilial:SD2%	AND
		SFT.FT_PDV      = SD2.D2_PDV	AND
		SFT.FT_NFISCAL	= SD2.D2_DOC	AND
		SFT.FT_SERIE    = SD2.D2_SERIE	AND
		SFT.FT_ITEM     = SD2.D2_ITEM	AND
		SD2.%notDel%
		
		LEFT JOIN %table:SB1% SB1 ON
		SB1.B1_FILIAL   = %xfilial:SB1%  AND
		SB1.B1_COD      = SFT.FT_PRODUTO AND
		SB1.%notDel%
		
		WHERE   SFT.FT_FILIAL   = %xfilial:SFT%			AND
		SFT.FT_TIPOMOV  = 'S'					AND
		SFT.FT_ENTRADA  = %exp:cDataMov%  AND
		SFT.FT_PDV      = %exp:cPdv%			AND
		SFT.FT_ESPECIE	= 'CF'					AND
		SFT.%notDel%
		ORDER BY
		SFT.FT_NFISCAL
	EndSql
	
	While (cSFTTemp)->( !Eof() )
		
		lPauta:=.F.
		
		nPisPauta := 0
		nQtdBPis  := 0
		
		If (cSFTTemp)->FT_VALPIS > 0
			If ( lCmpPisUni .And. (cSFTTemp)->FT_PAUTPIS > 0) .Or. (cSFTTemp)->B1_VLR_PIS > 0
				
				aBaseAlqUn := VlrPauta( lCmpNRecFT, lCmpNRecB1, "PIS", cSFTTemp, "SB1", lCmpNRecF4, lCmpPisUni )
				nPisPauta  := Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][1] , Iif( (cSFTTemp)->FT_PAUTPIS > 0,(cSFTTemp)->FT_PAUTPIS, (cSFTTemp)->B1_VLR_PIS) )
				nQtdBPis   := Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][2] , (cSFTTemp)->FT_QUANT )
				
				lPauta:=.T.
			EndIF
		EndIF
		
		nCofPauta  := 0
		nQtdBCof   := 0
		
		If (cSFTTemp)->FT_VALCOF > 0
			If ( lCmpCofUni .And. (cSFTTemp)->FT_PAUTCOF > 0) .Or. (cSFTTemp)->B1_VLR_COF > 0
				aBaseAlqUn := VlrPauta( lCmpNRecFT, lCmpNRecB1, "COF", cSFTTemp, "SB1", lCmpNRecF4, lCmpCofUni )
				nCofPauta  := Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][1] , Iif( (cSFTTemp)->FT_PAUTCOF > 0, (cSFTTemp)->FT_PAUTCOF, (cSFTTemp)->B1_VLR_COF ) )
				nQtdBCof   := Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][2] , (cSFTTemp)->FT_QUANT )
				lPauta:=.T.
			EndIf
		EndIf
		
		nAlqPis		:= 0
		nBasePis	:= 0
		nValPis		:= 0
		
		nAlqCof		:= 0
		nBaseCof  	:= 0
		nValCof		:= 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento de Substituição Tributaria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF (cSFTTemp)->FT_CSTPIS == "05"
			nAlqPis		:= (cSFTTemp)->FT_ALIQPS3
			nBasePis	:= (cSFTTemp)->FT_BASEPS3
			nValPis		:= (cSFTTemp)->FT_VALPS3
		Else
			nAlqPis		:= (cSFTTemp)->FT_ALIQPIS
			nBasePis	:= (cSFTTemp)->FT_BASEPIS
			nValPis		:= (cSFTTemp)->FT_VALPIS
		EndIF
		
		IF (cSFTTemp)->FT_CSTCOF == "05"
			nAlqCof		:= (cSFTTemp)->FT_ALIQCF3
			nBaseCof  	:= (cSFTTemp)->FT_BASECF3
			nValCof		:= (cSFTTemp)->FT_VALCF3
			
			If lCmpMarj
				MajAliqVal( @nAlqCof, @nValCof, cSFTTemp )
			EndIf
			
		Else
			nAlqCof		:= (cSFTTemp)->FT_ALIQCOF
			nBaseCof  	:= (cSFTTemp)->FT_BASECOF
			nValCof		:= (cSFTTemp)->FT_VALCOF
			
			If lCmpMarj
				MajAliqVal( @nAlqCof, @nValCof, cSFTTemp)
			EndIf
			
		EndIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aproveito a Query na SFT baseada no movimento para buscar as ³
		//³informacoes do registro T078AH                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lPauta
			nPos := aScan( aRegT078AH,{ |aX| aX[2] == (cSFTTemp)->FT_CSTPIS .And. aX[9] == (cSFTTemp)->FT_PRODUTO .And.;
				aX[7] == nPisPauta .And. aX[10] == (cSFTTemp)->FT_CONTA .And. aX[11] == (cSFTTemp)->FT_CFOP })
		Else
			nPos := aScan( aRegT078AH, {|aX| aX[2] == (cSFTTemp)->FT_CSTPIS .And. aX[9] == (cSFTTemp)->FT_PRODUTO .And.;
				aX[5] == nAlqPis .And. aX[10] == (cSFTTemp)->FT_CONTA .And. aX[11] == (cSFTTemp)->FT_CFOP })
		EndIf
		
		If nPos ==0
			(cSFTTemp)->( aAdd( aRegT078AH, {  "T078AH",;
				FT_CSTPIS,;
				FT_TOTAL,;
				Iif( lPauta, "", nBasePis ),;
				Iif( lPauta, "", nAlqPis  ),;
				Iif( lPauta, nQtdBPis, "" ),;
				Iif( lPauta, nPisPauta, "" ),;
				nValPis,;
				FT_PRODUTO,;
				FT_CONTA,;
				FT_CFOP } ) )
		Else
			aRegT078AH[nPos][3]+= ((cSFTTemp)->FT_TOTAL)
			If lPauta
				aRegT078AH[nPos][6]+= nQtdBPis
			Else
				aRegT078AH[nPos][4]+= nBasePis
			EndIF
			aRegT078AH[nPos][8]+= nValPis
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aproveito a Query na SFT baseada no movimento para buscar as ³
		//³informacoes do registro T078AI                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lPauta
			nPosC485 := aScan (aRegT078AI, {|aX| aX[2]==(cSFTTemp)->FT_CSTCOF .And. aX[09] == (cSFTTemp)->FT_PRODUTO .And.;
				aX[7] == nCofPauta .And. aX[10] == (cSFTTemp)->FT_CONTA .And. aX[11] == (cSFTTemp)->FT_CFOP })
		Else
			nPosC485 := aScan (aRegT078AI, {|aX| aX[2] == (cSFTTemp)->FT_CSTCOF .And. aX[09] == (cSFTTemp)->FT_PRODUTO .And.;
				aX[5] == nAlqCof .And. aX[10] == (cSFTTemp)->FT_CONTA .And. aX[11] == (cSFTTemp)->FT_CFOP  })
		EndIF
		
		If nPos ==0
			(cSFTTemp)->( aAdd( aRegT078AI, {	 "T078AI",;
				FT_CSTCOF,;
				FT_TOTAL,;
				Iif( lPauta,"", nBaseCof ),;
				Iif( lPauta,"",nAlqCof   ),;
				Iif( lPauta,nQtdBCof,""  ),;
				Iif( lPauta,nCofPauta,"" ),;
				nValCof,;
				FT_PRODUTO,;
				FT_CONTA,;
				FT_CFOP } ) )
		Else
			aRegT078AI[nPos][3]+= ((cSFTTemp)->FT_TOTAL)
			If lPauta
				aRegT078AI[nPos][6]+= nQtdBCof
			Else
				aRegT078AI[nPos][4]+= nBaseCof
			EndIF
			aRegT078AI[nPos][8]+= nValCof
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aproveito a Query na SFT baseada no movimento para buscar as ³
		//³informacoes do registro T078AG                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := xFilial( "CDG" ) + (cSFTTemp)->( FT_TIPOMOV + FT_NFISCAL + FT_SERIE + FT_CLIEFOR + FT_LOJA )
		If CDG->( MsSeek( cChave ) )
			While CDG->( !Eof() ) .And. cChave == xFilial( "CDG" ) + (cSFTTemp)->( FT_TIPOMOV + FT_NFISCAL + FT_SERIE + FT_CLIEFOR + FT_LOJA )
				If aScan ( aRegT078AG,{|aX| aX[2] == CDG->CDG_PROCES } ) == 0
					CDG->( aAdd( aRegT078AG, { "T078AG",;
						CDG->CDG_PROCES,;
						CDG_TPPROC  } ) )
				Endif
				CDG->( DbSkip() )
			EndDo
		EndIf
		
		aRegT078AE := {}
		aRegT078AF := {}
		cNF 	   := (cSFTTemp)->FT_NFISCAL
		
		cCpfCNPJ := ""
		
		If SA1->( MsSeek( xFilial( "SA1" ) + (cSFTTemp)->FT_CLIEFOR + (cSFTTemp)->FT_LOJA ) )
			
			aInfPart := TafPartic( "SA1" )
			cCpfCNPJ := IIf( Empty( aInfPart[4] ), aInfPart[6], aInfPart[4] )
			
			If LJAnalisaLEG(58)[1] 	// Para a Nota Fiscal Gaucha pega os dados do cupom
				DbSelectArea("SL1")
				DbSetOrder(2)
				If MsSeek( xFilial( "SL1" ) + (cSFTTemp)->FT_SERIE + (cSFTTemp)->FT_NFISCAL )
					cCpfCNPJ := AllTrim( SL1->L1_CGCCLI )
				EndIf
			EndIf
		EndIf
		
		cSituaDoc := SPEDSitDoc( , cSFTTemp, , , , , , , , , .T. )
		
		aRegs := {}
		(cSFTTemp)->( Aadd( aRegs, {  cReg,;
			"2D",;
			cSituaDoc,;
			FT_NFISCAL,;
			FT_ENTRADA,;
			0,;
			cCpfCNPJ,;
			aInfPart[7],;
			"" } ) )
		
		While (cSFTTemp)->( !Eof() ) .And. cNF == (cSFTTemp)->FT_NFISCAL
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Valor Total do Doc³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRegs[1][6] += (cSFTTemp)->FT_VALCONT
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busco o CST de Icm do Item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aClasFis := SPDRetCCST ( cSFTTemp, .F., .F., .F. )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazeno os valores de Itens da NF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RegT078AE( @aRegT078AE, @aRegT078AF, cSFTTemp, aClasFis )
			
			(cSFTTemp)->( DbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Converto de Numerico para Str para Gravacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegs[1][6] := Val2Str( aRegs[1][6], 16, 2 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a geracao do Registro T078AD³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a geracao do Registro T078AE / T078AF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegT078AF( nHdlTxt, aRegT078AE, aRegT078AF )
		
	EndDo
	(cSFTTemp)->( DbCloseArea() )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AE

Realiza a geracao do registro T078AE do TAF

@Param aRegT078AE  -> Array com os registros T078AE
cSFTTemp    -> Alias ds Query do Registro PAI
aClasFis    -> CST de ICMS do Item

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AE( aRegT078AE, aRegT078AF, cSFTTemp, aClasFis )
	
	Local cReg     := "T078AE"
	Local cRegItem := "T078AF"
	Local cEspecie := ""
	Local lMovECF  := .T.
	
	Local aPartDoc   := {}
	Local aProdB1    := {}
	
	Local cProdUN := RetUMProd( @aProdB1, (cSFTTemp)->FT_PRODUTO )[1]
	
	Local cOrIcm := ""
	
	If Len( aClasFis ) > 0
		cOrIcm := Left( aClasFis[1], 1 )
	EndIf
	
	(cSFTTemp)->( Aadd( aRegT078AE, { {  cReg,;
		FT_PRODUTO,;
		Val2Str( FT_QUANT, 16, 3 ) ,;
		Val2Str( LX_QTDCANC, 16, 3 ),;
		cProdUN,;
		Val2Str( FT_VALCONT, 16, 2 ),;
		FT_CFOP,;
		FT_CONTA,;
		cOrIcm,;
		Val2Str( FT_DESCONT, 16, 2 ),;
		Val2Str( LX_VALOR, 16, 2 ),;
		Val2Str( FT_DESPESA, 16, 2 ) } } ) )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Buscando Dados do Cliente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA1->( MsSeek( xFilial( "SA1" ) + (cSFTTemp)->FT_CLIEFOR ) )
		aPartDoc := TafPartic( "SA1", "SA1" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Buscando o Modelo da NF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cEspecie :=	AModNot( (cSFTTemp)->FT_ESPECIE )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca Tributos do Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FBusTribNf( , cSFTTemp, cEspecie, aPartDoc, @aRegT078AF, cRegItem, aRegT078AE, lMovECF, aFieldPos )
	EndIF
	
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AF

Realiza a geracao do registro T078AF do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
aRegT078AF -> Array com as informacoes do Registro T078AF

@Return ( Nil )

@author Rodrigo Aguilar
@since  05/06/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AF( nHdlTxt, aRegT078AE, aRegT078AF )
	
	Local nlZ  := 1
	Local nlK  := 1
	Local nPos := 0
	
	For nlZ := 1 To Len( aRegT078AE )
		
		FConcTxt( aRegT078AE[nlZ], nHdlTxt )
		
		If ( nPos := aScan( aRegT078AF, { |x| x[1] == nlZ } ) ) > 0
			For nlZ := nPos To Len( aRegT078AF )
				If aRegT078AF[nlZ][1] == nlZ
					FConcTxt( aRegT078AF[nlZ][2], nHdlTxt )
				EndIf
			Next
		EndIf
	Next
	
Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AG

Realiza a geracao do registro T078AG do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
aRegT078AG -> Array com as informacoes do Registro T078AG

@Return ( Nil )

@author Rodrigo Aguilar
@since  24/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AG( nHdlTxt, aRegT078AG )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a geracao do Registro T078AG³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FConcTxt( aRegT078AG, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AH

Realiza a geracao do registro T078AH do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
aRegT078AH -> Array com as informacoes do Registro T078AH

@Return ( Nil )

@author Rodrigo Aguilar
@since  24/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AH( nHdlTxt, aRegT078AH )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a geracao do Registro T078AH ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FConcTxt( aRegT078AH, nHdlTxt )
	
	aRegT078AH := {}
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AI

Realiza a geracao do registro T078AI do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
aRegT078AI -> Array com as informacoes do Registro T078AI

@Return ( Nil )

@author Rodrigo Aguilar
@since  24/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AI( nHdlTxt, aRegT078AI )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a geracao do Registro T078AI ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FConcTxt( aRegT078AI, nHdlTxt )
	
	aRegT078AI := {}
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT078AJ

Realiza a geracao do registro T078AJ do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
cAliasQry  -> Alias Principal de geracao do registro T078

@Return ( Nil )

@author Rodrigo Aguilar
@since  24/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT078AJ( nHdlTxt, cAliasQry )
	
	Local cReg := "T078AJ"
	
	Local cDataMov := (cAliasQry)->FI_DTMOVTO
	Local cPdv     := (cAliasQry)->FI_PDV
	
	Local cSitTrib := ""
	
	Local nAliqSft := 0
	Local nBCIcms	 :=	0
	Local nValIcm	 := 0
	
	Local aRegs    := {}
	Local cClasFis := {}
	
	Local cTemp := GetNextAlias()
	
	BeginSql alias cTemp
		SELECT 	SUM(FT_VALICM) FT_VALICM,SUM(FT_VALCONT) FT_VALCONT,SUM(FT_VALPIS) FT_VALPIS,SUM(FT_VALCOF) FT_VALCOF,SUM(FT_QUANT) FT_QUANT,
		SUM(FT_BASEICM) FT_BASEICM,FT_FILIAL,FT_CLASFIS,FT_CFOP,FT_ALIQICM,D2_SITTRIB, FT_CTIPI,FT_CSTPIS,FT_CSTCOF, FT_TIPO
		FROM
		%table:SFT% SFT  , %table:SD2% SD2
		WHERE
		SFT.FT_FILIAL   = %xfilial:SFT%  		AND
		SFT.FT_TIPOMOV  = 'S'   				AND
		SFT.FT_ENTRADA  = %exp:cDataMov%  AND
		SFT.FT_PDV      = %exp:cPdv%			AND
		SFT.FT_ESPECIE	= 'CF'					AND
		SFT.FT_DTCANC	= ' '					AND
		SFT.%notDel%       						AND
		SFT.FT_FILIAL   = SD2.D2_FILIAL   		AND
		SFT.FT_PDV      = SD2.D2_PDV     		AND
		SFT.FT_NFISCAL	= SD2.D2_DOC        	AND
		SFT.FT_SERIE	= SD2.D2_SERIE			AND
		SFT.FT_ITEM 	= SD2.D2_ITEM			AND
		SD2.%notDel%
		GROUP BY
		FT_FILIAL,FT_CLASFIS,FT_CFOP,FT_ALIQICM,D2_SITTRIB,FT_CTIPI,FT_CSTPIS,FT_CSTCOF,FT_TIPO
		ORDER BY
		FT_FILIAL,FT_CFOP,FT_CLASFIS,FT_ALIQICM
	EndSql
	
	While (cTemp)->( !Eof() )
		
		cSitTrib := (cTemp)->D2_SITTRIB
		
		If ( "T" $ cSitTrib)
			
			If Len( cSitTrib ) > 4
				nAliqSft := Val( SubStr( cSitTrib, 2, 2 ) + "." + SubStr( cSitTrib, 4, Len( cSitTrib ) ) )
			Else
				nAliqSft := Val( SubStr( cSitTrib, 2, Len( cSitTrib ) ) )
			EndIf
			
			nBCIcms	 := (cTemp)->FT_VALCONT
			nValIcm	 := (cTemp)->FT_VALICM
			
		ElseIf ("S" $ cSitTrib)
			nAliqSft := 0
			nBCIcms	 :=	0
			nValIcm	 := 0
		Else
			nAliqSft := (cTemp)->FT_ALIQICM
			nBCIcms	 :=	(cTemp)->FT_BASEICM
			nValIcm	 := (cTemp)->FT_VALICM
		EndIf
		
		aClasFis := SPDRetCCST( cTemp, .F., .F., .F. )
		
		nPos := Ascan( aRegs, {|x| x[2] == aClasFis[1] .And.  x[3] == (cTemp)->FT_CFOP .And. x[4] == nAliqSft } )
		If nPos ==  0
			
			(cTemp)->( aAdd( aRegs, { "T078AJ",;
				Right( aClasFis[1], 2 ),;
				FT_CFOP,;
				nAliqSft,;
				FT_VALCONT,;
				nBCIcms,;
				nValIcm,;
				"" } ) )
		Else
			aRegs[nPos][5] += (cTemp)->FT_VALCONT
			aRegs[nPos][6] += nBCIcms
			aRegs[nPos][7] += nValIcm
		EndIf
		
		(cTemp)->( DbSkip() )
		
	EndDo
	(cTemp)->( DbCloseArea() )
	
	FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT079

Realiza a geracao do registro T079 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  02/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT079( aWizard, cDirSystem , aArqGer, aLisFil )
	
	Local cReg     := "T079"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cAlias   := ""
	Local cCst     := ""
	Local cOrigem  := ""
	Local cVersao  := "007"
	
	Local nlI  := 0
	Local nlY  := 0
	Local nPos := 0 
	Local nAdd := 0 
	
	Local cFilDe  := ""
	Local cFilAte := ""
	
	//----------------------------------------------------------------------------------------------------
	//Executo somente para a filial que esta sendo processada dentro do laço, cada filial terá seus dados
	//de movimentação CIAP individualizado
	//----------------------------------------------------------------------------------------------------
	Local bWhileSM0	:= {|| !SM0->(Eof ()) .and. ( ( !"1" $ aWizard[1][5] .and. cEmpAnt == SM0->M0_CODIGO .And. cFilAnt == cFilAte ) .Or. ( "1" $ aWizard[1][5] .and. len( aLisFil ) > 0 .And. cEmpAnt == SM0->M0_CODIGO ) ) }
	
	Local aRegT079   := {}
	Local aRegT079AA := {}
	Local aRegT079AB := {}
	Local aArq       := {}
	Local aRegs      := {}
	
	//-----------------------------------------------------------------------------------------------
	//se o usuário selecionou as filiais de processamento eu preciso setar de "" a "zz" as filiais de
	//processamento, visto que o controle de qual filial será processada ficara a cargo do aLisFil 
	//-----------------------------------------------------------------------------------------------
	if !empty( aLisFil )
		cFilDe	:=	PadR("",FWGETTAMFILIAL)
		cFilAte	:=	Repl("Z",FWGETTAMFILIAL)
	
	//-------------------------------------------------------------------------------
	//Caso contrário considero apenas a filial corrente para processamento do Bloco G                
	//-------------------------------------------------------------------------------
	else
		cFilDe  := cFilAnt  
		cFilAte := cFilAnt  
	endif
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do TRB para ser alimentado durante o processamento da rotina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SPDGerTrb( 1, @aArq, @cAlias )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Emissao do Bloco H do Sped Fiscal, alimentando os arrays³
	//³necessarios para a geracao no TAF                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SPDBlocoH( cAlias, bWhileSM0, aWizard, cFilDe, {}, {}, {}, {}, {} , , , .F., cFilAte, .T., @aRegT079, @aRegT079AA, @aRegT079AB, cVersao )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordeno o Array por ordem crescente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aRegT079AB ) > 0
		aSort(aRegT079AB, , , {|aX, aY| aX < aY } )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Emissao do Registro T079³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aRegT079[ 1 , 2 ] ) .And. aRegT079[ 1 , 3 ] > 0
		FConcTxt( aRegT079 , nHdlTxt )
	EndIf
	
	For nlI:=1 To Len( aRegT079AA )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Emissao do Registro T079AA³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegs := { { } }
		
		for nAdd := 2 to len( aRegT079AA[ nlI ] )
			Aadd( aRegs[ 1 ], aRegT079AA[ nlI , nAdd ] )
		next nAdd

		FConcTxt( aRegs, nHdlTxt )
		
		If ( nPos := aScan( aRegT079AB, { |x| x[1] == nlI } ) ) > 0
			For nlY := nPos To Len( aRegT079AB )
				
				If aRegT079AB[nlY][1] <> nlI
					Exit
				EndIf
				
				If Len( aRegT079AB[nlI][3] ) >= 3
					cCst    := Right( aRegT079AB[nlI][3], 2 )
					cOrigem := Left( aRegT079AB[nlI][3], 1 )
				Else
					cCst    := ""
					cOrigem := ""
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Emissao do Registro T079AB³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRegs := {}
				Aadd( aRegs, { aRegT079AB[nlI][2],;
					cCst,;
					cOrigem,;
					aRegT079AB[nlI][4],;
					aRegT079AB[nlI][5] } )
				
				FConcTxt( aRegs, nHdlTxt )
			Next
		EndIf
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2" .And. len( aDadosST1 ) > 0 .and. !Empty(aRegT079[1][2]) 
		FConcST1()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecho Arquivo de Trabalho criado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SPDGerTrb( 2, @aArq, @cAlias )
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT082

Realiza a geracao do registro T082 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT082( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout )
	
	Local cReg     := "T082"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cAliasP := ""
	
	Local aRegT082 := {}
	Local aRegP200 := {}
	Local aRegT004 := {}
	
	Local nTotF := 0
	
	Local dDataDe    := aWizard[1][3]
	Local dDataAte   := aWizard[1][4]
	
	Local lBlocoPRH	 :=	aParSX6[ 17 ]
	Local cSPCBPSE   :=	aParSX6[ 18 ]
	
	Local cPCodServ  := aWizard[3][1] // Código da receita vinculada à prestação de serviços P200
	Local cPCodDem   := aWizard[3][2] // Código da receita vinculada às demais operações P200
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	If FindFunction( "fS033Sped" ) .And. FindFunction( "RhInssPat" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizando a busca no valor da receita bruta total para geracao do ³
		//³registro T004 do Layout TAF                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TafBrut( dDataDe, dDataAte, @nTotF )
		
		If lBlocoPRH
			cAliasP := fS033Sped( Alltrim( StrZero( Month( dDataDe ), 2 ) ) + Alltrim( Str( Year( dDataDe ) ) ) )
		Else
			cAliasP := RhInssPat( Alltrim( StrZero( Month( dDataDe ), 2 ) ) + Alltrim( Str( Year( dDataDe ) ) ) )
		EndIf
		
		DbSelectArea(cAliasP)
		(cAliasP)->(DbSetOrder(1))
		
		If (cAliasP)->( !Eof() )
			RegP100(@aRegT082, @aRegP200, @aRegT004, lBlocoPRH, cAliasP,,, cSPCBPSE, cPCodServ, cPCodDem, nTotF, 0, 0, .T., cReg, dDataDe, dDataAte )
		EndIf
		(cAliasP)->( DbCloseArea() )
		FConcTxt( aRegT082, nHdlTxt )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" .And. Len(aRegT082) > 0
			FConcST1()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a geracao do Registro T083³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T083"}) > 0
			RegT083( cDirSystem, aRegP200, dDataDe, aArqGer )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a geracao do Registro T004³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T004"}) > 0
			RegT004( cDirSystem, aRegT004, aArqGer )
		EndIf
	EndIf
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT083

Realiza a geracao do registro T083 do TAF

@Param nHdlTxt    -> Handle de Gravacao do Arquivo
aRegP200   -> Array com informacoes do bloco P200 do Sped Pis Cofins
dDataDe    -> Data Inicial do Processamento

@Return ( Nil )

@author Rodrigo Aguilar
@since  23/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT083( cDirSystem, aRegP200, dDataDe, aArqGer )
	
	Local cReg     := "T083"
	Local cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local nlI	    := 0
	
	Local aRegs := {}
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	For nlI := 1 To Len( aRegP200 )
		Aadd( aRegs, { cReg,;
			DToS( dDataDe ),;
			aRegP200[nlI][3],;
			aRegP200[nlI][7] } )
	Next
	
	FConcTxt( aRegs, nHdlTxt )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2" .And. Len(aRegP200) > 0
		FConcST1()
	EndIf
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

/*/{Protheus.doc} SelLayout

Função que cria uma tela auxiliar para que o usuário possa selecionar os layouts que serão considerados na geração do arquivo.

@Param cTpSaida -> Indica o tipo de saída da extração: 1 - Txt; 2 - Banco-a-Banco 
@Return  Array com os layouts selecionados; Com as posições:
Array[x,1] -> Valor lógico, quando '.T.' indica que o layout está selecionado, caso contrário não será considerado para a geração.
Array[x,2] -> Caracter, com o código do layout.
Array[x,3] -> Caracter, com a descrição do layout que será gerado.

@author Leandro Prado
@since  13/06/2013
@version 1.0

@Alterações: 20/10/2014 - Demetrio Fontes De Los Rios 

/*/
//-------------------------------------------------------------------

Static Function SelLayout(cTpSaida)
Local aLayouts		:= {}
Local oChkQual,lQual,oQual,cVarQ							// Variaveis utilizadas na selecao de categorias
Local oOk       	:= LoadBitmap( GetResources(), "LBOK")	// Bitmap Selecionado
Local oNo       	:= LoadBitmap( GetResources(), "LBNO")	// Bitmap Nao Selecionado

Local oChkCad		:= NIL
Local oChkMov 	:= NIL 
Local oChkApur	:= NIL

Default cTpSaida := "2" //Default para banco a banco.
	
aLayouts := LoadLayTaf(Iif(cTpSaida == "2", .F., .T.))
	
//Monta tela para selecao de layouts

//STR0071
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Seleciona layouts") STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
oDlg:lEscClose := .F.					//STR0072
@ 05,15 TO 125,300 LABEL OemToAnsi("Marque os layouts a serem considerados no processamento" ) OF oDlg  PIXEL

//STR0073
@ 15,20 CHECKBOX oChkQual VAR lQual PROMPT OemToAnsi("Inverte seleção") SIZE 50, 10 OF oDlg PIXEL ON CLICK (AEval(aLayouts, {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.))

//@ 15,120 CHECKBOX oChkCad VAR lQual PROMPT OemToAnsi("Cadastrais") SIZE 50, 10 OF oDlg PIXEL ON CLICK (AEval(aLayouts, {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.)) 
//@ 15,160 CHECKBOX oChkMov VAR lQual PROMPT OemToAnsi("Movimentos") SIZE 50, 10 OF oDlg PIXEL ON CLICK (AEval(aLayouts, {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.))
//@ 15,180 CHECKBOX oChkApur VAR lQual PROMPT OemToAnsi("Apurações") SIZE 50, 10 OF oDlg PIXEL ON CLICK (AEval(aLayouts, {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.))

@ 30,20 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi("Código"),OemToAnsi("Descrição") SIZE 273,090 ON DBLCLICK (aLayouts:=MtSLayTroc(oQual:nAt,aLayouts),oQual:Refresh()) NoScroll OF oDlg PIXEL

oQual:SetArray(aLayouts)

oQual:bLine := { || {If(aLayouts[oQual:nAt,1],oOk,oNo),aLayouts[oQual:nAt,2],aLayouts[oQual:nAt,3]}}

DEFINE SBUTTON FROM 134,240 TYPE 1 ACTION If(MtSLayOk(aLayouts,.T.),oDlg:End(),) ENABLE OF oDlg
DEFINE SBUTTON FROM 134,270 TYPE 2 ACTION If(MtSLayOk(aLayouts,.F.),oDlg:End(),) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED
	
RETURN aLayouts


// -------------------------------------------------------------------
/*/{Protheus.doc} LoadLayTaf

Função que verifica se a tabela XXJ existe no banco. Caso exista e possua dados, preenche um array que
será retornado com as informações da tabela. Se a tabela não existir, cria ela no banco de dados. A tabela estando vazia ou
sendo criada pela rotina, o array é preenchido com uma lista que pré-definida dentro da própria função.
Alguns layouts cadastrados na XXJ não foram desenvolvidos no extrator, nesse caso utiliza-se a função DelPosLay() para
retirar esses layouts do array.

@Param lTxt -> Indica se está gerando a extração em txt para saber se mostra os layouts da XXJ.

@Return  Array com os layouts selecionados; Com as posições:
Array[x,1] -> Valor lógico, sempre .T.
Array[x,2] -> Caracter, com o código do layout.
Array[x,3] -> Caracter, com a descrição do layout que será gerado.

@author Leandro Prado
@since  14/06/2013
@version 1.0

/*/
//-------------------------------------------------------------------

Static Function LoadLayTaf(lTxt)
Local aRet := {} //Array que será devolvido ao final da execução da função

Default lTxt := .F.

//LePrado - 18/09/2014 - Verifico se está gerando em TXT, se sim usa a XXJ para mostrar os layouts	
/*If lTxt	
	FWOpenXXJ() //Abre XXJ, se ela não existir eh criada nesse momento mas sem nenhum registro.
	XXJ->(dbGoTop())
	While !XXJ->(EOF())
		If (XXJ->XXJ_CODE != "TAFA050") //TAFA050(T001) sempre será ser gerado, então não carrega nas opções p/ que o usuário não possa desmarcá-lo.
			Aadd(aRet,{.T.,SubStr(XXJ->XXJ_DESC, 1 , AT(' -', XXJ->XXJ_DESC) - 1),SubStr(XXJ->XXJ_DESC, AT('- ', XXJ->XXJ_DESC) + 2 , Len(XXJ->XXJ_DESC))})
		EndIf
		XXJ->(DbSkip(1))
	End
EndIf*/	

If !Empty(aRet)
	// Retiro do array os layouts que ainda não foram desenvolvidos para que não sejam mostrados na lista.
	DelPosLay(aRet, "T001AI")
	DelPosLay(aRet, "T024")
	DelPosLay(aRet, "T033")
	DelPosLay(aRet, "T036")
	DelPosLay(aRet, "T060")
	DelPosLay(aRet, "T061")
	DelPosLay(aRet, "T062")
	DelPosLay(aRet, "T068")
	DelPosLay(aRet, "T070")
	DelPosLay(aRet, "T071")
	DelPosLay(aRet, "T075")
	DelPosLay(aRet, "T080")
	DelPosLay(aRet, "T081")
	DelPosLay(aRet, "T900")
	DelPosLay(aRet, "T901")
	DelPosLay(aRet, "T902")
	DelPosLay(aRet, "T903")
	DelPosLay(aRet, "T904")
	DelPosLay(aRet, "T905")
	DelPosLay(aRet, "T906")
	DelPosLay(aRet, "T907")
	DelPosLay(aRet, "T908")
Else
	//Se não possuir nada na XXJ carrega array com a lista abaixo
	//As linhas que estão comentadas são layouts que ainda não foram desenvolvidos. Quando desenvolvidas é só retirar o comentário
	Aadd(aRet,{.T.,"T001AC","CADASTRO DE VEICULOS                       "})//STR0010
	Aadd(aRet,{.T.,"T001AE","DOCUMENTOS DE ARRECADACAO                  "})//STR0011
	Aadd(aRet,{.T.,"T001AD","CADASTRO DO ECF / SAT-CFE                  "})//STR0013
	//	Aadd(aRet,{.T.,"T001AI","PER DISPENSADOS DA EFD CONTRIB             "})//STR0014
	Aadd(aRet,{.T.,"T001AB","PROCESSOS REFERENCIADOS                    "})//STR0014
	Aadd(aRet,{.T.,"T002",	"CADASTRO DE CONTABILISTAS                  "})//STR0016
	Aadd(aRet,{.T.,"T003",	"CADASTRO DE PARTICIPANTES                  "})//STR0017
	Aadd(aRet,{.T.,"T004",	"REG AP CONTRIB PREV REC BRUTA              "})//STR0018
	Aadd(aRet,{.T.,"T005",	"UNIDADE DE MEDIDA                          "})//STR0019
	Aadd(aRet,{.T.,"T006",	"FATORES DE CONVERSAO DA UM                 "})//STR0020
	Aadd(aRet,{.T.,"T007",	"IDENTIFICACAO DO ITEM                      "})//STR0021
	Aadd(aRet,{.T.,"T008",	"BENS/COMP. ATV IMOBILIZADO                 "})//STR0022
	Aadd(aRet,{.T.,"T009",	"NATUREZA DE OPERACAO                       "})//STR0023
	Aadd(aRet,{.T.,"T010",	"PLANO DE CONTAS CONTABEIS                  "})//STR0024
	Aadd(aRet,{.T.,"T011",	"CENTRO DE CUSTO                            "})//STR0025
	Aadd(aRet,{.T.,"T012",	"DISPOSITIVO AIDF                           "})//STR0026
	Aadd(aRet,{.T.,"T013",	"DOCUMENTO FISCAL                           "})//STR0027
	Aadd(aRet,{.T.,"T020",	"APURACAO DE ICMS                           "})//STR0028
	Aadd(aRet,{.T.,"T021",	"APURACAO DE ICMS - ST                      "})//STR0028
	Aadd(aRet,{.T.,"T022",	"APURACAO DE IPI                            "})//STR0029
	Aadd(aRet,{.T.,"T023",	"CRÉDITO DE PIS/COFINS RELATIVO AO PERÍODO  "})//STR0030
	Aadd(aRet,{.T.,"T024",	"CONSOLIDAÇÃO DA CONTRIBUÍÇÃO DO PERÍODO    "})//STR0031
	Aadd(aRet,{.T.,"T030",	"DEMAIS DOCS NAO VINCULADOS                 "})//STR0032
	Aadd(aRet,{.T.,"T031",	"BENS INCORP. ATIVO IMOBILIZADO - DEPRECIAÇÃO / AMORTIZAÇÃO"})//STR0033
	Aadd(aRet,{.T.,"T032",	"BENS INCORP. ATIVO IMOBILIZADO - AQUISIÇÃO / CONTRIBUIÇÃO"})//STR0034
	Aadd(aRet,{.T.,"T033",	"OPER DA ATIVIDADE IMOBILIARIA              "})//STR0035
	Aadd(aRet,{.T.,"T034",	"CONTRIBUICAO RETIDA NA FONTE               "})//STR0036
	Aadd(aRet,{.T.,"T035",	"DEDUCOES DIVERSAS                          "})//STR0037
	//	Aadd(aRet,{.T.,"T036",	"CRDS DE EVENTOS INC/FUSAO/CISA             "})//STR0038
	Aadd(aRet,{.T.,"T037",	"CREDITO PRES ESTOQUE ABERTURA              "})//STR0039 mauro
	Aadd(aRet,{.T.,"T050",	"CRED.ICMS SOBRE ATIVO PERMAN.              "})//STR0040
	//	Aadd(aRet,{.T.,"T060",	"PIS/COFINS DIFERIDA PER. ANT.              "})//STR0041
	//	Aadd(aRet,{.T.,"T061",	"FOLHA SALARIOS PIS/PASEP                   "})//STR0042
	//	Aadd(aRet,{.T.,"T062",	"DETALHAM.RECEITAS ISENTAS                  "})//STR0043
	Aadd(aRet,{.T.,"T001AK",	"INFORMACOES COMPLEMENTARES                 "})//STR0043
	Aadd(aRet,{.T.,"T079", "INVENTARIO                                 "})//STR0056
	If !lIntTAF
		Aadd(aRet,{.T.,"T065",	"CONTR.CRD PIS/PASEP/COFINS                 "})//STR0044
		Aadd(aRet,{.T.,"T066",	"INF EXPORTACAO COMP DOCUMENTO              "})//STR0045
		Aadd(aRet,{.T.,"T067",	"CONTROLE DOS CREDITOS FISCAIS              "})//STR0046
		//	Aadd(aRet,{.T.,"T068",	"CONTR.EXTEMP.PIS/PASEP/COFINS              "})//STR0047
		Aadd(aRet,{.T.,"T069",	"MOV. DIARIA DE COMBUSTIVEIS                "})//STR0048
		//	Aadd(aRet,{.T.,"T070",	"BOMBAS                                     "})//STR0049
		Aadd(aRet,{.T.,"T071",	"CONTR.VAL.RET.PIS/PASEP/COFINS             "})//STR0050
		Aadd(aRet,{.T.,"T072",	"INFO SOBRE VALORES AGREGADOS               "})//STR0051
		Aadd(aRet,{.T.,"T073",	"TOTAIS OPER CARTAO DE CRED/DEB             "})//STR0052
		Aadd(aRet,{.T.,"T075",	"INCORPORACAO IMOBILIARIA                   "})//STR0053
		Aadd(aRet,{.T.,"T076",	"DEM. CRED. TRANSP. AEREO                   "})//STR0054
		Aadd(aRet,{.T.,"T078",	"CADASTRO DE EQUIPAMENTO ECF                "})//STR0055
		//	Aadd(aRet,{.T.,"T080",	"IDENT. EQUIPAMENTO SAT CFE                 "})//STR0057
		//	Aadd(aRet,{.T.,"T081",	"CONTR.PROD.DIARIA DA USINA                 "})//STR0058
		Aadd(aRet,{.T.,"T082",	"CONTRIB PREV RECEITA BRUTA                 "})//STR0059
		Aadd(aRet,{.T.,"T083",	"CONS. CONTR. PREV. REC. BRUTA              "})//STR0060
		Aadd(aRet,{.T.,"T001AH","REC. BRUTA MENSAL RATEIO CRED.              "})//STR0060
		Aadd(aRet,{.T.,"T001AL","LANCAMENTO FISCAL DO DOCUMETO               "})//STR0060
		Aadd(aRet,{.T.,"T051",	"APURACAO DE DIFAL/FECP                     "})
	Endif
	//	Aadd(aRet,{.T.,"T900",	"RESUMO MENSAL DOS ITENS DO ECF POR ESTABELE"})//STR0062
	//	Aadd(aRet,{.T.,"T901",	"RESUMO MENSAL DE ITENS DO ECF              "})//STR0063
	//	Aadd(aRet,{.T.,"T902",	"CONSOLIDACAO DIARIA DOCS MOD.06/28(CONV115)"})//STR0064
	//	Aadd(aRet,{.T.,"T903",	"IDENTIFICACAO EQUIP. SAT-CF-E              "})//STR0065
	//	Aadd(aRet,{.T.,"T904",	"BILHETE CONSOLIDADOS DE PASSAGEM           "})//STR0066
	//	Aadd(aRet,{.T.,"T905",	"ANALITICO DOS BILHETES CONSOLIDADOS        "})//STR0067
	//	Aadd(aRet,{.T.,"T906",	"RESUMO DIARIO DE CUPOM FISCAL POR ECF      "})//STR0068
	//	Aadd(aRet,{.T.,"T907",	"CONSOLIDACAO DA PRESTACAO DE SERVICOS      "})//STR0069
	//	Aadd(aRet,{.T.,"T908",	"CONSOLIDACAO DA PRESTACAO DE SERVICOS      "})//STR0070
	Aadd(aRet,{.T.,"T045",	"CONTROLE DE PRODUÇÃO E ESTOQUE"})//STR0061
	//Aadd(aRet,{.T.,"SPDC", "SPED Contribuições - Blocos F, I, M e P "})//STR0061 //mauro
	Aadd(aRet,{.T.,"T084",	"CONSOL. PJ - REGIME LUCRO PRESUMIDO"})
	Aadd(aRet,{.T.,"T085",	"COMPOS. RECEITA - REGIME DE CAIXA"})	
EndIf
	
aSort(aRet, , , { | x,y | x[2] < y[2] } ) //Ordena o array de acordo com os layouts
	
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} DelPosLay

A função recebe um array a ser manipulado e uma string que será procurada dentro do array.
Se essa string for encontrada na segunda posição do array, a linha será deletada.
Essa rotina eh util pois o array que está sendo manipulado possuí todos os layouts cadastrados na tabela XXJ, porem nem todos
foram desenvolvidos no extrator, então serve basicamente para retirar esses layouts que não foram desenvolvidos para que não
sejam apresentados para o usuário na tela de seleção dos layouts.

@Param	 aManip = Array que será manipulado (Contém os layouts carregados da tabela XXJ)
cLayout = Layout que deverá ser deletado do array

@Return Valor lógico; .T. se o array teve alguma posição deletada; .F. se não encontrou o layout dentro do array.

@author Leandro Prado
@since  25/06/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DelPosLay(aManip, cLayout)
	Local lRet := .F.
	If aScan(aManip, {|X,Y| X[2] == cLayout}) > 0
		aDel(aManip, (aScan(aManip, {|X,Y| X[2] == cLayout})))
		aSize(aManip,Len(aManip) - 1)
		lRet = .T.
	EndIf
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} MtSLayOk

Checa marcacao dos layouts para geracao do arquivo

@Param	 ExpA1 = Array com a selecao dos layouts
ExpL1 = Valida array de layouts (.t. se ok e .f. se cancel)

@Return Lógico

@author Leandro Prado
@since  13/06/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function MtSLayOk(aLaySel,lValidaArray)
	Local lRet:=.F.
	Local nx:=0
	
	If !lValidaArray //Caso o usuário clique no cancelar o parametro será .F.
		aLaySel := {}
		lRet := .T.
	Else
		// Checa marcacoes efetuadas
		For nx:=1 To Len(aLaySel)
			If aLaySel[nx,1]
				lRet:=.T.
			EndIf
		Next nx
		// Checa se existe algum layout marcado na confirmacao
		If !lRet
			Aviso(OemToAnsi("Seleciona Layouts"),OemToAnsi("É necessário selecionar ao menos um layout"),{"Ok"})  //76 - "Seleciona Layouts" ; 77 - "É necessário selecionar ao menos um layout"
		EndIf
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MtSLayTroc

Troca marcador entre x e branco

@Param ExpN1 = Linha onde o click do mouse ocorreu
ExpA2 = Array com as opcoes para selecao

@Return aArray = Layouts selecionadas

@author Leandro Prado
@since  13/06/2013
@version 1.0

@Alterações: 20/10/2014 - Demetrio Fontes De Los Rios

/*/
//-------------------------------------------------------------------
Static Function MtSLayTroc(nIt,aArray)

Local cRegMov := "" //"T013|T082"			// Define quais são os registros de movimentos para aplicar as regras
Local cRegCad	:= "T003|T007"			// Define quais são os registros cadastrais para aplicar as regras de seleção
Local aLays	:= {} 
Local nCont 	:= 0 
Local nPos		:= 0 
Local lMark 	:= .T. 

// Quando selecionado registro de movimento - T013 
// Obrigatoriamente realizar cadastrais, T003, T007.... 
If AllTrim(aArray[nIt,2])$cRegMov
	aLays	:= Separa(cRegCad,"|")

	For nCont := 1 to Len(aLays)
		nPos := aScan(aArray,{|aX| aX[2]==aLays[nCont]})	
		If nPos>0
			aArray[nPos,1] := .T. 	
		EndIf 
	Next nCont
	
// Se tentar desmarcar layouts cadastrais com layout de movimentos selecionados - Avisa.
ElseIf AllTrim(aArray[nIt,2])$cRegCad .AND. aArray[nIt,1]==.T. 

	aLays	:= Separa(cRegMov,"|")
	For nCont := 1 to Len(aLays)
		nPos := aScan(aArray,{|aX| aX[2]==aLays[nCont]})	
		If nPos>0 .AND. aArray[nPos,1] 
			lMark := .F.
			Exit 
		EndIf  
	Next nCont
	
	If !lMark 
		Alert("Não é possível desmarcar um Layout Cadastral, pois existem Layouts de movimentos selecionados")
	EndIf  
	
EndIf

// Realiza a marcação 
If lMark 
	aArray[nIt,1] := !aArray[nIt,1]
EndIf 

Return aArray

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgJobExt

Padrao de mensagem enviada ao console do Application Server

@Param cMsg = Mensagem a ser enviada

@Return ( Nil )

@author Felipe C. Seolin
@since  19/07/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function MsgJobExt( cMsg )
	ConOut( "EXTFISXTAF.PRW: " + DToS( Date() ) + "-" + Time() + "-" + cMsg)
Return( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Informacoes de definicao dos parametros do schedule

@Param

@Return  Array com as informacoes de definicao dos parametros do schedule
Array[x,1] -> Caracter, Tipo: "P" - para Processo, "R" - para Relatorios
Array[x,2] -> Caracter, Nome do Pergunte
Array[x,3] -> Caracter, Alias(para Relatorio)
Array[x,4] -> Array, Ordem(para Relatorio)
Array[x,5] -> Caracter, Titulo(para Relatorio)

@author Felipe C. Seolin
@since  22/07/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function SchedDef()
	
	Local aParam  := {}
	
	aParam := { "P",;			//Tipo R para relatorio P para processo
	"EXTFISXTAF",;	//Pergunte do relatorio, caso nao use passar ParamDef
	,;				//Alias
	,;				//Array de ordens
	}				//Titulo
	
Return aParam


//-------------------------------------------------------------------
/*/{Protheus.doc} FPrepT013

Funcao que prepara a separação de processamento para cada thread. 

@Param

@Return 

@author Demetrio Fontes De Los Rios - Dema
@since  24/10/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FPrepT013(nQtdThr , aWizard, cNotaDe , cNotaAte , _cEntSai , cQueryMT  , cBanco , cConcat  )

Local aRet 			:= {} 
Local cSql 			:= ""
Local nQtdRegs		:= 0

Local cAliasQTD 		:= GetNextAlias() 
Local cDataDe    	 	:= DToS( aWizard[1][3] )
Local cDataAte    	:= DToS( aWizard[1][4] )
Local nCont 			:= 0 
Local nResult 		:= 0
Local nControl1		:= 0
Local nControl2		:= 0

Default cQueryMT 		:= ""
Default cConcat		:= Iif("MSSQL"$cBanco,"+","||") 

// -------------------------------------------
// Query Principal 
cQueryMT := " "
cQueryMT += " SELECT DISTINCT(MTSFT.FT_NFISCAL " + cConcat + " MTSFT.FT_SERIE " + cConcat + " MTSFT.FT_CLIEFOR " + cConcat + " MTSFT.FT_LOJA ) AS DOC  " 
cQueryMT += " , MTSFT.FT_ENTRADA "
cQueryMT += " , ROW_NUMBER() OVER(ORDER BY MTSFT.FT_ENTRADA, MTSFT.FT_NFISCAL , MTSFT.FT_SERIE , MTSFT.FT_CLIEFOR , MTSFT.FT_LOJA ) AS ROW "

cQueryMT += " FROM " + RetSqlName("SFT") + " MTSFT "

cQueryMT += " WHERE MTSFT.FT_FILIAL = '" + xFilial("SFT") + "'  "
cQueryMT += " AND MTSFT.FT_TIPOMOV = '" + _cEntSai + "' "
cQueryMT += " AND MTSFT.FT_ENTRADA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "

If !Empty(cNotaDe) .AND. !Empty(cNotaAte)
	cQueryMT  += " AND MTSFT.FT_NFISCAL BETWEEN  '" + cNotaDe + "' AND '" + cNotaAte + "' "	
EndIf  

cQueryMT += " AND MTSFT.D_E_L_E_T_ = ' ' "
cQueryMT += " GROUP BY  MTSFT.FT_NFISCAL , MTSFT.FT_SERIE , MTSFT.FT_CLIEFOR , MTSFT.FT_LOJA , MTSFT.FT_ENTRADA "

// -------------------------------------------------------
// Query Contando os registros 
cSql := " "
cSql += " SELECT COUNT(*) AS COUNT FROM ( " + cQueryMT + ") TABCONT " 
TcQuery cSql ALIAS &(cAliasQTD) NEW
If (cAliasQTD)->(!EOF())
	nQtdRegs := (cAliasQTD)->COUNT 
EndIf 
(cAliasQTD)->(dbCloseArea())

// -------------------------------------------------------
// Realizo o controle de quantidade de registros a ser
// processados por Thread 

nResult   := Round((nQtdRegs/nQtdThr),0)
nControl1 	:= 1
nControl2	:= 0

For nCont:= 1 to nQtdThr
	
	nControl2 += nResult
	If nCont==nQtdThr	
		aAdd(aRet,{cValToChar(nControl1),cValToChar(nQtdRegs),nQtdRegs})
	Else		 
		aAdd(aRet,{cValToChar(nControl1),cValToChar(nControl2-1)})
		nControl1 := nControl2
	EndIf  

Next nCont 

Return aRet 

//-------------------------------------------------------------------
//-------------------------------------------------------------------
/*/{Protheus.doc} ExtSPEDContr

Realiza a extração dos registros gerados na apuração do spedcontribuíções

@Param	aWizard	-> Parametrizacoes da Wizard
		cDirSystem	-> Nome da Pasta do System
		aArqGer	-> Arquivos gerados

@Return ( Nil )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
Static Function ExtSPEDContr(aWizard, cDirSystem, aArqGer)

Local cTxtSys		:= ""
Local cReg			:= ""
Local cFunReg		:= ""
Local nHdlTxt		:= 0
Local nA			:= 0
Local nB			:= 0
Local nC			:= 0
Local nD			:= 0
Local lPriVez		:= .T.	
Local aRegPROTAF	:= RegPROTAF()
Local aPriExeReg	:= PriExeReg()
Local aRegTAF		:= {}

aRegExtTaf := ASort(aRegExtTaf,,,{|x,y| x[1]+x[2]<y[1]+y[2]})

//Faz o tratamento para colocar no M410/M810 o campo CST_PC do M400/M800
For nA:=1 to Len(aRegExtTaf)
	If aRegExtTaf[nA][2]$"M410|M810"
		If (nB := Ascan(aRegExtTaf, {|x| x[1]==Left(aRegExtTaf[nA][01],26)})) > 0
			AADD(aRegExtTaf[nA],aRegExtTaf[nB][03])
		Endif
	Endif	
Next

For nA:=1 to Len(aRegExtTaf)
	If (nD := Ascan(aRegPROTAF, {|x| x[1]==aRegExtTaf[nA][2]})) > 0
		lGera := .T.
		If Left(aRegPROTAF[nD][1],1)=="I"
			lGera := Ascan(aRegExtTaf, {|x| x[1]$"I100|I200|I300"}) > 0		
		Endif
		If lGera
			cFunReg := "RegBloco"+Left(aRegPROTAF[nD][1],1)
			&(cFunReg)(aWizard[1][3], aWizard[1][4], aRegExtTaf[nA], aRegPROTAF[nD], @aRegTAF)
		Endif	
	Endif	
Next
AADD(aRegTAF,{{" ", " "}})

//Gera o arquivo TXT com as informações do array aRegTaf 
aRegExtTaf := {}
For nA:=1 to Len(aRegTAF)
	If cReg <> Left(aRegTAF[nA][1][1],4)
		If Len(aRegExtTaf)>0
			FConcTxt(aRegExtTaf, nHdlTxt)
			//Grava o registro na TABELA TAFST1 e limpa o array aDadosST1	
			If cTpSaida == "2" .And. Len(aDadosST1) > 0
				FConcST1()
			EndIf
			//Libera Handle do Arquivo 
			If cTpSaida == "1" 
				FClose( nHdlTxt )
			EndIf	
		Endif
		aRegExtTaf	:= {}
		cReg		:= Left(aRegTAF[nA][1][1],4)
		If !Empty(cReg)
			//Verifica se o arquivo TXT para esse registro já foi gerado
			If (nD := Ascan(aPriExeReg, {|x| x[1]==cReg})) > 0
				lPriVez := aPriExeReg[nD][2]
			Endif
			//Cria ou atualiza o arquivo TXT do registro		 
			cTxtSys := cDirSystem + "\" + cReg + ".TXT"
			If File(cTxtSys) .And. !lPriVez
				nHdlTxt := IIf(cTpSaida == "1", FOPEN(cTxtSys, FO_READWRITE + FO_SHARED), 0)
				FSEEK(nHdlTxt, 0, FS_END)
			Else
				nHdlTxt := IIf(cTpSaida == "1", MsFCreate(cTxtSys), 0)
			Endif
			//Atualiza array para não criar novamente o arquivo TXT do registro e apagar o anterior
			If nD > 0 
				aPriExeReg[nD][2] := .F.
			Endif	
			//Cria linha no array
			AADD(aArqGer, cTxtSys)
			AADD(aRegExtTaf, aRegTAF[nA][1])
		Endif	
	Else			
		AADD(aRegExtTaf, aRegTAF[nA][1])		
	Endif
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegBloco0

Realiza a geracao dos registros no TAF - Bloco 0

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBloco0(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}

	If aTipReg[1]=='0111'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T001AH
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//Receita Bruta Não-cumulativa - Tributada no Mercado Interno
					aRegPRO[04],;		//Receita Bruta Não-Cumulativa – Não Tributada no Mercado Interno (Vendas com suspensão, alíquota zero, isenção e sem incidência das contribuições)
					aRegPRO[05],;		//Receita Bruta Não-Cumulativa – Exportação
					aRegPRO[07],;		//Receita Bruta Total
				 })
	ElseIf aTipReg[1]=='0145'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T004
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//COD_INC_TRIB
					aRegPRO[04],;		//VL_REC_TOT
					aRegPRO[05],;		//VL_REC_ATIV
					aRegPRO[06],;		//VL_REC_DEMAIS_ATIV
					aRegPRO[07],;		//INFO_COMPL
				 })	
	ElseIf aTipReg[1]=='0500'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T010
					aRegPRO[02],;		//DT_ALT
					aRegPRO[03],;		//COD_NAT
					aRegPRO[04],;		//IND_CTA
					aRegPRO[05],;		//NÍVEL
					aRegPRO[06],;		//COD_CTA
					aRegPRO[07],;		//NOME_CTA
					aRegPRO[08],;		//COD_CTA_REF
					aRegPRO[09],;		//CNPJ_EST
					aRegPRO[10],;		//COD_CTA_SUP
					aRegPRO[02],;		//DATA_CRIACAO
				 })
	Endif

	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegBlocoF

Realiza a geracao dos registros no TAF - Bloco F

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBlocoF(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}    
	Local cData	:= ""

	If aTipReg[1]=='F150'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T037
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//NAT_BC_CRED
					aRegPRO[04],;		//VL_TOT_EST
					aRegPRO[05],;		//EST_IMP
					aRegPRO[06],;		//VL_BC_EST
					aRegPRO[07],;		//VL_BC_MEN_EST
					aRegPRO[08],;		//CST_PIS
					aRegPRO[09][1],;	//ALIQ_PIS
					aRegPRO[10],;		//VL_CRED_PIS
					aRegPRO[11],;		//CST_COFINS
					aRegPRO[12][1],;	//ALIQ_COFINS
					aRegPRO[13],;		//VL_CRED_COFINS
					aRegPRO[14],;		//DESC_EST
					aRegPRO[15],;		//COD_CTA
				 })
	ElseIf aTipReg[1]=='F200'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T033
					aRegPRO[03],;		//IND_OPER
					aRegPRO[04],;		//UNID_IMOB
					aRegPRO[05],;		//IDENT_EMP
					aRegPRO[06],;		//DESC_UNID_IMOB
					aRegPRO[07],;		//NUM_CONT
					aRegPRO[08],;		//CPF_ADQU
					aRegPRO[09],;		//CNPJ_ADQU
					aRegPRO[10],;		//DT_OPER
					aRegPRO[11],;		//VL_TOT_VEND
					aRegPRO[12],;		//VL_REC_ACUM
					aRegPRO[13],;		//VL_TOT_REC
					aRegPRO[14],;		//CST_PIS
					aRegPRO[15],;		//VL_BC_PIS
					aRegPRO[16][01],;//ALIQ_PIS
					aRegPRO[17],;		//VL_PIS
					aRegPRO[18],;		//CST_COFINS
					aRegPRO[19],;		//VL_BC_COFINS
					aRegPRO[20][01],;//ALIQ_COFINS
					aRegPRO[21],;		//VL_COFINS
					aRegPRO[22],;		//PERC_REC_RECEB
					aRegPRO[23],;		//IND_NAT_EMP
					aRegPRO[24],;		//INF_COMP
				 })	
	ElseIf aTipReg[1]=='F205'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T033AB
					aRegPRO[03],;		//VL_CUS_INC_ACUM_ANT
					aRegPRO[04],;		//VL_CUS_INC_PER_ESC
					aRegPRO[05],;		//VL_CUS_INC_ACUM
					aRegPRO[06],;		//VL_EXC_BC_CUS_INC_ACUM
					aRegPRO[07],;		//VL_BC_CUS_INC
					aRegPRO[08],;		//CST_PIS
					aRegPRO[09][01],;//ALIQ_PIS
					aRegPRO[10],;		//VL_CRED_PIS_ACUM
					aRegPRO[11],;		//VL_CRED_PIS_DESC_ANT
					aRegPRO[12],;		//VL_CRED_PIS_DESC
					aRegPRO[13],;		//VL_CRED_PIS_DESC_FUT
					aRegPRO[14],;		//CST_COFINS
					aRegPRO[15][01],;//ALIQ_COFINS
					aRegPRO[16],;		//VL_CRED_COFINS_ACUM
					aRegPRO[17],;		//VL_CRED_COFINS_DESC_ANT
					aRegPRO[18],;		//VL_CRED_COFINS_DESC
					aRegPRO[19],;		//VL_CRED_COFINS_DESC_FUT
				 })	
	ElseIf aTipReg[1]=='F210'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T033AC
					aRegPRO[03],;		//VL_CUS_ORC
					aRegPRO[04],;		//VL_EXC
					aRegPRO[05],;		//VL_CUS_ORC_AJU
					aRegPRO[06],;		//VL_BC_CRED
					aRegPRO[07],;		//CST_PIS
					aRegPRO[08][01],;//ALIQ_PIS
					aRegPRO[09],;		//VL_CRED_PIS_UTIL
					aRegPRO[10],;		//CST_COFINS
					aRegPRO[11][01],;//ALIQ_COFINS
					aRegPRO[12],;		//VL_CRED_COFINS_UTIL
				 })	
	ElseIf aTipReg[1]=='F211'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T033AA
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })
	ElseIf aTipReg[1]=='F500'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//NUM_DOC
					aRegPRO[04],;		//SER
					aRegPRO[05],;		//SUB_SER
					aRegPRO[06],;		//INFO_COMPL
					aRegPRO[07],;		//COD_MOD
					aRegPRO[08],;		//COD_SIT
					aRegPRO[09],;		//COD_CTA
					aRegPRO[10],;		//TP_REGIME
					aRegPRO[11],;		//QUANT_DOC
				 })
	ElseIf aTipReg[1]=='F510'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084AA
					aRegPRO[03],;		//CST_PIS
					aRegPRO[04],;		//VL_BC_PIS
					aRegPRO[05][01],;	//ALIQ_PIS
					aRegPRO[06],;		//QUANT_BC_PIS
					aRegPRO[07],;		//ALIQ_PIS_QUANT
					aRegPRO[08],;		//VL_PIS
					aRegPRO[09],;		//VL_DESC_PIS
					aRegPRO[10],;		//CST_COFINS
					aRegPRO[11],;		//VL_BC_COFINS
					aRegPRO[10][01],;	//ALIQ_COFINS
					aRegPRO[11],;		//QUANT_BC_COFINS
					aRegPRO[10],;		//ALIQ_COF_QUANT
					aRegPRO[11],;		//VL_COFINS
					aRegPRO[10],;		//VL_DESC_COFINS
					aRegPRO[11],;		//CFOP
					aRegPRO[11],;		//VL_REC
				 })
	ElseIf aTipReg[1]=='F525'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T085
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//VL_REC
					aRegPRO[04],;		//IND_REC
					aRegPRO[05],;		//CNPJ
					aRegPRO[06],;		//CPF
					aRegPRO[07],;		//NUM_DOC
					aRegPRO[08],;		//COD_ITEM
					aRegPRO[09],;		//VL_REC_DET
					aRegPRO[10],;		//CST_PIS
					aRegPRO[11],;		//CST_COFINS
					aRegPRO[12],;		//INFO_COMPL
					aRegPRO[13],;		//COD_CTA
				 })
	ElseIf aTipReg[1]=='F550'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//NUM_DOC
					aRegPRO[04],;		//SER
					aRegPRO[05],;		//SUB_SER
					aRegPRO[06],;		//INFO_COMPL
					aRegPRO[07],;		//COD_MOD
					aRegPRO[08],;		//COD_SIT
					aRegPRO[09],;		//COD_CTA
					aRegPRO[10],;		//TP_REGIME
					aRegPRO[11],;		//QUANT_DOC
				 })
	ElseIf aTipReg[1]=='F560'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084AA
					aRegPRO[03],;		//CST_PIS
					aRegPRO[04],;		//VL_BC_PIS
					aRegPRO[05][01],;	//ALIQ_PIS
					aRegPRO[06],;		//QUANT_BC_PIS
					aRegPRO[07],;		//ALIQ_PIS_QUANT
					aRegPRO[08],;		//VL_PIS
					aRegPRO[09],;		//VL_DESC_PIS
					aRegPRO[10],;		//CST_COFINS
					aRegPRO[11],;		//VL_BC_COFINS
					aRegPRO[10][01],;	//ALIQ_COFINS
					aRegPRO[11],;		//QUANT_BC_COFINS
					aRegPRO[10],;		//ALIQ_COF_QUANT
					aRegPRO[11],;		//VL_COFINS
					aRegPRO[10],;		//VL_DESC_COFINS
					aRegPRO[11],;		//CFOP
					aRegPRO[11],;		//VL_REC
				 })
	ElseIf aTipReg[1]$'F509|F519|F559|F569'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084AB
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })  
				 
	ElseIf aTipReg[1]=='F600'   
	
		cData := subStr( aRegPRO[04] , 5 , 4 ) + subStr( aRegPRO[04] , 3 , 2 ) + subStr( aRegPRO[04] , 1 , 2 )
		
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T084AA
					aRegPRO[03],;		//IND_NAT_RET
					cData,;				//DT_RET
					aRegPRO[05],;		//VL_BC_RET
					aRegPRO[06],;		//VL_RET
					aRegPRO[07],;		//COD_REC
					aRegPRO[08],;		//IND_NAT_REC
					aRegPRO[09],;		//CNPJ
					aRegPRO[10],;		//VL_RET_PIS
					aRegPRO[11],;		//VL_RET_COFINS
					aRegPRO[12],;		//IND_DEC
				 })			 
	Endif

	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} RegBlocoI

Realiza a geracao dos registros no TAF - Bloco I

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBlocoI(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}

	If aTipReg[1]=='I010'
		Aadd(aReg,;
			 	{	aTipReg[2],;													//REGISTRO T086
					StrZero(Month(dDataDe),2)+StrZero(Year(dDataDe),4),;		//PERIODO
					aRegPRO[03],;													//CNPJ
					aRegPRO[04],;													//IND_ATIV
					aRegPRO[05],;													//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='I100'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AA
					aRegPRO[03],;		//VL_REC
					aRegPRO[04],;		//CST_PIS_COFINS
					aRegPRO[05],;		//VL_TOT_DED_GER
					aRegPRO[06],;		//VL_TOT_DED_ESP
					aRegPRO[07],;		//VL_BC_PIS
					aRegPRO[08][01],;	//ALIQ_PIS
					aRegPRO[09],;		//VL_PIS
					aRegPRO[10],;		//VL_BC_COFINS
					aRegPRO[11][01],;	//ALIQ_COFINS
					aRegPRO[12],;		//VL_COFINS
					aRegPRO[13],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='I199'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AB
					aRegPRO[03],;		//VL_REC
					aRegPRO[04],;		//CST_PIS_COFINS
					aRegPRO[05],;		//VL_TOT_DED_GER
					aRegPRO[06],;		//VL_TOT_DED_ESP
					aRegPRO[07],;		//VL_BC_PIS
					aRegPRO[08][01],;	//ALIQ_PIS
					aRegPRO[09],;		//VL_PIS
					aRegPRO[10],;		//VL_BC_COFINS
					aRegPRO[11][01],;	//ALIQ_COFINS
					aRegPRO[12],;		//VL_COFINS
					aRegPRO[13],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='I200'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AC
					aRegPRO[03],;		//NUM_CAMPO
					aRegPRO[04],;		//COD_DET
					aRegPRO[05],;		//DET_VALOR
					aRegPRO[06],;		//COD_CTA
					aRegPRO[07],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='I299'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AD
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })
	ElseIf aTipReg[1]=='I300'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AE
					aRegPRO[03],;		//COD_COMP
					aRegPRO[04],;		//DET_VALOR
					aRegPRO[05],;		//COD_CTA
					aRegPRO[06],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='I399'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T086AF
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })
	Endif
	
	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegBlocoM

Realiza a geracao dos registros no TAF - Bloco M

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBlocoM(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}
	Local nA	:= 0
	Local nB	:= 0

	if aTipReg[1]=='M100'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[03],;		//COD_CRED
					aRegPRO[04],;		//IND_CRED_ORI
					aRegPRO[06][1],;	//ALIQ_PC
					aRegPRO[05],;		//VL_BC_PC
					aRegPRO[08][1],;	//ALIQ_PC_QUANT
					aRegPRO[07],;		//QUANT_BC_PC
					aRegPRO[09],;		//VL_CRED 
					aRegPRO[10],;		//VL_AJUS_ACRES
					aRegPRO[11],;		//VL_AJUS_REDUC 
					aRegPRO[12],;		//VL_CRED_DIF 
					aRegPRO[13],;		//VL_CRED_DISP 
					aRegPRO[14],;		//IND_DESC_CRED 
					aRegPRO[15],;		//VL_CRED_DESC 
					aRegPRO[16];		//SLD_CRED
				 })	
	ElseIf aTipReg[1]=='M105'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AA
					aRegPRO[03],;		//NAT_BC_CRED
					aRegPRO[04],;		//CST
					aRegPRO[05],;		//VL_BC_TOT
					aRegPRO[06],;		//VL_BC_CUM
					aRegPRO[07],;		//VL_BC_NC
					aRegPRO[08],;		//VL_BC_PC
					aRegPRO[09],;		//QUANT_BC_TOT 
					aRegPRO[10],;		//QUANT_BC_PC
					aRegPRO[11];		//DESC_CRED
				 })				 
	ElseIf aTipReg[1]=='M110'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AB
					aRegPRO[03],;		//IND_AJ
					aRegPRO[05],;		//COD_AJ_APUR
					aRegPRO[07],;		//DESCR_COMPL_AJ
					aRegPRO[04],;		//VL_AJ_APUR
					aRegPRO[06],;		//NUM_DOC
					aRegPRO[08];		//DT_REF
				 })	
	ElseIf aTipReg[1]=='M115'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AC
					aRegPRO[03],;		//DET_VALOR_AJ
					aRegPRO[04],;		//CST
					aRegPRO[05],;		//DET_BC_CRED
					aRegPRO[06],;		//DET_ALIQ
					aRegPRO[07],;		//DT_OPER_AJ
					aRegPRO[08],;		//DESC_AJ
					aRegPRO[09],;		//COD_CTA
					aRegPRO[10],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='M200'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[03],;		//VL_TOT_CONT_NC_PER
					aRegPRO[04],;		//VL_TOT_CRED_DESC
					aRegPRO[05],;		//VL_TOT_CRED_DESC_ANT
					aRegPRO[06],;		//VL_TOT_CONT_NC_DEV
					aRegPRO[07],;		//VL_RET_NC
					aRegPRO[08],;		//VL_OUT_DED_NC
					aRegPRO[09],;		//VL_CONT_NC_REC 
					aRegPRO[10],;		//VL_TOT_CONT_CUM_PER
					aRegPRO[11],;		//VL_RET_CUM 
					aRegPRO[12],;		//VL_OUT_DED_CUM 
					aRegPRO[13],;		//VL_CONT_CUM_REC 
					aRegPRO[14];		//VL_TOT_CONT_REC 
				 })
	ElseIf aTipReg[1]=='M205'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AA
					aRegPRO[03],;		//NUM_CAMPO
					aRegPRO[04],;		//COD_REC 
					aRegPRO[05],;		//VL_DEBITO
				})
	ElseIf aTipReg[1]=='M210' 
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AB
					aRegPRO[03],;		//COD_CONT
					aRegPRO[04],;		//VL_REC_BRT
					aRegPRO[05],;		//VL_BC_CONT
					aRegPRO[06][01],;	//ALIQ_PIS
					aRegPRO[07][01],;	//QUANT_BC_PIS
					aRegPRO[08][01],;	//ALIQ_PIS_QUANT
					aRegPRO[09],;		//VL_CONT_APUR
					aRegPRO[10],;		//VL_AJUS_ACRES
					aRegPRO[11],;		//VL_AJUS_REDUC
					aRegPRO[12],;		//VL_CONT_DIFER
					aRegPRO[13],;		//VL_CONT_DIFER_ANT
					aRegPRO[14];		//VL_CONT_PER
				})
	ElseIf aTipReg[1]=='M211'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AC
					aRegPRO[03],;		//COD_CONT 
					aRegPRO[04],;		//VL_REC_BRT
					aRegPRO[05],;		//VL_BC_CONT
					aRegPRO[06][01],;	//ALIQ_PIS 
				})
	ElseIf aTipReg[1]=='M220'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AD
					aRegPRO[03],;		//IND_AJ
					aRegPRO[04],;		//VL_AJ
					aRegPRO[05],;		//COD_AJ
					aRegPRO[06],;		//NUM_DOC 
					aRegPRO[07],;		//DESCR_AJ
					aRegPRO[08],;		//DT_REF 
				})
	ElseIf aTipReg[1]=='M225'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AE
					aRegPRO[03],;		//DET_VALOR_AJ
					aRegPRO[04],;		//CST_PIS
					aRegPRO[05],;		//DET_BC_CRED
					aRegPRO[06],;		//DET_ALIQ 
					aRegPRO[07],;		//DT_OPER_AJ
					aRegPRO[08],;		//DESC_AJ 
					aRegPRO[09],;		//COD_CTA 
					aRegPRO[10],;		//INFO_COMPL 
				})
	ElseIf aTipReg[1]=='M230'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AF
					aRegPRO[03],;		//CNPJ
					aRegPRO[04],;		//VL_VEND
					aRegPRO[05],;		//VL_NAO_RECEB
					aRegPRO[06],;		//VL_CONT_DIF 
					aRegPRO[07],;		//VL_CRED_DIF
					aRegPRO[08],;		//COD_CRED 
				})
	ElseIf aTipReg[1]=='M300'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T060
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[03],;		//COD_CONT
					aRegPRO[04],;		//VL_CONT_APUR_DIFER
					aRegPRO[05],;		//NAT_CRED_DESC
					aRegPRO[06],;		//VL_CRED_DESC_DIFER 
					aRegPRO[07],;		//VL_CONT_DIFER_ANT
					aRegPRO[08],;		//PER_APUR 
					aRegPRO[09],;		//DT_RECEB 
				})
	ElseIf aTipReg[1]=='M410' 
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T062
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[07],;		//CST_PC - 400
					aRegPRO[03],;		//NAT_REC
					'',;				//COD_TAB - ?
					'',;				//COD_GRU - ?
					aRegPRO[04],;		//VL_REC
					aRegPRO[05],;		//COD_CTA
					aRegPRO[06];		//DESC_COMPL
				 })
	ElseIf aTipReg[1]=='M500'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[03],;		//COD_CRED
					aRegPRO[04],;		//IND_CRED_ORI
					aRegPRO[06][1],;	//ALIQ_PC
					aRegPRO[05],;		//VL_BC_PC
					aRegPRO[08][1],;	//ALIQ_PC_QUANT
					aRegPRO[07],;		//QUANT_BC_PC
					aRegPRO[09],;		//VL_CRED 
					aRegPRO[10],;		//VL_AJUS_ACRES
					aRegPRO[11],;		//VL_AJUS_REDUC 
					aRegPRO[12],;		//VL_CRED_DIF 
					aRegPRO[13],;		//VL_CRED_DISP 
					aRegPRO[14],;		//IND_DESC_CRED 
					aRegPRO[15],;		//VL_CRED_DESC 
					aRegPRO[16];		//SLD_CRED
				 })
	ElseIf aTipReg[1]=='M505'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AA
					aRegPRO[03],;		//NAT_BC_CRED
					aRegPRO[04],;		//CST
					aRegPRO[05],;		//VL_BC_TOT
					aRegPRO[06],;		//VL_BC_CUM
					aRegPRO[07],;		//VL_BC_NC
					aRegPRO[08],;		//VL_BC_PC
					aRegPRO[09],;		//QUANT_BC_TOT 
					aRegPRO[10],;		//QUANT_BC_PC
					aRegPRO[11];		//DESC_CRED 
				 })	
	ElseIf aTipReg[1]=='M510'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AB
					aRegPRO[03],;		//IND_AJ
					aRegPRO[05],;		//COD_AJ_APUR
					aRegPRO[07],;		//DESCR_COMPL_AJ
					aRegPRO[04],;		//VL_AJ_APUR
					aRegPRO[06],;		//NUM_DOC
					aRegPRO[08];		//DT_REF
				 })	
	ElseIf aTipReg[1]=='M515'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T023AC
					aRegPRO[03],;		//DET_VALOR_AJ
					aRegPRO[04],;		//CST
					aRegPRO[05],;		//DET_BC_CRED
					aRegPRO[06],;		//DET_ALIQ
					aRegPRO[07],;		//DT_OPER_AJ
					aRegPRO[08],;		//DESC_AJ
					aRegPRO[09],;		//COD_CTA
					aRegPRO[10],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='M600'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[03],;		//VL_TOT_CONT_NC_PER
					aRegPRO[04],;		//VL_TOT_CRED_DESC
					aRegPRO[05],;		//VL_TOT_CRED_DESC_ANT
					aRegPRO[06],;		//VL_TOT_CONT_NC_DEV
					aRegPRO[07],;		//VL_RET_NC
					aRegPRO[08],;		//VL_OUT_DED_NC
					aRegPRO[09],;		//VL_CONT_NC_REC 
					aRegPRO[10],;		//VL_TOT_CONT_CUM_PER
					aRegPRO[11],;		//VL_RET_CUM 
					aRegPRO[12],;		//VL_OUT_DED_CUM 
					aRegPRO[13],;		//VL_CONT_CUM_REC 
					aRegPRO[14];		//VL_TOT_CONT_REC 
				 })
	ElseIf aTipReg[1]=='M605'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AA
					aRegPRO[03],;		//NUM_CAMPO
					aRegPRO[04],;		//COD_REC 
					aRegPRO[05],;		//VL_DEBITO
				 })
	ElseIf aTipReg[1]=='M610' 
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AB
					aRegPRO[03],;		//COD_CONT
					aRegPRO[04],;		//VL_REC_BRT
					aRegPRO[05],;		//VL_BC_CONT
					aRegPRO[06][01],;	//ALIQ_PIS
					aRegPRO[07][01],;	//QUANT_BC_PIS
					aRegPRO[08][01],;	//ALIQ_PIS_QUANT
					aRegPRO[09],;		//VL_CONT_APUR
					aRegPRO[10],;		//VL_AJUS_ACRES
					aRegPRO[11],;		//VL_AJUS_REDUC
					aRegPRO[12],;		//VL_CONT_DIFER
					aRegPRO[13],;		//VL_CONT_DIFER_ANT
					aRegPRO[14];		//VL_CONT_PER
				})
	ElseIf aTipReg[1]=='M611'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AC
					aRegPRO[03],;		//COD_CONT 
					aRegPRO[04],;		//VL_REC_BRT
					aRegPRO[05],;		//VL_BC_CONT
					aRegPRO[06][01],;	//ALIQ_PIS 
				 })
	ElseIf aTipReg[1]=='M620'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AD
					aRegPRO[03],;		//IND_AJ
					aRegPRO[04],;		//VL_AJ
					aRegPRO[05],;		//COD_AJ
					aRegPRO[06],;		//NUM_DOC
					aRegPRO[07],;		//DESCR_AJ
					aRegPRO[08],;		//DT_REF
				 })
	ElseIf aTipReg[1]=='M625'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AE
					aRegPRO[03],;		//DET_VALOR_AJ
					aRegPRO[04],;		//CST_PIS
					aRegPRO[05],;		//DET_BC_CRED
					aRegPRO[06],;		//DET_ALIQ
					aRegPRO[07],;		//DT_OPER_AJ
					aRegPRO[08],;		//DESC_AJ
					aRegPRO[09],;		//COD_CTA 
					aRegPRO[10],;		//INFO_COMPL
				 })
	ElseIf aTipReg[1]=='M630'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T024AF
					aRegPRO[03],;		//CNPJ
					aRegPRO[04],;		//VL_VEND
					aRegPRO[05],;		//VL_NAO_RECEB
					aRegPRO[06],;		//VL_CONT_DIF
					aRegPRO[07],;		//VL_CRED_DIF
					aRegPRO[08],;		//COD_CRED
				 })
	ElseIf aTipReg[1]=='M700'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T060
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[03],;		//COD_CONT
					aRegPRO[04],;		//VL_CONT_APUR_DIFER
					aRegPRO[05],;		//NAT_CRED_DESC
					aRegPRO[06],;		//VL_CRED_DESC_DIFER 
					aRegPRO[07],;		//VL_CONT_DIFER_ANT
					aRegPRO[08],;		//PER_APUR 
					aRegPRO[09],;		//DT_RECEB 
				})
	ElseIf aTipReg[1]=='M810'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T062
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[07],;		//CST_PC - 800
					aRegPRO[03],;		//NAT_REC
					'',;				//COD_TAB
					'',;				//COD_GRU
					aRegPRO[04],;		//VL_REC
					aRegPRO[05],;		//COD_CTA
					aRegPRO[06];		//DESC_COMPL 
				})
	Endif

	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegBlocoP

Realiza a geracao dos registros no TAF - Bloco P

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBlocoP(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}

	If aTipReg[1]=='P100'
			Aadd(aReg,;
				 {	aTipReg[2],;		//REGISTRO T082
					aRegPRO[03],;		//DT_INI
					aRegPRO[04],;		//DT_FIN
					aRegPRO[05],;		//VL_REC_TOT_EST
					aRegPRO[06],;		//COD_ATIV_ECON
					aRegPRO[07],;		//VL_REC_ATIV_ESTAB 
					aRegPRO[08],;		//VL_EXC
					aRegPRO[09],;		//VL_BC_CONT
					aRegPRO[10],;		//ALIQ_CONT
					aRegPRO[11],;		//VL_CONT_APU
					aRegPRO[12],;		//COD_CTA 
					aRegPRO[13];		//INFO_COMPL 
				})
	ElseIf aTipReg[1]=='P110'
			Aadd(aReg,;
				 {	aTipReg[2],;		//REGISTRO T082AA
					aRegPRO[03],;		//NUM_CAMPO
					aRegPRO[04],;		//COD_DET
					aRegPRO[05],;		//DET_VALOR
					aRegPRO[06],;		//INF_COMPL
				})
	ElseIf aTipReg[1]=='P199'
			Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T082AB
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })	
	ElseIf aTipReg[1]=='P200'
			Aadd(aReg,;
				 {	aTipReg[2],;		//REGISTRO T083
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//VL_TOT_CONT_APU
					aRegPRO[04],;		//VL_TOT_AJ_REDUC
					aRegPRO[05],;		//VL_TOT_AJ_ACRES
					aRegPRO[06],;		//VL_TOT_CONT_DEV
					aRegPRO[07];		//COD_REC 
				})
	ElseIf aTipReg[1]=='P210'
			Aadd(aReg,;
				 {	aTipReg[2],;		//REGISTRO T083AA
					aRegPRO[03],;		//IND_AJ
					aRegPRO[04],;		//VL_AJ
					aRegPRO[05],;		//COD_AJ
					aRegPRO[06],;		//NUM_DOC
					aRegPRO[07],;		//DESCR_AJ
					aRegPRO[08],;		//DT_REF
				})
	Endif

	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RegBloco1

Realiza a geracao dos registros no TAF - Bloco 1

@Param dDataDe		-> Data Inicial
		dDataAte	-> Data Final
		aRegPRO	-> Array dos registros gerados pelo Protheus
		aTipReg	-> Array contendo os registros gerados pelo Protheus e os correspondentes no TAF 
		aRegTAF	-> Array com os registros gerados no padrão TAF	

@Return ( NIL )

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegBloco1(dDataDe, dDataAte, aRegPRO, aTipReg, aRegTAF)
	
	Local aReg	:= {}

	If aTipReg[1]=='1010'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T001AB
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
					aRegPRO[05],;		//DESCRI_RESUMIDA
					aRegPRO[06],;		//ID_SEC_JUD
					aRegPRO[07],;		//ID_VARA
					aRegPRO[08],;		//IND_NAT_ACAO_JUSTIÇA
					aRegPRO[09],;		//DESC_DEC_JUD
					aRegPRO[10],;		//DT_SENT_JUD
					aRegPRO[11],;		//IND_NAT_ACAO_RECEITA
					aRegPRO[12],;		//DT_DEC_ADM
					aRegPRO[13],;		//IND_PROC_ECF
				 })	
	ElseIf aTipReg[1]=='1020'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T001AB
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
					aRegPRO[05],;		//DESCRI_RESUMIDA
					aRegPRO[06],;		//ID_SEC_JUD
					aRegPRO[07],;		//ID_VARA
					aRegPRO[08],;		//IND_NAT_ACAO_JUSTIÇA
					aRegPRO[09],;		//DESC_DEC_JUD
					aRegPRO[10],;		//DT_SENT_JUD
					aRegPRO[11],;		//IND_NAT_ACAO_RECEITA
					aRegPRO[12],;		//DT_DEC_ADM
					aRegPRO[13],;		//IND_PROC_ECF
				 })	
	ElseIf aTipReg[1]=='1100'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T065
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[03],;		//PER_APU_CRED
					aRegPRO[04],;		//ORIG_CRED
					aRegPRO[05],;		//CNPJ_SUC
					aRegPRO[06],;		//COD_CRED
					aRegPRO[07],;		//VL_CRED_APU
					aRegPRO[08],;		//VL_CRED_EXT_APU
					aRegPRO[09],;		//VL_TOT_CRED_APU
					aRegPRO[10],;		//VL_CRED_DESC_PA_ANT
					aRegPRO[11],;		//VL_CRED_PER_PA_ANT
					aRegPRO[12],;		//VL_CRED_DCOMP_PA_ANT
					aRegPRO[13],;		//SD_CRED_DISP_EFD
					aRegPRO[14],;		//VL_CRED_DESC_EFD
					aRegPRO[15],;		//VL_CRED_PER_EFD
					aRegPRO[16],;		//VL_CRED_DCOMP_EFD
					aRegPRO[17],;		//VL_CRED_TRANS
					aRegPRO[18],;		//VL_CRED_OUT
					aRegPRO[19],;		//SLD_CRED_FIM
				 })	
	ElseIf aTipReg[1]=='1300'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T071
					DToS(dDataDe),;	//DT_MOVIMENTO
					'1',;				//TIPO_TRIB
					aRegPRO[03],;		//IND_NAT_RET
					aRegPRO[04],;		//PR_REC_RET
					aRegPRO[05],;		//VL_RET_APU
					aRegPRO[06],;		//VL_RET_DED
					aRegPRO[07],;		//VL_RET_PER
					aRegPRO[08],;		//VL_RET_DCOMP
				 })	
	ElseIf aTipReg[1]=='1500'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T065
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[03],;		//PER_APU_CRED
					aRegPRO[04],;		//ORIG_CRED
					aRegPRO[05],;		//CNPJ_SUC
					aRegPRO[06],;		//COD_CRED
					aRegPRO[07],;		//VL_CRED_APU
					aRegPRO[08],;		//VL_CRED_EXT_APU
					aRegPRO[09],;		//VL_TOT_CRED_APU
					aRegPRO[10],;		//VL_CRED_DESC_PA_ANT
					aRegPRO[11],;		//VL_CRED_PER_PA_ANT
					aRegPRO[12],;		//VL_CRED_DCOMP_PA_ANT
					aRegPRO[13],;		//SD_CRED_DISP_EFD
					aRegPRO[14],;		//VL_CRED_DESC_EFD
					aRegPRO[15],;		//VL_CRED_PER_EFD
					aRegPRO[16],;		//VL_CRED_DCOMP_EFD
					aRegPRO[17],;		//VL_CRED_TRANS
					aRegPRO[18],;		//VL_CRED_OUT
					aRegPRO[19],;		//SLD_CRED_FIM
				 })	
	ElseIf aTipReg[1]=='1700'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T071
					DToS(dDataDe),;	//DT_MOVIMENTO
					'2',;				//TIPO_TRIB
					aRegPRO[03],;		//IND_NAT_RET
					aRegPRO[04],;		//PR_REC_RET
					aRegPRO[05],;		//VL_RET_APU
					aRegPRO[06],;		//VL_RET_DED
					aRegPRO[07],;		//VL_RET_PER
					aRegPRO[08],;		//VL_RET_DCOMP
				 })	
	ElseIf aTipReg[1]=='1800'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T075
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//INC_IMOB
					aRegPRO[04],;		//REC_RECEB_RET
					aRegPRO[05],;		//REC_FIN_RET
					aRegPRO[06],;		//BC_RET
					aRegPRO[07],;		//ALIQ_RET
					aRegPRO[08],;		//VL_REC_UNI
					aRegPRO[09],;		//DT_REC_UNI
					aRegPRO[10],;		//COD_REC
				 })	
	ElseIf aTipReg[1]=='1809'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T075AA
					aRegPRO[03],;		//NUM_PROC
					aRegPRO[04],;		//IND_PROC
				 })	
	ElseIf aTipReg[1]=='1900'
		Aadd(aReg,;
			 	{	aTipReg[2],;		//REGISTRO T84
					DToS(dDataDe),;	//DT_MOVIMENTO
					aRegPRO[03],;		//NUM_DOC
					aRegPRO[04],;		//SER
					aRegPRO[05],;		//SUB_SER
					aRegPRO[06],;		//INFO_COMPL
					aRegPRO[07],;		//COD_MOD
					aRegPRO[08],;		//COD_SIT
					aRegPRO[09],;		//COD_CTA
					aRegPRO[10],;		//TP_REGIME
					aRegPRO[11],;		//QUANT_DOC
				 })	
	Endif

	If Len(aReg)>0
		AADD(aRegTAF,aReg)
	Endif

Return
	
//-------------------------------------------------------------------
/*/{Protheus.doc} RegPROTAF

Retorna um array para controle da criação do registro no TAF, fazendo o
de/para entre SIGAFIS e TAF

@Return array

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegPROTAF()	
Local aTipReg := {}

AADD(aTipReg,{"0111","T001AH"})	
//AADD(aTipReg,{"0500","T010"})	
AADD(aTipReg,{"0145","T004"})	

AADD(aTipReg,{"F200","T033"})
AADD(aTipReg,{"F205","T033AB"})
AADD(aTipReg,{"F210","T033AC"})
AADD(aTipReg,{"F211","T033AA"})
AADD(aTipReg,{"F150","T037"})
AADD(aTipReg,{"F500","T084"}) 
AADD(aTipReg,{"F509","T084AB"})
AADD(aTipReg,{"F510","T084AA"})
AADD(aTipReg,{"F519","T084AB"})

AADD(aTipReg,{"F525","T085"})  
AADD(aTipReg,{"F550","T084AA"})
AADD(aTipReg,{"F559","T084AB"})
AADD(aTipReg,{"F560","T084AA"})
AADD(aTipReg,{"F569","T084AB"})

AADD(aTipReg,{"F600","T034"})

AADD(aTipReg,{"I010","T086"})
AADD(aTipReg,{"I100","T086AA"})
AADD(aTipReg,{"I199","T086AB"})
AADD(aTipReg,{"I200","T086AC"})
AADD(aTipReg,{"I299","T086AD"})	
AADD(aTipReg,{"I300","T086AE"})
AADD(aTipReg,{"I399","T086AF"})

AADD(aTipReg,{"M100","T023"})	
AADD(aTipReg,{"M105","T023AA"})	
AADD(aTipReg,{"M110","T023AB"})	
AADD(aTipReg,{"M115","T023AC"})	
AADD(aTipReg,{"M200","T024"})	
AADD(aTipReg,{"M205","T024AA"})	
AADD(aTipReg,{"M210","T024AB"})	
AADD(aTipReg,{"M211","T024AC"})	
AADD(aTipReg,{"M220","T024AD"})	
AADD(aTipReg,{"M225","T024AE"})	
AADD(aTipReg,{"M230","T024AF"})
AADD(aTipReg,{"M300","T060"})
AADD(aTipReg,{"M410","T062"})
AADD(aTipReg,{"M500","T023"})	
AADD(aTipReg,{"M505","T023AA"})	
AADD(aTipReg,{"M510","T023AB"})	
AADD(aTipReg,{"M515","T023AC"})	
AADD(aTipReg,{"M600","T024"})	
AADD(aTipReg,{"M605","T024AA"})	
AADD(aTipReg,{"M610","T024AB"})	
AADD(aTipReg,{"M611","T024AC"})	
AADD(aTipReg,{"M620","T024AD"})	
AADD(aTipReg,{"M625","T024AE"})	
AADD(aTipReg,{"M630","T024AFF"})	
AADD(aTipReg,{"M700","T060"})	
AADD(aTipReg,{"M810","T062"})
	
AADD(aTipReg,{"P100","T082"})
AADD(aTipReg,{"P110","T082AA"})
AADD(aTipReg,{"P199","T082AB"})
AADD(aTipReg,{"P200","T083"})
AADD(aTipReg,{"P210","T083AA"})

AADD(aTipReg,{"1300","T071"})
AADD(aTipReg,{"1700","T071"})

Return aTipReg 	

//-------------------------------------------------------------------
/*/{Protheus.doc} PriExeReg

Retorna um array para controle da criação do arquivo TXT do registro gerado

@Return array

@author Mauro A. Gonçalves
@since  09/08/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function PriExeReg()
Local aPriExeReg := {}

AADD(aPriExeReg,{"T001",.F.})	
AADD(aPriExeReg,{"T013",.T.})
AADD(aPriExeReg,{"T015",.T.})
AADD(aPriExeReg,{"T023",.T.})	
AADD(aPriExeReg,{"T024",.T.})	
AADD(aPriExeReg,{"T033",.T.})
AADD(aPriExeReg,{"T034",.T.})	
AADD(aPriExeReg,{"T035",.T.})	
AADD(aPriExeReg,{"T060",.T.})
AADD(aPriExeReg,{"T062",.T.})
AADD(aPriExeReg,{"T065",.T.})
AADD(aPriExeReg,{"T068",.T.})	
AADD(aPriExeReg,{"T071",.T.})
AADD(aPriExeReg,{"T075",.T.})	
AADD(aPriExeReg,{"T080",.T.})
AADD(aPriExeReg,{"T082",.T.})
AADD(aPriExeReg,{"T083",.T.})
AADD(aPriExeReg,{"T084",.T.})
AADD(aPriExeReg,{"T085",.T.})  
AADD(aPriExeReg,{"T086",.T.})

Return aPriExeReg

Static Function RegT001AF(aRegs,cAliasQry)

	Local aCamposInt 	:= {}
	Local aInfoCmp	:= {}
	Local aAreaAtu	:= GetArea()
	Local nI,nY 		:= 0
	Local cConteudo	:= ""
	
	dbSelectArea("SF3") 
	SF3->(dbSetOrder(4)) 
	
	aCamposInt := xGetCmpGnre((cAliasQry)->F6_EST,(cAliasQry)->F6_CODREC)
	
	For nI := 1 To Len(aCamposInt)
	
		For nY := 2 To Len(aCamposInt[nI])
			cConteudo := xRetInfCmp(aCamposInt[nI][nY][2],cAliasQry)
			If !Empty(AllTrim(cConteudo)) .Or. aCamposInt[nI][nY][4] //Só devo enviar os campos não vazios ou obrigatórios.
				aAdd(aRegs	,{"T001AF";
							,aCamposInt[nI][nY][1];
							,aCamposInt[nI][nY][3];
							,cConteudo;
					 })	 
			EndIf
		Next nY
		
	Next nI
	
	RestArea(aAreaAtu)

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} xGetCmpGnre

Determina quais os campos extras deverão ser gerados para a GNRE de acordo
com a UF e o Código de Receita.


@Param cEstado -> UF do Destinatário
@Param cCodRec -> Codigo da Receita

@Return aCodsRec -> Codigo de Receita e Campos extras da UF

@author Evandro dos Santos O. Teixeira
@since  07/1/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function xGetCmpGnre(cEstado,cCodRec)
	
	Local aCodxEst 	:= {}
	Local oHash 		:= Nil 
	Local aCodsRec 	:= {}
	Local cChave		:= ""
	
	/*
	
	De/Para Campos Internos x Campos Extras
	Os Campos Internos foram criados para agrupar os campos extras que tinham vários códigos
	com a mesma finalidade.
	
	
	01 		Chave de Acesso Nfe								009;012;017;027;030;036;047;076;080;083;084;086;087;101						
	02		Nome do Remetente									024						
	03		Cnpj Remetente									025						
	04		Nro da Nota Fiscal								026						
	05		Obs 1												068						
	06		Obs 2 												069						
	07		Informação Complementar							010;045;056;061;062;065;071;073						
	08		Chave de Acesso Cte								074;078;079;089;095;098;100						
	09		Manifesto de Carga								014						
	10		Informações Complementares 2					57						
	11		Informações Complementares 3					58						
	12		Detalhes da Receita								082						
	13		Observações										004;011;013;072						
	14		Nota Fiscal/Outros								081						
	15		Saida de Mercadoria								050						
	16		Data do desembaraço								052						
	17		Conhecimento de Transporte Internacional		053						
	18		Protocolo TED de Transmissao do Sintegra		054						
	19		Justificativa										055						
	20		GUIAST												048						
	21		Chave de Acesso da NFe ou do CTe				088;092;094;099;102;077						
	22		Data de Emissão da NF							016		
					
	*/
	
	If Type("oHashCache") == "U" .Or. oHashCache == Nil 
	
		/*+---------------------------------------------------------+
		  | * Estrutura do arrray aCodxExt                          |
		  | aCodxEst[n] - Estado + Codigo da Receita (chave)        |
		  | aCodxEst[n][y][1] - Codigo do Campo Extra				    |
		  | aCodxEst[n][y][2] - Codigo do Campo Interno			    |
		  | aCodxEst[n][y][3] - Tipo do campo						    |
		  | aCodxEst[n][y][4] - Determina se o campo é Obrigatório  |
		  +---------------------------------------------------------+*/ 	
	
		aAdd(aCodxEst,{"AC100030",{"011","02","T",.F.},{"012","03","T",.F.},{"026","04","T",.F.}})
		aAdd(aCodxEst,{"AC100048",{"068","05","T",.F.},{"069","06","T",.F.}})
		aAdd(aCodxEst,{"AC100099",{"076","01","T",.T.},{"068","05","T",.F.},{"069","06","T",.F.}})
		aAdd(aCodxEst,{"AC100102",{"076","01","T",.T.},{"068","05","T",.F.}})
		aAdd(aCodxEst,{"AC100110",{"068","05","T",.F.}})
		
		aAdd(aCodxEst,{"AL100013",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100030",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100048",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100099",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100102",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100110",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100021",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100056",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100080",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100129",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL100137",{"065","07","T",.F.}})
		aAdd(aCodxEst,{"AL600016",{"065","07","T",.F.}})
		
		aAdd(aCodxEst,{"AM100030",{"014","09","N",.F.},{"095","08","T",.T.}})
		aAdd(aCodxEst,{"AM100048",{"012","01","T",.T.},{"013","13","T",.F.}})
		aAdd(aCodxEst,{"AM100099",{"012","01","T",.F.}})
		aAdd(aCodxEst,{"AM100102",{"013","13","T",.F.}})

		aAdd(aCodxEst,{"AP100099",{"047","01","T",.F.}})
		aAdd(aCodxEst,{"AP100102",{"047","01","T",.T.}})
		
		aAdd(aCodxEst,{"BA100030",{"081","14","T",.T.}})
		aAdd(aCodxEst,{"BA100102",{"086","01","T",.T.}})
		aAdd(aCodxEst,{"BA100129",{"086","01","T",.F.}})

		aAdd(aCodxEst,{"CE100048",{"048","20","N",.F.}})
		aAdd(aCodxEst,{"CE100056",{"053","16","D",.F.}})
		aAdd(aCodxEst,{"CE100099",{"050","15","D",.F.}})
		aAdd(aCodxEst,{"CE100102",{"050","15","D",.F.}})
		aAdd(aCodxEst,{"CE100110",{"048","20","N",.F.}})
		aAdd(aCodxEst,{"CE100080",{"052","16","T",.F.}})
		aAdd(aCodxEst,{"CE100129",{"054","55","D",.F.},{"018","19","T",.F.}})
		aAdd(aCodxEst,{"CE100137",{"050","15","N",.F.}})
		aAdd(aCodxEst,{"CE100137",{"048","20","T",.F.}})

		aAdd(aCodxEst,{"GO100013",{"010","07","T",.F.}})
		aAdd(aCodxEst,{"GO100021",{"010","07","T",.F.}})
		aAdd(aCodxEst,{"GO100030",{"010","07","T",.F.}})
		aAdd(aCodxEst,{"GO100048",{"010","07","T",.F.}})
		aAdd(aCodxEst,{"GO100056",{"010","07","T",.F.}})
		aAdd(aCodxEst,{"GO100099",{"102","21","T",.T.}})
		aAdd(aCodxEst,{"GO100102",{"010","07","T",.F.},{"102","21","T",.T.}})
		aAdd(aCodxEst,{"GO100110",{"010","07","T",.F.}})	
		
		aAdd(aCodxEst,{"MG100013",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100021",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100030",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100048",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100056",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100064",{"045","07","T",.F.}})
		aAdd(aCodxEst,{"MG100080",{"045","07","T",.F.}})	
		aAdd(aCodxEst,{"MG100099",{"045","07","T",.F.}})	
		aAdd(aCodxEst,{"MG600016",{"045","07","T",.F.}})
		
		aAdd(aCodxEst,{"MS100030",{"079","08","T",.F.}})
		aAdd(aCodxEst,{"MS100056",{"027","01","T",.T.}})
		aAdd(aCodxEst,{"MS100099",{"027","01","T",.F.}})
		aAdd(aCodxEst,{"MS100102",{"088","27","T",.F.}})
		aAdd(aCodxEst,{"MS100129",{"088","27","T",.F.}})
									
		aAdd(aCodxEst,{"MT100099",{"016","22","D",.F.}})	
		aAdd(aCodxEst,{"MT100099",{"017","01","T",.F.}})
		aAdd(aCodxEst,{"MT100102",{"016","22","D",.F.}})
		aAdd(aCodxEst,{"MT100102",{"017","01","T",.T.}})
		aAdd(aCodxEst,{"MT100129",{"016","22","D",.F.}})
		aAdd(aCodxEst,{"MT100129",{"017","01","T",.T.}})
		
		aAdd(aCodxEst,{"PB100099",{"030","01","T",.T.}})
		aAdd(aCodxEst,{"PB100102",{"098","08","T",.T.}})
		aAdd(aCodxEst,{"PB100102",{"099","21","T",.T.}})
		aAdd(aCodxEst,{"PB100129",{"030","01","T",.T.}})
		
		aAdd(aCodxEst,{"PE100013",{"004","13","T",.F.}})
		aAdd(aCodxEst,{"PE100080",{"004","13","T",.F.}})
		aAdd(aCodxEst,{"PE100099",{"009","01","T",.T.}})
		aAdd(aCodxEst,{"PE100102",{"092","21","T",.T.}})
		
		aAdd(aCodxEst,{"PI100013",{"011","13","T",.T.}})
		
		aAdd(aCodxEst,{"PR100056",{"056","07","T",.F.}})
		aAdd(aCodxEst,{"PR100056",{"057","10","T",.F.}})
		aAdd(aCodxEst,{"PR100056",{"058","11","T",.F.}})
		aAdd(aCodxEst,{"PR100099",{"056","07","T",.F.}})
		aAdd(aCodxEst,{"PR100099",{"057","23","T",.F.}})
		aAdd(aCodxEst,{"PR100102",{"056","07","T",.F.}})
		aAdd(aCodxEst,{"PR100102",{"057","10","T",.F.}})
		aAdd(aCodxEst,{"PR100102",{"087","01","T",.T.}})
		
		aAdd(aCodxEst,{"RN100013",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100021",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100030",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100048",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100056",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100080",{"061","07","T",.F.}})
		aAdd(aCodxEst,{"RN100099",{"061","07","T",.F.}})
		
		aAdd(aCodxEst,{"RO100030",{"089","08","T",.F.}})
		aAdd(aCodxEst,{"RO100099",{"083","01","T",.T.}})	
		aAdd(aCodxEst,{"RO100102",{"083","01","T",.T.}})		
		
		aAdd(aCodxEst,{"RR100013",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100021",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100030",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100048",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100056",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100080",{"036","01","T",.F.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100099",{"036","01","T",.T.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100102",{"036","01","T",.T.},{"071","07","T",.F.}})	
		aAdd(aCodxEst,{"RR100110",{"071","01","T",.F.}})

		aAdd(aCodxEst,{"RS100013",{"062","07","T",.F.}})	
		aAdd(aCodxEst,{"RS100021",{"062","07","T",.F.},{"082","25","T",.F.}})	
		aAdd(aCodxEst,{"RS100030",{"062","07","T",.F.},{"074","08","T",.F.}})	
		aAdd(aCodxEst,{"RS100048",{"062","07","T",.F.},{"082","25","T",.F.}})	
		aAdd(aCodxEst,{"RS100056",{"062","07","T",.F.}})	
		aAdd(aCodxEst,{"RS100064",{"062","07","T",.F.}})
		aAdd(aCodxEst,{"RS100072",{"062","07","T",.F.}})
		aAdd(aCodxEst,{"RS100080",{"062","07","T",.F.},{"082","12","T",.F.}})	
		aAdd(aCodxEst,{"RS100099",{"062","07","T",.T.},{"074","08","T",.T.}})	
		aAdd(aCodxEst,{"RS100102",{"062","07","T",.T.},{"074","08","T",.T.}})	
		aAdd(aCodxEst,{"RS100110",{"062","07","T",.F.}})
		aAdd(aCodxEst,{"RS100129",{"062","07","T",.F.},{"074","08","T",.T.}})
		aAdd(aCodxEst,{"RS100137",{"062","07","T",.F.},{"082","12","T",.F.}})
		aAdd(aCodxEst,{"RS150010",{"062","07","T",.F.}})
		aAdd(aCodxEst,{"RS500011",{"062","07","T",.F.}})
		aAdd(aCodxEst,{"RS600016",{"062","07","T",.F.},{"082","12","T",.F.}})
		
		aAdd(aCodxEst,{"SC100099",{"084","01","T",.T.}})
		aAdd(aCodxEst,{"SC100102",{"084","01","T",.T.}})
		
		aAdd(aCodxEst,{"SE100030",{"073","07","T",.F.}})
		aAdd(aCodxEst,{"SE100048",{"073","07","T",.F.},{"078","08","T",.F.}})
		aAdd(aCodxEst,{"SE100056",{"073","07","T",.F.}})
		aAdd(aCodxEst,{"SE100080",{"073","07","T",.F.}})
		aAdd(aCodxEst,{"SE100099",{"073","07","T",.F.},{"077","21","T",.T.}})
		aAdd(aCodxEst,{"SE100102",{"073","07","T",.F.},{"077","21","T",.T.}})
		aAdd(aCodxEst,{"SE100110",{"073","07","T",.F.}})
		aAdd(aCodxEst,{"SE100129",{"073","07","T",.F.},{"077","21","T",.T.}})
		aAdd(aCodxEst,{"SE100137",{"073","07","T",.F.}})
		
		aAdd(aCodxEst,{"TO100013",{"072","13","T",.F.}})
		aAdd(aCodxEst,{"TO100021",{"072","13","T",.F.}})
		aAdd(aCodxEst,{"TO100030",{"072","13","T",.F.}})
		aAdd(aCodxEst,{"TO100048",{"072","13","T",.T.}})
		aAdd(aCodxEst,{"TO100056",{"072","13","T",.F.}})
		aAdd(aCodxEst,{"TO100080",{"072","13","T",.F.}})
		aAdd(aCodxEst,{"TO100099",{"072","13","T",.T.},{"080","01","T",.T.}})
		aAdd(aCodxEst,{"TO100102",{"072","13","T",.T.},{"080","01","T",.F.}})
		aAdd(aCodxEst,{"TO100110",{"072","13","T",.T.}})
		aAdd(aCodxEst,{"TO100129",{"072","13","T",.T.},{"080","01","T",.F.}})
		aAdd(aCodxEst,{"TO100137",{"072","13","T",.T.}})

		oHash	:=	AToHM(aCodxEst,1,3)
		oHashCache = oHash
	Else
		oHash = oHashCache
	EndIf
	
	cChave := AllTrim(cEstado)+AllTrim(cCodRec)
	
	HMGet(oHash,cChave,@aCodsRec )
	
Return (aCodsRec)

//-------------------------------------------------------------------
/*/{Protheus.doc} xRetInfCmp

Retorna o conteudo do campo extra da GNRE de acordo com o código interno


@Param cCodInt -> Código Interno
@Param cAliasQry -> Alias da Query 

@Return aCodsRec -> Codigo de Receita e Campos extras da UF

@author Evandro dos Santos O. Teixeira
@since  07/1/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function xRetInfCmp(cCodInt,cAliasQry)

	Local cValCmp := ""
	
	If (cCodInt $ "01|08|15|21|22") .And. AllTrim(cCodInt) != "|"
		SF3->(dbSeek(xFilial("SF3")+(cAliasQry)->F6_CLIFOR+(cAliasQry)->F6_LOJA+(cAliasQry)->F6_DOC+(cAliasQry)->F6_SERIE))	
	EndIf
	
	If cCodInt $ "01|08|21" .And. AllTrim(cCodInt) != "|"
		Return SF3->F3_CHVNFE
	EndIf
	
	If cCodInt == "02"
		Return SM0->M0_NOMECOM
	EndIf	
	
	If cCodInt == "03"
		Return SM0->M0_M0_CGC
	EndIf	
	
	If cCodInt $ "04|14" .And. AllTrim(cCodInt) != "|"
		Return (cAliasQry)->F6_DOC
	EndIf	
	
	If cCodInt $ "05|07|13|19" .And. AllTrim(cCodInt) != "|"
		Return (cAliasQry)->F6_INF
	EndIf
	
	If cCodInt == "09" 
		Return (cAliasQry)->F6_DESCOMP
	EndIf
	
	If cCodInt == "15" 
		Return SF3->F3_ENTRADA
	EndIf
	
	If cCodInt == "22" 
		Return SF3->F3_EMISSAO
	EndIf	
		
Return cValCmp

//-------------------------------------------------------------------
/*/{Protheus.doc} gnreTpDoc

Retorna o Conteudo do campo tipo de documento 

@Param cCodRec -> Código de Receita
@Param cDocto -> Numero do Documento
@Param lSubTrib -> Determina se existe inscrição estadual no estado de destino
@Param cEspecie -> Espécie da Nota Fiscal
@Param cUF -> UF do Remetente
@Param cF6TpDoc -> Tipo do Documento (da tabela SF6) 

@Return aCodsRec -> Codigo de Receita e Campos extras da UF

@author Evandro dos Santos O. Teixeira
@since  07/1/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function gnreTpDoc(cCodRec,cDocto,lSubTrib,cEspecie,cUF,cF6TpDoc)


	cCodRec := AllTrim(cCodRec)
	cEspecie := AllTrim(cEspecie)

	If cCodRec == "100048" .And. lSubTrib .And. !Empty(cDocto)
		Return "10"
	EndIf
	
	If !(lSubTrib) .And. cCodRec == "100099" .And. !Empty(cEspecie)
		If cEspecie == "NFA"
			Return "01"
		EndIf
		If cEspecie $ "NF/SPED"
			Return "10"
		EndIf
		If cEspecie $ "CTR/CTE"
			Return "07"
		Else
			Return "00"
		EndIf
	EndIf
	
	If Alltrim(cCodRec)$"100056" 
		If !cUF $ "AC"  
			Return cF6TpDoc
		EndIf
	Else
		If !(cUF $"BA|PR" .And. cCodRec $ "100030/100013")
			If cEspecie$"CTR/CTE" .And. cCodRec$"100030" .And. cUF$"TO/SC"
				Return "10"
			Else
				Do Case
					Case cEspecie == "NFA"
						Return "01"
					Case cEspecie $ "NF/SPED"
						Return "10"
					Case cEspecie == "CA"
						Return "08"
					Case cEspecie $ "CTR/CTE"
						Return "07"
					Case cEspecie $ "NTST/NFCEE" .And. cCodRec $ "100013|100021" .And. !cUF $ "PI"
						Return "10"
					Case cCodRec == "100013" .And. cUF == "PI"
						Return "01"
					OtherWise
						Return "00"
				EndCase
			EndIf
		EndIf
	EndIf

Return ""


//-------------------------------------------------------------------
/*/{Protheus.doc} FCheckFilTaf

Tela de seleção de filiais onde o usuário pode ou não centralizar as infromações.  

lFilCentral -> Indica se o usuário selecionou a opção de CENTRALIZAR na Wizard
aLisFil     -> Array com as filiais selecionadas para processamento
lContinue   -> Retorno indicando se deve ou não presseguir com o processamento
 
@author Rodrigo Aguilar
@since  23/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FCheckFilTaf( lFilCentral, aLisFil, lContinue )

local cAlert    as string
local cWarning  as String
local cChvMsg   as string

local aColsEx   as array

local oGreen    as object
local oYellow   as object

local oDlg      as object

local oTHButton as object
local oTButton1 as object
local oTButton2 as object 

local oSay1     as object

local nlI 		  as numeric

local lDuplChv  as logical

Local oOk       := LoadBitmap( GetResources(), 'LBOK' )
Local oNOk      := LoadBitmap( GetResources(), 'LBNO' )

cAlert := 'Para a correta geração das obrigações acessórias é fundamental que exista somente uma filial cadastrada para cada combinação de'
cAlert += ' EMPRESA + CNPJ + Inscrição Estadual + Código do Município + Inscrição Municipal no TAF.' + chr(13) + chr(10) + chr(13) + chr(10)

if lFilCentral		
	cAlert += 'Nesta extração, a opção de CENTRALIZAÇÃO foi selecionada, e uma análise de todas as filiais vinculadas a empresa logada foi realizada, sugerindo se elas podem ou não ser centralizadas conforme quadro abaixo:'  + chr(13) + chr(10) + chr(13) + chr(10)
	cAlert += 'Neste modelo a filial logada (' + cFilAnt + ') será a centralizadora e de onde as apurações e totalizadores serão extraídos !'+ chr(13) + chr(10) + chr(13) + chr(10)
else
	cAlert += 'Nesta extração, a opção de NÃO CENTRALIZAÇÃO  foi selecionada, e uma análise de todas as filiais vinculadas a empresa logada foi realizada, sugerindo se elas podem ou não ser centralizadas conforme quadro abaixo:'  + chr(13) + chr(10) + chr(13) + chr(10)
	cAlert += 'Neste modelo as informações processadas serão extraídas separadamente, sem filial centralizadora !'
	
endif

aLisFil   := {}
aColsEx   := {}
lDuplChv  := .F.

ExtLoadGrid( @aColsEx, lFilCentral  )

oDlg := TDialog():New( 145, 0, 610, 660, 'Amarração de Filiais',,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oDlg:lEscClose := .F.					
		
	
	@05,10 To 225, 327 LABEL ( 'Selecione as filiais a serem processadas -  Empresa ' + cEmpAnt ) of oDlg  Pixel
   	
	oSay1 := TSay():New( 20, 20, { || cAlert }, oDlg, , ,,,,.T.,CLR_BLACK,CLR_WHITE,290,60)	
	
	@ 80,20 ListBox oQual Var cVarQ Fields HEADER '', 'Filial Protheus', 'Descrição', 'Sugestão de Extração', 'Dados da Filial Protheus' Size 300,125 on DblClick ( aColsEx[oQual:nAt,1] := !aColsEx[oQual:nAt,1] )  of oDlg Pixel
	
	oQual:SetArray(aColsEx)	
	oQual:bLine := { || { iif( aColsEx[oQual:nAt,1], oOk , oNOk ),aColsEx[oQual:nAt,2],aColsEx[oQual:nAt,5],aColsEx[oQual:nAt,3],aColsEx[oQual:nAt,4]}}
	
	oTHButton := THButton():New( 210, 100, 'Ajuda - Clique aqui para mais detalhes', oDlg,{|| ShellExecute( 'open', 'http://tdn.totvs.com/display/PROT/FIS0001_Extrator_Fiscal_x_TAF','','',1) },120,10,,'Ajuda') 
	oTButton1 := TButton ():New( 210, 225, 'Cancelar',    oDlg, { || lContinue := .F., oDlg:End() }, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
	oTButton2 := TButton ():New( 210, 270, 'Continuar' ,  oDlg, { || lContinue := .T., oDlg:End() }, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
	
oDlg:Activate(,,,.T.,{|| },,{|| } )

//Se o cliente clicou no botão continuar eu verifico se as seleções que ele escolheu estão de acordo
//com a regra
if lContinue

	cEnter    := chr(13) + chr(10)
	cAlert    := ''
	cFilAlert := ''
	
	for nlI := 1 to len ( aColsEx )
		if aColsEx[ nlI, 1 ]
			
			//Adiciono no array as filiais que serão processadas
			aadd( aLisFil, { .T., aColsEx[ nlI, 2 ], aColsEx[ nlI, 5 ] } )
			
			if Substring( aColsEx[ nlI, 3 ], 1, 11 ) == 'CENTRALIZAR'
				if !lFilCentral
					cAlert    := 'Existem filiais selecionadas (listadas abaixo) que SUGERIMOS serem extraída(s) COM CENTRALIZAÇÃO e estão sendo processadas como NÃO CENTRALIZADAS, prosseguir pode ocasionar erros na geração das obrigações acessórias no TAF.' + cEnter 
					cFilAlert +=  '- Código: ' + aColsEx[ nlI, 2 ] + ' |' + aColsEx[ nlI, 4 ] + cEnter
				endif
			else
				if lFilCentral
					cAlert := 'Existem filiais selecionadas (listadas abaixo) que SUGERIMOS serem extraída(s) SEM CENTRALIZAÇÃO e estão sendo processadas como CENTRALIZADAS, prosseguir pode ocasionar erros na geração das obrigações acessórias no TAF.' + cEnter
					cFilAlert +=  '- Código: ' + aColsEx[ nlI, 2 ] + ' |' + aColsEx[ nlI, 4 ] + cEnter
				endif
			endif
		endif	
	next
	
	if !empty( cAlert )
		cAlert := 'ATENÇÃO: ' + cAlert + cEnter + cFilAlert + cEnter + cEnter + 'Deseja Continuar ?'
		if Aviso( "Amarração de filiais Incorreta", cAlert, { "Continuar", "Cancelar" }, 3 ) == 2					
			lContinue := .F.
		endif
	endif
		
endif
	
Return ( aLisFil )

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtLoadGrid

Realizada a carga da GRID que será exibida em tela, amarrando as filiais do 
SIGAMAT conforme chave definida

@param aColsEx       - Array de retorno com as informações da GRID
        lFilCentral  - Indica se o usuário selecionou a opção de CENTRALIZAR filiais
              

@author Rodrigo Aguilar
@since  12/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExtLoadGrid( aColsEx, lFilCentral )

local nPos, nI := 0          

local aFilxTaf := {}

local aSM0Bkp := SM0->( getArea() )
 
local cCodFilLog := SM0->M0_CODFIL //Código da filial que o usuário esta logado
		
SM0->( dbGoTop() )
while SM0->( !eof() )
		
    //Dependendo da escolha do usuário na Wizard mostro todas as empresa e filiais em tela para seleção de processamento ou apenas
    //as filiais onde a chave seja igual a filial onde o cliente esta logado
	if cEmpAnt == SM0->M0_CODIGO 			
				
		//Validar a chave a ser considerada no TAF ( COD.EMPRESA + CNPJ + IE + CODMUN )	
		nPos := aScan( aFilxTaf, { |x| x[1] == alltrim( SM0->M0_CODIGO) .and. x[2] == alltrim( SM0->M0_CGC ) .and.;
									   x[3] ==  alltrim( SM0->M0_INSC ) .and. x[4] == alltrim( SM0->M0_CODMUN ) .and. x[6] == alltrim( SM0->M0_INSCM ) } ) 
		
		if nPos <= 0
								
			aadd( aFilxTaf, {  alltrim( SM0->M0_CODIGO ), alltrim( SM0->M0_CGC), alltrim( SM0->M0_INSC   ),;
							   alltrim( SM0->M0_CODMUN ), iif( lFilCentral, cCodFilLog, SM0->M0_CODFIL ), alltrim( SM0->M0_INSCM ) } )
			
			
			aadd( aColsEx, { .F., SM0->M0_CODFIL, 'NÃO CENTRALIZAR as informações desta filial', (' CNPJ: ' + SM0->M0_CGC + '| IE: ' + SM0->M0_INSC + '| CODMUN: ' + SM0->M0_CODMUN + '| IM: ' + SM0->M0_INSCM ), SM0->M0_FILIAL } )						
							 
		else		                                                                            
			
			aColsEx[ nPos, 3 ] := 'CENTRALIZAR as informações desta filial'
			
			aadd( aColsEx, { .F., SM0->M0_CODFIL, 'CENTRALIZAR as informações desta filial', (' CNPJ: ' + SM0->M0_CGC + '| IE: ' + SM0->M0_INSC + '| CODMUN: ' + SM0->M0_CODMUN + '| IM: ' + SM0->M0_INSCM ), SM0->M0_FILIAL } )
																		 			
		endif 	
	endif	
	SM0->( dbSkip() )
	
enddo                
                       
RestArea( aSM0Bkp ) 

Return
