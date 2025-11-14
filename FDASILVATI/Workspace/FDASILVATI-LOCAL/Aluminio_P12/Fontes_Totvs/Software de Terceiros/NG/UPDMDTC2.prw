#Include "Protheus.ch"
#Include "UPDMDTCH2.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC2
Criação da Integração com o campo de Departamento

@author Jackson Machado
@since 02/09/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTC2()

	Local cModulo := "MDT"
	Local bPrepar := { || fInicio () }
	Local bFinish := { || fFinal() }
	Local bVerEmp := { || fVerEmp() } 
	Local nVersao := 1

	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish )
		
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variáveis para alteração do dicionário.

@author Jackson Machado
@since 02/09/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	Local nCnt
	Local nTamSQB := TAMSX3( "QB_DEPTO" )[ 1 ]
	Local nTamDes := TAMSX3( "QB_DESCRIC" )[ 1 ]
	Local cTable
	Local aCodigos := { "TN0_DEPTO"  , "TAF_DEPTO"  , "TI0_DEPTO"  , "TM0_DEPTO" , "TMY_NOVDEP" , "TOB_DEPTO" , "TOC_DEPTO" }
	Local aDescric := { "TN0_DESCDP" , "TAF_DESCDP" , "TI0_DESCDP" , "TM0_DESCDP" }
	
	aSIX := {}
	aSX2 := {}
	aSX3 := {}
	aSX7 := {}
	aSX9 := {}
	
	aAdd( aSX2 , { "TN0" } )//Risco
	aAdd( aSX2 , { "TAF" } )//Estrutura
	aAdd( aSX2 , { "TI0" } )//Questionário
	aAdd( aSX2 , { "TM0" } )//Ficha Médica	
	aAdd( aSX2 , { "TMY" } )//Atestado Saúde Ocupacional
	aAdd( aSX2 , { "TOB" ,,,,,,"TOB_FILIAL+TOB_CODFUN+TOB_CC+TOB_DEPTO" } )//Ordens de Serviço INSS
	aAdd( aSX2 , { "TOC" ,,,,,,"TOC_FILIAL+TOC_CODFUN+TOC_CC+TOC_DEPTO+TOC_MAT" } )//Funcioniários x Ordem Serviço
	
	//---------------------
	// SIX - Indices
	//---------------------
	aAdd(aSix,{"TN0","5","TN0_FILIAL+TN0_CC+TN0_CODFUN+TN0_CODTAR+TN0_DEPTO",STR0199,STR0199,STR0199,"S","S"}) // //"Centro Custo + Funcao + Tarefa + Departamento"
	aAdd(aSix,{"TAF","C","TAF_FILIAL+TAF_CODEST+TAF_CCUSTO+TAF_CODAMB+TAF_DEPTO",STR0200,STR0200,STR0200,"S","S"}) // //"Estrutura + Centro Custo + Cod. Amb. + Departamento"
	aAdd(aSix,{"TOB","1","TOB_FILIAL+TOB_CODFUN+TOB_CC+TOB_DEPTO",STR0201,STR0201,STR0201,"S","S"}) //"Funcao + Centro Custo + Departamento"
	aAdd(aSix,{"TOB","2","TOB_FILIAL+TOB_CC+TOB_DEPTO+TOB_CODFUN",STR0202,STR0202,STR0202,"S","S"}) //"Centro Custo + Departamento + Funcao"
	aAdd(aSix,{"TOC","1","TOC_FILIAL+TOC_CODFUN+TOC_CC+TOC_DEPTO+TOC_MAT",STR0212,STR0212,STR0212,"S","S"}) //"Funcao + Centro Custo + Departamento + Matricula"
	aAdd(aSix,{"TOC","3","TOC_FILIAL+TOC_CC+TOC_DEPTO+TOC_CODFUN+TOC_MAT",STR0204,STR0204,STR0204,"S","S"}) //Centro Custo + Departamento + Funcao + Matricula 
	
	For nCnt := 1 To Len( aCodigos )
		
		cTable := SubStr( aCodigos[ nCnt ] , 1 , 3 )
		
		aAdd( aSX3 , { cTable , Nil , aCodigos[ nCnt ] , "C" , nTamSQB , 0 , ;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
							STR0205 ,STR0205 ,STR0205 ,;//Tit. Port.,Tit.Esp.,Tit.Ing.#"Departamento"
							STR0206 ,STR0206 ,STR0206 ,;	//Desc. Port.,Desc.Esp.,Desc.Ing.#"Código Departamento"
							"@!",;//Picture
							"Empty( M->" + aCodigos[ nCnt ] + " ) .Or. ExistCPO( 'SQB' , M->" + aCodigos[ nCnt ] + ", 1 )" ,;	//Valid
							X3_EMUSO_USADO,;//Usado
							"" ,;//Relacao
							"MDTSQB",1,X3_USADO_RESERV," ","S",;//F3,Nivel,Reserv,Check,Trigger
							"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
							" ",;	//VldUser
							"","","",;	//Box Port.,Box Esp.,Box Ing.
							" ",""," "," "," "	})//PictVar,When,Ini BRW,GRP SXG,Folder
						
		aAdd( aHelp , { aCodigos[ nCnt ] , STR0207 } ) //"Indica o código do Departamento."
		
		If Len( aDescric ) >= nCnt
			If AllTrim( aDescric[ nCnt ] ) == "TN0_DESCDP"
				aAdd( aSx7, { aCodigos[ nCnt ], "001", "MDT180BRW( .F. , 2 )", aDescric[ nCnt ] , "P", "N", "", 0, "", "", "S" } )
			Else
				aAdd( aSx7, { aCodigos[ nCnt ], "001", "SQB->QB_DESCRIC", aDescric[ nCnt ] , "P", "S", "SQB", 1, "xFilial('SQB')+M->" + aCodigos[ nCnt ], "", "S" } )
			EndIf
		EndIf
			
		aAdd( aSX9, { "SQB" , "   ", cTable, "QB_DEPTO", aCodigos[ nCnt ], "S", "1", "N", " ", "S", "S" } )
	Next nCnt

	For nCnt := 1 To Len( aDescric )
		
		cTable := SubStr( aDescric[ nCnt ] , 1 , 3 )
		
		aAdd( aSX3 , { cTable , Nil , aDescric[ nCnt ] , "C" , nTamDes , 0 , ;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0005 ,STR0005 ,STR0005 ,;//Tit. Port.,Tit.Esp.,Tit.Ing.//"Descrição"
						STR0208 ,STR0208 ,STR0208 ,;	//Desc. Port.,Desc.Esp.,Desc.Ing.//"Descrição Departamento"
						"@!",;//Picture
						"" ,;	//Valid
						X3_EMUSO_USADO,;//Usado
						"Posicione('SQB',1,xFilial('SQB')+M->" + aCodigos[ nCnt ] + ",'QB_DESCRIC')" ,;//Relacao
						" ",1,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
						"S","N","V","V","",;//Propri,Browse,Visual,Context,Obrigat
						" ",;	//VldUser
						"","","",;	//Box Port.,Box Esp.,Box Ing.
						" ",""," "," "," "	})//PictVar,When,Ini BRW,GRP SXG,Folder
						
		aAdd( aHelp , { aDescric[ nCnt ] , STR0211 } )//"Indica a Descrição do Departamento."
		
	Next nCnt
	
	//--------------------------------	
	// Define campos como Obrigatório
	//--------------------------------
	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TMY_NOVDEP" } ) ) > 0
		aSX3[ nCnt , 7 ]  := STR0209 //Titulo//"Novo Dep."
		aSX3[ nCnt , 8 ]  := STR0209 //Titulo
		aSX3[ nCnt , 9 ]  := STR0209 //Titulo
		aSX3[ nCnt , 10 ] := STR0210 //Titulo//"Novo Departamento"
		aSX3[ nCnt , 11 ] := STR0210 //Titulo
		aSX3[ nCnt , 12 ] := STR0210 //Titulo
		aSX3[ nCnt , 14 ] := "MDT200NVF(9)" //Valid
		aSX3[ nCnt , 17 ] := "MDTGEN" //F3
		aSX3[ nCnt , 32 ] := "MDT200NVF(10)" //When
	EndIf

	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TN0_DEPTO" } ) ) > 0
		aSX3[ nCnt , 19 ] := X3_OBRIGAT_RESERV
		aSX3[ nCnt , 14 ] := "MDT180VCFT('TN0_DEPTO')" //Valid
		aSX3[ nCnt , 23 ] := "S" //Browse
		aSX3[ nCnt , 26 ] := "S" //Obrigatorio
		aSX3[ nCnt , 32 ] := "DTVALIDA .And. (Type('lTrava902') == 'L' .AND. lTrava902)" //When
	EndIf

	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TN0_DESCDP" } ) ) > 0
		aSX3[ nCnt , 23 ] := "S" //Browse
		aSX3[ nCnt , 16 ] := "MDT180BRW( .F. , 2 )" //Relacao
		aSX3[ nCnt , 33 ] := "MDT180BRW( .T. , 2 )" //Ini BRW
	EndIf

	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TM0_DEPTO" } ) ) > 0
		aSX3[ nCnt , 32 ] := "MDT005WHEN( 1 )" //When
	EndIf	

	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TOB_DEPTO" } ) ) > 0
		aSX3[ nCnt , 14 ] :=  "MDTA305Val( 2 )" //Valid
		aSX3[ nCnt , 15 ] :=  X3_NAOALTERA_USADO //Usado
	EndIf	
	
	If ( nCnt := aScan( aSX3 , { | x | x[ 3 ] == "TAF_DESCDP" } ) ) > 0
		aSX3[ nCnt , 16 ] :=  "If(Inclui,'',Posicione('SQB',1,xFilial('SQB')+M->TAF_DEPTO,'QB_DESCRIC'))" // Relação
	EndIf	
	
	aAdd( aSx3Alter, { "TOB" , "TOB_CC" , "X3_VALID" , "MDTA305Val( 1 )" } )
	
	//--------------------------------
	// Cria consulta padrão SXB
	//--------------------------------
	aADD(aSXB,{"MDTSQB","1","01","DB",STR0205,STR0205,STR0205,"SQB"				})//"Departamento"#"Departamento"#"Departamento"
	aADD(aSXB,{"MDTSQB","2","01","01",STR0205,STR0205,STR0205,"   "				})//"Código"#"Código"#"Código"
	aADD(aSXB,{"MDTSQB","2","02","02",STR0005,STR0005,STR0005,"   "				})//"Descrição"#"Descrição"#"Descrição"
	aADD(aSXB,{"MDTSQB","4","01","01",STR0205,STR0205,STR0205,"SQB->QB_DEPTO"		})//"Matricula"#"Matricula"#"Matricula"
	aADD(aSXB,{"MDTSQB","4","01","02",STR0005,STR0005,STR0005,"SQB->QB_DESCRIC"	})//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"MDTSQB","4","02","03",STR0005,STR0005,STR0005,"SQB->QB_DESCRIC"	})//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"MDTSQB","4","02","04",STR0205,STR0205,STR0205,"SQB->QB_DEPTO"  	})//"Departamento"#"Departamento"#"Departamento"
	aADD(aSXB,{"MDTSQB","5","01","  "," "		," "		," "   ,"SQB->QB_DEPTO"	})
	aADD(aSXB,{"MDTSQB","6","01","  "," "		," "		," "   ,"@#MDTFilDEP()"	})
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Funcao para popular o campo TN0_DEPTO e TM0_DEPTO 

