#Include "Protheus.ch"
#Include "UpdMdtCh2.ch"

/*---------------------------------------------------------------------
{Protheus.doc} UPDMDT90
Unificação do Plano de Ação

@author Bruno Lobo de Souza
@since 30/09/2013
@version MP11
@return Nil

---------------------------------------------------------------------*/
User Function UPDMDT90()

	Local cModulo := "MDT"
	Local nVersao := 6
	Local bPrepar := {|| MDT90INI() }
	Local bFinish := {|| MDT90FIM() }
	Local bVerEmp := {|| MDT90VER() }
	Private lUpdExec := .F.
	Private aCodigos := {}
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish, bVerEmp )

Return

/*---------------------------------------------------------------------
{Protheus.doc} MDT90INI
Função que carrega variáveis para alteração do dicionário.

@author Bruno Lobo de Souza
@since 30/09/2013
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function MDT90INI()
	
	Local nTAA
    Local nTAA2
    Local cTAATab		:= ""
    Local aTamFil 		:= {}
    Local cFilTNI
	Private aRelacTAA	:= {}

	aSX2      	:= {}
	aSix      	:= {}
	aSX3      	:= {}
	aSx3Alter	:= {}
	aSx7      	:= {}
	aSx7Alter	:= {}
	aSX9      	:= {}
	aHelp     	:= {}
	
	
	//Migra os relacionamentos presentes na TNI para TAA.
	dbSelectArea("TNI")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		//Migra o código para o novo
		cFilTNI := xFilial( "TNI" , TNI->TNI_FILIAL )
		aAdd( aCodigos , { cFilTNI + TNI->TNI_CODPLA , GETSXENUM("TAA","TAA_CODPLA") } )
				
		//Adequação dos relacionamentos.
		MDT90Relac("TNJ",{"TNJ_FILIAL","TNJ_NUMRIS"	,""				,""				,""				,""				,""				,""			,""				,""				,"TNJ_CODPLA"	},1,cFilTNI)
		MDT90Relac("TNT",{"TNT_FILIAL","TNT_MANDAT"	,"TNT_ACIDEN"	,""				,""				,""				,""				,""			,""				,""				,"TNT_CODPLA"	},1,cFilTNI)
		MDT90Relac("TNV",{"TNV_FILIAL","TNV_MANDAT"	,""				,""				,""				,""				,""				,""			,""				,""				,"TNV_CODPLA"	},1,cFilTNI)
		MDT90Relac("TOZ",{"TOZ_FILIAL","TOZ_LAUDO"	,"TOZ_CLIENT"	,"TOZ_LOJA"	,""				,""				,""				,""			,""				,""				,"TOZ_PLANO"	},1,cFilTNI)
		MDT90Relac("TKX",{"TKX_FILIAL","TKX_CODPLA"	,"TKX_CODOCO"	,"TKX_DTOCO"	,"TKX_HROCO"	,"TKX_CODACA"	,"TKX_DESACA"	,"TKX_OK"	,"TKX_DTINIC"	,"TKX_DTFIM"	,"TKX_CODPAC"	},3,cFilTNI)
		
		ConfirmSX8()
		
		dbSelectArea("TNI")
		TNI->(dbSkip())
	End
		
	For nTAA := 1 To Len( aRelacTAA )
		cTAATab := aRelacTAA[ nTAA , 1 ]
		dbSelectArea( cTAATab )
		ChkFile( cTAATab )
		RecLock( cTAATab , .T. )
		For nTAA2 := 1 To Len( aRelacTAA[ nTAA , 2 ] )
			If !Empty( aRelacTAA[ nTAA , 3 , nTAA2 ] )
				&( aRelacTAA[ nTAA , 2 , nTAA2 ] ) := aRelacTAA[ nTAA , 3 , nTAA2 ]
			EndIf
		Next nTAA2
		( cTAATab )->( MsUnLock() )
	Next nTAA
	
	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------

	aAdd( aSX2, {	"TAA" } ) // "Plano de Ação"
	aAdd( aSX2, {	"TNJ"	} ) // "Plano de Ação por Risco"
	aAdd( aSX2, {	"TNT"	} ) // "Providencia P/ Acidente Cipa"
	aAdd( aSX2, {	"TNV"	} ) // "Plano de Ação do Mandato Cipa"
	aAdd( aSX2, {	"TOZ"	} ) // "Plano de Ação do Laudo"
	aAdd( aSX2, { "TC9", Nil, STR0083, STR0083, STR0083, "E", "TC9_FILIAL+TC9_CODPLA+TC9_TIPRES+TC9_CODRES" } ) // "Responsáveis pelo Plano de Ação"
	aAdd( aSX2, {	"TKX"	} ) // "Opções de Retorno"
	
	//-------------------------------
	// Preparando SiX - Indices
	//-------------------------------
	
	aAdd(aSix,{"TAA","3","TAA_FILIAL+TAA_CCUSTO",STR0080,STR0080,STR0080,"S","   "," "}) //"C.Custo"
	aAdd(aSix,{"TAA","4","TAA_FILIAL+TAA_USUARI",STR0081,STR0081,STR0081,"S","   "," "}) //"Func. Resp."
	aAdd(aSix,{"TC9","1","TC9_FILIAL+TC9_CODPLA+TC9_TIPRES+TC9_CODRES",STR0082,STR0082,STR0082,"S","   "," "}) //"Codigo do Plano + Tipo de Responsável + Código do Responsavel"
	
	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	
	//Se o Update ja tiver sido rodado não carrega novamente os registro para evitar duplicidade.
	lUpdExec := NGCADICBASE("TAA_UNIMED","A","TAA",.F.)
	
	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TAA - Plano de Ação ]
	// ---------------------------------------------------------------------------------------------------------------

	// TAA_UNIMED - Unidade de Medida

	aAdd(aSX3, {"TAA", Nil, "TAA_UNIMED", "C", 6, 0,; 							// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0035, STR0035, STR0035,;										// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Unid. Medida"
					STR0036, STR0036, STR0036,;										// Desc. Port., Desc.Esp., Desc.Ing. | ## "Unidade de Medida"
					"@!",;																// Picture
					"EXISTCPO('SX5','62'+M->TAA_UNIMED)",;							// Valid
					X3_EMUSO_USADO,;											  		// Usado
					"",;																// Relacao
					"62", 1, X3_USADO_RESERV, "", "",;						  		// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;								  			// Propri, Browse, Visual, Context, Obrigat
					"",;													 		  	// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",; 										 		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 							 			// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TAA_ORDEM - Ordem de Serviço

	aAdd(aSX3, {"TAA", Nil, "TAA_ORDEM", "C", 6, 0,; 				                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0037, STR0037, STR0037,;										// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Ord. Serviço"
					STR0038, STR0038, STR0038,;										// Desc. Port., Desc.Esp., Desc.Ing. | ## "Ordem de Serviço"
					"@!",;																// Picture
					"IF(vazio(),.T.,Existcpo('STJ',M->TAA_ORDEM))",;				// Valid
					X3_EMUSO_USADO,;												  	// Usado
					"",;																// Relacao
					"STJ", 1, X3_USADO_RESERV, "", "",;								// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 	// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TAA_FILFUN - Filial do Funcionario
	aTamFil := TAMSX3("TAA_FILIAL")
	aAdd(aSX3, {"TAA", Nil, "TAA_FILFUN", "C", aTamFil[1], aTamFil[2],;			// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0039, STR0039, STR0039,;										// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial Func."
					STR0040, STR0040, STR0040,;										// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial Funcionário"
					"@!",;															  	// Picture
					"SG90FilFun()()",;												// Valid
					X3_EMUSO_USADO,;												  	// Usado
					"",;																// Relacao
					"XM0", 1, X3_USADO_RESERV, "", "",;							  	// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "cFilAnt", "033", "",;										// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 	// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TAA_TIPOPL - Planejamento

	aAdd(aSX3, {"TAA", Nil, "TAA_TIPOPL", "C", 1, 0,; 							// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0045, STR0045, STR0045,;										// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Planejamento"
					STR0045, STR0045, STR0045,;										// Desc. Port., Desc.Esp., Desc.Ing. | ## "Planejamento"
					"@!",;																// Picture
					"Pertence('12345')",;											// Valid
					X3_EMUSO_USADO,;												  	// Usado
					"",;																// Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "S",;						  		// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_X3OBRIG,;					  						// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					STR0046, STR0046, STR0046,;										// Box Port., Box Esp., Box Ing. 	  | ## "1=CIPA;2=SESMT;3=CIPA e SESMT;4=SGA;5=SGA e SESMT"
					"", "", "'3'", "", "",;											// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 	// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TC9 - Responsáveis pelo Plano de Ação ]
	// ---------------------------------------------------------------------------------------------------------------
					
	// TC9_TIPRES - Tipo de Responsavel
					
	aAdd(aSX3,{	"TC9",Nil,"TC9_TIPRES","C",1,0,; 								//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0053,STR0053,STR0053,; 										//Tit. Port.,Tit.Esp.,Tit.	         | ## "Tp. Respon."
					STR0054,STR0054,STR0054,;										//Desc. Port.,Desc.Esp.,Desc.Ing.    | ## "Tipo de Responsável"
					"@!",;                                                            	//Picture
					"Pertence('12')",;                                 				//Valid
					X3_EMUSO_USADO,; 													//Usado
					"",;										                     	//Relacao
					"",1,X3_OBRIGAT_RESERV,"","S",;									//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;											//Propri,Browse,Visual,Context,Obrigat
					"",;																//VldUser
					STR0055,STR0055,STR0055,;										//Box Port.,Box Esp.,Box Ing.		  | ## "1=Usuário;2=Funcionário"
					"","","","","",;													//PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) 											//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-------------------------------------------
	// Preparando SX3Alter - Alteração de Campos
	//-------------------------------------------
	
	// TAA - Plano de Ação
	aAdd( aSX3Alter, {"TAA","TAA_QTDATU","X3_RELACAO","IF(Type('nTotal1') == 'N',nTotal1,0)"})
	
	//TAA_MAT
	aAdd( aSX3Alter, {"TAA","TAA_MAT","X3_TAMANHO",12})
	aAdd( aSX3Alter, {"TAA","TAA_MAT","X3_F3","TMK"})
	aAdd( aSX3Alter, {"TAA","TAA_MAT","X3_VALID","IF(!Empty(M->TAA_MAT),EXISTCPO('TMK',M->TAA_MAT),.T.)"})
	aAdd( aSX3Alter, {"TAA","TAA_MAT","X3_WHEN","SG090WHEN(1)"})
	aAdd( aSX3Alter, {"TAA","TAA_MAT","X3_USADO",X3_EMUSO_USADO})
	//TAA_NOMRES
	aAdd( aSX3Alter, {"TAA","TAA_NOMRES","X3_RELACAO","TMK->(VDISP(TAA->TAA_MAT,'TMK_NOMUSU'))"})
	aAdd( aSX3Alter, {"TAA","TAA_NOMRES","X3_USADO",X3_EMUSO_USADO})
		
	// TC9 - Responsáveis pelo Plano de Ação
	aAdd( aSX3Alter, {"TC9","TC9_CODRES","X3_WHEN","SGAF3QAASRA('TC9_CODRES','TC9_TIPRES')"})
	aAdd( aSX3Alter, {"TC9","TC9_CODRES","X3_VALID","SGAVALQAASRA(M->TC9_CODRES,'TC9_TIPRES')"})
	aAdd( aSX3Alter, {"TC9","TC9_NOMRES","X3_RELACAO","IF(INCLUI,'',SGARETQAASRA(TC9->TC9_CODRES,TC9->TC9_TIPRES))"})
	aAdd( aSX3Alter, {"TC9","TC9_NOMRES","X3_INIBRW","SGARETQAASRA(TC9->TC9_CODRES,TC9->TC9_TIPRES)"})
	
	// TNJ - Plano de Ação por Risco
	aAdd( aSx3Alter, { "TNJ" , "TNJ_CODPLA"	, "X3_TAMANHO"	, 6 } )
	aAdd( aSx3Alter, { "TNJ" , "TNJ_CODPLA"	, "X3_F3"	  	, "TAATBI"	} )
	aAdd( aSx3Alter, { "TNJ" , "TNJ_CODPLA"	, "X3_VALID"	, "MDTA650Val( 1 )"} )
	aAdd( aSx3Alter, { "TNJ" , "TNJ_NOMPLA"	, "X3_RELACAO"	, "TAA->(VDISP(TNJ->TNJ_CODPLA,'TAA_NOME'))"} )
	aAdd( aSx3Alter, { "TNJ" , "TNJ_NOMPLA"	, "X3_INIBRW"	, "If(TAA->(dBSEEK(xFilial('TAA')+TNJ->TNJ_CODPLA)),TAA->TAA_NOME,'')"} )                                                                                                  
	
	// TNT - Providências P/ Acidente CIPA
	aAdd( aSx3Alter, { "TNT" , "TNT_CODPLA"	, "X3_TAMANHO"	, 6 } )
	aAdd( aSx3Alter, { "TNT" , "TNT_CODPLA"	, "X3_F3"		, "TAA"	} )
	aAdd( aSx3Alter, { "TNT" , "TNT_NOMPLA"	, "X3_RELACAO"	, "TAA->(VDISP(TNT->TNT_CODPLA,'TAA_NOME'))"	} )
	aAdd( aSx3Alter, { "TNT" , "TNT_NOMPLA"	, "X3_INIBRW"	, "If(TAA->(dBSEEK(xFilial('TAA')+TNT->TNT_CODPLA)),TAA->TAA_NOME,'')"	} )
	
	// TNV - Plano de Ação do Mandato CIPA
	aAdd( aSx3Alter, { "TNV" , "TNV_CODPLA"	, "X3_TAMANHO"	, 6 } )
	aAdd( aSx3Alter, { "TNV" , "TNV_CODPLA"	, "X3_F3"		, "TAA"	} )
	aAdd( aSx3Alter, { "TNV" , "TNV_NOMPLA"	, "X3_RELACAO"	, "TAA->(VDISP(TNV->TNV_CODPLA,'TAA_NOME'))"	} )
	aAdd( aSx3Alter, { "TNV" , "TNV_NOMPLA"	, "X3_INIBRW"	, "If(TAA->(dBSEEK(xFilial('TAA')+TNV->TNV_CODPLA)),TAA->TAA_NOME,'')"	} )
                             
	// TOZ - Plano de Ação do Laudo
	aAdd( aSx3Alter, { "TOZ" , "TOZ_PLANO"	, "X3_TAMANHO"	, 6 } )
	aAdd( aSx3Alter, { "TOZ" , "TOZ_PLANO"	, "X3_F3"		, "TAATPL"	} )
	aAdd( aSx3Alter, { "TOZ" , "TOZ_NOMPLA"	, "X3_RELACAO"	, "TAA->(VDISP(TOZ->TOZ_PLANO,'TAA_NOME'))"	} )
	aAdd( aSx3Alter, { "TOZ" , "TOZ_NOMPLA"	, "X3_INIBRW"	, "Posicione('TAA',1,xFilial('TAA')+TOZ->TOZ_PLANO,'TAA_NOME')"	} )            
                                                                        
	//----------------------------
	// Preparando SX7 - Gatilhos
	//----------------------------               
    aAdd( aSX7 , { "TAA_TIPOPL" , "001" , ;											 		//X7_CAMPO ## X7_SEQUENC
						"Space(TAMSX3('TAA_MAT')[1])" , "TAA_MAT" , "P" , "" , "" , 1 , ; 		//X7_REGRA ## X7_CDOMIN ## X7_TIPO ## X7_SEEK ## X7_ALIAS ## X7_ORDEM
						"" , "M->TAA_TIPOPL $ '4'" , "S" } )	//X7_CHAVE ## X7_CONDIC ## X7_PROPRI
	aAdd( aSX7 , { "TAA_TIPOPL" , "002" , ;											 		//X7_CAMPO ## X7_SEQUENC
						"Space(TAMSX3('TAA_NOMRES')[1])" , "TAA_NOMRES" , "P" , "" , "" , 1 , ; 		//X7_REGRA ## X7_CDOMIN ## X7_TIPO ## X7_SEEK ## X7_ALIAS ## X7_ORDEM
						"" , "M->TAA_TIPOPL $ '4'" , "S" } )	//X7_CHAVE ## X7_CONDIC ## X7_PROPRI
												                                                                    
	aAdd( aSX7 , { "TC9_CODRES" , "002" , ;											 		//X7_CAMPO ## X7_SEQUENC
						"SRA->RA_NOME" , "TC9_NOMRES" , "P" , "S" , "SRA" , 1 , ; 		//X7_REGRA ## X7_CDOMIN ## X7_TIPO ## X7_SEEK ## X7_ALIAS ## X7_ORDEM
						"xFilial('SRA')+M->TC9_CODRES" , "SG90CONDX7('SRA')" , "S" } )	//X7_CHAVE ## X7_CONDIC ## X7_PROPRI
						
	aAdd( aSX7 , { "TC9_TIPRES" , "001" , ;											 		//X7_CAMPO ## X7_SEQUENC
						"Space(Len(TC9->TC9_CODRES))" , "TC9_CODRES" , "P" , "" , "" , 1 , ; 		//X7_REGRA ## X7_CDOMIN ## X7_TIPO ## X7_SEEK ## X7_ALIAS ## X7_ORDEM
						"" , "" , "S" } )	//X7_CHAVE ## X7_CONDIC ## X7_PROPRI
	
	aAdd( aSX7 , { "TC9_TIPRES" , "002" , ;											 		//X7_CAMPO ## X7_SEQUENC
						"Space(TAMSX3('TC9_NOMRES')[1])" , "TC9_NOMRES" , "P" , "" , "" , 1 , ; 		//X7_REGRA ## X7_CDOMIN ## X7_TIPO ## X7_SEEK ## X7_ALIAS ## X7_ORDEM
						"" , "" , "S" } )	//X7_CHAVE ## X7_CONDIC ## X7_PROPRI
	
	//---------------------------------------------
	// Preparando SX7Alter - Alteração de Gatilhos
	//---------------------------------------------
	// TAA - Plano de Ação
	aAdd(aSX7Alter, {"TAA_MAT   ","001","X7_REGRA","SubStr(TMK->TMK_NOMUSU,1,20)"})
	aAdd(aSX7Alter, {"TAA_MAT   ","001","X7_ALIAS","TMK"})
	aAdd(aSX7Alter, {"TAA_MAT   ","001","X7_CHAVE","xFilial('TMK')+M->TAA_MAT"})
	
	// TC9 - Responsáveis pelo Plano de Ação
	aAdd(aSX7Alter, {"TC9_CODRES","001","X7_CONDIC","SG90CONDX7('QAA')"})
	
	// TNJ - Plano de Ação por Risco
	aAdd(aSX7Alter, {"TNJ_CODPLA","001","X7_REGRA","TAA->TAA_NOME"})
	aAdd(aSX7Alter, {"TNJ_CODPLA","001","X7_ALIAS","TAA"})
	aAdd(aSX7Alter, {"TNJ_CODPLA","001","X7_CHAVE","xFILIAL('TAA')+M->TNJ_CODPLA"})
	
	// TNT - Providências P/ Acidente CIPA
	aAdd(aSX7Alter, {"TNT_CODPLA","001","X7_REGRA","TAA->TAA_NOME"})
	aAdd(aSX7Alter, {"TNT_CODPLA","001","X7_ALIAS","TAA"})
	aAdd(aSX7Alter, {"TNT_CODPLA","001","X7_CHAVE","xFILIAL('TAA')+M->TNT_CODPLA"})
	
	// TNV - Plano de Ação do Mandato CIPA
	aAdd(aSX7Alter, {"TNV_CODPLA","001","X7_REGRA","TAA->TAA_NOME"})
	aAdd(aSX7Alter, {"TNV_CODPLA","001","X7_ALIAS","TAA"})
	aAdd(aSX7Alter, {"TNV_CODPLA","001","X7_CHAVE","xFILIAL('TAA')+M->TNV_CODPLA"})
	
	// TOZ - Plano de Ação do Laudo
	aAdd(aSX7Alter, {"TOZ_PLANO ","001","X7_REGRA","TAA->TAA_NOME"})
	aAdd(aSX7Alter, {"TOZ_PLANO ","001","X7_ALIAS","TAA"})
	aAdd(aSX7Alter, {"TOZ_PLANO ","001","X7_CHAVE","xFILIAL('TAA')+M->TOZ_PLANO"})
	
	//----------------------------------
	// Preparando SXB - Consulta Padrão
	//----------------------------------
	
	// TAATPL - Plano de Ação (Filtro de Tipo de Planejamento)
	//{XB_ALIAS , XB_TIPO , XB_SEQ , XB_COLUNA , XB_DESCRI , XB_DESCSPA , XB_DESCENG , XB_CONTEM}	
	aAdd( aSXB, { "TAATPL", "1", "01", "DB", STR0078, STR0078, STR0078, "TAA"            	} )//"Planos de Ação"###"Planos de Ação"###"Planos de Ação"
	aAdd( aSXB, { "TAATPL", "2", "01", "01", STR0007, STR0007, STR0007, " "     			} )//"Código"###"Código"###"Código"
	aAdd( aSXB, { "TAATPL", "2", "02", "02", STR0005, STR0005, STR0005, " "        			} )//"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB, { "TAATPL", "4", "01", "01", STR0078, STR0078, STR0078, "TAA_CODPLA"     	} )//"Planos de Ação"###"Planos de Ação"###"Planos de Ação"
	aAdd( aSXB, { "TAATPL", "4", "01", "02", STR0005, STR0005, STR0005, "TAA_NOME"     	} )//"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB, { "TAATPL", "4", "02", "01", STR0005, STR0005, STR0005, "TAA_NOME"     	} )//"Descrição"###"Descrição"###"Descrição"
	aAdd( aSXB, { "TAATPL", "4", "02", "02", STR0078, STR0078, STR0078, "TAA_CODPLA"     	} )//"Planos de Ação"###"Planos de Ação"###"Planos de Ação"
	aAdd( aSXB, { "TAATPL", "5", "01", ""  , ""      , ""      , ""     , "TAA->TAA_CODPLA"	} )
	aAdd( aSXB, { "TAATPL", "6", "01", ""  , ""      , ""      , ""     , "SG90TAATPL()"		} )
	
	//-------------------------------
	// Preparando Help
	//-------------------------------

	// TAA - Plano de Ação
	aAdd(aHelp,{ "TAA_UNIMED" , STR0047 + "." }) // "Unidade de Medida utilizada"
	aAdd(aHelp,{ "TAA_ORDEM"  , STR0048 + "." }) // "Numero da ordem de serviço do sistema de Manutenção de Ativos que foi aberta para implementação da ação"
	aAdd(aHelp,{ "TAA_FILFUN" , STR0049 + "." }) // "Filial do Funcionário"
	aAdd(aHelp,{ "TAA_TIPOPL" , STR0052 + "." }) // "Indica qual equipe possui esta ação no seu planejamento. Podendo ser: 1-CIPA; 2-SESMT; 3-CIPA e SESMT; 4-SGA; 5-SGA e SESMT"
	aAdd(aHelp,{ "TC9_TIPRES" , STR0079 + "." }) // "Indica o tipo de responsável. Podendo ser: 1-Usuario e 2-Funcionario."
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT90FIM
Define as mudancas a serem feitas na base de dados

@author Bruno Lobo de Souza
@since 29/10/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function MDT90FIM()

Local cCadastro := OemtoAnsi(STR0066)
Local lInfoDT   := .F., lInfoRespon := .F.
Local dDTFIPR, cFUNRES
Local oDLGINC
Local nHLab := 10, nHCpo := 10, nHBtn := 60 // Coordenadas de Horizontais.

If !lUpdExec
	//Varre toda TNI verificando se há alguma data fim prevista vazia.
	dbSelectArea("TNI")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()// .And. xFilial("TNI") == TNI->TNI_FILIAL
		If Empty(TNI->TNI_DTFIPR) .And. !lInfoDT
			lInfoDT := .T.
		EndIf
		If Empty(TNI->TNI_FUNRES) .And. !lInfoRespon 
			lInfoRespon := .T.
		EndIf
		If lInfoRespon .And. lInfoDT
			Exit
		EndIf
		TNI->(dbSkip())
	End
	
	If lInfoDT .Or. lInfoRespon //Apresenta tela para informar data fim prevista e responsavel.
		
		DEFINE MSDIALOG oDLGINC TITLE cCadastro FROM 100,50 To 230,450 Of oMAINWND Pixel Style DS_MODALFRAME
		oDLGINC:lEscClose := .F.
		dDTFIPR := CtoD("")
		cFUNRES := Space(Len(TNI->TNI_FUNRES))
		
		TSay():New(5,5,{||STR0063+CHR(13)+STR0064} ,oDLGINC,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
		If lInfoDT 
			TSay():New(35,10,{||STR0061} ,oDLGINC,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
			@ 045,10 MsGet oMsGet1 Var dDTFIPR Picture "@!" SIZE 040,009 Of oDLGINC Pixel Hasbutton
			oMsGet1:bHelp := {|| ShowHelpCpo(STR0061,{STR0067},2,{},2)}
	EndIf
		If lInfoRespon
			If lInfoDT
				nHLab := 65
				nHCpo := 65
				nHBtn := 115
			EndIf
			TSay():New(35,nHLab,{||STR0065} ,oDLGINC,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
			@ 45,nHCpo MsGet oMsGet2 Var cFUNRES Picture "@!" F3 "SRA" Valid IF(Empty(cFUNRES),.T.,Existcpo('SRA',cFUNRES)) SIZE 040,009 Of oDLGINC Pixel Hasbutton
			oMsGet2:bHelp := {|| ShowHelpCpo(OemtoAnsi(STR0065),{STR0068},2,{},2)}
		EndIf
		
		oBtnOk := TButton():New(45,nHBtn,STR0062,oDLGINC,{|| If(MDT90DTOK(lInfoDT,lInfoRespon,dDTFIPR,cFUNRES),oDLGINC:End(),.F.) },20,10,,,.T.,.T.,.F.,,.F.,,,.F. ) //"OK"
		
		Activate Dialog oDLGINC
		 
	EndIf
	
	dbSelectArea( "TAA" )
	dbSetOrder(1)
	dbGoTop()
	While !Eof() //.And. xFilial( "TAA" ) == TAA->TAA_FILIAL
	    If Empty(TAA->TAA_TIPOPL)
	    	RecLock("TAA",.F.) 
	    	TAA->TAA_TIPOPL := "4"
	    	TAA->(MsUnLokc())
	    EndIf
		TAA->(dbSkip())
	End
	/*	
	Popula o campo Tipo de responsavel dos registros
	já existentes na TC9 com 1 pois os registro são exclusivamente
	de SGA portanto Usuarios.
	 */ 
	dbSelectArea("TC9")
	dbSetOrder(1)
	dbGoTop()
	While !Eof() //.And. xFilial("TC9") == TC9->TC9_FILIAL
		If Empty(TC9->TC9_TIPRES)
			RecLock("TC9",.F.)
			TC9->TC9_TIPRES := "1"
			MsUnlock("TC9")
		EndIf
		dbSelectArea("TC9")
		TC9->(dbSkip())
	End
	
	//Migra os registros presentes na TNI para TAA.
	dbSelectArea("TNI")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		nPosTNI := aScan( aCodigos , { | x | x[ 1 ] == xFilial("TNI",TNI->TNI_FILIAL) + TNI->TNI_CODPLA } )
		dbSelectArea("TAA")
		dbSetOrder(1)
		RecLock("TAA",.T.)
		TAA->TAA_FILIAL	:=	xFilial("TAA",TNI->TNI_FILIAL)
		TAA->TAA_SUBPLA	:=  ""	
		TAA->TAA_CODPLA	:=	If( nPosTNI > 0 , aCodigos[nPosTNI,2] , GETSXENUM("TAA","TAA_CODPLA") )
		TAA->TAA_NOME	 	:=  TNI->TNI_NOMPLA
		TAA->TAA_DTIMPL 	:=	TNI->TNI_DTIMPL
		TAA->TAA_CCUSTO	:=	TNI->TNI_CC
		TAA->TAA_DTINPR	:=	If (!Empty( TNI->TNI_DTINPR ) , TNI->TNI_DTINPR , TNI->TNI_DTIMPL ) 
		TAA->TAA_DTFIPR	:=	If (!Empty( TNI->TNI_DTFIPR ) , TNI->TNI_DTFIPR , dDTFIPR )
		TAA->TAA_DTINRE	:=	TNI->TNI_DTINRE
		TAA->TAA_DTFIRE	:=	If(TNI->TNI_DTFIRE > dDataBase,CtoD(""),TNI->TNI_DTFIRE)
		TAA->TAA_OQUE	 	:=  TNI->TNI_OQUE
		TAA->TAA_ONDE	 	:=  TNI->TNI_ONDE
		TAA->TAA_PORQUE	:=	TNI->TNI_PORQUE
		TAA->TAA_COMO	 	:=  TNI->TNI_COMO
		TAA->TAA_CUSTOP	:=	TNI->TNI_CUSTOP
		TAA->TAA_CUSTOR	:=	TNI->TNI_CUSTOR
		TAA->TAA_QTDATU	:=	TNI->TNI_QTDEAT
		TAA->TAA_META	 	:=  TNI->TNI_META
		TAA->TAA_QTDFIM	:=	TNI->TNI_QTDEFI
		TAA->TAA_PERCEN	:=	TNI->TNI_PERCEN
		TAA->TAA_OBS   	:=	TNI->TNI_OBS
		TAA->TAA_DOCFIL	:=	TNI->TNI_DOCFIL
		TAA->TAA_DOCTO	:= 	TNI->TNI_QDOCTO
		TAA->TAA_STATUS   :=  If(Empty(TNI->TNI_DTFIRE).Or. TNI->TNI_DTFIRE > dDataBase,"1","2")
		TAA->TAA_UNIMED   := 	TNI->TNI_UNIMED
		TAA->TAA_ORDEM    := 	TNI->TNI_ORDEM
		TAA->TAA_MAT      := TNI->TNI_QUEM
		If TNI->(FieldPos("TNI_FILFUN")) > 0
		TAA->TAA_FILFUN   := 	TNI->TNI_FILFUN
		EndIf
		If TAA->(FieldPos("TAA_TPMETA")) > 0
		TAA->TAA_TPMETA	:= "3"
		EndIf
		If TNI->(FieldPos("TNI_TIPOPL")) > 0
			TAA->TAA_TIPOPL	:= If( !Empty( TNI->TNI_TIPOPL ) , TNI->TNI_TIPOPL , "3" )
		Else
			TAA->TAA_TIPOPL	:= "3"
  		EndIf
		MsUnlock("TAA")
		ConfirmSX8()
		/*
		Popula o campo Tipo de responsavel dos registros
		migrados da TNI com 2 pois os registros são exclusivamente
		de MDT portanto Funcionarios.
		*/ 
		dbSelectArea("TC9")
		dbSetOrder(1)
		If !Empty(TNI->TNI_FUNRES) .Or. !Empty(cFUNRES)
			RecLock("TC9",.T.)
			TC9->TC9_FILIAL := xFilial("TC9",TNI->TNI_FILIAL)
			TC9->TC9_CODPLA := TAA->TAA_CODPLA
			TC9->TC9_TIPRES := "2"
			TC9->TC9_CODRES := If(Empty(TNI->TNI_FUNRES),cFUNRES,TNI->TNI_FUNRES)
			MsUnlock("TC9")
		EndIf
		
		dbSelectArea("TNI")
		TNI->(dbSkip())
	End
	//Alteração de ordem
	f90AltOrd()
