#include "tbiconn.ch"    
#Include "Protheus.ch"
#Include "FILEIO.ch"
#Include "UPDFIN011.ch"   

#DEFINE TABLE 		1
#DEFINE TRIGGER	2
#DEFINE PROC	 	3
#DEFINE FUN 		4
#DEFINE SEQ 		5
#DEFINE DROP 		6
#DEFINE IDX 		7
#DEFINE UPDTABLE 	8
#DEFINE ALTTABLE 	9
#DEFINE INSTABLE 	10

#DEFINE PROC_OK		'0'
#DEFINE PROC_WARNING	'1'
#DEFINE PROC_ERRO		'2'
#DEFINE PROC_INFO		'3'


//-------------------------------------------------------------------------------------
/*{Protheus.doc} U_UpdF011
Update para atualizacao de base referente a Integracao Protheus x RM Classis Net.
Cria as tabelas intermediarias (INT_)
Compila/Recompila todas as triggers/procedures/functions no SGDB.
Realiza ajustes no dicionario de dados para tabelas padrao Microsiga.

@author  Cesar A. Bianchi / Alberto Deviviente / Denis D. Almeida 
@version P11
@since 	 18/06/08
@return  Nil
*/
//-------------------------------------------------------------------------------------
User Function UpdF011()
Local cMsg := ""         

cArqEmp := "SigaMAT.Emp"   
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 
Private oSayStsRm
Private oSayStsPr
Private aVerCache 	:= {}
Private aCmpTRB 	:= {} //Array com a estrutura do arquivo de trabalho TRB
Private aCmpBrw		:= {}
Private cArqTRB 	:= ""
Private cIndTRB1	:= ""
Private nCod		:= 0
        
Set Dele On

cMsg += STR0001 //"Este programa tem como objetivo criar as Tabelas "
cMsg += STR0002 //"relacionadas a Integração do Microsiga Protheus x RM Classis Net. "
cMsg += STR0003 //"Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0004 //"Faça um backup dos dicionários e base de dados antes do processamento!" 

oMainWnd := MSDIALOG():Create()
oMainWnd:cName := "oMainWnd"
oMainWnd:cCaption := STR0005 //"Integração Microsiga Protheus x RM Classis Net"
oMainWnd:nLeft := 0
oMainWnd:nTop := 0
oMainWnd:nWidth := 540
oMainWnd:nHeight := 250
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit := {|| if( Aviso( STR0006, cMsg, {STR0007, STR0008}, 2 ) == 2 , (PxCProcTbl(), oMainWnd:End()), ( MsgAlert( STR0009), oMainWnd:End() ) ) }

//Controle das mensagens Aviso, MsgStop, MsgInfo e MsgAlert
lMsHelpAuto := .F.
oMainWnd:Activate()
                                
Return(.T.)      

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCProcTbl
Carrega as empresas existentes dentro do arquivo sigamat.emp e executa o Wizard para atualizacao da Base.

@author  Denis D. Almeida
@version P11
@since 	 18/06/08
@return  Nil
@protected
*/
//-------------------------------------------------------------------------------------
Function PxCProcTbl()    
Local lOpen     	:= .F. 				//Retorna se conseguiu acesso exclusivo a base de dados    
Local nInd 			:= 0
Local nPos 			:= 0
Local lExecutou  	:= .F.

Private lMSSQL	  	:= .f.
Private aRecnoSM0 	:= {}
Private aEmpsFils 	:= {}
Private nI 			:= 0            //Contador para laco
Private cDBProtheus := Space(50)   	//Variavel para armazenar o alias da base de dados do Protheus
Private cDBRM		:= Space(50) 	//Variavel para armazenar o alias da base de dados do CLASSIS.NET

Private cEndProt	:= Space(50)
Private cUsrProt	:= Space(50)
Private cSenProt	:= Space(50)
Private cEndCorp	:= Space(50)
Private cUsrCorp	:= Space(50)
Private cSenCorp	:= Space(50)

//Variavls utilizadas para controle de conexao das base (Protheus e RM) atraves do TOP
Private nAmbCLASSIS
Private nAmbTOP
Private cTopDataBase:= ""
Private cBaseRM 	:= ""
Private cTopServer 	:= ""
Private lTopOk   	:= .T.
Private cAlias 		:= GetNextAlias()
Private cQuery 		:= ""
Private cIniFile 	:= GetAdv97()
Private cLastConn	:= ""
Private cProtect
Private nPort
Private cSQLVersao  := ""
Private cPathWrap	:= ""
Private aCores		:= UdpF011LegCo()
Private lCriouArea	:= .F.
Private aArea		:= {}
Private lSucess		:= .T.

If !(cPaisLoc $ "BRA;MEX") //!(cPaisLoc $ "BRA;MEX;PTG;COL")
	#ifdef SPANISH
		MsgAlert("Esta rutina no esta homologada para uso en esta localizacion. Por favor, entre em contacto con el soporte TOTVS.")
	#else
		#ifdef ENGLISH
			MsgAlert("This routine is not approved for use in this localization. Please contact TOTVS support.")
		#else
			MsgAlert("Esta rotina não esta homologada para uso nesta localização. Por favor, entre em contato com o suporte TOTVS.")
		#endif
	#endif
	Return
EndIf

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		if SM0->M0_CODIGO == "99" //Desconsidera a empresa 99=Teste
			dbSkip()
			loop
		endif
  		If Ascan(aRecnoSM0,{ |x| x[2] == SM0->M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),SM0->M0_CODIGO})
		EndIf
		aAdd(aEmpsFils,{.F.,SM0->M0_CODIGO,AllTrim(SM0->M0_NOME),SM0->M0_CODFIL,alltrim(SM0->M0_FILIAL),Recno()})
		dbSkip()
	EndDo
	
	ASort(aRecnoSM0,,,{|x,y| x[2] < y[2] })
	
	If lOpen
		SM0->(dbGoto(aRecnoSM0[1,1]))
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		lMsFinalAuto := .F.
        
        //Cria area
		UpdF11TRB()

		//Seta a variavel para identificar o Banco de Dados Utilizado
		lMSSQL := "MSSQL"$Upper(TCGetDB())
		
		if lMSSQL //SQL Server
			//Busca a Versao do Banco de Dados SQL Server Utilizado
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,"SELECT @@version as VERSAO"), "INFOSQL", .F., .T.)
			cSQLVersao := INFOSQL->VERSAO
			INFOSQL->( dbCloseArea() )
			
			for nInd:=1 to 3
				cSQLVersao := AllTrim(SubStr(cSQLVersao,At(" ",cSQLVersao)))
			next nInd
			cSQLVersao := AllTrim(SubStr(cSQLVersao,1,At(" ",cSQLVersao)))
		endif
							
		//Monta a tela do Wizard
		lExecutou := PxCTblWiz()
				
		//Elimina o arquivo de trabalho
		UpdF11DelTRB()
		
		//Reseta environment
	    RpcClearEnv()
	endif 

endif

if lTopOk .and. lExecutou
	MsgAlert(STR0010) //Processamento Concluido
else
	MsgAlert(STR0011) //'Processamento Cancelado.'
endif

Return 

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCTblSQL
Cricao das tabelas INTERMEDIARIAS para Banco de Dados tipo SQL SERVER. 

@author  Denis D. Almeida
@version P11
@since 	 18/06/08
@return Nil
@protected
*/
//-------------------------------------------------------------------------------------
Function PxCTblSQL()  
Local cSQL 	 	:= "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_VERSION³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !TcCanOpen("INT_VERSION")
	cSQL += Chr(10) + " CREATE TABLE [dbo].[INT_VERSION]( "
	cSQL += Chr(10) + " [VER_ID] [int] IDENTITY(1,1) NOT NULL, "
	cSQL += Chr(10) + " [VER_FIELDNAME] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " [VER_MINIMA] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " [VER_OWNER] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " [VER_PAIS] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_VERSION] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[VER_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_VERSION",cSql,TABLE)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega a INT_VERSION                               ³
//³(Sempre carregar antes de criar as proximas tabelas)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
UpLoadVers()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TITULO           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TITULO")
	cSQL := " CREATE TABLE [dbo].[INT_TITULO]( "
	cSQL += Chr(10) + " 	[TIT_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_FILIAL] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_PREFIXO] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_NRDOC] [varchar](23) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_PARCELA] [varchar]("+ ClsTamX3("E1_PARCELA") +" ) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_TIPO] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_PAGREC] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_NATUREZA] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_COLIGADACLI] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_CLIENTE] [varchar]("+ ClsTamX3("A1_COD") +" ) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_NOMECLI] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_EMISSAO] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_VENCIMENTO] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_VALOR] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_VALORBAIXADO] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_DATABAIXA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_HISTORICO] [varchar](255) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_DESCONTO] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_MOEDA] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_NUMRA] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_VALORBOLSA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_MULTADIA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_MULTA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_JUROSDIA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_JUROS] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_CENTROCUSTO] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_ORIGEM] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_STATUS] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_FLAGSCONTA] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + " 	[TIT_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_IDTITULO] [varchar](9) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_IDLAN] [varchar](9) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_IDHABILITACAOFILIAL] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_TIPOPROC] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_RECNOSE1] [int] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_VALORCANCELADOBAIXA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TIT_ITEMCONTABIL] [varchar](9) NOT NULL,"
	cSQL += Chr(10) + "		[TIT_CLASSEVALOR] [varchar]("+ ClsTamX3("CTH_CLVL") +") NOT NULL,"
	cSQL += Chr(10) + "		[TIT_VALORBOLSAPONT] [float] NOT NULL DEFAULT 0,"
	If ClsVersion("TIT_VALORFIES")
		cSQL += Chr(10) + "		[TIT_VALORFIES] [float] NOT NULL DEFAULT 0,"
	EndIf
	cSQL += Chr(10) + "		[TIT_NUMEROINSC] [float] NOT NULL DEFAULT 0,"
	cSQL += Chr(10) + "		[TIT_PROCEL] [float] NOT NULL DEFAULT 0,"
	cSQL += Chr(10) + "		[TIT_BANCO] [varchar](3) NOT NULL DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_AGENCIA] [varchar](5) NOT NULL DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_CONTABCO] [varchar](10) NOT NULL DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_NOSSONUMERO] [varchar](20) NOT NULL DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_SERVICO] [varchar](10) NOT NULL DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_IDBOLETO] [float] NOT NULL DEFAULT 0, "
    If ClsVersion("TIT_IDPARCELA")
		cSQL += Chr(10) + "		[TIT_IDPARCELA] [int] NOT NULL DEFAULT 0, "
	EndIf
	If ClsVersion("TIT_TURMA")
		cSQL += Chr(10) + "		[TIT_TURMA] [varchar](20) NOT NULL DEFAULT ' ', "
	EndIf
 	If ClsVersion("TIT_PRODUTO")
		cSQL += Chr(10) + "		[TIT_PRODUTO] [varchar](15) NOT NULL DEFAULT ' ', "
	EndIf
	If ClsVersion("TIT_NENSINO")
		cSQL += Chr(10) + "		[TIT_NENSINO] [float] NOT NULL DEFAULT 0, "
	EndIf
	If ClsVersion("TIT_PLNPAG")
		cSQL += Chr(10) + "		[TIT_PLNPAG] [varchar](10) NOT NULL DEFAULT ' ', "
	EndIf
	cSQL += Chr(10) + "		[TIT_GRUPO] [varchar](2) DEFAULT ' ', "
	cSQL += Chr(10) + "		[TIT_PRFILIAL] [varchar](12) DEFAULT ' ', "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_TITULO] PRIMARY KEY CLUSTERED  "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[TIT_ID] ASC "
	cSQL += Chr(10) + " )  WITH  FILLFACTOR = 90 ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "	
	ClsSqlApply("INT_TITULO",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TIPODOCLOG       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TIPODOCLOG")
	cSQL := " CREATE TABLE [dbo].[INT_TIPODOCLOG]( "
	cSQL += Chr(10) + " 	[TOD_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_CODIGO] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_DESCRICAO] [varchar](40) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_PAGREG] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_EDEVOLUCAO] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TOD_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_TIPODOCLOG] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[TOD_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_TIPODOCLOG",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CCUSTOLOG        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CCUSTOLOG")
	cSQL := " CREATE TABLE [dbo].[INT_CCUSTOLOG]( "
	cSQL += Chr(10) + " 	[CCT_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_CODCUSTO] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_DESCRICAO] [varchar](40) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_PERMITELANC] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_STATUS] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_CODREDUZI] [varchar](25) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + " 	[CCT_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CCT_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_CCUSTOLOG] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[CCT_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_CCUSTOLOG",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_MOEDALOG         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_MOEDALOG")
	cSQL := " CREATE TABLE [dbo].[INT_MOEDALOG]( "
	cSQL += Chr(10) + " 	[MOE_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_MOEDA] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_SIMBOLO] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_DESCRICAO] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_DECIMAL] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_TIPO] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[MOE_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_MOEDALOG] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[MOE_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_MOEDALOG",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CLIENTE          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CLIENTE")
	cSQL := " CREATE TABLE [dbo].[INT_CLIENTE]( "
	cSQL += Chr(10) + " 	[CLI_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CODIGO] [varchar]("+ ClsTamX3("A1_COD") +" ) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_NOME] [varchar](40) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_PESSOA] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_NOMEFANTASIA] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ENDERECO] [varchar](140) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_BAIRRO] [varchar](30) NOT NULL, "    
	//Campo ESTADO (uf) tem tamanhos diferentes de acordo com o pais em uso
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + " 	[CLI_ESTADO] [varchar](5) NOT NULL, "
		cSQL += Chr(10) + " 	[CLI_ESTCOB] [varchar](5) NOT NULL, "
		cSQL += Chr(10) + " 	[CLI_ESTENTR] [varchar](5) NOT NULL, "
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + " 	[CLI_ESTADO] [varchar](2) NOT NULL, "
		cSQL += Chr(10) + " 	[CLI_ESTCOB] [varchar](2) NOT NULL, "
		cSQL += Chr(10) + " 	[CLI_ESTENTR] [varchar](2) NOT NULL, "
	Endif 
	cSQL += Chr(10) + " 	[CLI_CIDADE] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_IDPAIS] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_DESCPAIS] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CEP] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_TEL] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_TELEX] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_FAX] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_RG] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_DTNASC] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CGC] [varchar](14) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_INSCESTADUAL] [varchar](18) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_INSCMUNICIPAL] [varchar](18) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_EMAIL] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ENDCOB] [varchar](140) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_BAIRROCOB] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CEPCOB] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CIDADECOB] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ENDENTREGA] [varchar](140) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_BAIRROENTR] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CEPENTR] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CIDADEENTR] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_CONTATO] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ATIVO] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + " 	[CLI_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CLI_PROCIMPORT] [varchar](1) NOT NULL, "
	If ClsVersion("CLI_CODMUN")
		cSQL += Chr(10) + " 	[CLI_CODMUN] [varchar](5) NOT NULL, "
	EndIf
	cSQL += Chr(10) + " 	[CLI_GRUPO] [varchar](2) NULL, "
	cSQL += Chr(10) + " 	[CLI_PRFILIAL] [varchar](12)NULL, "	
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_CLIENTE] PRIMARY KEY CLUSTERED  "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[CLI_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_CLIENTE",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_FUNC             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_FUNC")
	cSQL := " CREATE TABLE [dbo].[INT_FUNC]( "
	cSQL += Chr(10) + " 	[FUN_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_MAT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CODPESSOA] [float] NOT NULL, "
	//Campos que só existem em alguns paises
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + " 	[FUN_PRINOM] [varchar](30) NOT NULL, "	
		cSQL += Chr(10) + " 	[FUN_SEGNOM] [varchar](30) , "	
		cSQL += Chr(10) + " 	[FUN_PRISOBR] [varchar](30) , "	
		cSQL += Chr(10) + " 	[FUN_SEGSOBR] [varchar](30) , "	
		cSQL += Chr(10) + " 	[FUN_PROCESS] [varchar]("+AllTrim(Str(TamSx3('RCH_PROCESS')[1]))+") NOT NULL, "
	endif
	cSQL += Chr(10) + " 	[FUN_NOME] [varchar]("+AllTrim(Str(TamSx3('RA_NOME')[1]))+") NOT NULL, "	//Manter este campo, mesmo se o ambiente for MEXICO - SIGA3286
	cSQL += Chr(10) + " 	[FUN_APELIDO] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_DTNASCIMENTO] [datetime] NOT NULL, "     
	cSQL += Chr(10) + " 	[FUN_ESTADOCIVIL] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_SEXO] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_NACIONAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ENDERECO] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_COMPLEMENTO] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CEP] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_BAIRRO] [varchar](30) NOT NULL, "
	//Campos que existem em varios paises, mas com tamanhos diferentes
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + " 	[FUN_ESTADO] [varchar](5) NOT NULL, "
		cSQL += Chr(10) + " 	[FUN_ESTADONATAL] [varchar](5) NOT NULL, "	
		cSQL += Chr(10) + " 	[FUN_UFCARTTRAB] [varchar](5) NOT NULL, "		
		cSQL += Chr(10) + " 	[FUN_NATURAL] [varchar](5) NOT NULL, "
		cSQL += Chr(10) + " 	[FUN_CPF] [varchar](13) NOT NULL, "
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + " 	[FUN_ESTADO] [varchar](2) NOT NULL, "
		cSQL += Chr(10) + " 	[FUN_ESTADONATAL] [varchar](2) NOT NULL, "
		cSQL += Chr(10) + " 	[FUN_UFCARTTRAB] [varchar](2) NOT NULL, "		
		cSQL += Chr(10) + " 	[FUN_NATURAL] [varchar](2) NOT NULL, "
		cSQL += Chr(10) + " 	[FUN_CPF] [varchar](11) NOT NULL, "
	endif
	cSQL += Chr(10) + " 	[FUN_CIDADE] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_REGISTROPROF] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_TELEFONE] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_RG] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_DTEMISSAORG] [datetime] NOT NULL, "       
	cSQL += Chr(10) + " 	[FUN_RGORG] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_TITULOELEITOR] [varchar](12) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ZONASECAO] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CARTEIRATRAB] [varchar](7) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_SERIECARTTRAB] [varchar](5) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_HABILIT] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_RESERVISTA] [varchar](12) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_EMAIL] [varchar](50) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_RACACOR] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_DEFISICA] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CARGO] [varchar](5) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_PROFISSAO] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ADMISSAO] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CODTITULACAO] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_CODSITUACAO] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_FUNCAO] [varchar](5) NOT NULL, "
	If ClsVersion("FUN_GRAUINSTRUCAO")
		cSQL += Chr(10) + " 	[FUN_GRAUINSTRUCAO] [varchar](3) NOT NULL, "
	EndIf
	cSQL += Chr(10) + " 	[FUN_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ROTGRAVA] [varchar](7) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[FUN_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_FUNC] PRIMARY KEY CLUSTERED  "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[FUN_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_FUNC",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TITULACAOLOG     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TITULACAOLOG")
	cSQL := " CREATE TABLE [dbo].[INT_TITULACAOLOG]( "
	cSQL += Chr(10) + " 	[TTL_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_CODIGO] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_DESCRICAO] [varchar](55) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_OBSIMPORT] [varchar](250) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_USUGRAVA] [varchar](30) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_ROTIMPORT] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_PROCIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[TTL_ID] [int] NOT NULL identity(1,1), "
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_TITULACAOLOG] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[TTL_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_TITULACAOLOG",cSql,TABLE)
endif
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_SR5INCOSNSIS     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_SR5INCOSNSIS")
	cSQL := " CREATE TABLE [dbo].[INT_SR5INCOSNSIS]( "
	cSQL += Chr(10) + " 	[R5I_ID] [int] IDENTITY(1,1) NOT NULL, "
	cSQL += Chr(10) + " 	[R5I_OBSITEM] [varchar](3826) COLLATE Latin1_General_CI_AS NULL,"
	cSQL += Chr(10) + " 	[R5I_DATA] [varchar](8) COLLATE Latin1_General_CI_AS NULL,	"
	cSQL += Chr(10) + " 	[R5I_HORA] [varchar](8) COLLATE Latin1_General_CI_AS NULL	"
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_SR5INCOSNSIS",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TAREFA           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TAREFA")
	cSQL := " CREATE TABLE [dbo].[INT_TAREFA]( "
	cSQL += Chr(10) + " 	[TAR_ID] [int] IDENTITY(1,1) NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_COLIGADA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_FILIAL] [varchar](2) NOT NULL,"
	cSQL += Chr(10) + "	[TAR_CODSIMULAC] [varchar](20) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_CODPROF] [varchar](6) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_TITULACAO] [varchar](2) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_CCUSTO] [varchar](20) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_DATAINI] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_DATAFIM] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_AULASEMANA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_QTDNOT] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_VALORFIXO] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_VALORHORA] [float] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_QTDHORA] [float], "
	cSQL += Chr(10) + " 	[TAR_CODGRUPOATIV] [varchar](10) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_IDATIVIDADE] [INT],"
	cSQL += Chr(10) + " 	[TAR_TIPOFALTA] [varchar](1) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_QTDFALTA] [float],"
	cSQL += Chr(10) + " 	[TAR_TIPOTAREFA] [varchar](1) NOT NULL,"
	//cSQL += Chr(10) + " 	[TAR_DESCONSPONTO] [varchar](1) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[TAR_HORAGRAVA] [varchar](8) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_USUGRAVA] [varchar](30) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_STATUSIMPORT] [varchar](1) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_ROTIMPORT] [varchar](6) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_ROTGRAVA] [varchar](6) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_OBSIMPORT] [varchar](250) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_PROCIMPORT] [varchar](1) NOT NULL,"
	cSQL += Chr(10) + " 	[TAR_ITEMCONTABIL] [varchar](9) NOT NULL,"
	cSQL += Chr(10) + "	[TAR_CLASSEVALOR] [varchar](9) NOT NULL,"
	cSQL += Chr(10) + "	[TAR_CONTEXTO] [INT] NOT NULL DEFAULT 0,"
	cSQL += Chr(10) + " 	[TAR_TIPOATV] [varchar](1) NOT NULL DEFAULT ' ',"
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_TAREFA] PRIMARY KEY CLUSTERED  "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[TAR_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_TAREFA",cSql,TABLE)
endif

if cSQLVersao == "2000"
	cSQL := " IF NOT EXISTS (SELECT * FROM sysindexes WHERE id = OBJECT_ID(N'[dbo].[INT_TAREFA]') AND name = N'INT_TAREFA_UNQ')	"
else
	cSQL := " IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[INT_TAREFA]') AND name = N'INT_TAREFA_UNQ')	"
endif
cSQL += Chr(10) + " BEGIN "
cSQL += Chr(10) + " CREATE UNIQUE NONCLUSTERED INDEX [INT_TAREFA_UNQ] ON [dbo].[INT_TAREFA] "
cSQL += Chr(10) + " ( "
cSQL += Chr(10) + " 	[TAR_ID] ASC "
cSQL += Chr(10) + " ) ON [PRIMARY] "
cSQL += Chr(10) + " END "
ClsSqlApply("INT_TAREFA_UNQ",cSql,IDX)

if cSQLVersao == "2000"
	cSQL := " IF NOT EXISTS (SELECT * FROM sysindexes WHERE id = OBJECT_ID(N'[dbo].[INT_TAREFA]') AND name = N'INT_TAREFA01')	"
else
	cSQL := " IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[INT_TAREFA]') AND name = N'INT_TAREFA01')	"