@author Jackson Machado
@since 02/09/2015
@version MP11
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	dbSelectArea( "TN0" )
	dbSetOrder( 1 )
	dbGotop()
	
	While TN0->( !Eof() )
		If Empty(TN0->TN0_DEPTO)
			RecLock( "TN0" , .F. )
			TN0->TN0_DEPTO := "*"
			TN0->( MsUnLock() )
		EndIf
		TN0->( dbSkip() )
	End
	
	dbSelectArea( "TM0" )
	dbSetOrder( 1 )//TM0_FILIAL+TM0_NUMFIC
	dbGoTop()
	While TM0->( !Eof() )
		dbSelectArea("SRA")
		dbSetOrder( 1 )
		
		If !Empty( TM0->TM0_MAT ) .And. dbSeek( TM0->TM0_FILFUN + TM0->TM0_MAT ) .And. !Empty( SRA->RA_DEPTO )
			dbSelectArea( "TM0" )
			If Empty(TM0->TM0_DEPTO)
				TM0->( RecLock( "TM0" , .F. ) )
				TM0->TM0_DEPTO := SRA->RA_DEPTO
				TM0->( MSUnlock() )
			EndIf
		EndIf

		TM0->( dbSkip() )
	End
	
	// TN0 - RISCOS
	NGSX3ORDER("TN0_DEPTO" ,"TN0","TN0_NOMTAR")
	NGSX3ORDER("TN0_DESCDP","TN0","TN0_DEPTO"	)

	// TAF - NIVEL ORGANIZACIONAL
	NGSX3ORDER("TAF_DEPTO" ,"TAF","TAF_NOMAMB")
	NGSX3ORDER("TAF_DESCDP","TAF","TAF_DEPTO"	)
	
	//TI0 - PERMISSÂO DE TRABALHO
	NGSX3ORDER("TI0_DEPTO","TI0","TI0_DESLOC"	)
	NGSX3ORDER("TI0_DESCDP","TI0","TI0_DEPTO"	)

	//TM0 - FICHA MÉDICA
	NGSX3ORDER("TM0_DEPTO","TM0","TM0_COROLH",,.F. )
	NGSX3ORDER("TM0_DESCDP","TM0","TM0_DEPTO"	)
	
	NGSX3ORDER("TMY_NOVDEP","TMY","TMY_NOVTAR")

	NGSX3ORDER("TOB_DEPTO","TOB","TOB_DESCC"	)
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica a se UPDMDT76 está aplicado. 

@author Jackson Machado
@since 02/09/2015
@version MP11
@return lRet 
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
	Local lRet := .T.
	
	If !NGCADICBASE("TI0_PERMIS","A","TI0",.F.)
		lRet := .F.
		NGUpdObserv( STR0075 + " UPDMDT76" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
					 STR0076 + " TRXQOC." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	EndIf

Return lRet