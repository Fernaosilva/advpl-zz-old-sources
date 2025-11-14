#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX9
Função de atualização da tabela SX9

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX9()
	
	Local aEstrut   := {}
	Local aSX9      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	Local nTamSeek  := Len( SX9->X9_DOM )

	aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
             	 "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }
             	 
    //
	// Domínio G3A
	//
	aAdd( aSX9, { ;
		'G3A'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G46'																	, ; //X9_CDOM
		'G3A_CODIGO'															, ; //X9_EXPDOM
		'G46_CODTX'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3B
	//
	aAdd( aSX9, { ;
		'G3B'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G3T'																	, ; //X9_CDOM
		'G3B_SIGLA'																, ; //X9_EXPDOM
		'G3T_TERORI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3B'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G45'																	, ; //X9_CDOM
		'G3B_CODIGO'															, ; //X9_EXPDOM
		'G45_AERORI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3C
	//
	aAdd( aSX9, { ;
		'G3C'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3T'																	, ; //X9_CDOM
		'G3C_CODIGO'															, ; //X9_EXPDOM
		'G3T_CLASRV'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3C'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G44'																	, ; //X9_CDOM
		'G3C_CODIGO'															, ; //X9_EXPDOM
		'G44_BASTAR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3C'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G4E'																	, ; //X9_CDOM
		'G3C_CODIGO'															, ; //X9_EXPDOM
		'G4E_BASTAR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3D
	//
	aAdd( aSX9, { ;
		'G3D'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G90'																	, ; //X9_CDOM
		'G3D_CODIGO'															, ; //X9_EXPDOM
		'G90_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'N'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		"#G4D_PROPRI='2'"																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3E
	//
	aAdd( aSX9, { ;
		'G3E'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3F'																	, ; //X9_CDOM
		'G3E_CODIGO'															, ; //X9_EXPDOM
		'G3F_TIPO'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3F
	//
	aAdd( aSX9, { ;
		'G3F'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3G'																	, ; //X9_CDOM
		'G3F_CODCLI+G3F_LOJA+G3F_TIPO'											, ; //X9_EXPDOM
		'G3G_CLIENT+G3G_LOJA+G3G_TIPO'											, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3F'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G85'																	, ; //X9_CDOM
		'G3F_CODCLI'															, ; //X9_EXPDOM
		'G85_TPENT'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'N'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3F'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G67'																	, ; //X9_CDOM
		'G3F_TIPO'																, ; //X9_EXPDOM
		'G67_CODEAD'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3F'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G80'																	, ; //X9_CDOM
		'G3F_TIPO'																, ; //X9_EXPDOM
		'G80_TPENT'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3F'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G81'																	, ; //X9_CDOM
		'G3F_TIPO'																, ; //X9_EXPDOM
		'G81_TPENT'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3G
	//
	aAdd( aSX9, { ;
		'G3G'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G4A'																	, ; //X9_CDOM
		'G3G_ITEM'																, ; //X9_EXPDOM
		'G4A_ITEM'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3G'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G4B'																	, ; //X9_CDOM
		'G3G_ITEM'																, ; //X9_EXPDOM
		'G4B_ITEM'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3G'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G80'																	, ; //X9_CDOM
		'G3G_ITEM'																, ; //X9_EXPDOM
		'G80_ITENT'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'N'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3H
	//
	aAdd( aSX9, { ;
		'G3H'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4M'																	, ; //X9_CDOM
		'G3H_CODAGE'															, ; //X9_EXPDOM
		'G4M_CODPRO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3H'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3I'																	, ; //X9_CDOM
		'G3H_CODAGE'															, ; //X9_EXPDOM
		'G3I_CODAGE'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3H'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G3L'																	, ; //X9_CDOM
		'G3H_CODAGE'															, ; //X9_EXPDOM
		'G3L_CODAGE'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3H'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3R'																	, ; //X9_CDOM
		'G3H_CODAGE'															, ; //X9_EXPDOM
		'G3R_AGRESE'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G3N
	//
	aAdd( aSX9, { ;
		'G3N'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4O'																	, ; //X9_CDOM
		'G3N_CODIGO'															, ; //X9_EXPDOM
		'G4O_FOP'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3N'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G4U'																	, ; //X9_CDOM
		'G3N_CODIGO'															, ; //X9_EXPDOM
		'G4U_FOP'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3N'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3Q'																	, ; //X9_CDOM
		'G3N_CODIGO'															, ; //X9_EXPDOM
		'G3Q_FORMPG'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4F
	//
	aAdd( aSX9, { ;
		'G4F'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G42'																	, ; //X9_CDOM
		'G4F_CODIGO'															, ; //X9_EXPDOM
		'G42_TPVIST'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4G
	//
	aAdd( aSX9, { ;
		'G4G'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G41'																	, ; //X9_CDOM
		'G4G_CODIGO'															, ; //X9_EXPDOM
		'G41_PLSEGU'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4H
	//
	aAdd( aSX9, { ;
		'G4H'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3Y'																	, ; //X9_CDOM
		'G4H_CODIGO'															, ; //X9_EXPDOM
		'G3Y_CODNAV'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4I
	//
	aAdd( aSX9, { ;
		'G4I'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3Y'																	, ; //X9_CDOM
		'G4I_CODIGO'															, ; //X9_EXPDOM
		'G3Y_TPCABI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4J
	//
	aAdd( aSX9, { ;
		'G4J'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3U'																	, ; //X9_CDOM
		'G4J_CODIGO'															, ; //X9_EXPDOM
		'G3U_CODAPO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4K
	//
	aAdd( aSX9, { ;
		'G4K'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3R'																	, ; //X9_CDOM
		'G4K_CODIGO'															, ; //X9_EXPDOM
		'G3R_SISORI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4L
	//
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G4M'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G4M_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G4N'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G4N_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4O'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G4O_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G4P'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G4P_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G64'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G64_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4L'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G67'																	, ; //X9_CDOM
		'G4L_CODIGO'															, ; //X9_EXPDOM
		'G67_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4R
	//
	aAdd( aSX9, { ;
		'G4R'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4S'																	, ; //X9_CDOM
		'G4R_FORNEC+G4R_LOJA'													, ; //X9_EXPDOM
		'G4S_FORNEC+G4S_LOJA'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4R'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G4T'																	, ; //X9_CDOM
		'G4R_FORNEC+G4R_LOJA'													, ; //X9_EXPDOM
		'G4T_FORNEC+G4T_LOJA'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4R'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G4V'																	, ; //X9_CDOM
		'G4R_FORNEC+G4R_LOJA'													, ; //X9_EXPDOM
		'G4V_FORNEC+G4V_LOJA'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4R'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G8L'																	, ; //X9_CDOM
		'G4R_FORNEC+G4R_LOJA'													, ; //X9_EXPDOM
		'G8L_FORNEC+G8L_LOJA'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4S
	//
	aAdd( aSX9, { ;
		'G4S'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3T'																	, ; //X9_CDOM
		'G4S_FORNEC+G4S_LOJA'													, ; //X9_EXPDOM
		'G3T_CODFOR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4S'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G45'																	, ; //X9_CDOM
		'G4S_ABIATA'															, ; //X9_EXPDOM
		'G45_CODCIA'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		"#G45_CODCIA<>'  '"														, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4T
	//
	aAdd( aSX9, { ;
		'G4T'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4U'																	, ; //X9_CDOM
		'G4T_FORNEC+G4T_LOJA+G4T_GRUPO'											, ; //X9_EXPDOM
		'G4U_FORNEC+G4U_LOJA+G4U_CODGRP'										, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G4T'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3R'																	, ; //X9_CDOM
		'G4T_FORNEC+G4T_LOJA'													, ; //X9_EXPDOM
		'G3R_FORNEC+G3R_LOJA'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4Y
	//
	aAdd( aSX9, { ;
		'G4Y'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G4Y_CODIGO'															, ; //X9_EXPDOM
		'G3V_CATAUT'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G4Z
	//
	aAdd( aSX9, { ;
		'G4Z'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G4Z_CODIGO'															, ; //X9_EXPDOM
		'G3V_TPAUT'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G50
	//
	aAdd( aSX9, { ;
		'G50'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G50_CODIGO'															, ; //X9_EXPDOM
		'G3V_TRADIR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G51
	//
	aAdd( aSX9, { ;
		'G51'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G51_CODIGO'															, ; //X9_EXPDOM
		'G3V_COMBAR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G5M
	//
	aAdd( aSX9, { ;
		'G5M'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G5N'																	, ; //X9_CDOM
		'G5M_CODIGO'															, ; //X9_EXPDOM
		'G5N_CODIGO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
		
	//
	// Domínio G5O
	//
	aAdd( aSX9, { ;
		'G5O'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G5X'																	, ; //X9_CDOM
		'G5O_CODIGO'															, ; //X9_EXPDOM
		'G5X_ASSIST'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5O'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G60'																	, ; //X9_CDOM
		'G5O_CODIGO'															, ; //X9_EXPDOM
		'G60_ASSIST'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5O'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G61'																	, ; //X9_CDOM
		'G5O_CODIGO'															, ; //X9_EXPDOM
		'G61_ASSIST'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5O'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3Q'																	, ; //X9_CDOM
		'G5O_CODIGO'															, ; //X9_EXPDOM
		'G3Q_TPEMIS'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G5Q
	//
	aAdd( aSX9, { ;
		'G5Q'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G48'																	, ; //X9_CDOM
		'G5Q_CODIGO'															, ; //X9_EXPDOM
		'G48_MOTINT'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G5R
	//
	aAdd( aSX9, { ;
		'G5R'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G49'																	, ; //X9_CDOM
		'G5R_CODIGO'															, ; //X9_EXPDOM
		'G49_CODIMP'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G5S
	//
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'007'																	, ; //X9_IDENT
		'G3B'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3B_CODMUN'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'005'																	, ; //X9_IDENT
		'G3M'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3M_CODMUN'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'006'																	, ; //X9_IDENT
		'G4P'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G4P_MUNIC'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G4V'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G4V_MUNIC'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G8M'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G8M_CIDINI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G8N'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G8N_CIDTRC'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3V_CIDRET'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G3W'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3W_CIDEMB'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'012'																	, ; //X9_IDENT
		'G3X'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3X_CIDEMB'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'006'																	, ; //X9_IDENT
		'G3Y'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3Y_CIDPRI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'008'																	, ; //X9_IDENT
		'G3Z'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G3Z_CIDPRI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'010'																	, ; //X9_IDENT
		'G40'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G40_CIDPRI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5S'																	, ; //X9_DOM
		'014'																	, ; //X9_IDENT
		'G43'																	, ; //X9_CDOM
		'G5S_CODIGO'															, ; //X9_EXPDOM
		'G43_CIDEMB'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G5T
	//
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'005'																	, ; //X9_IDENT
		'G3Q'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G3Q_MOEDCL'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'006'																	, ; //X9_IDENT
		'G3R'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G3R_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'009'																	, ; //X9_IDENT
		'G44'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G44_MOEDFO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G45'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G45_MOEDTC'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G46'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G46_MOEDFO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'004'																	, ; //X9_IDENT
		'G47'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G47_MOEDFO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'007'																	, ; //X9_IDENT
		'G48'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G48_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'010'																	, ; //X9_IDENT
		'G4D'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G4D_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'012'																	, ; //X9_IDENT
		'G4E'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G4E_MOEDFO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'015'																	, ; //X9_IDENT
		'G8G'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G8G_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'N'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'013'																	, ; //X9_IDENT
		'G8T'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G8T_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'014'																	, ; //X9_IDENT
		'G90'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G90_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'N'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G5T'																	, ; //X9_DOM
		'016'																	, ; //X9_IDENT
		'G9L'																	, ; //X9_CDOM
		'G5T_CODIGO'															, ; //X9_EXPDOM
		'G9L_MOEDA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'N'																		, ; //X9_USEFIL
		'N'																		, ; //X9_VINFIL
		'N'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8B
	//
	aAdd( aSX9, { ;
		'G8B'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4W'																	, ; //X9_CDOM
		'G8B_CODIGO'															, ; //X9_EXPDOM
		'G4W_CLASSI'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8B'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G6A'																	, ; //X9_CDOM
		'G8B_CODIGO'															, ; //X9_EXPDOM
		'G6A_CDCLAS'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8B'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G5V'																	, ; //X9_CDOM
		'G8B_CODIGO'															, ; //X9_EXPDOM
		'G5V_TPFEE'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8M
	//
	aAdd( aSX9, { ;
		'G8M'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G8N'																	, ; //X9_CDOM
		'G8M_CODIGO'															, ; //X9_EXPDOM
		'G8N_CODLIN'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8M'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3W'																	, ; //X9_CDOM
		'G8M_CODIGO'															, ; //X9_EXPDOM
		'G3W_LINHA'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8N
	//
	aAdd( aSX9, { ;
		'G8N'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3W'																	, ; //X9_CDOM
		'G8N_CODIGO'															, ; //X9_EXPDOM
		'G3W_TRECHO'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8O
	//
	aAdd( aSX9, { ;
		'G8O'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G8L'																	, ; //X9_CDOM
		'G8O_CODIGO'															, ; //X9_EXPDOM
		'G8L_CODSIS'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'1'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8O'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G3U'																	, ; //X9_CDOM
		'G8O_CODIGO'															, ; //X9_EXPDOM
		'G3U_BROKER'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8O'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3V'																	, ; //X9_CDOM
		'G8O_CODIGO'															, ; //X9_EXPDOM
		'G3V_BROKER'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8P
	//
	aAdd( aSX9, { ;
		'G8P'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G4E'																	, ; //X9_CDOM
		'G8P_CODIGO'															, ; //X9_EXPDOM
		'G4E_MOTREE'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	//
	// Domínio G8Q
	//
	aAdd( aSX9, { ;
		'G8Q'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G3D'																	, ; //X9_CDOM
		'G8Q_CODIGO'															, ; //X9_EXPDOM
		'G3D_TIPO'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8Q'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G3J'																	, ; //X9_CDOM
		'G8Q_CODIGO'															, ; //X9_EXPDOM
		'G3J_TIPO'																, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G8Q'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G8R'																	, ; //X9_CDOM
		'G8Q_CODIGO'															, ; //X9_EXPDOM
		'G8R_CODCLS'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
		
	//
	// Domínio G3M
	//
	aAdd( aSX9, { ;
		'G3M'																	, ; //X9_DOM
		'003'																	, ; //X9_IDENT
		'G4M'																	, ; //X9_CDOM
		'G3M_CODIGO+G3M_FILIAL'													, ; //X9_EXPDOM
		'G4M_CODPOS+G4M_FILPOS'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3M'																	, ; //X9_DOM
		'002'																	, ; //X9_IDENT
		'G3I'																	, ; //X9_CDOM
		'G3M_CODIGO+G3M_FILIAL'													, ; //X9_EXPDOM
		'G3I_POSTO+G3I_FILPST'													, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		'S'																		, ; //X9_USEFIL
		'S'																		, ; //X9_VINFIL
		'S'																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	aAdd( aSX9, { ;
		'G3M'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'G3R'																	, ; //X9_CDOM
		'G3M_CODIGO'															, ; //X9_EXPDOM
		'G3R_POSTOR'															, ; //X9_EXPCDOM
		'S'																		, ; //X9_PROPRI
		'1'																		, ; //X9_LIGDOM
		'N'																		, ; //X9_LIGCDOM
		''																		, ; //X9_CONDSQL
		''																		, ; //X9_USEFIL
		''																		, ; //X9_VINFIL
		''																		, ; //X9_CHVFOR
		'S'																		} ) //X9_ENABLE
	
	// Atualizando dicionário	
	dbSelectArea( "SX9" )
	dbSetOrder( 2 )
	
	// Apagando relacionamento incorretos
	If SX9->(DbSeek("G3Q" + "G3K"))
		If SX9->(RecLock("SX9",.F.))
			SX9->(dbDelete())
			SX9->(MsUnlock())
		EndIf
	Endif
	
	// Atualizando dicionário	
	For nI := 1 To Len( aSX9 )
	
		If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )
	
			If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			
				cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
			
			EndIf
	
			RecLock( "SX9", .T. )
			
			For nJ := 1 To Len( aSX9[nI] )
			
				If FieldPos( aEstrut[nJ] ) > 0
			
					FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			
				EndIf
			
			Next nJ
			
			DBCommit()
			MsUnLock()

		EndIf
	
	Next nI
	
	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSX9,0)
	
	aEstrut := NIL
	aSX9	:= NIL
	
Return NIL