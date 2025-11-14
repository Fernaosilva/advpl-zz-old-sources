#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXWIZARD.CH"       
#INCLUDE "FWBROWSE.CH"

// tipos de conexões ao stage
#define TCPIP			"TCPIP"
#define STRTCPIP		"TCP/IP"
#define NPIPE			"NPIPE"
#define STRNPIPE		"Named PipeS"

// banco de dados homologados                                                     
#define MSSQL			"MSSQL"
#define STRMSSQL		"Microsoft SQL"
#define DB2		   		"DB2"
#define STRDB2			"IBM DB2"
#define ORACLE			"ORACLE"
#define STRORACLE		"Oracle"
#define INFORMIX		"INFORMIX"
#define STRINFORMIX		"Informix"
#define FXMATRIX 	{ {STR0030+" 1", "0", ""}, {STR0030+" 2", "", ""}, {STR0030+" 3", "", ""}, ;
					  {STR0030+" 4", "", ""}, {STR0030+" 5", "", ""} }
					

// INDICADORES ECONÔMICOS E FINANCEIROS
#define INDIC_ECON_FIN { ;
	{"00000001", STR0034}, ; //###"Ativo Total"
	{"00000002", STR0035}, ; //###"Ativo Circulante"
	{"00000003", STR0036}, ; //###"Clientes"
	{"00000004", STR0037}, ; //###"Duplicatas Descontadas"
	{"00000005", STR0038}, ; //###"Estoques"
	{"00000006", STR0039}, ; //###"Ativo Não Circulante"
	{"00000007", STR0040}, ; //###"Ativo Imobilizado"
	{"00000008", STR0041}, ; //###"Passivo Circulante"
	{"00000009", STR0042}, ; //###"Fornecedores"
	{"00000010", STR0043}, ; //###"Empréstimos e Financiamentos Curto Prazo"
	{"00000011", STR0044}, ; //###"Empréstimos e Financiamentos Longo Prazo"
	{"00000012", STR0045}, ; //###"Passivo Não Circulante"
	{"00000013", STR0046}, ; //###"Patrimônio Líquido"
	{"00000014", STR0047}, ; //###"Receita de Vendas"
	{"00000015", STR0048}, ; //###"Receita Operacional de Vendas"
	{"00000016", STR0049}, ; //###"Custo"
	{"00000017", STR0050}, ; //###"Devoluções"
	{"00000018", STR0051}, ; //###"Resultado Operacional"
	{"00000019", STR0052}, ; //###"Lucro Líquido/Lucros e Perdas"
	{"00000020", STR0053}, ; //###"Compras"
	{"00000021", STR0054}, ; //###"Impostos sobre Vendas"
	{"00000022", STR0055}, ; //###"Despesas Operacionais"
	{"00000023", STR0056}, ; //###"Receitas Financeiras"
	{"00000024", STR0057}, ; //###"Despesas Financeiras"
	{"00000025", STR0095}, ; //###"Livre"
	{"00000026", STR0095}, ; //###"Livre"
	{"00000027", STR0095}, ; //###"Livre"
	{"00000028", STR0095}, ; //###"Livre"
	{"00000029", STR0095}  ; //###"Livre"					
}                          

/*#define AREA_COM 	 "1" 
#define AREA_CONTROL "2"                      	
#define AREA_FIN 	 "3" 
#define AREA_MAT 	 "4" 
#define AREA_PROD 	 "5" 
#define AREA_RH 	 "6" 
#define AREA_PCO     "7"
*/

// Quantidade de guias de cada area para controle de navegação do Wizard
// Os valores devem ser atualizados quando houver a criação de novas guias no wizard
#define CONNSTAGE			1
#define SELAREA				1
#define MOEDA				2 
#define PARAMCOMERCIAL		1
#define PARAMCOMFINMAT		1			//Parâmetros da área comercial, finanças e materiais
#define PARAMCONTROL		2
#define PARAMMAT			1
#define PARAMRH				4
#define PARAMPCO			3
#define PARAMPROD			1


#define AREACOMFINMAT	"30"

static cTaCombo := "" // Necessário para a tela de criação de grupos de saldos.

Static aArea := ListArea() // Vetor com as áreas que podem ser selecionadas para a extração

//-------------------------------------------------------------------
/*/{Protheus.doc} cfgBIXC8
Assistente de configuração de parâmetros para os extratores de dados do Microsiga Protheus
para serem utilizados pelo Cognos

@author  BI TEAM
@version P11
@since   12/07/2010
/*/
//-------------------------------------------------------------------  
function cfgBIXC8()
	Local oWizard 	:= NIL
	
   	DEFINE WIZARD oWizard ;
		TITLE STR0012 ;										//"Configurador Extratores Business Intelligence"
		HEADER STR0013 ;									//"Extrator de dados Microsiga Protheus"
		TEXT STR0014 + CRLF + STR0015 + CRLF + STR0016 ;	//"Bem vindo ao assistente de configuração dos parâmetros necessários à extração"###"de dados do Microsiga Protheus para posterior utlização destas informações no Cognos."###"Clique em Avançar para prosseguir para a tela de parâmetros."
		PANEL

	// Não permite o usuário sair do Wizard pelo ESC.		
	oWizard:oDlg:lEscClose := .F. 

	//TO DO - Aprimorar o mecanismo de gravação ao cancelar o Wizard.
	// Valida se as informações serão gravadas ao Cancelar o processo de Configuração.
	//oWizard:oCancel:bAction := {|| ForceSave( oWizard )}
	
		// Cria o painel para informar os parâmetros de conexão com a Stage
		WzdConn( @oWizard )

		// Cria o painel para seleção das áreas para execução do extrator
		WzdSelArea( @oWizard )

		// Definição das moedas x fato
		WzdMoeda( @oWizard )  
		
   		// Definição de parâmetros da área Comercial                          
		WzdComercial( @oWizard )

   		// Definição de parâmetros da área Comercial \ Financeiro \ Materiais                         
		WzdComFinMat( @oWizard )
		
		// Definição de parâmetros da área de Controladoria
		WzdControl( @oWizard )

		// Definição de parâmetros da área de materiais.
		WzdMat( @oWizard )
		
		// Definição de parâmetros da área de produção.
		WzdProd( @oWizard )		
		
		// Definição de parâmetros da área de RH
		WzdRH( @oWizard )

		// Definição de parâmetros da área de PCO
		WzdPCO( @oWizard )

	ACTIVATE WIZARD oWizard CENTERED

	DelClassIntf() //Exclui todas classes de interface da thread
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} WzdConn
Painel para configuração dos parâmetros de conexão com a Stage.
@param oWizard	Objeto onde os componentes serão criados

@author  BI TEAM
@version P11
@since   12/07/2010
/*/
//---------------------------------------------------------------------------------
Static Function WzdConn( oWizard )	
	Local oPanel 		:= NIL  
	Local cBIXTCON 	:= AllTrim( BIXLinkProperty(,"CONNECTION") )
	Local cBIXDB		:= AllTrim( BIXLinkProperty(,"DATABASE") )
	Local cBIXSRVR	:= Padr( BIXLinkProperty(,"SERVER"), 40 )
	Local cBIXPORT	:= Padr( BIXLinkProperty(,"PORT"), 05 )
	Local cBIXALIA	:= Padr( BIXLinkProperty(,"ALIAS"), 20 )
		
	If cBIXTCON == TCPIP
		cBIXTCON := STRTCPIP
	ElseIf cBIXTCON == NPIPE
		cBIXTCON := STRNPIPE
	EndIf

	If cBIXDB == MSSQL
		cBIXDB := STRMSSQL
	ElseIf cBIXDB == DB2
		cBIXDB := STRDB2
	ElseIf cBIXDB == ORACLE
		cBIXDB := STRORACLE
	ElseIf cBIXDB == INFORMIX
		cBIXDB := STRINFORMIX
	EndIf

	// Panel 2 - Parâmetros de Conexão da Stage
	CREATE PANEL oWizard ;
		HEADER STR0127 ; 			//"Configurações de acesso a Fluig Smart Data"
		MESSAGE CRLF + STR0018 ; 	//"Informe os parâmetros para conexão com a Fluig Smart Data."
		BACK {|| .T. } ;
		NEXT {|| Iif( ValidServer( cBIXTCon, cBIXDB, cBIXSRVR, cBIXPORT, cBIXALIA ), .T., .F. ) };
		PANEL
		
		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 020, 005 SAY STR0003 OF oPanel SIZE 150, 008 PIXEL //"Tipo de Conexão ao DBAccess"
		@ 028, 005 MsCombobox cBIXTCON ITEMS { STRTCPIP, STRNPIPE } SIZE 120, 9 OF oPanel PIXEL

		@ 040, 005 SAY STR0005 OF oPanel SIZE 150, 008 PIXEL //"Tipo do Banco de Dados"
		@ 048, 005 MsCombobox cBIXDB ITEMS { STRMSSQL, STRDB2, STRORACLE, STRINFORMIX } SIZE 120, 9 OF oPanel PIXEL

		@ 060, 005 SAY STR0009 OF oPanel SIZE 150, 008 PIXEL //"Servidor DBAccess"
		@ 068, 005 MsGet cBIXSRVR OF oPanel SIZE 180, 9 PIXEL

		@ 080, 005 SAY STR0011 OF oPanel SIZE 150, 008 PIXEL //"Porta do Servidor DBAccess"
		@ 088, 005 MsGet cBIXPORT OF oPanel SIZE 50, 009 PIXEL VALID isNumeric(cBIXPORT)

		@ 100, 005 SAY STR0007 OF oPanel SIZE 150, 008 PIXEL //"Alias no DBAcess"
		@ 108, 005 MsGet cBIXALIA OF oPanel SIZE 120, 009 PIXEL
		
		
	BIXUpdParam()		
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} WzdSelArea
Painel para configuração das áreas para extração
@param oWizard	Objeto onde os componentes serão criados

@author  BI TEAM
@version P11
@since   12/07/2010
/*/
//---------------------------------------------------------------------------------
Static Function WzdSelArea( oWizard )
	Local oPanel 	:= Nil
	Local oList		:= Nil
	Local oNo 		:= LoadBitmap( GetResources(), "LBNO" )
	Local oOk 		:= LoadBitmap( GetResources(), "LBTIK" )

	//Atualiza o array com os status das áreas
	LoadArea()

	// Panel 3 - Seleção das áreas para execução do extrator
	CREATE PANEL oWizard ;
		HEADER STR0135 ; 			//"Definição das áreas para extraçao"
		MESSAGE CRLF + STR0136 ;	//"Selecione as áreas utilizadas na configuração dos extratores Protheus."
		BACK {|| .T. } ;
		NEXT {|| Iif( validArea(), (SaveSelArea(), .T.), ( ApMsgAlert(STR0137), .F.)) }; //"É necessário selecionar ao menos uma área para prosseguir com o processo de configuração."
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 010, 010 LISTBOX oList FIELDS HEADER "", STR0027, STR0138  SIZE 280, 125 OF oPanel PIXEL ; //"Código"###"Descrição da Área"
			ON DBLCLICK (aArea[oList:nAt, 1] := !aArea[oList:nAt, 1], oList:Refresh(.f.))
		oList:SetArray(aArea)
		oList:bLine := {|| {If(aArea[oList:nAt, 1], oOK, oNO), aArea[oList:nAt, 2], aArea[oList:nAt, 3]}}

	    oList:bHeaderClick := { |a, b| iif(b == 1 , MarkAllList(aArea, b),), oList:Refresh()}

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} wzdMoeda
Painel para configuração de moedas
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  BI TEAM
@version P11
@since   11/04/2011
/*/
//-------------------------------------------------------------------
Static Function WzdMoeda( oWizard )
	local oSelMoeda		:= Nil
	Local oPanel		:= Nil
	local oMarcado		:= LoadBitmap( GetResources(), "LBOK" )
	local oDesmarc		:= LoadBitmap( GetResources(), "LBNO" )
	local nCount  		:= 0
	local aMoedas		:= BIXGetMoeda()
	Local aRowsFato		:= loadFtMoeda()
	Local oCliReg		:= Nil
	Local lCliReg		:= BIXGetParam( PARM_CLIREG, "L", .F. ) // Dados do cliente na dimensão região geográfica
	Local oCompEmp		:= Nil
	Local lCompEmp		:= BIXGetParam( PARM_COMPEMP, "L", .F. ) //"Considerar o compartilhamento de tabelas entre empresas?" 
	
	// Panel 4 - Configuração de parâmetros Genéricos - Definição das moedas x fato
	CREATE PANEL oWizard ;
		HEADER STR0139;					//"Configuração de parâmetros Genéricos"
		MESSAGE STR0076 + CRLF+; 		//"Selecione as Moedas utilizadas nas fatos. "
		STR0077 + CRLF+;				//"Atenção:"
		STR0078 + CRLF+;				//"Ao utilizar mais de uma moeda para a mesma fato, a informação será replicada."
		STR0079;						//"Neste caso é obrigatório a utilização da dimensão moeda nas análises."
		BACK {|| .T. } ;
		NEXT {|| Iif(validFtMoeda(aRowsFato), ( SaveMoedas(aRowsFato),  .T. ), .F.) };
		FINISH {|| Iif(validFtMoeda(aRowsFato), ( SaveMoedas(aRowsFato), .T. ), .F.) };
		EXEC {|| aRowsFato := loadFtMoeda(), oSelMoeda:SetArray( aRowsFato ) };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		oSelMoeda := TCBrowse():New( 10, 10, 285, 125,,,, oPanel,,,,,,,,,,,,,, .T.)

		oSelMoeda:AddColumn( TCColumn():New( STR0070, {|| aRowsFato[oSelMoeda:nAt, 1]},,,, "LEFT", 025, .F., .F.,,,,,) )//"Tabela"
		oSelMoeda:AddColumn( TCColumn():New( STR0071, {|| aRowsFato[oSelMoeda:nAt, 2]},,,, "LEFT", 080, .F., .F.,,,,,) )//"Descrição"

		//Adicionando as moedas
		For nCount := 1 To Len(aMoedas)
			oSelMoeda:AddColumn(TcColumn():New(aMoedas[nCount, 2], &("{ |x, y| If(aRowsFato[oSelMoeda:nAt," + str(nCount + 2) + "], oMarcado, oDesmarc) }"), "@c", nil, nil, "CENTER", 030, .T., .T., nil, nil, nil, .T., nil))
		Next nCount

	   	//Adicionando as linhas
		oSelMoeda:SetArray( aRowsFato )

		oSelMoeda:bLDblClick   := { |x, y| iif(y > 2, aRowsFato[oSelMoeda:nAt, y] := ! aRowsFato[oSelMoeda:nAt, y],)}
		oSelMoeda:bHeaderClick := { |a, b| iif(b > 2, MarkAllList(aRowsFato, b),), oSelMoeda:Refresh()}

	// Panel 5 - Configuração de parâmetros Genéricos 
	CREATE PANEL oWizard ;
		HEADER STR0139;					//"Configuração de parâmetros Genéricos"
		MESSAGE CRLF + STR0262;			//"Estas configurações serão utilizadas por todas as áreas" 	
		BACK {|| .T. } ;
		NEXT {|| ( SaveGenerico( lCliReg, lCompEmp ), ShowNextParam( oWizard ) ), .T. };
		FINISH {|| ( SaveGenerico( lCliReg, lCompEmp ), ShowNextParam( oWizard ) ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL
		
		oPanel := oWizard:GetPanel(oWizard:nTPanel)
		
		@ 010, 010 CHECKBOX oCliReg VAR lCliReg PROMPT STR0263 OF oPanel SIZE 400, 020 PIXEL //"Indica se os dados do cliente serão considerados na dimensão região geográfica."
		
		@ 030, 010 CHECKBOX oCompEmp VAR lCompEmp PROMPT STR0268 OF oPanel SIZE 400, 020 PIXEL //"Considerar o compartilhamento de tabelas entre empresas?"
Return   


//-------------------------------------------------------------------
/*/{Protheus.doc} WzComercial
Painel para configuração dos parâmetros da área comercial
@param oWizard	Objeto onde os componentes serão criados

@author  Valdiney V GOMES
@version P11
@since   25/06/2014
/*/
//-------------------------------------------------------------------
Static Function WzdComercial( oWizard )
	Local oPanel	 	:= NIL 
	Local oBrowse 	:= NIL  
	Local aPeriod		:= LoadComercial()
	
	// Panel 6 - Configuração de parâmetros da área comercial 
	CREATE PANEL oWizard ;
		HEADER STR0222; //"Configuração de Parâmetros da Área Comercial";				
		MESSAGE CRLF + STR0223; //"Área Comercial" ;	
		BACK {|| ( ShowBackParam( oWizard, AREA_COM ) ), .T. } ;
		NEXT {|| ( SaveComercial( aPeriod ), ShowNextParam( oWizard, AREA_COM) ), .T. };
		FINISH {|| ( SaveComercial( aPeriod ) ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)   
		
		Comercial( oPanel, aPeriod )  
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} WzdComFinMat
Painel para configuração dos parâmetros genéricos da área comercial, finanças e materiais.
@param oWizard	Objeto onde os componentes serão criados

@author  Marcia Junko
@version P11
@since   10/07/2014
/*/
//-------------------------------------------------------------------
Static Function WzdComFinMat( oWizard )
	Local oPanel		:= NIL 
	Local oTxMoeda 	:= NIL
	Local oEstoque	:= Nil 
	Local lTxMoeda	:= LoadTxMoeda()  
	Local lLoadZero	:= IsLoadZero()
	
	// Panel 7 - Configuração de parâmetros genéricos da área comercial, financeiro ou materiais  
	CREATE PANEL oWizard ;
		HEADER STR0139;				//"Configuração de Parâmetros Genéricos"				
		MESSAGE CRLF + STR0233 ; 	//"Área Comercial, Financeiro e Materiais."
		BACK {|| ( ShowBackParam( oWizard, AREACOMFINMAT ) ), .T. } ;
		NEXT {|| ( PersComFinMat(lTxMoeda, lLoadZero), ShowNextParam( oWizard, AREACOMFINMAT) ), .T. };
		FINISH {|| ( PersComFinMat(lTxMoeda, lLoadZero)), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)   
		
		@ 10, 010 CHECKBOX oTxMoeda VAR lTxMoeda 	PROMPT STR0226 OF oPanel SIZE 270, 009 PIXEL //"Comercial, Financeiro, Materiais - Utiliza a taxa negociada na conversão de moeda."			
		@ 30, 010 CHECKBOX oEstoque VAR lLoadZero PROMPT STR0234 OF oPanel SIZE 270, 009 PIXEL //"Estoque Diário e Saldo Estoque Diário - Extrair produtos sem movimentação ou saldo."					
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} WzdControl
Painel para configuração dos parâmetros de Controladoria
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  BI TEAM
@version P11
@since   11/04/2011
/*/
//-------------------------------------------------------------------
Static Function WzdControl( oWizard )
	Local oPanel	 := NIL
	Local aCntResult := LoadCntResult()	//Vetor com as informações das contas de resultado*/
	Local oBrowse 	:= NIL 
 	Local aMark		:= {}
 	Local nAccount	:= 1 
 	Local lCheck		:= LoadContaBloq()

	// Panel 8 - Configuração de parâmetros da Controladoria - Definição das contas de resultado
	CREATE PANEL oWizard ;
		HEADER STR0141;					//"Configuração de Parâmetros da área Controladoria"
		MESSAGE CRLF + STR0203 ;		//"Selecione os itens que serão utilizados como Contas de Resultado."
		BACK {|| ( ShowBackParam( oWizard, AREA_CONTROL ) ), .T. } ;
		NEXT {|| ( SaveCntRes(aCntResult) ), .T. };		
		PANEL

		oPanel 		:= oWizard:GetPanel(oWizard:nTPanel)

		//-------------------------------------------------------------------
		// Monta o identificador de seleção de contas. 
		//-------------------------------------------------------------------
	 	For nAccount := 1 To Len( aCntResult )
	 		aAdd( aMark, { aCntResult[nAccount], .T. }  )
	 	Next nAccount 
	
		//-------------------------------------------------------------------
		// Monta o browse. 
		//-------------------------------------------------------------------
		DEFINE FWBROWSE oBrowse DATA TABLE ALIAS "CT1" NO CONFIG NO REPORT NO SEEK OF oPanel  
			ADD MARKCOLUMN oColumn DATA { || If( IsAccountMarked( aMark ) ,'LBOK','LBNO') } DOUBLECLICK { || MarkAccount( @aMark, @aCntResult ) } OF oBrowse
	
			ADD LEGEND DATA 'CT1_CLASSE == "1"' COLOR "RED" 	TITLE STR0188 OF oBrowse //"Sintética"
			ADD LEGEND DATA 'CT1_CLASSE == "2"' COLOR "GREEN"   TITLE STR0189 OF oBrowse //"Analítica"
				
			ADD COLUMN oColumn DATA { ||  CT1_CONTA     } TITLE STR0190 SIZE 15 OF oBrowse //"Conta"
			ADD COLUMN oColumn DATA { ||  CT1_DESC01    } TITLE STR0191 SIZE 40 OF oBrowse //"Descrição" 

		ACTIVATE FWBROWSE oBrowse
		
	// Panel 9 - Configuração de parâmetros da área Controladoria.
	CREATE PANEL oWizard ;
		HEADER STR0141 ;			//"Configuração de Parâmetros da área Controladoria"
		MESSAGE CRLF + STR0141 ; //"Configuração de Parâmetros da área Controladoria"
		BACK {|| .T.  } ;
		NEXT {|| ( SaveContaBloq( lCheck ), ShowNextParam( oWizard, AREA_CONTROL) ), .T. };
		FINISH {|| ( SaveCntRes(aCntResult), SaveContaBloq( lCheck ) ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};		
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 005, 010 CHECKBOX oRepres VAR lCheck PROMPT STR0260 OF oPanel SIZE 400, 020 PIXEL // "Indica se devem ser consideradas as Contas Bloqueadas no plano de contas."				
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} WzdMat
Painel para configuração dos parâmetros de Materiais.
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  Helio Leal
@version P11
@since   25/09/2014
/*/
//-------------------------------------------------------------------
Static Function WzdMat( oWizard )
	Local oPanel	 		:= NIL 
	Local oBrowse 		:= NIL  
	Local nPeriod			:= LoadMat()			
	Local nPeriodCartComp:= LoadMatCartComp() 		
	Local oSayCarteira 	:= Nil 
	Local oSpinCarteira 	:= Nil 
	Local oSayCartComp	:= Nil
	Local oSpinCartComp 	:= Nil
	
	// Panel 10 - Configuração de parâmetros da área comercial 
	CREATE PANEL oWizard ;
			HEADER STR0237 ; // "Configuração de Parâmetros da Área Materiais				
		MESSAGE CRLF + STR0238 ; // "Área Materiais"
		BACK {|| ( ShowBackParam( oWizard, AREA_MAT ) ), .T. } ;
		NEXT {|| ( SaveMat( nPeriod, nPeriodCartComp ), ShowNextParam( oWizard, AREA_MAT) ), .T. };
		FINISH {|| ( SaveMat( nPeriod, nPeriodCartComp ) ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)   
	
		//-------------------------------------------------------------------
		// Spin para Qualidade carteira.
		//-------------------------------------------------------------------
		oSayCarteira	:= tSay():new(5, 10, {|| STR0240 + " - " +STR0239 }, oPanel, , , , , , .T., , , 240, 15) // "Qualidade Carteira" ### "Número máximo de meses em aberto que devem ser considerados:"
		oSpinCarteira	:= tSpinBox():new(3, 255, oPanel, {|x| nPeriod := x }, 30, 13)
		oSpinCarteira:setRange(2, 120)
	   	oSpinCarteira:setStep(1)
	   	oSpinCarteira:setValue( nBIVal( nPeriod ) )
	   	
	   	//-------------------------------------------------------------------
		// Spin para Carteira de Compras.
		//-------------------------------------------------------------------
	   	oSayCartComp 	:= tSay():new(30, 10, {|| STR0241 + " - " + STR0242 }, oPanel, , , , , , .T., , , 240, 15) // Carteira de Compras ### Número máximo de meses que os pedidos de compras não recebidas devem ser considerados:"
	   	oSpinCartComp := tSpinBox():new(25, 255, oPanel, {|x| nPeriodCartComp := x }, 30, 13)
	   	oSpinCartComp:setRange(2, 120)
	   	oSpinCartComp:setStep(1)
	   	oSpinCartComp:setValue( nBIVal(nPeriodCartComp) )

Return

   
//-------------------------------------------------------------------
/*/{Protheus.doc} WzdProd
Painel para configuração dos parâmetros de Produção.
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  Tamara Clemente
@version P11
@since   06/10/2014
/*/
//-------------------------------------------------------------------
Static Function WzdProd( oWizard )
	Local oPanel	 		:= NIL 
	Local oBrowse 			:= NIL  
	Local nCusOper			:= LoadProd()			
	Local nCartMP			:= LoadCartMP()
	Local nCartPR			:= LoadCartPR()
	Local nCartMO			:= LoadCartMO()
	Local oSayOpercao 		:= Nil
	Local oSayCartMP 		:= Nil 
	Local oSayCartPR 		:= Nil
	Local oSayMOCart 		:= Nil
	Local oSpinOperacap 	:= Nil
	Local oSpinCartMP 		:= Nil
	Local oSpinCartPR 		:= Nil 
	Local oSpinMOCart 		:= Nil
	
	// Panel 11 - Configuração de parâmetros da área de produção 
	CREATE PANEL oWizard ;
			HEADER STR0246 ; // "Configuração de Parâmetros da Área Produção
		MESSAGE CRLF + STR0243 ; // "Área Produção" Tamara, alterar
		BACK {|| ( ShowBackParam( oWizard, AREA_PROD ) ), .T. } ;
		NEXT {|| ( SaveProd( nCusOper, nCartMP, nCartPR, nCartMO ), ShowNextParam( oWizard, AREA_PROD) ), .T. };
		FINISH {|| ( SaveProd( nCusOper, nCartMP, nCartPR, nCartMO ) ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)   

		oSayOperacao	:= tSay():new(5, 10, {|| STR0244 + " - " +STR0245 }, oPanel, , , , , , .T., , , 240, 15) // "Custo por Operação" ### "Número máximo de meses em aberto que devem ser considerados:"
		oSpinOperacao	:= tSpinBox():new(3, 255, oPanel, {|x| nCusOper := x }, 30, 13)
		oSpinOperacao:setRange(2, 120)
	   	oSpinOperacao:setStep(1)
	   	oSpinOperacao:setValue( nBIVal( nCusOper ) )
	   	
	   	//-------------------------------------------------------------------
		// Spin para Matéria Prima - Carteira
		//-------------------------------------------------------------------
	   	oSayCartMP := tSay():new(30, 10, {|| STR0249 + " - " + STR0250 + ": "}, oPanel, , , , , , .T., , , 240, 15) //"Matéria Prima - Carteira"###"Número máximo de meses em que os registros em aberto devem ser considerados" 
	   	oSpinCartMP := tSpinBox():new(25, 255, oPanel, {|x| nCartMP := x }, 30, 13)
	   	oSpinCartMP:setRange(2, 120)
	   	oSpinCartMP:setStep(1)
	   	oSpinCartMP:setValue( nBIVal(nCartMP) )
	
	   	//-------------------------------------------------------------------
		// Spin para Produção - Carteira
		//-------------------------------------------------------------------
	   	oSayCartPR := tSay():new(55, 10, {|| STR0251 + " - " + STR0250 + ": "}, oPanel, , , , , , .T., , , 240, 15) //"Produção - Carteira"###"Número máximo de meses em que os registros em aberto devem ser considerados" 
	   	oSpinCartPR := tSpinBox():new(47, 255, oPanel, {|x| nCartPR := x }, 30, 13)
	   	oSpinCartPR:setRange(2, 120)
	   	oSpinCartPR:setStep(1)
	   	oSpinCartPR:setValue( nBIVal(nCartPR) )   	
	
	   	//-------------------------------------------------------------------
		// Spin para Mão de Obra - Carteira
		//-------------------------------------------------------------------
	   	oSayMOCart := tSay():new(80, 10, {|| STR0252 + " - " + STR0250 + ": "}, oPanel, , , , , , .T., , , 240, 15) //"Mão de Obra - Carteira"###"Número máximo de meses em que os registros em aberto devem ser considerados" 
	   	oSpinMOCart := tSpinBox():new(69, 255, oPanel, {|x| nCartMO := x }, 30, 13)
	   	oSpinMOCart:setRange(2, 120)
	   	oSpinMOCart:setStep(1)
	   	oSpinMOCart:setValue( nBIVal(nCartMO) )   	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} WzdRH
Painel para configuração dos parâmetros de RH
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  BI TEAM
@version P11
@since   11/04/2011
/*/
//-------------------------------------------------------------------
Static Function WzdRH(oWizard)
	Local oPanel := Nil
	Local aTpCargo 	:= loadFaixa(PARM_TEMPO_CARGO)
	Local aTpCasa 	:= loadFaixa(PARM_TEMPO_CASA)
	Local aFxEtaria	:= loadFaixa(PARM_FAIXA_ETARIA)
	Local aFxSal	:= loadFaixa(PARM_FAIXA_SALARIAL, "@E 999,999,999.99", 2)

	// Panel 12 - "Configuração de parâmetros da área Recursos Humanos" - Faixas para tempo de cargo
	CREATE PANEL oWizard ;
		HEADER STR0142 ;			//"Configuração de Parâmetros da área Recursos Humanos"
		MESSAGE CRLF + STR0204 ;	//"Informe os dados utilizados pelo extrator para classificar as informações da área de RH."
		BACK {|| (ShowBackParam( oWizard, AREA_RH )), .T. } ;
		NEXT {|| Iif( ValidFaixa( aTpCargo ), ( SaveFaixa(aTpCargo, PARM_TEMPO_CARGO), .T.) , .F.) };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)
		ListFaixa(oPanel, aTpCargo, , , STR0023) //"Faixas para Tempo de Cargo"

	// Panel 13 - Configuração de parâmetros da área Recursos Humanos - Faixas para tempo de casa
	CREATE PANEL oWizard ;
		HEADER STR0142 ;			//"Configuração de Parâmetros da área Recursos Humanos"
		MESSAGE CRLF + STR0204 ;	//"Informe os dados utilizados pelo extrator para classificar as informações da área de RH."
		BACK {|| .T. } ;
		NEXT {|| Iif( validFaixa( aTpCasa ), ( SaveFaixa(aTpCasa, PARM_TEMPO_CASA), .T.), .F.) };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)
		ListFaixa(oPanel, aTpCasa, , , STR0025) //"Faixas para Tempo de Casa"

	// Panel 14 - Configuração de parâmetros da área Recursos Humanos - Faixas etárias
	CREATE PANEL oWizard ;
		HEADER STR0142 ;			//"Configuração de Parâmetros da área Recursos Humanos"
		MESSAGE CRLF + STR0204 ;	//"Informe os dados utilizados pelo extrator para classificar as informações da área de RH."
		BACK {|| .T. } ;
		NEXT {|| Iif( validFaixa( aFxEtaria ), ( SaveFaixa(aFxEtaria, PARM_FAIXA_ETARIA), .T.), .F.) };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)
		ListFaixa(oPanel, aFxEtaria, , , STR0026) //"Faixas etárias"

	// Panel 15 - Configuração de parâmetros da área Recursos Humanos - Faixa Salarial
	CREATE PANEL oWizard ;
		HEADER STR0142 ;			//"Configuração de Parâmetros da área Recursos Humanos"
		MESSAGE CRLF + STR0204 ;	//"Informe os dados utilizados pelo extrator para classificar as informações da área de RH."
		BACK {|| .T. } ;
		NEXT {||  Iif( validFaixa( aFxSal ), ( SaveFaixa(aFxSal, PARM_FAIXA_SALARIAL, 2), ShowNextParam( oWizard, AREA_RH ), .T.), .F.) };
		FINISH {|| Iif( validFaixa( aFxSal ), ( SaveFaixa(aFxSal, PARM_FAIXA_SALARIAL, 2), ShowNextParam( oWizard, AREA_RH ), .T.), .F.) } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)
		ListFaixa(oPanel, aFxSal, "@E 999,999,999.99", 2, STR0067) //"Faixa Salarial"
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} WzdPCO
Painel para configuração dos parâmetros do PCO
@param oWizard	Objeto onde os componentes serão criados

