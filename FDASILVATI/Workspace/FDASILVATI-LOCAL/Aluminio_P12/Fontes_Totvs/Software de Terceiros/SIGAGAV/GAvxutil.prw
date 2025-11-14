#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVXUTIL.CH"
#INCLUDE "APWIZARD.CH"

//Utilizada na função BMKIni()
Static aRetDef	:= {}        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GAVXUTIL  ³Autor  ³Ricardo Camargo     ³ Data ³  08/06/04   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Funcoes basicas e de uso das procedures do modulo GAV (65)  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ºGAVMAHEAD ºAutor  ºRicardo Camargo     º Data º  08/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ºMonta aHeader com parâmetrios                               º±±
±±º          º                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       º GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVMAHEAD( cAlias, aFields, lSoCpos, aFieldsUso )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros da função:                                                   ³
//³   cAlias  -> Alias da tabela                                            ³
//³   aFields -> Array  com campos que nao devem ser considerados           ³
//³   lSoCpos -> Lógico que determina que o retorno virá tb os campos       ³
//³   aFieldsUso -> Array com campos que devem constar, independente do X3_USO ³
//³                                                                         ³
//³ Retorno da funcao                                                       ³
//³   Array formado por: array com o aHeader, quant. de campos usados e a   ³
//³                      matriz só com os campos, quando solicitado         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aHead 	:= {}
Local aCampos   := {}
Local cOldAlias := Alias()
Local aSavSX3 	:= { SX3->( IndexOrd() ), SX3->( RecNo() ) }
Local nUsad	  	:= 0
     
//Ajusta os parametros necessários com suas opções default
Default aFields := {} 
Default lSoCpos := .F.
Default aFieldsUso := {}

// Seta a área do SX3, índice e executa o seek no cAlias
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias)

//Loop para montagem do aHeader
do while SX3->( ! Eof() ) .And. SX3->X3_ARQUIVO == cAlias

	if aScan(aFieldsUso,alltrim(X3_CAMPO)) > 0 .or. ;
		(X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. ascan( aFields, alltrim(X3_CAMPO) ) == 0)
  
        //Verifica se o retorno terá os campos
		if lSoCpos
			aadd( aCampos, alltrim( SX3->X3_CAMPO ) )
		endif
		
		aadd( aHead, { alltrim( 	X3Titulo() ), 	;
				 		SX3->X3_CAMPO,  			;
						SX3->X3_PICTURE,	 		;
						SX3->X3_TAMANHO,			;
						SX3->X3_DECIMAL,			;
						SX3->X3_VALID,  			;
						SX3->X3_USADO,  			;
						SX3->X3_TIPO,   			;
						SX3->X3_ARQUIVO,			;
						SX3->X3_CONTEXT } )

		nUsad ++

	endif
	
	dbSelectArea("SX3")
	dbSkip()
	
enddo

//Restaura o ambiente do SX3 e a área selecionada anteriormente
dbSetOrder( aSavSX3[ 1 ] )
dbGoto( aSavSX3[ 2 ] )
dbSelectArea( cOldAlias )

Return { aHead, nUsad, aCampos }

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVMACOLS ³Autor  ³Ricardo Camargo     ³ Data ³  08/06/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Monta aCols                                                 º±±
±±º          ³                                                            º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                       
Function GAVMACOLS( cAlias, aHead, nOpc, uOrd, cChave, bCond, bLinha, lQuery)

#define _X3CONTEXTO		10

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros da função:                                                   ³
//³   cAlias -> Alias da tabela                                             ³
//³   aHead  -> Matriz com o cabeçalho de campos (aHeader)                  ³
//³   nOpc   -> Segue a mesma lógica das opções da matriz aRotina           ³
//³   uOrd   -> Ordem do índice de cAlias ou nickname                       ³
//³   cChave -> Chave para o seek de posicionamento em cAlias               ³
//³   bCond  -> Condição do `do while`                                      ³
//³   bLinha -> Condição de filtro (seleção) de registros                   ³
//³   lQuery -> Variavel Logica que indica se o alias é uma query           ³
//³                                                                         ³
//³ Retorno da funcao                                                       ³
//³   Array com:                                                            ³
//³   Elemento [1] - array do aCols                                         ³
//³   Elemento [2] - array dos recnos da tabela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aCols   := {}
Local aRecnos := {}
Local nLoop   := 0
Local nHead   := len( aHead )
//Local aAreaAux:= {}
Local aAreaAtu:= GetArea()
Local cVarTmp

//Ajusta os parametros necessários com suas opções default
Default cAlias 	:= Alias()
Default nOpc	:= 3
Default uOrd   	:= 1
Default cChave 	:= ""
Default bCond  	:= {|| .T. }
Default bLinha		:= {|| .T. }
Default lQuery		:= .F.

// Armazena area original do arquivo a ser utilizado na montagem do aCols
//aAreaAux := (cAlias)->(GetArea())

//DbSelectArea(cAlias)                                          

If ! nOpc == 3 // Inclusão

	If lQuery
	
		(cAlias)->(DbGoTop())
		
	Else
	
		// Verifica se utilizará nickname do índice
		
		If ValType(uOrd) == "C"
			(cAlias)->(DbOrderNickName(uOrd))
		Else
			(cAlias)->(DbSetOrder(uOrd))
		EndIf
		
		(cAlias)->(Dbseek(cChave))
		
	EndIf
/*	
	(cAlias)->(DbEval( { || aAdd(aCols,{}),;
									aEval(aHead,{ | _aH | aAdd(aCols[Len(aCols)],;
																	If(_aH[_X3CONTEXTO]=="V",;
																	    CriaVar( _aH[2]),(cAlias)->&(_aH[2]) ) ) } ),;
									aAdd(aCols[Len(aCols)],.F.),;
									aAdd(aRecnos,If(lQuery,(cAlias)->R_E_C_N_O_,(cAlias)->(Recno()))) }, ;
								{ || Eval(bLinha) }, { || Eval(bCond) }, Nil, Nil, .T. ))
*/
	//Monta o aCols
	While !(cAlias)->(Eof()) .and. Eval( bCond )
	
		If Eval(bLinha)
		
			aadd( aCols, {} )
			
			for nLoop := 1 to nHead
				
				//Verifica se o campo é apenas virtual
				if aHead[ nLoop, _X3CONTEXTO ] == "V"

					If lQuery
						(Left(aHead[nLoop][2],3))->(DbGoTo((cAlias)->R_E_C_N_O_))
					EndIf
					cVarTmp := CriaVar( aHead[ nLoop ][ 2 ] )

				else

					cVarTmp := (cAlias)->(FieldGet( FieldPos( aHead[ nLoop, 2] ) ))

				endif
				
				//Acrescenta dados à matriz
				aadd( aCols[ len(aCols) ], cVarTmp )
				
			next nLoop
			
			//Acrescenta a aCols a variável lógica de controle de deleção da linha
			aadd( aCols[ len(aCols) ], .F. )
			
			//Acrescenta a aRecnos o número do registro
			if lQuery
			
				aadd( aRecnos, (cAlias)->R_E_C_N_O_)
			
			else
			
				aadd( aRecnos, (cAlias)->( recno() ) )
				
			endif
		
		endif
		
		(cAlias)->( dbskip() )
		
	enddo

else

	aadd( aCols, {} )
	
	for nLoop := 1 to nHead
	
		aadd( aCols[ len(aCols) ], CriaVar( aHead[nLoop, 2] ) )
		
	next nLoop
	
	aadd( aCols[ len( aCols) ], .F.)
	aadd( aRecnos, {} )

endif

// Restaura area original do arquivo utilizado na montagem do aCols
//RestArea(aAreaAux)

// Restaura area orignal da entrada da rotina
RestArea(aAreaAtu)

Return { aCols, aRecnos }
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVGACOLS ³Autor  ³Fernando Salvatori  ³ Data ³ 08/03/2005  º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Funcao utilizada para gravar aCols                          º±±
±±º          ³(Baseado na funcao que grava aCols a610GravaCols)           º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVGACOLS(aCols, aHeader, aRegCol, cAlias, bBloco, cCampos, nOpc)

Local nFilial := 0
Local j, z, lEmpty := .F.
Local nLoop := 0
Local cCodMemo, cTextMemo, cAliasMemo
Local i
Local nLenRecno	:= 0

Default cAlias := Alias()
Default bBloco := {|| .T. }

//Tratamento para utilizar o recno nulo da funcao GAVMACOLS
If Len(aRegCol) > 0 .And. Empty(aRegCol[1])
	aRegCol := {}
EndIf

nLenRecno := Len(aRegCol)

If nOpc != 5

	nFilial := aScan((cAlias)->(dbStruct()), {|x| "_FILIAL" $ x[1]})
	
	For i := 1 to Len(aCols)

		If i <= Len(aRegCol)

			(cAlias)->(dbGoto(aRegCol[i]))
			(cAlias)->(RecLock(cAlias, .f.))

		Else

			If ValType(cCampos) == "C"
				For j := 1 to Len(aHeader)
					If AllTrim(aHeader[j, 2]) $ Upper(cCampos)
						If Empty(aCols[i, j])
							lEmpty := .T.
							Loop
						Endif
					Endif
				Next j
			Endif

			If ! aCols[i, Len(aHeader)+1] .And. ! lEmpty

				(cAlias)->(RecLock(cAlias, .T.))

			Else

				Loop

			Endif

		Endif			

		If aTail(aCols[i])

			(cAlias)->(dbDelete())
			(cAlias)->(WriteSx2( cAlias ))
			(cAlias)->(MsUnlock())
				
		Else
		
			For z := 1 to Len(aHeader)
	
				If !"MSIDEN"$aHeader[z,2] .and. (nFieldPos := (cAlias)->(FieldPos(aHeader[z, 2]))) > 0
					(cAlias)->(FieldPut(nFieldPos, aCols[i, z]))
				Endif
	
			Next z
	
			If nFilial > 0
	
				(cAlias)->(FieldPut(nFilial, xFilial(cAlias)))
	
			Endif	
			
			Eval(bBloco, i)
			
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos Memos Virtuais					 				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aMemosGGAV") == "A"
		
			For nLoop := 1 to Len( aMemosGGAV )

				cTextMemo := aCols[i][GDFieldPos(aMemosGGAV[nLoop][2],aHeader)]
				
				If i <= nLenRecno

					cCodMemo := aMemosGGAV[nLoop][1]

				Else

					cCodMemo := Nil

				EndIf
				
				cAliasMemo := If( Len( aMemosGGAV[nLoop] ) == 3, aMemosGGAV[nLoop][3] , Nil )

				If !aTail(aCols[i]) // Linha não deletada

					MSMM( If( nOpc != 3 .And. cCodMemo != NIL, (cAlias)->&cCodMemo , Nil ),TamSx3( aMemosGGAV[nLoop][2])[1] ,,cTextMemo,1,,,cAlias,aMemosGGAV[nLoop][1],cAliasMemo)
					
				ElseIf i <= nLenRecno // Linha deletada
				
					MSMM( (cAlias)->&cCodMemo,,,,2,,,,,cAliasMemo )
					
				EndIf

			Next nLoop

		EndIf	

		(cAlias)->(MsUnlock())
		
		(cAlias)->(FkCommit())
		
	Next i
