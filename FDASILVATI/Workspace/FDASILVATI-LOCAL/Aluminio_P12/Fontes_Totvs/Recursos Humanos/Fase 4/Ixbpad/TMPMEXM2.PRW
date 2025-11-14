#INCLUDE "PROTHEUS.CH"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³TMPMEXM2  ³ Autor ³Mauricio T. Takakura   ³ Data ³21/03/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Template Completo para o Mexico - Modelo 2 (Org, Gpe, Pon)  ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ 		ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  	³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³ Data	  ³ BOPS ³  Motivo da Alteracao			  		  	³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Mauricio T. ³21/03/08³------³Criacao do Programa.                 	  	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function TMPMEXM2()

Local aArea			:= GetArea()

Local bBtnOK
Local bDialogInit

Local oDlg
Local oBtnOk

Begin Sequence

	cCadastro := "Filtrar as Tabelas para Template do Mexico"
	
	bDialogInit := { || NIL } 
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 010.2,023.3 TO 027.4,87.3 OF GetWndDefault() STYLE DS_MODALFRAME

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Descricao da Janela                                                      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
		@ 11,12 TO 100,245 OF oDlg PIXEL

		bBtnOk		:= { || BarGerTmp() }

		TButton():New(110,212, "&"+OemToAnsi("Cancelar")	, , { || oDlg:End() } , 032, 012 ,,,,.T.)			// "Cancelar"
		oBtnOk := TButton():New(110,175, "&"+OemToAnsi("OK")	, , bBtnOK , 032, 012 ,,,,.T.)					// "OK"
		
	ACTIVATE DIALOG oDlg ON INIT Eval( bDialogInit ) CENTERED

End Sequence

RestArea( aArea )

Return( Nil )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³BarGerTmp ³ Autor ³Mauricio T. Takakura   ³ Data ³21/03/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Selecionar o diretorio com as tabelas                       ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function BarGerTmp()

Local bBase

Local cPath

bBase  	:= { || cPath := cGetFile( "" , "Selecione o Diretorio" , 0 , NIL , .F. , GETF_RETDIRECTORY ) }

Eval( bBase ) 
		
Proc2BarGauge( { || GerarTmpl( cPath ) } , OemToAnsi( "Alterando as Tabelas" ) , NIL , NIL , .F. , .T. , .F. , .F. )

Return( Nil )

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³GerarTmpl ³ Autor ³Mauricio T. Takakura   ³ Data ³21/03/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Filtar apenas os registros da folha                         ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function GerarTmpl( cPath )

Local cArq

Local cTimeIni	:= Time()

Local nQtde		:= 11

//aAdd( aTabelas, { "SIX", "SX1", "SX2", "SX3", "SX5", "SX6", "SX7", "SX9", "SXA", "SXB", "SXG" } )

BarGauge1Set( 11 )

