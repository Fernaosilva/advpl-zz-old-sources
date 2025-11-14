#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEA1400.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "HEADERGD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                        
±±ºPrograma  ³GPEA400   ºAutor  ³Natie          1 Versaoº Data ³  01/12/03   º±±
±±º          ³          ºAutor  |Mauricio Taka. 2 Versaoº Data ³  28/06/04   º±±
±±º          ³          ºAutor  |Natie          3 Versaoº Data ³  20/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Cadastro do Calendario.                              º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Mauricio    ³28/06/04³      ³Reestruturacao do sistema para atender as    ³±±
±±³Takakura    ³        ³      ³regras de negocio do Mexico                  ³±± 
±±³Mauricio T. ³18/09/06³      ³Inclusao de chave na busca da tabela RCH     ³±±
±±³Mauricio T. ³05/10/06³      ³Tratamento para AS/400.                      ³±±
±±³Luiz Gustavo|05/01/07³Melhor³Inclusao da funcao MenuDef() para versao     ³±± 
±±³      	   ³--------³------³9.12.                                        ³±±
±±³Natie 	   ³18/10/07³------³Desvincular periode do calendario e turno    ³±±
±±³      	   ³--------³------³para utilizacao no novo Modelo               ³±±
±±³Natie 	   ³07/12/07³------³ajuste no teste para montar novo periodo     ³±±
±±³Natie 	   ³28/12/07³------³Inclusao do botao de pesquisa ;              ³±±
±±³      	   ³--------³------³Ajuste na tela p/inclusao das descriçoes e   ³±±
±±³      	   ³--------³------³mostrar qual o periodo selecionado           ³±±
±±³Natie       ³06/03/08³----- ³Ajuste no RCH_PERSEL - 1=Sim / 2=Nao         ³±±
±±³Natie       ³07/03/08³----- ³Criar variaveis de memoria Modelo 2	         ³±±
±±³Mauricio T. ³16/04/08³----- ³Erro na digitacao da execucao da funcoa	OemTo³±±
±±³      	   ³--------³------³Ansi.                                        ³±± 
±±³Erika       ³23/05/08³----- ³Ajuste nos indices das tabelas RCF e RCG para³±±
±±³            ³        ³      ³compatibilizar dicionarios R1.2 e Mexico e   ³±±
±±³            ³        ³      ³Alteracao do CH para compatibilizar dicionari³±±
±±³            ³        ³      ³os Mexico e R 1.2.                           ³±±
±±³Natie       ³05/06/08³------³compatibilizar dicionarios R1.2 e Mexico e   ³±±
±±³Valdeci Lira|23/06/08³------³Adicionada verificacao do modo de compar-    ³±± 
±±³            ³        ³      ³tilhamento das tabelas RCJ e RCH, as         ³±±     
±±³      	   ³        ³      ³duas devem trabalhar com o mesmo modo        ³±±     
±±³Valdeci Lira|08/07/08³------³Incluida a alteração para que o modulo seja  ³±± 
±±³            ³        ³      ³considerado no momento da gravação           ³±±     
±±³Valdeci Lira|16/07/08³------³Incluida a funcao GPEA400_LOCKCPOS para con- ³±± 
±±³            ³        ³      ³trolar a liberacao dos campo RCH_PERSEL      ³±±     
±±³            ³        ³      ³RCH_STATUS e RCH_PDPERI		      	         ³±±     
±±³Valdeci Lira|18/07/08³150113³Forcado o cadastro de numero de pagamento ser³±± 
±±³            ³        ³      ³realizado com dois digitos                   ³±± 
±±³Valdeci Lira|21/07/08³150603³Inclusao de valor padrao no campo RCH_MODULO,³±± 
±±³            ³        ³      ³  com a variavel cModulo, quando necessario  ³±±
±±³Valdeci Lira|21/07/08³150639³Inclusao de valor padrao no campo RCH_MODULO,³±± 
±±³            ³        ³      ³para os dois parametros do MV_MODFOL         ³±±                  
±±³Renata E.   |16/09/08³152880³Ajuste na funcao fGravaRCF() para gravar o   ³±± 
±±³            ³        ³      ³ano e mes (RCG_ANO, RCG_MES)		         ³±±                  
±±³Rogerio R.  |16/09/08³      ³Ajuste na montagem da tela                   ³±± 
±±³Marcos Kato |29/09/08³      ³Nao apresentar os campos PERSEL, STATUS e    ³±±
±±³            |        ³      ³PDPERI para folha modelo 1.                  ³±±
±±³Ademar Jr.  |03/10/08³154182³-Retirado o Inicializador Padrao do GhostCol ³±±
±±³            |        ³      ³na funcao Gpea400AmbPrep pra nao recriar Nrs.³±±
±±³            |        ³      ³-Retirado a criacao de um novo campo GHOSTCOL³±±
±±³            |        ³      ³pois ele estava ficando Duplicado.           ³±±
±±³Mauricio T. |20/10/08³------³Ajuste da Carga dos Periodos Padroes.        ³±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data   ³ FNC            ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Valdeci Lira³07/01/09³00000008722/2008³Adicionado a rotina de copiar periodos para  ³±±
±±³            ³        ³                ³outro processo+roteiro e adicionado o valid. ³±±
±±³            ³        ³                ³para verificar se existe pelo menus um period³±±
±±³            ³        ³                ³selecionado no processo+roteiro corrente     ³±±
±±³Rogerio R.  ³18/02/09³00000003799/2009³Ajuste na validacao e consulta padrao dos    ³±±
±±³            ³        ³                ³campo RCH_CRITER e RCH_SEQUE                 ³±±
±±³Rogerio R.  ³12/05/09³00000010402/2009³Solicitar a data inicial do periodo quando   ³±±
±±³            ³        ³                ³não estiver preenchida                       ³±±
±±³Leandro Dr. ³15/05/09³00000011551/2009³Ajuste para que os campos RCH (PERSEL, STATUS³±±
±±³            ³        ³                ³e PDPERI) sejam visiveis no SIGAPON.         ³±±
±±³Valdeci Lira³29/05/09³00000013539/2009³Ajuste para resgatar o conteudo de RCH_PER   ³±±
±±³Valdeci Lira³06/04/09³----------------³Verificacao de chave duplicada considerando  ³±±
±±³            ³        ³                ³SUPER FILTRO                                 ³±±
±±³Adilson S   ³05/08/09³----------------³Inclusao do GETAREA e RESTAREA na tabela RCH.³±±
±±³Adilson S   ³22/08/09³----------------³Carga dos campos RCF p/ variaveis de memoria.³±±
±±³Reginaldo G ³22/09/09³----------------³Ajuste para utiliazação do SuperFiltro       ³±±
±±³Tiago Malta ³28/10/09³----------------³Criado Verificação da existencia do objeto   ³±±
±±³            ³        ³                ³ oGetRCH na função GPEA400_LOCKCPOS.         ³±±
±±³Silvia Tag. ³27/11/09³0000000288752009³Ajuste para que seja substituido os dias de  ³±±
±±³            ³        ³                ³ DSR para Nao trabalhado - ARgentina.        ³±±
±±³Rodrigo L.  |07/01/11³000000297352010 ³Ajuste de rotinas dos módulos p/ atender a   ³±±  
±±³            ³        ³                ³Nova Interface Totvs 11 utilizando a função  ³±± 
±±³ 		   ³		³				 ³MsAdvSize(p/ flexibilidade da tela de        ³±±
±±³ 		   ³		³				 ³acordo com a resolução). E reescrita das     ³±±
±±³ 		   ³		³				 ³janelas que ainda possuem Barra de botões,   ³±±
±±³ 		   ³		³				 ³para utilização da Enchoicebar. 			   ³±± 
±±³Christiane V³18/10/11³00000026171/2011³Correção na cópia e exclusão de períodos     ³±±
±±³Christiane V³10/11/11³00000028792/2011³Apresentação de mensagem na geração a partir ³±±
±±³            ³        ³         TDZAJZ ³do período padrão qdo não tem data inicial.  ³±±
±±³Emerson Camp³17/11/11³00000029574/2011³Validar todos os cadastros no modelo 2 para  ³±±
±±³            ³        ³         TEACFI ³que o processo seja preenchido (obrigatorio  ³±±
±±³            ³        ³                ³somente no modelo 2)                         ³±±
±±³Mohanad Odeh³18/11/11³00000028643/2011³Criada função AjustaSix() para incluir indice³±±
±±³            ³        ³          TDYUBF³ de Ordem 2 na tabela SIX                     ±±
±±³Christiane V³07/12/11³00000028792/2011³Correção do Error Log na geração a partir do ³±±
±±³            ³        ³         TDZAJZ ³per. padrão qdo o mesmo não está cadastrado  ³±± 
±±³Raquel Hager³10/01/12³00000033622/2011³Inclusao na função AcertSXB para traducao  de³±±
±±³            ³        ³         TEGJT8 ³campos da consulta padrao RCJ.               ³±±
±±³Marcelo F.  |08/02/12³ARG11.6-RH 	 ³Requisito 001 - Liq Mensual				   ³±±    
±±³Claudinei S.³15/05/12³TEXOPZ          ³Ajuste na fVldPer para permitir alteracao do ³±±
±±³            ³        ³                ³Cod.Periodo quando criado por periodo padrao.³±±  
±±³Christiane V³23/05/12³00000012306/2012³Correção na seleção do crit. a partir do F3 e³±±  
±±³            ³        ³          TEZNPH³consistencia da sequencia com crit.acumulac. ³±±  
±±³R.Berti     ³24/05/12³TF4000          ³MEX/ARG: Ajuste no campo RCH_DTCORT p/ USADO.³±±  
±±³Glaucia M.  ³28/05/12³00000010267/2012³ARG Retirada de Ajuste RCH_DTCORT p/ USADO.  ³±±  
±±³            ³        ³		   TEWDXH³Ajuste de CH também da str00070 espanhol.    ³±±
±±³Fabio G.    ³11/06/12³		   TFDW56³Ajuste Ajuste na funcao GPEDiaSem na inclusao³±±  
±±³            ³        ³		         ³de Periodos.  							   ³±±
±±³Fabio G.    ³26/06/12³		   TFEONZ³Ajuste dos Helps para os campos CROTEiROS e  ³±±
±±³            ³        ³                ³RCH_STATUS.  								   ³±±
±±³Ademar Jr.  ³24/10/13³PRJ. M_RH001    ³-GSP-Implementado campos que nao devem apa-  ³±±
±±³            ³        ³REQ. 002098     ³     recer no browse do RCF, pois sao iguais ³±±
±±³            ³        ³                ³     ao cabecalho (RCH).                     ³±±  
±±³Laura Medina³03/01/14³                ³ Modificación para que se agregue un estatus ³±±
±±³            ³        ³                ³ (RCH_STATUS) 6=RecTimbrado.                 ³±± 
±±³Raul Ortiz  ³30/04/14³TPEHYX          ³Modificacion en comprobacion de la existancia³±±
±±³            ³        ³  				 ³de la consulta especifica CRTACU             ³±±
±±³Alf. Medrano³23/02/15³PRJ. M_RH008    ³Se agrega Funcion RCHFIL01() filtro para     ³±±
±±³            ³        ³REQ.169816      ³Consulta estandar RCHRY. Chile               ³±±
±±³M.Camargo   ³20/04/16³TV2989          ³Consulta SRY RY_ROTEIR=R                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  GPEA400()
	Local aAreaAlias	:= {}
	Local aIndex		:= {}
	Local cFiltra		:= ""
	
	Static lValEnchoice										// utilizado para o controle da Enchoice
	Static lFirstDelOk										// controle de Delecao de RCF
	
	Private lModPadrao      := iIf(MV_MODFOL==NIL, SuperGetMv("MV_MODFOL",NIL,"1")=='1', MV_MODFOL == '1')	// Modelo do SIGAGPE
	
	Private cAlias_		:= If(lModPadrao ,"RCH", "RCJ")		// RCJ - Cad.Processos 
	
	Private nRecno		:= 0
	
	Private aRotina 	:= MenuDef()
	Private bFiltraBrw	:= { || NIL }
	Private cCadastro   := OemToAnsi(STR0001)				// "Calendario "
	
	Private aColsRCHSF		:={}                      //vetor acols sem Filtro
	Private aHeaderRCHSF	:={}                                              
	Private	lF3Criter	  	:= .F. 	// variável que verifica se a chamada da consulta do critério foi efetuada a partir do F3 ou não
	
	AcertSX3()
	AcertSXB()
	AjustaHlp()
	
	If cPaisLoc $ "MEX|BOL"									// Ajuste Dicionario Mexico
		fAjustaSX3()
	Endif	
	
	If cPAISLOC == "MEX"
		dbSelectArea("SX9")
		dbSetOrder(2)
    	IF SX9->(!dbSeek("SRC"+"RCH"))
    	cMsgAlert := OemToAnsi(STR0094) + CRLF		//"Foi aplicado o Path de Periodos e nao foi executado o"
	    cMsgAlert += OemToAnsi(STR0096) + CRLF		//"programa de Atualizacao de Bases (RHUPDGPE)!"
	    cMsgAlert += OemToAnsi(STR0097)				//"Consulte o Administrador do Sistema." 
	
		MsgAlert( cMsgAlert, OemToAnsi(STR0095) ) 	// "Atencao"
	
		Return (Nil)

		EndIf
       	  
    EndIf	   	                                                                                         
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se as duas tabelas estao com o mesmo modo de compartilhamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iF !(Sx2ChkModo("RCJ", "RCH", .T.))
		Return (.F.)
	EndIf
	
	aAreaAlias	:= (cAlias_)->( GetArea() ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
	//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
	If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
	   cGsPubl := "3"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltra		:= ChkRh( FunName() , cAlias_ , "1" )  						// funName (PEGA o nome da funcao corrente)
	bFiltraBrw 	:= { || FilBrowse( cAlias_ , @aIndex , @cFiltra ) }
	Eval( bFiltraBrw )
	
	MBrowse(NIL, NIL, NIL, NIL, cAlias_, NIL, NIL, NIL, NIL, NIL, NIL)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw(cAlias_, aIndex)
	
	lValEnchoice := NIL
	lFirstDelOk	 := NIL
		
	RestArea( aAreaAlias ) 
Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400Manu³ Autor ³Natie Sugahara    1a V ³ Data ³01/12/2003³
³          ³          ³ Autor ³Mauricio Takakura 2a V ³ Data ³28/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Manutencao da Rotina de Cadastro de Calendario              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA400Manu( cAlias , nReg , nOpcX )							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias = Alias do arquivo                                   ³
³          ³nReg   = Numero do registro                                 ³
³          ³nOpc   = Numero da opcao selecionada                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GPA400MANU( cAlias , nReg , nOpc ) 

// variaveis de controle //
Local aSavePosRch		:= RCH->(GETAREA())
Local nOpcAlt			:= 0.00		// variavel de controle das alteracoes - utilizada para a gravacao
Local nX				:= 0.00		// variavel utilizada em loops
Local nUsado 			:= 0
Local nPosRec			:= 0 
Local nCoordLin

// variaveis para enchoice da tabela RCH //
Local nOpcNewGd			:= IF( nOpc == 2 , 0 , GD_INSERT + GD_UPDATE + GD_DELETE )
Local bSkip  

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
Local bRCHDelOk			:= { || Gp400RCHDelOk() } 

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

// variaveis para aButtons //
Local aButtons		:={}
Local bMontaPeriodo := { || MontaPeriodo(aRCHNotFields, nUsado , nOpc) }
Local bCopiaPeriodo := { || CopyPastePeriodo() }
Local bPesqPeriodo  := { || fPesqPer() }

// variaveis privadas da Enchoice da tabela RCH //
Private aEnchoice	:= {}				//vetor com o cabecalho da Enchoice RCH (utilizada por chamadas da tabela SX3)
Private aRCHDados	:= {}				//vetor com campos chaves de RCH - Controle para verificar Validacao (EnchoTudOK)
Private cFilRCH		:= ''				//filial corrente
Private nOpcx1		:= nOpc	
Private dRCHDtIni	:= ctod("//")		//data Inicial - flag para controle de alteracao pelo usuario para alimentar a RCG
Private dRCHDtFim	:= ctod("//")		//data Final - flag para controle de alteracao pelo usuario para alimentar a RCG

// variaveis privadas da GetDados da tabela RCF //
Private aRCFHeader	:= {}				//vetor com o cabecalho da GetDados
Private aRCFCols	:= {}				//vetor com as colunas da GetDados
Private aRCFColsRec	:= {}				//vetor que contem os Recnos da tabela 
Private aSvColsRCH	:= {}				//vetor auxiliar da GetDados  

// variaveis privadas da Getdados da tabela RCG //
Private aRCGCols		:= {}			//vetor contendo os campos   
Private aRCGHeader		:= {}			//vetor contendo o cabecalho
Private aRCGColsAll		:= {}			//matriz com os registros e campos da tabela RCG
Private aRCGAllHeader	:= {}			//vetor contendo o cabecalho - todos
Private aRCGColsRec		:= {}			// vetor contendo os recnos dos registros 

// variaveis do tipo objetos //  
Private oEnchoice	:= NIL				//enchoice
Private oGetDados	:= NIL				//GetDados da Tabela RCF
Private oGetDadosRCG:= NIL				//GetDados da Tabela RCG
 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis lModPadrao                                                   ³   
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private cProcesso		:= RCJ->RCJ_CODIGO 
Private cProcDesc		:= RCJ->RCJ_CODIGO	+ " - " + RCJ->RCJ_DESCRI 
Private cRoteiro 		:= SPACE(TamSX3("RCH_ROTEIR")[1]) 			   	//Roteiro de calculo 
Private cRoteiroAnt		:= SPACE(TamSX3("RCH_ROTEIR")[1]) 
Private cDescRoteiro	:= ""
Private cPerSel			:= ""
Private cPdPeriodo		:= "" 
Private cPdPeriodAnt	:= "" 
Private cDescPdPeriodo	:= "" 
Private aRotProc		:= {} 											//Vetor com  o Roteiro por processo
Private aRG6			:= {} 											//Vetor com  os 

Private bChange     	:= {|| NIL}
Private cKeySeek		:= ""											// Chave para o Posicionamento no Alias Filho
Private cQuery			:= ""											// Utilizacao de Query para Selecao de Dados
Private lTemPadrao		:= .F. 	   										// Indica se tem  padrao de calendario no Roteiros por processo 
Private lRotProc		:= .F. 		

Private oRoteiro	
Private oGetRCH			:= NIL 											//GetDados da Tabela RCH 
Private aColsRCH		:= {} 											// Vetor aCols 
Private aHeaderRCH		:= {}

If ( nReg > 0 )
	nRecno := nReg
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Utiliza Modelo Para Pequenas empresas  - Tela com  Turnos e Calendarios do periodo
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
If lModPadrao 
    //Ajusta o Sx3 usando a condicao de ajuste When
    //para ajustar somente o when
	fAjustaSx3("WHEN")
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Inicializacao do Dialog            	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	bDialogInit		:= { ||;
								CursorWait()							,;							
								EnchoiceBar( oDlg , bSet15 , bSet24 )	,;
								RstEnchoVlds()							,;	// funcao em RhLibMgt.prx
								CursorArrow()							 ;
					   }	
	

	aRCFCcpoKey := { "RCF_TNOTRA" } 
	Begin Sequence 
	
		/* 	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Quando For Inclusao Posiciona o RCH No Final do Arquivo	   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF ( nOpc == 3 ) 				//Inclusao	
			GPA400Inc( @nReg ) 			// (funcao local)
		EndIF

		lValEnchoice := .F. 			// variavel static utilizada para controle da validacao da enchoice (gotfocus e lostfocus da getdados)
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta os Dados para a Enchoice                               ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If nOpc == 4 
			cKeySeek:= ( RCH->(RCH_FILIAL + RCH_PER + RCH_NUMPAG + RCH_PROCES + RCH_ROTEIR ) )
			bSkip 	:= { ||  &("RCH_FILIAL") + &("RCH_PER") + &("RCH_NUMPAG") + &("RCH_PROCES") + &("RCH_ROTEIR") <> cKeySeek }
		Endif 
	  	  
		aAdd( aRCHNotFields , "RCH_FILIAL"  )
		If lModPadrao .and. !( cModulo == "PON" )
			aAdd( aRCHNotFields , "RCH_PERSEL"  )		
			aAdd( aRCHNotFields , "RCH_STATUS"  )
			aAdd( aRCHNotFields , "RCH_PDPERI"  )
			If cPaisLoc == "ARG"
				aAdd( aRCHNotFields , "RCH_NUMREC"  )
			EndIf	
		EndIf

		aColsEnChoice	:= RCH->(GdMontaCols(	@aEnChoice			,;	//01 -> Array com os Campos do Cabecalho da GetDados 
											 	@nRCHXs				,;	//02 -> Numero de Campos em Uso 
											 	@aRCHVirtChoice		,;	//03 -> [@]Array com os Campos Virtuais 
											 	@aRCHVisualChoice	,;	//04 -> [@]Array com os Campos Visuais 
											 	"RCH"				,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols 
											 	aRCHNotFields		,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader 
											 	,,,, bSkip			 ;  //11 -> bSkip - filtrar somente a chave 
											 ); 
								)  									//em PonxFun.prw
		aSvEnchoice		:= aClone( aColsEnChoice )					//copia para vetor para verificar se houve alteracao
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
		³ quivo														   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cFilRCH := xFilial("RCH")  							// variavel corrente utilizada no programa inteiro
		For nX := 1 To nRCHXs
			aAdd( aRCHFields , aEnchoice[ nX , 02 ] )
			Private &( "M->"+aEnchoice[ nX , 02 ] ) := aColsEnChoice[ 01 , nX ]
		Next nX
		aAdd(aRCHDados, aClone(aColsEnChoice[1]))
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Define os Campos Editaveis na Enchoice Apenas na Inclusao( 3 )³
		³ou Alteracao(4)											   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF ( ( nOpc == 3 ) .or. ( nOpc == 4 ) )
	
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Define cpos como nao editaveis na  alteracao       		   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If nOpc == 4 
				aadd( aRCHVisualChoice,"RCH_PER" ) 
				aadd( aRCHVisualChoice,"RCH_PROCES" )
				aadd( aRCHVisualChoice,"RCH_ROTEIR" ) 
				aadd( aRCHVisualChoice,"RCH_MES" ) 
				aadd( aRCHVisualChoice,"RCH_ANO" ) 
				aadd( aRCHVisualChoice,"RCH_NUMPAG") 
			Endif 
	
			// campos que nao poderao ser alterados // 
			nRCHXs := Len( aRCHVisualChoice )	
			For nX := 1 To nRCHXs  
				aAdd( aRCHNaoAltera , aRCHVisualChoice[ nX ] )  
			Next nX 
			
			// campos editaveis na alteracao // 
			nRCHXs := Len( aRCHFields ) 
			For nX := 1 To nRCHXs
				IF ( aScan( aRCHNaoAltera , { |cNaoA| cNaoA == aRCHFields[ nX ] } ) == 0.00 )
					aAdd( aRCHAltera , aRCHFields[ nX ] )
				EndIF
			Next nX	
		EndIF
		
		// variaveis para controle de alteracao do periodo - recalculo do calendario //
		dRCHDtIni		:= M->RCH_DTINI	// carga inicial
		dRCHDtFim		:= M->RCH_DTFIM	// carga inicial
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta as GetDados de RCF e RCG (criar a matriz principal     ³
		³ contendo todos os registros de RCG)                          ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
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
									  ) } , OemToAnsi( STR0024 )   , OemToAnsi( STR0025 ) )	//"Aguarde!"###"Preparando o Ambiente..."

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
		³ quivo														   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		For nX := 1 To Len( aRCFHeader )
			Private &( "M->"+aRCFHeader[ nX , 02 ] ) := aRCFCols[ 01 , nX ]
		Next nX
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta as Dimensoes dos Objetos         					   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aAdvSize		:= MsAdvSize() 
		aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 } 
		aAdd( aObjCoords , { 0, 70, .T. , .F. } )
		aAdd( aObjCoords , { 0,  0, .T. , .T. } )
		aAdd( aObjCoords , { 0,  0, .T. , .T. } )
	
		aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
		
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta o Dialogo Principal                                    ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
			oEnchoice	:= MsmGet():New( 	"RCH",;   			// 01 -> tabela a consultar
										 	nReg,;				// 02 -> Nro do Recno do Registro
										  	nOpc,;				// 03 -> Tipo de operacao
										  	NIL,;				// 04 ->
										  	NIL,;				// 05 ->
										  	NIL,; 				// 06 ->
										  	aRCHFields,;		// 07 -> campos editaveis 
										  	aObjSize[1],;       // 08 -> posicao da Enchoice na tela
										  	aRCHAltera,;		// 09 -> campos que permitem alteracao
										  	NIL,;				// 10 ->
										  	NIL,;				// 11 ->
										  	NIL,;				// 12 -> funcao para validacao da Enchoice
										  	oDlg,;              // 13 -> objeto
										  	NIL,;				// 14 ->
										  	.T.;				// 15 ->
										)						// funcao da biblioteca LIB
										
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
												bRCFDelOk,;				// bloco com funcao para validar registros deletados (Gp400DelOk())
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
	  		oGetDados:oBrowse:bGotFocus := { || If(	ValidEnch(oGetDados, nOpc),;		//validacao da Enchoice - funcao Local
	   												CalcCalendar(	oGetDados		,;	//Objeto que esta realizando a chamada
	   																aRCGNotFields	,;	//Campos nao visuais - RCG
	   																aRCFCcpoKey		,;	//Campos Chaves de RCF
																	@nRCGUsado		,;	//Numero de campos usados - RCG
																	nOpc			 ;	//Tipo de Acesso do menu
	   															),;						//Funcao Local
	   												.F.)}     
	   												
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
	   		oGetDadosRCG:oBrowse:bGotFocus := { || 	If(	ValidEnch(oGetDadosRCG, nOpc),;		//validacao da enchoice - funcao local
	   													CalcCalendar(	oGetDadosRCG	,;	//Objeto que esta realizando a chamada
													   					aRCGNotFields	,;	//Campos nao visuais - RCG
													   					aRCFCcpoKey		,;	//Campos Chaves de RCF
																		@nRCGUsado		,;	//Numero de campos usados - RCG
																		nOpc			 ;  //Opcao do Menu
	   																),;						//Calcular os dias
														.F.)}
														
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
									( nOpcAlt := 0.00 , .F. ) )}
			bSet24		:= { ||oDlg:End() }
		ACTIVATE MSDIALOG oDlg ON INIT Eval( bDialogInit )
			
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
			GPA400Grava( 	cAlias,;			//1-Alias pai - RCH
							nOpc,;				//2-Opcao da operacao 
							nReg,;				//3-Registro pai - RCH
							aColsEnchoice,;		//4-Cols da Enchoice - RCH
							aSvEnchoice,;		//5-Clone de aEnchoice - RCH
							aRCHVirtChoice,;	//6-Campos virtuais da enchoice - RCG 
							aRCFSvCols,;		//7-Clone de aRCFCols - RCF
							nRCFUsado,;			//8-Qtde de Campos usados - RCF
							aRCGSvCols,;		//9-Clone de ARCGCols - RCG
							aRCGColsRec;		//10-Vetor com Recnos de RCG 
						)
		EndIF 
	
	End Sequence

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Utiliza Modelo Para Grandes Empresas - Tela com  Processos / Roteiros
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Else 

	cPdPeriodo		:= SPACE(TamSX3("RCH_PDPERI")[1]) 
	cPdPeriodAnt	:= SPACE(TamSX3("RCH_PDPERI")[1]) 
	cDescPdPeriodo  := SPACE(30) 
	
	If (nOpc <> 2)
		aAdd(aButtons, { "NOTE", { || Eval( bMontaPeriodo )  } ,  OemToAnsi(STR0070) } ) //"Monta P.Padrao" 
	End If
			
	aAdd(aButtons, { "S4WB005N", { || Eval( bCopiaPeriodo )  } ,  OemToAnsi(STR0077) } ) //"Cópia Período"

	aAdd(aButtons, { "PMSPESQ", { || Eval( bPesqPeriodo )  } ,  OemToAnsi(STR0063) } ) //"Pesquisa Periodo "
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Inicializacao do Dialog            	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	bDialogInit		:= { ||; 
								CursorWait()							,;							
								EnchoiceBar( oDlg , bSet15 , bSet24 , nil ,aButtons)	,;	
								RstEnchoVlds()							,;	// funcao em RhLibMgt.prx
								CursorArrow()							 ;
					   }	
	
	bChange     := {|| fVLdRoteiro(),;
						cPdPeriodo:= SPACE(TamSX3("RCH_PDPERI")[1]), ;
					   ( lRotProc:= fRotProc( )),;
					   ( fCarPdRG6()	         ),;                   				//-- Carrega Vetor aRG6 
	                   If( cRoteiro <> cRoteiroAnt,	GP400Montacols(nOpc, cAlias,cProcesso, cRoteiro , cPdPeriodo,@aRCHAltera, @aHeaderRCH, @aColsRCH, nOpc , @aColsRCHRec, @aRCHNotFields, nUsado, nPosRec , nReg,.T. ),.T.), ; 
	                   } 

	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize() 
	aInfoAdvSize	:= { aAdvSize[1], aAdvSize[2], aAdvSize[3], aAdvSize[4], 5, 5}
	aAdd( aObjCoords , { 0, 25 , .T. , .F. } )
	aAdd( aObjCoords , { 0,  0 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal                                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 

		@ aObjSize[1,1], aObjSize[1,2] 		GROUP oGroup 	TO aObjSize[1,3], aObjSize[1,4]*0.27 	LABEL OemToAnsi(STR0034) OF oDlg PIXEL			// Processo 
		oGroup:oFont:= oFont 
		
		@ aObjSize[1,1], aObjSize[1,4]*0.275 	GROUP oGroup 	TO aObjSize[1,3], aObjSize[1,4]*0.65 	LABEL OemToAnsi(STR0035) OF oDlg PIXEL   		//"Roteiro" 		
		oGroup:oFont:= oFont 		
		
		@ aObjSize[1,1], aObjSize[1,4]*0.655 	GROUP oGroup 	TO aObjSize[1,3], aObjSize[1,4]*0.88 	LABEL OemToAnsi(STR0036) OF oDlg PIXEL			// "Pad.Periodo" 
		oGroup:oFont:= oFont
		
		@ aObjSize[1,1], aObjSize[1,4]*0.885 	GROUP oGroup 	TO aObjSize[1,3], aObjSize[1,4] 		LABEL OemToAnsi(STR0051) OF oDlg PIXEL			//"Per.Selec" 		
		oGroup:oFont:= oFont 
					
		@ aObjSize[1,1] + 12,	aObjSize[1,2]+5 SAY cProcDesc SIZE 140,10 OF oDlg PIXEL FONT oFont 
	   
		@ aObjSize[1,1] + 10,	aObjSize[1,4]*0.29 MSGET oRoteiro VAR cRoteiro F3 "SRY" VALID {|| If (MV_MODFOL == "2" .and. !ExistCpo("SRY", cRoteiro), .F., Gp400TrocaPer(bChange))} SIZE 20,10 OF oDlg PIXEL PICTURE "@!" HASBUTTON

		@ aObjSize[1,1] + 12,	(aObjSize[1,4]*0.29)+35 SAY cDescRoteiro SIZE 100,10  OF oDlg PIXEL FONT oFont 
				
		@ aObjSize[1,1] + 12,	aObjSize[1,4]*0.67 SAY cPdPeriodo + cDescPdPeriodo SIZE 100,10 OF oDlg PIXEL FONT oFont 

		@ aObjSize[1,1] + 12,	aObjSize[1,4]*0.90 SAY cPerSel SIZE 100,10 OF oDlg PIXEL FONT oFont 
	
		
	GP400MontaCols(nOpc,cAlias, cProcesso, cRoteiro ,cPdPeriodo, @aRCHAltera, @aHeaderRCH, @aColsRCH , nOpc, @aColsRCHRec, @aRCHNotFields ,@nUsado, nPosRec , nReg,.F.)
	aSvColsRCh	:= aClone(aColsRCH) 

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
	³ quivo														   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cFilRCH := xFilial("RCH")
	For nX := 1 To Len(aHeaderRCH) 
		Private &( "M->"+aHeaderRCH[ nX , 02 ] ) := aColsRCH[ 01 , nX ]
	Next nx
                
	oGetRCH := MsNewGetDados():New( aObjSize[2,1]	,;	// 1nTop
									 aObjSize[2,2]	,;  // 2nLelft
									 aObjSize[2,3]+5,;	// 3nBottom
		                             aObjSize[2,4]	,;	// 4nRright
									 nOpcNewGd      ,;  // 5controle do que podera ser realizado na GetDado - nstyle
									 "GP400LinOk"	,;	// 6funcao para validar a edicao da linha - ulinhaOK
									 "GP400TudoOk"	,;	// 7funcao para validar todas os registros da GetDados - uTudoOK
	  								 NIL			,;	// 8cIniCPOS
									 aRCHAltera		,;	// 9aAlter
									 0				,; 	// 10nfreeze
									 99999			,;  // 11nMax
									 NIL			,;	// 12cFieldOK
									 NIL			,;	// 13usuperdel
									 bRCHDelOk		,;	// 14udelOK
									 @oDlg			,; 	// 15objeto de dialogo - oWnd
									 @aHeaderRCH    ,;	// 16Vetor com Colunas - AparHeader
									 @aColsRCH 	    , ;	// 17Vetor com Header - AparCols
									 NIL            ,;  // 18
									 "2")			// 19Tela 
	
	nPosRec		:= GdfieldPos("RCH_REC_WT",oGetRCH:aHeader)	

	bSet15	:= {|| nOpcAlt:= (IF(nOpc=5,2,1)), IF(oGetRCH:TudoOk(),oDlg:End(),nOpcAlt:=0), fLockRCH( xFilial("RCH"), cProcesso, , cRoteiro, ,.T.)}
	bSet24	:= {|| fLockRCH( xFilial("RCH"), cProcesso, , cRoteiro, ,.T.), oDlg:End()} 

	ACTIVATE MSDIALOG oDlg ON INIT Eval( bDialogInit ) 

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Quando
	
	 Confirmada a Opcao e Nao for Visualizacao Grava        ³
	³                                            				   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF nOpcAlt == 1 .and. nOpc!= 2 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravando/Incluido ou Excluindo Informacoes do RCH/RCF/RCG    ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GPA400Grava( 	cAlias,;			//1-Alias pai - RCH
						nOpc,;				//2-Opcao da operacao 
						nReg,;				//3-Registro pai - RCH
						,;					//4-Cols da Enchoice - RCH
						,;					//5-Clone de aEnchoice - RCH
						,;					//6-Campos virtuais da enchoice - RCG 
						,;					//7-Clone de aRCFCols - RCF
						nUsado,;			//8-Qtde de Campos usados - RCH
						aSvColsRCH,;		//9-Clone de ARCGCols - RCH
						aColsRCHRec,;		//10-Vetor com Recnos de RCH
						nPosRec	    ;
					)
	EndIF
Endif 

RESTAREA( aSavePosRch ) 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura os Dados de Entrada    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fPesqPer  ºAutor  ³Microsiga           º Data ³  12/26/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa periodos e posiciona da GetDados                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA400                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function fPesqPer() 
Local cPesqPer 		:= Space(TamSX3("RCH_PER") [1] )
Local cPesqPag		:= Space(TamSx3("RCH_NUMPAG")[1] )
Local nPosPer		:= 0
Local nPosSem		:= 0
Local nSavRec		:= 0 
Local lSeek	 		:= .F. 

Local oDlg 
Local oFont 
Local oGroup
Local oPesqPer 
Local oPesqNPag
Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}     

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

If fVldRoteiro()  .and.  ( Type("oGetRCH") == "O" )
	nPosPer		:= GdFieldPos("RCH_PER"   , oGetRCH:aHeader)
	nPosSem		:= GdFieldPos("RCH_NUMPAG", oGetRCH:aHeader)
	If Empty(oGetRCH:aCols[nPosPer,1]) 
		MsgAlert(oEmToansi(STR0065), OemToAnsi( STR0021 ) ) 				//-- "Nao existe periodos a ser pesquisado" 
		Return(nil) 	
	Endif 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Salva posicao atual                                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nSavRec	:= oGetRCH:nAt

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5] 	:= (aAdvSize[5]/100) * 57.2
	aAdvSize[6] 	:=  (aAdvSize[6]/100) * 32
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
 
    DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] PIXEL TITLE OemToAnsi(STR0062) 			//"Pesq.Periodo "
		
		@ aObjSize[1,1]+15, aObjSize[1,2]+10 GROUP oGroup TO aObjSize[1,1]+40, aObjSize[1,2]+80  LABEL OemToAnsi(STR0068) OF oDlg PIXEL		
		oGroup:oFont:= oFont
		@ aObjSize[1,1]+25, aObjSize[1,2]+20 MSGET oPesqPer VAR cPesqPer SIZE 50,10 PIXEL  OF oDlg
				
		@ aObjSize[1,1]+15, aObjSize[1,2]+85 GROUP oGroup TO aObjSize[1,1]+40, aObjSize[1,2]+155 LABEL OemToAnsi(STR0055) OF oDlg PIXEL 	// Num Pagto 
	   	oGroup:oFont:= oFont 
		@ aObjSize[1,1]+25, aObjSize[1,2]+95 MSGET oPesqNPag VAR cPesqPag SIZE 50,10 PIXEL OF oDlg 
				
		bSet15 := { || nOpcA := 1, lSeek := .T., oDlg:End()}
		bSet24 := { || nOpcA := 0 , oDlg:End() }
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) 
	
	If lSeek 
		nPosPer		:= GdFieldPos("RCH_PER"   , oGetRCH:aHeader)
		nPosSem		:= GdFieldPos("RCH_NUMPAG", oGetRCH:aHeader) 
		If ( nPos:= Ascan(oGetRCH:aCols, {|x| x[nPosPer] + x[nPosSem] = cPesqPer + cPesqPag }  )  ) > 0 
			oGetRCH:Goto(nPos) 
		Else        
			oGetRCH:nAt 
		Endif      
		oGetRCH:Refresh() 
	Endif 
Endif 

Return Nil 

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400Grava  ³Autor³Natie Sugahara    1a V³ Data ³18/06/2002³
³          ³             ³Autor³Mauricio Takakura 2a V³ Data ³28/06/2004³
³          ³             ³Autor³Natie Sugahara    3a V³ Data ³01/09/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPA400Grava(	cAlias,;			//Alias do arquivo principal - RCH
								nOpc,;				//Opcao de Acordo com aRotina
							 	nReg,;				//Numero do Registro do Arquivo Pai ( RCH )
							 	aColsEnChoice,;		//Cols da Enchoice - RCH
							 	aSvEnchoice,;		//Clone do Vetor aEnchoice - para comparacao
							 	aRCHVirtChoice,;	//Campos Virtuais do Arquivo Pai ( RCH )
							 	aRCFSvCols,;		//Clone de aRCFCols - RCF
								nRCFUsado,;			//Qtde de Campos usados - RCF
								aSvCols,;			//Clone de aCols
								aColsRec, ;	   		//Vetor com os Recnos 
								nPosRec	; 				
						   )

// variaveis auxiliares //
Local nChoice		:= 0				//variavel utilizada para for/while
Local nX			:= 0				//utilizado em While/For
Local nY			:= 0				//utilizado em While/For
Local lTravou		:= .F. 
						   							  
// variaveis de tratamento da Tabela RCF - GetDados //
Local aColsRCF 		:= {}				//colunas alteradas na getdados da tabela RCF

// variaveis de tratamento da Tabela RCH - Enchoice //
Local cKey			:= ""    			//valor do campo chave
Local nChoices		:= 0.00				//quantidade de campos da enchoice
Local aColsRCH 		:= {} 

DEFAULT nOpc			:= 0.00			//opcao do menu selecionado
DEFAULT nReg			:= 0.00			//recno do registro pai
DEFAULT aRCHVirtChoice	:= {}			//campos virtuais da tabela pai - RCH

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Utiliza Modelo Para Pequenas empresas  - Tela com  Turnos e Calendarios do periodo
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
If lModPadrao 
	aColsRCF 	   		:= aClone(oGetDados:aCols)	//colunas alteradas na getdados da tabela RCF	
	nChoices			:= Len(	aEnchoice )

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
	ElseIF ( nOpc == 3 .or. nOpc == 4 )
	
		// gravado em um vetor para verificar se houve alteracao //
		For nChoice := 1 To nChoices
			aColsEnChoice[ 01 , nChoice ] := &( "M->"+aEnchoice[ nChoice , 02 ] )
		Next nChoice                                                                            
	 
		//-- Compara os arrays na alteracao caso nao houve modificacao nao grava
		If nOpc == 4 .and. (fCompArray(aColsRCF,aRCFSvCols) .and. fCompArray(aColsEnChoice,aSvEnchoice) .and. fCompArray(aRCGColsAll, aSvCols))
			Return
		Endif 
	
		Begin Transaction
		
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Gravacao da Tabela RCH     	  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			IF !Empty( nReg )				//-- ALTERACAO 
				RCH->( dbGoto( nReg ) )
				RecLock( "RCH" , .F. , .F. )
			Else							//-- INCLUSAO 
				RecLock( "RCH" , .T. , .F. )
			EndIF
	                                         
			// campo que nao estao em controles //
			RCH->RCH_FILIAL := cFilRCH  

			For nChoice := 1 To nChoices
				IF ( aScan( aRCHVirtChoice , { |cCpo| ( cCpo == aEnchoice[ nChoice , 02 ] ) } ) == 0.00 )
					RCH->( &( aEnchoice[ nChoice , 02 ] ) ) := &( "M->"+aEnchoice[ nChoice , 02 ] )
				EndIF
			Next nChoice
			
			/*Insere Modulo de trabalho no campo de RCH*/
			If FieldPos("RCH_MODULO") > 0 
				RCH->RCH_MODULO := cModulo			
			End If
			
	        RCH->( MsUnLock() )
	
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Gravacao da Tabela RCF     	  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			fGravaRCF(aColsRCF, aRCFSvCols,nRCFUsado, ) 
			
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Gravacao dos dados de RCG                                    ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			fGravaRCG() 

		End Transaction 
	EndIF
Else 
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	Utiliza Modelo Para Grandes Empresas - Tela com  Processos / Roteiros
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
	nHeadersRCH	:= Len(oGetRCH:aHeader) 
	aColsRCH 	:= aClone(oGetRCH:aCols) 
	nCols		:= Len(oGetRCH:aCols) 

	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Se for Inclusao/Alteracao ( nOpc == 3 )	                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF ( nOpc == 3 ) 
		dbSelectArea("RCH") 
		Begin Transaction  
			For nX := 1 To nCols 
				lTravou:=.F.
				If aColsRCH[nX][nPosRec] > 0 
			    	DBGoto(aColsRCH[nX][nPosRec]) 
					RecLock("RCH", .F.,.T.) 
					lTravou:=.T.  
				Else 
					If !(aColsRCH[nX][Len(aColsRCH[nX])])  
						RecLock("RCH",.T.)  
						lTravou:=.T.  
					EndIf
				Endif
		
				If lTravou
			        //--Verifica se esta deletado 
					If aColsRCH[nX][Len(aColsRCH[nX])] 
						dbDelete()
					Else 
						RCH->RCH_FILIAL := cFilRCH
						RCH->RCH_PROCES := cProcesso
						RCH->RCH_ROTEIR := cRoteiroAnt 
						RCH->RCH_PDPERI := cPdPeriodAnt
					Endif 
						For nY := 1 To nHeadersRCH
						cCampo    := Trim(oGetRCH:aHeader[nY][2]) 
						xConteudo := aColsRCH[nX,nY]
						If cCampo == "RCH_REC_WT" .and. xConteudo = 0 
							nPosRecWt	:= GdfieldPos("RCH_REC_WT" , oGetRCH:aHeader) 
							xConteudo 	:= RCH->(Recno())  
						Else  
							If cCampo == "RCH_MODULO"
								xConteudo := cModulo							
							Else 	 
								xConteudo := aColsRCH[nX,nY] 
							EndIf 
						Endif
						 	 
						&cCampo 	:= xConteudo 
						Next nY
				Endif 	
				RCH->( MsUnlock() )
			Next nX
		End Transaction 
	Endif 
Endif 

Return( NIL )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaRCF ºAutor  ³Microsiga           º Data ³  11/19/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua gravacao dos dados da RCF                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function  fGravaRCF(aColsRCF,aRCFSvCols,nRCFUsado) 

Local nX 			:= 0  
Local nY			:= 0 
Local nPosGhostCol	:= 0.00			   		//posicao do campo para filtro 
Local cSortKey		:= ''			   		//string com filtro 
Local cKey 			:= '' 
Local cCampo 		:= '' 
Local bSortRCF		:= {|| NIL }	   		//code-block com filtro 
Local xConteudo 

// variaveis de tratamento da Tabela RCF - GetDados //
Local nPosTnoTra	:= 0.00					//posicao do campo Turno de Trabalho 
Local nPosSemana	:= 0.00					//posicao do campo Semana
Local nHeaders		:= Len(	aRCFHeader )
Local nColsRCF		:= Len(	aColsRCF ) 		//numero de colunas de RCF
Local nAcolsRCF 	:= Len( aRCFColsRec )	//posicao do registro
Local nPosPer		:= 0  
Local nPosMes		:= 0
Local nPosano		:= 0 
local nPosSem		:= 0 

If !lModPadrao 
	nPosPer		:= GdFieldPos("RCH_PER"   , OGetRCH:aHeader)
	nPosMes		:= GdFieldPos("RCH_MES"   , OGetRCH:aHeader)
	nPosano		:= GdFieldPos("RCH_ANO"   , OGetRCH:aHeader)
	nPosSem		:= GdFieldPos("RCH_NUMPAG", OGetRCH:aHeader)
Endif 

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
			RCF->RCF_PER	:= If( lModPadrao, M->RCH_PER , oGetRCH:aCols[oGetRCH:nAt,nPosPer] ) 
		Else
			Loop
		Endif
	Endif
	// gravacao dos campos comuns em RCF // 
	RCF_PROCES 	:= If(lModPadrao , M->RCH_PROCES , cProcesso) 
	RCF_ROTEIR	:= If(lModPadrao , M->RCH_ROTEIR , cRoteiro) 
	RCF_MES		:= If(lModPadrao , M->RCH_MES     , oGetRCH:aCols[oGetRCH:nAt,nPosMes] )  
	RCF_ANO		:= If(lModPadrao , M->RCH_ANO     , oGetRCH:aCols[oGetRCH:nAt,nPosAno] ) 
	RCF_SEMANA  := If(lModPadrao , M->RCH_NUMPAG  , oGetRCH:aCols[oGetRCH:nAt,nPosSem] ) 
	For nY := 1 To nHeaders
		cCampo    := Trim(aRCFHeader[nY][2])
		xConteudo := aColsRCF[nX,nY]
		&cCampo := xConteudo
	Next nY
	RCF->( MsUnlock() )
Next nX

Return NIl 
                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaRCG ºAutor  ³Microsiga           º Data ³  11/19/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua gravacao da tabela RCG                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  fGravaRCG() 

Local aColsRCG		:= aClone(aRCGColsAll)							//dados de RCG
Local nX 			:= 0  
Local nY			:= 0 
Local nPosPer		:= 0 
Local nPosGhostCol	:= GdFieldPos( "GHOSTCOL"	, aRCGAllHeader )	//posicao do campo para filtro 
Local nPosCampo		:= 0											//posicao do campo para gravacao
Local nColsRCG		:= Len(	aColsRCG )								//numero de colunas de RCG
Local nHeaders		:= Len(	aRCGHeader )			
Local nDeleted		:= 0											//registro deletado? 
Local cSortKey		:= ''											//string com filtro 
Local cKey 			:= '' 
Local cCampo 		:= '' 
Local xConteudo 


If !lModPadrao 
	nPosPer		:= GdFieldPos("RCH_PER"   , OGetRCH:aHeader)
Endif 


dbSelectArea("RCG")
 		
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
		RCG->RCG_PER	:= If( lModPadrao, M->RCH_PER , oGetRCH:aCols[oGetRCH:nAt,nPosPer] ) 
		RCG->RCG_ANO	:= If( lModPadrao, M->RCH_ANO , oGetRCH:aCols[oGetRCH:nAt,nPosAno] ) 
		RCG->RCG_MES	:= If( lModPadrao, M->RCH_MES , oGetRCH:aCols[oGetRCH:nAt,nPosMes] ) 
		RCG->RCG_PROCES	:= If(lModPadrao , M->RCH_PROCES, cProcesso) 
		RCG->RCG_ROTEIR := If(lModPadrao , M->RCH_ROTEIR, cRoteiro ) 
		nPosTnoTra		:= GdFieldPos( "RCG_TNOTRA"	, aRCGAllHeader )
		nPosSemana 		:= GdFieldPos( "RCG_SEMANA"	, aRCGAllHeader )
		RCG->RCG_TNOTRA := If( nPosTnoTra > 0, aRCGColsAll[nX, nPosTnoTra ], "" )
		RCG->RCG_SEMANA := If( nPosSemana > 0, aRCGColsAll[nX, nPosSemana ], "" )
	EndIf
	xConteudo	:= ""
	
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

Return (NIl) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fDelItensRCG³Autor  ³Mauricio T. Takakura   ³ Data ³08/07/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Efetua Delecao dos itens da Tabela RCG                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fDelItensRCG(cKey)  							              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cKey - Chave para exclusao 									  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fDelItensRCG(cKey)  // ok - utilizado em GPA400Grava

dbSelectArea("RCG")
dbSeek( cKey )
While !RCG->(eof()) .AND. RCG->(RCG_FILIAL+RCG_PROCES+RCG_PER+RCG_SEMANA+RCG_ROTEIR+RCG_TNOTRA) ==  cKey
	RecLock( "RCG" , .F. , .F. )
	RCG->( dbDelete() )
	RCG->( MsUnLock() )
	RCG->( dbSkip())
Enddo

Return (NIL)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fDeletaItens³Autor ³Natie Sugahara    1aV ³ Data ³01/12/2003³
³          ³            ³Autor ³Mauricio Takakura 2aV ³ Data ³28/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Exclusao dos registros                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fdeletaitens(cAlias, nReg, nOpc, cKeyDel)					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias  -> Alias da Tabela Pai								³
³          ³nReg    -> Posicao do registro Pai 							³
³          ³nOpc    -> Tipo do menu			 							³
³          ³nKeyDel -> Chave para a Exclusao 							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³fdeletaitens()                                              ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//Static Function  fDeletaItens(cAlias,nReg,nOpc,cKeyDel)   			// OK - Exclusao 
Function  fDeletaItens(cAlias,nReg,nOpc,cKeyDel)   						// OK - Exclusao 

Local lRegOK 	:= .T. 		// se esta tudo OK para exclusao
Local aNotRelac	:= { "RCF" }

Begin Sequence 
	dbSelectArea(cAlias) 
	dbSetOrder(1)

	// verificar se a tabela nao possui registros relacionados //
	lRegOk  := ChkDelRegs(	cAlias				,;	// 1-Alias do Arquivo Principal
							nReg				,;	// 2-Registro do Arquivo Principal
							nOpc				,;	// 3-Opcao para a AxDeleta
							xFilial( cAlias )	,;	// 4-Filial do Arquivo principal para Delecao
							cKeyDel				,;	// 5-Chave do Arquivo Principal para Delecao
							NIL 				,;	// 6-Array contendo informacoes dos arquivos a serem pesquisados
							NIL					,;	// 7-Mensagem para MsgYesNo
							NIL					,;	// 8-Titulo do Log de Delecao
							NIL					,;	// 9-Mensagem para o corpo do Log
							.F.				 	,;	// 10-Se executa AxDeleta
							.T.     			,;	// 11-Se deve Mostrar o Log
							NIL					,;	// 12-Array com o Log de Exclusao
							NIL				 	,;	// 13-Array com o Titulo do Log
							NIL					,;	// 14-Bloco para Posicionamento no Arquivo
							NIL					,;	// 15-Bloco para a Condicao While
							NIL					,;	// 16-Bloco para Skip/Loop no While
							.T.					,;	// 17-Verifica os Relacionamentos no SX9
							aNotRelac			,;	// 18-Alias que nao deverao ser Verificados no SX9
							NIL				 	 ;	// 19-Se faz uma checagem soft
						 )

	IF !lRegOK
		Break
	Endif

	dbSelectArea( cAlias )
	dbSetOrder( 1 )

	// Confirmado exclusao dos registros //
	Begin Transaction
	
		/*
		ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
		Utiliza Modelo Para Pequenas empresas  - Tela com  Turnos e Calendarios do periodo
		ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
	
		
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Exclusao dos registros RCG                                   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			DbSelectArea( "RCG" )
			DbSetOrder( RetOrdem("RCG","RCG_FILIAL+RCG_PROCES+RCG_PER+RCG_SEMANA+RCG_ROTEIR+RCG_TNOTRA+DTOS(RCG_DIAMES)" ) )
			RCG->( DbSeek( xFilial( cAlias ) + RCH->( RCH_PROCES + RCH_PER + RCH_NUMPAG + RCH_ROTEIR), .F. ) )
			While RCG->( !EOF() ) .and. RCG->( RCG_FILIAL + RCG_PROCES + RCG_PER + RCG_SEMANA + RCG_ROTEIR) == (xFilial( cAlias ) + RCH->( RCH_PROCES + RCH_PER + RCH_NUMPAG + RCH_ROTEIR))
				RecLock("RCG",.F.,.T.)
				dbDelete()
				MsUnlock()
				RCG->( DbSkip() )
			Enddo

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Exclusao dos registros RCF                                   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			DbSelectArea( "RCF" )
			DbSetOrder(RetOrdem("RCF","RCF_FILIAL+RCF_PROCES+RCF_PER+RCF_SEMANA+RCF_ROTEIR+RCF_TNOTRA")) 
			RCF->( DbSeek( xFilial( cAlias ) + RCH->( RCH_PROCES + RCH_PER + RCH_NUMPAG + RCH_ROTEIR), .F. ) )
			While RCF->( !EOF() ) .and. RCF->( RCF_FILIAL + RCF_PROCES + RCF_PER + RCF_SEMANA + RCF_ROTEIR) == (xFilial( cAlias ) + RCH->( RCH_PROCES + RCH_PER + RCH_NUMPAG + RCH_ROTEIR))
				RecLock("RCF",.F.,.T.)
				dbDelete()
				MsUnlock()
				RCF->( DbSkip() )
			Enddo

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Exclusao dos registros RCH                                   ³
			³ Se nao for Modelo padrao, nao deve excluir registro do RCH   ³			
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If lModPadrao 
				dbSelectArea( cAlias )
				RecLock(cAlias,.F.,.T.)
				dbDelete()
				MsUnlock()
				WRITESX2(cAlias,1)
			Endif 	
			WRITESX2("RCF", 1)
			WRITESX2("RCG", 1)
			DbSkip ()
		
	End Transaction
End Sequence

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400INC ³ Autor ³Natie Sugahara         ³ Data ³18/06/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Reinicializa nReg e Posiciona Ponteiro no Final do Arquivo  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA400INC( nReg )											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³nReg -> Registro Corrente									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPA400Inc( nReg ) 		// OK

RCH->( dbGoBottom() )
RCH->( dbSkip() )
nReg := 0.00 

Return( NIL ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fNewAcols ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±³          ³          ³ Autor ³Mauricio Takakura 2a V ³ Data ³28/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna Dia da Semana                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fNewAcols(cTipo		,;		//Tipo do acols 
						aNotFields 		,;		//Campos nao visuais de RCG
						nUsado			,;		//Numero de campos usados - RCG
						dDataIni		,;		//data inicial para cadastro de dias
						dDataFim		,;		//data final para cadastro de dias
						nHrsDia		 	;		//numero de horas          
								)

Local aColsAux		:= {}
Local aRelacaoNew	:= {}

Local cAliasAtu 	:= ""										//alias da tabela
Local nDias 		:= 0										//numero de dias a contabilizar
Local dData			:= CtoD("//") 								//variavel que incluira as datas necessarias
Local aAreaRCF		:= {}										//area de RCF
Local nCnt			:= 0										//variavel de controle - For/While
Local nTam			:= 0 

Local nPosDiaMes	:= 0                                  

Local nPosDesdia	:= 0
Local nPosTipdia	:= 0
Local nPosVTrans	:= 0
Local nPosDifTra	:= 0
Local nPosvRefei	:= 0
Local nPosHrsTra	:= 0
Local nPosHrsDsr	:= 0
Local nPosGhost		:= 0 

Local nPosPer		:= 0 
Local nPosNPag		:= 0
Local nPosPro		:= 0
Local nPosRot		:= 0
Local nPosMes		:= 0
Local nPosAno		:= 0
Local nPosDtIni		:= 0
Local nPosDtFim		:= 0
Local nPosDtPag 	:= 0
Local nPosDtCort 	:= 0
Local nPosPdPeri 	:= 0 
Local nPosMod		:= 0 
Local nPosCrit  	:= 0
Local nPosSequ   	:= 0
Local nPosAli		:= 0
Local nPosRecWt		:= 0
Local nX			:= 0 

Local nPer			:= 0 
Local _aColsRCh   	:= {} 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Utiliza Modelo Para Pequenas empresas  - Tela com  Turnos e Calendarios do periodo
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
If lModPadrao .or. cTipo ="1" 
	cAliasAtu 	:= "RCG"									//alias da tabela
	nDias 		:= Max( (dDataFim  - dDataIni )+1 , 0 ) 	//numero de dias a contabilizar
	aAreaRCF	:= RCF->(GetArea())						//area de RCF	
	
	nPosDiaMes	:=  GdFieldPos( "RCG_DIAMES" ,aRCGHeader )
	nPosDesdia	:=  GdFieldPos( "RCG_DESDIA" ,aRCGHeader )
	nPosTipdia	:=  GdFieldPos( "RCG_TIPDIA" ,aRCGHeader )
	nPosVTrans	:=  GdFieldPos( "RCG_VTRANS" ,aRCGHeader )
	nPosDifTra	:=  GdFieldPos( "RCG_DIFTRA" ,aRCGHeader )
	nPosvRefei	:=  GdFieldPos( "RCG_VREFEI" ,aRCGHeader )
	nPosHrsTra	:=  GdFieldPos( "RCG_HRSTRA" ,aRCGHeader )
	nPosHrsDsr	:=  GdFieldPos( "RCG_HRSDSR" ,aRCGHeader )	

	nTam		:= Len(aRCGHeader)+1						//qtde de campos
	aColsAux 	:= Array(nDias, nTam)                                		
	For nCnt := 1 To nDias
		nUsado	:= 0   											//numero de campos usados em RCG - variavel local de GPA400MANU
		If nCnt = 1
			dData		:= dDataIni
		Else
			dData		:= dData + 1
		Endif
		
		dbSelectArea("SX3")
		dbSetOrder(1)
		SX3->(dbSeeK("RCG"))
		While !Eof() .and. X3_ARQUIVO == cAliasAtu
			If x3uso(X3_USADO) .and. cNivel >= X3_NIVEL  .and. !aScan(aNotFields,AllTrim(X3_CAMPO)) > 0
				nUsado++
				If X3_CAMPO == "RCG_DIAMES" .and. nPosDiaMes > 0
					aColsAux[nCnt,nPosDiaMes] := dData							//-- Dia do Mes 
				ElseIF X3_CAMPO == "RCG_DESDIA" .and. nPosDesDia > 0
					cRet	:=	GPEDiaSem(dData)     				 			//-- Descricao do dia da Semana
					aColsAux[nCnt,nPosDesDia] := cRet
				ElseIf X3_CAMPO == "RCG_TIPDIA" .and. nPosTipdia > 0
					cRet	:= RetTipoDia(dData )   							//-- Trabalhado/Não Trabnalhado/Dsr/Feriado	
					aColsAux[nCnt,nPosTipDia] := cRet							
				Elseif X3_CAMPO == "RCG_VTRANS"	.and. nPosVTrans > 0 			//-- Utiliza Vale Transporte  (1=sim; 2=Nao)
						If( Alltrim( Upper( Cdow( dData  ))) == "SATURDAY" .or.;
						    Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   )
							aColsAux[nCnt,nPosVTrans] := "2"  
						Else
							aColsAux[nCnt,nPosVTrans] := "1" 
						Endif	
				Elseif X3_CAMPO == "RCG_DIFTRA" .and. nPosDifTra > 0 			//-- Dif. de Vale Transporte  (1=sim; 2=Nao) 
					aColsAux[nCnt,nPosDifTra] := "2" 
				Elseif X3_CAMPO == "RCG_VREFEI"	 .and. nPosvRefei > 0			//-- Utiliza Vale Refeicao    (1=sim; 2=Nao)
					If( Alltrim( Upper( Cdow( dData   ))) == "SATURDAY" .or. ;
					    Alltrim( Upper( Cdow( dData   ))) == "SUNDAY"     )
						aColsAux[nCnt,nPosvRefei] := "2" 
					Else
						aColsAux[nCnt,nPosvRefei] := "1"  
					Endif						
				ElseIf 	X3_CAMPO == "RCG_HRSTRA" .and. nPosHrsTra > 0	
					If( Alltrim( Upper( Cdow( dData  ))) == "SATURDAY" .or. ;
					    Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   )
						aColsAux[nCnt,nPosHrsTra] := 0 
					Else
						aColsAux[nCnt,nPosHrsTra] := nHrsDia
					Endif
				ElseIf 	X3_CAMPO == "RCG_HRSDSR" .and. nPosHrsDsr > 0
					If ( Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   ) .And. ;
					    cPaisLoc <> "ARG"
						aColsAux[nCnt,nPosHrsDsr] := nHrsDia
					Else
						aColsAux[nCnt,nPosHrsDsr] := 0
					Endif
				Else
					aColsAux[nCnt,nUsado] := &(cAliasAtu+"->"+X3_CAMPO)
				EndIF
			Endif
			SX3->(dbSkip())
		EndDo
	
		nPosGhost 	:= GdFieldPos( "GHOSTCOL"	, aRCGHeader )
	 	aColsAux[nCnt,nPosGhost] 	:= StrZero(0,10)
		aColsAux[nCnt,nTam]     	:= .F. 								//-- Se Linha Deletada
	Next
	RestArea(aAreaRCF)
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Utiliza Modelo Para Grandes Empresas - Tela com  Processos / Roteiros
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
ElseIf cTipo ="2" 

	cAliasAtu 	:= "RCH"									//alias da tabela	
	nTam		:= Len(oGetRCH:aHeader)+1
	nPosPer		:= GdFieldPos("RCH_PER"    , oGetRCH:aHeader)
	nPosNPag	:= GdFieldPos("RCH_NUMPAG" , oGetRCH:aHeader)
	nPosMes		:= GdFieldPos("RCH_MES"    , oGetRCH:aHeader)
	nPosAno		:= GdFieldPos("RCH_ANO"    , oGetRCH:aHeader)
	nPosDtIni	:= GdFieldPos("RCH_DTINI"  , oGetRCH:aHeader)
	nPosDtFim	:= GdFieldPos("RCH_DTFIM"  , oGetRCH:aHeader)
	nPosDtPag 	:= GdFieldPos("RCH_DTPAGO" , oGetRCH:aHeader) 
	nPosDtCort	:= GdFieldPos("RCH_DTCORT" , oGetRCH:aHeader)
	nPosMod   	:= GdFieldPos("RCH_MODULO" , oGetRCH:aHeader)
	nPosPdPeri 	:= GdFieldPos("RCH_PDPERI" , oGetRCH:aHeader)
	nPosCrit  	:= GdFieldPos("RCH_CRITER" , oGetRCH:aHeader)
	nPosSequ   	:= GdFieldPos("RCH_SEQUE"  , oGetRCH:aHeader)
	nPosGhost	:= GdFieldPos("GHOSTCOL"   , oGetRCH:aHeader)
	nPosAli		:= GdfieldPos("RCH_ALI_WT" , oGetRCH:aHeader)
	nPosRecWt	:= GdfieldPos("RCH_REC_WT" , oGetRCH:aHeader)
     
	nPer		:= Len(aRG6) 
	aColsAux	:= Array(nPer, nTam )
	
	aRelacaoNew := GdRmkaCols(	oGetRCH:aHeader, .F.,	.T., .T. )
	
	For nX := 1 to nPer
	
		nUsado 	:= 0 
		dbSelectArea("SX3")
		dbSetOrder(1)
		SX3->(dbSeek("RCH")) 
		While !Eof() .and. X3_ARQUIVO == cAliasAtu 
			If x3uso(X3_USADO) .and. cNivel >= X3_NIVEL  .and. !aScan(aNotFields,AllTrim(X3_CAMPO)) > 0 
				If 	alltrim(X3_CAMPO) == "RCH_PDPERI" .and. nPosPdPeri > 0 
					aColsAux[nX, nPosPdPeri]	:= aRG6[nX, 1]                                   		//-- Pad.Periodo 
				ElseIf alltrim(X3_CAMPO) == "RCH_PER" .AND. nPosPer > 0
					aColsAux[nX, nPosPer]		:= aRG6[nX, 2]											//-- Ex.: 200701 
				ElseIF alltrim(X3_CAMPO) == "RCH_NUMPAG" .AND. nPosNPag > 0
					aColsAux[nX, nPosNPag]		:= aRG6[nX, 3]                       					//-- No Pagto
				Elseif alltrim(X3_CAMPO) == "RCH_MES"	.AND. nPosMes > 0
					aColsAux[nX, nPosMes]		:= aRG6[nX, 4] 					 						//-- Mes
				Elseif alltrim(X3_CAMPO) == "RCH_ANO" .AND. nPosAno > 0 	
					aColsAux[nX, nPosAno]		:= aRG6[nX, 5]											//-- Ano 		
				Elseif alltrim(X3_CAMPO) == "RCH_DTINI"	 .AND. nPosDtIni > 0 
					aColsAux[nX, nPosDtIni]		:= aRG6[nX, 6]											//-- Dt Inicio Periodo
				Elseif alltrim(X3_CAMPO) == "RCH_DTFIM"	 .AND. nPosDtFim > 0 
					aColsAux[nX, nPosDtFim]		:= aRG6[nX, 7]											//-- Dt Fim  Periodo
				ElseIf 	alltrim(X3_CAMPO) == "RCH_DTPAGO" .AND. nPosDtFim > 0	
					aColsAux[nX, nPosDtPag]		:= aRG6[nX, 8]											//-- Data de pagto
				ElseIf 	alltrim(X3_CAMPO) == "RCH_DTCORT" .AND. nPosDtCort > 0 
					aColsAux[nX, nPosDtCort]	:= aRG6[nX, 9]								  			//-- Data de Corte 
				ElseIf 	alltrim(X3_CAMPO) == "RCH_CRITER" .AND. nPosCrit> 0  
					aColsAux[nX, nPosCrit]		:= aRG6[nX, 10]                                   		//-- Criterio 
				ElseIf 	alltrim(X3_CAMPO) == "RCH_SEQUE" .AND. nPosSequ > 0  
					aColsAux[nX, nPosSequ]		:= aRG6[nX, 11]                                   		//-- Sequencia 
				ElseIf 	alltrim(X3_CAMPO) == "RCH_MODULO" .AND. nPosMod > 0  
					aColsAux[nX, nPosMod]		:= aRG6[nX, 12]                                   		//-- Modulo 
				Else
					nUsado := GdfieldPos(X3_CAMPO , oGetRCH:aHeader)
					If nUsado > 0  
						aColsAux[nX,nUsado] := aRelacaoNew[1,nUsado]
					EndIf
				Endif
				
			Endif
			SX3->(dbSkip())
		EndDo
		If nPosAli > 0
			aColsAux[nX,nPosAli] := cAliasAtu
		EndIf
		If nPosRecWt > 0 
			aColsAux[nX,nPosRecWt] := 0
		EndIf 
	 	aColsAux[nX,nPosGhost] 	 := StrZero(0,10)
		aColsAux[nX,nTam       ] := .F.	
	Next nX
Endif 

Return(aClone(aColsAux) ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fRoteProc ³ Autor ³ Natie Sugahara      	³ Data ³ 04/10/07 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe um  roteiro por processo cadastrado 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fRotProc( )
Local aArea			:= GetArea() 
Local lTemRotproc 	:= .F. 

/*
aRotProc : { Filial + Processo + Roteiro ;01 - Chave de busca
               RGA_PDPERI					02 - Pd.Periodo
               RGA_DTINICP 					03 - Dt.Inicio do Periodo
               RGA_TOLEPG  					04 - Dias de Toelrância de Pagto
               RGA_TOLECT					05 - Dias de Toelrância de Corte
			   RGA_MODULO 					06 - Modulo/proprietario  
*/

aRotProc	:= {}

dbSelectArea("RGA")
If RGA->(dbSeek( xFilial("RGA") + cProcesso + cRoteiro  ) ) 
	aadd( aRotProc, {RGA_FILIAL + RGA_PROCES + RGA_CALCUL,RGA_PDPERI,RGA_DTINIC, RGA_TOLEPG,RGA_TOLECT, RGA_MODULO} ) 
	lTemRotproc	:= .T.
	cPdPeriodo		:= RGA->RGA_PDPERI
	cDescPdPeriodo  := " - " +  fDesc("RG5",RGA->RGA_PDPERI, "RG5_DESCRI") 
	If !Empty(RGA->RGA_PDPERI) .And. !Empty(RG5->RG5_PDPERI)
		lTemPadrao	:= .T. 
	Endif 	
Else 
	cPdPeriodo		:= SPACE(TamSX3("RGA_PDPERI")[1])
	cDescPdPeriodo  := SPACE(30) 
	lTemPadrao		:= .F. 
	lTemRotproc		:= .F.
Endif 

RestArea(aArea) 
Return ( lTemRotproc ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fCarPdRG6 ³ Autor ³ Natie Sugahara      	³ Data ³ 04/10/07 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega vetor para montar Periodos                   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fCarPdRG6() 

Local aArea		:= GetArea()
Local ckey		:= xFilial("RG6")+ cPdPeriodo
Local lRet		:= .F. 

Local nCnt		:= 0 
Local dDtIni	:= ctod("//")
Local nDpagto	:= 0
Local nDCorte	:= 0
Local cModuloRG6:= ""
                              
If Empty(aRotProc)
	RestArea(aArea)
	Return (lRet)
Endif

dDtIni		:= aRotProc[1,3]
nDpagto		:= aRotProc[1,4]
nDCorte		:= aRotProc[1,5]
cModuloRG6	:= aRotProc[1,6]

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega vetor para montar Periodos - RG6                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AjustaSix()
dbSelectArea("RG6")
RG6->(DbSetOrder(2))
If RG6->(dbSeek( cKey  ) )  
	aRG6	:= {}
	While RG6->( !Eof() .and. RG6_FILIAL + RG6_PDPERI = cKey )
		nCnt ++	
		dDtFim	:= dDtIni + RG6_DIAPER - 1
		
		aadd(aRG6,{ RG6_PDPERI,;   								//-- 01 Pd periodo
		            STRZERO(year(dDtIni),4) + RG6_CODIGO,;		//-- 02 Codigo periodo 200701 
		            RG6_NUMPAG,; 								//-- 03 Num pagto 
		            Strzero(Month(dDtIni), 2),;					//-- 04 Mes 
		            Strzero(Year(dDtIni), 4),; 					//-- 05 Ano 
		            dDtIni,;									//-- 06 Dt Inic 
		            dDtFim,;									//-- 07 Dt fim  
		            (dDtFim + nDPagto),; 						//-- 08 Dt Pagto 
		            (dDtFim + nDCorte),;						//-- 09 Dt corte
					RG6_CRITER,; 								//-- 10 Criterio 
					RG6_SEQUE,; 								//-- 11 Sequencias 
		            cModuloRG6,;								//-- 12 Modulo 
		            RG6_DIAPER,;								//-- 13 Dias Periodo
		            RG6_CODIGO })								//-- 14 Codigo
		            
		            
		dDtIni 	:= ( dDtIni + RG6_DIAPER )
		RG6->(DbSkip() )
	Enddo
	lRet	:= .T. 
Endif 

RestArea(aArea)
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GPEDiaSem ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna Dia da Semana                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEDiaSem(dData)
LOCAL aDias := {oemToAnsi(STR0013),oemToAnsi(STR0014),oemToAnsi(STR0015),oemToAnsi(STR0016),oemToAnsi(STR0017),oemToAnsi(STR0018),oemToAnsi(STR0019) }

Return(aDias[Dow(dData)])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³RetTipoDia³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Turno de Trabalho                       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function RetTipoDia( dDataRef ) 
Local cRet		:= "1"    //- Tipo do Dia (1=Trabalhado;2=Nao Trabalhado;3=DSR;4=Feriado

If Alltrim(Upper(Cdow(dDataRef))) == "SUNDAY"
	cRet	:= If(cPaisLoc == "ARG","2","3" )
ElseIf  Alltrim(Upper(Cdow(dDataRef))) == "SATURDAY" 
	cRet	:= "2"
Endif

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fCalCDias ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±³          ³          ³ Autor ³Mauricio Takakura 2a V ³ Data ³28/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula os valores de Dias Trab/DSR/V.T./V.F               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fCalCDias( cCampo , cValor )
Local cVTrans		:= ''				//valor de Vale Transporte - 1-Sim ou 2-Nao
Local cVRefei		:= ''				//valor do Vale Refeicao - 1-Sim ou 2-Nao
Local nX			:= 0				//variavel utilizada em for/next
Local nAt			:= 0 				//posicao do registro no vetor 
Local nPosRCF		:= 0				//posicao do registro em RCF
Local nPosDiaMes	:= 0				//posicao do campo RCG_DIAMES
Local nPosTipdia	:= 0				//posicao do campo RCG_TIPDIA
Local nPosVTrans	:= 0				//posicao do vale transporte
Local nPosDifTra	:= 0				//posicao da Dif. de VT
Local nPosVRefei	:= 0				//posicao de Vale Refeicao
Local nPosHrstra	:= 0				//posicao de Horas Trabalhadas
Local nPosHrsDsr	:= 0				//posicao de Horas DSR
Local nDiasTrab		:= 0				//numero de dias trabalhados
Local nDiasNTrab	:= 0				//numero de dias nao trabalhados
Local nDiasDSR		:= 0 				//numero de dias Descanso Semanal Remunerado
Local nDiasVT		:= 0 				//numero de dias para Vale Transporte
Local nDiasDif		:= 0				//numero de dias dif.
Local nDiasRef		:= 0 				//numero de dias ref.
Local nDiasNUtil	:= 0				//numero de dias nao uteis
Local nHrsTrab		:= 0				//numero de horas trabalhadas
Local nHrsDSR		:= 0				//numero de horas DSR
Local nRCF_DiaTra	:= 0				//posicao em RCF
Local nRCF_DiaDSR	:= 0				//posicao em RCF
Local nRCF_DnTrab	:= 0				//posicao em RCF
Local nRCF_DUtilT	:= 0				//posicao em RCF
Local nRCF_DnUtil	:= 0				//posicao em RCF
Local nRCF_dDifVt	:= 0				//posicao em RCF
Local nRCF_DRefei	:= 0				//posicao em RCF
Local nRCF_HrsTra 	:= 0 				//qtde de horas trabalhadas
Local nRCF_HrsDSR 	:= 0				//qtde de horas DSR

Local nHoras		:= 0				//valor de horas do Dia

nAt := oGetDadosRCG:oBrowse:nAt
If ValType(oGetDados) == "O" .and. ValType(oGetDadosRCG) == "O" 

	nPosDiaMes	:=  GdFieldPos( "RCG_DIAMES" , aRCGHeader )		//-- Data a calcular
	nPosTipdia	:=  GdFieldPos( "RCG_TIPDIA" , aRCGHeader )     //-- Trabalhado / Nao Trabalhado 
	nPosVTrans	:=  GdFieldPos( "RCG_VTRANS" , aRCGHeader )		//-- Dia de Utilizacao de V.T.
	nPosDifTra	:=  GdFieldPos( "RCG_DIFTRA" , aRCGHeader )		//-- Dias de Dif. de Vale Transp.
	nPosvRefei	:=  GdFieldPos( "RCG_VREFEI" , aRCGHeader )		//-- Dias de Vale Refeicao
	nPosHrsTra	:=  GdFieldPos( "RCG_HRSTRA" , aRCGHeader )		//-- Horas Trabalhadas
	nPosHrsDsr	:=  GdFieldPos( "RCG_HRSDSR" , aRCGHeader )		//-- DSR

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Atualiza aCols com  novos Valores p/ calcular                ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If cCampo == "RCG_TIPDIA" .and. nPosTipdia > 0
		oGetDadosRCG:aCols[nAt,nPosTipdia]:= cValor
		cVTrans := cValor
		cVRefei := cValor
		If cValor == '2' .or. cValor == '3' .or. cValor == '4'
			cVTrans := '2'
			cVRefei := '2'
		EndIf
		If( nPosVTrans > 0, oGetDadosRCG:aCols[nAt,nPosVTrans] := cVTrans, 0 ) 		//-- Atualiza o Valor do Vale Transporte	
		If( nPosVRefei > 0, oGetDadosRCG:aCols[nAt,nPosVRefei] := cVRefei, 0 )		//-- Atualiza o Vale Refeicao
		   
		// Horas Trabalhadas e DSR //
		nHoras := GdFieldGet("RCF_HRSDIA", oGetDados:nAt, .F., aRCFHeader , oGetDados:aCols )
		If cValor == '1' 	// Trabalhado
		  If( nPosHrsTra > 0, oGetDadosRCG:aCols[nAt,nPosHrsTra] := nHoras, 0 )
		  If( nPosHrsDsr > 0, oGetDadosRCG:aCols[nAt,nPosHrsDsr] := 0, 0 )
		ElseIf cValor == '2'	// Nao Trabalhado
		  If( nPosHrsTra > 0, oGetDadosRCG:aCols[nAt,nPosHrsTra] := 0, 0 )
		  If( nPosHrsDsr > 0, oGetDadosRCG:aCols[nAt,nPosHrsDsr] := 0, 0 )
		Else  // 3 - DSR e 4 - Feriado
		  If( nPosHrsTra > 0, oGetDadosRCG:aCols[nAt,nPosHrsTra] := 0, 0 )
		  If( nPosHrsDsr > 0, oGetDadosRCG:aCols[nAt,nPosHrsDsr] := nHoras, 0 )
		EndIf
	ElseIf cCampo == "RCG_VTRANS" .and. nPosTipdia > 0 .and. nPosVTrans > 0
		If oGetDadosRCG:aCols[nAt,nPosTipdia] != "1" .And. cValor == '1'
			Help(" ",1,"NTRABALHA") 						// -- Este dia Esta como "Nao Trabalhado/ Nao e possivel informar V.T ou V.R para dias nao trabalhados" 
			Return (.F.)
		Endif
		oGetDadosRCG:aCols[nAt,nPosVTrans]:= cValor
	ElseIf cCampo == "RCG_DIFTRA" .and. nPosDifTra > 0
		oGetDadosRCG:aCols[nAt,nPosDifTra]:= cValor
	ElseIf cCampo == "RCG_HRSTRA" .and. nPosHrsTra > 0
		oGetDadosRCG:aCols[nAt, nPosHrsTra]:= cValor
	ElseIf cCampo == "RCG_HRSDSR" .and. nPosHrsDSR > 0
		oGetDadosRCG:aCols[nAt, nPosHrsDSR]:= cValor
	ElseIf cCampo == "RCG_VREFEI" .and. nPosTipdia > 0 .and. nPosvRefei > 0
		If oGetDadosRCG:aCols[nAt,nPosTipdia] != "1" .And. cValor == '1'
			Help(" ",1,"NTRABALHA")
			Return (.F.)
		Endif
		oGetDadosRCG:aCols[nAt,nPosvRefei]:= cValor
	Endif
	oGetDadosRCG:oBrowse:Refresh(.T.)

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Efetua a Somatoria                                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nX := 1 To Len( oGetDadosRCG:aCols )
		If nPosTipDia > 0
			nDiasTrab += If( oGetDadosRCG:aCols[nX,nPosTipDia] == "1" ,1 ,0 )
			nDiasNTrab+= If( oGetDadosRCG:aCols[nX,nPosTipDia] == "2" ,1 ,0 )
			nDiasDSR  += If( oGetDadosRCG:aCols[nX,nPosTipDia] != "1" .And. oGetDadosRCG:aCols[nX,nPosTipDia] != "2" ,1 ,0 )
   			If nPosVTrans > 0
	   			nDiasVt	  += If( ((Alltrim( Upper( Cdow( oGetDadosRCG:aCols[nX,nPosDiaMes] ))) != "SATURDAY" .And. ;
			 		     		   Alltrim( Upper( Cdow( oGetDadosRCG:aCols[nX,nPosDiaMes] ))) != "SUNDAY"  ) .And. ;
	 					           oGetDadosRCG:aCols[nX,nPosVTrans ] == "1"  ),1 ,0 )
				nDiasNUtil+= If( ((Alltrim( Upper( Cdow( oGetDadosRCG:aCols[nX,nPosDiaMes] ))) == "SATURDAY" .Or. ; 
								   Alltrim( Upper( Cdow( oGetDadosRCG:aCols[nX,nPosDiaMes] ))) == "SUNDAY"  ) .And. ;
							       oGetDadosRCG:aCols[nX,nPosVTrans ] == "1"  ),1 ,0 )
            EndIf
		EndIf
		If nPosHrstra > 0
			nHrsTrab  += oGetDadosRCG:aCols[nX,nPosHrstra]
		EndIf
		If nPosDifTra > 0
			nDiasDif  += If( oGetDadosRCG:aCols[nX,nPosDifTra] == "1" ,1 ,0 )
		EndIf
		If nPosVRefei > 0
			nDiasRef  += IF( oGetDadosRCG:aCols[nX,nPosVRefei] == "1" ,1 ,0 )
		EndIf
		If nPosHrsDsr > 0
			nHrsDSR	  += oGetDadosRCG:aCols[nX,nPosHrsDsr]
		EndIf

	Next nX
		    	   
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Atualiza os Campos da Enchoice                               ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nPosRCF := oGetDados:oBrowse:nAt
	
	// posicao dos campos no Vetor //
	nRCF_DiaTra	:= GdFieldPos( "RCF_DIATRA" ,aRCFHeader )
	nRCF_DiaDSR	:= GdFieldPos( "RCF_DIADSR" ,aRCFHeader )
	nRCF_DnTrab	:= GdFieldPos( "RCF_DNTRAB" ,aRCFHeader )
	nRCF_DUtilT	:= GdFieldPos( "RCF_DUTILT" ,aRCFHeader )
	nRCF_DnUtil	:= GdFieldPos( "RCF_DNUTIL" ,aRCFHeader )
	nRCF_dDifVt	:= GdFieldPos( "RCF_DDIFVT" ,aRCFHeader )
	nRCF_DRefei	:= GdFieldPos( "RCF_DREFEI" ,aRCFHeader )
	nRCF_DnTrab	:= GdFieldPos( "RCF_DNTRAB" ,aRCFHeader )
	nRCF_HrsTra := GdFieldPos( "RCF_HRSTRA" ,aRCFHeader )
	nRCF_HrsDSR := GdFieldPos( "RCF_HRSDSR" ,aRCFHeader )

	If( nRCF_DiaTra > 0, oGetDados:aCols[nPosRCF, nRCF_DiaTra] := nDiasTrab, 0 )	//-- Dias Trabalhados
	If( nRCF_DIADSR > 0, oGetDados:aCols[nPosRCF, nRCF_DIADSR] := nDiasDsr, 0 )		//-- Dias de DSR 
	If( nRCF_DNTRAB > 0, oGetDados:aCols[nPosRCF, nRCF_DNTRAB] := nDiasNTrab, 0 )	//-- Dias Nao trabalhados
	If( nRCF_DUTILT > 0, oGetDados:aCols[nPosRCF, nRCF_DUTILT] := nDiasVT, 0 ) 		//-- Dias Uteis V.T. 
	If( nRCF_DNUTIL > 0, oGetDados:aCols[nPosRCF, nRCF_DNUTIL] := nDiasNUtil, 0 ) 	//-- Dias Nao Uteis de V.T.
	If( nRCF_DDIFVT > 0, oGetDados:aCols[nPosRCF, nRCF_DDIFVT] := nDiasDif, 0 ) 	//-- Dias de Dif. Vale Transporte 
	If( nRCF_DREFEI > 0, oGetDados:aCols[nPosRCF, nRCF_DREFEI] := nDiasRef, 0 )		//-- Dias de V.Refeicao 
	If( nRCF_HRSTRA > 0, oGetDados:aCols[nPosRCF, nRCF_HRSTRA] := nHrsTrab, 0 )		//-- Horas Trabalhadas
	If( nRCF_HRSDSR > 0, oGetDados:aCols[nPosRCF, nRCF_HRSDSR] := nHrsDSR, 0 )		//-- Horas DSR
	
	oGetDados:oBrowse:Refresh()
	
Endif

Return(.T.) 
                                             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldSemana ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua Validacao da semana                       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function  VldSemana(cRCHNumPag) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Valida a Semana que podera se bb ( valida p/todas as semanas ou ate "52"          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !Empty(cRCHNumPag) .and. !Entre("01","52", cRCHNumPag )
	Return(.F.) 
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldDtIni 	³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data inical e compativel com Competencia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function VldDtIni(dDtIni,dDtFim,cMes,cAno) 

Local nPosDtFim	:= 0 
Local nPosDtFech:= 0 
Local nPosPdPeri := 0 

If ( Type("oGetRCH") == "O" ) 

	nPosDtFim	:= GdFieldPos("RCH_DTFIM", oGetRCh:aHeader) 
	nPosDtFech	:= GdFieldPos("RCH_DTFECH",oGetRCh:aHeader) 
	nPosPdPeri 	:= GdFieldPos("RCH_PDPERI",oGetRCh:aHeader) 
	
	dDtFim		:= oGetRCh:aCols[oGetRCh:nAt, nPosDTFim] 
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Validacao do Campo Data Inicial                                                    |
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nPosDTFech>0 .and.  !Empty(oGetRCh:aCols[oGetRCh:nAt, nPosDTFech] )
		MsgAlert( OemToAnsi( STR0047 ) , OemToAnsi( STR0021 ) ) 				//--"Este periodo ja foi encerrado e nao sera possivel a manutencao deste campo" 
		Return(.F.)
	Endif 
Endif 

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Validacao do Campo Data Inicial                                                    |
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If NaoVazio()
	If !Empty(dDtFim)  .and.  dDtIni > dDtFim 
		Help(" ",1,"DATA2INVAL")    	// A Data de Fim nao pode ser menor do que a Data de Inicio.
		Return(.F.)
	EndIf
EndIf

Return(.T.)

/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldDtFim	³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data Fim eh maior que a Dt Inicial e			  ³±±
±±|          ³ se a Data Final eh compativel com  a Competencia           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function VldDtFim(dDtIni, dDtFim, cMes, cAno) 
Local cAlias 	:= Alias()
Local nPosDtIni	:= 0
Local nPosDtFech:= 0
Local nPosPdPeri := 0 

	
If ( Type("oGetRCH") == "O" )
	nPosDtIni	:= GdFieldPos("RCH_DTINI", oGetRCh:aHeader) 
	nPosDtFech	:= GdFieldPos("RCH_DTFECH", oGetRCh:aHeader) 
	nPosPdPeri 	:= GdFieldPos("RCH_PDPERI",oGetRCh:aHeader) 
	dDtIni		:= oGetRCh:aCols[oGetRCh:nAt, nPosDTIni]
	
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Validacao do Campo Data Final                                                      |
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nPosDTFech > 0 .and. !Empty(oGetRCh:aCols[oGetRCh:nAt, nPosDTFech] )
		MsgAlert( OemToAnsi( STR0047 ) , OemToAnsi( STR0021 ) ) 				//--"Este periodo ja foi encerrado e nao sera possivel a manutencao deste campo" 
		Return(.F.)
	Endif 	
Endif 

If NaoVazio() .And. !Empty(dDtFim)
	If dDtFim < dDtIni
		Help(" ",1,"DATA2INVAL")    	// A Data de Fim nao pode ser menor do que a Data de Inicio
		Return(.F.) 
	Endif	
Endif
dbSelectArea( cAlias )

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldHrsDia ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Qtde de horas trabalhadas p/dia              		  ³±±
±±³          ³Alimenta os campos da aCols onde sao informadas as qtde de  ³±±
±±|          ³de horas trabalhadas por dia                        		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function VldHrsDia(nHrsDia)

Local cAlias := Alias() 
Local nPosHrsTra	:= 0			// posicao do campo HrsTra em RCG
Local nPosHrsDsr	:= 0			// posicao do campo HrsDsr em RCG
Local nPosTipdia	:= 0			// posicao do Campo TipDia em RCG
Local nPos			:= 0			// posicao do campo RCF_HrsDia no Cabecalho
Local nAtRCF		:= 0			// posicao do Registro atual

nAtRCF	:= oGetDados:nAt
nPos 	:= Ascan(aRCFHeader,{|z| z[2] = "RCF_HRSDIA" } )

If nPos > 0
	nPosHrsTra	:= GdFieldPos( "RCG_HRSTRA" ,aRCGHeader ) 
	nPosHrsDsr	:= GdFieldPos( "RCG_HRSDSR" ,aRCGHeader ) 
	nPosTipdia	:= GdFieldPos( "RCG_TIPDIA" ,aRCGHeader )
	If nHrsDia <> oGetDados:aCols[nAtRCF,nPos] .and. nPosTipDia > 0				//-- Horas por Dia 
		If nPosHrsTra > 0
			Aeval(oGetDadosRCG:aCols,{|x,y|If( oGetDadosRCG:aCols[y,nPosTipdia] == "1",oGetDadosRCG:aCols[y,nPosHrsTra ]:= nHrsDia , 0)  } ) 			//-- Horas Trabalhadas
		EndIf
		If nPosHrsDsr > 0
			Aeval(oGetDadosRCG:aCols,{|x,y|If( oGetDadosRCG:aCols[y,nPosTipdia] == "3",oGetDadosRCG:aCols[y,nPosHrsDsr ]:= nHrsDia , 0)  } ) 			//-- Horas de DSR
		EndIf
	EndIf
EndIf

// gravar no vetor principal //
Gpea400AllTrf(	"RCG"   			,;	//01 -> Alias do Arquivo
				oGetDados			,;	//02 -> Objeto GetDados para o RCF
				@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
				aRCGHeader			,;	//04 -> Aheader
				.F.			    	,;	//07 -> Se carrega elemento de Deletacao na remontagem do aCols
				.T.		    		,;	//08 -> Se transfere do aCols para o aColsAll
				.T.			     	;	//09 -> Se transfere do aColsAll para o aCols
			  )							//funcao local			  
	  			  
oGetDadosRCG:oBrowse:Refresh()
dbSelectArea( cAlias )

Return (.T.) 
               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fVldPer   ³ Autor ³ Natie Sugahara      	³ Data ³ 09/11/07 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o Periodo e o num. pagto                     		  ³±±
±±³          ³                                                            ³±±
±±|          ³                                                    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Validacao :RCH_PER / RCH_NUMPAG        					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fVldPer( )

Local nPosDtFech	:= 0 
Local nPosPdPeri 	:= 0 
Local nPosStatus 	:= 0


If ( Type("oGetRCH") == "O" ) 
	nPosDtFech	:= GdFieldPos("RCH_DTFECH",oGetRCh:aHeader) 
	nPosPdPeri 	:= GdFieldPos("RCH_PDPERI",oGetRCh:aHeader) 
	nPosStatus 	:= GdFieldPos("RCH_STATUS",oGetRCh:aHeader) 
		
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Validacao do Campo Data de fechamento                                              |
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nPosDTFech > 0  .and. !Empty( oGetRCh:aCols[oGetRCh:nAt, nPosDTFech]) 
		MsgAlert( OemToAnsi( STR0047 ) , OemToAnsi( STR0021 ) ) 				//--"Este periodo ja foi encerrado e nao sera possivel a manutencao deste campo" 
		Return(.F.)
	Endif 

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Validacao do Campo de Status                                                       |
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If (nPosStatus > 0 .and. ; 
		 (!Empty( oGetRCh:aCols[oGetRCh:nAt, nPosStatus ] )  .and. oGetRCh:aCols[oGetRCh:nAt, nPosStatus ] <> "0" );
	    )
		MsgAlert( OemToAnsi( STR0033 ) , OemToAnsi( STR0021 ) ) 				//--"Nao e possivel efetuar a alteracao ou exclusao deste periodo. Verifique o campo de Status " 
		Return(.F.) 
	Endif 
Endif 

//Forca o cadastro ser com dois digitos                                                                                        
If Type("M->RCH_NUMPAG") != "U"                                                                                
	If Len(AllTrim(M->RCH_NUMPAG)) == 1
		M->RCH_NUMPAG := strZero(Val(M->RCH_NUMPAG),2) 
	EndIf
EndIf

Return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fVldPerSelºAutor  ³Microsiga           º Data ³  11/20/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Naão permite selecionar periodo sem que o  periodo anterior º±±
±±º          ³esteja fechado                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_VALID -rch_persel                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function fVldPerSel() 
Local lRet			:= .T. 
Local cConteudo	  	:= ""
Local nPos			:= 0 
Local nPosAtu		:= 0 
Local nPosDtFech	:= 0 
Local nPosPerSel 	:= 0 
Local aAcolsRCH		:= {}

If ( Type("oGetRCH") == "O" ) 
	cConteudo	:= &(ReadVar()) 
	aAcolsRCH	:= oGetRCh:aCols	
	If cConteudo  ="1" 				//-- 1= Periodo selecionado 
		nPosDtFech	:= GdFieldPos("RCH_DTFECH" ,oGetRCh:aHeader) 
		nPosPerSel	:= GdFieldPos("RCH_PERSEL" ,oGetRCh:aHeader) 
		nPosNumPag	:= GdFieldPos("RCH_NUMPAG" ,oGetRCh:aHeader) 
		nPosAtu		:= oGetRCh:nAt

		If !Empty(aAcolsRCH[nPosAtu, nPosDTFech] ) 
			MsgAlert( OemToAnsi( STR0047 ) , OemToAnsi( STR0021 ) ) 				//--"Este periodo ja foi encerrado e nao sera possivel a manutencao deste campo" 
			lRet:= .F. 
		ElseIf (nPos:= ( ascan( aAcolsRCH,{|x| x[nPosPerSel] = "1" } ) ) ) > 0 .and.  ; 
				nPos <> nPosAtu 
			MsgAlert( OemToAnsi( STR0050 ) , OemToAnsi( STR0021 ) ) 				//--"Ja existe um periodo selecionado. Favor efetuar o seu fechamento antes de selecionar outro periodo" 
			lRet:= .F. 
		Endif 
	Endif     
Else    
	                      
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Realiza a validação da enchoice para um período selecionado.³
	³Para um mesmo (Processo + Roteiro) só é permitido ter um    ³
	³periodo selecionado.                                        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If M->RCH_PERSEL == "1" .AND. Gpea400_LockCpos()
		dbSelectArea("RCH")
		RCH->(dbSetOrder(RetOrdem("RCH", "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PERSEL")))
		cConteudo := xFilial("RCH")+M->RCH_PROCES+M->RCH_ROTEIR
		If RCH->(dbSeek(cConteudo))                                    
			lRet := .T.                                                
			/*Se o periodo ja estiver fechado, nao sera permitido seleciona-lo*/
			If !(RCH->(EOF())) .AND. !Empty(RCH->RCH_DTFECH) 
				MsgAlert( OemToAnsi( STR0047 ) , OemToAnsi( STR0021 ) )	//--"Este periodo ja foi encerrado e nao sera possivel a manutencao deste campo" 
				lRet:= .F.                                                                                 
			EndIf
			While (cConteudo == xFilial("RCH")+RCH->RCH_PROCES+RCH->RCH_ROTEIR) .AND. !(RCH->(EOF())) .AND. lRet
				If !( nRecno == RCH->(Recno()) )
					If RCH->RCH_PERSEL == "1"                                  
						/*Caso ja exista um outro periodo selecionado no mesmo 
						(Processo + Roteiro), exibe a mensagem e nega a validacao*/
						MsgAlert( OemToAnsi( STR0050 ) , OemToAnsi( STR0021 ) )//--"Ja existe um periodo selecionado. Favor efetuar o seu fechamento antes de selecionar outro periodo" 
						lRet:= .F. 				
					Else
						lRet:= .T.
					EndIf
				EndIf
				RCH->(dbSkip())
			End While            
		Else
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf
Endif 

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³gpa400hist³ Autor ³ Mauricio T. Takakura  ³ Data ³ 29/06/04 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta o Historico da Tabela RCI                  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Alias da Tabela Pai (RCH)                 		  ³±±
±±³          ³ nReg   - Posicao do Registro na Tabela pai (RCH)   		  ³±±
±±³          ³ nOpc   - Tipo de opcao selecionado                 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPA400Hist( cAlias, nReg, nOpc )

// variaveis auxiliares //
Local cFilRCH   := RCH->RCH_Filial 					// filial da tabela Pai
Local cPeriodo  := RCH->RCH_Per   					// Periodo a consultar
Local cKey	:= ( cAlias )->( &(  IndexKey() ) )		// chave a pesquisar

// enchoice de consulta //
Local aRCICols			:= {}			// colunas da enchoice 
Local aRCIHeader		:= {}			// cabecalho da enchoice
Local aRCIVirtEn		:= {}  			// array com os campos virtuais que irao aparecer na enchoice
Local aRCIVisuEn		:= {}			// array com os campos apenas visuais
Local aRCIRecnos		:= {} 			// array que contem os recnos dos registros            
Local aRCIFields		:= {}  			// campos 
Local nRCIUsado			:= 0.00	        // retorna pelo gdmontacols() o numero de campos em uso
Local nLoop				:= 0			// variavel utilizado para for / next
Local nLoops			:= 0.00			// variavel auxiliar - auxiliar para o loop, passando um valor variavel 
Local oEnchHst			:= NIL			// objeto da Enchoice
Local oDlg				:= NIL			// objeto da Dialog

// variaveis utilizadas para definir as dimensoes do objeto //
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}  			// tamanho do objeto
Local aObjCoords		:= {}			// coordenadas do objeto
Local bSet15			:= { || ( oDlg:End() ) }
Local bSet24			:= { || ( oDlg:End() ) }

dbSelectArea("RCI")
dbSeek( cKey )

if !eof()
	aRCICols := RCI->(GdMontaCols(@aRCIHeader,;      	// 01-campos do Cabecalho
								   @nRCIUsado,;		  	// 02-Numero de Campos em Uso
								   @aRCIVirtEn,;	  	// 03-campos virtuais
								   @aRCIVisuEn,;	  	// 04-Campos Visuais
								   NIL,;			  	// 05-Alias do Arquivo Carga dos Itens do aCols
								   NIL,;    		  	// 06-Campos que nao irao aparecer							   
								   @aRCIRecnos;	  		// 07-Recno dos registros
	   						       )) 					// funcao em PONXFUN.PRX

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
	³ quivo	para edicao na enchoice								   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nLoop := 1 To nRCIUsado // No. de campos 
		aAdd( aRCIFields , aRCIHeader[ nLoop , 02 ] )
		Private &( "M->"+aRCIHeader[ nLoop , 02 ] ) := aRCICols[ 01 , nLoop ]
	Next nLoop

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 000 , 300 , .T. , .T. } ) 
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal para a Manutencao             	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0001 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL // 'Consulta de Historico'

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Objeto Enchoice para o RCI                      	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oEnchHst	:= MsmGet():New(	"RCI"		,;
									nReg			,;
									nOpc 		,;
									NIL			,;
									NIL			,;
									NIL			,;
									aRCIFields	,;
									aObjSize[1] ,;
									NIL			,;
									NIL			,;
									NIL			,;
									NIL         ,;  // opcao para inserir funcao que valida a linha que esta sendo incluida
									oDlg		,;
									NIL			,;
									.T.			 ;
								)
	oEnchHst:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED
