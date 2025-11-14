#INCLUDE "UPDMNTCH.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT14 ³ Autor ³Vitor Emanuel Batista  ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria tabela para controle de restricao de acesso ³±±
±±³          ³a usuarios e grupos de usuarios na Arvore Logica            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT14()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fMNT14INI() }
	Local nVersao := 1
	Local bVerEmp := {|| fMNT14VER() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT14INI ³Autor ³Vitor Emanuel Batista  ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT14                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT14INI()	
	
	aSX2 := {}
	aSX3 := {}
	aSXB := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp:= {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TUA",Nil,	STR0001,; //"Restrições de acesso"
									STR0001,; //"Restrições de acesso"
									STR0001,; //"Restrições de acesso"
									NGSX2MODO("TAF"),;
									"TUA_FILIAL+TUA_TIPRES+TUA_TIPO+TUA_GRPUSR"})
									
	aAdd(aSX2,{"TUB",Nil,	STR0002,; //"Itens de restrições de acesso"
									STR0002,; //"Itens de restrições de acesso"
									STR0002,; //"Itens de restrições de acesso"
									NGSX2MODO("TAF"),;
									"TUB_FILIAL+TUB_TIPRES+TUB_TIPO+TUB_GRPUSR+TUB_OPCAO+TUB_CODIGO"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{	"TUA","1",	"TUA_FILIAL+TUA_TIPRES+TUA_TIPO+TUA_GRPUSR",;
									STR0003,; //"Tp. Restri. + Rest.Tipo + Código"
									STR0003,; //"Tp. Restri. + Rest.Tipo + Código"
									STR0003,"S","S"}) //"Tp. Restri. + Rest.Tipo + Código"

	aAdd(aSix,{	"TUB","1",	"TUB_FILIAL+TUB_TIPRES+TUB_TIPO+TUB_GRPUSR+TUB_OPCAO+TUB_CODIGO",;
									STR0004,; //"Tp. Restri. + Tipo + Cód. Tipo + Opção + Código"
									STR0004,; //"Tp. Restri. + Tipo + Cód. Tipo + Opção + Código"
									STR0004,"S","S"}) //"Tp. Restri. + Tipo + Cód. Tipo + Opção + Código"
									
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºINCLUSAO TUA   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3, {"TUA",Nil,"TUA_FILIAL","C",Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0005,STR0005,STR0005,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0006,STR0006,STR0006,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUA",Nil,"TUA_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0007,STR0007,STR0007,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tp. Restri."###"Tp. Restri."###"Tp. Restri."
					STR0008,STR0008,STR0008,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Restrição"###"Tipo Restrição"###"Tipo Restrição"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'If(INCLUI,"1",M->TUA_TIPRES)',;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0009,STR0009,STR0009,;//Box Port.,Box Esp.,Box Ing. //"1=Árvore;2=Distribuição"###"1=Árvore;2=Distribuição"###"1=Árvore;2=Distribuição"
					"","MNT904WHEN('TUA_TIPRES')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUA",Nil,"TUA_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0010,STR0010,STR0010,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo"###"Tipo"###"Tipo"
					STR0010,STR0010,STR0010,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo"###"Tipo"###"Tipo"
					"@!",;//Picture
					'Pertence("12") .And. MNT904TIPO()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'If(INCLUI,"1",M->TUB_TIPO)',;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0011,STR0011,STR0011,;//Box Port.,Box Esp.,Box Ing. //"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUA",Nil,"TUA_GRPUSR","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0012,STR0012,STR0012,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Código"###"Código"###"Código"
					STR0012,STR0012,STR0012,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código"###"Código"###"Código"
					"",;//Picture
					"MNT904GRPUS()",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"GRP",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUA",Nil,"TUA_NOME","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0013,STR0013,STR0013,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Nome"###"Nome"###"Nome"
					STR0013,STR0013,STR0013,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome"###"Nome"###"Nome"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"MNT904NOME()",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","MNT904NOME(.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºINCLUSAO TUB   º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3, {"TUB",Nil,"TUB_FILIAL","C",Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0005,STR0005,STR0005,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0006,STR0006,STR0006,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUB",Nil,"TUB_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0007,STR0007,STR0007,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tp. Restri."###"Tp. Restri."###"Tp. Restri."
					STR0008,STR0008,STR0008,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Restrição"###"Tipo Restrição"###"Tipo Restrição"
					"@!",;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0009,STR0009,STR0009,;//Box Port.,Box Esp.,Box Ing. //"1=Árvore;2=Distribuição"###"1=Árvore;2=Distribuição"###"1=Árvore;2=Distribuição"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUB",Nil,"TUB_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0010,STR0010,STR0010,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo"###"Tipo"###"Tipo"
					STR0010,STR0010,STR0010,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo"###"Tipo"###"Tipo"
					"@!",;//Picture
					"",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0011,STR0011,STR0011,;//Box Port.,Box Esp.,Box Ing. //"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUB",Nil,"TUB_GRPUSR","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0012,STR0012,STR0012,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Código"###"Código"###"Código"
					STR0012,STR0012,STR0012,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código"###"Código"###"Código"
					"",;//Picture
					"",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUB",Nil,"TUB_OPCAO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0014,STR0014,STR0014,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Opção"###"Opção"###"Opção"
					STR0014,STR0014,STR0014,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Opção"###"Opção"###"Opção"
					"@!",;//Picture
					"",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1=ARE;2=CC;3=CT;4=FAM;5=LOC;6=SER;7=TIP;8=TM","1=ARE;2=CC;3=CT;4=FAM;5=LOC;6=SER;7=TIP;8=TM","1=ARE;2=CC;3=CT;4=FAM;5=LOC;6=SER;7=TIP;8=TM",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUB",Nil,"TUB_CODIGO","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0012,STR0012,STR0012,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Código"###"Código"###"Código"
					STR0012,STR0012,STR0012,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código"###"Código"###"Código"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUB",Nil,"TUB_FILTRO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0015,STR0015,STR0015,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Ger. Filtro"###"Ger. Filtro"###"Ger. Filtro"
					STR0016,STR0016,STR0016,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Gerado pelo Filtro"###"Gerado pelo Filtro"###"Gerado pelo Filtro"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0017,STR0017,STR0017,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUB",Nil,"TUB_MARCA ","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0018,STR0018,STR0018,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Marcado"###"Marcado"###"Marcado"
					STR0019,STR0019,STR0019,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Marcado ou Desmarcado"###"Marcado ou Desmarcado"###"Marcado ou Desmarcado"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0020,STR0020,STR0020,;//Box Port.,Box Esp.,Box Ing. //"1=Marcado;2=Desmarcado"###"1=Marcado;2=Desmarcado"###"1=Marcado;2=Desmarcado"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUB",Nil,"TUB_RESTRI","C",50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0021,STR0021,STR0021,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Restrições"###"Restrições"###"Restrições"
					STR0021,STR0021,STR0021,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Restrições"###"Restrições"###"Restrições"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX9,{"TUA",,"TUB","TUA_TIPRES+TUA_TIPO+TUA_GRPUSR","TUB_TIPRES+TUB_TIPO+TUB_GRPUSR","S","1","N"," ","S","S"})
	
	aAdd(aSX9,{"CTT",,"TUB","CTT_CUSTO","TUB_CODIGO","S","1","N","#TUB_OPCAO='1'","S","S"})
	aAdd(aSX9,{"SHB",,"TUB","HB_COD","TUB_CODIGO","S","1","N","#TUB_OPCAO='2'","S","S"})
	aAdd(aSX9,{"ST6",,"TUB","T6_CODFAMI","TUB_CODIGO","S","1","N","#TUB_OPCAO='3'","S","S"})
	aAdd(aSX9,{"TQR",,"TUB","TQR_TIPMOD","TUB_CODIGO","S","1","N","#TUB_OPCAO='4'","S","S"})
	aAdd(aSX9,{"STD",,"TUB","TD_CODAREA","TUB_CODIGO","S","1","N","#TUB_OPCAO='5'","S","S"})	
	aAdd(aSX9,{"STE",,"TUB","TE_TIPOMAN","TUB_CODIGO","S","1","N","#TUB_OPCAO='6'","S","S"})
	aAdd(aSX9,{"ST4",,"TUB","T4_SERVICO","TUB_CODIGO","S","1","N","#TUB_OPCAO='7'","S","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{"TUA_FILIAL",STR0022}) //"Filial do Sistema."
	aAdd(aHelp,{"TUA_TIPRES",STR0023+CRLF+; //"Indica o tipo de restrição que será configurado."
									STR0024+CRLF+; //"1=Árvore"
									STR0025}) //"2=Distribuição"
	aAdd(aHelp,{"TUA_TIPO",STR0026+CRLF+; //"Indica para quem será configurado as permissões."
									STR0027+CRLF+; //"1=Grupo"
									STR0028}) //"2=Usuário"
	aAdd(aHelp,{"TUA_GRPUSR",STR0029}) //"Código do Grupo ou do Usuário."
	aAdd(aHelp,{"TUA_NOME",STR0030}) //"Nome do Grupo ou Usuário"

	aAdd(aHelp,{"TUB_FILIAL",STR0022}) //"Filial do Sistema."
	aAdd(aHelp,{"TUB_TIPRES",STR0023+CRLF+; //"Indica o tipo de restrição que será configurado."
									STR0024+CRLF+; //"1=Árvore"
									STR0025}) //"2=Distribuição"
	aAdd(aHelp,{"TUB_TIPO",STR0026+CRLF+; //"Indica para quem será configurado as permissões."
									STR0027+CRLF+; //"1=Grupo"
									STR0028}) //"2=Usuário"
	aAdd(aHelp,{"TUB_GRPUSR",STR0029}) //"Código do Grupo ou do Usuário."
	aAdd(aHelp,{"TUB_OPCAO",STR0031+CRLF+; //"Identifica a opção de permissão dada."
									STR0032+CRLF+; //"1=Centro de Custo"
									STR0033+CRLF+; //"2=Centro de Trabalho"
									STR0034+CRLF+; //"3=Família de Bens"
									STR0035+CRLF+; //"4=Tipo de Modelo"
									STR0036+CRLF+; //"5=Área de Manutenção"
									STR0037+CRLF+; //"6=Tipo de Manutenção"
									STR0038+CRLF+; //"7=Serviço"
									STR0039}) //"8=Árvore"

	aAdd(aHelp,{"TUB_CODIGO",STR0040}) //"Código do registro, de acordo com a opção informada."
	aAdd(aHelp,{"TUB_FILTRO",STR0041+CRLF+; //"Indica se registro da TAF foi gerado pelo filtro ou se foi marcado manualmente."
									STR0042+CRLF+; //"1=Sim"
									STR0043}) //"2=Não"
									
	aAdd(aHelp,{"TUB_MARCA ",STR0044+CRLF+; //"Indica se registro da TAF está marcado ou desmarcado."
									STR0045+CRLF+; //"1=Marcado"
									STR0046}) //"2=Desmarcado"

	aAdd(aHelp,{"TUB_RESTRI",STR0047}) //"Indica quais são as permissões do usuário para cada Bem/Localização."
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT14VER ³Autor ³Vitor Emanuel Batista  ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que verifica se a empresa podera ser atualizada      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT14                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT14VER()

	If !AliasInDic("TQR")
		NGUpdObserv(STR0048,.f.) //"Empresa não possui a tabela TQR(Tipo Modelo)"
		Return .F.
	EndIf

Return .T.
