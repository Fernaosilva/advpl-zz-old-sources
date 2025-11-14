#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"


function PLSSCRPRO()
	Processa( {|| /*aResult := */ PLSSCREMB()}, "Processando Guias ... ")
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSSCRREEMB  ³ Autor ³ Roberto Arruda    ³ Data ³ 24.03.17    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera guias para os protocolos que ainda não possuem³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSSCREMB()

Local cQuery  := ""
Local aDados  := {}
Local aItens  := {}
Local cConReg := ""
Local cCnes   := ""
Local nProtocolo := ""
Local nRecTr1

//Busca BOW que não possuem guias geradas, caso possua B44 já existe guia.

cQuery	:= "SELECT BOW_CODRDA, BOW_CODREF, BOW_LOCATE, BOW_OPEEXE, BOW_SIGLA, BOW_ESTEXE,  "
cQuery	+= "	   BOW_CDPFRE, BOW_NOMEXE, BOW_VLRAPR, BOW_CDPFSO, BOW_PROTOC, "
cQuery	+= "       BOW_USUARI, BOW_DTDIGI, BOW_CODESP, BOW_OPESOL, BOW_OPEEXE, "
cQuery	+= "       BOW_STATUS, B44_PROTOC, B44_NUMAUT, B44_NUMGUI, BOW_NUMAUT, "
cQuery	+= "	   B44.B44_VLRPAG, B44.B44_VLRAPR							   "
								
cQuery	+= "  FROM "+RetSqlName("BOW")+" BOW "
			
cQuery	+= " LEFT JOIN "+RetSqlName("B44")+" B44 "
cQuery	+= "	ON  B44_PROTOC  = BOW_PROTOC "
cQuery	+= "    AND B44_FILIAL='"+xFilial("B44")+"' "
cQuery	+= "    AND B44.D_E_L_E_T_='' "

cQuery	+= " WHERE BOW_FILIAL = '"+xFilial("BOW")+"' "
cQuery	+= "	AND BOW_NUMAUT = '' "
cQuery	+= "    AND BOW_STATUS IN ('0','1','2','3','5','6','9','A','C') " 
cQuery	+= "	AND BOW.D_E_L_E_T_= '' "
cQuery	+= "	AND (B44_NUMAUT is null) "

		
cQuery := ChangeQuery(cQuery)

If Select("TRBBOW") > 0
	TRBBOW->(DbCloseArea())
EndIf

TCQUERY cQuery New Alias "TRBBOW"
					
DbSelectArea( "TRBBOW" )

TRBBOW->(DbGoTop())

Count To nRecTr1

TRBBOW->(DbGoTop())
		

If MsgYesNo("Serão geradas " + alltrim(str(nRecTr1)) + " guias. Deseja Prosseguir ?")

	ProcRegua(nRecTr1)
	
	While TRBBOW->(!Eof()) 
		
		nProtocolo := TRBBOW->BOW_PROTOC
	
		BK6->(dbSetOrder(3) )//BK6_FILIAL, BK6_CODIGO
		If BK6->( MsSeek(xFilial("BK6")+TRBBOW->BOW_CODREF) )
			cConReg := BK6->BK6_CONREG
		endif
		
		BAU->(dbSetOrder(1)) //BAU_FILIAL+BAU_CODIGO
		If BAU->( DBSeek( xFilial("BAU") +Alltrim(TRBBOW->BOW_CODRDA) ))
			cCnes := BAU->BAU_CNES
		endif
		
		//Monta aDados para inclusão da guia
		aDados := PLSMNTGUI(TRBBOW->BOW_CODRDA, cCnes, TRBBOW->BOW_LOCATE, TRBBOW->BOW_OPEEXE, TRBBOW->BOW_SIGLA, cConReg,; 
							TRBBOW->BOW_ESTEXE, TRBBOW->BOW_USUARI, TRBBOW->BOW_DTDIGI, TRBBOW->BOW_CODESP, TRBBOW->BOW_OPESOL,; 
							TRBBOW->BOW_OPEEXE, TRBBOW->BOW_CDPFRE, TRBBOW->BOW_NOMEXE, TRBBOW->BOW_VLRAPR, TRBBOW->BOW_CDPFSO, TRBBOW->BOW_PROTOC)
			
		PLGRGUIREE(aDados, aItens, .T.)
		
		TRBBOW->(DbSkip())
		IncProc()
		
	enddo