else
  Aviso(STR0021, STR0022, {STR0023})  // STR0020 (Aviso)  STR0021 (Periodo nao possui historico)  STR0023 - Voltar
endif

Return( nil )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gpea400AllTrf	³Autor³Mauricio T. Takakura³ Data ³13/07/2007³
³Copia de  ³Gpea250AllTrf	³Autor³Marinaldo de Jesus  ³ Data ³06/05/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Transfere Informacoes do aCols para o aColsAll               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>     								 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA400                                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³NIL															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >						   			 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gpea400AllTrf(	cAlias			,;	//01 -> Alias do Arquivo
						oGetRCF 		,;	//02 -> Objeto GetDados para o RCF
						aCols			,;	//03 -> aCols utilizado na GetDados
						aHeader 		,;	//04 -> aHeader utilizado na GetDados
						lDeleted		,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
						lTransf2All		,;	//08 -> Se transfere do aCols para o aColsAll
						lTransf2Cols     ;	//09 -> Se transfere do aColsAll para o aCols
					  )
Local aPosSortAll		:= {}				// array com a posicao do filtro 
Local aPosKeyAll		:= {}				// array com as chaves de busca
Local aRCGAux			:= {}				// array auxiliar para separar registros deletados
Local cSeq  			:= ""				// Sequencia
Local cTnoTra			:= ""				// Turno de Trabalho
Local cChave			:= ""				// chave para busca das informacoes
Local dRCG_DiaMes		:= ctod('//')		// Data de RCG
Local nPosFilial		:= 0 				// posicao da filial no aHeader
Local nPosProces		:= 0				// posicao do processo
Local nPosPer 			:= 0				// posicao do Periodo
Local nPosSeq			:= 0				// posicao da sequencia
Local nPosSemana		:= 0				// posicao da semana
Local nPosRoteiro		:= 0				// posicao do roteiro
Local nPosTnoTra		:= 0				// posicao do turno de trabalho
Local nPosDiaMes		:= 0				// posicao do dia/mes
Local nPosDeleted		:= 0				// posicao do campo deletado no aCols
Local nContVetor 		:= 0				// contador para novo vetor do RCG
Local nX				:= 0				// variavel utilizada para while/for
Local nPosDesDia		:= 0