Begin Sequence

	If Empty(cPath)
		MsgInfo( "Diretorio nao selecionado!", "Alerta" )
		Break
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX1 - Tabela de Perguntas                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX1.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS1",.F.,.F.)
	DbGoTop()
	
	While XS1->( !Eof() )
		If (Substr( X1_GRUPO, 1, 2) != "GP" .and. !( Substr( X1_GRUPO, 1, 6) $ "IMPREC/PEREDI/PNM040"));
			.And. (!( Substr( X1_GRUPO, 1, 2) $ "PON" )	.And.!( Substr( X1_GRUPO, 1, 2) $ "PO0" )	.And. !( Substr( X1_GRUPO, 1, 2) $ "PN" )	.And.  !( Substr( X1_GRUPO, 1, 6) $ "ABSENT/EXTRBH/IMPESP"));
			.And. (!( Substr( X1_GRUPO, 1, 3) $ "ORG" ))
			RecLock( "XS1" , .F. )
			XS1->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX2 - Tabela de Arquivos                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX2.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS2",.F.,.F.)
	DbGoTop()
	
	While XS2->( !Eof() )
		If (Substr( X2_CHAVE, 1, 2) != "SR" .and. Substr( X2_CHAVE, 1, 2) != "RC" .and. Substr( X2_CHAVE, 1, 2) != "RG" .and.;
			Substr( X2_CHAVE, 1, 3) != "VAM");
			.And. (!(Substr( X2_CHAVE, 1, 2) $ "RF.SP"));
			.And. (!(Substr( X2_CHAVE, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/AI8/RH1/RH0" ))
			RecLock( "XS2" , .F. )
			XS2->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SIX - Tabela de Indices                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SIX.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XSI",.F.,.F.)
	DbGoTop()
	
	While XSI->( !Eof() )
		If (Substr( INDICE, 1, 2) != "SR" .and. Substr( INDICE, 1, 2) != "RC" .and. Substr( INDICE, 1, 2) != "RG" .and. ;
			Substr( INDICE, 1, 3) != "VAM" );
			.And. (!(Substr( INDICE, 1, 2) $ "RF.SP" ));
			.And. (!(Substr( INDICE, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/AI8/RH1/RH0" ))
			RecLock( "XSI" , .F. )
			XSI->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX3 - Tabela de Campos                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX3.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS3",.F.,.F.)
	DbGoTop()
	
	While XS3->( !Eof() )
		If ((Substr( X3_ARQUIVO, 1, 2) != "SR" .and. Substr( X3_ARQUIVO, 1, 2) != "RC"  .and. Substr( X3_ARQUIVO, 1, 3) != "VAM" ;
			.and. Substr( X3_ARQUIVO, 1,2) != "RG"));
			.And. (!(Substr( X3_ARQUIVO, 1, 2) $ "RF.SP" ));
			.And. (!(Substr( X3_ARQUIVO, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/AI8/RH0/RH1" ))
			RecLock( "XS3" , .F. )
			XS3->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX5 - Tabela de Consulta                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX5.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS5",.F.,.F.)
	DbGoTop()
	
	While XS5->( !Eof() )
		If (!( XS5->X5_TABELA $ "27/41" ));
			.And. (!( XS5->X5_TABELA $ "20" ));
			.And. (!( XS5->X5_TABELA $ "JP/BX" ))
			RecLock( "XS5" , .F. )
			XS5->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX6 - Tabela de Parametros                ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX6.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS6",.F.,.F.)
	DbGoTop()
	
	While XS6->( !Eof() )
		If (!( XS6->X6_VAR $ "MV_FALSUA /MV_CATNPGT/MV_EDIDIRE/MV_EDILOG /MV_EDIDIRR/MV_MODFOL " ));
			.And. (!( XS6->X6_VAR $ "MV_USESPJ /MV_ARQREL /MV_CALFIS MV_CALDEM " ));
			.And. (!( XS6->X6_VAR $ "MV_ORGCEMP/MV_ORGCFG/MV_DIASAPR /MV_ORGCFG " ))
			RecLock( "XS6" , .F. )
			XS6->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX7 - Tabela de Gatilhos                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX7.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS7",.F.,.F.)
	DbGoTop()
	
	While XS7->( !Eof() )
		If (!( Substr( XS7->X7_CAMPO, 1, 1) == "R" .and. Substr( XS7->X7_CAMPO, 3, 1) == "_" ) .and. ;
		   !( Substr( XS7->X7_CAMPO, 1, 2) == "RC" ) .and. !( Substr( XS7->X7_CAMPO, 1, 2) == "RG" ));
		   .And. (!( Substr( XS7->X7_CAMPO, 1, 2) == "RF" )  .AND. ;
		   !( (Substr( XS7->X7_CAMPO, 1, 1) == "P" .and. Substr( XS7->X7_CAMPO, 3, 1) == "_" )));
		   .And. (!( Substr( XS7->X7_CAMPO, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/Q3_/QB_/RH0/RH1" ))
			RecLock( "XS7" , .F. )
			XS7->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SX9 - Tabela de Relacionamentos           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SX9.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XS9",.F.,.F.)
	DbGoTop()
	
	While XS9->( !Eof() )
		If (!( Substr( XS9->X9_DOM, 1, 2) $ "SR/RC/RG" ) .and. ;
		   !( Substr( XS9->X9_CDOM, 1, 2) $ "SR/RC/RG" ));
		   .And. (!( Substr( XS9->X9_DOM, 1, 2) $ "RF/SP" ) .and. ;
		   !( Substr( XS9->X9_CDOM, 1, 2) $ "RF/SP" ));
		   .And. (!( Substr( XS9->X9_DOM, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/RH0/RH1" ) .and. ;
		   !( Substr( XS9->X9_CDOM, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/RH0/RH1" ))
			RecLock( "XS9" , .F. )
			XS9->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SXA - Tabela de Pastas                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SXA.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XSA",.F.,.F.)
	DbGoTop()
	
	While XSA->( !Eof() )
		If (!( Substr( XSA->XA_ALIAS, 1, 2) $ "SR/RC/RG" ));
		.And. (!( Substr( XSA->XA_ALIAS, 1, 2) $ "RF/SP" ));
		.And. (!( Substr( XSA->XA_ALIAS, 1, 3) $ "RAQ/RAR/RB6/RBN/RBR/RBS/RBT/RBU/RBV/RBX/RBZ/RD0/RD4/RDK/SQ3/SQB/RH0/RH1" ))
			RecLock( "XSA" , .F. )
			XSA->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SXB - Tabela de Consulta Padrao           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SXB.DBF"
	
	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XSB",.F.,.F.)
	DbGoTop()
                         
	While XSB->( !Eof() )
		If (!( Substr( XSB->XB_ALIAS, 1, 2) $ "SR/RC/S0/RG" ) .and. !( Substr( XSB->XB_ALIAS, 1, 3) $ "CAD/X06/LAY/VAM/SQ3/AI8" ) .and. !( Substr( XSB->XB_ALIAS, 1, 6) $ "X61MEX" ) .and. !( Substr( XSB->XB_ALIAS, 1, 5) $ "RHVAM" ));
		  .And. (( !( Substr( XSB->XB_ALIAS, 1, 2) $ "SP/RF" ) .and. ( Substr( XSB->XB_ALIAS, 1, 3) <> "_" ) )) ;
		  .And. !( AllTrim(XSB->XB_ALIAS) $ "SQBORG/RCLORG/SRARDZ/RB601/US2/GRP2/RDKORG/RCL/RCLCAR/SQB/SQBCAR/SQBSEG/RD4EMP/RD4FIL/RD4COD/RD4ORG/RBS/RH0/RH1" )  ;
		  .And. !(Substr(XSB->XB_ALIAS, 4, 3) == "COL")
			RecLock( "XSB" , .F. )
			XSB->( dbDelete() )
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	PACK

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Filtro da Tabela SXG - 						             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cArq := cPath + "SXG.DBF"

	IncPrcG1Time( "Filtrando o Arquivo: " +  cArq , nQtde , cTimeIni , .T. , 1 , 1 , .T. )

	dbUseArea(.T.,"dbfcdxads",cArq,"XSG",.F.,.F.)
	DbGoTop()

	While XSG->( !Eof() )
		RecLock( "XSG" , .F. )
		XSG->( dbDelete() )
		MsUnLock()
		DbSkip()
	EndDo
	PACK

End Sequence

Return( Nil )