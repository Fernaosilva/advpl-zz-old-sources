#Include "Protheus.ch"
#INCLUDE "JURA037.CH"

*------------------------------------------------------------------------------*
* Função: Up003232() Autor: Julio de Paula Paz     Data 14/03/2014          *
*------------------------------------------------------------------------------*
* Descrição: Atualizar no sistema os códigos de tipo de honorários, separando  *
*            os códigos gerados pelo sistema padrão e os códigos customizados  *
*            pelo cliente. As numerações de código de tipo de honorário passam *
*            A seguir o seguinte critério:                                     *
*                    a) Numeração de 1 a 500, códigos de honorários gerados    *
*                       pelo sistema padrão                                    *
*                    b) Numeração acima de 501, códigos de honorários gerados  *
*                       pelos usuários, numeração customizada.                 *
*                                                                              *                                  
*------------------------------------------------------------------------------*
* Sintaxe:  Up003232()                                                      *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Específico para o cliente Pinheiro Neto                      *
*------------------------------------------------------------------------------*
#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDJUR.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} Up003232
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  11/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function Up003232( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := STR0004 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := STR0005 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := STR0006 //"ocorram eventuais falhas, esse backup possa ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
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
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

If lAuto
	lOk := .T.
Else
	FormBatch(  cTitulo,  aSay,  aButton )
EndIf

If lOk
	If lAuto
		aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
	Else
		aMarcadas := EscEmpresa()
	EndIf

	If !Empty( aMarcadas )
		If lAuto .OR. MsgNoYes( STR0007, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( STR0011, "Up003232" ) //"Atualização Realizada."
				dbCloseAll()
			Else
				MsgStop( STR0011, "Up003232" ) //"Atualização não Realizada."
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( STR0010 ) //"Atualização Concluída."
			Else
				Final( STR0011 ) //"Atualização não Realizada."
			EndIf
		EndIf

		Else
			MsgStop( STR0011, "Up003232" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "Up003232" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  11/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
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

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := MyOpenSm0(.F.) )
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )
     	// *******************************************************	
     	// Atualizando base de dados com códigos de honorários.  *
			Upd3232Principal(@cTexto)  
		// *******************************************************
			
			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0032 + CRLF //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0033 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0034 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0037 + DtoC( dDataBase )  + CRLF //" DataBase...........: "
			cAux += STR0038 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Ínicio.: "
			cAux += STR0039 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0040 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0041 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0042 + GetVersao(.T.)  + CRLF //" Versão.............: "
			cAux += STR0043 + __cUserId + " " +  cUserName + CRLF //" Usuário TOTVS .....: "
			cAux += STR0044 + GetComputerName() + CRLF //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0045 + CRLF //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0046 + aInfo[nPos][1] + CRLF //" Usuário da Rede....: "
				cAux += STR0047 + aInfo[nPos][2] + CRLF //" Estação............: "
				cAux += STR0048 + aInfo[nPos][5] + CRLF //" Programa Inicial...: "
				cAux += STR0039 + aInfo[nPos][6] + CRLF //" Environment........: "
				cAux += STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexão............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0050 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

			Activate MsDialog oDlg Center

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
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
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ""
Local   cNomEmp  := ""
Local   cMascEmp := "??"
Local   cMascFil := "??"

Local   aMarcadas  := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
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

Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0117 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0118 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0119 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0120   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0122  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0123 Of oDlg //"Inverter Seleção"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0119 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0124  Of oDlg //"Máscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0126    Of oDlg //"Marcar usando máscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0128 Of oDlg //"Desmarcar usando máscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Seleção"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Seleção"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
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
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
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
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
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
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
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
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  11/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop( STR0052 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0053, STR0054 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen

*------------------------------------------------------------------------------*
* Função: Upd3232Principal(cTexto) Autor: Julio de Paula Paz     Data 14/03/2014     *
*------------------------------------------------------------------------------*
* Descrição: Rotina principal do update up003232 que tem como objetivo:        *
*            Atualizar no sistema os códigos de tipo de honorários, separando  *
*            os códigos gerados pelo sistema padrão e os códigos customizados  *
*            pelo cliente. As numerações de código de tipo de honorário passam *
*            A seguir o seguinte critério:                                     *
*                    a) Numeração de 1 a 500, códigos de honorários gerados    *
*                       pelo sistema padrão                                    *
*                    b) Numeração acima de 501, códigos de honorários gerados  *
*                       pelos usuários, numeração customizada.                 *
*                                                                              *                                  
*------------------------------------------------------------------------------*
* Sintaxe:  Upd3232Principal(@cTexto)                                                      *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Específico para o cliente Pinheiro Neto                      *
*------------------------------------------------------------------------------*
Static Function Upd3232Principal(cTexto)
Local lRet
Local aCmpSx3 

Private cWorkNRA:= "", cWorkNTH := ""
Private aDadosNRA := {}, aDadosNTH := {} 
Private cMsg := ""

