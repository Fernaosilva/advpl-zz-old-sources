#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO151.CH"

#DEFINE X3_USADO_EMUSO      "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†"
#DEFINE X3_USADO_NAOUSADO   "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ UPDLO154 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  21/01/2015 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de update dos dicion·rios para compatibilizaÁ„o     ≥±±
±±∫          ≥ SAT                                                        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ UPDLO154   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDLO154()

Local   aSay      := {} 
Local   aButton   := {} 
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZA«√O DE DICION¡RIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como funÁ„o fazer  a atualizaÁ„o  dos dicion·rios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "para a nova funcionalidade do SIGALOJA/SIGAFRT: Controle para Limite de Sangria"
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja n„o podem haver outros"
Local   cDesc4    := STR0005 //"usu·rios  ou  jobs utilizando  o sistema.  … extremamente recomendavÈl  que  se  faÁa um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICION¡RIOS  e da  BASE DE DADOS antes desta atualizaÁ„o. "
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
        If  MsgNoYes( STR0007, cTitulo ) //"Confirma a atualizaÁ„o dos dicion·rios ?"
            oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
            oProcess:Activate()

            If lOk
                Final( STR0010 ) //"AtualizaÁ„o ConcluÌda."
            Else
                Final( STR0011 ) //"AtualizaÁ„o n„o Realizada."
            EndIf

        Else
            MsgStop( STR0011, "UPDLO154" ) //"AtualizaÁ„o n„o Realizada."
        EndIf

    Else
        MsgStop( STR0011, "UPDLO154" ) //"AtualizaÁ„o n„o Realizada."

    EndIf

