#INCLUDE "UPDMDTCH2.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1
 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT99
Cria tabela de Grupo de Atividades Econômicas	 (TOK) e (TOE)

@author Guilherme Freudenburg
@since 24/01/2014
@return .T.  
/*/
//---------------------------------------------------------------------
User Function UPDMDT99() 
   
	Local cModulo := "MDT" 
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO 
	Local bFinish := {||fMDT99FIM()} 

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish) 

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.   

@author Guilherme Freudenburg
@since 22/01/2014
@return .T.
/*/
//--------------------------------------------------------------------- 
Static Function fUpdIni()

	aSX2 := {} 
	aSIX := {}
	aSX3 := {} 
	aSX6 := {} 
	aSX7 := {} 
	aSXB := {} 
	aSx3Alter := {}
  
//------------------------------------------------- 
// -- Preparando o SX2
//------------------------------------------------- 
	aAdd(aSX2, {"TOE"})   
	aAdd(aSX2, {"TOK",Nil,STR0094,STR0094,STR0094,"C","TOK_FILIAL+TOK_GRUPO","C","C"})//"Grupo de Atividades Econômicas"
		
//-------------------------------------------------   
// -- Inclusão de SX3  
//------------------------------------------------- 

	aAdd(aSX3,{	'TOK',Nil,'TOK_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0008,STR0008,STR0008,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
					STR0008,STR0008,STR0008,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial"#"Filial"#"Filial"
					'@!',;//Picture
					'',;//Valid  
					X3_NAOUSADO_USADO,;//Usado 
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat  
					'',;	//VldUser 
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TOK',Nil,'TOK_GRUPO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais 
					STR0004,STR0004,STR0004,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Grupo"##"Grupo"##"Grupo"
					STR0009,STR0009,STR0009,;// Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Grupo"##"Código do Grupo"##"Código do Grupo"
					'@!',;//Picture
					'ExistChav("TOK")',;//Valid 
					X3_NAOALTERA_USADO,;//Usado    
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','S',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser 
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	
	aAdd(aSX3,{	'TOK',Nil,'TOK_DESCRI','C',255,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0005,STR0005,STR0005,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"##"Descrição"##"Descrição"
					STR0010,STR0010,STR0010,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição do Grupo"##"Descrição do Grupo"##"Descrição do Grupo"
					'@!',;//Picture
					'',;//Valid 
					X3_OBRIGATORIO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','S',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	 
	aAdd(aSX3,{	'TOE',Nil,'TOE_GRUPO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0004,STR0004,STR0004,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Grupo"##"Grupo"##"Grupo"
					STR0009,STR0009,STR0009,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Grupo"##"Código do Grupo"##"Código do Grupo"
					'@!',;//Picture
					'ExistCpo("TOK")'  ,;//Valid                                                                                                               ',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao 
					'TOK',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder 
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   


//-------------------------------------------------
// -- Alteração do SX3
//-------------------------------------------------
If FindFunction("MDT281VLD") 
	aAdd(aSx3Alter,{"TOE","TOE_CNAE","X3_VALID","MDT281VLD(1)"})
Endif   
//------------------------------------------------- 			 	 
// -- Alteracao do SIX
//------------------------------------------------- 
	aAdd(aSix,{"TOK","1","TOK_FILIAL+TOK_GRUPO",  "Grupo", "Grupo", "Grupo","S","S"})//"Grupo"

	aAdd(aSix,{"TOK","2","TOK_FILIAL+TOK_DESCRI+TOK_GRUPO",  "Grupo + Descrição", "Grupo + Descrição", "Grupo + Descrição","S","S"})//"Grupo + Descrição"
 
//------------------------------------------------- 
// -- Inclusão do SXB 
//------------------------------------------------- 
	aADD(aSXB,{"TOK   ","1","01","DB",STR0094,STR0094,STR0094,"TOK"				})//"Grupo de Atividades Econômicas"
	aADD(aSXB,{"TOK   ","2","01","01",STR0004,STR0004,STR0004,"  "					})//"Grupo"
	aADD(aSXB,{"TOK   ","2","02","02",STR0005,STR0005,STR0005,"  "					})//"Descrição"
	aADD(aSXB,{"TOK   ","4","01","01",STR0004,STR0004,STR0004,"TOK->TOK_GRUPO"	})//"Grupo"
	aADD(aSXB,{"TOK   ","4","01","02",STR0005,STR0005,STR0005,"TOK->TOK_DESCRI"	})//"Descrição"
	aADD(aSXB,{"TOK   ","4","02","01",STR0005,STR0005,STR0005,"TOK->TOK_DESCRI"	})//"Descrição"
	aADD(aSXB,{"TOK   ","4","02","02",STR0004,STR0004,STR0004,"TOK->TOK_GRUPO"	})//"Grupo"
	aADD(aSXB,{"TOK   ","5","01"," " ," "	   ," "	   	," "	 ,"TOK->TOK_GRUPO"	})//
//------------------------------------------------- 
// -- Inclusao de Helps  
//-------------------------------------------------  
	aAdd(aHelp,{"TOK_FILIAL"		,STR0095	}) // "Deve representar neste campo o código da filial."
	aAdd(aHelp,{"TOK_GRUPO"		,STR0096	}) // "Informar o Código do Grupo de Atividades Econômicas."
	aAdd(aHelp,{"TOK_DESCRI"		,STR0097	}) // "Indica a descrição do Grupo de Atividades Econômicas"
	aAdd(aHelp,{"TOE_GRUPO"		,STR0096	}) // "Informa o Código do Grupo de Atividades Econômicas"
   
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT99FIM
Função executada após utilização do dicionario.		 

@author Guilherme Freudenburg
@since 12/02/2014
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMDT99FIM()

	MDTAliTOK()//função que alimenta automaticamente a tabela TOK 
 
Return


