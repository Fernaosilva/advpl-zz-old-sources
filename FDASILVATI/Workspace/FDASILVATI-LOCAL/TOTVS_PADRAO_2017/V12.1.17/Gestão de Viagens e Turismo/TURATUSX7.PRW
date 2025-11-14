#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX7
Função de atualização da tabela SX7

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX7()

	Local aEstrut   := {}
	Local aAreaSX3  := SX3->( GetArea() )
	Local aSX7      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	Local nTamSeek  := Len( SX7->X7_CAMPO )
	
	aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }
             
	//
	//G3B_CODMUN
	//
	aAdd( aSX7, { ;
		'G3B_CODMUN'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G5S->G5S_CIDADE'														, ; //X7_REGRA
		'G3B_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G5S'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G5S')+FwFldGet('G3B_CODMUN')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3B_EST
	//
	aAdd( aSX7, { ;
		'G3B_EST'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SX5', 1, xFilial('SX5')+'12'+FWFldGet('G3B_EST'), 'X5_DESCRI')"	, ; //X7_REGRA
		'G3B_ESTADO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SX5'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SX5')+'12'+FwFldGet('G3B_EST')"								, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3B_PAIS
	//
	aAdd( aSX7, { ;
		'G3B_PAIS'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SYA', 1, xFilial('SYA')+FWFldGet('G3B_PAIS'), 'YA_DESCR')"		, ; //X7_REGRA
		'G3B_PAISDE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SYA'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SYA')+FwFldGet('G3B_PAIS')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3C_LJFOR
	//
	aAdd( aSX7, { ;
		'G3C_LJFOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SA2', 1, xFilial('SA2')+FWFldGet('G3C_CODFOR')+FWFldGet('G3C_LJFOR'), 'A2_NOME')", ; //X7_REGRA
		'G3C_FORNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3D_CODBAN
	//
	aAdd( aSX7, { ;
		'G3D_CODBAN'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SX5', 1, xFilial('SX5')+'L9'+FwFldGet('G3D_CODBAN'), 'X5_DESCRI')", ; //X7_REGRA
		'G3D_BAND'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3D_CODGRP
	//
	aAdd( aSX7, { ;
		'G3D_CODGRP'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SBM', 1, xFilial('SBM')+FWFldGet('G3D_CODGRP'), 'BM_DESC')"		, ; //X7_REGRA
		'G3D_NOMGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3D_CONC
	//
	aAdd( aSX7, { ;
		'G3D_CONC'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G3D_DCONC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"M->G3D_CONC  == '2'"													} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G3D_CONC'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G3D_PCONC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"M->G3D_CONC  == '2'"													} ) //X7_CONDIC
	
	//
	//G3D_LJFOR
	//
	aAdd( aSX7, { ;
		'G3D_LJFOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SA2', 1, xFilial('SA2')+FWFLDGET('G3D_CODFOR')+FWFLDGET('G3D_LJFOR'), 'A2_NOME')", ; //X7_REGRA
		'G3D_FORNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3D_MVALID
	//
	aAdd( aSX7, { ;
		'G3D_MVALID'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G3D_AVALID'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'!EMPTY(M->G3D_AVALID)'													} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G3D_MVALID'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"FWFldPut('G3D_MVALID',StrZero(Val(M->G3D_MVALID),2))"					, ; //X7_REGRA
		'G3D_MVALID'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'!EMPTY(M->G3D_MVALID)'													} ) //X7_CONDIC
	
	//
	//G3D_NCARD
	//
	aAdd( aSX7, { ;
		'G3D_NCARD'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'RIGHT(Alltrim(FwFldGet("G3D_NCARD")),4 )'								, ; //X7_REGRA
		'G3D_NRESU'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3D_TIPO
	//
	aAdd( aSX7, { ;
		'G3D_TIPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("G8Q", 1, xFilial("G8Q")+FWFldGet("G3D_TIPO"), "G8Q_DESCR")'		, ; //X7_REGRA
		'G3D_DESCTP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3F_LOJA
	//
	aAdd( aSX7, { ;
		'G3F_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SA1", 1, xFilial("SA1")+FWFldGet("G3F_CODCLI")+FWFldGet("G3F_LOJA"), "A1_NOME")', ; //X7_REGRA
		'G3F_CLIENT'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3F_TIPO
	//
	aAdd( aSX7, { ;
		'G3F_TIPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("G3E", 1, xFilial("G3E")+FWFldGet("G3F_TIPO"), "G3E_DESCR")'		, ; //X7_REGRA
		'G3F_DESCR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3I_FILPST
	//
	aAdd( aSX7, { ;
		'G3I_FILPST'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("G3M", 1, FWFldGet("G3I_FILPST")+FWFldGet("G3I_POSTO"), "G3M_DESCR")', ; //X7_REGRA
		'G3I_DESCPO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3I_POSTO
	//
	aAdd( aSX7, { ;
		'G3I_POSTO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("G3M", 1, FWFldGet("G3I_FILPST")+FWFldGet("G3I_POSTO"), "G3M_DESCR")', ; //X7_REGRA
		'G3I_DESCPO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_CODBAN
	//
	aAdd( aSX7, { ;
		'G3J_CODBAN'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SX5', 1, xFilial('SX5')+'L9'+ FWFldGet('G3J_CODBAN'), 'X5_DESCRI')", ; //X7_REGRA
		'G3J_BAND'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_CODGRP
	//
	aAdd( aSX7, { ;
		'G3J_CODGRP'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SBM",1,xFilial("SBM")+FWFldGet("G3J_CODGRP"), "BM_DESC")'		, ; //X7_REGRA
		'G3J_NOMGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_LJFOR
	//
	aAdd( aSX7, { ;
		'G3J_LJFOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SA2",1,xFilial("SA2")+FWFldGet("G3J_CODFOR")+FWFldGet("G3J_LJFOR"),"A2_NOME")', ; //X7_REGRA
		'G3J_FORNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_LOJA
	//
	aAdd( aSX7, { ;
		'G3J_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SA1",1,xFilial("SA1")+FWFldGet("G3J_CODCLI")+FWFldGet("G3J_LOJA"),"A1_NOME")', ; //X7_REGRA
		'G3J_CLIENT'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_MVALID
	//
	aAdd( aSX7, { ;
		'G3J_MVALID'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"FWFldPut('G3J_MVALID',StrZero(Val(M->G3J_MVALID),2))"					, ; //X7_REGRA
		'G3J_MVALID'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'!EMPTY(M->G3J_MVALID)'													} ) //X7_CONDIC
	
	//
	//G3J_NCARD
	//
	aAdd( aSX7, { ;
		'G3J_NCARD'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Right( ALLTRIM( M->G3J_NCARD ), 4 )'									, ; //X7_REGRA
		'G3J_NRESU'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3J_TIPO
	//
	aAdd( aSX7, { ;
		'G3J_TIPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('G8Q', 1, xFilial('G8Q')+FWFldGet('G3J_TIPO'), 'G8Q_DESCR')"		, ; //X7_REGRA
		'G3J_DESCTP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3L_UNIDAD
	//
	aAdd( aSX7, { ;
		'G3L_UNIDAD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("ADK",1,xFilial("ADK")+FWFldGet("G3L_UNIDAD"), "ADK_NOME")'		, ; //X7_REGRA
		'G3L_NOMUNI'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_CONDCP
	//
	aAdd( aSX7, { ;
		'G3O_CONDCP'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'POSICIONE("SE4",1, xFilial("SE4")  + FwFldGet("G3O_CONDCP"), "E4_DESCRI" )', ; //X7_REGRA
		'G3O_DSCCP'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_CONDCR
	//
	aAdd( aSX7, { ;
		'G3O_CONDCR'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'POSICIONE("SE4",1,xFilial("SE4")+FwFldGet("G3O_CONDCR"),"E4_DESCRI")'		, ; //X7_REGRA
		'G3O_DSCCR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_NATCP
	//
	aAdd( aSX7, { ;
		'G3O_NATCP'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'POSICIONE("SED",1,xFilial("SED")+FwFldGet("G3O_NATCP"),"ED_DESCRIC")'		, ; //X7_REGRA
		'G3O_DSCNP'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_NATCR
	//
	aAdd( aSX7, { ;
		'G3O_NATCR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'POSICIONE("SED",1,xFilial("SED")+FwFldGet("G3O_NATCR"),"ED_DESCRIC")'		, ; //X7_REGRA
		'G3O_DSCNR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_ORICP
	//
	aAdd( aSX7, { ;
		'G3O_ORICP'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA011CLR()'															, ; //X7_REGRA
		'G3O_ORICP'																, ; //X7_CDOMIN
		'E'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_ORICR
	//
	aAdd( aSX7, { ;
		'G3O_ORICR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA011CLR()'															, ; //X7_REGRA
		'G3O_CONDCR'															, ; //X7_CDOMIN
		'E'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3O_TIPO
	//
	aAdd( aSX7, { ;
		'G3O_TIPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA011CLR()'															, ; //X7_REGRA
		'G3O_ORICR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4G_FORNEC
	//
	aAdd( aSX7, { ;
		'G4G_FORNEC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4G_NOMFOR'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SA2')+FWFLDGET('G4G_FORNEC')+FWFLDGET('G4G_LOJA')"			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4G_LOJA
	//
	aAdd( aSX7, { ;
		'G4G_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4G_NOMFOR'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SA2')+FWFLDGET('G4G_FORNEC')+FWFLDGET('G4G_LOJA')"			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4H_FORNEC
	//
	aAdd( aSX7, { ;
		'G4H_FORNEC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4H_NOMFOR'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SA2')+FWFLDGET('G4H_FORNEC')+FWFLDGET('G4H_LOJA')"			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4H_LOJA
	//
	aAdd( aSX7, { ;
		'G4H_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4H_NOMFOR'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SA2')+FWFLDGET('G4H_FORNEC')+FWFLDGET('G4H_LOJA')"			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4L_CLIENT
	//
	aAdd( aSX7, { ;
		'G4L_CLIENT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G4L_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA1'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SA1")+FWFLDGET("G4L_CLIENT")+FWFLDGET("G4L_LOJA")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4L_LOJA
	//
	aAdd( aSX7, { ;
		'G4L_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G4L_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA1'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SA1")+FWFLDGET("G4L_CLIENT")+FWFLDGET("G4L_LOJA")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4M_CODPOS
	//
	aAdd( aSX7, { ;
		'G4M_CODPOS'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G3M->G3M_DESCR'														, ; //X7_REGRA
		'G4M_NOMPOS'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3M'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"FWFLDGET('G4M_FILPOS')+FWFLDGET('G4M_CODPOS')"							, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4M_CODPRO
	//
	aAdd( aSX7, { ;
		'G4M_CODPRO'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G3H->G3H_NOMEAG'														, ; //X7_REGRA
		'G4M_NOMPRO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3H'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3H')+FWFLDGET('G4M_CODPRO')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4M_FILPOS
	//
	aAdd( aSX7, { ;
		'G4M_FILPOS'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G3M->G3M_DESCR'														, ; //X7_REGRA
		'G4M_NOMPOS'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3M'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"FWFLDGET('G4M_FILPOS')+FWFLDGET('G4M_CODPOS')"							, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4M_UNINEG
	//
	aAdd( aSX7, { ;
		'G4M_UNINEG'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'ADK->ADK_NOME'															, ; //X7_REGRA
		'G4M_NOMUNG'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'ADK'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('ADK')+FWFLDGET('G4M_UNINEG')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4N_GRUPO
	//
	aAdd( aSX7, { ;
		'G4N_GRUPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA018LDFOP(FWFLDGET('G4N_GRUPO '))"									, ; //X7_REGRA
		'G4N_GRUPO'																, ; //X7_CDOMIN
		'E'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4N_GRUPO'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'SBM->BM_DESC'															, ; //X7_REGRA
		'G4N_DESC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SBM'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SBM")+FWFLDGET("G4N_GRUPO")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4O_FOP
	//
	aAdd( aSX7, { ;
		'G4O_FOP'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G3N->G3N_DESCR'														, ; //X7_REGRA
		'G4O_DSCFOP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3N'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3N')+FWFLDGET('G4O_FOP')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4P_MUNIC
	//
	aAdd( aSX7, { ;
		'G4P_MUNIC'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G5S->G5S_CIDADE'														, ; //X7_REGRA
		'G4P_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G5S'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G5S')+FwFldGet('G4P_MUNIC')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4P_PAIS
	//
	aAdd( aSX7, { ;
		'G4P_PAIS'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SYA->YA_DESCR'															, ; //X7_REGRA
		'G4P_NMPAIS'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SYA'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SYA")+FWFLDGET("G4P_PAIS")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4P_UF
	//
	aAdd( aSX7, { ;
		'G4P_UF'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SX5->X5_DESCRI'														, ; //X7_REGRA
		'G4P_NOMUF'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SX5'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SX5") + "12" + FWFLDGET("G4P_UF")'							, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4P_UF'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'CriaVar("G4P_MUNIC",.F.)'												, ; //X7_REGRA
		'G4P_MUNIC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4P_UF'																, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'CriaVar("G4P_NOMMUN",.F.)'												, ; //X7_REGRA
		'G4P_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4Q_CAMPO
	//
	aAdd( aSX7, { ;
		'G4Q_CAMPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TRX3TitDsc( FwFldGet("G4Q_CAMPO") , 1)'								, ; //X7_REGRA
		'G4Q_TITULO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4Q_CAMPO'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'TRX3TitDsc( FwFldGet("G4Q_CAMPO") , 2)'								, ; //X7_REGRA
		'G4Q_DESCR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4R_FORNEC
	//
	aAdd( aSX7, { ;
		'G4R_FORNEC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4R_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SA2")+FWFLDGET("G4R_FORNEC")+FWFLDGET("G4R_LOJA")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4R_LOJA
	//
	aAdd( aSX7, { ;
		'G4R_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G4R_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SA2")+FWFLDGET("G4R_FORNEC")+FWFLDGET("G4R_LOJA")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4S_REPCOD
	//
	aAdd( aSX7, { ;
		'G4S_REPCOD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'ALLTRIM(POSICIONE("SA2",1,XFILIAL("SA2")+M->G4S_REPCOD+M->G4S_REPLOJ,"A2_NOME"))', ; //X7_REGRA
		'G4S_REPNOM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4S_REPLOJ
	//
	aAdd( aSX7, { ;
		'G4S_REPLOJ'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'ALLTRIM(POSICIONE("SA2",1,XFILIAL("SA2")+M->G4S_REPCOD+M->G4S_REPLOJ,"A2_NOME"))', ; //X7_REGRA
		'G4S_REPNOM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4S_REPORT
	//
	aAdd( aSX7, { ;
		'G4S_REPORT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'""'																	, ; //X7_REGRA
		'G4S_REPCOD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4S_REPORT'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'""'																	, ; //X7_REGRA
		'G4S_REPLOJ'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4S_REPORT'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'""'																	, ; //X7_REGRA
		'G4S_REPNOM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4T_GRUPO
	//
	aAdd( aSX7, { ;
		'G4T_GRUPO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SBM->BM_DESC'															, ; //X7_REGRA
		'G4T_DESC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SBM'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SBM")+FWFLDGET("G4T_GRUPO")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4T_GRUPO'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA019LDFOP(FWFLDGET('G4T_GRUPO'))"										, ; //X7_REGRA
		'G4T_GRUPO'																, ; //X7_CDOMIN
		'E'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4U_FOP
	//
	aAdd( aSX7, { ;
		'G4U_FOP'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G3N->G3N_DESCR'														, ; //X7_REGRA
		'G4U_DSCFOP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3N'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("G3N")+FWFLDGET("G4U_FOP")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4V_MUNIC
	//
	aAdd( aSX7, { ;
		'G4V_MUNIC'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G5S->G5S_CIDADE'														, ; //X7_REGRA
		'G4V_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G5S'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G5S')+FwFldGet('G4V_MUNIC')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4V_PAIS
	//
	aAdd( aSX7, { ;
		'G4V_PAIS'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SYA->YA_DESCR'															, ; //X7_REGRA
		'G4V_NMPAIS'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SYA'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'XFILIAL("SYA")+FWFLDGET("G4V_PAIS")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G4V_UF
	//
	aAdd( aSX7, { ;
		'G4V_UF'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SX5->X5_DESCRI'														, ; //X7_REGRA
		'G4V_NOMUF'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SX5'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"XFILIAL('SX5') + '12' + FWFLDGET('G4V_UF')"							, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4V_UF'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"CriaVar('G4V_MUNIC',.F.)"												, ; //X7_REGRA
		'G4V_MUNIC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G4V_UF'																, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		"CriaVar('G4V_NOMMUN',.F.)"												, ; //X7_REGRA
		'G4V_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G5M_GRPPRD
	//
	aAdd( aSX7, { ;
		'G5M_GRPPRD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SBM->BM_DESC'															, ; //X7_REGRA
		'G5M_NOMGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SBM'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SBM")+FwFldGet("G5M_GRPPRD")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G5M_PORPRD
	//
	aAdd( aSX7, { ;
		'G5M_PORPRD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"IF(M->G5M_PORPRD # '1','',M->G5M_GRPPRD)"								, ; //X7_REGRA
		'G5M_GRPPRD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G5M_PORPRD'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"IF(M->G5M_PORPRD # '1','',M->G5M_NOMGRP)"								, ; //X7_REGRA
		'G5M_NOMGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G5N_FORNEC
	//
	aAdd( aSX7, { ;
		'G5N_FORNEC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G5N_LOJA'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G5N_FORNEC'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G5N_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G5N_LOJA
	//
	aAdd( aSX7, { ;
		'G5N_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G5N_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SA2")+FwFldGet("G5N_FORNEC")+If(Empty(FwFldGet("G5N_LOJA")),"",FwFldGet("G5N_LOJA"))', ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G5N_LOJA'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"''"																	, ; //X7_REGRA
		'G5N_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"Empty(FwFldGet('G5N_LOJA') )"											} ) //X7_CONDIC
	
	//
	//G5S_PAIS
	//
	aAdd( aSX7, { ;
		'G5S_PAIS'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SYA", 1, xFilial("SYA")+FWFldGet("G5S_PAIS"), "YA_DESCR")'		, ; //X7_REGRA
		'G5S_PAISDE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		'SYA'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SYA")+FwFldGet("G5S_PAIS")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G5S_SIGLA
	//
	aAdd( aSX7, { ;
		'G5S_SIGLA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"POSICIONE('SX5',1,XFILIAL('SX5')+'12'+FwFldGet('G5S_SIGLA'),'X5_DESCRI')", ; //X7_REGRA
		'G5S_ESTADO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6C_CODCLI
	//
	aAdd( aSX7, { ;
		'G6C_CODCLI'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G6C_DSCPFC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		'xFilial("SA1")+FwFldGet("G6C_CODCLI")+FwFldGet("G6C_LOJCLI")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6C_CODPFC
	//
	aAdd( aSX7, { ;
		'G6C_CODPFC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G63->G63_DESC'															, ; //X7_REGRA
		'G6C_DSCPFC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		'xFilial("G63")+FwFldGet("G6C_CODPFC")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6C_CODPFC'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'G63->G63_TIPO'															, ; //X7_REGRA
		'G6C_DSCPFC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		'xFilial("G63")+FwFldGet("G6C_CODPFC")'									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6C_LOJCLI
	//
	aAdd( aSX7, { ;
		'G6C_LOJCLI'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G6C_DSCPFC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA1'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SA1")+FwFldGet("G6C_CODCLI")+FwFldGet("G6C_LOJCLI")'			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6H_ANO
	//
	aAdd( aSX7, { ;
		'G6H_ANO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'StrZero(Val(FWFldGet("G6H_MES")),2)'									, ; //X7_REGRA
		'G6H_MES'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6H_LOJA
	//
	aAdd( aSX7, { ;
		'G6H_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA2->A2_NATUREZ'														, ; //X7_REGRA
		'G6H_NATUR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SA2") + FwFldGet( "G6H_FORNEC" ) + FwFldGet( "G6H_LOJA" )'	, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6H_PERCID
	//
	aAdd( aSX7, { ;
		'G6H_PERCID'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Space(1)'																, ; //X7_REGRA
		'G6H_PERIOD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6I_TAXADU
	//
	aAdd( aSX7, { ;
		'G6I_TAXADU'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"IIF(FWFLDGET('G6H_LAYOUT')<>'6' .Or. M->G6I_TIPOIT $ '12',M->G6I_VLRLIQ,M->G6I_VLRLIQ+M->G6I_TAXADU)", ; //X7_REGRA
		'G6I_LIQCAL'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6I_TIPOIT
	//
	aAdd( aSX7, { ;
		'G6I_TIPOIT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"IIF(FWFLDGET('G6H_LAYOUT')<>'6' .Or. M->G6I_TIPOIT $ '12',M->G6I_VLRLIQ,M->G6I_VLRLIQ+M->G6I_TAXADU)", ; //X7_REGRA
		'G6I_LIQCAL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6I_VLRLIQ
	//
	aAdd( aSX7, { ;
		'G6I_VLRLIQ'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"IIF(FWFLDGET('G6H_LAYOUT')<>'6' .Or. M->G6I_TIPOIT $ '12',M->G6I_VLRLIQ,M->G6I_VLRLIQ+M->G6I_TAXADU)", ; //X7_REGRA
		'G6I_LIQCAL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8M_CIDFIM
	//
	aAdd( aSX7, { ;
		'G8M_CIDFIM'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('G5S', 1, xFilial('G5S')+FWFldGet('G8M_CIDFIM'), 'G5S_CIDADE')"	, ; //X7_REGRA
		'G8M_CIDFNM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8M_CIDINI
	//
	aAdd( aSX7, { ;
		'G8M_CIDINI'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('G5S', 1, xFilial('G5S')+FWFldGet('G8M_CIDINI'), 'G5S_CIDADE')"	, ; //X7_REGRA
		'G8M_CIDINM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8M_LJFOR
	//
	aAdd( aSX7, { ;
		'G8M_LJFOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SA2', 1, xFilial('SA2')+FWFldGet('G8M_CODFOR')+ FWFldGet('G8M_LJFOR'), 'A2_NOME')", ; //X7_REGRA
		'G8M_FORNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8N_CIDTRC
	//
	aAdd( aSX7, { ;
		'G8N_CIDTRC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('G5S', 1, xFilial('G5S')+FWFldGet('G8N_CIDTRC'), 'G5S_CIDADE')"	, ; //X7_REGRA
		'G8N_CIDTNM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8R_CODGRP
	//
	aAdd( aSX7, { ;
		'G8R_CODGRP'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"Posicione('SBM', 1, xFilial('SBM')+FWFldGet('G8R_CODGRP'), 'BM_DESC')"		, ; //X7_REGRA
		'G8R_NOMGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
		
	//
	//G3M_CODMUN
	//
	aAdd( aSX7, { ;
		'G3M_CODMUN'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'G5S->G5S_CIDADE'														, ; //X7_REGRA
		'G3M_NOMMUN'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G5S'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G5S')+FwFldGet('G3M_CODMUN')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G3M_EST
	//
	aAdd( aSX7, { ;
		'G3M_EST'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SX5", 1, xFilial("SX5")+"12"+FWFldGet("G3M_EST"), "X5_DESCRI")'	, ; //X7_REGRA
		'G3M_ESTADO'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6A_CDCLAS
	//
	aAdd( aSX7, { ;
		'G6A_CDCLAS'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("G8B", 1 , xFilial("G8B") + FwFldGet("G6A_CDCLAS"), "G8B_DESCRI")', ; //X7_REGRA
		'G6A_CLASS'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6A_CODCO
	//
	aAdd( aSX7, { ;
		'G6A_CODCO'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("AK5",1,xFilial("AK5")+FWFldGet("G6A_CODCO"),"AK5_DESCRI")'		, ; //X7_REGRA
		'G6A_DSCCO'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6A_CODPRD
	//
	aAdd( aSX7, { ;
		'G6A_CODPRD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SB1",1,xFilial("SB1")+FWFldGet("G6A_CODPRD"),"B1_DESC")'	, ; //X7_REGRA
		'G6A_DSCPRD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6A_CODPRD'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'Posicione("SB1",1,xFilial("SB1")+FWFldGet("G6A_CODPRD"),"B1_TS")'		, ; //X7_REGRA
		'G6A_PRDTS'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6B_CODGRP
	//
	aAdd( aSX7, { ;
		'G6B_CODGRP'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SBM", 1, xFilial("SBM")+FWFldGet("G6B_CODGRP"),"BM_DESC")'		, ; //X7_REGRA
		'G6B_DSCGRP'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6B_CODNAT
	//
	aAdd( aSX7, { ;
		'G6B_CODNAT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SED",1,xFilial("SED")+FWFldGet("G6B_CODNAT"),"ED_DESCRIC")'		, ; //X7_REGRA
		'G6B_DSCNAT'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6B_CODTS
	//
	aAdd( aSX7, { ;
		'G6B_CODTS'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'Posicione("SF4",1,xFilial("SF4")+FWFldGet("G6B_CODTS"),"F4_TEXTO")'	, ; //X7_REGRA
		'G6B_DSCTS'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G6L_TOTACD
	//
	aAdd( aSX7, { ;
		'G6L_TOTACD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6L_TOTACD')"												, ; //X7_REGRA
		'G6L_TOTACD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6L_TOTPRD
	//
	aAdd( aSX7, { ;
		'G6L_TOTPRD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6L_TOTPRD')"												, ; //X7_REGRA
		'G6L_TOTPRD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_PERCTX
	//
	aAdd( aSX7, { ;
		'G6M_PERCTX'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6M_PERCTX")'												, ; //X7_REGRA
		'G6M_PERCTX'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6M_PERCTX'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_PERCTX')"												, ; //X7_REGRA
		'G6M_PERCTX'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_PERDES
	//
	aAdd( aSX7, { ;
		'G6M_PERDES'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6M_PERDES")'												, ; //X7_REGRA
		'G6M_PERDES'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6M_PERDES'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_PERDES')"												, ; //X7_REGRA
		'G6M_PERDES'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_TOTAL
	//
	aAdd( aSX7, { ;
		'G6M_TOTAL'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_TOTAL')"												, ; //X7_REGRA
		'G6M_TOTAL'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_VLACD
	//
	aAdd( aSX7, { ;
		'G6M_VLACD'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6M_VLACD")'												, ; //X7_REGRA
		'G6M_VLACD'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6M_VLACD'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_VLACD')"												, ; //X7_REGRA
		'G6M_VLACD'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_VLDESC
	//
	aAdd( aSX7, { ;
		'G6M_VLDESC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6M_VLDESC")'												, ; //X7_REGRA
		'G6M_VLDESC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6M_VLDESC'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_VLDESC')"												, ; //X7_REGRA
		'G6M_VLDESC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6M_VLTXAD
	//
	aAdd( aSX7, { ;
		'G6M_VLTXAD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6M_VLTXAD")'												, ; //X7_REGRA
		'G6M_VLTXAD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6M_VLTXAD'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6M_VLTXAD')"												, ; //X7_REGRA
		'G6M_VLTXAD'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6N_OK
	//
	aAdd( aSX7, { ;
		'G6N_OK'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043Mark()'															, ; //X7_REGRA
		'G6N_OK'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6N_OK'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6N_OK')"													, ; //X7_REGRA
		'G6N_OK'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig("TURA040")'												} ) //X7_CONDIC
	
	//
	//G6N_SEQIV
	//
	aAdd( aSX7, { ;
		'G6N_SEQIV'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6N_SEQIV')"												, ; //X7_REGRA
		'G6N_SEQIV'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6N_VALMAX
	//
	aAdd( aSX7, { ;
		'G6N_VALMAX'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6N_VALMAX')"												, ; //X7_REGRA
		'G6N_VALMAX'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6N_VALOR
	//
	aAdd( aSX7, { ;
		'G6N_VALOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6N_VALOR')"												, ; //X7_REGRA
		'G6N_VALOR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6O_BASAPU
	//
	aAdd( aSX7, { ;
		'G6O_BASAPU'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_BASAPU')"												, ; //X7_REGRA
		'G6O_BASAPU'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_CODREV
	//
	aAdd( aSX7, { ;
		'G6O_CODREV'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_CODREV')"												, ; //X7_REGRA
		'G6O_CODREV'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_TARAPL
	//
	aAdd( aSX7, { ;
		'G6O_TARAPL'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_TARAPL')"												, ; //X7_REGRA
		'G6O_TARAPL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_TARMAX
	//
	aAdd( aSX7, { ;
		'G6O_TARMAX'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_TARMAX')"												, ; //X7_REGRA
		'G6O_TARMAX'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_TOTMET
	//
	aAdd( aSX7, { ;
		'G6O_TOTMET'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6O_TOTMET")'												, ; //X7_REGRA
		'G6O_TOTMET'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	//
	//G6O_TOTNEC
	//
	aAdd( aSX7, { ;
		'G6O_TOTNEC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043XGAT("G6O_TOTNEC")'												, ; //X7_REGRA
		'G6O_TOTNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	//
	//G6O_TOTREE
	//
	aAdd( aSX7, { ;
		'G6O_TOTREE'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043ATMT()'															, ; //X7_REGRA
		'G6O_TOTREE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_TOTREE'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'TA043ATRA()'															, ; //X7_REGRA
		'G6O_TOTREE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_TOTREE'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'TA043XGAT("G6O_TOTREE")'												, ; //X7_REGRA
		'G6O_TOTREE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	//
	//G6O_VALOR
	//
	aAdd( aSX7, { ;
		'G6O_VALOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043ATRA()'															, ; //X7_REGRA
		'G6O_VALOR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_VALOR'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_VALOR')"												, ; //X7_REGRA
		'G6O_VALOR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_VAPLIC
	//
	aAdd( aSX7, { ;
		'G6O_VAPLIC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_VAPLIC')"												, ; //X7_REGRA
		'G6O_VAPLIC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6O_VLBASE
	//
	aAdd( aSX7, { ;
		'G6O_VLBASE'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TA043AtMt()'															, ; //X7_REGRA
		'G6O_VLBASE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_VLBASE'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'TA043ATRA()'															, ; //X7_REGRA
		'G6O_VLBASE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_VLBASE'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'TA043XGAT("G6O_VLBASE")'												, ; //X7_REGRA
		'G6O_VLBASE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA043')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6O_VLBASE'															, ; //X7_CAMPO
		'004'																	, ; //X7_SEQUENC
		"TA040XGAT('G6O_VLBASE')"												, ; //X7_REGRA
		'G6O_VLBASE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		'TA50CondTrig()'														} ) //X7_CONDIC
	
	//
	//G6P_FORMUL
	//
	aAdd( aSX7, { ;
		'G6P_FORMUL'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6P_FORMUL')"												, ; //X7_REGRA
		'G6P_FORMUL'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6P_QTDADE
	//
	aAdd( aSX7, { ;
		'G6P_QTDADE'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6P_QTDADE')"												, ; //X7_REGRA
		'G6P_QTDADE'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6P_TOTAL
	//
	aAdd( aSX7, { ;
		'G6P_TOTAL'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6P_TOTAL')"												, ; //X7_REGRA
		'G6P_TOTAL'																, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6P_TPCALC
	//
	aAdd( aSX7, { ;
		'G6P_TPCALC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'""'																	, ; //X7_REGRA
		'G6P_FORMUL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6P_TPCALC'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'0'																		, ; //X7_REGRA
		'G6P_VALOR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G6P_TPCALC'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'0'																		, ; //X7_REGRA
		'G6P_QTDADE'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G6P_VALOR
	//
	aAdd( aSX7, { ;
		'G6P_VALOR'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G6P_VALOR')"												, ; //X7_REGRA
		'G6P_VALOR'																, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G80_ITENT
	//
	aAdd( aSX7, { ;
		'G80_ITENT'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G80_ITENT')"												, ; //X7_REGRA
		'G80_ITENT'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G80_PERC
	//
	aAdd( aSX7, { ;
		'G80_PERC'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G80_PERC')"													, ; //X7_REGRA
		'G80_PERC'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G80_TPENT
	//
	aAdd( aSX7, { ;
		'G80_TPENT'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G80_TPENT')"												, ; //X7_REGRA
		'G80_TPENT'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G82_PERCTX
	//
	aAdd( aSX7, { ;
		'G82_PERCTX'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_PERCTX')"												, ; //X7_REGRA
		'G82_PERCTX'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G82_PERDES
	//
	aAdd( aSX7, { ;
		'G82_PERDES'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_PERDES')"												, ; //X7_REGRA
		'G82_PERDES'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		"FWISINCALLSTACK('TURA040')"											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G82_TOTAL
	//
	aAdd( aSX7, { ;
		'G82_TOTAL'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_TOTAL')"												, ; //X7_REGRA
		'G82_TOTAL'																, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G82_VLDESC
	//
	aAdd( aSX7, { ;
		'G82_VLDESC'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_VLDESC')"												, ; //X7_REGRA
		'G82_VLDESC'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G82_VLPRD
	//
	aAdd( aSX7, { ;
		'G82_VLPRD'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_VLPRD')"												, ; //X7_REGRA
		'G82_VLPRD'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G82_VLTXAD
	//
	aAdd( aSX7, { ;
		'G82_VLTXAD'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"TA040XGAT('G82_VLTXAD')"												, ; //X7_REGRA
		'G82_VLTXAD'															, ; //X7_CDOMIN
		''																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		"FWISINCALLSTACK('TURA040')"											} ) //X7_CONDIC
	
	//
	//G8G_CLIENT
	//
	aAdd( aSX7, { ;
		'G8G_CLIENT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G8G_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA1'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SA1")+M->G8G_CLIENT'											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G8G_LOJA
	//
	aAdd( aSX7, { ;
		'G8G_LOJA'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'SA1->A1_NOME'															, ; //X7_REGRA
		'G8G_NOME'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA1'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("SA1")+M->G8G_CLIENT+M->G8G_LOJA'								, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G90_CODIGO
	//
	aAdd( aSX7, { ;
		'G90_CODIGO'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'RC4CRYPT( G3D->G3D_NCARD, G3D->G3D_CODIGO, .F. )'						, ; //X7_REGRA
		'G90_NCARD'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3D'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3D')+FwFldGet('G90_CODIGO')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G90_CODIGO'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'G3D->G3D_CODFOR'														, ; //X7_REGRA
		'G90_CODFOR'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3D'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3D')+FwFldGet('G90_CODIGO')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G90_CODIGO'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'G3D->G3D_LJFOR'														, ; //X7_REGRA
		'G90_LJFOR'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3D'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3D')+FwFldGet('G90_CODIGO')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G90_CODIGO'															, ; //X7_CAMPO
		'004'																	, ; //X7_SEQUENC
		'SA2->A2_NOME'															, ; //X7_REGRA
		'G90_FORNEC'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'SA2'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('SA2')+FWFldGet('G90_CODFOR')+FWFldGet('G90_LJFOR')"			, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'G90_CODIGO'															, ; //X7_CAMPO
		'005'																	, ; //X7_SEQUENC
		'G3D->G3D_TIPO'															, ; //X7_REGRA
		'G90_TIPO'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'G3D'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		"xFilial('G3D')+FwFldGet('G90_CODIGO')"									, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//
	//G91_DOCFOR
	//
	aAdd( aSX7, { ;
		'G91_DOCFOR'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		"FwFldGet('G91_DOCFOR')"												, ; //X7_REGRA
		'G91_CHAVE'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'N'																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	//Atualizando dicionário	
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	
	dbSelectArea( "SX7" )
	dbSetOrder( 1 )
	
	For nI := 1 To Len( aSX7 )
	
		If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )
	
			If !( aSX7[nI][1] $ cAlias )
			
				cAlias += aSX7[nI][1] + "/"
			
			EndIf
	
			RecLock( "SX7", .T. )
			
		Else
	
			If !( aSX7[nI][1] $ cAlias )

				cAlias += aSX7[nI][1] + "/"

			EndIf
	
			RecLock( "SX7", .F. )
		EndIf

		For nJ := 1 To Len( aSX7[nI] )
		
			If FieldPos( aEstrut[nJ] ) > 0
		
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		
			EndIf
		
		Next nJ
	
		DBCommit()
		MsUnLock()

		If SX3->( dbSeek( SX7->X7_CAMPO ) )

			RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			DBCommit()
			MsUnLock()

		EndIf

	Next nI
	
	RestArea( aAreaSX3 )

	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSX7,0)
	aSize(aAreaSX3,0)
	
	aEstrut 	:= NIL
	aSX7		:= NIL
	aAreaSX3 	:= NIL
	
Return NIL