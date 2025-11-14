#Include "Protheus.ch"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT06 ³ Autor ³Andrey Martim Pegorini ³ Data ³07/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que altera a nomenclatura do campo TNP_EMITEN e do   ³±±
±±³          ³campo TNP_NOME, e cria o campo TNP_INDFUN                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT06()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT06INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := Nil
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT06INI ³Autor ³Andrey Martim Pegorini ³ Data ³07/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT62                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT06INI()	
	
	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter 	 := {}
	aSX3 		 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	                   
	aAdd (aSX2, {"TNP",Nil,Nil,Nil,Nil,Nil})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSix,{ 'TNP',"1", 'TNP_FILIAL+TNP_EMITEN',;
									'Cod. Emiten.',;
									'Cod. Emiten.',;
									'Cod. Emiten.',"S","S"})
									
	aAdd(aSix,{ 'TNP',"2", 'TNP_FILIAL+TNP_NOME',;
									'Nome Emiten.',;
									'Nome Emiten.',;
									'Nome Emiten.',"S","S"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	
	// ----------------- Titulo Codigo do Emitente-----------------
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_TITULO","Cod. Emiten."})
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_TITSPA",""})
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_TITENG",""})
	
	// ------------------ Descricao Codigo do Emitente----------------------------------
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_DESCRIC","Cod. Emit. de Atest/Aut"})
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_DESCSPA",""})
	aAdd(aSx3Alter,{"TNP","TNP_EMITEN","X3_DESCENG",""})
	
	// ------------------ Titulo Nome do Emitente-----------------
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_TITULO","Nome Emiten."})
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_TITSPA",""})
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_TITENG",""})
	
	// ------------------ Descricao Nome do Emitente--------------------------------
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_DESCRIC","Nome Emit. de Atest/Aut"})
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_DESCSPA",""})
	aAdd(aSx3Alter,{"TNP","TNP_NOME","X3_DESCENG",""})
				
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º                                           TNP                                       º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
					
	aAdd(aSX3,{'TNP',Nil,'TNP_INDFUN','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Funcao','','',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					'Funcao do Usuario','','',;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("SX5", "P1" + M->TNP_INDFUN, 1)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'P1',0,X3_OBRIGATORIO,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'',;//Box Port.
					'','',;//Box Esp.,Box Ing.
					'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',''} )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TNP',Nil,'TNP_DESFUN','C',30,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					'Desc. Funcao','','',;//Tit. Port.,Tit.Esp.,Tit.Ing. //###"Desc. Funcao"
					'Descricao da Funcao','','',;//Desc. Port.,Desc.Esp.,Desc.Ing. //###"Descrição da Função"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'Tabela("P1",M->TNP_INDFUN,.F.)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','Tabela("P1", TNP->TNP_INDFUN, .F.)','',''})//PictVar,When,Ini BRW,GRP SXG,Folder

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º                                           TNP                                       º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	
	aAdd(aHelp,{'TNP_INDFUN','Função do Usuário'})
	aAdd(aHelp,{'TNP_DESFUN','Descrição da Função do Usuário'})
									 
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	
	aAdd(aSX7,{"TNP_INDFUN","001","Tabela('P1',M->TNP_INDFUN,.F.)","TNP_DESFUN","P","N",,0,,,"S"})	

Return