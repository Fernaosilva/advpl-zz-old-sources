#Include "Protheus.ch"
#Include "UPDMDTCH1.ch" // Criado .ch por nao ter que utilizar muitas STR no UPDMDTCH1

#define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT84	
UPDATE para adequacao do SIGAMDT para o programa eSocial.

@return Nil

@sample
U_UPDMDT84()

@author Guilherme Benkendorf
@since 24/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT84()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDTINI84() }
	Local bFinish := {|| fMDTFIM84() }
	Local bVerEmp	 := {|| fMDTVER84() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish, bVerEmp)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTINI84
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fMDTINI84()

@author Guilherme Benkendorf
@since 24/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTINI84()
	Local nTamPad	  := 80
	Local nTamPad2 := 100
	Local nTamCod	  := 9
	Local nTamTar	  := 254
	Local nTamBai	  := 30
	
	aSIX	:= {}
	aSX2	:= {}
	aHelp	:= {}
	aSX3	:= {}
	aSX7	:= {}
	aSXB	:= {}
	
	//----------------------
	// CRIA SIX
	//----------------------
	
	aAdd( aSIX,{"TIL","1","TIL_FILIAL+TIL_CNES"		,STR0025+" + "+STR0901,; //Filial + Cód. CNES
															 STR0025+" + "+STR0901,;
															 STR0025+" + "+STR0901,"S","   "," "})
	
	aAdd( aSIX,{"TIL","2","TIL_FILIAL+TIL_ESTAB"		,STR0025+" + "+STR0904,; //Filial + Estabelecimento
															 STR0025+" + "+STR0904,;
															 STR0025+" + "+STR0904,"S","   "," "})

	//Indices para os campos do vinculo do eSocial.
	aAdd( aSIX,{"TOI","3","TOI_FILIAL+TOI_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TNH","3","TNH_FILIAL+TNH_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TNH","4","TNH_FILIAL+TNH_ESOC1"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TNG","3","TNG_FILIAL+TNG_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TMA","3","TMA_FILIAL+TMA_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TOJ","3","TOJ_FILIAL+TOJ_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TMK","5","TMK_FILIAL+TMK_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})															 
	aAdd( aSIX,{"TNP","4","TNP_FILIAL+TNP_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})
	aAdd( aSIX,{"TMB","3","TMB_FILIAL+TMB_ESOC"		,STR0025+" + "+STR0860,; //Filial + Cód. eSocial
															 STR0025+" + "+STR0860,;
															 STR0025+" + "+STR0860,"S","   "," "})
	
	//----------------------
	// CRIA SX2
	//----------------------	

	aAdd( aSX2,{"TIL",NIL,STR0914,STR0914,STR0914,"C","TIL_FILIAL+TIL_CNES","C","C"})//"Cadastro de CNES"
	
	//----------------------
	// PREPARANDO SX2
	//----------------------
	aAdd(aSX2,{"TNG"})
	aAdd(aSX2,{"TNH"})
	aAdd(aSX2,{"TOJ"})
	aAdd(aSX2,{"TOI"})
	aAdd(aSX2,{"TMA"})
	aAdd(aSX2,{"TMK"})
	aAdd(aSX2,{"TNP"})
	aAdd(aSX2,{"TNY"})
	aAdd(aSX2,{"TNC"})
	aAdd(aSX2,{"TMB"})
	aAdd(aSX2,{"TMT"})
	aAdd(aSX2,{"TN4"})
	aAdd(aSX2,{"TN5"})
	
					
	//---------------------
	// CRIANDO SX3 
	//---------------------
	//---------------------------------------------
	// Tabela de adequacao do Sistema com o eSocial
	//---------------------------------------------
	
	//-------------------------
	//Tabela do Cadastro Nacional de Estabelecimento de Saúde
	//------------------------- 
	
		aAdd(aSX3, {"TIL", Nil, "TIL_FILIAL", "C", 2, 0,;		// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0025, STR0025, STR0025,;					// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0026, STR0026, STR0026,;					// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;										// Picture
					"",;										// Valid
					X3_NAOUSADO_USADO,;							// Usado
					"",;										// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;			// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					"", "", "",;						 		// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"S", "", "", "", "", ""}) 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

		aAdd(aSX3,{"TIL",Nil,"TIL_CNES","C",7,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0901, STR0901, STR0901,;				//Titulo //"Cód. CNES"
					STR0902, STR0902, STR0902,;			//"Código CNES"
					"@ 9999999",;						//Picture
					"If(!Empty(M->TIL_CNES),EXISTCHAV('TIL',M->TIL_CNES,1),.T.)",;									//Valid
					X3_NAOALTERA_USADO,;					//Usado
					"",;									//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{"TIL",Nil,"TIL_ESTAB","C",80,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0903, STR0903, STR0903,;			//Titulo //"Estab."
					STR0904, STR0904, STR0904,;			//Descrição//"Estabelecimento"
					"@!",;									//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.//"1=Sim;2=Não"
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
		aAdd(aSX3,{"TIL",Nil,"TIL_UF","C",TamSX3("CC2_EST")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0905, STR0905, STR0905,;		 	//Titulo //"UF CNES"
					STR0906, STR0906, STR0906,;			//Descrição//"Unidade Fed. CNES"
					"@!",;									//Picture
					"If(!Empty(M->TIL_UF),EXISTCPO('SX5','12'+M->TIL_UF),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"12",0,X3_OBRIGAT_RESERV,"","S",;	//F3,Nivel,Reserv,Check,Trigger
					"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{"TIL",Nil,"TIL_CODMUN","C",TamSX3("CC2_CODMUN")[1],0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0925, STR0925, STR0925,;				//Titulo //"Cód. Município"
					STR0925, STR0925, STR0925,;	
					X3Picture("CC2_CODMUN"),;			//Picture
					"If(!Empty(M->TIL_CODMUN),ExistCpo('CC2',M->TIL_UF+M->TIL_CODMUN),.T.)",;	//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"CC2",0,X3_OBRIGAT_RESERV,"","S",;	//F3,Nivel,Reserv,Check,Trigger
					"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
		aAdd(aSX3,{"TIL",Nil,"TIL_DESMUN","C",TamSX3("CC2_MUN")[1],0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0907, STR0907, STR0907,;			//Titulo //"Município"
					STR0907, STR0907, STR0907,;			//Descrição //"Município"
					X3Picture("CC2_MUN"),;				//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"Posicione('CC2',1,xFilial('TIL')+M->TIL_UF+M->TIL_CODMUN,'CC2_MUN')",;	//Relacao
					"",0,X3_USADO_RESERV,"","S",;		//F3,Nivel,Reserv,Check,Trigger
					"","S","V","V"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","Posicione('CC2',1,xFilial('TIL')+TIL->TIL_UF+TIL->TIL_CODMUN,'CC2_MUN')","","",;//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------------------------\\
	// Campos de relacionamento\\
	//-------------------------\\
	// TMA - Agente
	aAdd(aSX3,{	"TMA",Nil,"TMA_ESOC","C",6,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição //"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal( 'C98', 'TMA', 2, 3, M->TMA_ESOC )",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC98",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//TMK - Usuários de Medicina e Segurança
	aAdd(aSX3,{	"TMK",Nil,"TMK_ESOC","C",6,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição//"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('CM7', 'TMK', 2, 5, M->TMK_ESOC)",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTCM7",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
   // TNG - Tipo de Acidente de Trabalho
	aAdd(aSX3,{	"TNG",Nil,"TNG_ESOC","C",nTamCod,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('C8L', 'TNG', 2, 3, M->TNG_ESOC)",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC8L",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//TNH - Objeto Gerador Acidente			
	aAdd(aSX3,{	"TNH",Nil,"TNH_ESOC","C",nTamCod,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1262, STR1262, STR1262,; 	   			//Titulo //"Obj. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição //"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('C8J', 'TNH', 2, 3, M->TNH_ESOC)",;		   		//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC8J",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","Empty(M->TNH_ESOC1)","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TNH",Nil,"TNH_ESOC1","C",nTamCod,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1263, STR1263, STR1263,; 	   			//Titulo //"Doe. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição //"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('C8K', 'TNH', 2, 4, M->TNH_ESOC1)",;		   		//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC8K",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","Empty(M->TNH_ESOC)","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//TNP - Emitentes de Atestados Médicos
	aAdd(aSX3,{	"TNP",Nil,"TNP_ESOC","C",60,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 	   			//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição //"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('CM7', 'TNP', 2, 4, M->TNP_ESOC)",;		   		//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTCM7",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
	// TOI - Parte do Corpo Atingida
	aAdd(aSX3,{	"TOI",Nil,"TOI_ESOC","C",nTamCod,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('C8I', 'TOI', 2, 3, M->TOI_ESOC)",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC8I",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",;							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		
	// TOJ - Natureza da Lesao			
	aAdd(aSX3,{	"TOJ",Nil,"TOJ_ESOC","C",nTamCod,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição//"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('C8M', 'TOJ', 2, 3, M->TOJ_ESOC)",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTC8M",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	// TMB - Resultados Exames x Agente
	aAdd(aSX3,{	"TMB",Nil,"TMB_ESOC","C",TamSx3("CUQ_CODIGO")[1],0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0860, STR0860, STR0860,; 				//Titulo //"Cód. eSocial"
				STR0859, STR0859, STR0859,;					//Descrição//"Código eSocial"
				"@!",;										//Picture
				"MDTeSocVal('CUQ', 'TMB', 2, 3, M->TMB_ESOC)",;				//Valid
				X3_EMUSO_USADO,;							//Usado
				"",;										//Relacao
				"MDTCUQ",0,X3_USADO_RESERV,"","",;				//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
				"",;										//VldUser
				"","","",;									//Box Port.,Box Esp.,Box Ing.
				"","","","","",; 							//PictVar,When,Ini BRW,GRP SXG,Folder		
				"S","","",""," "," "}) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
 
	
	//---------------------------------------------
	//Adequacao ASO - Atestado de Saude Ocupacional
	//---------------------------------------------
	
	//-----------------
	// Alterando TMK
	//-----------------
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd(aSX3,{	"TMK",Nil,"TMK_UF","C",TamSX3("CC2_EST")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0861, STR0861, STR0861,;		 		//Titulo //"UF Ent."
					STR0862, STR0862, STR0862,;				//Descrição//"UF Ent. Classe"
					"@!",;									//Picture
					"If(!Empty(M->TMK_UF),EXISTCPO('SX5','12'+M->TMK_UF),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"12",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//-----------------
	// Alterando TNP
	//-----------------
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd(aSX3,{	"TNP",Nil,"TNP_UF","C",TamSX3("CC2_EST")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0861, STR0861, STR0861,;		 		//Titulo //"UF Ent."
					STR0862, STR0862, STR0862,;				//Descrição//"UF Ent. Classe"
					"@!",;									//Picture
					"If(!Empty(M->TNP_UF),EXISTCPO('SX5','12'+M->TNP_UF),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"12",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//----------------------------------------------------
 	// Adequacao CAT - Comunicação de Acidente de Trabalho
 	//----------------------------------------------------

	//-----------------
	// Preparando TNC
	//-----------------

		//Descrição do local do acidente
		aAdd(aSX3,{	"TNC",Nil,"TNC_DESLOG","C",nTamPad,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0863, STR0863, STR0863,; 			//Titulo //"Descr. Logr."
					STR0863, STR0863, STR0863,;				//"Descrição" //"Descr. Logr."
					"@!",;									//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		//Numero da descricao do local
		aAdd(aSX3,{	"TNC",Nil,"TNC_NUMLOG","C",10,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0864, STR0864, STR0864,;				//Titulo //"Núm. Logr."
					STR0864, STR0864, STR0864,;				//"Descrição" //"Núm. Logr."
					"9999999999",;							//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
		//Numero do endereco da testemunha 1
		aAdd(aSX3,{"TNC",Nil,"TNC_NUEND1","C",10,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0865, STR0865, STR0865,;				//Titulo //"Núm. Tes. 1"
					STR0865, STR0865, STR0865,;				//"Descrição"//Núm. Tes. 1
					"9999999999",;							//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		//Numero do endereco da testemunha 2					
		aAdd(aSX3,{"TNC",Nil,"TNC_NUEND2","C",10,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0866, STR0866, STR0866,;				//Titulo //"Núm. Tes. 2"
					STR0866, STR0866, STR0866,;				//Descrição
					"9999999999",;							//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
        //Codigo da Cidade no local do acidente
		aAdd(aSX3,{"TNC",Nil,"TNC_CODCID","C",TamSX3("CC2_CODMUN")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0867, STR0867, STR0867,;				//Titulo //"Cód. Cidade"
					STR0867, STR0867, STR0867,;				//Descrição
					X3Picture("CC2_CODMUN"),;				//Picture
					"If(!Empty(M->TNC_CODCID),ExistCpo('CC2',M->TNC_ESTACI+M->TNC_CODCID),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"CC2",0,X3_USADO_RESERV,"","S",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

        //Codigo da Cidade da testemunha 1
		aAdd(aSX3,{"TNC",Nil,"TNC_CIDT1","C",TamSX3("CC2_CODMUN")[1],0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0868, STR0868, STR0868,;				//Titulo //"Cid. Tes.1"
					STR0868, STR0868, STR0868,;	
					X3Picture("CC2_CODMUN"),;				//Picture
					"If(!Empty(M->TNC_CIDT1),ExistCpo('CC2',M->TNC_ESTAD1+M->TNC_CIDT1),.T.)",;	//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"CC2",0,X3_USADO_RESERV,"","S",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

        //Codigo da Cidade da testemunha2
		aAdd(aSX3,{"TNC",Nil,"TNC_CIDT2","C",TamSX3("CC2_CODMUN")[1],0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0869, STR0869, STR0869,;				//Titulo //"Cid. Tes.2"
					STR0869, STR0869, STR0869,;	
					X3Picture("CC2_CODMUN"),;				//Picture
					"If(!Empty(M->TNC_CIDT2),ExistCpo('CC2',M->TNC_ESTAD2+M->TNC_CIDT2),.T.)",;	//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"CC2",0,X3_USADO_RESERV,"","S",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
		aAdd(aSX3,{"TNC",Nil,"TNC_CATORI","C",15,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0908, STR0908, STR0908,;			//Titulo //"CAT Origem"
					STR0909, STR0909, STR0909,;			//Descrição//"Núm. CAT Origem"
					PesqPict("TNC","TNC_CATINS"),;		//Picture
					"MDT640VAll(3)",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
		aAdd(aSX3,{"TNC",Nil,"TNC_DTCATO","D",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0910, STR0910, STR0910,;			//Titulo //"Dt. CAT Or."
					STR0911, STR0911, STR0911,;			//"Data CAT Origem"
					"99/99/9999",;						//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

					
		aAdd(aSX3,{"TNC",Nil,"TNC_CNES","C",7,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0901, STR0901, STR0901,;			//Titulo //"Cód. CNES"
					STR0902, STR0902, STR0902,;			//Descrição//"Código CNES"
					"@ 9999999",;							//Picture
					"If(!Empty(M->TNC_CNES),ExistCpo('TIL',M->TNC_CNES),.T.)",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"TIL",0,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
									
		aAdd(aSX3,{"TNC",Nil,"TNC_TIPOAT","C",1,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1216, STR1216, STR1216,;			//Titulo //"Acid. Trans."
					STR1217, STR1217, STR1217,;			//Descrição//"Tipo Acidente Transito"
					"@!",;									//Picture
					"Vazio() .OR. Pertence('123')",;		//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					STR1218+";"+STR1219+";"+STR1220,;	//Box Port.
					STR1218+";"+STR1219+";"+STR1220,;	//Box Esp.
					STR1218+";"+STR1219+";"+STR1220,;	//Box Ing.//"1-Atropelamento;2-Colisão;3-Outros"
					"","M->TNC_INDACI == '2'","","","",; 	//PictVar,When,Ini BRW,GRP SXG,Folder
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		aAdd(aSX3,{"TNY",Nil,"TNY_QTDTRA","N",4,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0912, STR0912, STR0912,;			//Titulo //"Dias Trat."
					STR0913, STR0913, STR0913,;			//"Quant. Dias Tratamento"
					"@E 9999",;							//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","1",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		//----------			
     //TN5_DESCRI
     //----------
		aAdd(aSX3,{"TN5",Nil,"TN5_DESCRI","M",10,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0529, STR0529, STR0529,;				//Titulo //"Descrição"
					STR0529, STR0529, STR0529,;				//"Descrição"
					"@!",;									//Picture
					"",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
		//-----------			
     // TN4_DTINIM
     //-----------
     	aAdd(aSX3,{"TN4",Nil,"TN4_DTINIM","D",8,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0328, STR0328, STR0328,;				//Titulo //"Descrição"
					STR0328, STR0328, STR0328,;				//"Descrição"
					"99/99/9999",;					//Picture
					"MDT120DAT(3)",;									//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		//-----------			
     // TN4_DTFIMM 
     //-----------
     	aAdd(aSX3,{"TN4",Nil,"TN4_DTFIMM","D",8,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0108, STR0108, STR0108,;				//Titulo //"Data Fim"
					STR0108, STR0108, STR0108,;				//"Descrição"
					"99/99/9999",;					//Picture
					"MDT120DAT(4)",;				//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"",0,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;   									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//------------------------------------------------------------
	// Altera TNC para ficar conforme a especificacao do eSocial.
	//------------------------------------------------------------
	aAdd( aSX3Alter, { "TNC", "TNC_LOCAL"	, "X3_TAMANHO"	, nTamPad	} )//80
	aAdd( aSX3Alter, { "TNC", "TNC_TESTE1"	, "X3_TAMANHO"	, nTamPad	} )//80
	aAdd( aSX3Alter, { "TNC", "TNC_TESTE2"	, "X3_TAMANHO"	, nTamPad	} )//80
	aAdd( aSX3Alter, { "TNC", "TNC_ENDTE1"	, "X3_TAMANHO"	, nTamPad	} )//80
	aAdd( aSX3Alter, { "TNC", "TNC_ENDTE2"	, "X3_TAMANHO"	, nTamPad	} )//80
	aAdd( aSX3Alter, { "TNC", "TNC_BAIRR1"	, "X3_TAMANHO"	, nTamBai	} )//30
	aAdd( aSX3Alter, { "TNC", "TNC_BAIRR2"	, "X3_TAMANHO"	, nTamBai	} )//30

	aAdd( aSX3Alter, { "TNC", "TNC_CIDACI"	, "X3_WHEN"	, "Empty(M->TNC_CODCID)"} )
	aAdd( aSX3Alter, { "TNC", "TNC_CIDAD1"	, "X3_WHEN"	, "Empty(M->TNC_CIDT1)"	} )
	aAdd( aSX3Alter, { "TNC", "TNC_CIDAD2"	, "X3_WHEN"	, "Empty(M->TNC_CIDT2)"	} )

	aAdd( aSX3Alter, { "TNC", "TNC_INDLOC"	, "X3_CBOX"		, STR1246	} )//"1=Estab da Empresa;2=Onde Presta Serviço; 3=Via pública; 4=Área rural; 5=Embarcação; 9=Outros;"	
	aAdd( aSX3Alter, { "TNC", "TNC_INDLOC"	, "X3_CBOXSPA"	, STR1246	} )//"1=Estab da Empresa;2=Onde Presta Serviço; 3=Via pública; 4=Área rural; 5=Embarcação; 9=Outros;"	
	aAdd( aSX3Alter, { "TNC", "TNC_INDLOC"	, "X3_CBOXENG"	, STR1246	} )//"1=Estab da Empresa;2=Onde Presta Serviço; 3=Via pública; 4=Área rural; 5=Embarcação; 9=Outros;"	
	aAdd( aSX3Alter, { "TNC", "TNC_INDLOC"	, "X3_VALID"		, "Pertence('123459')"	} )
	aAdd( aSX3Alter, { "TNC", "TNC_MORTE"	, "X3_VALID"		, "MDT640VAll(1)"	} )
	aAdd( aSX3Alter, { "TNC", "TNC_CGCPRE"	, "X3_VALID"		, "MDT640VAll(2)"			} )
	//------------------------------------------------------------
	// Altera TMK para ficar conforme a especificacao do eSocial.
	//------------------------------------------------------------
	aAdd( aSX3Alter, { "TMK", "TMK_NOMUSU"	, "X3_TAMANHO"	, nTamPad	} )//80
	//------------------------------------------------------------
	// Altera TN5 para ficar conforme a especificacao do eSocial.
	//------------------------------------------------------------
	aAdd( aSX3Alter, { "TN5", "TN5_NOMTAR"	, "X3_TAMANHO"	, nTamTar	} )//254
	aAdd( aSX3Alter, { "TN5", "TN5_DESTAR"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	aAdd( aSX3Alter, { "TN5", "TN5_DESCR1"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	aAdd( aSX3Alter, { "TN5", "TN5_DESCR2"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	aAdd( aSX3Alter, { "TN5", "TN5_DESCR3"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	aAdd( aSX3Alter, { "TN5", "TN5_DESCR4"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	//------------------------------------------------------------
	// Altera TNP para ficar conforme a especificacao do eSocial.
	//------------------------------------------------------------
	aAdd( aSX3Alter, { "TNP", "TNP_NOME"	, "X3_TAMANHO"	, nTamPad	} )//80
	//------------------------------------------------------------
	// Altera TMT para ficar conforme a especificacao do eSocial.
	//------------------------------------------------------------
	aAdd( aSX3Alter, { "TMT", "TMT_DIAGNO"	, "X3_TAMANHO"	, nTamPad2	} )//100

	//--------------
	// Criando SX7
	//--------------
	
	aAdd( aSx7, { "TNC_CODCID"	, "001", "CC2->CC2_MUN", "TNC_CIDACI"	, "P", "S", "CC2", 1, "xFilial('CC2')+M->TNC_ESTACI+M->TNC_CODCID"	, "", "S" }	)
	aAdd( aSx7, { "TNC_CIDT1"	, "001", "CC2->CC2_MUN", "TNC_CIDAD1"	, "P", "S", "CC2", 1, "xFilial('CC2')+M->TNC_ESTAD1+M->TNC_CIDT1"	, "", "S" }	)
	aAdd( aSx7, { "TNC_CIDT2"	, "001", "CC2->CC2_MUN", "TNC_CIDAD2"	, "P", "S", "CC2", 1, "xFilial('CC2')+M->TNC_ESTAD2+M->TNC_CIDT2"	, "", "S" }	)
	
	aAdd( aSx7, { "TIL_CODMUN"	, "001", "CC2->CC2_MUN"                , "TIL_DESMUN"	, "P", "S", "CC2", 1, "xFilial('CC2')+M->TIL_UF+M->TIL_CODMUN"		, "", "S" }	)
	aAdd( aSx7, { "TIL_UF"	   , "001", "Space(Len(CC2->CC2_CODMUN))" , "TIL_CODMUN"	, "P", "N", ""   , 0, ""		                                     , "", "S" }	)
	aAdd( aSx7, { "TIL_UF"	   , "002", "Space(Len(CC2->CC2_MUN))"    , "TIL_DESMUN"	, "P", "N", ""   , 0, ""		                                     , "", "S" }	)
	
	//--------------
	// Criando SXB
	//--------------
	
	//TIL
	aAdd(aSXB,{"TIL",	"1",	"01",	"DB",	STR0901	,STR0901	,STR0901	,"TIL"				}) //"Cód. CNES"
	aAdd(aSXB,{"TIL",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"TIL",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"TIL",	"3",	"01",	"01",	STR0190	,STR0190	,STR0190	,"01"				}) //"Cadastra Novo"
	aAdd(aSXB,{"TIL",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"TIL_CNES"		}) //"Código"
	aAdd(aSXB,{"TIL",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"TIL_ESTAB"		}) //"Descrição"
	aAdd(aSXB,{"TIL",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"TIL_ESTAB"		}) //"Descrição"
	aAdd(aSXB,{"TIL",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"TIL_CNES"		}) //"Código"	
	aAdd(aSXB,{"TIL",	"5",	"01",	""	,	""			,""			,""			,"TIL->TIL_CNES"	})
	aAdd(aSXB,{"TIL",	"6",	"01",	""	,	""			,""			,""			," "				})
	
	//MDTC8I
	aAdd(aSXB,{"MDTC8I",	"1",	"01",	"DB",STR1247	,STR1247	,STR1247	,"C8I"				}) //"Parte do Corpo Ating."
	aAdd(aSXB,{"MDTC8I",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC8I",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC8I",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C8I_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC8I",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C8I_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8I",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C8I_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8I",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C8I_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC8I",	"5",	"01",	""	,	""			,""			,""			,"C8I->C8I_CODIGO"	})
	aAdd(aSXB,{"MDTC8I",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTC8J
	aAdd(aSXB,{"MDTC8J",	"1",	"01",	"DB",	STR1248	,STR1248	,STR1248	,"C8J"				}) //"Agente Cau Acid Trab"
	aAdd(aSXB,{"MDTC8J",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC8J",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC8J",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C8J_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC8J",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C8J_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8J",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C8J_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8J",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C8J_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC8J",	"5",	"01",	""	,	""			,""			,""			,"C8J->C8J_CODIGO"	})
	aAdd(aSXB,{"MDTC8J",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTC8K
	aAdd(aSXB,{"MDTC8K",	"1",	"01",	"DB",	STR1249	,STR1249	,STR1249	,"C8K"				}) //"Desc. Ag Caus/Si Ger"
	aAdd(aSXB,{"MDTC8K",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC8K",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC8K",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C8K_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC8K",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C8K_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8K",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C8K_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8K",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C8K_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC8K",	"5",	"01",	""	,	""			,""			,""			,"C8K->C8K_CODIGO"	})
	aAdd(aSXB,{"MDTC8K",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTC8L
	aAdd(aSXB,{"MDTC8L",	"1",	"01",	"DB",	STR1250	,STR1250	,STR1250	,"C8L"				}) //"Sit. Ger. Acid.Trab."
	aAdd(aSXB,{"MDTC8L",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC8L",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC8L",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C8L_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC8L",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C8L_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8L",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C8L_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8L",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C8L_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC8L",	"5",	"01",	""	,	""			,""			,""			,"C8L->C8L_CODIGO"	})
	aAdd(aSXB,{"MDTC8L",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTC98
	aAdd(aSXB,{"MDTC98",	"1",	"01",	"DB",	STR1251	,STR1251	,STR1251	,"C98"				}) //"Agente Causador"
	aAdd(aSXB,{"MDTC98",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC98",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC98",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C98_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC98",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C98_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC98",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C98_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC98",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C98_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC98",	"5",	"01",	""	,	""			,""			,""			,"C98->C98_CODIGO"	})
	aAdd(aSXB,{"MDTC98",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTC8M
	aAdd(aSXB,{"MDTC8M",	"1",	"01",	"DB",	STR1252	,STR1252	,STR1252	,"C8M"				}) //"Natureza de Lesão"
	aAdd(aSXB,{"MDTC8M",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTC8M",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTC8M",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"C8M_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTC8M",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"C8M_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8M",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"C8M_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MDTC8M",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"C8M_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTC8M",	"5",	"01",	""	,	""			,""			,""			,"C8M->C8M_CODIGO"	})
	aAdd(aSXB,{"MDTC8M",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTCM7
	aAdd(aSXB,{"MDTCM7",	"1",	"01",	"DB",	STR1253	,STR1253	,STR1253	,"CM7"				}) //"Médicos"
	aAdd(aSXB,{"MDTCM7",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTCM7",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTCM7",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"CM7_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTCM7",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"CM7_NOME"		}) //"Descrição"
	aAdd(aSXB,{"MDTCM7",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"CM7_NOME"		}) //"Descrição"
	aAdd(aSXB,{"MDTCM7",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"CM7_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTCM7",	"5",	"01",	""	,	""			,""			,""			,"CM7->CM7_CODIGO"	})
	aAdd(aSXB,{"MDTCM7",	"6",	"01",	""	,	""			,""			,""			," "				})
	//MDTCUQ
	aAdd(aSXB,{"MDTCUQ",	"1",	"01",	"DB",	STR1253	,STR1253	,STR1253	,"CUQ"				}) //"Médicos"
	aAdd(aSXB,{"MDTCUQ",	"2",	"01",	"01",	STR0194	,STR0025	,STR0194	,""					}) //"Código"
	aAdd(aSXB,{"MDTCUQ",	"2",	"02",	"02",	STR0529	,STR0529	,STR0529	,""					}) //"Descrição"
	aAdd(aSXB,{"MDTCUQ",	"4",	"01",	"01",	STR0194	,STR0194	,STR0194	,"CUQ_CODIGO"		}) //"Código"
	aAdd(aSXB,{"MDTCUQ",	"4",	"01",	"02",	STR0529	,STR0529	,STR0529	,"POSICIONE('CUA',1, xFilial('CUA')+CUQ->CUQ_CODAGE,'CUA_DESCRI')"		}) //"Descrição"
	aAdd(aSXB,{"MDTCUQ",	"4",	"02",	"03",	STR0529	,STR0529	,STR0529	,"POSICIONE('CUA',1, xFilial('CUA')+CUQ->CUQ_CODAGE,'CUA_DESCRI')"		}) //"Descrição"
	aAdd(aSXB,{"MDTCUQ",	"4",	"02",	"04",	STR0194	,STR0194	,STR0194	,"CUQ_CODIGO"		}) //"Código"	
	aAdd(aSXB,{"MDTCUQ",	"5",	"01",	""	,	""			,""			,""			,"CUQ->CUQ_CODIGO"	})
	aAdd(aSXB,{"MDTCUQ",	"6",	"01",	""	,	""			,""			,""			," "				})
	
	//---------------
	// Preparando SX9
	//---------------
	
	aADD(aSX9, {"C8I",NIL,"TOI","C8I_CODIGO"	 ,"TOI_ESOC" 	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"C8J",NIL,"TNH","C8J_CODIGO"	 ,"TNH_ESOC" 	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"C8K",NIL,"TNH","C8K_CODIGO"	 ,"TNH_ESOC1"	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"C8L",NIL,"TNG","C8L_CODIGO"	 ,"TNG_ESOC"	,"S","1","N"," ","S","S"})	
	aADD(aSX9, {"C98",NIL,"TMA","C8L_CODIGO"	 ,"TMA_ESOC"	,"S","1","N"," ","S","S"})	
	aADD(aSX9, {"C8M",NIL,"TOJ","C8M_CODIGO"	 ,"TOJ_ESOC"	,"S","1","N"," ","S","S"})	
	aADD(aSX9, {"CM7",NIL,"TMK","CM7_CODIGO"	 ,"TMK_ESOC"	,"S","1","N"," ","S","S"})	
	aADD(aSX9, {"CM7",NIL,"TNP","CM7_CODIGO"	 ,"TNP_ESOC"	,"S","1","N"," ","S","S"})	
	aADD(aSX9, {"CUQ",NIL,"TMB","CUQ_CODIGO"	 ,"TMB_ESOC"	,"S","1","N"," ","S","S"})	
	
	aADD(aSX9, {"TIL",NIL,"TNC","TIL_CNES"	 ,"TNC_CNES" 	,"S","1","N"," ","S","S"})
	
	aADD(aSX9, {"CC2",NIL,"TNC","CC2_CODMUN"	,"TNC_CODCID"	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"CC2",NIL,"TNC","CC2_CODMUN"	,"TNC_CIDT1" 	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"CC2",NIL,"TNC","CC2_CODMUN"	,"TNC_CIDT2" 	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"CC2",NIL,"TIL","CC2_CODMUN"	,"TIL_CODMUN"	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"CC2",NIL,"TIL","CC2_EST"		,"TIL_UF" 		,"S","1","N"," ","S","S"})
		
	aADD(aSX9, {"SX5",NIL,"TMK","X5_TABELA+X5_CHAVE","'12'+TMK_UF" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SX5",NIL,"TNP","X5_TABELA+X5_CHAVE","'12'+TNP_UF" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SX5",NIL,"TIL","X5_TABELA+X5_CHAVE","'12'+TIL_UF" ,"S","1","N"," ","S","S"})
		
	//-----------------
	// Preparando Helps
	//-----------------

	//TIL
	aAdd(aHelp,{"TIL_FILIAL"  , STR0915 } )//"Indica a Filial da tabela de Cadastro CNES."
	aAdd(aHelp,{"TIL_CNES"    , STR0916 } )//"Informar o Código do Cadastro Nacional de Estabelecimento de Saúde(CNES)"
	aAdd(aHelp,{"TIL_ESTAB"   , STR0917 } )//"Informar o estabelecimento referente ao código CNES"
	aAdd(aHelp,{"TIL_UF"      , STR0918 } )//"Informar a unidade federativa referente ao código CNES"
	aAdd(aHelp,{"TIL_CODMUN"  , STR0919 } )//"Informar o município referente ao código CNES"
	aAdd(aHelp,{"TIL_DESMUN"  , STR0920 } )//"Descrição do município"

	//TNC
	aAdd(aHelp,{"TNC_DESLOG"  , STR0874 } )	//"Informar a descrição do logradouro, referente ao acidente."
	aAdd(aHelp,{"TNC_NUMLOG"  , STR0875 } )	//"Informar o número do logradouro, referente ao acidente."
	aAdd(aHelp,{"TNC_NUEND1"  , STR0876 } )	//"Informar o número do logradouro da testemunha 1."
	aAdd(aHelp,{"TNC_NUEND2"  , STR0877 } )	//"Informar o número do logradouro da testemunha 2."
	aAdd(aHelp,{"TNC_CIDT1"   , STR0878 } )	//"Informar o código da cidade, referente a testemunha 1"
	aAdd(aHelp,{"TNC_CIDT2"   , STR0879 } )	//"Informar o código da cidade, referente a testemunha 2"
	aAdd(aHelp,{"TNC_CODCID"  , STR0880 } )	//"Informar o código da cidade, referente ao local do acidente."
	aAdd(aHelp,{"TNC_CATORI"  , STR0921 } ) //"Informar o número da CAT de origem, quando tratar-se de CAT de reabertura ou CAT complementar."
	aAdd(aHelp,{"TNC_DTCATO"  , STR0922 } ) //"Informar a data da CAT de origem."
	aAdd(aHelp,{"TNC_CNES"    , STR0923 } ) //"Informar o código da unidade de atendimento médico no Cadastro Nacinal de Estabelecimento de Saúde."
	aAdd(aHelp,{"TNC_TIPOAT"  , STR1221;//"Se afastamento médico for decorrente de um acidente de trânsito (seja por acidente de trabalho ou por doença), será necessário identificar o Tipo de Acidente de Trânsito."
                              +CRLF+STR1218;   //"1=Atropelamento"
                              +CRLF+STR1219;   //"2=Colisão"
                              +CRLF+STR1220 } )//"3=Outros"
	//TNY
	aAdd(aHelp,{"TNY_QTDTRA"  , STR0924 } ) //"Informar a duração estimada do tratamento, em dias."
		
	//TMK
	aAdd(aHelp,{"TMK_UF"      , STR0881 } )	//"Informar a Unidade da federação do médico responsável pelo exame médico."
	
	aAdd(aHelp,{"TNP_UF"      , STR0881 } )	//"Informar a Unidade da federação do médico responsável pelo exame médico."
	
	//TN5
	aAdd(aHelp,{"TN5_DESCRI"  , STR0882 } ) //"Descrição complementar da tarefa."
	
	//TN4
	aAdd(aHelp,{"TN4_DTINIM"	, "Informar a data inícial do Monitoramento Biológico." } )	//"Informar a data inícial do Monitoramento Biológico."
	aAdd(aHelp,{"TN4_DTFIMM"	, "Informar a data final do Monitoramento Biológico." } )	//"Informar a data final do Monitoramento  Biológico."
	
	//Campos relacionais do eSocial
	aAdd(aHelp,{"TOI_ESOC"	, STR0883 } )	//"Informar o código eSocial de partes."
	aAdd(aHelp,{"TNH_ESOC"	, STR0884 } )	//"Informar o código eSocial do objeto."
	aAdd(aHelp,{"TNH_ESOC1"	, STR1264 } )	//"Informar o código eSocial da Situação Geradora da Doença."
	aAdd(aHelp,{"TNG_ESOC"	, STR0885 } )	//"Informar o código eSocial do tipo de acidente."
	aAdd(aHelp,{"TMA_ESOC"	, STR0886 } )	//"Informar o código eSocial do agente."
	aAdd(aHelp,{"TOJ_ESOC"	, STR0887 } )	//"Informar o código eSocial da natureza."
	aAdd(aHelp,{"TMK_ESOC"	, STR1245 } )	//"Informar o código eSocial do Médico."
	aAdd(aHelp,{"TNP_ESOC"	, STR1245 } )	//"Informar o código eSocial do Médico."
	aAdd(aHelp,{"TMB_ESOC"	, "Informar o código eSocial do Monitoramento Biológico." } )	//"Informar o código eSocial do Monitoramento Biológico."

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTFIM84
Função de final do UPDATE, ordena os campos e concatena TN5.

@author Guilherme Benkendorf
@since 24/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTFIM84()
	//Ordena campos do UPDATE
	fOrdena()
		
	//Concatena registros da TN5 em campo memo
	fTarefas()
		
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fOrdena
Ordena campos implementados;

@author Guilherme Benkendorf
@since 26/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fOrdena()
	
	NGSX3ORDER("TNC_CIDACI","TNC","TNC_ESTACI")

	NGSX3ORDER("TNC_CODCID","TNC","TNC_ESTACI")
	
	NGSX3ORDER("TNC_NUEND1","TNC","TNC_ENDTE1")
	NGSX3ORDER("TNC_ESTAD1","TNC","TNC_BAIRR1")
	NGSX3ORDER("TNC_CIDT1" ,"TNC","TNC_ESTAD1")
	NGSX3ORDER("TNC_CIDAD1","TNC","TNC_CIDT1"	)
	
	NGSX3ORDER("TNC_NUEND2","TNC","TNC_ENDTE2")
	NGSX3ORDER("TNC_ESTAD2","TNC","TNC_BAIRR2")
	NGSX3ORDER("TNC_CIDT2","TNC","TNC_ESTAD2"	)
	NGSX3ORDER("TNC_CIDAD2","TNC","TNC_CIDT2"	)

	NGSX3ORDER("TNC_DESLOG","TNC","TNC_LOCAL"	)
	NGSX3ORDER("TNC_NUMLOG","TNC","TNC_DESLOG")
	NGSX3ORDER("TNC_TIPOAT","TNC","TNC_MOTIVO")
   
	NGSX3ORDER("TNC_CATORI","TNC","TNC_CATINS")
	NGSX3ORDER("TNC_DTCATO","TNC","TNC_CATORI")
	
	NGSX3ORDER("TNY_QTDTRA","TNY","TNY_DESACI")
	
	NGSX3ORDER("TMK_UF","TMK","TMK_ENDUSU"		)
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fTarefas
Atribui os valores da TN5_DESTAR, TN5_DESCR1, TN5_DESCR2, TN5_DESCR3, 
 TN5_DESCR4 para campo memo TN5_DESCRI;

@author Guilherme Benkendorf
@since 26/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fTarefas()
	/*-------------
	   TN5_DESCRI
	-------------*/
	dbSelectArea("TN5")
	dbGoTop()
	
	While !Eof() .And. TN5->TN5_FILIAL == xFilial("TN5")
		If Empty(TN5->TN5_DESCRI) .And. !Empty( TN5->( TN5_DESTAR + TN5_DESCR1 + TN5_DESCR2 + TN5_DESCR3 + TN5_DESCR4))
			RecLock( "TN5", .F.)
			TN5->TN5_DESCRI := TN5->( 	Alltrim(TN5_DESTAR) + Space(1) + Alltrim(TN5_DESCR1) + Space(1) +;
										Alltrim(TN5_DESCR2) + Space(1) + Alltrim(TN5_DESCR3) + Space(1) +;
										Alltrim(TN5_DESCR4) )
			TN5->(MsUnlock())
		EndIf
		dbSelectArea("TN5")
		TN5->(dbSkip())
	End
	
	/*-----------
	  TNC_INDLOC
	------------*/
	dbSelectArea("TNC")
	dbGoTop()
	
	While !Eof() .And. TNC->TNC_FILIAL == xFilial("TNC")
		If TNC->TNC_INDLOC == "5"// Outros passará a ter numeração 9
			RecLock("TNC", .F.)
			TNC->TNC_INDLOC := "9" //Outros
			MsUnlock("TNC")
		EndIf
		
		dbSelectArea("TNC")
		TNC->(dbSkip())
	End

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTVER84
Função de verificação, para análisar a possibilidade de execução
 do UPDATE.

@author Guilherme Benkendorf
@since 26/06/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTVER84()
	Local lRet := .T.
	Local lFuncTAF := FindFunction("MDTRisTAF") .And. FindFunction("IntRisTAFIni") // Verifica a existencia das funções para a integração ao TAF.
	
	If !AliasInDic("C98") .And. lFuncTAF
		NGUpdObserv(STR1265 ,.F.)//"Não foi possível aplicar o UPDATE. Para aplicação do UPDATE deve-se primeiramente existir a adequação de base do eSocial do SIGAGPE."
		lRet := .F.
	EndIf
	
Return lRet