EndIf

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} f90AltOrd
Modifica o X3_ORDEM dos novos campos, para serem melhor apresentados
em tela 

@author Bruno Lobo de Souza
@since 29/10/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function f90AltOrd()

	NGSX3ORDER("TC9_TIPRES","TC9","TC9_CODRES",,.F.)
		
Return             

/*---------------------------------------------------------------------
{Protheus.doc} MDT90Relac
Altera o codigo presente nos relacionamentos da tabela TNI
para considerar os codigos migrados para a tabela TAA.

@author Bruno Lobo de Souza
@since 28/10/2013
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function MDT90Relac(cTab,aCpo,nOrd,cFilTNI)

Local nX
Local aValores := {}

dbSelectArea(cTab)
dbSetOrder(nOrd)
dbSeek(xFilial(cTab,cFilTNI))
While !Eof() .And. xFilial(cTab,cFilTNI) == (cTab)->&(aCpo[1])
	If (cTab)->&(aCpo[Len(aCpo)]) == TNI->TNI_CODPLA
		aValores := {}
		For nX := 1 To Len( aCpo )
			If nX == Len( aCpo )
				aAdd( aValores , aCodigos[ Len( aCodigos ) , 2 ] )
			Else
				aAdd( aValores , &( aCpo[ nX ] ) )
			EndIf	
		Next nX
		aAdd( aRelacTAA , { cTab , aClone( aCpo ) , aClone( aValores ) } )
		RecLock(cTab,.F.)
		(cTab)->( dbDelete() )
		MsUnlock(cTab)
	EndIf
	(cTab)->(dbSkip())
End

Return            
/*---------------------------------------------------------------------
{Protheus.doc} MDT90VER
Verifica se o comparttilhamento das tabelas TAA e TNI
está igual.

@author Bruno Lobo de Souza
@since 28/10/2013
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function MDT90VER()

Local lRet

MsgInfo(STR0071+; 		 	//Os planos de ação devem possuir ao menos um responsável e a data de fim prevista 
		 STR0072+Chr(13)+; 	//informados. Caso contrário, o sistema os requisitará para continuação do processo.
		 STR0073+; 			//Se for encontrada uma Data de Realização Final maior do que a data atual a mesma será 
		 STR0074,; 			//apagada, sendo possível a sua atualização através do processo de finalização do plano de ação.
		 STR0070)	 		//AVISO
		 
If NGRETX2CP("TNI",cEmpAnt,"X2_MODO") == NGRETX2CP("TAA",cEmpAnt,"X2_MODO") .And.;
	NGRETX2CP("TNI",cEmpAnt,"X2_MODOUN") == NGRETX2CP("TAA",cEmpAnt,"X2_MODOUN") .And.;
	NGRETX2CP("TNI",cEmpAnt,"X2_MODOEMP") == NGRETX2CP("TAA",cEmpAnt,"X2_MODOEMP")
	lRet := .T.
Else
	MsgStop(STR0057,STR0058)
	lRet := .F. 
EndIf

If lRet .And. !AliasInDic( "TKX" )
	NGUpdObserv( 	STR0075 + " UPDMDT38" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
					STR0076 + " TDGQ95." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	lRet := .F.
EndIf
		
Return lRet

/*---------------------------------------------------------------------
{Protheus.doc} MDT90DTOK
Verifica se o campo para adequação de data foi preenchido
com uma data valida.

@author Bruno Lobo de Souza
@since 28/10/2013
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function MDT90DTOK(lInfoDT,lInfoRespon,dDTFIPR,cFUNRES)

Local cAliasQry
Local dDtAux
Local cQuery
Local lRet := .T.

If lInfoDT
cAliasQry := GetNextAlias()
cQuery := "SELECT MAX(TNI.TNI_DTINPR) AS DTINPR, MAX(TNI.TNI_DTIMPL) AS DTIMPL  FROM "+RetSqlName("TNI")+" TNI "
cQuery += "WHERE TNI.D_E_L_E_T_ <> '*' "//"AND TNI.TNI_FILIAL = '"+xFilial("TNI")+"' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
dbSelectArea(cAliasQry)
If !Eof()
	dDtAux := STOD((cAliasQry)->DTIMPL)
	If STOD((cAliasQry)->DTINPR) > dDtAux
		dDtAux := STOD((cAliasQry)->DTINPR)
	EndIf
End
(cAliasQry)->(dbCloseArea())

If Empty(dDTFIPR)
	MsgStop(STR0059,STR0058)
	lRet := .F.
ElseIf dDTFIPR < dDtAux
	MsgStop(STR0060 + DTOC(dDtAux) +".",STR0058)
	lRet := .F.
EndIf
EndIf

If lInfoRespon
	If Empty(cFUNRES)
		MsgStop(STR0069,STR0058)
		lRet := .F.
	EndIf
EndIf
Return lRet	