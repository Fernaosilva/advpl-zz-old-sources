#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURCALEND.CH"

// Vetor aCell
#DEFINE ID         1 // Id do Celula
#DEFINE OBJETO     2 // Objeto de Tela
#DEFINE DATADIA    3 // Data Completa da Celula
#DEFINE DIA        4 // Dia Ref. Data da Celula
#DEFINE MES        5 // Mes Ref. Data da Celula
#DEFINE ANO        6 // Ano Ref. Data da Celula
#DEFINE NSEMANO    7 // Semana do Ano Ref. Data da Celula
#DEFINE NSEMMES    8 // Semana do Mes Ref. Data da Celula
#DEFINE ATIVO      9 // É celula referente a um dia ativo
#DEFINE FOOTER    10 // É celula referente ao rodape
#DEFINE HEADER    11 // É celula referente ao Header
#DEFINE SEMANA    12 // É celula referente a semana
#DEFINE BGDEFAULT 13 // Cod de BackGround da Celula

Function __JurCalend() // Function Dummy
ApMsgInfo( STR0001 ) //'JurCalend ->Utilizar Classe ao inves da funcao'
Return NIL



Class JurCalend

Data aNomeCol 			    // Array com os dados de cabecalho
Data nMes				      	// Mes de Referencia do Calendario
Data nAno				      	// Ano de Referencia do Calendario
Data dIniMes			      // Data Inicial do Mes
Data dFimMes			      // Data Final do Mes
Data nUltMes			      // Ultimo dia do Mes
Data nSemIni			      // Dia da Semana do Inicio do Mes
Data nSemFim            // Dia da Semana do Final do Mes
Data cMesAno            // Nome do Mes/Ano
Data cNomeMes           // Nome do Mes por extenso 
Data cRef				        // Mes/Ano
Data nQtdSemanas		    // Quantidade de semanas do mes
Data nQtdLinhas         // Quantidade de linhas do calendario incluido ou não cabecalho e rodape
Data nQtdColuna		   	  // Quantidade de colunas do mes incluida ou nao a coluna de semanas
Data nLinFooter         // Numero da linha de rodape
Data nColWeek           // Numero da coluna de semanas
Data nLinHeader         // Numero da linha do cabecalho
Data nPerHeader         // Percentual da calendario para exibicao de cabecalho
Data nPerLine           // Percentual da calendario para exibicao das semanas
Data nPerFooter         // Percentual da calendario para exibicao de rodape
Data nPerColumn         // Percentual da calendario para exibicao de cada coluna
Data nColPerDif					// Percentual da calendario para exibicao da coluna diferenciada
Data bLDblClick         // Acao do duplo click da celula
Data bLClicked          // Acao do click da direita da celula
Data bChange            // Acao da troca de celula
Data bRClicked          // Acao do click da esquerda da celula
Data cIdActive          // Id da celula corrente
Data nAt                // Posicao da celula corrente
Data aCell              // Vetor de controle das celulas do calendario
Data aFontDay           // Vetor com dados de layout da fonte de exibicao dos numeros dos dias ativos
Data aFontOff           // Vetor com dados de layout da fonte de exibicao dos numeros dos dias inativos
Data aFontOffHead       // Vetor com dados de layout da fonte de exibicao dos textos de cabecalho dos dias inativos
Data aFontOffText       // Vetor com dados de layout da fonte de exibicao dos textos dos dias inativos
Data aFontDayHead       // Vetor com dados de layout da fonte de exibicao dos textos de cabecalho dos dias ativos
Data aFontDayText       // Vetor com dados de layout da fonte de exibicao dos textos dos dias ativos
//Data aFontOffText     //
Data aFontHeader        // Vetor com dados de layout da fonte de exibicao dos textos do cabecalho
Data aFontWeek          // Vetor com dados de layout da fonte de exibicao dos textos das semanas
Data aFontFooter        // Vetor com dados de layout da fonte de exibicao dos textos do rodape
Data aFontFSFer         // Vetor com dados de layout da fonte de exibicao dos numeros dos dias de fim de semana
Data aFontToday         // Vetor com dados de layout da fonte de exibicao do dia da data atual
Data nClrBGDay          // Cor de fundo da celula de dia ativo
Data nClrBGOff          // Cor de fundo da celula de dia inativo
Data nClrBGHead         // Cor de fundo da celula de cabecalho
Data nClrBGWeek         // Cor de fundo da celula de semana
Data nClrBGFoot         // Cor de fundo da celula de rodape
Data nClrBGFocus        // Cor de fundo da celula corrente
Data nClrBGToday        // Cor de fundo da celula do dia da data atual
Data nColDif						// Id da coluna diferenciada
Data cIdFocusOld        // Id de celula anterior para controle de foco
Data lWeekend           // Exibe ou nao os dias de final de semana diferenciados
Data lWeekColumn        // Exibe ou nao a coluna de semanas
Data lHeader						// Exibe ou nao o cabeçalho
Data lFooterLine        // Exibe ou nao o rodape
Data lToday             // Exibe ou nao o dia da data atual diferenciado
Data lAllDay						// Exibe ou nao os dias do calendario
Data lJustWeek          // Ajusta ou nao a quantidade de semanas do calendario
Data lColPerDif					// Exibe alguma Coluna com tamanho diferenciado
Data oCalend            // Objeto Calendario
Data lCanWeekEmp        // Permite ou nao uma semana inativa antes do inicio do mes quando o mes começa no domingo
Data cHtmlDayOff        // Html inicial da celula de Dia Inativo
Data cHtmlFooter        // Html inicial da celula de Rodape
Data cHtmlHeader        // Html inicial da celula de Header
Data cHtmlWeek          // Html inicial da celula de Semana
Data cHtmlWeekend       // Html inicial da celula de Fim de Semana
Data cHtmlToday         // Html inicial da celula de Dia de hoje
Data cHtmlDay           // Html inicial da celula de Dia Ativo


