#INCLUDE 'PROTHEUS.CH'
#INCLUDE "UPDCOM27.CH"
#INCLUDE "UPDCOM29.CH"

//--------------------------------------------------------------------
/*{Protheus.doc} UPDCOM29()
Popula tabela CPM de acordo com os documentos gerados
@author José Eulálio
@since 21/11/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
User Function UPDCOM29()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001  //STR0001 //'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS'
Local   cDesc1   := STR0002  //STR0002 //'Esta rotina tem como função popular a tabela de documentos gerados na Central '
Local   cDesc2   := STR0003  //STR0003 //'de Compras, com esta melhoria é possível visualizar de maneira centralizada'
Local   cDesc3   := STR0004  //STR0004 //'todos os documentos que já foram gerados através das sugestões de compra ou'
Local   cDesc4   := STR0005  //STR0005 //' transferência.  É extremamente recomendavél que se faça o BACKUP '
Local   cDesc5   := STR0006  //STR0006 //'dos DICIONÁRIOS e BASE DE DADOS antes desta atualização, '
Local   cDesc6   := STR0007  //STR0007 //'para que caso ocorram eventuais falhas, esse backup possa ser restaurado.'
Local   cDesc7   := ''
Local   lOk      := .F.

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, '*OFF' ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )
aAdd( aSay, cDesc6 )
aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )       


If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  ApMsgNoYes( STR0008, cTitulo ) //STR0008 //'Confirma a atualização dos dicionários ?'
			oProcess := MsNewProcess():New( { | lEnd | lOk := UPDProc29( @lEnd, aMarcadas ) }, STR0012, STR0013, .F. ) //STR0009, STR0010 //'Atualizando'###'Aguarde, atualizando ...'
			oProcess:Activate()

			If lOk
				Final( STR0009 ) //STR0009 //'Atualização Concluída.'
			Else
				Final( STR0010 ) //STR0010 //'Atualização não Realizada.'
			EndIf

		Else
			Final( STR0010 ) //STR0010 'Atualização não Realizada.'

		EndIf
	
	Else
		Final( STR0010 ) //STR0010 'Atualização não Realizada.'

	EndIf	
EndIf

Return NIL

//--------------------------------------------------------------------
/*{Protheus.doc} UPDProc29()
Inicia o programa sem browser
@author José Eulálio
@since 21/11/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function UPDProc29( lEnd , aMarcadas)
Local cMsg := ''
Local cTexto := ""

Local nI
Local nModulo

Local aRecnoSM0 := {}

Local lOpen := .F.




If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea( 'SM0' )
	dbGoTop()

	While !SM0->( EOF() )
		// So adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End


	If lOpen
		For nI := 1 To Len( aRecnoSM0 )
		
			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
		
			RpcSetType(3) //-- Nao consome licensas
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
			nModulo := 02 // SIGACOM
			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.
		
			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += /*STR0014 +*/ SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF //'Empresa : '
		
			oProcess:SetRegua1( 1 )	
			
			oProcess:IncRegua1(/* STR0015*/ + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de dados - '
			oProcess:IncRegua2( /*STR0016*/) //'Atualizando campos/índices'
			
			//---------------------
			// Popula CPM
			//---------------------						
			PopulaCPM()
				
		Next nI
	EndIf
EndIf
Return
//--------------------------------------------------------------------
/*{Protheus.doc} PopulaCPM()
Popula tabela CPM de acordo com os documentos gerados
@author José Eulálio
@since 21/11/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function PopulaCPM()
Local cMsg  := ''
Local cTipo := ''

//Itens da sugestão
DbSelectArea("DBI")
DBI->(dbSetOrder(1))

//Documentos gerados pela sugestão
DbSelectArea("CPM")
CPM->(DbSetOrder(1))

//Cabeçalho da sugestão para recuperar a filial distribuidora
DbSelectArea("DBH")
DBH->(DbSetOrder(1))

//Parâmetros para recuperar o tipo de documento
DbSelectArea("DBJ")
DBJ->(DbSetOrder(1))

//Posiciona o item
DBI->(DbSeek(xFilial("DBI")))

//Laço de itens
While DBI->(!Eof()) .And. DBI->DBI_FILIAL == xFilial("DBI")	
	
	//Caso já exista o documento na CPM, não grava
	If !(CPM->(DbSeek((xFilial("CPM"))+DBI->(DBI_SUGEST+DBI_FILABA+DBI_PRODUT+DBI_NUMDOC))))
		//Verifica se existe documento gerado		 
		If !Empty(DBI->DBI_NUMDOC)
			//Busca pela filial distribuidora			
			If DBH->(DbSeek(xFilial("DBH")+DBI->DBI_SUGEST))
				//Recupera o tipo de documento							
				If DBJ->(DbSeek(xFilial("DBJ")+DBH->DBH_FILDIS+DBI->DBI_SUGEST))
					//trava DBI para deletar NUMDOC
					RecLock("DBI",.F.)
					//deleta
					DBI->DBI_NUMDOC := ''
					//DBJ_TPSUG  = 1 -> Compra
					//DBJ_TPSUG  = 2 -> Transferência para Abastecida (Venda)
					//DBJ_DOCCOM = 1 -> Solicitação de Compra
					//DBJ_DOCCOM = 2 -> Pedido de Compra 
					If DBJ->DBJ_TPSUG == "2"
						cTipo := "4"
					Else
						If DBJ->DBJ_DOCCOM == "1"
							cTipo := "1"
						Else
							cTipo := "2"
						EndIf
					EndIf					
					//Popula CPM
					A181GRVCPM(DBI->DBI_SUGEST,DBI->DBI_FILABA,DBI->DBI_PRODUT,DBI->DBI_NUMDOC,cTipo,DBJ->DBJ_FILDIS)
					//Destrava DBI depois de gravado
					DBI->(MsUnLock())
				EndIf
			EndIf					
			Endif		
	EndIf	
	DBI->(DbSkip())
EndDo

If cMsg == ''
	cMsg += STR0011//'Não existem documentos gerados.'
EndIf
Alert(cMsg)
Return

//--------------------------------------------------------------------
/*{Protheus.doc} EscEmpresa()
Funcao Generica para escolha de Empresa, montado pelo SM0
Retorna vetor contendo as selecoes feitas.
Se nao For marcada nenhuma o vetor volta vazio. 
@author Ernani Forastieri
@since 27/09/04
@version 1.0
@return aRet
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro  nTipo                           ³
//³ 1  - Monta com Todas Empresas/Filiais      ³
//³ 2  - Monta so com Empresas                 ³
//³ 3  - Monta so com Filiais de uma Empresa   ³
//³                                            ³
//³ Parametro  aMarcadas                       ³
//³ Vetor com Empresas/Filiais pre marcadas    ³
//³                                            ³
//³ Parametro  cEmpSel                         ³
//³ Empresa que sera usada para montar selecao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aSalvAmb := GetArea()
Local   aSalvSM0 := {}
Local   aRet     := {}
Local   aVetor   := {}
Local   oDlg     := NIL
Local   oChkMar  := NIL
Local   oLbx     := NIL
Local   oMascEmp := NIL
Local   oMascFil := NIL
Local   oButMarc := NIL
Local   oButDMar := NIL
Local   oButInv  := NIL
Local   oSay     := NIL
Local   oOk      := LoadBitmap( GetResources(), 'LBOK' )
Local   oNo      := LoadBitmap( GetResources(), 'LBNO' )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ''
Local   cNomEmp  := ''
Local   cMascEmp := '??'
Local   cMascFil := '??'

Local   aMarcadas  := {}


If !MyOpenSm0Ex()
	ApMsgStop( STR0039 ) //'Não foi possível abrir SM0 exclusivo.'
	Return aRet
EndIf


dbSelectArea( 'SM0' )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	SM0->(dbSkip())
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title '' From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0040 //'Tela para Múltiplas Seleções de Empresas/Filiais'

oDlg:cTitle := STR0041 //'Selecione a(s) Empresa(s) para Atualização'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0042 Size 178, 095 Of oDlg Pixel //'Empresa'
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0043   Message STR0044 Size 40, 007 Pixel Of oDlg; //'Todos'###'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0056  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Inverter'
Message STR0045 Of oDlg //'Inverter Seleção'

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0042 Size  40, 08 Of oDlg Pixel //'Empresa'
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0057  Of oDlg //'Máscara Empresa ( ?? )'
@ 123, 50 Button oButMarc Prompt STR0058 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Marcar'
Message STR0059  Of oDlg //'Marcar usando máscara ( ?? )'
@ 123, 80 Button oButDMar Prompt STR0060 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Desmarcar'
Message STR0061  Of oDlg //'Desmarcar usando máscara ( ?? )'

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0046  Enable Of oDlg //'Confirma a Seleção'
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0047 Enable Of oDlg //'Abandona a Seleção'
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
dbCloseArea()

Return aRet


//--------------------------------------------------------------------
/*{Protheus.doc} VerTodos( aVetor, lChk, oChkMar )
Funcao auxiliar para verificar se estao todos marcardos ou nao.
@author Ernani Forastieri
@since 20/11/04
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*{Protheus.doc} RetSelecao( aRet, aVetor )
Funcao Auxiliar que monta o retorno com as selecoes
@author Ernani Forastieri
@since 27/09/04
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*{Protheus.doc} MarcaTodos( lMarca, aVetor, oLbx )
Funcao Auxiliar para marcar/desmarcar todos os itens do ListBox ativo 
@author Ernani Forastieri
@since 27/09/04
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*{Protheus.doc} InvSelecao( aVetor, oLbx )
Funcao Auxiliar para inverter selecao do ListBox Ativo 
@author Ernani Forastieri
@since 27/09/04
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*{Protheus.doc} MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
uncao para marcar/desmarcar usando mascaras  
@author Ernani Forastieri
@since 20/11/04
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == '?' .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == '?' .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] :=  lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL