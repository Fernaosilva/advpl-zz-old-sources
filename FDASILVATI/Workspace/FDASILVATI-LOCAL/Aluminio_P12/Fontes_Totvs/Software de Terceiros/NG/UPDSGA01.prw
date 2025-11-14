#Include "Protheus.ch"

#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSGA01  ³ Autor ³ Marcos Wagner Junior  ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina p/criacao de campos de integracao SGA x MNT          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGASGA                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDSGA01()
	Local cModulo := "SGA" 
	Local bPrepar := {|| UPDSGA01INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {||}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSGA01INI³Autor ³ Marcos Wagner Junior  ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDSGA01                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDSGA01INI()

***************************************************
// -- Alteracao do SX2
***************************************************
aSX2 := {}

//Ocorrencias
aAdd(aSX2,{"TB0",Nil,Nil,NIL,Nil,Nil,Nil})

***************************************************
// -- Alteracao do SX3
***************************************************
aSX3 := {}

aAdd(aSX3,{	'TB0',Nil,'TB0_FILORD','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Filial Ordem","Suc. Serv.","Branch Order",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Filial da Ordem Servico","Sucursal Orden Servicio","Branch Order Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TB0',Nil,'TB0_ORDEM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Ordem Serv.","Ord. Serv.","Serv.Order",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Numero da Ordem Servico","Nro.de Orden de Servicio","Service Order Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TB0',Nil,'TB0_NUMSEQ','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Sequencial","Secuencia","Sequential",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Numeracao sequencial","Numeracion Secuencial","Sequential Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
***************************************************
// -- Alteracao de Helps
***************************************************				
aHelp := {}

aAdd(aHelp,{"TB0_FILORD","Filial da ordem de serviço relacionada à ocorrência."})
aAdd(aHelp,{"TB0_ORDEM" ,"Numero da ordem de serviço relacionada à ocorrência."})
aAdd(aHelp,{"TB0_NUMSEQ","Numero sequencial da tabela de movimentações (SD3) relacionado à ocorrência."})

Return