Method Activate( oDlg )
Method AvalFocus()
Method CreateCell( oDlg )
Method Destroy()
Method GetInfo( cId )
Method IdDay( nDia )
Method SetDay( nDia, cTexto, cTextoCab, lHtml )
Method SetDayOff( nDia )
Method SetFooter( cString )
Method SetHeader( cString )
Method SetWeek( cString )
Method nAtCell( cId )
Method New( nMesRef, nAnoRef )
Method SetCalendar( oDlg, cMes, cAno )
Method SetInfo( cId, cTexto, cTextoCab, lHtml, cTextoHtml )
Method StartCell( oDlg )
Method StartControl()
Method StartLayOut()
Method ReCalcSets()
Method StartMonth( nMesRef, nAnoRef )
Method HtmlDayOff()
Method HtmlFooter()
Method HtmlHeader()
Method HtmlWeek()
Method HtmlWeekend()
Method HtmlToday()
Method HtmlDay()
Method SetBgColor( cId, nClrPane )
Method SetCell(cId, cHtml)
Method GetDia( cId )
Method GetHtml(cId)
Method GetStyleHtml()

EndClass


//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo Construtor.

@param 	nMesRef		Mes de Referencia
@param 	nAnoRef		Ano de Referencia

@Return Self	 	Objeto Criado

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method New( nMesRef, nAnoRef ) Class JurCalend
::StartMonth( nMesRef, nAnoRef )
::StartLayOut()
::StartControl()
Return Self


