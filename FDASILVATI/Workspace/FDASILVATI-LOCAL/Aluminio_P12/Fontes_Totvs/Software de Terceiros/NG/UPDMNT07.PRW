#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT07 ³ Autor ³Vitor Emanuel Batista  ³ Data ³30/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria tabela e campos para Planta Grafica         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT07()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fMNT07INI() }
	Local nVersao := 1
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT56INI ³Autor ³Vitor Emanuel Batista  ³ Data ³30/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT07                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT07INI()	

	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp:= {}
	aSx3Alter := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{'TAF'})
	aAdd(aSX2,{'TU0',Nil,	'Opções de Imagens da PG',;
									'Opções de Imagens da PG',;
									'Opções de Imagens da PG',;
									"C",;
									'TU0_FILIAL+TU0_OPCAO'})

	aAdd(aSX2,{'TU1',Nil,	'Imagens da Opção da PG',;
									'Imagens da Opção da PG',;
									'Imagens da Opção da PG',;
									"C",;
									'TU1_FILIAL+TU1_OPCAO+TU1_TIPIMG+TU1_IMAGEM'})								
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{	'TU0',"1",	'TU0_FILIAL+TU0_OPCAO',;
									'Codigo',;
									'Codigo',;
									'Codigo',"S","S"})

	aAdd(aSix,{	'TU0',"2",	'TU0_FILIAL+TU0_DESCRI',;
									'Nome da Opção',;
									'Nome da Opção',;
									'Nome da Opção',"S","S"})

	aAdd(aSix,{	'TU1',"1",	'TU1_FILIAL+TU1_OPCAO+TU1_TIPIMG+TU1_IMAGEM',;
									'Opcao + Tipo + Imagem',;
									'Opcao + Tipo + Imagem',;
									'Opcao + Tipo + Imagem',"S","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSx3Alter,{"TAF","TAF_INDCON","X3_VALID","PERTENCE('0123')"})
	aAdd(aSx3Alter,{"TAF","TAF_INDCON","X3_CBOX","0=Ilustração;1=Bem;2=Local"})
	aAdd(aSx3Alter,{"TAF","TAF_INDCON","X3_CBOXENG","0=Ilustração;1=Asset;2=Location"})
	aAdd(aSx3Alter,{"TAF","TAF_INDCON","X3_CBOXSPA","0=Ilustração;1=Bien;2=Local"})


	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºINCLUSAO TU0   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3, {'TU0',Nil,'TU0_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Filial','Sucursal','Branch',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Filial do Sistema','Sucursal','Branch of the System',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU0',Nil,'TU0_OPCAO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Codigo","Codigo","Code",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Codigo da Opcao","Codigo da Opcao","Codigo da Opcao",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'EXISTCHAV("TU0",M->TU0_OPCAO,1)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU0',Nil,'TU0_DESCRI','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Descrição","Descripcion","Description",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Descrição da Opção","Descrição da Opção","Descrição da Opção",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU0',Nil,'TU0_VISIBL','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Visível","Visível","Visível",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Item Visível","Item Visível","Item Visível",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI,"1",TU0->TU0_VISIBL)',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','M->TU0_PROPRI == "2"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU0',Nil,'TU0_PROPRI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Proprietário","Proprietário","Proprietário",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Proprietário","Proprietário","Proprietário",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'If(INCLUI,"2",TU0->TU0_PROPRI)',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Microsiga;2=Usuario','1=Microsiga;2=Usuario','1=Microsiga;2=Usuario',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºINCLUSAO TU1   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3, {'TU1',Nil,'TU1_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Filial','Sucursal','Branch',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Filial do Sistema','Sucursal','Branch of the System',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_OPCAO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Código Opção","Codigo Opção","Option Code",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Código da Opção","Codigo Opcao","Option Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'EXISTCPO("TU1",M->TU1_OPCAO,1)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_TIPIMG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Tipo Imagem","Tipo Imagem","Tipo Imagem",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Tipo de Imagem","Tipo de Imagem","Tipo de Imagem",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12") .And. MNA906VLTI()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI,"2",TU1->TU1_TIPIMG)',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Compilada;2=Diretório','1=Compilada;2=Diretório','1=Compilada;2=Diretório',;//Box Port.,Box Esp.,Box Ing.
					'','MNA906WNGD()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_IMAGEM','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Imagem","Imagem","Image",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Imagem","Imagem","Image",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					"MNA906VLIM()",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','MNT906IMG(aCols[n,1],"TU1_IMAGEM",aCols[n,2])','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_DESCRI','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Descrição","Descripcion","Description",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Descrição da Imagem","Descricao da Imagem","Descricao da Imagem",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TU1',Nil,'TU1_TOOLTI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"ToolTip","ToolTip","ToolTip",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"ToolTip","ToolTip","ToolTip",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_VISIBL','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Visível","Visível","Visível",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Item Visível","Item Visível","Item Visível",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI,"1",TU1->TU1_VISIBL)',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TU1',Nil,'TU1_PROPRI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Proprietário","Proprietário","Proprietário",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Proprietário","Proprietário","Proprietário",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'"2"',;//Relacao
					'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Microsiga;2=Usuario','1=Microsiga;2=Usuario','1=Microsiga;2=Usuario',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºINCLUSAO TAF   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{	'TAF',Nil,'TAF_PLANTA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Planta Gráf.","Planta Gráf.","Planta Gráf.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Planta Gráfica","Planta Gráfica","Planta Gráfica",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,"2",M->TAF_PLANTA)',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_TIPIMG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Tipo Imagem","Tipo Imagem","Tipo Imagem",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Tipo de Imagem","Tipo de Imagem","Tipo de Imagem",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Compilada;2=Diretório','1=Compilada;2=Diretório','1=Compilada;2=Diretório',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_IMAGEM','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Imagem","Imagem","Image",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Imagem","Imagem","Image",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_POSX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Posicao em X","Posicao em X","Posicao em X",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Posicao em X","Posicao em X","Posicao em X",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAF',Nil,'TAF_POSY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Posicao em Y","Posicao em Y","Posicao em Y",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Posicao em Y","Posicao em Y","Posicao em Y",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_TAMX','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Largura","Largura","Largura",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Largura da Imagem","Largura da Imagem","Largura da Imagem",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAF',Nil,'TAF_TAMY','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Altura","Altura","Altura",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Altura da Imagem","Altura da Imagem","Altura da Imagem",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAF',Nil,'TAF_MOVBLO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Movim. Bloq.","Movim. Bloq.","Movim. Bloq.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Movimentação Bloqueada","Movimentação Bloqueada","Movimentação Bloqueada",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_EVENTO','C',250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Eventos PG","Eventos PG","Eventos PG",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Eventos da Planta Grafica","Eventos da Planta Grafica","Eventos da Planta Grafica",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAF',Nil,'TAF_ALERTX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Alerta em X","Alerta em X","Alerta em X",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Alerta em X","Alerta em X","Alerta em X",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAF',Nil,'TAF_ALERTY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Alerta em Y","Alerta em Y","Alerta em Y",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Alerta em Y","Alerta em Y","Alerta em Y",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSXB,{"MNTGEN","1","01","RE","Consulta","Consulta","Consulta" ,"SX5"})
	aAdd(aSXB,{"MNTGEN","2","01","01","","","","&cMntGenFun"})
	aAdd(aSXB,{"MNTGEN","5","01","","","","","&cMntGenRet"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//aSX9 := {}
	//aAdd(aSX9,{"TU1","001","TU0","TU1_OPCAO","TU0_OPCAO","S","1","N"," ","S","S"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	//TU0
	aAdd(aHelp,{'TU0_FILIAL','Filial do Sistema.'})
	aAdd(aHelp,{'TU0_OPCAO','Código da opção da biblioteca gráfica.'})
	aAdd(aHelp,{'TU0_DESCRI','Descrição da opção da biblioteca gráfica.'})
	aAdd(aHelp,{'TU0_VISIBL','Indica se a biblioteca gráfica será visivel no Modo Edição da Planta Gráfica.'})
	aAdd(aHelp,{'TU0_PROPRI','Indica o proprietário da biblioteca gráfica.'})

	//TU1	
	aAdd(aHelp,{'TU1_FILIAL','Filial do Sistema.'})
	aAdd(aHelp,{'TU1_OPCAO','Código da opção da biblioteca gráfica.'})
	aAdd(aHelp,{'TU1_TIPIMG','Define o tipo de imagem. '+CRLF+;
						'Opção 1 indica que a imagem informada está compilada no RPO.'+CRLF+;
						'Opção 2 indica que a imagem informada foi importada para o arquivo sigaadv.bmr no diretório do dicionário de dados.'})
	aAdd(aHelp,{'TU1_IMAGEM','Nome e extensão da imagem.'})
	aAdd(aHelp,{'TU1_DESCRI','Breve descrição da imagem.'})
	aAdd(aHelp,{'TU1_TOOLTI','Descrição exibida ao posicionar o mouse sobre a imagem no menu de imagens no Modo de Edição.'})
	aAdd(aHelp,{'TU1_VISIBL','Indica se a imagem será visivel na biblioteca gráfica no Modo Edição da Planta Gráfica.'})
	aAdd(aHelp,{'TU1_PROPRI','Indica o proprietário da imagem.'})

	//TAF
	aAdd(aHelp,{'TAF_TIPIMG','Tipo de imagem.'})
	aAdd(aHelp,{'TAF_IMAGEM','Nome e extensão da imagem.'})
	aAdd(aHelp,{'TAF_POSX','Posição em X da imagem na planta.'})
	aAdd(aHelp,{'TAF_POSY','Posição em Y da imagem na planta.'})
	aAdd(aHelp,{'TAF_TAMX','Largura da imagem.'})
	aAdd(aHelp,{'TAF_TAMY','Altura da imagem.'})
	aAdd(aHelp,{'TAF_MOVBLO','Indica se a imagem poderá ser movimentada em Modo de Edição.'+CRLF+;
					'1=Sim'+CRLF+;
					'2=Não'})
	aAdd(aHelp,{'TAF_PLANTA','Indica se esta localização é uma Planta Gráfica.'+CRLF+;
					'1=Sim'+CRLF+;
					'2=Não'})
	aAdd(aHelp,{'TAF_EVENTO','Conjunto de caracteres informando os eventos executados pela Planta Gráfica.'})
	aAdd(aHelp,{'TAF_ALERTX','Posição em X do alerta sobre a imagem.'})
	aAdd(aHelp,{'TAF_ALERTY','Posição em Y do alerta sobre a imagem.'})
	

Return