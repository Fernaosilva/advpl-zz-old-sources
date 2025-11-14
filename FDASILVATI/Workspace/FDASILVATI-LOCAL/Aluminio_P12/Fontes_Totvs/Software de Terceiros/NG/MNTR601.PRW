#Include "Protheus.ch"
#Include "RPTDEF.CH"
#Include "MNTR601.ch"
#Include "FWPrintSetup.ch"

#DEFINE _nVersao 1
#define DMPAPER_A4 9

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTR601
Relatório de Código de barras de equipamentos/bens

Padrão impressão do código de barras:

	Etiqueta 99 * 38,1 mm
	Folha A4
	Marca: A4263 MaxPrint

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------

Function MNTR601()

	Local aNGBEGINPRM := NGBEGINPRM( _nVersao )

	If !MNT850COMPQ()
		//---------------------------------------
		// Retorna conteúdo de variáveis padrões
		//---------------------------------------
		NGRETURNPRM( aNGBEGINPRM )
		Return Nil
	EndIf

	Private cPerg := "MNT601"

	//--------------------------------------
	// Criação das perguntas para o grupo:
	// MV_PAR01 De Família?
	// MV_PAR02 Até Família?
	// MV_PAR03 De Bem?
	// MV_PAR04 Até Bem?
	// MV_PAR05 Selecionar Vários?
	//--------------------------------------
	fCriaSX1601()
	
	If Pergunte( cPerg, .T. )
		RptStatus( { |lEnd| fRMNTR601() },STR0001 ) // "Imprimindo Relatório..."
	Endif
	
	NGRETURNPRM( aNGBEGINPRM )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fRMNTR601
Chamada do relatório

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------
Static Function fRMNTR601()
	
	Local aDBF       := {}
	Local bParam	 := { || Pergunte( cPerg,.T. ) }
	Local aDevice    := {}
	Local nCont      := 0

	Private cTRBImp  := GetNextAlias() // TRB com os dados a serem impressos
	Private cArqTrab := Nil
	Private cMarca   := GetMark()	
	Private oPrinter := Nil
	Private oSetup   := Nil

	//--------------------------------
	// Criação do objeto do relatório
	//--------------------------------
	oPrinter := TMsPrinter():New( "MNTR601" + GetNextAlias(),,,,,,,,,,,, )
	
	//-------------------------------------
	// Define configurações do relatório
	//-------------------------------------
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize( DMPAPER_A4 ) // Folha A4
	
	//-----------------------------------
	// Criação de arquivo de trabalho
	//-----------------------------------
	aAdd( aDBF,{ "T9_OK"     ,"C",02,0 } )
	aAdd( aDBF,{ "T9_CODBEM" ,"C",16,0 } )
	aAdd( aDBF,{ "T9_NOME"   ,"C",40,0 } )
	aAdd( aDBF,{ "T9_BARCODE","C",20,0 } )

	cArqTrab := NGCRIATRB( aDBF,{ "T9_CODBEM+T9_NOME" },cTRBImp )

	//---------------------------
	// Carrega TRB com os dados
	//---------------------------
	Processa( { |lEND| fLoadArq() },STR0002 ) // "Carregando arquivo de dados..."

	//-----------------------------------
	// Seleciona bens caso MV_PAR05 == 1
	//-----------------------------------
	fSelBem()
	
	// Verifica se existem registros marcados
	DbSelectArea( cTRBImp )
	DbGoTop()
	While !EoF()
		If ( cTRBImp )->T9_OK == cMarca
			nCont++
			Exit
		EndIf

		NGDBSELSKIP( cTRBImp )
	End While

	If nCont > 0 // verifica qtde de registros que foram selecionados
		oPrinter:Setup()
		Processa( { |lEND| fImp601() },STR0003 ) // "Imprimindo relatório..."
	Else
		MsgStop( STR0021 ) // "Não há dados para construir o relatório."
	EndIf

	// Deleta arquivo de trabalho
	DbSelectArea( cTRBImp )
	NGDELETRB( cTRBImp,cArqTrab )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fLoadArq
