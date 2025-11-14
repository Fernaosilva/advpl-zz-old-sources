#include "PROTHEUS.CH"
#include "GPEA490.CH" 
#include "COLORS.CH" 
#include "HEADERGD.CH"

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                        
±±ºPrograma  ³GPEA490   ºAutor  ³Natie                  º Data ³  20/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Cadastro do Turnos e Calendarios                     º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Periodos                                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ademar Jr.  |06/10/08³154182³-Implementado a Ordem 3 na abertura do RCF   ³±±
±±³            ³        ³      ³                                             ³±±
±±³            ³        ³      ³                                             ³±±
±±³            ³        ³      ³                                             ³±±
±±³            ³        ³      ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function  GPEA490()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Declaracao de variaveis...                                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local aAreaAlias	:= {}
Local aIndex		:= {}
Local cFiltra		:= ""

Static lValEnchoice		// utilizado para o controle da Enchoice
Static lFirstDelOk		// controle de Delecao de RCF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Modelo do SIGAGPE                                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private lModPadrao     := (MV_MODFOL == '1')
Private cAlias		    := "RCH"		

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Declaração de variaveis do sistema                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private aRotina 	:= MenuDef() 													

Private bFiltraBrw	:= { || NIL }
Private cCadastro   := OemToAnsi( STR0001 ) //"Calendario de Periodos"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Salva Area                                                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAreaAlias	:= (cAlias)->( GetArea() )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Arquivo Esta Vazio                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ChkVazio("RCH") 
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cFiltra		:= ChkRh( FunName() , cAlias , "1" )  			
bFiltraBrw 	:= { || FilBrowse( cAlias , @aIndex , @cFiltra ) }
Eval( bFiltraBrw )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Opcao nao disponivel para modelo padrao                                ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ( MV_MODFOL != "2" ) 
	Help("",1,"NAO_DISPONIVEL" )
	Return( NIL )
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Chama a Funcao de Montagem do Browse                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
mBrowse( 6 , 1 , 22 , 75 , cAlias , , , , , , )
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Deleta o filtro utilizando a funcao FilBrowse                     	 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
EndFilBrw( cAlias, aIndex ) 

lValEnchoice := NIL
lFirstDelOk	 := NIL

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura os Dados de Entrada 											 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aAreaAlias ) 

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA490Manu³ Autor ³Natie Sugahara    1a V ³ Data ³01/12/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Manutencao da Rotina de Cadastro de Calendario              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA490Manu( cAlias , nReg , nOpcX )							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias = Alias do arquivo                                   ³
³          ³nReg   = Numero do registro                                 ³
³          ³nOpc   = Numero da opcao selecionada                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA490()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GPA490MANU( cAlias , nReg , nOpc ) 

// variaveis de controle //
Local aAreaRCH		:= RCH->( GetArea() )

Local nOpcAlt			:= 0.00		// variavel de controle das alteracoes - utilizada para a gravacao
Local nX				:= 0.00		// variavel utilizada em loops
Local nUsado 			:= 0
Local nPosRec			:= 0 
Local nCnt				:= 0 
Local lAchou			:= .F. 

// variaveis para enchoice da tabela RCH //
Local nOpcNewGd			:= IF( nOpc == 2 , 0 , GD_INSERT + GD_UPDATE + GD_DELETE )
Local aColsRCH			:= {} 		// Vetor aCols 
Local aHeaderRCH		:= {} 		// 

Local aRCHFields		:= {}		// vetor com os campos da tabela
Local aRCHAltera		:= {}		// vetor com os campos que permitem alteracao
Local aRCHNaoAltera		:= {}		// vetor com os campos que nao podem ser alterados
Local aRCHVirtChoice	:= {}		// vetor com os campos virtuais 
Local aRCHVisualChoice 	:= {}		// vetor com os campos visuais
Local aRCHNotFields		:= {}		// vetor com os campos que nao serao visualizados
Local aColsRCHRec		:= {}		// vetor contendo os recnos dos registros 
Local nRCHXs			:= 0.00		// variavel com a quantidade de campos da tabela
Local aColsEnChoice 	:= {}		// vetor com as colunas da Enchoice RCH
Local aSvEnchoice		:= {}		// vetor com a copia de aColsEnchoice para verificar se houve alteracoes