Else 

	For nLoop := 1 to Len( aRegCol )	
		(cAlias)->( dbGoto( aRegCol[ nLoop ] ) )
		(cAlias)->( RecLock(cAlias, .F.) )
		
		If Type( "aMemosGGAV" )=="A"

			For j := 1 To Len( aMemosGGAV )

				cAliasMemo := IIf( Len( aMemosGGAV[j] ) == 3, aMemosGGAV[j][3] , Nil )
				MSMM( (cAlias)->&(aMemosGGAV[j][1]),,,,2,,,,,cAliasMemo )

			Next j

		EndIf
			
		(cAlias)->( dbDelete() )	
		(cAlias)->( WriteSx2( cAlias ) )
		(cAlias)->( MsUnlock() )
		(cAlias)->(FkCommit())
		
	Next nLoop
	
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavGrvEnc ³Autor  ³Ricardo Camargo     ³ Data ³  08/06/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Grava registro de Enchoice nas tabelas                      º±±
±±º          ³                                                            º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GavGrvEnc( cAlias, nOpc, bBloco )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros da função:                                                   ³
//³   cAlias  -> Ordem do índice de cAlias                                  ³
//³   nOpc    -> Opção selecionada (Inclusão [3] ou Alteração [?])          ³
//³   bBloco  -> Executa macroexecucao de instrucoes parametrizadas         ³
//³                                                                         ³
//³ Retorno da funcao                                                       ³
//³   .T. Gravou / .F. Não Gravou                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lRet 		:= .T.
Local nField 	:= (cAlias)->( FCount() )
Local lIncAlt   := nOpc == 3
Local aArea		:= SX3->( GetArea() )
Local nSaveSx8  := GetSx8Len()
Local nLoop
Local cField
Local cAliasMemo, cCodMemo, cTextMemo

Default bBloco  := {|| Nil }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta o índice do SX3 para 2 (X3_CAMPO)                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )

(cAlias)->( RecLock( cAlias, lIncAlt ) )

If ! nOpc==5

	For nLoop := 1 to nField

		cField := (cAlias)->( Field( nLoop) )
		SX3->( Dbseek( cField ) )
		
		If "FILIAL" $ cField

			(cAlias)-> ( FieldPut( nLoop, xFilial(cAlias) ) )

		ElseIf !("MSIDEN" $ cField) .and. !(SX3->X3_CONTEXT == "V")

				cField := "M->" + cField
				(cAlias)->( FieldPut( nLoop, &(cField) ) )

		EndIf

	Next nLoop
	
	Eval(bBloco)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os campos Memos Virtuais					 				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type( "aMemosGAV" ) == "A"
		For nLoop := 1 to Len( aMemosGAV )
			cTextMemo := "M->"+aMemosGAV[nLoop][2]
			
			If nOpc != 3
				cCodMemo := aMemosGAV[nLoop][1]
				If Empty( &cCodMemo )
					cCodMemo := Nil
				EndIf				
			EndIf
			
			cAliasMemo := If( Len( aMemosGAV[nLoop] ) == 3, aMemosGAV[nLoop][3] , Nil )
			MSMM( If( nOpc != 3 .And. cCodMemo != NIL, &cCodMemo , Nil ),TamSx3( aMemosGAV[nLoop][2])[1] ,,;
				&cTextMemo,1,,,cAlias,aMemosGAV[nLoop][1],cAliasMemo)
				
		Next nLoop
	EndIf
	
Else

	Eval(bBloco)

	If Type( "aMemosGAV" )=="A"
		For nLoop := 1 To Len( aMemosGAV )
			cAliasMemo := IIf( Len( aMemosGAV[nLoop] ) == 3, aMemosGAV[nLoop][3] , Nil )
			MSMM( &(aMemosGAV[nLoop][1]),,,,2,,,,,cAliasMemo )
		Next nLoop
	EndIf

	(cAlias)->( dbDelete() )
	(cAlias)->( WriteSx2( cAlias ) )

EndIf

(cAlias)->( MsUnLock() )

(cAlias)->( FKCommit() )

RestArea( aArea ) 

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavCopyReg³Autor  ³Ricardo Camargo     ³ Data ³  26/10/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Copia o registro posicionado em mbrowse/mark e cria as      º±±
±±º          ³variáveis para M->????                                      º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVCOPYREG( aNCpos, cAlias, lChavSIX )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros da função:                                                   ³
//³   cAlias  -> Alias da tabela                                            ³
//³   aNCpos  -> Array c/ os campos que nao devem ser sobrepostos valores   ³
//³                                                                         ³
//³ Retorno da funcao                                                       ³
//³   .T. Copiou os dados / .F. Não Copiou                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet 		:= .F.
Local aAreaSX3  := SX3->( GetArea() )
Local aAreaSIX  := SIX->( GetArea() )
Local cNameFunc	:= "gavncopfld()"
Local aTemp
Local cChave
Local nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os valores default para os argumentos da função       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cAlias 		:= Alias()
Default aNCpos 		:= {}
Default lChavSIX    := .F.
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui no array de exclusao os campos da chave primaria SIX  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SIX->( Dbseek( cAlias + "1" ) ) .and. lChavSIX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega todos os campos do alias selecionado p/ uso abaixo   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTemp := GAVMAHEAD( cAlias,, .T. )[ 3 ]

	cChave := alltrim( SIX->CHAVE )
	
	for nLoop := 1 to len(aTemp)
		
		if aTemp[ nLoop ] $ cChave .and. ascan( aNCpos, aTemp[ nLoop ] ) == 0
			aadd(aNCpos, aTemp[ nLoop ] )
		endif
		
	next nLoop

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variáveis baseando-se no dicionário de dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(1) )
SX3->( DbSeek(cAlias) )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sobrepoe as variaveis do RegToMemory criadas pelo AxInclui   ³
//³  - cria a variavel com base no SX3 com precedendia M->       ³
//³  - atribui um valor à variavel baseando-se no campo do reg.  ³
//³    posicionado no browse                                     ³
//³  - set a variavel de retorno como TRUE para verificacao da   ³
//³    rotina chamadora                                          ³
//³  - avalia se o campo esta em uso, o nivel do usuario, se o   ³
//³    campo nao esta no array de camposa a nao serem copiados e ³
//³    se o valor 'gavncopfld()' naoesta contido no X3_VLDUSER   ³
//³  - avalia a tabela SX3 enquanto foi o alias selecionado      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbEval( { ||	( 	cCpo := "M->" + alltrim( SX3->X3_CAMPO ),						; 
						&cCpo := &( cAlias + "->" + alltrim( SX3->X3_CAMPO ) ),		;
						lRet := .T. ) },												;
						{ || 	X3Uso(SX3->X3_USADO) .and.   							;
								cNivel >= SX3->X3_NIVEL .and.							;
								! SX3->X3_CONTEXT == "V" .and.							;
								ascan( aNCpos, alltrim( SX3->X3_CAMPO ) ) == 0 .and.	;
								! cNameFunc $ alltrim( SX3->X3_VLDUSER ) },  			;
						{ || SX3->X3_ARQUIVO == cAlias }, , , .T. ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o ponteiro e posicionamentos da area do SX3 e do SIX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaSX3 )
RestArea( aAreaSIX )

Return lRet     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavNCopFld³Autor  ³Ricardo Camargo     ³ Data ³  01/11/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Utilizada APENAS pela função GAVCOPYREG.Nao tem uso direto. º±±
±±º          ³Este nome de funcao deve estar contida no campo X3_VLDUSER  º±±
±±º          ³para que a funcao GAVCOPYREG nao copie o valor do campo     º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                      
Function GavNCopFld()
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavNoCpos ³Autor  ³Ricardo Camargo     ³ Data ³  28/10/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Retorna um array com os campos que podem ser alterados.     º±±
±±º          ³Utilizada principalmente na Enchoice().                     º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVNOCPOS( aNCpos, cAlias )
                  
Local aCposRet
Local aAreaSX3  := SX3->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os valores default para os argumentos da função       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cAlias := Alias()
Default aNCpos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array com cpos necessários desprezando cpos passados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(1) )
SX3->( DbSeek(cAlias) )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sobrepoe as variaveis do RegToMemory criadas pelo AxInclui   ³
//³  - acrescenta ao array o campo                               ³
//³  - avalia se o campo esta em uso, o nivel do usuario, se o   ³
//³    campo nao esta no array de campos p/ nao serem acrescent. ³
//³  - avalia a tabela SX3 enquanto foi o alias selecionado      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbEval( { ||	aadd( aCposRet, alltrim( SX3->X3_CAMPO ) ) },					;
					{ || 	X3Uso(SX3->X3_USADO) .and.   							;
							cNivel >= SX3->X3_NIVEL .and.							;
							! ascan( aNCpos, alltrim( SX3->X3_CAMPO ) ) == 0 },	;
					{ || SX3->X3_ARQUIVO == cAlias }, , , .T. ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o ponteiro e posicionamentos da area do SX3         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaSX3 )

Return aCposRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVPIECE  ºAutor  ³Ricardo Camargo     º Data ³  01/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna parte da string de acordo com um delimitador pré-  º±± 
±±º          ³ definido.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVPIECE( cString, nPiece, cDelim)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros da função:                                                   ³
//³   cString -> String com separada por delimitadores                      ³
//³   nPiece  -> Numero equivalente a parte que deseja retornar             ³
//³   cDelim  -> String com o delimitador - Default -> "/"                  ³
//³                                                                         ³
//³ Retorno da funcao                                                       ³
//³   Sub-string com a parte desejada                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRet := ""
Local aPieces

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores default para os parametros                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cDelim := "/"
Default nPiece := 1