@protected
@author  BI TEAM
@version P11
@since   11/04/2011
/*/
//-------------------------------------------------------------------
Static Function WzdPCO(oWizard)
	Local oPanel 	:= Nil
	Local oListTps 	:= Nil
	Local oListEsc 	:= Nil
	Local oCombo    := Nil
	Local oVisGer	:= Nil
	Local oCheck	:= Nil
	Local oData		:= Nil
	local oMarcado	:= LoadBitmap( GetResources(), "LBOK" )
	local oDesmarc	:= LoadBitmap( GetResources(), "LBNO" )
	Local lCheck	:= .T. 									// Define se a fato de Visões Gerenciais será gerada sem dados
	Local aInfos    := BIXLoadParam( PARM_GRPSLD , , .T.) 	// Vetor com os grupos de saldos armazenados na tabela HJK
	Local aTpsEsq   := RetTpsSlds( aInfos , .F. ) 			// Vetor com os tipos de saldos
	Local aItens    := RetGrupos( aInfos )					// Vetor com os grupos de saldo
	Local aRowVis	:= LoadVisGer(@lCheck) 					// Vetor com as informações das visões gerenciais
	Local dDataAcum := LoadDtAcum()							// Data de acúmulo dos lançamentos
	Local aTpsDir   := {} 									// Vetor com os tipos de saldo selecionados para a criação do grupo de saldo
	Local aValids	:= {}									// Vetor de validação dos grupos de saldo
	Local cCombo  	:= "" 									// Texto apresentado no combobox
	Local nTpsEsq	:= 1
	Local nTpsDir 	:= 1

	If Len(aItens) <> 0
		cCombo := aItens[1]
	EndIf

	// Panel 16 - Configuração de parâmetros da área PCO - Configuração de Grupos de Saldos
	CREATE PANEL oWizard ;
		HEADER STR0143 ;			//"Configuração de parâmetros da área PCO"
		MESSAGE CRLF + STR0205 ;	//"Informe os dados dos Grupos de Saldos"
		BACK {|| (ShowBackParam( oWizard, AREA_PCO )), .T. } ;
		NEXT {|| .T. };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 005, 015 SAY STR0106 OF oPanel SIZE 80, 10 PIXEL //"Grupos de Saldo"
		@ 016, 015 COMBOBOX oCombo VAR cCombo ITEMS aItens SIZE 100, 020 OF oPanel ;
			ON CHANGE ( UpdLists(@oCombo , RetTpsSlds() , @oListEsc , @cCombo, @oListTps) ) PIXEL

		DEFINE SBUTTON FROM 005, 150 TYPE 4 ENABLE ACTION  RetGrpSld(@aItens , @oCombo, @cCombo, @aValids ) OF oPanel ONSTOP STR0092 // "Adicionar"
		@ 006, 185 SAY STR0108 OF oPanel SIZE 100, 10 PIXEL //"Adicionar novo Grupo de Saldo"

		DEFINE SBUTTON FROM 015, 150 TYPE 3 ENABLE ACTION  delInfo(@oCombo , @aItens, @cCombo, @aValids ) OF oPanel ONSTOP STR0093 // "Remover"
		@ 016, 185 SAY STR0109 OF oPanel SIZE 100, 10 PIXEL //"Excluir Grupo de Saldo"

		DEFINE SBUTTON FROM 025, 150 TYPE 1 ENABLE ACTION  saveInfo(@oCombo , @oListEsc, aInfos , oListEsc:aItems ) OF oPanel ONSTOP STR0107 // "Confirmar"
		@ 026, 185 SAY STR0110 OF oPanel SIZE 100, 10 PIXEL //"Confirmar a gravação?"

		@ 045, 015 SAY STR0104 OF oPanel SIZE 100, 10 PIXEL //"Tipos de Saldo disponíveis:"
		@ 045, 175 SAY STR0105 OF oPanel SIZE 100, 10 PIXEL //"Tipos de saldo utilizados neste grupo:"

		@ 055, 015 LISTBOX oListTps VAR nTpsEsq ITEMS aTpsEsq SIZE 110, 80  OF oPanel PIXEL
		@ 055, 175 LISTBOX oListEsc VAR nTpsDir ITEMS aTpsDir SIZE 110, 80  OF oPanel PIXEL

	    @ 060, 130 BUTTON oBut1 PROMPT "<<" SIZE 40, 10 PIXEL OF oPanel ACTION ( moveTpSld("2", .T., @oListTps, @oListEsc, @aTpsEsq, @aTpsDir) )
	    @ 070, 130 BUTTON oBut2 PROMPT "<" SIZE 40, 10 PIXEL OF oPanel ACTION ( moveTpSld("2", .F., @oListTps, @oListEsc, @aTpsEsq, @aTpsDir) )
	    @ 080, 130 BUTTON oBut3 PROMPT ">" SIZE 40, 10 PIXEL OF oPanel ACTION ( moveTpSld("1", .F., @oListTps, @oListEsc, @aTpsEsq, @aTpsDir) )
	    @ 090, 130 BUTTON oBut4 PROMPT ">>" SIZE 40, 10 PIXEL OF oPanel ACTION ( moveTpSld("1", .T., @oListTps, @oListEsc, @aTpsEsq, @aTpsDir ) )

		If Len(aItens) <> 0
			updLists(@oCombo , RetTpsSlds() , @oListEsc , @cCombo, @oListTps)
		EndIf

	// Panel 17 - Configuração de parâmetros da área PCO - Configuração de Visões Gerenciais
	CREATE PANEL oWizard ;
		HEADER STR0143 ;			//"Configuração de parâmetros da área PCO"
		MESSAGE CRLF + STR0206 ;	//"Selecione as visões gerenciais que serão utilizadas."
		BACK {|| .T. } ;
		NEXT {|| SaveVisGer(aRowVis, lCheck), .T. };
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 05, 10 SAY STR0099 OF oPanel SIZE 150, 10 PIXEL //"Selecione as visões gerenciais desejadas:"

		oVisGer	:= TCBrowse():New( 20, 10, 280, 90,,,, oPanel,,,,,,,,,,,,,, .T.)

		oVisGer:AddColumn( TcColumn():New( ""      , &("{ |x, y| If( Len(aRowVis) > 0 .And. aRowVis[oVisGer:nAt, 1], oMarcado, oDesmarc) }"), "@c", nil, nil, "CENTER",	0015, .T., .T., nil, nil, nil, .T., nil) )
		oVisGer:AddColumn( TCColumn():New( STR0027 , {|| If ( Len(aRowVis) > 0, aRowVis[oVisGer:nAt, 2], nil ) },,,,"CENTER", 0025, .F., .F.,,,,,) ) //"Código"
		oVisGer:AddColumn( TCColumn():New( STR0071 , {|| If ( Len(aRowVis) > 0, aRowVis[oVisGer:nAt, 3], nil ) },,,,"LEFT"  , 0075, .F., .F.,,,,,) ) //"Descrição"

		oVisGer:SetArray( aRowVis )

		oVisGer:bLDblClick   := { |x, y| iif(y == 1 , If ( Len(aRowVis) > 0, aRowVis[oVisGer:nAt, y] := ! aRowVis[oVisGer:nAt, y], nil ) , nil ) }
		oVisGer:bHeaderClick := { |a, b| iif(b == 1 , If ( Len(aRowVis) > 0, MarkAllList(aRowVis, b), nil ), nil ), oVisGer:Refresh() }


		If lCheck
			oVisGer:lCanGotFocus := .F.
		EndIf

		@ 120, 007 CHECKBOX oCheck VAR lCheck PROMPT STR0124 OF oPanel SIZE 290, 010 PIXEL ;
			ON CHANGE (lCheck := lCheck, ClearBrow(@oVisGer, lCheck, @aRowVis)) //"Com este campo marcado, a fato 'Visões Gerenciais' - PCO - será executada mas não irá trazer nenhum registro."

	// Panel 18 - Configuração de parâmetros da área PCO - Parâmetro para acumulo dos lançamentos
	CREATE PANEL oWizard ;
		HEADER STR0143 ;			//"Configuração de parâmetros da área PCO"
		MESSAGE CRLF + STR0207 ;	//"Informe o período para acúmulo dos lançamentos."
		BACK {|| .T. } ;
		NEXT {|| ( SaveDtAcum( dDataAcum ), ShowNextParam( oWizard, AREA_PCO ) ), .T. };
		FINISH {|| SaveDtAcum( dDataAcum ), .T. } ;
		EXEC {|| ShowFinish( @oWizard )};
		PANEL

		oPanel := oWizard:GetPanel(oWizard:nTPanel)

		@ 050, 095 SAY STR0119 OF oPanel SIZE 200 ,8 PIXEL //"Considerar lançamentos até a seguinte data: "
		@ 060, 030 SAY STR0121 + " - " + STR0122 OF oPanel SIZE 300, 8 PIXEL //"(Informação pertinente às fatos de PCO"###"PCO Lançamentos Operacionais e PCO Visão Gerencial)"
		@ 070, 110 MSGET oData VAR dDataAcum SIZE 070, 008 F3 "" OF oPanel VALID .T. PIXEL HASBUTTON

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ListFaixa
Painel para configuração de faixas de valores
@param oPanel	Painel onde os componentes serão criados
@param aFaixas 	Vetor com as informações das faixas
@param cPicture	Picture a ser utilizada
@param nDec		Qtde de decimais a ser utilizada
@param cTexto	Texto para identificação do tipo de faixa

@protected
@author  BI TEAM
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Static function ListFaixa(oPanel, aFaixas, cPicture, nDec, cTexto)
	Local oBrowse 	:= Nil

	Default cPicture := "@E 99"
	Default nDec := 0

	@ 005, 010 SAY cTexto OF oPanel SIZE 150, 010 PIXEL

	// Cria Browse
	oBrowse := TCBrowse():New( 15, 10, 285, 120,,,, oPanel,,,,,,,,,,,,,, .T.)

	// Adiciona colunas no Browse
	oBrowse:AddColumn( TCColumn():New( STR0030, {|| iif( Len(aFaixas) > 0, aFaixas[oBrowse:nAt, 1], "" )},,,, "LEFT", 060, .F., .F.,,,,,) ) //"Faixa"
	oBrowse:AddColumn( TCColumn():New( STR0031, {|| iif( Len(aFaixas) > 0, aFaixas[oBrowse:nAt, 2], "" )},,,, "RIGHT", 100, .F., .F.,,,,,) ) //"Valor Inicial"
	oBrowse:AddColumn( TCColumn():New( STR0032, {|| iif( Len(aFaixas) > 0, aFaixas[oBrowse:nAt, 3], "" )},,,, "RIGHT", 100, .F., .T.,,,,,) ) //"Valor Final"

   	//Adicionando as linhas
	oBrowse:SetArray( aFaixas )

	// Evento de duplo click na celula
	oBrowse:blDblClick := {|| BIXEditCBCell( oBrowse, aFaixas, cPicture, Nil, {||updFx(aFaixas, oBrowse, cPicture)}, "N", nDec )}

Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ListaArea
Gera a relação de áreas disponíveis para extração.

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014         	
@return aRet	Vetor com a relação de áreas de extração
/*/
//---------------------------------------------------------------------------------
Static Function ListArea()
	Local aArea	:= BIXAreas() 
	Local aRet 	:= {}
	Local nI	:= 0    

	For nI := 1 To Len(aArea)
		AAdd(aRet, { .F., aArea[nI][1], aArea[nI][3]})
	Next
Return aRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} adjustSpaces
Essa funcao ira ajustar o valor de um determinado campo com o máximo
de caracteres que ele poderá conter. Isso é necessário para campso
de tela MsGet. Será adicionado espaços em branco ao final do valor
até a quantidade de caracteres máxima.
@param cValue	Valor a ser "ajustado"
@param nQtde	Quantidade máxima de caracteres

@protected
@author  BI TEAM
@version P11
@since   12/07/2010
@return cValue	Valor "ajustado"
/*/
//---------------------------------------------------------------------------------
Static Function adjustSpaces(cValue, nQtde)
	If Len(cValue) < nQtde
		cValue := PadR(cValue, nQtde)
	Else
		cValue := Right(cValue, nQtde)
	EndIf
Return cValue


//---------------------------------------------------------------------------------
/*/{Protheus.doc} ValidServer
Função para validar o preenchimento dos parâmetros para conexão
com a Stage.
@param cBIXTCon	Tipo de conexão ao DBAccess
@param cBIXDB	Tipo do Banco de Dados
@param cBIXSRVR	Servidor DBAccess
@param cBIXPORT	Porta do servidor DBAccess
@param cBIXALIA	Alias no DBAccess

@protected
@author  BI TEAM
@version P11
@since   12/07/2010
@return Retorna se os dados foram preenchidos corretamente e se foi
	possivel a conexão com o servidor
/*/
//---------------------------------------------------------------------------------
static function ValidServer( cBIXTCon, cBIXDB, cBIXSRVR, cBIXPORT, cBIXALIA )
	If Empty(cBIXTCON)
		ApMsgStop(STR0001 + ": " + STR0003) //"Campo obrigatório"###"Tipo de Conexão ao DBAccess"
		Return .F.
	EndIf

	If Empty(cBIXDB)
		ApMsgStop(STR0001 + ": " + STR0005) //"Campo obrigatório"###"Tipo do Banco de Dados"
		Return .F.
	EndIf

	If Empty(cBIXSRVR)
		ApMsgStop(STR0001 + ": " + STR0009) //"Campo obrigatório"###"Servidor DBAccess"
		Return .F.
	EndIf

	If Empty(cBIXPORT)
		ApMsgStop(STR0001 + ": " + STR0011) //"Campo obrigatório"###"Porta do Servidor DBAccess"
		Return .F.
	EndIf

	If Empty(cBIXALIA)
		ApMsgStop(STR0001 + ": " + STR0007) //"Campo obrigatório"###"Alias no DBAcess"
		Return .F.
	EndIf
Return SaveConn( cBIXTCon, cBIXDB, cBIXSRVR, cBIXPORT, cBIXALIA )

//-------------------------------------------------------------------
/*/{Protheus.doc} saveParameter
Essa funcao ira atualizar ou criar um parâmetro no cadastro SX6
@param	cParmName	Nome do parâmetro
@param	cParmType	Tipo do parâmetro
@param	cParmOwner	Proprietário do parâmetro (S=Microsiga ou outros)
@param	cParmDescr	Descrição do parâmemtro
@param	cParmValue	Valor do parâmetro

