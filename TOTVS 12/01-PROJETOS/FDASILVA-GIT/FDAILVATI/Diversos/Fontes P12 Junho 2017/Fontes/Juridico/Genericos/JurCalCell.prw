#INCLUDE "PROTHEUS.CH"

#DEFINE ID         1
#DEFINE DATADIA    2
#DEFINE DIA        3
#DEFINE MES        4
#DEFINE ANO        5
#DEFINE SEMANA     6
#DEFINE CABEC      7
#DEFINE SEMANA     8
#DEFINE RODA       9

Function __JurCalCell() // Function Dummy
ApMsgInfo( 'JurCalCell ->Utilizar Classe ao inves da funcao' ) 
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCalCell
Cria celulas de um calendario. Deve ser usado junto com a classe JurCalend

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Class JurCalCell

Data cId 
Data cText 
Data bTitle 
Data blDblClick 
Data bClrText 
Data bClrPane 
Data lCenter
Data lHtml
Data oEdit
Data nAt
Data cTextHtml
    
Method New() Constructor
Method PutCell( oCalend, cTextHTML, cText, blDblClick, bRClicked, bLClicked, nClrPane ) 
Method PutBgColor( nColor )
Method PutText( cText, cText ) 
Method GetText()
Method GetHTML()
Method SetFocus() 
Method Refresh() 
    
EndClass


//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo Construtor.

@param 	oCalend
@param 	oDlg
@param 	cID
@param 	uTitle
@param 	blDblClick
@param 	bRClicked
@param 	bLClicked
@param 	bChange
@param 	uClrPane

@Return Self	 	Objeto Criado

@sample
oEdit := JurCalCell():New( Self, oBorder, 'ROOT.001', 'Titulo' )

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method New( oCalend, oDlg, cID, uTitle, blDblClick,  bRClicked, bLClicked, bChange, uClrPane ) Class JurCalCell

If     ValType( uTitle ) == "C"
	::bTitle := &( " { || '" + uTitle + "' } " )
ElseIf ValType( uTitle ) == "B"
	::bTitle := uTitle
Else
	::bTitle := { || "" }
EndIf

If     ValType( uClrPane ) == "N"
	::bClrPane := &( " { || " + AllTrim( Str( uClrPane ) ) + " } " )
ElseIf ValType( uClrPane ) == "B"
	::bClrPane := uClrPane
Else
	::bClrPane := { || CLR_WHITE }
EndIf

::cId := cId

::oEdit := TSay():New( 0, 0, ::bTitle , oDlg,,,,,,.T.,,,,,,,,,, .T. )
::oEdit:lTransparent := .F.
::oEdit:lWordWrap    := .T.
::oEdit:Align        := CONTROL_ALIGN_ALLCLIENT

::PutCell( oCalend,;
EVal( ::bTitle, ::cId ),;
'',;
{ || EVal( blDblClick, oCalend:aInfo[oCalend:nAt] ) } ,;
{ || EVal( bRClicked , oCalend:aInfo[oCalend:nAt] ) } ,;
{ || oCalend:cIdActive := ::cId, ::nAt := aScan( oCalend:aInfo, { | aX | aX[1] == ::cId } ), oCalend:nAt := ::nAt, EVal( bLClicked, oCalend:aInfo[::nAt] ) } ,;
{ || EVal( bChange   , oCalend:aCell[::nAt] ) } ,;
EVal( ::bClrPane, ::cId ))

Return Self


//Method Refresh() Class JurCalCell
//Local nCor

//::oPanel:PutCell( EVal( ::bTitle, ::cId ) )

//nCor := EVal( ::bClrText, ::cId )
//::oPanel:nClrText := nCor
//nCor := EVal( ::bClrPane, ::cId )
//::oPanel:nClrPane := nCOr

//::oPanel:Refresh()

// Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PutCell
Faz a atribuicao das caracteristicas da celula.

@param 	oCalend
@param 	cTextHTML
@param 	cText
@param 	blDblClick
@param 	bRClicked
@param 	bLClicked
@param 	bChange
@param 	nClrPane

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method PutCell( oCalend, cTextHTML, cText, blDblClick,  bRClicked, bLClicked, bChange, nClrPane ) Class JurCalCell
Local x := 0

If ValType( nClrPane ) == "N"
	::PutBgColor( nClrPane )
EndIf

If ValType( cTextHTML ) == "C"
	::PutText( cTextHTML, cText )
EndIf

If ValType( blDblClick ) == "B"
	::oEdit:blDblClick   := { |oObj,nRow,nCol| EVal( blDblClick, oCalend:aCell[oCalend:nAt], oObj, nRow, nCol ) }
EndIf

If ValType( bRClicked ) == "B"
	::oEdit:bRClicked    := { |oObj,nRow,nCol| EVal( bRClicked, oCalend:aCell[oCalend:nAt], oObj, nRow, nCol ) }
EndIf

If ValType( bLClicked ) == "B"
	::oEdit:bLClicked    := { |oObj,nRow,nCol| oCalend:cIdActive := ::cId, ::nAt := aScan( oCalend:aCell, { | aX | aX[1] == ::cId } ), oCalend:AvalFocus(), oCalend:nAt := ::nAt, EVal( bLClicked, oCalend:aCell[::nAt], oObj,nRow,nCol ) }
Else
	::oEdit:bLClicked    := { |oObj,nRow,nCol| oCalend:cIdActive := ::cId, ::nAt := aScan( oCalend:aCell, { | aX | aX[1] == ::cId } ), oCalend:AvalFocus(), oCalend:nAt := ::nAt }
EndIf

If ValType( bChange ) == "B"
	::oEdit:bChange      := { |oObj,nRow,nCol| EVal( bChange, oCalend:aCell[::nAt], oObj, nRow, nCol ) }
EndIf

::oEdit:cToolTip := ''

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} PutBgColor
Troca cor de fundo da celula.

@param 	nColor

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method PutBgColor( nColor ) Class JurCalCell
If ValType( nColor ) == "N"
	::oEdit:nClrPane     := nColor
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} PutText
Determina o texto da Celula.

@param 	cTextHtml
@param 	cText

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method PutText( cTextHtml, cText ) Class JurCalCell

If ValType( cText ) == "C"
	::oEdit:SetText( cTextHtml )
	::cTextHtml := cTextHtml
	::cText := cText
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} GetText
Retorna o texto da Celula.

@Return cRet

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetText() Class JurCalCell
Return ::cText

//-------------------------------------------------------------------
/*/{Protheus.doc} GetHTML
Retorna o texto da Celula.

@Return cRet

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetHTML() Class JurCalCell
Return ::cTextHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFocus
Joga o foca para a celula.

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFocus() Class JurCalCell
::oEdit:SetFocus()
Return NIL