DEFAULT lTransf2All		:= .T.
DEFAULT lTransf2Cols	:= .T.

nPosFilial	:= GdFieldPos( "RCG_FILIAL"	, aRCGAllHeader )
nPosProces  := GdFieldPos( "RCG_PROCES"	, aRCGAllHeader )
nPosPer 	:= GdFieldPos( "RCG_PER"	, aRCGAllHeader )
nPosSeq		:= GdFieldPos( "RCG_SEQ"	, aRCGAllHeader )
nPosSemana	:= GdFieldPos( "RCG_SEMANA"	, aRCGAllHeader )
nPosRoteiro := GdFieldPos( "RCG_ROTEIR" , aRCGAllHeader )
nPosTnoTra  := GdFieldPos( "RCG_TNOTRA" , aRCGAllHeader )
nPosDiaMes  := GdFieldPos( "RCG_DIAMES" , aRCGAllHeader )

nPosDesDia  := GdFieldPos( "RCG_DESDIA" , aRCGHeader )
/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carrega Array a Posicao dos Campos para o "Sort"			  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
aAdd( aPosSortAll	, nPosFilial )
aAdd( aPosSortAll	, nPosProces )
aAdd( aPosSortAll	, nPosPer    )
IF ( nPosSeq ) > 0
	aAdd( aPosSortAll , nPosSeq  )