Carrega arquivo de dados do relatório

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------
Static Function fLoadArq()

	Local cTRBQuery := GetNextAlias()
	Local cFilBem   := xFilial( "ST9" )
	Local cMarcaPrm := ""

	// Caso usuario não tenha aberta a dialog de parametros
	If Type( "MV_PAR05" ) != "N"
		Pergunte( cPerg,.F. )
	EndIf

	cMarcaPrm := If( MV_PAR05 == 2,cMarca,"  " )

	#IFNDEF TOP // Caso não seja ambiente SQL

		NGIFDBSEEK( "ST9",MV_PAR03,01 ) // T9_FILIAL+T9_CODBEM
		While !EoF() .And. ST9->T9_FILIAL == cFilBem .And. ST9->T9_CODBEM <= MV_PAR04
			
			If ST9->T9_SITBEM <> "A"
				NGDBSELSKIP( "ST9" )
				Loop
			Endif
			
			If ST9->T9_CODFAMI < MV_PAR01 .Or. ST9->T9_CODFAMI > MV_PAR02
				NGDBSELSKIP( "ST9" )
				Loop
			EndIf

			//----------------------------
			// Adiciona registro no TRB
			//----------------------------
			RecLock( cTRBImp,.T. )
			( cTRBImp )->T9_OK      := cMarcaPrm
			( cTRBImp )->T9_CODBEM  := ST9->T9_CODBEM
			( cTRBImp )->T9_NOME    := ST9->T9_NOME
			( cTRBImp )->T9_BARCODE := ST9->T9_BARCODE
			MsUnLock( cTRBImp )

			NGDBSELSKIP( "ST9" )
		End While

	#ELSE // Ambiente TOP SQL

		// Consulta que seleciona bens conforme parametros
		BeginSql Alias cTRBQuery
			SELECT ST9.T9_CODBEM, ST9.T9_NOME, ST9.T9_BARCODE
				FROM %table:ST9%  ST9
				WHERE  ST9.T9_SITBEM = 'A'
					AND ST9.T9_CODFAMI BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02%
					AND ST9.T9_CODBEM  BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04%
					AND ST9.T9_FILIAL = %xFilial:ST9%
					AND ST9.%NotDel%
				ORDER BY ST9.T9_FILIAL, ST9.T9_CODBEM
		EndSql

		( cTRBQuery )->( DbGoTop() )
		While !( cTRBQuery )->( EoF() )

			//----------------------------
			// Adiciona registro no TRB
			//----------------------------
			If !Empty( ( cTRBQuery )->T9_BARCODE ) // Apenas bens com o codigo de barras preenchido
				RecLock( cTRBImp,.T. )
				( cTRBImp )->T9_OK      := cMarcaPrm
				( cTRBImp )->T9_CODBEM  := ( cTRBQuery )->T9_CODBEM
				( cTRBImp )->T9_NOME    := ( cTRBQuery )->T9_NOME
				( cTRBImp )->T9_BARCODE := ( cTRBQuery )->T9_BARCODE
				MsUnLock( cTRBImp )
			EndIf

			( cTRBQuery )->( DbSkip() )
		End While

		( cTRBQuery )->( DbCloseArea() )

	#ENDIF

	( cTRBImp )->( DbGoTop() )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fImp601