Begin Sequence
   /*
    Tabelas a serem atualizadas: 
    NRA - Tipos de Honorários 
    NTH - Campos Contrato do Tipo de Honorário
    NT0 - Contratos de Faturamento
    NT1 - Vencimentos do Contrato (Fixo)
    NVE - Caso
    NX0 - Pré-Fatura
    NX8 - Contratos da Pré-Fatura
    NXB - Contratos da Fatura
    NUU - Histórico do Caso
   */
  /*
   If ! ApMsgYesNo("Confirma os ajutes no cadastro de Tipos de Honorários e Tabelas relacionadas, com o novo padrão de código de tipos de honorários?")
      ApMsgInfo("Atualização de base de dados cancelada!")
      Break
   EndIf
  */ 
   // Cria uma tabela temporrária NRA
   aCmpSx3 := NRA->(DbStruct())
   Aadd(aCmpSx3,{"WKCODHON","C",3,0})
   Aadd(aCmpSx3,{"WKRECNO" ,"N",10,0})
   
   //cWorkNRA := E_CriaTrab("NRA",aCmpSx3,cWorkNRA)
   cWorkNRA := CriaTrab(,.F.)
   dbCreate( cWorkNRA, aCmpSx3 )
   dbUseArea( .T.,"DBFCDX", cWorkNRA, cWorkNRA, .T., .F. )
   dbCreateInd( cWorkNRA, "NRA_COD" , &( '{ || NRA_COD }' ) )
     
   // Cria uma tabela temporária NTH
   aCmpSx3 := NTH->(DbStruct())
   Aadd(aCmpSx3,{"WKCODHON","C",3,0})
   Aadd(aCmpSx3,{"WKRECNO" ,"N",10,0})
   
   //cWorkNTH := E_CriaTrab("NTH",aCmpSx3,cWorkNTH)
   cWorkNTH := CriaTrab(,.F.)
   dbCreate( cWorkNTH, aCmpSx3 )
   dbUseArea( .T.,"DBFCDX", cWorkNTH, cWorkNTH, .T., .F. )
   dbCreateInd( cWorkNTH, "NTH_CTPHON+NTH_CAMPO" , &( '{ || NTH_CTPHON+NTH_CAMPO }' ) )
   
   CargaADados()      // Carrega array com os dados para atualizar as tabela NRA e NTH.
   
   Begin Transaction
      Processa({|| LeDados()},"Lendo/processando dados tabelas NRA E NTH...")
      Processa({|| GrvDados()},"Gravando dados tabelas NRA E NTH...")

   End Transaction

   cMsg += "Atualização de base de dados finalizada!" + CRLF + CRLF
   
   cTexto := cMsg
   
End Sequence

If !Empty(cWorkNRA) .And. Select(cWorkNRA) > 0 
   (cWorkNRA)->( dbCloseArea() )
   FErase(cWorkNRA + IndexExt() )
   FErase(cWorkNRA + GetDBExtension() )
EndIf

If !Empty(cWorkNTH) .And. Select(cWorkNTH) > 0
   (cWorkNTH)->( dbCloseArea() )
   FErase(cWorkNTH + IndexExt() )
   FErase(cWorkNTH + GetDBExtension() )
EndIf


Return lRet

*------------------------------------------------------------------------------*
* Função: LeDados() Autor: Julio de Paula Paz     Data 17/03/2014              *
*------------------------------------------------------------------------------*
* Descrição: Lê dados das tabelas NRA e NTH, grava em tabelas temporárias e    *
*            exclui os dados lidos para posterior atualização.                 *
*                                                                              *                                  
*------------------------------------------------------------------------------*
* Sintaxe:  LeDados()                                                          *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Específico para o cliente Pinheiro Neto                      *
*------------------------------------------------------------------------------*
Static Function LeDados()
Local lRet
Local nTotRegs := 0

Begin Sequence   
      nTotRegs += NRA->(LastRec())
      nTotRegs += NTH->(LastRec())
      
      ProcRegua(nTotRegs) 
      
      DbSelectArea("NRA")
      NRA->(DbGoTop())
      Do While ! NRA->(Eof())
         (cWorkNRA)->(DbAppend())
         AvReplace("NRA",cWorkNRA)
         (cWorkNRA)->(MsUnlock())
         
         NRA->(RecLock("NRA",.F.))
         NRA->(DbDelete())
         NRA->(MsUnlock())
         IncProc("Processando registros tabela NRA...")
          
         NRA->(DbSkip())
      EndDo
      
      DbSelectArea("NTH")
      NTH->(DbGoTop())
      Do While ! NTH->(Eof())
         (cWorkNTH)->(DbAppend())
         AvReplace("NTH",cWorkNTH)
         (cWorkNTH)->(MsUnlock())
         
         NTH->(RecLock("NTH",.F.))
         NTH->(DbDelete())
         NTH->(MsUnlock())
         IncProc("Processando registros tabela NTH...")
          
         NTH->(DbSkip())
      EndDo
End Sequence

Return lRet

*------------------------------------------------------------------------------*
* Função: GrvDados() Autor: Julio de Paula Paz     Data 17/03/2014             *
*------------------------------------------------------------------------------*
* Descrição: Grava dados nas tabelas NRA e NTH, com base nas definições de     *
*            especificação funcional.                                          *
*                                                                              *                                  
*------------------------------------------------------------------------------*
* Sintaxe:  GrvDados()                                                         *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Específico para o cliente Pinheiro Neto                      *
*------------------------------------------------------------------------------*
Static Function GrvDados()
Local lRet
Local nTotRegs := 0
Local nRegsAntigo := 34
Local nCodTpHonorario := 501
Local cQry
Local nI
Local nOldArea := Select()
Local nContNra := 0
Local nContNth := 0
Local nContNT0 := 0
Local nContNT1 := 0
Local nContNVE := 0
Local nContNX0 := 0
Local nContNX8 := 0
Local nContNXB := 0
Local nContNUU := 0