EndIF
aAdd( aPosSortAll	, nPosSemana )
aAdd( aPosSortAll	, nPosRoteiro)
aAdd( aPosSortAll	, nPosTnoTra )
aAdd( aPosSortAll   , nPosDiaMes )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carrega Array com a Posicao dos Campos e as Chaves  Correspon³
³dentes														  ³	
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
aAdd( aPosKeyAll  	, { nPosFilial	, cFilRCH 	    } )
aAdd( aPosKeyAll  	, { nPosProces	, M->RCH_PROCES	} )
aAdd( aPosKeyAll  	, { nPosPer 	, M->RCH_PER	} )
IF ( nPosSeq > 0 )
	cSeq	:= GdFieldGet( "RCF_SEQ" , oGetRCF:nAt , .F. , oGetRCF:aHeader , oGetDados:aCols )
	aAdd( aPosKeyAll , { nPosSeq , cSeq } )
EndIF
aAdd( aPosKeyAll  	, { nPosSemana 	, M->RCH_NUMPAG } )
aAdd( aPosKeyAll  	, { nPosRoteiro	, M->RCH_ROTEIR } )
cTnoTra := GdFieldGet( "RCF_TNOTRA" , oGetRCF:nAt , .F. , oGetRCF:aHeader , oGetRCF:aCols )
aAdd( aPosKeyAll  	, { nPosTnoTra	, cTnoTra } )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Monta a chave para busca no aColsAll e Transferencia para   o³
³Respectivo aCols											  ³	
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
IF ( nPosSeq > 0 ) 
	cChave := ( cFilRCH + M->RCH_PROCES + M->RCH_PER + cSeq + M->RCH_NUMPAG + M->RCH_ROTEIR + cTnoTra ) 
Else 
	cChave := ( cFilRCH + M->RCH_PROCES + M->RCH_PER + M->RCH_NUMPAG + M->RCH_ROTEIR + cTnoTra ) 
EndIF 

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Transfere os Dados Entre aCols, inclusive deletados 	  	  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
GdTransfaCols(	@aRCGColsAll   	,;	//01 -> Array com a Estrutura do aCols Contendo todos os Dados
				@aCols			,;	//02 -> Array com a Estrutura do aCols Contendo Dados Especificos
				aHeader			,;	//03 -> Array com a Estrutura do aHeader Contendo Informacoes dos Campos
				NIL				,;	//04 -> Array com as Posicoes dos Campos para Pesquisa
				cChave			,;	//05 -> Chave para Busca
				aPosSortAll		,;	//06 -> Array com as Posicoes dos Campos para Ordenacao
				aPosKeyAll		,;	//07 -> Array com as Posicoes dos Campos e Chaves para Pesquisa
				aRCGAllHeader	,;	//08 -> Array com a Estrutura do aHeaderAll Contendo Informacoes dos Campos
				lDeleted		,;	//09 -> Se Carrega o Elemento como Deletado na Remontagem do aCols
				lTransf2All		,;	//10 -> Se deve Transferir do aCols para o aColsAll
				lTransf2Cols    ,;	//11 -> Se deve Transferir do aColsAll para o aCols
				.T.				,;	//12 -> Se Existe o Elemento de Delecao no aCols
				.T.				,;	//13 -> Se deve Carregar os Inicializadores padroes
				NIL				,;	//14 -> Lado para o Inicializador padrao
				.F.				 ;	//15 -> Se deve criar variais Publicas
 			  )						//funcao em PONXFUN.PRX

// excluir os registros deletados do aCols - nao visualizados pelo usuario (apenas gravacao) //
nPosDeleted  := Len(aHeader)+1  		//posicao do campo deletado
nContVetor	 := 1						//contador para inclusao de novo vetor
For nX := 1 To Len(aCols)
	dRCG_DiaMes := GdFieldGet( "RCG_DIAMES" , nX , .F. , aRCGHeader , aCols )
	If 	(!(aCols[nX, nPosDeleted])) .Or.;
		(aCols[nX, nPosDeleted] .And. (dRCG_DiaMes >= dRCHDtIni .And. dRCG_DiaMes <= dRCHDtFim ))
		If nPosDesDia > 0
			aCols[nX,nPosDesDia] := If( Empty(dRCG_DiaMes),dRCG_DiaMes,GPEDiaSem(dRCG_DiaMes) )
		EndIf
		aAdd(aRCGAux)
		aRCGAux[nContVetor] := aClone(aCols[nX])
		nContVetor+=1
	Endif
Next nX
If Empty(aRCGAux) 
	aRCGAux := GdRmkaCols( aHeader , lDeleted , .T., .T. , NIL , .F. )  // montar array vazio - PONXFUN.PRX
Endif
aCols := aClone(aRCGAux)

Return( NIL )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡ao    ³Gpea400AmbPrep³Autor³Mauricio T. Takakura ³ Data ³13/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡ao ³Montando ACols e AHeader de RCF e RCG                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA400                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³            ³        ³      ³                                          ³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
//Static Function Gpea400AmbPrep(	nOpc,;			// opcao selecionada pelo usuario
Function Gpea400AmbPrep(	nOpc,;			// opcao selecionada pelo usuario
							aRCFNotFields,;	// campos que nao serao apresentados RCF
							aRCFVirtGd,;	// vetor com os campos virtuais
							aRCFVisualGD,;	// vetor com os campos visuais
							aRCFSvCols,; 	// vetor com a copia da aRCFCols para verificar se houve alteracoes
							nRCFUsado,;		// numero de campos usados RCF
							aRCGSvCols,;	// clone da Cols do RCG
							aRCGVirtGd,;	// campos Virtuais
							aRCGVisualGd,;	// campos visuais
							aRCGNotFields,;	// campos que nao serao apresentados
							aRCGColsRec,;	// Recnos dos registros 
							aRCGNotAlter,;	// campos nao alteraveis
							aRCGAltera;		// campos alteraveis	
							)
							
Local aQueryRCFCond	:= {}		 	// vetor com as condicoes para o TOP
Local aQueryRCGCond	:= {}			// vetor com as condicoes para o TOP
Local bSortRCF		:= { ||NIL } 	// bloco para ordenar a RCF
Local cKey			:= ''		 	// chave principal para localizacao nas tabelas filhas - ( RCH_FILIAL + RCH_PROCES + RCH_PER )
Local cSortKey		:= ''		 	// chave para filtrar a GetDados RCF 
Local cKeySeek		:= ''		 	// chave de busca em RCF
Local dData			:= ctod('//') 	// data para localizacao da descricao 
Local nRCGUsa		:= 0.00   	 	// variavel que retorna a quantidade de campos da tabela
Local nX			:= 0			// variavel utilizado para while/for
Local nCpo			:= 0			// variavel utilizado para while/for
Local nPosDiaMes	:= 0			// posicao do dia/Mes no vetor
Local nPosDesDia	:= 0			// posicao da descricao no vetor
Local nPosRCF_TnoTra:= 0			// posicao do turno de trabalho em RCF
Local nPosGhostCol  := 0			//#posicao do campo GhostCol

Local lAs400	:= ( TcSrvType() == "AS/400" )		//-- Retiramos a execucao da query para servidores AS/400.
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta os Dados para a GetDados do RCF						   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
// campos que nao serao visualizados - private em GPA400MANU (local) //
aAdd( aRCFNotFields , "RCF_FILIAL"  )
aAdd( aRCFNotFields , "RCF_PER"     )
aAdd( aRCFNotFields , "RCF_PROCES"  )
aAdd( aRCFNotFields , "RCF_ROTEIR"  )
aAdd( aRCFNotFields , "RCF_SEMANA"  )
If cGsPubl == "3"
	aAdd( aRCFNotFields , "RCF_MES"  )
	aAdd( aRCFNotFields , "RCF_ANO"  )
	aAdd( aRCFNotFields , "RCF_DTINI"  )
	aAdd( aRCFNotFields , "RCF_DTFIM"  )
EndIf

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta Query para a Selecao das Informacoes em GdMontaCols    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP
	If !lAs400
		aQueryRCFCond	:= Array( 11 )
		aQueryRCFCond[01] := "RCF_FILIAL='"+cFilRCH+"'"
		aQueryRCFCond[02] := " AND "
		aQueryRCFCond[03] := "RCF_PROCES='"+M->RCH_PROCES+"'"
		aQueryRCFCond[04] := " AND "
		aQueryRCFCond[05] := "RCF_PER='"+M->RCH_PER+"'"
		aQueryRCFCond[06] := " AND "
		aQueryRCFCond[07] := "RCF_SEMANA='"+M->RCH_NUMPAG+"'"
		aQueryRCFCond[08] := " AND "
		aQueryRCFCond[09] := "RCF_ROTEIR='"+M->RCH_ROTEIR+"'"
		aQueryRCFCond[10] := " AND "
		aQueryRCFCond[11] := "D_E_L_E_T_=' ' "
	EndIf 
#ENDIF 

cKey	 := RCH->( RCH_FILIAL + RCH_PROCES + RCH_PER + RCH_NUMPAG + RCH_ROTEIR ) 
DbSelectArea( "RCF" ) 
DbSetOrder( RetOrder( "RCF", "RCF_FILIAL+RCF_PROCES+RCF_PER+RCF_SEMANA+RCF_ROTEIR+RCF_TNOTRA" ) ) 

aRCFCols := RCF->( GdMontaCols(@aRCFHeader,;  		// 01 -> Array com os Campos do Cabecalho da GetDados 
								@nRCFUsado,;		// 02 -> Numero de Campos em Uso 
								@aRCFVirtGd,;		// 03 -> [@]Array com os Campos Virtuais 
								@aRCFVisualGd,;		// 04 -> [@]Array com os Campos Visuais 
								"RCF",;				// 05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols 
								@aRCFNotFields,;	// 06 -> Opcional, Campos que nao Deverao constar no aHeader 
								@aRCFColsRec,;		// 07 -> [@]Array unidimensional contendo os Recnos 
								"RCH",;				// 08 -> Alias do Arquivo Pai 
								cKey,;				// 09 -> Chave para o Posicionamento no Alias Filho 
								NIL,;				// 10 -> Bloco para condicao de Loop While 
								NIL,;				// 11 -> Bloco para Skip no Loop While 
								NIL,;				// 12 -> Se Havera o Elemento de Delecao no aCols  
								NIL,;				// 13 -> Se cria variaveis Publicas 
								NIL,;				// 14 -> Se Sera considerado o Inicializador Padrao 
								NIL,;				// 15 -> Lado para o inicializador padrao 
								NIL,;				// 16 -> Opcional, Carregar Todos os Campos 
								NIL,;				// 17 -> Opcional, Nao Carregar os Campos Virtuais 
								aQueryRCFCond,;		// 18 -> Opcional, Utilizacao de Query para Selecao de Dados 
								.F.,;				// 19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP ) - utilizado com o parametro 10 
								.F.,;				// 20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP ) - utilizado com o parametro 11
								.T.,;				// 21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								NIL,;				// 22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								NIL,;				// 23 -> Verifica se Deve Checar se o campo eh usado
								NIL,;				// 24 -> Verifica se Deve Checar o nivel do usuario
								NIL,;				// 25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL,;				// 26 -> [@]Array que contera as chaves conforme recnos
								NIL,;				// 27 -> [@]Se devera efetuar o Lock dos Registros
								NIL,;				// 28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						        NIL,;				// 29 -> Numero maximo de Locks a ser efetuado
								.T.;				// 30 -> Utiliza Numeracao na GhostCol
							);
				   )								// funcao em PONXFUN.PRX 

nPosRCF_Tnotra := GdFieldPos( "RCF_TNOTRA"	, aRCFHeader )  

// Qdo for inclusao, o primeiro item devera conter o valor @@@ no Turno de Trabalho //
If ( lModPadrao .and. nOpc == 3) .or. ;
   (!lModPadrao .and. Empty( aRCFCols[1, nPosRCF_Tnotra] ) ) 
	aRCFCols[1, nPosRCF_Tnotra] := "@@@"	// codigo generico para todos os turnos.
EndIf

// filtrar os lancamentos de RCF por Turno de Trabalho e Semana //
cSortKey := 'X['+Str(nPosRCF_TnoTra)+'] < Y[' +Str(nPosRCF_TnoTra)+']'
bSortRCF := &("{|X,Y|" + cSortKey + "}")	
aSort( aRCFCols , NIL , NIL , bSortRCF )
aRCFSvCols	:= aClone( aRCFCols )					// copia para verificar se houve alteracao
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta a GetDados do RCG						   			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
// campos que nao serao visualizados na getdados //
aAdd( aRCGNotFields , "RCG_FILIAL"  )
aAdd( aRCGNotFields , "RCG_TNOTRA"  )
aAdd( aRCGNotFields , "RCG_PER"     )
aAdd( aRCGNotFields , "RCG_SEMANA"  )	
aAdd( aRCGNotFields , "RCG_PROCES"  )
aAdd( aRCGNotFields , "RCG_ROTEIR"  )
aAdd( aRCGNotFields , "RCG_MES"     )
aAdd( aRCGNotFields , "RCG_ANO"     )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta Query para a Selecao das Informacoes em GdMontaCols    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
#IFDEF TOP 
	If !lAs400 
		aQueryRCGCond	:= Array( 11 )
		aQueryRCGCond[01] := "RCG_FILIAL='"+cFilRCH+"'"
		aQueryRCGCond[02] := " AND "
		aQueryRCGCond[03] := "RCG_PROCES='"+M->RCH_PROCES+"'"
		aQueryRCGCond[04] := " AND "
		aQueryRCGCond[05] := "RCG_PER='"+M->RCH_PER+"'"
		aQueryRCGCond[06] := " AND "
		aQueryRCGCond[07] := "RCG_SEMANA='"+M->RCH_NUMPAG+"'"
		aQueryRCGCond[08] := " AND "
		aQueryRCGCond[09] := "RCG_ROTEIR='"+M->RCH_ROTEIR+"'"
		aQueryRCGCond[10] := " AND "
		aQueryRCGCond[11] := "D_E_L_E_T_=' ' "
	EndIf
#ENDIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Seleciona a Ordem para a Obtencao dos Dados                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RCG->( dbSetOrder( RetOrdem( "RCG" , "RCG_FILIAL+RCG_PROCES+RCG_PER+RCG_SEMANA+RCG_ROTEIR+RCG_TNOTRA" ) ) )
aRCGColsAll := GdMontaCols( ;
								@aRCGAllHeader,;	//01 -> Array com os Campos do Cabecalho da GetDados
				   	 			@nRCGUsa,;			//02 -> Numero de Campos em Uso
				 				@aRCGVirtGd,;		//03 -> [@]Array com os Campos Virtuais
				 				@aRCGVisualGd,;		//04 -> [@]Array com os Campos Visuais
				 				"RCG",;				//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
				 				NIL,;				//06 -> Opcional, Campos que nao Deverao constar no aHeader
				 				@aRCGColsRec,;		//07 -> [@]Array unidimensional contendo os Recnos
  								"RCG",;				//08 -> Alias do Arquivo Pai
  				 				cKey,;				//09 -> Chave para o Posicionamento no Alias Filho
  				 				NIL,;				//10 -> Bloco para condicao de Loop While
	  			 				NIL,;				//11 -> Bloco para Skip no Loop While
	  			 				.T.,;				//12 -> Se Havera o Elemento de Delecao no aCols
	  			 				NIL,;				//13 -> Se cria variaveis Publicas
	  			 				NIL,;				//14 -> Se Sera considerado o Inicializador Padrao
	  			 				NIL,;				//15 -> Lado para o inicializador padrao
	  			 				.T.,;				//16 -> Opcional, Carregar Todos os Campos
	  			 				NIL,;				//17 -> Opcional, Nao Carregar os Campos Virtuais
				 				aQueryRCGCond,;		//18 -> Opcional, Utilizacao de Query para Selecao de Dados
				 				.F.,;				//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
				 				.F.,;				//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
				 				.T.,;				//21 -> Carregar Coluna Fantasma
								NIL,;				//22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								NIL,;				//23 -> Verifica se Deve Checar se o campo eh usado
								NIL,;				//24 -> Verifica se Deve Checar o nivel do usuario
								NIL,;				//25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL,;				//26 -> [@]Array que contera as chaves conforme recnos
								NIL,;				//27 -> [@]Se devera efetuar o Lock dos Registros
								NIL,;				//28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						        NIL,;				//29 -> Numero maximo de Locks a ser efetuado
								.T.;				//30 -> Utiliza Numeracao na GhostCol
				 			)						//funcao em PONXFUN.PRX

//#Limpa "Inicializador Padrao" do GhostCol para nao renumerar mais
nPosGhostCol := GdFieldPos( "GHOSTCOL"	, aRCGAllHeader )  
aRCGAllHeader[nPosGhostCol, 12] := ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega a Descricao do Dia do Mes (Semana)				   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lModPadrao .and. nOpc <> 3 				//-- Se nao for inclusao 
	nPosDiaMes	:=	GdFieldPos( "RCG_DIAMES" ,aRCGAllHeader )
	nPosDesDia	:=	GdFieldPos( "RCG_DESDIA" ,aRCGAllHeader )
	If nPosDiaMes > 0 .and. nPosDesDia > 0
		For nX := 1 To Len( aRCGColsAll )
			dData	:= aRCGColsAll[nX,nPosDiaMes]
			aRCGColsAll[ nX , nPosDesDia] := GPEDiaSem(dData)
		Next nX 
	EndIf