Impressão do relatório

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------
Static Function fImp601()
	
	Local nColText   := 0
	Local nLinhaCod  := 0
	Local nLinBarCde := 0
	Local nQtdeEtqta := 0
	
	Local oFontNm := TFont():New() // TFont():New(, ,-14, , .T.)
	
	Local nBtmBox := 0
	Local nRgtBox := 0
	
	Private nVezes   := 1
	Private nLin     := 100
	
	nColText := 60
	nRgtBox  := oPrinter:nHorzRes() - 60
	nTamLine := 60
	nLineBC := 0
	
	DbSelectArea( cTRBImp )
	( cTRBImp )->( DbSetOrder( 01 ) )
	( cTRBImp )->( DbGoTop() )
	
	While !EoF()

		If ( cTRBImp )->T9_OK != cMarca
			NGDBSELSKIP( cTRBImp )
			Loop
		EndIf

		If nQtdeEtqta == 0
			
			nLin       := 150
			nLineBC    := 0
			nVezes     := 1

			oPrinter:StartPage()
		EndIf

		nQtdeEtqta++

		nLinhaCod  := fRetLinha( 230 )
		nLinBarCde := fRetLinha( 50 )
		nBtmBox    := nLinhaCod + 280
		// nLineBC    += If( nQtdeEtqta == 1, 1.4, 2.5 - ((nVezes-1) * 0.0119)  )
		nLineBC += If( nQtdeEtqta == 1, 2.2, 2.5 - ( ( nVezes - 1 ) * 0.0119 ) )

		// Forma Box do equipamento em questao
		oPrinter:Line( nLinhaCod, nColText, nBtmBox  , nColText )  //Linha vertical
		oPrinter:Line( nLinhaCod, nColText, nLinhaCod, nRgtBox  )  //Linha vertical
		oPrinter:Line( nBtmBox  , nColText, nBtmBox  , nRgtBox  )  //Linha vertical
		oPrinter:Line( nBtmBox  , nRgtBox , nLinhaCod, nRgtBox  )  //Linha vertical

		oPrinter:Say( ( nLinhaCod + 13.5 ),( nColText + 15    ), AllTrim( ( cTRBImp )->T9_CODBEM ), oFontNm, , CLR_BLACK ) // Codigo do Equipamento
		oPrinter:Say( ( nLinhaCod + 13.5 ),( nColText + 615   ), ( cTRBImp )->T9_NOME, oFontNm, , CLR_BLACK ) // Descriação do Equipamento
		oPrinter:Say( ( nLinhaCod + 13.5 ),( nColText + 1730  ), AllTrim( ( cTRBImp )->T9_BARCODE ), , , CLR_BLACK )

		// Linhas centrais
		oPrinter:Line( nLinhaCod + nTamLine, nColText, nLinhaCod + nTamLine, nRgtBox  )
		oPrinter:Line( nLinhaCod, nColText + 600 , nLinhaCod + nTamLine, nColText + 600  )
		oPrinter:Line( nLinhaCod, nColText + 1690, nLinhaCod + nTamLine, nColText + 1690  )
		
		// Impressão somente em code 39
		// MsBar("CODE128", nLineBC, 1, AllTrim( ( cTRBImp )->T9_BARCODE ),oPrinter, .F., NIL, .T., 0.0600, 0.8, .F., , "CODE128", .F.)

		MsBar("CODE128", nLineBC, 1, AllTrim( ( cTRBImp )->T9_BARCODE ),oPrinter, .F., NIL, .T., 0.0600, 1.1, .F., , "CODE128", .F.)

		If nQtdeEtqta == 10
			nQtdeEtqta := 0
			oPrinter:EndPage()
		EndIf
		
		NGDBSELSKIP( cTRBImp )
		
	End While
	
	If nQtdeEtqta > 0
		oPrinter:EndPage()
	Endif
	
	oPrinter:Preview()
	
	FreeObj( oPrinter )
	oPrinter := Nil
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fRetLinha
Retorna a próxima linha do relatório, incrementando 20 por default, ou 
conforme definido no parametro

