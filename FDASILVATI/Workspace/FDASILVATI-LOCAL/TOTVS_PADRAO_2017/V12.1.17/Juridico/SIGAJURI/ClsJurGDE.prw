#INCLUDE "ClsJurGDE.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TBICONN.CH'
Function ClsJurGed() // Function Dummy
ApMsgInfo( STR0001 ) //'ClsJurGed -> Utilizar Classe ao inves da funcao'
Return NIL


Class ClsJurGED
Data nHandle
Data cDLL
Data cServer
Data lShowErrCos  

Method New() Constructor 
Method Connect() 
Method Login() 
Method LogOut() 
Method UpFile() 
Method GetFile() 
Method Finish() 
Method Destroy()
EndClass


//////////// Method
Method New( cNomeServer, cNomeDll ) Class ClsJurGED
::cDLL        := cNomeDll
::cServer     := cNomeServer
::nHandle     := -1
::lShowErrCos := .T.

Return Self



//////////// Method
Method Destroy() Class ClsJurGED
Self := NIL
Return NIL



//////////// Method
Method Connect() Class ClsJurGED
Local lRet := .F.

If ::nHandle == -1
	::nHandle := ExecInDLLOpen( ::cDll )
EndIf

lRet := !( ::nHandle < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0002 ) //'Erro de Conxao com GED'
EndIf

Return lRet



//////////// Method
Method Login( lTrustee ) Class ClsJurGED
Local lRet    := .F.
Local nRet    := -1
Local cBuffer := ::cServer

Default lTrustee := .F.

If ::nHandle >= 0
	nRet := ExeDLLRun2( ::nHandle, IIf( lTrustee, 1, 2 ), cBuffer )
EndIf

lRet := !( nRet < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0003 ) //'Erro de Login com GED'
EndIf

Return lRet



//////////// Method
Method LogOut() Class ClsJurGED
Local lRet    := .F.
Local nRet    := -1
Local cBuffer := ''

If ::nHandle >= 0
	nRet := ExeDLLRun2( ::nHandle, 3, cBuffer )
EndIf

lRet := !( nRet < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0004 ) //'Erro de LogOut com GED'
EndIf

Return lRet



//////////// Method
Method Finish() Class ClsJurGED
Local lRet := .F.
Local nRet := -1

If ::nHandle >= 0
	nRet := ExecInDllClose( ::nHandle )
	::nHandle := -1
EndIf

lRet := ( ::nHandle < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0005 ) //'Erro de Finnish com GED'
EndIf

Return lRet



//////////// Method
Method UpFile( cFile, cId, cString ) Class ClsJurGED
Local lRet      := .F.
Local nRet      := -1
Local cPassagem := ''
Local cAux      := ''

Default cFile   := ''
Default cId     := '' 
Default cString := ''


cPassagem := cFile

If ::nHandle >= 0
	nRet := ExeDLLRun2( ::nHandle, 5, @cPassagem )
EndIf
 
cString := SubStr( cPassagem, 1, RAt( ':', cPassagem ) )
cAux    := AllTrim( cString ) 
cAux    := SubStr( cAux, Rat( '!document:', cAux ) + 10 )
cAux    := SubStr( cAux, 1, Rat( ',', cAux ) - 1 )     
cId     := cAux

lRet    := !( nRet < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0006 ) //'Erro de UpFile com GED'
EndIf

Return lRet



//////////// Method
Method GetFile( cFile ) Class ClsJurGED
Local lRet    := .F.
Local nRet    := -1
Local cBuffer := ''

Default cFile := ''

cBuffer := cFile

If ::nHandle >= 0
	nRet := ExeDLLRun2( ::nHandle, 4, cBuffer )
EndIf

lRet := !( nRet < 0 )

If !lRet .AND. ::lShowErrCos
	ConOut( STR0007 ) //'Erro de GetFile com GED'
EndIf

Return lRet