endif

MsgAlert("Processo finalizado com sucesso.")

return


function PLSMNTGUI(cCodRda, cCnes, cLocAte, cOpeExe, cSigla, cConReg, cEstReg, cUsuari, cDtDigi, cCodEsp, cOpeSol, cOpeExe, cCdPfRe, cNomExe, cVlrApr, cCdPfSo, cProtoc)

Local aDadosBOW := {}

aDadosBOW := {{ "TP_CLIENTE", "WEB" },;							//Tipo de Cliente
   			  { "TPGRV"		, "2" },;								//Tipo de Gravacao
			  { "TIPOMAT"   , "1" },;								//Matricula Siga
			  { "GERSEN"		, GetNewPar("MV_PLGSENW",.T.) },;	//Gera senha de autorização
			  { "CODLDP"		, GetNewPar("MV_PLSDIGP","7777")},;//GetNewPar("MV_PLSPREM","9000") },;//LOCAL de Digitacao
			  { "CODRDA"		, cCodRda },;				//Rda
			  { "CNES"		, cCnes },;					//CNES
			  { "CODLOC"		, cLocAte },;				//LOCAL de atendimento
			  { "LOCPRO"		, "" },;								//LOCAL de atendimento da Rda do profissional
			  { "RDAPRO"		, cOpeExe },;				//Rda do Profissional de Saude
			  { "RDACONS"	, cSigla  },;	  		    //Conselho Profissional de Saude
			  { "RDANUMC"	, cConReg },;				//Numero Conselho Profissional de Saude
			  { "RDAUFCO"	, cEstReg },;				//Estado Conselho Profissional de Saude
		      { "OPEMOV"		, PLSINTPAD() },;						//Operadora de movimento
			  { "OPEINT"		, "" },;								//Operadora de movimento Internacao
			  { "USUARIO"	, cUsuari },;						//Matricula
			  { "ORIGEM"    , "1" },;								//Origem 1=Autorizacao ou 2=Liberacao
			  { "NUMAUT"    , "" },; 								//Numero da Autorizacao
			  { "LVALOR"		, .T. },; 								//indica que o evento sera valorizado
			  { "LRETVPF"	, .T. },; 								//indica que devera ser retornado o valor da participacao financeira
			  { "LREGPAGATO", .T. },; 								//indica se ira checar regra de "pagar o evento no ato"
			  { "INCAUTIE"  , .F. },;								//Se o usuario for de intercambio e nao existir ele inclui
			  { "AUDEMP"  	, .F. },;								//Critica da operadora se manda para auditoria
			  { "RPC"  		, .T. },;								//.F. vem do remote .T web, pos
			  { "HORAPRO"	, SubStr( StrTran( Time(), ":", "" ), 1, 4 ) },; //Hora
			  { "DATPRO"		, Date() },;				//Data de digitação
			  { "NUMLIB"		, "" },;								//Numero da liberacao
			  { "CODCBO"		, "" },;								//Cbos
			  { "CODESP"		, cCodEsp },;				//Especialidade
			  { "CIDPRI"		, "" },;             				//Cid Principal
			  { "CID2"		, "" },;								//Cid 2
			  { "CID3"		, "" },;								//Cid 3
			  { "CID4"		, "" },;								//Cid 4
			  { "CID5"		, "" },;								//Cid 5
			  { "OPESOL"		, cOpeSol },;				//Operadora Solicitante
			  { "CDPFSO"		, "" },;								//Profissional Solicitante
			  { "CDOPEX"		, cOpeExe },;				//Operadora Executante
			  { "CDPFEX"		, cCdPfRe },;       	    //Profissional Executante
		      { "CPFEXE"		, "" },;           	 				//Cpf Executante
			  { "CNESEXE"	, "" },;           					//Cnes Executante
			  { "NOMEXEC"	, cNomExe },;            	//Nome Executante
			  { "NUMIMP"		, "" },;								//Atendimento Laboratorial
			  { "MSG01"    	, "" },; 								//Observacao
			  { "MSG02"    	, "" },;								//Observacao
			  { "MSG03"    	, "" },;								//Mensagem
			  { "NRAOPE"		, "" },;								//Numero autorizacao operadora
			  { "NRAEMP"		, "" },;      						//Numero autorizacao empresa
			  { "VIACAR"    , "" },; 								//Via do Cartao
			  { "DTVALID"   , "" },;     							//Data de Validade
			  { "AREAABR"   , "" },; 								//Abrangencia
			  { "NATJURI"   , "" },;								//Natureza juridica
			  { "TIPO"      , "04" },;								//Tipo de Guia
		      { "NOMUSR"    , "" },; 								//Nome Contido na carteirinha
			  { "TIPSAI"    , "" },; 								//Tipo de Saida
			  { "TIPATE"    , "" },; 								//Tipo de Atendimento
			  { "TIPATO"    , "" },; 								//Tipo de Atendimento Odontologico
			  { "TIPFAT"    , "" },; 								//Tipo de Faturamento
			  { "TIPDOE"    , "" },; 								//Tipo de Doenca
			  { "TMPDOE"    , "" },; 								//Tempo da Doenca
			  { "UNDDOE"    , "" },; 								//Unidade da Doenca
			  { "INDACI"    , "" },; 								//Indicacao de Acidente
		      { "TPEVEN"		, "" },; 								//Grupo de internacao
			  { "TIPINT"    , "" },;								//Tipo de Internacao
			  { "REGINT"   	, "" },;								//Regime da Internacao
			  { "PADINT"   	, "" },;								//Tipo de Acomodacao
			  { "PADCON"   	, "" },;								//Padrao de Conforto
			  { "CHKREG"    , "" },; 								//Se vai checar regras ou nao
			  { "DATSOL"    , "" },; 								//Carater da solicitacao
			  { "CARSOL"    , "" },; 								//Carater da solicitacao
			  { "INDCLI"    , "" },; 								//Indicacao de Clinica
			  { "TIPCON"    , "" },;								//Nome Contido na carteirinha
			  { "GUIPR"    	, "" },;								//Guia Principal
			  { "VALTOT"    , cVlrApr},;					//Valor total da Guia honorario
			  { "INTERN"    , .F. },; 								//Internacao
			  { "EVOLU"    	, .F. },; 								//Evolucao (prorrogacao de internacao)
			  { "QDISOL"    , 0 },;								//Quantidade de Diarias Solicitada
			  { "HORIND"    , .F. } ,;								//Honorario individual
			  { "CGCSOLT"   , "" } ,;								//Cgc Rda Solicitada
			  { "NUMPEG"    , "" } ,;								//Chave do BD6 - Numero da PEG
			  { "AUNMED" 	, {} } ,;								//Unidade / Participacao
			  { "FORBLO"		, .F. },;								//Bloqueio
			  { "RESINT"    , .F. },;
			  { "TIPGUI"   	, "04" },;
			  { "ESPSOL"		, cCdPfSo } ,;
			  { "ATENRN"		, "0" },; 								//Atendimento RN
			  { "INIFAT"		, "" },;
			  { "PRVQUI"		, "" },;
			  { "PRVOPM"		, "" },;
			  { "FIMFAT"		, "" },;
			  { "DTRLZ"		, "" },;
			  { "DTRLZ2"		, "" },;
			  { "DTRLZ3"		, "" },;
			  { "DTRLZ4"		, "" },;
			  { "DTRLZ5"		, "" },;
			  { "DTRLZ6"		, "" },;
			  { "DTRLZ7"		, "" },;
			  { "DTRLZ8"		, "" },;
			  { "DTRLZ9"		, "" },;
			  { "DTRLZ1"		, "" },;
			  { "LODONTO"   , .F. },;
			  { "TIPOCONFIRM",  ""},;
			  { "OBSGUI"		, "PROCGERGUI_" + cProtoc },;
			  { "ESPEXE"		, "" },;
			  { "PROTOC"		, cProtoc},;
			  { "GUIPRE"		, "" }} // Numero 2-Guia Prestador na guia de Consulta via Portal do Prestador.	

		
return aDadosBOW