@param Integer nIncremento: *Opcional, define o incremento da posição horizontal
@author André Felipe Joriatti
@since 05/07/2013
@return Integer proxima posição para linha
@version P11
/*/
//---------------------------------------------------------------------

Static Function fRetLinha( nIncremento )

	Default nIncremento := 20
	
	nIncremento := If( nVezes == 1,0,nIncremento )
	nVezes++

Return ( nLin += nIncremento )

//---------------------------------------------------------------------
/*/{Protheus.doc} fCriaSX1601
Cria perguntas do Grupo MNTR601

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------
Static Function fCriaSX1601()
	
	Local aPerg   := {}
	
	Local nTamFam := TAMSX3( "T6_CODFAMI" )[1]
	Local nTamBem := TAMSX3( "T9_CODBEM"  )[1]
	
	DbSelectArea( "SX1" )
	DbSetOrder( 01 )
	
	If !DbSeek( cPerg + Space( Len( SX1->X1_GRUPO ) - Len( cPerg ) ) + "01" )

		aAdd( aPerg,{ STR0006,"C",nTamFam,0,"MNTR601VL( 1 )","ST6","G","","","","","","@!" } ) // "De Família  ?      " // 1
		aAdd( aPerg,{ STR0007,"C",nTamFam,0,"MNTR601VL( 2 )","ST6","G","","","","","","@!" } ) // "Até Família ?      " // 2
		aAdd( aPerg,{ STR0008,"C",nTamBem,0,"MNTR601VL( 3 )","ST9","G","","","","","","@!" } ) // "De Bem      ?      " // 3
		aAdd( aPerg,{ STR0009,"C",nTamBem,0,"MNTR601VL( 4 )","ST9","G","","","","","","@!" } ) // "Até Bem     ?      " // 4
		aAdd( aPerg,{ STR0010,"N",01     ,0,"MNTR601VL( 5 )",""   ,"C","Sim","Não"         } ) // "Selecionar Vários ?" // 5
		
		NGCHKSX1( cPerg,aPerg )
		
		// Adiciona help as perguntas
		NgHelp( "." + AllTrim( cPerg ) + "01" + ".",STR0011 ) // "Informe a partir de qual Família de Bem deve constar no filtro. Pressione as teclas [F3]+[ENTER] para selecionar a Família desejada."
		NgHelp( "." + AllTrim( cPerg ) + "02" + ".",STR0012 ) // "Informe até qual Família deve constar no relatório. Pressione as teclas [F3]+[ENTER] para selecionar a Família desejada ou digite ZZZZZZ neste campo e o acima em branco para considerar todas as Famílias."
		NgHelp( "." + AllTrim( cPerg ) + "03" + ".",STR0013 ) // "Informe a partir de qual Bem deve constar no filtro. Pressione as teclas [F3]+[ENTER] para selecionar o Bem desejado."
		NgHelp( "." + AllTrim( cPerg ) + "04" + ".",STR0014 ) // "Informe até qual Bem deve constar no relatório. Pressione as teclas [F3]+[ENTER] para selecionar o Bem desejado ou digite ZZZZZZZZZZZZZZZZ neste campo e o acima em branco para considerar todos os Bens."
		NgHelp( "." + AllTrim( cPerg ) + "05" + ".",STR0015 ) // "Informe se deseja selecionar manualmente os Bens que estiverem dentro do filtro estabelecido nos campos a cima."
		
	EndIf
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fSelBem
Gera dialog para marcar os bens que deseja imprimir caso MV_PAR05 == 1

