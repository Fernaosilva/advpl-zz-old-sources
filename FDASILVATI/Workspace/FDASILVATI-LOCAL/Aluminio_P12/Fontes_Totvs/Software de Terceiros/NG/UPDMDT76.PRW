#Include "Protheus.ch"
#Include "UPDMDTCH1.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT76
Update para criar tabela de Permissao de Trabalho

@author Marcos Wagner Jr.
@since 15/02/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------

User Function UPDMDT76()

	Local cModulo := "MDT"
	Local bPrepar := {|| fInicio() }
	Local bVerEmp := {|| fVerEmp() }
	Local nVersao := 02

	NGCriaUpd(cModulo,bPrepar,nVersao,,bVerEmp)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Define as mudancas a serem feitas nos dicionarios

@author Marcos Wagner Jr.
@since 15/02/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	Local nCTTCUSTO := If((TAMSX3("CTT_CUSTO")[1]) > 0,TAMSX3("CTT_CUSTO")[1], 6)
	Local nRAMAT    := If((TAMSX3("RA_MAT")[1]) > 0,TAMSX3("RA_MAT")[1], 6)
	Local nRANOME   := If((TAMSX3("RA_NOME")[1]) > 0,TAMSX3("RA_NOME")[1], 40)
	Local nB1COD    := If((TAMSX3("B1_COD")[1]) > 0,TAMSX3("B1_COD")[1], 15)
	Local nTM7EQPTO := If((TAMSX3("TM7_EQPTO")[1]) > 0,TAMSX3("TM7_EQPTO")[1], 15)
	Local nTAMSRJ   := If((TAMSX3("RJ_FUNCAO")[1]) > 0,TAMSX3("RJ_FUNCAO")[1], 5)
	Local nTAMTKL   := 10
	Local nQAAMAT    := TAMSX3("QAA_MAT")[1]
	Local nA2COD     := TAMSX3("A2_COD")[1]
	Local nTMKCODUSU := TAMSX3("TMK_CODUSU")[1]
	
	Local nTAMCOMBO := Max(Max(nQAAMAT,nA2COD),Max(nTMKCODUSU,nRAMAT))
	
	aHelp := {}
	
	If FieldPos("TKL_BRIGAD") > 0
		nTAMTKL := If((TAMSX3("TKL_BRIGAD")[1]) > 0,TAMSX3("TKL_BRIGAD")[1], 10)
	EndIf

	//---------------------------------------------------
	// -- Alteracao do SX2
	//---------------------------------------------------
	aSX2 := {}
	
	aAdd(aSX2,{"TI0",Nil,STR0488,STR0488,STR0488,'E','TI0_FILIAL+TI0_PERMIS+TI0_SEQPER'}) // "PERMISSÕES"
	aAdd(aSX2,{"TI1",Nil,STR0489,STR0489,STR0489,'E','TI1_FILIAL+TI1_PERMIS+TI1_SEQPER+TI1_TIPFUN+TI1_CODFUN+TI1_NOMFUN'}) // "FUNCIONÁRIOS DA PERMISSÃO"
	aAdd(aSX2,{"TI2",Nil,STR0490,STR0490,STR0490,'E','TI2_FILIAL+TI2_PERMIS+TI2_SEQPER+TI2_NUMRIS'}) // "RISCOS DA PERMISSÃO"
	aAdd(aSX2,{"TI3",Nil,STR0491,STR0491,STR0491,'E','TI3_FILIAL+TI3_PERMIS+TI3_SEQPER+TI3_CODEPI'}) // "EPI'S DA PERMISSÃO"
	aAdd(aSX2,{"TI4",Nil,STR0492,STR0492,STR0492,'E','TI4_FILIAL+TI4_PERMIS+TI4_SEQPER+TI4_EQUIPA'}) // "EQUIPAMENTOS DA PERMISSÃO"
	aAdd(aSX2,{"TI5",Nil,STR0493,STR0493,STR0493,'E','TI5_FILIAL+TI5_PERMIS+TI5_SEQPER+TI5_QUESTI+TI5_CODGRU+TI5_QUESTA'}) // "CHECK-LIST DA PERMISSÃO"
	aAdd(aSX2,{"TI6",Nil,STR0494,STR0494,STR0494,'E','TI6_FILIAL+TI6_PERMIS+TI6_SEQPER+TI6_CODCON'}) // "CONTATOS EXTERNOS DA PERMISSÃO"
	
	aAdd( aSX2,{ "TJ1",Nil,STR0928,STR0928,STR0928,"E","TJ1_FILIAL+TJ1_QUESTI+DTOS( TJ1_DTINC )+TJ1_FUNC+TJ1_TAR+TJ1_CC+TJ1_AMB+TJ1_LOC+TJ1_MAT+TJ1_OSSIMU+TJ1_SEQRES" } ) // #"Respostas do Questionário - Cabeçalho"
	aAdd( aSX2,{ "TJ5",Nil,STR0930,STR0930,STR0930,"E","TJ5_FILIAL+TJ5_QUEST+DTOS( TJ5_DTRESP )+TJ5_FUNC+TJ5_TAR+TJ5_CC+TJ5_AMB+TJ5_LOC+TJ5_MAT+TJ5_OSSIMU+TJ5_SEQRES+TJ5_PERG+TJ5_RESPCD+TJ5_SEQGTD" } ) // #"Respostas do Questionário - Respostas"
	
	//---------------------------------------------------
	// -- Alteracao do SIX
	//---------------------------------------------------
	aSix := {}
	
	aAdd(aSix,{"TI0","1","TI0_FILIAL+TI0_PERMIS+TI0_SEQPER",STR0495,STR0495,STR0495,"S","S"}) // "Filial+Num. Perm."
	aAdd(aSix,{"TI0","2","TI0_FILIAL+TI0_SEQRES",STR1283,STR1283,STR1283,"S","S"}) // "Filial+Seq. Resp."
	aAdd(aSix,{"TI1","1","TI1_FILIAL+TI1_PERMIS+TI1_SEQPER+TI1_TIPFUN+TI1_CODFUN+TI1_NOMFUN",STR0496,STR0496,STR0496,"S","S"}) // "Filial+Num. Perm.+Tipo Func.+Código Func.+Executante"
	aAdd(aSix,{"TI2","1","TI2_FILIAL+TI2_PERMIS+TI2_SEQPER+TI2_NUMRIS",STR0497,STR0497,STR0497,"S","S"}) // "Filial+Num. Perm.+Número Risco"
	aAdd(aSix,{"TI3","1","TI3_FILIAL+TI3_PERMIS+TI3_SEQPER+TI3_CODEPI",STR0498,STR0498,STR0498,"S","S"}) // "Filial+Num. Perm.+Código EPI"
	aAdd(aSix,{"TI4","1","TI4_FILIAL+TI4_PERMIS+TI4_SEQPER+TI4_EQUIPA",STR0499,STR0499,STR0499,"S","S"}) // "Filial+Num. Perm.+Equipamento"
	aAdd(aSix,{"TI5","1","TI5_FILIAL+TI5_PERMIS+TI5_SEQPER+TI5_QUESTI+TI5_CODGRU+TI5_QUESTA",STR1282,STR1282,STR1282,"S","S"}) // "Filial+Num. Perm.+Questionário+Grupo Quest.+Questão"
	aAdd(aSix,{"TI6","1","TI6_FILIAL+TI6_PERMIS+TI6_SEQPER+TI6_CODCON",STR0501,STR0501,STR0501,"S","S"}) // "Filial+Num. Perm.+Cod. Contato"
	
	aAdd( aSIX,{ "TJ3","4","TJ3_FILIAL+TJ3_CODGRU+TJ3_QUESTI+TJ3_QUESTA",	STR0712,STR0712,STR0712,"S","S" } ) // #"Grupo de Perguntas"
	
	aAdd( aSIX,{ "TJ1","1","TJ1_FILIAL+TJ1_QUESTI+DTOS( TJ1_DTINC )+TJ1_FUNC+TJ1_TAR+TJ1_CC+TJ1_AMB+TJ1_LOC+TJ1_MAT+TJ1_OSSIMU+TJ1_SEQRES",STR1279,STR1279,STR1279,"S","S" } ) // #"Quest.+Data Inc.+Função+Tarefa+C.C.+Amb.+Loc.+Matr.+Ordem+Seq.Resp."
	aAdd( aSIX,{ "TJ1","5","TJ1_FILIAL+TJ1_SEQRES",STR1271,STR1271,STR1271,"S","S" } ) // #"Sequência da Resposta"
	aAdd( aSIX,{ "TJ5","1","TJ5_FILIAL+TJ5_QUEST+DTOS( TJ5_DTRESP )+TJ5_FUNC+TJ5_TAR+TJ5_CC+TJ5_AMB+TJ5_LOC+TJ5_MAT+TJ5_OSSIMU+TJ5_SEQRES+TJ5_PERG+TJ5_RESPCD+TJ5_SEQGTD",STR1278,STR1278,STR1278,"S","S" } ) // #"Quest+Data+Função+Tar+CC+Amb+Loc+Matr+Ordem+Seq+Quest+Resp+Seq Reg"
	aAdd( aSIX,{ "TJ5","2","TJ5_FILIAL+TJ5_QUEST+TJ5_PERG+TJ5_SEQRES",STR1106 + "+" + STR1271,STR1106 + "+" + STR1271,STR1106 + "+" + STR1271,"S","S" } ) // #"Sequência da Resposta"
	aAdd( aSIX,{ "TJ5","3","TJ5_FILIAL+TJ5_SEQRES",STR1271,STR1271,STR1271,"S","S" } ) // #"Sequência da Resposta"
	
	//MUDAR MUDAR MUDAR
	
	//---------------------------------------------------
	// -- Alteracao do SX3
	//---------------------------------------------------
	aSX3 := {}
	
	
	//-----------------------------------
	//TI1 - FUNCIONARIOS DA PERMISSAO
	//-----------------------------------
	
	aAdd(aSX3, {'TI1',Nil,'TI1_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial"
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI1",Nil,"TI1_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0502,STR0502,STR0502,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0503,STR0503,STR0503,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI1",Nil,"TI1_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TI1",Nil,"TI1_TIPFUN","C",01,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0504,STR0504,STR0504,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Func." 
					STR0505,STR0505,STR0505,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo do Funcionário"
					"@!",;				 							//Picture
					"PERTENCE('12')" ,;	//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					STR0506,STR0506,STR0506,;	//Box Port.,Box Esp.,Box Ing. // "1=Interno;2=Externo"
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TI1",Nil,"TI1_CODFUN","C",nRAMAT,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0507,STR0507,STR0507,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Código Func."
					STR0508,STR0508,STR0508,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Código do Funcionário"
					"@!",;//Picture
					"ExistCpo('SRA',M->TI1_CODFUN)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDTA992WHN('TI1_CODFUN')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	Aadd(aSX3,{"TI1",Nil,"TI1_NOMFUN",'C',nRANOME,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0509,STR0509,STR0509,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Executante" 
					STR0510,STR0510,STR0510,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Executante" 
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',; //VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"MDTA992WHN('TI1_NOMFUN')",'','','',; //PictVar,When,Ini BRW,GRP SXG,Folder  
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------------
	//TI2 - RISCOS DA PERMISSAO
	//-----------------------------------
	
	aAdd(aSX3, {'TI2',Nil,'TI2_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.  // "Filial"
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI2',Nil,"TI2_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0502,STR0502,STR0502,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0503,STR0503,STR0503,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI2",Nil,"TI2_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI2',Nil,"TI2_NUMRIS","C",09,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0511,STR0511,STR0511,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Número Risco" 
					STR0512,STR0512,STR0512,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Número do Risco"
					"@!",;				 							//Picture
					"MDT992VLD( 1 ) .AND. MDTA992EPI()" ,; //Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"TN0AVA",1,X3_USADO_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI2',Nil,"TI2_AGENTE","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0513,STR0513,STR0513,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Agente" 
					STR0514,STR0514,STR0514,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Agente"
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"NGSEEK( 'TN0',TI2->TI2_NUMRIS,01,'TN0_AGENTE' )",;//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ","","NGSEEK( 'TN0',TI2->TI2_NUMRIS,01,'TN0_AGENTE' )"," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI2',Nil,"TI2_NOMAGE","C",20,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0515,STR0515,STR0515,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome"
					STR0516,STR0516,STR0516,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Agente"
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"If(INCLUI, '', MDT992RELA( 'TI2', 1 ) )" ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ","","MDT992RELA( 'TI2', 1 )"," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TI2",Nil,"TI2_DTRECO","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0517,STR0517,STR0517,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt.Reconhec." 
					STR0518,STR0518,STR0518,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data de Reconhecimento"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI2' , 2 ) )" ,;                  						//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","MDT992RELA( 'TI2' , 2 )","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI2",Nil,"TI2_DTAVAL","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0519,STR0519,STR0519,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt.Avaliacao" 
					STR0520,STR0520,STR0520,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data de Avaliação"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI2' , 3 ) )" ,;                  						//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI2',Nil,"TI2_QTAGEN","N",9,3,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0521,STR0521,STR0521,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Quantidade" 
					STR0522,STR0522,STR0522,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Quantidade do Risco"
					"@E 99,999.999",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"If(INCLUI, '', MDT992RELA( 'TI2' , 4 ) )" ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI2',Nil,"TI2_UNIMED","C",6,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0523,STR0523,STR0523,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Unid. Medida" 
					STR0524,STR0524,STR0524,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Unidade de Medida"
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"If(INCLUI, '', MDT992RELA( 'TI2' , 5 ) )" ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V"," ",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	//-----------------------------------
	//TI3 - EPI'S DA PERMISSAO
	//-----------------------------------
	
	aAdd(aSX3, {'TI3',Nil,'TI3_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // Filial 
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // Filial do Sistema
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI3',Nil,"TI3_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0525,STR0525,STR0525,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0526,STR0526,STR0526,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // Nº Permissão de Trabalho
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
					
	aAdd(aSX3,{"TI3",Nil,"TI3_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	Aadd(aSX3,{'TI3',Nil,"TI3_CODEPI","C",nB1COD,0,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
					STR0527,STR0527,STR0527,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Código EPI" 
					STR0528,STR0528,STR0528,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do EPI"
					"@!",;				 							//Picture
					"ExistCpo('SB1',M->TI3_CODEPI)" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"SB1",1,X3_USADO_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					"",""," ","030"," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	Aadd(aSX3,{'TI3',Nil,"TI3_DESEPI",'C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0529,STR0529,STR0529,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição" 
					STR0530,STR0530,STR0530,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição do EPI"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK( 'SB1',TI3->TI3_CODEPI,01,'SB1->B1_DESC' )",;//Relacao // 
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',; //VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("SB1",TI3->TI3_CODEPI,1,"SB1->B1_DESC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder  
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------------//
	//TI4 - EQUIPAMENTOS DA PERMISSAO	 //
	//-----------------------------------//
	
	aAdd(aSX3, {'TI4',Nil,'TI4_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" 
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI4',Nil,"TI4_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0525,STR0525,STR0525,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0526,STR0526,STR0526,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI4",Nil,"TI4_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI4',Nil,"TI4_EQUIPA","C",nTM7EQPTO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0534,STR0534,STR0534,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Equipamento" 
					STR0535,STR0535,STR0535,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Equipamento"
					"@!",;				 							//Picture
					"ExistCpo('TM7',M->TI4_EQUIPA)" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"TM7",1,X3_USADO_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	Aadd(aSX3,{'TI4',Nil,"TI4_DESEQU",'C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0536,STR0536,STR0536,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição" 
					STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição do Equipamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK( 'TM7',TI4->TI4_EQUIPA,01,'TM7->TM7_NOEQTO' )",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',; //VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TM7",TI4->TI4_EQUIPA,1,"TM7->TM7_NOEQTO")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder  
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------------//
	//TI5 - CHECK-LIST DA PERMISSAO   	 //
	//-----------------------------------//
	
	aAdd(aSX3, {'TI5',Nil,'TI5_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" 
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI5',Nil,"TI5_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0525,STR0525,STR0525,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0526,STR0526,STR0526,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI5",Nil,"TI5_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência da Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_QUESTI","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0334,STR0334,STR0334,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Questionário" 
					STR0327,STR0327,STR0327,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Questionário"
					"@!",;				 							//Picture
					"MDTVLDTI5( 1 )" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"TJ2",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_CODGRU","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0318,STR0318,STR0318,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Código Grupo" 
					STR0319,STR0319,STR0319,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Grupo"
					"@!",;				 							//Picture
					"MDTVLDTI5( 2 )" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"TJ4",1,X3_USADO_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_DESCRI","C",110,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0033 ,STR0033 ,STR0033 ,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição"  
					STR0033 ,STR0033 ,STR0033 ,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição" 
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"MDTTI5REL( 1 )" ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_QUESTA","C",04,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1119,STR1119,STR1119,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Questão" 
					STR1119,STR1119,STR1119,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Questão"
					"9999",;				 							//Picture
					"MDTVLDTI5( 3 )" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					"TJ3",1,X3_USADO_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ","MDTWHENTI5( 1 )"," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_PERGUN","C",60,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0323 ,STR0323 ,STR0323 ,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Pergunta"  
					STR0344 ,STR0344 ,STR0344 ,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Pergunta do Questionário" 
					"@!",;				 							//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					"MDTTI5REL( 2 )" ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_OPERAD","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1277 ,STR1277 ,STR1277 ,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Operadores"  
					STR1277 ,STR1277 ,STR1277 ,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Operadores" 
					"@!",;				 							//Picture
					"MDTVLDTI5( 4 )" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"N","N","A","R","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					"#RetBoxTI5( 1 )","#RetBoxTI5( 1 )","#RetBoxTI5( 1 )",;									//Box Port.,Box Esp.,Box Ing.
					" ","MDTWHENTI5( 2 )"," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI5',Nil,"TI5_RESULT","C",08,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1276 ,STR1276 ,STR1276 ,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Valor Resp."  
					STR1275 ,STR1275 ,STR1275 ,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Valor da Resposta" 
					"########",;				 					//Picture
					" " ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"N","N","A","R","",;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ","MDTWHENTI5( 3 )"," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{ "TI5", Nil , "TI5_RESPOS" , "C" , 100 , 0 ,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					 STR1274, STR1274, STR1274                 ,; //Titulo //"Editar Opc."
					 STR1273, STR1273, STR1273                 ,; //"Editar Opções"
					 "@!"                                      ,; //Picture
					 ""                                        ,; //Valid
					 X3_EMUSO_USADO                            ,; //Usado
					 "",; //Relacao
					 "",0,X3_USADO_RESERV,"",""                ,; //F3,Nivel,Reserv,Check,Trigger
					 "","N","A","R",""                         ,; //Propri,Browse,Visual,Context,Obrigat
					 ""                                        ,; //VldUser
					 "","",""                                  ,; //Box Port.,Box Esp.,Box Ing.
					 "","MDTWHENTI5( 4 )","","",""                            ,; //PictVar,When,Ini BRW,GRP SXG,Folder		
					 "S","","",""," "," "                      }) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				 
	
	//-------------------------------------
	//TI6 - CONTATOS EXTERNOS DA PERMISSAO
	//-------------------------------------
	
	aAdd(aSX3, {'TI6',Nil,'TI6_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" 
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{'TI6',Nil,"TI6_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0525,STR0525,STR0525,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0526,STR0526,STR0526,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_NAOALTERA_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI6",Nil,"TI6_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI6',Nil,"TI6_CODCON","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0552,STR0552,STR0552,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Cod. Contato" 
					STR0553,STR0553,STR0553,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Contato"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI6',Nil,"TI6_NOMCON","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0554,STR0554,STR0554,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Contato" 
					STR0555,STR0555,STR0555,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Contato"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{'TI6',Nil,"TI6_TELEFO","C",15,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0556,STR0556,STR0556,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Telefone" 
					STR0557,STR0557,STR0557,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Telefone do Contato"
					"@!",;				 							//Picture
					"" ,;											//Valid
					X3_EMUSO_USADO,;                  						//Usado
					" " ,;                  						//Relacao
					" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;							//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	
	//-----------------------------------
	// TI0 - PERMISSÕES
	//-----------------------------------
	
	aAdd(aSX3, {'TI0',Nil,'TI0_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial" 
					STR0026,STR0026,STR0026,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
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
	
	aAdd(aSX3,{"TI0",Nil,"TI0_PERMIS","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0525,STR0525,STR0525,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
					STR0526,STR0526,STR0526,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
					"@!",;				 							//Picture
					"ExistChav( 'TI0',M->TI0_PERMIS )" ,;			//Valid
					X3_NAOALTERA_USADO,;                  			//Usado
					"GETSXENUM('TI0','TI0_PERMIS')" ,;                  						//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TI0",Nil,"TI0_SEQPER","C",03,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1284,STR1284,STR1284,;  	//Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
					STR1285,STR1285,STR1285,;		//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
					"@!",;				 							//Picture
					"" ,;			//Valid
					X3_EMUSO_USADO,;                  			//Usado
					"If(INCLUI,Replicate('0',Len(TI0->TI0_SEQPER)),TI0->TI0_SEQPER)" ,;			//Relacao
					" ",1,X3_USADO_RESERV," "," ",;       //F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;								//VldUser
					" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
					" ",""," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DATIMP","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0558,STR0558,STR0558,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Data Imp." 
					STR0559,STR0559,STR0559,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Imp. do Relatório"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DTPINI","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0562,STR0562,STR0562,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt Prev. Ini"
					STR0563,STR0563,STR0563,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Prevista Início"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HRPINI","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0564,STR0564,STR0564,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr Prev. Ini" 
					STR0565,STR0565,STR0565,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Prevista Início"
					"99:99",;//Picture
					"NGValHora(M->TI0_HRPINI,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DTPFIM","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0566,STR0566,STR0566,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt Prev. Fim" 
					STR0567,STR0567,STR0567,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Prevista Fim"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HRPFIM","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0568,STR0568,STR0568,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr Prev. Fim" 
					STR0569,STR0569,STR0569,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Prevista Fim"
					"99:99",;//Picture
					"NGValHora(M->TI0_HRPFIM,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DTRINI","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0570,STR0570,STR0570,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt. Real Ini" 
					STR0571,STR0571,STR0571,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Real Início"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HRRINI","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0572,STR0572,STR0572,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr. Real Ini" 
					STR0573,STR0573,STR0573,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Real Início"
					"99:99",;//Picture
					"NGValHora(M->TI0_HRRINI,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DTRFIM","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0574,STR0574,STR0574,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt. Real Fim" 
					STR0575,STR0575,STR0575,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Real Fim"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HRRFIM","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0576,STR0576,STR0576,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr. Real Fim" 
					STR0577,STR0577,STR0577,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Real Fim"
					"99:99",;//Picture
					"NGValHora(M->TI0_HRRFIM,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DTCONC","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0578,STR0578,STR0578,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt Conclusão" 
					STR0579,STR0579,STR0579,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Conclusão "
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HRCONC","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0580,STR0580,STR0580,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr Conclusão" 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Conclusão "
					"99:99",;//Picture
					"NGValHora(M->TI0_HRCONC,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DINIRV","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0582,STR0582,STR0582,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt. Rev. Ini" 
					STR0583,STR0583,STR0583,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Revalidação Início"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HINIRV","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0584,STR0584,STR0584,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr. Rev. Ini" 
					STR0585,STR0585,STR0585,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Revalidação Início"
					"99:99",;//Picture
					"NGValHora(M->TI0_HINIRV,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DFIMRV","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0586,STR0586,STR0586,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Dt. Rev. Fim" 
					STR0587,STR0587,STR0587,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Data Revalidação Fim"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_HFIMRV","C",5,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0588,STR0588,STR0588,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Hr. Rev. Fim" 
					STR0589,STR0589,STR0589,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Hora Revalidação Fim"
					"99:99",;//Picture
					"NGValHora(M->TI0_HFIMRV,.T.)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_TIPVIG","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0590,STR0590,STR0590,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Vigia" 
					STR0591,STR0591,STR0591,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo do Vigia"
					"@!",;//Picture
					"MDT992CBX('M->TI0_TIPVIG','M->TI0_CODVIG','M->TI0_NOMVIG')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(Inclui,'1','TI0->TI0_TIPVIG')",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0592,STR0592,STR0592,;//Box Port.,Box Esp.,Box Ing. // "1=Funcionários;2=Sesmt;3=Outros"
					""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_CODVIG","C",nTAMCOMBO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0593,STR0593,STR0593,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Cod. Vigia" 
					STR0594,STR0594,STR0594,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Vigia"
					"@!",;//Picture
					"MDT992COD(1)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT992WHF3()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMVIG","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0595,STR0595,STR0595,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Vigia" 
					STR0596,STR0596,STR0596,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Vigia"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI0' , 1 ) )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder  
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_TIPERM","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0597,STR0597,STR0597,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tp Permissão" 
					STR0598,STR0598,STR0598,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo de Permissão"
					"@!",;//Picture
					"Pertence('123456789ABX')",;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"",;//Relacao
					" ",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0599,STR0599,STR0599,;//Box Port.,Box Esp.,Box Ing. // "1=Plataf.;2=Man. Civil;3=Explosivos;4=Altura.;5=Escav./Demol.;6=Elet.;7=Solda;8=Confin.;9=A Frio;A=Radiac.;B=Pressao;X=Outros"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_MAOBRA","N",3,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0600,STR0600,STR0600,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Mão-de-Obra" 
					STR0600,STR0600,STR0600,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Mão-de-Obra"
					"999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_FDSFER","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0601,STR0601,STR0601,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Fds/Feriado?" 
					STR0602,STR0602,STR0602,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Fim de Semana ou Feriado?"
					"@!",;//Picture
					"Pertence('12')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0603,STR0603,STR0603,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMEMP","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0604,STR0604,STR0604,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Empresa" 
					STR0605,STR0605,STR0605,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome da Empresa Emissora"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0606,STR0606,STR0606,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Resp." 
					STR0607,STR0607,STR0607,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo do Responsável"
					"@!",;//Picture
					"MDT992CBX('M->TI0_TIPRES','M->TI0_CODRES','M->TI0_NOMRES')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(Inclui,'1','TI0->TI0_TIPRES')",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0592,STR0592,STR0592,;//Box Port.,Box Esp.,Box Ing. // "1=Funcionários;2=Sesmt;3=Outros"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_CODRES","C",nTAMCOMBO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0609,STR0609,STR0609,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Resp.Técnico" 
					STR0610,STR0610,STR0610,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Cód. Responsável Técnico"
					"@!",;//Picture
					"MDT992COD(2)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT992WHF3()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMRES","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0611,STR0611,STR0611,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Resp.Técnico" 
					STR0612,STR0612,STR0612,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome do Resp. Técnico"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI0' , 2 ) )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_CCUSTO","C",nCTTCUSTO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0613,STR0613,STR0613,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Centro Custo" 
					STR0614,STR0614,STR0614,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Desc. do Centro de Custo"
					"@!",;//Picture
					"MDT992VLD(4)" ,;			//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"CTT",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","004","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_DESCC","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0615,STR0615,STR0615,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Desc. C.C."
					STR0616,STR0616,STR0616,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição do C. de Custo"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(INCLUI, "", Posicione("CTT", 1, xFilial("CTT")+TI0->TI0_CCUSTO, "CTT_DESC01"))',;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","",'Posicione("CTT", 1, xFilial("CTT")+TI0->TI0_CCUSTO, "CTT_DESC01")',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_FUNCAO","C",nTAMSRJ,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0617,STR0617,STR0617,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Função" 
					STR0618,STR0618,STR0618,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Função da Permissão"
					"@!",;//Picture
					"MDT992VLD(5)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRJ",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DESFUN","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0619,STR0619,STR0619,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição" 
					STR0620,STR0620,STR0620,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição da Função"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI,'',Posicione( 'SRJ' , 1 , xFilial( 'SRJ' ) + TI0->TI0_FUNCAO ,'RJ_DESC' ))",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","Posicione( 'SRJ' , 1 , xFilial( 'SRJ' ) + TI0->TI0_FUNCAO ,'RJ_DESC' )","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{"TI0",Nil,"TI0_CODTAR","C",6,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0953,STR0953,STR0953,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tarefa" 
					STR0953,STR0953,STR0953,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tarefa"
					"@!",;//Picture
					"MDT992VLD(6)" ,;	//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"TN5",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_NOMTAR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1272,STR1272,STR1272,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Tarefa"
					STR1272,STR1272,STR1272,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome Tarefa"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If( Inclui,'',Posicione( 'TN5',1,xFilial( 'TN5' ) + TI0->TI0_CODTAR,'TN5->TN5_NOMTAR' ) )",;// Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_LOCTRA","C",6,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0621,STR0621,STR0621,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Local Trab." 
					STR0622,STR0622,STR0622,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Cód. do Local de Trabalho"
					"@!",;//Picture
					"MDT992VLD(7)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"TNE",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DESLOC","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0623,STR0623,STR0623,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição" 
					STR0624,STR0624,STR0624,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Desc. Local de Trabalho"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI,'',Posicione( 'TNE' , 1 , xFilial('TNE') + TI0->TI0_LOCTRA , 'TNE_NOME' ))",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","Posicione( 'TNE' , 1 , xFilial('TNE') + TI0->TI0_LOCTRA , 'TNE_NOME' )","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_TIPSUP","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0625,STR0625,STR0625,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Superv." 
					STR0626,STR0626,STR0626,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo de Supervisor"
					"@!",;//Picture
					"MDT992CBX('M->TI0_TIPSUP','M->TI0_CODSUP','M->TI0_NOMSUP')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(Inclui,'1','TI0->TI0_TIPSUP')",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0592,STR0592,STR0592,;//Box Port.,Box Esp.,Box Ing. // "1=Funcionários;2=Sesmt;3=Outros"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_CODSUP","C",nTAMCOMBO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0628,STR0628,STR0628,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Supervisor" 
					STR0629,STR0629,STR0629,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código do Supervisor"
					"@!",;//Picture
					"MDT992COD(3)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT992WHF3()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMSUP","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0630,STR0630,STR0630,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Sup." 
					STR0631,STR0631,STR0631,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome Supervisor"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI0' , 3 ) )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_TIPSUE","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0632,STR0632,STR0632,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Sup. E." 
					STR0633,STR0633,STR0633,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo Supervisor Execução"
					"@!",;//Picture
					"MDT992CBX('M->TI0_TIPSUE','M->TI0_CODSUE','M->TI0_NOMSUE')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(Inclui,'1','TI0->TI0_TIPSUE')",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0592,STR0592,STR0592,;//Box Port.,Box Esp.,Box Ing. // "1=Funcionários;2=Sesmt;3=Outros"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_CODSUE","C",nTAMCOMBO,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0635,STR0635,STR0635,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Sup.Execução" 
					STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Cód. Supervisor Execução"
					"@!",;//Picture
					"MDT992COD(4)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT992WHF3()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMSUE","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0637,STR0637,STR0637,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Nome Sup.Ex." 
					STR0638,STR0638,STR0638,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Nome Supervisor Execução"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '', MDT992RELA( 'TI0' , 4 ) )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_DESTRA","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0639,STR0639,STR0639,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Desc. Trab." 
					STR0640,STR0640,STR0640,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição de Trabalho"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_EQUIPE","C",nTAMTKL,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0641,STR0641,STR0641,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Eq. Resgate" 
					STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Equipe de Resgate"
					"@!",;//Picture
					"ExistCpo('TKL',M->TI0_EQUIPE)" ,;											//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"TKL",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_NOMEQU","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0643,STR0643,STR0643,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Descrição" 
					STR0644,STR0644,STR0644,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Descrição Equipe Resgate"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If(INCLUI, '',Posicione( 'TKL', 1 , xFilial( 'TKL' ) + TI0->TI0_EQUIPE , 'TKL_DESC'))",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","Posicione( 'TKL', 1 , xFilial( 'TKL' ) + TI0->TI0_EQUIPE , 'TKL_DESC')","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_AREARE","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0645,STR0645,STR0645,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Área Rest.?" 
					STR0646,STR0646,STR0646,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Área Restrita?"
					"@!",;//Picture
					"Pertence('12')",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(Inclui,'2',TI0->TI0_AREARE)",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0647,STR0647,STR0647,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_RISCOS","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0648,STR0648,STR0648,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Riscos Exp." 
					STR0649,STR0649,STR0649,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Riscos Expostos?"
					"@!",;//Picture
					"MDT992VLD(3)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(Inclui,'2',TI0->TIO_RISCOS)",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0650,STR0650,STR0650,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_EPINEC","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0651,STR0651,STR0651,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "EPI's Nec." 
					STR0652,STR0652,STR0652,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "EPI's Necessários?"
					"@!",;//Picture
					"MDT992VLD(8)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(Inclui,'2',TI0->TI0_EPINEC)",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0653,STR0653,STR0653,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_EQUIPA","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0654,STR0654,STR0654,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Equipamentos" 
					STR0655,STR0655,STR0655,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Utiliza Equipamentos?"
					"@!",;//Picture
					"MDT992VLD( 2 )",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(Inclui,'2',TI0->TI0_EQUIPA)",;//Relacao				
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0656,STR0656,STR0656,;//Box Port.,Box Esp.,Box Ing. // "1=Sim;2=Não"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TI0",Nil,"TI0_OBSERV","M",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Observações" 
					STR0658,STR0658,STR0658,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Observações Gerais"
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If( !INCLUI, MSMM( TI0->TI0_OBSSYP ),'' )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TI0",Nil,"TI0_OBSSYP","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0657,STR0657,STR0657,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Observações" 
					STR0658,STR0658,STR0658,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Observações Gerais"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TI0",Nil,"TI0_STATUS","C",1,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0659,STR0659,STR0659,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Status" 
					STR0660,STR0660,STR0660,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Status da Permissão"
					"@!",;//Picture
					"Pertence('12345')",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"If( Inclui,'4',TI0->TI0_STATUS )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR0661,STR0661,STR0661,;//Box Port.,Box Esp.,Box Ing. // "1=Liberada;2=Não Liberada;3=Respondida Parcialmente;4=Não Respondida;5=Reavaliada"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_MEDIDA","M",80,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0665,STR0665,STR0665,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Med. Prev." 
					STR0666,STR0666,STR0666,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Medidas Preventivas"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If( !INCLUI, MSMM( TI0->TI0_MEDSYP ),'' )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TI0",Nil,"TI0_MEDSYP","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0665,STR0665,STR0665,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Med. Prev." 
					STR0666,STR0666,STR0666,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Medidas Preventivas"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TI0",Nil,"TI0_PROCED","M",80,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0667,STR0667,STR0667,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Procediment." 
					STR0668,STR0668,STR0668,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Procedimentos Emergência"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"If( !INCLUI, MSMM( TI0->TI0_PROSYP ),'' )",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TI0",Nil,"TI0_PROSYP","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0667,STR0667,STR0667,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Procediment." 
					STR0668,STR0668,STR0668,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Procedimentos Emergência"
					"@!",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"N","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {"TI0",Nil,"TI0_SEQRES","C", 9 , 0 ,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0634,STR0634,STR0634,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Seq. Resp."
					STR1271,STR1271,STR1271,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência da Resposta"
					"",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------------
	// TJ1 - Respostas do Questionário - Cabeçalho
	//-----------------------------------
	aAdd(aSX3, {"TJ1",Nil,"TJ1_SEQRES","C", 9 , 0 ,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0634,STR0634,STR0634,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Seq. Resp."
					STR1271,STR1271,STR1271,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência da Resposta"
					"",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------------
	// TJ5 - Respostas do Questionário - Respostas
	//-----------------------------------				
	aAdd(aSX3, {"TJ5",Nil,"TJ5_SEQRES","C", 9 , 0 ,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0634,STR0634,STR0634,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Seq. Resp."
					STR1271,STR1271,STR1271,;//Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência da Resposta"
					"",;//Picture
					"",;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//----------
	// Help
	//----------
	aAdd( aHelp,{ "TI1_FILIAL" ,STR0673 } ) // "Indica Filial do Funcionário da Permissão."
	aAdd( aHelp,{ "TI1_PERMIS" ,STR0674 } ) // "Indica a Permissão relacionada ao Funcionário."
	aAdd( aHelp,{ "TI1_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI1_TIPFUN" ,STR0675 } ) // "Indica se o Funcionário é Interno ou Externo."
	aAdd( aHelp,{ "TI1_CODFUN" ,STR0676 } ) // "Indica Matrícula para Funcionário Interno."
	aAdd( aHelp,{ "TI1_NOMFUN" ,STR0677 } ) // "Indica Nome do Funcionário/Executante."
	aAdd( aHelp,{ "TI2_FILIAL" ,STR0678 } ) // "Indica a Filial do Risco da Permissão."
	aAdd( aHelp,{ "TI2_PERMIS" ,STR0679 } ) // "Indica Permissão relacionada ao Risco"
	aAdd( aHelp,{ "TI2_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI2_NUMRIS" ,STR0680 } ) // "Indica o número do Risco."
	aAdd( aHelp,{ "TI2_AGENTE" ,STR0681 } ) // "Indica o Código do Agente."
	aAdd( aHelp,{ "TI2_NOMAGE" ,STR0682 } ) // "Indica o Nome do Agente."
	aAdd( aHelp,{ "TI2_DTRECO" ,STR0683 } ) // "Indica Data de Reconhecimento do Risco."
	aAdd( aHelp,{ "TI2_DTAVAL" ,STR0684 } ) // "Indica Data de Avaliação do Risco."
	aAdd( aHelp,{ "TI2_QTAGEN" ,STR0685 } ) // "Indica Quantidade do Risco."
	aAdd( aHelp,{ "TI2_UNIMED" ,STR0686 } ) // "Indica Unidade de Medida do Risco."
	aAdd( aHelp,{ "TI3_FILIAL" ,STR0687 } ) // "Indica Filial do EPI da Permissão."
	aAdd( aHelp,{ "TI3_PERMIS" ,STR0688 } ) // "Indica Permissão relacionada ao EPI."
	aAdd( aHelp,{ "TI3_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI3_CODEPI" ,STR0689 } ) // "Indica o Código do EPI."
	aAdd( aHelp,{ "TI3_DESEPI" ,STR0690 } ) // "Indica a Descrição do EPI."
	aAdd( aHelp,{ "TI4_FILIAL" ,STR0692 } ) // "Indica Filial do Equipamento da Permissão."
	aAdd( aHelp,{ "TI4_PERMIS" ,STR0693 } ) // "Indica Permissão relacionada ao Equipamento."
	aAdd( aHelp,{ "TI4_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI4_EQUIPA" ,STR0694 } ) // "Indica o código do Equipamento."
	aAdd( aHelp,{ "TI4_DESEQU" ,STR0695 } ) // "Indica Descrição do Equipamento."
	aAdd( aHelp,{ "TI5_FILIAL" ,STR0697 } ) // "Indica Filial do Check-List da Permissão."
	aAdd( aHelp,{ "TI5_PERMIS" ,STR0698 } ) // "Indica Filial relacionada ao Check-List."
	aAdd( aHelp,{ "TI5_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI5_PERMIS" ,STR0698 } ) // "Indica Filial relacionada ao Check-List."
	aAdd( aHelp,{ "TI5_QUESTI" ,STR1129 } ) // "Informar o Código do Questionário."
	aAdd( aHelp,{ "TI5_CODGRU" ,STR1203 } ) // "Informar o código do grupo de perguntas."
	aAdd( aHelp,{ "TI5_QUESTA" ,STR1151 } ) // "Informe o Número da Questão."
	aAdd( aHelp,{ "TI5_PERGUN" ,STR1152 } ) // "Informe a Pergunta da Questão."
	aAdd( aHelp,{ "TI5_OPERAD" ,STR1270 } ) // "Informe a operação de comparação."
	aAdd( aHelp,{ "TI5_RESULT" ,STR1269 } ) // "Informe a resposta obrigatória."
	aAdd( aHelp,{ "TI5_RESPOS" ,STR1269 } ) // "Informe a resposta obrigatória."
	aAdd( aHelp,{ "TI5_DESCRI" ,STR1204 } ) // "Informar a descrição do grupo de perguntas."
	aAdd( aHelp,{ "TI6_FILIAL" ,STR0704 } ) // "Indica a Filial do Contato Externo da Permissão."
	aAdd( aHelp,{ "TI6_PERMIS" ,STR0705 } ) // "Indica a Permissão relacionada ao Contato Externo."
	aAdd( aHelp,{ "TI6_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI6_CODCON" ,STR0706 } ) // "Indica o Código do Contato."
	aAdd( aHelp,{ "TI6_NOMCON" ,STR0707 } ) // "Indica o Nome do Contato."
	aAdd( aHelp,{ "TI6_TELEFO" ,STR0708 } ) // "Indica Telefone do Contato."
	aAdd( aHelp,{ "TI0_FILIAL" ,STR0709 } ) // "Indica Filial da Permissão."
	aAdd( aHelp,{ "TI0_PERMIS" ,STR0710 } ) // "Indica o Código da Permissão."
	aAdd( aHelp,{ "TI0_SEQPER" ,STR1286 } ) // "Indica a sequência da permissão de trabalho."
	aAdd( aHelp,{ "TI0_DATIMP" ,STR0711 } ) // "Indica Data de Impressão do Relatório."
	aAdd( aHelp,{ "TI0_DTPINI" ,STR0713 } ) // "Indica Data Prevista Início."
	aAdd( aHelp,{ "TI0_HRPINI" ,STR0714 } ) // "Indica Hora Prevista Início."
	aAdd( aHelp,{ "TI0_DTPFIM" ,STR0715 } ) // "Indica Data Previsata Fim."
	aAdd( aHelp,{ "TI0_HRPFIM" ,STR0716 } ) // "Indica Hora Prevista Fim."
	aAdd( aHelp,{ "TI0_DTRINI" ,STR0717 } ) // "Indica Data Real Início." 
	aAdd( aHelp,{ "TI0_HRRINI" ,STR0718 } ) // "Indica Hora Real Início."
	aAdd( aHelp,{ "TI0_DTRFIM" ,STR0719 } ) // "Indica Data Real Fim."
	aAdd( aHelp,{ "TI0_HRRFIM" ,STR0720 } ) // "Indica Hora Real Fim."
	aAdd( aHelp,{ "TI0_DTCONC" ,STR0721 } ) // "Indica Data de Conclusão."
	aAdd( aHelp,{ "TI0_HRCONC" ,STR0722 } ) // "Indica Hora de Conclusão."
	aAdd( aHelp,{ "TI0_DINIRV" ,STR0723 } ) // "Indica Data de Revalidação Início."
	aAdd( aHelp,{ "TI0_HINIRV" ,STR0724 } ) // "Indica Hora Revalidação Início."
	aAdd( aHelp,{ "TI0_DFIMRV" ,STR0725 } ) // "Indica Data Revalidação Fim."
	aAdd( aHelp,{ "TI0_HFIMRV" ,STR0726 } ) // "Indica Hora Revalidação Fim."
	aAdd( aHelp,{ "TI0_TIPVIG" ,STR0727 } ) // "Indica Tipo de Vigia 1 para Funcionário, 2 para SESMT, 3 para Outros."
	aAdd( aHelp,{ "TI0_CODVIG" ,STR0728 } ) // "Indica Código do Vigia."
	aAdd( aHelp,{ "TI0_NOMVIG" ,STR0729 } ) // "Indica Nome do Vigia."
	aAdd( aHelp,{ "TI0_TIPERM" ,STR0730 } ) // "Indica o Tipo da Permissão de Trabalho: 1 - Plataforma, 2 - Manutenção Civil, 3 - Explosivos, 4 - Altura, 5 - Escavações/Demolições, 6 - Eletricidade, 7 - Solda (A Quente), 8 - Confinamento, 9 - A Frio, A - Radiação, B - Pressão, X - Outros "
	aAdd( aHelp,{ "TI0_MAOBRA" ,STR0731 } ) // "Indica Mão-de-Obra."
	aAdd( aHelp,{ "TI0_FDSFER" ,STR0732 } ) // "Indica se Trabalho será executado em Final de Semana ou Feriado."
	aAdd( aHelp,{ "TI0_NOMEMP" ,STR0733 } ) // "Indica Nome da Empresa Emissora."
	aAdd( aHelp,{ "TI0_TIPRES" ,STR0734 } ) // "Indica o Tipo de Responsável 1 para Funcionário, 2 para SESMT, 3 para Outros."
	aAdd( aHelp,{ "TI0_CODRES" ,STR0735 } ) // "Indica Código do Responsável Técnico."
	aAdd( aHelp,{ "TI0_NOMRES" ,STR0736 } ) // "Indica Nome do Responsável Técnico."
	aAdd( aHelp,{ "TI0_CCUSTO" ,STR0737 } ) // "Indica Centro de Custo Relacionado a Permissão de Trabalho."
	aAdd( aHelp,{ "TI0_DESCC"  ,STR0738 } ) // "Indica Descrição do Centro de Custo."
	aAdd( aHelp,{ "TI0_FUNCAO" ,STR0739 } ) // "Indica Função Relacionada a Permissão de Trabalho."
	aAdd( aHelp,{ "TI0_DESFUN" ,STR0740 } ) // "Indica Descrição da Função."
	aAdd( aHelp,{ "TI0_LOCTRA" ,STR0741 } ) // "Indica Código do Local de Trabalho."
	aAdd( aHelp,{ "TI0_DESLOC" ,STR0742 } ) // "Indica Descrição do Local de Trabalho."
	aAdd( aHelp,{ "TI0_TIPSUP" ,STR0743 } ) // "Indica Tipo de Supervisor: 1 - Funcionário, 2 - SESMT, 3 - Outros."
	aAdd( aHelp,{ "TI0_CODSUP" ,STR0744 } ) // "Indica o Código do Supervisor do Trabalho."
	aAdd( aHelp,{ "TI0_NOMSUP" ,STR0745 } ) // "Indica Nome do Supervisor do Trabalho."
	aAdd( aHelp,{ "TI0_TIPSUE" ,STR0746 } ) // "Indica Tipo do Supervisor de Execução: 1 - Funcionário, 2 - SESMT, 3 - Outros."
	aAdd( aHelp,{ "TI0_CODSUE" ,STR0747 } ) // "Indica Código do Supervisor da Execução do Trabalho."
	aAdd( aHelp,{ "TI0_NOMSUE" ,STR0748 } ) // "Indica Nome do Supervisor de Execução."
	aAdd( aHelp,{ "TI0_DESTRA" ,STR0749 } ) // "Indica Descrição do Trabalho."
	aAdd( aHelp,{ "TI0_EQUIPE" ,STR0750 } ) // "Indica Equipe de Resgate preparada para situações emergenciais."
	aAdd( aHelp,{ "TI0_NOMEQU" ,STR0751 } ) // "Indica Nome da Equipe de Resgate."
	aAdd( aHelp,{ "TI0_AREARE" ,STR0752 } ) // "Indica se Área Restrita: 1 - Sim ou 2 - Não."
	aAdd( aHelp,{ "TI0_RISCOS" ,STR0753 } ) // "Indica se possui Riscos Expostos: 1 - Sim ou 2 - Não."
	aAdd( aHelp,{ "TI0_EPINEC" ,STR0754 } ) // "Indica se possui EPI's necessários: 1 - Sim ou 2 - Não."
	aAdd( aHelp,{ "TI0_EQUIPA" ,STR0755 } ) // "Indica se Trabalho utiliza Equipamentos: 1 - Sim ou 2 - Não."
	aAdd( aHelp,{ "TI0_OBSERV" ,STR0756 } ) // "Indica Observações Gerais do Trabalho."
	aAdd( aHelp,{ "TI0_OBSSYP" ,STR0756 } ) // "Indica Observações Gerais do Trabalho."
	aAdd( aHelp,{ "TI0_STATUS" ,STR0757 } ) // "Indica Status da Permissão de Trabalho: 1 - Liberada, 2 - Não Liberada, 3 - Respondida Parcialmente ou 4 - Não Respondida."
	aAdd( aHelp,{ "TI0_MEDIDA" ,STR0759 } ) // "Indica Medidas Preventivas do Trabalho."
	aAdd( aHelp,{ "TI0_MEDSYP" ,STR0759 } ) // "Indica Medidas Preventivas do Trabalho."
	aAdd( aHelp,{ "TI0_PROCED" ,STR0760 } ) // "Indica Procedimentos de Emergência do Trabalho."
	aAdd( aHelp,{ "TI0_PROSYP" ,STR0760 } ) // "Indica Procedimentos de Emergência do Trabalho."
	aAdd( aHelp,{ "TI0_CODTAR" ,STR1268 } ) // "Indica código da Tarefa relacionada a Permissão de Trabalho."
	aAdd( aHelp,{ "TI0_NOMTAR" ,STR1267 } ) // "Indica nome da Tarefa relacionada a Permissão de Trabalho."
	aAdd( aHelp,{ "TI0_SEQRES" ,STR1266 } ) // "Indica código de sequencial do relacionamento do questionário."
	aAdd( aHelp,{ "TJ5_SEQRES" ,STR1266 } ) // "Indica código de sequencial do relacionamento do questionário."
	aAdd( aHelp,{ "TJ1_SEQRES" ,STR1266 } ) // "Indica código de sequencial do relacionamento do questionário."

	//---------------------------------------------------
	// -- Alteracao do SX7
	//---------------------------------------------------
	aSX7 := {}
	aAdd(aSx7,{"TI1_CODFUN","001",;//X7_CAMPO//X7_SEQUENC
	   		  "SRA->RA_NOME",;//X7_REGRA
				  "TI1_NOMFUN","P","S","SRA",1,'xFilial("SRA")+M->TI1_CODFUN'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	aAdd(aSx7,{"TI2_NUMRIS","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TN0->TN0_AGENTE",;//X7_REGRA
				  "TI2_AGENTE","P","S","TN0",1,'xFilial("TN0")+M->TI2_NUMRIS'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI2_NUMRIS","002",;//X7_CAMPO//X7_SEQUENC
	   		  "TN0->TN0_DTRECO",;//X7_REGRA
				  "TI2_DTRECO","P","S","TN0",1,'xFilial("TN0")+M->TI2_NUMRIS'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI2_NUMRIS","003",;//X7_CAMPO//X7_SEQUENC
	   		  "TN0->TN0_DTAVAL",;//X7_REGRA
				  "TI2_DTAVAL","P","S","TN0",1,'xFilial("TN0")+M->TI2_NUMRIS'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI2_NUMRIS","004",;//X7_CAMPO//X7_SEQUENC
	   		  "TN0->TN0_QTAGEN",;//X7_REGRA		
				  "TI2_QTAGEN","P","S","TN0",1,'xFilial("TN0")+M->TI2_NUMRIS'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI2_NUMRIS","005",;//X7_CAMPO//X7_SEQUENC
	   		  "TN0->TN0_UNIMED",;//X7_REGRA		
				  "TI2_UNIMED","P","S","TN0",1,'xFilial("TN0")+M->TI2_NUMRIS'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	aAdd(aSx7,{"TI3_CODEPI","001",;//X7_CAMPO//X7_SEQUENC
	   		  "SB1->B1_DESC",;//X7_REGRA
				  "TI3_DESEPI","P","S","SRA",1,'xFilial("SRA")+M->TI3_CODEPI'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI4_EQUIPA","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TM7->TM7_NOEQTO",;//X7_REGRA
				  "TI4_DESEQU","P","S","TM7",1,'xFilial("TM7")+M->TI4_EQUIPA'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	aAdd(aSx7,{"TI5_CODGRU","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TJ4->TJ4_DESCRI",;//X7_REGRA
				  "TI5_DESCRI","P","S","TJ4",1,'xFilial("TJ4")+M->TI5_CODGRU'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	aAdd(aSx7,{"TI5_QUESTA","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TJ3->TJ3_PERGUN",;//X7_REGRA
				  "TI5_PERGUN","P","S","TJ3",1,'xFilial("TJ3")+M->TI5_QUESTI + M->TI5_QUESTA',"Type('M->TI5_QUESTI') <> 'U'","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	aAdd(aSx7,{"TI0_CCUSTO","001",;//X7_CAMPO//X7_SEQUENC
	   		  "CTT->CTT_DESC01",;//X7_REGRA
				  "TI0_DESCC","P","S","CTT",1,'xFilial("CTT")+M->TI0_CCUSTO'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI0_LOCTRA","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TNE->TNE_NOME",;//X7_REGRA
				  "TI0_DESLOC","P","S","TNE",1,'xFilial("TNE")+M->TI0_LOCTRA'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI0_FUNCAO","001",;//X7_CAMPO//X7_SEQUENC
	   		  "SRJ->RJ_DESC",;//X7_REGRA
				  "TI0_DESFUN","P","S","SRJ",1,'xFilial("SRJ")+M->TI0_FUNCAO'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	aAdd(aSx7,{"TI0_EQUIPE","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TKL->TKL_DESC",;//X7_REGRA
				  "TI0_NOMEQU","P","S","TKL",1,'xFilial("TKL")+M->TI0_EQUIPE'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
				  
	aAdd(aSx7,{"TI0_CODTAR","001",;//X7_CAMPO//X7_SEQUENC
	   		  "TN5->TN5_NOMTAR",;//X7_REGRA
				  "TI0_NOMTAR","P","S","TN5",1,'xFilial("TN5")+M->TI0_CODTAR'," ","S"})//X7_CDOMIN//X7_TIPO//X7_SEEK//X7_ALIAS//X7_ORDEM//X7_CHAVE//X7_CONDIC//X7_PROPRI
	
	//---------------------------------------------------
	// -- Criacao de SX9
	//---------------------------------------------------
	
	aADD(aSX9,   {"SRA","   ","TI1","RA_MAT"		,"TI1_CODFUN","S","1","N","#TI1_TIPFUN = '1'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SRA","   ","TI0","RA_MAT"		,"TI0_CODRES","S","1","N","#TI0_TIPRES = '1'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SRA","   ","TI0","RA_MAT"		,"TI0_CODVIG","S","1","N","#TI0_TIPVIG = '1'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SRA","   ","TI0","RA_MAT"		,"TI0_CODSUP","S","1","N","#TI0_TIPSUP = '1'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SRA","   ","TI0","RA_MAT"		,"TI0_CODSUE","S","1","N","#TI0_TIPSUE = '1'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	aADD(aSX9,   {"TMK","   ","TI0","TMK_CODUSU"		,"TI0_CODRES","S","1","N","#TI0_TIPRES = '2'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TMK","   ","TI0","TMK_CODUSU"		,"TI0_CODVIG","S","1","N","#TI0_TIPVIG = '2'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TMK","   ","TI0","TMK_CODUSU"		,"TI0_CODSUP","S","1","N","#TI0_TIPSUP = '2'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TMK","   ","TI0","TMK_CODUSU"		,"TI0_CODSUE","S","1","N","#TI0_TIPSUE = '2'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	aADD(aSX9,   {"QAA","   ","TI0","QAA_MAT"		,"TI0_CODRES","S","1","N","#TI0_TIPRES = '3'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"QAA","   ","TI0","QAA_MAT"		,"TI0_CODVIG","S","1","N","#TI0_TIPVIG = '3'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"QAA","   ","TI0","QAA_MAT"		,"TI0_CODSUP","S","1","N","#TI0_TIPSUP = '3'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"QAA","   ","TI0","QAA_MAT"		,"TI0_CODSUE","S","1","N","#TI0_TIPSUE = '3'","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	aADD(aSX9,   {"TJ1","   ","TI0","TJ1_SEQRES"	,"TI0_SEQRES","S","1","1"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TJ1","   ","TJ5","TJ1_SEQRES"	,"TJ5_SEQRES","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE

	aADD(aSX9,   {"TJ2","   ","TI5","TJ2_QUESTI"	,"TI5_QUESTI","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TJ3","   ","TI5","TJ3_QUESTA"	,"TI5_QUESTA","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TJ4","   ","TI5","TJ4_CODGRU"	,"TI5_CODGRU","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	aADD(aSX9,   {"TI0","   ","TI1","TI0_PERMIS+TI0_SEQPER"	,"TI1_PERMIS+TI1_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TI0","   ","TI2","TI0_PERMIS+TI0_SEQPER"	,"TI2_PERMIS+TI2_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TI0","   ","TI3","TI0_PERMIS+TI0_SEQPER"	,"TI3_PERMIS+TI3_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TI0","   ","TI4","TI0_PERMIS+TI0_SEQPER"	,"TI4_PERMIS+TI4_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TI0","   ","TI5","TI0_PERMIS+TI0_SEQPER"	,"TI5_PERMIS+TI5_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TI0","   ","TI6","TI0_PERMIS+TI0_SEQPER"	,"TI6_PERMIS+TI6_SEQPER","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
		
	aADD(aSX9,   {"TM7","   ","TI4","TM7_EQPTO"	,"TI4_EQUIPA","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SB1","   ","TI3","B1_COD"		,"TI3_CODEPI","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"CTT","   ","TI0","CTT_CUSTO"	,"TI0_CCUSTO","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"SRJ","   ","TI0","RJ_FUNCAO"	,"TI0_FUNCAO","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TNE","   ","TI0","TNE_CODAMB"	,"TI0_LOCTRA","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TKL","   ","TI0","TKL_BRIGAD"	,"TI0_EQUIPE","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TN5","   ","TI0","TN5_CODTAR"	,"TI0_CODTAR","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aADD(aSX9,   {"TN0","   ","TI2","TN0_NUMRIS"	,"TI2_NUMRIS","S","1","N"," ","S","S"}) //X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	 
	//-----------------------
	// -- Alteracao do SXB
	//-----------------------
		//------------------
		// PREPARANDO SXB
		//------------------
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("TN0")
		While !Eof() .AND. SXB->XB_ALIAS == PADR( "TN0" , Len( SXB->XB_ALIAS ) )
			aAdd(aSXB,{"TN0AVA",XB_TIPO,XB_SEQ,XB_COLUNA,XB_DESCRI,XB_DESCSPA,XB_DESCENG,XB_CONTEM})
			dbSkip()
		End
		aAdd(aSXB,{"TN0AVA", "6", "01", ""  , "", "", "", "!Empty(TN0->TN0_DTAVAL) .AND. Empty(TN0->TN0_DTELIM)"})
	End
	
	// Consulta padrão para tabela de Permissão de Trabalho TI0
	aAdd( aSXB,{ "TI0",	"1","01","DB",STR1287,STR1287,STR1287,"TI0"    } )//"Permissão Trabalho"
	aAdd( aSXB,{ "TI0",	"2","01","01",STR0495 ,STR0495 ,STR0495 , ""                                          } ) //"Filial+Num. Perm."	
	aAdd( aSXB,{ "TI0",	"3","01","01"," "     ," "     ," "     , "##MDTA992CAD('TI0',TI0->(Recno()),2)"      } )	
	aAdd( aSXB,{ "TI0",	"4","01","01",STR0525 ,STR0525 ,STR0525 , "TI0->TI0_PERMIS"                           } )//"Num. Perm."
	aAdd( aSXB,{ "TI0",	"4","01","02",STR1284 ,STR1284 ,STR1284 , "TI0->TI0_SEQPER"               } )//"Sequência"
	aAdd( aSXB,{ "TI0",	"4","01","03",STR0597 ,STR0597 ,STR0597 , "NGRETSX3BOX('TI0_TIPERM',TI0->TI0_TIPERM)" } )//"Tp Permissão"
	aAdd( aSXB,{ "TI0",	"5","01",""  ,""      ,""               , ""                  ,"TI0->TI0_PERMIS"      } )
	aAdd( aSXB,{ "TI0",	"5","02",""  ,""      ,""               , ""                  ,"TI0->TI0_SEQPER"      } )
	aAdd( aSXB,{ "TI0",	"6","01",""  ,""      ,""               ,""                   ,""} )
	
	aAdd( aSXB,{ "TI0PER",	"1","01","DB",STR1287,STR1287,STR1287,"TI0"    } )//"Permissão Trabalho"
	aAdd( aSXB,{ "TI0PER",	"2","01","01",STR0495 ,STR0495 ,STR0495 , ""                                          } ) //"Filial+Num. Perm."	
	aAdd( aSXB,{ "TI0PER",	"3","01","01"," "     ," "     ," "     , "##MDTA992CAD('TI0',TI0->(Recno()),2)"      } )	
	aAdd( aSXB,{ "TI0PER",	"4","01","01",STR0525 ,STR0525 ,STR0525 , "TI0->TI0_PERMIS"                           } )//"Num. Perm."
	aAdd( aSXB,{ "TI0PER",	"4","01","02",STR1284 ,STR1284 ,STR1284 , "TI0->TI0_SEQPER"               } )//"Sequência"
	aAdd( aSXB,{ "TI0PER",	"4","01","03",STR0597 ,STR0597 ,STR0597 , "NGRETSX3BOX('TI0_TIPERM',TI0->TI0_TIPERM)" } )//"Tp Permissão"
	aAdd( aSXB,{ "TI0PER",	"5","01",""  ,""      ,""               , ""                  ,"TI0->TI0_PERMIS"      } )
	aAdd( aSXB,{ "TI0PER",	"6","01",""  ,""      ,""               ,""                   ,""} )	

	aAdd( aSXB,{ "TI0SEQ",	"1","01","DB",STR1287,STR1287,STR1287,"TI0"    } )//"Permissão Trabalho"
	aAdd( aSXB,{ "TI0SEQ",	"2","01","01",STR0495 ,STR0495 ,STR0495 , ""                                          } ) //"Filial+Num. Perm."	
	aAdd( aSXB,{ "TI0SEQ",	"3","01","01"," "     ," "     ," "     , "##MDTA992CAD('TI0',TI0->(Recno()),2)"      } )	
	aAdd( aSXB,{ "TI0SEQ",	"4","01","01",STR1284 ,STR1284 ,STR1284 , "TI0->TI0_SEQPER"               } )//"Sequência"
	aAdd( aSXB,{ "TI0SEQ",	"4","01","02",STR0525 ,STR0525 ,STR0525 , "TI0->TI0_PERMIS"                           } )//"Num. Perm."
	aAdd( aSXB,{ "TI0SEQ",	"4","01","03",STR0597 ,STR0597 ,STR0597 , "NGRETSX3BOX('TI0_TIPERM',TI0->TI0_TIPERM)" } )//"Tp Permissão"
	aAdd( aSXB,{ "TI0SEQ",	"5","01",""  ,""      ,""               , ""                  ,"TI0->TI0_SEQPER"      } )
	aAdd( aSXB,{ "TI0SEQ",	"6","01",""  ,""      ,""               ,""                   ,"FILSXBTI0(1)"} )
	
		
	aAdd( aSXB,{ "TJ4",	"6","01",""  ,""      ,""               ,""                   ,"FILSXBTJ4()" } )

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp


@author Guilherme Benkendorf
@since 29/09/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
Local lRet := .T.

	If !NGCADICBASE("TG0_QUESTI","D","TG0",.F.)
		lRet := .F.
		NGUpdObserv( STR0300 + " UPDMDT88" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
					 STR0301 + " THXDPI." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	EndIf
	
Return lRet