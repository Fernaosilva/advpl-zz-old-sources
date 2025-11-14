#INCLUDE "UPDMNTCH.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE UPDVERSAO 1

//-----------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT99
Update de implementação de campos na tabela STB conforme item 18 (RoadMap 
2013/14) para utilização na rotina MNTA080 nas características do bem.

@author Pedro Henrique Soares de Souza
@since 07/07/2014
@version 1.0
@return Nil Nulo
/*/
//-----------------------------------------------------------------------
User Function UPDMNT99()
    
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNT99IN()}
	Local nVersao := UPDVERSAO
	Local bFinish := {|| UPDMNT99FM()}
    
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )
    
Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT99IN
Funcao que carrega variáveis para alteração do dicionário.

@author Pedro Henrique Soares de Souza
@since 07/07/2014
@version 1.0
@return Nil Nulo
/*/
//-----------------------------------------------------------------------
Static Function UPDMNT99IN()

	Local aArea := GetArea()

	aSX2        := {}
	aSX3        := {}
	aSX3Alter   := {}
	aHelp       := {}
    
    /*---------------------------------------------------------------------
    PREPARANDO SX2 
    ---------------------------------------------------------------------*/
	aAdd( aSX2, { "STB" } )
	aAdd( aSX2, { "TPB" } )
	aAdd( aSX2, { "TPR" } )

    /*---------------------------------------------------------------------
    PREPARANDO SX3
    ---------------------------------------------------------------------*/ 
	aAdd( aSX3, { "STB", Nil , "TB_CONDOP", "C", 1, 0,;				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0535, STR0535, STR0535,;						// Tit. Port., Tit.Esp., Tit.Ing.			| ## "Operador"
						STR0536, STR0536, STR0536,;						// Desc. Port., Desc.Esp., Desc.Ing.		| ## "Operador"
						"@!",;												// Picture
						"MNTA080VLD()",;									// Valid
						X3_EMUSO_USADO,;									// Usado
						"'1'",;											// Relacao
						"", 1, X3_OBRIGAT_RESERV, "", "",;				// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;							// Propri, Browse, Visual, Context, Obrigat
						"",;												// VldUser
						STR0537, STR0537, STR0537,;						// Box Port., Box Esp., Box Ing.			| ## "1=Igual;2=Entre"
						"", "", "", "", "",;								// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					    
	aAdd( aSx3, { "STB", Nil , "TB_INFO02", "C", 15, 0,;				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0538, STR0538, STR0538,;						// Tit. Port., Tit.Esp., Tit.Ing.			| ## "Detalhe 2"
						STR0539, STR0539, STR0539,;						// Desc. Port., Desc.Esp., Desc.Ing.		| ## "Detalhe 2"
						"@!",;												// Picture
						"MNTA080VLD()",;									// Valid
						X3_EMUSO_USADO,;									// Usado
						"",;												// Relacao
						"", 1, X3_USADO_RESERV, "", "",;				// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;							// Propri, Browse, Visual, Context, Obrigat
						"",;												// VldUser
						"", "", "",;										// Box Port., Box Esp., Box Ing.
						"", "MNT080WHEN()", "", "", "",;				// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					                    
	aAdd( aSX3, { "TPB", Nil , "TPB_CONDOP", "C", 1, 0,;				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0540, STR0540, STR0540,;						// Tit. Port., Tit.Esp., Tit.Ing.			| ## "Operador"
						STR0541, STR0541, STR0541,;						// Desc. Port., Desc.Esp., Desc.Ing.		| ## "Operador"
						"@!",;												// Picture
						"MNT170VLD()",;									// Valid
						X3_EMUSO_USADO,;									// Usado
						"'1'",;											// Relacao
						"", 1, X3_OBRIGAT_RESERV, "", "",;				// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;							// Propri, Browse, Visual, Context, Obrigat
						"",;												// VldUser
						STR0542, STR0542, STR0542,;						// Box Port., Box Esp., Box Ing.			| ## "1=Igual;2=Entre", "1=Igual;2=Entre", "1=Igual;2=Entre"
						"", "", "", "", "",;								// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
    
	aAdd( aSx3, { "TPB", Nil , "TPB_INFO02", "C", 15, 0,;			// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0543, STR0543, STR0543,;						// Tit. Port., Tit.Esp., Tit.Ing.			| ## "Detalhe 2"
						STR0544, STR0544, STR0544,;						// Desc. Port., Desc.Esp., Desc.Ing.		| ## "Detalhe 2"
						"@!",;												// Picture
						"MNTA170VLD()",;									// Valid
						X3_EMUSO_USADO,;									// Usado
						"",;												// Relacao
						"", 1, X3_USADO_RESERV, "", "",;				// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;							// Propri, Browse, Visual, Context, Obrigat
						"",;												// VldUser
						"", "", "",;										// Box Port., Box Esp., Box Ing.
						"", "MNT170WHEN()", "", "", "",;				// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd( aSX3, { "TPR", Nil , "TPR_TPINFO", "C", 1, 0,;				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0545, STR0545, STR0545,;						// Tit. Port., Tit.Esp., Tit.Ing.			| ## "Tipo Inf."
						STR0546, STR0546, STR0546,;						// Desc. Port., Desc.Esp., Desc.Ing.		| ## "Tipo da Informação"
						"@!",;												// Picture
						"MNTA045VLD()",;									// Valid
						X3_NAOALTERA_USADO,;								// Usado
						"",;												// Relacao
						"", 1, X3_OBRIGAT_RESERV, "", "",;				// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;							// Propri, Browse, Visual, Context, Obrigat
						"",;												// VldUser
						STR0547, STR0547, STR0547,;						// Box Port., Box Esp., Box Ing.			| ## "1=Caractere;2=Numérico;3=Data;4=Lógico"
						"", "", "", "", "",;								// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	/*---------------------------------------------------------------------
    Alteração de labels, valids e when
    ---------------------------------------------------------------------*/	
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE"	, "X3_TITULO", STR0548}) //"Detalhe 1"
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE"	, "X3_TITSPA", STR0548}) //"Detalhe 1"
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE"	, "X3_TITENG", STR0548}) //"Detalhe 1"
    
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITULO", STR0549}) //"Descrição"
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITSPA", STR0549}) //"Descrição"
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITENG", STR0549}) //"Descrição"
    
	aAdd( aSX3Alter,{ "TPB", "TPB_DETALH"	, "X3_TITULO", STR0550}) //"Detalhe 1"
	aAdd( aSX3Alter,{ "TPB", "TPB_DETALH"	, "X3_TITSPA", STR0550}) //"Detalhe 1"
	aAdd( aSX3Alter,{ "TPB", "TPB_DETALH"	, "X3_TITENG", STR0550}) //"Detalhe 1"
	
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITULO", STR0557}) //"Descrição"
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITSPA", STR0557}) //"Descrição"
	aAdd( aSX3Alter,{ "STB", "TB_NOME"		, "X3_TITENG", STR0557}) //"Descrição"
	
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE"	, "X3_VALID", "MNTA080VLD()"})
	aAdd( aSX3Alter,{ "TPR", "TPR_CODCAR"	, "X3_VALID", "MNTA045VLD()"})
	aAdd( aSX3Alter,{ "TPB", "TPB_CARACT"	, "X3_VALID", "MNTA170VLD()"})
	aAdd( aSX3Alter,{ "TPB", "TPB_CONDOP"	, "X3_VALID", "MNTA170VLD()"})
	
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE"	, "X3_WHEN" , "MNT080WHEN()"})
	aAdd( aSX3Alter,{ "TPB", "TPB_DETALH"	, "X3_WHEN" , "MNT170WHEN()"})
	
    /*---------------------------------------------------------------------
    Corrige ordem dos campos na tabela STB e TPB
    ---------------------------------------------------------------------*/	
	aAdd( aSX3Alter,{ "STB", "TB_CONDOP" , "X3_ORDEM" , '05' })
	aAdd( aSX3Alter,{ "STB", "TB_DETALHE", "X3_ORDEM" , '06' })
	aAdd( aSX3Alter,{ "STB", "TB_INFO02" , "X3_ORDEM" , '07' })
	aAdd( aSX3Alter,{ "STB", "TB_UNIDADE", "X3_ORDEM" , '08' })
	
	aAdd( aSX3Alter,{ "TPB", "TPB_CONDOP", "X3_ORDEM" , '05' })
	aAdd( aSX3Alter,{ "TPB", "TPB_DETALH", "X3_ORDEM" , '06' })
	aAdd( aSX3Alter,{ "TPB", "TPB_INFO02", "X3_ORDEM" , '07' })
	aAdd( aSX3Alter,{ "TPB", "TPB_UNIDAD", "X3_ORDEM" , '08' })
	aAdd( aSX3Alter,{ "TPB", "TPB_TIPMOD", "X3_ORDEM" , '09' })

    /*---------------------------------------------------------------------
    Inclusão de helps conforme criação de novos campos.
    ---------------------------------------------------------------------*/
	aAdd( aHelp, { "TB_CONDOP" , STR0551, Nil, Nil } ) //"Indica o operador de condição para verificação da informação." 
	aAdd( aHelp, { "TB_INFO02" , STR0552, Nil, Nil } ) //"Indica qual será o segundo detalhe para fazer a verificação de informação."
	aAdd( aHelp, { "TPB_CONDOP", STR0553, Nil, Nil } ) //"Indica o operador de condição para verificação da informação."
	aAdd( aHelp, { "TPB_INFO02", STR0554, Nil, Nil } ) //"Indica qual será o segundo detalhe para fazer a verificação de informação."
	aAdd( aHelp, { "TPR_TPINFO", STR0555, Nil, Nil } ) //"Indica o tipo de informação a ser utilizado no detalhe da característica."
    
	RestArea(aArea)
Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT99FM
Efetua atualização na base de acordo com alterações efetuadas no inicio
do update.

@author Pedro Henrique Soares de Souza
@since 07/07/2014
@version 1.0
@return Nil Nulo
/*/
//-----------------------------------------------------------------------
Static Function UPDMNT99FM()

	Local cCpoDetalhe, cCpoCondOp, cDetalhe
	Local nX, nI, nQtdNum   := 0
	
	Local aTables   := { "STB", "TPB" }
	Local aConteudo := {}
	
	Local lChange

	For nI := 1 To Len(aTables)

		dbSelectArea( aTables[nI] )
		dbSetOrder(1)
		dbGoTop()
		While !EoF()
            
			cCpoCondOp  := IIf( aTables[nI] == "STB", "TB_CONDOP", "TPB_CONDOP" )
			cCpoDetalhe := IIf( aTables[nI] == "STB", "TB_DETALHE", "TPB_DETALH" )
            
			// Atualiza campo CONDOP das tabela STB e TPB
			If Empty( &cCpoCondOp )
				RecLock( aTables[nI], .F. )
				&cCpoCondOp := '1'
				MsUnlock( aTables[nI] )
			EndIf
            
			/*------------------------------------------------------------------------
			Procura por possíveis registros de características cadastrados com ","
			(por exemplo: "4,25" ou "1,50") e substitui por "." ("4.25" e "1.50")
			para que se possa atualizar a tabela TPR utilizando o tipo de informação
			"Numérico", já que o sistema não considera vírgula como número.
			------------------------------------------------------------------------*/
			If !Empty( &cCpoDetalhe )
				lChange  := .F.
				cDetalhe := AllTrim( &cCpoDetalhe )
                
				/*------------------------------------------------------------------------
				Verifica caráter por caráter e caso haja alguma letra, não altera. Caso
				haja apenas números e vírgula, subsititui a vírgula por ponto.
				------------------------------------------------------------------------*/
				For nX := 1 To Len(cDetalhe)
                
					cVar := SubStr( cDetalhe, nX, 1 )
                    
					If cVar == ','
						lChange := .T.
					ElseIf isAlpha( cVar ) .Or. !(IsDigit( cVar ))
						lChange := .F.
						Exit
					EndIf
				Next nX
                
				If lChange
					RecLock( aTables[nI], .F. )
					&cCpoDetalhe := StrTran( &cCpoDetalhe, ',', '.' )
					MsUnlock( aTables[nI] )
				Else
					dbSelectArea( aTables[nI] )
					dbSkip()
					Loop
				EndIf
			EndIf
            
			dbSelectArea( aTables[nI] )
			dbSkip()
		EndDo
	Next nI
    
    //Atualiza campo TPR_TPINFO da tabela TPR 
	dbSelectArea("TPR")
	dbSetOrder(1)
	dbGoTop()
	While !EoF()
        
		If !Empty( TPR->TPR_CODCAR )
			  
			aConteudo := {}

			dbSelectArea("STB")
			dbSetOrder(2)
			If dbSeek( xFilial("STB") + TPR->TPR_CODCAR)
				While !EoF() .And. STB->TB_FILIAL == xFilial("STB") .And.;
						STB->TB_CARACTE == TPR->TPR_CODCAR
                    
					//Caso encontre, adiciona Detalhe da STB no array aConteudo
					aAdd( aConteudo, { STB->TB_DETALHE })
                    
					dbSelectArea( "STB" )
					dbSkip()
				EndDo
			EndIf
            
			RecLock( "TPR", .F. )
            
			//Verifica se foram encontrados registros na tabela STB
			If Len(aConteudo) > 0
                
				nQtdNum := 0
                
				//Verifica número de registros numéricos na tabela STB
				aEval(aConteudo, {|x| IIf( Type(x[1]) == 'N' , nQtdNum++, Nil) })
                
				/*------------------------------------------------------------------------
				Se todos os registros encontrados forem numéricos, TPR_TPINFO se torna 
				numérico, se não ele se torna caráter.            
				-------------------------------------------------------------------------*/
				TPR->TPR_TPINFO := IIf( nQtdNum == Len(aConteudo), '2', '1')
			Else
				TPR->TPR_TPINFO := '1'
			EndIf
                
			MsUnlock( "TPR" )
		EndIf
        
		dbSelectArea( "TPR" )
		dbSkip()
	EndDo
    
Return