//Verifica se a string não está vazia
if ! empty( cString )                  
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria um array com todos os pieces possiveis                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aPieces := GAVSTR2ARR( cString, cDelim)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ - Verifica se o piece solicitado existe no array             ³
	//³ - Atribui o valor a variavel de retorno                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if nPiece > 0 .and. nPiece <= len(aPieces)
        cRet := aPieces[ nPiece ]
    endif    
    
endif

Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVSTR2ARRºAutor  ³Ricardo Camargo     º Data ³  01/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria um array baseando-se em uma string delimitada por um  º±± 
±±º          ³ caracter pre-definido                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVSTR2ARR( cString, cDelim )
             
Local aPieces := {}
Local nProc
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores default aos parametros                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cString := ""
Default cDelim  := "/"
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona um delimitador ao final da string - pos while       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString += if( len(cString)==0, "", cDelim )
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ - Procura a posicao do delimitador                           ³
//³ - Adiciona a matriz o elemento delimitado                    ³
//³ - Elimina da string o elemento acima                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
do while ! empty( cString )
	
	if ! ( nProc := at( cDelim, cString ) ) == 0
		
		aadd( aPieces, substr( cString, 1, nProc - 1 ) )
		cString := substr( cString, nProc + len( cDelim ) )
		
	endif
	
enddo

Return aPieces

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavPesqChavºAutor  ³Ricardo Camargo     º Data ³  01/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria um array baseando-se em uma string delimitada por um   º±± 
±±º          ³ caracter pre-definido                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GavPesqChav(aVld,lRotAuto)

Local lPesq    := .F.
Local lRet     := .F.
Local nI       := 0
Local aAreaAtu := GetArea()
Local aAreaAux := {}
                       
Default aVld := {}
Default lRotAuto := .F.

For nI := 1 To Len(aVld)
	// Determina que foi realizada uma pesquisa
	lPesq := .T.
	
	dbSelectArea(aVld[nI][01])
	aAreaAux := GetArea()
	dbSetOrder(aVld[nI][02])
	lRet := dbSeek(aVld[nI][03])
	If lRet                                                           
		If !lRotAuto                                    
			MsgAlert(STR0002+AllTrim(GavNomeSX2(aVld[nI][01]))+".") //"Este registro não pode ser excluído pois existe(m) relacionamento(s) com a tabela de "###" . "
		Else 
			Help( " ", 1, "ACAA040_06")	// Exclusao nao pode ser efetuada
		EndIf
		
		// Retorna a area do alias pesquisado
		RestArea(aAreaAux)

		Exit
	EndIf
	// Retorna a area do alias pesquisado
	RestArea(aAreaAux)
Next nI

If lPesq
	// Retorna a area original
	RestArea(aAreaAtu)
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavLeLog   ºAutor  ³Julio Cesar         º Data ³  07/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Interpreta o conteudo dos campos USERLGI e USERLGA e        º±± 
±±º          ³ retorna os mesmos traduzidos e formatados.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
cLogOri	=> Conteudo original do campo USERLGI ou USERLGA.
*/
Function GavLeLog(cLogOri)

Local cRet := ""
Local cLog := Embaralha(cLogOri, 1)
Local cUser:= ""
Local cData:= ""

cUser := Iif(!Empty( SubStr(cLog,1,15) ), SubStr(cLog,1,15), " ")
cData := Iif(!Empty( SubStr(cLog,16) ), DToC( Load2In4( SubStr(cLog,16) )+CToD("01/01/96") )  , " ")

cRet  := cUser+" -  "+cData

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³			                                                              ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GAVMemory   ³ Autor ³ Julio Cesar         ³ Data ³ 07/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria variaveis M-> para uso na Enchoice()					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVMemory(cAlias,cCampos)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias   = Alias do arquivo                                ³±±
±±³          ³ aCampos  = Campos que deverao ter seu conteudo             ³±±
±±³          ³            reinicializado na copia.                        ³±±
±±³          ³ cParam   = Nome do parametro que contem os campos informa- ³±±
±±³          ³            dos pelo usuario, que devem ser reinicializado  ³±±
±±³          ³            na copia.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Enchoice												  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Observacao:

No caso dos campos virtuais e necessario que o campo "pai" e o seu respctivo
virtual seja passado no array aCampo. Exemplo. Em uma determinada tabela existe
o campo do codigo do cliente e o nome do cliente e um campo virtual. Para
que ambos os campos sejam copiados corretamente e necessario que eles sejam
informados no array a campos.
*/
Function GAVMemory(cAlias, aCampos, cParam)
Local nInd     := 0  // Indexador de laco For/Next
Local cMemo    := "" // Auxiliar para criacao da variavel de memoria referente ao campo MEMO
Local cCpos    := ""
Local aCposAux := {}
Local nI       := 0

Default cParam := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o parametro "aCampos" nao for passado todos os campos    ³
//³serao copiados                  				                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := Iif(ValType(aCampos)== "U", {}, aCampos)

If !Empty(cParam)
	cCpos := GetMV(cParam,,"")
	If !Empty(cCpos)
		aCposAux := GavStr2Arr(cCpos, ",")
		
		For nI := 1 To Len(aCposAux)
			If aScan(aCampos, aCposAux[nI]) == 0
				AAdd(aCampos, aCposAux[nI])
			EndIf
		Next nI	
	EndIf
EndIf	

SX3->(DbSetOrder(1))
SX3->(MsSeek(cAlias))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o SX3 para criacao das variaveis de memoria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == cAlias
	If SX3->X3_CONTEXT == "V" 	// Campo virtual
		If !Empty(SX3->X3_RELACAO) .And. aScan(aCampos, TRIM(SX3->X3_CAMPO)) == 0
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO), &(AllTrim(SX3->X3_RELACAO)))
		Else
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO), CriaVar(Trim(SX3->X3_CAMPO), .F. ))
		Endif
	Else
		If aScan(aCampos, TRIM(SX3->X3_CAMPO)) > 0
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO), CriaVar(Trim(SX3->X3_CAMPO)))
		Else
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO), (cAlias)->&( Trim(SX3->X3_CAMPO) ) )
		EndIf
	Endif
	SX3->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa variaveis para campos Memos Virtuais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemosGAV") == "A"
	For nInd := 1 To Len(aMemosGAV)
		cMemo := aMemosGAV[nInd][2]
		
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next
	
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVNomUsu ºAutor  ³Alexandre B. Silva  º Data ³  04/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa o codigo do usuario passado como parametro e       º±± 
±±º          ³ retorna o nome do mesmo.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
*/
Function GAVNomUsu(cCodUsu)

Local cNomUsu := " "

PswOrder(1)
                   
If PswSeek(cCodUsu,.T.)

	cNomUsu := PswRet()[1][2]
	
EndIf

Return cNomUsu
              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVIDUsu  ºAutor  ³Alexandre B. Silva  º Data ³  28/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa o nome do usuario passado como parametro e         º±± 
±±º          ³ retorna o ID do mesmo.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
*/
Function GAVIDUsu(cNomUsu)

Local cIDUsu := " "       

Default cNomUsu := substr(cUsuario,7,15)

PswOrder(2)
                   
if PswSeek(cNomUsu,.T.)

	cIDUsu := PswID()
	
endif

