#INCLUDE "UPDMDTCH2.ch"
#INCLUDE "Protheus.ch"

#DEFINE _nVERSAO 2 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB3
Cria os campos memos de aprimoramento da rotina de Diagnósticos

@return Nil

@sample U_UPDMDTB3()

@author Jackson Machado
@since 28/01/2015
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDTB3()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := _nVERSAO
	Local bFinish := { | | fFinal() }
	
	NGCRIAUPD( cModulo , bPrepar , nVersao , bFinish )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Cria os campos memos espelhados nos campos anteriores e inutiliza estes

@return Nil

@sample fInicio()

@author Jackson Machado
@since 28/01/2015
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	Local nCps
	Local aHlpCps		:= {}
	Local aArea		:= GetArea()
	Local aAreaSX3	:= SX3->( GetArea() )
	Local aCampos	:= { 	{ "TMT_HISPRE" 	, "TMT_HISSYP" , "TMT_MHISPR"	} , ; 
							{ "TMT_DIAGNO" 	, "TMT_DIASYP" , "TMT_MDIAGN"	} , ;
							{ "TMT_DESATE" 	, "TMT_DATSYP" , "TMT_MDESAT"	} , ;
							{ "TMT_QUEIXA" 	, "TMT_QUESYP" , "TMT_MQUEIX"	} , ;
							{ "TMT_HDA"		, "TMT_HDASYP" , "TMT_MHDA"		} , ;
							{ "TMT_CABECA" 	, "TMT_CABSYP" , "TMT_MCABEC"	} , ;
							{ "TMT_OLHOS" 	, "TMT_OLHSYP" , "TMT_MOLHOS"	} , ;
							{ "TMT_OUVIDO" 	, "TMT_OUVSYP" , "TMT_MOUVID"	} , ;
							{ "TMT_PESCOC" 	, "TMT_PESSYP" , "TMT_MPESCO"	} , ;
							{ "TMT_APRESP" 	, "TMT_APRSYP" , "TMT_MAPRES"	} , ;
							{ "TMT_APDIGE" 	, "TMT_APDSYP" , "TMT_MAPDIG"	} , ;
							{ "TMT_APCIRC" 	, "TMT_APCSYP" , "TMT_MAPCIR"	} , ;
							{ "TMT_APURIN" 	, "TMT_APUSYP" , "TMT_MAPURI"	} , ;
							{ "TMT_MMIISS" 	, "TMT_MISSYP" , "TMT_MMIS"		} , ;
							{ "TMT_PELE" 		, "TMT_PELSYP" , "TMT_MPELE"	} , ;
							{ "TMT_EXAMEF" 	, "TMT_EXFSYP" , "TMT_MEXAME"	} , ;
							{ "TMT_OROFAR" 	, "TMT_ORFSYP" , "TMT_MOROFA"	} , ;
							{ "TMT_OTOSCO" 	, "TMT_OTSSYP" , "TMT_MOTOSC"	} , ;
							{ "TMT_ABDOME" 	, "TMT_ABDSYP" , "TMT_MABDOM"	} , ;
							{ "TMT_AUSCAR" 	, "TMT_AUCSYP" , "TMT_MAUSCA"	} , ;
							{ "TMT_AUSPUL" 	, "TMT_AUPSYP" , "TMT_MAUSPU"	} }

	aSX2 := {}
	aSX3 := {}
	aSX6 := {}
	aHelp := {}
	aSX3Alter := {}
	
	aAdd( aSX2 , { "TMT" } )
	
	For nCps := 1 To Len( aCampos )
		
		aAdd( aSX3Alter , { "TMT" , aCampos[ nCps , 1 ] , "X3_USADO" , X3_NAOUSADO_USADO } )
		aAdd( aSX3Alter , { "TMT" , aCampos[ nCps , 1 ] , "X3_RESERV" , X3_NAOUSADO_RESERV } )
		
		dbSelectArea( "SX3" )
		dbSetOrder( 2 )
		dbSeek( aCampos[ nCps , 1 ] )
		aAdd( aSX3 , {	"TMT" , Nil , aCampos[ nCps , 2 ] , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						SX3->X3_TITULO , SX3->X3_TITSPA , SX3->X3_TITENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						SX3->X3_DESCRIC , SX3->X3_DESCSPA , SX3->X3_DESCENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   		aAdd( aSX3 , {	"TMT" , Nil , aCampos[ nCps , 3 ] , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						SX3->X3_TITULO , SX3->X3_TITSPA , SX3->X3_TITENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						SX3->X3_DESCRIC , SX3->X3_DESCSPA , SX3->X3_DESCENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM(" + aCampos[ nCps , 2 ] + " , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		
		
		aHlpCps := GetHlpSoluc( aCampos[ nCps , 1 ] )
		aAdd( aHelp , { aCampos[ nCps , 2 ] , aHlpCps[ 1 ] } )
		aAdd( aHelp , { aCampos[ nCps , 3 ] , aHlpCps[ 1 ] } )
	Next nCps
	
	aAdd( aSX6,{ "MV_NG2TDIA", "C", STR0159,;//"Indica a diposição das informações do "
										STR0159,;
										STR0159,;
										STR0160,;//"Diagnóstico Médico em Tela."
										STR0160,;
										STR0160,;
										STR0161,;//"1=No mesmo separador; 2=Em separadores diferentes."
										STR0161,;
										STR0161,"2","2","2", "S" } )							
											 
	RestArea( aAreaSX3 )
	RestArea( aArea )
		
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas apos o termino do update.

@return Nil

@sample fFinal()

@author Jackson Machado
@since 28/01/2015
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	Local nCps
	Local aCampos	:= { 	{ "TMT_HISPRE" 	, "TMT_HISSYP" , "TMT_MHISPR"	} , ;
							{ "TMT_DIAGNO" 	, "TMT_DIASYP" , "TMT_MDIAGN"	} , ;
							{ "TMT_DESATE" 	, "TMT_DATSYP" , "TMT_MDESAT"	} , ;
							{ "TMT_QUEIXA" 	, "TMT_QUESYP" , "TMT_MQUEIX"	} , ;
							{ "TMT_HDA"		, "TMT_HDASYP" , "TMT_MHDA"		} , ;
							{ "TMT_CABECA" 	, "TMT_CABSYP" , "TMT_MCABEC"	} , ;
							{ "TMT_OLHOS" 	, "TMT_OLHSYP" , "TMT_MOLHOS"	} , ;
							{ "TMT_OUVIDO" 	, "TMT_OUVSYP" , "TMT_MOUVID"	} , ;
							{ "TMT_PESCOC" 	, "TMT_PESSYP" , "TMT_MPESCO"	} , ;
							{ "TMT_APRESP" 	, "TMT_APRSYP" , "TMT_MAPRES"	} , ;
							{ "TMT_APDIGE" 	, "TMT_APDSYP" , "TMT_MAPDIG"	} , ;
							{ "TMT_APCIRC" 	, "TMT_APCSYP" , "TMT_MAPCIR"	} , ;
							{ "TMT_APURIN" 	, "TMT_APUSYP" , "TMT_MAPURI"	} , ;
							{ "TMT_MMIISS" 	, "TMT_MISSYP" , "TMT_MMIS"		} , ;
							{ "TMT_PELE" 		, "TMT_PELSYP" , "TMT_MPELE"	} , ;
							{ "TMT_EXAMEF" 	, "TMT_EXFSYP" , "TMT_MEXAME"	} , ;
							{ "TMT_OROFAR" 	, "TMT_ORFSYP" , "TMT_MOROFA"	} , ;
							{ "TMT_OTOSCO" 	, "TMT_OTSSYP" , "TMT_MOTOSC"	} , ;
							{ "TMT_ABDOME" 	, "TMT_ABDSYP" , "TMT_MABDOM"	} , ;
							{ "TMT_AUSCAR" 	, "TMT_AUCSYP" , "TMT_MAUSCA"	} , ;
							{ "TMT_AUSPUL" 	, "TMT_AUPSYP" , "TMT_MAUSPU"	} }
	
	dbSelectArea( "TMT" )
	dbSetOrder( 1 )
	dbGoTop()
	While TMT->( !Eof() )
		RecLock( "TMT" , .F. )
		For nCps := 1 To Len( aCampos )
			If Empty( TMT->&( aCampos[ nCps , 2 ] ) )
				MSMM( , , , TMT->( &( aCampos[ nCps , 1 ] ) ) , 1 , , , "TMT" , aCampos[ nCps , 2 ] )
			EndIf
		Next nCps
		TMT->( MsUnLock() )
		TMT->( dbSkip() )
	End
	
Return