// variavel para getdados da tabela RCF //
Local aRCFNotFields		:= {}		// vetor com os campos que nao seria visualizados
Local aRCFVirtGd		:= {}		// vetor com os campos virtuais                  
Local aRCFCcpoKey		:= {}		// vetor com os campos chaves de RCF
Local bRCFDelOk			:= { || Gp400DelOk() }
Local nRCFUsado			:= 0.00 	// variavel que retorna a quantidade de campos da tabela 
Local aRCFVisualGD		:= {} 		// vetor com os campos visuais
Local aRCFSvCols		:= {}		// vetor com a copia da aRCFCols para verificar se houve alteracoes

// variavel para getdados da tabela RCG //
Local aRCGSvCols		:= {}		// vetor com a copia da aRCGColsAll para verificar se houve alteracoes
Local aRCGVirtGd		:= {}  		// vetor com os campos virtuais
Local aRCGVisualGd		:= {} 		// vetor com os campos visuais
Local aRCGColsRec		:= {}		// vetor contendo os recnos dos registros 
Local aRCGNotAlter		:= {}		// campos nao alteraveis
Local aRCGAltera		:= {}		// campos que permitem alteracao
Local aRCGNotFields		:= {}		// vetor com os campos que nao serao visualizados 
Local nRCGUsado			:= 0.00   	// variavel que retorna a quantidade de campos da tabela

// variaveis da janela //
Local bSet15		:= { || NIL }		// Bloco com as validacoes do botao OK
Local bSet24		:= { || NIL }		// Bloco com as validacoes do botao Cancelar
Local bDialogInit	:= { || NIL }		// Inicializacao do Dialog

// variaveis do tipo objetos // 
Local oDlg			:= NIL				// objeto de dialogo 
Local oFont	
Local oGroup

// variaveis para controle de coordenadas da janela //
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}
Local aObjCoords		:= {}


Local cKeySeek
Local bSkip  

// variaveis privadas da Enchoice da tabela RCH //
Private aEnchoice	:= {}				//vetor com o cabecalho da Enchoice RCH (utilizada por chamadas da tabela SX3)
Private aRCHDados	:= {}				//vetor com campos chaves de RCH - Controle para verificar Validacao (EnchoTudOK)
Private cFilRCH 	:= xFilial("RCH")	// Filial corrente -variavel corrente utilizada no programa inteiro 
Private dRCHDtIni	:= ctod("//")		//data Inicial - flag para controle de alteracao pelo usuario para alimentar a RCG
Private dRCHDtFim	:= ctod("//")		//data Final - flag para controle de alteracao pelo usuario para alimentar a RCG


// variaveis privadas da GetDados da tabela RCF //
Private aRCFHeader	:= {}				//vetor com o cabecalho da GetDados
Private aRCFCols	:= {}				//vetor com as colunas da GetDados 
Private aRCFColsRec	:= {}				// vetor que contem os Recnos da tabela  
Private aSvColsRCH	:= {}				//vetor auxiliar da GetDados  

// variaveis privadas da Getdados da tabela RCG //
Private aRCGCols		:= {}			//vetor contendo os campos   
Private aRCGHeader		:= {}			//vetor contendo o cabecalho
Private aRCGColsAll		:= {}			//matriz com os registros e campos da tabela RCG
Private aRCGAllHeader	:= {}			//vetor contendo o cabecalho - todos

// variaveis do tipo objetos //  
Private oEnchoice	:= NIL				//enchoice
Private oGetDados	:= NIL				//GetDados da Tabela RCF
Private oGetDadosRCG:= NIL				//GetDados da Tabela RCG
 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis lModPadrao                                                   ³   
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private cProcesso	:= RCH->RCH_PROCES                             //Processo de calculo
Private cProcDesc	:= fDesc("RCJ", RCH_PROCES, "RCJ->RCJ_DESCRI") 
Private cRoteiro 	:= RCH->RCH_ROTEIR 			   					//Roteiro de calculo 
Private cPeriodo	:= RCH->RCH_PER 									//Periodo 
Private cNumPag		:= RCH->RCH_NUMPAG								//Num.Pagamento 
Private cMes		:= RCH->RCH_MES									//Mes
Private cAno		:= RCH->RCH_ANO									//Ano 	
Private aRotProc	:= {} 											//Vetor com  o Roteiro por processo
Private aRG6		:= {} 											//Vetor com  os 