@author André Felipe Joriatti
@since 05/07/2013
@return Nil: ever Nil
@version P11
/*/
//---------------------------------------------------------------------
Static Function fSelBem()
 	
	Local aCamposMsSel := {}
	Local lInverte     := .F.
	Local lConfirm     := .F.
	
	Local oDlgSel      := Nil
	Local oGrpBem      := Nil
	Local oGrpLbl      := Nil
	Local oPnlSel      := Nil

	If MV_PAR05 == 2 // Não seleciona vários
		Return Nil
	EndIf

	aAdd( aCamposMsSel,{ "T9_OK"     ,Nil," "	  } )
	aAdd( aCamposMsSel,{ "T9_CODBEM" ,Nil,STR0016 } ) // "Bem"
	aAdd( aCamposMsSel,{ "T9_NOME"   ,Nil,STR0017 } ) // "Nome Do Bem"
	aAdd( aCamposMsSel,{ "T9_BARCODE",Nil,STR0018 } ) // "Código de Barras"

	Define MsDialog oDlgCons Title OemToAnsi( STR0019 ) From 020,000 To 470,700 Of oMainWnd Pixel // "Bens"

		oDlgCons:lEscClose := .F.
		
		oPnlSel := TPanel():New(0,0,,oDlgCons,,,,,,0,0,.F.,.F.)
		oPnlSel:Align := CONTROL_ALIGN_ALLCLIENT
		
			oGrpLbl := TGroup():New( 010,004,030,348,,oPnlSel,CLR_BLUE,,.T., )
	
			@ 013,105 Say STR0020 COLOR CLR_HBLUE Of oGrpLbl Size 200,050 Pixel // "Selecione os Bens que deseja imprimir no relatório:"
	
			oGrpBem := TGroup():New( 035,004,200,348,,oPnlSel,CLR_BLUE,,.T., )
				
				oMarkQsts := MsSelect():New( cTRBImp,"T9_OK",,aCamposMsSel,@lInverte,@cMarca,{ 040,010,195,342 },,,oPnlSel,, )
				oMarkQsts:oBrowse:lHasMark    := .T.
				oMarkQsts:oBrowse:lCanallMark := .T.
				oMarkQsts:oBrowse:bAllMark    := { || InvMarca( cMarca,cTRBImp ) } // Função inverte marcadores

	Activate MsDialog oDlgCons On Init EnchoiceBar( oDlgCons, { || lConfirm := .T.,oDlgCons:End() },{ || lConfirm := .F.,oDlgCons:End() } ) Centered

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} InvMarca
Inverte a marcação das questões

@param String cMarca: Marcação
@param String cAliasTRB: Alias temporário
@author André Felipe Joriatti
@since 08/07/2013
@version P11
@return Boolean lRet: ever true
/*/
//---------------------------------------------------------------------
 
Static Function InvMarca( cMarca,cAliasTRB )

	Local lRet  := .T.
	Local aArea := GetArea()

	DbSelectArea( cAliasTRB )
	( cAliasTRB )->( DbGoTop() )
	While !( cAliasTRB )->( EoF() )
		( cAliasTRB )->T9_OK := If( Empty( ( cAliasTRB )->T9_OK ),cMarca," " )
		( cAliasTRB )->( DbSkip() )
	End While

	RestArea( aArea )

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTR601VL
Valida perguntas do relatório.

@param Integer nParam: indica o número do parametro para validar.
@author André Felipe Joriatti
@since 08/07/2013
@version P11
@return Boolean lRet: conforme validação
/*/
//---------------------------------------------------------------------
Function MNTR601VL( nParam )

	Local lRet    := .T.
	Local cCodBem := ""
	Local lVrfBem := .T.

	Do Case
		Case nParam == 1 // De Família?
			lRet := If( Empty( MV_PAR01 ), .T., ExistCpo( "ST6",MV_PAR01 ) )
		Case nParam == 2 // Até Família?
			lRet := If( AteCodigo( "ST6", MV_PAR01, MV_PAR02,6 ), .T., .F. )
		Case nParam == 3 // De Bem?
			cCodBem := MV_PAR03
			lVrfBem := !Empty( cCodBem )
			lRet    := If( lVrfBem, ExistCpo( "ST9", cCodBem ), .T.)
		Case nParam == 4 // Até Bem?
			cCodBem := MV_PAR04
			lVrfBem := cCodBem <> Replicate( "Z", Len(ST9->T9_CODBEM) )
			lRet    := If( AteCodigo( "ST9", MV_PAR03, cCodBem, 16 ), .T., .F. )
		Case nParam == 5 // Selecionar Vários?
			lRet := !Empty( MV_PAR05 )
	EndCase
	
	If lRet .And. lVrfBem .And. ( nParam == 3 .Or. nParam == 4 )
		If !( lRet := NGSeek("ST9", cCodBem,1, "T9_SITBEM") == "A" )
			ShowHelpDlg( "Atenção",;
					   	{ "O bem está inativo."     }, 2,;
					   	{ "Selecione um bem ativo." }, 2 )
		Endif
	Endif

Return lRet 