Endif

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Montar o aHeader para Uso e Definir os Campos Editaveis 	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
For nCpo := 1 To nRCGUsa 
	IF (;
			( aScan( aRCGVirtGd		, aRCGAllHeader[ nCpo , 02 ] ) == 0 ) .and. ;
	   		( aScan( aRCGVisualGd	, aRCGAllHeader[ nCpo , 02 ] ) == 0 ) .and. ;
			( aScan( aRCGNotAlter	, aRCGAllHeader[ nCpo , 02 ] ) == 0 ) .and. ;
			( X3Uso(aRCGAllHeader[ nCpo, 7] ) )									; // Verifica se o campo e usado ou nao
	  	)
		aAdd( aRCGAltera , aRCGAllHeader[ nCpo , 02 ] )
	EndIF
	IF ( aScan( aRCGNotFields , aRCGAllHeader[ nCpo , 02 ] ) == 0 ) .and. ( If ( aRCGAllHeader[ nCpo , 02 ] $ "GHOSTCOL_COLBMP", .T., X3Uso(aRCGAllHeader[ nCpo, 7] ) ) )
       	aAdd( aRCGHeader , aClone( aRCGAllHeader[ nCpo ] ) )
	EndIF
	/*?
	If ( aRCGAllHeader[ nCpo , 02 ] == "GHOSTCOL" )
		aAdd( aRCGHeader , aClone( aRCGAllHeader[ nCpo ] ) )	
	EndIf
	*/
Next nCpo

aRCGSvCols	:= aClone( aRCGColsAll )					// copia para verificar se houve alteracao

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Microsiga           º Data ³  01/08/04   º±±
±±³          ³          º Autor ³Mauricio Takakura   º Data ³28/06/2004   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta o Calendario de Acordo com as datas informadas na    º±±
±±º          ³ tabela RCH                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MontaCalend(	aRCGNotFields	,;	//Campos nao visuais - RCG
								aRCFCcpoKey		,;  //Contem os chaves de RCF
								nRCGUsado		 ;	//Numero de campos usados - RCG
							)
Local aRegAtual		:= {}						//vetor do registro atual da RCF
Local aAuxRCG		:= {}						//vetor utilizado para o controle de registros deletados
Local cKeySeek		:= ''						//variavel com os campos chaves
Local cChave		:= ''						//variavel com os valores dos campos chaves
Local cSeq			:= ''						//valor do campo sequencial
Local cTnoTra		:= ''						//valor do campo Turno de Trabalho
Local lRet			:= .T.						//variavel de retorno
Local lNaoVazio		:= .T.						//verifica se o registro esta vazio
Local nX		 	:= 0						//variavel de controle for/while
Local nY		 	:= 0						//variavel de controle for/while
Local nNaCols		:= 0						//numero de aCols que esta sendo implementado
Local nNGetDadosRCG	:= 0						//numero de registros no GetDados RCG
Local nPosAt		:= oGetDados:nAt			//posicao do registro no vetor
Local nPosGhost		:= 0						//posicao do campo fantasma
Local nPosFilial	:= 0 						//posicao da filial no aHeader
Local nPosProces	:= 0						//posicao do processo
Local nPosPer 		:= 0						//posicao do Periodo
Local nPosSeq		:= 0						//posicao da sequencia
Local nPosSemana	:= 0						//posicao da semana
Local nPosRoteiro	:= 0						//posicao do roteiro
Local nPosTnoTra	:= 0						//posicao do turno de trabalho
Local nPosData		:= 0						//posicao do campo Dia/Mes RCG 
Local nGetPos		:= 0						//posicao do campo Ghost
Local cValGhost		:= ""						//valor de Ghost - utilizado para controlar retorno de registro deletado na memoria

Begin Sequence

	// Se existe a necessidade de recalcular os registros //
	aAdd(aRegAtuaL, oGetDados:aCols[oGetDados:nAt])
   	lNaoVazio := GdNoEmpty( aRCFCcpoKey, 1, aRCFHeader, aRegAtual, NIL, NIL, .F. )
   	If !lNaoVazio
   	  Break
   	Endif

	// obrigatorio - verifica se todos os campos obrigatorios foram preenchidos
	IF lModPadrao .and. !( lRet := Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) )
		Break
	EndIF

	dRCHDtIni := M->RCH_DTINI 	// atualizar a variavel para nao processar novamente
	dRCHDtFim := M->RCH_DTFIM	// atualizar a variavel para nao processar novamente 
	
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta aCols com os dados de acordo com a competencia e periodo Desejado           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aRCGCols	:= 	fNewAcols( 	"1"			 ,;			//Tipo da Geracao 
								aRCGNotFields,;			//Campos Visuais 
								@nRCGUsado,;			//Numero de campos usados - RCG
 								M->RCH_DTINI,;			//data inicial para preenchimento do RCG
 								M->RCH_DTFIM,;			//data final para preenchimento do RCG
		 						GdFieldGet( "RCF_HRSDIA" , nPosAt , .F. , aRCFHeader , oGetDados:aCols ); //horas dia
 					 		 )							// funcao local - " Montando Calendario"###"Aguarde"
	nNGetDadosRCG	:= Len(oGetDadosRCG:aCols)
	nNaCols			:= Len(aRCGCols)

	// excluir os registro que nao fazem mais parte do intervalo de datas // 						 				
 	For nX := 1 To nNGetDadosRCG
 		For nY := 1 To nNaCols
			If aScan(aRCGCols[nY], oGetDadosRCG:aCols[nX,1]) > 0	   
			   Exit
			Endif
		Next nY
		If nY > Len(aRCGCols)
			oGetDadosRCG:aCols[nX,Len(oGetDadosRCG:aHeader)+1] := .T.
		Endif
 	Next nX
 	
 	// atualizar os registros da GetDados RCG //
 	For nX := 1 To nNaCols 	
 		For nY := 1 To nNGetDadosRCG
			If aScan(oGetDadosRCG:aCols[nY], aRCGCols[nX,1]) > 0
			   Exit
			Endif
		Next nY
		If nY > nNGetDadosRCG
		  aAdd(oGetDadosRCG:aCols, aRCGCols[nx])

			/* os registros que ja existiam nao serao sobrepostos - 
				Caso queira sobrepor os valores padroes, habilitar esta opcao
				Criar variavel nZ //
			Else
			  	For nZ := 1 To Len(aRCGHeader)
					oGetDadosRCG:aCols[nY, nZ] := aRCGCols[nX, nZ]
			  	Next nZ
				*/
		Endif 
 	Next nX 	

	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Trocar a Chave dos registros excluidos e/ou retornar o Ghost para aCols           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	// posicao dos campos chaves na matriz principal //
	nPosFilial	:= GdFieldPos( "RCG_FILIAL"	, aRCGAllHeader )	
	nPosProces  := GdFieldPos( "RCG_PROCES"	, aRCGAllHeader )
	nPosPer 	:= GdFieldPos( "RCG_PER"	, aRCGAllHeader )
	nPosSeq		:= GdFieldPos( "RCG_SEQ"	, aRCGAllHeader )
	nPosSemana	:= GdFieldPos( "RCG_SEMANA"	, aRCGAllHeader )
	nPosRoteiro := GdFieldPos( "RCG_ROTEIR" , aRCGAllHeader )
	nPosTnoTra  := GdFieldPos( "RCG_TNOTRA" , aRCGAllHeader )
	nPosDiaMes  := GdFieldPos( "RCG_DIAMES" , aRCGAllHeader )
	nPosData	:= GdFieldPos( "RCG_DIAMES"	, aRCGHeader ) 		// posicao do Campo RCG_DiaMes para alteracao a chave
	
	cKeySeek 	:= 'X['+Alltrim(str(nPosFilial,2,0))+']+X['+Alltrim(str(nPosProces,2,0))+;
					']+X['+Alltrim(str(nPosPer,2,0))+']'
	If (nPosSeq) > 0
		cKeySeek += '+X['+Alltrim(str(nPosSeq,2,0))+']'
	EndIf
	cKeySeek += '+X['+Alltrim(str(nPosSemana,2,0)) + ']+X['+Alltrim(str(nPosRoteiro,2,0))+;
				']+X['+Alltrim(str(nPosTnoTra,2,0)) + ']+dtos(X['+Alltrim(str(nPosDiaMes,2,0))+'])=='
				
	IF ( nPosSeq > 0 )
		cSeq	:= GdFieldGet( "RCG_SEQ" , oGetDadosRCG:nAt , .F. , oGetDadosRCG:aHeader , oGetDadosRCG:aCols )
	EndIF
	cTnoTra := GdFieldGet( "RCF_TNOTRA" , oGetDados:nAt , .F. , oGetDados:aHeader , oGetDados:aCols )

	// o caracter * foi utilizado como diferenciador da chave para os registros deletados //
	If ( nPosSeq > 0 )
		cChave := ( cFilRCH + M->RCH_PROCES + M->RCH_PER + cSeq + M->RCH_NUMPAG + M->RCH_ROTEIR + '*' +cTnoTra )
	Else
		cChave := ( cFilRCH + M->RCH_PROCES + M->RCH_PER + M->RCH_NUMPAG + M->RCH_ROTEIR + '*' + cTnoTra )
	EndIF					
		
 	For nX := 1 To Len(oGetDadosRCG:aCols)		
		nGetPos := Val(GdFieldGet( "GHOSTCOL" , nX , NIL , aRCGHeader, oGetDadosRCG:aCols ))
 		If GdDeleted( nX, aRCGHeader, oGetDadosRCG:aCols ) .And. nGetPos > 0 .And. !Empty(GdFieldGet( "RCG_DIAMES" , nX , NIL , aRCGHeader, oGetDadosRCG:aCols ))
			bKeySearch	:= &("{|x|" + cKeySeek + '"' + StrTran(cChave, "*", "") + dtos(oGetDadosRCG:aCols[nX,nPosData]) + '"'+ "}")
			nKey := 0
	 		nPosAlt := aScan(aRCGColsAll, bKeySearch, ++nKey )
			aRCGColsAll[nPosAlt, Len(aRCGAllHeader)+1] := .T.
			aRCGColsAll[nPosAlt, nPosTnoTra] := '*'+aRCGColsAll[nPosAlt, nPosTnoTra]
		Else			
			bKeySearch	:= &("{|x|" + cKeySeek + '"' + cChave + dtos(oGetDadosRCG:aCols[nX,nPosData]) + '"'+ "}")
			nKey := 0
			cValGhost := ""
			If ((nPosAlt := aScan(aRCGColsAll, bKeySearch, ++nKey )) > 0)
				nPosGhost 	:= GdFieldPos( "GHOSTCOL"	, aRCGAllHeader )  	// posicao do campo Ghost			
				cValGhost := aRCGColsAll[nPosAlt, nPosGhost]
			EndIf
		    aAdd(aAuxRCG, aClone(oGetDadosRCG:aCols[nX]))
			nPosGhost 	:= GdFieldPos( "GHOSTCOL"	, aRCGHeader )  	// posicao do campo Ghost					    
		    If Val(cValGhost) > 0
		    	aAuxRCG[nX, nPosGhost] := cValGhost
				aRCGColsAll[nPosAlt, nPosTnoTra] := Substr(aRCGColsAll[nPosAlt, nPosTnoTra],2,Len(aRCGColsAll[nPosAlt, nPosTnoTra])-1)  // retirar o caracter * direnciador do registro deletado
		    EndIf
 		EndIf
 	Next nX 	
 	oGetDadosRCG:aCols := aClone(aAuxRCG)

	// atualizar o getdados //	
	Gpea400AllTrf(	"RCG" 			    ,;	//01 -> Alias do Arquivo
					oGetDados		    ,;	//02 -> Objeto GetDados para o RCF
					@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
					aRCGHeader			,;	//04 -> Aheader
					.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
					.T.			    	,;	//08 -> Se transfere do aCols para o aColsAll	
					.T.				     ;	//09 -> Se transfere do aColsAll para o aCols
			      )							//funcao local	      

	oGetDadosRCG:oBrowse:nAt
	oGetDadosRCG:oBrowse:Refresh(.T.)	   
End Sequence
	
Return( lRet )


/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡ao    ³CalcCalendar  ³Autor³Mauricio T. Takakura ³ Data ³22/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡ao ³Calculo para a geracao do calendario						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³CalcCalendar                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
//Static Function CalcCalendar(	oObject			,;	//Objeto que realizou a chamada 
Function CalcCalendar(	oObject			,;	//Objeto que realizou a chamada 
								aRCGNotFields	,;	//Campos nao visuais - RCG
								aRCFCcpoKey		,;	//Campos Chaves de RCF
	   							nRCGUsado		,;	//Numero de campos usados - RCG
								nOpc			 ;	//Opcao selecionado no menu
							)
Local aCposKey		:= { "RCG_DIAMES" }	// array com campos chaves para verificar se esta vazio a GetDados
Local lNaoVazio		:= .T.				// getdados nao esta vazio
Local lRCFNaoVazio	:= .T.				// getdados nao esta vazio
Local lRet			:= .T.				// controle de Retorno
Local lProcAll		:= .F.				// processa todos os registros
Local lFocusRCG		:= .F.				// foco pertence ao RCG
Local nAt			:= 0				// posicao do registro no banco

Begin Sequence

	// caso RCF nao tenha registros, abortar carga do Calendario //
	If Len(oGetDados:aCols) <= 1
		lRCFNaoVazio := GdNoEmpty( aRCFCcpoKey, 1, aRCFHeader, oGetDados:aCols, NIL, NIL, .F. )
		If !lRCFNaoVazio
		 	Break
		Endif
	ElseIf GdDeleted( ogetDados:nAt, aRCFHeader, oGetDados:aCols )
		Break
	Endif
	
	// chamada realizada pelo GetDados do RCG
	If fCompArray(aRCGHeader, oObject:aHeader)
		lFocusRCG := .T.

		/* 	Para gerar o calendario no cadastro individual do registro
			Se o RCG estiver vazio continua o processo */
	   	lNaoVazio := GdNoEmpty( aCposKey, 1, aRCGHeader, oGetDadosRCG:aCols, NIL, NIL, .F. )
    Endif

	// nao houve alteracao de periodo //	
	If (dRCHDtIni == M->RCH_DTINI .And. dRCHDtFim == M->RCH_DTFIM)	
		If lFocusRCG
		   If lNaoVazio	//quando o RCG estiver vazio, devera continuar a carga do calendario
		     lRet := .F.
		   Endif
		Else
		  lRet := .F.
		EndIf
		If !lRet
			Break
		EndIf
	Else 	// Houve alteracao do periodo
		If !lFocusRCG
			lProcAll := .T.	// processar todos os registros 
		Else
			If nOpc == 3 // (.And. Len(oGetDados:aCols) <= 1) 	// quando for inclusao e o primeiro registro a preencher, processar individual
		   		lNaoVazio := GdNoEmpty( aCposKey, 1, aRCGAllHeader, aRCGColsAll, NIL, NIL, .F. )		   		
			   	If lNaoVazio	// no recalculo nao preencher os RCGs em que nao foram preenchidos pelo usuario
			   	  	lProcAll := .T.
		   		Endif
		 	Else
		 		lProcAll := .T.
			EndIf
		EndIf
	EndIf
           
	If !Empty(M->RCH_DTINI) .and. !Empty(M->RCH_DTFIM)
		// validacao para recalculo de todos os registros //
		If lProcAll	   	
		 	MsAguarde({||CalendAll(	aRCGNotFields	,;	//Campos nao visuais - RCG		 	
								 	aRCFCcpoKey		,;	//Campos Chaves de RCF
								 	@nRCGUsado		 ;	//Numero de campos usados - RCG
						   		 )},;					//Funcao Local
						OemToAnsi(STR0024),;			//Montando Calendario
						OemToAnsi(STR0026),;			//Aguarde
					)
		Else
		 	MsAguarde({||MontaCalend(aRCGNotFields	,;	//Campos nao visuais - RCG
									 aRCFCcpoKey	,;  //Campos Chaves de RCF
									 @nRCGUsado		 ;	//Numero de campos usados - RCG
						   			)},;				//Funcao Local
							OemToAnsi(STR0024),;		//Montando Calendario
							OemToAnsi(STR0026),;		//Aguarde
					)
		EndIf
	EndIf
End Sequence
If !(lProcAll) .And. lFocusRCG
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Calcula os valores de Dias Trab/DSR/V.T./V.F                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	fCalCDias()
EndIf

Return(lRet)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡ao    ³CalendAll     ³Autor³Mauricio T. Takakura ³ Data ³28/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡ao ³Montar o Calendario Dia-a-Dia       						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³CalendAll                                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function CalendAll(	aRCGNotFields	,;	//Campos nao visuais - RCG		 	
							aRCFCcpoKey 	,;	//Campos Chaves de RCF
							nRCGUsado		 ;	//Numero de campos usados - RCG								 	
						 )						// Montar o Calendario Dia-a-Dia

Local dSvRCHIni	:= ctod('//')	// backup da variavel para processar os varios dias
Local dSvRCHFim	:= ctod('//')	// backup da variavel para processar os varios dias
Local nPosInicio:= 0			// gravar a posicao inicial do cursor na GetDados RCF
Local nW		:= 0			// variavel utilizada em while/for
Local nCountRCF := 0			// numero de registros na RCF
Local lNaoVazio	:= .T.			// getdados nao esta vazio
Local aCposKey	:= {}			// array com campos chaves para verificar se esta vazio a GetDados

// retornar o valor da variavel antiga //
dSvRCHIni	:= dRCHDtIni
dSvRCHFim	:= dRCHDtFim
nPosInicio	:= oGetDados:nAt

// posicionar no primeiro registro da RCF //
oGetDados:Goto( 1 )
oGetDados:Refresh()
nCountRCF := Len(oGetDados:aCols)		
For nW := 1 to nCountRCF
	oGetDados:Goto( nW )
	oGetDados:Refresh()		
   	
	dRCHDtIni := dSvRCHIni				// retornar o valor inicial da variavel para que processe em MontaCalend
	dRCHDtFim := dSvRCHFim

	// transferir as informacoes do vetor principal para o aCols //
	Gpea400AllTrf(	"RCG" 			    ,;	//01 -> Alias do Arquivo
					oGetDados		    ,;	//02 -> Objeto GetDados para o RCF													
					@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
					aRCGHeader			,;	//04 -> Cabecalho
					.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
					.F.			    	,;	//08 -> Se transfere do aCols para o aColsAll
					.T.				     ;	//09 -> Se transfere do aColsAll para o aCols
				 )

	lNaoVazio := .T.
	If Len(oGetDadosRCG:aCols) <= 1
		aCposKey := { "RCG_DIAMES" }
		lNaoVazio := GdNoEmpty( aCposKey, 1, aRCGHeader, oGetDadosRCG:aCols, NIL, NIL, .F. )
	Endif

	// verificar se existe registro em RCG para atualizar //
	If lNaoVazio 
		MontaCalend(	aRCGNotFields	,;	//Campos nao visuais - RCG
						aRCFCcpoKey		,;	//Campo Chave de RCF
						@nRCGUsado		 ;	//Numero de campos usados - RCG
				   	)						//Clone de aRCFCols - RCF ) }
	Endif		
Next nW 

dRCHDtIni := M->RCH_DTINI
dRCHDtFim := M->RCH_DTFIM

// Retornar ao registro em que estava posicionado //		
oGetDados:Goto( nPosInicio )
oGetDados:Refresh()
                     
// reposicionar o RCG para o registro de RCF //
Gpea400AllTrf(	"RCG" 			    ,;	//01 -> Alias do Arquivo
				oGetDados		    ,;	//02 -> Objeto GetDados para o RCF													
				@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
				aRCGHeader			,;	//04 -> Cabecalho
				.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
				.F.			    	,;	//08 -> Se transfere do aCols para o aColsAll
				.T.				     ;	//09 -> Se transfere do aColsAll para o aCols
			 )
oGetDadosRCG:Refresh()

Return( NIL )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡ao    ³ValidEnch     ³Autor³Mauricio T. Takakura ³ Data ³27/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡ao ³Validacao da Enchoice               						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³ValidEnch                                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function ValidEnch(oObject, nOpc) 	// validacao da enchoice
Local cVar	:= ''					// nome das variaveis 
Local nP 	:= 0					// variavel utilizada em while/for

If !lValEnchoice
	If !( lValEnchoice := Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) ) // obrigatorio - verifica se todos os campos obrigatorios foram preenchidos
		oEnchoice:aEntryCtrls[ 1 ]:SetFocus()
	EndIf

		lValEnchoice := EnchoTudOk(	oEnchoice,;							//Objeto a validar
									NIL,;								//Array com campos a validar
									{"RCH_CRITER", "RCH_SEQUE"},;		//Array com campos que nao serao validados
									.F. )								//Se ira ocultar a Enchoice durante a validacao
	
	// atualizar as variaveis do vetor para comparacao //
	For nP := 1 To Len(aEnchoice)
	    cVar := "M->"+aEnchoice[ nP , 02 ]
		aRCHDados[1,nP] := &cVar			
	Next nLoop
	If lValEnchoice
		oObject:oBrowse:SetFocus()
	EndIf
Else
	// comparar o vetor para checar se foi alterado algum valor para executar a validacao do EnchoTudOK //
	For nP := 1 To Len(aEnchoice)
	    cVar := "M->"+aEnchoice[ nP , 02 ]
		If aRCHDados[1,nP] != &cVar
			lValEnchoice := .F.
		Endif
	Next nLoop
	
	If !lValEnchoice
		ValidEnch(oObject)
	Endif

	If nOpc == 3
		RCH->(dbSeek( cFilRCH + M->RCH_PROCES + M->RCH_PER + M->RCH_NUMPAG + M->RCH_ROTEIR ))	
		If !(lValEnchoice := RCH->(eof()))
	  		Help("",1,"EXISTCHAV")		// Chave ja Existente 
			oEnchoice:aEntryCtrls[ 1 ]:SetFocus()  		
		EndIf
	EndIf
Endif
Return lValEnchoice

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400RCFLOk ³ Autor ³Mauricio Takakura    ³ Data ³29/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Critica linha digitada                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gp400RCFLOk( oBrowse )
Local aCposKey	:= {}		//Vetor com as chaves de busca
Local lLinOk	:= .T.		//Variavel para controle de Retorno

Begin Sequence

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Se nao Estiver Deletado              						   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	IF !( GdDeleted() )

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica Itens Duplicados na GetDados						   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		aCposKey := {}
		
		aAdd( aCposKey , "RCF_TNOTRA" )
		IF ( GdFieldPos( "RCF_SEQ" ) > 0 )
			aAdd( aCposKey , "RCF_SEQ" )
		EndIF
		IF !( lLinOk := GdCheckKey( aCposKey , 4 ) )
			Break
		EndIF

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica Se o Campos Estao Devidamente Preenchidos		   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		IF !( lLinOk := GdNoEmpty( aCposKey ) )
	    	Break
		EndIF 
		
	EndIF	
End Sequence

Return( lLinOk )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400RCFTOk ³ Autor ³Mauricio Takakura    ³ Data ³09/08/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Critica Todas as Linhas digitadas                           ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gp400RCFTOk( oBrowse )
Local lTudoOk	:= .T.		//variavel para controle de Retorno
Local nX 		:= 0		//variavel while/for

For nX := 1 To Len(oGetDados:aCols)
	If !Empty(GdFieldGet( "RCF_TNOTRA" , nX , NIL , aRCFHeader, oGetDados:aCols ))
		n := nX
	 	If !(lTudoOk := Gp400RCFLOk( oBrowse ))
	 	    Exit
	 	EndIf
    EndIf
Next nX
If !lTudoOK
	oGetDados:Goto( n )	
	Eval( oGetDados:bChange )
EndIf

Return(lTudoOk)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400DelOK  ³ Autor ³Mauricio Takakura    ³ Data ³30/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Controle dos Registros Deletados                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
//Static Function Gp400DelOk()
Function Gp400DelOk(cTipo) 

Local lDelOk 		:= .T.		//Controle de Retorno
Local nPosDel		:= 0		//Posicao do campo deletado
Local nX			:= 0		//Utilizado em While/For

DEFAULT lFirstDelOk := .T. 

Begin Sequence 
	If !(lFirstDelOk) 
		lFirstDelOk := .T. 
		Break 
	EndIf 

	// Deletar ou recuperar os registros de RCG //
	nPosDel := Len(oGetDadosRCG:aCols[1])
	For nX := 1 To Len(oGetDadosRCG:aCols)
		oGetDadosRCG:aCols[nX, nPosDel] := !(oGetDadosRCG:aCols[nX, nPosDel])
	Next
	Gpea400AllTrf(	"RCG"   			,;	//01 -> Alias do Arquivo
					oGetDados			,;	//02 -> Objeto GetDados para o RCF
					@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
					aRCGHeader			,;	//04 -> Aheader
					.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
					.T.		    		,;	//08 -> Se transfere do aCols para o aColsAll	
					.T.			     	;	//09 -> Se transfere do aColsAll para o aCols
				  )							//funcao local
	oGetDadosRCF:Refresh()
	lFirstDelOk := .F.
End Sequence

Return( lDelOK) 

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Microsiga           º Data ³  11/21/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Controle dos Registros Deletados RCH                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA400                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function Gp400RCHDelOk() 

Local cKey 			:= ""
Local lDelOk 		:= .T.		//Controle de Retorno
Local nPosPer		:= GdFieldPos("RCH_PER"    ,oGetRCH:aHeader) 
Local nPosNPag		:= GdFieldPos("RCH_NUMPAG" ,oGetRCH:aHeader) 
//Local nPosPdPeri	:= GdFieldPos("RCH_PDPERI" ,oGetRCH:aHeader) 
Local nPosDtFech 	:= GdFieldPos("RCH_DTFECH" ,oGetRCH:aHeader)
Local nPosRec		:= GdfieldPos("RCH_REC_WT" ,oGetRCH:aHeader)
Local lDelRCH:=.T.

IF(oGetRCH:aCols[ oGetRch:oBrowse:nAt, Len(aHeaderRCHSF)+1]==.T. )  
	lDelRCH:=.F.     //atualiza o sColsRCHSF com deletado
EndIf	

