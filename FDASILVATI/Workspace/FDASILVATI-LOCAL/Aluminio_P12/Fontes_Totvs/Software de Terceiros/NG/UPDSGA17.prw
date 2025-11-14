#Include "Protheus.ch"
#Include "UPDSGACH.CH"
#define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UP0SGA17
Update para SS 017795.

@author Alessandro Smaha
@since 05/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA17() 

	Local cModulo := "SGA"
	Local bPrepar := {|| fSGAIni() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fSGAFim() }
	Local bVerEmp := {|| fSGAPre()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGAIni
Funcao que carrega variaveis para alteracao do dicionario.

@author Alessandro Smaha
@since 05/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGAIni()
Local nTamSB1  := 15
Local aAreaSX3 := SX3->(GetArea())

dbSelectarea("SX3")
dbSetOrder(2)
If dbseek("B1_COD")
	nTamSB1 := SX3->X3_TAMANHO
Endif

RestArea(aAreaSX3)

aSX2 := {}
aSX3 := {}
aSX7 := {}
aHelp := {}
aSX9 := {}

aSx3Alter := {}

/***************************************************
// --SX2
****************************************************/

//tabelas atualizadas
AADD(aSx2,{"TAX",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TO0",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TB7",Nil,Nil,Nil,Nil,Nil,Nil})  

//Criacao de Tabelas
aAdd( aSX2 , { "TH0" , Nil , "Destinos Padrões" , "Destinos Padrões" , "Destinos Padrões" , "E" , "TH0_FILIAL+TH0_CODRES+TH0_DESTIN" } )//#"Destinos Padrões"

//------------------ 
// SIX - Indices
//------------------
aAdd( aSix , { "TH0" , "1" , "TH0_FILIAL+TH0_CODRES+TH0_DESTIN" , ;
								STR0058 + "Resíduo" + "Destino" , ; //"Filial"###"Resíduo"###"Destino"
								STR0058 + "Resíduo" + "Destino" , ; //"Filial"###"Resíduo"###"Destino"
								STR0058 + "Resíduo" + "Destino" , "S" , "S" } ) //"Filial"###"Resíduo"###"Destino"
aAdd( aSix , { "TH0" , "2" , "TH0_FILIAL+TH0_DESTIN+TH0_CODRES" , ;
								STR0058 + "Destino" + "Resíduo" , ; //"Filial"###"Destino"###"Resíduo"
								STR0058 + "Destino" + "Resíduo" , ; //"Filial"###"Destino"###"Resíduo"
								STR0058 + "Destino" + "Resíduo" , "S" , "S" } ) //"Filial"###"Destino"###"Resíduo"

/***************************************************
// -- SX3
***************************************************/

/**********************
 *INCLUSÃO DE CAMPOS  *
 **********************/

// TAX
Aadd(aSX3, {"TAX",NIL,"TAX_RSS","C",1,0,; 		 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais 
				STR0533,STR0533,STR0533,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  				//#"RSS?"
				STR0533,STR0533,STR0533,;            //Desc. Port.,Desc.Esp.,Desc.Ing. 				//#"RSS?"
				"@!",;                               //Picture
				"Pertence('123456')",; 					 //Valid
				"€€€€€€€€€€€€€€",;		             //Usado
				"" ,;											 //Relacao
				"",1,"þA"," ","",;               	 //F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
				" ",;                                //VldUser
				STR0534,STR0534,STR0534,;            //Box Port.,Box Esp.,Box Ing.					//#"1=A;2=B;3=C;4=D;5=E"
				" "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder

//TO0
Aadd(aSX3, {"TO0",NIL,"TO0_ATIVID","C",6,0,; 	 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0535,STR0535,STR0535,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  				//#"Atividade"
				STR0536,STR0536,STR0536,;            //Desc. Port.,Desc.Esp.,Desc.Ing. 				//#"Atividade Industrial"
				"@!",;                               //Picture
				"If(Empty(M->TO0_ATIVID),.T.,ExistCpo('TAR'))",; 						 //Valid
				"€€€€€€€€€€€€€€",;		             //Usado
				"" ,;											 //Relacao
				"TAR",1,"þA"," ","",;                //F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
				" ",;                                //VldUser
				"","","",;					             //Box Port.,Box Esp.,Box Ing.
				" "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder

Aadd(aSX3, {"TO0",NIL,"TO0_DESATI","C",40,0,; 	 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0537,STR0537,STR0537,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  				//#"Descrição"
				STR0538,STR0538,STR0538,;            //Desc. Port.,Desc.Esp.,Desc.Ing. 				//#"Descrição da Atividade"
				"@!",;                               //Picture
				"",; 			  								 //Valid
				"€€€€€€€€€€€€€€",;		             //Usado
				"IF(!INCLUI,POSICIONE('TAR',1,XFILIAL('TAR')+TO0->TO0_ATIVID,'TAR_DESATI'),'')" ,; //Relacao
				"",1,"þA"," ","",;                	 //F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;                //Propri,Browse,Visual,Context,Obrigat
				" ",;                                //VldUser
				"","","",;					             //Box Port.,Box Esp.,Box Ing.
				" "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder

//TB7
Aadd(aSX3, {"TB7",NIL,"TB7_COLETA","C",1,0,; 	 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0539,STR0539,STR0539,;            //Tit. Port.,Tit.Esp.,Tit.Ing.  				//#"Coleta"
				STR0540,STR0540,STR0540,;            //Desc. Port.,Desc.Esp.,Desc.Ing. 				//#"Tipo de Coleta"
				"@!",;                               //Picture
				"Pertence ('12')",;	 					 //Valid
				"€€€€€€€€€€€€€€",;		             //Usado
				"" ,; 										 //Relacao
				"",1,"þA"," ","",;                	 //F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;                //Propri,Browse,Visual,Context,Obrigat
				" ",;                                //VldUser
				STR0541,STR0541,STR0541,;            //Box Port.,Box Esp.,Box Ing.					//#"1=Comum;2=Seletiva"
				" "," "," "," "," " })               //PictVar,When,Ini BRW,GRP SXG,Folder

// TH0 - Destinos padroes
aAdd(aSX3,{	"TH0",Nil,"TH0_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
				STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TH0",,"TH0_CODRES","C",nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resíduo"
				STR0038,STR0038,STR0038,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Resíduo"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","030","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TH0",,"TH0_DESTIN","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1120,STR1120,STR1120,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Destino"
				STR1120,STR1120,STR1120,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Destino"
				"@!",;//Picture
				"ExistCPO('TB2',M->TH0_DESTIN)",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TB2",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TH0",,"TH0_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"
				STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"Posicione('TB2',1,xFilial('TB2')+TH0->TH0_DESTIN,'TB2_DESLOC')",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


/**********************
*ALTERAÇÃO DE CAMPOS *
**********************/
aAdd(aSx3Alter,{"TO0","TO0_GRISCO","X3_WHEN","!(M->TO0_TIPREL $ '9B')"})

aAdd(aSx3Alter,{"TO0","TO0_QTDFUN","X3_WHEN","!(M->TO0_TIPREL $ '9B')"})

aAdd(aSx3Alter,{"TO0","TO0_TIPREL","X3_CBOX"   ,"#MDT210CBOX()"})
aAdd(aSx3Alter,{"TO0","TO0_TIPREL","X3_CBOXSPA","#MDT210CBOX()"})
aAdd(aSx3Alter,{"TO0","TO0_TIPREL","X3_CBOXENG","#MDT210CBOX()"})
aAdd(aSx3Alter,{"TO0","TO0_TIPREL","X3_TRIGGER","S"})

aAdd(aSx3Alter,{"TO0","TO0_ATIVID","X3_TRIGGER","S"})

//Altera validação do campo de destino
aAdd(aSX3Alter,{"TB4","TB4_CODDES","X3_VALID","SG200VDes()"})
aAdd(aSX3Alter,{"TB4","TB4_CODDES","X3_F3","TB2DES"})

/***************************************************
// -- SX7
***************************************************/
aAdd(aSx7,{	"TO0_TIPREL","001","IIF(M->TO0_TIPREL $ '89',' ',M->TO0_GRISCO)",;	//dominio, sequencia, regra
				"TO0_GRISCO","P","N","",0,"","",'S'})	//contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade

aAdd(aSx7,{	"TO0_TIPREL","002","IIF(M->TO0_TIPREL $ '89',0,M->TO0_QTDFUN)",;		//dominio, sequencia, regra
				"TO0_QTDFUN","P","N","",0,"","",'S'})	//contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade

aAdd(aSx7,{	"TO0_ATIVID","001","TAR->TAR_DESATI",;									  		//dominio, sequencia, regra
				"TO0_DESATI","P","S","TAR",1,"XFILIAL('TAR')+M->TO0_ATIVID","",'S'}) //contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade

aAdd(aSx7,{	"TH0_DESTIN","001","TB2->TB2_DESLOC",;									  		//dominio, sequencia, regra
				"TH0_DESCRI","P","S","TB2",1,"XFILIAL('TB2')+M->TH0_DESTIN","",'S'}) //contradominio,tipo,posiciona,alias,ordem,chave,condicao,propriedade
//--------------------------
// SXB - Consulta Padrão
//--------------------------
aADD(aSXB,{"TB2DES","1","01","DB",STR1122	, STR1122 , STR1122 ,"TB2"			}) //"Destinos"
aADD(aSXB,{"TB2DES","2","01","01",STR0016 + " + " + STR0050	,STR0016 + " + " + STR0050,STR0016 + " + " + STR0050,"   "			}) //"Código"###"Descrição
aADD(aSXB,{"TB2DES","4","01","01",STR0016	,STR0016,STR0016,"TB2_CODDES"	}) //"Código"###"Código"###"Código"
aADD(aSXB,{"TB2DES","4","01","02",STR0050	,STR0050,STR0050,"TB2_DESLOC"	}) //"Descrição"###"Descrição"###"Descrição"
aADD(aSXB,{"TB2DES","5","01","  "," "		," "	," "	,"TB2->TB2_CODDES"})
aADD(aSXB,{"TB2DES","6","01","  ",""		,""		,""		,"SG200SXBDe()"})

/***************************************************
// -- SX9
***************************************************/
aADD(aSX9, {"TAR","   ","TO0","TAR_CODATI","TO0_ATIVID" ,"S","1","N"," ","S","S"})
//TH0 - Destino Padrao
aADD(aSX9, {"TB2","   ","TH0","TB2_CODDES","TH0_DESTIN" ,"S","1","N"," ","S","S"})

/***************************************************
// -- Help
***************************************************/
aAdd(aHelp,{"TAX_RSS"	,STR0542 +CRLF+ STR1118 +CRLF+ STR1113 +CRLF+ STR1114 +CRLF+ STR1115 +CRLF+ STR1116 +CRLF+ STR1117 })//#"Tipo de RSS? Definição. Opções: 1=;2=A;3=B;4=C;5=D;6=E"
aAdd(aHelp,{"TO0_ATIVID",STR0543})//#"Código da Característica da Atividade Industrial"
aAdd(aHelp,{"TO0_DESATI",STR0544})//#"Descrição da Característica da Atividade Industrial"
aAdd(aHelp,{"TB7_COLETA",STR0545})//#"Tipo da Coleta. Opções: 1=Comum;2=Seletiva"
aAdd(aHelp,{"TO0_TIPREL",STR0547})//#"Tipo do Laudo. Opções: 1=PPRA, 2=PCMSO, 3=L.T. Pericial, 4=LTCAT, 5=DIRBEN 8030, 6=PGR, 7=PCMAT, 8=Resíduos, 9=Resíduos de Serviço de Saúde ou A=PAE"

//TH0 - Destinos Padrões
aAdd(aHelp,{"TH0_FILIAL",STR0340})
aAdd(aHelp,{"TH0_CODRES",STR1079})
aAdd(aHelp,{"TH0_DESTIN",STR1123})
aAdd(aHelp,{"TH0_DESCRI",STR1124})

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGAFim
Define as mudancas a serem apos o termino do update.

@author Alessandro Smaha
@since 05/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGAFim()

	Local nDes
	Local aDestinos

	//Pre-selecione os destinos padrões dos resíduos de acordo com as ocorrências
	dbSelectArea( "TAX" )
	dbSetOrder( 1 )//TAX_FILIAL+TAX_CODRES
	dbGoTop()
	While TAX->( !Eof() )
		aDestinos := {}
		dbSelectArea( "TB0" )
		dbSetOrder( 2 )//TB0_FILIAL+TB0_CODRES
		If dbSeek( xFilial( "TB0" ) + TAX->TAX_CODRES )
			While TB0->( !Eof() ) .And. 	TB0->TB0_FILIAL == xFilial( "TB0" ) .And. ;
											TB0->TB0_CODRES == TAX->TAX_CODRES

				dbSelectArea( "TB4" )
				dbSetOrder( 1 )//TB4_FILIAL+TB4_CODOCO+TB4_CODDES
				If dbSeek( xFilial( "TB4" ) + TB0->TB0_CODOCO )
					While TB4->( !Eof() ) .And. 	TB4->TB4_FILIAL == xFilial( "TB4" ) .And. ;
													TB4->TB4_CODOCO == TB0->TB0_CODOCO

						If aScan( aDestinos , { | x | x == TB4->TB4_CODDES } ) == 0
							aAdd( aDestinos , TB4->TB4_CODDES )
						EndIf

						TB4->( dbSkip() )
					End
				EndIf

				TB0->( dbSkip() )
			End
		EndIf                              
		For nDes := 1 To Len( aDestinos )
			dbSelectArea( "TH0" )
			dbSetOrder( 1 )
			If !dbSeek( xFilial( "TH0" , TAX->TAX_FILIAL ) + TAX->TAX_CODRES + aDestinos[ nDes ] )
				RecLock( "TH0" , .T. )
				TH0->TH0_FILIAL := xFilial( "TH0" , TAX->TAX_FILIAL )
				TH0->TH0_CODRES := TAX->TAX_CODRES
				TH0->TH0_DESTIN := aDestinos[ nDes ]
				TH0->( MsUnLock() )
			EndIf
		Next nDes
		TAX->( dbSkip() )
	End

Return .T. 

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGAPre
Verifica se update do mtr foi executado

@author Alessandro Smaha
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGAPre()
	Local lRet := NGCADICBASE('TO0_APROVA','D','TO0',.F.) 
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv(STR0446+" UPDSGA19",.F.) // "É necessário executar primeiramente o update" 
		EndIf
	EndIf
Return lRet