@protected
@author  BI TEAM
@version P11
@since   15/07/2010
/*/
//-------------------------------------------------------------------
Static Function saveParameter(cParmName, cParmType, cParmOwner, cParmDescr, cParmValue)

	DBSelectArea("SX6")
	SX6->( DBSetOrder(1) )
	SX6->( DBSeek( Replicate(" ", FWSizeFilial()) + cParmName) )

	If SX6->( EoF() )
		RecLock( "SX6", .T. )
		SX6->X6_VAR	 := cParmName
		SX6->X6_FIL  := Replicate(" ", FWSizeFilial())
	Else
		RecLock( "SX6", .F. )
	EndIf

	SX6->X6_TIPO    := cParmType
	SX6->X6_PROPRI  := cParmOwner
	SX6->X6_DESCRIC := cParmDescr
	SX6->X6_DSCSPA 	:= cParmDescr
	SX6->X6_DSCENG  := cParmDescr
	SX6->X6_CONTEUD := cParmValue
	SX6->X6_CONTSPA := cParmValue
	SX6->X6_CONTENG := cParmValue 

	MsUnLock()
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXGetFaixas
Função que retorna os parâmetros que podem ser configurados pelo Wizard.

@protected
@author  BI TEAM
@version P11
@since   15/07/2010
@return Vetor com os parâmetros disponíveis para configuração
/*/
//---------------------------------------------------------------------------------
function BIXGetFaixas()
	Local aRet := {}
	
	Aadd(aRet, {PARM_FAIXA_SALARIAL	, STR0067, STR0068}) 				//"Faixas Salariais"###"Informe as faixas salariais separadas por ponto e virgula (vírgula como separador decimal), por exemplo: 0,00;20,00;40,10;60,00"
	Aadd(aRet, {PARM_FAIXA_ETARIA	, STR0026, STR0058}) 				//"Faixas etárias"###"Informe as faixas etárias separando as idades por ponto e virgula, por exemplo: 0;20;40;60"
	Aadd(aRet, {PARM_TEMPO_CARGO	, STR0023, STR0059}) 				//"Faixa para Tempo de Cargo"###"Informe as faixas de tempo em anos separando os valores por ponto e vírgula. Exemplo: 0;2;4;10;20"
	Aadd(aRet, {PARM_TEMPO_CASA		, STR0025, STR0059}) 				//"Faixa para Tempo de Casa"###"Informe as faixas de tempo em anos separando os valores por ponto e vírgula. Exemplo: 0;2;4;10;20"
	Aadd(aRet, {PARM_START			, STR0060, STR0061}) 				//"Inicio da Extração"###"Data/Hora em que foi iniciada a extração. (YYYYMMDD HHNNSS)"
	Aadd(aRet, {PARM_FINISH			, STR0062, STR0063}) 				//"Fim da Extração"###"Data/Hora em que foi finalizada a extração. (YYYYMMDD HHNNSS)"
	Aadd(aRet, {PARM_STATUS			, STR0064, STR0065}) 				//"Estado da Extração"###"Indica que o processo não foi iniciado. RUNNING : Indica que o processo de extração foi iniciado. STOPPED : Indica que o processo de extração foi interrompido pelo usuário. ERROR : Indica que o processo de extração foi interrompido por erro."
	Aadd(aRet, {PARM_MOEDA			, STR0080, STR0080}) 				//"Moedas"###"Moedas"
	Aadd(aRet, {PARM_CTB_CG			, STR0083, STR0083}) 				//"Contas Gerenciais"###"Contas Gerenciais"
	Aadd(aRet, {PARM_CTB_LIVRO		, STR0084, STR0084}) 				//"Livro Contabil"###"Livro Contabil"
	Aadd(aRet, {PARM_LINPRO			, STR0085, STR0086}) 				//"Linha de produto"###"Indica a linha de produto (D, L, P ou R). "
	Aadd(aRet, {PARM_ISTCIA			, STR0087, STR0088}) 				//"Instância"###"Indica a instância de instalação"
	Aadd(aRet, {PARM_CNTRESULT		, STR0089, STR0090}) 				//"Contas de Resultado"###"Indica as contas contábeis de resultado"
	Aadd(aRet, {PARM_CNTRESUL		, STR0089, STR0090}) 				//"Contas de Resultado"###"Indica as contas contábeis de resultado"
	Aadd(aRet, {PARM_VISGER			, STR0100, STR0101}) 				//"Visão Gerencial"###"Visões gerenciais que serão utilizadas"
	Aadd(aRet, {PARM_DATAACUM		, STR0102, STR0103}) 				//"Data Acumulado"###"A partir desta data, os valores serão acumulados na visão gerencial."
	Aadd(aRet, {PARM_GRPSLD         , STR0106, STR0123}) 				//"Grupos de Saldos"###"Vinculos entre tipos de saldo e grupos de saldos."
	Aadd(aRet, {PARM_AREAS			, STR0144, STR0145}) 				//"Áreas"###"Indica as áreas que serão utilizadas na extração"  
	Aadd(aRet, {PARM_PERVENDA		, STR0224, STR0225}) 				//"Carteira de Vendas"###"Número máximo de meses que os pedidos de venda em aberto devem ser considerados"
	Aadd(aRet, {PARM_TXMOEDA		, STR0227, STR0227})  				//Define a utilização da taxa negociada na conversão de moeda.
	Aadd(aRet, {PARM_PERENTVE		, STR0228, STR0229})  				//"Entregas de Vendas"###"Número máximo de meses que os pedidos de venda liberados devem ser considerados"
	Aadd(aRet, {PARM_DBTYPE			, STR0231, STR0232})  				//"Tipo de Banco de Dados"###"Indica a tecnologia de banco de dados utilizado para o banco BIDW (M, D, O, I)"
	Aadd(aRet, {PARM_CARTQUALI		, STR0240, STR0239}) 				//"Qualidade Carteira"###"Número máximo de meses em aberto que devem ser considerados:"
	Aadd(aRet, {PARM_CARTCOMPR		, STR0241, STR0242}) 				//"Carteira de Compras"###"Número máximo de meses que os pedidos de compras não recebidas devem ser considerados:"},;
	Aadd(aRet, {PARM_NOZERO			, STR0235, STR0236})   				//"Estoque"###"Indica se produtos sem saldo ou movimentação de estoque devem ser considerados nas extrações diárias de estoque."
	Aadd(aRet, {PARM_CUSTOPER		, STR0244, STR0245})  				//"Custo por Operação"###Número máximo de meses que as operações não finalizadas devem ser consideradas"
	Aadd(aRet, {PARM_REPRES			, STR0247, STR0248})   				//"Dados do representante"###"Indica se o representante será obtido através do cadastro do cliente, ao invés dos dados da nota/pedido."
	Aadd(aRet, {PARM_CARTMP			, STR0249, STR0250})				//"Matéria Prima - Carteira"###"Número máximo de meses em que os registro em aberto devem ser considerados"
	Aadd(aRet, {PARM_CARTPR			, STR0251, STR0250})				//"Produção - Carteira"###"Número máximo de meses em que os registro em aberto devem ser considerados"
	Aadd(aRet, {PARM_CARTMO			, STR0252, STR0250})				//"Mão de Obra - Carteira"###"Número máximo de meses em que os registro em aberto devem ser considerados"	
	Aadd(aRet, {PARM_TESDUP 		, STR0253, STR0254+". "+STR0259})	//"Faturamento"###"Considerar notas em que a TES gera duplicata"###"Opções: 1 - Sim, 2 - Não, 3 - Ambos"
	Aadd(aRet, {PARM_TESEST			, STR0253, STR0255+". "+STR0259})	//"Faturamento"###"Considerar notas em que a TES movimenta o estoque"###"Opções: 1 - Sim, 2 - Não, 3 - Ambos"
	Aadd(aRet, {PARM_CONTBL			, STR0141, STR0260}) 				//"Configuração de Parâmetros da área Controladoria"###"Indica se deve ser consideradas as Contas Bloqueadas no plano de contas."	
	Aadd(aRet, {PARM_CLIREG			, STR0261, STR0263})  				//"Genérico"###"Indica se os dados do cliente serão considerados na dimensão região geográfica."
	Aadd(aRet, {PARM_DEVVENDA		, STR0264, STR0265})  				//"Devolução de Vendas"###"Considerar documentos de entrada do tipo devolução com cliente diferente do documento de saída."
	Aadd(aRet, {PARM_COMPEMP		, STR0261, STR0268})  				//"Genérico"###"Considerar o compartilhamento de tabelas entre empresas?"
return aRet
	
//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXGetIndicadores
Função que retorna a lista de indicadores financeiros e econômicos

@protected
@author  BI TEAM
@version P11
@since   15/07/2010
@return Vetor com a lista dos indicadores
/*/
//---------------------------------------------------------------------------------
Function BIXGetIndicadores()
Return INDIC_ECON_FIN

//---------------------------------------------------------------------------------
/*/{Protheus.doc} SaveConn
Funcao para verificar uma conexão com um servidor dbAccess e salvar os dados de conexão.
@param cBIXTCon	Tipo de conexão ao DBAccess
@param cBIXDB	Tipo do Banco de Dados
@param cBIXSRVR	Servidor DBAccess
@param cBIXPORT	Porta do servidor DBAccess
@param cBIXALIA	Alias no DBAccess

@protected
@author  BI TEAM
@version P11
@since   15/07/2010
@return lRet	Se é um Servidor DBAccess valido (.T.) ou não (.F.)
/*/
//---------------------------------------------------------------------------------
Static Function SaveConn( cBIXTCon, cBIXDB, cBIXSRVR, cBIXPORT, cBIXALIA )
	Local cDbType 		:= ""
	Local cDbTcCon 		:= ""
	Local nConn 		:= -1
	Local nResp 		:= 0
	Local oSocket 		:= tSocketClient():New()

	If cBIXTCON == STRTCPIP
		cDbTcCon := TCPIP
	ElseIf cBIXTCON == STRNPIPE
		cDbTcCon := NPIPE
	EndIf

	If cBIXDB == STRMSSQL
		cDbType := MSSQL
	ElseIf cBIXDB == STRDB2
		cDbType := DB2
	ElseIf cBIXDB == STRORACLE
		cDbType := ORACLE
	ElseIf cBIXDB == STRINFORMIX
		cDbType := INFORMIX
	EndIf

	//Testa server/port utilizando socket
	nResp := oSocket:Connect( nBIVal(cBIXPORT), AllTrim(cBIXSRVR), 1000 )

	If oSocket:isConnected()
		oSocket:closeConnection()
	EndIf

	If ( nResp == 0 )
		nConn := TCLINK( "@!!@" + AllTrim(cDbType) + "/" + AllTrim(cBIXALIA), AllTrim(cBIXSRVR), nBIVal(cBIXPORT) )

		If nConn >= 0
			TCUnlink( nConn ) //Fecha a conexão com a Stage
			ApMsgInfo(STR0024) //"Conexão com o Servidor DBAccess com sucesso"

			//-------------------------------------------------------------------
			// Grava as propriedades da Fluig Smart Data. 
			//-------------------------------------------------------------------	
			BIXLinkRecord(, cDbTcCon, cDbType, cBIXSRVR, cBIXPORT, cBIXALIA )

			//-------------------------------------------------------------------
			// Grava o tipo de banco de dados utilizado pelo DW. 
			//-------------------------------------------------------------------	
		   	If Empty( BIXLoadParam(PARM_DBTYPE, , .T., .T.) )
		   		BIXSaveDBParam(cDbType)
		  	EndIf

			//-------------------------------------------------------------------
			// Grava o parãmetro de linha de produto na Fluig Smart Data. 
			//-------------------------------------------------------------------			  	
		  	BIXSaveParam(PARM_LINPRO, LINHA_PRODUTO)		  		
			Return .T.
		Else
			ApMsgStop(STR0020, STR0021) //"Conexão com o Servidor DBAccess falhou."###"Atenção: Conexão falhou"
			Return .F.
		EndIf
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} isNumeric
Funcao para verificar que uma string contém somente números
@param xValue	Conteúdo que será validado

@protected
@author  BI TEAM
@version P11
@since   15/07/2010
@parm	cValue, string, valor a ser verificado
@return lógico, se é (.T.) ou não (.F.) numérico
/*/
//-------------------------------------------------------------------
Static Function isNumeric(xValue)
	If !( valtype(xValue) == "N" )
		If !lBIIsDigit( xValue, .T. )
			ApMsgStop(STR0019) //"Campo não é numérico"
			Return .F.
		EndIf
	EndIf
Return .T.

//---------------------------------------------------------------------------------
/*/{Protheus.doc} loadArea
Atualiza as áreas que foram selecionadas conforme armazenado na tabela HJK

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
/*/
//---------------------------------------------------------------------------------
static function loadArea()
	local aLoadArea		:= BIXLoadParam(PARM_AREAS)
	local aAreaValue	:= {}
	local nI			:= 0
	
	If valtype(aLoadArea) == "A"
		aAreaValue := StrTokArr( aLoadArea[3], ";" )
	
		// marca as áreas gravadas na tabela de parâmetros
		For nI := 1 To Len(aAreaValue)
			aArea[ Val(aAreaValue[nI])][1] := .T.
		Next
	EndIf
return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} validArea
Valida valores inconsistentes nas moedas para as fatos.

@protected
@author  BI TEAM
@version P11
@since   16/12/2010
@return Se .T., pelo menos uma área foi selecionada
/*/
//---------------------------------------------------------------------------------
Static Function validArea()
	Local nInd 	:= 0

	For nInd := 1 To Len(aArea)
		If aArea[nInd][1]
			Return .T.
		EndIf
	Next
Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveSelArea
Função para gravar as áreas selecionadas para extração

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
@return Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
Static Function SaveSelArea()
	Local nConID 	:= 0
	Local nI	 	:= 0
	Local cSelArea 	:= "" //Áreas selecionadas

	cSelArea := ""
	For nI := 1 to Len(aArea)
		If aArea[nI][1]
			If Len(cSelArea) > 0
				cSelArea += ";"
			EndIf
			cSelArea += aArea[nI][2]
		EndIf
	Next

	nConID	:= BIXLinkStage()

	If nConID > 0
		BIXSaveParam(PARM_AREAS, cSelArea)
		BIXUnLinkStage()
	Else
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
		Return .F.
	EndIf
Return .T.

//---------------------------------------------------------------------------------
/*/{Protheus.doc} MarkAllList
Marca/Desmarca todas as ocorrências da lista
@param aLista	Vetor com as informações a serem marcadas
@param nPos		Posição do array que está selecionado

@protected
@author  BI TEAM
@version P11
@since   12/04/2011
/*/
//---------------------------------------------------------------------------------
Static Function MarkAllList(aLista, nPos)
	Local lMark := .F.

    aEval(aLista, {|x| iif(!x[nPos], lMark := .T.,)  })
    aEval(aLista, {|x, i| aLista[i, nPos] := lMark })
Return .T.

//---------------------------------------------------------------------------------
/*/{Protheus.doc} loadFtMoeda
Carrega as Fatos com as moedas armazenadas na tabela de parâmetros HJK

@protected
@author  BI TEAM
@version P11
@since   11/04/2011
@return aRowsFato	Vetor com as informações das moedas por fato
/*/
//---------------------------------------------------------------------------------
static function loadFtMoeda()
	local nCount  	:= 0
	local nMoeda	:= 0
	local cMoeda	:= 0
	local cFatMoeda	:= ""
	local aMoedas	:= BIXGetMoeda()
	local aFatos 	:= BIXGetFato()
	local aRegFato	:= {}
	local aSavedMoe	:= {}
	local aRowsFato	:= {}
	local lFisrtTime:= .F.
	local nPos		:= 0

	If BIXLinkStage() > 0
		aSavedMoe	:= BIXGetAParam(PARM_MOEDA)
		lFisrtTime	:= Len(aSavedMoe) == 0

		//Criando as linhas de valores
		For nCount := 1 To Len(aFatos)
		   	aRegFato := {}
			AAdd(aRegFato, aFatos[nCount, 1])
			AAdd(aRegFato, aFatos[nCount, 3])
			For nMoeda := 1 To Len(aMoedas)
				If lFisrtTime
					If nMoeda == 1
						AAdd(aRegFato, .T.)
					Else
						AAdd(aRegFato, .F.)
					Endif
				Else
					nPos := AScan(aSavedMoe, {|x| x[5] == aFatos[nCount, 1]})
					If nPos > 0
						cFatMoeda := ";" + Alltrim(aSavedMoe[nPos][3]) + ";"
					Else
						cFatMoeda := ""
					EndIf
					cMoeda := ";" + Alltrim(Str(aMoedas[nMoeda, 1])) + ";"

					If cMoeda $ cFatMoeda
						AAdd(aRegFato, .T.)
					Else
						AAdd(aRegFato, .F.)
					Endif
				EndIf
			Next
			AAdd(aRowsFato, aClone(aRegFato))
		Next
		BIXUnLinkStage()
	EndIf
Return aRowsFato

//---------------------------------------------------------------------------------
/*/{Protheus.doc} validFtMoeda
Valida valores inconsistentes nas moedas para as fatos.
@param aLista	Vetor com as informações das moedas

