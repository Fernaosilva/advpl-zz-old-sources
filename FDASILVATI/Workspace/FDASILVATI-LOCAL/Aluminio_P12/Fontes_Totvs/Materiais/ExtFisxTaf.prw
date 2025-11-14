#Include "Protheus.ch"
#Include "TOPCONN.ch"
#Include "RwMake.ch"
#INCLUDE "FILEIO.CH"

#DEFINE cST1TAB	 "TAFST1"	// Nome DEFINIDO da tabela compartilhada no dominio do ERP
#DEFINE cST2TAB	 "TAFST2"	// Nome DEFINIDO da tabela compartilhada no dominio do TAF
#DEFINE cTAFXERP "TAFXERP"	// Nome DEFINIDO da tabela de controle de integrações ( TICKET )

// ==============================================
// VERSÃO DEMA - CHG - MELHORIA PERFORMANCE *** 
// ==============================================  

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

Begin Transaction

ExtFisxTaf(aDocSFT)

End Transaction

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

// Demetrio - Apagar - Apenas para testes 
Private cHorIni := "" 


Private oProcess := Nil
Private cTafKeyOld := ""
Private cInc := "000001"
Private lDocSFT    := !Empty(aDocSFT)
Private cEntSaiSFT := Iif( !Empty(aDocSFT) , aDocSFT[5] , "" )
Private lIntTAF    := FindFunction("TAFExstInt") .AND. TAFExstInt() // Verifica Intergacao NATIVA Protheus x TAF
Private lGeraST2TAF:= lDocSFT .And. lIntTAF .And. IsBlind()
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
If lJob .or. ExtCriaWz( cNomWiz, cNomeAnt )
	If !lJob
		oProcess := FisProgress():New( { || ExtProc( cNomWiz, @oProcess, aWizard, lJob, aFilJob, aLayJob ) }, "Processando Extrator...", .T. ) // STR0001 - "Processando Extrator..."
		oProcess:Activate()
	Else
		MsgJobExt( "Processando Extrator..." )
		ExtProc( cNomWiz, @oProcess, aWizard, lJob, aFilJob, aLayJob )
		MsgJobExt( "Fim do processamento..." )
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

Local aLivros 	  := {}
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
Local aLanCDA2		 := {}
Local aInfRgE313	 := {}	

Local cQryVer		 := 'select first 1 dbinfo("version", "full") as ver from systables' // Query específica para obter versão do Informix 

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
If !lJob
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realizo a Verificacao das Filiais Selecionadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "1" $ aWizard[1][05]
	aLisFil  :=	Iif( lJob, aFilJob, MatFilCalc(.T.) )
	If Empty( aLisFil )
		If lJob
			MsgJobExt( "Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente." )
		Else
			MsgAlert( OemToAnsi( "Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente." ) ) // STR0004 - "Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."
		EndIf
		Aadd( aFilSel, Alltrim( cFilAnt ) )
	Else
		If Len( aLisFil ) > 0
			For nFil := 1 To Len( aLisFil )
				If ( aLisFil[nFil,1] )
					Aadd( aFilSel, Alltrim( aLisFil[nFil,2] ) )
				EndIf
			Next
		EndIf
	EndIf
