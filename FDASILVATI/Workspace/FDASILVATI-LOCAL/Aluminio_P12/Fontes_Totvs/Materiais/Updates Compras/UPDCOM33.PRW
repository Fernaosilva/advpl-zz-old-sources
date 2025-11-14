#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'UPDCOM33.CH'
 
/*
 Programa ³ UPDCOM33		º Autor ³ Microsiga          º Data ³  22/07/2016
 Descricao³ 
 Uso      ³ U_UPDCOM33
*/
/*/{Protheus.doc} UPDCOM33
(Funcao de update dos dicionários para compatibilização.
 Altera o tamanho dos campos referente a item da SC e Pedido na tabela COK)
@type function
@author vitor.pires
@since 22/07/2016
@version 1.0
@return ${return}, ${return_description}
@example
(u_updcom33)
/*/User Function UPDCOM33()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local cPaisLoc:='BRA'
Local   cTitulo  := STR0001 //'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS'
Local   cDesc1   := STR0002 //'Esta rotina tem como função Alterar o tamanho dos campos COK_ITEM e COK_ITPED'
Local   cDesc2   := STR0003 //'referentes aos itens da SC e do Pedido de Compras.'
Local   cDesc3   := STR0004 //'Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros'
Local   cDesc4   := STR0005 //'usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um'
Local   cDesc5   := STR0006 //'BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso '
Local   cDesc6   := STR0007 //'ocorra eventuais falhas, esse backup seja ser restaurado.'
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
		If  ApMsgNoYes( STR0008, cTitulo ) //'Confirma a atualização dos dicionários ?'
			oProcess := MsNewProcess():New( { | lEnd | lOk := UPDProc( @lEnd, aMarcadas ) }, STR0009, STR0010, .F. ) //'Atualizando'###'Aguarde, atualizando ...'
			oProcess:Activate()

			If lOk
				Final( STR0011 ) //'Atualização Concluída.'
			Else
				Final( STR0012 ) //'Atualização não Realizada.'
			EndIf

		Else
			Final( STR0012 ) //'Atualização não Realizada.'

		EndIf

	Else
		Final( STR0012 ) //'Atualização não Realizada.'

	EndIf

EndIf

Return NIL


/*/{Protheus.doc} UPDProc
(Processamento principal)
@type function
@author vitor.pires
@since 22/07/2016
@version 1.0
@param lEnd, ${param_type}, (Descrição do parâmetro)
@param aMarcadas, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function UPDProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cTCBuild  := 'TCGetBuild'
Local   cTexto    := ''
Local   cTopBuild := ''
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL

Private aArqUpd   := {}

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

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 70 ) + CRLF
			cTexto += STR0013 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF //'Empresa : '

			oProcess:SetRegua1( 8 )
                                        
			oProcess:IncRegua1( STR0014 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de dados - '
			oProcess:IncRegua2( STR0015) //'Atualizando campos'
			//Atualiza o dicionário SX3
			UPDAtuSX3( @cTexto )

			// Alteracao fisica dos arquivos
			__SetX31Mode( .F. )

			If FindFunction(cTCBuild)
				cTopBuild := &cTCBuild.()
			EndIf

			For nX := 1 To Len( aArqUpd )

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					ApMsgStop( STR0016 + aArqUpd[nX] + STR0017, STR0018 ) //'Ocorreu um erro desconhecido durante a atualização da tabela : '###'. Verifique a integridade do dicionário e da tabela.'###'ATENÇÃO'
					cTexto += STR0019 + aArqUpd[nX] + CRLF //'Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : '
				EndIf

			Next nX

			RpcClearEnv()

			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf

		Next nI

		If lOpen

			cAux += Replicate( '-', 70 ) + CRLF
			cAux += Replicate( ' ', 70 ) + CRLF
			cAux += STR0034 + CRLF
			cAux += Replicate( ' ', 70 ) + CRLF
			cAux += Replicate( '-', 70 ) + CRLF
			cAux += CRLF
			cAux += ' Dados Ambiente'        + CRLF
			cAux += ' --------------------'  + CRLF
			cAux += ' Empresa / Filial...: ' + cEmpAnt + '/' + cFilAnt  + CRLF
			cAux += ' Nome Empresa.......: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += ' Nome Filial........: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += ' DataBase...........: ' + DtoC( dDataBase )  + CRLF
			cAux += ' Data / Hora........: ' + DtoC( Date() ) + ' / ' + Time()  + CRLF
			cAux += ' Environment........: ' + GetEnvServer()  + CRLF
			cAux += ' StartPath..........: ' + GetSrvProfString( 'StartPath', '' )  + CRLF
			cAux += ' RootPath...........: ' + GetSrvProfString( 'RootPath', '' )  + CRLF
			cAux += ' Versao.............: ' + GetVersao(.T.)  + CRLF
			cAux += ' Usuario Microsiga..: ' + __cUserId + ' ' +  cUserName + CRLF
			cAux += ' Computer Name......: ' + GetComputerName()  + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += ' Dados Thread' + CRLF
				cAux += ' --------------------'  + CRLF
				cAux += ' Usuario da Rede....: ' + aInfo[nPos][1] + CRLF
				cAux += ' Estacao............: ' + aInfo[nPos][2] + CRLF
				cAux += ' Programa Inicial...: ' + aInfo[nPos][5] + CRLF
				cAux += ' Environment........: ' + aInfo[nPos][6] + CRLF
				cAux += ' Conexao............: ' + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF
			EndIf
			cAux += Replicate( '-', 70 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0035 From 3, 0 to 340, 417 Pixel

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, '' ), If( cFile == '', .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel // Salva e Apaga //'Salvar Como...'

			Activate MsDialog oDlg Center

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet

/*/{Protheus.doc} UPDAtuSX3
(Funcao de processamento da gravacao do SX3 - Campos)
@author vitor.pires
@since 22/07/2016
@version 1.0
@param cTexto, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function UPDAtuSX3( cTexto )
Local ni
Local aCampos:= {"COI_ITEM","COK_ITEM","COK_ITPED","COH_ITEM","COH_ITPED"}

