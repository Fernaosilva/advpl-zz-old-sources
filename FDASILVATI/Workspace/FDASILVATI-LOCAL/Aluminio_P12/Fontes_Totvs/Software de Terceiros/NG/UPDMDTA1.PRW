#Include "Protheus.ch"
#Include "UPDMDTCH2.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA1	
UPDATE para adequacao do SIGAMDT para a Arvore Logica.

@return Nil

@sample
U_UPDMDTA1()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDTA1()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDTINIA1() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTINIA1
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fMDTINIA1()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTINIA1()
	nTamCod := TamSX3("TNE_CODAMB")[1]
	nTamNom := TamSX3("TNE_NOME")[1]
	
	aHelp	    := {}
	aSIX      := {}
	aSX2      := {}
	aSX3	    := {}
	aSx3Alter := {}
	aSX7      := {}
	aSX9      := {}
	aSXB      := {}
	
	aAdd( aSX2, {"TAF"} )
	aAdd( aSX2, {"TNX"} )
	aAdd( aSX2, {"TN0"} )
	aAdd( aSX2, {"TN2"} )
	aAdd( aSX2, {"TNE"} )
	aAdd( aSX2, {"TNJ"} )

	//----------------
	// CRIANDO SX3 
	//----------------
	
	//-------------
	// TAF_CODAMB
	//-------------
	
		aAdd(aSIX, {"TAF", "A", "TAF_FILIAL+TAF_INDCON+TAF_CODCON+TAF_MODMNT+TAF_MODMDT+TAF_MODSGA", STR0108,STR0108,STR0108,"S"," " }) //"Filial+Ind Conteudo+Conteudo+Usado MNT+Usado MDT+Usado SGA"
		aAdd(aSIX, {"TAF", "B", "TAF_FILIAL+TAF_CODEST+TAF_CCUSTO+TAF_CODAMB", STR0109,STR0109,STR0109,"S", " " } )//"Filial+Estrutura+Centro de Custo+Código Ambiente"
		aAdd(aSIX, {"TO1", "2", "TO1_FILIAL+TO1_NUMRIS+TO1_LAUDO", STR0110,STR0110,STR0110,"S", " " }) //"Risco + Laudo"
	
		aAdd(aSX3, {"TAF", Nil, "TAF_CODAMB", "C", nTamCod, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;               // Tit. Port., Tit.Esp., Tit.Ing.###"Cód. Amb."
					STR0112, STR0112, STR0112,; // Desc. Port., Desc.Esp., Desc.Ing.###"Código do Ambiente Físico"
					"@!",;                                    // Picture
					"If( !Empty( M->TAF_CODAMB), EXISTCPO( 'TNE', M->TAF_CODAMB, 1 ), .T. )",;   // Valid
					NGMontaUso( { 35 } ),;                    // Usado
					"",;                                      // Relacao
					"TNE", 1, X3_USADO_RESERV, "", "S",;       // F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;                  // Propri, Browse, Visual, Context, Obrigat
					"",;                                      // VldUser
					"", "", "",;                              // Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                      // PictVar, When,Ini BRW, GRP SXG, Folder
					"S", "", "", "", "", ""})                 // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
		aAdd(aSX3, {"TAF", Nil, "TAF_NOMAMB", "C", nTamNom, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0113, STR0113, STR0113,;               // Tit. Port., Tit.Esp., Tit.Ing. ###"Nome Amb."
					STR0114, STR0114, STR0114,;               // Desc. Port., Desc.Esp., Desc.Ing. ###"Nome do  Ambiente Fisico"
					"@!",;                                    // Picture
					"",;                                      // Valid
					NGMontaUso( { 35 } ),;                    // Usado
					"If(INCLUI,'',POSICIONE( 'TNE', 1, xFilial('TNE')+TAF->TAF_CODAMB, 'TNE_NOME' ))",; // Relacao
					"", 1, X3_USADO_RESERV, "", "",;          // F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "V", "",;                  // Propri, Browse, Visual, Context, Obrigat
					"",;                                      // VldUser
					"", "", "",;                              // Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                      // PictVar, When,Ini BRW, GRP SXG, Folder
					"S", "", "", "", "", ""})                 // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
						
	aAdd( aSx3Alter, { "TAF", "TAF_NOMCC" , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'CTT', 1, xFilial( 'CTT' ) + TAF->TAF_CCUSTO, 'CTT_DESC01' ))" } )
	aAdd( aSx3Alter, { "TNX", "TNX_FAMIL" , "X3_WHEN"    , "MDTA125When( 1 )" 																					} )
	aAdd( aSx3Alter, { "TN0", "TN0_CC"    , "X3_WHEN"    , "A180DESTIN() .And. (Type('lTrava902')=='L' .AND. lTrava902)" 					} )
	aAdd( aSx3Alter, { "TN0", "TN0_CODFUN", "X3_WHEN"    , "DTVALIDA .And. (Type('lTrava902') == 'L' .AND. lTrava902)" 						} )
	aAdd( aSx3Alter, { "TN0", "TN0_CODTAR", "X3_WHEN"    , "DTVALIDA .And. (Type('lTrava902') == 'L' .AND. lTrava902)" 						} )
	aAdd( aSx3Alter, { "TN0", "TN0_CODAMB", "X3_WHEN"    , "(Type('lTrava902') == 'L' .AND. lTrava902)"						 						} )
	aAdd( aSx3Alter, { "TN2", "TN2_EXAME" , "X3_VALID"   , "MDTA185Val( 1 )"  } )
	aAdd( aSx3Alter, { "TNJ", "TNJ_CODPLA", "X3_VALID"   , "MDTA650Val( 1 )"  } )
	aAdd( aSx3Alter, { "TNJ", "TNJ_CODPLA", "X3_F3"      , "TAATBI"           } )
	aAdd( aSx3Alter, { "TO9", "TO9_EPC"   , "X3_F3"      , "ST9MDT"           } )
	aAdd( aSx3Alter, { "TO9", "TO9_EPC"   , "X3_VALID"   , "MD265EPC()"       } )
					
	aAdd( aSX7, { "TAF_CODAMB"	, "001", "TNE->TNE_NOME", "TAF_NOMAMB","P","S","TNE",1, "xFilial('TNE')+M->TAF_CODAMB","","S" }	)
					
	aADD( aSX9, { "TNE" , NIL , "TAF" , "TNE_CODAMB" , "TAF_CODAMB" , "S" , "1" , "N" , " " , "S" , "S" } )
	aADD( aSX9, { "SRJ" , NIL , "TAF" , "RJ_FUNCAO"  , "TAF_CODCON" , "S" , "1" , "N" , "TAF_INDCON = '5'" , "S" , "S" } )
	aADD( aSX9, { "TN5" , NIL , "TAF" , "TN5_CODTAR" , "TAF_CODCON" , "S" , "1" , "N" , "TAF_INDCON = '4'" , "S" , "S" } )
	aADD( aSX9, { "TN0" , NIL , "TAF" , "TN0_NUMRIS" , "TAF_CODCON" , "S" , "1" , "1" , "TAF_INDCON = '7'" , "S" , "S" } )
	
	aAdd( aHelp,{ "TAF_CODAMB"	, STR0115 } )	//"Informar código ambiente da estrutura."
	aAdd( aHelp,{ "TAF_NOMAMB"	, STR0116 } )	//"Informar o nome do ambiente da estrutura."
	
	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
	dbSeek( "ST9" )
	While SXB->( !Eof() ) .And. SXB->XB_ALIAS == PADR( "ST9", Len(SXB->XB_ALIAS) )
		If SXB->XB_TIPO <> "3"
			aADD(aSXB,{"ST9MDT",SXB->XB_TIPO,SXB->XB_SEQ,SXB->XB_COLUNA,SXB->XB_DESCRI	,SXB->XB_DESCSPA	,SXB->XB_DESCENG	,SXB->XB_CONTEM	})
		EndIf		
		SXB->( dbSkip() )
	End

Return .T.