#Include "Protheus.ch"
#Include "UpdNgCH.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDMDT04  ºAutor  ³Wagner S. de Lacerdaº Data ³  24/05/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a tabela TK4 para permitir o cadastro de eventos      º±±
±±º          ³ da inspecao de extintores alem dos da NR23.                º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTabelas   ³ TK4 - Eventos da Inspecao Extintores                       º±±
±±º          ³ TK5 - Eventos da Ordem de Inspecao                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT04()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT04INI() }
	Local nVersao := 04
	Local bFinish := {|| fMDT04FIM() }
	
	/* Variaveis TRB e Auxiliares */
	Private cTRB
	Private cArqTRB
	Private cIndTRB
	Private nSizeFil
	Private aDBF    := {} // Estrutura da TRB
	Private aEveNR  := {} // Eventos Padroes da NR23
	Private aEveTLD := {} // Nome dos Campos de Eventos (TLD) no SQL
	Private aEveTRB := {} // Realizacao dos Eventos na TRB
	Private cEvent  := "" // Codigo do Evento de Inspecao
	Private nSet    := 0  // Incrimento da Regua
	Private lDo     := .F.    // .T. e' para fazer o backup; .F. e' para nao fazer
	Private aVETINR := {}
	Private lTK5Dic := .F.//Verifica se o Alias já existe no dicionário (caso o update seja rodado novamente)
	/* Variavel de Compartilhamento */
	Private cModo   := ""
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT04INI ºAutor  ³Wagner S. de Lacerdaº Data ³  24/05/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem feitas nos dicionarios.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT04INI()

// Define o tamanho dos campos
Local nTamOrd := If((TAMSX3("TLD_ORDEM")[1]) > 0,TAMSX3("TLD_ORDEM")[1], 6)
Local nTamEve := 3
// Contador
Local nCont := 0
// Tamanho da Filial
nSizeFil	:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(TLD->TLD_FILIAL))
// Define o compartilhamento
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("TLD")
	cModo := SX2->X2_MODO
Else
	cModo := "C"