Else
	Aadd( aFilSel, Alltrim( cFilAnt ) )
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
	EndIf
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
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T001AH"}) > 0),cMsgLay + "T001AH - REC. BRUTA MENSAL RATEIO CRED. " + CRLF , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T004"}) > 0),	cMsgLay + "T004 - REG AP CONTRIB PREV REC BRUTA	    " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T030"}) > 0),  cMsgLay + "T030 - DEMAIS DOCS NAO VINCULADOS		" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T031"}) > 0),	cMsgLay + "T031 - BENS INCORP ATIVO IMOBILIZADO  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T032"}) > 0),	cMsgLay + "T032 - BENS INCORP. ATIVO IMOBILIZADO	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T034"}) > 0),	cMsgLay + "T034 - CONTRIBUICAO RETIDA NA FONTE   	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T035"}) > 0),	cMsgLay + "T035 - DEDUCOES DIVERSAS              	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T037"}) > 0),	cMsgLay + "T037 - CREDITO PRES ESTOQUE ABERTURA  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T045"}) > 0),	cMsgLay + "T045 - BLOCO K PERÍODO APURAÇÃO ICMS/IPI " + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T050"}) > 0),	cMsgLay + "T050 - CRED.ICMS SOBRE ATIVO PERMAN.  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T065"}) > 0),	cMsgLay + "T065 - CONTR.CRD PIS/PASEP/COFINS     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T067"}) > 0),	cMsgLay + "T067 - CONTROLE DOS CREDITOS FISCAIS  	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T072"}) > 0),	cMsgLay + "T072 - INFO SOBRE VALORES AGREGADOS   	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T073"}) > 0),	cMsgLay + "T073 - TOTAIS OPER CARTAO DE CRED/DEB 	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T079"}) > 0),	cMsgLay + "T079 - INVENTARIO                     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T082"}) > 0),	cMsgLay + "T082 - CONTRIB PREV RECEITA BRUTA     	" + CRLF  , cMsgLay )
			cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T083"}) > 0),	cMsgLay + "T083 - CONS. CONTR. PREV. REC. BRUTA  	" + CRLF  , cMsgLay )
			cMsgLay := Substr(cMsgLay, 1, Len(cMsgLay) - 1)//Retira a última vírgula que ficou armazenada.
			
			If Aviso("Atenção!","Os layouts listados abaixo devem ser gerados de acordo com um " +;
					"período fiscal de um mês." + CRLF + "Deseja continuar? " + CRLF + CRLF + cMsgLay , {"Sim","Não"}, 3 ) = 2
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
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monto string com os Layouts que devem ser gerados de forma decendial, quinzenal ou mensal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLayTaf := RetLayTAF("2")
	For nX := 1 to Len(aLayTaf)
		cLayOutros += aLayTaf[nX] + "|"
	Next nX
	
	//Os layouts verificados abaixo devem ser gerados de acordo com um período fiscal para fins de geração do SPED.
	//Caso um ou mais deles esteja selecionado mostra mensagem ao usuário questionando se ele deseja prosseguir
	If	!lJob .and. ((!lDefLayout) .Or. (aScan(aLaySel, {|x| x $ cLayOutros}) > 0))
		//Prepara mensagem para informar ao usuário quais layouts estão influenciando na geração do arquivo.
		cMsgLay := ""
		cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T020"}) > 0), cMsgLay + " ICMS," , cMsgLay )
		cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T021"}) > 0), cMsgLay + " ICMS - ST," , cMsgLay)
		cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T022"}) > 0), cMsgLay + " IPI," , cMsgLay )
		cMsgLay := Iif((!lDefLayout) .Or.(aScan(aLaySel, {|x| x == "T051"}) > 0), cMsgLay + " ICMS DIFAL/FECP," , cMsgLay )
		cMsgLay := Substr(cMsgLay, 1, Len(cMsgLay) - 1) //Retira a última vírgula que ficou armazenada.
		
		If Aviso("Atenção!","O período de geração do arquivo deve estar de acordo com o período de apuração de " +;
				cMsgLay + "." + CRLF + "Deseja continuar?" , {"Sim","Não"}, 3 ) = 2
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
	
	If cTpSaida == "1" //"1-TXT MILE"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Crio o arquivo final para consolidacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxtTot	:= Iif(!lJob, cDir + AllTrim(aWizard[1][2]), cFileDest )
		nHdlTot :=  MsFCreate( cTxtTot )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento serao gerados os registro de acordo com o LAYOUT TAF,³
	//³os registros serao gerados de forma INDEPENTENTE e gravados        ³
	//³dentro da Pasta na System, ao final do processamento   			  ³
	//³estes arquivos serao unificados.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFil := 1 To Len( aFilSel )
		
		cFilAnt := aFilSel[ nFil ]
		
		If !lJob
			oProcess:Set1Progress( 28 )
			oProcess:Set2Progress( 28 )
			oProcess:Inc1Progress( "Gerando Arquivo Magnético - Filial " + cFilAnt )//STR0006	"Gerando Arquivo Magnético - Filial "
		Else
			MsgJobExt( "Gerando Arquivo Magnético - Filial " + cFilAnt )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chamada da Funcao que carrega todas as validacoes de dicionario³
		//³necessarias para o processamento da rotina                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TAFLoadDic()

		If cTpSaida == "1" //"1-TXT MILE"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realizando a criacao dos Diretorios na Root Path³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FCrDirSys( aWizard, @cDirSystem, lJob )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para quando ocorre algum erro na criacao dos diretorios no³
			//³System                                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( cDirSystem )
				Exit
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para a extensao do arquivo destino³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Upper( Right( Alltrim( cTxtTot ), 4 ) ) <> ".TXT"
				cTxtTot := ( cTxtTot + ".TXT" )
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se bloco K foi selecionado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lBlocoK  := IIf( aScan(aLaySel, {|x| x == "T045"}) > 0 , .T. , .F. )

		If lJob
			MsgJobExt( "Gerando Registro " + "T001..." )
		Else
			oProcess:Inc1Progress()
			oProcess:Inc2Progress( "Gerando Registro " + "T001..." ) //"Gerando Registro "
		EndIf
		
		RegT001( aWizard, cDirSystem, aArqGer )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AB"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AB..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AB..." )	// "Gerando Registro "
			EndIf
			RegT001AB( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AC"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AC..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AC..." )
			EndIf
			RegT001AC( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AD"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AD..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AD..." )
			EndIf
			RegT001AD( aWizard, cDirSystem, aArqGer )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AE"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AE..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AE..." )
			EndIf
			RegT001AE( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AH"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AH..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AH..." )
			EndIf
			RegT001AH( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AK"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AK..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AK..." )
			EndIf
			RegT001AK( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T001AL"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T001AL..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T001AL..." )
			EndIf
			RegT001AL( aWizard, cDirSystem, aArqGer )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle do cancelamento da rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lJob .and. oProcess:Cancel()
			Exit
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T002"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T002..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T002..." )
			EndIf
			RegT002( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T003"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T003..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T003..." )
			EndIf
						
			RegT003( aWizard, cDirSystem, aArqGer, aLaySel, @nHdlT003, lBlocoK, aParticip)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava todo os produtos no TXT se bloco K não estiver selecionado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lBlocoK
				For nI := 1 to Len(aParticip)
					FConcTxt( aParticip[nI], nHdlT003 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
				Next nI			
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Libero Handle do Arquivo  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "1" .AND. !lBlocoK
				FClose( nHdlT003 )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T005"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T005..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T005..." )
			EndIf
			RegT005( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T007"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T021"}) > 0) .Or.;
			(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T007..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T007..." )
			EndIf
		
			RegT007( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, @nHdlT007, lBlocoK, aProdutos)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava todo os produtos no TXT se bloco K não estiver selecionado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lBlocoK
				For nI := 1 to Len(aProdutos)
					FConcTxt( aProdutos[nI], nHdlT007 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpSaida == "2"
						FConcST1()
					EndIf
				Next nI			
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Libero Handle do Arquivo  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "1" .AND. !lBlocoK
				FClose( nHdlT007 )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T009"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T009..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T009..." )
			EndIf
			RegT009( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T010"}) > 0 .Or.;
			(aScan(aLaySel, {|x| x == "T020"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T010..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T010..." )
			EndIf
			RegT010( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T011"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T011..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T011..." )
			EndIf
			RegT011( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		//Os layouts TAFA029, TAFA063 e TAFA188 são dependentes do TAFA062, portanto todos são gerados quando ao menos um deles estiver selecionado.
		If	(!lDefLayout) .Or. (aScan(aLaySel, {|x| x == "T013"}) > 0) .Or.;
				(aScan(aLaySel, {|x| x == "T012"}) > 0) .Or.;
				(aScan(aLaySel, {|x| x == "T021"}) > 0) .or.;
				(aScan(aLaySel, {|x| x == "T022"}) > 0) .or.;
				(aScan(aLaySel, {|x| x == "T051"}) > 0)
			
			If lJob
				MsgJobExt( "Gerando Registro " + "T013..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T013..." )
			EndIf
			
			
			// ---------------------------------------------------------------------
			// Demetrio - 21/10/2014 
			// Chamada da funcao T013
			If !lJob .Or. lDocSFT
				cNotaDe 	:= AllTrim(aWizard[1][11])
				cNotaAte 	:= AllTrim(aWizard[1][12])
				If lDocSFT
					aEntSai		:= {cEntSaiSFT} // Array para controle de entrada e Saida
				Endif
			EndIf
			
			// --------------------------------------------------------------------------------
			// Demetrio Fontes De Los Rios - 23/10/2014 
			// Processa primeiro Entradas e depois Saídas para utilização exata do indice.
			//If lMultiThr
			//	oMTProc:Start(cFunction)
			//EndIf 
			
			cHorIni := Time()
				
			For nCont := 1 To Len(aEntSai)
			
				// ----------------------------------------
				// Multi-thread - T013   
				If lMultiThr

					// -------------------------------------------------------------------
					// Preparação para as threads 
					aThreads := FPrepT013( nQtdThr , aWizard, cNotaDe , cNotaAte , aEntSai[nCont], @cQueryMT , cBanco, @cConcat)
				
					//-------------------------------- -------------------------
					//Verifica se existe dois ou mais registros por Thread 
					lRegXThr := Iif ( (aThreads[nQtdThr][3] / nQtdThr) < 1, .F., .T. )
				
				EndIf
				
				//------------------------------------------------------------------------------------------------
				//Denis R. de Oliveira 22/06/2015
				//A geração do registro T013 foi alterada, devido problemas na geração do arquivo e performance,
				//o registro será executado em multThread somente quando houver um ou mais registros por Thread 			
				//------------------------------------------------------------------------------------------------
				If lRegXThr
					
					Sleep(2500)

					For nX := 1 To nQtdThr
	
						// ------------------------------------------
						// Controle das Threads
						cJobCtr := "_Ext"+aEntSai[nCont]+AllTrim(StrZero(nX,2))
						PutGlbValue( cJobCtr , "0" )
						GlbUnLock()
						
						aAdd(aJobControl,cJobCtr )
             		   	
             		    oMTProc:Go( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout , cNotaDe , cNotaAte ,; 
             		   				{ aEntSai[nCont]	, .T. , aThreads[nX] , cQueryMT, cConcat, cTpSaida, cJobCtr , StrZero( nX , 4 ) + aEntSai[ nCont ],@aRegT022AB, @aVlrMovST, @aIcmPago, @aLanCDA2, @aInfRgE313  }  )
             		   	
             		   	cTxtSys      	:= cDirSystem + IIf(isSrvUnix(),"/","\") + "T013" + StrZero( nX , 4 ) + aEntSai[ nCont ] + ".TXT"
						
						//DEVE ESTAR FORA DA FUNÇÃO POR SE TRATAR DE MULT THREAD
						Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.  		   		   		 
   		   		   		   				
   		   				Sleep(1000)
   		   				
					Next nX 
				// ----------------------------------------
				// Monothread 
				Else 	
				
					&cFunction.( 		aWizard, cDirSystem, @aArqGer, aLaySel, lDefLayout , cNotaDe , cNotaAte,;
             					{ 	aEntSai[nCont]	, .F. , 0 , "" , "" , cTpSaida, "" } )             		   				
             		   								
				EndIf 		
				
			Next nCont

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T030"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T030..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T030..." )
			EndIf
			RegT030( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T031"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T031..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T031..." )
			EndIf
			RegT031( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T032"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T032..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T032..." )
			EndIf
			RegT032( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T034"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T034..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T034..." )
			EndIf
			RegT034( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T035"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T035..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T035..." )
			EndIf
			RegT035( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T037"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T037..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T037..." )
			EndIf
			RegT037( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T045"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T045..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T045..." )
			EndIf
			ExtT045(aWizard, cDirSystem, aArqGer,aLaySel, lDefLayout, @nHdlT003, @nHdlT007, aProdutos, aParticip)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T050"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T050..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T050..." )
			EndIf
			RegT050( aWizard, cDirSystem, aArqGer,!lDefLayout )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T065"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T065..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T065..." )
			EndIf
			RegT065( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T066"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T066..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T066..." )
			EndIf
			RegT066( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T067"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T067..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T067..." )
			EndIf
			RegT067( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T072"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T072..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T072..." )
			EndIf
			RegT072( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T073"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T073..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T073..." )
			EndIf
			RegT073( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T078"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T078..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T078..." )
			EndIf
			RegT078( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T079"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T079..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T079..." )
			EndIf
			RegT079( aWizard, cDirSystem, aArqGer )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle do cancelamento da rotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob .and. oProcess:Cancel()
				Exit
			EndIf
		EndIf
		
		If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T082"}) > 0
			If lJob
				MsgJobExt( "Gerando Registro " + "T082..." )
			Else
				oProcess:Inc1Progress()
				oProcess:Inc2Progress( "Gerando Registro " + "T082..." )
			EndIf
			// Demetrio - B5_VERIND 
			RegT082( aWizard, cDirSystem, aArqGer,aLaySel, lDefLayout )
		EndIf
		
		//----------------------------------------------------------------------------
		//Realiza a busca dos valores referentes a apuração de ICMS e IPI do Protheus
		//---------------------------------------------------------------------------- 
		cTxtSys := cDirSystem + cBarra
		ExtIcmIpi( @aArqGer, cTxtSys, aWizard, @aRegT022AB, aVlrMovST, aIcmPago, aLanCDA2, cTpSaida, lJob, lDefLayout, aLaySel, aInfRgE313 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Consolidação dos arquivos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "1" //"1-TXT MILE"
	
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
					
					//Garanto que seja colocado no arquivo apenas os txt que foram gerados nesse ultimo processamento.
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
	
	If cTpSaida == "1" //"1-TXT MILE"				
		FClose(nHdlTot)
	EndIF	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volto para a filial Original da Rotina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := cFilBkp
	
EndIf


// ----------------------------------
// Demetrio Fontes De Los Rios
// Mata as threads 
If lMultiThr

	For nContJob := 1 To Len( aJobControl )
		// Informacoes do semaforo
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle do cancelamento da rotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lJob
	MsgJobExt( "Processamento Finalizado!" )
Else
	If oProcess:Cancel()
		oProcess:Inc1Progress( "Processamento Cancelado pelo usuário!" ) //STR0008
		oProcess:Inc2Progress( "Processamento Cancelado pelo usuário!" ) //STR0008
		MsgAlert( "Processamento Cancelado pelo usuário!" )  //STR0008 "Processamento Cancelado pelo usuário!"
	Else
		oProcess:Inc1Progress( "Arquivo Gerado com Sucesso!"  )//STR0009
		oProcess:Inc2Progress( "Arquivo Gerado com Sucesso!"  )//STR0009
		MsgAlert( "Processamento Finalizado!"  ) //STR0009 - "Arquivo Gerado com Sucesso!"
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

DbSelectArea("C1E")    
C1E->(DbSetOrder(1))

DbSelectArea("C1F")    
C1F->(DbSetOrder(1))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

If lIntTAF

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
	Aadd( aRegs, {  cReg, allTrim( cEmpAnt ) + allTrim( cFilAnt ), "", "", "" } )
	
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
cWhere2 	:= " SF6.F6_NUMPROC <> '' AND SF6.D_E_L_E_T_ = '' "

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
Local cCodMun	:= ""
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
	
	cCodMun := Desc2Cod((cAliasQry)->DA3_MUNPLA)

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
				
				If !Empty(cCodMun)
					If C07->( MsSeek( xFilial("C07") + C0Q->C0Q_CODMUN ) )
						If C07->C07_CODIGO == PadR( cCodMun , TAMSX3("C07_CODIGO")[1])
							lGeraT1AC := .F.
						EndIf
					EndIf
				Else
					lGeraT1AC := .F.
				EndIf
				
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
		
		If !Empty(cCodMun)
			aRegs := {}
			(cAliasQry)->( Aadd( aRegs, {  cReg,;
			DA3_COD,;
			DA3_PLACA,;
			DA3_ESTPLA,;
			AllTrim(cCodMun),;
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

Local aRegs      := {}
Local cSelect	 := ""
Local cFrom 	 := ""
Local cWhere 	 := ""
Local cCodProd   := ""
Local cReg       := "T001AE"
Local cTxtSys    := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	 := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cAliasQry  := GetNextAlias()
Local cMesRefIni := Substr( DToS( aWizard[1][3] ), 5, 2 )
Local cMesRefFim := Substr( DToS( aWizard[1][4] ), 5, 2 )
Local cAnoRefIni := Substr( DToS( aWizard[1][3] ), 1, 4 )
Local cAnoRefFim := Substr( DToS( aWizard[1][4] ), 1, 4 )
Local cCodPart   := ""
Local cFilialTAF := IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C0R" ) , "" )
Local lGeraT1AE  := .T.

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

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//-----------------------------
//Montando a Estrutura da Query
//-----------------------------
cSelect += "F6_NUMERO, F6_EST, F6_CODREC, F6_DOCOR, F6_MESREF, F6_ANOREF, F6_REF, F6_VALOR, F6_ATMON , F6_JUROS, F6_MULTA, "
cSelect += "F6_AUTENT, F6_DTVENC, F6_DTPAGTO, F6_CODPROD, F6_NUMCONV, F6_CLIFOR, F6_DESCOMP, F6_BANCO, F6_AGENCIA, F6_OPERNF, F6_LOJA, F6_TIPODOC, "
cSelect += "F6_NUMPROC, F6_INDPROC, F6_COBREC, F6_TIPOIMP "


cFrom   += 	RetSqlName( "SF6" ) + " SF6 "

cWhere  += "( F6_MESREF >= " + cMesRefIni + " AND F6_MESREF <= " + cMesRefFim + " ) AND "
cWhere  += "( F6_ANOREF >= " + cAnoRefIni + " AND F6_ANOREF <= " + cAnoRefFim + " ) AND "
cWhere  += "SF6.D_E_L_E_T_ = '' AND F6_FILIAL = '" + xFilial( "SF6" ) + "'"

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
	
	If lIntTAF
	
		lGeraT1AE := .T.
		
		//-------------------------------------------------------------------
		//Verifica se no TAF o registro existe e não ha alteracoes. 
		//Caso exista e nao haja alteracoes nos campos,NAO geramos  
		//o registro na TAFST1 para a integracao.                   
		//-------------------------------------------------------------------
		If C0R->( MsSeek( cFilialTAF+"1"+PadR( UPPER((cAliasQry)->F6_NUMERO) , TAMSX3("C0R_NUMDA")[1] )) )
			
			If C0R->C0R_DOCORI == PadR((cAliasQry)->F6_DOCOR , TAMSX3("C0R_DOCORI")[1]) .And. ;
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
			   C0R->C0R_DESDOC == PadR( UPPER((cAliasQry)->F6_DESCOMP) , TAMSX3("C0R_DESDOC")[1]).And. ; 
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

				If !Empty((cAliasQry)->F6_BANCO)
					If C1V->( MsSeek( xFilial("C1V") + C0R->C0R_CODBAN) )
						If C1V->C1V_CODIGO == PadR((cAliasQry)->F6_BANCO, TAMSX3("C1V_CODIGO")[1])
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
		IIF((cAliasQry)->(F6_TIPOIMP)=="0","0","1") ,;
		F6_NUMERO,;
		F6_EST,;
		F6_CODREC,;
		"",;
		F6_DOCOR,;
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
		F6_BANCO,;
		F6_AGENCIA,;
		"",;
		"",;
		"",;
		"",;
		Iif(!F6_COBREC$"",F6_COBREC,"000"),;
		F6_NUMPROC,;
		F6_INDPROC } ) ) 
			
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
@Param lBlocoK    -> Indica se bloco K foi selecionado (parâmetro para bloco K)
@Param nHdlT003-> Random do arquivo T007(parâmetro para bloco K)
@Param aParticip  -> Array que sera preenchido com todos os produtos encontrados no T003
@Param cCdPart	  -> Código do produto a ser gerado(parâmetro para bloco K)

@Return ( Nil )

@author Rodrigo Aguilar
@since  20/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT003( aWizard, cDirSystem, aArqGer, aLaySel, nHdlT003, lBlocoK, aParticip, cCdPart )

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

Local cReg       := "T003"
Local cTxtSys    := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt    := IIf( nHdlT003 == 0, IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 ), nHdlT003 )

Local cMesRefIni := Substr( DToS( aWizard[1][3] ), 5, 2 )
Local cMesRefFim := Substr( DToS( aWizard[1][4] ), 5, 2 )
Local cAnoRefIni := Substr( DToS( aWizard[1][3] ), 1, 4 )
Local cAnoRefFim := Substr( DToS( aWizard[1][4] ), 1, 4 )
Local cDataDe    := DToS( aWizard[1][3] )
Local cDataAte   := DToS( aWizard[1][4] )
Local lBlocoK    := IIf( aScan(aLaySel, {|x| x == "T045"}) > 0 , .T. , .F. )
Local aRegs      := {}
Local cAliasQry  := GetNextAlias()
Local nCnt		 := Len(aParticip) + 1 

//LePrado
Local cSec := "01"

Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1H" ) , "" )
Local lGeraT003 := .T.

Default nHdlT003 := 0
Default lBlocoK     := IIf( aScan(aLaySel, {|x| x == "T045"}) > 0 , .T. , .F. )
Default aParticip   := {}
Default cCdPart     := ''

If !Empty(cCdPart)
	cClient  := IIf(Substr(Upper(cCdPart), 1, 1) == "C", Substr(cCdPart,2) , '')
	cFornec	 := IIf(Substr(Upper(cCdPart), 1, 1) == "F", Substr(cCdPart,2) , '')
EndIf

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

	BeginSql Alias cAliasQry
		SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, 
		A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA1.A1_COD 
			AND SF3.F3_LOJA=SA1.A1_LOJA 
			AND SF3.F3_CFO>'4' 
			AND SF3.F3_TIPO NOT IN('D','B') 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
		A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
		A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
		A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
		FROM %Table:SA2% SA2
		WHERE SA2.A2_FILIAL=%xFilial:SA2% AND SA2.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte%  
			AND SF3.F3_CLIEFOR=SA2.A2_COD 
			AND SF3.F3_LOJA=SA2.A2_LOJA 
			AND SF3.F3_CFO>'4' 
			AND SF3.F3_TIPO IN('D','B') 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, 
		A1_TEL TEL, A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF6% SF6 
			WHERE SF6.F6_FILIAL=%xFilial:SF6% 
			AND SF6.F6_EST=SA1.A1_EST
			AND SF6.F6_CLIFOR=SA1.A1_COD 
			AND SF6.F6_LOJA=SA1.A1_LOJA 
			AND SF6.F6_ANOREF>=%Exp:cAnoRefIni% 
			AND SF6.F6_ANOREF<=%Exp:cAnoRefFim% 
			AND SF6.F6_MESREF>=%Exp:cMesRefIni% 
			AND SF6.F6_MESREF>=%Exp:cMesRefFim% 
			AND SF6.%NotDel%)
		
		UNION
		SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, 	A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, 
		A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDD% CDD 
			ON CDD.CDD_FILIAL=SF3.F3_FILIAL 
			AND CDD.CDD_TPMOV=%Exp:'S'% 
			AND CDD.CDD_DOC=SF3.F3_NFISCAL 
			AND CDD.CDD_SERIE=SF3.F3_SERIE 
			AND CDD.CDD_CLIFOR=SF3.F3_CLIEFOR 
			AND CDD.CDD_LOJA=SF3.F3_LOJA 
			AND CDD.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.f3_cliefor=SA1.A1_COD 
			AND SF3.F3_LOJA=SA1.A1_LOJA 
			AND SF3.F3_CFO>'4' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, 
		A1_TEL TEL, A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDF% CDF 
			ON CDF.CDF_FILIAL=SF3.F3_FILIAL 
			AND CDF.CDF_TPMOV=%Exp:'S'% 
			AND CDF.CDF_SERIE=SF3.F3_SERIE 
			AND CDF.CDF_DOC=SF3.F3_NFISCAL 
			AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR 
			AND CDF.CDF_LOJA=SF3.F3_LOJA 
			AND CDF.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA1.A1_COD 
			AND SF3.F3_LOJA=SA1.A1_LOJA 
			AND SF3.F3_CFO>'4' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, 
		A1_TEL TEL, A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDF% CDF 
			ON CDF.CDF_FILIAL=SF3.F3_FILIAL 
			AND CDF.CDF_TPMOV=%Exp:'S'% 
			AND CDF.CDF_SERIE=SF3.F3_SERIE 
			AND CDF.CDF_DOC=SF3.F3_NFISCAL 
			AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR 
			AND CDF.CDF_LOJA=SF3.F3_LOJA 
			AND CDF.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.f3_cliefor=SA1.A1_COD 
			AND SF3.F3_LOJA=SA1.A1_LOJA 
			AND SF3.F3_CFO>'4' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
		A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
		A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
		A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
		FROM %Table:SA2% SA2
		WHERE SA2.A2_FILIAL=%xFilial:SA2% 
		AND SA2.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA2.A2_COD 
			AND SF3.F3_LOJA=SA2.A2_LOJA 
			AND SF3.F3_CFO<'5' 
			AND SF3.F3_TIPO NOT IN('D','B') 
			AND SF3.%NotDel%)
		
		UNION
		SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, 
		A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLI' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA1.A1_COD 
			AND SF3.F3_LOJA=SA1.A1_LOJA 
			AND SF3.F3_CFO <'5' 
			AND SF3.F3_TIPO IN('D','B') 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
		A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, 
		A2_END ENDER, A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, 
		A2_CEP CEP, A2_DDD DDD, A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, 
		A2_TIPO PESSOA, 'FOR' CLIFOR
		FROM %Table:SA2% SA2
		WHERE SA2.A2_FILIAL=%xFilial:SA2% 
		AND SA2.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDD% CDD 
			ON CDD.CDD_FILIAL=SF3.F3_FILIAL 
			AND CDD.CDD_TPMOV=%Exp:'E'% 
			AND CDD.CDD_SERIE=SF3.F3_SERIE 
			AND CDD.CDD_DOC=SF3.F3_NFISCAL 
			AND CDD.CDD_CLIFOR=SF3.F3_CLIEFOR 
			AND CDD.CDD_LOJA=SF3.F3_LOJA 
			AND CDD.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA2.A2_COD 
			AND SF3.F3_LOJA=SA2.A2_LOJA 
			AND SF3.F3_CFO <'5' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
		A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
		A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
		A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
		FROM %Table:SA2% SA2
		WHERE SA2.A2_FILIAL=%xFilial:SA2% 
		AND SA2.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDF% CDF 
			ON CDF.CDF_FILIAL=SF3.F3_FILIAL 
			AND CDF.CDF_TPMOV=%Exp:'E'% 
			AND CDF.CDF_SERIE=SF3.F3_SERIE 
			AND CDF.CDF_DOC=SF3.F3_NFISCAL 
			AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR 
			AND CDF.CDF_LOJA=SF3.F3_LOJA 
			AND CDF.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA2.A2_COD 
			AND SF3.F3_LOJA=SA2.A2_LOJA 
			AND SF3.F3_CFO <'5' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A2_FILIAL FILIAL, A2_COD COD, A2_LOJA LOJA, A2_NOME NOME, A2_CODPAIS PAIS, 
		A2_CGC CGC, A2_INSCR INSCR, A2_COD_MUN CODMUN, ' ' SUFRAMA, A2_END ENDER, 
		A2_COMPLEM COMPLEM, A2_BAIRRO BAIRRO, A2_EST EST, A2_CEP CEP, A2_DDD DDD, 
		A2_TEL TEL, A2_FAX FAX, A2_EMAIL EMAIL, A2_TIPO PESSOA, 'FOR' CLIFOR
		FROM %Table:SA2% SA2
		WHERE SA2.A2_FILIAL=%xFilial:SA2% 
		AND SA2.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:CDF% CDF 
			ON CDF.CDF_FILIAL=SF3.F3_FILIAL 
			AND CDF.CDF_TPMOV=%Exp:'E'% 
			AND CDF.CDF_SERIE=SF3.F3_SERIE 
			AND CDF.CDF_DOC=SF3.F3_NFISCAL 
			AND CDF.CDF_CLIFOR=SF3.F3_CLIEFOR 
			AND CDF.CDF_LOJA=SF3.F3_LOJA 
			AND CDF.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
			AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
			AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
			AND SF3.F3_CLIEFOR=SA2.A2_COD 
			AND SF3.F3_LOJA=SA2.A2_LOJA 
			AND SF3.F3_CFO<'5' 
			AND SF3.%NotDel%)
		
		UNION
		SELECT A4_FILIAL FILIAL, A4_COD COD, ' ' LOJA, A4_NOME NOME, A4_CODPAIS PAIS, 
		A4_CGC CGC, A4_INSEST INSCR, A4_COD_MUN CODMUN, A4_SUFRAMA SUFRAMA, 
		A4_END ENDER, A4_COMPLEM COMPLEM, A4_BAIRRO BAIRRO, A4_EST EST, A4_CEP CEP, 
		A4_DDD DDD, A4_TEL TEL, ' ' FAX, A4_EMAIL EMAIL, ' ' PESSOA, 'TRA' CLIFOR
		FROM %Table:SA4% SA4
		WHERE SA4.A4_FILIAL=%xFilial:SA4% 
		AND SA4.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SF3% SF3 
			JOIN %Table:SF2% SF2 
				ON SF2.F2_FILIAL=SF3.F3_FILIAL 
				AND SF2.F2_SERIE=SF3.F3_SERIE 
				AND SF2.F2_DOC=SF3.F3_NFISCAL 
				AND SF2.F2_CLIENT=SF3.F3_CLIEFOR 
				AND SF2.F2_LOJA=SF3.F3_LOJA 
				AND SF2.%NotDel%  
			JOIN %Table:CD6% CD6 
				ON CD6.CD6_FILIAL=SF2.F2_FILIAL 
				AND CD6.CD6_TPMOV=%Exp:'S'% 
				AND CD6.CD6_SERIE=SF2.F2_SERIE 
				AND CD6.CD6_DOC=SF2.F2_DOC 
				AND CD6.CD6_CLIFOR=SF2.F2_CLIENT 
				AND CD6.CD6_LOJA=SF2.F2_LOJA 
				AND CD6.%NotDel%  
		WHERE SF3.F3_FILIAL=%xFilial:SF3% 
		AND SF3.F3_ENTRADA>=%Exp:cDataDe% 
		AND SF3.F3_ENTRADA<=%Exp:cDataAte% 
		AND SF3.F3_CFO >'4' 
		AND SF3.%NotDel%)
		
		UNION
		SELECT A4_FILIAL FILIAL, A4_COD COD, ' ' LOJA, A4_NOME NOME, A4_CODPAIS PAIS, 
		A4_CGC CGC, A4_INSEST INSCR, A4_COD_MUN CODMUN, A4_SUFRAMA SUFRAMA, A4_END ENDER, 
		A4_COMPLEM COMPLEM, A4_BAIRRO BAIRRO, A4_EST EST, A4_CEP CEP, A4_DDD DDD, 
		A4_TEL TEL, ' ' FAX, A4_EMAIL EMAIL, ' ' PESSOA, 'TRA' CLIFOR
		FROM %Table:SA4% SA4
		WHERE SA4.A4_FILIAL=%xFilial:SA4% 
		AND SA4.%NotDel% 
		AND EXISTS( SELECT 1 FROM  %Table:SF3% SF3 
			JOIN %Table:SF1% SF1 
				ON SF1.F1_FILIAL=SF3.F3_FILIAL 
				AND SF1.F1_SERIE=SF3.F3_SERIE 
				AND SF1.F1_DOC=SF3.F3_NFISCAL 
				AND SF1.F1_FORNECE=SF3.F3_CLIEFOR 
				AND SF1.F1_LOJA=SF3.F3_LOJA 
				AND SF1.%NotDel%  
			JOIN %Table:CD6% CD6 
				ON CD6.CD6_FILIAL=SF1.F1_FILIAL 
				AND CD6.CD6_TPMOV=%Exp:'E'% 
				AND CD6.CD6_SERIE=SF1.F1_SERIE 
				AND CD6.CD6_DOC=SF1.F1_DOC 
				AND CD6.CD6_CLIFOR=SF1.F1_FORNECE 
				AND CD6.CD6_LOJA=SF1.F1_LOJA 
				AND CD6.%NotDel%  
		WHERE SF1.F1_FILIAL=%xFilial:SF1% 
		AND SF1.F1_EMISSAO>=%Exp:cDataDe% 
		AND SF1.F1_EMISSAO<=%Exp:cDataAte% 
		AND SF3.F3_CFO <'5' 
		AND SF1.%NotDel%)
		
	UNION
	SELECT 	A1_FILIAL FILIAL, A1_COD COD, A1_LOJA LOJA, A1_NOME NOME, A1_CODPAIS PAIS, 
		A1_CGC CGC, A1_INSCR INSCR, A1_COD_MUN CODMUN, A1_SUFRAMA SUFRAMA, A1_END ENDER, 
		A1_COMPLEM COMPLEM, A1_BAIRRO BAIRRO, A1_EST EST, A1_CEP CEP, A1_DDD DDD, A1_TEL TEL, 
		A1_FAX FAX, A1_EMAIL EMAIL, A1_PESSOA PESSOA, 'CLISL4' CLIFOR
		FROM %Table:SA1% SA1
		WHERE SA1.A1_FILIAL=%xFilial:SA1% 
		AND SA1.%NotDel% 
		AND EXISTS( SELECT 1 FROM %Table:SL4% SL4 , %Table:SL1% SL1
			WHERE SL4.L4_FILIAL = SL1.L1_FILIAL
			AND SL1.L1_FILIAL = %xFilial:SL1%
			AND SL4.L4_NUM 	= SL1.L1_NUM
			AND SL1.L1_EMISNF >= %Exp:cDataDe%
			AND SL1.L1_EMISNF <= %Exp:cDataAte%
			AND SL1.L1_DOC <> ' '
			AND (SL1.L1_CARTAO > 0 OR SL1.L1_VLRDEBI > 0 )
			AND (SL4.L4_FORMA = 'CC' OR SL4.L4_FORMA = 'CD' )
			AND SL4.D_E_L_E_T_ = ' '
			AND SL1.D_E_L_E_T_ = ' '
			AND SUBSTRING(SL4.L4_ADMINIS,1,3) = A1_COD )
		
	EndSql