Begin Sequence 
	If !Empty( oGetRCH:aCols[oGetRCH:nAt,nPosDtFech])
		MsgAlert( OemToAnsi( STR0037 ) , OemToAnsi( STR0021 ) ) 				//"Periodo ja possui data de fechamento. Nao sera possivel efetuar a delecao/alteracao" 
		lDelOK:= .F. 
	Else 
	                                       
		/* 
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica se é possivel deletar o periodo                      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
		cKey := cProcesso  +  oGetRCH:aCols[oGetRCH:nAt, nPosPer] + oGetRCH:aCols[oGetRCH:nAt, nPosNPag] +cRoteiro 
		                                                         
		// verificar se a tabela nao possui registros relacionados //
		lDelOK  := ChkDelRegs(	'RCH'				,;	// 1-Alias do Arquivo Principal
								oGetRCH:Acols[oGetRCH:nAt,nPosRec],;	// 2-Registro do Arquivo Principal
								3					,;	// 3-Opcao para a AxDeleta
								xFilial( "RCH" )	,;	// 4-Filial do Arquivo principal para Delecao
								cKey				,;	// 5-Chave do Arquivo Principal para Delecao
								NIL 				,;	// 6-Array contendo informacoes dos arquivos a serem pesquisados
								NIL					,;	// 7-Mensagem para MsgYesNo
								NIL					,;	// 8-Titulo do Log de Delecao
								NIL					,;	// 9-Mensagem para o corpo do Log
								.F.				 	,;	// 10-Se executa AxDeleta
								.F.     			,;	// 11-Se deve Mostrar o Log
								NIL					,;	// 12-Array com o Log de Exclusao
								NIL				 	,;	// 13-Array com o Titulo do Log
								NIL					,;	// 14-Bloco para Posicionamento no Arquivo
								NIL					,;	// 15-Bloco para a Condicao While
								NIL					,;	// 16-Bloco para Skip/Loop no While
								.T.					,;	// 17-Verifica os Relacionamentos no SX9
								{"RCI"}	   			,;	// 18-Alias que nao deverao ser Verificados no SX9
								NIL				 	 ;	// 19-Se faz uma checagem soft
							 )
							 
		IF !lDelOK
			MsgAlert( OemToAnsi( STR0039 ) , OemToAnsi( STR0021 ) ) 				//""O periodo nao pode ser excluido. Verifique as tabelas relacionadas. "
			lDelOk 	:= .F. 
		Endif
	Endif 
End Sequence  

 AtualDelColsRCHSF(lDelRCH) 	

Return( lDelOK)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400Alter  ³ Autor ³Mauricio Takakura    ³ Data ³30/07/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Se eh permitido alterar os campos Turno e Semana            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gp400Alter()
Local lRet		:= .T. 
Local nRCFAt	:= 0 
Local nNroReg 	:= 0 

If lModPadrao 

	nRCFAt 	:= oGetDados:nAt 
	If Len(aRCFColsRec) > 1 
		nNroReg := Len(aRCFColsRec) 
	Else 
		If Len(aRCFColsRec) == 0 .and. GdFieldGet( "RCF_TNOTRA" , 1 , NIL , aRCFHeader, aRCFCols ) == "@@@" 
			nNroReg := 0 
		ElseIf !Empty(GdFieldGet( "RCF_TNOTRA" , 1 , NIL , aRCFHeader, aRCFCols )) 
			nNroReg := 1 
		EndIf 
	EndIf
	
	If nRCFAt <= nNroReg 
		lRet := .F. 
	EndIf 
Endif 
	
Return(lRet) 

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400Valid  ³ Autor ³Mauricio Takakura    ³ Data ³04/08/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Caso altere os campos chaves, excluir os registros de RCG   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GP400Valid(cCampo, cValor)
Local cValorAnt := ''	//segundo campo da chave
Local lRet		:= .T.	//variavel de retorno
Local nPosAt	:= 0	//posicao do registro no Acols
Local nY		:= 0	//variavel utilizada para while/for
Local nPosCampo := 0	//posicao do campo na Matriz Principal

Begin Sequence 
	nPosAt  := oGetDados:nAt
	If cCampo == 'RCF_TNOTRA'
		cValorAnt 	:= GdFieldGet( "RCF_TNOTRA")
	EndIf
	
	// verificar se nao esta sendo duplicado a chave //
	lRet := ChecChav(cCampo, cValor)  // nao foi utilizado a funcao GDCheckKey (MatxFunc) porque o campos ja deve estar preenchido
  	If !lRet  	
		Break
	EndIf	

	// validacao para troca do codigo alterado na matriz principal //	
	If Empty(cValorAnt) // cadastrando um novo registro //
		Break
	EndIf

	If cValor != cValorAnt
	
		// Trocar o Codigo do vetor RCG pelo alterado //
		If !Empty(GdFieldGet( "RCG_DIAMES" , 1 , NIL , oGetDadosRCG:aHeader, oGetDadosRCG:aCols ))
			If cCampo == 'RCF_TNOTRA'
				nPosCampo := GdFieldPos( "RCG_TNOTRA", aRCGAllHeader )
			EndIf

			If nPosCampo > 0
				For nY := 1 To Len(aRCGColsAll)
					If aRCGColsAll[nY, nPosCampo] == cValorAnt
						aRCGColsAll[nY,nPosCampo] := cValor
					EndIf
				Next nY
			EndIf
		EndIf
	EndIf
End Sequence

Return(lRet)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gp400Valid  ³ Autor ³Mauricio Takakura    ³ Data ³04/08/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Caso altere os campos chaves, excluir os registros de RCG   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function ChecChav(cCampo, cValor)
Local aRCFAux	:= {} 	//vetor auxiliar
Local cMsgLinha := ''	//linhas com chaves duplicadas
Local cMensagem	:= ''	//Mensagem Completa
Local cCrLf    	:= Chr(13) + Chr(10) //enter para mensagem 
Local lRet		:= .T.	//variavel de retorno
Local nPosTnoTra:= 0	//posicao do campo Turno de Trabalho na Matriz Principal
Local nY		:= 0	//variavel utilizada para while/for

aRCFAux := aClone(oGetDados:aCols)
nPosTnoTra := GdFieldPos( "RCF_TNOTRA", aRCFHeader )

For nY := 1 To Len(aRCFAux)
	If (cCampo == 'RCF_TNOTRA') .And. (aRCFAux[nY, nPosTnoTra] == cValor)
  		cMsgLinha += IIf(Len(cMsgLinha)>0,','+Str(nY,2),Str(nY))
  		lRet := .F.
   	Endif
Next nY
If !lRet
	cMensagem := STR0028		// "A linha atual possui uma chave duplicada no browse."
	cMensagem += cCrLf + (STR0029 + aRCFHeader[nPosTnoTra,1])	// "Campo(s): " 
	cMensagem += cCrLf + (STR0030 + cMsgLinha)	 				// "Linha(s): "
	Aviso( STR0021, OemToAnsi( cMensagem ) , { "&"+STR0027 }, 2 ) // "Atencao!" , "Ok"
EndIf

Return(lRet)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³ValidSet15  ³ Autor ³Mauricio Takakura    ³ Data ³12/08/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validacao do Botao OK - bSet15                              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea400                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
//Static Function ValidSet15(	nOpc			,;	// opcao do menu 
Function ValidSet15(	nOpc			,;	// opcao do menu 
						aRCGNotFields	,;  // campos nao editaveis em RCG
						aRCFCcpoKey		,;  // campos chaves de RCF
						nRCGUsado		 ;  // quantidade de campos utilizados em RCG
							)
Local bAllDelRCF:=	{ || NIL }  // verifica se todos os registros sao deletados em RCF
Local lRet 		:= .F.			// variavel de controle de retorno
Local lDel		:= .T.
Local lNoEmpty	:= .T.
Local lValidGet := .T.	   		// retorno da validacao da getdados
Local nDeleted	:= 0			// posicao do campo deletado

Begin Sequence 

	nDeleted := Len(aRCFHeader)+1	
	bAllDelRCF := { |x, y|  If(lDel, lDel := x[nDeleted], lDel) }
	aEval(oGetDados:aCols, bAllDelRCF)
	lNoEmpty := GdNoEmpty( aRCFCcpoKey, 1, aRCFHeader, oGetDados:aCols, NIL, NIL, .F. )
	If lDel .or. !lNoEmpty
		MsgInfo( OemToAnsi(STR0031)  ) // "E necessario a inclusao de pelo menos 1 Turno de Trabalho"
	   Break
	EndIf
	
	// validacao da enchoice e da GetDados Principal - RCF //
	If lNoEmpty
		lValidGet := oGetDados:TudoOk()
	EndIf

	lRet := If(lModpadrao , (ValidEnch(oGetDados, nOpc) .AND. lValidGet), lValidGet) 

	If  lRet 

		// garantir a transferencia do ultimo RCG alterado //
		Gpea400AllTrf(	"RCG" 			    ,;	//01 -> Alias do Arquivo
						oGetDados		    ,;	//02 -> Objeto GetDados para o RCF													
						@oGetDadosRCG:aCols	,;	//03 -> aCols utilizado na GetDados
						aRCGHeader			,;	//04 -> Cabecalho
						.F.			    	,;	//07 -> Se carrega elemento de Deletado na remontagem do aCols
						.T.			    	,;	//08 -> Se transfere do aCols para o aColsAll
						.F.				     ;	//09 -> Se transfere do aColsAll para o aCols
					 )
	
		// Verifica se houve alteracao das Datas para recalcular o Calendarios dos Turnos com lancamentos em RCG//	
	   If (M->RCH_DTINI <> dRCHDtIni .OR. M->RCH_DTFIM <> dRCHDtFim)
		   lRet := CalcCalendar(oGetDados, aRCGNotFields, aRCFCcpoKey, @nRCGUsado, nOpc)
	   EndIf  

	EndIf
End Sequence

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gp400TrocaPer ºAutor  ³Microsiga           º Data ³  10/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                                º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function Gp400TrocaPer(bChange,nOption)

Local lRet := .T.

If (nOption == 2)
	Eval(bChange)
Else
	If fLockRCH( xFilial("RCH"), cProcesso, , cRoteiro, )
		fLockRCH( xFilial("RCH"), cProcesso, , cRoteiroAnt, ,.T.)
		Eval(bChange)
	Else
		cRoteiro := cRoteiroAnt
	EndIf
EndIf

Return (lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp400LinOk³ Autor ³ Natie                 ³ Data ³ 11/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp400LinOk(oBrowse)
Local aCposKey		:= {}												//Vetor com as chaves de busca
Local aCols_Aux		:= oGetRCH:aCols
Local cMsg			:= "" 
Local lLinOk		:= .T.												//Variavel para controle de Retorno
Local nHeaders		:= Len(oGetRCH:aHeader)+1 
Local nPosPer		:= GdFieldPos("RCH_PER"    , oGetRCH:aHeader)		// RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG 
Local nPosNPag		:= GdFieldPos("RCH_NUMPAG" , oGetRCH:aHeader)     
Local nPosCrit		:= GdFieldPos("RCH_CRITER" , oGetRCH:aHeader)
Local nPosSeque		:= GdFieldPos("RCH_SEQUE"  , oGetRCH:aHeader)
//Local nPosDtIni		:= GdFieldPos("RCH_DTINI"  , oGetRCH:aHeader) 
//Local nPosDtFim		:= GdFieldPos("RCH_DTFIM"  , oGetRCH:aHeader) 

Begin Sequence 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica Itens deletados                        			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !aCols_Aux[ oGetRCH:nAT,nHeaders ] 

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica Se o Campos Estao Devidamente Preenchidos		   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aadd(aCposKey, "RCH_PER")
	aadd(aCposKey, "RCH_DTINI")
	aadd(aCposKey, "RCH_DTFIM")
	aadd(aCposKey, "RCH_DTPAGO")
	aadd(aCposKey, "RCH_DTCORT") 
	aadd(aCposKey, "RCH_MES")
	aadd(aCposKey, "RCH_ANO") 
	
	IF !( lLinOk := GdNoEmpty( aCposKey, oGetRCH:nAT, oGetRCH:aHeader, oGetRCH:aCols,  ) )	
		Break 
	EndIf 
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica Itens Duplicados na GetDados						   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aCposKey := {} 
	aadd(aCposKey, "RCH_PROCES")
	aadd(aCposKey, "RCH_ROTEIR")
	aadd(aCposKey, "RCH_PER")
	aadd(aCposKey, "RCH_NUMPAG") 
	IF !( lLinOk := GdCheckKey( aCposKey , 4 ) )
		Break
	EndIF
	    
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica Se a chave processo+roteiro+periodo+Numpag esta dupl³
	³ icada em com outro modulo                                    ³	
	³ Esta verificacao e necessaria pois na chave unica nao eh pos ³	
	³ sivel colocar o RCH_MODULO (x3_tela=2)por conta do modelo "1"³
	³ O roteiro de calculo eh diferente p/cada modulo, porem nao te³	
	³ mos o cpo roteiro na Tab.de Roteiros o q impossibilita filtra³	
	³ lo no cad. de periodos e possibilita o cadastramento de chave³
	³ duplicada processo+roteiro+periodo + Numpag                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/     
	    
	IF !( lLinOk := fChkDuplKey( oGetRCH:aCols[oBrowse:nAT,nPosPer] , oGetRCH:aCols[oBrowse:nAT,nPosNPag], @cMsg ) )
		MsgAlert(cMsg + CRLF+ CRLF +  ; 							//-- " Esse período já esta sendo utilizado pelo Módulo xxx. 
		         OemToansi(STR0074), OemToAnsi( STR0021 ) ) 		//-- Consulte Administrador do sistema. 		
		Break
	EndIF 
	
	//Verifica se existe sequencia informada e critério em branco
	If !Empty( oGetRCH:aCols[oBrowse:nAT,nPosSeque] ) .And. Empty( oGetRCH:aCols[oBrowse:nAT,nPosCrit] )                 
		MsgAlert(OemToansi(STR0103),  OemToAnsi( STR0021 ) ) 		//-- Consulte Administrador do sistema. 				
		lLinOk := .F.
		Break
	Endif

	If lLinOk	
		M->RCH_SEQUE  := ""
		M->RCH_CRITER := ""     
		lF3Criter	  := .F.		
	Endif
Endif

End Sequence 
Return( lLinOk )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fChkDuplKey  ºAutor  ³Microsiga           º Data ³  06/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe chave duplicada em outro modulo             º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function  fChkDuplKey(cCodper, cCodNumPag, cMsg ) 
Local aAreaRCH		:= RCH->(GetArea()) 
Local lRetOk		:= .T. 
Local cAliasRCH		:= "RCH" 
Local cQuery		:= ""
Local cModuloAux	:= ""
Local nCnt	   		:= 0 
Local lFwSPF    	:= FindFunction("FwOnSpFilter")
Local nX			:=  0

Local nPosRecno	:= GdfieldPos("RCH_REC_WT",oGetRCH:aHeader)
                                                                                                      
Local nPosPeriodo	:=	GdfieldPos("RCH_PER"		,	aHeaderRCHSF)
Local nPosPagamento	:=	GdfieldPos("RCH_NUMPAG"	,	aHeaderRCHSF)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe chave duplicada em outro modulo                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP 
	cAliasRCH	:= "QRCH" 
	cQuery := " SELECT RCH.RCH_MODULO, COUNT(*) TOTAL " 
	cQuery += " FROM "+	RetSqlName("RCH")  + " RCH "
	cQuery += " WHERE RCH.RCH_FILIAL = '" + xFilial("RCH")+ "' AND " 
	cQuery += "       RCH.RCH_PROCES = '" + cProcesso     + "' AND " 
	cQuery += "       RCH.RCH_ROTEIR = '" + cRoteiro      + "' AND " 
	cQuery += "       RCH.RCH_PER    = '" + cCodPer       + "' AND " 	
	cQuery += "       RCH.RCH_NUMPAG = '" + cCodNumpag    + "' AND " 	
	cQuery += "       RCH.RCH_MODULO <>'" + cModulo       + "' AND " 
	If TcSrvType() != "AS/400" 
		cQuery += " D_E_L_E_T_ <> '*' "
	Else
		cQuery += " @DELETED@ <> '*' " 
	EndIf
	cQuery += " GROUP BY RCH.RCH_MODULO " 
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasRCH, .F., .T.)
	dbSelectArea(cAliasRCH) 
	nCnt		:= (cAliasRCH)->TOTAL 
	cModuloAux	:= (cAliasRCH)->(RCH_MODULO)
	(cAliasRCH)->(	dbCloseArea())
#ELSE
	cKey	:= ( xFilial(cAliasRCH) + cProcesso + cRoteiro + cCodPer + cCodNumPag )
	(cAliasRCH)->(DbSeek(cKey)) 
	If !eof() .and. (cAliasRCH)->RCH_MODULO <> cModulo 
		cModuloAux	:= (cAliasRCH)->RCH_MODULO 
		nCnt++
	Endif 
#ENDIF  
        
If nCnt > 0 
	cMsg	:= oemToansi(STR0073) + cModuloAux 
	lRetOk	:= .F. 
Endif            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ esta parte do fonte alterado porque o aColsRCH estava com superfiltro,   ³ 
//³no momento que o usuario alterava qualquer parte do registro o sistema    ³ 
//³não deixava gravar porque entendia que registro estava duplicado,         ³
//³pois por definição o SuperFiltro filtra filial para todos os usuarios     ³
//³execeto o Administrador, foi criado uma função que monta um aColsRCHSF    ³
//³sem superfiltro, para que o usuario consegui-se alterar o registro        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
If lFwSPF //verifica se existe a funcao do superfiltro.
		If (lRetOk .AND. FwOnSpFilter("RCH")  )       //Verifica se tem Superfiltro para RCH
	  			If Empty(oGetRCH:aCols[ oGetRch:oBrowse:nAt, nPosRecno ]) .And. oGetRCH:aCols[ oGetRch:oBrowse:nAt, Len(aHeaderRCHSF)+1]==.F.
   						For nx:=1 to Len(aColsRCHSF)
	   		 		 				If  (Alltrim(cCodPer) + Alltrim(cCodNumPag) ==  Alltrim(aColsRCHSF[nx,nPosPeriodo])+ Alltrim(aColsRCHSF[nx,nPosPagamento])) 	 
		 								If   aColsRCHSF[nX,Len(aHeaderRCHSF)+1]== .F.
		 										lRetOk := .F. 
												cMsg	:= oemToansi(STR0092)//Registro já gravado 
		   								EndIf	
		 	 	   				EndIf
		 	 			Next nx
		 		EndIf
		EndIf
Endif
RestArea(aAreaRCH) 
Return(lRetOk) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp400TudOk³ Autor ³ Natie                 ³ Data ³ 11/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp400TudoOk(oBrowse)
Local lTudoOk	:= .T.		//variavel para controle de Retorno
Local nX 		:= 0		//variavel while/for
Local lOnePerSelect := .F. //Indica se pelo menos um periodo foi selecionado
Local nPosPerSelect := gdFieldPos("RCH_PERSEL", oGetRch:aHeader)
Local nSavePosition	:= oGetRCH:nAt


For nX := 1 To Len(oGetRCH:aCols)
	If !Empty(GdFieldGet( "RCH_PER" , nX , NIL , oGetRCH:aHeader, oGetRCH:aCols ))
		oGetRCH:nAt := nX
	 	If !(lTudoOk := gp400LinOk(oBrowse))
			Exit
	 	EndIf
	 	
	 	If (oGetRCH:aCols[ nX, nPosPerSelect] == "1")   
	 		lOnePerSelect := .T.
	 	EndIf
    EndIf
Next nX      

If !lTudoOK
	oGetRCH:Goto( oGetRCH:nAt )	
	Eval( oGetRCH:bChange )
EndIf

If !(lOnePerSelect) .And. oGetRCH:aCols[ oGetRch:oBrowse:nAt, Len(aHeaderRCHSF)+1]==.F.
	msgInfo( OemToAnsi(STR0086) )
	oGetRch:nAt := nSavePosition
	oGetRch:Refresh()
	lTudoOk := .F.
EndIf             

Return(lTudoOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp400Monta³ Autor ³ Natie                 ³ Data ³ 11/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aCols do RCH                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function Gp400MontaCols(nOpc,cAlias,cProcesso, cRoteiro, cPdPeriodo, aRCHAltera , aHeaderRCH, aColsRCH   ,nOpc ,aColsRCHRec   , aRCHNotFields , nUsado, nPosRec, nReg, lGrava )  

Local cFilAtu			:= If(nOpc = 4 ,xFilial("RCH") , xFilial("RCJ") )  //- se exclusao, utiliza RCH 
Local nRCHUsado			:= 0 		//Numero de Campos em Uso
Local nX				:= 0
Local nY 				:= 0 
Local nPos				:= 0 
Local nTam				:= 0 
Local nPosPer			:= 0
Local nPosProc			:= 0
Local nPosRoteiro		:= 0
Local nPosDtIni			:= 0
Local nPosPdPeri 		:= 0
Local nPosPerSel		:= 0
Local nPosSem			:= 0

Local lRetOK 			:= .T.   

Local cCampo    		:= ""
Local cQuery 			:= 0 
Local xConteudo 	

Local cKeySeek_	 		:= "" 
Local aCols				:= {} 		//
Local aRCHVirtGd		:= {} 		//03 -> [@]Array com os Campos Virtuais
Local aRCHVisualGd		:= {} 		//04 -> [@]Array com os Campos Visuais
Local bKey				:= {||Nil} 

Default lGrava 			:= .F. 

#IFDEF TOP 

	If TcSrvType() != "AS/400" 
		cQuery := "  RCH_PROCES = '" + cProcesso + "'"  
		cQuery += " AND " 
		cQuery += "  RCH_ROTEIR = '" + cRoteiro  + "'" 
		cQuery += " AND " 
		cQuery += "  RCH_FILIAL = '" + cFilAtu   + "'" 
		cQuery += " AND "                              
		cQuery += "  RCH_MODULO = '" + cModulo   + "'" 
		cQuery += " AND " 
		If nOpc = 4	 											//-- Exclusao
			cQuery += "  RCH_PDPERI = '" + cPdperiodo + "'" 
			cQuery += " AND "   
			cQuery += "  RCH_DTINI >= '" + DtoS(dParDtIni) + "'"
			cQuery += " AND "   			
		Endif 
		cQuery += " D_E_L_E_T_ <> '*' "
	Else
		cQuery := NIL
	EndIf 
#ENDIF 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Pergunta se deve efetuar a gravacao                   	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If lGrava .and. !Empty(oGetRCH:aCols) .and. !fCompArray(oGetRCH:aCols , aSvColsRCH) 
	If (MsgYesNo( OemToAnsi( STR0041 ) ) )	  	//--"Deseja salvar as alteracoes?"
		MsAguarde( { || GPA400Grava( 	cAlias,;//1-Alias pai - RCH
					nOpc,;				//2-Opcao da operacao 
					nReg,;				//3-Registro pai - RCH
					,;					//4-Cols da Enchoice - RCH
					,;					//5-Clone de aEnchoice - RCH
					,;					//6-Campos virtuais da enchoice - RCG 
					,;					//7-Clone de aRCFCols - RCF
					nUsado,;			//8-Qtde de Campos usados - RCH
					aSvColsRCH,;		//9-Clone de ARCGCols - RCH
					aColsRCHRec,;		//10-Vetor com Recnos de RCH
					nPosRec	    ;
				) }, OemToAnsi(STR0024))
	Endif 
Endif 

DbSelectArea( "RCH" )
DbSetOrder( RetOrder( "RCH", "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG") ) 

cKeySeek_ 	 	:= ( cFilAtu + cProcesso + cRoteiro )
bKey			:= { |cKey| RCH->(RCH_FILIAL+ RCH_PROCES + RCH_ROTEIR)   == cKeySeek_  } 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta aCols RCH                                          	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdd( aRCHNotFields, "RCH_FILIAL" )

If !(nOpc = 4 ) 
	aAdd( aRCHNotFields, "RCH_PROCES" )
	aAdd( aRCHNotFields, "RCH_ROTEIR" )
Endif 

aColsRCH := RCH->( GdMontaCols(	@aHeaderRCH		,;  //01 -> Array com os Campos do Cabecalho da GetDados
								@nRCHUsado		,;	//02 -> Numero de Campos em Uso
							 	@aRCHVirtGd		,;	//03 -> [@]Array com os Campos Virtuais
							  	@aRCHVisualGd	,;	//04 -> [@]Array com os Campos Visuais
	                          	"RCH"			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
							  	aRCHNotFields	,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
							  	@aColsRCHRec	,;	//07 -> [@]Array unidimensional contendo os Recnos
							  	"RCJ"			,;	//08 -> Alias do Arquivo Pai
							  	cKeySeek_		,;	//09 -> Chave para o Posicionamento no Alias Filho
							    bKey			,;	//10 -> Bloco para condicao de Loop While
							    NIL				,;	//11 -> Bloco para Skip no Loop While
  							    NIL				,;	//12 -> Se Havera o Elemento de Delecao no aCols 
			  				    NIL			  	,;	//13 -> Se cria variaveis Publicas
					  		    NIL				,;	//14 -> Se Sera considerado o Inicializador Padrao
  							    NIL				,;	//15 -> Lado para o inicializador padrao
		  					    NIL				,;	//16 -> Opcional, Carregar Todos os Campos
				  			    NIL 			,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
	  						    cQuery			,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
	  						    .T.				,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
	  						    .F.		        ,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
								.T.             ,;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								NIL             ,;	// 22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								NIL             ,;	// 23 -> Verifica se Deve Checar se o campo eh usado
								NIL				,;	// 24 -> Verifica se Deve Checar o nivel do usuario
								.T.				,;	// 25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL				,;	// 26 -> [@]Array que contera as chaves conforme recnos
								NIL				,;	// 27 -> [@]Se devera efetuar o Lock dos Registros
								NIL				,;	// 28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						        NIL				,;	// 29 -> Numero maximo de Locks a ser efetuado
								.T.				);	// 30 -> Utiliza Numeracao na GhostCol
						   )						// funcao em PONXFUN.PRX

                                                                                      
aSvColsRCH	:= aClone(aColsRCH)

MontaColsRCHSF(cKeySeek_,bKey,cQuery) //Monta o aCols sem SuperFiltro

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega, apenas, os Campos Editaveis            			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aRCHAltera := {} 
For nX := 1	To nRCHUsado 
	IF (;
			( aScan( aRCHVirtGd 		, aHeaderRCH[ nX , 02 ] ) == 0.00 ) .and. ;
	   		( aScan( aRCHVisualGd 		, aHeaderRCH[ nX , 02 ] ) == 0.00 ) .and. ;
	   		( aScan( aRCHNotFields  	, aHeaderRCH[ nX , 02 ] ) == 0.00 ) ;		   		//( aScan( aRCHNaoAltera		, aHeaderRCH[ nX , 02 ] ) == 0.00 ) 	   ;
	  	) 
		aAdd( aRCHAltera , aHeaderRCH[ nX , 02 ] ) 
	EndIF  
Next nX  


/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Se for exclusão, monta acols somente com  os dados seleciona ³
³ dos no parametro                                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lModPadrao  .and. nOpc = 4
  
	lRotProc:= fRotProc( )
	fCarPdRG6( )

	nPer		:= Len(aRG6) 
	nTam		:= Len(aHeaderRCH)
	aColsAux	:= Array(nPer, nTam + 1 ) 

	nPosProc	:= GdFieldPos("RCH_PROCES", aHeaderRCH )
	nPosRoteiro := GdFieldPos("RCH_ROTEIR", aHeaderRCH ) 
	nPosDtIni	:= GdFieldPos("RCH_DTINI" , aHeaderRCH ) 
	nPosPdPeri 	:= GdFieldPos("RCH_PDPERI", aHeaderRCH ) 
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica se existe periodo conforme parametrizacao            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nPos:= Ascan(aColsRCH, {|x,y| x[nPosProc]+ x[nPosRoteiro]+ x[nPosPdPeri]+ dtos(x[nPosDTIni])  = cProcesso + cRoteiro+ cPdPeriodo+ dtos(dParDtIni )} ) 
	If  nPos= 0   //-- Pd Periodo 
		MsgAlert( OemToAnsi(STR0046) , OemToAnsi( STR0021 ) )  			//--"Nao existe periodo a ser excluido. Verificar os dados informados "
		aColsRCH:= {}
		Return (.F.)
	Else 
	    For nX:= Len(aColsRCH) to 1 Step -1
			If(nPos:=Ascan(aRG6, {|x| dtos(x[6]) = dtos(aColsRCH[nX,7] )   } )   ) <= 0 
				ADel(aColsRCH, nX)
				ASize(aColsRCH , Len(aColsRCH ) - 1)							
			Endif 				    
	    Next nX 
	Endif 
Endif   

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Atualiza                                       			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cRoteiroAnt := cRoteiro
cPdPeriodAnt:= cPdPeriodo

If !(oGetRCH == nil)
	oGetRCH:aCols 	:= aClone(aColsRCH )
	oGetRCH:aHeader	:= aClone(aHeaderRCH)

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Busca o periodo Selecionado                                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nPosPerSel	:= GdFieldPos("RCH_PERSEL", oGetRCH:aHeader ) 
	nPosPer   	:= GdFieldPos("RCH_PER"   , oGetRCH:aHeader ) 
	nPosSem		:= GdFieldPos("RCH_NUMPAG", OGetRCH:aHeader )
	
	If (nPos:= Ascan( oGetRCH:aCols , {|x,y| x[nPosPerSel] = '1'  } ) ) > 0
		cPerSeL := oGetRCH:aCols[nPos, nPosPer ] +  " " + oGetRCH:aCols[nPos, nPosSem ]
	Else 
		cPerSeL := SPACE(30) 
	Endif 
	oGetRCH:Refresh(.T.)
	
EndIf

If !Empty(RCH->RCH_ROTEIR)
	cRoteiro := RCH->RCH_ROTEIR 
EndIf

Return (lRetOK)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaPeriodo ºAutor  ³Microsiga           º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem  dos periodos conforme Padrao de Calendario          º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaPeriodo(aRCHNotFields, nUsado , nOpc) 
Local aCols_Aux		:= {} 											//-- Vetor da nova aCols conforme o periodo/padrao selecionado 
Local aPosSortAll	:= {}									   		//-- array com a posicao do filtro 
Local lTemPeriodo	:= .F.
Local aColsRCH_		:= aClone(oGetRCH:Acols) 
Local cNewPeriodo	:= ""
Local cMsg			:= ""
Local nPosPer		:= GdFieldPos("RCH_PER"    , oGetRCH:aHeader)
Local nPosNPag		:= GdFieldPos("RCH_NUMPAG" , oGetRCH:aHeader)
Local nPosMes		:= GdFieldPos("RCH_MES"    , oGetRCH:aHeader)
Local nPosAno		:= GdFieldPos("RCH_ANO"    , oGetRCH:aHeader)
Local nPosDtIni		:= GdFieldPos("RCH_DTINI"  , oGetRCH:aHeader)
Local nPosDtFim		:= GdFieldPos("RCH_DTFIM"  , oGetRCH:aHeader)
Local nCount		:= 0 
Local dData
Local lProssegue
Local nX			:= 0 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ o periodo so pode ser montado desde que se tenha Processso + Roteiro              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If Empty(cRoteiro) 
	MsgAlert(oEmToansi(STR0071) , OemToAnsi( STR0021 ) ) 				//-- ""Informe o roteiro de calculo"" 
	Return(nil)
Endif 

If !lTemPadrao
   	MsgAlert(oEmToansi(STR0102) , OemToAnsi( STR0021 ) ) 				//-- ""Não existe período padrão cadastrado."" 
	Return(nil)
Endif

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Periodos nao devem  ser montados :                                                ³
³ - Qdo tem periodo cadastrado para o ano competencia                               ³
³ - Qdo nao for selecionado nenhum padrao                                           ³
³ - Qdo for selecionado um  padrao e nao tem Roteiro x processo , porem  já existe  ³
³   periodo cadastrado para o ano competencia                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If  Empty(cPdPeriodo) .or. ;  
   ( !Empty(cPdPeriodo) .and. !lRotproc ) .OR. nOpc = 2  
	Return Nil 
EndIf 

If lTemPadrao .And. Empty ( aRG6[1,6] )
	MsgAlert(oEmToansi(STR0101) , OemToAnsi( STR0021 ) ) 				//-- Não foi informada a data inicial do período.
	Return(nil)
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta aCols com os dados de acordo com   competencia  e periodo Desejado          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
If lTemPadrao .and. ; 								    //-- Somente ira montar o periodo se tiver cadastrado um  roteiro por processo 
   (!Empty(aRG6) .and. !EMPTY( aRG6[1,6] )	) 			//-- verifica se data inicial do periodo é valida para montagem                                                                                                                               
     

	If MsgYesNo( OemToAnsi(STR0076) + dtoc(aRotProc[1,3]) + ". " +  OemToAnsi(STR0075)  )	  	//--Data inicial do novo periodo DD/MM/AA . Confirma ? "
		
		MsgRun(OemToAnsi(STR0043) + dtoc(aRotProc[1,3]) ,OemToAnsi(STR0024),{|| RCH->( dbGoBottom() ), RCH->( dbSkip() ), aCols_Aux := fNewAcols("2",aRCHNotFields,@nUsado,,,, )}) 		//" Elaborando periodo com data inicial em   "###"Aguarde" 
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica entre os periodos ja cadastrados se existem periodos³
		³com  intervalos de datas coicidentes                         ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cNewPeriodo		:= dtoc(aCols_Aux[1,nPosDtIni],"DDMMYYYY")  + " - " + dtoc(aCols_Aux[len(aCols_aux),nPosDtFim],"DDMMYYYY")  
	
		If 	fCoincidenceDt( aCols_Aux, aColsRCH_ , @cMsg )
			MsgAlert(cMsg , OemToAnsi( STR0021 ) ) 	
			Return Nil
		Endif 
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Carrega Array a Posicao dos Campos para o "Sort"			  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		aAdd( aPosSortAll	, nPosPer ) 
		aAdd( aPosSortAll	, nPosNPag) 
		aAdd( aPosSortAll	, nPosMes )  
		aAdd( aPosSortAll	, nPosAno ) 
		aAdd( aPosSortAll	, nPosDtIni ) 
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta aCols com os dados de acordo com   competencia  e periodo Desejado          ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
		GdTransfaCols(	@aColsRCH_   	,;	//01 -> Array com a Estrutura do aCols Contendo todos os Dados
						@aCols_Aux 		,;	//02 -> Array com a Estrutura do aCols Contendo Dados Especificos
						oGetRCH:aHeader ,;	//03 -> Array com a Estrutura do aHeader Contendo Informacoes dos Campos
						NIL				,;	//04 -> Array com as Posicoes dos Campos para Pesquisa
						NIL				,;	//05 -> Chave para Busca
						aPosSortAll		,;	//06 -> Array com as Posicoes dos Campos para Ordenacao
						NIL				,;	//07 -> Array com as Posicoes dos Campos e Chaves para Pesquisa
						NIL				,;	//08 -> Array com a Estrutura do aHeaderAll Contendo Informacoes dos Campos
						.F.				,;	//09 -> Se Carrega o Elemento como Deletado na Remontagem do aCols
						.T.				,;	//10 -> Se deve Transferir do aCols para o aColsAll
						.T.				,;	//11 -> Se deve Transferir do aColsAll para o aCols
						.T.				,;	//12 -> Se Existe o Elemento de Delecao no aCols
						.T.				,;	//13 -> Se deve Carregar os Inicializadores padroes
						NIL				,;	//14 -> Lado para o Inicializador padrao
						.F.				 ;	//15 -> Se deve criar variais Publicas
		 			  )	
		 			  
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Deleta registros em branco                                                        ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
		For nX:= Len(aColsRCH_ ) To 1 Step -1 
			If Empty(aColsRCH_[nX, nPosPer]) 
				ADel(aColsRCH_ , nX)
				ASize(aColsRCH_ , Len(aColsRCH_ ) - 1)
			EndIf
		Next nX
	    
	Endif 

Endif 
If !Empty(aColsRCH_)
	oGetRCH:aCols:=aClone(aColsRCH_) 
EndIf
oGetRCH:oBrowse:nAt
oGetRCH:oBrowse:Refresh()
oGetRCH:Refresh()

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCoincidenceDtºAutor  ³Microsiga           º Data ³  10/15/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe o perido para ser gerado no RCH             º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  fCoincidenceDt( aColsNew, aColsAtu, cMsg ) 
Local lRetOk		:= .F. 						// -- Se .T. , então tem  outro periodo com  datas coincidentes 
Local nX			:= 0  
Local nY 			:= 0 
Local nCnt			:= 0 
Local nPosDtIni		:= GdFieldPos("RCH_DTINI"  , oGetRCH:aHeader) 
Local nPosDtFim		:= GdFieldPos("RCH_DTFIM"  , oGetRCH:aHeader) 
Local nPosPer		:= GdFieldPos("RCH_PER"    , oGetRCH:aHeader) 
Local nPosNumpag	:= GdFieldPos("RCH_NUMPAG" , oGetRCH:aHeader) 
Local cCoincident	:= "" 
Local cAliasRCH		:= "RCH"
Local cQuery		:= ""
Local cQryReg		:= ""
Local aStruRCH		:= {}
Local dDataIni 		:= aColsNew[1, nPosDtIni ]
Local dDataFim 		:= aColsNew[Len(aColsNew), nPosDtFim ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao sera permitido gerar o roteiro padrao se existir um  periodo ja cadas³
//³ trado com  o mesmo intervalo de datas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nY	:= 1 TO Len(aColsNew) 
	For nX:= 1 To Len(aColsAtu)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica existencia de data coincidente         			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF ConflictDate( aColsNew[nY, nPosDtIni ] , aColsNew[nY, nPosDtFim ] , aColsAtu[nX, nPosDtIni ], aColsAtu[nX, nPosDtFim ] ) 
			nCnt++ 
		Endif 
		
	Next nX 
Next nY 

If nCnt > 0 
	cMsg	:= oEmToAnsi( STR0069)  															//-- "Ja existe periodo padrao cadastrado para este intervalo de datas " 
	lRetOk	:= .T. 
Else 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe algum periodo cadastrado com  mesmo codigo do periodo+³
	//³ o numero de pagamento para nao duplicar a chave                          ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
	For nY	:= 1 TO Len(aColsNew)
	
		If (nCnt:= Ascan(aColsAtu,{|X| X[1]+X[2] ==  aColsNew[nY,1]+ aColsNew[nY,2]   }  ) ) > 0 
			cMsg	:= oEmToAnsi(STR0072)+ ": " +CRLF + ;
			           aColsAtu[nCnt,1]+ " " + aColsAtu[nCnt,2]  	//-- Já existe periodo cadastrado com o mesmo codigo e numero de pagamento 
			Return( .T.) 
		Endif 
	Next nY 

Endif 		
Return( lRetOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Microsiga           º Data ³  10/19/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do roteiro                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function  fVldRoteiro() 
Local lRet	:= .T.

IF !EMPTY(cRoteiro)
	cDescRoteiro	:= fDesc("SRY", cRoteiro, "RY_DESC") 
	
	If !(EXISTCPO("SRY", cRoteiro ) ) 
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Atualiza                                       			   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cRoteiro	:= SPACE(TamSX3("RCH_ROTEIR")[1]) 
		cRoteiroAnt	:= cRoteiro 
		cPdPeriodo	:= SPACE(TamSX3("RCH_PDPERI")[1]) 
		cPdPeriodAnt:= cPdPeriodo     
		cDescRoteiro	:= SPACE(30) 
	Endif 
Endif 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GP400ExcluºAutor  ³Microsiga           º Data ³  11/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa a exclusao de um grupo de periodos conforme um Pd. º±±
±±º          ³ de periodos                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP400Exclu( cAlias , nReg , nOpc )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Confirma exclusa do grupo de periodos 					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nOpc = 4
	
		If (MsgYesNo( OemToAnsi( STR0044 ) ) )	  	//--"Esta rotina efetua a exclusao de um  grupo de periodos padronizados conforme o Processo, Roteiro. Confirma exclusao ? 
			MsAguarde( { || GP400ExecDel( 	"RCH",; //1-Alias pai - RCH
						                     nOpc,;	//2-Opcao da operacao 
						                     nReg;	//3-Registro
					                     );  
					    }, OemToAnsi(STR0024))		// Aguarde 
		Endif 			
	Endif 
	
Return nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GP400ExecDel ºAutor  ³Microsiga           º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                               º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function GP400ExecDel( cAlias_, nOpc, nReg )

Local nOpcA			:= 0.00											// variavel de controle utilizada para a gravacao
Local aAreaAlias	:= GetArea() 

Local oDlg
Local oFont
Local oGroup
Local oProcesso 
Local oRoteiro
Local oPdPeriodo
Local odDtIni

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Private cRoteiro 	:= SPACE(TamSX3("RCH_ROTEIR")[1]) 			   	//Roteiro de calculo 
Private cProcesso	:= SPACE(TamSX3("RCH_PROCES")[1]) 
Private cPdPeriodo	:= SPACE(TamSX3("RCH_PDPERI")[1]) 
Private dParDtIni	:= CTOD("//") 


Begin Sequence
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5] 	:= (aAdvSize[5]/100) * 57.2
	aAdvSize[6] 	:=  (aAdvSize[6]/100) * 50
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Parametros a exclusao do periodo                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0045 ) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL	//"Exclusao de periodos padronizados " 
	        
        /*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Parametros para delecao do periodo padronizado             ³
		³                                                            ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		
		@ aObjSize[1,1]+18, aObjSize[1,2]+15.2 SAY OemToAnsi(STR0034) SIZE 146,10 OF oDlg PIXEL FONT oFont//"Processo"
		@ aObjSize[1,1]+15, aObjSize[1,2]+85.2 MSGET oProcesso VAR cProcesso SIZE 050,10 OF oDlg PIXEL  F3 'RCJ' VALID ExistCpo('RCJ') 	PICTURE '@!'	
		
		@ aObjSize[1,1]+33, aObjSize[1,2]+15.2 SAY OemToAnsi(STR0035) SIZE 146,10 OF oDlg PIXEL FONT oFont//"Roteiro "
		@ aObjSize[1,1]+30, aObjSize[1,2]+85.2 MSGET oRoteiro VAR cRoteiro SIZE 050,10 OF oDlg PIXEL F3 'SRY' VALID ( fChkRoteiro() ) PICTURE '@!'
		
		@ aObjSize[1,1]+48, aObjSize[1,2]+15.2 SAY OemToAnsi(STR0036) SIZE 146,10 OF oDlg PIXEL FONT oFont//"Pad Periodo " 		
		@ aObjSize[1,1]+45, aObjSize[1,2]+85.2 MSGET oPdPeriodo VAR cPdPeriodo SIZE 050,10 OF oDlg PIXEL When(.F.) 
		
		@ aObjSize[1,1]+63, aObjSize[1,2]+15.2 SAY OemToAnsi(STR0032) SIZE 146,10 OF oDlg PIXEL FONT oFont//"Dt Inicio "
		@ aObjSize[1,1]+60, aObjSize[1,2]+85.2 MSGET odDtIni VAR dParDtIni SIZE 050,10 OF oDlg PIXEL VALID ( fVlDtExcl()) PICTURE '@!'
		
		oDlg:bSet15 := { ||  nOpcA := 1 , oDlg:End() }
		oDlg:bSet24 := { ||  nOpcA := 2 , oDlg:End() }

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , oDlg:bSet15 , oDlg:bSet24 ) 

	IF nOpcA == 1 .and. nOpc = 4 
		fDispTelaExcl(nOpc, nReg ) 
	Endif 
		
End Sequence

RestArea( aAreaAlias ) 
          
Return NIL 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fChkRoteiro  ºAutor  ³Microsiga           º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                               º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static function fChkRoteiro() 
Local lRet:= .T. 


/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Coloca o Ponteiro do Mouse em Estado de Espera                           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
CursorWait()

If !Empty(cRoteiro) .and. !ExistCpo('SRY')
	CursorArrow()
	Return(.F.)
Endif

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica se tem  Padrao nos Roteiros por Proces1so 		   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !fRotProc( ) 
	MsgAlert( OemToAnsi( STR0049 ) , OemToAnsi( STR0021 ) )  			//-- ""A exclusao sera possivel somente para Roteiros por processo que utilizam padrao de periodos" 
	dParDtIni	:= ctod('//')
	cPdPeriodo	:= SPACE(TamSX3("RGA_PDPERI")[1])
	lRet		:= .F. 
Endif

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura o Ponteiro do Mouse 											   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
CursorArrow()

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fVlDtExcl    ºAutor  ³Microsiga           º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo Dt Inicial para delecao dos periodos        º±±
±±º          ³padronizados                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static function fVlDtExcl()
Local lRet:= .T. 

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Coloca o Ponteiro do Mouse em Estado de Espera                           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
CursorWait() 

lRet	:= NaoVazio()

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura o Ponteiro do Mouse 											   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
CursorArrow()
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fDispTelaExclºAutor  ³Microsiga           º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra o grupo de periodos a ser deletado                      º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  fDispTelaExcl( NoPC, nReg) 

// variaveis de controle // 
Local nOpcAlt			:= 0.00		// variavel de controle das alteracoes - utilizada para a gravacao
Local nX				:= 0.00		// variavel utilizada em loops
Local nUsado 			:= 0
Local nPosRec			:= 0 
Local lMontaCols 		:= .T. 

// variaveis para enchoice da tabela RCH // 

Local aColsRCH			:= {} 		// Vetor aCols 
Local aHeaderRCH		:= {} 		//

Local aRCHFields		:= {}		// vetor com os campos da tabela
Local aRCHAltera		:= {}		// vetor com os campos que permitem alteracao
Local aRCHNaoAltera		:= {}		// vetor com os campos que nao podem ser alterados
Local aRCHVirtChoice	:= {}		// vetor com os campos virtuais 
Local aRCHVisualChoice 	:= {}		// vetor com os campos visuais
Local aRCHNotFields		:= {}		// vetor com os campos que nao serao visualizados
Local aColsRCHRec		:= {}		// vetor contendo os recnos dos registros 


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

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis lModPadrao                                                   ³   
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private aRotProc	:= {} 											//Vetor com  o Roteiro por processo
Private aRG6		:= {} 											//Vetor com  os 

Private bChange     := {|| NIL}
Private cKeySeek	:= ""											// Chave para o Posicionamento no Alias Filho
Private cQuery		:= ""											// Utilizacao de Query para Selecao de Dados
Private lTemPadrao	:= .F. 	   										// Indica se tem  padrao de calendario no Roteiros por processo 
Private lRotProc	:= .F. 		

Private oGetRCH		:= NIL 											//GetDados da Tabela RCH 
Private aColsDel	:={}
Private aLog		:={}
Private aLogTitle	:={}
                     
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 } 
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Inicializacao do Dialog            	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	bDialogInit		:= { ||;
							CursorWait()							,;	
							EnchoiceBar( oDlg , bSet15 , bSet24 )	,; 
							RstEnchoVlds()							,;				// funcao em RhLibMgt.prx
							CursorArrow()							 ; 
                         }
                         
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal                                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	lMontaCols := GP400MontaCols(nOpc,"RCH", cProcesso, cRoteiro ,cPdPeriodo, @aRCHAltera, @aHeaderRCH, @aColsRCH , nOpc, @aColsRCHRec, @aRCHNotFields ,nUsado, nPosRec , nReg, .F. ) 

	If !lMontaCols
	
		Return Nil 	              	
	Endif 
	
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 	
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0045 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5]- 50 OF oMainWnd PIXEL 

		@ aObjSize[1,1] , 01    	GROUP oGroup 	TO ( aObjSize[2,3]/100 * 12 ), 090  LABEL OemToAnsi(STR0034) OF oDlg PIXEL			 // Processo 
		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 3 ) - aObjSize[1,2] ) / 2 ) )+ 10 , ( aObjSize[1,4]/100*01   ) SAY  cProcesso SIZE 100,10 OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont	 
	    
		@ aObjSize[1,1] , 095 		GROUP oGroup 	TO ( aObjSize[2,3]/100 * 12 ), 160  LABEL OemToAnsi(STR0035) OF oDlg PIXEL   		//"Roteiro"
		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 3  ) - aObjSize[1,2] ) / 2 ) )+ 10 , ( aObjSize[1,4]/100*20 )  SAY cRoteiro  	SIZE 040,10 OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont	
		
		@ aObjSize[1,1] , 165   	GROUP oGroup 	TO  ( aObjSize[2,3]/100 * 12), 220 LABEL OemToAnsi(STR0036) OF oDlg PIXEL			// "Pad.Periodo" 
		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 3 ) - aObjSize[1,2] ) / 2 ) )+ 10 , ( aObjSize[1,4]/100*35)   SAY cPdPeriodo	SIZE 040,10  OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont	
				
		@ aObjSize[1,1] , 225	 	GROUP oGroup 	TO ( aObjSize[2,3]/100 * 12 ), 295  LABEL OemToAnsi(STR0032) OF oDlg PIXEL			//"Dt.Inicial "
		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] + 3 ) - aObjSize[1,2] ) / 2 ) )+ 10 , ( aObjSize[1,4]/100*48 )  SAY dParDtIni 	SIZE 040,10 OF oDlg PIXEL FONT oFont
		oGroup:oFont:= oFont
		 		
	oGetRCH := MsNewGetDados():New(aObjSize[2,1]+ 7,;	// 1nTop
									 aObjSize[2,2]	,;  // 2nLelft
									 aObjSize[2,3]	,;	// 3nBottom
		                             aObjSize[2,4]	,;	// 4nRright
									 0				,;  // 5controle do que podera ser realizado na GetDado - nstyle
									 .T.			,;	// 6funcao para validar a edicao da linha - ulinhaOK
									 .T.			,;	// 7funcao para validar todas os registros da GetDados - uTudoOK
	  								 NIL			,;	// 8cIniCPOS
									 aRCHAltera		,;	// 9aAlter
									 0				,; 	// 10nfreeze
									 99999			,;  // 11nMax
									 NIL			,;	// 12cFieldOK
									 NIL			,;	// 13usuperdel
									 NIL			,;	// 14udelOK
									 @oDlg			,; 	// 15objeto de dialogo - oWnd
									 @aHeaderRCH    ,;	// 16Vetor com Colunas - AparHeader
									 @aColsRCH 	    ,;	// 17Vetor com Header - AparCols
										            ,;  // 18
										 "2")			// 19Tela 
	nPosRec		:= GdfieldPos("RCH_REC_WT",oGetRCH:aHeader)	

	bSet15	:= {|| nOpcAlt:= 1, IF(oGetRCH:TudoOk(),oDlg:End(),nOpcAlt:=0)}
	bSet24	:= {|| oDlg:End()}

	ACTIVATE MSDIALOG oDlg ON INIT Eval( bDialogInit )
	
	If nOpcAlt == 1 .and. nOpc!= 2 .and. lMontaCols 

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica se é possivel deletar o periodo                      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If fChkDelet(nOpc)
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Efetua a deleção                                              ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			fDelPeriodo()
		Endif
		If !Empty(aLog) 
			IF ( MsgYesNo( OemToAnsi( STR0099 )  , OemToAnsi( STR0021 ) ) )	 			//"Ocorreram Inconsistencias durante a manutencao do período. Deseja Visualiza-las?"##"Atencao!"
				aAdd( aLogTitle , oemtoansi( STR0100 )) 																							//
				MsAguarde( { || fMakeLog( { aLog }, aLogTitle , NIL , NIL , FunName() , oemtoansi( STR0100 ),"M","P",,.F. ) } , STR0100 ) 		//"Log de Ocorrências - Períodos"
			EndIF		
		Endif 			
	EndIF
Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fChkDelet ºAutor  ³Microsiga           º Data ³  11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se eh possivel efetuar a exclusao                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function fChkDelet(nOpc) 

Local aNotRelac	:= { "RCF" }
Local cKey		:= ""
Local nPosProc	:= GdFieldPos("RCH_PROCES" , oGetRCH:aHeader)   
Local nPosRot	:= GdFieldPos("RCH_ROTEIR" , oGetRCH:aHeader) 
Local nPosPer	:= GdFieldPos("RCH_PER"    , oGetRCH:aHeader) 
Local nPosNPag	:= GdFieldPos("RCH_NUMPAG" , oGetRCH:aHeader) 
Local nPosRec	:= GdfieldPos("RCH_REC_WT" , oGetRCH:aHeader)	
Local nPosStat	:= GdfieldPos("RCH_STATUS" , oGetRCH:aHeader)	
Local nX		:= 0 
Local lRetOK	:= .T.
Local aColsAux	:= oGetRCH:Acols 
Local aArea		:= GetArea()
Local cPerAux	:= "" 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Nao deve possuir:dt.fecha, status, ser pre-selecionado        ³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
dbSelectArea("RCH")
dbSetOrder(1)

For nX := 1 to Len(aColsAux)
	
	Begin Sequence 
	
		cKey := oGetRCH:aCols[nX, nPosproc] +  oGetRCH:aCols[nX, nPosPer] + oGetRCH:aCols[nX, nPosNPag] + oGetRCH:aCols[nX, nPosRot] 
		cPerAux := oGetRCH:aCols[nX, nPosPer]
		
		// verificar se a tabela nao possui registros relacionados //
		lRetOK  := ChkDelRegs(	'RCH'				,;	// 1-Alias do Arquivo Principal
								oGetRCH:Acols[nX,nPosRec],;	// 2-Registro do Arquivo Principal
								nOpc				,;	// 3-Opcao para a AxDeleta
								xFilial( "RCH" )	,;	// 4-Filial do Arquivo principal para Delecao
								cKey				,;	// 5-Chave do Arquivo Principal para Delecao
								NIL 				,;	// 6-Array contendo informacoes dos arquivos a serem pesquisados
								NIL					,;	// 7-Mensagem para MsgYesNo
								NIL					,;	// 8-Titulo do Log de Delecao
								NIL					,;	// 9-Mensagem para o corpo do Log
								.F.				 	,;	// 10-Se executa AxDeleta
								.F.     			,;	// 11-Se deve Mostrar o Log
								NIL					,;	// 12-Array com o Log de Exclusao
								NIL				 	,;	// 13-Array com o Titulo do Log
								NIL					,;	// 14-Bloco para Posicionamento no Arquivo
								NIL					,;	// 15-Bloco para a Condicao While
								NIL					,;	// 16-Bloco para Skip/Loop no While
								.T.					,;	// 17-Verifica os Relacionamentos no SX9
								aNotRelac			,;	// 18-Alias que nao deverao ser Verificados no SX9
								NIL				 	 ;	// 19-Se faz uma checagem soft
							 )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Se o campo de Status estiver <> de 0-Normal, entao significa ³
		³ que o periodo esta sendo utilizado e portanto nao pode ser   ³	
		³ deletado                                       			   ³		
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		//--- 0=Normal;1=Pre-Fechado;2=Utilizado por outro Usuario;3=Recibos ja foram imp ;4= Em processo de fechamento  
		If !( Empty( oGetRCH :aCols[nX, nPosStat] )  .and. oGetRCH :aCols[nX, nPosStat]<> '0' )    
			If aScan(aLog,cPerAux) == 0
				aAdd(aLog, cPerAux + " - " + OemToAnsi( STR0033 ) )		//carrega o array com os registros que não devem ser deletado.			
			Endif
//			MsgAlert( OemToAnsi( STR0033 ) , OemToAnsi( STR0021 ) ) 		//Nao e possivel efetuar a manutencao deste periodo. Verifique o campo de Status "
			lRetOk 	:= .F. 
		Else		
			If lRetOK
				aAdd(aColsDel,oGetRCH:Acols[nX])//carrega o aCols com os registros que devem ser deletado.
			Else               
				If aScan(aLog,cPerAux) == 0
					aAdd(aLog, cPerAux + " - " + OemToAnsi( STR0039 ) + " (SX9) " )		//carrega o array com os registros que não devem ser deletado.				
				Endif
				//MsgAlert( OemToAnsi( STR0039 ) , OemToAnsi( STR0021 ) ) 		//""O periodo nao pode ser excluido. Verifique as tabelas relacionadas. "
				lRetOk 	:= .F. 
			Endif
		Endif

		IF !lRetOK
			Break
		Endif
		
	End sequence 
	
Next nX

dbSelectArea( 'RCH' )
dbSetOrder( 1 )

RestArea(aArea) 

Return (lRetOK)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fDelPeriodo ºAutor  ³Microsiga           º Data ³  11/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Efetua a exclusao do Periodo conforme o padrao e data       º±±
±±º          ³  inicial selecionada                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fDelPeriodo()

//Local aColsRCH	:= (oGetRCH:aCols) 
Local aColsRCH	:= (aColsDel)
Local nX		:= 0 
Local nCols		:= Len(aColsDel)
//Local nCols		:= Len(oGetRCH:aCols ) 
Local nPosRec	:= GdfieldPos("RCH_REC_WT",oGetRCH:aHeader)	

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Exclusao                                       			   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Begin Transaction 
	For nX := 1 To nCols 
		If aColsRCH[nX][nPosRec] > 0 
			RCH->(DBGoto(aColsRCH[nX][nPosRec]) )
			RCH->(RecLock('RCH' , .F.,.T.) )
			RCH->(dbDelete())
			RCH->( MsUnlock() )
		Endif
	Next nX
	
End Transaction 

Return  nil   

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³05/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA390                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()
Local aRotina  

Private lModPadrao      := iIf(MV_MODFOL==NIL, SuperGetMv("MV_MODFOL",NIL,"1")=='1', MV_MODFOL == '1')	// Modelo do SIGAGPE

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Array contendo as Rotinas a executar do programa      ³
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
³    6 - Copiar                                                ³
³    7 - Legenda                                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

If lModPadrao

		aRotina := {	{ STR0002 , "PesqBrw"	 , 0 , 1 } ,; 	//"Pesquisar"
						{ STR0003 , "GPA400Manu" , 0 , 2 } ,; 	//"Visualizar"
						{ STR0004 , "GPA400Manu" , 0 , 3 } ,; 	//"Incluir"
						{ STR0005 , "GPA400Manu" , 0 , 4 } ,; 	//"Alterar"
						{ STR0006 , "GPA400Manu" , 0 , 5 } ,; 	//"Excluir"
						{ STR0020 , "GPA400Hist" , 0 , 6 } ;   	//"Cons. Historico"
					}
Else
		aRotina := {	{ STR0002 , "PesqBrw"	 , 0 , 1 } ,; 	//"Pesquisar"
						{ STR0003 , "GPA400Manu" , 0 , 2 } ,; 	//"Visualizar"
						{ STR0005 , "GPA400Manu" , 0 , 4 } ,; 	//"Alterar"
						{ STR0006 , "GP400Exclu" , 0 , 5 } ; 	//"Excluir"
					}
Endif

Return aRotina



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Microsiga           º Data ³  03/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAjustaSX3(cAjusta)
                                 
Local aArea		:= GetArea()
Local aAreaSX3	:={}
Local cUsado	:=""              
Default cAjusta := ""

dbSelectArea("SX3")
aAreaSX3	:= SX3->(GetArea()) 

SX3->( dbSetOrder(2)) 
                     
If cAjusta == ""
	If SX3->( dbSeek("RCF_CONTAB") )
		cUsado := SX3->X3_USADO	
	Endif
	
	If SX3->( dbSeek("RCF_DCALCM") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_HRSDIA") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_DIATRA") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_HRSTRA") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_DIADSR") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_HRSDSR") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	                    
	If SX3->( dbSeek("RCF_DNTRAB") )
		If SX3->X3_USADO # cUsado
			Reclock( "SX3", .F.)
			SX3->X3_USADO := cUsado
			MsUnlock()
		EndIf
	EndIf	 
EndIf
//Ajuste para que os 3 proximos campos sejam exibidos e editados
//na tela do modelo padrao 1, o ponto eletronico precisa destes
//campos para funcionar corretamente
If cAjusta == "WHEN"
	If SX3->( dbSeek("RCH_PERSEL") )
		Reclock( "SX3", .F.)
			SX3->X3_WHEN := "GPEA400_LOCKCPOS()"
			SX3->X3_TELA := ""	
		MsUnlock()
	Endif
	
	If SX3->( dbSeek("RCH_STATUS") )
		Reclock( "SX3", .F.)
			SX3->X3_WHEN := "GPEA400_LOCKCPOS()"	
			SX3->X3_TELA := ""
		MsUnlock()
	Endif
	
	If SX3->( dbSeek("RCH_PDPERI") )
		Reclock( "SX3", .F.)
			SX3->X3_WHEN := "GPEA400_LOCKCPOS()"	
			SX3->X3_TELA := ""
		MsUnlock()
	Endif                   
EndIf    

If cPaisLoc == "MEX" 
	If SX3->( (dbSeek("RCH_DIAUTI") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_COND1") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_COND2") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_ACUM1") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_ACUM2") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_ACUM3") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
	If SX3->( (dbSeek("RCH_ACUM4") ) )
		Reclock( "SX3", .F.)
			SX3->X3_TELA := "1"
		MsUnlock()		
	EndIf
EndIf
RestArea(aArea)
RestArea(aAreaSX3) 

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libera a edicao dos campos somente se for do roteiro PON   º±±
±±º          ³ que e dedicado ao ponto, ou se estiver no MV_MODFOL == 2   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA400_LOCKCPOS()
	Local lRet :=.T.
	Local nPosRot := 0
	
	If Type("oGetRCH") == "O"

		nPosRot := GdFieldPos("RCH_PER"   , oGetRCH:aHeader)
		If oGetRCH:aCols[oGetRCH:nAt,nPosRot] == "PON"
		    lRet := .T.
		Else           
			If MV_MODFOL == "1"
				lRet := .F.         
				M->RCH_PERSEL := "2"
				M->RCH_STATUS := Space(GetSx3Cache("RCH_STATUS", "X3_TAMANHO")) 
				M->RCH_PDPERI := Space(GetSx3Cache("RCH_PDPERI", "X3_TAMANHO")) 
			Else	   
				If MV_MODFOL == "2"
					lRet := .T.
				EndIf
			EndIf
		EndIf
		
	Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  05/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Copia um conjunto de registros para outro processo+roteiro  º±±
±±º          ³com base na getDados exibida na tela                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CopyPastePeriodo()  
	Local aArea		:= {}  			//->Area de selecao antes da rotina
	Local aColsAux	:= {}          //->aCols auxiliar usado para filtrar as colunas a copiar
	Local aColsPaste:= {}          //->aCols filtrado a ser copiado
	Local aSays		:= {}          //->Array com as mensagens que serao exibidas na primeira tela
	Local aButtons	:= {}          //->Array com os botoes que serao exibidos na primeira tela
	Local cPerg		:= "GPA400CP"  //->Pergunta que configura parametros para filtragem do aCols
	Local cPerDe	:= ""          //->Periodo inicial para filtragem de dados
	Local cPerAte	:= ""          //->Periodo final para filtragem de dados
	Local cNumPagDe	:= ""          //->Numero de pagamento inicial para filtragem de dados
	Local cNumPagAte:= ""          //->Numero de pagamento final para filtragem de dados
	Local cAnoMesDe	:= ""          //->Ano / mes inicial para filtragem de dados
	Local cAnoMesAte:= ""          //->Ano / mes final para filtragem de dados
	Local cProcDest	:= ""          //->Processo de destino
	Local cRotDest	:= ""          //->Roteiro de destino
	Local cValFil	:= ""          //->Armazena o valor da filial, para montagem da Key de busca em dbSeek
	Local cKey		:= ""          //->Chave para busca de registros para evitar duplicidade na copia
	Local cMsgLog	:= ""          //->String para mensagem de Log
	Local cMsgNaoCopia:= ""        //->String para mensagem de Log
	Local cMsgAux	:= ""          //->String para mensagem de Log
	Local lProcessa	:= .F.         //->Indica se a copia devera ser processada ou nao
	Local nTamAcols	:= 0           //->Armazena o tamanho do aCols a se trabalhar, usado no While
	Local nAux		:= 0           //->Contador auxiliar
	Local nPosFilial:= 0           //->Posicao do campo filial na getDados
	Local nLenPer	:= 0           //->Tamanho do campo cod.periodo
	Local nPosPer	:= 0           //->Posicao do campo cod.periodo na getDados
	Local nLenNumPag:= 0           //->Tamanho do campo numero de pagamento
	Local nPosNumPag:= 0           //->Posicao do campo numero de pagamento na getDados
	Local nLenMes	:= 0           //->Tamanho do campo mes
	Local nPosMes	:= 0           //->Posicao do campo mes na getDados
	Local nLenRoteir:= 0           //->Tamanho do campo Roteiro
	Local nLenProces:= 0           //->Tamanho do campo Processo
		
	
	If Type("oGetRch") != "U"     
		//So entra na rotina se tiver dados a serem copiados
		If !GdNoEmpty( gdObrigat(oGetRch:aHeader, "RCH") , 1 , oGetRch:aHeader , oGetRch:aCols , .F. , NIL , .F. )
			msgInfo( OemToAnsi( STR0084 ))     
			Return
		EndIf  
	Else      
		//Precisa do oGetRch para saber quais dados serao copiados
		msgAlert( OemToAnsi( STR0090 )) 
		Return
	EndIf		
	
	//Mensagens de tela
	AADD(aSays, OemToAnsi( STR0078 ) ) //"Esta rotina tem a finalidade de copiar um conjunto de períodos de um " 
	AADD(aSays, OemToAnsi( STR0079 ) ) //"processo+roteiro para outro processo+roteiro."
	AADD(aSays, OemToAnsi( STR0080 ) ) //"Para realizar a cópia configure os parametros com a finalidade de"
	AADD(aSays, OemToAnsi( STR0081 ) ) //"filtrar os conjunto de dados exibidos na tela de Calendário de Períodos."
	                   
	//Botoes da tela
	AADD(aButtons, { 5,.T., { || Pergunte(cPerg, .T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| lProcessa := .T., If(GpConfOk( OemToAnsi(STR0082), OemToAnsi(STR0083) ),FechaBatch(),lProcessa:=.F.) }} ) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o" - Em GPEXFUN
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }}) 
	                
	//Exibicao da tela de processamento
	FormBatch( STR0077 , aSays, aButtons )
	
	If lProcessa
		aColsAux := aClone(oGetRch:aCols)		
		nTamAcols := Len(aColsAux)
        //Se existirem dados a ser copiados, continua
		If ( nTamAcols > 0 )		
			
			//Localiza a posicao e tamanho dos campos 
			nPosFilial	:= gdFieldPos("RCH_FILIAL"	, aHeaderRCH)
			nPosPer		:= gdFieldPos("RCH_PER"		, aHeaderRCH)
			iIf(nPosPer > 0, nLenPer := aHeaderRch[nPosPer, 4], nLenPer := 0)
			nPosNumPag	:= gdFieldPos("RCH_NUMPAG"	, aHeaderRCH)
			iIf(nPosNumPag > 0, nLenNumPag := aHeaderRch[nPosNumPag, 4], nLenNumPag := 0)
			nPosMes		:= gdFieldPos("RCH_MES"		, aHeaderRCH)
			nPosAno		:= gdFieldPos("RCH_ANO"		, aHeaderRCH)                         
			nLenRoteir  := getSx3Cache("RCH_ROTEIR", "X3_TAMANHO")
			nLenProces	:= getSx3Cache("RCH_PROCES", "X3_TAMANHO")
			
			//Carrega o Pergunte
			Pergunte(cPerg, .F.)
			                      
			//Restaura os parametros garantindo que o tamanho seja compativel com o SX3
			cPerDe		:= Substr(MV_PAR01 + Space(nLenPer), 1, nLenPer)
			cPerAte		:= Substr(MV_PAR02 + Space(nLenPer), 1, nLenPer)
			cNumPagDe	:= Substr(MV_PAR03 + Space(nLenNumPag), 1, nLenNumPag)
			cNumPagAte	:= Substr(MV_PAR04 + Space(nLenNumPag), 1, nLenNumPag)
			cAnoMesDe	:= MV_PAR05
			cAnoMesAte	:= MV_PAR06
			cProcDest	:= Substr(MV_PAR07 + Space(nLenProces), 1, nLenProces)
			cRotDest	:= Substr(MV_PAR08 + Space(nLenRoteir), 1, nLenRoteir)
			                                                                                   
			//Verifica se existe os campos essencias para a copia na getDados
			If ( (nPosPer > 0) .AND. (nPosNumPag > 0) .AND. (nPosMes > 0).AND. (nPosAno > 0))		
				nAux := 1
				//Filtra quais colunas devem ser coladas
				While nAux <= nTamAcols
					If EstaEntre(cPerDe,cPerAte, aColsAux[ nAux, nPosPer] ) .AND. ;   
						EstaEntre(cNumPagDe,cNumPagAte, aColsAux[ nAux, nPosNumPag] ) .AND. ;   
						EstaEntre(cAnoMesDe,cAnoMesAte, aColsAux[ nAux, nPosAno] + aColsAux[ nAux, nPosMes]   ) 
						
						//Se estiver validado pelo filtro então sera adicionado em aColsPaste
				    	aAdd(aColsPaste, aColsAux[nAux]) 
					EndIf
					nAux++	
				End While
				
				nAux := 1
				nTamAcols := Len(aColsPaste) 

				//Mensagem de Log
				cMsgLog := OemToAnsi(STR0087)+ AllTrim(Str(nTamAcols)) +CRLF//Num. de reg a copiar:
				cMsgLog += Replicate("-", 50)+ CRLF//Num. de reg a copiar:
								
				//Verifica se ha linhas a Colar
				If (nTamAcols > 0)
					aArea := getArea()
					RCH->(dbSetOrder(retOrder("RCH", "RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR")))
													
					/*								
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Percorre todos os registros a serem colados, os que nao existirem            ³
					³como chave unica serao adicionados, os que existirem serao adicionados no log³
					³e exibidos no final do processamento para informar o usuario                 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					*/
					While nAux <= nTamAcols                                
						//Monta a chave para pesquisa em cKey
						iIf( Empty(nPosFilial), cValFil := xFilial("RCH"), cValFil := aColsPaste[nX, nPosFilial] )
						cKey:= cValFil+cProcDest+aColsPaste[nAux, nPosPer]+aColsPaste[nAux, nPosNumPag]+cRotDest
						
						If !(RCH->(dbSeek( cKey )))
							//Grava o periodo com o processo e roteiro de destino
							fGravaPastePer( aHeaderRCH, {aColsPaste[nAux]}, cProcDest, cRotDest)
						Else
							//addlog                                                    
							cMsgNaoCopia += cValFil + Space(2)								
							cMsgNaoCopia += cProcDest + Space(2)								
							cMsgNaoCopia += cRotDest + Space(2)								
							cMsgNaoCopia += aColsPaste[nAux, nPosPer ] + Space(2)
							cMsgNaoCopia += aColsPaste[nAux, nPosNumPag ] + Space(2)
							cMsgNaoCopia += CRLF	
						EndIf
						nAux++
					End While  
				
					restArea( aArea )   
					
					If( !Empty(cMsgNaoCopia) )           
						cMsgAux:= OemToAnsi(STR0089)+CRLF
						cMsgAux+= Replicate("-", 50)+CRLF
						cMsgAux+= OemToAnsi(STR0088)+CRLF
						cMsgAux+= Replicate("-", 50)+CRLF
						cMsgNaoCopia := cMsgAux + cMsgNaoCopia
					EndIf	 
									
					ShowLog( cMsgLog + cMsgNaoCopia  )
				EndIf  
			EndIf
		EndIf
		
		If nTamAcols == 0
			msgInfo(OemToAnsi(STR0091))		
		EndIf
	EndIf
	