Begin Sequence   
   nTotRegs := Len(aDadosNRA) + Len(aDadosNTH)
            
   ProcRegua(nTotRegs) 
      
   // Atualizando registros da tabela NRA com os dados definidos na especificação funcional.
   DbSelectArea("NRA")
   
   For nI := 1 To Len(aDadosNRA)
       NRA->(RecLock("NRA",.T.))
       NRA->NRA_COD    := aDadosNRA[nI][1] 
       NRA->NRA_SIGLA  := aDadosNRA[nI][2] 
       NRA->NRA_DESC   := aDadosNRA[nI][3] 
       NRA->NRA_COBRAH := aDadosNRA[nI][4] 
       NRA->NRA_COBRAF := aDadosNRA[nI][5] 
       NRA->NRA_NCOBRA := aDadosNRA[nI][6] 
       NRA->NRA_ATIVO  := aDadosNRA[nI][7] 
       NRA->NRA_PARCAT := aDadosNRA[nI][8]
       NRA->(MsUnlock())
         
       If (cWorkNRA)->(DbSeek(aDadosNRA[nI][1])) .And. nI <= nRegsAntigo // Os tipos de honorários antigos tinham apenas 034 códigos.
          (cWorkNRA)->(RecLock(cWorkNRA,.F.))                            // Os códigos acima de 034 são novos e não existem no cliente.
          (cWorkNRA)->WKCODHON := NRA->NRA_COD                           // Mas o cliente pode possuir códigos customizados acima de 034.
          (cWorkNRA)->WKRECNO  := NRA->(Recno())                         // Vincula os dados inseridos na tabela NRA ao registro correpondente
          (cWorkNRA)->(MsUnlock())                                       // na tabela temporária cWorkNRA.
       EndIf
         
       IncProc("Processando registros tabela NRA...")
   Next
            
   // Atualizando registros da tabela NTH com os dados definidos na especificação funcional.
   DbSelectArea("NTH")
   
   For nI := 1 To Len(aDadosNTH)
       NTH->(RecLock("NTH",.T.))
       NTH->NTH_CTPHON  := aDadosNTH[nI][1]
       NTH->NTH_CAMPO   := aDadosNTH[nI][2] 
       NTH->NTH_VISIV   := aDadosNTH[nI][3] 
       NTH->NTH_OBRIGA  := aDadosNTH[nI][4] 
       NTH->NTH_VLPAD   := aDadosNTH[nI][5] 
       NTH->NTH_BOTAO   := Val(aDadosNTH[nI][6])
       NTH->(MsUnlock())
          
       If Val(NTH->NTH_CTPHON) <= nRegsAntigo .And. (cWorkNTH)->(DbSeek(AvKey(aDadosNTH[nI][1],"NTH_CTPHON")+Avkey(aDadosNTH[nI][2],"NTH_CAMPO")))
          (cWorkNTH)->(RecLock(cWorkNTH,.F.))                // Os tipos de honorários antigos tinham apenas 034 códigos.
          (cWorkNTH)->WKCODHON := NTH->NTH_CTPHON            // Os códigos acima de 034 são novos e não existem no cliente.
          (cWorkNTH)->WKRECNO  := NTH->(Recno())             // Mas o cliente pode possuir códigos customizados acima de 034.
          (cWorkNTH)->(MsUnlock())                           // Vincula os dados inseridos na tabela NRA ao registro correpondente
       EndIf                                                 // na tabela temporária cWorkNRA.
      
       IncProc("Processando registros tabela NTH...")
   Next
         
   // Atualizando os dados da tabela NRA e NTH com os dados customizados pelo cliente.
   nTotRegs := (cWorkNRA)->(LastRec()) + (cWorkNTH)->(LastRec())
          
   ProcRegua(nTotRegs)
    
   (cWorkNRA)->(DbGoTop())
   Do While ! (cWorkNRA)->(Eof())
      IncProc("Processando registros tabela NRA...")
         
      If ! Empty((cWorkNRA)->WKRECNO) 
         (cWorkNRA)->(DbSkip())
         Loop
      EndIf
      
      nContNra += 1
  
      // Atualizando os dados da tabela NRA
      NRA->(RecLock("NRA",.T.))
      NRA->NRA_COD    := StrZero(nCodTpHonorario,3)      
      NRA->NRA_SIGLA  := (cWorkNRA)->NRA_SIGLA 
      NRA->NRA_DESC   := (cWorkNRA)->NRA_DESC 
      NRA->NRA_COBRAH := (cWorkNRA)->NRA_COBRAH 
      NRA->NRA_COBRAF := (cWorkNRA)->NRA_COBRAF 
      NRA->NRA_NCOBRA := (cWorkNRA)->NRA_NCOBRA 
      NRA->NRA_ATIVO  := (cWorkNRA)->NRA_ATIVO 
      NRA->NRA_PARCAT := (cWorkNRA)->NRA_PARCAT
      NRA->(MsUnlock())
         
      (cWorkNRA)->(RecLock(cWorkNRA,.F.))
      (cWorkNRA)->WKCODHON := StrZero(nCodTpHonorario,3)  
      (cWorkNRA)->WKRECNO  := NRA->(Recno())
      (cWorkNRA)->(MsUnlock())
         
      // Atualizando os dados da tabela NTH         
      (cWorkNTH)->(DbSeek(AvKey((cWorkNRA)->NRA_COD,"NTH_CTPHON")))
      Do While ! (cWorkNTH)->(Eof()) .And. (cWorkNTH)->NTH_CTPHON == AvKey((cWorkNRA)->NRA_COD,"NTH_CTPHON")
         IncProc("Processando registros tabela NTH...")
         
         nContNth += 1     
         
         NTH->(RecLock("NTH",.T.))
         AvReplace(cWorkNTH, "NTH")
         NTH->NTH_CTPHON  := StrZero(nCodTpHonorario,3)  
        
         NTH->(MsUnlock())
          
         (cWorkNTH)->(RecLock(cWorkNTH,.F.))
         (cWorkNTH)->WKCODHON := StrZero(nCodTpHonorario,3)  
         (cWorkNTH)->WKRECNO  := NTH->(Recno())
         (cWorkNTH)->(MsUnlock())
                                 
         (cWorkNTH)->(DbSkip())
      EndDo
         
      nCodTpHonorario += 1
         
      (cWorkNRA)->(DbSkip())
   EndDo
      
   cMsg += "Total Registros Atualizados na Tabela NRA: " + Str(Len(aDadosNRA)+nContNra,3)+ CRLF     
   cMsg += "Total Registros Atualizados na Tabela NTH: " + Str(Len(aDadosNTH)+nContNth,9)+ CRLF 
   
   // Atualizando dados das tabelas NT0, NT1, NVE, NX0, NX8, NXB, NUU
   ProcRegua((cWorkNRA)->(LastRec()))
   (cWorkNRA)->(DbGoTop())
   Do While ! (cWorkNRA)->(Eof())
      IncProc("Processando registros tabelas NT0/NT1/NVE/NX0/NX8/NXB/NUU...")
         
      If Val((cWorkNRA)->WKCODHON) < 501 
         (cWorkNRA)->(DbSkip())
         Loop
      EndIf
      
      // Atualizando dados da tabela NT0 - Contratos de Faturamento
      If Select("QRYNT0") > 0 
         QRYNT0->(DbCloseArea())
      EndIf
      cQry := "SELECT NT0.R_E_C_N_O_ AS NT0RECNO "
      cQry += " FROM " +RetSqlName( 'NT0' )+ " NT0 "
      cQry += " WHERE NT0.D_E_L_E_T_ = ' ' "
      cQry += " AND NT0.NT0_FILIAL = '"+ xFilial("NT0") +"' "
      cQry += " AND NT0.NT0_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNT0", .T., .F. )
      Do While ! QRYNT0->(Eof())
         NT0->(DbGoTo(QRYNT0->NT0RECNO))
         NT0->(RecLock("NT0", .F.))
         NT0->NT0_CTPHON := (cWorkNRA)->WKCODHON
         NT0->(MsUnlock())
         nContNT0 += 1
         
         QRYNT0->(DbSkip())
      EndDo
      
      // Atualizando dados da tabela NT1 - Vencimentos do Contrato (Fixo)
      If Select("QRYNT1") > 0
         QRYNT1->(DbCloseArea())
      EndIf
      cQry := "SELECT NT1.R_E_C_N_O_ AS NT1RECNO "
      cQry += " FROM " +RetSqlName( 'NT1' )+ " NT1 "
      cQry += " WHERE NT1.D_E_L_E_T_ = ' ' "
      cQry += " AND NT1.NT1_FILIAL = '"+ xFilial("NT1") +"' "
      cQry += " AND NT1.NT1_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNT1", .T., .F. )
      Do While ! QRYNT1->(Eof())
         NT1->(DbGoTo(QRYNT1->NT1RECNO))
         NT1->(RecLock("NT1", .F.))
         NT1->NT1_CTPHON := (cWorkNRA)->WKCODHON
         NT1->(MsUnlock())
         nContNT1 += 1

         QRYNT1->(DbSkip())
      EndDo
      
      // Atualizando dados da tabela NVE - Caso
      If Select("QRYNVE") > 0
         QRYNVE->(DbCloseArea())
      EndIf
      cQry := "SELECT NVE.R_E_C_N_O_ AS NVERECNO "
      cQry += " FROM " +RetSqlName( 'NVE' )+ " NVE "
      cQry += " WHERE NVE.D_E_L_E_T_ = ' ' "
      cQry += " AND NVE.NVE_FILIAL = '"+ xFilial("NVE") +"' "
      cQry += " AND NVE.NVE_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNVE", .T., .F. )
      Do While ! QRYNVE->(Eof())
         NVE->(DbGoTo(QRYNVE->NVERECNO))
         NVE->(RecLock("NVE", .F.))
         NVE->NVE_CTPHON := (cWorkNRA)->WKCODHON
         NVE->(MsUnlock())
         nContNVE += 1

         QRYNVE->(DbSkip()) 
      EndDo  
      
      // Atualizando dados da tabela NX0 - Pré-Fatura
      If Select("QRYNX0") > 0  
         QRYNX0->(DbCloseArea())
      EndIf
      cQry := "SELECT NX0.R_E_C_N_O_ AS NX0RECNO "
      cQry += " FROM " +RetSqlName( 'NX0' )+ " NX0 "
      cQry += " WHERE NX0.D_E_L_E_T_ = ' ' "
      cQry += " AND NX0.NX0_FILIAL = '"+ xFilial("NX0") +"' "
      cQry += " AND NX0.NX0_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNX0", .T., .F. )
      Do While ! QRYNX0->(Eof())
         NX0->(DbGoTo(QRYNX0->NX0RECNO))
         NX0->(RecLock("NX0", .F.))
         NX0->NX0_CTPHON := (cWorkNRA)->WKCODHON
         NX0->(MsUnlock())
         nContNX0 += 1

         QRYNX0->(DbSkip())
      EndDo 
      
      // Atualizando dados da tabela NX8 - Contratos da Pré-Fatura
      If Select("QRYNX8") > 0  
         QRYNX8->(DbCloseArea())
      EndIf
      cQry := "SELECT NX8.R_E_C_N_O_ AS NX8RECNO "
      cQry += " FROM " +RetSqlName( 'NX8' )+ " NX8 "
      cQry += " WHERE NX8.D_E_L_E_T_ = ' ' "
      cQry += " AND NX8.NX8_FILIAL = '"+ xFilial("NX8") +"' "
      cQry += " AND NX8.NX8_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNX8", .T., .F. )
      Do While ! QRYNX8->(Eof())
         NX8->(DbGoTo(QRYNX8->NX8RECNO))
         NX8->(RecLock("NX8", .F.))
         NX8->NX8_CTPHON := (cWorkNRA)->WKCODHON
         NX8->(MsUnlock())
         nContNX8 += 1

         QRYNX8->(DbSkip())
      EndDo
      
      // Atualizando dados da tabela NXB - Contratos da Fatura
      If Select("QRYNXB") > 0  
         QRYNXB->(DbCloseArea())
      EndIf
      cQry := "SELECT NXB.R_E_C_N_O_ AS NXBRECNO "
      cQry += " FROM " +RetSqlName( 'NXB' )+ " NXB "
      cQry += " WHERE NXB.D_E_L_E_T_ = ' ' "
      cQry += " AND NXB.NXB_FILIAL = '"+ xFilial("NXB") +"' "
      cQry += " AND NXB.NXB_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNXB", .T., .F. )
      Do While ! QRYNXB->(Eof())
         NXB->(DbGoTo(QRYNXB->NXBRECNO))
         NXB->(RecLock("NXB", .F.))
         NXB->NXB_CTPHON := (cWorkNRA)->WKCODHON
         NXB->(MsUnlock())
         nContNXB += 1

         QRYNXB->(DbSkip())
      EndDo
      
      // Atualizando dados da tabela NUU - Histórico do Caso
      If Select("QRYNUU") > 0  
         QRYNUU->(DbCloseArea())
      EndIf
      cQry := "SELECT NUU.R_E_C_N_O_ AS NUURECNO "
      cQry += " FROM " +RetSqlName( 'NUU' )+ " NUU "
      cQry += " WHERE NUU.D_E_L_E_T_ = ' ' "
      cQry += " AND NUU.NUU_FILIAL = '"+ xFilial("NUU") +"' "
      cQry += " AND NUU.NUU_CTPHON = '"+(cWorkNRA)->NRA_COD+"' "

      cQry := ChangeQuery(cQry, .F.)
      dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYNUU", .T., .F. )
      Do While ! QRYNUU->(Eof())
         NUU->(DbGoTo(QRYNUU->NUURECNO))
         NUU->(RecLock("NUU", .F.))
         NUU->NUU_CTPHON := (cWorkNRA)->WKCODHON
         NUU->(MsUnlock())
         nContNUU += 1
         
         QRYNUU->(DbSkip())
      EndDo
      
      (cWorkNRA)->(DbSkip())
   EndDo
    
   cMsg += "Total Registros Atualizados na Tabela NT0: " + Str(nContNT0,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NT1: " + Str(nContNT1,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NVE: " + Str(nContNVE,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NX0: " + Str(nContNX0,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NX8: " + Str(nContNX8,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NXB: " + Str(nContNXB,9)+ CRLF 
   cMsg += "Total Registros Atualizados na Tabela NUU: " + Str(nContNUU,9)+ CRLF + CRLF
   
   If Select("QRYNT0") > 0  
      QRYNT0->(DbCloseArea())
   EndIf 
   
   If Select("QRYNT1") > 0  
      QRYNT1->(DbCloseArea())
   EndIf

   If Select("QRYNVE") > 0  
      QRYNVE->(DbCloseArea())
   EndIf

   If Select("QRYNX0") > 0  
      QRYNX0->(DbCloseArea())
   EndIf

   If Select("QRYNX8") > 0  
      QRYNX8->(DbCloseArea())
   EndIf

   If Select("QRYNXB") > 0  
      QRYNXB->(DbCloseArea())
   EndIf

   If Select("QRYNUU") > 0  
      QRYNUU->(DbCloseArea())
   EndIf        
  
End Sequence

DbSelectArea(nOldArea)

Return lRet

*------------------------------------------------------------------------------*
* Função: CargaADados() Autor: Julio de Paula Paz     Data 17/03/2014          *
*------------------------------------------------------------------------------*
* Descrição: Monta Array com dados das Tabelas NRA e NTH conform definição em  *
*            especificação funcional, para posterior atualização da base de    *
*            dados.                                                            *
*                                                                              *                                  
*------------------------------------------------------------------------------*
* Sintaxe:  CargaADados()                                                      *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Específico para o cliente Pinheiro Neto                      *
*------------------------------------------------------------------------------*
Static Function CargaADados() 
Local lRet

Begin Sequence
   // Carrega os dados do array "aDadosNRA"
    aAdd( aDadosNRA, { '001'   ,' '             ,'Hora'                                                            ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora' // STR0036
    aAdd( aDadosNRA, { '002'   ,' '             ,'Hora - Limite Geral'                                             ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora - Limite Geral' // STR0037
    aAdd( aDadosNRA, { '003'   ,' '             ,'Fixo - Partido'                                                  ,'2'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo - Partido' //STR0038
    aAdd( aDadosNRA, { '004'   ,' '             ,'Hora - Limite por Fatura'                                        ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora - Limite por Fatura' // STR0039
    aAdd( aDadosNRA, { '005'   ,' '             ,'Fixo - Parc. Pre-Definido'                                       ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo - Parc. Pre-Definido'  // STR0040 
    aAdd( aDadosNRA, { '006'   ,' '             ,'Fixo - Parc. Ocorrência'                                         ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo - Parc. Ocorrência' // STR0041
    aAdd( aDadosNRA, { '007'   ,' '             ,'Fixo e Hora - Misto'                                             ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo e Hora - Misto' // STR0042
    aAdd( aDadosNRA, { '008'   ,' '             ,'Fixo e Hora - Valor mínimo'                                      ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo e Hora - Valor mínimo'  // STR0043
    aAdd( aDadosNRA, { '009'   ,' '             ,'Não cobrar'                                                      ,'2'           ,'2'           ,'1'          ,'1'     ,'2'}) // 'Não cobrar'  // STR0044 
    aAdd( aDadosNRA, { '010'   ,' '             ,'Fixo - Final de Contrato'                                        ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo - Final de Contrato' // STR0045
    aAdd( aDadosNRA, { '011'   ,' '             ,'Hora e Fixo (Partido)'                                           ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Hora e Fixo (Partido)' // STR0046
    aAdd( aDadosNRA, { '012'   ,' '             ,'Hora - Limite geral e por Fatura'                                ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora - Limite geral e por Fatura' // STR0047
    aAdd( aDadosNRA, { '013'   ,' '             ,'Hora e Fixo (Pré-Definido)'                                      ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora e Fixo (Pré-Definido)' // STR0048 
    aAdd( aDadosNRA, { '014'   ,' '             ,'Hora e Fixo (Ocorrência)'                                        ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora e Fixo (Ocorrência)'  // STR0049 
    aAdd( aDadosNRA, { '015'   ,' '             ,'Hora (Limite por Fatura) e Fixo (Partido)'                       ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Hora (Limite por Fatura) e Fixo (Partido)' // STR0050
    aAdd( aDadosNRA, { '016'   ,' '             ,'Hora (Limite por Fatura) e Fixo (Pré-Definido)'                  ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite por Fatura) e Fixo (Pré-Definido)' // STR0051  
    aAdd( aDadosNRA, { '017'   ,' '             ,'Hora (Limite de Fatura) e Fixo (Ocorrência)'                     ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite de Fatura) e Fixo (Ocorrência)' // STR0052 
    aAdd( aDadosNRA, { '018'   ,' '             ,'Fixo (Partido) com Faixa e Valor (Quantidade de Casos)'          ,'2'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo (Partido) com Faixa e Valor (Quantidade de Casos)' // STR0053 
    aAdd( aDadosNRA, { '019'   ,' '             ,'Hora com Faixa de Valor'                                         ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora com Faixa de Valor' // STR0054
    aAdd( aDadosNRA, { '020'   ,' '             ,'Hora (Limite por Fatura) com Faixa de Valor'                     ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite por Fatura) com Faixa de Valor' // STR0055
    aAdd( aDadosNRA, { '021'   ,' '             ,'Fixo (Partido) com Limite geral'                                 ,'2'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo (Partido) com Limite geral'  // STR0056
    aAdd( aDadosNRA, { '022'   ,' '             ,'Fixo (Pre-Definido) com Limite geral'                            ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo (Pre-Definido) com Limite geral'  // STR0057
    aAdd( aDadosNRA, { '023'   ,' '             ,'Fixo (Ocorrência) com Limite geral'                              ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo (Ocorrência) com Limite geral'  // STR0058 
    aAdd( aDadosNRA, { '024'   ,' '             ,'Fixo e Hora (Misto) com Limite geral'                            ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo e Hora (Misto) com Limite geral' // STR0059 
    aAdd( aDadosNRA, { '025'   ,' '             ,'Fixo e Hora (Valor Mínimo) com Limite geral'                     ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo e Hora (Valor Mínimo) com Limite geral' // STR0060
    aAdd( aDadosNRA, { '026'   ,' '             ,'Hora e Fixo (Partido) com Limite geral'                          ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Hora e Fixo (Partido) com Limite geral' // STR0061
    aAdd( aDadosNRA, { '027'   ,' '             ,'Hora e Fixo (Pre-Definido) com limite geral'                     ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora e Fixo (Pre-Definido) com limite geral'  // STR0062
    aAdd( aDadosNRA, { '028'   ,' '             ,'Hora e Fixo (Ocorrência) com Limite geral'                       ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora e Fixo (Ocorrência) com Limite geral'  // STR0063
    aAdd( aDadosNRA, { '029'   ,' '             ,'Hora (Limite por Fatura) e Fixo (Partido) com Limite geral'      ,'1'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Hora (Limite por Fatura) e Fixo (Partido) com Limite geral' // STR0064
    aAdd( aDadosNRA, { '030'   ,' '             ,'Hora (Limite por Fatura) e Fixo (Pré-Definido) com limite geral' ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite por Fatura) e Fixo (Pré-Definido) com limite geral' // STR0065
    aAdd( aDadosNRA, { '031'   ,' '             ,'Hora (Limite por Fatura) e Fixo (Ocorrência) com limite geral'   ,'1'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite por Fatura) e Fixo (Ocorrência) com limite geral' // STR0066
    aAdd( aDadosNRA, { '032'   ,' '             ,'Fixo (Partido) com Faixa de Valor (Quant. Casos) e Limite Geral' ,'2'           ,'1'           ,'2'          ,'1'     ,'1'}) // 'Fixo (Partido) com Faixa de Valor (Quant. Casos) e Limite Geral' // STR0067
    aAdd( aDadosNRA, { '033'   ,' '             ,'Hora com Faixa de Valor e Limite Geral'                          ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora com Faixa de Valor e Limite Geral'  // STR0068
    aAdd( aDadosNRA, { '034'   ,' '             ,'Hora (Limite por Fatura) com Faixa de Valor e Limite geral'      ,'1'           ,'2'           ,'2'          ,'1'     ,'2'}) // 'Hora (Limite por Fatura) com Faixa de Valor e Limite geral' // STR0069
    aAdd( aDadosNRA, { '035'   ,' '             ,'Fixo (Pré-Definido) com Faixa de Valor (Quantidade de Casos)'    ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo (Pré-Definido) com Faixa de Valor (Quantidade de Casos)' // STR0071
    aAdd( aDadosNRA, { '036'   ,' '             ,'Fixo (Ocorrência) com Faixa de Valor (Quantidade de Casos)'      ,'2'           ,'1'           ,'2'          ,'1'     ,'2'}) // 'Fixo (Ocorrência) com Faixa de Valor (Quantidade de Casos)' // STR0072

// Carrega os dados do array "aDadosNTH"
aAdd( aDadosNTH, { '001','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '001','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '001','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '001','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '001','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '001','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '001','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '001','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '001','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '001','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '001','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '001','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '001','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '001','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '001','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '001','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '001','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '001','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '002','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '002','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '002','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '002','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '002','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '002','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '002','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '002','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '002','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '002','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '002','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '002','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '002','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '002','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '002','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '002','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '002','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '002','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '002','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '003','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '003','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '003','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '003','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '003','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '003','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '003','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '003','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '003','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '003','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '003','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '003','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '003','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '003','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '003','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '003','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '003','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '003','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '003','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '003','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '004','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '004','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '004','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '004','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '004','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '004','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '004','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '004','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '004','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '004','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '004','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '004','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '004','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '004','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '004','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '004','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '004','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '004','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '005','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '005','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '005','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '005','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '005','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '005','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '005','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '005','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '005','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '005','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '005','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '005','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '005','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '005','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_QTPARC','1','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '005','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '005','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '005','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '005','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '006','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '006','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '006','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '006','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '006','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '006','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '006','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '006','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '006','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '006','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '006','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '006','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '006','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '006','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '006','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '006','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '006','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '007','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '007','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '007','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '007','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '007','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '007','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '007','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '007','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '007','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '007','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '007','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '007','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '007','NT0_LIMEXH','1','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '007','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '007','NT0_PERCD','1','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_PEREX','1','1','0','1'} )
aAdd( aDadosNTH, { '007','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '007','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_TPCEXC','1','1','','1'} )
aAdd( aDadosNTH, { '007','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '007','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '007','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '007','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '007','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '008','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '008','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '008','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '008','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '008','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '008','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '008','NT0_FIXEXC','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '008','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '008','NT0_LIMEXH','1','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '008','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_PERCD','1','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_PEREX','2','2','1','1'} )
aAdd( aDadosNTH, { '008','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '008','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_TPCEXC','1','1','','1'} )
aAdd( aDadosNTH, { '008','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '008','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '008','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '008','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '008','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '009','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '009','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '009','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '009','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '009','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '009','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '009','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '009','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '009','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '009','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '009','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '009','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '009','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '009','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '009','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '009','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '009','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '010','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '010','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '010','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '010','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '010','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '010','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '010','NT0_FINAJU','2','2','1','1'} )
aAdd( aDadosNTH, { '010','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '010','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '010','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '010','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '010','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '010','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '010','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '010','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '010','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '010','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '011','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '011','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '011','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '011','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '011','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '011','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '011','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '011','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '011','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '011','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '011','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '011','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '011','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '011','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '011','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '011','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '011','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '011','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '011','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '011','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '012','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '012','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '012','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '012','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '012','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '012','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '012','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '012','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '012','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '012','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '012','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '012','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '012','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '012','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '012','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '012','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '012','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '012','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '012','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '013','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '013','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '013','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '013','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '013','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '013','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '013','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '013','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '013','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '013','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '013','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '013','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '013','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '013','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_QTPARC','1','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '013','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '013','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '013','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '013','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '014','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '014','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '014','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '014','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '014','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '014','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '014','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '014','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '014','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '014','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '014','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '014','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '014','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '014','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '014','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '014','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '014','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '015','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '015','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '015','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '015','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '015','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '015','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '015','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '015','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '015','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '015','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '015','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '015','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '015','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '015','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '015','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '015','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '015','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '015','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '015','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '015','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '015','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '016','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '016','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '016','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '016','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '016','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '016','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '016','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '016','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '016','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '016','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '016','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '016','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '016','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '016','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '016','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_QTPARC','1','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '016','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '016','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '016','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '016','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '017','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '017','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '017','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '017','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '017','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '017','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '017','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '017','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '017','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '017','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '017','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '017','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '017','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '017','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '017','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '017','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '017','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '017','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '017','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '018','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '018','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '018','NT0_CINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_CMOEF','1','1','','2'} )
aAdd( aDadosNTH, { '018','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '018','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '018','NT0_DECPAR','1','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_DESPAR','1','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_DINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_DMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '018','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '018','NT0_DTBASE','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '018','NT0_DTREFI','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '018','NT0_DTVENC','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '018','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '018','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '018','NT0_FXABM','1','1','2','2'} )
aAdd( aDadosNTH, { '018','NT0_FXENCM','1','1','2','2'} )
aAdd( aDadosNTH, { '018','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_PARCE','2','2','2','2'} )
aAdd( aDadosNTH, { '018','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '018','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_PERCOR','1','2','0','2'} )
aAdd( aDadosNTH, { '018','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_PERFIX','1','1','0','2'} )
aAdd( aDadosNTH, { '018','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '018','NT0_TPCORR','1','1','1','2'} )
aAdd( aDadosNTH, { '018','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '018','NT0_VLRBAS','1','1','0','2'} )
aAdd( aDadosNTH, { '018','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '018','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_CALFX','1','1','','2'} )
aAdd( aDadosNTH, { '019','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '019','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '019','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '019','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '019','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '019','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '019','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '019','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '019','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '019','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '019','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '019','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '019','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '019','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '019','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '019','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '019','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_CALFX','1','1','','2'} )
aAdd( aDadosNTH, { '020','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '020','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '020','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '020','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '020','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '020','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '020','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '020','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '020','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '020','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '020','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '020','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '020','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '020','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '020','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '020','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '020','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '020','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '021','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '021','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '021','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '021','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '021','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '021','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '021','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '021','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '021','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '021','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '021','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '021','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '021','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '021','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '021','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '021','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '021','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '021','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '021','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '021','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '021','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '021','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '021','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '022','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '022','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '022','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '022','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '022','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '022','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '022','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '022','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '022','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '022','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '022','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '022','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '022','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '022','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_QTPARC','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '022','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '022','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '022','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '022','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '022','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '023','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '023','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '023','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '023','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '023','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '023','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '023','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '023','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '023','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '023','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '023','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '023','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '023','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '023','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '023','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '023','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '023','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '023','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '023','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '024','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '024','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '024','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '024','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '024','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '024','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '024','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '024','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '024','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '024','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '024','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '024','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '024','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '024','NT0_LIMEXH','1','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '024','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '024','NT0_PERCD','1','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_PEREX','1','1','0','1'} )
aAdd( aDadosNTH, { '024','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '024','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '024','NT0_TPCEXC','1','1','','1'} )
aAdd( aDadosNTH, { '024','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '024','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '024','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '024','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '024','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '025','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '025','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '025','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '025','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '025','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '025','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '025','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '025','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '025','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '025','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '025','NT0_FIXEXC','2','2','1','1'} )
aAdd( aDadosNTH, { '025','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '025','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '025','NT0_LIMEXH','1','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '025','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '025','NT0_PERCD','1','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '025','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '025','NT0_TPCEXC','1','1','','1'} )
aAdd( aDadosNTH, { '025','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '025','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '025','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '025','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '025','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '026','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '026','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '026','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '026','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '026','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '026','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '026','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '026','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '026','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '026','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '026','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '026','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '026','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '026','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '026','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '026','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '026','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '026','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '026','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '026','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '026','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '026','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '027','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '027','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '027','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '027','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '027','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '027','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '027','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '027','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '027','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '027','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '027','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '027','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '027','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '027','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '027','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '027','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '027','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '027','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '027','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '028','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '028','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '028','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '028','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '028','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '028','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '028','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '028','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '028','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '028','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '028','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '028','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '028','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '028','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '028','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '028','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '028','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '028','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '028','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '029','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '029','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '029','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_CMOEF','1','1','','1'} )
aAdd( aDadosNTH, { '029','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '029','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '029','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_DTBASE','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '029','NT0_DTREFI','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '029','NT0_DTVENC','1','1','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '029','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '029','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '029','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '029','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '029','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '029','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '029','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_PERFIX','1','1','0','1'} )
aAdd( aDadosNTH, { '029','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '029','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '029','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '029','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '029','NT0_VLRBAS','1','1','0','1'} )
aAdd( aDadosNTH, { '029','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '029','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '030','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '030','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '030','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '030','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '030','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '030','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '030','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '030','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '030','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '030','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '030','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '030','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '030','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_PARCE','2','2','1','1'} )
aAdd( aDadosNTH, { '030','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '030','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_QTPARC','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '030','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '030','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '030','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '030','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '030','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '031','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '031','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '031','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '031','NT0_CINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_CMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '031','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '031','NT0_DECPAR','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_DESPAR','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_DINDIC','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_DMOEF','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_DTBASE','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '031','NT0_DTREFI','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '031','NT0_DTVENC','1','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '031','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '031','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '031','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '031','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '031','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '031','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '031','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_PERCOR','1','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_PERFIX','1','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '031','NT0_TPCORR','1','1','1','1'} )
aAdd( aDadosNTH, { '031','NT0_TPFX','2','2','','2'} )
aAdd( aDadosNTH, { '031','NT0_VLRBAS','1','2','0','1'} )
aAdd( aDadosNTH, { '031','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '031','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '032','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '032','NT0_CFXCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '032','NT0_CINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_CMOEF','1','1','','2'} )
aAdd( aDadosNTH, { '032','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '032','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '032','NT0_DECPAR','1','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_DESPAR','1','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_DINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '032','NT0_DMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '032','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '032','NT0_DTBASE','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '032','NT0_DTREFI','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '032','NT0_DTVENC','1','1','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '032','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '032','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '032','NT0_FXABM','1','1','2','2'} )
aAdd( aDadosNTH, { '032','NT0_FXENCM','1','1','2','2'} )
aAdd( aDadosNTH, { '032','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '032','NT0_PARCE','2','2','2','2'} )
aAdd( aDadosNTH, { '032','NT0_PARFIX','2','2','1','1'} )
aAdd( aDadosNTH, { '032','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '032','NT0_PERCOR','1','2','0','2'} )
aAdd( aDadosNTH, { '032','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '032','NT0_PERFIX','1','1','0','2'} )
aAdd( aDadosNTH, { '032','NT0_QTPARC','2','2','0','2'} )
aAdd( aDadosNTH, { '032','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '032','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '032','NT0_TPCORR','1','1','1','2'} )
aAdd( aDadosNTH, { '032','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '032','NT0_VLRBAS','1','1','0','2'} )
aAdd( aDadosNTH, { '032','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '032','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_CALFX','1','1','','2'} )
aAdd( aDadosNTH, { '033','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '033','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '033','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '033','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '033','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '033','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '033','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '033','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '033','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '033','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '033','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '033','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '033','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '033','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '033','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '033','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '033','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '033','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '033','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_CALFX','1','1','','2'} )
aAdd( aDadosNTH, { '034','NT0_CFACVL','1','1','1','1'} )
aAdd( aDadosNTH, { '034','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '034','NT0_CINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_CMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_CMOELI','1','1','','1'} )
aAdd( aDadosNTH, { '034','NT0_CTBCVL','1','1','1','1'} )
aAdd( aDadosNTH, { '034','NT0_DECPAR','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_DESPAR','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_DINDIC','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_DISPON','1','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_DMOEF','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_DMOELI','1','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_DTBASE','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '034','NT0_DTREFI','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '034','NT0_DTVENC','2','2','CToD( "  /  / " )','1'} )
aAdd( aDadosNTH, { '034','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '034','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '034','NT0_FXABM','2','2','2','2'} )
aAdd( aDadosNTH, { '034','NT0_FXENCM','2','2','2','2'} )
aAdd( aDadosNTH, { '034','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_PARCE','2','2','2','1'} )
aAdd( aDadosNTH, { '034','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '034','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_PERCOR','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_QTPARC','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_SALDOI','1','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '034','NT0_TPCORR','2','2','1','1'} )
aAdd( aDadosNTH, { '034','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '034','NT0_VLRBAS','2','2','0','1'} )
aAdd( aDadosNTH, { '034','NT0_VLRLI','1','1','0','1'} )
aAdd( aDadosNTH, { '034','NT0_VLRLIF','1','1','0','1'} )
aAdd( aDadosNTH, { '035','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '035','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '035','NT0_CINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_CMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '035','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '035','NT0_DECPAR','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_DESPAR','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_DINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_DMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '035','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '035','NT0_DTBASE','1','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '035','NT0_DTREFI','1','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '035','NT0_DTVENC','1','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '035','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '035','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '035','NT0_FXABM','1','1','2','2'} )
aAdd( aDadosNTH, { '035','NT0_FXENCM','1','1','2','2'} )
aAdd( aDadosNTH, { '035','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_PARCE','2','2','1','2'} )
aAdd( aDadosNTH, { '035','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '035','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_PERCOR','1','2','0','2'} )
aAdd( aDadosNTH, { '035','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_PERFIX','1','2','0','2'} )
aAdd( aDadosNTH, { '035','NT0_QTPARC','1','2','0','2'} )
aAdd( aDadosNTH, { '035','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '035','NT0_TPCORR','1','1','1','2'} )
aAdd( aDadosNTH, { '035','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '035','NT0_VLRBAS','1','2','0','2'} )
aAdd( aDadosNTH, { '035','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '035','NT0_VLRLIF','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_CALFX','2','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_CFACVL','2','2','1','1'} )
aAdd( aDadosNTH, { '036','NT0_CFXCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '036','NT0_CINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_CMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_CMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '036','NT0_CTBCVL','2','2','1','1'} )
aAdd( aDadosNTH, { '036','NT0_DECPAR','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_DESPAR','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_DINDIC','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_DISPON','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_DMOEF','1','2','','2'} )
aAdd( aDadosNTH, { '036','NT0_DMOELI','2','2','','1'} )
aAdd( aDadosNTH, { '036','NT0_DTBASE','1','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '036','NT0_DTREFI','2','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '036','NT0_DTVENC','2','2','CToD( "  /  / " )','2'} )
aAdd( aDadosNTH, { '036','NT0_FINAJU','2','2','2','1'} )
aAdd( aDadosNTH, { '036','NT0_FIXEXC','2','2','2','1'} )
aAdd( aDadosNTH, { '036','NT0_FXABM','1','1','2','2'} )
aAdd( aDadosNTH, { '036','NT0_FXENCM','1','1','2','2'} )
aAdd( aDadosNTH, { '036','NT0_LIMEXH','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_PARCE','2','2','2','2'} )
aAdd( aDadosNTH, { '036','NT0_PARFIX','2','2','2','1'} )
aAdd( aDadosNTH, { '036','NT0_PERCD','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_PERCOR','1','2','0','2'} )
aAdd( aDadosNTH, { '036','NT0_PEREX','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_PERFIX','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_QTPARC','2','2','0','2'} )
aAdd( aDadosNTH, { '036','NT0_SALDOI','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_TPCEXC','2','2','','1'} )
aAdd( aDadosNTH, { '036','NT0_TPCORR','1','1','1','2'} )
aAdd( aDadosNTH, { '036','NT0_TPFX','1','1','','2'} )
aAdd( aDadosNTH, { '036','NT0_VLRBAS','1','2','0','2'} )
aAdd( aDadosNTH, { '036','NT0_VLRLI','2','2','0','1'} )
aAdd( aDadosNTH, { '036','NT0_VLRLIF','2','2','0','1'} )
     
aSort( aDadosNTH,,, { |aX, aY| aX[1] < aY[1] } )

End Sequence

Return lRet

/////////////////////////////////////////////////////////////////////////////