#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO151.CH"

#DEFINE X3_USADO_EMUSO      "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO   "€€€€€€€€€€€€€€€"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDLO151 บ Autor ณ TOTVS Protheus     บ Data ณ  21/01/2015 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ Projeto de Vale Preseten                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDLO151   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDLO151()

Local   aSay      := {} 
Local   aButton   := {} 
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "para a nova funcionalidade do SIGALOJA/SIGAFRT: Controle para Limite de Sangria"
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc4    := STR0005 //"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo. "
Local   lOk       := .F.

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
// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
    aMarcadas := EscEmpresa()

    If !Empty( aMarcadas )
        If  MsgNoYes( STR0007, cTitulo ) //"Confirma a atualiza็ใo dos dicionแrios ?"
            oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
            oProcess:Activate()

            If lOk
                Final( STR0010 ) //"Atualiza็ใo Concluํda."
            Else
                Final( STR0011 ) //"Atualiza็ใo nใo Realizada."
            EndIf

        Else
            MsgStop( STR0011, "UPDLO151" ) //"Atualiza็ใo nใo Realizada."
        EndIf

    Else
        MsgStop( STR0011, "UPDLO151" ) //"Atualiza็ใo nใo Realizada."

    EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
Local   aSXA        := {} 

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

    dbSelectArea( "SM0" )
    dbGoTop()

    While !SM0->( EOF() )
        // So adiciona no aRecnoSM0 se a empresa for diferente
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
                MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualiza็ใo da empresa "###" nใo efetuada."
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
            
            aSXA := {}

            //------------------------------------
            // Atualiza o dicionแrio SX2
            //------------------------------------
            oProcess:IncRegua1( STR0036 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de arquivos"
            FSAtuSX2()
            
            
            //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
            //ณAtualiza o dicionแrio SIX         ณ
            //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
            oProcess:IncRegua1( STR0114 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de ํndices - "
            FSAtuSIX( @cTexto )

            //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
            //ณAtualiza o dicionแrio SX3         ณ
            //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
            FSAtuSX3( @cTexto, aSXA )
            
            oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de dados - "
            oProcess:IncRegua2( STR0019 ) //"Atualizando campos/ํndices"
            
            // Alteracao fisica dos arquivos
            __SetX31Mode( .F. )
            
            //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
            //ณAtualiza o dicionแrio SX6         ณ
            //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
            oProcess:IncRegua1( STR0024 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de parโmetros - "
            FSAtuSX6( @cTexto )
            

            If FindFunction(cTCBuild)
                cTopBuild := &cTCBuild.()
            EndIf

            For nX := 1 To Len( aArqUpd )

                If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
                    If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
                        !aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
                        TcInternal( 25, "CLOB" )
                    EndIf
                EndIf

                If Select( aArqUpd[nX] ) > 0
                    dbSelectArea( aArqUpd[nX] )
                    dbCloseArea()
                EndIf

                X31UpdTable( aArqUpd[nX] )

                If __GetX31Error()
                    Alert( __GetX31Trace() )
                    MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : "###". Verifique a integridade do dicionแrio e da tabela."###"ATENวรO"
                    cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : "
                EndIf

                If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
                    TcInternal( 25, "OFF" )
                EndIf

            Next nX
       
            RpcClearEnv()

        Next nI

        If MyOpenSm0(.T.)

            cAux += Replicate( "-", 128 ) + CRLF
            cAux += Replicate( " ", 128 ) + CRLF
            cAux += STR0030 + CRLF //"LOG DA ATUALIZACAO DOS DICIONมRIOS"
            cAux += Replicate( " ", 128 ) + CRLF
            cAux += Replicate( "-", 128 ) + CRLF
            cAux += CRLF
            cAux += STR0031 + CRLF //" Dados Ambiente"
            cAux += " --------------------"  + CRLF
            cAux += STR0032 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
            cAux += STR0033 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
            cAux += STR0034 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
            cAux += STR0035 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Inicio.: "
            cAux += STR0016 + GetEnvServer()  + CRLF //" Environment........: "
            cAux += STR0037 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
            cAux += STR0038 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
            cAux += STR0039 + GetVersao(.T.)  + CRLF //" Versao.............: "
            cAux += STR0040 + __cUserId + " " +  cUserName + CRLF //" Usuario TOTVS .....: "

            cAux += Replicate( "-", 128 ) + CRLF
            cAux += CRLF

            cTexto := cAux + cTexto + CRLF

            cTexto += Replicate( "-", 128 ) + CRLF
            cTexto += STR0041 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
            cTexto += Replicate( "-", 128 ) + CRLF

            cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

            Define Font oFont Name "Mono AS" Size 5, 12

            Define MsDialog oDlg Title STR0042 From 3, 0 to 340, 417 Pixel //"Atualizacao concluida."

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



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณESCEMPRESAบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Generica para escolha de Empresa, montado pelo SM0_ บฑฑ
ฑฑบ          ณ Retorna vetor contendo as selecoes feitas.                 บฑฑ
ฑฑบ          ณ Se nao For marcada nenhuma o vetor volta vazio.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EscEmpresa()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Parametro  nTipo                           ณ
//ณ 1  - Monta com Todas Empresas/Filiais      ณ
//ณ 2  - Monta so com Empresas                 ณ
//ณ 3  - Monta so com Filiais de uma Empresa   ณ
//ณ                                            ณ
//ณ Parametro  aMarcadas                       ณ
//ณ Vetor com Empresas/Filiais pre marcadas    ณ
//ณ                                            ณ
//ณ Parametro  cEmpSel                         ณ
//ณ Empresa que sera usada para montar selecao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

oDlg:cToolTip := STR0062 //"Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0063//"Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0064 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oLbx:nAt ), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0119  Message  Size 80, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0065  Enable Of oDlg //"Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0066 Enable Of oDlg //"Abandona a Sele็ใo"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณMARCATODOSบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para marcar/desmarcar todos os itens do    บฑฑ
ฑฑบ          ณ ListBox ativo                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณINVSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para inverter selecao do ListBox Ativo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณRETSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar que monta o retorno com as selecoes        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
    If aVetor[nI][1]
        aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
    EndIf
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ MARCAMAS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para marcar/desmarcar usando mascaras               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
    If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
        If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
            aVetor[nZ][1] :=  lMarDes
        EndIf
    EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ VERTODOS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para verificar se estao todos marcardos    บฑฑ
ฑฑบ          ณ ou nao                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerTodos( aVetor, lChk, nPos )
Local nI     := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := IIf(nI <> nPos, .F., aVetor[nI][1] )
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
    MsgStop( STR0067 + ; //"Nใo foi possํvel a abertura da tabela "
    IIf( lShared, STR0068, STR0069 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENวรO"
EndIf

Return lOpen     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFormataHelpบAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para formatar uma string em uma array respeitando       บฑฑ
ฑฑบ          ณum tamanho maximo para visualizacao de help de campo           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet      := {}
Local nI        := 0
Local nTam      := 0
Local nCont     := 1
Local nPos      := 0
Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZวั"
Local cVogais   := "AEIOUมษอำฺยสฮิÛภศฬาูรีฤหฯึÜ"
Local cPontua   := "(){}[]:.,;"
Local cEspaco   := " " + Chr(13) + Chr(10)
Local cNum      := "0123456789"
Local lPontua   := .F.
Local lUltVog   := .F.
Local lEncVoc   := .F.
Local lEncCon   := .F.
Local lTritongo := .F.
Local lEspaco   := .F.
Local lConEsp   := .F.
Local lPalDuas  := .F.
Local lPalTres  := .F. 
Local nLinMax   := 40 //Limite maximo
                
Default cTexto  := ""
Default nLimite := 35

If Empty(cTexto)
    Return aRet
EndIf

cTexto  := AllTrim(cTexto)
nTam    := Len(cTexto)
aRet    := Array(1)
nPos    := Len(aRet)

If nTam > nLimite
                               
    aRet[nPos] := ""
    For nI := 1 to nTam 
                                              
        If nI > 1
                                                               
            lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
            lUltVog := Upper(Right(aRet[nPos],1)) $ cVogais
            lEncVoc := Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
            lEncCon := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
                                                               
                If lEncCon
                                                                              
                    If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
                                                                                              
                        lTritongo := .T.
                    Else
                        lTritongo := .F.
                    EndIf
          
                Else
                                                               
                    lTritongo := .F.
                
                EndIf
                                                               
            lEspaco := Upper(Substr(cTexto,nI,1)) $ cEspaco
            lConEsp := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
                                                               
//Palavra duas letras, que nao deve ser quebrada

            If nI > 2
                                                                              
                lPalDuas := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
                Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
    
            Else
                                                                              
                lPalDuas := .F.
    
            EndIf                                    
                                                               
//Palavra tres letras, que nao deve ser quebrada

            If !lPalDuas .AND. nI > 2
                                                                              
                lPalTres := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
                Upper(Substr(cTexto,nI + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
            Else
                                                               
                lPalTres := .F.
                
            EndIf
                                                               
                If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. ;
                                                                                                                                                                            !lPalDuas .AND. !lPalTres) .OR. (lEspaco))
                    nCont := 0
                                                                              
                        //Se nao for o ultimo caracter

                        If nI < nTam
                                                                              
                            //Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
    
                            If Upper(Substr(cTexto,nI,1)) $ (cVogais + cConsoa)
                                                                                              
                                If lTritongo
                                                                                                              
                                    aRet[nPos] += Substr(cTexto,nI,1) + "-"
                        
                                Else
                                                                                                              
                                    aRet[nPos] += "-"
                    
                                EndIf
                                                                                                              
                            EndIf
                                                                                              
                        EndIf
                                                                              
                    aAdd(aRet,"")
                    nPos := Len(aRet)
                                                                              
                Else
                                                               
                    //Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
                    
                    lTritongo := .F.
                EndIf
                                                               
        EndIf
                                               
            If !lTritongo
                                               
                //Se for o ๚ltimo caractere trunca de qualquer maneira 
                
                If Len(aRet[nPos]) == nLinMax .AND. !lEspaco //nao pode adicionar mais nada trunca
                
                    nCont := 0
                    aAdd(aRet,"")
                    nPos := Len(aRet) 
                    
                EndIf
                
                aRet[nPos] += Substr(cTexto,nI,1)
            
            EndIf
     nCont++
                                               
    Next nI
                               
    For nI := 1 to Len(aRet)
                                               
        aRet[nI] := LTrim(aRet[nI])
        Next nI 
        
    Else
                               
    aRet[nPos] := cTexto
    
EndIf

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto, aSXA )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )   
Local nPosVld     := 0 
Local nPosSXA     := 0 
Local nPosFolder    := 0
Local cValiddes := ""    // Armazena x3_valid do campo LR_DESC
Local cValidVal := ""   // Armazena x3_valid do campo LR_VALDESC
                           
DbSelectArea("SX3")            
DbSetOrder(1)

cTexto  += STR0043 + " SX3" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"  }

//
// Campos Tabela MGW
//
aAdd( aSX3, { ;
    'MGW'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGW_FILIAL'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    FWGETTAMFILIAL                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0084                                                             , ; //X3_TITULO // "Filial"
    STR0084                                                             , ; //X3_TITSPA 
    STR0084                                                             , ; //X3_TITENG
    STR0085                                                      , ; //X3_DESCRIC //"Filial do Sistema"
    STR0085                                                      , ; //X3_DESCSPA
    STR0085                                                      , ; //X3_DESCENG
    '@!'                                                                     , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    '033'                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME

aAdd( aSX3, { ;
    'MGW'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGW_CAIXA'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    3                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0086                                                             , ; //X3_TITULO //"Caixa"
    STR0086                                                             , ; //X3_TITSPA 
    STR0086                                                             , ; //X3_TITENG
    STR0087                                                              , ; //X3_DESCRIC //"C๓digo do Caixa"
    STR0087                                                             , ; //X3_DESCSPA
    STR0087                                                             , ; //X3_DESCENG
    '@!'                                                       , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME

aAdd( aSX3, { ;
    'MGW'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGW_FPAGTO'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    3                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0088                                                             , ; //X3_TITULO //"Form. Pagto"
    STR0088                                                             , ; //X3_TITSPA 
    STR0088                                                             , ; //X3_TITENG
    STR0089                                                              , ; //X3_DESCRIC //"Forma de Pagamento"
    STR0089                                                             , ; //X3_DESCSPA
    STR0089                                                             , ; //X3_DESCENG
    '@!'                                                       , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME

aAdd( aSX3, { ;
    'MGW'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGW_LIM1'                                                         , ; //X3_CAMPO
    'N'                                                                     , ; //X3_TIPO
    16                                                                      , ; //X3_TAMANHO
    2                                                                       , ; //X3_DECIMAL
    STR0090                                                             , ; //X3_TITULO //"Lim. Cx"
    STR0090                                                             , ; //X3_TITSPA 
    STR0090                                                             , ; //X3_TITENG
    STR0091                                                              , ; //X3_DESCRIC  //"Limite do Caixa"
    STR0091                                                             , ; //X3_DESCSPA
    STR0091                                                             , ; //X3_DESCENG
    '@E 9,999,999,999,999.99'                                                       , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME


aAdd( aSX3, { ;
    'MGW'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGW_LIM2'                                                         , ; //X3_CAMPO
    'N'                                                                     , ; //X3_TIPO
    16                                                                      , ; //X3_TAMANHO
    2                                                                       , ; //X3_DECIMAL
    STR0092                                                             , ; //X3_TITULO //"Lim. Sup"
    STR0092                                                             , ; //X3_TITSPA 
    STR0092                                                             , ; //X3_TITENG
    STR0093                                                              , ; //X3_DESCRIC //"Limite do Superior"
    STR0093                                                             , ; //X3_DESCSPA
    STR0093                                                             , ; //X3_DESCENG
    '@E 9,999,999,999,999.99'                                                       , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME
    
    
// Tabela MGX 

aAdd( aSX3, { ;
    'MGX'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGX_FILIAL'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    FWGETTAMFILIAL                                                          , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0084                                                             , ; //X3_TITULO //"Filial"
    STR0084                                                             , ; //X3_TITSPA
    STR0084                                                             , ; //X3_TITENG
    STR0085                                                              , ; //X3_DESCRIC //"Filial do Sistema"
    STR0085                                                             , ; //X3_DESCSPA
    STR0085                                                             , ; //X3_DESCENG
    '@!'                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME    
    
aAdd( aSX3, { ;
    'MGX'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGX_FPAGTO'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    3                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0088                                                             , ; //X3_TITULO //"Form. Pagto"
    STR0088                                                             , ; //X3_TITSPA 
    STR0088                                                             , ; //X3_TITENG
    STR0089                                                              , ; //X3_DESCRIC // "Forma de Pagamento"
    STR0089                                                             , ; //X3_DESCSPA
    STR0089                                                             , ; //X3_DESCENG
    '@!'                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME
    
aAdd( aSX3, { ;
    'MGX'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGX_VALOR'                                                         , ; //X3_CAMPO
    'N'                                                                     , ; //X3_TIPO
    16                                                                      , ; //X3_TAMANHO
    2                                                                       , ; //X3_DECIMAL
    STR0094                                                             , ; //X3_TITULO //"Valor"
    STR0094                                                             , ; //X3_TITSPA 
    STR0094                                                             , ; //X3_TITENG
    STR0095                                                              , ; //X3_DESCRIC  //"Valor Acmululado"
    STR0095                                                             , ; //X3_DESCSPA
    STR0095                                                             , ; //X3_DESCENG
    '@E 9,999,999,999,999.99'                                             , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    ''                                                                      , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                     , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME      

aAdd( aSX3, { ;
    'MGX'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MGX_DATA'                                                         , ; //X3_CAMPO
    'D'                                                                     , ; //X3_TIPO
    8                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0096                                                             , ; //X3_TITULO //"Data"
    STR0096                                                             , ; //X3_TITSPA 
    STR0096                                                             , ; //X3_TITENG
    STR0096                                                              , ; //X3_DESCRIC 
    STR0096                                                             , ; //X3_DESCSPA
    STR0096                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                , ; //X3_USADO
    'dDataBase'                                                          , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'N'                                                                     , ; //X3_BROWSE
    'A'                                                                     , ; //X3_VISUAL
    'R'                                                                     , ; //X3_CONTEXT
    ''                                                                      , ; //X3_OBRIGAT
    ''                                                                      , ; //X3_VLDUSER
    ''                                                                      , ; //X3_CBOX
    ''                                                                      , ; //X3_CBOXSPA
    ''                                                                      , ; //X3_CBOXENG
    ''                                                                      , ; //X3_PICTVAR
    ''                                                                      , ; //X3_WHEN
    ''                                                                      , ; //X3_INIBRW
    ''                                                                      , ; //X3_GRPSXG
    ''                                                                      , ; //X3_FOLDER
    ''                                                                      } ) //X3_PYME  


      
//
// Atualizando dicionแrio
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } ) 
nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"  } )
nPosFolder := aScan( aEstrut, { |x| AllTrim( x ) == "X3_FOLDER"  } ) 

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

    If !Empty( aSX3[nI][nPosSXG] )
        SXG->( dbSetOrder( 1 ) )
        If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
            If aSX3[nI][nPosTam] <> SXG->XG_SIZE
                aSX3[nI][nPosTam] := SXG->XG_SIZE
                cTexto += STR0045 + aSX3[nI][nPosCpo] + STR0046 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
                cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
                cTexto += STR0047 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
            EndIf
        EndIf
    EndIf

    
    //Verifica se o campo faz parte de um folder a ajusta a sequencia
    If !Empty( aSX3[nI][nPosFolder] )
        nPosSXA := aScan(aSXA, {|a| a[1] == aSX3[nI][nPosArq] .AND. a[7] == aSX3[nI][nPosFolder]})
        If nPosSXA > 0
            aSX3[nI][nPosFolder] := aSXA[nPosSXA][2]
        EndIf 
    EndIf
    
    SX3->( dbSetOrder( 2 ) )

    If !( aSX3[nI][nPosArq] $ cAlias )
        cAlias += aSX3[nI][nPosArq] + "/"
        aAdd( aArqUpd, aSX3[nI][nPosArq] )
    EndIf

    If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

        cSeqAtu   := "00"
        cAliasAtu := aSX3[nI][nPosArq]

        SX3->(dbSetOrder( 1 ))
        SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
        SX3->(dbSkip( -1 ))

        If ( RTrim(SX3->X3_ARQUIVO) == RTrim(cAliasAtu) )
            cSeqAtu := SX3->X3_ORDEM
        EndIf


        cSeqAtu := Soma1(cSeqAtu)
        
        aSX3[nI][nPosOrd] := cSeqAtu

        RecLock( "SX3", .T. )
        For nJ := 1 To Len( aSX3[nI] )
        
                FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
        
        Next nJ
        
        dbCommit()
        MsUnLock()

        cTexto += STR0048 + aSX3[nI][nPosCpo] + CRLF //"Criado o campo "

    Else

        //
        // Verifica se o campo faz parte de um grupo e ajsuta tamanho
        //
        If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
            SXG->( dbSetOrder( 1 ) )
            If SXG->( MSSeek( SX3->X3_GRPSXG ) )
                If aSX3[nI][nPosTam] <> SXG->XG_SIZE
                    aSX3[nI][nPosTam] := SXG->XG_SIZE
                    cTexto +=  STR0045 + aSX3[nI][nPosCpo] + STR0046 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
                    cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
                    cTexto +=  STR0047 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
                EndIf
            EndIf
        EndIf

        //
        // Verifica todos os campos
        //
        
        For nJ := 1 To Len( aSX3[nI] )

            If nJ <> nPosOrd
                cTexto += STR0049 + aSX3[nI][nPosCpo] + CRLF //"Alterado o campo "
                cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0050 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF //" de ["
                cTexto += STR0051 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF //"            para ["
    
                RecLock( "SX3", .F. )
                FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
                dbCommit()
                MsUnLock() 
            EndIf

        Next

    EndIf

    oProcess:IncRegua2( STR0052 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0053 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX3 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0043 + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }


aAdd( aSX6, { ;
    '  '                                                                    , ; //X6_FIL
    'MV_LJLISAN'                                                            , ; //X6_VAR
    'L'                                                                     , ; //X6_TIPO
    STR0097                                                                 , ; //X6_DESCRIC //"Habilita controle para Limite de Sangria"
    ''                                                                      , ; //X6_DSCSPA
    ''                                                                      , ; //X6_DSCENG
    ''                                                                      , ; //X6_DESC1 
    ''                                                                      , ; //X6_DSCSPA1
    ''                                                                      , ; //X6_DSCENG1
    ''                                                                      , ; //X6_DESC2
    ''                                                                      , ; //X6_DSCSPA2
    ''                                                                      , ; //X6_DSCENG2
    '.F.'                                                                   , ; //X6_CONTEUD
    ''                                                                      , ; //X6_CONTSPA
    ''                                                                      , ; //X6_CONTENG
    'S'                                                                     , ; //X6_PROPRI
    ''                                                                      } ) //X6_PYME

aAdd( aSX6, { ;
    '  '                                                                    , ; //X6_FIL
    'MV_LJMSGCX'                                                            , ; //X6_VAR
    'C'                                                                     , ; //X6_TIPO
    STR0098                                                                 , ; //X6_DESCRIC //"Mensagem que sera exibida ao Caixa caso atinja o  "
    ''                                                                      , ; //X6_DSCSPA
    ''                                                                      , ; //X6_DSCENG
    STR0099                                                                 , ; //X6_DESC1 //"Primeiro limite cadastrado. Deve ser"
    ''                                                                      , ; //X6_DSCSPA1
    ''                                                                      , ; //X6_DSCENG1
    STR0100                                                                 , ; //X6_DESC2 //"preenchido com funcao de usuario
    ''                                                                      , ; //X6_DSCSPA2
    ''                                                                      , ; //X6_DSCENG2
    ''                                                                      , ; //X6_CONTEUD
    ''                                                                      , ; //X6_CONTSPA
    ''                                                                      , ; //X6_CONTENG
    'S'                                                                     , ; //X6_PROPRI
    ''                                                                      } ) //X6_PYME

aAdd( aSX6, { ;
    '  '                                                                    , ; //X6_FIL
    'MV_LJSMAIL'                                                            , ; //X6_VAR
    'L'                                                                     , ; //X6_TIPO
    STR0101                                                                 , ; //X6_DESCRIC //"Ativa envio de e-mail ao superior ao atingir "
    ''                                                                      , ; //X6_DSCSPA
    ''                                                                      , ; //X6_DSCENG
    STR0102                                                                 , ; //X6_DESC1 //"o primeiro limite cadastrado.    "
    ''                                                                      , ; //X6_DSCSPA1
    ''                                                                      , ; //X6_DSCENG1
    ''                                                                      , ; //X6_DESC2
    ''                                                                      , ; //X6_DSCSPA2
    ''                                                                      , ; //X6_DSCENG2
    '.F.'                                                                   , ; //X6_CONTEUD
    ''                                                                      , ; //X6_CONTSPA
    ''                                                                      , ; //X6_CONTENG
    'S'                                                                     , ; //X6_PROPRI
    ''                                                                      } ) //X6_PYME


aAdd( aSX6, { ;
    '  '                                                                    , ; //X6_FIL
    'MV_LJEMSUP'                                                            , ; //X6_VAR
    'C'                                                                     , ; //X6_TIPO
    STR0103                                                                 , ; //X6_DESCRIC // "Corpo do e-mail que sera enviada ao Superior do "
    ''                                                                      , ; //X6_DSCSPA
    ''                                                                      , ; //X6_DSCENG
    STR0104                                                                 , ; //X6_DESC1 //"Caixa caso seja atingido o limite cadastrado. "
    ''                                                                      , ; //X6_DSCSPA1
    ''                                                                      , ; //X6_DSCENG1
    STR0105                                                                 , ; //X6_DESC2 //"Deve ser peenchido com funcao de usuario."
    ''                                                                      , ; //X6_DSCSPA2
    ''                                                                      , ; //X6_DSCENG2
    ''                                                                      , ; //X6_CONTEUD
    ''                                                                      , ; //X6_CONTSPA
    ''                                                                      , ; //X6_CONTENG
    'S'                                                                     , ; //X6_PROPRI
    ''                                                                      } ) //X6_PYME
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
    lContinua := .F.
    lReclock  := .F.

    If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
        lContinua := .T.
        lReclock  := .T.
        cTexto += STR0057 + aSX6[nI][1] + aSX6[nI][2] + STR0058 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluํdo o parโmetro "###" Conte๚do ["
    Else
        lContinua := .F.
        lReclock  := .F.
    EndIf

    If lContinua
        If !( aSX6[nI][1] $ cAlias )
            cAlias += aSX6[nI][1] + "/"
        EndIf

        RecLock( "SX6", lReclock )
        For nJ := 1 To Len( aSX6[nI] )
            If FieldPos( aEstrut[nJ] ) > 0
                FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
            EndIf
        Next nJ
        dbCommit()
        MsUnLock()
    EndIf

    oProcess:IncRegua2( STR0059 ) //"Atualizando Arquivos (SX6)..."

Next nI

cTexto += CRLF + STR0053 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX6 )


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Fun็ใo de processamento da grava็ใo do SX2 - Arquivos

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""

AutoGrLog( STR0049 + " SX2" + CRLF ) //"อnicio da Atualiza็ใo"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }


dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MGM
//
aAdd( aSX2, { ;
    "MGW"                                                                   , ; //X2_CHAVE
    cPath                                                                   , ; //X2_PATH
    "MGW"+cEmpr                                                             , ; //X2_ARQUIVO
    STR0106                                                                 , ; //X2_NOME  //"Controle de Limite para Sangria"
    STR0106                                                                 , ; //X2_NOMESPA
    STR0106                                                                 , ; //X2_NOMEENG
    "C"                                                                     , ; //X2_MODO
    ""                                                                      , ; //X2_TTS
    ""                                                                      , ; //X2_ROTINA
    ""                                                                      , ; //X2_PYME
    "MGW_FILIAL+MGW_CAIXA+MGW_FPAGTO"                                       , ; //X2_UNICO
    ""                                                                      , ; //X2_DISPLAY
    ""                                                                      , ; //X2_SYSOBJ
    ""                                                                      , ; //X2_USROBJ
    "1"                                                                     , ; //X2_POSLGT
    "C"                                                                     , ; //X2_MODOEMP
    "C"                                                                     , ; //X2_MODOUN
    0                                                                       } ) //X2_MODULO

//
// Tabela MGX
//
aAdd( aSX2, { ;
    "MGX"                                                                   , ; //X2_CHAVE
    cPath                                                                   , ; //X2_PATH
    "MGX"+cEmpr                                                             , ; //X2_ARQUIVO
    STR0107                                                                 , ; //X2_NOME //"Valor de Limite Sangria"
    STR0107                                                                 , ; //X2_NOMESPA
    STR0107                                                                 , ; //X2_NOMEENG
    "C"                                                                     , ; //X2_MODO
    ""                                                                      , ; //X2_TTS
    ""                                                                      , ; //X2_ROTINA
    ""                                                                      , ; //X2_PYME
    "MGX_FILIAL+MGX_FPAGTO"                                                 , ; //X2_UNICO
    ""                                                                      , ; //X2_DISPLAY
    ""                                                                      , ; //X2_SYSOBJ
    ""                                                                      , ; //X2_USROBJ
    "1"                                                                     , ; //X2_POSLGT
    "C"                                                                     , ; //X2_MODOEMP
    "C"                                                                     , ; //X2_MODOUN
    0                                                                       } ) //X2_MODULO



//
// Atualizando dicionแrio
//

oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

    oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." ) //"Atualizando Arquivos (SX2)..."

    If !SX2->( dbSeek( aSX2[nI][1] ) )

        If !( aSX2[nI][1] $ cAlias )
            cAlias += aSX2[nI][1] + "/"
            cTexto += "Foi incluํda a tabela " + aSX2[nI][1] + CRLF //"Foi incluํda a tabela "
        EndIf

        RecLock( "SX2", .T. )
        For nJ := 1 To Len( aSX2[nI] )
            If FieldPos( aEstrut[nJ] ) > 0
                If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
                    FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
                Else
                    FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
                EndIf
            EndIf
        Next nJ
        dbCommit()
        MsUnLock()

    Else

        //altera for็ado o x2_unico (antes nao realizava as alteracoes, soh inclusoes)
        RecLock( "SX2", .F. )
        For nJ := 1 To Len( aSX2[nI] )
            If FieldPos( aEstrut[nJ] ) > 0
                If AllTrim( aEstrut[nJ] ) $ "X2_UNICO/X2_ROTINA"
                    FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
                EndIf
            EndIf
        Next nJ
        dbCommit()
        MsUnLock()
            
    
        If MSFILE( aSX2[nI][1] + cEmpAnt + "0" , aSX2[nI][1] + cEmpAnt + "0" + "_UNQ"  )
            TcInternal( 60, aSX2[nI][1] + cEmpAnt + "0" + "|" + aSX2[nI][1] + cEmpAnt + "0" + "_UNQ" )

            cTexto += STR0058 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "

        Else
            cTexto += STR0059 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "

        EndIf

    EndIf

Next nI

cTexto += CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  03/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += STR0043 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


aAdd( aSIX, { ;
    'MGW'                                                                   , ; //INDICE
    '1'                                                                     , ; //ORDEM
    'MGW_FILIAL+MGW_CAIXA+MGW_FPAGTO'                                       , ; //CHAVE
    STR0108                                                                 , ; //DESCRICAO // Filial + Caixa + Form. Pagto
    STR0108                                                                 , ; //DESCSPA
    STR0108                                                                 , ; //DESCENG
    'S'                                                                     , ; //PROPRI
    ''                                                                      , ; //F3
    ''                                                                      , ; //NICKNAME
    'N'                                                                     } ) //SHOWPESQ


aAdd( aSIX, { ;
    'MGX'                                                                   , ; //INDICE
    '1'                                                                     , ; //ORDEM
    'MGX_FILIAL+MGX_FPAGTO'                                                 , ; //CHAVE
    STR0110                                                                 , ; //DESCRICAO // Filial + Form Pagto    
    STR0110                                                                 , ; //DESCSPA
    STR0110                                                                 , ; //DESCENG
    'S'                                                                     , ; //PROPRI
    ''                                                                      , ; //F3
    ''                                                                      , ; //NICKNAME
    'S'                                                                     } ) //SHOWPESQ


aAdd( aSIX, { ;
    'MGX'                                                                   , ; //INDICE
    '2'                                                                     , ; //ORDEM
    'MGX_FILIAL+MGX_FPAGTO+DTOS(MGX_DATA)'                                  , ; //CHAVE
    STR0109                                                                 , ; //DESCRICAO  // Filial + Form. Pagto + Data
    STR0109                                                                 , ; //DESCSPA
    STR0109                                                                 , ; //DESCENG
    'S'                                                                     , ; //PROPRI
    ''                                                                      , ; //F3
    ''                                                                      , ; //NICKNAME
    'S'                                                                     } ) //SHOWPESQ
    
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

    lAlt := .F.

    If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
        RecLock( "SIX", .T. )
        lDelInd := .F.
        cTexto += STR0118 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice criado "
    Else
        lAlt := .F.
        RecLock( "SIX", .F. )
    EndIf

    If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
        StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
        aAdd( aArqUpd, aSIX[nI][1] )

        If lAlt
            lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
            cTexto += STR0117 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice alterado "
        EndIf

        For nJ := 1 To Len( aSIX[nI] )
            If FieldPos( aEstrut[nJ] ) > 0
                FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
            EndIf
        Next nJ

        If lDelInd
            TcInternal( 60, aSIX[nI][1] + cEmpAnt + "0" + "|" + aSIX[nI][1] + cEmpAnt + "0" + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
        EndIf

    EndIf

    dbCommit()
    MsUnLock()

    oProcess:IncRegua2( STR0116 ) //"Atualizando ํndices..."

Next nI

cTexto += CRLF + STR0082 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return NIL