Return (Nil)       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  05/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exibe mensagem de log                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ShowLog(cMemo)

Local oDlg    
Local oGroup
Local oMemo
Local oFont
Local oPanel
LOCAL oBar1
LOCAL oBtn_OK
Local nOpca  := 0 
Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}     

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Default cMemo := ""

Begin Sequence
     
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5] 	:= (aAdvSize[5]/100) * 57.2
	aAdvSize[6] 	:=  (aAdvSize[6]/100) * 57
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	DEFINE FONT oFont NAME "Courier New" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0085) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL //"Consulta Log de COPIA DE PERIODOS"
	                      
		//Barra de Ferramentas
		oPanel:= TPanel():New(	 0,;
								 0,;
								 NIL,;
								 oDlg,;
								 ,;
								 ,;
								 ,;
								 ,;
								 ,;
								 200,;
								 15,;
								 .F.,;
								 .F.;
								 )
	         
		@ aObjSize[1,3]*0.75, aObjSize[1,4]*0.014 GET oMemo VAR cMemo MEMO SIZE aObjSize[1,4]*0.55, aObjSize[1,4]*0.19 FONT oFont HSCROLL CENTERED DESIGN NO VSCROLL OF oDlg PIXEL WHEN ( .T. )
		oMemo:lReadOnly := .T.
	    
	    bSet15 := { || nOpcA := 1 , oDlg:End()}
		bSet24 := { || nOpcA := 0 , oDlg:End() }
         	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) 

