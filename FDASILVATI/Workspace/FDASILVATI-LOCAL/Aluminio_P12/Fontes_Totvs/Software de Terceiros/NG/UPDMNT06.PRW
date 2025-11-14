#Include "Protheus.ch"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 
#define X3_RESERV_NAOUSADO "€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#define X3_RESERV_OBRIGAT 'A€'
#define X3_OBRIGAT '€'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT06  ³ Autor ³Vitor Emanuel Batista  ³ Data ³21/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria tabelas e campos para rotinas de Gestao de  ³±±
±±³          ³Mao de Obra                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT06()
	Local cModulo := "MNT" 
	Local bPrepar := {|| UPDMNT06INI() }
	Local nVersao := 01
	Local bFinish := {||}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT06INI³Autor ³Vitor Emanuel Batista  ³ Data ³21/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT06                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT06INI()	

	//Inicializa variaveis
	aSIX := {}
	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aHelp:= {}
	aSX9 := {}

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{'TTJ',Nil,	'TABELA DE TIPOS DE HORAS DA MDO',;
									'TABELA DE TIPOS DE HORAS DA MDO',;
									'TABELA DE TIPOS DE HORAS DA MDO',;
									'C',;
									'TTJ_FILIAL+TTJ_TPHORA'})

	aAdd(aSX2,{'TTL',Nil,	'REPORTE DE HORAS DA MDO',;
									'REPORTE DE HORAS DA MDO',;
									'REPORTE DE HORAS DA MDO',;
									'C',;
									'TTL_FILIAL+TTL_CODFUN+DTOS(TTL_DTINI)+TTL_HRINI+DTOS(TTL_DTFIM)+TTL_HRFIM'})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	    
	aAdd(aSix,{	'TTJ',"1",'TTJ_FILIAL+TTJ_TPHORA','Tipo Hora','Tipo Hora','Tipo Hora',"S","S"})
	aAdd(aSix,{	'TTL',"1",'TTL_FILIAL+TTL_CODFUN+DTOS(TTL_DTINI)+TTL_HRINI+DTOS(TTL_DTFIM)+TTL_HRFIM',;
					'Cod Func. + Dt. Início + Dt. Fim + Hr. Início + Hr. Fim',;
					'Cod Func. + Dt. Início + Dt. Fim + Hr. Início + Hr. Fim',;
					'Cod Func. + Dt. Início + Dt. Fim + Hr. Início + Hr. Fim',"S","S"})
	aAdd(aSix,{	'TTL',"2",'TTL_FILIAL+TTL_TPHORA','Tipo Hora','Tipo Hora','Tipo Hora',"S","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSX3, {'TTJ',Nil,'TTJ_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Filial','Sucursal','Branch',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Filial do Sistema','Sucursal','Branch of the System',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_USADO_NAOUSADO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_NAOUSADO,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTJ',Nil,'TTJ_TPHORA','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Tipo Hora","Tipo Hora","Tipo Hora",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Tipo de Hora","Tipo de Hora","Tipo de Hora",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'EXISTCHAV("TTJ",M->TTJ_TPHORA)',;//Valid
					X3_USADO_NAOALTERA,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	aAdd(aSX3,{	'TTJ',Nil,'TTJ_DESCRI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Descrição","Descrição","Descrição",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Descrição do Tipo de Hora","Descrição do Tipo de Hora","Descrição do Tipo de Hora",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	aAdd(aSX3,{	'TTJ',Nil,'TTJ_CLASSI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Classific.","Classific.","Classific.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Classificação","Classificação","Classificação",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'PERTENCE("IP")',;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'I=Improdutivas;P=Produtivas','I=Improdutivas;P=Produtivas','I=Improdutivas;P=Produtivas',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	aAdd(aSX3,{	'TTJ',Nil,'TTJ_USACAL','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Usa Calend.","Usa Calend.","Use Calendar",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Usa Calendario","Usa Calendario","Use Calendar",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'PERTENCE("SN")',;//Valid
					X3_USADO_EMUSO,;//Usado
					'IF(INCLUI,"N",TTJ->TTJ_USACAL)',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'S=Sim;N=Nao','S=Si;N=No','S=Yes;N=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//------------------------------------------TTL-------------------------------------------
	
	aAdd(aSX3, {'TTL',Nil,'TTL_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Filial','Sucursal','Branch',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Filial do Sistema','Sucursal','Branch of the System',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_USADO_NAOUSADO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_NAOUSADO,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_CODFUN','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Cod. Func.","Cod. Func.","Cod. Func.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Código Funcionário","Código Funcionário","Código Funcionário",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'EXISTCPO("ST1",M->TTL_CODFUN) .And. MNT992DTHR()',;//Valid
					X3_USADO_NAOALTERA,;//Usado
					'',;//Relacao
					'ST1',0,X3_RESERV_OBRIGAT,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	aAdd(aSX3,{	'TTL',Nil,'TTL_NOMFUN','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Nome","Nombre","Name",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Nome","Nombre","Name",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_USADO_EMUSO,;//Usado
					'ST1->(VDISP(TTL->TTL_CODFUN,"SUBSTR(ST1->T1_NOME,1,20)"))',;//Relacao
					'',0,X3_RESERV_NAOUSADO,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','IF(ST1->(dbSeek(xFilial("ST1")+TTL->TTL_CODFUN)),ST1->T1_NOME,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_TPHORA','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Tipo Hora","Tipo Hora","Tipo Hora",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Tipo de Hora","Tipo de Hora","Tipo de Hora",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'EXISTCPO("TTJ",M->TTL_TPHORA) .And. MNT992DTHR()',;//Valid
					X3_USADO_NAOALTERA,;//Usado
					'',;//Relacao
					'TTJ',0,X3_RESERV_OBRIGAT,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TTL',Nil,'TTL_NOMTPH','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Descrição","Descrição","Descrição",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Descrição do Tipo Hora","Descrição do Tipo Hora","Descrição do Tipo Hora",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_USADO_EMUSO,;//Usado
					'TTJ->(VDISP(TTL->TTL_TPHORA,"SUBSTR(TTJ->TTJ_DESCRI,1,20)"))',;//Relacao
					'',0,X3_RESERV_NAOUSADO,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','IF(TTJ->(dbSeek(xFilial("TTJ")+TTL->TTL_TPHORA)),TTJ->TTJ_DESCRI,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_QUANTI','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Quant. Hora","Quant. Hora","Quant. Hora",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Quantidade de Horas","Quantidade de Horas","Quantidade de Horas",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'999,999.99',;//Picture
					'NAOVAZIO(M->TTL_QUANTI) .AND. POSITIVO() .AND. MNT992DTHR()',;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	aAdd(aSX3,{	'TTL',Nil,'TTL_DTINI','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Dt. Início","Dt. Início","Dt. Início",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Data Início","Data Início","Data Início",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'If(!Empty(M->TTL_DTFIM),VALDATA(M->TTL_DTINI,M->TTL_DTFIM,"DATAMAIOR"),.T.) .And. MNT992DTHR()',;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TTL',Nil,'TTL_HRINI','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Hr. Início","Hr. Início","Hr. Início",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Hora Início","Hora Início","Hora Início",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99:99',;//Picture
					"IIF(AllTrim(M->TTL_HRINI) != ':',NGVALHORA(M->TTL_HRINI) .And. MNT992DTHR(),.t.)",;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_DTFIM','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Dt. Fim","Dt. Fim","Dt. Fim",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Data Fim","Data Fim","Data Fim",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'VALDATA(M->TTL_DTINI,M->TTL_DTFIM,"DATAMENOR") .And. MNT992DTHR()',;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_HRFIM','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Hr. Fim","Hr. Fim","Hr. Fim",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Hora Fim","Hora Fim","Hora Fim",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99:99',;//Picture
					"IIF(AllTrim(M->TTL_HRFIM) != ':',NGVALHORA(M->TTL_HRFIM) .And. MNT992DTHR(),.t.)",;//Valid
					X3_USADO_EMUSO,;//Usado
					'',;//Relacao
					'',0,X3_RESERV_OBRIGAT,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGAT,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TTL',Nil,'TTL_TIPOHO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Tipo Hora","Tipo Hora","Tipo Hora",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Tipo de Hora","Tipo de Hora","Tipo de Hora",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_USADO_NAOUSADO,;//Usado
					'If(INCLUI,ALLTRIM(GETMV("MV_NGUNIDT")),TTL->TTL_TIPOHO)',;//Relacao
					'',0,X3_RESERV_NAOUSADO,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	dbSelectArea("SX3")
	dbSetOrder(02)
	dbSeek("TL_HREXTRA")
	aAdd(aSX3,{'TTL',Nil,"TTL_PCTHRE","N",06,2,;           //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            SX3->X3_TITULO,SX3->X3_TITSPA,SX3->X3_TITENG,;       //Tit. Port.,Tit.Esp.,Tit.Ing. 
	            SX3->X3_DESCRIC,SX3->X3_DESCSPA,SX3->X3_DESCENG,;    //Desc. Port.,Desc.Esp.,Desc.Ing.
	            "999.99",;                                           //Picture
	            "Positivo()" ,;                                      //Valid
	            X3_USADO_EMUSO,;                                     //Usado
	            "IF(INCLUI,0,TTL->TTL_PCTHRE)" ,;                    //Relacao
	            " ",1,X3_RESERV_NAOUSADO," "," ",;                   //F3,Nivel,Reserv,Check,Trigger
	            "S","S","A","R"," ",;                                //Propri,Browse,Visual,Context,Obrigat
	            " ",;                                                //VldUser
	            " "," "," ",;                                        //Box Port.,Box Esp.,Box Ing.
	            " "," "," "," "," "     })                           //PictVar,When,Ini BRW,GRP SXG,Folder

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSXB,{"TTJ   ","1","01","DB" ,"Tipo de Horas da MDO","Tipo de Horas da MDO","Tipo de Horas da MDO" ,"TTJ"})
	aAdd(aSXB,{"TTJ   ","2","01","01" ,"Tipo Hora","Tipo Hora","Tipo Hora",""})
	aAdd(aSXB,{"TTJ   ","4","01","01" ,"Tipo Hora","Tipo Hora","Tipo Hora","TTJ_TPHORA"})
	aAdd(aSXB,{"TTJ   ","4","01","02" ,"Descricao","Descricao","Descricao","TTJ_DESCRI"})
	aAdd(aSXB,{"TTJ   ","4","01","03" ,"Classificação","Classificação","Classificação","NGRETSX3BOX('TTJ_CLASSI',TTJ_CLASSI)"})
	aAdd(aSXB,{"TTJ   ","4","01","04" ,"Usa Calend.","Usa Calend.","Usa Calend.","NGRETSX3BOX('TTJ_USACAL',TTJ_USACAL)"})	
	aAdd(aSXB,{"TTJ   ","5","01","","","","","TTJ->TTJ_TPHORA"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSx7,{"TTL_CODFUN","001","ST1->T1_NOME","TTL_NOMFUN","P","S","ST1",1,'xFilial("ST1")+M->TTL_CODFUN'," "," "})	
	aAdd(aSx7,{"TTL_TPHORA","001","TTJ->TTJ_DESCRI","TTL_NOMTPH","P","S","TTJ",1,'xFilial("TTJ")+M->TTL_TPHORA'," "," "})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX9,{"TTJ",Nil,"TTL","TTJ_TPHORA","TTL_TPHORA","S","1","N"," ","S","S"})
	aAdd(aSX9,{"ST1",Nil,"TTL","T1_CODFUNC","TTL_CODFUN","S","1","N"," ","S","S"})
	
	AtuHelp()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  AtuHelp  ³Autor ³Vitor Emanuel Batista  ³ Data ³21/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega array de help dos campos criados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT06                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuHelp()

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELP TTJº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{'TTJ_FILIAL','Filial do Sistema.'})
	aAdd(aHelp,{'TTJ_TPHORA','Código do tipo de hora do reporte.'})
	aAdd(aHelp,{'TTJ_DESCRI','Descrição do tipo de hora do reporte.'})
	aAdd(aHelp,{'TTJ_CLASSI','Classificação do tipo de hora como produtiva ou improdutiva.'+CHR(13)+'1=Improdutivas;2=Produtivas.'})
	aAdd(aHelp,{'TTJ_USACAL','Identifica se no reporte de horas será verificado ou não o calendário do funcionário, a fins de cálculo.'})	

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELP TTLº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{'TTL_FILIAL','Filial do Sistema.'})
	aAdd(aHelp,{'TTL_CODFUN','Código do funcionário.'})
	aAdd(aHelp,{'TTL_NOMFUN','Nome do funcionário.'})	
	aAdd(aHelp,{'TTL_TPHORA','Código do tipo de hora'})
	aAdd(aHelp,{'TTL_NOMTPH','Descrição do tipo de hora'})
	
	aAdd(aHelp,{'TTL_QUANTI','Quantidade de horas do reporte do funcionário.'})
	aAdd(aHelp,{'TTL_DTINI','Data de início do reporte do funcionário.'})
	aAdd(aHelp,{'TTL_HRINI','Hora de início do reporte do funcionário.'})
	aAdd(aHelp,{'TTL_DTFIM','Data fim do reporte do funcionário.'})
	aAdd(aHelp,{'TTL_HRFIM','Hora fim do reporte do funcionário.'})
	aAdd(aHelp,{'TTL_PCTHRE','Percentual a ser aplicado ao custo da mão-de-obra alocada para a ordem de serviço, referente ao trabalho em hora extra.'})
	aAdd(aHelp,{'TTL_TIPOHO','Indica o tipo de hora.'})

Return