cTexto  += STR0020 + CRLF + CRLF //'Inicio da Atualizacao do SX3'

SX3->(dbSetOrder(2))

oProcess:IncRegua2( STR0022 ) //'Atualizando Campos de Tabelas (SX3)...'
For ni:=1 to Len(aCampos)
	If SX3->(dbSeek(aCampos[ni]))
		RecLock( 'SX3', .F. )
		SX3->X3_TAMANHO:=4
		dbCommit()
		MsUnLock()
		cTexto += STR0021 + aCampos[ni] + CRLF //'Alterado o Tamanho do campo '
	EndIf
Next ni

aAdd( aArqUpd, 'COI' )
aAdd( aArqUpd, 'COK' )
aAdd( aArqUpd, 'COH' )

cTexto += CRLF + STR0023 + CRLF + Replicate( '-', 70 ) + CRLF + CRLF //'Final da Atualizacao do SX3'

Return Nil

/*/{Protheus.doc} EscEmpresa
(Funcao Generica para escolha de Empresa, montado pelo SM0_ 
 Retorna vetor contendo as selecoes feitas.
 Se nao For marcada nenhuma o vetor volta vazio.
)
@type function
@author vitor.pires
@since 22/07/2016
@version 1.0
@return ${return}, ${return_description}
/*/Static Function EscEmpresa()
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
	ApMsgStop( STR0024 ) //'Não foi possível abrir SM0 exclusivo.'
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

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title '' From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0025 //'Tela para Múltiplas Seleções de Empresas/Filiais'

oDlg:cTitle := STR0026 //'Selecione a(s) Empresa(s) para Atualização'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0027 Size 178, 095 Of oDlg Pixel //'Empresa'
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0028   Message STR0029 Size 40, 007 Pixel Of oDlg; //'Todos'###'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0036  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0030 Of oDlg //'Inverter Seleção'

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0027 Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0037  Of oDlg
@ 123, 50 Button oButMarc Prompt STR0038 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0039  Of oDlg
@ 123, 80 Button oButDMar Prompt STR0040 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0041  Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0031  Enable Of oDlg //'Confirma a Seleção'
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0032 Enable Of oDlg //'Abandona a Seleção'
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
dbCloseArea()

Return  aRet


/*/{Protheus.doc} MarcaTodos
(Funcao Auxiliar para marcar/desmarcar todos os itens do ListBox ativo)
@author vitor.pires
@since 22/07/2016
@version 1.0
@param lMarca, ${param_type}, (Descrição do parâmetro)
@param aVetor, array, (Descrição do parâmetro)
@param oLbx, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL

/*/{Protheus.doc} InvSelecao
(Funcao Auxiliar para inverter selecao do ListBox Ativo)
@author vitor.pires
@since 22/07/2016
@param aVetor, array, (Descrição do parâmetro)
@param oLbx, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL

/*/{Protheus.doc} RetSelecao
(Funcao Auxiliar que monta o retorno com as selecoes)
@author vitor.pires
@since 22/07/2016
@param aRet, array, (Descrição do parâmetro)
@param aVetor, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


/*/{Protheus.doc} MarcaMas
(Funcao para marcar/desmarcar usando mascaras)
@author vitor.pires
@since 22/07/2016
@version 1.0
@param oLbx, objeto, (Descrição do parâmetro)
@param aVetor, array, (Descrição do parâmetro)
@param cMascEmp, character, (Descrição do parâmetro)
@param lMarDes, ${param_type}, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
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

/*/{Protheus.doc} VerTodos
(Funcao auxiliar para verificar se estao todos marcardos ou nao)
@type function
@author vitor.pires
@since 22/07/2016
@version 1.0
@param aVetor, array, (Descrição do parâmetro)
@param lChk, ${param_type}, (Descrição do parâmetro)
@param oChkMar, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


/*/{Protheus.doc} MyOpenSM0Ex
(Funcao de processamento abertura do SM0 modo exclusivo)
@author vitor.pires
@since 22/07/2016
@version 1.0
@return ${return}, ${return_description}
@example
/*/Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , 'SIGAMAT.EMP', 'SM0', .F., .F. )

	If !Empty( Select( 'SM0' ) )
		lOpen := .T.
		dbSetIndex( 'SIGAMAT.IND' )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	ApMsgStop( STR0033 ; //'Não foi possível a abertura da tabela '
		, STR0018 ) //'de empresas de forma exclusiva.'###'ATENÇÃO'
EndIf

Return lOpen