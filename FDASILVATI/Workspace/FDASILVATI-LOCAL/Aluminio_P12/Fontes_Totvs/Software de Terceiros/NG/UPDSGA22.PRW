#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA22()
Inclusao dos campos referentes ao cadastro de Legislação.

@author  Elynton Fellipe Bazzo
@since   02/05/2013
@version P11
@return
/*/
//---------------------------------------------------------------------
User Function UPDSGA22()
	
	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA22INI()}
	Local nVersao := UPDVERSAO

	NGCriaUpd( cModulo,bPrepar,nVersao )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA22INI()
Funcao que carrega variaveis para alteracao do dicionario.

@author  Elynton Fellipe Bazzo
@since   02/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA22INI()
	
	Local nTamTA0  := If((TAMSX3("TA0_CODLEG")[1]) < 1,12,(TAMSX3("TA0_CODLEG")[1]))
	Local cModoTA0 := "C"

	dbSelectArea( "SX2" )
	dbSetOrder( 01 )
	If dbSeek( "TA0" )
		cModoTA0 := SX2->X2_MODO
	Endif
	
	aSX3 	  := {}
	aSX3Alter := {}
	aSX2 	  := {}
	aSX7 	  := {}
	aSX9 	  := {}
	aSIX 	  := {}
	aSXB 	  := {}
	aHelp	  := {}
	
	/*---------------------------------------------------------------------
	||	PREPARANDO SX2  
	---------------------------------------------------------------------*/
	aAdd(aSX2,{"TA0",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{"TCK",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{"TE8",Nil,STR0548,STR0548,STR0548,cModoTA0,"TE8_FILIAL+TE8_CODLEG+DTOS(TE8_DATA)+TE8_HORA"}) // "Histórico de Requisitos"
	aAdd(aSX2,{"TE9",Nil,STR0549,STR0549,STR0549		 ,"C","TE9_FILIAL+TE9_CODIGO"					 })	// "CERTIFICADORES"

	/*---------------------------------------------------------------------
	PREPARANDO SIX 
	---------------------------------------------------------------------*/ 
	aAdd(aSix,{"TA0","3","TA0_FILIAL+TA0_ORGCER"						,STR0557,STR0557,STR0557,"S","S"})	// "Org. Ceriti."
	aAdd(aSix,{"TE8","1","TE8_FILIAL+TE8_CODLEG+DTOS(TE8_DATA)+TE8_HORA",STR0566,STR0566,STR0566,"S","S"})  // "Legislacao + Data Alt. + Hora Alt."
	aAdd(aSix,{"TE9","1","TE9_FILIAL+TE9_CODIGO"						,STR0016,STR0016,STR0016,"S","S"})	// "Codigo"
	aAdd(aSix,{"TE9","2","TE9_FILIAL+TE9_DESCRI"						,STR0565,STR0565,STR0565,"S","S"})	// "Certificador"
		
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/
	aAdd(aSX3Alter,{"TCK","TCK_ORGAO","X3_TAMANHO",100})
	
	/*---------------------------------------------------------------------
	TA0 - REQUISITO
	---------------------------------------------------------------------*/	
	aAdd(aSX3,{	'TA0',Nil,'TA0_TIPCER','C',1,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0555,STR0555,STR0555,; 		//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0555,STR0555,STR0555,;		//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;							//Picture
					'Pertence("12")',;				//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					STR0556,STR0556,STR0556,;		//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
										
	aAdd(aSX3,{	'TA0',Nil,'TA0_ORGCER','C',3,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0557,STR0557,STR0557,; 			//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0557,STR0557,STR0557,;  			//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;								//Picture
					'ExistCpo("TE9", M->TA0_ORGCER)',;	//Valid
					X3_EMUSO_USADO,;					//Usado
					'',;								//Relacao
					'TE9',1,X3_USADO_RESERV,'','S',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;				//Propri,Browse,Visual,Context,Obrigat
					'',;								//VldUser
					'','','',;							//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 					//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TA0',Nil,'TA0_NOMCER','C',40,0,; 						//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0565,STR0565,STR0565,; 							//Tit. Port.,Tit.Esp.,Tit.Ing. 		// "Nome Orgao"
					STR0565,STR0565,STR0565,;							//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Nome Orgao"
					'@!',;												//Picture
					'',;												//Valid
					X3_EMUSO_USADO,;									//Usado
					'NGSEEK("TE9",M->TA0_ORGCER,1,"TE9->TE9_DESCRI")',;	//Relacao
					'',1,X3_USADO_RESERV,'','',;						//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V',' ',;								//Propri,Browse,Visual,Context,Obrigat
					'',;   												//VldUser
					'','','',;											//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 									//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 								//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TA0',Nil,'TA0_SITUAC','C',1,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0562,STR0562,STR0562,; 		//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0562,STR0562,STR0562,;		//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;							//Picture
					'Pertence("12")',;				//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;	//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					STR0563,STR0563,STR0563,;		//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	/*---------------------------------------------------------------------
	TE8 - HISTORICO
	---------------------------------------------------------------------*/
	aAdd(aSX3,{	'TE8',Nil,'TE8_FILIAL','C',2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,;	 	//Tit. Port.,Tit.Esp.,Tit.Ing.     // "Filial"
					STR0340,STR0340,STR0340,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  // "Filial do Sistema"
					'@!',;							//Picture
					'',;							//Valid
					X3_NAOUSADO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;   							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TE8',Nil,'TE8_CODLEG','C',nTamTA0,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0550,STR0550,STR0550,; 			//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Legislacao" 
					STR0550,STR0550,STR0550,;			//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Legislacao"
					'@!',;								//Picture
					'',;								//Valid
					X3_NAOALTERA_USADO,;				//Usado
					'',;								//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;		//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;				//Propri,Browse,Visual,Context,Obrigat
					'',;   								//VldUser
					'','','',;							//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 					//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TE8',Nil,'TE8_DATA','D',8,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0551,STR0551,STR0551,;  		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Data Alt." 
					STR0551,STR0551,STR0551,;  		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Data Alt."
					'99/99/9999',;			   		//Picture
					'',;					   		//Valid
					X3_NAOALTERA_USADO,;			//Usado
					'',;							//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TE8',Nil,'TE8_HORA','C',8,0,; 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0552,STR0552,STR0552,;  		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Hora Alt."
			   		STR0552,STR0552,STR0552,;  		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Hora Alt."
					'99:99:99',;			   		//Picture
					'',;					   		//Valid
					X3_NAOALTERA_USADO,;	   		//Usado
					'',;							//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;   							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TE8',Nil,'TE8_DTVIGE','D',8,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0553,STR0553,STR0553,; 		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Vigencia"
			   		STR0553,STR0553,STR0553,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Vigencia" 
					'99/99/9999',;					//Picture
					'',;							//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})			 //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TE8',Nil,'TE8_DTVENC','D',8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0554,STR0554,STR0554,;		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Vencimento" 
					STR0554,STR0554,STR0554,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Vencimento"
					'99/99/9999',;					//Picture
					'',;							//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TE8',Nil,'TE8_TIPCER','C',1,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0555,STR0555,STR0555,; 		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Tipo Cert."
					STR0555,STR0555,STR0555,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Tipo Cert."
					'@!',;							//Picture
					'Pertence("12")',;				//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;   							//VldUser
					STR0556,STR0556,STR0556,;		//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
										
	aAdd(aSX3,{	'TE8',Nil,'TE8_ORGCER','C',3,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0557,STR0557,STR0557,; 		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Org. Ceriti."
					STR0557,STR0557,STR0557,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Org. Ceriti."
					'@!',;							//Picture
					'',;							//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'TE9',1,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',;				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra					

	aAdd(aSX3,{	'TE8',Nil,'TE8_SITUAC','C',1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0558,STR0558,STR0558,;		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Situacao"
					STR0558,STR0558,STR0558,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Situacao"
					'@!',;							//Picture
					'Pertence("12")',;				//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;	//Propri,Browse,Visual,Context,Obrigat
					'',;							//VldUser
					STR0559,STR0559,STR0559,;		//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	
	/*---------------------------------------------------------------------
	TE9 - CERITIFIC
	---------------------------------------------------------------------*/						
	aAdd(aSX3,{	'TE9',Nil,'TE9_FILIAL','C',2,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; 		//Tit. Port.,Tit.Esp.,Tit.Ing.  	// "Filial" 
					STR0059,STR0059,STR0059,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Filial do Sistema"
					'@!',;							//Picture
					'',;							//Valid
					X3_NAOUSADO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;   							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',;				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TE9',Nil,'TE9_CODIGO','C',3,0,; 									//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; 										//Tit. Port.,Tit.Esp.,Tit.Ing. 		// "Codigo" 
					STR0016,STR0016,STR0016,;										//Desc. Port.,Desc.Esp.,Desc.Ing.	// "Codigo"
					'@!',;															//Picture
					'ExistChav("TE9",M->TE9_CODIGO) .and. FreeForUse("TE9")',;		//Valid
					X3_NAOALTERA_USADO,;											//Usado
					'IF(INCLUI,GETSXENUM("TE9","TE9_CODIGO"),TE9->TE9_CODIGO)',;	//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;									//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;											//Propri,Browse,Visual,Context,Obrigat
					'',;															//VldUser
					'','','',;														//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 												//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 											//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TE9',Nil,'TE9_DESCRI','C',80,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0560,STR0560,STR0560,; 		//Tit. Port.,Tit.Esp.,Tit.Ing.   	// "Org. Ceriti."
					STR0560,STR0560,STR0560,;		//Desc. Port.,Desc.Esp.,Desc.Ing.  	// "Org. Ceriti."
					'@!',;							//Picture
					'NaoVazio()',;					//Valid
					X3_EMUSO_USADO,;				//Usado
					'',;							//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;			//Propri,Browse,Visual,Context,Obrigat
					'',;   							//VldUser
					'','','',;						//Box Port.,Box Esp.,Box Ing.
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
    
	/*---------------------------------------------------------------------
	PREPARANDO SX7
	---------------------------------------------------------------------*/
	aAdd(aSX7,{'TA0_ORGCER','001','TE9->TE9_DESCRI','TA0_NOMCER','P','S','TE9', 1,'xFilial("TE9")+M->TA0_ORGCER','','S'})

	/*---------------------------------------------------------------------
	PREPARANDO SX9 
	---------------------------------------------------------------------*/
	aADD(aSX9, {"TE9","001","TA0","TE9_CODIGO","TA0_ORGCER","S","1","N"," ","S","S"})
	
	/*---------------------------------------------------------------------
	PREPARANDO SXB 
	---------------------------------------------------------------------*/							
	aADD(aSXB,{"TE9","1","01","DB",STR0549	,STR0549	,STR0549	,"TE9"				})  // "Certificadores"
	aADD(aSXB,{"TE9","2","01","01",STR0016	,STR0016	,STR0016	,"   "				})
	aADD(aSXB,{"TE9","3","01","01",STR0562	,STR0562	,STR0562	,"01"				})
	aADD(aSXB,{"TE9","4","01","01",STR0016	,STR0016 	,STR0016 	,"TE9_CODIGO"		})
	aADD(aSXB,{"TE9","4","01","02",STR0537	,STR0537 	,STR0537	,"TE9_DESCRI"		})  // "Descrição"
	aADD(aSXB,{"TE9","5","01","  "," "		," "	 	," "	  	,"TE9->TE9_CODIGO"	})
	
	//---------------------------
	// Preparando Help
	//---------------------------
	aAdd(aHelp,{ "TA0_NOMCER" 	, STR1097 }) //"Informe o nome do Certificador."
	
	aAdd(aHelp,{ "TE8_FILIAL" 	, STR1062 })
	aAdd(aHelp,{ "TE8_CODLEG" 	, STR1063 })
	aAdd(aHelp,{ "TE8_DATA" 	, STR1064 })
	aAdd(aHelp,{ "TE8_HORA" 	, STR1065 })
	aAdd(aHelp,{ "TE8_DTVIGE" 	, STR1066 })
	aAdd(aHelp,{ "TE8_DTVENC" 	, STR1067 })
	aAdd(aHelp,{ "TE8_TIPCER" 	, STR1068+CRLF+STR1069+CRLF+STR1070 })
	aAdd(aHelp,{ "TE8_ORGCER" 	, STR1071 }) //"Informe o Órgão Certificador."
	aAdd(aHelp,{ "TE8_SITUAC" 	, STR1071+CRLF+STR1072+CRLF+STR1073 })
	
	aAdd(aHelp,{ "TE9_FILIAL" 	, STR1062 })
	aAdd(aHelp,{ "TE9_CODIGO" 	, STR0567 }) // "Código que identifica o certificador."
	aAdd(aHelp,{ "TE9_DESCRI" 	, STR0568 }) // "Descrição do órgão certificador."
	
Return