End Sequence	
Return( NIL )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  05/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Com base em dois valores verifica se o terceiro valor esta º±±
±±º          ³entre os dois primeiros                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function EstaEntre(xVal1,xVal2,cCampo)
	Local lRet
	
	If ValType(cCampo) = "U"
		cCampo := &(ReadVar())
	EndIf        
	
   	lRet := (xVal1<=cCampo).AND.(cCampo<=xVal2)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  05/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cola (Grava) os registros copiados na rotina CopyPaste     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fGravaPastePer(aHeaderRef, aColsRef, cProcDest, cRotDest)
	Local nX	:= 0 
	Local nY	:= 0
	Local nCols	:= Len(aHeaderRef)
	Local nRows	:= Len(aColsRef)
	Local xConteudo	

	dbSelectArea("RCH")     
	dbSetOrder(1)
	RCH->( RecLock("RCH",.T.) )  
	
	RCH->RCH_FILIAL:= XFILIAL("RCH")
	RCH->RCH_PROCES:= cProcDest
	RCH->RCH_ROTEIR:= cRotDest		
	RCH->RCH_MODULO:= cModulo     
	
	//Grava todas as linhas e colunas	
	For nY := 1 To nRows
		For nX := 1 To nCols
			cCampo    := Trim(aHeaderRef[nX][2]) 
			xConteudo := aColsRef[nY,nX]			

			If cCampo == "RCH_MODULO" .OR. cCampo == "RCH_REC_WT" .OR. cCampo =="RCH_ALI_WT" .OR. cCampo == "GHOSTCOL"
				loop							
			Else 	 
				xConteudo := aColsRef[nY,nX] 
			EndIf                     
			
			//Atribui os valores a RCH						 	 
			RCH->&cCampo := xConteudo 
		Next nX 
	Next nY	      
	
	RCH->( MsUnlock() )
Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Valdeci Lira        º Data ³  05/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta/Cria o pergunte no dicionario                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaSx1Repl() 
Local cPerg		:= "GPA400CP"
Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}   
Local cHelp		:= ""

aHelp := {	"Informe o Cod. Periodo Inicial" }
aHelpE:= {	"Informe el Cod. Periodo Inicial" }
aHelpI:= {	"Informe o Cod. Periodo Inicial" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"01","Cod. Período Inicial?","¿Cod. Período Inicial?"  ,"Initial Period?", "MV_CH1","C" ,6       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR01",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/

aHelp := {	"Informe o Cod. Período Final" }
aHelpE:= {	"Informe el Cod. Período Final" }
aHelpI:= {	"Informe o Cod. Período Final" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"02","Cod. Período Final?","¿Cod. Período Final?"  ,"End Period?", "MV_CH2","C" ,6       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR02",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/

aHelp := {	"Informe o Num. Pag. Inicial" }
aHelpE:= {	"Informe el Num. Pago Inicial" }
aHelpI:= {	"Informe o Num. Pag. Inicial" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"03","Num Pag Inicial?","¿Num Pago Inicial?"  ,"Num Pag Inicial?", "MV_CH3","C" ,2       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR03",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/ 

aHelp := {	"Informe o Num. Pag. Final" }
aHelpE:= {	"Informe el Num. Pago Final" }
aHelpI:= {	"Informe o Num. Pag. Final" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"04","Num Pag Final?","¿Num Pag Até?"  ,"Num Pag Final?", "MV_CH4","C" ,2       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR04",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/


aHelp := {	"Informe o Ano/Mês Inicial. Ex: 200901" }
aHelpE:= {	"Informe el Año/Mês Inicial. Ex: 200901" }
aHelpI:= {	"Informe o Ano/Mês Inicial. Ex: 200901" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"05","Ano/Mês Inicial?","¿Año/Mês Inicial?"  ,"Ano/Mês Inicial?", "MV_CH5","C" ,6       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR05",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/

aHelp := {	"Informe o Ano/Mês Final. Ex: 200903" }
aHelpE:= {	"Informe el Año/Mês Final. Ex: 200903" }
aHelpI:= {	"Informe o Ano/Mês Final. Ex: 200903" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"06","Ano/Mês Final?","¿Año/Mês Final?"  ,"Ano/Mês Final?", "MV_CH6","C" ,6       ,0     ,0     ,"G"  ,"NaoVazio()","MV_PAR06",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/

aHelp := {	"Informe o Processo de Destino" }
aHelpE:= {	"Informe el Proceso de Destino" }
aHelpI:= {	"Informe o Processo de Destino" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"07","Processo Destino?","¿Proceso Destino?"  ,"Processo Destino?", "MV_CH7","C" ,5       ,0     ,0     ,"G"  ,"NaoVazio().AND.ExistCpo('RCJ')","MV_PAR07",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"RCJ"  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/

aHelp := {	"Informe o Roteiro de Destino" }
aHelpE:= {	"Informe el Procedimiento de Destino" }
aHelpI:= {	"Informe o Roteiro de Destino" }
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem   Pergunta Portugues          Pergunta Espanhol   Pergunta Ingles           Variavel Tipo Tamanho Decimal Presel  GSC   Valid                        Var01      Def01 DefSPA1  DefEng1  Cnt01 Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"08","Roteiro Destino?","¿Procedimiento Destino?"  ,"Roteiro Destino?", "MV_CH8","C" ,3       ,0     ,0     ,"G"  ,"NaoVazio().AND.ExistCpo('SRY')","MV_PAR08",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SRY"  ,""    ,"S"  ,aHelp  ,aHelpI   ,aHelpE  ,cHelp})
/*******************************************/
 
ValidPerg(aRegs,cPerg,.T.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertSX3  ³ Autor ³ Rogerio Ribeiro      ³ Data ³ 08.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de campos no SX3                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSX3()
Local aSaveArea := GetArea()	

dbSelectArea("SX3")
dbSetOrder(2)
	
If SX3->( dbSeek("RCH_STATUS"))
	// O Valor de X3_VALID nao sera atualizado pois o status "5=Fechado"
	// sera atualizado somente pelo fechamento do periodo
	If cPaisLoc == "MEX"
		If SX3->X3_CBOX     != '0=Normal;1=Pré-fechado;2=Utilizado por outro usuário;3=Recibos já foram impressos;4=Em Processo de Fechamento;5=Fechado;6=RecTimbrado'
			RECLOCK( "SX3", .F.)
			SX3->X3_CBOX    := '0=Normal;1=Pré-fechado;2=Utilizado por outro usuário;3=Recibos já foram impressos;4=Em Processo de Fechamento;5=Fechado;6=RecTimbrado'
			SX3->X3_CBOXSPA := '0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado'
			SX3->X3_CBOXENG := '0=Standard;1=Pre-closed;2=Used by another user;3=Receipt printed;4=Being Closed;5=Closed;6=RecTimbrado'		
			SX3->( MsUnlock() )
		EndIf	
	Else
		If SX3->X3_CBOX     != '0=Normal;1=Pré-fechado;2=Utilizado por outro usuário;3=Recibos já foram impressos;4=Em Processo de Fechamento;5=Fechado'
			RECLOCK( "SX3", .F.)
			SX3->X3_CBOX    := '0=Normal;1=Pré-fechado;2=Utilizado por outro usuário;3=Recibos já foram impressos;4=Em Processo de Fechamento;5=Fechado'
			SX3->X3_CBOXSPA := '0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado'
			SX3->X3_CBOXENG := '0=Standard;1=Pre-closed;2=Used by another user;3=Receipt printed;4=Being Closed;5=Closed'		
			SX3->( MsUnlock() )
		EndIf	
	Endif
EndIf                   

If dbSeek("RCH_CRITER")
	If Alltrim(SX3->X3_VALID) != 'fValidCriter()' .OR. SX3->X3_F3 != 'CRTACU'
		RecLock("SX3",.F.)
		SX3->X3_VALID	:= 'fValidCriter()'
		SX3->X3_F3		:= 'CRTACU'     
		MsUnlock("SX3")
	EndIf
EndIf
	
If dbSeek("RCH_SEQUE")
	If Alltrim(SX3->X3_VALID) != '' .OR. SX3->X3_VISUAL != 'V'
		RecLock("SX3",.F.)
		SX3->X3_VALID	:= ''
		SX3->X3_VISUAL	:= 'V'
		MsUnlock("SX3")
	EndIf
EndIf

If cPaisLoc $ "MEX"
	If SX3->( (dbSeek("RCH_DTCORT") ) ) .And. SX3->X3_USADO # "€€€€€€€€€€€€€€ "
		Reclock( "SX3", .F.)
		SX3->X3_USADO := "€€€€€€€€€€€€€€ "
		MsUnlock()
	EndIf
EndIf

If cPaisLoc == "PER" 
	If SX3->( (dbSeek("RCG_VTRANS") ) )
		If SX3->X3_USADO # "€€€€€€€€€€€€€€ "
			Reclock( "SX3", .F.)
			SX3->X3_USADO := "€€€€€€€€€€€€€€ "
			MsUnlock()
		EndIf
	EndIf
EndIf	

dbSelectArea("SX3")
dbSetOrder(1)
RestArea(aSaveArea)	

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertSX3  ³ Autor ³ Rogerio Ribeiro      ³ Data ³ 08.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de campos no SX3                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSXB()
	Local aArea := GetArea()
	Local i
	Local cChave 
    Local aCod  := {{"2","01","01"}, {"4","01","01"}, {"4","02","03"} }
    Local aDesc := {{"2","02","02"}, {"4","01","02"}, {"4","02","04"} }
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	
	IF !(dbSeek("CRTACU"))
		Begin Transaction 
			Reclock( "SXB", .T.)
			SXB->XB_ALIAS	:= "CRTACU"
			SXB->XB_TIPO	:= "1"
			SXB->XB_SEQ		:= "01" 
			SXB->XB_COLUNA	:= "RE"
			SXB->XB_DESCRI	:= "Criterio de Acum."
			SXB->XB_DESCSPA := "Criterio de Acum."
			SXB->XB_DESCENG := "Acum. Criteria"
			SXB->XB_CONTEM	:= "RG9"
			MsUnlock()

			Reclock( "SXB", .T.)
			SXB->XB_ALIAS	:= "CRTACU"
			SXB->XB_TIPO	:= "2"
			SXB->XB_SEQ		:= "01" 
			SXB->XB_COLUNA	:= "01"
			SXB->XB_DESCRI	:= ""
			SXB->XB_DESCSPA := ""
			SXB->XB_DESCENG := ""
			SXB->XB_CONTEM	:= "fSeleCriterio()"
			MsUnlock()			
			
			Reclock( "SXB", .T.)
			SXB->XB_ALIAS	:= "CRTACU"
			SXB->XB_TIPO	:= "5"
			SXB->XB_SEQ		:= "01" 
			SXB->XB_COLUNA	:= ""
			SXB->XB_DESCRI	:= ""
			SXB->XB_DESCSPA := ""
			SXB->XB_DESCENG := ""
			SXB->XB_CONTEM	:= "''"
			MsUnlock()
		End Transaction
	Else
		If dbSeek("CRTACU501") .And. AllTrim(SXB->XB_CONTEM) # ""
			Reclock( "SXB", .F.)
				SXB->XB_CONTEM	:= "                                                            "
			MsUnlock()			
		EndIf
	EndIf   
	
	
      /*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Traducao de campos da consulta RCJ utilizada para selecao de codigo    ³
	³ de processos.															 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/ 
   	If SXB->(dbSeek("RCJ")) 
		cChave := SXB->XB_ALIAS
		// Cadastro de Processo
		If SXB->(DbSeek(cChave + "1" + "01" + "DB"))
			RecLock("SXB", .F.)	
				SXB->XB_DESCSPA := "Archivo de proceso"
				SXB->XB_DESCENG := "Proces Record"
			SXB->(MsUnlock())
		EndIf	
				
		// Codigo
		For i := 1 to 3	
			If SXB->(DbSeek(cChave + aCod[i][1] + aCod[i][2] + aCod[i][3])) 
				RecLock("SXB", .F.)	
					SXB->XB_DESCSPA := "Codigo"
					SXB->XB_DESCENG := "Code"
				SXB->(MsUnlock())
			EndIf  
		Next 
		
		// Descricao
		For i := 1 to 3
			If SXB->(DbSeek(cChave + aDesc[i][1] + aDesc[i][2] + aDesc[i][3])) 
				RecLock("SXB", .F.)	
					SXB->XB_DESCSPA := "Descripcion"
					SXB->XB_DESCENG := "Description"
				SXB->(MsUnlock())
			EndIf
		Next 
   	Endif

	RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaColsRCHSF  ³ Autor ³ Reginaldo G.R. ³ Data ³ 16.09.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria um aColsRCHSF Sem SuperFiltro                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MontaColsRCHSF(cKeySeek_,bKey,cQuery) 

Local nRCHUsadoSF			:= 0 
Local aRCHVirtGdSF			:= {} 
Local aRCHVisualGdSF		:= {} 

	If FindFunction("FwOnSpFilter") //verifica se existe a funcao do superfiltro.
   		If (FwOnSpFilter("RCH")  )	//verifica se existe filtro para "RCH"
   	       		
   	       		 SPFilterOff( { "RCH" } )  //Desativa o SUPERFILTRO   
 
	   						aColsRCHSF := RCH->( GdMontaCols(	@aHeaderRCHSF		,;  //01 -> Array com os Campos do Cabecalho da GetDados
																				@nRCHUsadoSF		,;	//02 -> Numero de Campos em Uso
																			 	@aRCHVirtGdSF		,;	//03 -> [@]Array com os Campos Virtuais
																			  	@aRCHVisualGdSF	,;	//04 -> [@]Array com os Campos Visuais
	            												              	"RCH"			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
							  												   	NIL				,; //aRCHNotFields	,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader 
							  													NIL				,; //	@aColsRCHRec	,;	//07 -> [@]Array unidimensional contendo os Recnos
																			  "RCJ"				,;	//08 -> Alias do Arquivo Pai
							 												 	cKeySeek_	,;	//09 -> Chave para o Posicionamento no Alias Filho
							   													bKey				,;	//10 -> Bloco para condicao de Loop While
							   													NIL				,;	//11 -> Bloco para Skip no Loop While
  							   													NIL				,;	//12 -> Se Havera o Elemento de Delecao no aCols 
												 			  				    NIL			  	,;	//13 -> Se cria variaveis Publicas
					  		   													NIL				,;	//14 -> Se Sera considerado o Inicializador Padrao
  							  													NIL				,;	//15 -> Lado para o inicializador padrao
		  					 													NIL				,;	//16 -> Opcional, Carregar Todos os Campos
				  			  													NIL 				,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
	  						    												cQuery			,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
	  						    												.T.				,;	//19 -> Opcional, Se deve Executar bKeySF  ( Apenas Quando TOP )
	  						    												.F.		        ,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
																				.T.             ,;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
																				NIL             ,;	// 22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
																				NIL             ,;	// 23 -> Verifica se Deve Checar se o campo eh usado
																				NIL				,;	// 24 -> Verifica se Deve Checar o nivel do usuario
																				.T.				,;	// 25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
																				NIL				,;	// 26 -> [@]Array que contera as chaves conforme recnos
																				NIL				,;	// 27 -> [@]Se devera efetuar o Lock dos Registros
																				NIL				,;	// 28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						        												NIL				,;	// 29 -> Numero maximo de Locks a ser efetuado
																				.T.				);	// 30 -> Utiliza Numeracao na GhostCol
						  														 )						// funcao em PONXFUN.PRX
					SPFilterOff( { "RCH" }, .F. )  //Reativa SUPERFILTRO
	
	    EndIf
	EndIf
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtualDelColsRCHSF ³ Autor ³Reginaldo G.R.³ Data ³ 23.09.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o  aColsRCHSF com deletado.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtualDelColsRCHSF(lDelRCH) 
    Local nPos:=0
	Local nPosRecno	:= GdfieldPos("RCH_REC_WT",oGetRCH:aHeader)	
	Local nPosRec   			:= GdfieldPos("RCH_REC_WT"	,	aHeaderRCHSF)
	Local nx:=0

	If !Empty(oGetRCH:aCols[ oGetRch:oBrowse:nAt, nPosRecno ])
			nPos := Ascan( aColsRCHSF, { |x| x[nPosRec]  == oGetRCH:aCols[ oGetRch:oBrowse:nAt, nPosRecno ] } )   
					If nPos > 0  
							aFill(aColsRCHSF[nPos],lDelRCH,Len(aHeaderRCHSF)+1)
					EndIF              
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaSix ºAutor  ³Mohanad Odeh        º Data ³  18/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria indice de ordem 2 para ordenar corretamente para gerar º±±
±±º          ³os periodos padrões                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Static Function AjustaSix()

	If !SIX->(dbSeek( "RG6"+"2") )
		RecLock( "SIX", .T., .F. )
		SIX->INDICE 	:= "RG6"
		SIX->ORDEM		:= "2"
		SIX->CHAVE		:= "RG6_FILIAL+RG6_PDPERI+RG6_SEQUE+RG6_CODIGO+RG6_NUMPAG"
		SIX->DESCRICAO	:= "Pd.Periodo + Sequencia + Ref. Periodo + Num.Pagto"
		SIX->DESCSPA	:= "Pd.Periodo + Secuencia + Ref. Period + Num.Pago"
		SIX->DESCENG	:= "Period Std. + Sequence + Ref. Period + Paym.No."
		SIX->PROPRI		:= "S"
		SIX->SHOWPESQ 	:= "N"
		SIX->( MsUnlock() )
	EndIf
		
Return   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaHlp ³ Autor ³ Fabio G.  			³ Data ³26/06/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualizacao do dicionario de dados                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA400	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHlp()

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo Nomina Ordinaria
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ

AADD(aHelpPor,'Informe o codigo do roteiro de ')
AADD(aHelpPor,' cálculo.')
AADD(aHelpSpa,'Informe el codigo del procedimiento de ')
AADD(aHelpSpa,' calculo')
AADD(aHelpEng,'Enter the calculation script code.')

PutSX1Help("P"+"CROTEIRO",aHelpPor,aHelpEng,aHelpSpa,.T.)
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//Atualiza Help do campo ESTATUS 
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ    
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AADD(aHelpPor,'Neste campo deverá ser informado'	)
AADD(aHelpPor,'o status do período. 		    '   )
AADD(aHelpPor,'Obs: Estatus "5=Fechado" só será atualizado')
AADD(aHelpPor,'somente pelo Fechamento do periodo' )
	
AADD(aHelpSpa,'En este campo se debera informar'	)
AADD(aHelpSpa,'el estatus del periodo.		    '   )
AADD(aHelpSpa,'Nota: Status "5=Cerrado" así se actualizará')
AADD(aHelpSpa,' por el Cierre del ejercicio' )
   
AADD(aHelpEng,'The Period Status must be indicated'	)
AADD(aHelpEng,' in this field.		 		    '   )
AADD(aHelpEng,'Note: Status "5=Closed" only will be updated')
AADD(aHelpEng,'only by the close of the period' )
		
PutSX1Help("P"+"RCH_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)   

//Campo codigo do periodo - RCH_PER
aHelpPor := {	"Digite um código de identificação do  " ,;
				"período seguindo o formato Ano/Mes:   " ,;
				"AAAAMM. Exemplo:                      " ,;
				"Janeiro de 2013 = 201301" }
aHelpEng := {	"Enter the identification code for the " ,;
				"period following the format Year/Month:",;
				"YYYYMM. Example:                      " ,;
				"January 2013 = 201301" }				
aHelpSpa := {	"Digite un código de identificación del" ,;
				"periodo siguiendo el formato Ano/Mes: " ,;
				"AAAAMM. Ejemplo:                      " ,;
				"Enero de 2013 = 201301" }
PutSX1Help("P"+"RCH_PER",aHelpPor,aHelpEng,aHelpSpa,.T.)   

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RCHFIL01    ³ Autor ³ Alfredo Medrano     ³ Data ³11/02/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra los periodos donde su procedimiento de calculo = 'T'³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RCHFIL01()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cFiltro	                                           	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Filtro en consulta RCHRY                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum						                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RCHFIL01() 

	Local		aArea 		:= getArea() 
	Local		cAliasRY	:= criatrab( nil, .f. )
	Local		cQuery 	:= ""
	Local 		cFiltro	:= ""
	Local 		cRoteirs	:= ""
	Local 		cNumPag	:= ""
	Local 		nPosSem := 0
	Local 		nSavRec := 0
	
	// carga SRY, donde RY_TIPO='R'
	cQuery := "SELECT RY_CALCULO  FROM " + RetSqlName("SRY")
	cQuery += " WHERE RY_TIPO = 'R' "
	cQuery += " AND RY_FILIAL	= '" + XFILIAL('SRY') + "' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)   	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasRY,.T.,.T.)
	(cAliasRY)->(dbgotop())
		While  (cAliasRY)->(!EOF())	
		
			cRoteirs += (cAliasRY)->RY_CALCULO + '|'
			( cAliasRY )-> (dbskip())
			
		EndDo	
		( cAliasRY )->(dbCloseArea())
	
	nPosSem	:= GdFieldPos("RCH_NUMPAG", oGetRCH:aHeader) //Número de pago
	nSavRec	:= oGetRCH:nAt // Línea posicionada 
	cNumPag 	:= oGetRCH:aCols[nSavRec,nPosSem] // Número pago posicionado
	//filtro a retornar		
	cFiltro := "(RCH->RCH_PROCES == '" + cProcesso +"') .AND. ( RCH->RCH_NUMPAG == '" + cNumPag +"') .AND. (RCH->RCH_ROTEIR $ ('" + cRoteirs + "'))" 
	cFiltro := "@#" + cFiltro + "@#"
	restArea(aArea)
return ( cFiltro )
