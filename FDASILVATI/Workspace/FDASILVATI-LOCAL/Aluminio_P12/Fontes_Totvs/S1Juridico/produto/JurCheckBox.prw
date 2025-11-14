#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCheckBox
CLASS TJurCheckBox

@author Felipe Bonvicini Conti
@since 16/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function __JurCheckBox() // Function Dummy
ApMsgInfo( 'JurCheckBox -> Utilizar Classe ao inves da funcao' )
Return NIL 

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCheckBox
CLASS TJurCheckBox

@author Felipe Bonvicini Conti
@since 16/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS TJurCheckBox FROM TCHECKBOX


  METHOD New (nRow, nCol, cCaption, bSetGet, oDlg, ;
  					  nWidth, nHeight, uParam8, bLClicked, ;
  					  oFont, bValid, nClrText, nClrPane, uParam14, ;
  					  lPixel, cMsg, uParam17, bWhen) CONSTRUCTOR

  DATA lCheckJur
	
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCheckBox
CLASS TJurCheckBox

@author Felipe Bonvicini Conti
@since 16/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New (nRow, nCol, cCaption, bSetGet, oDlg, ;
  					  nWidth, nHeight, uParam8, bLClicked, ;
  					  oFont, bValid, nClrText, nClrPane, uParam14, ;
  					  lPixel, cMsg, uParam17, bWhen) CLASS TJurCheckBox
        :New (nRow, nCol, cCaption, bSetGet, oDlg, nWidth, nHeight, uParam8, bLClicked, oFont, bValid, nClrText, nClrPane, uParam14, lPixel, cMsg, uParam17, bWhen)

::lCheckJur := .T.
::bSetGet := {|u|if( pcount()>0,::lCheckJur := u, ::lCheckJur)}
  
Return nil