Endif
lTK5Dic := AliasInDic("TK5")//Define variável depois da abertura da empresa
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Define TRB           º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descritivo:                                                  ³
//³                                                              ³
//³ Para poder deletar as colunas chumbadas no SQL de eventos    ³
//³ da inspecao, tornando-as registros dinamicos, permitindo a   ³
//³ inclusao de novos eventos, alem dos pre-definidos (antes     ³
//³ nao possivel), e' necessario realizar um backup de todos os  ³
//³ registros ja' existentes na TLD com estas colunas chumbadas  ³
//³ (o que esta' sendo feito na 'TRBBKP') para entao deletar     ³
//³ estas colunas e appendar os dados no tabela TK5.             ³
//³ Para isto, e' necessario saber qual a Filial a ser analisada,³
//³ o Numero da Ordem de Inspecao, o Codigo do Extintor, o Codigo³
//³ do Tipo de Inspecao e os Eventos da Inspecao chumbados.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lTK5Dic
	cTRB := "TRBBKP" //TRB de BackUp das Ordens de Inspecao ja' finalizadas.
	
	/* Estrutura da TRB */
	aDBF := { {"FILIAL"	,	"C",	nSizeFil,0},;	// Filial
				 {"ORDEM"	,	"C",	06,0},;	// Ordem de Inspecao
				 {"CODTIP"	,	"C",	10,0},;	// Codigo do Tipo de Inspecao
				 {"SUBGAT"	,	"C",	01,0},;	// Evento 01 - Substituicao de Gatilho
				 {"SUBDIF"	,	"C",	01,0},;	// Evento 02 - Substituicao de Difusor
				 {"MANGOT"	,	"C",	01,0},;	// Evento 03 - Mangote
				 {"VALSEG"	,	"C",	01,0},;	// Evento 04 - Valvula de Seguranca
				 {"VALCOM"	,	"C",	01,0},;	// Evento 05 - Valvula Completa
				 {"VALCIL"	,	"C",	01,0},;	// Evento 06 - Valvula de Cilindro Adicional
				 {"PINTUR"	,	"C",	01,0},;	// Evento 07 - Pintura
				 {"MANOME"	,	"C",	01,0},;	// Evento 08 - Manometro
				 {"HIDROS"	,	"C",	01,0},;	// Evento 09 - Teste Hidrostatico
				 {"RECARG"	,	"C",	01,0},;	// Evento 10 - Recarregado
				 {"USAINC"	,	"C",	01,0},;	// Evento 11 - Usado em Incendio
				 {"USAINS"	,	"C",	01,0},;	// Evento 12 - Usado em Instrucao Pessoal
				 {"DIVERS"	,	"C",	01,0} }	// Evento 13 - Diversos
	
	cArqTRB := CriaTrab(aDBF)
	dbUseArea(.T.,,cArqTRB,cTRB,.f.)
	cIndTRB := CriaTrab(Nil, .F.)
	
	IndRegua(cTRB,cIndTRB,"FILIAL+ORDEM+CODTIP",,,STR0101) //"Selecionando Registros..."
	
	dbClearIndex()
	dbSetIndex(cIndTRB + OrdBagExt())
	
	/* Define os nomes dos campos da TLD */
	aEveTLD := {"TLD->TLD_SUBGAT",;
					"TLD->TLD_SUBDIF",;
					"TLD->TLD_MANGOT",;
					"TLD->TLD_VALSEG",;
					"TLD->TLD_VALCOM",;
					"TLD->TLD_VALCIL",;
					"TLD->TLD_PINTUR",;
					"TLD->TLD_MANOME",;
					"TLD->TLD_HIDROS",;
					"TLD->TLD_RECARG",;
					"TLD->TLD_USAINC",;
					"TLD->TLD_USAINS",;
					"TLD->TLD_DIVERS"}
	
	/* Busca TODOS os registros ja' existentes na TLD e os direciona para a TRB */
	dbSelectArea("TLD")
	dbGoTop()
	NGTotalMeter(LastRec())
	nSet := 1
	While !Eof()
		NGSetMeter(nSet)
		lDo := .F.
		// Se nenhum dos Eventos possuir Realizacao Sim (1), nao ha necessidade de BackUp
		For nCont := 1 To Len(aEveTLD)
			If &(aEveTLD[nCont]) == '1'
				lDo := .T.
			EndIf
		Next nCont
		
		If lDo
			RecLock(cTRB,.T.)
			(cTRB)->FILIAL	:=	TLD->TLD_FILIAL
			(cTRB)->ORDEM	:=	TLD->TLD_ORDEM
			(cTRB)->CODTIP	:=	TLD->TLD_CODTIP
			(cTRB)->SUBGAT	:=	TLD->TLD_SUBGAT
			(cTRB)->SUBDIF	:=	TLD->TLD_SUBDIF
			(cTRB)->MANGOT	:=	TLD->TLD_MANGOT
			(cTRB)->VALSEG	:=	TLD->TLD_VALSEG
			(cTRB)->VALCOM	:=	TLD->TLD_VALCOM
			(cTRB)->VALCIL	:=	TLD->TLD_VALCIL
			(cTRB)->PINTUR	:=	TLD->TLD_PINTUR
			(cTRB)->MANOME	:=	TLD->TLD_MANOME
			(cTRB)->HIDROS	:=	TLD->TLD_HIDROS
			(cTRB)->RECARG	:=	TLD->TLD_RECARG
			(cTRB)->USAINC	:=	TLD->TLD_USAINC
			(cTRB)->USAINS	:=	TLD->TLD_USAINS
			(cTRB)->DIVERS	:=	TLD->TLD_DIVERS
			MsUnlock(cTRB)
		EndIf
		nSet++
		dbSelectArea("TLD")
		dbSkip()
	End
Endif

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SX6     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSX6 := {}
aAdd(aSX6, {"MV_NG2EV13","C",	"Indica se utiliza os 13 eventos contidos na NR23,",;
					 			"Indica se utiliza os 13 eventos contidos na NR23,",;
								"Indica se utiliza os 13 eventos contidos na NR23,",;
					 			"ao gerar uma Ordem de Inspecao de Extintor.",;
					 			"ao gerar uma Ordem de Inspecao de Extintor.",;
							 	"ao gerar uma Ordem de Inspecao de Extintor.",;
							 	"S=Sim ou N=Não.",;
							 	"S=Sim ou N=Não.",;
							 	"S=Sim ou N=Não.",;
							 	"S","S","S","S"}) 

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SX2     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSX2 := {}