Private bChange     := {|| NIL}
Private cQuery		:= ""											// Utilizacao de Query para Selecao de Dados
Private lTemPadrao	:= .F. 	   										// Indica se tem  padrao de calendario no Roteiros por processo 
Private lRotProc	:= .F. 		

Private oRoteiro 
Private oGetRCH		:= NIL 											//GetDados da Tabela RCH

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Monta os Dados do RCH
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

aRCFCcpoKey := { "RCF_TNOTRA" } 
Begin Sequence 


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe algum dado no arquivo                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "RCF") 
	dbSetOrder(3)	//#
	If lAchou:= ( RCF->(dbSeek(  xFilial("RCF")+ cProcesso + cPeriodo + cNumpag + cRoteiro)  )) 
		nCnt++ 
	EndIF 

	If nCnt > 0  .And. nOpc = 3    						//--Quando Inclusao e existir Registro 
		Help(" ",1,"A400EXISTCALEN")					//--Ja existe calendario cadastrado para este periodo 
		Break
	Elseif nCnt = 0 .And. nOpc # 3  					//--Quando Nao for Inclusao e nao existir Registro 
		Help(" ",1,"A400NAOREG") 						//-- Nao existe registro 
		Break
	Endif

 	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	Monta os Dados para a Enchoice
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
	If nOpc==4 
		cKeySeek:= ( RCH->(RCH_FILIAL + RCH_PER + RCH_NUMPAG + RCH_PROCES + RCH_ROTEIR ) )
		bSkip 	:= { ||  &("RCH_FILIAL") + &("RCH_PER") + &("RCH_NUMPAG") + &("RCH_PROCES") + &("RCH_ROTEIR") <> cKeySeek }
	Endif 
  	  
	aAdd( aRCHNotFields , "RCH_FILIAL"  )
	aColsEnChoice	:= RCH->(GdMontaCols(	@aEnChoice			,;	//01 -> Array com os Campos do Cabecalho da GetDados
										 	@nRCHXs				,;	//02 -> Numero de Campos em Uso
										 	@aRCHVirtChoice		,;	//03 -> [@]Array com os Campos Virtuais
										 	@aRCHVisualChoice	,;	//04 -> [@]Array com os Campos Visuais
										 	NIL					,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
										 	aRCHNotFields		,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
										 	,,,, bSkip			 ;  //11 -> bSkip - filtrar somente a chave
										 );
							)  									//em PonxFun.prw
	aSvEnchoice		:= aClone( aColsEnChoice )					//copia para vetor para verificar se houve alteracao
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
	³ quivo														   ³
	³ Permite montagem da Enchoice para que seja possivel utilizar ³
	³ funcoes genericas do GPEA400                                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/	
	For nX := 1 To nRCHXs 
		aAdd( aRCHFields , aEnchoice[ nX , 02 ] ) 
		Private &( "M->"+aEnchoice[ nX , 02 ] ) := aColsEnChoice[ 01 , nX ] 
	Next nLoop 
	
	aAdd(aRCHDados, aClone(aColsEnChoice[1])) 
	
	// variaveis para controle de alteracao do periodo - recalculo do calendario //
	dRCHDtIni		:= M->RCH_DTINI	// carga inicial
	dRCHDtFim		:= M->RCH_DTFIM	// carga inicial
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	Monta as GetDados de RCF e RCG (criar a matriz principal contendo todos os reg istros de RCG)
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
	MsAguarde( { || Gpea400AmbPrep(	nOpc,;			//01 -> opcao selecionada pelo usuario
									@aRCFNotFields,;//02 -> campos que nao serao apresentados RCF
									@aRCFVirtGd,;	//03 -> vetor com os campos virtuais
									@aRCFVisualGD,;	//04 -> vetor com os campos visuais
									@aRCFSvCols,; 	//06 -> vetor com a copia da aRCFCols para verificar se houve alteracoes
									@nRCFUsado,;	//07 -> numero de campos usados RCF
									aRCGSvCols,;	//10 -> clone da Cols do RCG
									aRCGVirtGd,;	//11 -> campos Virtuais
									aRCGVisualGd,;	//12 -> campos visuais
									@aRCGNotFields,;//13 -> campos que nao serao apresentados											
									aRCGColsRec,;	//14 -> Recnos dos registros 
									aRCGNotAlter,;	//15 -> campos nao alteraveis
									aRCGAltera;		//16 -> campos alteraveis	
								  ) } , OemToAnsi( STR0008 )   , OemToAnsi( STR0009 ) )	//"Aguarde!"###"Preparando o Ambiente..."
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize() 
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 } 
	aAdd( aObjCoords , { 015 , 20, .T. , .F. } )
	aAdd( aObjCoords , { 040 , 40, .T. , .T. } )
	aAdd( aObjCoords , { 000 , 000, .T. , .T. } )
	
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Inicializacao do Dialog            	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	bDialogInit_		:= { ||;
								CursorWait()							,;
								EnchoiceBar( oDlg , bSet15 , bSet24 )	,;
									RstEnchoVlds()							,;	// funcao em RhLibMgt.prx
								CursorArrow()							 ;
					   }	
	
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal                                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0001 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
			
		@ aObjSize[1,1] , aObjSize[1,2]+2 GROUP oGroup 	TO  aObjSize[1,3], (aObjSize[1,4]/3)-5 LABEL OemToAnsi(STR0010) OF oDlg PIXEL			 // Processo 
		@ aObjSize[1,1]+((aObjSize[1,3]-aObjSize[1,1])/2) , aObjSize[1,2]+4 SAY  cProcesso + " " + cProcDesc  SIZE 150,10 OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont 

		@ aObjSize[1,1] , (aObjSize[1,4]/3) GROUP oGroup 	TO  aObjSize[1,3], ((aObjSize[1,4]/3)*2)-5 LABEL OemToAnsi(STR0011) OF oDlg PIXEL   			//"Roteiro" 
		@ aObjSize[1,1]+((aObjSize[1,3]-aObjSize[1,1])/2) , (aObjSize[1,4]/3)+4 SAY cRoteiro  	SIZE 040,10 OF oDlg PIXEL FONT oFont 
		oGroup:oFont:= oFont 
		
		@ aObjSize[1,1] , (aObjSize[1,4]/3)*2 	GROUP oGroup 	TO  aObjSize[1,3], aObjSize[1,4]-5  LABEL OemToAnsi(STR0012) OF oDlg PIXEL			// "Periodo" 
		@ aObjSize[1,1]+((aObjSize[1,3]-aObjSize[1,1])/2) , ((aObjSize[1,4]/3)*2)+4 SAY cPeriodo + " " + cNumpag	 SIZE 100,10  OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont
	
		oGetDados	:= MsNewGetDados():New(	aObjSize[2,1],;  		// nTop 
											aObjSize[2,2],;			// nLelft
											aObjSize[2,3],;			// nBottom
											aObjSize[2,4],;			// nRright
											IF(nOpc==2.Or.nOpc==5,0, GD_INSERT+GD_UPDATE+GD_DELETE	),; // controle do que podera ser realizado na GetDado - nstyle
											"Gp400RCFLOk",;			// funcao para validar a edicao da linha - ulinhaOK
											"Gp400RCFTOk",;			// funcao para validar todos os registros da GetDados - uTudoOK
											NIL,;					// cIniCPOS
											NIL,;					// aAlter
											0,;						// nfreeze
											99999,;					// nMax
											NIL,;					// cFieldOK
											NIL,;					// usuperdel
											bRCFDelOk,;				// bloco com funcao para validar registros deletados (Gp490DelOk())
											oDlg,;                 	// objeto de dialogo - oWnd
										    aRCFHeader,;			// Vetor com Header - AparHeader
										    aRCFCols;				// Vetor com Colunas - AparCols
										  )
	
	    // evento bChange - Efetuara a troca dos registros da tabela RCG para os turnos selecionados em RCF //
		oGetDados:bChange := { || ;
									Gpea400AllTrf(	"RCG" 			    ,;	//01 -> Alias do Arquivo
													oGetDados		    ,;	//02 -> Objeto GetDados para o RCF
													@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
													aRCGHeader			,;	//04 -> Cabecalho
													.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
													.F.			    	,;	//08 -> Se transfere do aCols para o aColsAll
													.T.				     ;	//09 -> Se transfere do aColsAll para o aCols
	 		  									 ),;
									oGetDadosRCG:Goto( 1 ),;
									oGetDadosRCG:Refresh();
			  				  		}
	
		// evento bGotFocus - Na entrada da getdados (RCF), validar Enchoice e executar o Calculo do Calendario //
		oGetDados:oBrowse:bGotFocus := { || CalcCalendar(	oGetDados		,;	//Objeto que esta realizando a chamada
	  														aRCGNotFields	,;	//Campos nao visuais - RCG
	  														aRCFCcpoKey		,;	//Campos Chaves de RCF
															@nRCGUsado		,;	//Numero de campos usados - RCG
															nOpc			 ;	//Tipo de Acesso do menu
	   														),;						//Funcao Local
	   										}   
	   										
	   										
		oGetDadosRCG:= MsNewGetDados():New( aObjSize[3,1],;		  	// nT
										     aObjSize[3,2],;		// nL
											 aObjSize[3,3],;		// nB
											 aObjSize[3,4],;		// nR
											 IF(nOpc==2.Or.nOpc==5,0, GD_UPDATE ),; // controle do que podera ser realizado na GetDado - nstyle
											 NIL,;					// funcao para validar a edicao da linha - ulinhaOK
											 NIL,;					// funcao para validar todas os registros da GetDados - uTudoOK
											 NIL,;					// cIniCPOS
											 NIL,;					// aAlter
											 0,;					// nfreeze
											 99999,;				// nMax
											 NIL,;					// cFieldOK
											 NIL,;					// usuperdel
											 NIL,;					// udelOK
											 oDlg,;                	// objeto de dialogo - oWnd
										     aRCGHeader,;			// Vetor com Header -  AparHeader
	 										 GdRmkaCols(aRCGHeader,.F.); 	// Vetor com Colunas - AparCols
										   )
	
		// Na entrada da GetDados (RCG) validar a enchoice e calcular o calendario // 
		oGetDadosRCG:oBrowse:bGotFocus := { || 	CalcCalendar(	oGetDadosRCG     	,;	//Objeto que esta realizando a chamada
												   					aRCGNotFields	,;	//Campos nao visuais - RCG
												   					aRCFCcpoKey		,;	//Campos Chaves de RCF
																	@nRCGUsado		,;	//Numero de campos usados - RCG
																	nOpc			 ;  //Opcao do Menu
	   																),;						//Calcular os dias
											}
													
		// Na saida da GetDados (RCG) atualizar a Matriz Principal (Mae) //
		oGetDadosRCG:oBrowse:bLostFocus := {|| 	Gpea400AllTrf(	"RCG"   			,;	//01 -> Alias do Arquivo
																oGetDados			,;	//02 -> Objeto GetDados para o RCF
																@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
																aRCGHeader			,;	//04 -> Aheader
																.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
																.T.		    		,;	//08 -> Se transfere do aCols para o aColsAll
																.T.			     	;	//09 -> Se transfere do aColsAll para o aCols
							      							  );						//funcao local
			    							}														
	
		// Obrigatorio: MatxAFun.prx - Verifica se os campos obrigatorios foram preenchidos corretamente //	
		// EnchoTudOK: PonxFun.prx - faz a validacao dos campos de acordo com os parametros setados no SX3 //
	   	bSet15		:= { ||IF( 	ValidSet15(nOpc			,;	// opcao do menu
							   aRCGNotFields,;	// campo nao visiveis de RCG
						       aRCFCcpoKey	,;	// campos chaves
							   @nRCGUsado	 ;	// quantidade de campos editaveis
							   ),;
							( nOpcAlt := 1.00 , oDlg:End() ),;
							( nOpcAlt := 0.00 , oDlg:End() ) )}
		bSet24		:= { ||oDlg:End() }
	
	ACTIVATE MSDIALOG oDlg ON INIT Eval( bDialogInit_ )
		
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Quando Confirmada a Opcao e Nao for Visualizacao Grava ou   Ex³
	³clui as Informacoes do RCH. RCF e RCG						   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF nOpcAlt == 1 .and. nOpc!= 2 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravando/Incluido ou Excluindo Informacoes do RCH/RCF/RCG    ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GPA490Grava( 	cAlias,;			//Alias pai - RCH
						nOpc,;				//Opcao da operacao 
						nReg,;				//Registro pai - RCH
						aColsEnchoice,;		//Cols da Enchoice - RCH
						aSvEnchoice,;		//Clone de aEnchoice - RCH
						aRCHVirtChoice,;	//Campos virtuais da enchoice - RCG 
						aRCFSvCols,;		//Clone de aRCFCols - RCF
						nRCFUsado,;			//Qtde de Campos usados - RCF
						aRCGSvCols,;		//Clone de ARCGCols - RCG
						aRCGColsRec;		//Vetor com Recnos de RCG
					)
	EndIF
	
