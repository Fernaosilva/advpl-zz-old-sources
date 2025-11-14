#INCLUDE 'PROTHEUS.CH'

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
#DEFINE BGDefault 13 // Cod de BackGround da Celula

User Function TestCal()
Local oDlg
Local cMes := StrZero( Month( Date() ) , 2 )
Local cAno := StrZero( Year( Date() )  , 4 )
Local cMesAno := AllTrim( cMes ) + '/' + AllTrim( cAno )
Local oCalend
Local nI

//RpcSetType( 3 )
//RpcSetEnv( '01', '01'  )

Define MsDialog oDlg Title 'Calendário ' + StrTran( cMesAno, '/', ' / ' )  From 0, 0 To 768, 1024 Pixel
//Define MsDialog oDlg Title 'Calendário ' + StrTran( cMesAno, '/', ' / ' )  From 0, 0 To 600,  800 Pixel

oTela := FWFormContainer():New( oDlg )
cIdCalen  := oTela:createHorizontalBox( 92 )
cIdRodape := oTela:createHorizontalBox(  8 )   

cIcoCalen := oTela:createVerticalBox(  5, cIdRodape )
cIcoBotoes:= oTela:createVerticalBox( 95, cIdRodape )

oTela:Activate( oDlg, .F. )

oTelaCaled := oTela:GetPanel( cIdCalen   )
oTelaIcoCa := oTela:GetPanel( cIcoCalen  )
oTelaIcoBt := oTela:GetPanel( cIcoBotoes )

oCalend := JurCalend():New( cMes, cAno )
oCalend:blDblClick  := { | aInfo | DuploClick( oTelaCaled, oCalend, aInfo ) }
oCalend:bRClicked   := { | aInfo, oObj, nRow, nCol | Direita( aInfo[DATADIA] , oObj, nRow, nCol    ) }

//oCalend:bRClicked   := { | aInfo, oObj, nRow, nCol | Direita(  'Botao da Direita ['  + aInfo[1] + ']', oObj, nRow, nCol    ) }
//oCalend:bGotFocus   := { | aInfo | MsgInfo(  'Ficou no Foco ['  + aInfo[1] + ']' ) }
//oCalend:bChange     := { | aInfo | MsgInfo(  'Change ['  + aInfo[1] + ']'         ) }
//oCalend:aFontFooter := { 'Arial', 6, '#000000', .T., 'LEFT' }
//oCalend:nClrBGHead  := RGB( 179, 217, 255 )
//oCalend:nClrBGWeek  := RGB( 128, 128, 128 )
//oCalend:nClrBGFoot  := RGB( 240, 240, 240 )
//oCalend:nClrBGOff   := RGB( 229, 229, 229 )
//oCalend:nClrBGFocus := RGB( 255, 255, 204 )
//oCalend:lWeekColumn := .F. // Exibe ou nao a coluna de semana
//oCalend:lFooterLine := .F. // Exibe ou nao o rodape
//oCalend:lJustWeek   := .T. // Exibe ou nao linhas de semanas justificadas -- Muito lento !!!!
oCalend:Activate( oTelaCaled )

JogaTexto( oCalend )

@ 0, 0 BTNBMP oButCal Resource "BTCALEND" Size 24, 24 Of oTelaIcoCa Pixel
oButCal:cToolTip := "Alterar calendário..."
oButCal:bAction := { || dDiaSel := TrocaCalend( oDlg, CTod( '01/' + oCalend:cRef ) ) , oCalend:SetCalendar( oTelaCaled, Month( dDiaSel ) , Year( dDiaSel ) ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) }
oButCal:Align := CONTROL_ALIGN_ALLCLIENT

@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+015 Button oBtn Prompt '01/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '01', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+040 Button oBtn Prompt '02/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '02', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+065 Button oBtn Prompt '03/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '03', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+090 Button oBtn Prompt '04/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '04', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+115 Button oBtn Prompt '05/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '05', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+05, oTelaIcoBt:nLeft+140 Button oBtn Prompt '06/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '06', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )

@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+015 Button oBtn Prompt '07/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '07', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+040 Button oBtn Prompt '08/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '08', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+065 Button oBtn Prompt '09/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '09', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+090 Button oBtn Prompt '10/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '10', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+115 Button oBtn Prompt '11/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '11', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )
@ oTelaIcoBt:nTop+15, oTelaIcoBt:nLeft+140 Button oBtn Prompt '12/2009' Size 25, 10 Of oTelaIcoBt Pixel Action ( oCalend:SetCalendar( oTelaCaled, '12', '2009' ) , oDlg:cTitle := 'Calendário ' + oCalend:cRef, JogaTexto( oCalend ) )

oDlg:lMaximized := .T.
Activate MsDialog oDlg Centered

//RpcClearEnv()
Return NIL


Static Function DuploClick( oDlg, oCalend, aInfo )
Local cMsg := 'Duplo Click Celula ['  + aInfo[ID] + '] '

