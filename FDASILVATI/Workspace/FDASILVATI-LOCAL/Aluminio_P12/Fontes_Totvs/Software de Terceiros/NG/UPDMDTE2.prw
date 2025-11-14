#INCLUDE "UPDMDTCH2.ch"
#INCLUDE "Protheus.ch"

#DEFINE _nVERSAO 1 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTE2
Cria os campos memos de aprimoramento da rotina de Produtos Quimicos

@return Nil

@sample U_UPDMDTE2()

@author Gabriel Gustavo de Mora
@since 23/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDTE2()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := _nVERSAO
	Local bFinish := { | | fFinal() }
	Local bVerEmp := { | | MDTE2VER() }
	
	NGCRIAUPD( cModulo , bPrepar , nVersao , bFinish , /*bVerEmp*/ )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Cria os campos memos baseados nos campos anteriores e inutiliza os campos atuais.

@return Nil

@sample fInicio()

@author Gabriel Gustavo de Mora
@since 23/02/2016
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	Local nX
	Local aGetHelp	:= {}
	Local aArea		:= GetArea()
	Local aAreaSX3	:= SX3->( GetArea() )
	Local aCampos	:= { 	{ "TJB_RISCOS" 	, "TJB_RISSYP" , "TJB_MRISCO"	} , ; 
							{ "TJB_CARACT" 	, "TJB_CARSYP" , "TJB_MCARAC"	} , ;
							{ "TJB_PRCATI" 	, "TJB_PRCSYP" , "TJB_MPRCAT"	} , ;
							{ "TJB_ESTOCA" 	, "TJB_ESTSYP" , "TJB_MESTOC"	} , ;
							{ "TJB_DESCAR"	, "TJB_DESSYP" , "TJB_MDESCA"	} , ;
							{ "TJB_TRANSP" 	, "TJB_TRASYP" , "TJB_MTRANS"	} , ;
							{ "TJB_LOCAL" 	, "TJB_LOCSYP" , "TJB_MLOCAL"	} 	}
							//Campo atual - Campo da SYP - Campo Memo

	aSX2 := {}
	aSX3 := {}
	aHelp := {}
	aSX3Alter := {}
	
	aAdd( aSX2 , { "TJB" } )
	
	For nX := 1 To Len( aCampos )
		
		aAdd( aSX3Alter , { "TJB" , aCampos[ nX , 1 ] , "X3_USADO" , X3_NAOUSADO_USADO } )
		aAdd( aSX3Alter , { "TJB" , aCampos[ nX , 1 ] , "X3_RESERV" , X3_NAOUSADO_RESERV } )
		
		dbSelectArea( "SX3" )
		dbSetOrder( 2 )
		dbSeek( aCampos[ nX , 1 ] )
		aAdd( aSX3 , {	"TJB" , Nil , aCampos[ nX , 2 ] , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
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
   		aAdd( aSX3 , {	"TJB" , Nil , aCampos[ nX , 3 ] , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						SX3->X3_TITULO , SX3->X3_TITSPA , SX3->X3_TITENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						SX3->X3_DESCRIC , SX3->X3_DESCSPA , SX3->X3_DESCENG , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM(" + aCampos[ nX , 2 ] + " , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		
		
		aGetHelp := GetHlpSoluc( aCampos[ nX , 1 ] )
		aAdd( aHelp , { aCampos[ nX , 2 ] , aGetHelp[ 1 ] } )
		aAdd( aHelp , { aCampos[ nX , 3 ] , aGetHelp[ 1 ] } )
	Next nX
	
	RestArea( aAreaSX3 )
	RestArea( aArea )
		
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas no termino do update.

@return Nil

@sample fFinal()

@author Gabriel Gustavo de Mora
@since 23/02/2016
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	Local nX
	Local aCampos	:= { 	{ "TJB_RISCOS" 	, "TJB_RISSYP" , "TJB_MRISCO"	} , ; 
							{ "TJB_CARACT" 	, "TJB_CARSYP" , "TJB_MCARAC"	} , ;
							{ "TJB_PRCATI" 	, "TJB_PRCSYP" , "TJB_MPRCAT"	} , ;
							{ "TJB_ESTOCA" 	, "TJB_ESTSYP" , "TJB_MESTOC"	} , ;
							{ "TJB_DESCAR"	, "TJB_DESSYP" , "TJB_MDESCA"	} , ;
							{ "TJB_TRANSP" 	, "TJB_TRASYP" , "TJB_MTRANS"	} , ;
							{ "TJB_LOCAL" 	, "TJB_LOCSYP" , "TJB_MLOCAL"	} 	}
							//Campo atual - Campo da SYP - Campo Memo
	
	dbSelectArea( "TJB" )
	dbSetOrder( 1 )
	dbGoTop()
	While TJB->( !Eof() )
		RecLock( "TJB" , .F. )
		For nX := 1 To Len( aCampos )
			If Empty( TJB->&( aCampos[ nX , 2 ] ) )
				MSMM( , , , TJB->( &( aCampos[ nX , 1 ] ) ) , 1 , , , "TJB" , aCampos[ nX , 2 ] )
			EndIf
		Next nX
		TJB->( MsUnLock() )
		TJB->( dbSkip() )
	End
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MDTE2VER
Realiza verificações antes de rodar o UPDATE.

@return Nil

@sample MDTE2VER()

@author Gabriel Gustavo de Mora
@since 23/02/2016
/*/
//---------------------------------------------------------------------
Static Function MDTE2VER()
	Local aIndTJC := NGRETINDTAB("TJC")
	Local nTotInd := If( GetNewPar("MV_MDTPS","N") == "S", 4 , 2 )
	
	If !AliasInDic("TJB") .OR. len( aIndTJC ) < nTotInd
		NGINCOMPDIC("UPDMDT58","TGOSM1",.T.)
	EndIf
		
Return .T.