@protected
@author  BI TEAM
@version P11
@since   16/12/2010
@return Se .T. não houve inconsistências na validação
/*/
//---------------------------------------------------------------------------------
Static Function validFtMoeda(aLista)
	Local nInd 	:= 0

	For nInd := 1 To Len(aLista)
		//Todos os itens devem estar selecionados
		If AScan(aLista[nInd], .T., 3) == 0
			ApMsgStop(STR0072) //"Todas as fatos devem possuir pelo menos 1 moeda selecioanda."
			Return .F.
		EndIf
	Next
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveMoedas
Grava as moedas para as fatos.
@param aLista	Vetor com as informações das fatos por moeda

@protected
@author  BI TEAM
@version P11
@since   12/04/2011
@return Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
Static Function SaveMoedas(aLista)
	Local nInd		:= 0
	Local nMoeda	:= 0
	Local nConID	:= 0
	Local cMoeda	:= ""
	Local aMoedas	:= BIXGetMoeda()

	nConID	:= BIXLinkStage()

	If nConID > 0
		For nInd := 1 To Len(aLista)
			cMoeda := ""
			For nMoeda := 3 To Len(aLista[nInd])
				If aLista[nInd, nMoeda]
					If !Empty(cMoeda)
						cMoeda += ";"
					Endif
					cMoeda += AllTrim(Str(aMoedas[nMoeda - 2, 1]))
				EndIf
			Next
			BIXSaveParam(PARM_MOEDA, cMoeda, aLista[nInd, 1], .F.)
		Next
		BIXUnLinkStage()
	Else
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
		Return .F.
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveGenerico
Grava os parâmetros genéricos.   

@Param lCliReg 	 Indica se os dados do cliente serão considerados na dimensão região geográfica.
@Param lCompEmp  Indica se utiliza o compartilhamento de cadastros entre empresas.

@author  Marcia Junko
@version P11
@since   26/11/2014
/*/
//-------------------------------------------------------------------
Static Function SaveGenerico( lCliReg, lCompEmp )
	If !( BIXLinkStage() == 0 )
		BIXSaveParam(PARM_CLIREG, Iif(lCliReg, "S", ""), , .F. )
		BIXSaveParam(PARM_COMPEMP, Iif(lCompEmp, "S", ""), , .F. )
		BIXUnlinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return   

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ShowNextParam
Função para controle da próxima guia do wizard a ser apresentada, dependendo
das áreas que foram selecionadas anteriormente.
@param oWizard		Objeto do Wizard
@param cIDArea		Identificador da área a qual o painel pertence

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
/*/
//---------------------------------------------------------------------------------
Static Function ShowNextParam( oWizard, cIDArea )
	Default cIDArea := ""

	// Se estiver no painel de Moedas
	If Empty(cIDArea)
		Do Case
			// Se as áreas posteriores não estiverem selecionadas, habilita o botão finalizar
			Case (!aArea[Val(AREA_COM)][1] .And. !aArea[Val(AREA_FIN)][1] .And. !aArea[Val(AREA_MAT)][1] .And. !aArea[Val(AREA_PROD)][1] .And. ;
				!aArea[Val(AREA_CONTROL)][1] .And. !aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
					oWizard:SetFinish()

			// Se Comercial estiver habilitado, manda para a primeira guia da Comercial
			Case aArea[Val(AREA_COM)][1]
				oWizard:nPanel := oWizard:nPanel    
				
			// Se Finanças ou Materiais estiver habilitado, manda para a primeira guia da ComMatFin
			Case (aArea[Val(AREA_FIN)][1] .Or. aArea[Val(AREA_MAT)][1])
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL       

			// Se Controladoria estiver habilitado, manda para a primeira guia da Controladoria
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL + PARAMCOMFINMAT

			// Se Materiais estiver habilitado, manda para a primeira guia de Materiais.
			Case aArea[Val(AREA_MAT)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL

			// Se Produção estiver habilitado, manda para a primeira guia de Produção.
			Case aArea[Val(AREA_PROD)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT
				
			// Se RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT + PARAMPROD

			// Se PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT + PARAMPROD + PARAMRH 
		EndCase

	// Se estiver no último painel do comercial
	ElseIf cIDArea == AREA_COM
		oWizard:nPanel := oWizard:nPanel

	// Se estiver no último painel do Controladoria
	ElseIf cIDArea == AREACOMFINMAT
		Do Case
			// Se somente RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel
				
			// Se somente Materiais estiver habilitado, manda para a primeira guia de Materiais.
			Case aArea[Val(AREA_MAT)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCONTROL

			// Se somente Produção estiver habilitado, manda para a primeira guia de Produção.
			Case aArea[Val(AREA_PROD)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCONTROL + PARAMMAT
							
			// Se somente RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCONTROL + PARAMMAT + PARAMPROD

			// Se somente PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMCONTROL + PARAMMAT + PARAMPROD + PARAMRH
		EndCase		

	// Se estiver no último painel de Controladoria.
	ElseIf cIDArea == AREA_CONTROL
		Do Case
			// Se somente Materiais estiver habilitado, manda para a primeira guia da Materiais
			Case aArea[Val(AREA_MAT)][1]
				oWizard:nPanel := oWizard:nPanel

			// Se somente Produção estiver habilitado, manda para a primeira guia da Produção
			Case aArea[Val(AREA_PROD)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMMAT
				
			// Se somente RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMMAT + PARAMPROD

			// Se somente PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMMAT + PARAMPROD + PARAMRH
		EndCase
		
	
	// Se estiver no último painel de Materiais.
	ElseIf cIDArea == AREA_MAT
		Do Case
			// Se somente Produção estiver habilitado, manda para a primeira guia da Produção
			Case aArea[Val(AREA_PROD)][1]
				oWizard:nPanel := oWizard:nPanel
						
			// Se somente RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMPROD

			// Se somente PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMPROD + PARAMRH
	EndCase  
	
	// Se estiver no último painel de Produção.
	ElseIf cIDArea == AREA_PROD
		Do Case
						
			// Se somente RH estiver habilitado, manda para a primeira guia da RH
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel 

			// Se somente PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel + PARAMRH
	EndCase  	

	// Se estiver no último painel de RH
	ElseIf cIDArea == AREA_RH
		Do Case
			// Se somente PCO estiver habilitado, manda para a primeira guia da PCO
			Case aArea[Val(AREA_PCO)][1]
				oWizard:nPanel := oWizard:nPanel
		EndCase
	EndIf
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ShowFinish
Função que controla se o botão Finalizar será apresentado na guia atual, caso não
existam outras áreas a serem apresetadas.
@param oWizard		Objeto do Wizard

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
/*/
//---------------------------------------------------------------------------------
Static Function ShowFinish( oWizard )
	Local nGeral 	:= CONNSTAGE + SELAREA + MOEDA //Obtem a qtde de painéis padrões para todas as areas
	Local nPanelWiz	:= oWizard:nPanel

	Do Case
		// Se estiver carregando o painel de Moedas, os parâmetros genéricos não forem solicitados e
		// as áreas posteriores não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1
			If ( !aArea[Val(AREA_COM)][1] .And. !aArea[Val(AREA_FIN)][1] .And. !aArea[Val(AREA_MAT)][1] .And. !aArea[Val(AREA_PROD)][1] .And. ;
				!aArea[Val(AREA_CONTROL)][1] .And. !aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
				oWizard:SetFinish()
			EndIf
			
		// Se estiver carregando o ultimo painel de Comercial e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL
			If (!aArea[Val(AREA_COM)][1] .And. !aArea[Val(AREA_FIN)][1] .And. !aArea[Val(AREA_MAT)][1] .And.  !aArea[Val(AREA_PROD)][1] .And.;
				!aArea[Val(AREA_CONTROL)][1] .And. !aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
					oWizard:SetFinish()
			EndIf

		// Se estiver carregando o ultimo painel de ComFinMat e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL + PARAMCOMFINMAT
			If (!aArea[Val(AREA_CONTROL)][1].And. !aArea[Val(AREA_MAT)][1] .And. !aArea[Val(AREA_PROD)][1] .And. !aArea[Val(AREA_RH)][1] .And. ;
			    !aArea[Val(AREA_PCO)][1])
					oWizard:SetFinish()
			EndIf

		// Se estiver carregando o ultimo painel de Controladoria e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL
			If (!aArea[Val(AREA_MAT)][1] .And. !aArea[Val(AREA_PROD)][1] .And. !aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
				oWizard:SetFinish()
			EndIf

		// Se estiver carregando o ultimo painel de Materiais e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT
			If (!aArea[Val(AREA_PROD)][1] .And. !aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
				oWizard:SetFinish()
			EndIf
 

		// Se estiver carregando o ultimo painel de Produção e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT + PARAMPROD
			If (!aArea[Val(AREA_RH)][1] .And. !aArea[Val(AREA_PCO)][1])
				oWizard:SetFinish()
			EndIf

		// Se estiver carregando o ultimo painel de RH e as áreas posteriores
		// não estiverem selecionadas, habilita o botão finalizar
		Case nPanelWiz == nGeral + 1 + PARAMCOMERCIAL + PARAMCOMFINMAT + PARAMCONTROL + PARAMMAT + PARAMPROD + PARAMRH
			If (!aArea[Val(AREA_PCO)][1])
				oWizard:SetFinish()
			EndIf

	EndCase
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadCntResult
Função que carrega os dados das Contas Resultado

@protected
@author  BI TEAM
@version P11
@since   14/06/2012
@return  vetor	Vetor com as informações da conta de resultado
/*/
//-------------------------------------------------------------------
Static Function LoadCntResult()
	Local aRet			:= {}
	Local aRetAll		:= {}
	Local aRetF		:= {}
	Local nInd			:= 0
	Local nCount		:= 0
	Local nNum			:= 0
	Local nTam			:= 0
	Local nPos			:= 0
	Local nContagem	:= 0
	Local cNome		:= ''
	
	// Retorna na variável aRet os contas de resultado do parâmetro CNTRES1
	aRet := BIXLoadParam(PARM_CNTRESUL+ "1", "HL9")
	
	// Verificar se a variável aRet trouxe conteúdo
	If ! Empty(aRet)

		// Irá retornar todos os parâmetro CNTRES's que foram salvos
		aRetAll := BIXLoadParam(PARM_CNTRESUL, "HL9", , .T.)
		
		// Será executado até o tamanho do aRetAll retornado pela BIXLoadParam
		For nInd := 1 to Len(aRetAll)
				// Verifica se o tipo da variável é diferente de indefinido
				If ValType(aRetAll) != "U"
				
					// Verifica se a variável aRetAll é um array
					If ValType(aRetAll[nInd]) == "A"
						
						// Será salvo na variável aRet as contas de resultado separados por ";"				
						aRet := StrToKArr(aRetAll[nInd][3], ";")
						
						// A variável aRetF será carregado todos os arrays 
						// que foram carregados com a conta de resultado
						If aRetAll[nInd][1] != "CNTRESULT "
							aEval(aRet, {|x| Aadd(aRetF, x)})
						EndIf
					Else
						// Caso não for um arrey será carregado na variável aRetF a informação do aRetAll na posição nInd
						Aadd( aRetF, aRetAll[nInd])
					endIf
				Else
					aRetF := {''}
				EndIf
		Next nInd
	Else
		// Caso não retorne nada no parâmetro CNTRES1, será retornado o valor do parâmetro CNTRESULT
		aRet := BIXLoadParam(PARM_CNTRESULT, "HL9")
		If ValType(aRet) != "U"
			aRetF := StrToKArr(aRet[3], ";")
			
			// Retorna a última posição
			nTam := Len(aRetF)
			cNome := aRetF[nTam]
			
			// Verifica se a ulitma posição conta dentro do array de contas de resultado
			// Caso encontre mais de uma vez a conta de resultado com o mesmo código o 
			// código da última posição do array será excluído.
			For nPos := 1 to Len(aRetF)
				
				If aRetF[nPos] == cNome
					nContagem = nContagem + 1
				EndIf
			
			Next nPos
			
			// Caso encontrado mais de um código da conta de resultado igual ao último, 
			// será excluído.
			If nContagem > 1
				aDel (aRetf, nTam)
			EndIf 
			
		Else
			aRetF := {''}
		EndIf
	EndIf	
	
Return aRetF

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ShowBackParam
Função para controle da guia anterior do wizard a ser apresentada, dependendo
das áreas que foram selecionadas anteriormente.
@param oWizard		Objeto do Wizard
@param cIDArea		Identificador da área a qual o painel pertence

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
/*/
//---------------------------------------------------------------------------------
Static Function ShowBackParam( oWizard, cIDArea )
	Default cIDArea := ""     

	// Se estiver voltando da guia Comercial
	If cIDArea == AREA_COM
		oWizard:nPanel := oWizard:nPanel 

	ElseIf cIDArea == AREACOMFINMAT
		If !(aArea[Val(AREA_COM)][1])
			oWizard:nPanel := oWizard:nPanel - PARAMCOMERCIAL
		Else
			oWizard:nPanel := oWizard:nPanel
		EndIf		
	
	// Se estiver voltando da guia de Controladoria
	ElseIf cIDArea == AREA_CONTROL
		Do Case
			// Se não selecionou as áreas genéricas, volta para a guia de moedas
			Case !(aArea[Val(AREA_COM)][1] .Or. aArea[Val(AREA_FIN)][1] .Or. aArea[Val(AREA_MAT)][1] )
				oWizard:nPanel := oWizard:nPanel - PARAMCOMERCIAL - PARAMCOMFINMAT
			
			// Se não selecionou as áreas financeira ou materiais, volta para a guia comercial
			Case ( aArea[Val(AREA_COM)][1] )
				oWizard:nPanel := oWizard:nPanel
		EndCase
	
	// Se estiver voltando da guia de Materiais.
	ElseIf cIDArea == AREA_MAT
		Do Case				
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel
				
			Case aArea[Val(AREA_FIN)][1] .Or. aArea[Val(AREA_MAT)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMCONTROL
				
			Case aArea[Val(AREA_COM)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMCONTROL
			
			Otherwise
				oWizard:nPanel := oWizard:nPanel - PARAMCONTROL - PARAMCOMERCIAL - PARAMCOMFINMAT
		End Case   
		
	// Se estiver voltando da guia de Produção
	ElseIf cIDArea == AREA_PROD
		Do Case
			Case aArea[Val(AREA_MAT)][1]  
				oWizard:nPanel := oWizard:nPanel
				
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMMAT
				
			Case aArea[Val(AREA_FIN)][1] .Or. aArea[Val(AREA_MAT)][1] 
				oWizard:nPanel := oWizard:nPanel - PARAMMAT - PARAMCONTROL
				
			Case aArea[Val(AREA_COM)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMMAT - PARAMCONTROL
			
			Otherwise
				oWizard:nPanel := oWizard:nPanel - PARAMMAT - PARAMCONTROL - PARAMCOMERCIAL - PARAMCOMFINMAT
		End Case		
	
	// Se estiver voltando da guia de RH
	ElseIf cIDArea == AREA_RH
		Do Case
			Case aArea[Val(AREA_PROD)][1]  
				oWizard:nPanel := oWizard:nPanel
						
			Case aArea[Val(AREA_MAT)][1]  
				oWizard:nPanel := oWizard:nPanel  - PARAMPROD
				
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMPROD - PARAMMAT
				
			Case aArea[Val(AREA_FIN)][1] .Or. aArea[Val(AREA_MAT)][1] 
				oWizard:nPanel := oWizard:nPanel - PARAMPROD - PARAMMAT - PARAMCONTROL
				
			Case aArea[Val(AREA_COM)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMPROD - PARAMMAT - PARAMCONTROL
			
			Otherwise
				oWizard:nPanel := oWizard:nPanel - PARAMPROD - PARAMMAT - PARAMCONTROL - PARAMCOMERCIAL - PARAMCOMFINMAT
		End Case
		
	// Se estiver voltando da guia de PCO
	ElseIf cIDArea == AREA_PCO
		Do case
			Case aArea[Val(AREA_RH)][1]
				oWizard:nPanel := oWizard:nPanel 

			Case aArea[Val(AREA_PROD)][1]  
				oWizard:nPanel := oWizard:nPanel - PARAMRH
								
			Case aArea[Val(AREA_MAT)][1]  
				oWizard:nPanel := oWizard:nPanel - PARAMPROD - PARAMRH
				
			Case aArea[Val(AREA_CONTROL)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMRH - PARAMPROD - PARAMMAT

			Case aArea[Val(AREA_FIN)][1] 
				oWizard:nPanel := oWizard:nPanel - PARAMRH - PARAMPROD - PARAMMAT - PARAMCONTROL
			
			Case aArea[Val(AREA_COM)][1]
				oWizard:nPanel := oWizard:nPanel - PARAMRH - PARAMPROD - PARAMMAT - PARAMCONTROL

			Otherwise
				oWizard:nPanel := oWizard:nPanel - PARAMRH - PARAMPRODu - PARAMMAT - PARAMCONTROL - PARAMCOMERCIAL - PARAMCOMFINMAT
			
		EndCase
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveCntRes
Função que grava o conteúdo das contas de resultado
@param aCntResult	Vetor com as informações das contas de resultado

@protected
@author  BI TEAM
@version P11
@since   14/06/2012
@return lógico	Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
Static Function SaveCntRes(aCntResult)
	Local nInd		:= 0
	Local nConID	:= 0
	Local cContas	:= ""
	Local nCount	:= 1
		
	nConID	:= BIXLinkStage()
	
	If nConID > 0
	
			For nInd := 1 To Len(aCntResult)
				If len(cContas + AllTrim(aCntResult[nInd])) < 240  
					cContas += AllTrim(aCntResult[nInd]) + ";"
				Else
					BIXSaveParam(PARM_CNTRESUL+alltrim(Str(nCount)) , cContas, "HL9", .F.)
					nCount++
					cContas := ""
					nInd := nInd - 1
				EndIf
			Next nInd
		
			BIXSaveParam(PARM_CNTRESUL+alltrim(Str(nCount)) , cContas, "HL9", .F.)

			BIXUnLinkStage()
			
	Else
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
		Return .F.
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} loadFaixa
Carrega os valores salvos na tabela de parãmetros
@param cIDParam		ID do Parâmetro
@param cPicture		Picture a ser utilizada
@param nDec			Qtde de decimais a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return Vetor	Vetor com as informações das faixas
/*/
//-------------------------------------------------------------------
static function loadFaixa(cIDParam, cPicture, nDec)
	local aRetFaixa		:= FXMATRIX
	local aLoadFaixa	:= BIXLoadParam(cIDParam)
	local aFaixaValue	:= {}
	local nCount		:= 0
	local cAux			:= ""

	default cPicture := "@E 99"
	default nDec := 0

	If valtype(aLoadFaixa) == "A"
		If !Empty(aLoadFaixa)
			aFaixaValue := StrTokArr( aLoadFaixa[3], ";" )
	
			// compara o array de faixas do banco com o array de faixas a ser exibido
			For nCount := 1 To Len(aRetFaixa)
				// preenche o valor inicial da faixa
				If nCount > 1
					cAux := iif(len(aFaixaValue) >= nCount, aFaixaValue[nCount], "" )
					aRetFaixa[nCount, 2] := iif(empty(cAux), space(len(transform(0, cPicture))), bixPrepLoad(cAux, cPicture, nDec))
				Endif
	
				// preenche o valor final da faixa
				cAux := iif(len(aFaixaValue) >= (nCount + 1), aFaixaValue[nCount + 1], "")
				aRetFaixa[nCount, 3] := iif(empty(cAux), space(len(transform(0, cPicture))), bixPrepLoad(cAux, cPicture, nDec))
			Next
		Endif
	EndIf
return aRetFaixa

//-------------------------------------------------------------------
/*/{Protheus.doc} bixPrepLoad
Função que prepara os dados para carga
@param cValue  	Valor a ser transformado.
@param cPict	Picture a ser utilizada
@param nDec		Qtde de decimais a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return cTransf	Informação formatada
/*/
//-------------------------------------------------------------------
static function bixPrepLoad( cValue, cPict, nDec )
	local nInd 		:= 0
	local cTransf 	:= ""

	nValue := bixValNoDec(cValue)

	for nInd := 1 to nDec
		nValue := nValue / 10
	next

	if nValue != 0
		cTransf := transform( nValue, cPict )
	else
		cTransf := "0"
	endif
return cTransf

//-------------------------------------------------------------------
/*/{Protheus.doc} bixValNoDec
Função que transforma um caracter em número inteiro
@param cValue  	Valor a ser transformado.

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return Numérico Valor inteiro
/*/
//-------------------------------------------------------------------
Static Function bixValNoDec(cValue)
	Local cAux := ""

	cAux := StrTran(cValue, ".", "")
	cAux := StrTran(cAux, ",", "")
Return Val(cAux)

//-------------------------------------------------------------------
/*/{Protheus.doc} validFaixa
Valida valores inconsistentes na faixa de valores
@param aFaixas 	Vetor com as informações das faixas
@param nDec		Qtde de decimais a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   16/12/2010
@return lógico	Se .T. a faixa de valores está íntegra
/*/
//-------------------------------------------------------------------
static function validFaixa( aFaixa, nDec )
	Local lRet := .T.
	Local nCount := 0

	Default nDec := 0

	For nCount := 1 To Len( aFaixa )
		If !Empty( aFaixa[nCount][3] )
			lRet := !Empty( aFaixa[nCount][2] )

			lRet := lRet .And. ( bixVal(aFaixa[nCount][3], nDec) > bixVal(aFaixa[nCount][2], nDec) )

			If !lRet
				ApMsgStop(STR0033) //"Faixa de valores inválida."
				Exit
			EndIf
		EndIf
	Next
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} bixVal
Função que transforma ums string em número, considerando a quantidade
de decimais informada.
@param cValue  	Valor a ser transformado.
@param nDec		Qtde de decimais a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return nValue	Valor calculado
/*/
//-------------------------------------------------------------------
Static Function bixVal( cValue, nDec )
	Local nValue := 0
	Local nInd	 := 0

	Default nDec := 0

	nValue := bixValNoDec(cValue)

	For nInd := 1 To nDec
		nValue := nValue / 10
	Next
Return nValue

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveFaixa
Função para gravar as faixa de valores
@param aFaixas 		Vetor com as informações das faixas
@param cIDParam  	ID do parâmetro
@param nDec			Qtde de decimais que será utilizada

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return lógico	Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
static function SaveFaixa(aFaixas, cIDParm, nDec)
	Local cTemp := ""
	Local nInd

	For nInd := 1 To Len(aFaixas)
		If !Empty(aFaixas[nInd][3])
			cTemp += ";" + bixPrepSave( aFaixas[nInd][3], nDec )
		Else
			Exit
		Endif
	Next

	cTemp := "0" + cTemp

	BIXSaveParam(cIDParm, cTemp)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} bixPrepSave
Função que prepara os dados para gravação na base de dados
@param cValue  	Valor a ser transformado.
@param nDec		Qtde de decimais a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return string 	Informação a ser gravada
/*/
//-------------------------------------------------------------------
static function bixPrepSave( cValue, nDec )
	Local nValue 	:= 0
	Local cTransf 	:= ""

	Default nDec := 0

	nValue := bixValNoDec(cValue)
	cTransf := AllTrim( Str( nValue ) )

	If nDec > 0
		cTransf := Substr( cTransf, 1, Len(cTransf) - nDec ) + "." + Right(cTransf, nDec)
	EndIf
Return cTransf

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEditCbCell
Edita uma célula de um objeto TCBrowse (ComboBox)

@protected
@param oBrowse 	Objeto TCBrowse
@param aBrowse 	Array bidimensional com os valores das células
@param cPict 	Máscara do campo
@param cAlias 	Consulta para uso em F3
@param bValid 	Valid do campo editável
@param cType 	Tipo do dado
@param nDec		Qtde de decimais
@author  BI TEAM
@version P11
@since   17/09/2010
/*/
//-------------------------------------------------------------------
Function BIXEditCbCell(oBrowse, aBrowse, cPict, cAlias, bValid, cType, nDec)
	local oDlg 		:= NIL
	local oBtn 		:= NIL
	local oRect 	:= NIL
	local oGet 		:= NIL
	local nColumn 	:= oBrowse:ColPos()
	local nLine 	:= oBrowse:nAt
	local aColumn 	:= oBrowse:aColumns[ oBrowse:ColPos() ]
	local lF3 		:= .F.
	local lValid 	:= .F.

	private xValGet := ""

	default bValid := {|| .T.}
	default cType := "C"
	default cPict := ""
	default nDec := 0

	if valtype(cAlias) == "C"
		lF3 := .T.
	endif

	//Verifica se a célula é editável
	if !aColumn:lEdit
		return .F.
	endif

	oRect := tRect():New( 0, 0, 0, 0 )
	oBrowse:GetCellRect( nColumn, nLine, oRect )

	if cType == "N"
		xValGet := bixVal(aBrowse[nLine][nColumn], nDec)
	else
		xValGet := aBrowse[nLine][nColumn]
	endif


	DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL WINDOW oBrowse:oParent

		oGet := TGet():Create(oDlg,,,,,, cPict,,,,,,,,,,,,,,,, cAlias,,,,, lF3 )

		oGet:Move(-2, -2, ( oRect:nRight - oRect:nLeft ) + iif(lF3, -20, 4), oRect:nBottom - oRect:nTop + 4 )
		oGet:bsetGet :={|x| if(PCount() > 0, xValGet := x, xValGet)}

		oGet:bValid := {|| lValid := Eval(bValid, xValGet), lValid}

		@10, 0 BUTTON oBtn PROMPT "ZE" OF oDlg
		oBtn:bGotFocus := {|| oDlg:nLastKey := VK_RETURN, oDlg:End(0)}

		oDlg:Move( oRect:nTop, oRect:nLeft, oRect:nRight - oRect:nLeft, oRect:nBottom - oRect:nTop )

	ACTIVATE MSDIALOG oDlg

	if lValid
		if cType == "N"
			if !Empty(xValGet)
				aBrowse[nLine][nColumn] := transform(xValGet, cPict)
			else
				aBrowse[nLine][nColumn] := space( len( transform(0, cPict) ) )
			endif
		else
			aBrowse[nLine][nColumn] := xValGet
		endif
	endif

	oBrowse:DrawSelect()
return

//-------------------------------------------------------------------
/*/{Protheus.doc} updFx
Ajusta valor inicial da faixa seguinte, baseado no valor final da faixa atual
@param aFaixas 	Vetor com as informações das faixas
@param oBrowse 	Objeto TCBrowse
@param cPict 	Picture a ser utilizada

@protected
@author  BI TEAM
@version P11
@since   16/12/2010
@return lRet	Se .T. é um conteúdo numérico
/*/
//-------------------------------------------------------------------
Static Function UpdFx(aFaixas, oBrowse, cPict)
	Local lRet	:= .T.
	Local nLen	:= Len(aFaixas)
	Local nAt	:= oBrowse:nAt

	If !Empty(xValGet)
		lRet := isNumeric(xValGet) //verifica se conteúdo é numérico
	EndIf

	If lRet .AND. nAt < nLen
		If valtype(xValGet) == "N"
			If Empty(xValGet)
				aFaixas[nAt + 1][2] := Space( Len( Transform( 0, cPict ) ) )
			Else
				aFaixas[nAt + 1][2] := Transform( xValGet, cPict )
			EndIf
		Else
			aFaixas[nAt + 1][2] := xValGet
		EndIf
		oBrowse:refresh()
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetTpsSlds
Retorna um array com os tipos de saldo a serem utilizados.
@param aInfos	Vetor com os grupos de saldos armazenados na tabela HJK
@param lTodos	Define se serão apresetados todos os registros

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
@return Vetor 	Vetor com os tipos de saldo disponíveis
/*/
//-------------------------------------------------------------------
Static Function RetTpsSlds( aInfos , lTodos )
	Local aTipos	:= {}
	Local aUsados 	:= {}
	Local aRet 		:= {}
	Local nX		:= 0
	Local nY		:= 0

	Default lTodos := .T.
	Default aInfos := {}

	If !lTodos
		If Len(aInfos) <> 0
			For nX := 1 To Len(aInfos)
				aTipos := StrTokArr(aInfos[nX][3] , ";")
				For nY := 2 To Len(aTipos)
					aAdd( aUsados , aTipos[nY])
				Next nY
			Next nX

			dbSelectArea("AL2")
			While AL2->(! EoF() )
				If aScan( aUsados , AL2->AL2_TPSALD ) == 0
					aAdd( aRet , AL2->AL2_TPSALD + " - " + AL2->AL2_DESCRI)
				EndIf

				AL2->( DbSkip() )
			EndDo
			AL2->( DbCloseArea() )
		Else
			dbSelectArea("AL2")
			While AL2->(! EoF() )
				aAdd( aRet , AL2->AL2_TPSALD + " - " + AL2->AL2_DESCRI)

				AL2->( DbSkip() )
			EndDo
			AL2->( DbCloseArea() )
		EndIf
	Else
		dbSelectArea("AL2")
		While AL2->(! EoF() )
			aAdd( aRet , AL2->AL2_TPSALD + " - " + AL2->AL2_DESCRI)
			AL2->( DbSkip() )
		EndDo

		AL2->( DbCloseArea() )
	EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetGrupos
Retorna um array com os grupos de saldos existentes para atualização
do ComboBox de inclusão de grupos de saldo.
@param aInfos	Vetor com os grupos de saldos armazenados na tabela HJK

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
@return Vetor	Vetor com os grupos de saldo existentes
/*/
//-------------------------------------------------------------------
Static Function RetGrupos( aInfos )
	Local aRet 	:= {}
	Local nX	:= 0

	If valtype(aInfos) == "A"
		For nX := 1 To Len(aInfos)
			aAdd( aRet , SubStr(aInfos[nX][3] , 1 , At(";" , aInfos[nX][3]) - 1 ) )
		Next nX
	EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadVisGer
Carrega as Visões Gerenciais armazenadas na tabela de parâmetros HJK
@param lCheck	Controle para fato de Visões Gerenciais sem dados

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   22/03/2013
@return Vetor	Vetor com as informações das visões gerenciais
/*/
//-------------------------------------------------------------------
Static Function LoadVisGer( lCheck )
	Local aRet    := {}
	Local aArea   := GetArea()
	Local aUsados := BIXGetAParam(PARM_VISGER)
	Local lMark   := .T.

	Iif( Len(aUsados) > 0 , aUsados := StrTokArr( AllTrim( aUsados[1][3] ) , ";" ) , )

	lMark   := iif(!Empty(aUsados), iif(AllTrim(aUsados[1]) == "ZZ", .T., .F. ), .F. )

	DbSelectArea("AKN")
	AKN->( DbGoTop() )

	While AKN->(! EoF() ) .And. AKN->AKN_FILIAL == xFilial("AKN")
		If lMark
			aAdd( aRet , { .F. , AKN->AKN_CODIGO , AKN->AKN_DESCRI} )
		Else
			If aScan( aUsados , AllTrim(AKN->AKN_CODIGO)) > 0
				aAdd( aRet , { .T. , AKN->AKN_CODIGO , AKN->AKN_DESCRI} )
			Else
				aAdd( aRet , { .F. , AKN->AKN_CODIGO , AKN->AKN_DESCRI} )
			EndIf
		EndIf

		AKN->( DbSkip() )
	EndDo

	AKN->( DbCloseArea() )
	RestArea(aArea)

	lCheck := lMark
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadDtAcum
Carrega o período de lançamentos acumulados armazenado na tabela HJK

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   22/03/2013
@return Data	Período acumulado
/*/
//-------------------------------------------------------------------
Static Function LoadDtAcum()
	Local aRet	:= BIXLoadParam(PARM_DATAACUM)
	Local dData := StoD("  /  /  ")

	If valtype(aRet) == "A"
		If !Empty(aRet)
		    dData := StoD(aRet[3])
		EndIf
	EndIf
Return dData

//-------------------------------------------------------------------
/*/{Protheus.doc} updLists
Atualiza as informações nas duas ListBox da tela de inclusão de grupos de saldos.
@param oCombo	Combobox do grupo de saldo
@param aTipos	Vetor com os tipos de saldo
@param oListDir	Listbox com os itens selecinados
@param cComboT	Texto apresentado no combobox
@param oListEsq	Listbox com os itens não selecinados

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function updLists( oCombo, aTipos, oListDir, cComboT, oListEsq )
	Local cCombo := Iif(oCombo:nAt <> 0 , oCombo:aItems[oCombo:nAt] , IIf(Len(oCombo:aItems) <> 0, oCombo:aItems[1], "") )
	Local aInfos := BIXLoadParam( PARM_GRPSLD , , .T. )

	If cTaCombo <> ""
		cCombo := cTaCombo
	EndIf

	oListDir:SetArray( updListRight( @oListDir , @cCombo , @aInfos , @aTipos ) )
	oListDir:Refresh()

	oListEsq:SetArray( updListLeft(  @oListDir , @cCombo , @aInfos , @aTipos ) )
	oListEsq:Refresh()

	cTaCombo := ""
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} updListRight
Retorna um array para a função updLists() com o conteudo que será
atualizado na ListBox Direita
@param oListDir	Listbox com os itens selecinados
@param cCombo	Texto apresentado no combo
@param aInfos	Vetor com os grupos de saldo armazenados na tabela HJK
@param aTipos	Vetor com os tipos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
@return Vetor	Vetor com os itens que foram selecionados
/*/
//-------------------------------------------------------------------
Static Function updListRight( oListDir , cCombo , aInfos , aTipos )
	Local aItensDir := {}
	Local xAux      := {}
	Local nX		:= 0
	Local nY		:= 0

	For nX := 1 To Len(aInfos)
		If AllTrim( SubStr( aInfos[nX][3], 1 , At(";" , aInfos[nX][3]) - 1 ) ) == AllTrim(cCombo)
			xAux := StrTokArr(SubStr(aInfos[nX][3], At(";",aInfos[nX][3]) + 1) , ";")
			For nY := 1 To Len(xAux)
				If aScan( aTipos , AllTrim(xAux[nY]) + " -") <> 0
					aAdd( aItensDir , aTipos[aScan( aTipos , AllTrim(xAux[nY]) + " -")])
				EndIf
			Next
		EndIf
	Next
Return aItensDir

//-------------------------------------------------------------------
/*/{Protheus.doc} updListLeft
Retorna um array para a função updLists() com o conteudo que será
atualizado na ListBox Esquerda
@param oListEsq	Listbox com os itens não selecinados
@param cCombo	Texto apresentado no combo
@param aInfos	Vetor com os grupos de saldo armazenados na tabela HJK
@param aTipos	Vetor com os tipos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
@return Vetor	Vetor com os itens que não foram selecionados
/*/
//-------------------------------------------------------------------
Static Function updListLeft( oListEsq , cCombo , aInfos , aTipos )
	Local aRet 		:= {}
	Local aUsados 	:= {}
	Local nX		:= 0
	Local nY		:= 0

	For nX := 1 To Len( aInfos )
		aRet := StrTokArr(aInfos[nX][3] , ";")
		For nY := 2 To Len(aRet)
			aAdd( aUsados , aRet[nY] )
		Next
	Next

	aRet := {}

	For nX := 1 To Len(aTipos)
		If aScan( aUsados , SubStr(aTipos[nX], 0, 2) ) == 0
			aAdd( aRet , AllTrim(aTipos[nX]) )
		EndIf
	Next
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetGrpSld
Monta a tela para inclusão de um novo grupo de saldo.
@param aItens	Vetor com as informações apresentadas no combo
@param oCombo	Combobox de grupo de saldo
@param cCombo	Texto apresentado no combo
@param aValids	Vetor de validação dos grupos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function RetGrpSld( aItens , oCombo , cCombo, aValids )
	Local oDialog := Nil
	Local oGet    := Nil
	Local cGet    := Space(20)

	DEFINE MSDIALOG oDialog TITLE STR0114 FROM 050, 050 TO 170, 270 PIXEL //"Nome do Grupo de Saldo"

		@ 005, 015 SAY STR0115 OF oDialog SIZE 80, 10 PIXEL //"Insira o nome do Grupo de Saldo:"
		@ 016, 015 MSGET oGet VAR cGet SIZE 080, 010 PICTURE "@!" PIXEL OF oDialog

		DEFINE SBUTTON FROM 040, 025 TYPE 1 ENABLE ACTION  iif( ValidNewGrp(@cGet , @oCombo) , (UpdCombo(@oCombo , @aItens, @cGet, @cCombo, @aValids ) , oDialog:End()),) OF oDialog ONSTOP STR0107 // "Adicionar"
		DEFINE SBUTTON FROM 040, 060 TYPE 2 ENABLE ACTION  oDialog:End() OF oDialog ONSTOP STR0116 // "Cancelar"

	ACTIVATE MSDIALOG oDialog CENTERED
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidNewGrp
Valida a inclusão de um novo grupo de saldo.
@param cget		Nome do grupo de saldo
@param oCombo	Combobox de grupo de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
@return lógico	Se .T. não houve inconsistências na validação.
/*/
//-------------------------------------------------------------------
Static Function ValidNewGrp( cGet , oCombo )
	If Empty(cGet)
		ApMsgAlert(STR0117) //"Insira um nome para o grupo de saldo."
		Return .F.
	EndIf

	If aScan( oCombo:aItems , AllTrim(cGet) ) <> 0
		ApMsgAlert(STR0118) //"Nome já está sendo utilizado. Utilize outro nome para seu grupo de saldo."
		Return .F.
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdCombo
Função que atualiza o ComboBox de grupos após a inclusão de um novo grupo de saldo.
@param oCombo	Combobox de grupo de saldo
@param aItens	Vetor com as informações apresentadas no combo
@param cGet		Texto que será inserido no combo
@param cCombo	Texto apresentado no combo
@param aValids	Vetor de validação dos grupos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function UpdCombo(oCombo , aItens, cGet, cCombo, aValids )
	cTaCombo := AllTrim(cGet)

	aAdd(aItens, AllTrim(cGet))
	aAdd(aValids, AllTrim(cGet))
	oCombo:SetItems(lessRepeated(aItens))
	cCombo := AllTrim(cGet)
	oCombo:Refresh()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} lessRepeated
Retira as repetições do array de grupos de saldo.
@param aItens	Vetor com as informações apresentadas no combo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   20/05/2013
@return Vetor	Vetor que será apresentado no combo de grupo de saldo
/*/
//-------------------------------------------------------------------
Static Function lessRepeated(aItens)
	Local aAux 	:= aClone(aItens)
	Local nX	:= 0
	Local nY	:= 0

	For nX := 1 To Len(aItens)
		cTeste := AllTrim(aItens[nX])
		For nY := 1 To Len(aItens)
			If nX <> nY
				If cTeste == aItens[nY]
					ADel(aAux , nY)
					ASize(aAux, Len(aAux) - 1)
				EndIf
			EndIf
		Next nY
		If Len(aItens) <> Len(aAux)
			Exit
		EndIf
	Next nX
Return aAux

//-------------------------------------------------------------------
/*/{Protheus.doc} delInfo
Deleta o Grupo de Saldo
@param oCombo	Combobox do grupo de saldo
@param aItens	Vetor com as informações apresentadas no combo
@param cCombo	Texto apresentado no combo
@param aValids	Vetor de validação dos grupos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function delInfo( oCombo , aItens , cCombo, aValids )
	Local aGrps  := BIXLoadParam( PARM_GRPSLD , , .T. )
	Local aCombo := {}
	Local lDel   := .F.
	Local nX

	If !Empty(cCombo)
		For nX := 1 To Len(aGrps)
			If AllTrim(oCombo:aItems[ iif(oCombo:nAt == 0, oCombo:nAt + 1, oCombo:nAt) ]) == SubStr(aGrps[nX][3] , 0 , At(";" , aGrps[nX][3]) - 1 )
				lDel := .T.
			EndIf
		Next nX

		If Len(aGrps) == 0 .AND. Len(aItens) <> 0
			If MsgYesNo(STR0134 , STR0107) //"Confirmar a exclusão?"###"Confirmar"
				aCombo := aItens
				aDel(aCombo , oCombo:nAt )
				aSize(aCombo, Len(aCombo) - 1)

				aDel(aValids , oCombo:nAt )
				aSize(aValids, Len(aValids) - 1)

				If Len(aCombo) == 0
					aCombo := {""}
					aValids := {}
					oCombo:SetItems(aCombo)
				Else
					oCombo:SetItems(aCombo)
					cCombo := aCombo[Len(aCombo)]
				EndIf

				oCombo:Refresh()
			EndIf
		ElseIf MsgYesNo(STR0134, STR0107) //"Confirmar a exclusão?"###"Confirmar"
		   	retPosCombo(@oCombo, cCombo, aGrps)

			If lDel
				BIXDelGrpParam( .T. , aGrps[ iif(oCombo:nAt == 0, oCombo:nAt + 1, oCombo:nAt)][6] )

				aGrps    := BIXLoadParam( PARM_GRPSLD , , .T. )
				aCombo   := RetGrupos( aGrps )

				If Len(aCombo) == 0
					aCombo := {""}
					aValids := {}
				EndIf
			Else
				aCombo := oCombo:aItems
				aDel(aCombo , oCombo:nAt)
				aSize(aCombo, Len(aCombo) - 1)

				aValids := aClone(aCombo)
			EndIf
			oCombo:SetItems(aCombo)
			oCombo:Refresh()
		EndIf
	Else
		ApMsgAlert(STR0125) //"Não existem grupos de saldo."
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} retPosCombo
Retorna a posição correta do item do combo, caso não seja possível atualizar por refresh.
@param oCombo	Combobox do grupo de saldo
@param cCombo	Texto apresentado no combo
@param aGrps	vetor com as informações dos grupos de saldo

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function retPosCombo(oCombo , cCombo , aGrps)
	Local aItems := aClone(aGrps)
	Local nInd   := 0
	Local aAux   := {}

	If Len(aItems) != Len(oCombo:aItems)
		oCombo:aItems := {}

		For nInd := 1 To Len(aItems)
			aAdd(aAux, SubStr(aGrps[nInd][3], 1, At(";", AllTrim(aGrps[nInd][3])) - 1))
		Next nInd

		oCombo:SetItems(aAux)

		For nInd := 1 To Len(aItems)
			If AllTrim(cCombo) == SubStr(aGrps[nInd][3], 1, At(";", AllTrim(aGrps[nInd][3])) - 1)
				oCombo:nAt := nInd
			EndIf
		Next nInd
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveInfo
Salva o Grupo de Saldo
@param oCombo	Combobox do grupo de saldo
@param oListDir	Listbox com os itens selecinados
@param aInfosT	Vetor com os grupos de saldos armazenados na tabela HJK
@param aSave	Vetor com os tipos de saldo a serem gravados ???

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function SaveInfo( oCombo , oListDir , aInfosT , aSave  )
	Local nX
	Local cCombo := ""
	Local cSave  := ""
	Local aInfos := {}
	Local lNew   := .F.
	Local lOk    := .T.

	If Len(oCombo:aItems) <> 0
		cCombo := oCombo:aItems[oCombo:nAt]
		cSave  := AllTrim(cCombo) + ";"
		aInfos := iif( oCombo:nAt > Len(aInfosT) , aInfosT , aInfosT[oCombo:nAt])
		lNew   := iif( oCombo:nAt > Len(aInfos) , .T. , .F. )

		If Len(oListDir:aItems) == 0
			lOk := .F.
		EndIf

		If lOk
			If MsgYesNo(STR0110 , STR0107) //"Confirmar a gravação?"###"Confirmar"
				If lNew
					For nX := 1 To Len(aSave)
						cSave += SubStr(AllTrim(aSave[nX]) , 1 , At( " -" , aSave[nX]) - 1 ) + ";"
					Next nX

					cSave := SubStr(cSave , 1 , Len(cSave) - 1 ) //Retira ultimo ';'

					BIXSaveParam(PARM_GRPSLD , cSave , , .T., .T., .F., aInfos)
				Else
					For nX := 1 To Len(aSave)
						cSave += SubStr(AllTrim(aSave[nX]) , 1 , At( " -" , aSave[nX]) - 1 ) + ";"
					Next nX

					cSave := SubStr(cSave , 1 , Len(cSave) - 1 ) //Retira ultimo ';'

					BIXSaveParam(PARM_GRPSLD , cSave , , .T., .T., .T., aInfos)
				EndIf
			EndIf
		Else
			ApMsgAlert(STR0111 + STR0112) //"Não há tipos de saldo neste grupo."###" Caso queira inutilizar este grupo de saldo, utilize o botão de exclusão."
		EndIf
	Else
		ApMsgAlert(STR0125 + STR0126) //"Não existem grupos de saldo."###"Insira um novo grupo de saldo através do botão 'Adicionar novo Grupo de Saldo'"
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} moveTpSld
Função para movimentação de um tipo de saldo de um listbox para o outro.
@param cTipo	Tipo de movimentação a ser feita
@param lTodos	Define se a ação afetará todos os registros ou somente o registro selecionado
@param oListTps	Listbox com os tipos de saldo não selecionados
@param oListEsc	Listbox com os tipos de saldo selecionados
@param aTpsEsq	Vetor com os tipos de saldo não selecinados
@param aTpsDir	Vetor com os tipos de saldo selecinados

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   13/03/2013
/*/
//-------------------------------------------------------------------
Static Function moveTpSld( cTipo , lTodos , oListTps , oListEsc , aTpsEsq , aTpsDir  )
	Local nPos  := 0
	Local nCont := 0

	If cTipo == "1"
		If lTodos
			aTpsDir := oListEsc:aItems
			aTpsEsq := oListTps:aItems
			For nCont := 1 To oListTps:Len()
				aAdd( aTpsDir , aTpsEsq[nCont] )
			Next nCont
			aTpsEsq := {}

			oListTps:SetArray(aTpsEsq)
			oListTps:Refresh()
			oListEsc:SetArray(aTpsDir)
			oListEsc:Refresh()
		Else
			If Len(oListTps:aItems) <> 0
				nPos := oListTps:GetPos()
				aTpsDir := oListEsc:aItems
				If nPos <> 0
					aAdd( aTpsDir , oListTps:GetSelText() )
					oListEsc:SetArray( aTpsDir )
					oListEsc:Refresh()

					aTpsEsq := oListTps:aItems
					aDel(aTpsEsq , nPos)
					aSize(aTpsEsq , Len(aTpsEsq) - 1 )
					oListTps:SetArray( aTpsEsq )
					oListTps:Refresh()
				Else
					ApMsgAlert(STR0113) //"Selecione um item para mover!"
				EndIf
			EndIf
		EndIf
	ElseIf cTipo == "2"
		If lTodos
			aTpsDir := oListEsc:aItems
			aTpsEsq := oListTps:aItems
			For nCont := 1 To oListEsc:Len()
				aAdd( aTpsEsq , aTpsDir[nCont] )
			Next nCont
			aTpsDir := {}

			oListTps:SetArray(aTpsEsq)
			oListTps:Refresh()
			oListEsc:SetArray(aTpsDir)
			oListEsc:Refresh()
		Else
			If Len(oListEsc:aItems) <> 0
				nPos := oListEsc:GetPos()
				If nPos <> 0
					aAdd( aTpsEsq , oListEsc:GetSelText() )
					oListTps:SetArray( aTpsEsq )
					oListTps:Refresh()

					aTpsDir := oListEsc:aItems
					aDel(aTpsDir , nPos)
					aSize(aTpsDir , Len(aTpsDir) - 1 )
					oListEsc:SetArray( aTpsDir )
					oListEsc:Refresh()
				Else
					ApMsgAlert(STR0113) //"Selecione um item para mover!"
				EndIf
			EndIf
		EndIf
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveVisGer
Função para gravar as Visões Gerenciais
@param aLista	Vetor com as informações das visões gerenciais
@param lCheck	Define se a fato de Visões Gerenciais será gerada sem dados

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   22/03/2013
@return lógico	Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
Static Function SaveVisGer(aLista , lCheck)
	Local lTodos    := .T.
	Local nInd		:= 0
	Local nConID	:= 0
	Local cVisGer	:= ""

	nConID	:= BIXLinkStage()

	If nConID > 0
		If lCheck
			BIXSaveParam(PARM_VISGER, "ZZ", , .F.)
		Else
			For nInd := 1 To Len(aLista)
				If aLista[nInd][1]
					cVisGer += AllTrim(aLista[nInd][2]) + ";"
					lTodos := .F.
				EndIf
			Next nInd

			If !lTodos
				BIXSaveParam(PARM_VISGER, cVisGer, , .F.)
			Else
				For nInd := 1 To Len(aLista)
					cVisGer += AllTrim(aLista[nInd][2]) + ";"
				Next nInd
				BIXSaveParam(PARM_VISGER, cVisGer, , .F.)
			EndIf
		EndIf
		BIXUnLinkStage()
	Else
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
		Return .F.
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ClearBrow
Validação executada no clique do check box da tela de visões gerenciais.
@param oVisGer	Painel onde os componentes serão criados
@param lCheck 	Controle para fato de Visões Gerenciais sem dados
@param aRowVis 	Vetor com as informações das visões gerenciais

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   15/04/2013
/*/
//-------------------------------------------------------------------
Static Function ClearBrow( oVisGer , lCheck , aRowVis )
	Local aAux 	:= {}
	Local nInd	:= 0

	If lCheck
		aAux := aClone(oVisGer:aArray)
		For nInd := 1 To Len(aAux)
			aAux[nInd][1] := .F.
		Next nInd
		aRowVis := aAux
		oVisGer:SetArray(aRowVis)
		oVisGer:lCanGotFocus := .F.
		oVisGer:Refresh()
	Else
		oVisGer:lCanGotFocus := .T.
		oVisGer:Refresh()
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveDtAcum
Função para gravar o período de lançamentos acumulados na tabela HJK
@param dDataAcum	Período de lançamentos acumulados

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   22/03/2013
@return lógico	Retorna .T. caso a gravação ocorra com susesso
/*/
//-------------------------------------------------------------------
Static Function SaveDtAcum( dDataAcum )
	Local nConID	:= 0

	nConID	:= BIXLinkStage()

	If nConID > 0
		BIXSaveParam(PARM_DATAACUM, DtoS(dDataAcum), , .F.)
		BIXUnLinkStage()
	Else
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
		Return .F.
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IsAccountMarked 
Identifica se uma conta de apuração de resultado está selecionada. 
     
@param aMark
@return lMarked

@author  Valdiney V GOMES 

@version P11
@since   04/02/2014

/*/
//-------------------------------------------------------------------   
Static Function IsAccountMarked( aMark )
	Local nWhere 	:= aScan( aMark, {|x| AllTrim( x[1] ) == AllTrim(  CT1_CONTA ) } )
    Local lMarked 	:= .F.   
         
	If ! ( nWhere == 0 )
		lMarked := aMark[nWhere][2]
	EndIf  
Return lMarked  

//-------------------------------------------------------------------
/*/{Protheus.doc} MarkAccount  
Seleciona uma conta de apuração de resultado. 

@param aMark

@author  Valdiney V GOMES 

@version P11
@since   04/02/2014

/*/
//------------------------------------------------------------------- 
Static Function MarkAccount( aMark, aCntResult )
	Local nWhere 	:= aScan( aMark, {|x| AllTrim( x[1] ) == AllTrim(  CT1_CONTA ) } )
    Local lMarked 	:= .F. 
    Local nAccount	:= 1 
    
	//-------------------------------------------------------------------
	// Permite seleção apenas de contas analíticas. 
	//-------------------------------------------------------------------                               
 	If ( CT1_CLASSE == '2' )  
 		//-------------------------------------------------------------------
		// Identifica a operação realizada. 
		//-------------------------------------------------------------------  
		If ! ( nWhere == 0 )   
			aMark[nWhere][2] := ! aMark[nWhere][2]
		Else
			aAdd( aMark, { CT1_CONTA, .T. } )
		EndIf  

	 	//-------------------------------------------------------------------
		// Guarda as contas selecionadas. 
		//------------------------------------------------------------------- 
		aCntResult := {}
				
   		For nAccount := 1 To Len( aMark ) 
   			If ( aMark[nAccount][2] )
   		 		aAdd( aCntResult, AllTrim( aMark[nAccount][1] ) )
 			EndIf 
   		Next 
   	Else
   		MsgInfo( STR0192, STR0089 ) //"Contas de apuração de resultado"###"Apenas contas analíticas devem ser selecionadas!" 		
	EndIf  
Return Nil 


//---------------------------------------------------------------------------------
/*/{Protheus.doc} ForceSave
Função que verifica se a informação deve ser gravada antes de cancelar o processo.
@param oWizard		Objeto do Wizard

@protected
@author  Marcia Junko
@version P11
@since   24/04/2014
/*/
//---------------------------------------------------------------------------------
Static Function ForceSave( oWizard )
	If ApMsgYesNo(STR0208) //"Deseja salvar as configurações deste item antes de sair?"
		Eval(oWizard:oNext:bAction)
	EndIf
	
	oWizard:oDlg:End()
Return
       
//-------------------------------------------------------------------
/*/{Protheus.doc} Comercial
Exive os parâmetros da área comercial  

@param oPanel		Painel onde os objetos serão criados
@param aPeriod		Parametros que serão atualizados. 

@author  Valdiney V GOMES
@version P11
@since   25/06/2014
/*/
//-------------------------------------------------------------------
Static Function Comercial( oPanel, aPeriod )  
	Local oSayCarteira 		:= Nil 
	Local oSpinCarteira		:= Nil 
	Local oSayEntrega 		:= Nil
	Local oSayDupl 			:= Nil 
	Local oSayEstoque 		:= Nil  
	Local oSpinEntrega 		:= Nil
	Local oCheckDevolucao	:= Nil 
	Local oDupl				:= Nil
	Local oEst					:= Nil

	oSayCarteira 	:= tSay():new(5, 10, {|| STR0218 }, oPanel, , , , , , .T., , , 240, 15) //"Carteira de Vendas - Número máximo de meses que os pedidos de venda em aberto devem ser considerados:"
	oSpinCarteira := tSpinBox():new(3, 255, oPanel, {|x| aPeriod[1][2] := x }, 35, 13)
	oSpinCarteira:setRange(24, 120)
   	oSpinCarteira:setStep(1)
   	oSpinCarteira:setValue( aPeriod[1][2] )
    
   	oSayEntrega 	:= tSay():new(30, 10, {|| STR0230 }, oPanel, , , , , , .T., , , 240, 15) //"Entregas de Vendas - Número máximo de meses que os pedidos de venda liberados devem ser considerados:"
   	oSpinEntrega 	:= tSpinBox():new(25, 255, oPanel, {|x| aPeriod[2][2] := x }, 35, 13)
   	oSpinEntrega:setRange(2, 120)
   	oSpinEntrega:setStep(1)
   	oSpinEntrega:setValue( aPeriod[2][2] )
   	
   	@ 053, 010 CHECKBOX oRepres VAR aPeriod[3][2] PROMPT STR0248 OF oPanel SIZE 400, 020 PIXEL //"Indica se o representante será obtido através do cadastro do cliente, ao invés dos dados da nota/pedido."   
   	
   	oSayDupl	:= tSay():new(70, 10, {|| STR0253 + " - " + STR0254 }, oPanel, , , , , , .T., , , 240, 15) //"Faturamento"###"Considerar notas em que a TES gera duplicata"
	@ 70, 255 COMBOBOX oDupl VAR aPeriod[4][2] ITEMS { STR0256, STR0257, STR0258 }  SIZE 35, 9 OF oPanel PIXEL //"Sim"###"Não"###"Ambos"
	   	
   	oSayEstoque	:= tSay():new(90, 10, {|| STR0253 + " - " + STR0255 }, oPanel, , , , , , .T., , , 240, 15) //"Faturamento"###"Considerar notas em que a TES movimenta o estoque"
	@ 90, 255 COMBOBOX oEst VAR aPeriod[5][2] ITEMS { STR0256, STR0257, STR0258}  SIZE 35, 9 OF oPanel PIXEL //"Sim"###"Não"###"Ambos"

  	@ 110, 010 CHECKBOX oCheckDevolucao VAR aPeriod[6][2] PROMPT STR0264 + " - " + STR0265 OF oPanel SIZE 400, 020 PIXEL //"Devolução de Vendas"###"Considerar documentos de entrada do tipo devolução com cliente diferente do documento de saída." 
Return   

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadComercial
Carrega os parâmetros da área comercial.  

@Return aParameters Parâmetros que serão atualizados.  

@author  Valdiney V GOMES
@version P11
@since   25/06/2014
/*/
//-------------------------------------------------------------------
Static Function LoadComercial()
	Local aParameters		:= {}  
	Local aCarteira		:= BIXLoadParam( PARM_PERVENDA )
	Local aEntrega		:= BIXLoadParam( PARM_PERENTVE )
	Local lRepres			:= LoadRepres()
	Local cDupl			:= LoadComboOption( PARM_TESDUP )
	Local cEstoque		:= LoadComboOption( PARM_TESEST )
	Local lIgnoreClient	:= BIXGetParam( PARM_DEVVENDA, "L", .F. )
	
	aAdd( aParameters, { PARM_PERVENDA	, If( aCarteira == Nil, 0, nBIVal( aCarteira[3] ) ) } ) 
	aAdd( aParameters, { PARM_PERENTVE	, If( aEntrega == Nil, 0, nBIVal( aEntrega[3] ) ) } )
	aAdd( aParameters, { PARM_REPRES	, lRepres } )   	
	aAdd( aParameters, { PARM_TESDUP	, cDupl } )
	aAdd( aParameters, { PARM_TESEST	, cEstoque } )
	aAdd( aParameters, { PARM_DEVVENDA	, lIgnoreClient } )
Return aParameters  

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveComercial
Grava os parâmetros da área comercial.   

@Param aPeriod	 Parâmetros e valores que serão atualizados. 

@author  Valdiney V GOMES
@version P11
@since   25/06/2014
/*/
//-------------------------------------------------------------------
Static Function SaveComercial( aPeriod )
	Local nParameter := 0
	Local nOpcao	 := 0
	
	If ! ( BIXLinkStage() == 0 )
		For nParameter := 1 To Len( aPeriod )
			IF "BIX_TES" $ aPeriod[nParameter][1]
				IF aPeriod[nParameter][2] == STR0256 //"Sim"
					nOpcao := 1
				ElseIF aPeriod[nParameter][2] == STR0257 //"Não"
					nOpcao := 2
				Else
					nOpcao := 3
				EndIf
				
				BIXSaveParam( aPeriod[nParameter][1], cBIStr( nOpcao ), , .F.)
				
			ElseIf ( aPeriod[nParameter][1] <> PARM_REPRES )
				BIXSaveParam( aPeriod[nParameter][1], cBIStr( aPeriod[nParameter][2] ), , .F.)
			Else
				BIXSaveParam(aPeriod[nParameter][1], Iif(aPeriod[nParameter][2], "S", ""), , .F. )	
			EndIf  
		Next nParameter
		
		BIXUnLinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return   

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTxMoeada
Carrega o parâmetro que define se a taxa negociada será utilizada na
conversão de moedas.  

@Return aParameters Parâmetros que serão atualizados.  

@author  Marcia Junko
@version P11
@since   10/07/2014
/*/
//-------------------------------------------------------------------
Function LoadTxMoeda()
  	Local aRet := BIXLoadParam(PARM_TXMOEDA)

  	If aRet <> Nil
    	If !Empty( aRet[3] )
    		Return .T.
    	EndIf
  	EndIf
Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} IsLoadZero
Parâmetro que define se produtos sem saldo ou movimento devem ser levados
para a stage. 

@author  Valdiney V GOMES
@version P11
@since   23/09/2014
/*/
//-------------------------------------------------------------------
Function IsLoadZero()
  	Local aRet := BIXLoadParam(PARM_NOZERO)

  	If aRet <> Nil
    	If !Empty( aRet[3] )
    		Return .T.
    	EndIf
  	EndIf
Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} PersComFinMat
Grava os parâmetros genéricos da área comercial\finanças\materiais   

@Param lTxMoeda	Parâmetros que define se será utilizada a taxa negociada ou a cotaçao do dia. 
@Param lLoadZero 	Parâmetro que define se produtos sem saldo ou movimento devem ser considerados. 

@author  Marcia Junko
@version P11
@since   10/07/2014
/*/
//-------------------------------------------------------------------
Static Function PersComFinMat( lTxMoeda, lLoadZero )
	If ! ( BIXLinkStage() == 0 )
		BIXSaveParam(PARM_TXMOEDA	, Iif(lTxMoeda, "S", ""), , .F. )
		BIXSaveParam(PARM_NOZERO		, Iif(lLoadZero, "S", ""), , .F. )
		BIXUnlinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return   

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveDBParam
Grava o parâmetro correspondente a tecnologia de banco de dados
utilizada para Stage e subentendida para DW

@Param cValue	 Parâmetro contendo o banco de dados da Stage. 

@author  Tamara Clemente
@version P11
@since   04/08/2014
/*/
//-------------------------------------------------------------------
Function BIXSaveDBParam( cValue )
	Local aDB := {}
	Local nPos := 0

	//Mapeamento do Banco para armazenamento do parâmetro	
	aAdd(aDB,{MSSQL, 'M'})
	aAdd(aDB,{DB2, 'D'})	
	aAdd(aDB,{ORACLE, 'O'})	
	aAdd(aDB,{INFORMIX, 'I'})	
  
	nPos := aScan(ADB, {|x| AllTrim( x[1] ) == AllTrim( cValue ) })
    
	If ( nPos != 0 )
		BIXSaveParam(PARM_DBTYPE, aDB[nPos][2])					  
	EndIf 
Return   


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadMat
Carrega o parâmetro que define a quantidade de meses a serem considerados na fato de
carteira de qualidade.

@Return aParameters Parâmetros que serão atualizados.  

@author  Helio Leal
@version P11
@since   26/09/2014
/*/
//-------------------------------------------------------------------
Static Function LoadMat()
	Local aParameter		:= BIXLoadParam( PARM_CARTQUALI )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadMatCartComp
Carrega o parâmetro que define a quantidade de meses a serem considerados na fato de
carteira de compras.

@Return aParameters Parâmetros que serão atualizados.  

@author  Helio Leal
@version P11
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function LoadMatCartComp()
	Local aParameter		:= BIXLoadParam( PARM_CARTCOMPR )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveMat
Grava o parâmetro para área de materiais.   

@Param nPeriodo	Parâmetros que define a quantidade de meses a serem considerados para qualidade carteira.
@Param nPeriodCartComp	Parâmetros que define a quantidade de meses a serem considerados para carteira de compras.

@author  Helio Leal
@version P11
@since   26/09/2014
/*/
//-------------------------------------------------------------------
Static Function SaveMat( nPeriod, nPeriodCartComp )	
	If ! ( BIXLinkStage() == 0 )
		BIXSaveParam( PARM_CARTQUALI, cBIStr( nPeriod ), , .F.)  
		BIXSaveParam( PARM_CARTCOMPR, cBIStr( nPeriodCartComp ), , .F.)

		BIXUnLinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadProd
Carrega o parâmetro que define a quantidade de meses a serem considerados 
na fato de custo por operação da área de produção.

@Return aParameters Parâmetros que serão atualizados.  

@author  Tamara Clemente
@version P11
@since   06/10/2014
/*/
//-------------------------------------------------------------------
Static Function LoadProd()
	Local aParameter		:= BIXLoadParam( PARM_CUSTOPER )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadCartMP
Carrega o parâmetro que define a quantidade de meses a serem considerados 
na fato de matéria prima carteira da área de produção.

@Return aParameters Parâmetros que serão atualizados.  

@author  Márcia Junko
@version P11
@since   20/10/2014
/*/
//-------------------------------------------------------------------
Static Function LoadCartMP()
	Local aParameter		:= BIXLoadParam( PARM_CARTMP )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadCartPR
Carrega o parâmetro que define a quantidade de meses a serem considerados 
na fato de produção carteira da área de produção.

@Return aParameters Parâmetros que serão atualizados.  

@author  Márcia Junko
@version P11
@since   22/10/2014
/*/
//-------------------------------------------------------------------
Static Function LoadCartPR()
	Local aParameter		:= BIXLoadParam( PARM_CARTPR )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadCartMO
Carrega o parâmetro que define a quantidade de meses a serem considerados 
na fato de mão de obra carteira da área de produção.

@Return aParameters Parâmetros que serão atualizados.  

@author  Márcia Junko
@version P11
@since   22/10/2014
/*/
//-------------------------------------------------------------------
Static Function LoadCartMO()
	Local aParameter		:= BIXLoadParam( PARM_CARTMO )
	Local nParameter		:= 0
	
	If aParameter == Nil
		nParameter := 0
	Else
		nParameter := nBIVal( aParameter[3] )
	EndIf

Return nParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveProd
Grava o parâmetro para área de produção.   

@Param nCusOper	Parâmetro que define a quantidade de meses a serem 
				considerados na fato Custo por Operação.
@Param nCartMP	Parâmetro que define a quantidade de meses a serem 
				considerados na fato Matéria Prima Carteira.
@Param nCartPR	Parâmetro que define a quantidade de meses a serem 
				considerados na fato Produção Carteira.
@Param nCartPO	Parâmetro que define a quantidade de meses a serem 
				considerados na fato Mão de Obra Carteira.

@author  Tamara Clemente
@version P11
@since   06/10/2014
/*/
//-------------------------------------------------------------------
Static Function SaveProd( nCusOper, nCartMP, nCartPR, nCartMO )	
	If ! ( BIXLinkStage() == 0 )
		BIXSaveParam( PARM_CUSTOPER, cBIStr( nCusOper ), , .F.)  
		BIXSaveParam( PARM_CARTMP, cBIStr( nCartMP ), , .F.)
		BIXSaveParam( PARM_CARTPR, cBIStr( nCartPR ), , .F.)
		BIXSaveParam( PARM_CARTMO, cBIStr( nCartMO ), , .F.)

		BIXUnLinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadRepres
Função que carrega o conteúdo do parâmetro BIX_REPRES
@return lRepres	Indica se o representante será obtido através do cadastro do cliente, ao invés dos dados da nota/pedido.

@protected
@author  Marcia Junko
@version P11
@since   08/10/2014
/*/
//-------------------------------------------------------------------
Function LoadRepres()
  	Local aRet := BIXLoadParam(PARM_REPRES)

  	If aRet <> Nil
    	If !Empty( aRet[3] )
    		Return .T.
    	EndIf
  	EndIf
Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadComboOption
Função que converte o conteúdo de parâmetros do tipo combo
@return cTexto	Indica se o representante será obtido através do cadastro do cliente, ao invés dos dados da nota/pedido.

@protected
@author  Marcia Junko
@version P11
@since   27/10/2014
/*/
//-------------------------------------------------------------------
Function LoadComboOption( cOption )
  	Local aRet := BIXLoadParam(cOption)
  	Local cTexto	:= STR0258 //"Ambos"
  	Local cOpcao	:= ""	

  	If aRet <> Nil
    	If !Empty( aRet[3] )
    		cOpcao := Alltrim(aRet[3])
    		Do Case 
    			Case cOpcao == "1"
    				cTexto := STR0256 //"Sim"
    			Case cOpcao == "2"
    				cTexto := STR0257 //"Não"
    			Case cOpcao == "3"
    				cTexto := STR0258 //"Ambos"
    		End Case
    	EndIf
  	EndIf
Return cTexto

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveContaBloq
Grava o parâmetro para área de controladoria.   

@Param lCheck	Parâmetro que define se as contas bloqueadas serão ou não consideradas.

@author  Helio Leal
@version P11
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Static Function SaveContaBloq( lCheck )	
	If ! ( BIXLinkStage() == 0 )
		BIXSaveParam( PARM_CONTBL, iif( lCheck, "S", ""), , .F.)

		BIXUnLinkStage()
	Else 
		ApMsgStop(STR0073) //"Não foi possivel fazer a conexão com o banco de dados."
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadContaBloq
Carrega o parâmetro que define se as contas bloqueadas devem ser consideradas.

@author  Helio Leal
@version P11
@since   11/112014
/*/
//-------------------------------------------------------------------
Static Function LoadContaBloq()
	Local aParameter := BIXLoadParam( PARM_CONTBL )
		
	If aParameter <> Nil
    	If !Empty( aParameter[3] )
    		Return .T.
    	EndIf
  	EndIf
Return .F.