//-------------------------------------------------------------------
/*/{Protheus.doc} Activate
Ativa o calendario.

@param 	oDlg		Objeto onde sera inserido o calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method Activate( oDlg ) Class JurCalend
::CreateCell( oDlg )
::StartCell()
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} StartMonth
Inicializa dados de um novo mes/ano.

@param 	nMesRef		Mes de Referencia
@param 	nAnoRef		Ano de Referencia

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method StartMonth( nMesRef, nAnoRef ) Class JurCalend
Local nX := 0

If ValType( nMesRef ) == 'C'
	nMesRef := Val( nMesRef )
EndIf

If ValType( nAnoRef ) == 'C'
	nAnoRef := Val( nAnoRef )
EndIf

::lJustWeek   := IIf( ::lJustWeek   == NIL, .F., ::lJustWeek   )
::lCanWeekEmp := IIf( ::lCanWeekEmp == NIL, .T., ::lCanWeekEmp )
::lWeekend    := IIf( ::lWeekend    == NIL, .T., ::lWeekend    )
::lWeekColumn := IIf( ::lWeekColumn == NIL, .T., ::lWeekColumn )
::lHeader	    := IIf( ::lHeader	 		== NIL, .T., ::lHeader	   )
::lFooterLine := IIf( ::lFooterLine == NIL, .T., ::lFooterLine )
::lToday      := IIf( ::lToday      == NIL, .T., ::lToday      )
::lAllDay	    := IIf( ::lAllDay     == NIL, .T., ::lAllDay     )
::lColPerDif  := IIf( ::lColPerDif  == NIL, .F., ::lColPerDif  )
//::aNomeCol    := { 'Dom.', 'Seg.', 'Ter.', 'Qua.', 'Qui.', 'Sex.', 'Sáb.', 'Semana' }
::aNomeCol    := { STR0002, STR0003, STR0004, STR0005, STR0006, STR0007, STR0008, STR0009 }
::nMes        := IIf( ValType( nMesRef ) == 'N', nMesRef, Val( nMesRef ) )
::nAno        := IIf( ValType( nAnoRef ) == 'N', nAnoRef, Val( nAnoRef ) )
::dIniMes     := CToD( '01/' + StrZero( ::nMes, 2 ) + '/' + StrZero( ::nAno, 4 ) )
::dFimMes     := LastDay( ::dIniMes )
::nUltMes     := Day( ::dFimMes )
::nSemIni     := Dow( ::dIniMes )
::nSemFim     := Dow( ::dFimMes )
::cNomeMes    := MesExtenso( ::nMes )
::cMesAno     := AllTrim( ::cNomeMes ) + '/' + StrZero( ::nAno, 4 )
::cRef        := StrZero( ::nMes, 2 )  + '/' + StrZero( ::nAno, 4 )
::nQtdSemanas := IIf( ::lJustWeek, Int( ( ::nUltMes + ( ::nSemIni - 1 ) + ( 7 - ::nSemFim ) ) / 7 ), 6 )
::nQtdLinhas  := ::nQtdSemanas + 1 + IIf( ::lFooterLine, 1, 0 )
::nQtdColuna  := IIf( ::lWeekColumn, 8, 7  )
::nColWeek    := IIf( ::lWeekColumn, 8, 0  )
::nLinFooter  := IIf( ::lFooterLine, ::nQtdLinhas, 0 )
::nLinHeader  := 1
::cIdActive   := ''
::cIdFocusOld := ''

If ValType( ::aCell ) == 'A' .AND. Len( ::aCell ) > 0
	aEval( ::aCell, { |aX,aY| ::aCell[aY][DATADIA] := CtoD( '' ),;
	::aCell[aY][DIA]       :=  0  ,;
	::aCell[aY][MES]       :=  0  ,;
	::aCell[aY][ANO]       :=  0  ,;
	::aCell[aY][NSEMANO]   :=  0  ,;
	::aCell[aY][NSEMMES]   :=  0  ,;
	::aCell[aY][ATIVO]     := .F. ,;
	::aCell[aY][FOOTER]    := .F. ,;
	::aCell[aY][HEADER]    := .F. ,;
	::aCell[aY][SEMANA]    := .F. ,;
	::aCell[aY][BGDEFAULT] := CLR_WHITE ;
	} )
	
Else
	::aCell := {}
	
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} StartLayOut
Inicializa dados de Lay-Out

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method StartLayOut() Class JurCalend

	::nPerHeader   := IIf( ::lHeader, 4 ,0 )
	::nPerLine     := IIf( ::nQtdSemanas > 5, IIf( ::lFooterLine, 15, 16 ), IIf( ::lFooterLine, 18, 19.2 ) )
	::nPerFooter   := IIf( ::lFooterLine, 6, 0 )
	::nPerColumn   := IIf( ::lWeekColumn, 12.5, 14.2857 )
	::nColPerDif   := ::nPerColumn
	::aFontDay     := { 'MS Sans Serif', 10, "#0090FF", .T., 'LEFT'   }
	::aFontDayHead := { 'MS Sans Serif', 2, "#000000", .T., 'CENTER' }
	::aFontDayText := { 'MS Sans Serif', 2, "#000000", .T., 'CENTER' }
	::aFontOff     := { 'MS Sans Serif', 4, "#000000", .F., 'LEFT'   }
	::aFontOffHead := { 'MS Sans Serif', 2, "#000000", .T., 'CENTER' }
	::aFontOffText := { 'MS Sans Serif', 2, "#000000", .T., 'CENTER' }
	::aFontFSFer   := { 'MS Sans Serif', 5, "#CF1F33", .T., 'LEFT'   }
	::aFontToday   := { 'MS Sans Serif', 5, "#0090FF", .T., 'LEFT'   }
	::aFontHeader  := { 'MS Sans Serif', 4, "#000000", .T., 'CENTER' }
	::aFontWeek    := { 'MS Sans Serif', 3, "#000000", .T., 'CENTER' }
	::aFontFooter  := { 'MS Sans Serif', 10,"#000000", .T., 'LEFT'   }
	::nClrBGDay    := RGB( 255, 255, 255 )
	::nClrBGOff    := RGB( 229, 229, 229 )
	::nClrBGHead   := RGB( 179, 217, 255 )
	::nClrBGWeek   := RGB( 128, 128, 128 )
	::nClrBGFoot   := RGB( 240, 240, 240 )
	::nClrBGFocus  := RGB( 188, 210, 238 )
	::nClrBGToday  := RGB( 255, 235, 205 )
	::nColDif	   := 0
	::cHtmlDayOff  := ::HtmlDayOff()
	::cHtmlFooter  := ::HtmlFooter()
	::cHtmlHeader  := ::HtmlHeader()
	::cHtmlWeek    := ::HtmlWeek()
	::cHtmlWeekend := ::HtmlWeekend()
	::cHtmlToday   := ::HtmlToday()
	::cHtmlDay     := ::HtmlDay()
	::nAt          := 1

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} StartControl
Inicializa dados de controle

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method StartControl() Class JurCalend
::bLDblClick  := { ||  }
::bLClicked   := { ||  }
::bRClicked   := { ||  }
::bChange     := { ||  }
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} CreateCell
Faz a criacao dos objetos para as celulas do calendario.

@param 	oDlg	Objeto onde esta inserido o calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method CreateCell( oDlg ) Class JurCalend
Local oPanel, oBorder
Local nX         := 0
Local nY         := 0
Local aLinhasHor := {}
Local aCalend    := {}

If !::lHeader .OR. !::lFooterLine .OR. !::lWeekColumn
	::ReCalcSets()
EndIf

aLinhasHor := Array( ::nQtdLinhas )
aCalend    := Array( ::nQtdLinhas )

oDlg:ReadClientCoors(.T.,.T.)

//::oCalend  := FWFormContainer():New( oDlg )
::oCalend := TJurPanel():New(0,0,0,0,oDlg,"",.F.,.F.,CONTROL_ALIGN_ALLCLIENT)

For nX := 1 To ::nQtdLinhas
	
	If     nX == ::nLinHeader
//		aLinhasHor[nX] := ::oCalend:createHorizontalBox( ::nPerHeader )
		aLinhasHor[nX] := ::oCalend:AddHorizontalPanel( ::nPerHeader )
		
	ElseIf nX == ::nLinFooter
//		aLinhasHor[nX] := ::oCalend:createHorizontalBox( ::nPerFooter )
		aLinhasHor[nX] := ::oCalend:AddHorizontalPanel( ::nPerFooter )
		
	Else
//		aLinhasHor[nX] := ::oCalend:createHorizontalBox( ::nPerLine   )
		aLinhasHor[nX] := ::oCalend:AddHorizontalPanel( ::nPerLine   )
		
	EndIf
	
	If     nX == ::nLinFooter
		//
		// Rodape
		//
		aCalend[nX] := Array( 1 )
//		aCalend[nX][1] := ::oCalend:createVerticalBox( 100, aLinhasHor[nX] )
		aCalend[nX][1] := ::oCalend:AddVerticalPanel( 100, aLinhasHor[nX] )
	Else
		//
		// Celulas
		//
		aCalend[nX] := Array( ::nQtdColuna )
		
		For nY := 1 To ::nQtdColuna
			if ::lColPerDif == .T. .And. nY == ::nColDif
//  			aCalend[nX][ny] := ::oCalend:createVerticalBox( ::nColPerDif + IIf( ( nY == 1 .OR. nY == 7 ) .and. !::lWeekColumn, 1, 0 ), aLinhasHor[nX] )			
  			aCalend[nX][ny] := ::oCalend:AddVerticalPanel( ::nColPerDif + IIf( ( nY == 1 .OR. nY == 7 ) .and. !::lWeekColumn, 1, 0 ), aLinhasHor[nX] )
			else		
//	  		aCalend[nX][ny] := ::oCalend:createVerticalBox( ::nPerColumn + IIf( ( nY == 1 .OR. nY == 7 ) .and. !::lWeekColumn, 1, 0 ), aLinhasHor[nX] )
	  		aCalend[nX][ny] := ::oCalend:AddVerticalPanel( ::nPerColumn + IIf( ( nY == 1 .OR. nY == 7 ) .and. !::lWeekColumn, 1, 0 ), aLinhasHor[nX] )
	  	end if
		Next
		
	EndIf
	
Next nX

//::oCalend:Activate( oDlg, .F. )

::aCell := {}

For nX := 1 To ::nQtdLinhas - IIf( ::lFooterLine, 1, 0 )
	
	For nY := 1 To ::nQtdColuna
		
		//
		// Celulas
		//
		oPanel := ::oCalend:GetPanel( aCalend[nX][nY] )
		
		oBorder := TScrollBox():New( oPanel,,,,,,, .T. )
		oBorder:Align := CONTROL_ALIGN_ALLCLIENT
		
		aAdd( ::aCell, { aCalend[nX][nY], NIL, CToD( '' ), 0, 0, 0, 0, 0,.F., .F., .F., .F., CLR_WHITE } )
		::aCell[Len(::aCell)][2] := JurCalCell():New( Self, oBorder, aCalend[nX][nY], '')
		
	Next
	
Next

//
// Rodape
//
If ::lFooterLine
	oPanel := ::oCalend:GetPanel( aCalend[::nLinFooter][1] )
	
	oBorder := TScrollBox():New( oPanel,,,,,,, .T. )
	oBorder:Align := CONTROL_ALIGN_ALLCLIENT
	
	aAdd( ::aCell, { aCalend[::nLinFooter][1], NIL, CToD( '' ), 0, 0, 0, 0, 0, .F., .F., .F., .F., CLR_WHITE} )
	::aCell[Len(::aCell)][2] := JurCalCell():New( Self, oBorder, aCalend[::nLinFooter][1], '' )
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} StartCell
Inicializa dados de celulas

@param 	oDlg		Objeto onde esta inserido o calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method StartCell( oDlg ) Class JurCalend
Local oPanel
Local nX         := 0
Local nY         := 0
Local nDia       := 0
Local dDia       := CToD( '  /  /  ' )
Local dAnoIni    := CToD( '01/01/' + StrZero( ::nAno, 4 ) )
Local nSemIniAno := Dow( dAnoIni )
Local nSemAno    := Int( ( ::dIniMes -  dAnoIni + ( nSemIniAno - 1 ) ) / 7 ) // - 1
Local nSemMes    := 0
Local lHoje      := .F.

For nX := 1 To ::nQtdLinhas - IIf( ::lFooterLine, 1, 0 )
	
	nSemMes++
	
	If nX <> ::nLinHeader .AND. nX <> ::nLinFooter
		nSemAno++
	EndIf
	
	For nY := 1 To ::nQtdColuna
		lSemVazia := ( nX == 2 .AND. ::nSemIni == 1 .AND. ::lCanWeekEmp)
		nPos      := ( nX * ::nQtdColuna ) - ::nQtdColuna + nY
		oPanel    := ::oCalend:GetPanel( ::aCell[nPos][ID] )
		
		If     nX == ::nLinHeader
			//
			// Cabecalho
			//                           			
			::aCell[nPos][OBJETO]:PutCell( Self, ::SetHeader( ::aNomeCol[nY] ), ::aNomeCol[nY], ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGHead )
			::aCell[nPos][HEADER]    := .T.
			::aCell[nPos][BGDEFAULT] := ::nClrBGHead
			
		Else
			If lSemVazia				//
				// Dia Inativo antes do mes
				//
				If nY == ::nColWeek
					//
					// Coluna Semana
					//
					::aCell[nPos][OBJETO]:PutCell( Self, ::SetWeek( STR0009 + " " + StrZero( nSemAno,  2) ), STR0009 + " " + StrZero( nSemAno,  2), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGWeek )
					::aCell[nPos][NSEMANO]   := nSemAno
					::aCell[nPos][SEMANA]    := .T.
					::aCell[nPos][BGDEFAULT] := ::nClrBGWeek
				Else
					dAux := ::dIniMes - ( ::nSemIni + 7 - nY )
					
					::aCell[nPos][OBJETO]:PutCell( Self, ::SetDayOff( Day( dAux ) ), StrZero( Day( dAux ) ), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGOff )
					::aCell[nPos][DIA]       := Day(   dAux )
					::aCell[nPos][MES]       := Month( dAux )
					::aCell[nPos][ANO]       := Year(  dAux )
					::aCell[nPos][DATADIA]   := dAux
					::aCell[nPos][NSEMANO]   := nSemAno
					::aCell[nPos][BGDEFAULT] := ::nClrBGOff
				EndIf
				
			Else
				If ( nDia > 0 .OR. nY >= ::nSemIni )
					
					If nY == ::nColWeek
						//
						// Coluna Semana
						//
						::aCell[nPos][OBJETO]:PutCell( Self, ::SetWeek( STR0009 + " " + StrZero( nSemAno,  2) ), STR0009 + " " + StrZero( nSemAno,  2), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGWeek )
						::aCell[nPos][NSEMANO]   := nSemAno
						::aCell[nPos][SEMANA]    := .T.
						::aCell[nPos][BGDEFAULT] := ::nClrBGWeek
					Else
						nDia++
						dDia  := ::dIniMes + nDia - 1
						lHoje := ( ::lToday .AND. dDia == dDataBase )
						
						If dDia <= ::dFimMes
							//
							// Dia Ativo
							//
							::aCell[nPos][OBJETO]:PutCell( Self, ::SetDay( Day( dDia ) ), StrZero( Day( dDia ) ), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, IIf( lHoje, ::nClrBGToday, ::nClrBGDay ) )
							::aCell[nPos][ATIVO]     := .T.
							::aCell[nPos][BGDEFAULT] := IIf( lHoje, ::nClrBGToday, ::nClrBGDay )
						Else
							//
							// Dia Inativo depois do mes
							//
							::aCell[nPos][OBJETO]:PutCell( Self, ::SetDayOff( Day( dDia ) ), StrZero( Day( dDia ) ), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGOff )
							::aCell[nPos][BGDEFAULT] := ::nClrBGOff
						EndIf
						
						::aCell[nPos][DIA]      := Day(   dDia )
						::aCell[nPos][MES]      := Month( dDia )
						::aCell[nPos][ANO]      := Year(  dDia )
						::aCell[nPos][DATADIA]  := dDia
						::aCell[nPos][NSEMANO]  := nSemAno
						::aCell[nPos][NSEMMES]  := nSemMes
						
					EndIf
					
				Else
					//
					// Dia Inativo antes do mes
					//
					dAux := ::dIniMes - ( ::nSemIni - nY )
					
					::aCell[nPos][OBJETO]:PutCell( Self, ::SetDayOff( Day( dAux ) ), StrZero( Day( dAux ) ), ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGOff )
					::aCell[nPos][DIA]       := Day(   dAux )
					::aCell[nPos][MES]       := Month( dAux )
					::aCell[nPos][ANO]       := Year(  dAux )
					::aCell[nPos][DATADIA]   := dAux
					::aCell[nPos][NSEMANO]   := nSemAno
					::aCell[nPos][BGDEFAULT] := ::nClrBGOff
					
				EndIf
				
			EndIf
			
		EndIf
		
	Next
	
Next

//
// Rodape
//
If ::lFooterLine
	oPanel := ::oCalend:GetPanel( ::aCell[Len(::aCell)][ID] )
	::aCell[Len(::aCell)][OBJETO]:PutCell( Self, ::SetFooter( '' ), '', ::blDblClick, ::bRClicked, ::bLClicked, ::bChange, ::nClrBGFoot )
	::aCell[Len(::aCell)][FOOTER]    := .T.
	::aCell[Len(::aCell)][BGDEFAULT] := ::nClrBGFoot
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} ReCalcSets
Refaz calculos de posicionamento do calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method ReCalcSets() Class JurCalend
::nQtdSemanas := IIf( ::lJustWeek, Int( ( ::nUltMes + ( IIf( ::nSemIni == 1 .and. ::lCanWeekEmp, 8, ::nSemIni ) - 1 ) + ( 7 - ::nSemFim ) ) / 7 ), 6 )
::nQtdLinhas  := ::nQtdSemanas + 1 + IIf( ::lFooterLine, 1, 0 )
::nQtdColuna  := IIf( ::lWeekColumn, 8, 7  )
::nColWeek    := IIf( ::lWeekColumn, 8, 0  )
::nLinFooter  := IIf( ::lFooterLine, ::nQtdLinhas, 0 )
::nPerHeader  := IIf( ::lHeader, 4 ,0 )
::nPerLine    := IIf( ::nQtdSemanas > 5, IIf( ::lFooterLine, 15, 16 ), IIf( ::lFooterLine, 18, 19.2 ) )
::nPerFooter  := IIf( ::lFooterLine, 6, 0 )
::nPerColumn  := IIf( ::lWeekColumn, 12.5, 14 )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} SetDay
Define conteudo das celulas do calendario referentes aos dias ativos.

@param 	nDia        Dia de referencia
@param 	cTexto		Texto para montagem do Html
@param 	cTextoCab	Texto para montagem do cabecalho Html
@param 	lHtml		Se os textos para montagem estao ou nao no formato html

@Return cRet	String Html

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDay( nDia, cTexto, cTextoCab, lHtml ) Class JurCalend
Local cRet := ''
Local cAux := ''
Local cDia := StrZero( nDia, 2 )
Local dAux := CToD( cDia + '/' + ::cRef )

Default cTexto     := ''
Default cTextoCab  := ''
Default lHtml      := .F.

	If     ::lWeekend .AND. ( Dow( dAux ) == 1 .OR. Dow( dAux ) == 7 )
		cAux += IIf( lHtml, ::HtmlWeekend( lHtml ), ::cHtmlWeekend )
	ElseIf ::lToday   .AND. dAux == dDataBase
		cAux += IIf( lHtml, ::HtmlToday( lHtml ), ::cHtmlToday )
	Else
		cAux += IIf( lHtml, ::HtmlDay( lHtml ), ::cHtmlDay )
	EndIf
	
	cRet := cAux                   
	cRet := StrTran( cRet, '#DIA#', IIf( ::lAllDay, StrZero( nDia, 2 ), ' ') )
	cRet := StrTran( cRet, '#TEXTO#'   , cTexto    )
	cRet := StrTran( cRet, '#TEXTOCAB#', cTextoCab )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDayOff
Define conteudo das celulas do calendario referentes aos dias inativos.

@param 	nDia
@param 	cTexto	Texto para montagem do Html
@param 	lHtml	Se o texto para montagem esta ou nao no formato html

@Return cRet	String Html

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDayOff( nDia, cTexto, cTextoCab , lHtml ) Class JurCalend
Local cRet := ''
//Local cAux := ''

Default cTexto     := ''
Default cTextoCab  := ''
Default lHtml      := .F.

	cRet = IIf( lHtml, ::HtmlDayOff( lHtml ), ::cHtmlDayOff )
	//cAux := ::cHtmlDayOff
	cRet := StrTran( cRet, '#DIA#', IIf( ::lAllDay, StrZero( nDia, 2 ), ' ') )
	cRet := StrTran( cRet, '#TEXTO#'   , cTexto    )
	cRet := StrTran( cRet, '#TEXTOCAB#', cTextoCab )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SetFooter
Define conteudo do rodape.

@param 	cTexto	Texto para montagem do Html
@param 	lHtml	Se o texto para montagem esta ou nao no formato html

@Return cRet	String Html

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFooter( cTexto, lHtml ) Class JurCalend
Local cRet := ''
Local cAux := ''

Default cTexto     := ''
Default lHtml      := .F.

	If lHtml
		cRet := cTexto
	Else
		cAux := ::cHtmlFooter
		cRet := StrTran( cAux, '#TEXTO#', cTexto )
	EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SetHeader
Define conteudo das celulas do calendario referentes ao cabecalho.

@param 	cTexto	Texto para montagem do Html
@param 	lHtml	Se o texto para montagem esta ou nao no formato html

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetHeader( cTexto, lHtml ) Class JurCalend
Local cRet := ''
Local cAux := ''

Default cTexto     := ''
Default lHtml      := .F.

If lHtml
	cRet := cTexto
	
Else
	cAux += ::cHtmlHeader
	cRet := StrTran( cAux, '#TEXTO#', cTexto )
	
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SetWeek
Define conteudo das celulas do calendario referentes a semana.

@param 	cTexto	Texto para montagem do Html
@param 	lHtml	Se o texto para montagem esta ou nao no formato html

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetWeek( cTexto, lHtml ) Class JurCalend
Local cRet := ''
Local cAux := ''

Default cTexto     := ''
Default lHtml      := .F.

	If lHtml
		cRet := cTexto
	Else
		cAux := ::cHtmlWeek
		cRet := StrTran( cAux, '#TEXTO#', cTexto )
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCalendar
Configura o calendario para um mes/ano determinado.

@param 	oDlg		Objeto onde esta inserido o calendario
@param 	cMes    	Mes de Referencia
@param 	cAno   		Ano de Referencia

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCalendar( oDlg, cMes, cAno ) Class JurCalend
::StartMonth( cMes, cAno )

If ::lJustWeek
	::StartLayOut()
	::CreateCell( oDlg )
EndIf

::StartCell()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} SetInfo
Define uma informação a ser exibida em uma celula.

@param 	cId    	   Id da celula do calendario
@param 	cTexto	   Texto para montagem do Html
@param 	cTextoCab  Texto para montagem do cabecalho Html
@param 	lHtml	   Se o texto para montagem esta ou nao no formato html
@param 	cTextoHtml Texto html personalizado para montagem do html da celula

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetInfo( cId, cTexto, cTextoCab, lHtml, cTextoHtml ) Class JurCalend
Local nAt := ::nAtCell( cId )
Default cTexto := ''
Default cTextoCab := ''
Default lHtml := .F.

	If nAt > 0
		
		If     ::aCell[nAt][ATIVO]
			::aCell[nAt][OBJETO]:PutText( ::SetDay( ::aCell[nAt][DIA], IIf(lHtml, cTextoHtml, cTexto), cTextoCab, lHtml ), cTexto )

		ElseIf ::aCell[nAt][SEMANA]
			::aCell[nAt][OBJETO]:PutText( ::SetWeek( cTexto, lHtml ), cTexto )
			
		ElseIf ::aCell[nAt][HEADER]
			::aCell[nAt][OBJETO]:PutText( ::SetHeader( cTexto, lHtml ), cTexto )
			
		ElseIf ::aCell[nAt][FOOTER]
			::aCell[nAt][OBJETO]:PutText( ::SetFooter( cTexto, lHtml ), cTexto )
			
		Else
			::aCell[nAt][OBJETO]:PutText( ::SetDayOff( ::aCell[nAt][DIA], cTexto, cTextoCab, lHtml ), cTexto )
			
		EndIf
		
	EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} GetInfo
Pega a informação exibida em uma celula.

@param 	cId		Id da celula do calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetInfo( cId ) Class JurCalend
Local nAt  := ::nAtCell( cId )
Local cRet := ''

If nAt > 0
	cRet := ::aCell[nAt][OBJETO]:GetText()
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} nAtCell
Retorna a Posicao de uma celula no vetor de controle.

@param 	cId		Id da celula do calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method nAtCell( cId ) Class JurCalend
Return aScan( ::aCell, { |aX| aX[ID] == cId } )


//-------------------------------------------------------------------
/*/{Protheus.doc} AvalFocus
Controla o foco da celula corrente.

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method AvalFocus() Class JurCalend
Local nAt       := ::nAtCell( ::cIdActive   )
Local nAtOld    := ::nAtCell( ::cIdFocusOld )
Local lNovoFoco := ::cIdActive <> ::cIdFocusOld

