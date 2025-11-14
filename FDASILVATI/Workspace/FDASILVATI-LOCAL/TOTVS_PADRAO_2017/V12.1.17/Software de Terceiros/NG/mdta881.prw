#INCLUDE "MDTA881.ch"
#INCLUDE "PROTHEUS.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTA881
Programa que gera a carga inicial das condições diferenciadas

@return

@sample MDTA881()

@author
@since 16/04/14
/*/
//---------------------------------------------------------------------
Function MDTA881()

	// Armazena as variáveis
	Local aNGBEGINPRM := NGBEGINPRM()
	Local aSay		:= {}
	Local aButton	:= {}
	Local nOpc		:= 0
	Local cTitulo	:= STR0001 //"CARGA INICIAL ESOCIAL"
	Local cDesc1	:= STR0002 //"Esta rotina realiza a carga inicial dos itens pertinentes"
	Local cDesc2	:= STR0003 //"a medicina e segurança do trabalho para o TAF  (eSocial)."
	Local cDesc3	:= STR0004 //"Importante: Deve ser executado uma única vez por empresa."
	Local leSocial	:= SuperGetMv( "MV_NG2ESOC" , .F. , "2" ) == "1"

	If leSocial
		If !NGCADICBASE("TOI_ESOC","A","TOI",.F.)
			If !NGINCOMPDIC("UPDMDT84","TPMUF0",.F.)
				//  Devolve variaveis armazenadas (NGRIGHTCLICK)
				NGRETURNPRM(aNGBEGINPRM)
				Return .F.
			EndIf
		EndIf

		aAdd( aSay, cDesc1 )
		aAdd( aSay, cDesc2 )
		aAdd( aSay, cDesc3 )

		aAdd( aButton, { 1 , .T. , { | | nOpc := 1, FechaBatch() } } )
		aAdd( aButton, { 2 , .T. , { | | FechaBatch() } } )

		FormBatch( cTitulo , aSay , aButton )
		If nOpc == 1
			Processa( { | | fProcReg() }, STR0005 , STR0006 , .F. ) //"Aguarde"###"Processando registros..."
		EndIf
	Else
		Aviso( OemToAnsi("Atenção"), ;
				OemToAnsi("Esta rotina se destina a realizar a geração das informação inicias " + ;
							"de Condições Diferenciadas de Trabalho (Evento S-2240 e S-2241) para o módulo do TAF. " + CRLF + ;
							"Desta forma, é necessário habilitar a integração com o SIGATAF para envio." ), ;
				{OemToAnsi("Ok")})
	EndIf
	// Devolve as variáveis armazenadas
	NGRETURNPRM(aNGBEGINPRM)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fProcReg
Processa os Funcionários

@return Nulo

@sample fProcReg()

@author
@since 16/04/14
/*/
//---------------------------------------------------------------------
Static Function fProcReg()

   Local nHist
   Local cFuncao
   Local cCCusto
   Local dDtRef
	Local aHistoric

	dbSelectArea( "SRA" )
	dbSetOrder( 1 )
	dbGoTop()
	ProcRegua( SRA->( RecCount() ) )
	While SRA->( !Eof() )
		IncProc()
		aHistoric := fRetHist( SRA->RA_MAT , SRA->RA_FILIAL , SRA->RA_CODFUNC )
		For nHist := 1 To Len( aHistoric )
			If nHist <> 1
				MDTRisTAF( SRA->RA_MAT , cCCusto , cFuncao , , 3 , ;
							2 , , , dDtRef )
			EndIf

			MDTRisTAF( SRA->RA_MAT , aHistoric[ nHist , 3 , 1 ] , aHistoric[ nHist , 3 , 2 ] , , 3 , ;
							1 , , , aHistoric[ nHist , 1 ] )

			cFuncao	:= aHistoric[ nHist , 3 , 2 ]
			cCCusto	:= aHistoric[ nHist , 3 , 1 ]
			dDtRef	:= aHistoric[ nHist , 2 ]

		Next nHist

		MDTRisTAF( SRA->RA_MAT , cCCusto , cFuncao , , 3 , 2 )

		SRA->( dbSkip() )
	End

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fRetHist
Busca a contraposição de histórico do Centro de Custo e da Função

@param cMat Caracter Matrícula do funcionário a ser verificado

@return Array Vetor contendo o histórico do funcionário

@sample fRetHist( '000001' )

@author
@since 16/04/14
/*/
//---------------------------------------------------------------------
Static Function fRetHist( cMat ,cFilSRA , cCodFun )

	Local nCnt, nCnt2
	Local aDtCC		:= MDT180HFUN( cMat , cFilSRA , , , , , .T. , , .T. )
	Local aDtFun	:= MDT180SR7( cMat , cFilSRA , .F. )
	Local aRef		:= {}
	Local aRef2		:= {}
	Local aPosDel	:= {}

	For nCnt := 1 To Len( aDtCC )
		aAdd( aRef , { aDtCC[ nCnt , 4 ] , aDtCC[ nCnt , 5 ] , { aDtCC[ nCnt , 7 ] , "" } } )
	Next nCnt

	For nCnt := 1 To Len( aRef )
		For nCnt2 := 1 To Len( aDtFun )
			If aRef[ nCnt , 1 ] < aDtFun[ nCnt2 , 1 ] .And. aRef[ nCnt , 2 ] > aDtFun[ nCnt2 , 1 ]
				If aScan( aPosDel , { | x | x == nCnt } ) > 0
					aRef2[ Len( aRef2 ) , 2 ] := aDtFun[ nCnt2 , 1 ]
					aRef2[ Len( aRef2 ) , 3 , 2 ] := aDtFun[ nCnt2 , 2 ]
					aAdd( aRef2 , { aDtFun[ nCnt2 , 1 ] , STOD( Space( 8 ) ) , { aRef[ nCnt , 3 , 1 ] , "" } } )
				Else
					aAdd( aPosDel , nCnt )
					aAdd( aRef2 , { aRef[ nCnt , 1 ] , aDtFun[ nCnt2 , 1 ] , { aRef[ nCnt , 3 , 1 ] , aDtFun[ nCnt2 , 2 ] } } )
					aAdd( aRef2 , { aDtFun[ nCnt2 , 1 ] , STOD( Space( 8 ) ) , { aRef[ nCnt , 3 , 1 ] , "" } } )
				EndIf
			EndIf
		Next nCnt2
	Next nCnt

	If Len( aPosDel ) > 0
		For nCnt2 := Len( aRef ) To 1 Step -1
			If aScan( aPosDel , { | x | x == nCnt2 } ) > 0
				aDel( aRef , nCnt2 )
				aSize( aRef , Len( aRef ) - 1 )
			EndIf
		Next nCnt2
	EndIf

	For nCnt := 1 To Len( aRef2 )
		aAdd( aRef , aRef2[ nCnt ] )
	Next nCnt

	For nCnt := 1 To Len( aRef )
		If Empty( aRef[ nCnt , 3 , 2 ] )
			aRef[ nCnt , 3 , 2 ] := cCodFun
		EndIf
	Next nCnt

	aSort( aRef , , , { | x , y | x[ 1 ] < y[ 1 ] } ) //Ordena pela data

Return aRef