aAdd(aSX2,{"TK4",Nil,"EVENTOS DA INSPECAO EXTINTORES","EVENTOS DA INSPECAO EXTINTORES","EVENTOS DA INSPECAO EXTINTORES",cModo,"TK4_FILIAL+TK4_CODIGO"})
aAdd(aSX2,{"TK5",Nil,"EVENTOS DA ORDEM INSPECAO","EVENTOS DA ORDEM INSPECAO","EVENTOS DA ORDEM INSPECAO",cModo,"TK5_FILIAL+TK5_ORDEM+TK5_EVENTO"})
aAdd(aSX2,{"TK6",Nil,"TIPO INSPECAO X EVENTOS","TIPO INSPECAO X EVENTOS","TIPO INSPECAO X EVENTOS",cModo,"TK6_FILIAL+TK6_INSPEC+TK6_EVENTO"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SIX     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSIX := {}

//------
// TK4
//------
aAdd(aSIX,{"TK4","1","TK4_FILIAL+TK4_CODIGO","Codigo do Evento",; //"Codigo do Evento"
			"Codigo do Evento","Codigo do Evento","S","S"}) //"Codigo do Evento"###"Codigo do Evento"
aAdd(aSIX,{"TK4","2","TK4_FILIAL+TK4_DESCRI","Descricao do Evento",; //"Descricao do Evento"
			"Descricao do Evento","Descricao do Evento","S","S"}) //"Descricao do Evento"###"Descricao do Evento"
//------
// TK5
//------
aAdd(aSIX,{"TK5","1","TK5_FILIAL+TK5_ORDEM+TK5_EVENTO","Ordem de Inspecao + Evento da Inspecao",; //"Ordem de Inspecao + Evento da Inspecao"
			"Ordem de Inspecao + Evento da Inspecao","Ordem de Inspecao + Evento da Inspecao","S","S"}) //"Ordem de Inspecao + Evento da Inspecao"###"Ordem de Inspecao + Evento da Inspecao"
aAdd(aSIX,{"TK5","2","TK5_FILIAL+TK5_EVENTO","Evento da Inspecao",; //"Evento da Inspecao"
			"Evento da Inspecao","Evento da Inspecao","S","S"}) //"Evento da Inspecao"###"Evento da Inspecao"
aAdd(aSIX,{"TK5","3","TK5_FILIAL+TK5_REALIZ","Inspecao Realizada",; //"Inspecao Realizada"
			"Inspecao Realizada","Inspecao Realizada","S","S"}) //"Inspecao Realizada"###"Inspecao Realizada"
//------
// TK6
//------
aAdd(aSIX,{"TK6","1","TK6_FILIAL+TK6_INSPEC+TK6_EVENTO","Tipo da Inspecao + Evento da Inspecao",; //"Tipo da Inspecao + Evento da Inspecao"
			"Tipo da Inspecao + Evento da Inspecao","Tipo da Inspecao + Evento da Inspecao","S","S"}) //"Tipo da Inspecao + Evento da Inspecao"###"Tipo da Inspecao + Evento da Inspecao"
aAdd(aSIX,{"TK6","2","TK6_FILIAL+TK6_EVENTO","Evento da Inspecao",; //"Evento da Inspecao"
			"Evento da Inspecao","Evento da Inspecao","S","S"}) //"Evento da Inspecao"###"Evento da Inspecao"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera Indices       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//------
// TLD6
//------
aAdd(aSIX,{"TLD","6","TLD_FILIAL+DTOS(TLD_DTREAL)","Data Real",; //"Data Real"
			"Data Real","Data Real","S","S"}) //"Data Real"###"Data Real"

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SX3     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSX3 := {}

//------
// TK4
//------
aAdd(aSX3,{	'TK4',Nil,'TK4_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK4',Nil,'TK4_CODIGO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Codigo","Codigo","Codigo",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Codigo"###"Codigo"###"Codigo"
				"Codigo do Evento","Codigo do Evento","Codigo do Evento",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo do Evento"###"Codigo do Evento"###"Codigo do Evento"
				'999',;//Picture
				'MDTA554VC()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK4',Nil,'TK4_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descricao","Descricao","Descricao",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descricao"###"Descricao"###"Descricao"
				"Descricao do Evento","Descricao do Evento","Descricao do Evento",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descricao do Evento"###"Descricao do Evento"###"Descricao do Evento"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//------
// TK5
//------
aAdd(aSX3,{	'TK5',Nil,'TK5_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK5',Nil,'TK5_ORDEM','C',nTamOrd,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ordem","Ordem","Ordem",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Ordem"###"Ordem"###"Ordem"
				"Ordem de Inspecao","Ordem de Inspecao","Ordem de Inspecao",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Ordem de Inspecao"###"Ordem de Inspecao"###"Ordem de Inspecao"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK5',Nil,'TK5_EVENTO','C',nTamEve,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Evento","Evento","Evento",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Evento"###"Evento"###"Evento"
				"Evento da Inspecao","Evento da Inspecao","Evento da Inspecao",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Evento da Inspecao"###"Evento da Inspecao"###"Evento da Inspecao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK5',Nil,'TK5_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descricao","Descricao","Descricao",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descricao"###"Descricao"###"Descricao"
				"Descricao do Evento","Descricao do Evento","Descricao do Evento",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descricao do Evento"###"Descricao do Evento"###"Descricao do Evento"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'MDTA555REL()',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK5',Nil,'TK5_REALIZ','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Realizada","Realizada","Realizada",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Realizada"###"Realizada"###"Realizada"
				"Inspecao Realizada","Inspecao Realizada","Inspecao Realizada",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Inspecao Realizada"###"Inspecao Realizada"###"Inspecao Realizada"
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'"2"',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'1=Sim;2=Não','1=Sim;2=Não','1=Sim;2=Não',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//------
// TK6
//------
aAdd(aSX3,{	'TK6',Nil,'TK6_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK6',Nil,'TK6_INSPEC','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Inspecao","Inspecao","Inspecao",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Inspecao"###"Inspecao"###"Inspecao"
				"Tipo da Inspecao","Tipo da Inspecao","Tipo da Inspecao",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo da Inspecao"###"Tipo da Inspecao"###"Tipo da Inspecao"
				'',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK6',Nil,'TK6_EVENTO','C',nTamEve,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Evento","Evento","Evento",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Evento"###"Evento"###"Evento"
				"Evento da Inspecao","Evento da Inspecao","Evento da Inspecao",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Evento da Inspecao"###"Evento da Inspecao"###"Evento da Inspecao"
				'999',;//Picture
				'MDTA545VLE()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TK4',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK6',Nil,'TK6_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descricao","Descricao","Descricao",; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descricao"###"Descricao"###"Descricao"
				"Descricao do Evento","Descricao do Evento","Descricao do Evento",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descricao do Evento"###"Descricao do Evento"###"Descricao do Evento"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'MDTA545REL()',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Campos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX3")
dbSetOrder(2)

//------
// TLD
//------
If dbSeek("TLD_CC")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_SUBGAT")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_SUBDIF")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_MANGOT")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_VALSEG")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_VALCOM")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_VALCIL")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_PINTUR")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_MANOME")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_HIDROS")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_RECARG")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_USAINC")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_USAINS")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLD_DIVERS")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf

//------
// TLB
//------
If dbSeek("TLB_CALEND")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf
If dbSeek("TLB_DESCAL")
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SX7     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSx7 := {}

//------
// TK6
//------
aAdd(aSx7,{"TK6_EVENTO","001",;	
   		  "TK4->TK4_DESCRI",;		
			  "TK6_DESCRI","P","S","TK4",1,'xFilial("TK4")+M->TK6_EVENTO'," ","S"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de SXB     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aSXB := {}

//------
// TK4
//------
DelSxb("TK4")
aADD(aSXB,{"TK4","1","01","DB","Evento da Inspecao","Evento da Inspecao","Evento da Inspecao","TK4","Evento da Inspecao","Evento da Inspecao"})
aADD(aSXB,{"TK4","2","01","01","Cod. Evento","Cod. Evento","Cod. Evento","","Cod. Evento","Cod. Evento"})
aADD(aSXB,{"TK4","2","02","02","Descricao","Descricao","Descricao","","Descricao","Descricao"})
aADD(aSXB,{"TK4","4","01","01","Cod. Evento","Cod. Evento","Cod. Evento","TK4_CODIGO","Cod. Evento","Cod. Evento"})
aADD(aSXB,{"TK4","4","01","02","Descricao","Descricao","Descricao","TK4_DESCRI","Descricao","Descricao"})
aADD(aSXB,{"TK4","4","02","03","Descricao","Descricao","Descricao","TK4_DESCRI","Descricao","Descricao"})
aADD(aSXB,{"TK4","4","02","04","Cod. Evento","Cod. Evento","Cod. Evento","TK4_CODIGO","Cod. Evento","Cod. Evento"})
aADD(aSXB,{"TK4","5","01","","","","","TK4->TK4_CODIGO"  ,"",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Consultas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SXB")
dbSetOrder(1)

//------
// TLB
//------
If dbSeek("TLB"+(Space(Len(XB_ALIAS)-3))+"4"+"01"+"03") // TLB_CALEND
	If AllTrim(XB_CONTEM) == "TLB_CALEND"
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock("SXB")
	EndIf
EndIf
If dbSeek("TLB"+(Space(Len(XB_ALIAS)-3))+"4"+"02"+"03") // TLB_CALEND
	If AllTrim(XB_CONTEM) == "TLB_CALEND"
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock("SXB")
	EndIf
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Alteracao de Helps   º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aHelp := {}

//------
// TK4
//------
aAdd(aHelp,{"TK4_FILIAL"	,"Filial do Sistema."	}) //"Filial do Sistema."
aAdd(aHelp,{"TK4_CODIGO"	,"Codigo do Evento da Inspecao de Extintores."	}) //"Codigo do Evento da Inspecao de Extintores."
aAdd(aHelp,{"TK4_DESCRI"	,"Descricao do Evento."	}) //"Descricao do Evento."

//------
// TK5
//------
aAdd(aHelp,{"TK5_FILIAL"	,"Filial do Sistema."	}) //"Filial do Sistema."
aAdd(aHelp,{"TK5_ORDEM"		,"Ordem da Inspecao de Extintores."	}) //"Ordem da Inspecao de Extintores."
aAdd(aHelp,{"TK5_EVENTO"	,"Evento de Inspecao."	}) //"Evento de Inspecao."
aAdd(aHelp,{"TK5_DESCRI"	,"Descricao do Evento."	}) //"Descricao do Evento."
aAdd(aHelp,{"TK5_REALIZ"	,"Indica se a Inspecao já foi realizada."	}) //"Descricao do Evento."

//------
// TK6
//------
aAdd(aHelp,{"TK6_FILIAL"	,"Filial do Sistema."	}) //"Filial do Sistema."
aAdd(aHelp,{"TK6_INSPEC"	,"Código do Tipo da Inspeção."	}) //"Código do Tipo da Inspeção."
aAdd(aHelp,{"TK6_EVENTO"	,"Evento de Inspecao."	}) //"Evento de Inspecao."
aAdd(aHelp,{"TK6_DESCRI"	,"Descricao do Evento."	}) //"Descricao do Evento."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT04FIM ºAutor  ³Wagner S. de Lacerdaº Data ³  24/05/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT04FIM()

//Contador
Local nCont  := 0
Local cCod   := "" // Codigo do Evento
Local nEveNR := 13 // Quantidade de Eventos Padroes
Local cFilCE := "" // Indica se a Filial e' Compartilhada ou Exclusiva

/* Define as posicoes dos campos na TRB para resgatar a Realizacao via macrosubstituicao */
aEveTRB := {"(cTRB)->SUBGAT",;
				"(cTRB)->SUBDIF",;
				"(cTRB)->MANGOT",;
				"(cTRB)->VALSEG",;
				"(cTRB)->VALCOM",;
				"(cTRB)->VALCIL",;
				"(cTRB)->PINTUR",;
				"(cTRB)->MANOME",;
				"(cTRB)->HIDROS",;
				"(cTRB)->RECARG",;
				"(cTRB)->USAINC",;
				"(cTRB)->USAINS",;
				"(cTRB)->DIVERS"}

/* Define os 13 Eventos Padroes da NR23 */
aEveNR	:=	{"Substituição de Gatilho",;	// 1. -- "Substituição de Gatilho"
				 "Substituição de Difusor",;	// 2. -- "Substituição de Difusor"
				 "Mangote",;	// 3. -- "Mangote"
				 "Válvula de Segurança",;	// 4. -- "Válvula de Segurança"
				 "Válvula Completa",;	// 5. -- "Válvula Completa"
				 "Válvula Cilindro Adicional",;	// 6. -- "Válvula Cilindro Adicional"
				 "Pintura",;	// 7. -- "Pintura"
				 "Manômetro",;	// 8. -- "Manômetro"
				 "Teste Hidrostático",;	// 9. -- "Teste Hidrostático"
				 "Recarregado",;	// 10. -- "Recarregado"
				 "Usado em Incêndio",;	// 11. -- "Usado em Incêndio"
				 "Usado em Instrução",;	// 12. -- "Usado em Instrução"
				 "Diversos"}	// 13. -- "Diversos"

// Verifica, e cadastra caso necessario, os Eventos padroes da NR23
dbSelectArea("TK4")
dbSetOrder(1)
For nCont := 1 To nEveNR
	// Coloca 0's (zeros) a esquerda conforme tamanho do valor
	cCod := StrZero(nCont,3)
	
	If cModo == "C"
		cFilCE := Space(nSizeFil)
	Else
		cFilCE := cFilAnt
	EndIf
	
	// Se o registro nao existir
	If !dbSeek(cFilCE+cCod)
		// Grava
		RecLock("TK4",.T.)
	// Se existir
	Else
		// Altera
		RecLock("TK4",.F.)
	EndIf
	
	TK4->TK4_FILIAL := cFilCE
	TK4->TK4_CODIGO := cCod
	TK4->TK4_DESCRI := aEveNR[nCont]
Next nCont

NGUpdObserv(Replicate('-',61))
NGUpdObserv(STR0984+":")//"Ajuste de Base"
If !lTK5Dic
	/* Grava na TK5 (Eventos da Ordem Inspecao) */
	dbSelectArea("TLD")
	dbGoTop()
	NGTotalMeter(LastRec())
	nSet := 1
	While !Eof()
		NGSetMeter(nSet)
		// Se for um registro da TRB, grava na TK5 os dados que ja' existiam
		dbSelectArea(cTRB)
		dbGoTop()
		If dbSeek(TLD->TLD_FILIAL+TLD->TLD_ORDEM+TLD->TLD_CODTIP)
			dbSelectArea("TK5")
			dbSetOrder(1)
			For nCont := 1 To Len(aEveTLD)
				cEvent := StrZero(nCont,3)
				If !dbSeek((cTRB)->FILIAL+(cTRB)->ORDEM+cEvent)
					RecLock("TK5",.T.)
					TK5->TK5_FILIAL := (cTRB)->FILIAL
					TK5->TK5_ORDEM  := (cTRB)->ORDEM
					TK5->TK5_EVENTO := cEvent
					If !Empty(&(aEveTRB[nCont]))
						TK5->TK5_REALIZ := &(aEveTRB[nCont])
					Else
						TK5->TK5_REALIZ := "2" // Nao
					EndIf
					MsUnlock("TK5")
				EndIf
			Next nCont
		Else // Nao consta na TRB, entao grava os eventos como Nao (2).
			dbSelectArea("TK5")
			dbSetOrder(1)
			For nCont := 1 To Len(aEveTLD)
				cEvent := StrZero(nCont,3)
				If !dbSeek(TLD->TLD_FILIAL+TLD->TLD_ORDEM+cEvent)
					RecLock("TK5",.T.)
					TK5->TK5_FILIAL := TLD->TLD_FILIAL
					TK5->TK5_ORDEM  := TLD->TLD_ORDEM
					TK5->TK5_EVENTO := cEvent
					TK5->TK5_REALIZ := "2" // Nao
					MsUnlock("TK5")
				EndIf
			Next nCont
		EndIf
		nSet++
		dbSelectArea("TLD")
		dbSkip()
	End
	
	/* Deleta a TRB */
	dbSelectArea(cTRB)
	NGDELETRB(cTRB,cArqTRB)
	NGUpdObserv(Space(6)+STR0985+".")//"Aplicado"
Else
	NGUpdObserv(Space(6)+STR0986+".")//"Ajuste já aplicado"
Endif

Return .T.
