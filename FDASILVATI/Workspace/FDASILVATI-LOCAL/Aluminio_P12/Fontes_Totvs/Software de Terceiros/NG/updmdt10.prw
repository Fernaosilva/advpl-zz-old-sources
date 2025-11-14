#Include "Protheus.ch"
#Include "UpdNgCH.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDMDT10  ºAutor  ³Denis Hyroshi Souza º Data ³  20/08/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a tabela TK7 para permitir gerar encaminhamento       º±±
±±º          ³ ao especialista.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTabelas   ³ TK7 - ENCAMINHAMENTO AO ESPECIALISTA                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT10()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT10INI() }
	Local nVersao := 01
	Local bFinish := {||}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT10INI ºAutor  ³Denis Hyroshi Souza º Data ³  20/08/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem feitas nos dicionarios.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT10INI()

Local nSizeFil:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(TM0->TM0_FILIAL)) // Tamanho da Filial
// Define o compartilhamento

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("TM0")
	cModo := SX2->X2_MODO
Else
	cModo := "E"
Endif

aSX6  := {}
aSX2  := {}
aSIX  := {}
aSX3  := {}
aSx7  := {}
aSXB  := {}
aHelp := {}

aAdd(aSX2,{"TK7",Nil,"ENCAMINHAMENTO AO ESPECIALISTA","ENCAMINHAMENTO AO ESPECIALISTA","ENCAMINHAMENTO AO ESPECIALISTA",cModo,"TK7_FILIAL+TK7_NUMFIC+TK7_CODESP+DTOS(TK7_DATAEN)"})

aAdd(aSIX,{"TK7","1","TK7_FILIAL+TK7_NUMFIC+TK7_CODESP+DTOS(TK7_DATAEN)",;
			"Ficha Medica + Especialidade + Data",;
			"Ficha Medica + Especialidade + Data",;
			"Ficha Medica + Especialidade + Data","S","S"})

aAdd(aSIX,{"TK7","2","TK7_FILIAL+TK7_CODESP+TK7_NUMFIC+DTOS(TK7_DATAEN)",;
			"Especialidade + Ficha Medica + Data",;
			"Especialidade + Ficha Medica + Data",;
			"Especialidade + Ficha Medica + Data","S","S"})

aAdd(aSX3,{	'TK7',Nil,'TK7_FILIAL','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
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

aAdd(aSX3,{	'TK7',Nil,'TK7_NUMFIC','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ficha Medica","Ficha Medica","Ficha Medica",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Ficha Medica","Ficha Medica","Ficha Medica",; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'999999999',;//Picture
				'MDT925FIC()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TM0',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','MDT925WHEN()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK7',Nil,'TK7_NOMFIC','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome","Nome","Nome",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Nome","Nome","Nome",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TM0->(VDISP(TK7->TK7_NUMFIC,"TM0_NOMFIC"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','POSICIONE("TM0",1,XFILIAL("TM0")+TK7->TK7_NUMFIC,"TM0_NOMFIC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK7',Nil,'TK7_CODESP','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cod. Especi.","Cod. Especi.","Cod. Especi.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Codigo Especialidade","Codigo Especialidade","Codigo Especialidade",; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'MDT925ESP()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TOG',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK7',Nil,'TK7_NOMESP','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Especialidad","Especialidad","Especialidad",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Especialidade","Especialidade","Especialidade",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IF(!INCLUI,SUBSTR(POSICIONE("TOG",1,XFILIAL("TOG")+TK7->TK7_CODESP,"TOG_NOME"),1,20),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','POSICIONE("TOG",1,XFILIAL("TOG")+TK7->TK7_CODESP,"TOG_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK7',Nil,'TK7_DATAEN','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Data Encam.","Data Encam.","Data Encam.",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Data Encaminhamento","Data Encaminhamento","Data Encaminhamento",; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'dDataBase',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'',' ',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK7',Nil,'TK7_DATAEX','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Data Exame","Data Exame","Data Exame",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Data dos Exames","Data dos Exames","Data dos Exames",; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'',' ',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSx7,{'TK7_CODESP',"001",;
   		  "TOG->TOG_NOME",;
			  "TK7_NOMESP","P","S","TOG",1,'xFilial("TOG")+M->TK7_CODESP'," ","S"})
aAdd(aSx7,{'TK7_NUMFIC',"001",;
   		  "TM0->TM0_NOMFIC",;
			  "TK7_NOMFIC","P","S","TM0",1,'xFilial("TM0")+M->TK7_NUMFIC'," ","S"})

aAdd(aHelp,{"TK7_FILIAL"	,"Filial do Sistema." })
aAdd(aHelp,{"TK7_NUMFIC"	,"Ficha Médica do paciente encaminhado ao especialista." })
aAdd(aHelp,{"TK7_NOMFIC"	,"Nome do paciente encaminhado ao especialista." })
aAdd(aHelp,{"TK7_CODESP"	,"Código da Especialidade." })
aAdd(aHelp,{"TK7_NOMESP"	,"Nome da Especialidade Médica." })
aAdd(aHelp,{"TK7_DATAEN"	,"Data do encaminhamento ao especialista." })
aAdd(aHelp,{"TK7_DATAEX"	,"Data de realização dos exames ou diagnóstico médico." })

Return .T.