Return cIDUsu

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GAVTemChav³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe determinada chave em um alias            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GAVTemChav(cAlias,cChave,xOrdem,lMenAchou,lMenNAchou        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : cAlias -> Alias a ser pesquisado
             cChave -> Chave de pesquisa
             xOrdem -> Índice de pesquisa. Pode ser numérico (ordem) ou alfa (nickname)
             lMenAchou -> Indica se exibirá mensagem quando encontrar a chave
             lMenNAchou -> Indica se exibirá mensagem quando não encontrar a chave
             lVerBloq -> Indica se fara verificacao de campo de bloqueio
             lPosiciona -> Indica se mantem a tabela posicionada caso encontre o registro
/*/

Function GAVTemChav(cAlias,cChave,xOrdem,lMenAchou,lMenNAchou,lVerBloq,lPosiciona)

Local lRet := .T.
Local aArea := GetArea()
Local nRecno := 0
                                          
Default cAlias := "SX5" // Se não for passado alias, procura no X5
Default cChave := ""
Default xOrdem := 1
Default lMenAchou := .F.
Default lMenNAchou := .F.
Default lVerBloq := .T.
Default lPosiciona := .F.


If !Empty(cChave) // S´faz a validação se houver conteúdo 

	If ValType(xOrdem)=="N"
	
		(cAlias)->(DbSetOrder(xOrdem))
	
	Else
	
		(cAlias)->(DbOrderNickName(xOrdem))
	
	EndIf
	     
	lRet := (cAlias)->(DbSeek(xFilial(cAlias)+cChave))
	
	If lRet 
	
		nRecno := (cAlias)->(Recno())

		If lMenAchou // Verificacao de chave duplicada
	
			Help("",1,"JAGRAVADO")
			
		ElseIf lMenNAchou .And. lVerBloq // Verificacao de indice
		
			lRet := RegistroOk(cAlias)
			
		EndIf
	
	ElseIf lMenNAchou
	
		Help("",1,"REGNOIS")
	
	EndIf
	
EndIf
	
RestArea(aArea)     

If lPosiciona .And. nRecno != 0

	(cAlias)->(DbGoTo(nRecno))
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKCOMPSX ºAutor  ³Fernando Salvatori  º Data ³ 07/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a comparacao dos arquivos SXs.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ Nenhum.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno.  ³ Nenhum.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKCOMPSX()
Local oWizard                     	                     	//Objeto Wizard
Local oOk      := LoadBitmap( GetResources(), "LBOK" )  	//Desenho de Check Box Selecionado
Local oNo      := LoadBitmap( GetResources(), "LBNO" )  	//Desenho de Checo Box Apagado
Local cVar     := ""                                   		//Var Auxiliar
Local aAreaSM0 := {}										//Guarda area do sistema
Local lOk      := .F.										//Confirmacao do processamento
//Folder 1
Local cText1   := ""               							//Mensagem principal
//Folder 2
Local oDirOri, cDirOri   	:= Space(100)   					//Diretorio de Origem
Local oDirDest, cDirDest 	:= Space(100) 						//Diretorio de Destino
Local oChkUpper, lChkUpper := .T.								// Utilizar função UPPER (sem diferenciar maisc./minusc.)
Local oChkCabec, lChkCabec := .F.								// Ignora cabeçalho no relatório (não imprime cabec)
//Folder 3
Local oListSXs, aListSXs 	:= {}   						//ListBox com os arquivos SXs que deverao ser comparados.
//Folder 4
Local oListEmp1, aListEmp1  := {}   						//ListBox com a empresa origem para serem comparados.
Local oListEmp2, aListEmp2  := {}   						//ListBox com a empresa destino para serem comparados.

cText1 := STR0004//"Este programa tem por objetivo, auxiliar na comparacao dos arquivos de dicionario de um determinado diretorio, para isso, preencha corretamente a parametrização exigida pelo programa logo adiante."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array aListSXs com os arquivos do Dicionario do sistema           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aListSXs,{.F.,"SIX",STR0005 ,"","" })//"Dicionario de Indices"
AAdd( aListSXs,{.F.,"SX1",STR0006 ,"","" })//"Dicionario de Perguntas"
AAdd( aListSXs,{.F.,"SX2",STR0007 ,"","" })//"Dicionario de Arquivos"
AAdd( aListSXs,{.F.,"SX3",STR0008 ,"","" })//"Dicionario de Dados"
AAdd( aListSXs,{.F.,"SX6",STR0009 ,"","" })//"Dicionario de Parametros"
AAdd( aListSXs,{.F.,"SX7",STR0010 ,"","" })//"Dicionario de Gatilhos"
AAdd( aListSXs,{.F.,"SX9",STR0011 ,"","" })//"Dicionario de Integridade Referencial"
AAdd( aListSXs,{.F.,"SXA",STR0012 ,"","" })//"Dicionario de Folder"
AAdd( aListSXs,{.F.,"SXB",STR0013 ,"","" })//"Dicionario de Consulta Padrão"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de empresas conforme disponivel no SIGAMAT da maquina server. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SM0")
aAreaSM0 := GetArea()

dbSetOrder(1)
dbGotop()

Do While !Eof()
	If Empty( aListEmp1 ) .Or. aScan(aListEmp1,{|ExpA1| ExpA1[2] == M0_CODIGO}) <= 0
		AAdd(aListEmp1,{.F.,M0_CODIGO,AllTrim(M0_FILIAL)+"/"+AllTrim(M0_NOME)})
	EndIf
	
	dbSkip()
EndDo

aListEmp2 := aClone(aListEmp1)

RestArea(aAreaSM0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 1                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE WIZARD oWizard TITLE STR0014 HEADER " " MESSAGE " " TEXT cText1 PANEL NEXT {|| .T.} FINISH {|| .T.}//"Ferramenta de comparacao de dicionários"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 2                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER STR0015 MESSAGE STR0016 PANEL BACK {|| .T.} NEXT {|| .T.  } FINISH {|| .T.} EXEC {|| .T.}//"Diretório dos dicionarios"//"Selecione abaixo os diretórios de origem e destino dos dicionários para comparação."

@ 030,050 SAY STR0017 SIZE 150,9 OF oWizard:oMPanel[2] PIXEL//"Diretorio de Origem:"
@ 040,050 GET oDirOri VAR cDirOri    SIZE 150,9 PICTURE "@!" OF oWizard:oMPanel[2] VALID .T. WHEN .F. PIXEL
DEFINE SBUTTON FROM 40,200 TYPE 14 ACTION (cDirOri := cGetFile(,,0,"SERVIDOR\",.T.,GETF_RETDIRECTORY+GETF_ONLYSERVER),oDirOri:Refresh()) ENABLE OF oWizard:oMPanel[2] PIXEL

@ 060,050 SAY STR0018 SIZE 150,9  OF oWizard:oMPanel[2] PIXEL//"Diretorio de Destino:"
@ 070,050 GET oDirDest VAR cDirDest   SIZE 150,9 PICTURE "@!" OF oWizard:oMPanel[2] VALID .T. WHEN .F. PIXEL
DEFINE SBUTTON FROM 70,200 TYPE 14 ACTION (cDirDest := cGetFile(,,0,"SERVIDOR\",.T.,GETF_RETDIRECTORY+GETF_ONLYSERVER),oDirDest:Refresh()) ENABLE OF oWizard:oMPanel[2] PIXEL

@ 090,050 CHECKBOX oChkUpper VAR lChkUpper SIZE 150,9 PIXEL OF oWizard:oMPanel[2] PROMPT STR0058 // "Ignorar maiúsculas/minúsculas no conteúdo dos campos."
@ 110,050 CHECKBOX oChkCabec VAR lChkCabec SIZE 150,9 PIXEL OF oWizard:oMPanel[2] PROMPT "Ignorar cabeçalho para relatório"                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 3                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER STR0008 MESSAGE STR0019 PANEL BACK {||.T.} NEXT {|| .T. } FINISH {|| .T.} EXEC {|| .T.}//"Dicionário de dados"//"Selecione os dicionários de dados que deseja comparar"

@ 10,50 LISTBOX oListSXs VAR cVar Fields HEADER "",STR0020,STR0021 SIZE 200,120 ON DBLCLICK (aListSXs[oListSXs:nAt,1] := !aListSXs[oListSXs:nAt,1]) OF oWizard:oMPanel[3] PIXEL//"Alias"//"Descricao"

oListSXs:SetArray(aListSXs)
oListSXs:bLine := { || {IIf(aListSXs[oListSXs:nAt,1],oOk,oNo),aListSXs[oListSXs:nAt,2],aListSXs[oListSXs:nAt,3]}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Painel 4                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER STR0022 MESSAGE STR0023 PANEL BACK {|| .T.} NEXT {|| .T. } FINISH {|| lOk := BMKSXVLD(cDirOri,cDirDest,aListSXs,aListEmp1,aListEmp2) } EXEC {|| .T.}//"Empresa "//"Selecione a empresa que será comparada."

@ 01,10 SAY STR0024 SIZE 150,9  OF oWizard:oMPanel[4] PIXEL//"Empresa Origem:"
@ 10,10 LISTBOX oListEmp1 VAR cVar Fields HEADER "",STR0022,STR0021 SIZE 130,120 ON DBLCLICK (aEval(aListEmp1,{|ExpA1| ExpA1[1] := .F.}),aListEmp1[oListEmp1:nAt,1] := !aListEmp1[oListEmp1:nAt,1]) OF oWizard:oMPanel[4] PIXEL//"Empresa"//"Descricao"

oListEmp1:SetArray(aListEmp1)
oListEmp1:bLine := { || {IIf(aListEmp1[oListEmp1:nAt,1],oOk,oNo),aListEmp1[oListEmp1:nAt,2],aListEmp1[oListEmp1:nAt,3]}}

@ 01,150 SAY STR0025 SIZE 150,9  OF oWizard:oMPanel[4] PIXEL//"Empresa Destino:"
@ 10,150 LISTBOX oListEmp2 VAR cVar Fields HEADER "",STR0022,STR0021 SIZE 130,120 ON DBLCLICK (aEval(aListEmp2,{|ExpA1| ExpA1[1] := .F.}),aListEmp2[oListEmp2:nAt,1] := !aListEmp2[oListEmp2:nAt,1]) OF oWizard:oMPanel[4] PIXEL//"Empresa//"Descricao"

oListEmp2:SetArray(aListEmp2)
oListEmp2:bLine := { || {IIf(aListEmp2[oListEmp2:nAt,1],oOk,oNo),aListEmp2[oListEmp2:nAt,2],aListEmp2[oListEmp2:nAt,3]}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa Wizard do sistema.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE WIZARD oWizard CENTERED VALID {|| .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso os dados sejam confirmados, realiza a comparacao do sistema          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	Processa({|| BMKSXCMP(cDirOri,cDirDest,aListSXs,aListEmp1,aListEmp2,lChkUpper, lChkCabec)})
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKSXVLD  ºAutor  ³Fernando Salvatori  º Data ³ 07/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida as informacoes digitadas.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BMKCOMPSX                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BMKSXVLD(cDirOri,cDirDest,aListSXs,aListEmp1,aListEmp2)
Local cEmpOri := ""
Local cEmpDes := ""
Local nX      := 0

If Empty( cDirOri )
	MsgStop(STR0026,STR0027)//"É necessário informar o diretorio de origem."//"Atenção"
	Return .F.
EndIf

If Empty( cDirDest )
	MsgStop(STR0028,STR0027)//"É necessário informar o diretorio de destino."//"Atenção"
	Return .F.
EndIf

If aScan( aListSXs,{|ExpA1| ExpA1[1] == .T.} ) <= 0
	MsgStop(STR0029,STR0027)//"É necessário escolher os dicionários que deseja comparar."//"Atenção"
	Return .F.
EndIf

If aScan( aListEmp1,{|ExpA1| ExpA1[1] == .T.} ) <= 0
	MsgStop(STR0030,STR0027)//"É necessário informar a empresa origem para comparação."//"Atenção"
	Return .F.
EndIf

If aScan( aListEmp2,{|ExpA1| ExpA1[1] == .T.} ) <= 0
	MsgStop(STR0031,STR0027)//"É necessário informar a empresa destino para comparação."//"Atenção"
	Return .F.
EndIf         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os arquivos selecionados existem nos diretorios configurados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cEmpOri := aListEmp1[aScan(aListEmp1,{|ExpA1| ExpA1[1] == .T.})][2]
cEmpDes := aListEmp2[aScan(aListEmp2,{|ExpA1| ExpA1[1] == .T.})][2]

For nX := 1 to Len( aListSXs )
	If aListSXs[nX][1]
		If !File( cDirOri + aListSXs[nX][2] + cEmpOri + "0"+GetDBExtension() )
			MsgStop(STR0032+aListSXs[nX][2] + cEmpOri + "0"+STR0033,STR0027)//"O arquivo "//" não foi encontrado no diretório de origem."//"Atenção"
			Return .F.
		EndIf         
		
		If !File( cDirDest + aListSXs[nX][2] + cEmpDes + "0"+GetDBExtension() )
			MsgStop(STR0032+aListSXs[nX][2] + cEmpDes + "0"+STR0034,STR0027)//"O arquivo "//" não foi encontrado no diretório de destino."//"Atenção"
			Return .F.
		EndIf
	EndIf
Next nX

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKSXCMP  ºAutor  ³Fernando Salvatori  º Data ³ 07/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera log de inconsistencias.                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BMKCOMPSX                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BMKSXCMP(cDirOri,cDirDest,aListSXs,aListEmp1,aListEmp2,lChkUpper, lChkCabec)
Local nX      := 0 									//Contador do sistema
Local nY      := 0 									//Contador do sistema
Local cIndex  := ""                                	//Chave de cada arquivo selecionado
Local aStruct := {}                             	//Estrutura do sistema
Local lDif    := .F.                              	//Controle pra identificar se houve diferenca no arquivo
Local lCab    := .F.                              	//Controle para impressao do cabecalho do carquivo
Local nLin    := 80                               	//Guarda a Len do arquivo SX
Local nLenSX  := Len( aListSXs )    				//Qtd de Registros da array aListSXs
Local nLenEmp := Len( aListEmp1 )    				//Qtd de Registros da array aListSXs
Local cEmpOri := aListEmp1[aScan(aListEmp1,{|ExpA1| ExpA1[1] == .T.})][2] //Empresa origem
Local cEmpDes := aListEmp2[aScan(aListEmp2,{|ExpA1| ExpA1[1] == .T.})][2] //Empresa Destino
Local cDesc1       := STR0035											//Descricao do Relatorio//"Comparacao de arquivos de dicionario de dados."
Local cDesc2       := ""                                               	//Descricao do Relatorio
Local cDesc3       := ""                                              	//Descricao do Relatorio
Local titulo       := STR0035											//Titulo do SetPrint//"Comparacao de arquivos de dicionario de dados."
Local Cabec1       := ""                                              	//Cabecalho 1 do Relatorio
Local Cabec2       := ""                                              	//Cabecalho 2 do Relatorio
Local cCampOri 	 := ""                         // Conteudo do campo do arquivo de origem               
Local cCampDes		 := ""                         // Conteudo do campo do arquivo de destino              
Local aIndSXs	:= {}
// Layout da linha de impressão
Local cCabec	:= "TAB  CHAVE                              VLR. CHAVE       CAMPO         CONTEUDO NA ORIGEM                                                                   CONTEUDO NO DESTINO"
Local cLinha	:= "###  #################################  ###############  ############  ###################################################################################  ###################################################################################"
Local aLinha 	:= {} // Array que conterá os dados de impressão
Local bCabec	:= If(lChkCabec,Nil,{ || nLin := 5 })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array de indices espeficicos de busca                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aIndSXs,"CHAVE")								//"Dicionario de Indices"
AAdd( aIndSXs,"X1_GRUPO+X1_ORDEM")					//"Dicionario de Perguntas"
AAdd( aIndSXs,"X2_CHAVE")							//"Dicionario de Arquivos"
AAdd( aIndSxs,"X3_CAMPO")							//"Dicionario de Dados"
AAdd( aIndSxs,"X6_VAR")								//"Dicionario de Parametros"
AAdd( aIndSxs,"X7_CAMPO+X7_SEQUENC")				//"Dicionario de Gatilhos"
AAdd( aIndSxs,"X9_DOM+X9_CDOM")						//"Dicionario de Integridade Referencial"
AAdd( aIndSxs,"XA_ALIAS+XA_ORDEM")      			//"Dicionario de Folder"
AAdd( aIndSxs,"XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA")	//"Dicionario de Consulta Padrão"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Private utilizadas dentro da SetPrint (NAO REMOVER)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lEnd       := .F.                                             	//Controle para aborto do relatorio
Private lAbortPrint:= .F.												//Controle para aborto do relatorio
Private CbTxt      := ""                                               	//Private utilizada em SetPrint
Private limite     := 232                                             	//Limite de Coluna
Private tamanho    := "G"                                             	//Tamanho do Relatorio
Private nomeprog   := "BMKCOMPCX"                                      	//Nome do Programa
Private nTipo      := 18                                              	//Tipo de Compressao
Private aReturn    := { STR0036, 1, STR0037, 2, 2, 1, "", 1}			//Var que guarda o retorno do SetPrint
Private nLastKey   := 0                                               	//Ultima tecla digitada
Private cbcont     := 00                                               	//Var de Controle SetPrint
Private CONTFL     := 01												//Var de Controle SetPrint
Private m_pag      := 01												//Var de Controle SetPrint
Private wnrel      := "BMKCOMPCX"										//Var de Controle SetPrint

dbSelectArea("SX3") //Alias para uso da funcao SetPrint

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao SetPrint para configuracao de impressao.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint("SX3",NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,Tamanho,,.F.)

If nLastKey == 27
	Return .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as configuracoes de Impressao.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,"SX3")

If nLastKey == 27
	Return .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena Regua                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(nLenSX)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a abertura dos arquivos selecionados e faz sua indexacao          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nLenSX
	IncProc(STR0038)//"Abrindo area temporaria"
	
	aListSXs[nX][4] := aListSXs[nX][2] + cEmpOri + "0"
	aListSXs[nX][5] := aListSXs[nX][2] + cEmpDes + "0"
	
	If aListSXs[nX][1]
//		dbSelectArea(aListSXs[nX][2])
		cIndex := aIndSxs[nX]
		
		dbUseArea (.T.,,cDirOri + aListSXs[nX][4],"TMPORI"+aListSXs[nX][2])
		IndRegua("TMPORI"+aListSXs[nX][2],"TMPORI"+aListSXs[nX][2],cIndex)
		dbGotop()
		
		dbUseArea (.T.,,cDirDest + aListSXs[nX][5],"TMPDES"+aListSXs[nX][2])
		IndRegua("TMPDES"+aListSXs[nX][2],"TMPDES"+aListSXs[nX][2],cIndex)
		dbGotop()
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena Regua                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(nLenSX)

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	if ! lChkCabec
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	endif
	nLin := 5
	@ nLin,0 psay cCabec
	nLin += 2
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Comparacao dos arquivos selecionados                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nLenSX
	IncProc(STR0039)//"Comparando registros da base"
	
	If aListSXs[nX][1]
		dbSelectArea("TMPORI"+aListSXs[nX][2])
		aStruct := dbStruct()
		
		ProcRegua(RecCount())
		
		lDif := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Impressao do cabecalho do arquivo selecionado.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		@ nLin,5 PSAY __PrtFatLine()
//		nLIn += 1
/*		
		@ nLin,5 PSAY STR0040+cDirOri+aListSXs[nX][4]//"Arquivo Origem: "
		nLin += 1
		@ nLin,5 PSAY STR0041+cDirDest+aListSXs[nX][5]//"Arquivo Destino: "
		nLin += 1		
		
		@ nLin,5 PSAY STR0042+aListSXs[nX][2]//"Tabela: "
		nLin += 1
		
		@ nLin,5 PSAY STR0043+IndexKey()//"Chave de pesquisa: "
		nLin += 2
*/		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Percorre todo arquivo origem e faz comparacao com arquivo destino.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do While !Eof()
			IncProc(STR0044+aListSXs[nX][2])//"Analisando tabela "
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza pesquisa do registro de dentro da tabela origem.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("TMPDES"+aListSXs[nX][2])
			If dbSeek( ( "TMPORI"+aListSXs[nX][2] )->&(IndexKey()) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Faz a comparacao de campo a campo de cada registro dos SXs.               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nY := 1 to Len( aStruct )
				
					aLinha := {}
				
					cCampoOri := ( 'TMPORI'+aListSXs[nX][2] )->&(aStruct[nY][1])
					
					if ValType(cCampoOri) == "N"
						cCampoOri := Str(cCampoOri)
					endif
					
					cCampoOri := if(lChkUpper,Upper(cCampoOri),cCampoOri)
					
					cCampoDes := ( 'TMPDES'+aListSXs[nX][2] )->&(aStruct[nY][1])
					
					if ValType(cCampoDes) == "N"
						cCampoDes := Str(cCampoDes)
					endif					
					
					cCampoDes := if(lChkUpper,Upper(cCampoDes),cCampoDes)					
					
					If StrTran(cCampoOri," ","") != StrTran(cCampoDes," ","")
/*						
						If !lCab
							If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
								if ! lChkCabec
									Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
									nLin := 5
								endif
							Endif
							
							@ nLin,5 PSAY STR0045+( "TMPORI"+aListSXs[nX][2] )->&(IndexKey())//"Registro para pesquisa: "
							nLin ++
							
							lCab := .T.
							
						EndIf
*/						
						aLinha := {aListSXs[nX][2],; // Tabela
										IndexKey(),; // Chave de pesquisa (campos)
										( "TMPORI"+aListSXs[nX][2] )->&(IndexKey()),; // Chave (valor)
										aStruct[nY][1], ; // Campo
										cCampoOri, ; // Conteúdo origem
										cCampoDes } // Conteúdo destino
										
						FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
/*
						@ nLin,5 PSAY aStruct[nY][1] + STR0046 + cCampoOri //" Origem: "
						nLin += 1
						@ nLin,5 PSAY aStruct[nY][1] + STR0047 + cCampoDes //" Destino:"
						nLin += 2
*/						
						lDif := .T.
					EndIf
				Next nY
			Else
				
				/*
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso nao seja encontrado o registro, efetua impressao.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
					if ! lChkCabec
						Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
						nLin := 5
					endif
				Endif
				
				@ nLin,5 PSAY STR0045+( "TMPORI"+aListSXs[nX][2] )->&(IndexKey())//"Registro para pesquisa: "
				nLin += 1
				
				@ nLin,5 PSAY STR0048//"Não existe o registro identificado acima tabela destino"
				nLin += 2
				*/
				aLinha := {aListSXs[nX][2],; // Tabela
								IndexKey(),; // Chave de pesquisa (campos)
								( "TMPORI"+aListSXs[nX][2] )->&(IndexKey()),; // Chave (valor)
								"", ; // Campo
								"", ; // Conteúdo origem
								">>>>>> N A O   E N C O N T R A D O <<<<<<" } // Conteúdo destino
								
				FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)

				
				lDif := .T.
			EndIf
			
			lCab := .F.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Salta para o proximo registro para verificacao.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("TMPORI"+aListSXs[nX][2])
			dbSkip()
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a variavel lDif permanecer .F., indica que nao houve dif. no arquivo   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! lDif
			@ nLin,5 PSAY STR0049//"Nao foram encontrados diferencas nos registros da tabela selecionada."
			nLin += 1                                                   
		EndIf
		
		If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
			if ! lChkCabec
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 5
			endif
		Endif
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena Regua                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(nLenSX)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o fechamento dos arquivos e efetua limpeza dos dados.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nLenSX
	IncProc(STR0050)//"Fechando temporario"
	
	If aListSXs[nX][1]
		
		dbSelectArea("TMPORI"+aListSXs[nX][2])
		dbCloseArea()
		
		If File(cDirOri + "TMPORI"+aListSXs[nX][2] + OrdBagExt())
			FErase(cDirOri + "TMPORI"+aListSXs[nX][2] + OrdBagExt())
		EndIf
		
		dbSelectArea("TMPDES"+aListSXs[nX][2])
		dbCloseArea()
		
		If File(cDirOri + "TMPDES"+aListSXs[nX][2] + OrdBagExt())
			FErase(cDirOri + "TMPDES"+aListSXs[nX][2] + OrdBagExt())
		EndIf
		
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for impressao em disco..                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	If !lChkCabec
		OurSpool(wnrel)
	EndIf
Endif

MS_FLUSH()

dbSelectArea("SX3")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKHR2CENTºAutor  ³Alexandre B. Silva  º Data ³ 18/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Converte campo string no format HH:MM p/ horas centesimais º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      
Function BMKHr2Cent( cHoraMin )

Local nHrCent := 0.00
Local cTipApo := SuperGetMV("MV_GAVTPAP",.F.,"H")

Default cHoraMin := "0000"

if cTipApo == "H"

	nHrCent := Round(Val(Left(cHoraMin,2)) + (Val(Right(cHoraMin,2))/60),2)
	
else
     
	nHrCent := Val(cHoraMin)/60

endif

Return nHrCent


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKCENT2HRºAutor  ³Fernando Salvatori  º Data ³ 30/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte hora centesimal para hora formato HH:MM            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKCent2Hr( nHrCent, lSepara )
Local cHoraMin 	:= ""
Local cTipApo 	:= SuperGetMV("MV_GAVTPAP",.F.,"H")

Default nHrCent := 0
Default lSepara := .T.

nHrCent := Round(nHrCent,2)

If cTipApo == "H"

	cHoraMin := StrZero( Int( nHrCent ), 2 , 0 ) + IIf( lSepara, ":" , "" ) + ;
					StrZero( ((nHrCent - Int( nHrCent) ) * 0.6) * 100 , 2 , 0 )

Else
     
	cHoraMin := StrZero( nHrCent * 60 , 4 , 0 )

Endif

Return cHoraMin
                                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKArea   ºAutor  ³Ricardo Camargo     º Data ³ 12/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Armazena e retorna o status das areas (tabelas) no status   º±±
±±º          ³que estavam quando da manipulação das tabelas               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:		cAreas		>Armazenamento
							  - String delimitada por virgulas para armazenar
							    somente aquelas areas solicitadas.
							  - NIL, se desejar armazenar todas as áreas 
							    abertas
							>Restauração
							  - Array com os valores a serem restaurados
Retorno:		aAreas		>Armazenamento: array com o alias, indexord e 
						     recno das areas
							>Restauração: (.T.) se foram restauradas todas
							 as areas. (.F.) se foram encontradas uma ou mais 
							 áreas que não estão abertas.
*/                      
Function BMKArea( uAreas )

Local nTabs		:= 0
Local aAreas	:= {}
Local uUltTab
Local cAlias	:= Alias()
Local uRet

Default uAreas	:= ""
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
//³Armazena os valores.							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
if valtype( uAreas ) == "C"
               
	if empty( uAreas )		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Verifica quantas areas estão em uso			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
		do while .T.
			nTabs ++
			if ! ( uUltTab := Alias( nTabs ) ) == ""
				aadd( aAreas, { uUltTab, (uUltTab)->( IndexOrd() ), (uUltTab)->( Recno() ) } )
			else
				exit
			endif
		enddo

	else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Transforma a string em array     			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
	 	uUltTab := GAVSTR2ARR( uAreas, "," )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Verifica e armazena a área ativa se não selec. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
		if ascan( uUltTab, { |_x| upper(_x) == upper(cAlias) } ) == 0
			aadd( uUltTab, cAlias )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Armazena apenas as areas solicitadas			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
		if valtype( uUltTab ) == "A" .and. ! empty( uUltTab )
			aeval( uUltTab, {                                                  						;
								|_x|cAlias := alltrim( upper(_x ) ),								;
									if(                                       						;
										! select( cAlias ) == 0,                   					;
											aadd( aAreas, { cAlias, (cAlias)->( IndexOrd() ),     	;
																(cAlias)->( Recno() ) } ),    		;
											NIL                                						;
										)                                      						;
							} )
		endif 
    	
    	uRet := aAreas
    	
	endif

endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
//³Restaura as areas armazenadas				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
if valtype( uAreas ) == "A" .and. ! empty( uAreas )
	                                
	aRet := .T.
	
	aeval( uAreas, 	{ |_x| 	cAlias := _x[1],                        		;
							if( ! select( cAlias ) == 0,                	;
									( (cAlias)->( Dbsetorder( _x[2] ) ),	;
									(cAlias)->( Dbgoto( _x[3] ) ) ),      	;
								    uRet := .F.                          	;
							  )                                         	;
								                                        	;
			      	}                                                   	;
		 )
		
endif

Return uRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKInsOpc ºAutor  ³Ricardo Camargo     º Data ³ 14/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Avalia um Ponto de Entrada p/ adicionar botões ou rotinas   º±±
±±           ³à variável aButtons ou aRotina                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:		cEntPoint	>Nome do Ponto de entrada
				aOptions	>Array com as novas opções para aRotina ou aButtons
				[nOpc]		>Número da opção da selecionada no Mbrowse.
							 (somente para aRotina).  É passado como parâmetro
							 para tratamento no Ponto de Entrada.
Retorno:		Array		>Novo array com as novas opções adicionadas

OBS: 	Não há	necessidade de se passar o segundo parâmetro por referencia, mas
		também funciona.
*/                      
Function BmkInsOpc( cEntPoint, aOptions, nOpc )

Local aRet
Local aOpIns

Default cEntPoint 	:= ""
Default nOpc		:= -1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
//³Verifica se o array foi passado. Especialmente ³
//³para acrescentar botões, pois esta variável    ³
//³pode ter sido passada como valor NIL.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
if valtype( aOptions ) == "A"
	aRet := aclone( aOptions )
else
	aRet := {}		
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
//³Check se existe o ponto de entrada             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
if existblock( cEntPoint )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
	//³Avalia se retorno do PE é um array para não    ³
	//³causar erro na rotina chamadora.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
	if valtype( aOpIns := execblock( cEntPoint, .F., .F., nOpc ) ) == "A"
		aeval( aOpIns, { | _x | aadd( aRet, _x ) } )
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Apresenta uma mensagem ao consultor técnico    ³
		//³caso  retorno não seja um array                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
		MsgStop( 	STR0051 + cEntPoint	+ STR0056 + ; //'Atenção: O ponto de entrada "'###'" não retornou um Array. '
					STR0053 ) //'Por este motivo, não foram adicionadas novas opções.'
	endif
	
endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKInsTok ºAutor  ³Ricardo Camargo     º Data ³ 14/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa um ponto de entrada e acrescenta função no TudoOk   º±±
±±º    .     ³das rotinas                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:		cEntPoint	>Nome do Ponto de entrada.
				[nOpc]		>Número da opção da selecionada no Mbrowse. É passado
							 como parâmetro para tratamento no Ponto de Entrada.
Retorno:		String		>Função a executar no TudoOk.
*/                      
Function BmkInsTok( cEntPoint, nOpc )

Local cRet

Default cEntPoint 	:= ""
Default nOpc		:= -1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
//³Check se existe o ponto de entrada             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
if existblock( cEntPoint )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
	//³Avalia se retorno do PE nã é uma string para   ³
	//³não causar erro na rotina chamadora.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
	if ! valtype( cRet := execblock( cEntPoint, .F., .F., nOpc ) ) == "C"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$¿
		//³Apresenta uma mensagem ao consultor técnico    ³
		//³caso  retorno não seja uma string              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÈÔÈ$Ù
		MsgStop( 	STR0051 + cEntPoint	+ STR0057 + ; //'Atenção: O ponto de entrada "'###'" não retornou uma string. '
					STR0055 ) //'Por este motivo, não foram adicionadas novas funções.'
		cRet := NIL
	endif
	
endif

Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BMKOrdCols³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reordena aCols de acordo com o campo sequencia              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³BMKOrdCols(oObjGet,aHeadTmp,aColsTmp)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	oObjGet -> Objeto MsGetDados ativo
					aHeadTmp -> aHeader da MsGetDados (default = aHeader)
					aColsTmp -> aCols da MsGetDados (default = aCols)
/*/

Function BMKOrdCols(oObjGet,aHeadTmp,aColsTmp)
Local nLenCol	:= 0
Local nInd		:= 1
Local nPosDel	:= 0

DEFAULT aColsTmp := aClone(aCols)
DEFAULT aHeadTmp := aClone(aHeader)


nLenCol	:= Len( aColsTmp )
nPosDel	:= Len( aHeadTmp ) + 1

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordenação automática da aCols, permitindo a alteração da ordem³
//³das linhas pelo usuário.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

// Adiciona ao campo sequencia o índice invertido do aCols 
aEval(aColsTmp, {|x,y| aColsTmp[y][1] := StrZero(Val(x[1]),2) + StrZero(If(x[nPosDel],Val(x[1]),nLenCol--),2) } )
// Ordena aCols
aSort(aColsTmp,,, {|x,y| x[1] < y[1]} )
// Renumera o campo sequencia do aCols
aEval(aColsTmp, {|x,y| aColsTmp[y][1] := StrZero(If(x[nPosDel],Val(Left(x[1],2)),nInd++),2) } ) 
// Atualiza tela
oObjGet:Refresh()

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BMKMarkCol³ Autor ³ Alexandre B. Silva    ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Insere BitMap em determinada posicao do acols               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³BMKMarkCol(aHeadTmp,aColsTmp,oBitMap,nPosicao)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	aHeadTmp => aHeader a ser utilizado (default = aHeader)
					aColsTmp => aCols a ser utilizado (default = aCols)
					oBitMap  => objeto bitmap a ser inserido
					nPosicao => posicao do acols a ser inserido o objeto (default = 1)
/*/                                                                              
Function BMKMarkCol(aHeadTmp,aColsTmp,oBitMap,nPosicao)

Local lRet		:= .T.
Local nLenHead	:= 0

DEFAULT aHeadTmp 	:= aClone(aHeader)
DEFAULT aColsTmp 	:= aClone(aCols)
DEFAULT nPosicao	:= 1
               
nLenHead	:= Len(aHeadTmp)

If lRet := (ValType(oBitMap) == "O")

	aSize(aHeadTmp,nLenHead+1)

	If nPosicao > nLenHead
	
		nPosicao	:= Len(aHeadTmp)		
	
	Else

		aIns(aHeadTmp,nPosicao)        
		
	EndIf                       
	
	nLenHead	:= Len(aHeadTmp)
	
	aHeadTmp[nPosicao] := Array(17)

	aFill(aHeadTmp[nPosicao],"")

	aHeadTmp[nPosicao][2] := "OBJGET"
	aHeadTmp[nPosicao][3] := "@BMP"
	aHeadTmp[nPosicao][4] := 2
	aHeadTmp[nPosicao][5] := 0
	aHeadTmp[nPosicao][8] := "C"

	aEval(aColsTmp, { |_x| aSize(_x,nLenHead+1), aIns(_x,nPosicao), _x[nPosicao] := oBitMap } ) 
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BMKSeqCol ³ Autor ³ Alexandre B. Silva    ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Insere coluna de sequencia (numeracao) no acols             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³BMKMarkCol(aHeadTmp,aColsTmp,cTitulo,nTam,nPosicao)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	aHeadTmp => aHeader a ser utilizado (default = aHeader)
					aColsTmp => aCols a ser utilizado (default = aCols)
					cTitulo  => titulo da coluna (default = "")
					nTam		=> tamanho da numeracao (default = 6)
					nPosicao => posicao do acols a ser inserido a sequencia (default = 1)
/*/                                                                              
Function BMKSeqCol(aHeadTmp,aColsTmp,cTitulo,nTam,nPosicao)

Local lRet		:= .T.
Local nLenHead	:= 0
Local nSeq		:= 0

DEFAULT aHeadTmp 	:= aClone(aHeader)
DEFAULT aColsTmp 	:= aClone(aCols)
DEFAULT nPosicao	:= 1
DEFAULT cTitulo	:= ""
DEFAULT nTam		:= 6
               
nLenHead	:= Len(aHeadTmp)

aSize(aHeadTmp,nLenHead+1)

If nPosicao > nLenHead

	nPosicao	:= Len(aHeadTmp)		

Else

	aIns(aHeadTmp,nPosicao)        
	
EndIf                       
	
nLenHead	:= Len(aHeadTmp)

aHeadTmp[nPosicao] := Array(17)

aFill(aHeadTmp[nPosicao],"")

aHeadTmp[nPosicao][1] := cTitulo
aHeadTmp[nPosicao][3] := "@!"
aHeadTmp[nPosicao][4] := nTam
aHeadTmp[nPosicao][5] := 0
aHeadTmp[nPosicao][8] := "C"

aEval(aColsTmp, { |_x| aSize(_x,nLenHead+1), aIns(_x,nPosicao), _x[nPosicao] := StrZero(++nSeq,nTam) } ) 

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKMem2ArrºAutor  ³Fernando Salvatori  º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Le conteudo de campo memo, e gera uma array                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ BMKMem2Arr(ExpM1,ExpN2)                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpM1 - Texto do campo Memo                                º±±
±±º          ³ ExpN2 - Valor default de caracteres para quebra do memo.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - Texto do campo Memo em Array                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKMem2Arr(mTextMemo, nQuebra)
Local nTamLin			//Tamanho Real da Linha
Local aRet := {}		//Retorno da Funcao
Default nQuebra := 80	//Quebra default para o Memo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorro toda linha String                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While ! Empty( mTextMemo )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tamanho da Linha                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamLin := nQuebra 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso encontre uma quebra de linha que seja maior que o espaco desejado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If At(CRLF, mTextMemo) > 0 .And. At(CRLF, mTextMemo) > nQuebra
	
		Do While nTamLin > 0
			If Empty(SubStr(mTextMemo,nTamLin,1))
				Exit
			EndIf   
			nTamLin -= 1
		EndDo
		
		nTamLin := If(nTamLin == 0,nQuebra,nTamLin)
		
		AAdd(aRet, Left(SubStr(mTextMemo, 1, nTamLin) + Space(nQuebra), nQuebra))
		mTextMemo := SubStr(mTextMemo, nTamLin+1, Len(mTextMemo))
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se encontrar uma quebra de linha que esteja no padrao de quebra          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf At(CRLF, mTextMemo) > 0
	
		AAdd(aRet, Left(SubStr(mTextMemo, 1, At(CRLF, mTextMemo) - 1) + Space(nQuebra), nQuebra))
		nTamLin := Min(nQuebra,At(CRLF, mTextMemo) + 2 )
		mTextMemo := SubStr(mTextMemo, nTamLin, Len(mTextMemo))
		
	ElseIf At(Chr(10), mTextMemo) > 0
	
		AAdd(aRet, Left(SubStr(mTextMemo, 1, At(Chr(10), mTextMemo) - 1) + Space(nQuebra), nQuebra))
		nTamLin := Min(nQuebra, At(Chr(10), mTextMemo)+1 )
		mTextMemo := SubStr(mTextMemo, nTamLin, Len(mTextMemo))
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao tiver quebras, retira o espaco maximo da linha para o Array.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
	
		Do While nTamLin > 0
			If Empty(SubStr( mTextMemo , nTamLin , 1))
				Exit
			EndIf   
			nTamLin -= 1
		EndDo          
		
		nTamLin := If(nTamLin == 0,nQuebra,nTamLin)

		AAdd(aRet, Left(SubStr(mTextMemo, 1, nTamLin) + Space(nQuebra), nQuebra))
		mTextMemo := SubStr(mTextMemo, nTamLin + 1, Len(mTextMemo))
		
	Endif
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tira espacos em brancos do final                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nTamLin := Len(aRet) To 1 Step - 1	
	If ! Empty( aRet[nTamLin] )
		Exit
	Endif
Next nTamLin
	
aRet := aClone( aSize(aRet, nTamLin) )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKSomaGdeºAutor  ³Alexandre B. Silva  º Data ³ 23/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma dois numeros representados em strings                 º±±
±±º          ³ (Inteiros)                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ BMKSomaGde(cNumero1,cNumero2)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cNumero1 - Primeiro valor da soma (string)                 º±±
±±º          ³ cNumero2 - Segundo valor da soma (string)                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ cSomaNum - Soma dos dois número (string)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKSomaGde(cNumero1,cNumero2)

Local cSomaNum	:= ""
Local aNumero1	:= {}
Local aNumero2	:= {}
Local nCalc		:= 0
Local nSobra	:= 0
Local nLoop		:= 0
Local nLen		:= 0

Default cNumero1	:= '0'
Default cNumero2	:= '0'

nLen	:= If(Len(cNumero1)>Len(cNumero2),Len(cNumero1),Len(cNumero2))

cNumero1 := Padl(cNumero1,nLen,'0')
cNumero2	:= Padl(cNumero2,nLen,'0')

For nLoop := 1 to nLen

	aAdd(aNumero1,Val(Substr(cNumero1,nLoop,1)))
	aAdd(aNumero2,Val(Substr(cNumero2,nLoop,1)))
	
Next nLoop          

For nLoop	:= nLen to 1 Step -1

	nCalc	:= aNumero1[nLoop]+aNumero2[nLoop]+nSobra
	cSomaNum := Str(nCalc%10,1) + cSomaNum
	nSobra	:= Int(nCalc/10)
	
Next nLoop

If nSobra != 0

	cSomaNum	:= Str(nSobra,1) + cSomaNum
	
EndIf

Return cSomaNum

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKLogErr ºAutor  ³Fernando Salvatori  º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exibe uma tela com erros de inconsistencia.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ BMKLogErr(ExpA1,ExpL2)                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpM1 - Array contendo os erros encontrados.               º±±
±±º          ³ ExpL2 - Exibe botao de impressao.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKLogErr(aLogErr, lImprime)
Local oDlgErr,oListErr
Local oFonte
Local nOpcErr := 0

Default aLogErr := {""}
Default lImprime := .T.

DEFINE FONT oFonte NAME "Courier New"

aEval( aLogErr,{|x| x := PadR(x,80) })

DEFINE MSDIALOG oDlgErr FROM  100,4 TO 398,600 TITLE STR0059 PIXEL//"Inconsistências no processamento"

@ 05,05 TO 120,295 PIXEL
@ 15,10 SAY STR0060 SIZE 300,9 of oDlgErr PIXEL//"Existem divergências durante o processamento solicitado. Verifique o LOG abaixo:"

@ 25,10 LISTBOX oListErr FIELDS HEADER STR0061 SIZE 280,80 OF oDlgErr PIXEL FONT oFonte//"Descrição"
oListErr:SetArray(aLogErr)
oListErr:bLine := {|| {aLogErr[oListErr:nAt]} }
oListErr:Refresh()

If lImprime
	DEFINE SBUTTON FROM 130,230 TYPE 6 ACTION ( oDlgErr:End(),nOpcErr := 1 ) ENABLE OF oDlgErr PIXEL
EndIf

DEFINE SBUTTON FROM 130,265 TYPE 2 ACTION (oDlgErr:End(),nOpcErr := 2) ENABLE OF oDlgErr PIXEL

ACTIVATE MSDIALOG oDlgErr CENTERED

If nOpcErr == 1
	BMKImpLog(aLogErr)
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BMKImpLog ºAutor  ³Fernando Salvatori  º Data ³ 27/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime Log de inconsistencia                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKImpLog(aLogErr)
Local cDesc1		:= STR0062//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2		:= STR0063//"de acordo com os parametros informados pelo usuario."
Local cDesc3		:= STR0064//"Log de Erro"
Local cPict			:= ""
Local titulo		:= STR0064//"Log de Erro"
Local nLin			:= 80
Local Cabec1		:= ""
Local Cabec2		:= ""
Local imprime		:= .T.
Local aOrd 			:= {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "BMKLOG" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0065, 1, STR0066, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey     := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "BMKLOG" // Coloque aqui o nome do arquivo usado para impressao em disco

dbSelectArea("FSP")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint("FSP",NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,"FSP")

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| BmkDetLog(Cabec1,Cabec2,Titulo,nLin,aLogErr) },Titulo)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³BMKDetLog º Autor ³ Fernando Salvatori º Data ³  27/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Impressao do LOG                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BMKImpLog                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BMKDetLog(Cabec1,Cabec2,Titulo,nLin,aLogErr)
Local nLoop := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Regua.                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua( Len( aLogErr) )

For nLoop := 1 to Len( aLogErr )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0067//"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
		@nLin,01 PSAY STR0068//"Existem divergências durante o processamento solicitado. Verifique o LOG abaixo:"
		nLin += 2
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao de inconsistencias.                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,01 PSAY aLogErr[nLoop]
	nLin := nLin + 1
	
Next nLoop

Roda(CbCont,cbtxt,Tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³BMKIni    º Autor ³ Ricardo Camargo    º Data ³  21/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Captura dados em arquivo INI                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BMKIni                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cArquivo => Nome do arquivo INI                        
				cToken   => Nome do token principal               
				cData    => Nome do dado a procurar     
				cNoData  => Nome do retorno quando não acha o cData. Default "ERRO"
/*/                                                                              

Function BMKIni( cArqIni, cToken, cData, cNoData )

Local cRet := ""
Local nIni
Local nTok
Local nPos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis default dos parametros                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cArqIni := ""
Default cToken 	:= ""
Default cData 	:= ""
Default cNoData := "ERRO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Elimina o array statico para economia de memoria             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cArqIni == "END"                 

	aRetDef := {}
		
else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura o ARQUIVO INI em cache                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nIni := ascan( aRetDef, { |_x| _x[ 1 ] == cArqIni } )
	if nIni == 0
	
		cRet := GetPvProfString( cToken, cData, cNoData, cArqIni )
		aadd( aRetDef, { cArqIni, { { cToken, { { cData, cRet } } } } } )
	
	else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Procura o TOKEN em cache                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTok := ascan( aRetDef[ nIni ][2], { |_x| _x[ 1 ] == cToken } )
		if nTok == 0
		
			cRet := GetPvProfString( cToken, cData, cNoData, cArqIni )
			aadd( aRetDef[ nIni ][2], { cToken, { { cData, cRet } } } )
	
		else
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Procura o DADO em cache e retorna o seu valor corresp.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos := ascan( aRetDef[ nIni ][2][ nTok ][2], { |_x| _x[ 1 ] == cData } )
			if nPos == 0
			
				cRet := GetPvProfString( cToken, cData, cNoData, cArqIni )
				aadd( aRetDef[ nIni ][2][ nTok ][2], { cData, cRet } )
				         
			else
			
		    	cRet := aRetDef[ nIni ][2][ nTok ][2][ nPos ][2]
			
			endif
			
		endif
			
	endif

endif

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³GAVCntChr º Autor ³ Alexandre B. Silva º Data ³  09/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Retorna o número de caracteres em um texto, considerando   º±±
±±º          ³ ou não os espaços em branco                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Geral                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cTexto => Texto a ser avaliado
					lBrancos => Se .T. (default), considera espaços em branco na contagem
/*/                                                                                  
Function GAVCntChr(cTexto,lBrancos)

Local nCaracter	:= 0
Local nLoop			:= 0
Local nLenTxt		:= 0

Default cTexto		:= ""
Default lBrancos	:= .T.

cTexto := AllTrim(cTexto)

If lBrancos

	nCaracter	:= Len(cTexto)
	
Else

	nLenTxt		:= Len(cTexto)

	For nLoop	:= 1 to nLenTxt
	
		If Substr(cTexto,nLoop,1) != ' '
		
			nCaracter++
			
		EndIf
		
	Next nLoop

EndIf

Return nCaracter
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAVPATH  ³ Autor ³ Jose Lucas            ³ Data ³ 18/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna um array com dados dos Paths utilizados no sistema ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVPATH()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVPATH()
Local cQPath    := GV_TRABAR(Alltrim( GetMV( "MV_QPATHW"  )))
Local cQPathD   := GV_TRABAR(Alltrim( GetMV( "MV_QPATHWD" )))
Local cQPathHtm := GV_TRABAR(Alltrim( GetMV( "MV_QPATHWH" )))
Local cQPathTrm := Alltrim( GetMV( "MV_QPATHWT" ))
Local cTextoD   := Alltrim( GetMV( "MV_QDDOTPD" ))
Local cPathView := Alltrim( GetMv( "MV_QDPVIEW" ))
Local cUsaView  := AllTrim( GetMv( "MV_QDVIEW"  ))
Local cQPathDir 
Local cBarRmt	:=IIF(GetRemoteType() == 2	,"/","\")   //Checa se o Remote e Linux    
Local cBarSrv	:=IIF(ISSRVUNIX()			,"/","\")   //Checa se o Server e Linux    

cQPathDir:= "protheus_tmp"+cBarRmt

If UPPER(cQPathTrm) == "GETTEMPPATH()"
	cQPathTrm := &(cQPathTrm)

	If Right( cQPathTrm, 1 ) # cBarRmt
	   cQPathTrm  += cBarRmt
	Endif                      
		
	cQPathTrm := cQPathTrm+cQPathDir
	MakeDir(cQPathTrm)
Else
	If Right( cQPathTrm, 1 ) # cBarRmt
   		cQPathTrm  += cBarRmt
	Endif             
Endif

If Right( cQPath,  1 ) # cBarSrv
   cQPath  += cBarSrv
Endif
If Right( cQPathD, 1 ) # cBarSrv
   cQPathD += cBarSrv
Endif
If Right( cQPathHtm, 1 ) # cBarSrv
   cQPathHtm  += cBarSrv
Endif    
If cUsaView == "S"
	If Right( cPathView, 1 ) # cBarRmt
	   cPathView  += cBarRmt
	Endif
Endif	

aPatchs := {cQPath,cQPathD,cQPathTrm,cTextoD,cQPathHtm,cPathView,cUsaView,cQPathDir}

If ExistBlock("QDOPATHD")
	aPatchs := ExecBlock("QDOPATHD",.F.,.F.,{aPatchs})
Endif

Return aPatchs

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GV_TRABAR ºAutor  ³Jose Lucas          º Data ³  21/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento das barras para Windos X Linux  				  º±±
±±º          ³	e Linux X Windows 										  º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQDO,SIGAQAD,SIGAQNC                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GV_TRABAR(cParpatch)

IF ISSRVUNIX() 
	IF AT("\",cParpatch) > 0  //Linux Unix
		While AT("\",cParpatch) > 0 
			cParpatch := Stuff(cParpatch,AT("\",cParpatch),1,"/")
		Enddo 
	Endif
Else
	IF AT("/",cParpatch) > 0  //Windows
		While AT("/",cParpatch) > 0
			cParpatch := Stuff(cParpatch,AT("/",cParpatch),1,"\")
		Enddo                                                     	
	Endif	
Endif	
Return(cParpatch)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAVPais  ³ Autor ³ Jose Lucas            ³ Data ³02/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retornar o Nome do Pais                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVPais(ExpC1) -> cSigla		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC2 := Nome do Pais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVR020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function GAVPais(cSigla)
Local aArea := GetArea()
Local nPosPais := 0
Local cNomePais := "BRASIL"
Local aPais := {{"ARG","ARGENTINA"},;
				{"BRA","BRASIL"},;
				{"EUA","ESTADOS UNIDOS"}}

/*/
FTV->(DbSetOrder(1))
FTV->(DbGoTop()
While !FTV->(Eof()) .and. FTV_FILIAL == xFilial("FTV")
	AADD(aPais,{FTV_CODIGO,FTV_NOME})
	FTV->(DbSkip())
End
/*/
If Len(aPais) > 0
	nPosPais := Ascan(aPais,{ |x| Upper(AllTrim(x[1])) == Upper(AllTrim(cSigla)) }) 
	If nPosPais > 0
		cNomePais := aPais[nPosPais][2]
	EndIf
EndIf		
RestArea(aArea)
Return( cNomePais )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |GAVAInSql     ³ Autor ³ Alexandre Bueno   ³ Data ³14/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Transforma array (caracter) em string formatada para ser   ³±±
±±³          ³ usada na clausula "IN" do SQL                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVAInSql(aArrayVal)		                  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 := String formatada "(<val1>,...,<valn>)"	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                        	   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function GAVAInSql(aArrayVal)

Local cRet := "("

aEval(aArrayVal,{ | _x | cRet += "'"+_x+"'," })

cRet := Left(cRet,Len(cRet)-1)
cRet += ")"

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |GAVDatVenc    ³ Autor ³ Alexandre Bueno   ³ Data |17/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna data adicionada de um determinado prazo, observando³±±
±±³          ³ ou não se são considerados apenas dias uteis            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVDatVenc(dDtIni,nPrazo,lConDtIni)        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpD1 := Data de vencimento                    	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                        	   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros: dDtIni : data inicial
 				nPrazo : numero de dias para se calcular o vencimento
 				lConDtIni : Informa se a data inicial faz ou não parte do prazo
*/  
Function GAVDatVenc(dDtIni,nPrazo,lConDtIni)

Local nLoop			:= 0
Local dDtVenc		:= ctod("  /  /  ")
Local lDiasUteis	:= GetNewPar("MV_GAVDTUT","2") == "1" // 1 - Somente dias uteis

Default dDtIni		:= dDataBase
Default nPrazo		:= 0
Default lConDtIni	:= .T.

If lDiasUteis

	dDtVenc := If(lConDtIni,dDtIni-1,dDtIni)

	For nLoop := 1 To nPrazo
	
		dDtVenc := DataValida(dDtVenc+1)
		
	Next nLoop
	
Else

	dDtVenc := DataValida(dDtIni+If(lConDtIni,nPrazo-1,nPrazo))
	
EndIf

Return dDtVenc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVQtdCpo  | Autor ³ Alexandre B. Silva  ³ Data |31/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o total de ocorrencias de um valor em uma tabela   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavQtdCpo(cAlias,cNomCampo,cValCampo)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavQtdCpo(cAlias,cNomCampo,cValCampo,cExpAux)

Local nRet := 0
Local cQuery := ""
Local aArea	:= GetArea()

Default cExpAux := ""

cAlias := Upper(cAlias)

cQuery := "Select Count(*) QUANT "
cQuery += "  From " + RetSqlName(cAlias) + " " 
cQuery += " Where " + If(Left(cAlias,1)=='S',Right(cAlias,2),cAlias) + "_FILIAL = '" + xFilial(cAlias) + "' "
cQuery += "   And " + cNomCampo + " = '" + cValCampo + "' "

//-- Verifica se existe expressão auxiliar adicional para filtro
If !Empty(cExpAux)
	cQuery += " And ("+cExpAux+")"
EndIf

cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'QRYTMP', .F., .T.)
	
TcSetField("QRYTMP","QUANT","N", 12,0)

QRYTMP->(DbGoTop())

nRet := QRYTMP->QUANT

QRYTMP->(DbCloseArea())

RestArea(aArea)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVNomeSX2 | Autor ³ Alexandre B. Silva  ³ Data |05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a descricao de uma tabela                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavDesxSX2(cAlias)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVNomeSX2(cAlias)

Local cRet		:= ""
Local aArea		:= BMKArea("SX2")

SX2->(DbSetOrder(1))

If SX2->(DbSeek(cAlias))

#ifdef SPANISH

	cRet := SX2->X2_NOMESPA
	
#else
	#ifdef ENGLISH
	
		cRet := SX2->X2_NOMEENG

	#else
	
		cRet := SX2->X2_NOME
	
	#endif
#endif

EndIf

BMKArea(aArea)

Return cRet