End Sequence 
	



/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura os Dados de Entrada 											 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aAreaRCH )

If ( nOpc == 3 )
	MBrChgLoop(.F.)
EndIf	

Return(nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA490Grava  ³Autor³Natie Sugahara    1a V³ Data ³18/06/2002³
³          ³             ³Autor³Mauricio Takakura 2a V³ Data ³28/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPA490()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPA490Grava(	cAlias,;			//Alias do arquivo principal - RCH
								nOpc,;				//Opcao de Acordo com aRotina
							 	nReg,;				//Numero do Registro do Arquivo Pai ( RCH )
							 	aColsEnChoice,;		//Cols da Enchoice - RCH
							 	aSvEnchoice,;		//Clone do Vetor aEnchoice - para comparacao
							 	aRCHVirtChoice,;	//Campos Virtuais do Arquivo Pai ( RCH )
							 	aRCFSvCols,;		//Clone de aRCFCols - RCF
								nRCFUsado,;			//Qtde de Campos usados - RCF
								aRCGSvCols,;		//Clone de ARCGCols - RCG
								aRCGColsRec;		//Vetor com os Recnos de RCG
						   )

// variaveis auxiliares //
Local nChoice		:= 0				//variavel utilizada para for/while
Local nX			:= 0				//utilizado em While/For
Local nY			:= 0				//utilizado em While/For
Local nPosCampo		:= 0				//posicao do campo para gravacao
Local cCampo		:= ""				//nome do campo a gravar - utilizado com Macro
Local xConteudo 	:= ""				//valor do campo a ser gravado
						   							  
// variaveis de tratamento da Tabela RCF - GetDados //
Local aColsRCF 		:= aClone(oGetDados:aCols)	//colunas alteradas na getdados da tabela RCF
Local nColsRCF		:= Len(	aColsRCF )		//numero de colunas de RCF
Local nAcolsRCF 	:= Len( aRCFColsRec )	//posicao do registro
Local nHeaders		:= Len(	aRCFHeader )	//qtde de campos no Aheader da RCF
Local nPosGhostCol	:= 0.00					//posicao do campo para filtro
Local nPosTnoTra	:= 0.00					//posicao do campo Turno de Trabalho
Local nPosSemana	:= 0.00					//posicao do campo Semana
Local cSortKey		:= ''					//string com filtro
Local bSortRCF		:= {|| NIL }			//code-block com filtro 

// variaveis de tratamento da Tabela RCH - Enchoice //
Local cKey			:= ""    			//valor do campo chave

// variaveis de tratamento da Tabela RCG - Enchoice //
Local aColsRCG		:= {}				//dados de RCG
Local nColsRCG		:= 0				//numero de colunas de RCG
Local nDeleted		:= 0				//registro deletado? 

DEFAULT nOpc			:= 0.00			//opcao do menu selecionado
DEFAULT nReg			:= 0.00			//recno do registro pai
DEFAULT aRCHVirtChoice	:= {}			//campos virtuais da tabela pai - RCH

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Se for Exclusao ( nOpc == 5 )								   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF ( nOpc == 5 ) 
	IF !Empty( nReg )
		cKey := GetMemVar( "RCH_PROCES" )+GetMemVar("RCH_PER")+GetMemVar("RCH_NUMPAG")+GetMemVar("RCH_ROTEIRO") // GetMemVar() Pega o valor de uma variavel - Funcao: GPEXFORM.PRX
		fDeletaItens( cAlias , nReg , nOpc , cKey) // funcao local - validacao e exclusao
	Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Se for Inclusao/Alteracao ( nOpc == 3 .or. nOpc == 4 )	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
ElseIF ( nOpc == 3 .OR. nOpc == 4 )
	// gravado em um vetor para verificar se houve alteracao //
    //	For nChoice := 1 To nChoices
	//	aColsEnChoice[ 01 , nChoice ] := &( "M->"+aEnchoice[ nChoice , 02 ] )
	//Next nChoice
 
	//-- Compara os arrays na alteracao caso nao houve modificacao nao grava  
	If nOpc == 3 .and. (fCompArray(aColsRCF,aRCFSvCols) .and. fCompArray(aRCGColsAll, aRCGSvCols))  
		Return 
	Endif  

	Begin Transaction 
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravacao da Tabela RCF     	  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

		// retornar a posicao correta do vetor - sincronizar aCols com aRCFColsRec //
		nPosGhostCol := GdFieldPos( "GHOSTCOL"	, aRCFHeader )
		cSortKey := 'X['+Str(nPosGhostCol)+'] < Y[' +Str(nPosGhostCol)+']'
		bSortRCF := &("{|X,Y|" + cSortKey + "}")
		aSort( aColsRCF , NIL , NIL , bSortRCF )
		
		// posicionar no primeiro registro de RCF //
		For nX = 1 To nColsRCF
			dbSelectArea("RCF")		
			If nX <= nAcolsRCF	//Registro de Alteracao
		        dbGoto(aRCFColsRec[nX])
                RecLock("RCF",.F.,.T.)
        		If aColsRCF[nX,nRCFUsado+1]		//Registro excluido na RCF
        		    
        			// deletar os registros na tabela RCG //
    			    cKey := RCF->(RCF_FILIAL+RCF_PROCES+RCF_PER+RCF_SEMANA+RCF_ROTEIR+RCF_TNOTRA)
        			fDelItensRCG(cKey)
       			       			
            		RCF->( dbDelete() )
            		Loop
        		Endif
            Else   				//Registro de Inclusao
		       	// Verifica se Nao esta Deletado no aCols //
		       	If aColsRCF[nX,nRCFUsado+1]  == .F.
		       		If Empty(GdFieldGet( "RCF_TNOTRA" , nX , NIL , aRCFHeader, aColsRCF ))
		       			Loop
		       		EndIf
		       		
        		  	RecLock("RCF",.T.,.T.)        		  	
		          	RCF->RCF_FILIAL	:= cFilRCH
					RCF->RCF_PER	:= M->RCH_PER
       			Else
            		Loop
       			Endif
       		Endif
       		     
       		// gravacao dos campos comuns em RCF //
			RCF_PROCES 	:= M->RCH_PROCES
			RCF_ROTEIR	:= M->RCH_ROTEIR
			RCF_MES		:= M->RCH_MES
			RCF_ANO		:= M->RCH_ANO
			RCF_SEMANA  := M->RCH_NUMPAG
	    	For nY := 1 To nHeaders
    	    	cCampo    := Trim(aRCFHeader[nY][2])
        		xConteudo := aColsRCF[nX,nY]
	        	&cCampo := xConteudo
	    	Next nY
		    RCF->( MsUnlock() )
		Next nX
		     
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravacao dos dados de RCG                                    ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbSelectArea("RCG")
 		aColsRCG 	:= aClone(aRCGColsAll)
 		nColsRCG	:= Len(	aColsRCG )
 		
		nPosGhostCol := GdFieldPos( "GHOSTCOL"	, aRCGAllHeader )
		For nX := 1 To nColsRCG
		    If ((Val(aColsRCG[nX, nPosGhostCol]) = 0) .And. aColsRCG[nX, Len(aRCGAllHeader)+1]) .Or.;
		    	 Empty(GdFieldGet( "RCG_DIAMES" , nX , NIL , aRCGAllHeader, aRCGColsAll ))
		       Loop
		    Endif
		    
			If Val(aColsRCG[nX, nPosGhostCol]) > 0   // Alteracao
				dbGoto(aRCGColsRec[Val(aRCGColsAll[nX, nPosGhostCol])])
                RecLock("RCG",.F.,.T.)
                nDeleted := aColsRCG[nX,Len(aRCGAllHeader)+1]
        		If nDeleted		//Registro excluido na RCF
        		    
        			// deletar os registros na tabela RCG //
            		RCG->( dbDelete() )
            		Loop
				Endif
			Else  		// novo registro			
				RecLock( "RCG" , .T. , .T. )  // incluir novo registro no banco
				
				// campos comuns ao registro //
				RCG->RCG_FILIAL	:= cFilRCH
				RCG->RCG_PER	:= M->RCH_PER
				RCG->RCG_PROCES	:= M->RCH_PROCES
				RCG->RCG_ROTEIR := M->RCH_ROTEIR
				nPosTnoTra		:= GdFieldPos( "RCG_TNOTRA"	, aRCGAllHeader )
				nPosSemana 		:= GdFieldPos( "RCG_SEMANA"	, aRCGAllHeader )
				RCG->RCG_TNOTRA := If( nPosTnoTra > 0, aRCGColsAll[nX, nPosTnoTra ], "" )
				RCG->RCG_SEMANA := If( nPosSemana > 0, aRCGColsAll[nX, nPosSemana ], "" )
			EndIf
			xConteudo	:= ""
			nHeaders	:= Len(	aRCGHeader )
			
			// campos da GetDados //
			For nY := 1 To nHeaders
			    cCampo := Trim(aRCGHeader[nY][2])
			    If cCampo == "GHOSTCOL"  .Or. cCampo == "RCG_DESDIA"
			      Loop
			    EndIf
			    nPosCampo := GdFieldPos( cCampo, aRCGAllHeader )
			    If nPosCampo > 0
					xConteudo	:= aRCGColsAll[nX,nPosCampo]
					&cCampo 	:= xConteudo
				EndIf
			Next nY 
			RCG->( MsUnlock() )
		Next nX	
	End Transaction
EndIF

Return( NIL )




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Microsiga           º Data ³  09/21/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Isola Opcoes de Menu para que as opcoes da rotina possam    º±±
±±º          ³ser lidas pelas bibliotecas FrameWork                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define array contendo as Rotinas a executar do programa      ³
³ ----------- Elementos contidos por dimensao ------------     ³
³ 1. Nome a aparecer no cabecalho                              ³
³ 2. Nome da Rotina associada                                  ³
³ 3. Usado pela rotina                                         ³
³ 4. Tipo de Transa‡„o a ser efetuada                          ³
³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
³    2 - Simplesmente Mostra os Campos                         ³
³    3 - Inclui registros no Bancos de Dados                   ³
³    4 - Altera o registro corrente                            ³
³    5 - Remove o registro corrente do Banco de Dados          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Local aRotina :={;
					{ STR0002 , "PesqBrw"		, 0 , 1, ,.F. } ,;	//"Pesquisar"
					{ STR0003 , "GPA490MANU"	, 0 , 2 } ,;		//"Visualizar"
					{ STR0004 , "GPA490MANU"	, 0 , 3 } ,;		//"Incluir"  
					{ STR0005 , "GPA490MANU"	, 0 , 4 } ,;		//"Alterar"  
					{ STR0006 , "GPA490MANU"	, 0 , 5 } }			//"Excluir"  
 
Return aRotina  