If     aInfo[ATIVO]
	cMsg += ' Dia ' + StrZer( aInfo[DIA], 2 ) + ' Ativo / Semana ' + StrZer( aInfo[NSEMMES], 2 )
	EditDia( oCalend, aInfo[ID] )
	Alert( cMsg )
ElseIf aInfo[SEMANA]
	cMsg += ' Semana ' + StrZer( aInfo[NSEMMES], 2 )
	Alert( cMsg )
ElseIf aInfo[HEADER]
	cMsg += ' Header'
	Alert( cMsg )
ElseIf aInfo[FOOTER]
	cMsg += ' Footer'
	Alert( cMsg )
Else
	cMsg += ' Dia ' + StrZer( aInfo[DIA], 2 ) + ' Inativo / Semana ' + StrZer( aInfo[NSEMMES], 2 )
	oCalend:SetCalendar( oDlg, aInfo[MES], aInfo[ANO] )
	JogaTexto( oCalend )
EndIf

oDlg:cTitle := 'Calendário ' + oCalend:cRef

Return NIL


Static Function JogaTexto( oCalend )
Local nI
For nI := 1 To Len( oCalend:aCell )
	If     oCalend:aCell[nI][ATIVO]
		oCalend:SetInfo( oCalend:aCell[nI][ID], 'Tt. 000' )
	ElseIf oCalend:aCell[nI][SEMANA]
		//oCalend:SetInfo( oCalend:aCell[nI][ID], 'XX' )
	ElseIf oCalend:aCell[nI][FOOTER]
		oCalend:SetInfo( oCalend:aCell[nI][ID], 'Rodapé' )
	EndIf
Next
Return NIL

Return NIL


Static Function EditDia( oCalend, cId )
Local cGetDia := PadR( oCalend:GetInfo( cId ) , 254 )
Local oDlg    := ''

Define MsDialog oDlg Title 'Edição de Dia' From 178, 181 To 356, 391 Pixel

@ 002, 005 Get oGetDia Var cGetDia Memo Size 097, 070 Pixel Of oDlg
Define SButton From 075, 005 Type 1 Enable Of oDlg Action ( oCalend:SetInfo( cId, cGetDia ) , oDlg:End() )
Define SButton From 075, 075 Type 2 Enable Of oDlg Action oDlg:End()

Activate MsDialog oDlg Center

Return NIL


Static Function Direita( cAlert, oObj, nRow, nCol )
Local oMenu
Local oMenuItem	 := {}

//Alert( cAlert  )

MENU oMenu POPUP Of oObj
aAdd( oMenuItem, MenuAddItem( 'Item 1',,, .T.,,,, oMenu, { ||  Alert( 'Coloque aqui a ação do Item 1 do Menu' ) } ,,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( 'Item 2',,, .T.,,,, oMenu, { ||  Alert( 'Coloque aqui a ação do Item 2 do Menu' ) } ,,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( 'Item 3',,, .T.,,,, oMenu, { ||  Alert( 'Coloque aqui a ação do Item 3 do Menu' ) } ,,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( 'Qual dia?',,, .T.,,,, oMenu, { ||  Alert( cAlert ) } ,,,,, { || .T. } ) )
ENDMENU
Activate POPUP oMenu AT nRow, nCol Of oObj

Return NIL



Static Function TrocaCalend( oWnd, dRef )
Local oDlg, oPanel, oCalend, oFooter, oOk, oCancel
Local dRet := IIf( Empty( dRef ) , Date() , dRef )

Define MsDialog oDlg FROM 000, 000 To 200, 300 Pixel Of oWnd

@ 000, 000 MsPanel oPanel Of oDlg Size 100, 100
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

oCalend := MsCalend():New( 01, 01, oPanel, .T. )
oCalend:Align := CONTROL_ALIGN_ALLCLIENT

// Define o dia a ser exibido no calendário
oCalend:dDiaAtu := dRet

// Code-Block para mudança de Dia
oCalend:bChange := { || dRet :=  oCalend:dDiaAtu, oDlg:End() }

// Code-Block para mudança de mes
//oCalend:bChangeMes := { || ::dLastDate := oCalend:dDiaAtu, ::SetGrid( oCalend:dDiaAtu ) , ::Reset() , EVal( bChangeMonth, oCalend:dDiaAtu, Self ) , oDlg:End() }

oCalend:CanMultSel := .F.

@ 000, 000 MsPanel oFooter Of oDlg Size 000, 010
oFooter:Align := CONTROL_ALIGN_BOTTOM

@ 000, 000 Button oCancel Prompt "Cancelar" Of oFooter Size 030, 000 Pixel
oCancel:bAction := { || oDlg:End() }
oCancel:Align  := CONTROL_ALIGN_RIGHT

@ 000, 000 Button oOk Prompt "Confirmar" Of oFooter Size 030, 000 Pixel
oOk:bAction := { || dRet := oCalend:dDiaAtu, oDlg:End() }
oOk:Align  := CONTROL_ALIGN_RIGHT

Activate MsDialog oDlg Centered

Return  dRet