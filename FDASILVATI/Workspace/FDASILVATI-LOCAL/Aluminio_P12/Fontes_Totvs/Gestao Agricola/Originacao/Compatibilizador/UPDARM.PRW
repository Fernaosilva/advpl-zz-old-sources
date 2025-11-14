#INCLUDE "Protheus.ch"

/** {Protheus.doc} UPDARM
Rotina para compatibilização do dicionario e menus da aplicação

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Main Function UPDARM()
Local oDlg    := Nil
Local oBrowse := Nil
Local aItems  := Array(0)
Local nOpcao  := 0
Private aLog  := Array(0)

aAdd( aLog, '================================================================================' )
aAdd( aLog, "Update: " + ProcName() + " - Inicio: " + DtoC( Date() ) + ' ' + Time() ) //'Update: '###' - Inicio: '
aAdd( aLog, '--------------------------------------------------------------------------------' )

DEFINE MSDIALOG oDlg TITLE "Atualização para Originação de Grãos" PIXEL FROM 180,180 TO 550,700 //STYLE nOR(WS_VISIBLE,WS_POPUP) //"Atualização para Originação de Grãos"

    aAdd( aItems, { "001", "Atualiza Originação de Grãos - Dicionarios"	, "{|| UPDARM01() }" } ) //"Atualiza Originação de Grãos - Dicionarios"
    
    oBrowse := TCBrowse():New( 001 , 001, 260, 156, , { "Codigo", "Atualização" }, { 50, 100 }, oDlg, , , , , {|| }, , , , , , , .F., , .T., , .F., , , ) //"Codigo"###"Atualização"
    oBrowse:SetArray( aItems )

    oBrowse:AddColumn( TCColumn():New( "Codigo"     , { || aItems[ oBrowse:nAt, 1 ] }, , , , "LEFT", , .F., .T., , , , .F., ) ) //"Codigo"
    oBrowse:AddColumn( TCColumn():New( "Atualização", { || aItems[ oBrowse:nAt, 2 ] }, , , , "LEFT", , .F., .T., , , , .F., ) ) //"Atualização"

    TButton():New( 170, 082, "Executar", oDlg, {|| nOpcao := oBrowse:nAt, oDlg:End() }	, 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Executar"
    TButton():New( 170, 142, "Fechar"  , oDlg, {|| oDlg:End() }								, 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Fechar"

ACTIVATE DIALOG oDlg CENTERED

If nOpcao > 0

	aAdd( aLog, '--------------------------------------------------------------------------------' )
	aAdd( aLog, "Opção: " + aItems[ nOpcao, 1 ] + ' - ' + aItems[ nOpcao, 2 ] + " - Inicio: " + DtoC( Date( ) ) + ' ' + Time( ) ) //'Opção: '###' - Inicio: '
	aAdd( aLog, '--------------------------------------------------------------------------------' )

	Eval( &( aItems[ nOpcao, 3 ] ) )

	aAdd( aLog, '--------------------------------------------------------------------------------' )
	aAdd( aLog, "Opção: " + aItems[ nOpcao, 1 ] + ' - ' + aItems[ nOpcao, 2 ] + " - Fim: " + DtoC( Date( ) ) + ' ' + Time( ) ) //'Opção: '###' - Fim: '
	aAdd( aLog, '--------------------------------------------------------------------------------' )

EndIf

aAdd( aLog, '--------------------------------------------------------------------------------' )
aAdd( aLog, "Update: " + ProcName( ) + " - Fim: " + DtoC( Date( ) ) + ' ' + Time( ) ) //'Update: '###' - Fim: '
aAdd( aLog, '================================================================================' )

GravarLog( )

MsgInfo( "Update executado com sucesso!!!" ) //"Update executado com sucesso!!!"

Return()


/** {Protheus.doc} GravarLog
Função para gravar log das atualizações

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function GravarLog()
Local cFile  := 'UPDARM.LOG'
Local nFile  := Nil
Local cTexto := ''
Local nX     := 0

If File( cFile )
	fErase( cFile )
EndIf

nFile := MsFCreate( cFile, 0 )

For nX := 1 to Len( aLog )

	cTexto := aLog[ nX ] + Chr( 13 ) + Chr( 10 )

	fWrite( nFile, cTexto, Len( cTexto ) )

Next nX

FClose( nFile )

Return( Nil )


/** {Protheus.doc} AbrirSM0Ex
Função que abre a tabela de cadastro de empresas

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AbrirSM0Ex()
Local nLoop  := 0 
Local lOpen  := .f.
Local aLista := {}
Local nX     := 0
Local nZ     := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .f., .f. ) 
	If .Not. Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf
	Sleep( 500 ) 
Next nLoop 

If .Not. lOpen
	UserException( "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" )  //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	Return( aLista )
EndIf

For nZ := 1 to 3

	dbSelectArea( "SM0" )
	dbSetOrder( 1 )
	dbGotop()
	While .Not. Eof()
	
		If aScan( aLista, { | aX | aX[ 2 ] == M0_CODIGO } ) = 0
	
			nX := nX + 1
			aAdd( aLista, {} )
			aAdd( aLista[ nX ], '0' )
			aAdd( aLista[ nX ], M0_CODIGO )
			aAdd( aLista[ nX ], M0_NOME )
	
		EndIf
	
		dbSkip()
	EndDo

Next nZ

Return( aLista )