endif
cSQL += Chr(10) + " CREATE NONCLUSTERED INDEX [INT_TAREFA01] ON [dbo].[INT_TAREFA] 	"
cSQL += Chr(10) + " ( "
cSQL += Chr(10) + " 	[TAR_ID] ASC, "
cSQL += Chr(10) + " 	[TAR_COLIGADA] ASC, "
cSQL += Chr(10) + " 	[TAR_FILIAL] ASC, "
cSQL += Chr(10) + " 	[TAR_CODPROF] ASC, "
cSQL += Chr(10) + " 	[TAR_TITULACAO] ASC, "
cSQL += Chr(10) + " 	[TAR_CCUSTO] ASC, "
cSQL += Chr(10) + " 	[TAR_DATAINI] ASC, "
cSQL += Chr(10) + " 	[TAR_DATAFIM] ASC "
cSQL += Chr(10) + " ) ON [PRIMARY] "
ClsSqlApply("INT_TAREFA01",cSql,IDX)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_ATIVIDADE        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_ATIVIDADE")
	cSQL := " CREATE TABLE [dbo].[INT_ATIVIDADE]("
	cSQL += Chr(10) + "	[ATI_ID] INT IDENTITY(1,1),"
	cSQL += Chr(10) + "	[ATI_COLIGADA] FLOAT NOT NULL,"
	cSQL += Chr(10) + "	[ATI_TIPOATV] VARCHAR(1) NOT NULL,"
	cSQL += Chr(10) + "	[ATI_IDATIVIDADE] INT NOT NULL,"
	cSQL += Chr(10) + "	[ATI_FILIAL] VARCHAR(2) NOT NULL,"
	cSQL += Chr(10) + "	[ATI_DESCRICAO] VARCHAR(30) NULL,"
	cSQL += Chr(10) + "	[ATI_DATAGRAVA] DATETIME NULL,"
	cSQL += Chr(10) + "	[ATI_HORAGRAVA] VARCHAR(8) NULL,"
	cSQL += Chr(10) + "	[ATI_USUGRAVA] VARCHAR(30) NULL,"
	cSQL += Chr(10) + "	[ATI_STATUSIMPORT] VARCHAR(1) NULL,"
	cSQL += Chr(10) + "	[ATI_ROTIMPORT] VARCHAR(6) NULL,"
	cSQL += Chr(10) + "	[ATI_ROTGRAVA] VARCHAR(6) NULL,"
	cSQL += Chr(10) + "	[ATI_OBSIMPORT] VARCHAR(250) NULL,"
	cSQL += Chr(10) + "	[ATI_PROCIMPORT] VARCHAR(1) NULL,"
	cSQL += Chr(10) + "		"
	cSQL += Chr(10) + " CONSTRAINT [PKINT_ATIVIDADE] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + "	     [ATI_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + ") ON [PRIMARY] "
	ClsSqlApply("INT_ATIVIDADE",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela LOG_TRANSACTION      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("LOG_TRANSACTION")
	cSQL := " CREATE TABLE [dbo].[LOG_TRANSACTION]( "
	cSQL += Chr(10) + " 	[COL_ID] [NUMERIC](18, 0) IDENTITY(1,1) NOT NULL, "
	cSQL += Chr(10) + " 	[COL_USER] [VARCHAR](50) COLLATE Latin1_General_CI_AS NOT NULL,	"
	cSQL += Chr(10) + " 	[COL_DATA] [VARCHAR](10) COLLATE Latin1_General_CI_AS NOT NULL,	"
	cSQL += Chr(10) + " 	[COL_HORA] [VARCHAR](8) COLLATE Latin1_General_CI_AS NOT NULL,	"
	cSQL += Chr(10) + " 	[COL_PROCESS] [VARCHAR](800) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[COL_ROTINA] [VARCHAR](20) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[COL_PRODUTO] [VARCHAR](60) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[COL_HOSTNAME] [VARCHAR](60) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[COL_RAISERROR] [INT] NOT NULL, "
	cSQL += Chr(10) + " 	[COL_TYPEOPER] [VARCHAR](1) COLLATE Latin1_General_CI_AS NULL,	"
	cSQL += Chr(10) + " 	[COL_IDROTINAP] [NVARCHAR](15) COLLATE Latin1_General_CI_AS NULL,"
	cSQL += Chr(10) + " 	[COL_COMANDSQL] [VARCHAR](3826) COLLATE Latin1_General_CI_AS NULL"
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("LOG_TRANSACTION",cSql,TABLE)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CONTACXALOG      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CONTACXALOG")
	cSQL := " CREATE TABLE [dbo].[INT_CONTACXALOG]( "
	cSQL += Chr(10) + " 	[CXA_ID] [int] IDENTITY(1,1) NOT NULL , "
	cSQL += Chr(10) + " 	[CXA_COLIGADA] [numeric](2, 0) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_FILIAL] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CODCXA] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_DESCRICAO] [varchar](40) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_BANCO] [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_AGENCIA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_NOMEAGE] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CONTA] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_DIGCONTA] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CEDENTE] [varchar](50) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CODCEDENTE] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CARTEIRA]  [varchar](3) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_TIPOCARTEIRA] [numeric](2, 0) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_NREDUZ] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_SALATU]  [float] NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_ATIVA] [numeric](2, 0) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_BAIRRO] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_END] [varchar](40) NOT NULL, "
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + " 	[CXA_EST] [varchar](5) NOT NULL, "
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + " 	[CXA_EST] [varchar](2) NOT NULL, "
	EndIf
	cSQL += Chr(10) + " 	[CXA_MUN] [varchar](32) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_CEP] [varchar](9) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_PAIS] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_TEL] [varchar](15) NOT NULL, "	        
	cSQL += Chr(10) + " 	[CXA_DATAGRAVA] [datetime] NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_HORAGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_USUGRAVA] [varchar](8) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_STATUSIMPORT] [varchar](1) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_ROTIMPORT] [varchar](6) NOT NULL, "	
	cSQL += Chr(10) + " 	[CXA_ROTGRAVA] [varchar](6) NOT NULL, "
	cSQL += Chr(10) + " 	[CXA_OBSIMPORT] [varchar](250), "
	cSQL += Chr(10) + " 	[CXA_PROCIMPORT] [varchar](1) NOT NULL, "	
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_CONTACXALOG] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[CXA_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_CONTACXALOG",cSql,TABLE)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela INT_ALUNO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TcCanOpen("INT_ALUNO")
	cSQL := "CREATE TABLE [dbo].[INT_ALUNO]( "
	cSQL +=	 Chr(10) + " [ALU_COLIGADA] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [ALU_CODPESSOA] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [ALU_NUMRA] [varchar](20) NOT NULL, "
	cSQL +=	 Chr(10) + " [ALU_NOME] [varchar](45) NOT NULL, "
	cSQL +=	 Chr(10) + " [ALU_CODCFO] [varchar](6) NOT NULL, "
	If ClsVersion("ALU_PRIMEIRONOME")
		cSQL +=	 Chr(10) + " [ALU_PRIMEIRONOME] [varchar](40) NOT NULL DEFAULT ' ', "
	EndIf
	If ClsVersion("ALU_SOBRENOMEPAI")
		cSQL +=	 Chr(10) + " [ALU_SOBRENOMEPAI] [varchar](40) NOT NULL DEFAULT ' ', "
	EndIf
	If ClsVersion("ALU_SOBRENOMEMAE")
		cSQL +=	 Chr(10) + " [ALU_SOBRENOMEMAE] [varchar](40) NOT NULL DEFAULT ' ', "
	EndIf
	cSQL +=	 Chr(10) + " CONSTRAINT [PK_INT_ALUNO] UNIQUE "
	cSQL +=	 Chr(10) + " ( [ALU_COLIGADA] ASC, [ALU_CODPESSOA] ASC, [ALU_NUMRA] ASC) ON [PRIMARY]) ON [PRIMARY]"
	ClsSqlApply("INT_ALUNO",cSql,TABLE)
	
Else //Tabela ja existe
	
	//Altera a Constraint de Chave Unica
	//Dropa a Constraint PK_INT_ALUNO
	cSQL := " IF EXISTS (SELECT * FROM sysindexes WHERE id = OBJECT_ID(N'[dbo].[INT_ALUNO]') AND name = N'PK_INT_ALUNO')"
	cSQL +=	 Chr(10) + " ALTER TABLE [dbo].[INT_ALUNO] DROP CONSTRAINT [PK_INT_ALUNO]"
	ClsSqlApply("PK_INT_ALUNO",cSql,IDX)
	
	//Criando a nova Constraint PK_INT_ALUNO
	cSQL := "ALTER TABLE INT_ALUNO ADD CONSTRAINT PK_INT_ALUNO UNIQUE (ALU_COLIGADA, ALU_CODPESSOA, ALU_NUMRA)"
	ClsSqlApply("PK_INT_ALUNO",cSql,IDX)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela INT_BOLSA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TcCanOpen("INT_BOLSA")
	cSQL := "CREATE TABLE [dbo].[INT_BOLSA]( "
	cSQL +=	 Chr(10) + " [BOL_COLIGADA] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_FILIAL] [varchar](2) NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_CODBOLSA] [varchar](10) NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_CODCFO] [varchar](6) NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_NOME] [varchar](60) NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_VALOR] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_IDPARCELA] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_IDLAN] [float] NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_FIES] [varchar](1) NOT NULL, "
	cSQL +=	 Chr(10) + " [BOL_NUMRA] [varchar](20) NOT NULL, "
	cSQL +=  Chr(10) + "  CONSTRAINT [PK_INT_BOLSA] PRIMARY KEY CLUSTERED "
	cSQL +=  Chr(10) + " ( "
	cSQL +=  Chr(10) + " 	[BOL_COLIGADA] ASC, "
	cSQL +=  Chr(10) + " 	[BOL_FILIAL] ASC, "
	cSQL +=  Chr(10) + " 	[BOL_IDLAN] ASC, "
	cSQL +=  Chr(10) + " 	[BOL_CODBOLSA] ASC "
	cSQL +=  Chr(10) + " ) ON [PRIMARY] "
	cSQL +=  Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_BOLSA",cSql,TABLE)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_PARAM      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_PARAM")
	cSQL := " CREATE TABLE [dbo].[INT_PARAM]( "
	cSQL += Chr(10) + " 	[PAR_ID] [int] IDENTITY(1,1) NOT NULL , "
	cSQL += Chr(10) + " 	[PAR_EMP] [varchar](2) NOT NULL, "
	cSQL += Chr(10) + " 	[PAR_NOME] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[PAR_CONTENT] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[PAR_DESCRICAO] [varchar](50) NOT NULL, "
	cSQL += Chr(10) + " 	[PAR_TIPO] [varchar](15) NOT NULL, "
	cSQL += Chr(10) + " 	[PAR_VALTYPE] [char](1) NOT NULL, " 
	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_PARAM] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + " 	[PAR_ID] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_PARAM",cSql,TABLE)
Endif

// Cria a INT_NACIONALIDADE
If !TCCanOpen("INT_NACIONALIDADE")
   cSQL := "CREATE TABLE INT_NACIONALIDADE ("
   cSQL += Chr(10) + "   NAC_ID        INT NOT NULL,"
   cSQL += Chr(10) + "   NAC_COLIGADA  VARCHAR(2) NOT NULL,"
   cSQL += Chr(10) + "   NAC_FILIAL    VARCHAR(12) NOT NULL,"
   cSQL += Chr(10) + "   NAC_COD_PR    VARCHAR(6) NULL,"
   cSQL += Chr(10) + "   NAC_COD_RM    VARCHAR(3) NULL,"
   cSQL += Chr(10) + "   NAC_DESCRICAO VARCHAR(55) NOT NULL,"
   cSQL += Chr(10) + "   PRIMARY KEY (NAC_ID)"
   cSQL += Chr(10) + ")"
   ClsSqlApply("INT_NACIONALIDADE", cSql, TABLE)

   cSQL := "CREATE UNIQUE INDEX NAC_UNQ ON INT_NACIONALIDADE(NAC_COLIGADA, NAC_FILIAL, NAC_COD_PR, NAC_COD_RM)"
   ClsSqlApply("NAC_UNQ", cSql, IDX)
EndIf

//Criacao da tabela INT_GRUPOEMPRESA
if !TCCanOpen("INT_GRUPOEMPRESA")
	cSQL := " CREATE TABLE [dbo].[INT_GRUPOEMPRESA]( "
	cSQL += Chr(10) + " 	[GRP_COLIGADA] [varchar](10) NOT NULL, "
	cSQL += Chr(10) + " 	[GRP_RMFILIAL ] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[GRP_GRUPO] [varchar](20) NOT NULL, "
	cSQL += Chr(10) + " 	[GRP_PRFILIAL ] [varchar](20) NOT NULL, "

	cSQL += Chr(10) + "  CONSTRAINT [PK_INT_FILIAL] PRIMARY KEY CLUSTERED "
	cSQL += Chr(10) + " ( "
	cSQL += Chr(10) + "	[GRP_COLIGADA] ASC, "
   	cSQL += Chr(10) + "	[GRP_RMFILIAL] ASC "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	ClsSqlApply("INT_GRUPOEMPRESA",cSql,TABLE)
Endif


Return 

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCTblORA
Cricao das tabelas INTERMEDIARIAS para Banco de Dados tipo ORACLE DATABASE. 

@author  Alberto Deviciente
@version P11
@since 	 18/06/08
@return Nil
@protected
*/
//-------------------------------------------------------------------------------------
Function PxCTblORA()  
Local cSQL 	 	:= "" 
Local lOra11g	:= PxCOraVer()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_VERSION³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !TcCanOpen("INT_VERSION")

	cSQL := "create table INT_VERSION "
	cSQL += Chr(10) + "( "
	cSQL += Chr(10) + "  VER_ID				NUMBER not null, "
	cSQL += Chr(10) + "  VER_FIELDNAME     VARCHAR2(30) not null, "
	cSQL += Chr(10) + "  VER_MINIMA			VARCHAR2(20) not null, "
	cSQL += Chr(10) + "  VER_OWNER			VARCHAR(2) not null, "
	cSQL += Chr(10) + "  VER_PAIS			VARCHAR(3) not null, "
	cSQL += Chr(10) + "  CONSTRAINT PK_number_VERSION PRIMARY key (VER_ID) "
	cSQL += Chr(10) + ") "
	ClsSqlApply("INT_VERSION",cSql,TABLE)
		
	/* Criando coluna AutoNumber para a tabela INT_TITULO */
	cSQL := "create sequence INT_VERSION_seq"
	ClsSqlApply("INT_VERSION_seq",cSql,SEQ)	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega a INT_VERSION                               ³
//³(Sempre carregar antes de criar as proximas tabelas)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
UpLoadVers()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_VERSION')
	cSQL := "CREATE OR REPLACE TRIGGER INT_VERSION"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_VERSION"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    if lOra11g
   		cSQL += Chr(10) + "	    :new.VER_ID:=INT_VERSION_seq.nextval;"
    else
		cSQL += Chr(10) + "select INT_VERSION_seq.nextval"
		cSQL += Chr(10) + "into :new.VER_ID from dual;"
	Endif
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_VERSION",cSql,SEQ)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TITULO           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TITULO")
	cSQL := "create table INT_TITULO"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  TIT_COLIGADA            NUMBER not null,"
	cSQL += Chr(10) + "  TIT_FILIAL              VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TIT_PREFIXO             VARCHAR2(3) not null,"
	cSQL += Chr(10) + "  TIT_NRDOC               VARCHAR2(23) not null,"
	cSQL += Chr(10) + "  TIT_PARCELA             VARCHAR2("+ ClsTamX3("E1_PARCELA") +" ) not null,"
	cSQL += Chr(10) + "  TIT_TIPO                VARCHAR2(3) not null,"
	cSQL += Chr(10) + "  TIT_PAGREC              NUMBER not null,"
	cSQL += Chr(10) + "  TIT_NATUREZA            VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TIT_COLIGADACLI         NUMBER not null,"
	cSQL += Chr(10) + "  TIT_CLIENTE             VARCHAR2("+ ClsTamX3("A1_COD") +" ) not null,"
	cSQL += Chr(10) + "  TIT_NOMECLI             VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  TIT_EMISSAO             DATE not null,"
	cSQL += Chr(10) + "  TIT_VENCIMENTO          DATE not null,"
	cSQL += Chr(10) + "  TIT_VALOR               NUMBER not null,"
	cSQL += Chr(10) + "  TIT_VALORBAIXADO        NUMBER not null,"
	cSQL += Chr(10) + "  TIT_DATABAIXA           DATE not null,"
	cSQL += Chr(10) + "  TIT_HISTORICO           VARCHAR2(255) not null,"
	cSQL += Chr(10) + "  TIT_DESCONTO            NUMBER not null,"
	cSQL += Chr(10) + "  TIT_MOEDA               VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TIT_NUMRA               VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  TIT_VALORBOLSA          NUMBER not null,"
	cSQL += Chr(10) + "  TIT_MULTADIA            NUMBER not null,"
	cSQL += Chr(10) + "  TIT_MULTA               NUMBER not null,"
	cSQL += Chr(10) + "  TIT_JUROSDIA            NUMBER not null,"
	cSQL += Chr(10) + "  TIT_JUROS               NUMBER not null,"
	cSQL += Chr(10) + "  TIT_CENTROCUSTO         VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  TIT_ORIGEM              VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  TIT_STATUS              VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TIT_DATAGRAVA           DATE not null,"
	cSQL += Chr(10) + "  TIT_HORAGRAVA           VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  TIT_USUGRAVA            VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  TIT_STATUSIMPORT        VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TIT_ROTIMPORT           VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TIT_FLAGSCONTA          VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TIT_ID                  NUMBER not null,"
	cSQL += Chr(10) + "  TIT_ROTGRAVA            VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TIT_OBSIMPORT           VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  TIT_PROCIMPORT          VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TIT_IDTITULO            VARCHAR2(9) not null,"
	cSQL += Chr(10) + "  TIT_IDLAN               VARCHAR2(9) not null,"
	cSQL += Chr(10) + "  TIT_IDHABILITACAOFILIAL NUMBER not null,"
	cSQL += Chr(10) + "  TIT_TIPOPROC            VARCHAR2(3) not null,"
	cSQL += Chr(10) + "  TIT_RECNOSE1            NUMBER not null,"
	cSQL += Chr(10) + "  TIT_VALORCANCELADOBAIXA NUMBER not null,"
	cSQL += Chr(10) + "  TIT_ITEMCONTABIL        VARCHAR2(9) not null,"
	cSQL += Chr(10) + "  TIT_CLASSEVALOR         VARCHAR2("+ ClsTamX3("CTH_CLVL") +") not null,"
	cSQL += Chr(10) + "  TIT_VALORBOLSAPONT   	  NUMBER DEFAULT 0 not null,"
	If ClsVersion("TIT_VALORFIES")
		cSQL += Chr(10) + "  TIT_VALORFIES   	      NUMBER DEFAULT 0 not null,"
	EndIf
	cSQL += Chr(10) + "  TIT_NUMEROINSC   	 	  NUMBER DEFAULT 0 not null,"
	cSQL += Chr(10) + "  TIT_PROCEL   	 		  NUMBER DEFAULT 0 not null,"
	cSQL += Chr(10) + "  TIT_BANCO 				  VARCHAR2(3) DEFAULT ' ' NOT NULL , "
	cSQL += Chr(10) + "  TIT_AGENCIA 			  VARCHAR2(5) DEFAULT ' ' NOT NULL, "
	cSQL += Chr(10) + "  TIT_CONTABCO 			  VARCHAR2(10) DEFAULT ' ' NOT NULL, "
	cSQL += Chr(10) + "  TIT_NOSSONUMERO 		  VARCHAR2(20) DEFAULT ' ' NOT NULL, "
	cSQL += Chr(10) + "  TIT_IDBOLETO 			  FLOAT DEFAULT 0 NOT NULL, "
	If ClsVersion("TIT_IDPARCELA")
		cSQL += Chr(10) + "  TIT_IDPARCELA 			  NUMBER(8) DEFAULT 0 NOT NULL, "
	EndIf
	If ClsVersion("TIT_TURMA")
		cSQL += Chr(10) + "  TIT_TURMA 				  VARCHAR2(20) DEFAULT ' ' NOT NULL, "
	EndIf
    If ClsVersion("TIT_PRODUTO")
		cSQL += Chr(10) + "  TIT_PRODUTO 			  VARCHAR2(15) DEFAULT ' ' NOT NULL, "
	EndIf
	If ClsVersion("TIT_NENSINO")
		cSQL += Chr(10) + "  TIT_NENSINO 			  NUMBER(10) DEFAULT 0 NOT NULL, "
	EndIf
	If ClsVersion("TIT_PLNPAG")
		cSQL += Chr(10) + "  TIT_PLNPAG 			  VARCHAR2(10) DEFAULT ' ' NOT NULL, "
	EndIf
	cSQL += Chr(10) + "  TIT_GRUPO					  VARCHAR2(2) DEFAULT ' ' , "
	cSQL += Chr(10) + "  TIT_PRFILIAL	 			  VARCHAR2(12) DEFAULT 0 , "
	cSQL += Chr(10) + "  CONSTRAINT PK_number_TITULO PRIMARY key (TIT_ID) "
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_TITULO",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_TITULO */
	cSQL := "create sequence INT_TITULO_seq"
	ClsSqlApply("INT_TITULO_seq",cSql,SEQ)
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_TITULO')
	cSQL := "CREATE OR REPLACE TRIGGER INT_TITULO"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_TITULO"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    if lOra11g
   		cSQL += Chr(10) + "	    :new.TIT_ID:=INT_TITULO_seq.nextval;"
    else
		cSQL += Chr(10) + "select INT_TITULO_seq.nextval"
		cSQL += Chr(10) + "into :new.TIT_ID from dual;"
	Endif
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_TITULO",cSql,SEQ)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TIPODOCLOG       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TIPODOCLOG")
	cSQL := "create table INT_TIPODOCLOG"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  TOD_COLIGADA     NUMBER not null,"
	cSQL += Chr(10) + "  TOD_FILIAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TOD_CODIGO       VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TOD_DESCRICAO    VARCHAR2(40) not null,"
	cSQL += Chr(10) + "  TOD_PAGREG       NUMBER not null,"
	cSQL += Chr(10) + "  TOD_EDEVOLUCAO   NUMBER not null,"
	cSQL += Chr(10) + "  TOD_DATAGRAVA    DATE not null,"
	cSQL += Chr(10) + "  TOD_HORAGRAVA    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TOD_STATUSIMPORT VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TOD_OBSIMPORT    VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  TOD_USUGRAVA     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  TOD_ROTIMPORT    VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TOD_ROTGRAVA     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TOD_PROCIMPORT   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TOD_ID           NUMBER not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_TIPODOCLOG PRIMARY key (TOD_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_TIPODOCLOG",cSql,TABLE)

	/* Criando coluna AutoNumber para a tabela INT_TIPODOCLOG */
	cSQL := "create sequence INT_TIPODOCLOG_seq"
	ClsSqlApply("INT_TIPODOCLOG_seq",cSql,SEQ)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_TIPODOCLOG')
	cSQL := "CREATE OR REPLACE TRIGGER INT_TIPODOCLOG"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_TIPODOCLOG"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    if lOra11g
		cSQL += Chr(10) + "  :new.TOD_ID:=INT_TIPODOCLOG_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_TIPODOCLOG_seq.nextval"
		cSQL += Chr(10) + "into :new.TOD_ID from dual;"
	Endif
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_TIPODOCLOG",cSql,SEQ)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CCUSTOLOG        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CCUSTOLOG")				
	cSQL := "create table INT_CCUSTOLOG"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  CCT_COLIGADA     NUMBER not null,"
	cSQL += Chr(10) + "  CCT_FILIAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  CCT_CODCUSTO     VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  CCT_DESCRICAO    VARCHAR2(40) not null,"
	cSQL += Chr(10) + "  CCT_PERMITELANC  VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CCT_STATUS       VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CCT_CODREDUZI    VARCHAR2(25) not null,"
	cSQL += Chr(10) + "  CCT_DATAGRAVA    DATE not null,"
	cSQL += Chr(10) + "  CCT_HORAGRAVA    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  CCT_STATUSIMPORT VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CCT_OBSIMPORT    VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  CCT_ID           NUMBER not null,"
	cSQL += Chr(10) + "  CCT_ROTIMPORT    VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  CCT_ROTGRAVA     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  CCT_PROCIMPORT   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CCT_USUGRAVA     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_CCUSTOLOG PRIMARY key (CCT_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_CCUSTOLOG",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_CCUSTOLOG */
	cSQL := "create sequence INT_CCUSTOLOG_seq"
	ClsSqlApply("INT_CCUSTOLOG_seq",cSql,SEQ)
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_CCUSTOLOG')
	cSQL := "CREATE OR REPLACE TRIGGER INT_CCUSTOLOG"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "	INSERT"
	cSQL += Chr(10) + "	ON INT_CCUSTOLOG"
	cSQL += Chr(10) + "	REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "	FOR EACH ROW "
	cSQL += Chr(10) + "	begin"
    If lOra11g
		cSQL += Chr(10) + "	   :new.CCT_ID:=INT_CCUSTOLOG_seq.nextval;"
	Else
		cSQL += Chr(10) + "	select INT_CCUSTOLOG_seq.nextval"
		cSQL += Chr(10) + "	into :new.CCT_ID from dual;"
    EndIf
	cSQL += Chr(10) + "	END;"
	ClsSqlApply("INT_CCUSTOLOG",cSql,SEQ)	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_MOEDALOG         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_MOEDALOG")
	cSQL := "create table INT_MOEDALOG"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  MOE_COLIGADA     NUMBER not null,"
	cSQL += Chr(10) + "  MOE_FILIAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  MOE_MOEDA        VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  MOE_SIMBOLO      VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  MOE_DESCRICAO    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  MOE_DECIMAL      NUMBER(1) not null,"
	cSQL += Chr(10) + "  MOE_TIPO         VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  MOE_DATAGRAVA    DATE not null,"
	cSQL += Chr(10) + "  MOE_HORAGRAVA    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  MOE_STATUSIMPORT VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  MOE_OBSIMPORT    VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  MOE_USUGRAVA     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  MOE_ROTIMPORT    VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  MOE_ROTGRAVA     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  MOE_PROCIMPORT   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  MOE_ID           NUMBER not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_MOEDALOG PRIMARY key (MOE_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_MOEDALOG",cSql,TABLE)

	/* Criando coluna AutoNumber para a tabela INT_MOEDALOG */
	cSQL := "create sequence INT_MOEDALOG_seq"
	ClsSqlApply("INT_MOEDALOG_seq",cSql,SEQ)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_MOEDALOG')
	cSQL := "CREATE OR REPLACE TRIGGER INT_MOEDALOG"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_MOEDALOG"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    If lOra11g
		cSQL += Chr(10) + " 	:new.MOE_ID:=INT_MOEDALOG_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_MOEDALOG_seq.nextval"
		cSQL += Chr(10) + "into :new.MOE_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_MOEDALOG",cSql,SEQ)
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CLIENTE          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CLIENTE")
	cSQL := "create table INT_CLIENTE"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  CLI_COLIGADA      NUMBER not null,"
	cSQL += Chr(10) + "  CLI_FILIAL        VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  CLI_CODIGO        VARCHAR2("+ ClsTamX3("A1_COD") +") not null,"
	cSQL += Chr(10) + "  CLI_NOME          VARCHAR2(40) not null,"
	cSQL += Chr(10) + "  CLI_PESSOA        VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CLI_NOMEFANTASIA  VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  CLI_ENDERECO      VARCHAR2(140) not null,"
	cSQL += Chr(10) + "  CLI_BAIRRO        VARCHAR2(30) not null,"
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + "  CLI_ESTADO        VARCHAR2(5) not null,"
		cSQL += Chr(10) + "  CLI_ESTCOB        VARCHAR2(5) not null,"
		cSQL += Chr(10) + "  CLI_ESTENTR       VARCHAR2(5) not null,"
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + "  CLI_ESTADO        VARCHAR2(2) not null,"
		cSQL += Chr(10) + "  CLI_ESTCOB        VARCHAR2(2) not null,"
		cSQL += Chr(10) + "  CLI_ESTENTR       VARCHAR2(2) not null,"
	EndIf
	cSQL += Chr(10) + "  CLI_CIDADE        VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_IDPAIS        VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  CLI_DESCPAIS      VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  CLI_CEP           VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  CLI_TEL           VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_TELEX         VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_FAX           VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_RG            VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_DTNASC        DATE not null,"
	cSQL += Chr(10) + "  CLI_CGC           VARCHAR2(14) not null,"
	cSQL += Chr(10) + "  CLI_INSCESTADUAL  VARCHAR2(18) not null,"
	cSQL += Chr(10) + "  CLI_INSCMUNICIPAL VARCHAR2(18) not null,"
	cSQL += Chr(10) + "  CLI_EMAIL         VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  CLI_ENDCOB        VARCHAR2(140) not null,"
	cSQL += Chr(10) + "  CLI_BAIRROCOB     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  CLI_CEPCOB        VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  CLI_CIDADECOB     VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_ENDENTREGA    VARCHAR2(140) not null,"
	cSQL += Chr(10) + "  CLI_BAIRROENTR    VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  CLI_CEPENTR       VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  CLI_CIDADEENTR    VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_CONTATO       VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  CLI_ATIVO         VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CLI_DATAGRAVA     DATE not null,"
	cSQL += Chr(10) + "  CLI_HORAGRAVA     VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  CLI_USUGRAVA      VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  CLI_OBSIMPORT     VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  CLI_ID            NUMBER not null,"
	cSQL += Chr(10) + "  CLI_STATUSIMPORT  VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  CLI_ROTIMPORT     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  CLI_ROTGRAVA      VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  CLI_PROCIMPORT    VARCHAR2(1) not null,"
	If ClsVersion("CLI_CODMUN")
		cSQL += Chr(10) + "  CLI_CODMUN    VARCHAR2(5) not null,"	
	EndIf
	cSQL += Chr(10) + "  CLI_GRUPO      VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  CLI_PRFILIAL   VARCHAR2(12) not null,"	
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_CLIENTE PRIMARY key (CLI_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_CLIENTE",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_CLIENTE */
	cSQL := "create sequence INT_CLIENTE_seq"
	ClsSqlApply("INT_CLIENTE_seq",cSql,SEQ)	
endif
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_CLIENTE')
	cSQL := "CREATE OR REPLACE TRIGGER INT_CLIENTE"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_CLIENTE"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    If lOra11g
		cSQL += Chr(10) + "	:new.CLI_ID:=INT_CLIENTE_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_CLIENTE_seq.nextval"
		cSQL += Chr(10) + "into :new.CLI_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_CLIENTE",cSql,SEQ)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_FUNC             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_FUNC")
	cSQL := "create table INT_FUNC"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  FUN_COLIGADA      NUMBER not null,"
	cSQL += Chr(10) + "  FUN_FILIAL        VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  FUN_MAT           VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  FUN_CODPESSOA     NUMBER(8) not null,"
	cSQL += Chr(10) + "  FUN_NOME 			VARCHAR2("+AllTrim(Str(TamSx3('RA_NOME')[1]))+") not null, "
	cSQL += Chr(10) + "  FUN_APELIDO       VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  FUN_DTNASCIMENTO  DATE not null,"
	cSQL += Chr(10) + "  FUN_ESTADOCIVIL   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_SEXO          VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_NACIONAL      VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  FUN_ENDERECO      VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  FUN_COMPLEMENTO   VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  FUN_CEP           VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  FUN_BAIRRO        VARCHAR2(30) not null,"
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + "  FUN_ESTADO        VARCHAR2(5) not null,"
		cSQL += Chr(10) + "  FUN_ESTADONATAL   VARCHAR2(5) not null,"
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + "  FUN_ESTADO        VARCHAR2(2) not null,"
		cSQL += Chr(10) + "  FUN_ESTADONATAL   VARCHAR2(2) not null,"
	EndIf
	cSQL += Chr(10) + "  FUN_CIDADE        VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  FUN_REGISTROPROF  VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  FUN_CPF           VARCHAR2(11) not null,"
	cSQL += Chr(10) + "  FUN_TELEFONE      VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  FUN_RG            VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  FUN_RGORG         VARCHAR2(3) not null,"
	cSQL += Chr(10) + "  FUN_DTEMISSAORG   DATE not null,"
	cSQL += Chr(10) + "  FUN_TITULOELEITOR VARCHAR2(12) not null,"
	cSQL += Chr(10) + "  FUN_ZONASECAO     VARCHAR2(8) not null,"
	cSQL += Chr(10) + "  FUN_CARTEIRATRAB  VARCHAR2(7) not null,"
	cSQL += Chr(10) + "  FUN_SERIECARTTRAB VARCHAR2(5) not null,"
	cSQL += Chr(10) + "  FUN_UFCARTTRAB    VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  FUN_HABILIT       VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  FUN_RESERVISTA    VARCHAR2(12) not null,"
	cSQL += Chr(10) + "  FUN_NATURAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  FUN_EMAIL         VARCHAR2(50) not null,"
	cSQL += Chr(10) + "  FUN_RACACOR       VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_DEFISICA      VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_CARGO         VARCHAR2(5) not null,"
	cSQL += Chr(10) + "  FUN_PROFISSAO     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  FUN_ADMISSAO      DATE not null,"
	cSQL += Chr(10) + "  FUN_CODTITULACAO  VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  FUN_CODSITUACAO   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_FUNCAO        VARCHAR2(5) not null,"
	If ClsVersion("FUN_GRAUINSTRUCAO")
		cSQL += Chr(10) + " 	FUN_GRAUINSTRUCAO VARCHAR2(3) not null,"
	EndIf
	cSQL += Chr(10) + "  FUN_DATAGRAVA     DATE not null,"
	cSQL += Chr(10) + "  FUN_HORAGRAVA     VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  FUN_STATUSIMPORT  VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_OBSIMPORT     VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  FUN_USUGRAVA      VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  FUN_ROTIMPORT     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  FUN_ROTGRAVA      VARCHAR2(7) not null,"
	cSQL += Chr(10) + "  FUN_PROCIMPORT    VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  FUN_ID            NUMBER not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_FUNC PRIMARY key (FUN_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_FUNC",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_FUNC */
	cSQL := "create sequence INT_FUNC_seq"
	ClsSqlApply("INT_FUNC_seq",cSql,SEQ)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_FUNC')
	cSQL := "CREATE OR REPLACE TRIGGER INT_FUNC"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_FUNC"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
	If lOra11g
		cSQL += Chr(10) + " 	:new.FUN_ID:=INT_FUNC_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_FUNC_seq.nextval"
		cSQL += Chr(10) + "into :new.FUN_ID from dual;"
	EndIf	
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_FUNC",cSql,SEQ)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TITULACAOLOG     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TITULACAOLOG")
	cSQL := "create table INT_TITULACAOLOG"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  TTL_COLIGADA     NUMBER not null,"
	cSQL += Chr(10) + "  TTL_FILIAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TTL_CODIGO       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TTL_DESCRICAO    VARCHAR2(15) not null,"
	cSQL += Chr(10) + "  TTL_DATAGRAVA    DATE not null,"
	cSQL += Chr(10) + "  TTL_HORAGRAVA    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TTL_STATUSIMPORT VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TTL_OBSIMPORT    VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  TTL_USUGRAVA     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  TTL_ROTIMPORT    VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TTL_ROTGRAVA     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TTL_PROCIMPORT   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TTL_ID           NUMBER not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_TITULACAOLOG PRIMARY key (TTL_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_TITULACAOLOG",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_TITULACAOLOG */
	cSQL := "create sequence INT_TITULACAOLOG_seq"
	ClsSqlApply("INT_TITULACAOLOG_seq",cSql,SEQ)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_TITULACAOLOG')
	cSQL := "CREATE OR REPLACE TRIGGER INT_TITULACAOLOG"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_TITULACAOLOG"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    If lOra11g	
		cSQL += Chr(10) + " 	:new.TTL_ID:=INT_TITULACAOLOG_seq.nextval;"
	Else	
		cSQL += Chr(10) + "select INT_TITULACAOLOG_seq.nextval"
		cSQL += Chr(10) + "into :new.TTL_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_TITULACAOLOG",cSql,SEQ)
EndIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_SR5INCOSNSIS     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_SR5INCOSNSIS")
    cSQL := "CREATE TABLE INT_SR5INCOSNSIS("
    cSQL += Chr(10) + " R5I_ID INT NOT NULL,"
    cSQL += Chr(10) + " R5I_OBSITEM VARCHAR2(3826),"
    cSQL += Chr(10) + " R5I_DATA VARCHAR2(8) NULL,"
    cSQL += Chr(10) + " R5I_HORA VARCHAR2(8) NULL,"
    cSQL += Chr(10) + " CONSTRAINT PK_INT_SR5INCOSNSIS PRIMARY KEY (R5I_ID)"
    cSQL += Chr(10) + ")"
    ClsSqlApply("INT_SR5INCOSNSIS",cSql,TABLE)

    /* Criando coluna AutoNumber para a tabela INT_SR5INCOSNSIS */
    cSQL := "CREATE SEQUENCE INT_SR5INCOSNSIS_SEQ"
    ClsSqlApply("INT_SR5INCOSNSIS_SEQ",cSql,SEQ)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_SR5INCOSNSIS')
    cSQL := "CREATE OR REPLACE TRIGGER INT_SR5INCOSNSIS"
    cSQL += Chr(10) + "BEFORE"
    cSQL += Chr(10) + "INSERT"
    cSQL += Chr(10) + "ON INT_SR5INCOSNSIS"
    cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
    cSQL += Chr(10) + "FOR EACH ROW"
    cSQL += Chr(10) + "BEGIN"
    If lOra11g  
        cSQL += Chr(10) + " :NEW.R5I_ID := INT_SR5INCOSNSIS_SEQ.NEXTVAL;"
    Else    
        cSQL += Chr(10) + " SELECT INT_SR5INCOSNSIS_SEQ.NEXTVAL"
        CSQL += CHR(10) + " INTO :NEW.R5I_ID FROM DUAL;"
    ENDIF
    cSQL += Chr(10) + "END;"
    ClsSqlApply("INT_SR5INCOSNSIS",cSql,SEQ)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_TAREFA           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_TAREFA")
	cSQL := "create table INT_TAREFA"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  TAR_ID           NUMBER not null,"
	cSQL += Chr(10) + "  TAR_COLIGADA     NUMBER not null,"
	cSQL += Chr(10) + "  TAR_FILIAL       VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TAR_CODSIMULAC   VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  TAR_CODPROF      VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TAR_TITULACAO    VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  TAR_CCUSTO       VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  TAR_DATAINI      DATE not null,"
	cSQL += Chr(10) + "  TAR_DATAFIM      DATE not null,"
	cSQL += Chr(10) + "  TAR_AULASEMANA   NUMBER not null,"
	cSQL += Chr(10) + "  TAR_QTDNOT       NUMBER not null,"
	cSQL += Chr(10) + "  TAR_VALORFIXO    NUMBER not null,"
	cSQL += Chr(10) + "  TAR_VALORHORA    NUMBER not null,"
	cSQL += Chr(10) + "  TAR_QTDHORA      NUMBER not null,"
	cSQL += Chr(10) + "  TAR_CODGRUPOATIV VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TAR_IDATIVIDADE  NUMBER not null,"
	cSQL += Chr(10) + "  TAR_TIPOFALTA    VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TAR_QTDFALTA     NUMBER not null,"
	cSQL += Chr(10) + "  TAR_TIPOTAREFA   VARCHAR2(1) not null,"
//	cSQL += Chr(10) + "  TAR_DESCONSPONTO VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TAR_DATAGRAVA    DATE not null,"
	cSQL += Chr(10) + "  TAR_HORAGRAVA    VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  TAR_USUGRAVA     VARCHAR2(30) not null,"
	cSQL += Chr(10) + "  TAR_STATUSIMPORT VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TAR_ROTIMPORT    VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TAR_ROTGRAVA     VARCHAR2(6) not null,"
	cSQL += Chr(10) + "  TAR_OBSIMPORT    VARCHAR2(250) not null,"
	cSQL += Chr(10) + "  TAR_PROCIMPORT   VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  TAR_ITEMCONTABIL VARCHAR2(9),"
	cSQL += Chr(10) + "	 TAR_CLASSEVALOR  VARCHAR2(9),"
	cSQL += Chr(10) + "	 TAR_CONTEXTO 	  INT DEFAULT 0 not null,"
	cSQL += Chr(10) + "  TAR_TIPOATV      VARCHAR2(1) default ' ' not null,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_TAREFA PRIMARY key (TAR_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_TAREFA",cSql,TABLE)
	
	/* Criando coluna AutoNumber para a tabela INT_TAREFA */
	cSQL := "create sequence INT_TAREFA_seq"
	ClsSqlApply("INT_TAREFA_seq",cSql,SEQ)
	
	/* Criando indice na tabela INT_TAREFA */
	cSQL := "create index INT_TAREFA01 on INT_TAREFA "
	cSQL += Chr(10) + " (TAR_ID,TAR_COLIGADA,TAR_FILIAL,TAR_CODPROF,TAR_TITULACAO,TAR_CCUSTO,TAR_DATAINI,TAR_DATAFIM)"
	ClsSqlApply("INT_TAREFA01",cSql,IDX)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_TAREFA')
	cSQL := "CREATE OR REPLACE TRIGGER INT_TAREFA"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_TAREFA"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    If lOra11g
		cSQL += Chr(10) + " :new.TAR_ID:=INT_TAREFA_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_TAREFA_seq.nextval"
		cSQL += Chr(10) + "into :new.TAR_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_TAREFA",cSql,SEQ)
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_ATIVIDADE        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_ATIVIDADE")
	cSQL := "create table INT_ATIVIDADE"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  ATI_ID          	NUMBER not null,"
	cSQL += Chr(10) + "  ATI_COLIGADA    	FLOAT not null,"
	cSQL += Chr(10) + "  ATI_TIPOATV     	VARCHAR2(1) not null,"
	cSQL += Chr(10) + "  ATI_IDATIVIDADE 	INT not null,"	
	cSQL += Chr(10) + "  ATI_FILIAL      	VARCHAR2(2) not null,"
	cSQL += Chr(10) + "  ATI_DESCRICAO   	VARCHAR2(30) not null,"
	cSQL += Chr(10) + "	ATI_DATAGRAVA   	DATE NULL,"
	cSQL += Chr(10) + "	ATI_HORAGRAVA   	VARCHAR2(8) NULL,"
	cSQL += Chr(10) + "	ATI_USUGRAVA 		VARCHAR2(30) NULL,"
	cSQL += Chr(10) + "	ATI_STATUSIMPORT 	VARCHAR2(1) NULL,"
	cSQL += Chr(10) + "	ATI_ROTIMPORT  	VARCHAR2(6) NULL,"
	cSQL += Chr(10) + "	ATI_ROTGRAVA  		VARCHAR2(6) NULL,"
	cSQL += Chr(10) + "	ATI_OBSIMPORT  	VARCHAR2(250) NULL,"
	cSQL += Chr(10) + "	ATI_PROCIMPORT  	VARCHAR2(1) NULL,"
	cSQL += Chr(10) + "  CONSTRAINT PK_INT_ATIVIDADE PRIMARY key (ATI_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("INT_ATIVIDADE",cSql,TABLE)
	
	//Verifica se o SEQUENCE da tabela INT_ATIVIDADE ja existe
	cSQL := "select count(*) QTD from user_sequences where UPPER(SEQUENCE_NAME) = 'INT_ATIVIDADE_SEQ'"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "QRYSEQ", .F., .F.)
	if QRYSEQ->QTD > 0
		/* Dropa o SEQUENCE da tabela INT_ATIVIDADE para que seja recriado novamente */
		cSQL := "drop sequence INT_ATIVIDADE_seq"
		ClsSqlApply("INT_ATIVIDADE_seq",cSql,SEQ)
	endif
	QRYSEQ->(dbCloseArea())
		
	/* Criando coluna AutoNumber para a tabela INT_ATIVIDADE */
	cSQL := "create sequence INT_ATIVIDADE_seq"
	ClsSqlApply("INT_ATIVIDADE_seq",cSql,SEQ)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_ATIVIDADE')
	cSQL := "CREATE OR REPLACE TRIGGER INT_ATIVIDADE"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_ATIVIDADE"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    If lOra11g
		cSQL += Chr(10) + "	:new.ATI_ID:=INT_ATIVIDADE_seq.nextval;"
	Else
		cSQL += Chr(10) + "select INT_ATIVIDADE_seq.nextval"
		cSQL += Chr(10) + "into :new.ATI_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_ATIVIDADE",cSql,SEQ)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela LOG_TRANSACTION      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("LOG_TRANSACTION")
	cSQL := "create table LOG_TRANSACTION"
	cSQL += Chr(10) + "("
	cSQL += Chr(10) + "  COL_ID        NUMBER not null,"
	cSQL += Chr(10) + "  COL_USER      VARCHAR2(50) not null,"
	cSQL += Chr(10) + "  COL_DATA      VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  COL_HORA      VARCHAR2(10) not null,"
	cSQL += Chr(10) + "  COL_PROCESS   VARCHAR2(800) not null,"
	cSQL += Chr(10) + "  COL_ROTINA    VARCHAR2(20) not null,"
	cSQL += Chr(10) + "  COL_PRODUTO   VARCHAR2(60) not null,"
	cSQL += Chr(10) + "  COL_HOSTNAME  VARCHAR2(60) not null,"
	cSQL += Chr(10) + "  COL_RAISERROR NUMBER not null,"
	cSQL += Chr(10) + "  COL_MSGERROR  VARCHAR2(1000),"
	cSQL += Chr(10) + "  COL_TYPEOPER  VARCHAR2(1),"
	cSQL += Chr(10) + "  COL_IDROTINAP NVARCHAR2(30),"
	cSQL += Chr(10) + "  COL_COMANDSQL VARCHAR2(4000),"
	cSQL += Chr(10) + "  CONSTRAINT PK_LOG_TRANSACTION PRIMARY key (COL_ID)"
	cSQL += Chr(10) + ")"
	ClsSqlApply("LOG_TRANSACTION",cSql,TABLE)

	//Verifica se o SEQUENCE da tabela LOG_TRANSACTION ja existe
	cSQL := "select count(*) QTD from user_sequences where UPPER(SEQUENCE_NAME) = 'LOG_TRANSACTION_SEQ'"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "QRYSEQ", .F., .F.)
	If QRYSEQ->QTD > 0
		/* Dropa o SEQUENCE da tabela LOG_TRANSACTION para que seja recriado novamente */
		cSQL := "drop sequence LOG_TRANSACTION_seq"
		ClsSqlApply("LOG_TRANSACTION",cSql,SEQ)
	Endif
	QRYSEQ->( dbCloseArea() )
	
	/* Criando coluna AutoNumber para a tabela LOG_TRANSACTION */
	cSQL := "create sequence LOG_TRANSACTION_seq"
	ClsSqlApply("LOG_TRANSACTION_seq",cSql,SEQ)
Endif
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('LOG_TRANSACTION')
	cSQL := "CREATE OR REPLACE TRIGGER LOG_TRANSACTION"
	cSQL += Chr(10) + "BEFORE "
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON LOG_TRANSACTION"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW "
	cSQL += Chr(10) + "begin"
    if lOra11g
		cSQL += Chr(10) + "  :new.COL_ID:=LOG_TRANSACTION_seq.nextval;"
    else
		cSQL += Chr(10) + "select LOG_TRANSACTION_seq.nextval"
		cSQL += Chr(10) + "into :new.COL_ID from dual;"
	EndIf
	cSQL += Chr(10) + "END;"
	ClsSqlApply("LOG_TRANSACTION",cSql,SEQ)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_CONTACXALOG      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_CONTACXALOG")
	cSQL := " CREATE TABLE INT_CONTACXALOG( " 
	cSQL += Chr(10) + " 	CXA_ID NUMBER not null, "
	cSQL += Chr(10) + " 	CXA_COLIGADA float NOT NULL, "
	cSQL += Chr(10) + " 	CXA_FILIAL varchar(2) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_CODCXA varchar(10) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_DESCRICAO varchar(40) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_BANCO varchar(3) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_AGENCIA varchar(6) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_NOMEAGE varchar(20) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_CONTA varchar(15) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_DIGCONTA varchar(2) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_CEDENTE varchar(50) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_CODCEDENTE varchar(20) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_CARTEIRA  varchar(3) NOT NULL,  "
	cSQL += Chr(10) + " 	CXA_TIPOCARTEIRA float NOT NULL,    "
	cSQL += Chr(10) + " 	CXA_NREDUZ varchar(20) NOT NULL,    "
	cSQL += Chr(10) + " 	CXA_SALATU  float NOT NULL, "
	cSQL += Chr(10) + " 	CXA_ATIVA float NOT NULL, "
	cSQL += Chr(10) + " 	CXA_BAIRRO varchar(30) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_END varchar(40) NOT NULL, "
	If cPaisLoc == "MEX"
		cSQL += Chr(10) + " 	CXA_EST varchar(5) NOT NULL, "
	Else // "BRA", "PTG", "COL"
		cSQL += Chr(10) + " 	CXA_EST varchar(2) NOT NULL, "
	EndIf
	cSQL += Chr(10) + " 	CXA_MUN varchar(32) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_CEP varchar(9) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_PAIS varchar(20) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_TEL varchar(15) NOT NULL, "	        
	cSQL += Chr(10) + " 	CXA_DATAGRAVA date NOT NULL, "
	cSQL += Chr(10) + " 	CXA_HORAGRAVA varchar(8) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_USUGRAVA varchar(8) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_STATUSIMPORT varchar(1) NOT NULL," 
	cSQL += Chr(10) + " 	CXA_ROTIMPORT varchar(6) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_ROTGRAVA varchar(6) NOT NULL, "
	cSQL += Chr(10) + " 	CXA_OBSIMPORT varchar(250), "
	cSQL += Chr(10) + " 	CXA_PROCIMPORT varchar(1) NOT NULL, "
	cSQL += Chr(10) + " 	CONSTRAINT PK_INT_CONTACXALOG PRIMARY key (CXA_ID) "
	cSQL += Chr(10) + " 	 ) "
	ClsSqlApply("INT_CONTACXALOG",cSql,TABLE)
	
	//Verifica se o SEQUENCE da tabela INT_CONTACXALOG ja existe
	cSQL := "select count(*) QTD from user_sequences where UPPER(SEQUENCE_NAME) = 'INT_CONTACXALOG_SEQ'"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "QRYSEQ", .F., .F.)
	If QRYSEQ->QTD > 0
		/* Dropa o SEQUENCE da tabela INT_CONTACXALOG para que seja recriado novamente */
		cSQL := "drop sequence INT_CONTACXALOG_SEQ"
		ClsSqlApply("INT_CONTACXALOG_SEQ",cSql,SEQ)
	Endif
	QRYSEQ->( dbCloseArea() )
	
	/* Criando coluna AutoNumber para a tabela INT_CONTACXALOG */
	cSQL := "create sequence INT_CONTACXALOG_SEQ"
	ClsSqlApply("INT_CONTACXALOG_SEQ",cSql,SEQ)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_CONTACXALOG')
	cSQL := "CREATE OR REPLACE TRIGGER INT_CONTACXALOG"
	cSQL += Chr(10) + "BEFORE"
	cSQL += Chr(10) + "INSERT"
	cSQL += Chr(10) + "ON INT_CONTACXALOG"
	cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
	cSQL += Chr(10) + "FOR EACH ROW"
	cSQL += Chr(10) + "begin"
    if lOra11g
		cSQL += Chr(10) + " 	:new.CXA_ID:=INT_CONTACXALOG_SEQ.nextval;"
    Else
		cSQL += Chr(10) + "select INT_CONTACXALOG_SEQ.nextval"
		cSQL += Chr(10) + "into :new.cxa_id from dual;"
    Endif
	cSQL += Chr(10) + "END;"
	ClsSqlApply("INT_CONTACXALOG",cSql,SEQ)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela INT_ALUNO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TcCanOpen("INT_ALUNO")
	cSQL := "create table INT_ALUNO"
	cSQL += Chr(10) + "(" 
	cSQL += Chr(10) + " ALU_COLIGADA     NUMBER not null, "
	cSQL += Chr(10) + " ALU_CODPESSOA    NUMBER not null, "
	cSQL += Chr(10) + " ALU_NUMRA        VARCHAR(20) not null, "
	cSQL += Chr(10) + " ALU_NOME         VARCHAR(45) not null, "
	cSQL += Chr(10) + " ALU_CODCFO       VARCHAR(6) not null, "
	If ClsVersion("ALU_PRIMEIRONOME")
		cSQL +=	Chr(10) + " ALU_PRIMEIRONOME VARCHAR(40) default ' ' not null, "
	Endif
	If ClsVersion("ALU_SOBRENOMEPAI")
		cSQL +=	Chr(10) + " ALU_SOBRENOMEPAI VARCHAR(40) default ' ' not null, "
	EndIf
	If ClsVersion("ALU_SOBRENOMEMAE")
		cSQL +=	Chr(10) + " ALU_SOBRENOMEMAE VARCHAR(40) default ' ' not null, "
	EndIf
 	cSQL += Chr(10) + " CONSTRAINT PK_INT_ALUNO UNIQUE (ALU_COLIGADA, ALU_CODPESSOA, ALU_NUMRA)"
	cSQL += Chr(10) + " )"
	ClsSqlApply("INT_ALUNO",cSql,TABLE)
	