If nAt > 0
	::aCell[nAt][OBJETO]:oEdit:nClrPane := ::nClrBGFocus
	::cIdFocusOld                       := ::cIdActive
EndIf

If nAtOld > 0 .and. lNovoFoco
	::aCell[nAtOld][OBJETO]:oEdit:nClrPane := ::aCell[nAtOld][BGDEFAULT]
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} IdDay
Retorna o ID de um dia do mes

@param 	nDia	Dia de referencia

@Return cRet  	Id da celula do calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method IdDay( nDia ) Class JurCalend
Local cRet := ''
Local nAt  := aScan( ::aCell, { |aX| aX[DIA] == nDia .AND. aX[MES] == ::nMes } )

If nAt > 0
	cRet := ::aCell[nAt][ID]
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Metodo destrutor do objeto

@param 	oDlg 	Objeto onde esta inserido o calendario

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method Destroy( oDlg ) Class JurCalend
FreeObj( Self )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlDayOff
Retorna o Html Inicial da celula de dia inativo

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlDayOff(lHtml) Class JurCalend
Local cRet := ''

Default lHtml := .F.

	cRet += '<HTML>' + CRLF
	cRet += ::GetStyleHtml(::aFontOff) + CRLF
	cRet += '    <DIV width="20%">' + CRLF
	cRet += '		<DIV ALIGN="' + ::aFontOff[5] + '" width="10%">' + CRLF
	cRet += '       	<FONT FACE="' + ::aFontOff[1] + '" SIZE="' + Str( ::aFontOff[2], 1 ) + '" COLOR="' + ::aFontOff[3] + '">' + IIf( ::aFontOff[4], '<B>', '' ) + '#DIA#' + IIf( ::aFontOff[4], '</B>', '' ) + '</FONT>' + CRLF
	cRet += '    	</DIV>' + CRLF
	
	If lHtml
		cRet += '#TEXTOCAB#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontOffHead[5] + '" width="90%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontOffHead[1] + '" SIZE="' + Str( ::aFontOffHead[2], 1 ) + '" COLOR="' + ::aFontOffHead[3] + '">' + IIf( ::aFontOffHead[4], '<B>', '' ) + '#TEXTOCAB#' + IIf( ::aFontOffHead[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	
	cRet += '    </DIV>' + CRLF
	cRet += '    <DIV width="80%" height="100%">' + CRLF
	
	If lHtml
		cRet += '#TEXTO#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontOffText[5] + '" width="100%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontOffText[1] + '" SIZE="' + Str( ::aFontOffText[2], 1 ) + '" COLOR="' + ::aFontOffText[3] + '">' + IIf( ::aFontOffText[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontOffText[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	
	cRet += '    </DIV>' + CRLF
	cRet += '</HTML>'
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlFooter
Retorna o Html Inicial da celula de rodape

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlFooter() Class JurCalend
Local cRet := ''

	cRet += '<body>' + CRLF // BGCOLOR="#87CEFF" >
	cRet += '	<P ALIGN="' + ::aFontFooter[5] + '">' + CRLF
	cRet += '        <FONT FACE="' + ::aFontFooter[1] + '" SIZE="' + Str( ::aFontFooter[2], 1 ) + '" COLOR="' + ::aFontFooter[3] + '">' + IIf( ::aFontFooter[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontFooter[4], '</B>', '' ) + '</FONT>' + CRLF
	//cRet += '	</P>'
	cRet += '</body>' + CRLF
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlHeader
Retorna o Html Inicial da celula de cabecalho

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlHeader() Class JurCalend
Local cRet := ''

	cRet += '<body>' + CRLF// BGCOLOR="#87CEFF" >
	cRet += '	<P ALIGN="' + ::aFontHeader[5] + '">' + CRLF
	cRet += '        <FONT FACE="' + ::aFontHeader[1] + '" SIZE="' + Str( ::aFontHeader[2], 1 ) + '" COLOR="' + ::aFontHeader[3] + '">' + IIf( ::aFontHeader[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontHeader[4], '</B>', '' ) + '</FONT>' + CRLF
	//cRet += '	</P>'
	cRet += '</body>' + CRLF
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlWeek
Retorna o Html Inicial da celula de semana

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlWeek() Class JurCalend
Local cRet := ''

	cRet += '<body>' + CRLF // BGCOLOR="#87CEFF" >
	cRet += '	<P ALIGN="' + ::aFontWeek[5] + '">' + CRLF
	cRet += '        <FONT FACE="' + ::aFontWeek[1] + '" SIZE="' + Str( ::aFontWeek[2], 1 ) + '" COLOR="' + ::aFontWeek[3] + '">' + IIf( ::aFontWeek[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontWeek[4], '</B>', '' ) + '</FONT>' + CRLF
	//cRet += '	</P>'
	cRet += '</body>' + CRLF
	cRet := StrTran( cRet, '  ', ' ' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlWeekend
Retorna o Html Inicial da celula de dia de fim de semana

@param 	lHtml	.F. Texto simples / .T. Texto Html

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlWeekend( lHtml ) Class JurCalend
Local cRet := ''

Default lHtml := .F.

	cRet += '<HTML>' + CRLF
	cRet += ::GetStyleHtml(::aFontFSFer) + CRLF
	//cRet += '    <DIV width="20%">' + CRLF
	//cRet += '      <DIV ALIGN="' + ::aFontDay[5] + '" width="10%">' + CRLF
	cRet += '    <DIV id="topo" width="20%">' + CRLF
	cRet += '    	<P> ' + CRLF
	cRet += '       	<FONT FACE="' + ::aFontFSFer[1] + '" SIZE="' + Str( ::aFontFSFer[2], 1 ) + '" COLOR="' + ::aFontFSFer[3] + '">' + IIf( ::aFontFSFer[4], '<B>', '' ) + '#DIA#' + IIf( ::aFontFSFer[4], '</B>', '' ) + '</FONT>' + CRLF
	cRet += '    	</P> ' + CRLF
	cRet += '    </DIV> ' + CRLF

	If lHtml
		cRet += '#TEXTOCAB#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayHead[5] + '" width="90%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayHead[1] + '" SIZE="' + Str( ::aFontDayHead[2], 1 ) + '" COLOR="' + ::aFontDayHead[3] + '">' + IIf( ::aFontDayHead[4], '<B>', '' ) + '#TEXTOCAB#' + IIf( ::aFontDayHead[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	//cRet += '    </DIV>' + CRLF

	cRet += '    <DIV width="80%">' + CRLF
	If lHtml
		cRet += '#TEXTO#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayText[5] + '" width="100%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayText[1] + '" SIZE="' + Str( ::aFontDayText[2], 1 ) + '" COLOR="' + ::aFontDayText[3] + '">' + IIf( ::aFontDayText[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontDayText[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	cRet += '    </DIV>' + CRLF
	cRet += '</HTML>'
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlToday
Retorna o Html Inicial da celula de do data de hoje

@param 	lHtml	.F. Texto simples / .T. Texto Html

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlToday( lHtml ) Class JurCalend
Local cRet := ''

Default lHtml := .F.

	cRet += '<HTML>' + CRLF
	cRet += ::GetStyleHtml(::aFontToday) + CRLF
	//cRet += '    <DIV width="20%">' + CRLF
	//cRet += '      <DIV ALIGN="' + ::aFontDay[5] + '" width="10%">' + CRLF
	cRet += '    <DIV id="topo" width="20%">' + CRLF
	cRet += '		<P> ' + CRLF
	cRet += '       	<FONT FACE="' + ::aFontToday[1] + '" SIZE="' + Str( ::aFontToday[2], 1 ) + '" COLOR="' + ::aFontToday[3] + '">' + IIf( ::aFontToday[4], '<B>', '' ) + '#DIA#' + IIf( ::aFontToday[4], '</B>', '' ) + '</FONT>' + CRLF
	cRet += '		</P> ' + CRLF
	cRet += '    </DIV>' + CRLF
	If lHtml
		cRet += '#TEXTOCAB#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayHead[5] + '" width="90%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayHead[1] + '" SIZE="' + Str( ::aFontDayHead[2], 1 ) + '" COLOR="' + ::aFontDayHead[3] + '">' + IIf( ::aFontDayHead[4], '<B>', '' ) + '#TEXTOCAB#' + IIf( ::aFontDayHead[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	//cRet += '    </DIV>' + CRLF

	cRet += '    <DIV width="80%">' + CRLF
	If lHtml
		cRet += '#TEXTO#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayText[5] + '" width="100%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayText[1] + '" SIZE="' + Str( ::aFontDayText[2], 1 ) + '" COLOR="' + ::aFontDayText[3] + '">' + IIf( ::aFontDayText[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontDayText[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	cRet += '    </DIV>' + CRLF
	cRet += '</HTML>'
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} HtmlDay
Retorna o Html Inicial da celula de dia ativo

@param 	lHtml	.F. Texto simples / .T. Texto Html

@return	cRet	String Html

@author Ernani Forastieri
@since 01/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method HtmlDay( lHtml ) Class JurCalend
Local cRet := ''

Default lHtml := .F.

	cRet += '<HTML>' + CRLF
	cRet += ::GetStyleHtml(::aFontDay) + CRLF
	//cRet += '      <DIV ALIGN="' + ::aFontDay[5] + '" width="10%">' + CRLF
	cRet += '    <DIV id="topo" width="20%">' + CRLF
	cRet += '		<P> ' + CRLF
	cRet += '       	<FONT FACE="' + ::aFontDay[1] + '" SIZE="' + Str( ::aFontDay[2], 1 ) + '" COLOR="' + ::aFontDay[3] + '">' + IIf( ::aFontDay[4], '<B>', '' ) + '#DIA#' + IIf( ::aFontDay[4], '</B>', '' ) + '</FONT>' + CRLF
	cRet += '		</P> ' + CRLF
	cRet += '	 </DIV>' + CRLF
	
	If lHtml
		cRet += '#TEXTOCAB#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayHead[5] + '" width="90%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayHead[1] + '" SIZE="' + Str( ::aFontDayHead[2], 1 ) + '" COLOR="' + ::aFontDayHead[3] + '">' + IIf( ::aFontDayHead[4], '<B>', '' ) + '#TEXTOCAB#' + IIf( ::aFontDayHead[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	
	//cRet += '    </DIV>' + CRLF
	cRet += '    <DIV width="80%" height="100%">' + CRLF
	If lHtml
		cRet += '#TEXTO#' + CRLF
	Else
		cRet += '      <DIV ALIGN="' + ::aFontDayText[5] + '" width="100%">' + CRLF
		cRet += '        <FONT FACE="' + ::aFontDayText[1] + '" SIZE="' + Str( ::aFontDayText[2], 1 ) + '" COLOR="' + ::aFontDayText[3] + '">' + IIf( ::aFontDayText[4], '<B>', '' ) + '#TEXTO#' + IIf( ::aFontDayText[4], '</B>', '' ) + '</FONT>' + CRLF
		cRet += '      </DIV>' + CRLF
	EndIf
	
	cRet += '    </DIV>' + CRLF
	cRet += '</HTML>'
	cRet := StrTran( cRet, '  ', ' ' )
	cRet := StrTran( cRet, ' </', '</' )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetBgColor
Define a cor a ser utilizada no fundo da celula

@param 	cId    	   Id da celula do calendario
@param 	nClrPane	 Cor do fundo da celula

@author Felipe Bonvicini Conti
@since 17/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetBgColor( cId, nClrPane ) Class JurCalend
Local nAt := ::nAtCell( cId )

  If nAt > 0	
	  ::aCell[nAt][OBJETO]:PutBgColor( nClrPane )
	  ::aCell[nAt][BGDEFAULT] := nClrPane
  endIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCell
Define uma informação a ser exibida em uma celula.

@param 	cId    	   Id da celula do calendario
@param 	cTextoHtml html personalizado para montagem da celula

@author Felipe Bonvicini Conti
@since 22/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCell( cId, cHtml ) Class JurCalend
Local nAt := ::nAtCell( cId )

Default cHtml := ''

If nAt > 0
	::aCell[nAt][OBJETO]:PutText(cHtml, '' )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDia
Retorna Dia selecionado no calendario

@param 	cId    	   Id da celula do calendario

@author Felipe Bonvicini Conti
@since 10/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDia( cId ) Class JurCalend
Local nAt  := ::nAtCell( cId )
Local dRet := CToD('  /  /  ')

	If nAt > 0
		dRet := ::aCell[nAt][DATADIA]
	EndIf

Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetHtml
Retorna o texto do dia selecionado

@param 	cId    	   Id da celula do calendario

@author Felipe Bonvicini Conti
@since 08/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetHtml( cId ) Class JurCalend
Local cRet := ""
Local nAt

Default cId := ::cIdActive

	If (nAt := ::nAtCell(cId)) > 0
		cRet := ::aCell[nAt][OBJETO]:GetHTML()
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetStyleHtml
Retorna o Style a ser utilizado no html

@author Felipe Bonvicini Conti
@since 12/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetStyleHtml(aFont) Class JurCalend
Local cRet := ""

	cRet += '	<style type="text/css" media="all"> '+CRLF
	cRet += '		html, body {height:100%;} '+CRLF
	cRet += '		body { '+CRLF
	cRet += '			margin:0; '+CRLF
	cRet += '			padding:0; '+CRLF
	cRet += '			background:#ddd; '+CRLF
	cRet += '			color:#666; '+CRLF
	cRet += '			font:75%/1.4 '+aFont[1]+'; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#tudo { '+CRLF
	cRet += '			position:relative; '+CRLF
	cRet += '			background:#fff; '+CRLF
	cRet += '			margin:0 auto; '+CRLF
	cRet += '			text-align:left; '+CRLF
	cRet += '			min-height:100%; '+CRLF
	cRet += '			border:dotted #999; '+CRLF
	cRet += '			border-width:0 1px; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		 * html #tudo {height: 100%;} '+CRLF
	cRet += '		#conteudo {padding-bottom:30px;} '+CRLF
	cRet += '		#topo { '+CRLF
	cRet += '			background:#F5F5F5; '+CRLF
	cRet += '			text-align:left; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#topo p { '+CRLF
	cRet += '			margin:0; '+CRLF
	cRet += '			color:'+aFont[3]+'; '+CRLF
	If aFont[4]
		cRet += '			font-weight:bold; '+CRLF
	EndIF
	cRet += '			font:'+aFont[1]+'; '+CRLF
	cRet += '			font-size:'+Str(aFont[2],2)+'px; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#principal { '+CRLF
	cRet += '			float:right; '+CRLF
	cRet += '			text-align:right; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#principal p { '+CRLF
	cRet += '			margin:0; '+CRLF
	cRet += '			font:MS Sans Serif; '+CRLF
	cRet += '			font-size:12px; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#rodape { '+CRLF
	cRet += '			position: absolute; '+CRLF
	cRet += '			bottom: 0; '+CRLF
	cRet += '			text-align:left; '+CRLF
	cRet += '			} '+CRLF
	cRet += '		#rodape p { '+CRLF
	cRet += '			margin:0; '+CRLF
	cRet += '			font-weight:bold; '+CRLF
	cRet += '			font:MS Sans Serif; '+CRLF
	cRet += '			font-size:14px; '+CRLF
	cRet += '			} '+CRLF
	cRet += '	</style> '+CRLF

Return cRet