Else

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
						AIF->( Aadd( aParticip[nCnt], {  "T003AA",;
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
						AIF->( Aadd( aParticip[nCnt], {  "T003AA",;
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
	
	nCnt++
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
	   cDirSystem -> Nome da Pasta do System
	   lBlocoK    -> Indica se bloco K foi selecionado (parâmetro para bloco K)
	   nHdlT007-> Random do arquivo T007(parâmetro para bloco K)
	   aProdutos  -> Array que sera preenchido com todos os produtos encontrados no T007
	   cCodProd	  -> Código do produto a ser gerado(parâmetro para bloco K)
@Return ( Nil )

@author Rodrigo Aguilar
@since  22/03/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT007( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, nHdlT007, lBlocoK, aProdutos, cCodProd )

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
Local nCnt		:= Len(aProdutos) + 1 

Local lSpedProd := ExistBlock("SPEDPROD")
Local lGeraT007 := .T.

Default nHdlT007 := 0
Default lBlocoK     := IIf( aScan(aLaySel, {|x| x == "T045"}) > 0 , .T. , .F. )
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
	cWhere  += " AND SFT.D_E_L_E_T_ = ' ' )  "
	//- TRATAMENTO PARA AS NOTAS FISCAIS DE SAIDA
	cWhere  += " OR EXISTS ( SELECT FT_PRODUTO FROM " + RetSqlName( "SFT" ) + " SFT "
	cWhere  += " WHERE SFT.FT_FILIAL = '" + xFilial( "SFT" ) + "'"
	cWhere  += " AND SFT.FT_TIPOMOV = 'S' "
	cWhere  += " AND SFT.FT_PRODUTO=SB1.B1_COD "
	cWhere  += " AND SFT.FT_ENTRADA >= '" + cDataDe + "'"
	cWhere  += " AND SFT.FT_ENTRADA <= '" + cDataAte + "'"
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
			
		(cAliasQry)->( Aadd( aProdutos, { { cReg,;
		B1_COD,;
		B1_DESC,;
		B1_CODBAR,;
		B1_UM,;
		cTipoPrd,;
		B1_POSIPI,;
		B1_EX_NCM,;
		cCodGen,;
		B1_CODISS,;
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
			
				AIF->( Aadd( aProdutos[nCnt], {  "T007AA",;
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
	
	nCnt++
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
/*/{Protheus.doc} RegT008

Realiza a geracao do registro T008 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Fabio V Santana
@since  03/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT008(aT008, cDirSystem, aArqGer)
	
	Local 	cReg     	:= "T008"
	Local 	cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
	Local 	nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local	nPos		:=	0
	Local	nI			:=	0
	Local	aAreaSF9	:=	SF9->(GetArea ())
	Local 	aRegT008	:= {}
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	For nI := 1 to Len(aT008)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|Tratamento para evitar duplicidade de informacoes					|
		//|*Retirado pois esse tratamento ja eh feito na origem - SPEDFISCAL.PRW|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//If (nPos := aScan(aRegT008,{|aX| aX[2] == aT008[nI,3]})) == 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|REGISTRO T008 - CADASTRO DE BENS OU COMPONENTES DO ATIVO IMOBILIZADO                    |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegT008 := {}
		
		aAdd(aRegT008, {})
		nPos	:=	Len(aRegT008)
		
		aAdd( aRegT008[nPos] , "T008" )
		aAdd( aRegT008[nPos] , aT008[nI,3] )
		aAdd( aRegT008[nPos] , Iif( aFieldPos[ 25 ] ,Iif(SF9->F9_TIPO=="03","2","1"),"1") )
		aAdd( aRegT008[nPos] , aT008[nI,1,3] )
		aAdd( aRegT008[nPos] , Iif( aFieldPos[ 26 ] ,Iif(!EMPTY(SF9->F9_CODBAIX) .And. SF9->F9_CODBAIX <> "BFINAL",SF9->F9_CODBAIX+xFilial("SF9")," ")," ") )
		aAdd( aRegT008[nPos] , Substr(aT008[ nI , 1 , 1 ],1,TamSx3("B1_CONTA")[1]) )
		aAdd( aRegT008[nPos] , AllTrim( Str( aT008[ nI , 2 ] ) ) )
		aAdd( aRegT008[nPos] , Substr(aT008[ nI , 1 , 2 ],1,TamSx3("B1_CC")[1] ) )
		aAdd( aRegT008[nPos] , aT008[ nI , 1 , 3 ] )
		aAdd( aRegT008[nPos] , AllTrim( Str( aT008[ nI , 4 , 16 ] ) ) )
		
		FConcTxt( aRegT008 , nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
		
		//EndIf
	Next nI
	
	RestArea(aAreaSF9)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero Handle do Arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return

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
Static  Function RegT009( aWizard, cDirSystem, aArqGer )

Local aRegs     := {}
Local cReg      := "T009"
Local cSelect	:= ""
Local cFrom 	:= ""
Local cWhere 	:= ""
Local cTxtSys   := cDirSystem + "\" + cReg + ".TXT"
Local nHdlTxt	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
Local cDataDe   := DToS( aWizard[1][3] )
Local cDataAte  := DToS( aWizard[1][4] )
Local cAliasQry := GetNextAlias()
Local cFilialTAF:= IIf( lIntTAF , FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1N" ) , "" )
Local lGeraT009 := .T.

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
cWhere  += " 		  JOIN " + RetSqlName( "SF4" ) + " SF4 ON( F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
cWhere  += " 		  F4_CODIGO = D2_TES ) "
cWhere  += "		  WHERE CD1_CODNAT = F4_NATOPER  AND SD2.D_E_L_E_T_ = '' AND "
cWhere  += " 		  D2_FILIAL = '" + xFilial( "SD2" ) + "' AND D2_EMISSAO >= '" + cDataDe + "' AND D2_EMISSAO <= '" + cDataAte + "'  ) OR "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimento de Entrada ( SD1 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  += " EXISTS ( SELECT D1_COD FROM " + RetSqlName( "SD1" ) + " SD1 "
cWhere  += " 		  JOIN " + RetSqlName( "SF4" ) + " SF4 ON( F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' AND "
cWhere  += " 		  F4_CODIGO = D1_TES ) "
cWhere  += "		  WHERE CD1_CODNAT = F4_NATOPER  AND SD1.D_E_L_E_T_ = '' AND "
cWhere  += " 		  D1_FILIAL = '" + xFilial( "SD1" ) + "' AND D1_DTDIGIT >= '" + cDataDe + "' AND D1_DTDIGIT <= '" + cDataAte + "'  ) "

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
	cSelect += " DISTINCT F4_CODIGO, F4_TEXTO "
	
	cFrom   += RetSqlName( "SF4" ) + " SF4	 "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Movimento de Saida ( SD2 )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere  += " ( F4_FILIAL = '" + xFilial( "SF4" ) + "' AND SF4.D_E_L_E_T_ = '' ) "
	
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
			
			aRegs := {}
			(cAliasQry)->( Aadd( aRegs, {  cReg,;
			F4_CODIGO,;
			F4_TEXTO,;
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

DbSelectArea("C1O") 
C1O->(DbSetOrder(1))

DbSelectArea("C2R")  
C2R->(DbSetOrder(3))

Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSelect += "CT1_NATCTA, CT1_CLASSE, CT1_CONTA, CT1_DESC01, CT1_CTASUP, CT1_DTEXIS "

cFrom   += RetSqlName( "CT1" ) + " CT1	 "

cWhere  += "CT1.D_E_L_E_T_ = '' AND CT1_FILIAL = '" + xFilial( "CT1" ) + "'"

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
	
		lGeraT010 := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1O->( MsSeek( cFilialTAF + UPPER((cAliasQry)->CT1_CONTA) ) )
			
			If C1O->C1O_CODIGO == PadR( UPPER((cAliasQry)->CT1_CONTA)  , TAMSX3("C1O_CODIGO")[1] ) .And. ;
				C1O->C1O_DESCRI == PadR( UPPER((cAliasQry)->CT1_DESC01), TAMSX3("C1O_DESCRI")[1] ) .And. ;
				DToS(C1O->C1O_DTALT)  == (cAliasQry)->CT1_DTEXIS .And. ;
				AllTrim(C1O->C1O_NIVEL) == UPPER( AllTrim(Str(CtbNivCta((cAliasQry)->CT1_CONTA))) ) .And. ;
				C1O->C1O_INDCTA == IIf( (cAliasQry)->CT1_CLASSE == '1' , '0' , '1' )
				
				If !Empty( C1O->C1O_CODNAT )
					If C2R->( MsSeek( xFilial( "C2R" ) + C1O->C1O_CODNAT ) )
						If C2R->C2R_CODIGO == PadR( UPPER( (cAliasQry)->CT1_NATCTA) , TAMSX3("C2R_CODIGO")[1] )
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
		IIf(lDtExis.And.!Empty(CT1_DTEXIS), CT1_DTEXIS , CTOD("01/01/1980") ),;
		CT1_NATCTA,;
		IIf(CT1_CLASSE=='1','0','1'),;
		AllTrim(Str(CtbNivCta(CT1_CONTA))),;
		CT1_CONTA,;
		CT1_DESC01,;
		"",;
		"",;
		CT1_CTASUP,;
		IIf(lDtExis.And.!Empty(CT1_DTEXIS), CT1_DTEXIS , CTOD("01/01/1980") )  } ) )
		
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

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ExtIcmIpi( aArqGer, cTxtSys, aWizard, aRegT022AB, aVlrMovST, aIcmPago, aLanCDA2, cTpSaida, lJob, lDefLayout, aLaySel, aInfRgE313 )

Local cMVEstado  := aParSX6[01] 				
Local cMVSubTrib := SpedPrSeq( 'MV_SUBTRI' )  
Local cMVStnIeUf := aParSX6[ 10 ]
Local cFilDe	 := '' 
Local cFilAte 	 := ''  
Local cAlias  	 := ''

Local nI		 := 0
Local nY      	 := 0
Local nK         := 0
Local nIniReg    := 0

Local lOldLan  	 := aFieldPos[ 67 ]
Local lTop       := .T.
Local lTabComp   := .F.
Local lTabCDT    := .F.
Local lTabCD0    := .F.
Local lIntTMS    := .F.
Local lCmpsVld   := .F.
Local lTabCE5    := .F.
Local lTabCD1    := .F. 	

Local aLanCDA    := {} 
Local aReg0200   := {} 
Local aReg0190   := {} 
Local aReg0220   := {} 

Local aRegT020   := {}
Local aRegT020AA := {}
Local aRegT020AB := {}
Local aRegT020AC := {}
Local aRegT020AD := {}
Local aRegT020AE := {}
Local aRegT020AG := {}
 
Local aRegT051	  := {}
Local aRegT051ax  := {}
Local aRegT051AA  := {}
Local aRegT051AB  := {}
Local aRegT051AC  := {}
Local aRegT051AD  := {}
Local aRegT021Est := {}
Local aRegT021Val := {}  
Local aRegT021AA  := {}
Local aRegT021AB  := {}
Local aRegT021AC  := {}
Local aRegT021AD  := {}
Local aRegT021AE  := {}

Local aRegT022    := {}
Local aRegT022AA  := {}

Default aInfRgE313 := {}

//---------------------------------------------------
//Funcao de Inicializacao do Ambiente Fiscal/Apuração
//---------------------------------------------------
SPEDOpenEnv( @lTabComp, @lTabCDT, @lTabCD0, @lIntTMS, @lCmpsVld, @lTabCE5, @lTabCD1 )

//------------------------------------------------------------------------------				
//Realiza a execução do bloco E do sped fiscal para levar as informações ao TAF
//------------------------------------------------------------------------------		
BlocoE( lTabComp, aWizard, cFilDe, cFilAte, cAlias, cMVEstado, lTop, cMVSUBTRIB, @aRegT022AB,;
		 @oProcess, aVlrMovST, aIcmPago, aLanCDA, aLanCDA2, cMVStnIeUf, lOldLan, aReg0200, ;
		 aReg0190 , aReg0220 , aInfRgE313, .T., {}, .T., @aRegT020, @aRegT020AA, @aRegT020AB, @aRegT020AC,;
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
		MsgJobExt( "Gerando Registro " + "T020..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T020..." )
	EndIf

	if len( aRegT020 ) > 0
	    nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T020.TXT" ) , 0 )     
	    Aadd(aArqGer, ( cTxtSys + "T020.TXT" ) )
	    	
		RegT020( nHdlTxt, aWizard, aRegT020, "0" )
		
		for nI := 1 to len( aRegT020AA )
			
			//--------------------------
			//Geração do registro T020AA
			//--------------------------
			RegT020AA( nHdlTxt, aRegT020AA[nI] )
			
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
		MsgJobExt( "Gerando Registro " + "T021..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T021..." )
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
		MsgJobExt( "Gerando Registro " + "T051..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T051..." )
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
		MsgJobExt( "Gerando Registro " + "T022..." )
	Else
		oProcess:Inc1Progress()
		oProcess:Inc2Progress( "Gerando Registro " + "T022..." )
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

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020( nHdlTxt, aWizard, aRegT020, cTipoApur )
	
local aRegs := {}
Default cTipoApur := '0'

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

@Return ( Nil )

@author Rodrigo Aguilar
@since  12/09/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT020AA( nHdlTxt, aRegT020AA )
	
Local cReg := "T020AA"
Local nlX  := 0
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT020AA[03],;
				  aRegT020AA[04],;
				  Val2Str( aRegT020AA[05], 16, 2 ),;
				  StrTran(Alltrim(aRegT020AA[06]),".","") })
		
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
Local nlX  := 0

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
Local nlX  := 0
		
aRegs := {}
Aadd( aRegs, {  cReg,;
				  aRegT020AC[03],;
				  aRegT020AC[04],;
				  aRegT020AC[05],;
				  aRegT020AC[06],;
				  aRegT020AC[07],;  
				  Right( aRegT020AC[08], 4 ) + Substr( aRegT020AC[08], 3, 2 ) + Left( aRegT020AC[08], 2 ),;
				  aRegT020AC[09],;
				  Val2Str( aRegT020AC[10], 16, 2 ) } )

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

local aRegs := {}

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
				  aRegT021AA[05] })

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
				  Val2Str( aRegT021AC[10], 16, 2 ) } )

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
			
aRegs := {}
Aadd( aRegs, {  cReg,;
				  '1',;
				  aRegT021AD[12] } )

FConcTxt( aRegs, nHdlTxt )
			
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
	
local aRegs := {}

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
	
local aRegs := {}
local nlX := 1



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
	
local aRegs := {}
local nlX := 1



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
Static Function RegT030( aWizard, cDirSystem, aArqGer )
	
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
	Local cDescCF8 	:= ""
	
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
				aPartT030	:=	TafPartic( cAlsSA )
			EndIf
		EndIf
		
		cCodPart:= Iif( Len(aPartT030)>0,aPartT030[1],"")
		cIndOrig:= Iif( Len(aPartT030)>0,(Iif(aPartT030[5]=="01058","0","1")),"")
		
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
		aAdd (aRegs[nPos], aF100Aux[nPosF100][23]) 	    			//17 - COD_CTA
		aAdd (aRegs[nPos], aF100Aux[nPosF100][24]) 	    			//18 - COD_CCUS
		aAdd (aRegs[nPos], Iif(len(aF100Aux[nPosF100]) >=29,aF100Aux[nPosF100][29],"" ))	//DESC_DOC_OPER
		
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
						cProd    := (cAliasCF8)->CF8_ITEM+xFilial("SB1")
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
/*/{Protheus.doc} RegT066

Realiza a geracao do registro T066 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  25/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT066( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	:= "T066"
	Local cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cChvCDL  := ""
	Local cSFTChv  := ""
	Local cChvWhl  := ""
	Local cProd    := ""
	Local cAlsCDLOld := ""
	
	Local cAliasQry := "SFT"
	
	Local nRecnoCDL := 0
	
	Local lExpInd := .F.
	Local lUltReg := .F.
	
	Local aRegT066   := {}
	Local aRegT066AA := {}
	Local aRegT066AB := {}
	Local aItemCDL   := {}
	
	Local cCFOPInd := aParSX6[ 16 ]
	
	Local dDataDe   := aWizard[1][3]
	Local dDataAte  := aWizard[1][4]
	
	Local cAliasCDL	:=	GetNextAlias()
	
	Local lCDLItemNf := aFieldPos[ 31 ]
	Local lCmpCDL    := aFieldPos[ 32 ] .And. aFieldPos[ 33 ]
	Local lDocExp 	 := aFieldPos[ 34 ] .And. aFieldPos[ 35 ] .And.;
		aFieldPos[ 36 ] .And. aFieldPos[ 37 ] .And.;
		aFieldPos[ 38 ] .And. aFieldPos[ 39 ]
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	BeginSql Alias cAliasCDL
		
		SELECT * FROM %Table:CDL% CDL
		WHERE
		CDL.CDL_FILIAL = %xFilial:CDL% AND
		CDL.CDL_DTAVB >= %Exp:DToS( dDataDe )% AND
		CDL.CDL_DTAVB <= %Exp:DToS( dDataAte )% AND
		CDL.%NotDel%
		ORDER BY
		CDL.CDL_NUMDE, CDL.CDL_DTDE, CDL.CDL_NRREG
	EndSql
	
	cAlsCDLOld	:=	cAliasCDL
	lUltReg     := .F.
	Do While !(cAliasCDL)->(Eof())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento abaixo (IF) se refere a uma implementacao no MATA926 que permite o usuario      ³
		//³  amarrar por item de documento fiscal a tabela CDL. Tambem foi implementado um facilitador³
		//³  que caso o item esteja em branco, ele possa ser considerado para os itens que nao foram  ³
		//³  amarrados 1:1. Ex: Em uma NF com 3 itens, pode-se incluir um CDL para o Item 1 e outro   ³
		//³  com o item em branco que passa a valer para o item 2 e 3.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCDLItemNf .And. !lUltReg .And.;	//Tratamento somente para quando existir o campo CDL_ITEMNF, caso contrario, nada muda, fica como sempre esteve antes
			( cChvCDL <> (cAliasCDL)->( CDL_SERIE+CDL_DOC+CDL_CLIENT+CDL_LOJA ) .Or. ;		//Se mudar a NF e tiver recno para processar
			( cChvCDL == (cAliasCDL)->( CDL_SERIE+CDL_DOC+CDL_CLIENT+CDL_LOJA ) .And. Empty( (cAliasCDL)->CDL_ITEMNF ) ) )	//Se for a mesma nota e o item em branco nao for o primeiro da CDL
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para o Recno do registro do CDL_ITEMNF em branco, pois preciso processa-lo quando mudar a chave³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nRecnoCDL > 0
				CDL->( DbGoTo( nRecnoCDL ) )	//Posiciono no RECNO do CDL_ITEMNF em branco para processa-lo com os mesmos tratamentos abaixo, no final do SKIP, retorno as variaveis e o registro de onde parei para continuar o processamento
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Troco o alias da tabela somente para processar o registro em com o item em ³
				//³branco que teve o recno armazenado. Depois de processar este CDL, volto    ³
				//³o alias da query e continuo da posicao que havia parado                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAliasCDL	:=	"CDL"
				nRecnoCDL 	:= 	0
				
			Else
				cChvCDL	:= (cAliasCDL)->( CDL_SERIE + CDL_DOC + CDL_CLIENT + CDL_LOJA )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Para o CDL_ITEMNF em branco, quando for encontrado, armazeno o registro    ³
				//³  para processa-lo ao final da quebra por documento ou no final do arquivo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty( (cAliasCDL)->CDL_ITEMNF )
					
					nRecnoCDL := (cAliasCDL)->( R_E_C_N_O_ )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Avanco para proximo registro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					(cAliasCDL)->( dbSkip() )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se estiver em final de arquivo eu devo processar o while mais uma vez caso³
					//³possua RECNO armazenado                                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (cAliasCDL)->( Eof() )
						CDL->( DbGoTo( nRecnoCDL ) )	//Posiciono no RECNO do CDL_ITEMNF em branco para processa-lo com os mesmos tratamentos abaixo, no final do SKIP, retorno as variaveis e o registro de onde parei para continuar o processamento
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Troco o alias da tabela somente para processar o registro em com o item em ³
						//³branco que teve o recno armazenado. Depois de processar este CDL, volto    ³
						//³o alias da query e continuo da posicao que havia parado                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cAliasCDL := "CDL"
						nRecnoCDL := 0
					Else
						Loop
					EndIf
				EndIf
			EndIf
		EndIf
		
		aRegT066   := {}
		aAdd( aRegT066, { 	"T066",;
			(cAliasCDL)->CDL_INDDOC,;
			(cAliasCDL)->CDL_NUMDE,;
			(cAliasCDL)->CDL_DTDE,;
			(cAliasCDL)->CDL_NATEXP	,;
			(cAliasCDL)->CDL_NRREG,;
			If((cAliasCDL)->CDL_INDDOC == "0",(cAliasCDL)->CDL_DTREG,"" ),;
			(cAliasCDL)->CDL_CHCEMB,;
			Iif(Empty((cAliasCDL)->CDL_DTCHC),"",(cAliasCDL)->CDL_DTCHC ),;
			(cAliasCDL)->CDL_DTAVB,;
			(cAliasCDL)->CDL_TPCHC,;
			(cAliasCDL)->CDL_PAIS } )
		
		FConcTxt( aRegT066, nHdlTxt )
		
		cNumDe  := (cAliasCDL)->CDL_NUMDE
		cNumAte := (cAliasCDL)->CDL_DTDE
		cNRReg  := (cAliasCDL)->CDL_NRREG
		
		While (cAliasCDL)->( !Eof() ) .And. (cAliasCDL)->CDL_NUMDE == cNumDe .And. (cAliasCDL)->CDL_DTDE == cNumAte .And. (cAliasCDL)->CDL_NRREG == cNRReg
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Montando filtro para a tabela SFT que serah utilizada no processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSFTChv := xFilial( cAliasQry ) + "S" + (cAliasCDL)->CDL_SERIE + (cAliasCDL)->CDL_DOC + (cAliasCDL)->CDL_CLIENT + (cAliasCDL)->CDL_LOJA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para o campo CDL_ITEMNF, que deve fazer parte da query na SFT se existir na base de dados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCDLItemNf
				cSFTChv += (cAliasCDL)->CDL_ITEMNF
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para TOP faco um SELECT com JOIN nas tabelas SFT,SB1,SA1,SA1,³
			//³Para DBF faco um indregua na tabela SFT                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SPedSeek( cAliasQry, 1, cSFTChv )
				
				cChvWhl := (cAliasQry)->( FT_FILIAL + FT_TIPOMOV + FT_SERIE + FT_NFISCAL + FT_CLIEFOR + FT_LOJA )
				cChvWhl += Iif( lCDLItemNf, (cAliasQry)->FT_ITEM, "" )
				
				Do While (cAliasQry)->( !Eof() ) .And. ( cChvWhl == cSFTChv )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento para quando existir o campo CDL_ITEMNF³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCDLItemNf
						If Empty( (cAliasCDL)->CDL_ITEMNF ) .And. ;
								(cAliasQry)->( aScan( aItemCDL, { |x| x == FT_NFISCAL + FT_SERIE + FT_CLIEFOR + FT_LOJA + FT_ITEM } ) ) > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento para armazenar os itens jah processados, para quando for processar a CDL³
							//³  em branco nao repetir os itens jah processados.                                  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							(cAliasQry)->(DbSkip())
							Loop
						Else
							Aadd( aItemCDL , (cAliasQry)->( FT_NFISCAL + FT_SERIE + FT_CLIEFOR + FT_LOJA + FT_ITEM ) )
						EndIf
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Identifica se, sendo uma exportacao indireta, se trata da remessa     ³
					//³com fim exclusivo de exportacao a uma comercial exportadora (Trading).³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lExpInd := (cAliasCDL)->CDL_NATEXP == "1" .And. Alltrim( (cAliasQry)->FT_CFOP ) $ cCFOPInd .And. lCmpCDL .And. lDocExp
					
					cProd := (cAliasQry)->FT_PRODUTO
					
					aRegT066AA := {}
					SPDReg1105( cAliasCDL, cProd, lExpInd, @aRegT066AA, 0, cAliasQry, .T. )
					If Len( aRegT066AA ) > 0
						Aadd( aRegT066AA[1], "" )
						FConcTxt( aRegT066AA, nHdlTxt )
					EndIf
					
					If lExpInd .And. aFieldPos[ 40 ] .And.;
							aFieldPos[ 41 ] .And. !Empty( (cAliasCDL)->CDL_FORNEC )
						
						aRegT066AB := {}
						SPDReg1110( cAliasCDL, @aRegT066AB, 0, cProd, {}, "", {}, .T. )
						If Len( aRegT066AB ) > 0
							Aadd( aRegT066AB[1], 0 )
							Aadd( aRegT066AB[1], 0 )
							FConcTxt( aRegT066AB, nHdlTxt )
						EndIf
					EndIf
					
					(cAliasQry)->(DbSkip())
					
					cChvWhl := (cAliasQry)->(FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA)
					cChvWhl += Iif(lCDLItemNf,(cAliasQry)->FT_ITEM,"")
				EndDo
			EndIf
			
			If !lCDLItemNf	//Controle atraves do novo campo CDL_ITEMNF. Se o mesmo nao existir, continuo tratamento antigo
				(cAliasCDL)->(DbSkip())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o campo CDL_ITEMNF existir, tenho que fazer alguns controles³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o alias nao mudou significa que estah no processamento padrao da rotina.                  ³
				//³  Para ambiente TOP indica que nao foi encontrado o CDL_ITEMNF e posso seguir em frente      ³
				//³  Para ambiente DBF, o alias sempre serah CDL, entao tenho a consistencia abaixo que verifica³
				//³     se tive de mudar de registro em algum momento.                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cAliasCDL == cAlsCDLOld
					
					(cAliasCDL)->(DbSkip())
					
					If (cAliasCDL)->( Eof() ) .And. nRecnoCDL > 0
						CDL->( DbGoTo( nRecnoCDL ) )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Troco o alias da tabela somente para processar o registro em com o item em ³
						//³   branco que teve o recno armazenado. Depois de processar este CDL, volto ³
						//³   o alias da query e continuo da posicao que havia parado                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cAliasCDL	:=	"CDL"
						nRecnoCDL 	:= 	0
						lUltReg     := .T.
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Utilizo o ALIAS inicial do processamento para continuar a executar o³
					//³while do ponto em que parou para gerar o registro com item em branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cAliasCDL := cAlsCDLOld
				Endif
			EndIf
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf

	EndDo
	(cAliasCDL)->(DbCloseArea())
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT067

Realiza a geracao do registro T067 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT067( aWizard, cDirSystem, aArqGer )
	
	Local cReg     	:= "T067"
	Local cTxtSys  	:= cDirSystem + "\" + cReg + ".TXT"
	Local nHdlTxt  	:= IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	
	Local cCodLan   := ""
	Local cChaveCE6	:= ""
	
	Local cSelect := ""
	Local cFrom   := ""
	Local cWhere  := ""
	Local cOrdBy  := ""
	
	Local cAliasQry	:=	""
	
	Local dDataDe   := aWizard[1][3]
	Local dDataAte  := aWizard[1][4]
	
	Local cPeriodo  := ""
	
	Local nSaldAnt := 0
	Local nPos1200 := 0
	Local nPos1210 := 0
	Local nlI      := 0
	
	Local aParamCE6	  := {}
	Local aRegT067    := {}
	Local aRegT067AA  := {}
	Local aPeriodo    := {}
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	aPeriodo := FGerPerTAF( dDataDe, dDataAte )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando a Estrutura da Query³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To Len( aPeriodo )
		
		cAliasQry	:=	GetNextAlias()
		
		cPeriodo := Left( DToS( aPeriodo[nlI] ), 4 ) + Substr( DToS( aPeriodo[nlI] ), 5, 2 )
		
		cSelect := " CE6_FILIAL, CE6_PERIOD, CE6_CODLAN, CE6_SALDO, CE6_TOTUTI,"
		cSelect += " CE6_TOTTRA, CE6_TOTCRE, CE5_CODUTI, CE5_NUMDOC, CE5_VALOR "
		
		cFrom   := 	RetSqlName( "CE6" ) + " CE6 "
		cFrom	+=	" LEFT JOIN " + RetSqlName( "CE5" ) + " CE5 ON CE5.CE5_FILIAL= '" + xFilial( "CE6" ) + "' AND CE5.CE5_CODLAN = CE6.CE6_CODLAN AND "
		cFrom	+=	" CE5.CE5_PERIOD = CE6.CE6_PERIOD"
		
		cWhere	:=	" CE6.CE6_FILIAL = '" + xFilial( "CE6" ) + "' AND"
		cWhere	+=	" CE6.CE6_PERIOD = '" + cPeriodo + "' AND"
		cWhere	+=	" CE5.CE5_TPMOV = 'U' AND"
		cWhere	+=	" CE6.D_E_L_E_T_ = ''"
		
		cOrdBy  := " CE6_CODLAN "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definindo Estrutura para Execucao do BeginSql ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSelect  := "%" + cSelect  + "%"
		cFrom    := "%" + cFrom    + "%"
		cWhere   := "%" + cWhere   + "%"
		cOrdBy   := "%" + cOrdBy   + "%"
		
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
		
		While (cAliasQry)->( !Eof() )
			
			aRegT067   := {}
			
			cPeriodo :=	 Left( DToS( aPeriodo[nlI] ), 6 ) + "01" //O dia do movimento sempre sera o primeiro dia do Mes
			cCodLan	 :=	(cAliasQry)->CE6_CODLAN
			nSaldAnt :=	(cAliasQry)->CE6_SALDO + (cAliasQry)->CE6_TOTUTI - (cAliasQry)->CE6_TOTCRE
			
			aAdd( aRegT067, {  cReg,;
				cPeriodo,;
				cCodLan,;
				nSaldAnt,;
				0,;
				0,;
				0,;
				0 } )
			
			While (cAliasQry)->( !Eof() ) .And. (cAliasQry)->CE6_CODLAN == cCodLan
				
				aRegT067[1,5] += (cAliasQry)->CE6_TOTCRE
				aRegT067[1,6] += (cAliasQry)->CE6_TOTTRA
				aRegT067[1,7] += (cAliasQry)->CE6_TOTUTI
				aRegT067[1,8] += (cAliasQry)->CE6_SALDO
				
				If ( nPos1210 := aScan(aRegT067AA, {|aY| aY[2] == (cAliasQry)->CE5_CODUTI})) == 0 .Or. ;
						(nPos1210 := aScan(aRegT067AA, {|aY| aY[2] == (cAliasQry)->CE5_CODUTI .And. aY[3] <> Alltrim((cAliasQry)->CE5_NUMDOC) })) == 0
					aAdd (aRegT067AA, {   "T067AA",;
						(cAliasQry)->CE5_CODUTI,;
						(cAliasQry)->CE5_NUMDOC,;
						(cAliasQry)->CE5_VALOR } )
				Else
					aRegT067AA[nPos1210,4] += (cAliasQry)->CE5_VALOR
				Endif
				
				(cAliasQry)->(DbSkip())
			EndDo
			
			FConcTxt( aRegT067, nHdlTxt )
			
			RegT067AA( nHdlTxt, @aRegT067AA )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2"
				FConcST1()
			EndIf
	
		EndDo
		(cAliasQry)->( DbCloseArea() )
	Next
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT067AA

Realiza a geracao do registro T067AA do TAF

@Param nHdlTxt    -> Handle para gravaca do Registro
aRegT066AA -> Array com as informacoes do Registro T067

@Return ( Nil )

@author Rodrigo Aguilar
@since  24/05/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT067AA( nHdlTxt, aRegT067AA )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a geracao do Registro T078AI ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FConcTxt( aRegT067AA, nHdlTxt )
	
	aRegT067AA := {}
	
Return ( Nil )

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
Static Function RegT079( aWizard, cDirSystem , aArqGer )
	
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
	
	Local bWhileSM0 :=	{||!SM0->(EOF ()) .AND. Alltrim( CEMPANT ) == Alltrim(SM0->M0_CODIGO)  .AND.  Alltrim( cFilAnt ) == Alltrim( SM0->M0_CODFIL ) }
	
	Local aRegT079   := {}
	Local aRegT079AA := {}
	Local aRegT079AB := {}
	Local aArq       := {}
	Local aRegs      := {}
	Local lConcFil   :=  SuperGetMV("MV_COFLSPD")
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do TRB para ser alimentado durante o processamento da rotina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SPDGerTrb( 1, @aArq, @cAlias )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Emissao do Bloco H do Sped Fiscal, alimentando os arrays³
	//³necessarios para a geracao no TAF                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SPDBlocoH( cAlias, bWhileSM0, aWizard, cFilAnt, {}, {}, {}, {}, {} , , , .F., cFilAnt, .T., @aRegT079, @aRegT079AA, @aRegT079AB, cVersao )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordeno o Array por ordem crescente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aRegT079AB ) > 0
		aSort(aRegT079AB, , , {|aX, aY| aX < aY } )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Emissao do Registro T079³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aRegT079[1][2])
		FConcTxt( aRegT079, nHdlTxt )
	EndIf
	
	For nlI:=1 To Len( aRegT079AA )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Emissao do Registro T079AA³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegs := {{}}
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
	If cTpSaida == "2" .And. !Empty(aRegT079[1][2])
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

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT050

Realiza a geracao do registro T050 do TAF

@Param nHdlTxt    -> Handle de Gravacao do Arquivo

@Return ( Nil )

@author Fabio V Santana
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT050( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout )
	
	Local 	cReg     := "T050"
	Local 	cTxtSys  := cDirSystem + "\" + cReg + ".TXT"
	Local 	nHdlTxt  := IIf( cTpSaida == "1" , MsFCreate( cTxtSys ) , 0 )
	Local 	nPos     	:= 	0
	Local 	aCoef		:=	{}
	Local 	nFator		:=  0
	Local 	nTotSai		:=  0
	Local 	nTotTrib	:=  0
	Local	cAliasSFA	:=	"SFA"
	Local	dDataDe		:=	DtoS(aWizard[1][3])
	Local	dDataAte	:=	DtoS(aWizard[1][4])
	Local 	aRegG125 	:= 	{}
	Local	aRegG130	:=	{}
	Local	aRegG140	:=	{}
	Local	cCodCiap	:=	""
	Local	nQtdPSFA	:=	0
	Local 	dLei102 	:= 	aParSX6[ 19 ]
	Local	nPLC102		:=	aParSX6[ 20 ]
	Local	nLimParc	:=	0
	Local	lGeraBA		:=	.F.
	Local	lGeraSI		:=	.F.
	Local   lIniObrFis  := Iif("1"$aWizard[1][08],.T.,.F.)
	Local	nTo			:=	1
	Local	lCmpsSF9	:=	aFieldPos[ 61 ] .And. aFieldPos[ 62 ]
	Local	lFTDESPICM	:=	aFieldPos[ 63 ]
	Local	cMVCIAPDAC	:=	aParSX6[ 21 ]
	Local	cDespAcICM	:=	cMVCIAPDAC
	Local	lCtbInUse	:=	CtbInUse()
	Local	nQtdSF9		:=	1
	Local	lAchouSA2	:=	.F.
	Local	lAchouSB1	:=	.F.
	Local 	cSf9Item	:=	aParSX6[ 22 ]
	Local 	cSf9Prod	:=	aParSX6[ 23 ]
	Local 	cSf9Esp		:=	aParSX6[ 24 ]
	Local 	cF9ChvNfe	:=	aParSX6[ 25 ]
	Local	nPosg130	:=	0
	Local	aParFil		:=	{DToS(aWizard[1][3]),DToS(aWizard[1][4])}
	Local	aInfRegs	:=	{}
	Local	aClasCIAP	:=	{}
	Local	nI			:=	0
	Local	nX			:=	0
	Local	nC04G110	:=	0
	Local	nC05G110	:=	0
	Local	nC10G110	:=	0
	Local	nRecnoSD1	:=	Nil
	Local	nRecnoSB1	:=	Nil
	Local	nRecnoSFT	:=	Nil
	Local	nRecnoSA2	:=	Nil
	Local	nRecnoSN1	:=	Nil
	Local	nRecnoSN3	:=	Nil
	Local	nRecnoSF9	:=	Nil
	Local 	cSf9CC		:=	aParSX6[ 26 ]
	Local 	cSf9PL		:=	aParSX6[ 27 ]
	Local	cVdUtil		:=	"F9_VIDUTIL"
	Local	aAreaSM0	:=	SM0->(GetArea())
	Local 	cSF9FRT		:=	aParSX6[ 28 ]
	Local 	cSF9ICMST	:=	aParSX6[ 29 ]
	Local 	cSF9DIF		:=	aParSX6[ 30 ]
	Local 	lF9SKPNF	:=	aParSX6[ 31 ]
	Local	cMVF9FUNC	:=	aParSX6[ 32 ]
	Local   cMVSF9PDes  :=  aParSX6[ 33 ]
	Local	cMVF9CTBCC	:=	aParSX6[ 34 ]
	Local	cMVF9GENCC	:=	aParSX6[ 35 ]
	Local	cMVF9GENCT	:=	aParSX6[ 36 ]
	Local	cAliasAux	:=	""
	Local 	cF9VLLEG	:=	aParSX6[ 37 ]
	Local	nVLLEG		:=	0
	Local	lRndCiap	:=	aParSX6[ 38 ]		// Parametro para arredondamento da apropriacao
	Local	dDataBem	:=	CToD("  /  /  ")
	Local	cTpMovBem	:=	"  "
	Local 	cDaCiap   	:= 	AllTrim(aParSX6[ 39 ]) //Utilizado para calc. ICMS no CIAP. Se S= Considera valor de dif. aliquota se N= Nao considera dif. aliquota
	Local	lMVF9CDATF	:=	aParSX6[ 40 ]	//Parametro utilizado para alterar o codigo do bem gerado no arquivo para utilizar o codigo do SN1
	Local	lAchouSN3	:=	.F.
	//						 1  2   3  4  5  6  7  8   9 0  1  2  3  4  5  6  7  8  9 0  1 2  3 4  5  6
	Local	aCmpsSF9	:=	{"","","","","","","","","",0,"","","","","",0,"",0,"",0,"",0,"",0,"","","",""}
	Local	nVlrBxPSFA	:=	0
	Local 	lMVAprComp  := aParSX6[ 41 ]
	Local	nGera125IM	:= 0
	Local 	aRegAux		:= {}
	Local	aT008		:= {}
	Local 	nW			:= 0
	Local 	nY          := 0
	Local 	nA          := 0
	
	Aadd(aArqGer, cTxtSys) //Add nome do txt gerado para colocar no arquivo principal apenas arquivos gerados no processamento atual.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando array com os campos opcionais para geracao do arquivo caso³
	//³ nao tenha integracao com o documento fiscal                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF9->(FieldPos(cSf9Esp))>0
		aCmpsSF9[1]	:=	cSf9Esp
	EndIf
	If SF9->(FieldPos(cF9ChvNfe))>0
		aCmpsSF9[3]	:=	cF9ChvNfe
	EndIf
	If SF9->(FieldPos(cSf9Item))>0
		aCmpsSF9[5]	:=	cSf9Item
	EndIf
	If SF9->(FieldPos(cSf9Prod))>0
		aCmpsSF9[7]	:=	cSf9Prod
	EndIf
	If SF9->(FieldPos(cMVF9FUNC))>0
		aCmpsSF9[9]	:=	cMVF9FUNC
	EndIf
	If SF9->(FieldPos(cSf9CC))>0
		aCmpsSF9[11]	:=	cSf9CC
	EndIf
	If SF9->(FieldPos(cSf9PL))>0
		aCmpsSF9[13]	:=	cSf9PL
	EndIf
	If SF9->(FieldPos(cVdUtil))>0
		aCmpsSF9[15]	:=	cVdUtil
	EndIf
	If SF9->(FieldPos(cSF9FRT))>0
		aCmpsSF9[17]	:=	cSF9FRT
	EndIf
	If SF9->(FieldPos(cSF9ICMST))>0
		aCmpsSF9[19]	:=	cSF9ICMST
	EndIf
	If SF9->(FieldPos(cSF9DIF))>0
		aCmpsSF9[21]	:=	cSF9DIF
	EndIf
	If SF9->(FieldPos(cF9VLLEG))>0
		aCmpsSF9[23]	:=	cF9VLLEG
	EndIf
	If SF9->(FieldPos(cMVSF9PDes))>0
		aCmpsSF9[25]    :=  cMVSF9PDes
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtro na tabela SFA com JOIN na tabela SF9 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SPEDFFiltro(1,"SFA",@cAliasSFA,aParFil)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processando a tabela SFA jah filtrada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAliasSFA)->(!Eof())
			
			nQtdPSFA	:=	0
			nQtdSF9		:=	1
			cCodCiap	:=	(cAliasSFA)->FA_CODIGO
			nFator  	:=  (cAliasSFA)->FA_FATOR
			nLimParc  	:=	nPLC102
			lGeraBA		:=	.F.
			lGeraSI		:=	.F.
			nTo			:=	1
			lAchouSD1	:=	.F.
			lAchouSFT	:=	.F.
			lAchouSA2	:=	.F.
			lAchouSB1	:=	.F.
			lAchouSN3	:=	.F.
			aInfRegs	:=	{}
			nVLLEG		:=	0
			cDespAcICM	:=	cMVCIAPDAC
			nVlrBxPSFA	:=	0
			
			If aFieldPos[ 64 ]
				nTotSai 	:=	(cAliasSFA)->FA_TOTSAI
			EndIf
			
			If aFieldPos[ 65 ]
				nTotTrib	:=	(cAliasSFA)->FA_TOTTRIB
			EndIf
			
			nRecnoSF9	:=	(cAliasSFA)->SF9RECNO
			nRecnoSFT	:=	(cAliasSFA)->SFTRECNO
			nRecnoSD1	:=	(cAliasSFA)->SD1RECNO
			nRecnoSA2	:=	(cAliasSFA)->SA2RECNO
			nRecnoSB1	:=	(cAliasSFA)->SB1RECNO
			nRecnoSN1	:=	(cAliasSFA)->SN1RECNO
			nRecnoSN3	:=	(cAliasSFA)->SN3RECNO
			
			SPEDSeek("SF9",,xFilial("SF9")+(cAliasSFA)->FA_CODIGO,nRecnoSF9)
			
			cAliasAux	:=	"SF9"
			nQtdSF9		:=	0
			aParFil		:=	{}
			
			aAdd(aParFil,DToS(SF9->F9_DTENTNE))
			aAdd(aParFil,SF9->F9_DOCNFE)
			aAdd(aParFil,SF9->F9_SERNFE)
			aAdd(aParFil,SF9->F9_FORNECE)
			aAdd(aParFil,SF9->F9_LOJAFOR)
			aAdd(aParFil,SF9->F9_ITEMNFE)
			
			If SPEDFFiltro(1,"SF9",@cAliasAux,aParFil)
				nQtdSF9		:=	(cAliasAux)->QTDSF9
				SPEDFFiltro(2,,cAliasAux)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Condicao utilizada para avaliar o parametro utilizado para nao considerar o documento mesmo que exista na base.³
			//³Serah considerado o valor dos campos incluidos no SF9 para as respectivas colunas do SPED Fiscal               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lF9SKPNF
				lAchouSFT	:=	.F.
				nRecnoSFT	:=	Nil
				nRecnoSD1	:=	Nil
				nRecnoSB1	:=	Nil
				nRecnoSN1	:=	Nil
				nRecnoSN3	:=	Nil
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando o SFT para utilizar algumas informacoes do documento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAchouSFT	:=	SPEDSeek("SFT",,xFilial("SFT")+"E"+SF9->(F9_SERNFE+F9_DOCNFE+F9_FORNECE+F9_LOJAFOR+F9_ITEMNFE),nRecnoSFT)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posicionando a SA2 para utilizar algumas informacoes do documento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAchouSA2	:=	SPEDSeek("SA2",,xFilial("SA2")+SF9->(F9_FORNECE+F9_LOJAFOR),nRecnoSA2)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para verificar se a despesa acessoria compoe a base  ³
			//³ de calculo do ICMS, pois o registro exige a informacao separada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAchouSFT
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando o SD1 para utilizar algumas informacoes do documento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAchouSD1 := SPEDSeek("SD1",1,xFilial("SD1")+SFT->(FT_NFISCAL+FT_SERIE+FT_CLIEFOR+FT_LOJA+FT_PRODUTO+FT_ITEM),nRecnoSD1)
				
				If lFTDESPICM .And. !Empty(SFT->FT_DESPICM)
					cDespAcICM	:=	SFT->FT_DESPICM
				Else
					If lAchouSD1
						If SPEDSeek("SF4",1,xFilial("SF4")+SD1->D1_TES)
							cDespAcICM	:=	SF4->F4_DESPICM
						EndIf
					EndIf
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico existencia da integracao com o ATF, pois utilizo algumas informacoes para gerar os   |
			//| registros posteriores. Neste momento, caso exista esta integracao, tambem tem-se a opcao de  ³
			//³ alterar o codigo do bem a ser gerado nos registros para utilizar o codigo gerado no ATF.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (lAchouSN3 := !lF9SKPNF .And. SPEDSeek("SN1",4,xFilial("SN1")+SF9->F9_CODIGO,nRecnoSN1) .And.;
					SPEDSeek("SN3",1,xFilial("SN3")+SN1->N1_CBASE+SN1->N1_ITEM,nRecnoSN3))
				
				If AllTrim(SN3->N3_CCONTAB) == "" .Or. AllTrim(SN3->N3_CUSTBEM) == ""
					lAchouSN3 := .F.
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Parametro utilizado para alterar o codigo do bem gerado no arquivo para utilizar o codigo do SN1³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lMVF9CDATF
					cCodCiap	:=	SN1->N1_CBASE+SN1->N1_ITEM+xFilial("SN1")
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Paegando os valores dos campos customizados, se encontrar o documento fiscal, utilizarah dos respectivos documentos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 To Len(aCmpsSF9) Step 2
				If !Empty(aCmpsSF9[nI])
					aCmpsSF9[nI+1]	:=	SF9->(&(aCmpsSF9[nI]))
				EndIf
			Next nI
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se nao encontrar a NF, utilizarah o produto amarrado ao SF9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAchouSFT
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando a SA2 para utilizar algumas informacoes do documento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(aCmpsSF9[8])
					lAchouSB1 := SPEDSeek("SB1",,xFilial("SB1")+aCmpsSF9[8])
				Endif
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando a SA2 para utilizar algumas informacoes do documento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAchouSB1	:=	SPEDSeek("SB1",,xFilial("SB1")+SFT->FT_PRODUTO,nRecnoSB1)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo a quantidade de parcelas do sistema conforme Lei Complementar 102³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !SF9->F9_DTENTNE>=dLei102
				nLimParc  	:= 	60
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	¿
			//³Tratamento para que o valor a ser deduzido nas parcelas nao seja considerado pelo parametro MV_LC102. 			³
			//³ Por exemplo no caso de parcelas reduzidas (Decreto 1980 de 21.12.2007), o usuario ira alterar o cadastro do	³
			//³ bem e indicara no campo F9_QTDPARC o valor fixo de parcelas a ser consideradas. Por exemplo, se o numero de	³
			//³ parcelas for 42 ao inves de 48, apenas ira calcular a quantidade fixa menos o saldo, pois se considerar o 	³
			//³ valor contido no MV_LC102, as informacoes no SPEDFiscal ficarao divergentes.								³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	Ù
			If aFieldPos[ 66 ] .And. SF9->F9_PARCRED == "1"
				nLimParc	:=	SF9->F9_QTDPARC
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o ativo possuir este campo preenchido, faco o calculo por ele, pois³
			//³  pode ser que a origem foi outro sistema e houve uma migracao para   ³
			//³ o Protheus, ficando uma parte no sistema legado e outr no ERP        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCmpsSF9 .And. SF9->F9_QTDPARC>0
				nQtdPSFA	:=	SF9->((F9_QTDPARC-F9_SLDPARC)+(nLimParc-F9_QTDPARC))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para quando não for informado o valor o valor apropriado no sistema legado.      ³
				//³Este valor eh utilizado para compor o total de credito CIAP.                                ³
				//³                                                                                            ³
				//³Ex: Ao incluir o CIAP, o F9_VALICMS eh 300, o QTDPARC eh 30 e o SLDPARC eh 30,              ³
				//³     portanto o credito CIAP para as 30 parcelas restante eh +/- 10, porem NAO se tem       ³
				//³     o valor total do CIAP, o que se refere as 18 parcelas jah apropriadas no outro sistema.³
				//³     Este campo a ser informado no parametro MV_F9VLLEG deve representar o restante,        ³
				//³     que neste caso eh 180, dando um total de credito de 480 em 48 parcelas.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(aCmpsSF9[24])
					nVLLEG	:=	SF9->((F9_VALICMS/F9_QTDPARC)*(nLimParc-F9_QTDPARC))
				Else
					nVLLEG	:=	aCmpsSF9[24]
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para considerar a quantidade de parcelas correta quando estah sendo gerado um SPED Fiscal  ³
				//³  retroativo. Como o campo SLDPARC vai conter somente a quantidade de parcelas restante, preciso somar³
				//³  a quantidade de parcelas que realmente NAO CABEM no periodo, como se ainda estivesse pendente. Ex:  ³
				//³  F9_QTDPARC=48, F9_SLDPARC=18, nQtdPSFA = 30,  QTDAPRPOST = 4, entao o total seria 34 e nao 30 como  |
				//|  informa no nQtdPSFA, pois 4 se referem aos meses posteriores ao processamento do SPED               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAliasAux	:=	"SFA"
				aParFil		:=	{}
				aAdd(aParFil,(cAliasSFA)->FA_CODIGO)
				aAdd(aParFil,dDataAte)
				
				If SPEDFFiltro(1,"SFA3",@cAliasAux,aParFil)
					nQtdPSFA	-=	(cAliasAux)->QTDAPRPOST
					SPEDFFiltro(2,,cAliasAux)
				EndIf
				
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para armazenar a quantidade de parcelas de um bem ate a data de final³
				//³  de periodo de processamento do spedfiscal                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAliasAux	:=	"SFA"
				aParFil		:=	{}
				aAdd(aParFil,(cAliasSFA)->FA_CODIGO)
				aAdd(aParFil,dDataAte)
				
				If SPEDFFiltro(1,"SFA2",@cAliasAux,aParFil)
					nQtdPSFA	:=	(cAliasAux)->QTDAPR
					SPEDFFiltro(2,,cAliasAux)
				EndIf
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Condicao implementada para se obter o valor das baixas parciais do periodo para      ³
			//³  abater no valor total do CIAP (campo 05-VL_IMOB_ICMS_OP do registro G125).         ³
			//³Apesar do layout nao prever baixa parcial, estamos implementando o tratamento        ³
			//³  desta forma para enviar o valor correto de apropriacao e nao acusar erro no        ³
			//³  validador quando efetuar as multipiocacoes. Nossa consultoria esta providenciando  ³
			//³  uma consulta formal para termos a posicao final do Fisco para o tratamento correto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cAliasAux	:=	"SFA"
			aParFil		:=	{}
			aAdd(aParFil,(cAliasSFA)->FA_CODIGO)
			aAdd(aParFil,dDataAte)
			
			If SPEDFFiltro(1,"SFA4",@cAliasAux,aParFil)
				nVlrBxPSFA	:=	(cAliasAux)->VLRBAIXA
				SPEDFFiltro(2,,cAliasAux)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|REGISTRO G125 - MOVIMENTACAO DE BEM OU COMPONENTE DO ATIVO IMOBILIZADO                  |
			//|                                                                                        |
			//|A gravacao do array aRegG125 deverah ser efetua da no final do processamento, pois esta |
			//|  funcao somente o alimenta                                                             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nX := 1
			While nX <= nTo
				
				IF (!lMVAprComp .And.(SF9 -> (F9_VALICMS==0) .And. SF9 -> (F9_SLDPARC==0) .And. SF9 -> (F9_CODBAIX == 'BFINAL')));
						.Or. (SF9 -> (F9_VALICMS==0) .And. SF9 -> (F9_SLDPARC==0) .And. SF9 -> (F9_CODBAIX == 'BFINAL'))
					Exit
				Endif
				
				dDataBem	:=	CToD("  /  /  ")		   				//03-DT_MOV
				cTpMovBem	:=	"  "  									//04-TIPO_MOV
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³IM - Entrada do bem no periodo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SF9->(F9_DTENTNE>=StoD(dDataDe) .And. F9_DTENTNE<=StoD(dDataAte)) .And. !lGeraSI .And. !((cAliasSFA)->(FA_TIPO=="2" .And. FA_MOTIVO$"/1/2/3/4/5"))
					dDataBem	:=	SF9->F9_DTENTNE						//03-DT_MOV
					cTpMovBem	:=	"IM"				  				//04-TIPO_MOV
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³SI - Apropriacao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf (!lGeraBA .And. (cAliasSFA)->FA_TIPO=="1" .And. SF9->F9_DTENTNE<StoD(dDataDe)) .Or. lGeraSI
					dDataBem	:=	dDataDe				 				//03-DT_MOV
					cTpMovBem	:=	"SI"				   				//04-TIPO_MOV
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quando se tratar de baixa por vencimento de periodo de apropriacao,³
					//³ devo gerar tambem um BA                                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nQtdPSFA==nLimParc
						lGeraBA	:=	.T.
					EndIf
					
					//Depois que gerou, retorno o status para .F.
					lGeraSI	:=	.F.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³PE - Baixa por perecimento/extravio/deterioracao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf (cAliasSFA)->(FA_TIPO=="2" .And. FA_MOTIVO=="1")
					dDataBem	:=	(cAliasSFA)->FA_DATA	 			//03-DT_MOV
					cTpMovBem	:=	"PE"				   				//04-TIPO_MOV
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Layout determina que para uma baixa por venda/transferencia/perecimento³
					//³ devo tambem gerar um SI                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lGeraSI	:=	.T.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³AT - Baixa por alienacao ou transferencia³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf (cAliasSFA)->(FA_TIPO=="2" .And. FA_MOTIVO$"/2/3/4/")
					dDataBem	:=	(cAliasSFA)->FA_DATA				//03-DT_MOV
					cTpMovBem	:=	"AT"					 			//04-TIPO_MOV
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Layout determina que para uma baixa por venda/transferencia/perecimento³
					//³ devo tambem gerar um SI                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lGeraSI	:=	.T.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³OT - Baixa por outras saidas do imobilizado ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf (cAliasSFA)->FA_TIPO=="2"
					dDataBem	:=	(cAliasSFA)->FA_DATA	 	 		//03-DT_MOV
					cTpMovBem	:=	"OT"					 	 		//04-TIPO_MOV
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Layout determina que para uma baixa por venda/transferencia/perecimento³
					//³ devo tambem gerar um SI                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lGeraSI	:=	.T.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³BA - Baixa por fim de apropriacao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf lGeraBA
					dDataBem	:=	(cAliasSFA)->FA_DATA  		 		//03-DT_MOV
					cTpMovBem	:=	"BA"				  	   			//04-TIPO_MOV
					
					//Depois que gerou, retorno o status para .F.
					lGeraBA	:=	.F.
					
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³IA = Imobilização em Andamento - Componente. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SPEDValC()
					If SF9->F9_TIPO == "03" .And. SF9->F9_DTENTNE >= StoD(dDataDe) .And. SF9->F9_DTENTNE <= StoD(dDataAte)
						cTpMovBem	:=	"IA"
						dDataBem	:=  SF9->F9_DTENTNE
					ElseIf SF9->F9_TIPO == "03" .And. (SF9->F9_DTENTNE < StoD(dDataDe) .Or. SF9->F9_DTENTNE > StoD(dDataAte))
						cTpMovBem	:=	"SI"
						dDataBem	:=  dDataDe
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³CI = Conclusão de Imobilização em Andamento -  Bem Resultante.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lMVAprComp .And. SF9->F9_TIPO == "01" .And. SF9->F9_CODBAIX = "BFINAL" .And. SF9->F9_VALICMS > 0 .And.;
							SF9->F9_DTENTNE >= StoD(dDataDe) .And. SF9->F9_DTENTNE <= StoD(dDataAte)
						cTpMovBem	:=	"CI"
						dDataBem	:=  (cAliasSFA)->FA_DATA
					ElseIf !lMVAprComp .And. SF9->F9_TIPO == "01" .And. SF9->F9_CODBAIX = "BFINAL" .And. SF9->F9_VALICMS > 0 .And.;
							(SF9->F9_DTENTNE < StoD(dDataDe) .Or. SF9->F9_DTENTNE > StoD(dDataAte))
						cTpMovBem	:=	"SI"
						dDataBem	:=  dDataDe
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para evitar duplicidade no registro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aScan(aRegG125,{|aX| aX[2]==cCodCiap .And. aX[4]==cTpMovBem})==0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Na Inclusao do Movimento tipo SI verifica se existe um outro registro do mesmo bem ³
					//³	no mesmo periodo do tipo IM, se exister apaga o tipo IM do array.				  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nGera125IM := aScan(aRegG125,{|aX| aX[2]==cCodCiap .And. aX[4]=="IM" .And. MES(aX[3]) == MES(dDataBem)})
					If cTpMovBem == "SI" .And. nGera125IM > 0
						LOOP
					EndIf
					
					aAdd(aRegG125,{})
					nPos	:=	Len (aRegG125)
					aAdd (aRegG125[nPos], "T050AA")				 			//01-REG
					aAdd (aRegG125[nPos], cCodCiap)				  			//02-COD_IND_BEM
					aAdd (aRegG125[nPos], dDataBem) 				 		//03-DT_MOV
					aAdd (aRegG125[nPos], cTpMovBem)				  		//04-TIPO_MOV
					aAdd (aRegG125[nPos], 0)	 							//05-VL_IMOB_ICMS_OP
					aAdd (aRegG125[nPos], 0) 								//06-VL_IMOB_ICMS_ST
					aAdd (aRegG125[nPos], 0) 								//07-VL_IMOB_ICMS_FRT
					aAdd (aRegG125[nPos], 0) 								//08-VL_IMOB_ICMS_DIF
					aAdd (aRegG125[nPos], 0)								//09-NUM_PARC
					aAdd (aRegG125[nPos], 0) 								//10-VL_PARC_PASS
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Segundo o manual, para os motivos "BA/AT/PE/OT" os campos nao³
					//³ devem ser informados                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aRegG125[nPos,4]$"SI/IM/IA/MC/CI"
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Condicao implementada para se obter o valor das baixas parciais do periodo para      ³
						//³  abater no valor total do CIAP (campo 05-VL_IMOB_ICMS_OP do registro G125).         ³
						//³Apesar do layout nao prever baixa parcial, estamos implementando o tratamento        ³
						//³  desta forma para enviar o valor correto de apropriacao e nao acusar erro no        ³
						//³  validador quando efetuar as multipiocacoes. Nossa consultoria esta providenciando  ³
						//³  uma consulta formal para termos a posicao final do Fisco para o tratamento correto.³
						//|Observacao:                                                                          |
						//|  A opcao de zerar os valores dos campos 6, 7 e 8 foi conforme orientacao de nossa   |
						//|  consultoria ateh obtermos a resposta formal do fisco.                              |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nVlrBxPSFA>0
							aRegG125[nPos,5]	:=	SF9->F9_VALICMS-nVlrBxPSFA
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ICMS  da operacao propria calculado no documento fiscal³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lAchouSD1 .Or. lAchouSFT
								If lAchouSD1
									//somo o VALICM+ICMSCOM para ficar igual como se tivesse pegando do SF9, para depois fazer o tratamento de subtracao abaixo de uma unica forma
									aRegG125[nPos,5]	:=	SD1->(D1_VALICM+Iif(cDaCiap=="S",D1_ICMSCOM,0))//05-VL_IMOB_ICMS_OP
								Else
									//somo o VALICM+ICMSCOM para ficar igual como se tivesse pegando do SF9, para depois fazer o tratamento de subtracao abaixo de uma unica forma
									aRegG125[nPos,5]	:=	SFT->(FT_VALICM+Iif(cDaCiap=="S",FT_ICMSCOM,0))//05-VL_IMOB_ICMS_OP
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³No caso de desmembramento do ativo, o valor da nota eh dividido entre³
								//³ e gerado varios SF9                                                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aRegG125[nPos,5]	/=	nQtdSF9
							Else
								aRegG125[nPos,5]	:=	SF9->F9_VALICMS+nVLLEG		   			//05-VL_IMOB_ICMS_OP
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento para quando obter o valor atraves do documento fiscal, onde o valor estah cheio³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lAchouSD1 .Or. lAchouSFT
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ICMS ST calculado no documento fiscal                  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAchouSD1
									aRegG125[nPos,6]	:=	SD1->D1_ICMSRET						//06-VL_IMOB_ICMS_ST
								Else
									aRegG125[nPos,6]	:=	SFT->FT_ICMSRET						//06-VL_IMOB_ICMS_ST
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³No caso de desmembramento do ativo, o valor da nota eh dividido entre³
								//³ e gerado varios SF9                                                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aRegG125[nPos,6]	/=	nQtdSF9
							Else
								aRegG125[nPos,6]	:=	aCmpsSF9[20]				 			//06-VL_IMOB_ICMS_ST
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Retiro o valor do ICMS/ST do ICMS proprio do campo 05. Pois quando lancado manualmente ³
								//³  diretamente no SF9 o valor jah estah embutido no F9_VALICMS                          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aRegG125[nPos,5]	-=	aRegG125[nPos,6]
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ICMS sobre o frete calculado no documento fiscal       ³
							//|                                                       |
							//|Tratamento para verificar se o frete estah compondo a  |
							//| base de calculo do ICMS para poder separar neste      |
							//| registro.                                             |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cDespAcICM$"S/1/5"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Tratamento para quando obter o valor atraves do documento fiscal, onde o valor estah cheio³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAchouSD1 .Or. lAchouSFT
									If lAchouSD1
										aRegG125[nPos,7]	:=	SD1->(D1_VALFRE*D1_PICM/100)	//07-VL_IMOB_ICMS_FRT
									Else
										aRegG125[nPos,7]	:=	SFT->(FT_FRETE*FT_ALIQICM/100)	//07-VL_IMOB_ICMS_FRT
									EndIf
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³No caso de desmembramento do ativo, o valor da nota eh dividido entre³
									//³ e gerado varios SF9                                                 ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									aRegG125[nPos,7]	/=	nQtdSF9
								Else
									
									aRegG125[nPos,7]	:=	aCmpsSF9[18]			  			//07-VL_IMOB_ICMS_FRT
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Retiro o valor do frete do ICMS proprio do campo 05. Pois quando lancado manualmente   ³
								//³  ou por nota o valor jah estah embutido no F9_VALICMS                                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aRegG125[nPos,5]	-=	aRegG125[nPos,7]
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento para quando obter o valor atraves do documento fiscal, onde o valor estah cheio³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lAchouSD1 .Or. lAchouSFT
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ICMS Complementar calculado no documento fiscal        ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAchouSD1
									aRegG125[nPos,8]	:=	Iif(cDaCiap=="S",SD1->D1_ICMSCOM,0)//08-VL_IMOB_ICMS_DIF
								Else
									aRegG125[nPos,8]	:=	Iif(cDaCiap=="S",SFT->FT_ICMSCOM,0)//08-VL_IMOB_ICMS_DIF
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³No caso de desmembramento do ativo, o valor da nota eh dividido entre³
								//³ e gerado varios SF9                                                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aRegG125[nPos,8]	/=	nQtdSF9
							Else
								
								aRegG125[nPos,8]	:=	Iif(cDaCiap=="S",aCmpsSF9[22],0)		//08-VL_IMOB_ICMS_DIF
							EndIf
							
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Retiro o valor do ICMS Complementar do ICMS proprio do campo 05. Pois quando lancado   ³
							//³  manualmente ou por nota o valor jah estah embutido no F9_VALICMS                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aRegG125[nPos,5]	-=	aRegG125[nPos,8]	//Retiro o valor do frete do ICMS proprio do campo 05
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Quando manda gerar um novo SI mudando o nTo para dois, nao devo pegar os valores, devo enviar ZERADO³
						//|Tratamento atende o item4 dos requisitos do registro G125 do SPED Fiscal, Campos 05, 06, 07 e 08    |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nTo==1
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							// Quando entrada ou consumo de componente de um bem que está sendo construído no estabelecimento do
							// contribuinte deverá ser informado com o tipo de movimentação "IA", no período de ocorrência do fato.
							// Os campos NUM_PARC e VL_PARC_PASS não podem ser informados (*Guia Prático EFD - Versão 2.0.9)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							IF !lMVAprComp .And. cTpMovBem == "IA"
								nQtdPSFA  := 0
								nLimParc  := 0
							EndIf
							
							aRegG125[nPos,9]	:= AllTrim(Str(nQtdPSFA))					//09-NUM_PARC
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Valor passivel de apropriacao eh o valor bruto dividido pela quantidade   ³
							//³ de parcelas prevista em legislação, sem a aplicacao do percentual correto³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aRegG125[nPos,10]	:=	aRegG125[nPos,5]+aRegG125[nPos,6]+aRegG125[nPos,7]+aRegG125[nPos,8]
							aRegG125[nPos,10]	:=	aRegG125[nPos,10]/nLimParc		//10-VL_PARC_PASS
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento para arredondamento do estorno CIAP igual ao da Apropriacao (MATA906)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aRegG125[nPos,10]	:=	If(lRndCiap,Round(aRegG125[nPos,10],TamSX3("FA_VALOR")[2]),NoRound(aRegG125[nPos,10],TamSX3("FA_VALOR")[2]))
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Somatorio de todos os SIs do periodo para compor o campo 04 do registro³
						//³ G110 - SALDO_IN_ICMS                                                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aRegG125[nPos,4]=="SI"
							nC04G110	+=	aRegG125[nPos,5]+aRegG125[nPos,6]+aRegG125[nPos,7]+aRegG125[nPos,8]
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Somatorio de todas as parcelas de ICMS passivel de apropriacao para   ³
						//| compor o campo 05 do registro G110 - SOM_PARC                        |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nC05G110	+=	aRegG125[nPos,10]
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento para gerar mais de um registro G125 para o mesmo SFA.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lGeraBA .Or. lGeraSI
						nTo	:=	2
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|Funcao que monta e retorna as informacoes dos documentos fiscais para geracao dos       |
					//|  registros G130 e G140                                                                 |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aInfRegs	:=	SPDG130140(.T., cAliasSFA,aRegG125[nPos,4],lAchouSFT,lAchouSA2,aCmpsSF9,,,aWizard,lAchouSB1,,,,nRecnoSFT,lF9SKPNF,,.T.,.T.)
					
					If Len(aInfRegs)>0
						
						If len(aInfRegs[1])>=10
						   	If aInfRegs[1][10]=="BFINAL"
								aInfRegs	:=	SpedCompAtf(aInfRegs[1][5],dDataDe,dDataAte)	
							Endif
						EndIf
						
						For nA:=1 to Len(aInfRegs)
							If len(aInfRegs[nA]) > 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//|REGISTRO G130 - IDENTIFICACAO DO DOCUMENTO                                              |
								//|                                                                                        |
								//|A gravacao do array aRegG130 deverah ser efetua da no final do processamento, pois esta |
								//|  funcao somente o alimenta                                                             |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nPosG130	:= 	RegT050AC(nPos,@aRegG130,aInfRegs[nA])
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//|REGISTRO G140 - IDENTIFICACAO DO ITEM DO DOCUMENTO                                      |
								//|                                                                                        |
								//|A gravacao do array aRegG140 deverah ser efetua da no final do processamento, pois esta |
								//|  funcao somente o alimenta                                                             |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								RegT050AD(nPosG130,@aRegG140,aInfRegs[nA])
							EndIF	
						Next
						
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|Funcao que retorna informacoes da classificacao do ativo, utilizado para montar o       |
					//|registro T008																		   |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aClasCIAP	:=	SpedBGCIAP(lAchouSB1,lAchouSN3,lAchouSD1,cMVF9CTBCC,aCmpsSF9,lCtbInUse,cMVF9GENCC,cMVF9GENCT,lF9SKPNF)
					
					If Len(aClasCIAP)>0
						If (!lDefLayout) .Or. aScan(aLaySel, {|x| x == "T008"}) > 0
							aAdd(aT008,{aClasCIAP,nLimParc,cCodCiap,aCmpsSF9})
						EndIf
					EndIf
				EndIf
				
				nX++
			End
			
			(cAliasSFA)->(dbSkip())
			
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Fecho query ou indregua criada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SPEDFFiltro(2,,cAliasSFA)
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restauro a area do SM0³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aAreaSM0)
	cFilAnt := FWGETCODFILIAL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se NAO houve movimento de ativo no periodo, nao preciso nem passar pelos registros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Len(aRegG125)>0
		
		If !Empty(aT008)
			RegT008(aT008, cDirSystem, aArqGer)
		EndIf
		
		RegT050R(nFator,nTotTrib,nTotSai,nC04G110,nC05G110,nC10G110,aWizard,lRndCiap,cTxtSys,nHdlTxt)
		
		For nY := 1 to Len(aRegG125)
			
			aRegAux := {}
			
			AAdd(aRegAux,{})
			nPos	:=	Len (aRegAux)
			aAdd (aRegAux[nPos], aRegG125[nY,1])
			aAdd (aRegAux[nPos], aRegG125[nY,2])
			aAdd (aRegAux[nPos], aRegG125[nY,3])
			aAdd (aRegAux[nPos], aRegG125[nY,4])
			aAdd (aRegAux[nPos], aRegG125[nY,5])
			aAdd (aRegAux[nPos], aRegG125[nY,6])
			aAdd (aRegAux[nPos], aRegG125[nY,7])
			aAdd (aRegAux[nPos], aRegG125[nY,8])
			aAdd (aRegAux[nPos], aRegG125[nY,9])
			aAdd (aRegAux[nPos], aRegG125[nY,10])
			
			For nW := 1 to Len(aRegG130)
				
				If aRegG130[nW,1] == nY
					
					AAdd(aRegAux,{})
					nPos	:=	Len (aRegAux)
					aAdd (aRegAux[nPos], aRegG130[nW,2])
					aAdd (aRegAux[nPos], aRegG130[nW,3])
					aAdd (aRegAux[nPos], aRegG130[nW,4])
					aAdd (aRegAux[nPos], aRegG130[nW,5])
					aAdd (aRegAux[nPos], aRegG130[nW,6])
					aAdd (aRegAux[nPos], aRegG130[nW,7])
					aAdd (aRegAux[nPos], aRegG130[nW,8])
					aAdd (aRegAux[nPos], aRegG130[nW,9])
					
				EndIf
				
				For nX := 1 to Len(aRegG140)
					
					If aRegG140[nX,1] == nW	 .And. aRegG130[nW,1] == nY
						AAdd(aRegAux,{})
						nPos	:=	Len (aRegAux)
						aAdd (aRegAux[nPos], aRegG140[nX,2])
						aAdd (aRegAux[nPos], aRegG140[nX,3])
						aAdd (aRegAux[nPos], aRegG140[nX,4])
					EndIf
					
				Next nX
				
			Next nW
			
			FConcTxt( aRegAux, nHdlTxt )
			
		Next nY
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf

	EndIf
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT050

Realiza a geracao do registro T050 do TAF

@Param nHdlTxt    -> Handle de Gravacao do Arquivo

@Return ( Nil )

@author Fabio V Santana
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT050R(nFator,nTotTrib,nTotSai,nC04G110,nC05G110,nC10G110,aWizard,lRndCiap,cTxtSys,nHdlTxt)
	
	Local 	cReg     	:= "T050"
	Local	aCoef		:=	{}
	Local	dDataDe		:=	DtoS(aWizard[1,3])
	Local	dDataAte	:=	DtoS(aWizard[1,4])
	Local	aRegG110	:=	{}
	Local	cFator		:=	""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Tem que processar a apropriacao nos seguintes casos: |
	//³1) Se nao tiver o fator;                             |
	//|2) ou se os valores de saidas estiverem zerados porem|
	//|   o Fator tiver preenchido.                         |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nFator==0 .Or. (nTotTrib==0 .And. nTotSai==0 .And. nFator>0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³busca total de saídas, saídas tributadas e coeficiente. CoefApr esta no MATA906³
		//| caso nao tenha os valores do mesmo gravado na tabela                          |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aCoef)>0
			nTotTrib	:=	aCoef[1][2]
			nTotSai		:=	aCoef[1][3]
			nFator		:=	aCoef[1][4]
		EndIf
	EndIf
	cFator		:=	AllTrim(Transform(nFator,"@E 999999.99999999"))
	nVlIcmApro 	:=	nFator*nC05G110
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Arredondamento conforme configurado na rotina de estorno       ³
	//³Aqui precisa ter o mesmo tratamento para o valor ficar  igual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlIcmApro 	:=	If(lRndCiap,Round(nVlIcmApro,2),NoRound(nVlIcmApro,2))
	nTotTrib	:=	Iif(nTotTrib==0 .And. nTotSai==0,1,nTotTrib)
	nTotSai		:=	Iif(nTotSai==0,1,nTotSai)
	
	
	aAdd(aRegG110, {})
	nPos	:=	Len (aRegG110)
	aAdd (aRegG110[nPos], cReg)												    //01-REG
	aAdd (aRegG110[nPos], dDataDe)												//02-DT_INI
	aAdd (aRegG110[nPos], dDataAte)												//03-DT_FIN
	aAdd (aRegG110[nPos], nC04G110)												//04-SALDO_IN_ICMS
	aAdd (aRegG110[nPos], nC05G110) 											//05-SOM_PARC
	aAdd (aRegG110[nPos], nTotTrib)  											//06-VL_TRIB_EXO
	aAdd (aRegG110[nPos], nTotSai)		   										//07-VL_TOTAL
	aAdd (aRegG110[nPos], cFator)												//08-IND_PER_SAI
	aAdd (aRegG110[nPos], nVlIcmApro) 											//09-ICMS_APROP
	aAdd (aRegG110[nPos], nC10G110) 											//10-SOM_ICMS_OC
	
	FConcTxt( aRegG110, nHdlTxt )
	
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT050AC

Realiza a geracao do registro T050AC do TAF

@Param	nPosG125 -> Identificador do registro T050AA
aRegG130 -> Array com informacoes do registro T050AC
aInfRegs -> Informacoes dos Documentos Fiscais

@Return	nPos -> Identificador do registro T050AC

@author Fabio V Santana
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT050AC(nPosG125,aRegG130,aInfRegs)
	Local nPos    := 0
	Local cPart   := ""
	Local cAlias  := SubStr(aInfRegs[2],1,3)
	Local cTpPart := Iif(cAlias == "SA1","C",Iif(cAlias == "SA2","F","T"))
	
	cPart := cTpPart + SubStr(aInfRegs[2],4)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para nao duplicar os registros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPos := aScan(aRegG130,{|aX|aX[1]==nPosG125 .And. aX[3]==aInfRegs[1] .And. aX[4]==cPart .And. aX[5]==aInfRegs[3] .And. aX[6]==aInfRegs[4] .And. aX[7]==aInfRegs[5] .And. aX[8]==aInfRegs[6]}))==0
		aAdd(aRegG130, {})
		nPos	:=	Len (aRegG130)
		aAdd (aRegG130[nPos], nPosG125)
		aAdd (aRegG130[nPos], "T050AC")
		aAdd (aRegG130[nPos], aInfRegs[1])
		aAdd (aRegG130[nPos], cPart)
		aAdd (aRegG130[nPos], aInfRegs[3])
		aAdd (aRegG130[nPos], aInfRegs[4])
		aAdd (aRegG130[nPos], aInfRegs[5])
		aAdd (aRegG130[nPos], aInfRegs[6])
		aAdd (aRegG130[nPos], aInfRegs[7])
	EndIf
	
Return nPos

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT050AD

Realiza a geracao do registro T050AD do TAF

@Param nHdlTxt    -> Handle de Gravacao do Arquivo

@Return ( Nil )

@author Fabio V Santana
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT050AD(nPosG130,aRegG140,aInfRegs)
	Local	nPos	:=	0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para evitar duplicidade no registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aScan(aRegG140,{|aX|aX[1]==nPosG130 .And. aX[3]==aInfRegs[8] .And. aX[4]==aInfRegs[9]})==0
		aAdd(aRegG140, {})
		nPos	:=	Len (aRegG140)
		aAdd (aRegG140[nPos], nPosG130)
		aAdd (aRegG140[nPos], "T050AD")
		aAdd (aRegG140[nPos], aInfRegs[8])
		aAdd (aRegG140[nPos], aInfRegs[9])
	EndIf
	
Return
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
	//Aadd(aRet,{.T.,"T008",	"BENS/COMP. ATV IMOBILIZADO                 "})//STR0022
	Aadd(aRet,{.T.,"T009",	"NATUREZA DE OPERACAO                       "})//STR0023
	Aadd(aRet,{.T.,"T010",	"PLANO DE CONTAS CONTABEIS                  "})//STR0024
	Aadd(aRet,{.T.,"T011",	"CENTRO DE CUSTO                            "})//STR0025
	Aadd(aRet,{.T.,"T012",	"DISPOSITIVO AIDF                           "})//STR0026
	Aadd(aRet,{.T.,"T013",	"DOCUMENTO FISCAL                           "})//STR0027
	Aadd(aRet,{.T.,"T020",	"APURACAO DE ICMS                           "})//STR0028
	Aadd(aRet,{.T.,"T022",	"APURACAO DE IPI                            "})//STR0029
	//Aadd(aRet,{.T.,"T023",	"DETALHAMENTO BC kPIS/COFINS APURADO        "})//STR0030
	//	Aadd(aRet,{.T.,"T024",	"DETALHE CONTR. PIS/COFINS                  "})//STR0031
	Aadd(aRet,{.T.,"T030",	"DEMAIS DOCS NAO VINCULADOS                 "})//STR0032
	Aadd(aRet,{.T.,"T031",	"BENS INCORP ATIVO IMOBILIZADO              "})//STR0033
	Aadd(aRet,{.T.,"T032",	"BENS INCORP. ATIVO IMOBILIZADO             "})//STR0034
	//	Aadd(aRet,{.T.,"T033",	"OPER DA ATIVIDADE IMOBILIARIA              "})//STR0035
	Aadd(aRet,{.T.,"T034",	"CONTRIBUICAO RETIDA NA FONTE               "})//STR0036
	Aadd(aRet,{.T.,"T035",	"DEDUCOES DIVERSAS                          "})//STR0037
	//	Aadd(aRet,{.T.,"T036",	"CRDS DE EVENTOS INC/FUSAO/CISA             "})//STR0038
	Aadd(aRet,{.T.,"T037",	"CREDITO PRES ESTOQUE ABERTURA              "})//STR0039
	Aadd(aRet,{.T.,"T050",	"CRED.ICMS SOBRE ATIVO PERMAN.              "})//STR0040
	//	Aadd(aRet,{.T.,"T060",	"PIS/COFINS DIFERIDA PER. ANT.              "})//STR0041
	//	Aadd(aRet,{.T.,"T061",	"FOLHA SALARIOS PIS/PASEP                   "})//STR0042
	//	Aadd(aRet,{.T.,"T062",	"DETALHAM.RECEITAS ISENTAS                  "})//STR0043
	Aadd(aRet,{.T.,"T001AK",	"INFORMACOES COMPLEMENTARES                 "})//STR0043
	Aadd(aRet,{.T.,"T065",	"CONTR.CRD PIS/PASEP/COFINS                 "})//STR0044
	Aadd(aRet,{.T.,"T066",	"INF EXPORTACAO COMP DOCUMENTO              "})//STR0045
	Aadd(aRet,{.T.,"T067",	"CONTROLE DOS CREDITOS FISCAIS              "})//STR0046
	//	Aadd(aRet,{.T.,"T068",	"CONTR.EXTEMP.PIS/PASEP/COFINS              "})//STR0047
	Aadd(aRet,{.T.,"T069",	"MOV. DIARIA DE COMBUSTIVEIS                "})//STR0048
	//	Aadd(aRet,{.T.,"T070",	"BOMBAS                                     "})//STR0049
	//	Aadd(aRet,{.T.,"T071",	"CONTR.VAL.RET.PIS/PASEP/COFINS             "})//STR0050
	Aadd(aRet,{.T.,"T072",	"INFO SOBRE VALORES AGREGADOS               "})//STR0051
	Aadd(aRet,{.T.,"T073",	"TOTAIS OPER CARTAO DE CRED/DEB             "})//STR0052
	//	Aadd(aRet,{.T.,"T075",	"INCORPORACAO IMOBILIARIA                   "})//STR0053
	Aadd(aRet,{.T.,"T076",	"DEM. CRED. TRANSP. AEREO                   "})//STR0054
	Aadd(aRet,{.T.,"T078",	"CADASTRO DE EQUIPAMENTO ECF                "})//STR0055
	Aadd(aRet,{.T.,"T079",	"INVENTARIO                                 "})//STR0056
	//	Aadd(aRet,{.T.,"T080",	"IDENT. EQUIPAMENTO SAT CFE                 "})//STR0057
	//	Aadd(aRet,{.T.,"T081",	"CONTR.PROD.DIARIA DA USINA                 "})//STR0058
	Aadd(aRet,{.T.,"T082",	"CONTRIB PREV RECEITA BRUTA                 "})//STR0059
	Aadd(aRet,{.T.,"T083",	"CONS. CONTR. PREV. REC. BRUTA              "})//STR0060
	Aadd(aRet,{.T.,"T001AH","REC. BRUTA MENSAL RATEIO CRED.              "})//STR0060
	Aadd(aRet,{.T.,"T001AL","LANCAMENTO FISCAL DO DOCUMETO               "})//STR0060
	Aadd(aRet,{.T.,"T021",	"APURACAO DE ICMS ST                        "})//STR0061
	Aadd(aRet,{.T.,"T051",	"APURACAO DE DIFAL/FECP                     "})
	//	Aadd(aRet,{.T.,"T900",	"RESUMO MENSAL DOS ITENS DO ECF POR ESTABELE"})//STR0062
	//	Aadd(aRet,{.T.,"T901",	"RESUMO MENSAL DE ITENS DO ECF              "})//STR0063
	//	Aadd(aRet,{.T.,"T902",	"CONSOLIDACAO DIARIA DOCS MOD.06/28(CONV115)"})//STR0064
	//	Aadd(aRet,{.T.,"T903",	"IDENTIFICACAO EQUIP. SAT-CF-E              "})//STR0065
	//	Aadd(aRet,{.T.,"T904",	"BILHETE CONSOLIDADOS DE PASSAGEM           "})//STR0066
	//	Aadd(aRet,{.T.,"T905",	"ANALITICO DOS BILHETES CONSOLIDADOS        "})//STR0067
	//	Aadd(aRet,{.T.,"T906",	"RESUMO DIARIO DE CUPOM FISCAL POR ECF      "})//STR0068
	//	Aadd(aRet,{.T.,"T907",	"CONSOLIDACAO DA PRESTACAO DE SERVICOS      "})//STR0069
	//	Aadd(aRet,{.T.,"T908",	"CONSOLIDACAO DA PRESTACAO DE SERVICOS      "})//STR0070
	Aadd(aRet,{.T.,"T045",	"BLOCO K - PERÍODO DE APURAÇÃO DO ICMS/IPI      "})//STR0061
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
Static Function MsgJobExt( cMsg )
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