EndIf

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSTProc  ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravaÁ„o dos arquivos           ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
                MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"AtualizaÁ„o da empresa "###" n„o efetuada."
                Exit
            EndIf

            SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

            RpcSetType( 3 )
            RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL , , , "FRT")

            lMsFinalAuto := .F.
            lMsHelpAuto  := .F.

            cTexto += Replicate( "-", 128 ) + CRLF
            cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

            oProcess:SetRegua1( 8 )
            
            aSXA := {}

            oProcess:IncRegua1( STR0024 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicion·rio de par‚metros - "

            //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
            //≥Atualiza o dicion·rio SX2         ≥
            //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ				
			  LJ154SX2Atu(@cTexto)
			  
            //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
            //≥Atualiza o dicion·rio SIX         ≥
            //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ			  
			  UpdSIX()

            //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
            //≥Atualiza o dicion·rio SX3         ≥
            //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
            FSAtuSX3( @cTexto, aSXA )
            
			 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			 //≥Atualiza o dicion·rio SX6         ≥
			 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			 FSAtuSX6( @cTexto )            
            
			 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			 //≥Atualiza os helps                 ≥
			 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ            
            FSAtuHlp( @cTexto )
            
            oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicion·rio de dados - "
            oProcess:IncRegua2( STR0019 ) //"Atualizando campos/Ìndices"
            
            // Alteracao fisica dos arquivos
            __SetX31Mode( .F. )
            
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
                    MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualizaÁ„o da tabela : "###". Verifique a integridade do dicion·rio e da tabela."###"ATEN«√O"
                    cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualizaÁ„o da estrutura da tabela : "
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
            cAux += STR0030 + CRLF //"LOG DA ATUALIZACAO DOS DICION¡RIOS"
            cAux += Replicate( " ", 128 ) + CRLF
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ESCEMPRESA∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Generica para escolha de Empresa, montado pelo SM0_ ∫±±
±±∫          ≥ Retorna vetor contendo as selecoes feitas.                 ∫±±
±±∫          ≥ Se nao For marcada nenhuma o vetor volta vazio.            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function EscEmpresa()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Parametro  nTipo                           ≥
//≥ 1  - Monta com Todas Empresas/Filiais      ≥
//≥ 2  - Monta so com Empresas                 ≥
//≥ 3  - Monta so com Filiais de uma Empresa   ≥
//≥                                            ≥
//≥ Parametro  aMarcadas                       ≥
//≥ Vetor com Empresas/Filiais pre marcadas    ≥
//≥                                            ≥
//≥ Parametro  cEmpSel                         ≥
//≥ Empresa que sera usada para montar selecao ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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

oDlg:cToolTip := STR0062 //"Tela para M˙ltiplas SeleÁıes de Empresas/Filiais"

oDlg:cTitle   := STR0063//"Selecione a(s) Empresa(s) para AtualizaÁ„o"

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

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0065  Enable Of oDlg //"Confirma a SeleÁ„o"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0066 Enable Of oDlg //"Abandona a SeleÁ„o"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥MARCATODOS∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar para marcar/desmarcar todos os itens do    ∫±±
±±∫          ≥ ListBox ativo                                              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥INVSELECAO∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar para inverter selecao do ListBox Ativo     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥RETSELECAO∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar que monta o retorno com as selecoes        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ MARCAMAS ∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  20/11/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para marcar/desmarcar usando mascaras               ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ VERTODOS ∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  20/11/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao auxiliar para verificar se estao todos marcardos    ∫±±
±±∫          ≥ ou nao                                                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function VerTodos( aVetor, lChk, nPos )
Local nI     := 0

For nI := 1 To Len( aVetor )
    aVetor[nI][1] := IIf(nI <> nPos, .F., aVetor[nI][1] )
Next nI

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ MyOpenSM0∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento abertura do SM0 modo exclusivo     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
    MsgStop( STR0067 + ; //"N„o foi possÌvel a abertura da tabela "
    IIf( lShared, STR0068, STR0069 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATEN«√O"
EndIf

Return lOpen     

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FormataHelp∫Autor  ≥Vendas Clientes       ∫ Data ≥  13/08/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Rotina para formatar uma string em uma array respeitando       ∫±±
±±∫          ≥um tamanho maximo para visualizacao de help de campo           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥                                                               ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet      := {}
Local nI        := 0
Local nTam      := 0
Local nCont     := 1
Local nPos      := 0
Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZ«—"
Local cVogais   := "AEIOU¡…Õ”⁄¬ Œ‘€¿»Ã“Ÿ√’ƒÀœ÷‹"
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
                                               
                //Se for o ˙ltimo caractere trunca de qualquer maneira 
                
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ LJ114SX2Atu ∫ Autor ≥ TOTVS Protheus  ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX2 - Arquivos      ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ LJ114SX2Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function LJ154SX2Atu( cTexto , aSX2 )
Local aEstrut   := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

Default cTexto    := ""
Default aSX2      := {}

cTexto  += STR0043 + " SX2" + chr(13)+chr(10) + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"    , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_MODOUN" , "X2_MODOEMP" , "X2_TTS"     , "X2_ROTINA",;
             "X2_PYME"   , "X2_UNICO"  , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MH2
//
aAdd( aSX2, { ;
	'MH2'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MH2'+cEmpr															, ; //X2_ARQUIVO
	"Log SAT"																, ; //X2_NOME      //"Log SAT"
	"Log SAT"																, ; //X2_NOMESPA   //"Log SAT"
	"Log SAT"																, ; //X2_NOMEENG   //"Log SAT"
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	'E'																		, ; //X2_MODOUN
	'E'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MH2_FILIAL+MH2_NUM'								                 , ; //X2_UNICO
	0																		} ) //X2_MODULO


//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0046 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0047 + aSX2[nI][1] + CRLF //"Foi incluÌda a tabela "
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

		#IFDEF TOP  		
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
					cTexto += STR0048 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
				Else
					cTexto += STR0049 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf  
		#ENDIF

	EndIf

Next nI

cTexto += CRLF + STR0050 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX2 )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±∫Programa  ≥UpdSIX       ∫Autor  ≥Vendas Clientes  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os indices no dicionario de dados.                     ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Protheus 10                                                ∫±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function UpdSIX()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",;  			//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("MH21"))
	AAdd(aSXI,{	"MH2",; 											//INDICE
				"1",;													//ORDEM 
				"MH2_FILIAL + MH2_NUM",;								//CHAVE
				"Consulta numero do Log",;							//DESCRICAO
				"Consulta numero do Log ",;							//DESCSPA
				"Consulta numero do Log ",;							//DESCENG
				"S",;  												//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("MH22"))
	AAdd(aSXI,{	"MH2",; 											//INDICE
				"2",;													//ORDEM 
				"MH2_FILIAL + MH2_DOCCHV",;							//CHAVE
				"Chave de consulta",;								//DESCRICAO
				"Chave de consulta",;								//DESCSPA
				"Chave de consulta",;								//DESCENG
				"S",;  												//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("MH23"))
	AAdd(aSXI,{	"MH2",; 											//INDICE
				"3",;													//ORDEM 
				"MH2_FILIAL + MH2_SERIE + MH2_DOC",;				//CHAVE
				"Consulta pela Serie",;								//DESCRICAO
				"Consulta pela Serie",;								//DESCSPA
				"Consulta pela Serie",;								//DESCENG
				"S",;  												//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("MH24"))
	AAdd(aSXI,{	"MH2",; 											//INDICE
				"4",;													//ORDEM 
				"MH2_FILIAL + MH2_SITUA",;							//CHAVE
				"Consulta pela situaÁ„o do registro",;  			//DESCRICAO
				"Consulta pela situaÁ„o do registro",;				//DESCSPA
				"Consulta pela situaÁ„o do registro",;				//DESCENG
				"S",;  												//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX3 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX3 - Campos        ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
Local cOrdem       := "01"

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLG"
    cOrdem  := SX3->X3_ORDEM
EndIf  

cOrdem  := Soma1(cOrdem)      
                           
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
// Campos Tabela SLG
//
aAdd( aSX3, { ;
    'SLG'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   , ; //X3_ORDEM
    'LG_USESAT'                                                         		, ; //X3_CAMPO
    'L'                                                                     	, ; //X3_TIPO
    1                                                                      	, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    STR0124                                                             		, ; //X3_TITULO // Usa SAT
    STR0124                                                             		, ; //X3_TITSPA 
    STR0124                                                             		, ; //X3_TITENG
    STR0124                                                      				, ; //X3_DESCRIC //"Usa SAT"
    STR0124                                                      				, ; //X3_DESCSPA
    STR0124                                                      				, ; //X3_DESCENG
    ''                                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'U'                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    ''                                                                      	, ; //X3_CBOX
    ''                                                                      	, ; //X3_CBOXSPA
    ''                                                                      	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
    ''                                                                      	} ) //X3_PYME
     

aAdd( aSX3, { ;
    'SLG'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                  	, ; //X3_ORDEM
    'LG_CODSAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    32                                                                      	, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Cod. SAT"                                                           		, ; //X3_TITULO //COD. SAT
    "Cod. SAT"                                                           		, ; //X3_TITSPA 
    "Cod. SAT"                                                          		, ; //X3_TITENG
    "CÛdigo de AtivaÁ„o do SAT"                                         		, ; //X3_DESCRIC CÛdigo SAT.
    "CÛdigo de AtivaÁ„o do SAT"                                         		, ; //X3_DESCSPA
    "CÛdigo de AtivaÁ„o do SAT"                                         		, ; //X3_DESCENG
    ''                                                               			, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'U'                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    ''                                                                      	, ; //X3_CBOX
    ''                                                                      	, ; //X3_CBOXSPA
    ''                                                                      	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
    ''                                                                      	} ) //X3_PYME  

aAdd( aSX3, { ;
    'SLG'                                                                   , ; //X3_ARQUIVO
    cOrdem                                                                    , ; //X3_ORDEM
    'LG_FABSAT'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    40                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0128                                                             , ; //X3_TITULO //Fab. SAT
    STR0128                                                             , ; //X3_TITSPA 
    STR0128                                                             , ; //X3_TITENG
    "Fabricande do SAT"                                                              , ; //X3_DESCRIC CÛdigo SAT.
    "Fabricande do SAT"                                                             , ; //X3_DESCSPA
    "Fabricande do SAT"                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'S'                                                                     , ; //X3_BROWSE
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
    'SLG'                                                                   , ; //X3_ARQUIVO
    cOrdem                                                                    , ; //X3_ORDEM
    'LG_MODSAT'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    40                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "Mod. SAT"                                                             , ; //X3_TITULO //Modelo SAT
    "Mod. SAT"                                                             , ; //X3_TITSPA 
    "Mod. SAT"                                                             , ; //X3_TITENG
    "Modelo do SAT"                                                              , ; //X3_DESCRIC Modelo SAT.
    "Modelo do SAT"                                                             , ; //X3_DESCSPA
    "Modelo do SAT"                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'S'                                                                     , ; //X3_BROWSE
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
    'SLG'                                                                   , ; //X3_ARQUIVO
    cOrdem                                                                    , ; //X3_ORDEM
    'LG_SERSAT'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    STR0130                                                            , ; //X3_TITULO // Serie SAT
    STR0130                                                             , ; //X3_TITSPA 
    STR0130                                                            , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                                                              , ; //X3_DESCRIC Numero serie SAT
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          , ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 , ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'S'                                                                     , ; //X3_BROWSE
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
  
// Campos da SL1 - CabeÁalho da Venda  
aAdd( aSX3, { ;
    'SL1'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'L1_SERSAT'                                                         , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "SÈrie SAT"                                                             , ; //X3_TITULO //Modelo SAT
    "SÈrie SAT"                                                             , ; //X3_TITSPA 
    "SÈrie SAT"                                                             , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                                                              , ; //X3_DESCRIC Modelo SAT.
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          , ; //X3_RELACAO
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
    
    
// Campos da SLQ - CabeÁalho da Venda  
aAdd( aSX3, { ;
    'SLQ'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'LQ_SERSAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "SÈrie SAT"                                                             , ; //X3_TITULO //Modelo SAT
    "SÈrie SAT"                                                             , ; //X3_TITSPA 
    "SÈrie SAT"                                                             , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                                                              , ; //X3_DESCRIC Modelo SAT.
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"                                                             , ; //X3_DESCENG
    ''                                                               , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          , ; //X3_RELACAO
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
   
// Campos da SAE 
aAdd( aSX3, { ;
    'SAE'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'AE_SAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    3                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Cred SAT'                                                             , ; //X3_TITULO //Modelo SAT
    'Cred SAT'                                                             , ; //X3_TITSPA 
    'Cred SAT'                                                             , ; //X3_TITENG
    'Credenciadora SAT'                                                    , ; //X3_DESCRIC Modelo SAT.
    'Credenciadora SAT'                                                    , ; //X3_DESCSPA
    'Credenciadora SAT'                                                    , ; //X3_DESCENG
    ''                                                         		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'U'                                                                     , ; //X3_PROPRI
    'S'                                                                     , ; //X3_BROWSE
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
  
// Campos da MH2 
aAdd( aSX3, { ;
    'MH2'                                                                   , ; //X3_ARQUIVO
    '01'                                                                    , ; //X3_ORDEM
    'MH2_FILIAL'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    8                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Filial'                                                             , ; //X3_TITULO //Modelo SAT
    'Filial'                                                             , ; //X3_TITSPA 
    'Filial'                                                             , ; //X3_TITENG
    'Filial do Sistema'                                                    , ; //X3_DESCRIC Modelo SAT.
    'Filial do Sistema'                                                    , ; //X3_DESCSPA
    'Filial do Sistema'                                                    , ; //X3_DESCENG
    '@!'                                                        		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '02'                                                                    , ; //X3_ORDEM
    'MH2_NUM'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    10                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'No. LOG'                                                             , ; //X3_TITULO //Modelo SAT
    'No. LOG'                                                             , ; //X3_TITSPA 
    'No. LOG'                                                             , ; //X3_TITENG
    'N˙mero do Log'                                                    , ; //X3_DESCRIC Modelo SAT.
    'N˙mero do Log'                                                    , ; //X3_DESCSPA
    'N˙mero do Log'                                                    , ; //X3_DESCENG
    ''                                                        		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '03'                                                                    , ; //X3_ORDEM
    'MH2_SERIE'                                                         	  , ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    3                                                                       , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Serie PDV'                                                             , ; //X3_TITULO //Modelo SAT
    'Serie PDV'                                                             , ; //X3_TITSPA 
    'Serie PDV'                                                             , ; //X3_TITENG
    'Serie do PDV'                                                  		  , ; //X3_DESCRIC Modelo SAT.
    'Serie do PDV'                                                    	  , ; //X3_DESCSPA
    'Serie do PDV'                                                    	   , ; //X3_DESCENG
    ''                                                        		      , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '04'                                                                    , ; //X3_ORDEM
    'MH2_DOC'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'No. Venda'                                                             , ; //X3_TITULO //Modelo SAT
    'No. Venda'                                                             , ; //X3_TITSPA 
    'No. Venda'                                                             , ; //X3_TITENG
    'N˙mero da Venda'                                                    , ; //X3_DESCRIC Modelo SAT.
    'N˙mero da Venda'                                                    , ; //X3_DESCSPA
    'N˙mero da Venda'                                                    , ; //X3_DESCENG
    '' 		                                                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '05'                                                                    , ; //X3_ORDEM
    'MH2_DOCCHV'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    100                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Ch. Venda'                                                             , ; //X3_TITULO //Modelo SAT
    'Ch. Venda'                                                             , ; //X3_TITSPA 
    'Ch. Venda'                                                             , ; //X3_TITENG
    'Chave da Venda'                                                    , ; //X3_DESCRIC Modelo SAT.
    'Chave da Venda'                                                    , ; //X3_DESCSPA
    'Chave da Venda'                                                    , ; //X3_DESCENG
    ''                                                        		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '06'                                                                    , ; //X3_ORDEM
    'MH2_XMLENV'                                                         		, ; //X3_CAMPO
    'M'                                                                     , ; //X3_TIPO
    20                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'XML Envio'                                                             , ; //X3_TITULO //Modelo SAT
    'XML Envio'                                                             , ; //X3_TITSPA 
    'XML Envio'                                                             , ; //X3_TITENG
    'XML de Envio'                     		                               , ; //X3_DESCRIC Modelo SAT.
    'XML de Envio'               		                                     , ; //X3_DESCSPA
    'XML de Envio'                            		                        , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'S'                                                                     , ; //X3_PROPRI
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '07'                                                                    , ; //X3_ORDEM
    'MH2_XMLRET'                                                         		, ; //X3_CAMPO
    'M'                                                                     , ; //X3_TIPO
    20                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'XML Retorno'                                                             , ; //X3_TITULO //Modelo SAT
    'XML Retorno'                                                             , ; //X3_TITSPA 
    'XML Retorno'                                                             , ; //X3_TITENG
    'XML de Retorno'                     		                               , ; //X3_DESCRIC Modelo SAT.
    'XML de Retorno'               		                                     , ; //X3_DESCSPA
    'XML de Retorno'                            		                        , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'S'                                                                     , ; //X3_PROPRI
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '08'                                                                    , ; //X3_ORDEM
    'MH2_TIPO'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    10                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Tipo Venda'                                                             , ; //X3_TITULO //Modelo SAT
    'Tipo Venda'                                                             , ; //X3_TITSPA 
    'Tipo Venda'                                                             , ; //X3_TITENG
    'Tipo da Venda'                     		                               , ; //X3_DESCRIC Modelo SAT.
    'Tipo da Venda'               		                                     , ; //X3_DESCSPA
    'Tipo da Venda'                            		                        , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      , ; //X3_CHECK
    ''                                                                      , ; //X3_TRIGGER
    'S'                                                                     , ; //X3_PROPRI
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '09'                                                                    , ; //X3_ORDEM
    'MH2_STATUS'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    10                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Status Venda'                                                             , ; //X3_TITULO //Modelo SAT
    'Status Venda'                                                             , ; //X3_TITSPA 
    'Status Venda'                                                             , ; //X3_TITENG
    'Status da Venda'                     		                               , ; //X3_DESCRIC Modelo SAT.
    'Status da Venda'               		                                     , ; //X3_DESCSPA
    'Status da Venda'                            		                        , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '10'                                                                    , ; //X3_ORDEM
    'MH2_TIME'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    14                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Data Venda'                                                             , ; //X3_TITULO //Modelo SAT
    'Data Venda'                                                             , ; //X3_TITSPA 
    'Data Venda'                                                             , ; //X3_TITENG
    'Data da Venda'                     		                               , ; //X3_DESCRIC Modelo SAT.
    'Data da Venda'               		                                     , ; //X3_DESCSPA
    'Data da Venda'                            		                        , ; //X3_DESCENG
    '99999999999999'                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '11'                                                                    , ; //X3_ORDEM
    'MH2_MSGERR'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    250                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Msg Erro'                                                             , ; //X3_TITULO //Modelo SAT
    'Msg Erro'                                                             , ; //X3_TITSPA 
    'Msg Erro'                                                             , ; //X3_TITENG
    'Mensagem de Erro'                     		                          , ; //X3_DESCRIC Modelo SAT.
    'Mensagem de Erro'               		                                 , ; //X3_DESCSPA
    'Mensagem de Erro'                                                     , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'MH2'                                                                   , ; //X3_ARQUIVO
    '12'                                                                    , ; //X3_ORDEM
    'MH2_SITUA'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    2                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'SituaÁ„o'                                                             , ; //X3_TITULO //Modelo SAT
    'SituaÁ„o'                                                             , ; //X3_TITSPA 
    'SituaÁ„o'                                                             , ; //X3_TITENG
    'SituaÁ„o do Registro'                   		                          , ; //X3_DESCRIC Modelo SAT.
    'SituaÁ„o do Registro'            		                                 , ; //X3_DESCSPA
    'SituaÁ„o do Registro'                                                 , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'SF2'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'F2_SERSAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "SÈrie SAT"                                            		                , ; //X3_TITULO //Modelo SAT
    "SÈrie SAT"                                     		                       , ; //X3_TITSPA 
    "SÈrie SAT"                              		                              , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                     					                          , ; //X3_DESCRIC Modelo SAT.
    "N˙mero de SÈrie do SAT"          			     		                                 , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"			                                                     , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'SF3'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'F3_SERSAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "SÈrie SAT"                                            		                , ; //X3_TITULO //Modelo SAT
    "SÈrie SAT"                                     		                       , ; //X3_TITSPA 
    "SÈrie SAT"                              		                              , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                     					                          , ; //X3_DESCRIC Modelo SAT.
    "N˙mero de SÈrie do SAT"          			     		                                 , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"			                                                     , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'SF3'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'F3_NFISCAN'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Nota Fiscal'                                                             , ; //X3_TITULO //Modelo SAT
    'Nota Fiscal'                                                             , ; //X3_TITSPA 
    'Nota Fiscal'                                                             , ; //X3_TITENG
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCRIC Modelo SAT.
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCSPA
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCENG
    '' 		                                                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'SFT'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'FT_SERSAT'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    "SÈrie SAT"                                            		                , ; //X3_TITULO //Modelo SAT
    "SÈrie SAT"                                     		                       , ; //X3_TITSPA 
    "SÈrie SAT"                              		                              , ; //X3_TITENG
    "N˙mero de SÈrie do SAT"                     					                          , ; //X3_DESCRIC Modelo SAT.
    "N˙mero de SÈrie do SAT"          			     		                                 , ; //X3_DESCSPA
    "N˙mero de SÈrie do SAT"			                                                     , ; //X3_DESCENG
    ''                                 		                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
    'SFT'                                                                   , ; //X3_ARQUIVO
    'ZZ'                                                                    , ; //X3_ORDEM
    'FT_NFISCAN'                                                         		, ; //X3_CAMPO
    'C'                                                                     , ; //X3_TIPO
    9                                                                      , ; //X3_TAMANHO
    0                                                                       , ; //X3_DECIMAL
    'Nota Fiscal'                                                             , ; //X3_TITULO //Modelo SAT
    'Nota Fiscal'                                                             , ; //X3_TITSPA 
    'Nota Fiscal'                                                             , ; //X3_TITENG
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCRIC Modelo SAT.
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCSPA
    'Nota Fiscal Cancelamento'                                                    , ; //X3_DESCENG
    '' 		                                                       		  , ; //X3_PICTURE
    ''                                                                      , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                          				, ; //X3_RELACAO
    ''                                                                      , ; //X3_F3
    0                                                                       , ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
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
// Atualizando dicion·rio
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

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±∫ Programa ≥ FSAtuSX6 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX6 - Par‚metros    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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



aAdd( aSX6, { 	'  '													, ; //X6_FIL
	'MV_LJHDDES'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Omite desconto no cupom'											, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { 	'  '													, ; //X6_FIL
	'MV_SATXML'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Diretorio que sera gerado os arquivos XML do SAT'				, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { 	'  '													, ; //X6_FIL
	'MV_VERSAT'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Versao de layout do xml'											, ; //X6_DESCRIC	
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'0.07'																	, ; //X6_CONTEUD
	'0.07'																	, ; //X6_CONTSPA
	'0.07'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { 	'  '														, ; //X6_FIL
	'MV_SATTRDT'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'1∫. valor indica a qtd de dias p/ alertar o proble'					, ; //X6_DESCRIC	
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'ma de comunicaÁ„o do SAT e SEFAZ. 2∫valor indica a'					, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'qtd. de dias para interromper vendas'									, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'3;5'																	, ; //X6_CONTEUD
	'3;5'																	, ; //X6_CONTSPA
	'3;5'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
SX6->(dbSetOrder( 1 ))

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		cTexto += STR0057 + aSX6[nI][1] + aSX6[nI][2] + STR0058 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluÌdo o par‚metro "###" Conte˙do ["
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

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuHlp ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  07/08/2012 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Campos    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += STR0043 + " " + STR0060 + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Campos"

//
// Helps Tabela SLG
//
aHlpPor := {}
aAdd( aHlpPor, "Determina se Usa SAT" ) // "Determina se Usa SAT"

PutHelp( "PLG_USESAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LG_USESAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "CÛdigo de ativaÁ„o SAT" ) // "CÛdigo de ativaÁ„o SAT"

PutHelp( "PLG_CODSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LG_CODSAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Fabricante do equipamento SAT" ) // "Fabricante do equipamento SAT"

PutHelp( "PLG_FABSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LG_FABSAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Modelo do equipamento SAT" ) // "Modelo do equipamento SAT"

PutHelp( "PLG_MODSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LG_MODSAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PLG_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LG_SERSAT" ) // Atualizado o Help do campo

//
// Helps Tabela SL1
//
aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PL1_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "L1_SERSAT" ) // Atualizado o Help do campo

//
// Helps Tabela SLQ
//
aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PLQ_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "LQ_SERSAT" ) // Atualizado o Help do campo

//
// Helps Tabela SF2
//
aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PF2_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "F2_SERSAT" ) // Atualizado o Help do campo

//
// Helps Tabela SF3
//
aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PF3_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "F3_SERSAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Nota Fiscal de Cancelamento" ) // "Nota Fiscal de Cancelamento"

PutHelp( "PF3_NFISCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "F3_NFISCAN" ) // Atualizado o Help do campo

//
// Helps Tabela SFT
//
aHlpPor := {}
aAdd( aHlpPor, "N˙mero de SÈrie do SAT" ) // "N˙mero de SÈrie do SAT"

PutHelp( "PFT_SERSAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "FT_SERSAT" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Nota Fiscal de Cancelamento" ) // "Nota Fiscal de Cancelamento"

PutHelp( "PFT_NFISCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "FT_NFISCAN" ) // Atualizado o Help do campo

//
// Helps Tabela SAE
//
aHlpPor := {}
aAdd( aHlpPor, "CÛdigo administradora SAT" ) // "CÛdigo administradora SAT"

PutHelp( "PAE_SAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "AE_SAT" ) // Atualizado o Help do campo

//
// Helps Tabela MH2
//
aHlpPor := {}
aAdd( aHlpPor, "Filial do sistema" ) // "Filial do sistema"

PutHelp( "PMH2_FILIAL ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_FILIAL" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "N˙mero de controle de LOG" ) // "N˙mero de controle de LOG"

PutHelp( "PMH2_NUM ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_NUM" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "N˙mero de Serie PDV" ) // "N˙mero de Serie PDV"

PutHelp( "PMH2_SERIE ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_SERIE" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "N˙mero do Extrato da venda" ) // "N˙mero do Extrato da venda"

PutHelp( "PMH2_DOC ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_DOC" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Chave do documento da venda" ) // "Chave do documento da venda"

PutHelp( "PMH2_DOCCHV ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_DOCCHV" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "XML da venda enviado" ) // "XML da venda enviado"

PutHelp( "PMH2_XMLENV ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_XMLENV" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "XML da venda retorno" ) // "XML da venda retorno"

PutHelp( "PMH2_XMLRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_XMLRET" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Tipo da aÁ„o executada" ) // "Tipo da aÁ„o executada"

PutHelp( "PMH2_TIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_TIPO" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Status da aÁ„o executada" ) // "Status da aÁ„o executada"

PutHelp( "PMH2_STATUS ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_STATUS" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Data/Hora da aÁ„o executada" ) // "Data/Hora da aÁ„o executada"

PutHelp( "PMH2_TIME ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_TIME" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "Mensagem de erro" ) // "Mensagem de erro"

PutHelp( "PMH2_MSGERR ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_MSGERR" ) // Atualizado o Help do campo

aHlpPor := {}
aAdd( aHlpPor, "SituaÁ„o do Registro" ) // "SituaÁ„o do Registro"

PutHelp( "PMH2_SITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0081 + "MH2_SITUA" ) // Atualizado o Help do campo


oProcess:IncRegua2( STR0061 ) //"Atualizando Helps de Campos ..."

cTexto += CRLF + STR0053 + " " + STR0060 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"

Return {}