Else //Tabela ja existe
	
	//Altera a Constraint de Chave Unica
	//Dropa a Constraint PK_INT_ALUNO
	cSQL := "select count(*) QTD from user_constraints where CONSTRAINT_NAME = 'PK_INT_ALUNO'"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "QRYSEQ", .F., .F.)
	If QRYSEQ->QTD > 0
		cSQL := "alter table INT_ALUNO DROP constraint PK_INT_ALUNO"
		ClsSqlApply("PK_INT_ALUNO",cSql,IDX)
	Endif
	QRYSEQ->( dbCloseArea() )
	
	//Criando a nova Constraint PK_INT_ALUNO
	cSQL := "ALTER TABLE INT_ALUNO ADD CONSTRAINT PK_INT_ALUNO UNIQUE (ALU_COLIGADA, ALU_CODPESSOA, ALU_NUMRA)"
	ClsSqlApply("INT_ALUNO",cSql,IDX)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela INT_BOLSA (Tabela de Integração: Bolsa de Estudos) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !TcCanOpen("INT_BOLSA")
	cSQL := "create table INT_BOLSA"
	cSQL +=  Chr(10) + "(" 
	cSQL +=	 Chr(10) + " BOL_COLIGADA 	number(2) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_FILIAL 	varchar2(2) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_CODBOLSA 	varchar2(10) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_CODCFO 	varchar2(6) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_NOME 		varchar2(60) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_VALOR 		float NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_IDPARCELA 	float NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_IDLAN 		float NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_FIES 		varchar2(1) NOT NULL, "
	cSQL +=	 Chr(10) + " BOL_NUMRA 		varchar2(20) NOT NULL, "
	cSQL +=	 Chr(10) + " CONSTRAINT PK_INT_BOLSA PRIMARY Key (BOL_COLIGADA, BOL_FILIAL, BOL_IDLAN, BOL_CODBOLSA)"
	cSQL +=  Chr(10) + " )"
	ClsSqlApply("INT_BOLSA",cSql,TABLE)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_PARAM      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !TCCanOpen("INT_PARAM")
    cSQL := " CREATE TABLE INT_PARAM( "
    cSQL += Chr(10) + " PAR_ID INT NOT NULL ,"
    cSQL += Chr(10) + " PAR_EMP VARCHAR2(2) NOT NULL,"
    cSQL += Chr(10) + " PAR_NOME VARCHAR2(15) NOT NULL,"
    cSQL += Chr(10) + " PAR_CONTENT VARCHAR2(10) NOT NULL,"
    cSQL += Chr(10) + " PAR_DESCRICAO VARCHAR2(50) NOT NULL,"
    cSQL += Chr(10) + " PAR_TIPO VARCHAR2(15) NOT NULL,"
    cSQL += Chr(10) + " PAR_VALTYPE CHAR(1) NOT NULL,"
    cSQL += Chr(10) + " CONSTRAINT PK_INT_PARAM PRIMARY KEY (PAR_ID)"
    cSQL += Chr(10) + ")"
    ClsSqlApply("INT_PARAM",cSql,TABLE)

    //Verifica se o SEQUENCE da tabela INT_PARAM ja existe
    cSQL := "SELECT COUNT(*) QTD FROM USER_SEQUENCES WHERE UPPER(SEQUENCE_NAME) = 'INT_PARAM_SEQ'"
    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "QRYSEQ", .F., .F.)
    if QRYSEQ->QTD > 0
        // Dropa o SEQUENCE da tabela INT_PARAM para que seja recriado novamente
        cSQL := "DROP SEQUENCE INT_PARAM_SEQ"
        ClsSqlApply("INT_PARAM_SEQ",cSql,SEQ)
    endif
    QRYSEQ->(dbCloseArea())

    // Criando coluna AutoNumber para a tabela INT_PARAM
    cSQL := "CREATE SEQUENCE INT_PARAM_SEQ"
    ClsSqlApply("INT_PARAM_SEQ",cSql,SEQ)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a trigger se auto-incremento (SEQUENCE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen('INT_PARAM')
    cSQL := "CREATE OR REPLACE TRIGGER INT_PARAM"
    cSQL += Chr(10) + "BEFORE"
    cSQL += Chr(10) + "INSERT"
    cSQL += Chr(10) + "ON INT_PARAM"
    cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
    cSQL += Chr(10) + "FOR EACH ROW"
    cSQL += Chr(10) + "BEGIN"
    If lOra11g
        cSQL += Chr(10) + " :NEW.PAR_ID:=INT_PARAM_SEQ.NEXTVAL;"
    Else
        cSQL += Chr(10) + " SELECT INT_PARAM_SEQ.NEXTVAL"
        cSQL += Chr(10) + " INTO :NEW.PAR_ID FROM DUAL;"
    Endif
    cSQL += Chr(10) + "END;"
    ClsSqlApply("INT_PARAM",cSql,SEQ)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela INT_NACIONALIDADE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !TCCanOpen("INT_NACIONALIDADE")
    cSQL := "CREATE TABLE INT_NACIONALIDADE ("
    cSQL +=  Chr(10) + "   NAC_ID        INT NOT NULL,"
    cSQL +=  Chr(10) + "   NAC_COLIGADA  VARCHAR2(2) NOT NULL,"
    cSQL +=  Chr(10) + "   NAC_FILIAL    VARCHAR2(12) NOT NULL,"
    cSQL +=  Chr(10) + "   NAC_COD_PR    VARCHAR2(6) NULL,"
    cSQL +=  Chr(10) + "   NAC_COD_RM    VARCHAR2(3) NULL,"
    cSQL +=  Chr(10) + "   NAC_DESCRICAO VARCHAR2(55) NOT NULL,"
    cSQL +=  Chr(10) + "   PRIMARY KEY (NAC_ID)"
    cSQL +=  Chr(10) + ")"
    ClsSqlApply("INT_NACIONALIDADE", cSql, TABLE)

   cSQL := "CREATE UNIQUE INDEX NAC_UNQ ON INT_NACIONALIDADE(NAC_COLIGADA, NAC_FILIAL, NAC_COD_PR, NAC_COD_RM)"
   ClsSqlApply("NAC_UNQ", cSql, IDX)
EndIf


//Criacao da tabela INT_GRUPOEMPRESA
if !TCCanOpen("INT_GRUPOEMPRESA")
    cSQL := " CREATE TABLE INT_GRUPOEMPRESA( "
    cSQL += Chr(10) + " GRP_COLIGADA Float NOT NULL ,"
    cSQL += Chr(10) + " GRP_RMFILIAL VARCHAR2(2) NOT NULL,"
    cSQL += Chr(10) + " GRP_GRUPO VARCHAR2(15) NOT NULL,"
    cSQL += Chr(10) + " GRP_PRFILIAL VARCHAR2(10) NOT NULL,"

    cSQL += Chr(10) + " CONSTRAINT PK_INT_PARAM PRIMARY KEY (GRP_COLIGADA,GRP_RMFILIAL,GRP_GRUPO,GRP_PRFILIAL)"
    cSQL += Chr(10) + ")"
    ClsSqlApply("INT_GRUPOEMPRESA",cSql,TABLE)
Endif

Return 
//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCGetNewF
Retorna um array com todos os campos NOVOS, ALTERADOS e EXCLUIDOS da integracao
  
@author  Cesar A. Bianchi
@version P10
@since 	 17/02/11
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function PxCGetNewF()
Local aFields := {}

	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³          PARA CRIAR/ALTERAR/EXCLUIR CAMPOS, BASTA APENAS ADICIONA-LOS NESTE ARRAY        	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	//aFields[nX,1]	  - Opcao (Exemplo: 'I' = Inclusao de campo, 'A' - Alteracao de campo, 'D' - Delecao de campo
	//aFields[nX,2]	  - Nome do Campo 
	//aFields[nX,3]	  - Tabela do Campo
	//aFields[nX,4]   - Tamanho do Campo
	//aFields[nX,5]   - Decimal do Campo
	//aFields[nX,6,1] - Tipo do campo em MsSql (Exemplo: VarChar, Int, BigInt, etc) 
	//aFields[nX,6,2] - Tipo do campo em Oracle (Exemplo: VarChar, VarChar2, Number, etc)
	//aFields[nX,7]   - Owner da tabela (Exemplo: PR = Protheus, RM = CorporeRM)
	//aFields[nX,8]   - Nullable ? (Exemplo: Not Null ou Null)
	//aFields[nX,9]   - Valor Default do campo (Exemplo: ' ', 0)
	//aFields[nX,10]  - Pais ('ALL' para todos, cPaisLoc para unico pais)'
	//aFields[nX,11]  - Versao Minima do RM exigida para criacao/uso/referencia ao campo
	
	//Campos a incluir
	aAdd(aFields,{"I","TIT_BANCO"			,"INT_TITULO"		,"3"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_AGENCIA"			,"INT_TITULO"		,"5"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_CONTABCO"		,"INT_TITULO"		,"10"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_NOSSONUMERO"		,"INT_TITULO"		,"20"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_SERVICO"			,"INT_TITULO"		,"10"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_IDBOLETO"		,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_NUMEROINSC"		,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_PROCEL"			,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TIT_VALORBOLSAPONT"	,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","MOE_SIMBOLOANTERIOR"	,"INT_MOEDALOG"		,"10"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"I","TAR_CONTEXTO"		,"INT_TAREFA"		,""		,""		,{"int"		,"int"		}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.60"	})
	aAdd(aFields,{"I","TAR_TIPOATV"			,"INT_TAREFA"		,"1"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.60"	})
	aAdd(aFields,{"I","TIT_VALORFIES"		,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.60"	})
	aAdd(aFields,{"I","TIT_TURMA"			,"INT_TITULO"		,"20"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.80"	})
	aAdd(aFields,{"I","TIT_PRODUTO"			,"INT_TITULO"		,"15"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.60"	})
	aAdd(aFields,{"I","TIT_NENSINO"			,"INT_TITULO"		,""		,""		,{"float"	,"Number"	}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"11.00"	})
	aAdd(aFields,{"I","TIT_PLNPAG"			,"INT_TITULO"		,"10"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"11.00"	})
	aAdd(aFields,{"I","TIT_IDPARCELA"		,"INT_TITULO"		,""		,""		,{"int"		,"int"		}	,"PR"	,"NOT NULL"		,"0"	,"ALL"	,"10.80"	})
	aAdd(aFields,{"I","ALU_PRIMEIRONOME"	,"INT_ALUNO"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"11.00"	})
	aAdd(aFields,{"I","ALU_SOBRENOMEPAI"	,"INT_ALUNO"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"11.00"	})
	aAdd(aFields,{"I","ALU_SOBRENOMEMAE"	,"INT_ALUNO"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"11.00"	})
	aAdd(aFields,{"I","CLI_PRIMEIRONOME"	,"INT_CLIENTE"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","CLI_SOBRENOMEPAI"	,"INT_CLIENTE"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","CLI_SOBRENOMEMAE"	,"INT_CLIENTE"		,"40"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","CLI_CURP"			,"INT_CLIENTE"		,"18"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","CLI_NROINT"			,"INT_CLIENTE"		,"15"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","FUN_NROINT"			,"INT_FUNC"			,"15"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})
	aAdd(aFields,{"I","FUN_CURP"			,"INT_FUNC"			,"18"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"MEX"	,"11.00"	})	
	aAdd(aFields,{"I","CLI_CODMUN"			,"INT_CLIENTE"		,"5"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.80"	})
	aAdd(aFields,{"I","FUN_GRAUINSTRUCAO"	,"INT_FUNC"			,"3"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"11.50"	})
	//Campos a alterar
	aAdd(aFields,{"A","TIT_NOSSONUMERO"		,"INT_TITULO"		,"20"	,""		,{"varchar"	,"VarChar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","TIT_IDLAN"			,"INT_TITULO"		,"9"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CLI_ENDERECO"		,"INT_CLIENTE"		,"140"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CLI_ENDCOB"			,"INT_CLIENTE"		,"140"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CLI_ENDENTREGA"		,"INT_CLIENTE"		,"140"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CXA_HORAGRAVA"		,"INT_CONTACXALOG"	,"8"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CLI_BAIRROENTR"		,"INT_CLIENTE"		,"30"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","FUN_BAIRRO"			,"INT_FUNC"			,"30"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","CXA_BAIRRO"			,"INT_CONTACXALOG"	,"30"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})                                                                                                                                      
	aAdd(aFields,{"A","CLI_IDPAIS"			,"INT_CLIENTE"		,"3"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","FUN_ROTGRAVA"		,"INT_FUNC"			,"7"	,""		,{"varchar"	,"varchar2"	}	,"PR"	,"NOT NULL"		,"' '"	,"ALL"	,"10.40"	})
	aAdd(aFields,{"A","TIT_CENTROCUSTO"  ,"INT_TITULO"      ,"20"    ,""     ,{"varchar" ,"varchar2" }   ,"PR"   ,"NOT NULL"     ,"' '"  ,"ALL"  ,"10.40"    })
   aAdd(aFields,{"A","CCT_CODCUSTO"     ,"INT_CCUSTOLOG"   ,"20"    ,""     ,{"varchar" ,"varchar2" }   ,"PR"   ,"NOT NULL"     ,"' '"  ,"ALL"  ,"10.40"    })
   aAdd(aFields,{"A","TAR_CCUSTO"       ,"INT_TAREFA"      ,"20"    ,""     ,{"varchar" ,"varchar2" }   ,"PR"   ,"NOT NULL"     ,"' '"  ,"ALL"  ,"10.40"    })
	//Campos a excluir
	aAdd(aFields,{"D","ALU_CODTIPOCUR"		,"INT_ALUNO"		,""		,""		,{""		,""			}	,"PR"	,""				,""		,"ALL"	,"10.40"	})
	aAdd(aFields,{"D","R5I_TITULACAO"   	,"INT_SR5INCOSNSIS"	,""		,""		,{""		,""			}	,"PR"	,""				,""		,"ALL"	,"10.40"	})
	aAdd(aFields,{"D","R5I_USER"			,"INT_SR5INCOSNSIS"	,""		,""		,{""		,""			}	,"PR"	,""				,""		,"ALL"	,"10.40"	})
	aAdd(aFields,{"D","R5I_PROCEDU"			,"INT_SR5INCOSNSIS"	,""		,""		,{""		,""			}	,"PR"	,""				,""		,"ALL"	,"10.40"	})
	
	
Return aFields

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UpLoadVers
Realiza a carga inicial da tabela INT_VERSION. Caso o registro ja exista, entao 
faz o update do mesmo, caso a versao tenha sido modificada posteriormente.
  
@author  Cesar A. Bianchi
@version P10
@since 	 24/01/11
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function UpLoadVers()
Local cQuery 		:= ""
Local aNewFields	:= {}
Local nI			:= ""
Local aDados		:= ""

If TcCanOpen('INT_VERSION')
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem os novos campos / versao minina do RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	aListCmp := PxCGetNewF() 
	For nI := 1 to len(aListCmp)
		If aListCmp[nI,1] == "I"
		    //aNewFields,{'NOME_CAMPO','VERSAO_MININA','OWNER_CAMPO','PAIS (ALL PARA TODOS)'})
			aAdd(aNewFields,{aListCmp[nI,2],aListCmp[nI,11],aListCmp[nI,7],aListCmp[nI,10]})
		EndIf
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a INT_VERSION com os novos campos adicionados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	For nI := 1 to len(aNewFields)
		//Verifica se o item do array ja existe na INT_VERSION
		cQuery := " SELECT COUNT(*) TOTAL FROM INT_VERSION WHERE VER_FIELDNAME = '" + alltrim(aNewFields[nI,1]) + "'"
		iif(Select('VER')>0,VER->(dbCloseArea()),Nil)
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"VER",.F.,.T.)
		If VER->TOTAL > 0
			//Campo ja existe. Forca a atualizacao do registro com os itens do array (Owner, Versao Minima, etc)
			cQuery := " UPDATE INT_VERSION SET  "
			cQuery += " VER_MINIMA = '" + alltrim(aNewFields[nI,2]) + "',"
			cQuery += " VER_OWNER = '" + alltrim(aNewFields[nI,3]) + "', "
			cQuery += " VER_PAIS = '" + alltrim(aNewFields[nI,4]) + "' "
			cQuery += " WHERE VER_FIELDNAME = '" + alltrim(aNewFields[nI,1]) + "'"
			ClsSqlApply("INT_VERSION",cQuery,UPDTABLE,,STR0138 + alltrim(aNewFields[nI,1]))
		Else
			//Se o registro do campo nao existe entao insere um novo registro na INT_VERSION
			aDados := {}
			aAdd(aDados,{"VER_FIELDNAME",	"'" + aNewFields[nI,1] + "'" 	})
			aAdd(aDados,{"VER_MINIMA",		"'" + aNewFields[nI,2] + "'"	})
			aAdd(aDados,{"VER_OWNER",		"'" + aNewFields[nI,3] + "'"	})
			aAdd(aDados,{"VER_PAIS",		"'" + aNewFields[nI,4] + "'"	})
			cQuery := ClsQryIns(aDados,"INT_VERSION")
			ClsSqlApply("INT_VERSION",cQuery,INSTABLE,STR0140 + alltrim(aNewFields[nI,1]),STR0139 + alltrim(aNewFields[nI,1]))
		Endif
	Next nI
EndIf

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCNewCmp
Funcao generica semelhante ao AjustaSX, desenvolvida para permitir a alteracao de tabelas 
que ja estejam adicionadas no banco de dados. (Cria, Altera e Exclui campos de tabelas INT_

@author  Cesar A. Bianchi
@version P10
@since 	 19/11/08
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function PxCNewCmp()
Local cQuery	 	:= ""
Local aFields	 	:= {}
Local nAmbTOP	 	:= 0
Local nAmbCLASSIS	:= 0
Local nI 			:= 0
Local lTemCampo		:= .F.
Local cAlias		:= getNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a lista de campos a CRIAR/ALTERAR/EXCLUIR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFields := PxCGetNewF() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a gravacao dos novos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to len(aFields)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se campo pertence a table do database da RM, ³
	//³seta a conexao do Top com o banco da RM      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If "RM" $ alltrim(upper(aFields[nI,7]))
		If !_IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		 	loop			
		Else
		    TcSetConn(nAmbCLASSIS)
		EndIf
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o campo a trabalhar existe na tabela especificada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTemCampo := ClsFieldPos(aFields[nI,3],aFields[nI,2])
	
    Do Case
 		   	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alteracao de Campo - Monta a querie e executa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	Case lTemCampo .and. alltrim(upper(aFields[nI,1])) = "A"
			If lMsSql
				cQuery := "ALTER TABLE dbo." + aFields[nI,3] + " " 																	//Nome da tabela
				cQuery += " ALTER COLUMN " + aFields[nI,2] + " "                                                                       //Nome do campo
				cQuery += aFields[nI,6,1] + iif("CHAR" $ alltrim(upper(aFields[nI,6,1])),"(" + aFields[nI,4] + ")","")				//Tipo do campo + Tamanho (se varchar)
			Else
				cQuery := " ALTER TABLE " + aFields[nI,3] 																				//Nome da tabela		
				cQuery += " MODIFY " + aFields[nI,2] + " " 																			//Nome do campo
				cQuery +=  aFields[nI,6,2] + iif("CHAR" $ alltrim(upper(aFields[nI,6,2])),"(" + aFields[nI,4] + ")","")				//Tipo do campo + Tamanho (se varchar)
			EndIf
			ClsSqlApply(aFields[nI,3],cQuery,ALTTABLE,,STR0151 + aFields[nI,2] + STR0152 + aFields[nI,3])
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclusao de Campos - Monta a Querie e executa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	Case lTemCampo .and. alltrim(upper(aFields[nI,1])) = "D"
			
			//1* - Dropa todos os objetos dependentes deste campo
			//Obs: Valores default de campos sao considerados como um objeto tipo "CONSTRAINT" dentro do MsSql server. 
			//Neste caso, estes objetos precisam ser dropados primeiro antes da eliminacao do campo (conceito filho/pai)
			If lMsSql	
				cQuery := " SELECT NAME FROM sysobjects WHERE parent_obj = "
				cQuery += " 	(SELECT id FROM syscolumns WHERE name = '" + aFields[nI,2] + "' and id = "
				cQuery += " 		(SELECT id from sysobjects where name = '" + aFields[nI,3] +"')) "
				cQuery += " and xtype = 'D'"
				iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .F.)
				While (cAlias)->(!Eof())
					cQuery := "ALTER TABLE " + aFields[nI,3] + " DROP CONSTRAINT " + alltrim((cAlias)->NAME)
					ClsSqlApply(aFields[nI,3],cQuery,ALTTABLE)
					(cAlias)->(dbSkip())
				EndDo
			EndIf

			//2* - Por fim, Dropa o campo			
			If lMsSql
				cQuery := "ALTER TABLE dbo." + aFields[nI,3] + " "																			//Nome da tabela
				cQuery += " DROP COLUMN " + aFields[nI,2] + " "																			//Nome do campo
			Else
				cQuery := "ALTER TABLE " + aFields[nI,3] + " "																				//Nome da tabela
				cQuery += " DROP COLUMN " + aFields[nI,2] + " "																			//Nome do campo
			EndIf
			ClsSqlApply(aFields[nI,3],cQuery,DROP,,STR0153 + aFields[nI,2] + STR0152 + aFields[nI,3])
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao de Campo - Monta a Querie e executa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case !lTemCampo .and. alltrim(upper(aFields[nI,1])) = "I"
			//Verifica se o campo se aplica a versao corrente antes de cria-lo
			If ClsVersion(aFields[nI,2])
				If lMsSql
					cQuery := " ALTER TABLE dbo." + aFields[nI,3] + " ADD "																	//Nome da Tabela
					cQuery += " [" + aFields[nI,2] + "] "																						//Nome do Campo
					cQuery += " [" + aFields[nI,6,1] + "]" 																				 	//Tipo do Campo 
					cQuery += iif("CHAR" $ alltrim(upper(aFields[nI,6,1])),"(" + aFields[nI,4] + ")","")										//Tamanho do Campo (se varchar)
					cQuery += " " + aFields[nI,8] + " " 																						//Nullable
					cQuery += " DEFAULT " + aFields[nI,9] 																						//Valor Default			
				Else
					cQuery := " ALTER TABLE " + aFields[nI,3] + " ADD "																		//Nome da Tabela
					cQuery += " ( " + aFields[nI,2]	 + " "																						//Nome do Campo	
					cQuery += " " + aFields[nI,6,2] + iif("CHAR" $ alltrim(upper(aFields[nI,6,2])),"(" + aFields[nI,4] + ")","")				//Tipo do Campo + Tamanho (se houver)
					cQuery += " DEFAULT " + aFields[nI,9] + " " 																				//Valor Default
					cQuery += " " + aFields[nI,8] + " )" 																						//Nullable
				EndIf
				ClsSqlApply(aFields[nI,3],cQuery,ALTTABLE,,STR0154 + aFields[nI,2] + STR0152 + aFields[nI,3])
			EndIf
	EndCase
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destroi a conexao do Top com a base da RM (se houver)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If "RM" $ alltrim(upper(aFields[nI,7]))
		TcUnLink(nAmbCLASSIS)
		TcSetConn(nAmbTop)
    EndIf
    
Next nI

Return 

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCChkCmpV
Funcao responsavel por DROPAR campos de versoes minimas superiores a versao atual do CorporeRM
(Casos aonde o cliente cria manualmente um campo que so deve ser usado a partir de uma versao
futura do CorporeRM)

@author  Cesar A. Bianchi
@version P10
@since 	 17/02/11
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function PxCChkCmpV()
Local cAlias 	:= GetNextAlias()
Local aArea		:= getArea()
Local nI		:= 1
Local aFields	:= PxCGetNewF()

For nI := 1 to len(aFields)
	If aFields[nI,1] == "I" .and. !ClsVersion(aFields[nI,2]) .and. ClsFieldPos(aFields[nI,3],aFields[nI,2])

		//1* - Dropa todos os objetos dependentes deste campo
		//Obs: Valores default de campos sao considerados como um objeto tipo "CONSTRAINT" dentro do MsSql server. 
		//Neste caso, estes objetos precisam ser dropados primeiro antes da eliminacao do campo (conceito filho/pai)
		If lMsSql	
			cQuery := "	SELECT name FROM sysobjects where id = "
			cQuery += " 	(SELECT constid FROM sysconstraints where id = "
			cQuery += " 		(SELECT id FROM sysobjects where name = '" + aFields[nI,3] + "')"
			cQuery += " 	AND colid = (SELECT colid FROM syscolumns WHERE name = '" + aFields[nI,2] + "'))"
			iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .F.)
			While (cAlias)->(!Eof())
				cQuery := "ALTER TABLE " + aFields[nI,3] + " DROP CONSTRAINT " + alltrim((cAlias)->NAME)
				ClsSqlApply(aFields[nI,3],cQuery,ALTTABLE)
				(cAlias)->(dbSkip())
			EndDo
		EndIf
		
		//2 - Por fim, dropa o Campo
		If lMsSql
			cQuery := "ALTER TABLE [dbo].[" + aFields[nI,3] + "] DROP COLUMN [" + aFields[nI,2] + "]" 
		Else
			cQuery := "ALTER TABLE " + aFields[nI,3] + " DROP COLUMN " + aFields[nI,2] + " "
		EndIf
		ClsSqlApply(aFields[nI,3],cQuery,ALTTABLE,STR0155 + aFields[nI,2] + STR0152 + aFields[nI,3] + " " + STR0156,STR0157 + aFields[nI,2] + STR0152 + aFields[nI,3])
	EndIf
Next nI

RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo  

@author  Denis D. Almeida
@version P10
@since 	 05/05/08
@return Nil
*/
//-------------------------------------------------------------------------------------
Static Function MyOpenSM0Ex() 

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20  
	dbUseArea(.T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty(Select("SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	Sleep(500) 
Next nLoop

If !lOpen
	Aviso(STR0012, STR0013, { STR0014 }, 2 )  //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return(lOpen)

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCGetDB
Monta Dialog para que o usuario informe o nome das bases de dados (Protheus e RM Classis Net)
ATENCAO: OS NOVOS CAMPOS DA INT_ALIASBD CRIADOS POR ESTA FUNCAO NAO 
PODEM SER MOVIDOS PARA A FUNCAO PxCNewCmp       

@author  Cesar A. Bianchi / Alberto Deviviente
@version P10
@since 	 20/06/08
@return Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCGetDB()
Local oDlg
Local oCmpPr
Local oCmpRM
Local oBtn
Local lRet 		:= .F.
Local cQry 		:= ""
Local lOra11g	:= .F. 

//Valida/Cria a INT_ALIASBD caso ela nao exista
ClsFirstTbl()

//Ajusta a INT_ALIASBD com os novos campos de DB_LINK
If lMsSql
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_DBLINK³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_DBLINK")
		cSQL := Chr(10) + "       ALTER TABLE INT_ALIASBD ADD INT_DBLINK varchar(200)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_USER³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_USER")
		cSQL := Chr(10) + "       ALTER TABLE INT_ALIASBD ADD INT_USER varchar(30)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_PASS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_PASS")
		cSQL := Chr(10) + "       ALTER TABLE INT_ALIASBD ADD INT_PASS varchar(30)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_HOST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_HOST")
		cSQL += Chr(10) + "       ALTER TABLE INT_ALIASBD ADD INT_HOST varchar(50)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_LINKSTATUS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_LINKSTATUS")
		cSQL += Chr(10) + "       ALTER TABLE INT_ALIASBD ADD INT_LINKSTATUS INT"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf

Else//ORACLE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_DBLINK³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_DBLINK")
		cSQL := "ALTER TABLE INT_ALIASBD ADD INT_DBLINK VARCHAR2(200)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_USER³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_USER")
		cSQL := "ALTER TABLE INT_ALIASBD ADD INT_USER VARCHAR2(30)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_PASS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_PASS")
		cSQL := "ALTER TABLE INT_ALIASBD ADD INT_PASS VARCHAR2(30)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_HOST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_HOST")
		cSQL := "ALTER TABLE INT_ALIASBD ADD INT_HOST VARCHAR2(50)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o campo INT_LINKSTATUS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ClsFieldPos("INT_ALIASBD","INT_LINKSTATUS")
		cSQL := "ALTER TABLE INT_ALIASBD ADD INT_LINKSTATUS NUMBER(2)"
		ClsSqlApply("INT_ALIASBD",cSQL,ALTTABLE)
	EndIf	
	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
EndIf

//Seta as variaveis com o Alias da Base de Dados do Protheus e do CLASSIS.NET (RM) caso a tabela INT_ALIASBD jah esteja alimentada
PxCSetDB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a fonte negrito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Define FONT oFontBold NAME "Arial" SIZE 7, 15  BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta o nome do SqlServer do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cEndProt := PxCGetSql()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Dialog³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlg:= MSDIALOG():Create()
oDlg:cName     		:= "ODlg"
oDlg:cCaption  		:= STR0114 //Bases de Dados
oDlg:nLeft     		:= 0
oDlg:nTop      		:= 0
oDlg:nWidth    		:= 610
oDlg:nHeight   		:= 425
oDlg:lShowHint 		:= .F.
oDlg:lCentered 		:= .T. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta os Objetos tipo "Say", exibidos no inicio da Dialog³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayM1:= TSAY():Create(oDlg)
oSayM1:cName			:= "oSayM1"
oSayM1:cCaption 		:= STR0121
oSayM1:nLeft 			:= 08
oSayM1:nTop 			:= 08
oSayM1:nWidth 	   		:= 590
oSayM1:nHeight 			:= 30
oSayM1:lShowHint 		:= .F.
oSayM1:lReadOnly 		:= .F.
oSayM1:Align 			:= 0
oSayM1:lVisibleControl	:= .T.
oSayM1:lWordWrap 	  	:= .T.
oSayM1:lTransparent 		:= .F.
//oSayM1:nClrText			:= CLR_HRED

oSayM2:= TSAY():Create(oDlg)
oSayM2:cName				:= "oSayM2"
oSayM2:cCaption 			:= STR0016 
oSayM2:nLeft 			:= 08
oSayM2:nTop 				:= 40
oSayM2:nWidth 	   		:= 550
oSayM2:nHeight 			:= 15
oSayM2:lShowHint 		:= .F.
oSayM2:lReadOnly 		:= .F.
oSayM2:Align 			:= 0
oSayM2:lVisibleControl	:= .T.
oSayM2:lWordWrap 	  	:= .F.
oSayM2:lTransparent 		:= .F.
//oSayM2:nClrText			:= CLR_HRED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o box de parametros do Microsiga Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBox1:= TGROUP():Create(oDlg)
oBox1:cName 	   		:= "oBox1"
oBox1:cCaption     		:= STR0017 //"Parametros da base do Microsiga Protheus"
oBox1:nLeft 	   		:= 08
oBox1:nTop  	  		:= 80
oBox1:nWidth 	  		:= 585
oBox1:nHeight 	 		:= 120
oBox1:lShowHint  		:= .F.
oBox1:lReadOnly 		:= .F.
oBox1:Align       		:= 0
oBox1:lVisibleControl	:= .T.   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Base de Dados" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaydbPr:= TSAY():Create(oDlg)
oSaydbPr:cName				:= "oSaydbPr"
oSaydbPr:cCaption 			:= STR0115
oSaydbPr:nLeft 				:= 15
oSaydbPr:nTop 				:= 105
oSaydbPr:nWidth 	   		:= 550
oSaydbPr:nHeight 			:= 15
oSaydbPr:lShowHint 			:= .F.
oSaydbPr:lReadOnly 			:= .F.
oSaydbPr:Align 				:= 0
oSaydbPr:lVisibleControl	:= .T.
oSaydbPr:lWordWrap 	  		:= .F.
oSaydbPr:lTransparent 		:= .F.
oSaydbPr:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Base de Dados" do Protheus ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetdbPr:= TGET():Create(oDlg) 
oGetdbPr:cName 	 		:= "oGetdbPr"
oGetdbPr:nLeft 	 		:= 100
oGetdbPr:nTop 	 		:= 100
oGetdbPr:nWidth 	 	:= 180
oGetdbPr:nHeight 	 	:= 25
oGetdbPr:lShowHint 		:= .F.
oGetdbPr:lReadOnly 		:= .F.
oGetdbPr:Align 	 		:= 0
oGetdbPr:lVisibleControl:= .T.
oGetdbPr:lPassword 		:= .F.
oGetdbPr:lHasButton		:= .F. 
oGetdbPr:cVariable 		:= "cDBProtheus"
oGetdbPr:bSetGet 	 	:= {|u| If(PCount()>0,cDBProtheus:=u,cDBProtheus)}
oGetdbPr:bWhen     		:= {|| .T.}
oGetdbPr:bChange		:= {|| }
oGetdbPr:bValid			:= {|| .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Endereço" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayEndPr:= TSAY():Create(oDlg)
oSayEndPr:cName				:= "oSayEndPr"
oSayEndPr:cCaption 			:= STR0132 //iif(lMsSql,STR0116,STR0120) //Endereço ou TNS Name
oSayEndPr:nLeft 			:= 303
oSayEndPr:nTop 				:= 105
oSayEndPr:nWidth 	   		:= 550
oSayEndPr:nHeight 			:= 15
oSayEndPr:lShowHint 		:= .F.
oSayEndPr:lReadOnly 		:= .F.
oSayEndPr:Align 			:= 0
oSayEndPr:lVisibleControl	:= .T.
oSayEndPr:lWordWrap 	  	:= .F.
oSayEndPr:lTransparent 		:= .F.
oSayEndPr:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Endereco" do Protheus ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetEndPr:= TGET():Create(oDlg) 
oGetEndPr:cName 	 		:= "oGetEndPr"
oGetEndPr:nLeft 	 		:= iif(cPaisLoc=="MEX",400,380) 
oGetEndPr:nTop 	 			:= 100
oGetEndPr:nWidth 	 		:= iif(cPaisLoc=="MEX",180,200) 
oGetEndPr:nHeight 	 		:= 25
oGetEndPr:lShowHint 		:= .F.
oGetEndPr:lReadOnly 		:= .F.
oGetEndPr:Align 	 		:= 0
oGetEndPr:lVisibleControl	:= .T.
oGetEndPr:lPassword 		:= .F.
oGetEndPr:lHasButton		:= .F. 
oGetEndPr:cVariable 		:= "cEndProt"
oGetEndPr:bSetGet 	 		:= {|u| If(PCount()>0,cEndProt:=u,cEndProt)}
oGetEndPr:bWhen     		:= {|| .F.}
oGetEndPr:bChange			:= {|| }
oGetEndPr:bValid			:= {|| .T.}
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a get "Usuario" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayUsrPr:= TSAY():Create(oDlg)
oSayUsrPr:cName				:= "oSayUsrPr"
oSayUsrPr:cCaption 			:= STR0117 //Usuario
oSayUsrPr:nLeft 			:= 15
oSayUsrPr:nTop 				:= 150
oSayUsrPr:nWidth 	   		:= 550
oSayUsrPr:nHeight 			:= 15
oSayUsrPr:lShowHint 		:= .F.
oSayUsrPr:lReadOnly 		:= .T.
oSayUsrPr:Align 			:= 0
oSayUsrPr:lVisibleControl	:= .T.
oSayUsrPr:lWordWrap 	  	:= .F.
oSayUsrPr:lTransparent 		:= .F.
oSayUsrPr:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Usuario" do Protheus ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetUsrPr:= TGET():Create(oDlg) 
oGetUsrPr:cName 	 		:= "oGetUsrPr"
oGetUsrPr:nLeft 	 		:= 60
oGetUsrPr:nTop 	 			:= 146
oGetUsrPr:nWidth 	 		:= 120
oGetUsrPr:nHeight 	 		:= 25
oGetUsrPr:lShowHint 		:= .F.
oGetUsrPr:lReadOnly 		:= .F.
oGetUsrPr:Align 	 		:= 0
oGetUsrPr:lVisibleControl	:= .T.
oGetUsrPr:lPassword 		:= .F.
oGetUsrPr:lHasButton		:= .F. 
oGetUsrPr:cVariable 		:= "cUsrProt"
oGetUsrPr:bSetGet 	 		:= {|u| If(PCount()>0,cUsrProt:=u,cUsrProt)}
oGetUsrPr:bWhen     		:= {|| .F.}
oGetUsrPr:bChange			:= {|| }
oGetUsrPr:bValid			:= {|| .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Say "Senha" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaySenPr:= TSAY():Create(oDlg)
oSaySenPr:cName				:= "oSaySenPr"
oSaySenPr:cCaption 			:= STR0118 //Senha
oSaySenPr:nLeft 			:= 210
oSaySenPr:nTop 				:= 150
oSaySenPr:nWidth 	   		:= 550
oSaySenPr:nHeight 			:= 15
oSaySenPr:lShowHint 		:= .F.
oSaySenPr:lReadOnly 		:= .T.
oSaySenPr:Align 			:= 0
oSaySenPr:lVisibleControl	:= .T.
oSaySenPr:lWordWrap 	  	:= .F.
oSaySenPr:lTransparent 		:= .F.
oSaySenPr:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Senha" do Protheus ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetSenPr:= TGET():Create(oDlg) 
oGetSenPr:cName 	 		:= "oGetSenPr"
oGetSenPr:nLeft 	 		:= 250
oGetSenPr:nTop 	 			:= 146
oGetSenPr:nWidth 	 		:= 120
oGetSenPr:nHeight 	 		:= 25
oGetSenPr:lShowHint 		:= .F.
oGetSenPr:lReadOnly 		:= .F.
oGetSenPr:Align 	 		:= 0
oGetSenPr:lVisibleControl	:= .T.
oGetSenPr:lPassword 		:= .F.
oGetSenPr:lHasButton		:= .F. 
oGetSenPr:cVariable 		:= "cSenProt"
oGetSenPr:bSetGet 	 		:= {|u| If(PCount()>0,cSenProt:=u,cSenProt)}
oGetSenPr:bWhen     		:= {|| .F.}
oGetSenPr:bChange			:= {|| }
oGetSenPr:bValid			:= {|| .T.}
oGetSenPr:lPassword 		:= .T.
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Status" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayStsPr:= TSAY():Create(oDlg)
oSayStsPr:cName				:= "oSayStsPr"
oSayStsPr:cCaption 			:= STR0122 + STR0123
oSayStsPr:nLeft 			:= 410
oSayStsPr:nTop 				:= 150
oSayStsPr:nWidth 	   		:= 550
oSayStsPr:nHeight 			:= 15
oSayStsPr:lShowHint 		:= .F.
oSayStsPr:lReadOnly 		:= .F.
oSayStsPr:Align 			:= 0
oSayStsPr:lVisibleControl	:= .T.
oSayStsPr:lWordWrap 	  	:= .F.
oSayStsPr:lTransparent 		:= .F.
oSayStsPr:nClrText			:= CLR_HRED
oSayStsPr:oFont				:= oFontBold

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o box de parametros do CorporeRM³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBox2:= TGROUP():Create(oDlg)
oBox2:cName 	   		:= "oBox2"
oBox2:cCaption     		:= STR0018 //"Parametros da base do TOTVS Educacional (CorporeRM)"
oBox2:nLeft 	   		:= 08
oBox2:nTop  	  		:= 230
oBox2:nWidth 	  		:= 585
oBox2:nHeight 	 		:= 120
oBox2:lShowHint  		:= .F.
oBox2:lReadOnly 		:= .F.
oBox2:Align       		:= 0
oBox2:lVisibleControl	:= .T. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Base de Dados" do CorporeRM³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaydbRm:= TSAY():Create(oDlg)
oSaydbRm:cName				:= "oSaydbRm"
oSaydbRm:cCaption 			:= STR0115
oSaydbRm:nLeft 				:= 15
oSaydbRm:nTop 				:= 260
oSaydbRm:nWidth 	   		:= 550
oSaydbRm:nHeight 			:= 15
oSaydbRm:lShowHint 			:= .F.
oSaydbRm:lReadOnly 			:= .F.
oSaydbRm:Align 				:= 0
oSaydbRm:lVisibleControl	:= .T.
oSaydbRm:lWordWrap 	  		:= .F.
oSaydbRm:lTransparent 		:= .F.
oSaydbRm:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Base de Dados" do Corpore ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetdbRm:= TGET():Create(oDlg) 
oGetdbRm:cName 	 		:= "oGetdbPr"
oGetdbRm:nLeft 	 		:= 100
oGetdbRm:nTop 	 		:= 256
oGetdbRm:nWidth 	 	:= 180
oGetdbRm:nHeight 	 	:= 25
oGetdbRm:lShowHint 		:= .F.
oGetdbRm:lReadOnly 		:= .F.
oGetdbRm:Align 	 		:= 0
oGetdbRm:lVisibleControl:= .T.
oGetdbRm:lPassword 		:= .F.
oGetdbRm:lHasButton		:= .F. 
oGetdbRm:cVariable 		:= "cDBRM"
oGetdbRm:bSetGet 	 	:= {|u| If(PCount()>0,cDBRM:=u,cDBRM)}
oGetdbRm:bWhen     		:= {|| .T.}
oGetdbRm:bChange		:= {|| }
oGetdbRm:bValid			:= {|| .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Endereço" do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayEndRm:= TSAY():Create(oDlg)
oSayEndRm:cName				:= "oSayEndRm"
oSayEndRm:cCaption 			:= STR0132 //iif(lMsSql,STR0116,STR0120) //Endereco ou TNS Name
oSayEndRm:nLeft 			:= 303
oSayEndRm:nTop 				:= 260
oSayEndRm:nWidth 	   		:= 550
oSayEndRm:nHeight 			:= 15
oSayEndRm:lShowHint 		:= .F.
oSayEndRm:lReadOnly 		:= .F.
oSayEndRm:Align 			:= 0
oSayEndRm:lVisibleControl	:= .T.
oSayEndRm:lWordWrap 	  	:= .F.
oSayEndRm:lTransparent 		:= .F.
oSayEndRm:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Endereco" do Corpore ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetEndRm:= TGET():Create(oDlg) 
oGetEndRm:cName 	 		:= "oGetEndRm"
oGetEndRm:nLeft 	 		:= iif(cPaisLoc=="MEX",400,380) 
oGetEndRm:nTop 	 			:= 256
oGetEndRm:nWidth 	 		:= iif(cPaisLoc=="MEX",180,200) 
oGetEndRm:nHeight 	 		:= 25
oGetEndRm:lShowHint 		:= .F.
oGetEndRm:lReadOnly 		:= .F.
oGetEndRm:Align 	 		:= 0
oGetEndRm:lVisibleControl	:= .T.
oGetEndRm:lPassword 		:= .F.
oGetEndRm:lHasButton		:= .F. 
oGetEndRm:cVariable 		:= "cEndCorp"
oGetEndRm:bSetGet 	 		:= {|u| If(PCount()>0,cEndCorp:=u,cEndCorp)}
oGetEndRm:bWhen     		:= {|| .T.}
oGetEndRm:bChange			:= {|| }
oGetEndRm:bValid			:= {|| .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a say "Usuario" do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayUsrRm:= TSAY():Create(oDlg)
oSayUsrRm:cName				:= "oSayUsrRm"
oSayUsrRm:cCaption 			:= STR0117 //Usuario
oSayUsrRm:nLeft 			:= 15
oSayUsrRm:nTop 				:= 310
oSayUsrRm:nWidth 	   		:= 550
oSayUsrRm:nHeight 			:= 15
oSayUsrRm:lShowHint 		:= .F.
oSayUsrRm:lReadOnly 		:= .F.
oSayUsrRm:Align 			:= 0
oSayUsrRm:lVisibleControl	:= .T.
oSayUsrRm:lWordWrap 	  	:= .F.
oSayUsrRm:lTransparent 		:= .F.
oSayUsrRm:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Usuario" do Corpore ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetUsrRm:= TGET():Create(oDlg) 
oGetUsrRm:cName 	 		:= "oGetUsrRm"
oGetUsrRm:nLeft 	 		:= 60
oGetUsrRm:nTop 	 			:= 306
oGetUsrRm:nWidth 	 		:= 120
oGetUsrRm:nHeight 	 		:= 25
oGetUsrRm:lShowHint 		:= .F.
oGetUsrRm:lReadOnly 		:= .F.
oGetUsrRm:Align 	 		:= 0
oGetUsrRm:lVisibleControl	:= .T.
oGetUsrRm:lPassword 		:= .F.
oGetUsrRm:lHasButton		:= .F. 
oGetUsrRm:cVariable 		:= "cUsrCorp"
oGetUsrRm:bSetGet 	 		:= {|u| If(PCount()>0,cUsrCorp:=u,cUsrCorp)}
oGetUsrRm:bWhen     		:= {|| .T.}
oGetUsrRm:bChange			:= {|| }
oGetUsrRm:bValid			:= {|| .T.}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Say "Senha" do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaySenRm:= TSAY():Create(oDlg)
oSaySenRm:cName				:= "oSaySenRm"
oSaySenRm:cCaption 			:= STR0118 //Senha
oSaySenRm:nLeft 			:= iif(cPaisLoc=="MEX",200,210)
oSaySenRm:nTop 				:= 310
oSaySenRm:nWidth 	   		:= 550
oSaySenRm:nHeight 			:= 15
oSaySenRm:lShowHint 		:= .F.
oSaySenRm:lReadOnly 		:= .F.
oSaySenRm:Align 			:= 0
oSaySenRm:lVisibleControl	:= .T.
oSaySenRm:lWordWrap 	  	:= .F.
oSaySenRm:lTransparent 		:= .F.
oSaySenRm:nClrText			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o get "Senha" do Corpore ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetSenRm:= TGET():Create(oDlg) 
oGetSenRm:cName 	 		:= "oGetSenRm"
oGetSenRm:nLeft 	 		:= iif(cPaisLoc=="MEX",270,250)
oGetSenRm:nTop 	 			:= 306
oGetSenRm:nWidth 	 		:= 120
oGetSenRm:nHeight 	 		:= 25
oGetSenRm:lShowHint 		:= .F.
oGetSenRm:lReadOnly 		:= .F.
oGetSenRm:Align 	 		:= 0
oGetSenRm:lVisibleControl	:= .T.
oGetSenRm:lPassword 		:= .F.
oGetSenRm:lHasButton		:= .F. 
oGetSenRm:cVariable 		:= "cSenCorp"
oGetSenRm:bSetGet 	 		:= {|u| If(PCount()>0,cSenCorp:=u,cSenCorp)}
oGetSenRm:bWhen     		:= {|| .T.}
oGetSenRm:bChange			:= {|| }
oGetSenRm:bValid			:= {|| .T.}
oGetSenRm:lPassword 		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Status" do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayStsRm:= TSAY():Create(oDlg)
oSayStsRm:cName				:= "oSayStsRm"
oSayStsRm:cCaption 			:= STR0122 + STR0123
oSayStsRm:nLeft 			:= 410
oSayStsRm:nTop 				:= 310
oSayStsRm:nWidth 	   		:= 550
oSayStsRm:nHeight 			:= 15
oSayStsRm:lShowHint 		:= .F.
oSayStsRm:lReadOnly 		:= .F.
oSayStsRm:Align 			:= 0
oSayStsRm:lVisibleControl	:= .T.
oSayStsRm:lWordWrap 	  	:= .F.
oSayStsRm:lTransparent 		:= .F.
oSayStsRm:nClrText			:= CLR_HRED
oSayStsRm:oFont				:= oFontBold

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o botao "Confirmar"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtn:= TButton():Create(oDlg)
oBtn:cName 		:= "oBtn"
oBtn:cCaption 	:= STR0019 //"Confirmar"
oBtn:nLeft 		:= 500
oBtn:nTop  		:= 360
oBtn:nHeight 	:= 25
oBtn:nWidth 	:= 90
oBtn:lShowHint 	:= .F.
oBtn:lReadOnly 	:= .F.       
oBtn:Align 		:= 0
oBtn:bAction 	:= {|| lRet:=PxCVldDB(), iif(lRet,oDlg:End(),nil) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlg:Activate()

//Se confirmou as informacoes, entao alimenta a tabela INT_ALIASBD com o nome das Bases de Dados informadas
if lRet 
		
		//Valida/Cria a INT_ALIASBD no banco antes de prosseguir.
		ClsFirstTbl()		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere/Atualiza o registro referente aos dados do database do Protheus ³
		//³Obs: NUNCA TRATAR GRAVACAO DO CAMPO INT_LINKSTATUS NESTE PONTO SIGA3286³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := "SELECT COUNT(*) QTD FROM INT_ALIASBD WHERE INT_SISTEMA = 'PR'"
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),"TCQ",.F.,.T.)
		If TCQ->QTD > 0
			//Atualiza
			cQry := " UPDATE INT_ALIASBD SET "
			cQry += "	INT_ALIAS = '" + alltrim(cDbProtheus) + "' , "
			cQry += "	INT_DBLINK = '" + iif(lMsSql,alltrim(cEndProt),"@" + alltrim(upper(cEndProt))) + "',"
			cQry += "	INT_USER = '  ',"  						//Por enquanto, nao eh necessario guardar usuario do banco da Microsiga  
			cQry += " 	INT_PASS = '  ',"  						//Por enquanto, nao eh necessario guardar senha do banco da Microsiga  
			cQry += "	INT_HOST = '" + alltrim(cEndProt) + "'"
			cQry += " WHERE INT_SISTEMA = 'PR'"
			TcSqlExec(cQry)
		Else
		    //Insere
		    cQry := "INSERT INTO INT_ALIASBD (INT_ALIAS, INT_DBLINK, INT_USER, INT_PASS, INT_HOST, INT_SISTEMA )"
			cQry += "  VALUES('" + alltrim(cDbProtheus) + "',"							  			//INT_ALIAS
			cQry += " '" + iif(lMsSql,alltrim(cEndProt),"@" + alltrim(upper(cEndProt))) + "',"	//INT_DBLINK
			cQry += " '  ',"							        						   			//INT_USER - Por enquanto, nao eh necessario guardar usuario do banco da Microsiga 
			cQry += " '  ',"                                  						   				//INT_PASS - Por enquanto, nao eh necessario guardar senha do banco da Microsiga  
			cQry += " '" + alltrim(cEndProt) + "',"            						  				//INT_HOST
			cQry += " 'PR')"														 				//INT_SISTEMA
   			TcSqlExec(cQry)	    
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere/Atualiza o registro referente aos dados do database da RM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := "SELECT COUNT(*) QTD FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM'"
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),"TCQ",.F.,.T.)
		If TCQ->QTD > 0
			//Atualiza
			cQry := " UPDATE INT_ALIASBD SET "
			cQry += "	INT_ALIAS = '" + alltrim(cDbRM) + "' , "
			cQry += "	INT_DBLINK = '" + iif(lMsSql,alltrim(cEndCorp),"@" + alltrim(upper(cEndCorp))) + "',"
			cQry += "	INT_USER = '" + alltrim(cUsrCorp) + "',"
			cQry += " 	INT_PASS = '" + alltrim(cSenCorp) + "',"
			cQry += "	INT_HOST = '" + alltrim(cEndCorp) + "'"
			cQry += " WHERE INT_SISTEMA = 'RM'"
			TcSqlExec(cQry)
		Else
		    //Insere
		    cQry := "INSERT INTO INT_ALIASBD (INT_ALIAS, INT_DBLINK, INT_USER, INT_PASS, INT_HOST, INT_SISTEMA )" 
			cQry += "  VALUES('" + alltrim(cDbRM) + "'," 	   								 		//INT_ALIAS
			cQry += " '" + iif(lMsSql,alltrim(cEndCorp),"@" + alltrim(upper(cEndCorp))) + "',"	//INT_DBLINK
			cQry += " '" + alltrim(cUsrCorp) + "',"													//INT_USER
			cQry += " '" + alltrim(cSenCorp) + "',"										   			//INT_PASS
			cQry += " '" + alltrim(cEndCorp) + "',"            							  			//INT_HOST
			cQry += " 'RM')"															 			//INT_SISTEMA
   			TcSqlExec(cQry)	    
		Endif
Endif

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCGetSql 
Retorna o nome da instancia do SGDB que esta secao foi conectada 

@author  Cesar A. Bianchi
@version P10
@since 	 01/09/10
@return  cNome
*/
//-------------------------------------------------------------------------------------

Static Function PxCGetSql()
Local cNome := ""
Local cQuery := ""

If lMsSql
	cQuery := "SELECT name SERVERNAME FROM sys.servers WHERE server_id = 0"
Else
	cQuery := "SELECT INSTANCE_NAME AS SERVERNAME FROM v$instance "
Endif

iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. )
cNome := alltrim(QRY->SERVERNAME)
QRY->(dbCloseArea())

Return cNome

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCDbPrVal
Valida se o nome de base informado para Protheus existe. 

@author  Cesar A. Bianchi
@version P10
@since 	 01/09/10
@return  lValid
*/
//-------------------------------------------------------------------------------------
Static Function PxCdbPrVal()
Local lRet := .F.
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o banco digitado existe no Microsiga³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMsSql
	cQuery := "SELECT COUNT(*) TOTAL FROM sys.sysdatabases WHERE name = '" + alltrim(cDBProtheus) + "'"
Else
	cQuery := "SELECT COUNT(*) AS TOTAL FROM v$database WHERE NAME = '" + alltrim(cDBProtheus) + "'"
EndIf
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. )
lRet := QRY->TOTAL > 0
QRY->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o link status como zero³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 0 WHERE INT_SISTEMA = 'PR'"
TcSqlExec(cQuery)

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCDbRmVal
Valida se o nome de base, usuario e senha informados para RM existem 

@author  Cesar A. Bianchi
@version P10
@since 	 01/09/10
@return  lValid
*/
//-------------------------------------------------------------------------------------
Static Function PxCDbRmVal()
Local lRet := .F.
Local cQuery := ""

if lMsSql
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a base existe³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT COUNT(*) TOTAL FROM sys.sysdatabases WHERE name = '" + alltrim(cDBRM) + "'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. )
	If QRY->TOTAL > 0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica usuario e senha do RM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT COUNT(*) TOTAL FROM sys.sql_logins WHERE PwdCompare('" + alltrim(cSenCorp) + "',password_hash) = 1 and name = '" + alltrim(cUsrCorp) + "'"
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. )
		lRet := QRY->TOTAL > 0	
		
		//lRet := .T. //Paliativo para Alexandre RM - REMOVER
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se a base existe³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cQuery := "SELECT COUNT(*) AS TOTAL FROM v$database WHERE NAME = '" + alltrim(cDBRM) + "'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. )
	If QRY->TOTAL > 0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica usuario e senha do RM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Ainda nao implementado pois nao eh necessario - SIGA3286
		lRet := .T.		
	EndIf	
EndIf
cQuery := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 0 WHERE INT_SISTEMA = 'RM'"
TcSqlExec(cQuery)
QRY->(dbCloseArea())

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCDbLink
Valida os dados digitados, criando o Linked Server (MsSql) ou DBLink Server (Oracle)
entre o banco do Protheus e o do TOTVS Educacional. Funcao eh generica pois eh 
utilizada em varios locais 

@author  Cesar A. Bianchi
@version P10
@since 	 27/08/10
@return  lValid
*/
//-------------------------------------------------------------------------------------
Static Function PxCDbLink()
Local cSQL	:= ""
Local lRet 	:= .F.

If lMsSql
 		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dropa o Linked Server com o mesmo nome (caso exista) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "exec dbo.sp_dropserver @server=N'" + alltrim(cEndCorp) + "',@droplogins= N'droplogins'"
	TcSqlExec(cSql)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o Linked Server³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := " EXEC dbo.sp_addlinkedserver @server = N'" + alltrim(cEndCorp) + "', @srvproduct=N'SQL Server'"
	TcSqlExec(cSql)	
	cSql := " EXEC dbo.sp_addlinkedsrvlogin @rmtsrvname=N'" + alltrim(cEndCorp) + "',@useself=N'False',@locallogin=NULL,@rmtuser=N'"+ alltrim(cUsrCorp) + "',@rmtpassword='"+ alltrim(cSenCorp) + "'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'collation compatible', @optvalue=N'false'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'data access', @optvalue=N'true'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'dist', @optvalue=N'false'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'pub', @optvalue=N'false'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'rpc', @optvalue=N'true'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'rpc out', @optvalue=N'true'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'sub', @optvalue=N'false'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'connect timeout', @optvalue=N'0'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'collation name', @optvalue=null"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'lazy schema validation', @optvalue=N'false'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'query timeout', @optvalue=N'0'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'use remote collation', @optvalue=N'true'"
	TcSqlExec(cSql)
	cSql := " EXEC dbo.sp_serveroption @server=N'" + alltrim(cEndCorp) + "', @optname=N'remote proc transaction promotion', @optvalue=N'true'"
	TcSqlExec(cSql)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se INT_ALIASDB esta vazia, entao o registro da RM.                        ³
	//³Obs: Campos serao gravados posteriormente. Apenas controle do LinkedServer³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "SELECT COUNT(*) TOTAL FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
	If QRY->TOTAL <= 0
	    cSql := "INSERT INTO INT_ALIASBD (INT_ALIAS, INT_DBLINK, INT_USER, INT_PASS, INT_HOST, INT_SISTEMA )" 
		cSql += "  VALUES('" + alltrim(cDbRM) + "'," 	   								 		//INT_ALIAS
		cSql += " '" + iif(lMsSql,alltrim(cEndCorp),"@" + alltrim(upper(cEndCorp))) + "',"	//INT_DBLINK
		cSql += " '" + alltrim(cUsrCorp) + "',"													//INT_USER
		cSql += " '" + alltrim(cSenCorp) + "',"										   			//INT_PASS
		cSql += " '" + alltrim(cEndCorp) + "',"            							  			//INT_HOST
		cSql += " 'RM')"															 			//INT_SISTEMA
		TcSqlExec(cSql)
    EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o Linked Server criado (usuario, senha, host, etc)     										³
	//³Grava 1 no INT_LINKSTATUS. 																			³
	//³Futuramente ira validar se o database digitado existe. Se nao existir, volta o campo para 0 (zero)	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSql :=	"BEGIN TRY "
	cSql += chr(10) + "		--Atualiza a INT_ALIASBD como OK"
	cSql += chr(10) + "    UPDATE INT_ALIASBD SET INT_LINKSTATUS = 1 WHERE INT_SISTEMA = 'RM'"
	cSql += chr(10) + "    exec dbo.sp_testlinkedserver @servername = N'" + alltrim(cEndCorp) + "'"
	cSql += chr(10) + "END TRY "
	cSql += chr(10) + "BEGIN CATCH "
	cSql += chr(10) + "   --Linked Server eh invalido. Atualiza campo da INT_ALIASBD - SIGA3286"
	cSql += chr(10) + "    UPDATE INT_ALIASBD SET INT_LINKSTATUS = 0 WHERE INT_SISTEMA = 'RM'"
	cSql += chr(10) + "END CATCH"
	TcSqlExec(cSql)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se o banco digitado existe no servidor da RM, atraves do ServerLink criado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	sleep(200)
	cSql := " SELECT INT_LINKSTATUS FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
	If QRY->INT_LINKSTATUS == 1
		cSql := " SELECT COUNT(*) TOTAL FROM ["+alltrim(cEndCorp) + "].[" + alltrim(cDBRM) + "].[sys].[sysdatabases] WHERE name = '" + alltrim(cDBRM) + "'"
		If TcSqlExec(cSql) < 0
			//Banco de dados digitado nao existe no server do corpore. Entao atualiza INT_LINKSTATUS para zero
			cSql := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 0 WHERE INT_SISTEMA = 'RM'"
			TcSqlExec(cSql)	
			lRet := .F.
		Else
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
			If QRY->TOTAL > 0
				//Banco existe. Entao ajusta campo para 1 novamente.
				cSql := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 1 WHERE INT_SISTEMA = 'RM'"
				TcSqlExec(cSql)	
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf


Else //ORACLE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dropa o dbLink com o mesmo nome (se existir)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := " SELECT COUNT(*) AS TOTAL FROM DBA_DB_LINKS WHERE DB_LINK = '" + alltrim(upper(cEndCorp)) + "'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
    If QRY->TOTAL > 0
		cQuery := "	DROP DATABASE LINK " + alltrim(upper(cEndCorp)) 
		TcSqlExec(cQuery)
    EndIf
  
	//Dropa o dbLink com o mesmo nome (se existir)
	cSql := " SELECT COUNT(*) AS TOTAL FROM DBA_DB_LINKS WHERE DB_LINK = '" + alltrim(upper(cEndCorp)) + ".REGRESS.RDBMS.DEV.US.ORACLE.COM'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
    If QRY->TOTAL > 0
		cQuery := "	DROP DATABASE LINK " + alltrim(upper(cEndCorp)) + ".REGRESS.RDBMS.DEV.US.ORACLE.COM"
		TcSqlExec(cQuery)
    EndIf
      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o dbLink³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := " CREATE DATABASE LINK " + alltrim(upper(cEndCorp))
	cSql += " CONNECT TO " + alltrim(cUsrCorp) + " IDENTIFIED BY " + alltrim(cSenCorp)
	cSql += " USING '" + alltrim(cDbRM) +"'"
	TcSqlExec(cSql)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o dbLink criado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := " SELECT COUNT(*) AS TOTAL FROM DBA_DB_LINKS WHERE DB_LINK LIKE '" + alltrim(upper(cEndCorp)) + "%'"
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
    If QRY->TOTAL > 0
		//Testa se criou o dbLink
		cSql := " SELECT * FROM SPARAM@" + alltrim(upper(cEndCorp))
		IF TcSqlExec(cSql) < 0
			lRet := .F.
		Else
			//Valido. Verifica entao se a instancia digitada existe. (TEM QUE VERIFICAR NO FINAL APENAS - SIGA3286)
			cSql := "SELECT COUNT(*) AS TOTAL FROM v$instance@" + alltrim(upper(cEndCorp)) + " WHERE INSTANCE_NAME = '" + alltrim(cEndCorp) + "'"
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
			If QRY->TOTAL > 0
				//Atualiza a INT_LINKSTATUS COMO 1
				cSql := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 1 WHERE INT_SISTEMA = 'RM' "
				TcSqlExec(cSql)	
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		Endif 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se retorno eh falso, seta INT_LINKSTATUS como 0 (zero) e dropa o dbLink criado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		if !lRet
			//cSql := " DROP DATABASE LINK " + alltrim(upper(cEndCorp))
			//TcSqlExec(cSql)
			
			cSql := " SELECT COUNT(*) AS TOTAL FROM DBA_DB_LINKS WHERE DB_LINK = '" + alltrim(upper(cEndCorp)) + ".REGRESS.RDBMS.DEV.US.ORACLE.COM'"
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
		    If QRY->TOTAL > 0
				cQuery := "	DROP DATABASE LINK " + alltrim(upper(cEndCorp)) + ".REGRESS.RDBMS.DEV.US.ORACLE.COM"
				TcSqlExec(cQuery)
		    EndIf
		    
		    cSql := " SELECT COUNT(*) AS TOTAL FROM DBA_DB_LINKS WHERE DB_LINK = '" + alltrim(upper(cEndCorp)) + "'"
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TopConn", TCGenQry(,,cSql),"QRY", .F., .F. )
		    If QRY->TOTAL > 0
				cQuery := "	DROP DATABASE LINK " + alltrim(upper(cEndCorp)) 
				TcSqlExec(cQuery)
		    EndIf

			cSql := " UPDATE INT_ALIASBD SET INT_LINKSTATUS = 0 WHERE INT_SISTEMA = 'RM' "
			TcSqlExec(cSql)
		EndIf
	Else
		lRet := .F.
	EndIf		
EndIf

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCVldDB
Valida se todas as bases de dados informadas existem no banco de dados
                     
@author  Alberto Deviciente
@version P10
@since 	 20/06/08
@return  lValid
*/
//-------------------------------------------------------------------------------------
Static Function PxCVldDB()
Local aArea 	:= GetArea()
Local lRet 		:= .F.
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nX 		:= 0
Local cDB		:= ""
Local lOkPr		:= .F.
Local lOkRm		:= .F.

CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida as conexoes do Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgRun(STR0129,STR0130,{|| lOkPr := PxCdbPrVal() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida as conexoes do Corpore 				 			 ³
//³Se Enderecos forem diferentes, cria do DbLink 			 ³	
//³Se forem iguais, apenas valida Database, nome e senha	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If upper(alltrim(cEndProt)) == upper(alltrim(cEndCorp))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida atraves de funcao especifica (usuario, senha e alias)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	MsgRun(STR0129,STR0130,{|| lOkRm := PxCDbRmVal() })
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida atraves da criacao do dbLink ou Server Link³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgRun(STR0129,STR0130,{|| lOkRm := PxCDbLink()  })
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o say "Status"      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOkPr
	oSayStsPr:cCaption := STR0122 + STR0124
	oSayStsPr:nClrText := CLR_HGREEN
	oSayStsPr:Refresh()
Else
	oSayStsPr:cCaption := STR0122 + STR0123
	oSayStsPr:nClrText := CLR_HRED
	oSayStsPr:Refresh()
Endif

If lOkRm
	oSayStsRm:cCaption := STR0122 + STR0124
	oSayStsRm:nClrText := CLR_HGREEN
	oSayStsRm:Refresh()
Else
	oSayStsRm:cCaption := STR0122 + STR0123
	oSayStsRm:nClrText := CLR_HRED
	oSayStsRm:Refresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a mensagem caso a validacao seja falsa em alguma das basses³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOkRm .and. lOkPR
	lRet := MsgYesNo(STR0032) //"- Confirma: "
Elseif !lOkPr
	MsgStop(STR0125 + STR0126 ) //'Os dados digitados na seção de parâmetros do Microsiga Protheus não são válidos. Certifique-se de que o nome utilizado no campo base de dados é identico ao nome do banco (alias) dentro do SGDB.'
Elseif !lOkRm
	MsgStop(STR0127 + STR0128 ) //'Os dados digitados na seção de parâmetros do TOTVS Educacional (CorporeRM) não são válidos. Certifique-se de que os dados digitados estão corretos e tente novamente.'
Endif

RestArea( aArea )
CursorArrow()
Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCSetDB
Seta as variaveis com o Alias da Base de Dados do Protheus e do RM Classis Net             
                     
@author  Alberto Deviciente
@version P10
@since 	 20/06/08
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCSetDB()
Local cQry := ""
Local cAlias := GetNextAlias()

//Verifica se a tabela INT_ALIASBD existe
if TCCanOpen("INT_ALIASBD") //Verifica se existe no banco de dados a tabela de integracao com os alias das bases
	
	//Busca o alias da base de dados do Protheus
	cQry := "SELECT INT_ALIAS, INT_USER, INT_HOST, INT_PASS FROM INT_ALIASBD" 
	cQry += " WHERE INT_SISTEMA = 'PR'"
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias,.F.,.T.)
	
	if (cAlias)->( !EoF() ) .and. !empty((cAlias)->INT_ALIAS)
		cDBProtheus := (cAlias)->INT_ALIAS
		cUsrProt := (cAlias)->INT_USER
		cEndProt := (cAlias)->INT_HOST
		cSenProt := (cAlias)->INT_PASS
	endif
	(cAlias)->( dbCloseArea() )
	
	//Busca o alias da base de dados do CLASSIS.NET (RM)
	cQry := "SELECT INT_ALIAS, INT_USER, INT_HOST, INT_PASS FROM INT_ALIASBD"
	cQry += " WHERE INT_SISTEMA = 'RM'"
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias,.F.,.T.)
	
	if (cAlias)->( !EoF() ) .and. !empty((cAlias)->INT_ALIAS)
		cDBRM 	 := (cAlias)->INT_ALIAS
		cUsrCorp := (cAlias)->INT_USER
		cEndCorp := (cAlias)->INT_HOST
		cSenCorp := (cAlias)->INT_PASS
	endif
	(cAlias)->( dbCloseArea() )
endif

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCTblWiz
Monta a Tela do Wizard de Integração.             
                     
@author  Alberto Deviciente
@version P10
@since 	 06/04/09
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCTblWiz()
Local cProcess	:= "CANCEL" //Processamento Cancelado
Local lRet 		:= .T.

Private oWizard
Private oListSM0
Private nMeter3	 	:= 0
Private oReguaTot
Private oReguaProc
Private nReguaTot	 := 0
Private oSay1
Private oSay2
Private oMemo
Private oMark
Private oMMProcess
Private oMMProcTot
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oFont 		:= TFont():New( "Arial Black"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .F./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFont1 		:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFontRed	:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private cMMProcess 	:= ""
Private cMMProcTot 	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Primeiro painel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard := APWizard():New( STR0034  /*<chTitle>*/, ""/*<chMsg>*/, STR0035 /*<cTitle>*/, STR0033/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Segundo painel ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel(STR0036/*<chTitle>*/, STR0037 /*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| PxCVlPn1()}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Passo 01 - Selecione somente as Empresas/Filiais que utilizarão a integração, e clique em <Avançar> para iniciar a instalação da Integração."
	
	//"Selecione as empresas a serem consideradas:"
	TSay():New( 02/*<nRow>*/, 007/*<nCol>*/, {|| STR0038}	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) // "Selecione as Empresas/Filiais a serem consideradas:"
	
	
    //ListBox - Empresas/Filiais
    oListSM0 := TWBrowse():New( 15, 7, oWizard:oMPanel[2]:nClientHeight, oWizard:oMPanel[2]:nClientWidth-480, {|| }, {"",STR0039, STR0040, STR0041, STR0042}, {}, oWizard:oMPanel[2],,,,,,,,,,,,,,.T.,,,,,)
    oListSM0:bHeaderClick := {|x,y| if(y==1, PxCMkAll(),nil) }
    
	Asort(aEmpsFils,,, { |x,y| x[2]+x[4] < y[2]+y[4] } )
    
	oListSM0:SetArray( aEmpsFils )
	oListSM0:bLine := {||	{ if(aEmpsFils[oListSM0:nAt,1], oMarked, oNoMarked),;	//Flag de marcacao
								 aEmpsFils[oListSM0:nAt,2],;						//Codigo da Empresa
								 aEmpsFils[oListSM0:nAt,3],;						//Nome da Empresa
								 aEmpsFils[oListSM0:nAt,4],;						//Codigo da Filial
								 aEmpsFils[oListSM0:nAt,5]} }						//Nome da Filial
								 
    oListSM0:blDblClick := { || PxCMark() }
    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Terceiro painel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel( STR0043/*<chTitle>*/, STR0044 /*<chMsg>*/, { || .F.}/*<bBack>*/, /*<bNext>*/,{||  UpdF11RunSave()} /*<bFinish>*/, /*<.lPanel.>*/, {|| UpF11PreOr(), cProcess:=PxCTbProc(), PxCCtrl(cProcess)}/*<bExecute>*/ )  //"Passo 02 - Execução da Instalação."
				
	UpdF11TRB()
	TRB->(dbSetOrder(1))
	oMark := MsSelect():New("TRB","TRB_OK",,aCmpBrw,,/*cMarca*/,{10,05,80,283},,,oWizard:oMPanel[3],,aCores)
	TRB->(dbSetOrder(1))
	
	@ 89,65 GET oMMProcess  VAR cMMProcess MEMO SIZE 220,10 OF oWizard:oMPanel[3] PIXEL
	oMMProcess:LREADONLY := .T.
	
	@ 116,65 GET oMMProcTot  VAR cMMProcTot MEMO SIZE 220,10 OF oWizard:oMPanel[3] PIXEL
	oMMProcess:LREADONLY := .T.

oWizard:Activate(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga os arquivos do Oracle ao final da execucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMsSql .and. !Empty(cPathWrap)  
	MsgRun(STR0133,STR0134,{|| PxCDelDir(cPathWrap)  })	//"Eliminando arquivos de apoio..."
EndIf

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCTbProc
Executa o processamento de atualizacao da base.              
                     
@author  Alberto Deviciente
@version P10
@since 	 06/04/09
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCTbProc()
Local cRet 		:= "OK" //Processamento Concluido com Sucesso
Local nI 		:= 1
Local nX 		:= 0
Local nInd 		:= 0
Local lCriaTab 	:= .T. //Variavel de controle para executar apenas uma vez a funcao para criacao de tabelas apenas uma vez
Local lGetDB   	:= .F.
Local lProsseg 	:= .F.
Local cTxtLOG	:= ""  //Grava o log do processo
Local aFiliais 	:= {}
Local lCountFil := 0
Local lAllFils 	:= .F.
Local cEmpAnt 	:= ""
Local nQtdEmp 	:= 0
Local nContador := 0
Local lExecuta 	:= .T.
Local cNomeArq		:= __RelDir+"UpdIntPC.##R"

Private aArqUpd	 := {}


for nInd:=1 to len(aEmpsFils)
	if aEmpsFils[nInd][2] <> cEmpAnt
		cEmpAnt := aEmpsFils[nInd][2]
		nQtdEmp++
	endif
next nInd


//Cria as reguas de processamento
//Regua do Processamento Total
oReguaTot:= tMeter():New(127,005,{|u|if(Pcount()>0,nReguaTot:=u,nReguaTot)},nQtdEmp,oWizard:oMPanel[3],290,10,   ,.T.)
oReguaProc:= tMeter():New(100,005,{|u|if(Pcount()>0,nMeter3:=u,nMeter3)},1,oWizard:oMPanel[3],290,10,   ,.T.)

//Inicia a régua Total
oReguaTot:Set(0)

oSay1:= TSay():New( 90/*<nRow>*/, 010/*<nCol>*/, {|| STR0045 } /*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSay2:= TSay():New( 118/*<nRow>*/, 010/*<nCol>*/, {|| STR0046 } /*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

nCurrTot := 0

//Atribui a regua, o total de passos que serao executados
oReguaProc:NTOTAL := 9

//Inicia a regua
oReguaProc:Set(0)

cEmpAnt := ""

aadd(aArqUpd,"CTO")
aadd(aArqUpd,"CTT")
aadd(aArqUpd,"SA1")
aadd(aArqUpd,"SE1")
aadd(aArqUpd,"SE5")
aadd(aArqUpd,"SED")
aadd(aArqUpd,"SR5")
aadd(aArqUpd,"SRA")
aadd(aArqUpd,"SRC")
aadd(aArqUpd,"SRO")
aadd(aArqUpd,"SRX")
aadd(aArqUpd,"SX5")
aadd(aArqUpd,"SA6")

cTxtLOG := Replicate("=",100)+CHR(13)+CHR(10)+CHR(13)+CHR(10)
cTxtLOG += STR0047 +DToC(Date())+" - "+Time()+CHR(13)+CHR(10)    //"Início - Instalação da Integração - "

While nI <= Len(aEmpsFils)
	aArea := GetArea()

	if !aEmpsFils[nI,1] .or. aEmpsFils[nI,2] == cEmpAnt
		nI++
		loop
	endif
	
	cEmpAnt := aEmpsFils[nI,2]
	
	//Fecha a empresa anterior
	If Select('SM0') > 0
	    RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	EndIF
	
	SM0->(dbGoto(aEmpsFils[nI,6]))
	RpcSetType(3) 
 	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	lMsFinalAuto := .F.
	
	dbSelecTArea("CTO")
	dbSelecTArea("CTT")
	dbSelecTArea("SA1")
	dbSelecTArea("SE1")
	dbSelecTArea("SE5")
	dbSelecTArea("SED")
	dbSelecTArea("SR5")
	dbSelecTArea("SRA")
	dbSelecTArea("SRC")
	dbSelecTArea("SRO")
	dbSelecTArea("SRX")
	dbSelecTArea("SX5")
	
	__SetX31Mode(.F.)
	//Atualiza as tabelas no Banco de Dados
	For nX := 1 To Len(aArqUpd)
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			(aArqUpd[nx])->(dbCloseArea())
		EndIf
		X31UpdTable(aArqUpd[nx])				
		If __GetX31Error()
			//Alert(__GetX31Trace())
			//Aviso(STR0012,STR0048+ aArqUpd[nx] + STR0049 ,{STR0050},2)  //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
			ClsInfoLog(STR0012,STR0048+ aArqUpd[nx] + STR0049,'1',__GetX31Trace())
		EndIf
	Next nX	
	
	aFiliais := {}
	lCountFil := 0
	lAllFils := .F.
	
	//Verifica se foram selecionadas todas as filiais da empresa em questao
	for nInd:=1 to len(aEmpsFils)
		if aEmpsFils[nInd][2] == SM0->M0_CODIGO
			lCountFil++
			if aEmpsFils[nInd][1]
				aAdd(aFiliais, SM0->M0_CODFIL)
			endif
		endif
	next nInd
	
	lAllFils := len(aFiliais) == lCountFil
	
	ClsInfoLog(STR0051+SM0->M0_CODIGO,'3')
	cMMProcTot := STR0051+SM0->M0_CODIGO  //"Processando empresa: "
	oMMProcTot:Refresh()
	
	if lCriaTab
		lCriaTab := .F. //Seta a variavel para "False" para nao executar novamente este bloco de comandos


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exibe interface para usuario digiar bancos de dados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lProsseg := PxCGetDB()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³--> 1o.) Efetua a Criacao de tabelas de Integracao                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		nContador := 1
		oReguaProc:Set(nContador)
		ClsInfoLog(STR0054,'3')
		cMMProcess := STR0054 //"Criando tabelas de Integração..."
		oMMProcess:Refresh()
		if lMSSQL //SQL Server
			PxCTblSQL()
		else  //ORACLE
			PxCTblORA()
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³--> 2o.) Efetua a Criacao/Atualizacao de campos adicionados nas tabelas de Integracao apos a implantacao no cliente (tipo AjustaSX) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lProsseg			
			nContador := 2
			oReguaProc:Set(nContador)
			cMMProcess := STR0058 //"Ajustando campos das tabelas de Integração..."
			ClsInfoLog(STR0058,'3')
			oMMProcess:Refresh()
			PxCNewCmp()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a versao retroagiu (tem campo de versao futura criado em versao velha ³
			//³Se tiver, entao dropa, para evitar erros dentro do Classis Net                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCChkCmpV()
		EndIf
	Endif
	
   // Popula a tabela de de/para de nacionalidade (INT_NACIONALIDADE)
   ClsIntNac()
	if lProsseg //Prossegue o processamento

		//Busca conexao com as bases de dados (Protheus e RM)
		lTopOk 	:= _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		
		if lTopOk //Somente continua o processamento se conseguiu buscar as conexoes das bases com o TOP			
			nContador := 2
			oReguaProc:Set(nContador)
			cMMProcess := STR0063  //"Efetuando Carga Inicial de Tabelas..."
			ClsInfoLog(STR0063,'3')
			oMMProcess:Refresh()
			
			// Alterna o TOP para o ambiente padrao
			TCSetConn( nAmbTOP )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³--> 1o.) Efetua Atualizacao de Dicionarios                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nContador := 3
			oReguaProc:Set(nContador)
			cMMProcess := STR0066 //"Atualizando Dicionários de Dados..."
			oMMProcess:Refresh()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa os dicionarios antes de executar a atualizacao        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCLimpSX()
			ClsInfoLog("Verificando integridade de dicionarios",'3')
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados SX3.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCAtuSX3()
			ClsInfoLog("Verificando dicionario SX3",'3')
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o parametro SX6³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCAtuSx6(SM0->M0_CODIGO, SM0->M0_CODFIL)
			ClsInfoLog("Verificando dicionario de parametros (SX6)",'3')
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consultas SXB ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCAtuSxB()
			ClsInfoLog("Verificando integridade de consultas padrao (SX6)",'3')
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui Registro na tabela SX5 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PxCAtuSx5()
			ClsInfoLog("Sincronizando Ttabela Generica (SX5)",'3')

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria as tabelas de Desconto Condicional³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            PxCDesCon()
            
   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabela de parametros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            ClsUpdParam()
   			ClsInfoLog("Sincronizando parametros SX6 com SGDB",'3')
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza um conjunto de verificacoes finais ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            PxCVerFin()
   			ClsInfoLog("Validando demais itens do dicionario de dados",'3')
			
			//Atualiza as tabelas no Banco de Dados
			For nX := 1 To Len(aArqUpd)
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					(aArqUpd[nx])->(dbCloseArea())
				EndIf
				X31UpdTable(aArqUpd[nx])				
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0012,STR0048+ aArqUpd[nx] + STR0049,{STR0050},2)
				EndIf
			Next nX
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³--> 2o.) Executa a criacao de procedures, triggers e functions UNICAS        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lExecuta
				ClsInfoLog("Iniciando processo de compilacao de TRIGGERS/PROCEDURES/FUNCTIONS",'3')
				lExecuta := .F. //Seta variavel para que este bloco seja executado apenas uma vez
				
				nContador := 5
				oReguaProc:Set(nContador)
				cMMProcess := STR0073 //"Criando Procedures Únicas..."
				ClsInfoLog(STR0073,'3')
				oMMProcess:Refresh()				
				
				if lMSSQL	
					PxCFnUnSQL() 
					PxCSPUnSQL() 
				else
					PxCFnUnORA() 
					PxCPkUnORA() //Criacao de PACKAGES UNICAS
					PxCSPUnORA()
				endif
							
				//Executa os scripts de ajuste na base da RM. (antigo script do manual)
				PxCScripts()
				
				//Realiza a limpeza da base, eliminando tabelas desnecessarias
				PxCDropUn()
				ClsInfoLog('Eliminando objetos antigos/obsoletos','3')

				//Criação de Triggers UNICAS				
				nContador := 6
				oReguaProc:Set(nContador)
				cMMProcess := STR0079 //"Criando Triggers Únicas..."
				oMMProcess:Refresh()
				ClsInfoLog(STR0079,'3')
				
				if lMSSQL	
					PxCTrUnSQL() 
				else
					PxCPkUnORA() //Criacao de PACKAGES UNICAS
					PxCTrUnORA()
				endif
			Endif
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³--> 3o.) Executa a criacao de procedures, triggers e functions p/ cada Empresa em questao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Criação de Functions para a Empresa em questao		
			nContador := 7
			oReguaProc:Set(nContador)
			cMMProcess := STR0080 +SM0->M0_CODIGO + "..."
			ClsInfoLog(STR0080 +SM0->M0_CODIGO,'3')
			oMMProcess:Refresh()
					
		
			//Criação de Procedures para a Empresa em questao		
			nContador := 8
			oReguaProc:Set(nContador)
			cMMProcess := STR0086 + SM0->M0_CODIGO+"..."
			ClsInfoLog(STR0086 +SM0->M0_CODIGO,'3')
			
			oMMProcess:Refresh()			
			nContador := 9
			oReguaProc:Set(nContador)
			cMMProcess := STR0090+SM0->M0_CODIGO+"..."
			oMMProcess:Refresh()
			ClsInfoLog(STR0090 +SM0->M0_CODIGO,'3')
			
			if lMSSQL	
				PxCTrSQL(SM0->M0_CODIGO, SM0->M0_CODFIL) 
			else
				PxCTrORA(SM0->M0_CODIGO, SM0->M0_CODFIL)
			endif
						
			//Realiza a limpeza da base, eliminando tabelas desnecessarias
			//Para cada empresa
			PxCDropEx(SM0->M0_CODIGO)
				
			//Efetua a carga inicial na tabela SA6 (BANCOS) do campo novo do Protheus.  
			//Efetua a criaçao dos novos motivos de baixa do sigafin no arquivo SIGAADV.MOT 
			PxCAtuBase()

			nCurrTot+=1
			oReguaTot:Set(nCurrTot)
    	Else
    		Exit
    	Endif
    Endif

    //RpcClearEnv()
	If Select('SM0') <= 0
		If !(lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	EndIf
	nI++ 
	
	TRB->(dbGoTop())
EndDo

Return .T.

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCMark
Efetua a marcacao da Empresa/Filial selecionada.    

@author  Alberto Deviciente
@version P10
@since 	 24/04/09
@return Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCMark()

if !empty(aEmpsFils[oListSM0:nAt,2])
	aEmpsFils[oListSM0:nAt,1] := !aEmpsFils[oListSM0:nAt,1]
	oListSM0:Refresh()
endif

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCVlPn1
Valida se pelo menos uma empresa foi selecionada.    

@author  Alberto Deviciente
@version P10
@since 	 24/04/09
@return  lValid
*/
//-------------------------------------------------------------------------------------
Static Function PxCVlPn1()
Local lRet := .T.
Local nCount 	:= 0

aEval( aEmpsFils, { |x| nCount += iif( x[1], 1, 0 ) } )

if nCount == 0 
	lRet := .F.
	MsgStop(STR0094) //"Pelo menos uma Empresa/Filial deve ser selecionada."
endif

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCCtrl
Ativa ou desativa objetos na tela.    

@author  Alberto Deviciente
@version P10
@since 	 24/04/09
@return  .T.
*/
//-------------------------------------------------------------------------------------
Static Function PxCCtrl(cProcess)
Local nI := 0
oSay1:LVISIBLECONTROL := .F.
oSay2:LVISIBLECONTROL := .F.
oReguaTot:LVISIBLECONTROL:=.F.
oReguaProc:LVISIBLECONTROL:=.F.
oMMProcess:LVISIBLECONTROL := .F.
oMMProcTot:LVISIBLECONTROL := .F.
oWizard:OBACK:LVISIBLE:=.F.
oWizard:OCANCEL:LVISIBLECONTROL:=.F.

//Remove a coluna de marcacao da MsSelect
//OBS: TRATAMENTO PALIATIVO PARA EXIBICAO CORRETA DAS LEGENDAS - SIGA3286. 
//SEM O CAMPO DE MARCACAO, LEGENDAS SAO OCULTAS.
oMark:oBrowse:aColumns[1]:bData := {|| }
oMark:oBrowse:aColumns[1]:nWidth := 4
oMark:oBrowse:aColumns[3]:bData := {|| }
oMark:oBrowse:aColumns[3]:nWidth := 4
oMark:oBrowse:Refresh()

If lSucess
	TSay():New( 100/*<nRow>*/, 007/*<nCol>*/, {|| STR0095 }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
Else
	MsgAlert(STR0176) //'Um ou mais itens apresentaram erros durante a execução. Consulte a lista de itens executados.'
	TSay():New( 100/*<nRow>*/, 007/*<nCol>*/, {|| STR0096}	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
EndIf

Return .T.

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCMkAll
Efetua a marcacao de todas as Empresas/Filiais.    

@author  Alberto Deviciente
@version P10
@since 	 07/04/09
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCMkAll()
Local nCont := 0

aEval( aEmpsFils, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == len(aEmpsFils)
	aEval( aEmpsFils, {|x| x[1] := .F.} )
else
	aEval( aEmpsFils, {|x| x[1] := .T.} )
endif

oListSM0:Refresh()

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCScripts
Executa os scripts de ajuste na base do CorporeRM. (Antigo "scripts" do manual da integracao)          

@author  Cesar A. Bianchi
@version P10
@since 	 04/09/09
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function PxCScripts()
Local cQuery 		:= ""
Local nAmbTop 		:= 0
Local nAmbClassis 	:= 0
Local cNewLin		:= chr(13) + chr(10)
Local lMSSQL 		:= "MSSQL" $ Upper(TCGetDB())

if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	//Seta a conexao com a base do Corpore
	TCSetConn(nAmbClassis)
	
	if lMsSql
		//Insere o campo TIPOFALTA na tabela SPLANOAULA
		if !ClsFieldPos('SPLANOAULA','TIPOFALTA')
			cQuery := " ALTER TABLE SPLANOAULA ADD TIPOFALTA VARCHAR(1) "
			ClsSqlApply("SPLANOAULA",cQuery,ALTTABLE,STR0098,STR0154 + "TIPOFALTA" + STR0152 + "SPLANOAULA")
		endif
		
		//Insere o registro INTPROTHEUS na SPARAM
		cQuery := " DELETE FROM SPARAM WHERE ID = 'INTPROTHEUS' "
		TcSqlExec(cQuery)
		TcSqlExec("COMMIT") 
		cQuery := " INSERT INTO SPARAM(CODCOLIGADA, CODTIPOCURSO, CODFILIAL, ID, TEXTO, INTEIRO, DESCRICAO,MEMO) "
		cQuery += " ( SELECT CODCOLIGADA, CODTIPOCURSO, CODFILIAL, 'INTPROTHEUS' AS ID, 'S' AS TEXTO, NULL AS INTEIRO, "
		cQuery += " NULL AS DESCRICAO, NULL AS MEMO FROM STIPOCURSOFILIAL ) "
		ClsSqlApply("SPARAM",cQuery,INSTABLE,STR0100,STR0101)

		//Executa o script de integracao		
		if !TcCanOpen('ZPARAMSINT')
			cQuery := " CREATE TABLE ZPARAMSINT "
			cQuery += cNewLin + " (  CODCOLIGADA          SMALLINT      NOT NULL,  " /* Código da Coligada */
			cQuery += cNewLin + "    SERVIDORINT          VARCHAR(80)   NULL,      " /* NOME DO SERVIDOR DO BD DE INTEGRACAO */
			cQuery += cNewLin + "    BANCODADOSINT        VARCHAR(80)   NULL,      " /* NOME DO BD DE INTEGRACAO */	
			cQuery += cNewLin + "    USUARIO              VARCHAR(80)   NULL,      " /* USUARIO DO BD DE INTEGRACAO */
			cQuery += cNewLin + "    SENHA                VARCHAR(150)  NULL,      " /* SENHA DO BD DE INTEGRACAO */
			cQuery += cNewLin + "    CONSTRAINT PK_ZPARAMSINT PRIMARY KEY (CODCOLIGADA) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZPARAMSINT",cQuery,TABLE)
		endif
		
		if !TcCanOpen('ZSERVICO')
			cQuery := " CREATE TABLE ZSERVICO "
			cQuery += cNewLin + " (  CODCOLIGADA          SMALLINT      NOT NULL,  " /* Código da Coligada */
			cQuery += cNewLin + "    CODSERVICO           VARCHAR(10)   NOT NULL,  "
			cQuery += cNewLin + "    IDNATUREZA           VARCHAR(10)   NULL, "
			cQuery += cNewLin + "    IDPREFIXO            VARCHAR(3)    NULL, "
			cQuery += cNewLin + "    FILIAL               varchar(2)    NULL, "
			cQuery += cNewLin + "    CODFILIAL            SMALLINT      NULL "
			cQuery += cNewLin + "    CONSTRAINT PK_ZSERVICO PRIMARY KEY (CODCOLIGADA, CODSERVICO) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSERVICO",cQuery,TABLE)
		endif
		
  		if !TcCanOpen('ZHABILITACAOFILIAL')
			cQuery := " CREATE TABLE ZHABILITACAOFILIAL "
			cQuery += cNewLin + " (  CODCOLIGADA          SMALLINT     	NOT NULL, " /* Código da Coligada */ 
			cQuery += cNewLin + "    IDHABILITACAOFILIAL  INT		  	NOT NULL, "
			cQuery += cNewLin + "    IDCLASSEVALOR        VARCHAR(9)   	NULL, "
			cQuery += cNewLin + "    IDITEMCONTABIL       VARCHAR(9)   	NULL, "
			cQuery += cNewLin + "    FILIAL               varchar(2)   	NULL, "
			cQuery += cNewLin + "    CODFILIAL            SMALLINT     	NULL "
			cQuery += cNewLin + "    CONSTRAINT PK_ZHABILITACAOFILIAL PRIMARY KEY (CODCOLIGADA, IDHABILITACAOFILIAL) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZHABILITACAOFILIAL",cQuery,TABLE)
		endif
				
		//Criação da tabela de lote, para geração da folha de pagamento
		if !TcCanOpen('ZSSIMULACAOPROTHEUS')
			cQuery := " CREATE TABLE ZSSIMULACAOPROTHEUS( "
			cQuery += cNewLin + " 	CODCOLIGADA DCODCOLIGADA NOT NULL,	 "
			cQuery += cNewLin + " 	CODLOTE varchar(20) NOT NULL, "
			cQuery += cNewLin + " 	CODFILIAL smallint NULL, "
			cQuery += cNewLin + " 	CODTIPOCURSO smallint NULL,	 "
			cQuery += cNewLin + " 	DESCLOTE varchar(120) NOT NULL, "
			cQuery += cNewLin + " 	DTGERACAO datetime NULL, "
			cQuery += cNewLin + " 	USUARIO varchar(20) NULL, "
			cQuery += cNewLin + " 	STATUS varchar(1) NULL, "
			cQuery += cNewLin + " 	DTINICIOAPURACAO datetime NULL, "
			cQuery += cNewLin + " 	DTFINALAPURACAO datetime NULL "
			cQuery += cNewLin + " 	CONSTRAINT PKZSSIMULACAOPROTHEUS PRIMARY KEY CLUSTERED "
			cQuery += cNewLin + " 	( "
			cQuery += cNewLin + " 		CODCOLIGADA ASC, "
			cQuery += cNewLin + " 		CODLOTE ASC "
			cQuery += cNewLin + " 	) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSSIMULACAOPROTHEUS",cQuery,TABLE,STR0102,STR0103)
		Endif

		//Criação da tabela de professor associado a folha de pagamento		
		if !TcCanOpen('ZSFPPROFESSOR')
			cQuery := cNewLin + " CREATE TABLE ZSFPPROFESSOR "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + " 	CODCOLIGADA DCODCOLIGADA NOT NULL, "
			cQuery += cNewLin + " 	CODLOTE varchar(20) NOT NULL, "
			cQuery += cNewLin + " 	CODPROF varchar(10) NOT NULL, "
			cQuery += cNewLin + " 	CODFILIAL smallint NULL, "
			cQuery += cNewLin + " 	CODTIPOCURSO smallint NULL,	"
			cQuery += cNewLin + " 	CODTITULACAO smallint NULL "
			cQuery += cNewLin + " 	"
			cQuery += cNewLin + " 	CONSTRAINT PKZSFPPROFESSOR PRIMARY KEY CLUSTERED  "
			cQuery += cNewLin + " 	( "
			cQuery += cNewLin + " 		CODCOLIGADA ASC, "
			cQuery += cNewLin + " 		CODLOTE ASC, "
			cQuery += cNewLin + " 		CODPROF ASC "
			cQuery += cNewLin + " 	) "
			cQuery += cNewLin + " )	 "
			cQuery += cNewLin + " 	 "		
			ClsSqlApply("ZSFPPROFESSOR",cQuery,TABLE,STR0104,STR0105)			
			
			cQuery := cNewLin + " ALTER TABLE ZSFPPROFESSOR ADD CONSTRAINT FKZSFPPROFESSOR_ZSSIMULACAOPROTHEUS "
			cQuery += cNewLin + " FOREIGN KEY(CODCOLIGADA, CODLOTE) "
			cQuery += cNewLin + " REFERENCES ZSSIMULACAOPROTHEUS(CODCOLIGADA, CODLOTE) "
			cQuery += cNewLin + "  "
			ClsSqlApply("ZSFPPROFESSOR",cQuery,ALTTABLE)
			
			cQuery := cNewLin + " ALTER TABLE ZSFPPROFESSOR ADD CONSTRAINT FKZSFPPROFESSOR_SPROFESSOR "
			cQuery += cNewLin + " FOREIGN KEY(CODCOLIGADA, CODPROF) "
			cQuery += cNewLin + " REFERENCES SPROFESSOR(CODCOLIGADA, CODPROF) "
			ClsSqlApply("ZSFPPROFESSOR",cQuery,ALTTABLE)
		endif
		
		// Criação da tabela com os detalhes do professor associado a folha de pagamento
		if !TcCanOpen('ZSLANCRH')
			cQuery := cNewLin + " CREATE TABLE ZSLANCRH "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + " 	CODCOLIGADA DCODCOLIGADA NOT NULL,	 "
			cQuery += cNewLin + " 	CODLOTE varchar(20) NOT NULL, "
			cQuery += cNewLin + " 	CODPROF varchar(10) NOT NULL, "
			cQuery += cNewLin + " 	IDLANCRH int NOT NULL, "
			cQuery += cNewLin + " 	CODFILIAL smallint NULL, "
			cQuery += cNewLin + " 	CODTIPOCURSO smallint NULL, "
			cQuery += cNewLin + " 	CODEVENTO varchar(4) NULL,	 "
			cQuery += cNewLin + " 	CODGRUPOATIVIDADE varchar(10) NULL,	 "
			cQuery += cNewLin + " 	IDATIVIDADE int NULL,	 "
			cQuery += cNewLin + " 	CODCCUSTO varchar(25) NULL, "
			cQuery += cNewLin + " 	QTDHORAS int NULL, "
			cQuery += cNewLin + " 	QTDAULASEMANAL int NULL, "
			cQuery += cNewLin + " 	VRHORA RMDVALOR4 NULL,	 "
			cQuery += cNewLin + " 	VRTOTAL RMDVALOR4 NULL,	 "
			cQuery += cNewLin + " 	IDCLASSEVALOR VARCHAR(9) NULL, "
			cQuery += cNewLin + " 	IDITEMCONTABIL VARCHAR(9) NULL, "
			cQuery += cNewLin + " 	TIPOFALTA  varchar(1) NULL, "
			cQuery += cNewLin + " 	TIPOATIVIDADE varchar(1) NULL     "
			cQuery += cNewLin + " 	 "
			cQuery += cNewLin + " 	CONSTRAINT PKZSLANCRH PRIMARY KEY CLUSTERED  "
			cQuery += cNewLin + " 	( "
			cQuery += cNewLin + " 		CODCOLIGADA ASC, "
			cQuery += cNewLin + " 		CODLOTE ASC, "
			cQuery += cNewLin + " 		CODPROF ASC, "
			cQuery += cNewLin + " 		IDLANCRH ASC "
			cQuery += cNewLin + " 	) "
			cQuery += cNewLin + " ) "
			cQuery += cNewLin + "  "
			ClsSqlApply("ZSLANCRH",cQuery,TABLE)
			
			cQuery := cNewLin + " ALTER TABLE ZSLANCRH ADD CONSTRAINT [FKZSLANCRH_ZSFPPROFESSOR]  "
			cQuery += cNewLin + " 	FOREIGN KEY(CODCOLIGADA, CODLOTE, CODPROF) "
			cQuery += cNewLin + " 	REFERENCES ZSFPPROFESSOR(CODCOLIGADA, CODLOTE, CODPROF) "
			ClsSqlApply("ZSLANCRH",cQuery,ALTTABLE,STR0106,STR0107)
		endif
		
		//Criação da tabela de de integração do professor associado a folha de pagamento
		if !TcCanOpen('ZSINT_TAREFA')
			cQuery := cNewLin + " CREATE TABLE ZSINT_TAREFA "
			cQuery += cNewLin + " (		 "
			cQuery += cNewLin + " 	CODCOLIGADA SMALLINT NOT NULL,	 "
			cQuery += cNewLin + " 	IDLANCRH INT NOT NULL, "
			cQuery += cNewLin + " 	CODPROF VARCHAR(10) NOT NULL, "
			cQuery += cNewLin + " 	CODLOTE VARCHAR(20) NOT NULL,	 "
			cQuery += cNewLin + " 	CODFILIAL VARCHAR(2) NULL,     "
			cQuery += cNewLin + " 	CODTIPOCURSO SMALLINT NULL, "
			cQuery += cNewLin + " 	TITULACAO VARCHAR(2) NULL, "
			cQuery += cNewLin + " 	CCUSTO VARCHAR(25) NULL, "
			cQuery += cNewLin + " 	ITEMCONTABIL VARCHAR(9) NULL, "
			cQuery += cNewLin + " 	CLASSEVALOR VARCHAR(9) NULL, "
			cQuery += cNewLin + " 	DATAINI DATETIME NULL, "
			cQuery += cNewLin + " 	DATAFIM DATETIME NULL, "
			cQuery += cNewLin + " 	AULASEMANA NUMERIC(15,2) NULL,	 "
			cQuery += cNewLin + " 	QTDNOT NUMERIC(15,2) NULL,	 "
			cQuery += cNewLin + " 	VALORFIXO NUMERIC(15,2) NULL, "
			cQuery += cNewLin + " 	QTDHORA NUMERIC(15,2) NULL, "
			cQuery += cNewLin + " 	CODGRUPOATIV VARCHAR(10) NULL, "
			cQuery += cNewLin + " 	IDATIVIDADE INT NULL,	 "
			cQuery += cNewLin + " 	TIPOFALTA  VARCHAR(1) NULL, "
			cQuery += cNewLin + " 	QTDFALTA NUMERIC(9,2) NULL, "
			cQuery += cNewLin + " 	TIPOTAREFA VARCHAR(1) NULL, "
			cQuery += cNewLin + " 	TIPOATIVIDADE VARCHAR(1) NULL,	 "
			cQuery += cNewLin + " 	DATAGRAVA DATETIME NULL, "
			cQuery += cNewLin + " 	HORAGRAVA VARCHAR(8) NULL, "
			cQuery += cNewLin + " 	USUGRAVA VARCHAR(30) NULL, "
			cQuery += cNewLin + " 	STATUSIMPORT VARCHAR(1) NULL, "
			cQuery += cNewLin + " 	ROTIMPORT VARCHAR(6) NULL, "
			cQuery += cNewLin + " 	ROTGRAVA VARCHAR(6) NULL, "
			cQuery += cNewLin + " 	OBSIMPORT VARCHAR(250) NULL, "
			cQuery += cNewLin + " 	PROCIMPORT VARCHAR(1) NULL "
			cQuery += cNewLin + " 	 "
			cQuery += cNewLin + " 	CONSTRAINT PKZSINT_TAREFA PRIMARY KEY CLUSTERED  "
			cQuery += cNewLin + " 	( "
			cQuery += cNewLin + " 		CODCOLIGADA ASC, "
			cQuery += cNewLin + " 		IDLANCRH ASC "
			cQuery += cNewLin + " 	) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSLANCRH",cQuery,TABLE,STR0108,STR0109)
		endif
		
		//Executa o script de Processo Seletivo
		if !TcCanOpen('ZPROCESSOSELETIVO')
			cQuery := " CREATE TABLE [dbo].[ZPROCESSOSELETIVO]( "    ç
			cQuery += cNewLin + " 	[CODCOLIGADA] [smallint] NOT NULL, "
			cQuery += cNewLin + " 	[IDPROCSEL] [int] NOT NULL, "
			cQuery += cNewLin + " 	[IDCLASSEVALOR] [varchar](9) NULL, "
			cQuery += cNewLin + " 	[IDITEMCONTABIL] [varchar](9) NULL, "
			cQuery += cNewLin + " 	[IDNATUREZA] [varchar](10) NULL, "
			cQuery += cNewLin + " 	[IDPREFIXO] [varchar](3) NULL, "
			cQuery += cNewLin + " 	[FILIAL] [varchar](2) NULL, "
			cQuery += cNewLin + " 	[CODFILIAL] [smallint] NULL, "
			cQuery += cNewLin + "  CONSTRAINT [PK_ZPROCESSOSELETIVO] PRIMARY KEY CLUSTERED  "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + " 	[CODCOLIGADA] ASC, "
			cQuery += cNewLin + " 	[IDPROCSEL] ASC "
			cQuery += cNewLin + " )ON [PRIMARY] "
			cQuery += cNewLin + " ) ON [PRIMARY] "
			ClsSqlApply("ZPROCESSOSELETIVO",cQuery,TABLE)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere o campo NOSSONUMERO na FLANCOMPL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !ClsFieldPos("FLANCOMPL","NOSSONUMERO")
			cQuery := " ALTER TABLE FLANCOMPL ADD NOSSONUMERO VARCHAR(50) "
			ClsSqlApply("ZPROCESSOSELETIVO",cQuery,ALTTABLE,STR0137,STR0136)
		Endif
	Else
		//Insere o campo TIPOFALTA na tabela SPLANOAULA
		cQuery := "SELECT COUNT(*) QTD "
		cQuery += "  FROM ALL_TAB_COLUMNS"
		cQuery += " WHERE COLUMN_NAME = 'TIPOFALTA'"
		cQuery += "   AND TABLE_NAME = 'SPLANOAULA'"	 
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TCQ",.F.,.T.)	
		If TCQ->QTD == 0
			cQuery := " ALTER TABLE SPLANOAULA ADD TIPOFALTA VARCHAR(1); "
			cQuery += cNewLin + "COMMIT WORK;"  
			ClsSqlApply("SPLANOAULA",cQuery,ALTTABLE,STR0112,STR0113)
		Endif
	   
		//Insere o registro INTPROTHEUS na SPARAM
		cQuery := " DELETE FROM SPARAM WHERE ID = 'INTPROTHEUS' "
		TcSqlExec(cQuery)
		TcSqlExec("COMMIT") 
		cQuery := " INSERT INTO SPARAM(CODCOLIGADA, CODTIPOCURSO, CODFILIAL, ID, TEXTO, INTEIRO, DESCRICAO,MEMO) "
		cQuery += cNewLin + " ( SELECT CODCOLIGADA, CODTIPOCURSO, CODFILIAL, 'INTPROTHEUS' AS ID, 'S' AS TEXTO, "
		cQuery += cNewLin + " NULL AS INTEIRO, NULL AS DESCRICAO, NULL AS MEMO FROM STIPOCURSOFILIAL )"
		ClsSqlApply("SPARAM",cQuery,INSTABLE,STR0102,STR0101)

		//Executa o script de integracao		
		if !TcCanOpen('ZPARAMSINT')
			cQuery := " CREATE TABLE ZPARAMSINT "
			cQuery += cNewLin + " (CODCOLIGADA   NUMBER(2) NOT NULL, "     /* Código da Coligada */
			cQuery += cNewLin + "  SERVIDORINT   VARCHAR2(80)  NULL, "     /* NOME DO SERVIDOR DO BD DE INTEGRACAO */ 
			cQuery += cNewLin + "  BANCODADOSINT VARCHAR2(80)  NULL, "     /* NOME DO BD DE INTEGRACAO */			
			cQuery += cNewLin + "  USUARIO       VARCHAR2(80)  NULL, "     /* USUARIO DO BD DE INTEGRACAO */
			cQuery += cNewLin + "  SENHA         VARCHAR2(150)  NULL,"     /* SENHA DO BD DE INTEGRACAO */	
			cQuery += cNewLin + "  CONSTRAINT ZPARAMSINT_PK PRIMARY KEY (CODCOLIGADA)"
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZPARAMSINT",cQuery,TABLE)
			
        endif
		if !TcCanOpen('ZSERVICO')
			cQuery := " CREATE TABLE ZSERVICO "
			cQuery += cNewLin + " (  CODCOLIGADA          NUMBER(2)      NOT NULL,  "       /* Código da Coligada */
			cQuery += cNewLin + "    CODSERVICO           VARCHAR2(10)   NOT NULL,  "
			cQuery += cNewLin + "    IDNATUREZA           VARCHAR2(10)   NULL,      "
			cQuery += cNewLin + "    IDPREFIXO            VARCHAR2(3)    NULL, 		"	
			cQuery += cNewLin + "    FILIAL               varchar2(2)    NULL,   	"    
			cQuery += cNewLin + "    CODFILIAL            NUMBER(2)      NULL, 		"	
			cQuery += cNewLin + "    CONSTRAINT ZSERVICO_PK PRIMARY KEY (CODCOLIGADA, CODSERVICO) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSERVICO",cQuery,TABLE)
		endif
		if !TcCanOpen('ZHABILITACAOFILIAL')
			cQuery := " CREATE TABLE ZHABILITACAOFILIAL "
			cQuery += cNewLin + " (  CODCOLIGADA          NUMBER(2)      NOT NULL, "         /* Código da Coligada */
			cQuery += cNewLin + "    IDHABILITACAOFILIAL  NUMBER(4)      NOT NULL, " 
			cQuery += cNewLin + "    IDCLASSEVALOR        VARCHAR2(9)    NULL, "     
			cQuery += cNewLin + "    IDITEMCONTABIL       VARCHAR2(9)    NULL, "
			cQuery += cNewLin + "    FILIAL               varchar2(2)    NULL, "      
			cQuery += cNewLin + "    CODFILIAL            NUMBER(2)      NULL, "
			cQuery += cNewLin + "    CONSTRAINT ZHABILITACAOFILIAL_PK PRIMARY KEY (CODCOLIGADA, IDHABILITACAOFILIAL) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZHABILITACAOFILIAL",cQuery,TABLE)
		endif

		//Criação da tabela de lote, para geração da folha de pagamento
		If !TcCanOpen('ZSSIMULACAOPROTHEUS')
			cQuery := " CREATE TABLE ZSSIMULACAOPROTHEUS "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + "   CODCOLIGADA NUMBER(5,0) CHECK (CODCOLIGADA >= 0) NOT NULL, "
			cQuery += cNewLin + "   CODLOTE VARCHAR2(20)  NOT NULL, "
			cQuery += cNewLin + "   CODFILIAL NUMBER(5,0)  , "
			cQuery += cNewLin + "   CODTIPOCURSO NUMBER(5,0)  , "
			cQuery += cNewLin + "   DESCLOTE VARCHAR2(120)  NOT NULL, "
			cQuery += cNewLin + "   DTGERACAO DATE  , "
			cQuery += cNewLin + "   USUARIO VARCHAR2(20)  , "
			cQuery += cNewLin + "   STATUS VARCHAR2(1)  , "
			cQuery += cNewLin + "   DTINICIOAPURACAO DATE  , "
			cQuery += cNewLin + "   DTFINALAPURACAO DATE  , "
			cQuery += cNewLin + "   CONSTRAINT PKZSSIMULACAOPROTHEUS PRIMARY KEY( CODCOLIGADA,CODLOTE ) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSSIMULACAOPROTHEUS",cQuery,TABLE)
        Endif

		//Criação da tabela de professor associado a folha de pagamento
		if !TcCanOpen('ZSFPPROFESSOR')
			cQuery := " CREATE TABLE ZSFPPROFESSOR "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + "   CODCOLIGADA NUMBER(5,0) CHECK (CODCOLIGADA >= 0) NOT NULL, "
			cQuery += cNewLin + "   CODLOTE VARCHAR2(20)  NOT NULL, "
			cQuery += cNewLin + "   CODPROF VARCHAR2(10)  NOT NULL, "
			cQuery += cNewLin + "   CODFILIAL NUMBER(5,0)  , "
			cQuery += cNewLin + "   CODTIPOCURSO NUMBER(5,0)  , "
			cQuery += cNewLin + "   CODTITULACAO NUMBER(5,0)  , "
			cQuery += cNewLin + "   CONSTRAINT PKZSFPPROFESSOR PRIMARY KEY( CODCOLIGADA,CODLOTE,CODPROF ) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSFPPROFESSOR",cQuery,TABLE)

			cQuery := cNewLin + " ALTER TABLE ZSFPPROFESSOR "
			cQuery += cNewLin + "    ADD CONSTRAINT FKZSFPPROFESSOR_ZSSIMULACAO FOREIGN KEY( CODCOLIGADA,CODLOTE ) REFERENCES ZSSIMULACAOPROTHEUS (CODCOLIGADA,CODLOTE) "
			ClsSqlApply("ZSFPPROFESSOR",cQuery,TABLE)

			cQuery := cNewLin + " ALTER TABLE ZSFPPROFESSOR "
			cQuery += cNewLin + "  ADD CONSTRAINT FKZSFPPROFESSOR_SPROFESSOR FOREIGN KEY( CODCOLIGADA,CODPROF ) REFERENCES SPROFESSOR (CODCOLIGADA,CODPROF) "
			ClsSqlApply("ZSFPPROFESSOR",cQuery,TABLE,STR0104,STR0105)
		endif
	
		//Criação da tabela com os detalhes do professor associado a folha de pagamento
		If !TcCanOpen('ZSLANCRH')
			cQuery := " CREATE TABLE ZSLANCRH "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + "   CODCOLIGADA NUMBER(5,0) CHECK (CODCOLIGADA >= 0) NOT NULL, "
			cQuery += cNewLin + "   CODLOTE VARCHAR2(20)  NOT NULL, "
			cQuery += cNewLin + "   CODPROF VARCHAR2(10)  NOT NULL, "
			cQuery += cNewLin + "   IDLANCRH NUMBER(10,0)  NOT NULL, "
			cQuery += cNewLin + "   CODFILIAL NUMBER(5,0)  , "
			cQuery += cNewLin + "   CODTIPOCURSO NUMBER(5,0)  , "
			cQuery += cNewLin + "   CODEVENTO VARCHAR2(4)  , "
			cQuery += cNewLin + "   CODGRUPOATIVIDADE VARCHAR2(10)  , "
			cQuery += cNewLin + "   IDATIVIDADE NUMBER(10,0)  , "
			cQuery += cNewLin + "   CODCCUSTO VARCHAR2(25)  , "
			cQuery += cNewLin + "   QTDHORAS NUMBER(10,0)  , "
			cQuery += cNewLin + "   QTDAULASEMANAL NUMBER(10,0)  , "
			cQuery += cNewLin + "   VRHORA number(15,4) null  , "
			cQuery += cNewLin + "   VRTOTAL number(15,4) null  , "
			cQuery += cNewLin + "   IDCLASSEVALOR VARCHAR2(9)  , "
			cQuery += cNewLin + "   IDITEMCONTABIL VARCHAR2(9)  , "
			cQuery += cNewLin + "   TIPOFALTA VARCHAR2(1)  , "
			cQuery += cNewLin + "   TIPOATIVIDADE VARCHAR2(1)  , "
			cQuery += cNewLin + "   CONSTRAINT PKZSLANCRH PRIMARY KEY( CODCOLIGADA,CODLOTE,CODPROF,IDLANCRH ) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSLANCRH",cQuery,TABLE)

			cQuery := " ALTER TABLE ZSLANCRH "
			cQuery += cNewLin + "    ADD CONSTRAINT FKZSLANCRH_ZSFPPROFESSOR FOREIGN KEY( CODCOLIGADA,CODLOTE,CODPROF ) REFERENCES ZSFPPROFESSOR (CODCOLIGADA,CODLOTE,CODPROF); "
			ClsSqlApply("ZSLANCRH",cQuery,ALTTABLE)
		Endif

		//Criação da tabela de de integração do professor associado a folha de pagamento
		if !TcCanOpen('ZSINT_TAREFA')
			cQuery := " CREATE TABLE ZSINT_TAREFA "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + "   CODCOLIGADA NUMBER(5,0) CHECK (CODCOLIGADA >= 0) NOT NULL, "
			cQuery += cNewLin + "   IDLANCRH NUMBER(10,0)  NOT NULL, "
			cQuery += cNewLin + "   CODPROF VARCHAR2(10)  NOT NULL, "
			cQuery += cNewLin + "   CODLOTE VARCHAR2(20)  NOT NULL, "
			cQuery += cNewLin + "   CODFILIAL VARCHAR2(2)  , "
			cQuery += cNewLin + "   CODTIPOCURSO NUMBER(5,0)  , "
			cQuery += cNewLin + "   TITULACAO VARCHAR2(2)  , "
			cQuery += cNewLin + "   CCUSTO VARCHAR2(25)  , "
			cQuery += cNewLin + "   ITEMCONTABIL VARCHAR2(9)  , "
			cQuery += cNewLin + "   CLASSEVALOR VARCHAR2(9)  , "
			cQuery += cNewLin + "   DATAINI DATE  , "
			cQuery += cNewLin + "   DATAFIM DATE  , "
			cQuery += cNewLin + "   AULASEMANA NUMBER(15,2)  , "
			cQuery += cNewLin + "   QTDNOT NUMBER(15,2)  , "
			cQuery += cNewLin + "   VALORFIXO NUMBER(15,2)  , "
			cQuery += cNewLin + "   QTDHORA NUMBER(15,2)  , "
			cQuery += cNewLin + "   CODGRUPOATIV VARCHAR2(10)  , "
			cQuery += cNewLin + "   IDATIVIDADE NUMBER(10,0)  , "
			cQuery += cNewLin + "   TIPOFALTA VARCHAR2(1)  , "
			cQuery += cNewLin + "   QTDFALTA NUMBER(9,2)  , "
			cQuery += cNewLin + "   TIPOTAREFA VARCHAR2(1)  , "
			cQuery += cNewLin + "   TIPOATIVIDADE VARCHAR2(1)  , "
			cQuery += cNewLin + "   DATAGRAVA DATE  , "
			cQuery += cNewLin + "   HORAGRAVA VARCHAR2(8)  , "
			cQuery += cNewLin + "   USUGRAVA VARCHAR2(30)  , "
			cQuery += cNewLin + "   STATUSIMPORT VARCHAR2(1)  , "
			cQuery += cNewLin + "   ROTIMPORT VARCHAR2(6)  , "
			cQuery += cNewLin + "   ROTGRAVA VARCHAR2(6)  , "
			cQuery += cNewLin + "   OBSIMPORT VARCHAR2(250)  , "
			cQuery += cNewLin + "   PROCIMPORT VARCHAR2(1)  , "
			cQuery += cNewLin + "   CONSTRAINT PKZSINT_TAREFA PRIMARY KEY( CODCOLIGADA,IDLANCRH ) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZSINT_TAREFA",cQuery,TABLE)
		endif
		
		//Executa o script de Processo Seletivo
		if !TcCanOpen('ZPROCESSOSELETIVO')
			cQuery := " CREATE TABLE ZPROCESSOSELETIVO "
			cQuery += cNewLin + " ( "
			cQuery += cNewLin + "   CODCOLIGADA NUMBER(5,0)  NOT NULL, "
			cQuery += cNewLin + "   IDPROCSEL NUMBER(10,0)  NOT NULL, "
			cQuery += cNewLin + "   IDCLASSEVALOR VARCHAR2(9)  , "
			cQuery += cNewLin + "   IDITEMCONTABIL VARCHAR2(9)  , "
			cQuery += cNewLin + "   IDNATUREZA VARCHAR2(10)  , "
			cQuery += cNewLin + "   IDPREFIXO VARCHAR2(3)  , "
			cQuery += cNewLin + "   FILIAL VARCHAR2(2)  , "
			cQuery += cNewLin + "   CODFILIAL NUMBER(5,0)  , "
			cQuery += cNewLin + "   CONSTRAINT PK_ZPROCESSOSELETIVO PRIMARY KEY( CODCOLIGADA,IDPROCSEL ) "
			cQuery += cNewLin + " ) "
			ClsSqlApply("ZPROCESSOSELETIVO",cQuery,TABLE)
		endif
	endif
endif  

//Seta a conexao com a base do Protheus
TCSetConn(nAmbTOP)

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCOraVer
Retorna TRUE se Oracle eh 11g, Retorna FALSE se Oracle eh 10g

@author  Cesar A. Bianchi
@version P10
@since 	 27/07/10
@return  lRet
*/
//-------------------------------------------------------------------------------------

Function PxCOraVer()
Local lRet 	 := .F.
Local cQuery := ""

cQuery := "SELECT BANNER FROM v$version WHERE BANNER LIKE 'Oracle%11g%'"
iif(Select('VER')>0,VER->(dbCloseArea()),Nil)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"VER",.F.,.T.)
If VER->(!Eof()) .and.!Empty(VER->BANNER)
	lRet := .T.
EndIf
VER->(dbCloseArea())

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UpF11PreOr
Executa a funcao que prepara o ambiente Oracle. Copia o executavel de criptografia    

@author  Cesar A. Bianchi
@version P10
@since 	 26/08/10
@return  lRet
*/
//-------------------------------------------------------------------------------------
Function UpF11PreOr()

If !lMsSql .and. !IsSrvUnix() .and. !ClsIsDev()
 	//Se for Oracle, entao realiza a copia do WRAP.EXE para o diretorio temporario
 	//Seta o path de destino do wrap na variavel cPathWrap para criptografar as procedures futuramente
 	MsgRun(STR0135,STR0134,{|| cPathWrap := UpF12PrepW() }) //"Preparando ambiente Oracle..."
EndIf

Return .T.

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCVerFin
Realiza um conjunto de verificacoes finais, de forma a alertar o usuario caso existam 
inconsistencias que exigem intervencao do mesmo   

@author  Cesar A. Bianchi
@version P10
@since 	 24/02/11
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function PxCVerFin()
Local aArea 	:= getArea()
Local lTudoOk	:= .T.
Local cAlert	:= ""
Local cPulaLin	:= chr(13) + chr(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo parcela esta com tamanho superior a 1³
//³eh obrigatorio tamanho 2 ou superior, conforme BT        ³
//³1 - Verifica no Grupo de Campos.							³
//³2 - Verifica no Dicionario SX3							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SXG')
SXG->(dbSetOrder(1))
If SXG->(dbSeek("011")) .and. SXG->XG_SIZE <= 1
	cAlert := STR0143 + cPulaLin
	cAlert += "          " + STR0146 + cPulaLin
	cAlert += STR0144 + cPulaLin
	cAlert += "          " + STR0145 + cPulaLin
	cAlert += cPulaLin
	lTudoOk := .F.
EndIf
dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If lTudoOk .and. SX3->(dbSeek('E1_PARCELA')) .and. SX3->X3_TAMANHO <= 1 
	cAlert := STR0143 + cPulaLin
	cAlert += "          " + STR0147 + cPulaLin
	cAlert += STR0144 + cPulaLin
	cAlert += "          " + STR0145 + cPulaLin
	cAlert += cPulaLin
	lTudoOk := .F.
EndIf

/*IMPLEMENTAR AQUI AS DEMAIS VERIFICACOES FINAIS*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe o alerta para o usuario ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTudoOk
	Aviso(STR0148,cAlert,{'Ok'})
EndIF

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------------------------
/*{Protheus.doc} ClsUpdParam
Realiza a sincronizacao da tabela INT_PARAM com os parametros SX6 necessarios

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 16/08/2011
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function ClsUpdParam()
Local cQuery 	:= ""
Local aArea  	:= getArea()
Local aParams	:= {}
Local nI 		:= 0
Local cAlias 	:= getNextAlias()
Local aInsere	:= {}

CursorWait() 
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³       ***  Carrega lista de parametros ***            ³
//³OBS: NOVOS PARAMETROS DEVEM SER APENAS ADICIONADOS AQUI³
//³ AUTOMATICAMENTE SERAO EXIBIDOS NA TELA DE PARAMETROS  ³
//³                 DE INTEGRACAO						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aParams,{"MV_RMCLATX"	,GetNewPar("MV_RMCLATX",.F.)	,'Controle Impostos'	,'UPDATE'	,Valtype(GetNewPar("MV_RMCLATX",.F.))		})
aAdd(aParams,{"MV_ALIQISS"	,GetNewPar("MV_ALIQISS",0)		,'Aliq de ISS'		,'IMPOSTO'	,Valtype(GetNewPar("MV_ALIQISS",0))		})
aAdd(aParams,{"MV_VL10925"	,GetNewPar("MV_VL10925",5000)	,'Min Ret. PCC'		,'IMPOSTO'	,Valtype(GetNewPar("MV_VL10925",5000))		})
aAdd(aParams,{"MV_VLRETIN"	,GetNewPar("MV_VLRETIN",0)		,'Min Ret. INSS'		,'IMPOSTO'	,Valtype(GetNewPar("MV_VLRETIN",0))		})
aAdd(aParams,{"MV_VLRETIR"	,GetNewPar("MV_VLRETIR",0)		,'Min Ret. IRRF'		,'IMPOSTO'	,Valtype(GetNewPar("MV_VLRETIR",0))		})
aAdd(aParams,{"MV_DESCISS"	,GetNewPar("MV_DESCISS",.F.)	,'ISS Desc. Titulo'	,'IMPOSTO'	,Valtype(GetNewPar("MV_DESCISS",.F.))		})
aAdd(aParams,{"MV_VENCISS"	,GetNewPar("MV_VENCISS","E")	,'Venc. ISS'			,'IMPOSTO'	,Valtype(GetNewPar("MV_VENCISS","E"))		})
aAdd(aParams,{"MV_DIAISS"	,GetNewPar("MV_DIAISS",10)		,'Dia. ISS'			,'IMPOSTO'	,Valtype(GetNewPar("MV_DIAISS",10))		})
aAdd(aParams,{"MV_COMPEMP"	,GetNewPar("MV_COMPEMP",.F.)	,'Cliente comp'		,'UPDATE'	,Valtype(GetNewPar("MV_COMPEMP",.F.))		})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria ou Atualiza os parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TcCanOpen("INT_PARAM")
	For nI := 1 to len(aParams)
		//Converte o conteudo do parametro para String caso seja numerico.
		If aParams[nI,5] == "N"
			aParams[nI,2] := alltrim(str(aParams[nI,2]))
		ElseIf aParams[nI,5] == "L"
			aParams[nI,2] := iif(aParams[nI,2],".T.",".F.")
		EndIf
		
		//Consulta o registro referente ao parametro posicionado no array
		cQuery := "SELECT COUNT(*) TOTAL FROM INT_PARAM "
		cQuery += " WHERE PAR_EMP = '" + alltrim(SM0->M0_CODIGO) + "' "
		cQuery += " AND PAR_NOME = '" + aParams[nI,1] + "' "
		iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
		
		If (cAlias)->TOTAL > 0
			//Atualiza o registro
			cQuery := "UPDATE INT_PARAM SET PAR_CONTENT = '" + aParams[nI,2] + "' " 
			cQuery += " WHERE PAR_EMP = '" + alltrim(SM0->M0_CODIGO) + "' "
			cQuery += " AND PAR_NOME = '" + aParams[nI,1] + "' "
			If TcSqlExec(cQuery)<0
				UserException(TcSqlError())
			Else
			    TcSqlExec("COMMIT")
			EndIf
		Else
			//Cria o registro
			aInsere := {}
			aAdd(aInsere,{"PAR_EMP"			, "'" + alltrim(SM0->M0_CODIGO)	 + "'"	})
			aAdd(aInsere,{"PAR_NOME"			, "'" + aParams[nI,1] + "'"				})
			aAdd(aInsere,{"PAR_CONTENT"		, "'" + aParams[nI,2] + "'"				})
			aAdd(aInsere,{"PAR_DESCRICAO"	, "'" + aParams[nI,3] + "'"				})
			aAdd(aInsere,{"PAR_TIPO"			, "'" + aParams[nI,4] + "'"				})
			aAdd(aInsere,{"PAR_VALTYPE"		, "'" + aParams[nI,5] + "'"				})
			cQuery := ClsQryIns(aInsere,"INT_PARAM")
			If TcSqlExec(cQuery)<0
				UserException(TcSqlError())
			Else
			    TcSqlExec("COMMIT")
			EndIf			
		EndIf
		iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	Next nI
EndIf
CursorArrow()

RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} ClsFirstTbl
Cria a tabela INT_ALIASBD antes que todas as outras. 

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 02/02/2012
@return  Nil
*/
//-------------------------------------------------------------------------------------
Static Function ClsFirstTbl()
Local lOra11g	:= .F.

//Cria a tabela INT_ALIASBD na base de dados do Protheus
if lMSSQL //SQL
	cSQL := " IF NOT EXISTS (SELECT * FROM dbo.sysobjects WHERE id = OBJECT_ID(N'[dbo].[INT_ALIASBD]') AND OBJECTPROPERTY(id, N'IsUserTable') = 1)"
	cSQL += Chr(10) + " BEGIN "
	cSQL += Chr(10) + " CREATE TABLE [dbo].[INT_ALIASBD]( "
	cSQL += Chr(10) + " 	[INT_ALIAS] [varchar](30) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[INT_SISTEMA] [varchar](2) COLLATE Latin1_General_CI_AS NOT NULL,"
	cSQL += Chr(10) + " 	[INT_ID] [int] IDENTITY(1,1) NOT NULL, "
	cSQL += Chr(10) + "		[INT_DBLINK] [varchar](200), "
	cSQL += Chr(10) + "		[INT_USER] [varchar](30), "
	cSQL += Chr(10) + "		[INT_PASS] [varchar](30), "
	cSQL += Chr(10) + "		[INT_HOST] [varchar](50), "
	cSQL += Chr(10) + "		[INT_LINKSTATUS] [int] "
	cSQL += Chr(10) + " ) ON [PRIMARY] "
	cSQL += Chr(10) + " END "
	ClsSqlApply("INT_ALIASBD",cSQL,TABLE)	

else //ORACLE
	//Verifica qual versao do oracle
	lOra11g	:= PxCOraVer()
	
	If !TCCanOpen("INT_ALIASBD")
		cSQL := "create table INT_ALIASBD"
		cSQL += Chr(10) + "("
		cSQL += Chr(10) + "  INT_ALIAS   VARCHAR2(30),"
		cSQL += Chr(10) + "  INT_SISTEMA VARCHAR2(2),"
		cSQL += Chr(10) + "  INT_ID      NUMBER(10) not null,"
		cSQL += Chr(10) + "  INT_DBLINK  VARCHAR2(200),"	
		cSQL += Chr(10) + "  INT_USER 	VARCHAR2(30), "
		cSQL += Chr(10) + "  INT_PASS 	VARCHAR2(30), "
		cSQL += Chr(10) + "  INT_HOST 	VARCHAR2(50), "		
		cSQL += Chr(10) + "  INT_LINKSTATUS NUMBER(2), "
		cSQL += Chr(10) + "	 CONSTRAINT PK_INT_ALIASBD PRIMARY key (INT_ID)"
		cSQL += Chr(10) + ")"
		ClsSqlApply("INT_ALIASBD",cSQL,TABLE)		
		
		/* Criando coluna AutoNumber para a tabela INT_ALIASBD */
		cSQL := "create sequence INT_ALIASBD_seq"
		ClsSqlApply("INT_ALIASBD",cSQL,SEQ)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a trigger se auto-incremento (SEQUENCE)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TcCanOpen('INT_ALIASBD')
		cSQL := "CREATE OR REPLACE TRIGGER INT_ALIASBD"
		cSQL += Chr(10) + "BEFORE "
		cSQL += Chr(10) + "INSERT"
		cSQL += Chr(10) + "ON INT_ALIASBD"
		cSQL += Chr(10) + "REFERENCING OLD AS OLD NEW AS NEW"
		cSQL += Chr(10) + "FOR EACH ROW "
		cSQL += Chr(10) + "begin"
		If lOra11g
			cSQL += Chr(10) + "		:new.INT_ID:=INT_ALIASBD_seq.nextval;"
		else
			cSQL += Chr(10) + "		select INT_ALIASBD_seq.nextval"
			cSQL += Chr(10) + "		into :new.INT_ID from dual;"
		EndIF
		cSQL += Chr(10) + "END;"
	   	ClsSqlApply("INT_ALIASBD",cSQL,SEQ)
	EndIf
Endif

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} ClsInfoLog
Grava um log simples de informacao apenas (um novo registro na TRB)

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 04/02/2012
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function ClsInfoLog(cMensagem,cTipo,cErr)
Default cTipo := PROC_INFO
Default cErr := 'Mensage Information'

If Select('TRB') <= 0
	UpdF11TRB()
EndIF
nCod++

RecLock('TRB',.T.)
TRB->TRB_EMP	:= SM0->M0_CODIGO
TRB->TRB_FIL	:= SM0->M0_CODFIL
TRB->TRB_STATUS	:= cTipo
TRB->TRB_OBJ	:= '*'
TRB->TRB_OPER	:= 'INFO'
TRB->TRB_MSGLOG	:= alltrim(cMensagem)
TRB->TRB_SCRIPT	:= ClsEncData('Mensage Information','E')
TRB->TRB_SQLERR	:= ClsEncData(alltrim(cErr),'E')
TRB->TRB_COD	:= Replicate("0",6-len(alltrim(str(nCod)))) + alltrim(str(nCod))
TRB->TRB_DATA	:= Date()
TRB->TRB_HORA	:= Time()
TRB->TRB_SQLVRS := alltrim(TCGetDB()) 
TRB->TRB_INTVRS := ClsGetBraUpd()

TRB->(dbSetOrder(1))
TRB->(dbSetIndex(cIndTRB1 + OrdBagExt()) )
iif(ValType(oMark) == "O",oMark:oBrowse:Refresh(.T.),Nil)

TRB->(msUnlock())

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} ClsSqlApply
Executa um script no banco de dados, salvando os resultados no arquivo LOG.

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 02/02/2012
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function ClsSqlApply(cObjectName,cSql,nScpType,cMsgOk,cMsgErro)
Local cMsgLog := ""
Local cSqlErr := ""
Local lRet := .T.
Local lOK  := .F.
Local aObjTypes		:= {}
Local cOper			:= ""
Default cObjectName := "Dummy"
Default nScpType	:= 1
Default cMsgOk		:= ""
Default cMsgErro	:= ""

aAdd(aObjTypes,"CREATE_TABLE")
aAdd(aObjTypes,"CREATE_TRIGGER") 
aAdd(aObjTypes,"CREATE_PROCEDURE")
aAdd(aObjTypes,"CREATE_FUNCTION")
aAdd(aObjTypes,"CREATE_SEQUENCE")
aAdd(aObjTypes,"EXECUTE_DROP")
aAdd(aObjTypes,"CREATE_INDEX")
aAdd(aObjTypes,"EXECUTE_UPD_TABLE")
aAdd(aObjTypes,"EXECUTE_ALT_TABLE")
aAdd(aObjTypes,"EXECUTE_INS_TABLE")
cOper := aObjTypes[nScpType]
UpdF11TRB()

//Aplica o objeto no banco
lOk := TcSqlExec(cSQL) >= 0
if !lOk	
	//Define o retorno da funcao.
	lSucess := .F.
	lRet := .F.
	
	//Se tem mensagem de erro definida pelo programador entao considera ela, senao utiliza a padrao
	If !Empty(cMsgErro)
		cMsgLog := cMsgErro	
	Else
		cMsgLog := STR0149 	 //"Exceção encontrada ao aplicar o objeto: "
	EndIf
Else
	//Aplicacao OK!
	lRet := .T.
	TcSqlExec("COMMIT")
	
	//Se tem mensagem de erro definida pelo programador entao considera ela, senao utiliza a padrao
	If !Empty(cMsgOk)
		cMsgLog := cMsgOk
	Else
		cMsgLog := STR0150 	 //"Sentenças executadas com sucesso"
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³G R A V A - L O G³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSqlErr := alltrim(TcSqlError())
cSqlErr := iif("Error : 3902" $ cSqlErr,"Command(s) completed successfully. (WARNING: The COMMIT TRANSACTION request has no corresponding BEGIN TRANSACTION.",cSqlErr)
If ClsIsDev()
	//So faz console log caso seja ambiente de desenvolvimento - Ver chave Encrypted
	If !lRet
		conout(Time() + " $ " + alltrim(upper(cObjectName)) + " / TYPE: " + aObjTypes[nScpType]  + " / INFO: " +alltrim(cMsgLog))
		Conout(cSqlErr)	
	EndIf
EndIf

dbSelectArea('TRB')
/*TRB->(dbSetOrder(2))
If TRB->(dbSeek(Padr(SM0->M0_CODIGO,len(TRB->TRB_EMP))+Padr(SM0->M0_CODFIL,len(TRB->TRB_FIL))+Padr(cObjectName,len(TRB->TRB_OBJ))+Padr(cOper,len(TRB->TRB_OPER))))
	RecLock('TRB',.F.)
Else
	RecLock('TRB',.T.)
EndIf*/
nCod++
RecLock('TRB',.T.)
TRB->TRB_EMP	:= SM0->M0_CODIGO
TRB->TRB_FIL	:= SM0->M0_CODFIL
TRB->TRB_STATUS	:= iif(lRet,PROC_OK,PROC_ERRO)
TRB->TRB_OBJ	:= cObjectName
TRB->TRB_OPER	:= cOper
TRB->TRB_MSGLOG	:= alltrim(cMsgLog)
TRB->TRB_SCRIPT	:= ClsEncData(alltrim(cSQL),'E') 		//alltrim(cSQL)
TRB->TRB_SQLERR	:= ClsEncData(alltrim(cSqlErr),'E') 	//alltrim(cSqlErr)
TRB->TRB_COD	:= Replicate("0",6-len(alltrim(str(nCod)))) + alltrim(str(nCod))
TRB->TRB_DATA	:= Date()
TRB->TRB_HORA	:= Time()
TRB->TRB_SQLVRS := alltrim(TCGetDB()) 
TRB->TRB_INTVRS := ClsGetBraUpd()
TRB->(msUnlock())

TRB->(dbSetOrder(1))
iif(ValType(oMark) == "O",oMark:oBrowse:Refresh(.T.),Nil)
oMark:oBrowse:Refresh(.T.)	
       
Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UpdF11TRB
Cria o arquivo de LOG

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 03/02/2012
@return  Nil
@protected
*/
//-------------------------------------------------------------------------------------
Function UpdF11TRB()
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a aCmpBrw do arquivo de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select('TRB') <= 0
	If !lCriouArea
		aCmpBrw := {}
		aAdd(aCmpBrw,{"TRB_OK" 		,,""		,"@BMP"	})			//"Nro"
		aAdd(aCmpBrw,{"TRB_STATUS" 	,,""		,"@BMP"	})			//"Nro"
		aAdd(aCmpBrw,{"TRB_COD" 	,,STR0158	,"@!" 	})			//"Nro"
		aAdd(aCmpBrw,{"TRB_OBJ"		,,STR0159	,"@!" 	})			//"Objeto"
		aAdd(aCmpBrw,{"TRB_OPER" 	,,STR0160	,"@!" 	})			//"Operação"
		Aadd(aCmpBrw,{"TRB_MSGLOG"	,,STR0161	,"@!"	})			//"Mensagem"
		aAdd(aCmpBrw,{"TRB_EMP" 	,,STR0162	,"@!" 	})			//"Empresa"
		Aadd(aCmpBrw,{"TRB_FIL"		,,STR0163	,"@!"	}) 			//"Filial"		
		aAdd(aCmpBrw,{"TRB_DATA" 	,,STR0164	,"  /  /    " })	//"Data"
		Aadd(aCmpBrw,{"TRB_HORA"	,,STR0165	,"@!"	})			//"Hora"
		
		If alltrim(upper(ProcName(1))) = "U_CLSAVALLOG"
			Aadd(aCmpBrw,{"TRB_SQLVRS" 	,,"SGDB" 	,"@!" 	}) 
			Aadd(aCmpBrw,{"TRB_INTVRS"  ,,"Build Integração","@!"})			
		//ElseIf ClsIsDev()
			//aAdd(aCmpBrw,{"TRB_SCRIPT" 	,,"Script"	,"@!" 	})
			//Aadd(aCmpBrw,{"TRB_SQLERR"	,,"dbAcess"	,"@!"	})
		EndiF
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a estrutura do arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmpTRB := {}
		Aadd( aCmpTRB, {"TRB_OK"		,"C"    ,2  	,0    })		
		Aadd( aCmpTRB, {"TRB_COD"		,"C"    ,6  	,0    })		
		Aadd( aCmpTRB, {"TRB_EMP"		,"C"    ,2  	,0    })
		Aadd( aCmpTRB, {"TRB_FIL"		,"C"    ,2  	,0    })
		Aadd( aCmpTRB, {"TRB_STATUS"	,"C"    ,1  	,0    })
		Aadd( aCmpTRB, {"TRB_OBJ"		,"C"    ,20  	,0    })
		Aadd( aCmpTRB, {"TRB_OPER"		,"C"    ,20  	,0    })
		Aadd( aCmpTRB, {"TRB_MSGLOG"	,"C"    ,150  	,0    })	
		Aadd( aCmpTRB, {"TRB_DATA"		,"D"    ,8  	,0    })
		Aadd( aCmpTRB, {"TRB_HORA"		,"C"    ,8  	,0    })
		Aadd( aCmpTRB, {"TRB_SCRIPT"	,"M"    ,5000  	,0    })
		Aadd( aCmpTRB, {"TRB_SQLERR"	,"M"    ,5000  	,0    })		
		Aadd( aCmpTRB, {"TRB_SQLVRS"	,"C"    ,15  	,0    })
		Aadd( aCmpTRB, {"TRB_INTVRS"	,"C"    ,8  	,0    })

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
		Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
		cArqTRB := CriaTrab(aCmpTRB, .T.)		
		dbUseArea(.T.,,cArqTRB,"TRB",.F.)        

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o indice 1 do arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)
		cIndTRB1 := CriaTrab(Nil, .F.)
		dbClearIndex()
		IndRegua("TRB",cIndTRB1,"TRB_COD",,,STR0166) //"Indexando arquivo de log"
		dbSetIndex(cIndTRB1 + OrdBagExt())
		lCriouArea := .T.
	Else		
		//Area ja esta aberta. Nao eh necessaria reabertura
		dbUseArea(.T.,,cArqTRB,"TRB",.F.)
		dbClearIndex()
		dbSetIndex(cIndTRB1 + OrdBagExt())
		TRB->(dbSetOrder(1))
	EndIf
	
	If ValType('TRB') == "O"   
		oMark:Refresh()	
		oMark:oBrowse:Refresh(.T.)	
	EndIf
EndIf

dbSelectArea('TRB')
TRB->(dbSetOrder(1))
		    
Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UpdF11TRB
Elimina o arquivo de LOG

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 03/02/2012
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function UpdF11DelTRB()
                            
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   

Return

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UdpF011LegCo
Elimina o arquivo de LOG

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 03/02/2012
@return  Nil
*/
//------------------------------------------------------------------------------------- 
Function UdpF011LegCo()

aCores := {}
aAdd(aCores,{"TRB->TRB_STATUS == '0'","BR_VERDE"	})	//"Transacao OK
aAdd(aCores,{"TRB->TRB_STATUS == '1'","BR_AMARELO"	})	//"Transacao OK + Warning
aAdd(aCores,{"TRB->TRB_STATUS == '2'","BR_VERMELHO"	})	//"Transacao com Falha
aAdd(aCores,{"TRB->TRB_STATUS == '3'","UPDINFORMATION17"	})	//"Informacao complementar

Return aCores

Static Function UpdF11RunSave()
 	MsgRun(STR0167,STR0168,{||  UpdF11SaveLog() }) //"Aguarde. Salvando LOG de ocorrencias"
Return .T.

//-------------------------------------------------------------------------------------
/*{Protheus.doc} UpdF11SaveLog()
Elimina o arquivo de LOG

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 03/02/2012
@return  Nil
*/
//------------------------------------------------------------------------------------- 
Function UpdF11SaveLog()
Local aFiles := {}
Local cPathDest := ""
Local cFileDest := "UPDF011_" + Dtos(Date()) + "_" + Replace(Time(),":","") + ".mzp"
Local cPathOri  := ""
Local nI := 0
Local nTry := 0


If MsgYesNo(STR0169) //"Deseja salvar o LOG de processamento ?"
	//Coleta destino do arquivo	
	cPathDest := cGetFile("Protheus Zip Extension (*.mzp)|*.mzp",STR0170,0,NIL,.T.,GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE+GETF_RETDIRECTORY)	
    cPathOri := alltrim(GetSrvProfString("StartPath",""))
    cPathOri += iif(substr(cPathOri,len(cPathOri),1) == "\","","\")
    
	If !Empty(cPathDest)
		//Coleta os arquivos a serem copiados
		aAdd(aFiles,cArqTRB+GetDBExtension())
		aAdd(aFiles,cArqTRB+".fpt")
		aAdd(aFiles,cIndTRB1+OrdBagExt())
		
		If  len(aFiles) > 0
			iif(Select('TRB') > 0 ,TRB->(dbCloseArea()),Nil)

			//Cria o arquivo MZP			
			MsCompress(aFiles,cFileDest,"SILVANA")
			Sleep(1000)
			aAdd(aFiles,cFileDest)

			//Copia os arquivos do server para a estacao (incluindo o MZP)			
			For nI := 1 to len(aFiles)
				For nTry := 1 to 3
					if CpyS2T(cPathOri+aFiles[nI],cPathDest,.T.)
						Sleep(1000)
						FErase(cPathOri+aFiles[nI])
						Exit
					EndIf
				Next nTry
			Next nI
			
			//Se TudoOk, mensagem eh simples, senao, mensagem orienta o envio do MZP ao Help Desk.
			If lSucess
				MSgInfo(STR0171 + cPathDest) //"Arquivo(s) de log salvo(s) com sucesso no diretorio. "
			Else
				MsgInfo(STR0172 + cPathDest + chr(13) + chr(10) + STR0173 + cFileDest + STR0174)	
			EndIf
		EndIf
	EndIF
EndIf

Return .T.

//-------------------------------------------------------------------------------------
/*{Protheus.doc} ClsIntNac
Carrega a tabela INT_NACIONALIDADE com as nacionalidades da tabela do RM.

@param   Nil
@author  Roney de Oliveira
@version P11
@since   19/04/2013
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function ClsIntNac()
   Local cQry     := ""
   Local cAlias   := "INACPR"
   Local cAliasRM := "INACRM"
   Local nNac_ID  := 0

   If _IntRMTpCon(@nAmbTOP, @nAmbCLASSIS)
      TCSetConn(nAmbTOP) // Conecta na base Protheus

      //Verifica se a tabela INT_NACIONALIDADE existe
      If TcCanOpen("INT_NACIONALIDADE")
         // Busca o maior código da nacionalidade cadastrado
         If lMSSQL //SQL Server
            cQry := "SELECT ISNULL(MAX(NAC_ID),0) AS NAC_ID "            
         Else
            cQry := "SELECT DECODE(MAX(NAC_ID), NULL, 0, MAX(NAC_ID)) AS NAC_ID "
         EndIf
         cQry += "FROM INT_NACIONALIDADE"
         dBUseArea(.T., "TOPCONN", TCGENQRY(, , cQry), cAlias, .F., .T.)

         nNac_ID := (cAlias)->NAC_ID + 1

         (cAlias)->(dbCloseArea())

         TCSetConn(nAmbClassis) // Conecta na base RM

         //Busca as nacionalidades cadastradas no RM
         cQry := "SELECT CODINTERNO, DESCRICAO "
         cQry += "FROM PCODNACAO "
         cQry += "ORDER BY DESCRICAO"
         dBUseArea(.T., "TOPCONN", TCGENQRY(, , cQry), cAliasRM, .F., .T.)

         TCSetConn(nAmbTOP) // Conecta na base Protheus

         While (cAliasRM)->(!EoF())
            // Consulta se a nacionalidade existe no de/para
            cQry := "SELECT COUNT(NAC_ID) AS NAC_ID "
            cQry += "FROM INT_NACIONALIDADE "
            cQry += "WHERE NAC_COLIGADA = '" + cEmpAnt + "' "
            cQry += "AND NAC_COD_RM = '" + AllTrim((cAliasRM)->CODINTERNO) + "'"
            iIf(Select(cAlias) > 0, (cAlias)->(dbCloseArea()), Nil)
            dBUseArea(.T., "TOPCONN", TCGENQRY(, , cQry), cAlias, .F., .T.)

            // Caso não exista insere o registro no de/para
            If (cAlias)->NAC_ID == 0
               cQry := "INSERT INTO INT_NACIONALIDADE (NAC_ID, NAC_COLIGADA, NAC_FILIAL, NAC_COD_RM, NAC_DESCRICAO) "
               cQry += "VALUES (" + cValToChar(nNac_ID) + ", '"
               cQry += cEmpAnt + "', '"
               cQry += PadR('', 12, ' ') + "', '"
               cQry += AllTrim((cAliasRM)->CODINTERNO) + "', '"
               cQry += AllTrim((cAliasRM)->DESCRICAO) + "')"
               ClsSqlApply("INT_NACIONALIDADE", cQry, INSTABLE, "Registro " + AllTrim((cAliasRM)->CODINTERNO) + ": " + AllTrim((cAliasRM)->DESCRICAO) + " incluido com sucesso para a empresa " + cEmpAnt + ".", "A nacionalidade " + AllTrim((cAliasRM)->CODINTERNO) + ": " + AllTrim((cAliasRM)->DESCRICAO) + " não pode ser cadastrada na tabela da integração para a empresa " + cEmpAnt + ".")

               nNac_ID += 1
            EndIf

            (cAliasRM)->(dbSkip())
         EndDo

         (cAliasRM)->(dbCloseArea())
      EndIf
   EndIf
Return