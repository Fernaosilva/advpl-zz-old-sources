#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11I22
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11I22( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "GFE11I22" )
				Else
					MsgStop( "Atualização não Realizada.", "GFE11I22" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE11I22" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11I22" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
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
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )


			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

			// Alteração física dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )


			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )


			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )
			GFEUMANATU("U_GFE11I22")
			RpcClearEnv()

		Next nI
	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


aAdd( aSX3, {{'GU3',.T.},{'44',.T.},{'GU3_DEDIC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Frota Dedic',.T.},{'Frota Dedica',.T.},{'Frota Dedica',.T.},{'Admite Neg Frota Dedicada',.T.},{'Admite Neg Frota Dedicada',.T.},{'Admite Neg Frota Dedicada',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP == "1" .Or. M->GU3_AUTON == "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'45',.T.},{'GU3_ANTT',.T.},{'C',.T.},{14,.T.},{0,.T.},{'RNTRC',.T.},{'RNTRC',.T.},{'RNTRC',.T.},{'RNTRC',.T.},{'RNTRC',.T.},{'RNTRC',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFEA015ANT()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'46',.T.},{'GU3_INSS',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Insc INSS',.T.},{'Insc INSS',.T.},{'INSS Reg',.T.},{'Incricao no INSS',.T.},{'Incripcion en el INSS',.T.},{'INSS Registration',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_AUTON $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'47',.T.},{'GU3_NRDEP',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dependentes',.T.},{'Dependientes',.T.},{'Dependants',.T.},{'Numero de Dependentes',.T.},{'Numero de Dependientes',.T.},{'No. of Dependants',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_AUTON $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'48',.T.},{'GU3_CDEMFT',.T.},{'C',.T.},{14,.T.},{0,.T.},{'Transp Fatur',.T.},{'Transp Factu',.T.},{'Trasp Inv.',.T.},{'Transp para Faturamento',.T.},{'Transp para Facturacion',.T.},{'Transp for Invoicing',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GU3TRP',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'052',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'49',.T.},{'GU3_NMEMFT',.T.},{'C',.T.},{80,.T.},{0,.T.},{'Transp Fatur',.T.},{'Transp Factu',.T.},{'Carrier Inv.',.T.},{'Nome Transp Faturamento',.T.},{'Nombre Transp Facturacion',.T.},{'Carrier Invoice Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'NGSEEK("GU3",M->GU3_CDEMFT,1,"GU3_NMEMIT")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'059',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'50',.T.},{'GU3_MAXDOC',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Max Doc Carg',.T.},{'Max Doc Carg',.T.},{'Max load doc',.T.},{'Nr maximo de doctos carga',.T.},{'Nr maximo de doctos carga',.T.},{'Maximum No. of load accou',.T.},{'999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'999',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'51',.T.},{'GU3_AGRDOC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Agrup Doctos',.T.},{'Agrup Doctos',.T.},{'Group Doc',.T.},{'Permitir Agrupar Doctos',.T.},{'Permitir Agrupar Docmtos',.T.},{'Grouping documents',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'52',.T.},{'GU3_ACOCO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Acao Ocor',.T.},{'Accion Ocur',.T.},{'Occur.Action',.T.},{'Acao da Ocorrencia',.T.},{'Accion de Ocurrencia',.T.},{'Occurrence Action',.T.},{'@!',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Mantem;2=Nenhuma;3=Alerta',.T.},{'1=Mantiene;2=Ninguna;3=Alerta',.T.},{'1=Remain;2=None;3=Alert',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'53',.T.},{'GU3_PFFIL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Por Filial',.T.},{'Por Sucursal',.T.},{'By branch',.T.},{'Pre-faturas por Filial',.T.},{'Facturas Previas por Suc.',.T.},{'Pre-invoices per Branch',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP == "1" .AND. M->GU3_PFCALC == "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'54',.T.},{'GU3_PFUF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Por UF',.T.},{'Por UF',.T.},{'By State',.T.},{'Pre-faturas por UF',.T.},{'Facturas Previa p/ Estado',.T.},{'Pre-invoices by State',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP == "1" .AND. M->GU3_PFCALC == "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'55',.T.},{'GU3_PFCLAS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Por Classif',.T.},{'Por Clasif',.T.},{'By Classif.',.T.},{'Por Classificacao Frete',.T.},{'Por Clasificacion Flete',.T.},{'By Freight Classification',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP == "1" .AND. M->GU3_PFCALC == "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'56',.T.},{'GU3_PFTPFR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Por Tp Frete',.T.},{'Por Tp Flete',.T.},{'Per Frei. Tp',.T.},{'Por tipo de calculo frete',.T.},{'Por tipo de calculo flete',.T.},{'Per freight calc. type',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP == "1" .AND. M->GU3_PFCALC == "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'57',.T.},{'GU3_PFNORM',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Normal',.T.},{'Grp Normal',.T.},{'Regular Grp',.T.},{'Grupo do Tipo Normal',.T.},{'Grupo del Tipo Normal',.T.},{'Group of Regular Type',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'58',.T.},{'GU3_PFCPVL',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Comp Val',.T.},{'Grp Comp Val',.T.},{'Comp Val Grp',.T.},{'Grupo do Tipo Comp Valor',.T.},{'Grupo del Tipo Comp Valor',.T.},{'Group of Value Clear Type',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'59',.T.},{'GU3_PFCPIC',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Comp Imp',.T.},{'Grp Comp Imp',.T.},{'Comp Tax Grp',.T.},{'Grupo do Tipo Comp ICMS',.T.},{'Grupo del Tipo Comp ICMS',.T.},{'ICMS Comp Type Group',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'60',.T.},{'GU3_PFDEV',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Devol',.T.},{'Grp Devol',.T.},{'Return Grp',.T.},{'Grupo do Tipo Devolucao',.T.},{'Grupo del Tipo Devolucion',.T.},{'Group of Return Type',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'61',.T.},{'GU3_PFREDE',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Redesp',.T.},{'Grp Redesp',.T.},{'Order Grp',.T.},{'Grupo do Tipo Redespacho',.T.},{'Grupo do Tipo Redespacho',.T.},{'Tp Order Group',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'62',.T.},{'GU3_PFREEN',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Reentreg',.T.},{'Grp Reentreg',.T.},{'Redeliv Grp',.T.},{'Grupo do Tipo Reentrega',.T.},{'Grupo del Tipo Reentrega',.T.},{'Group of Redelivery Type',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'63',.T.},{'GU3_PFSERV',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Grp Servico',.T.},{'Grp Servicio',.T.},{'Service Grp',.T.},{'Grupo do Tipo Servico',.T.},{'Grupo del Tipo Servicio',.T.},{'Tp Service Group',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE015WPFG()',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'64',.T.},{'GU3_ENTOBR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Entreg Obrig',.T.},{'Entreg Oblig',.T.},{'Req.Delivery',.T.},{'Entrega Obrigatoria?',.T.},{'¿Entrega Obligatoria?',.T.},{'Mandatory Delivery?',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'65',.T.},{'GU3_CALCVC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc Vencto',.T.},{'Calc Vencto',.T.},{'Valid. Calc',.T.},{'Calcular Vencto Pre-fatur',.T.},{'Calcular Vencto Fact. Pre',.T.},{'Calc. Pre-inv. due dt',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'66',.T.},{'GU3_PRAZO',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Prazo',.T.},{'Plazo',.T.},{'Deadline',.T.},{'Prazo para o Vencimento',.T.},{'Plazo para Vencimiento',.T.},{'Time to deadline',.T.},{'999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'67',.T.},{'GU3_ACAOVC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Dia Nao-util',.T.},{'Dia No util',.T.},{'Non-Bus. Day',.T.},{'Acao para dias nao-uteis',.T.},{'Accion para dias no-utile',.T.},{'Act. for non-business day',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Manter;2=Adiar;3=Antecipar',.T.},{'1=Mantener;2=Aplazar;3=Anticipar',.T.},{'1=Maintain;2=Postpone;3=Advance',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'68',.T.},{'GU3_TPFREQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Frequen',.T.},{'Tipo Frecuen',.T.},{'Freq. Type',.T.},{'Tipo de Frequencia',.T.},{'Tipo de Frecuencia',.T.},{'Frequency Type',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"0"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'0=Qualquer dia;1=Dia Base;2=Dia da Semana',.T.},{'0=Cualquier dia;1=Dia Base;2=Dia de la Semana',.T.},{'0=Any Day;1=Base Day;2=Weekday',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'69',.T.},{'GU3_DBAS1',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Base 1',.T.},{'Dia Base 1',.T.},{'Base Day 1',.T.},{'Dia Base 1',.T.},{'Dia Base 1',.T.},{'Base Day 1',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'70',.T.},{'GU3_DBAS2',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Base 2',.T.},{'Dia Base 2',.T.},{'Base Day 2',.T.},{'Dia Base 2',.T.},{'Dia Base 2',.T.},{'Base Day 2',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'71',.T.},{'GU3_DBAS3',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Base 3',.T.},{'Dia Base 3',.T.},{'Base Day 3',.T.},{'Dia Base 3',.T.},{'Dia Base 3',.T.},{'Base Day 3',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'72',.T.},{'GU3_DBAS4',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Base 4',.T.},{'Dia Base 4',.T.},{'Base Day 4',.T.},{'Dia Base 4',.T.},{'Dia Base 4',.T.},{'Base Day 4',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'74',.T.},{'GU3_SEGUN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Segunda',.T.},{'Lunes',.T.},{'Monday',.T.},{'Segunda-feira',.T.},{'Lunes',.T.},{'Monday',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'75',.T.},{'GU3_TERCA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Terca',.T.},{'Martes',.T.},{'Tuesday',.T.},{'Terca-feira',.T.},{'Martes',.T.},{'Tuesday',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'76',.T.},{'GU3_QUARTA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Quarta',.T.},{'Miercoles',.T.},{'Wednesday',.T.},{'Quarta-feira',.T.},{'Miercoles',.T.},{'Wednesday',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'77',.T.},{'GU3_QUINTA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Quinta',.T.},{'Jueves',.T.},{'Thursday',.T.},{'Quinta-feira',.T.},{'Jueves',.T.},{'Thursday',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'78',.T.},{'GU3_SEXTA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sexta',.T.},{'Viernes',.T.},{'Friday',.T.},{'Sexta-feira',.T.},{'Viernes',.T.},{'Friday',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'79',.T.},{'GU3_ICMPRE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'ICMS Presum',.T.},{'ICMS Estimad',.T.},{'Presum. ICMS',.T.},{'ICMS Presumido',.T.},{'ICMS Estimado',.T.},{'Presumed ICMS',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'"2"',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'80',.T.},{'GU3_APUICM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Apurac ICMS',.T.},{'Calculo ICMS',.T.},{'ICMS Calcula',.T.},{'Forma de Apuração do ICMS',.T.},{'Forma de Calculo del ICMS',.T.},{'ICMS Calculation Method',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Normal;2=Subs Tribut;3=Diferido;4=Presumido',.T.},{'1=Normal;2=Subs Tribut;3=Diferido;4=Presumido',.T.},{'1=Normal;2=Tax Replace;3=Deferred;4=Deemed',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_CONICM $ "1"',.T.},{'"1"',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'82',.T.},{'GU3_APUISS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Apuracão ISS',.T.},{'Calculo ISS',.T.},{'ISS Calculat',.T.},{'Forma de Apuração de ISS',.T.},{'Forma de Calculo de ISS',.T.},{'ISS Calculation Method',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Normal;2=Subs Tribut',.T.},{'1=Normal;2=Subs Tribut',.T.},{'1=Normal;2=Tax Replace',.T.},{'',.T.},{'M->GU3_TRANSP $ "1" .AND. M->GU3_CONISS $ "1"',.T.},{'"1"',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'83',.T.},{'GU3_SBTRIB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Subs Trib',.T.},{'Sus Trib',.T.},{'Tax Substit.',.T.},{'Substituicao Tributaria',.T.},{'Sustituicion Tributaria',.T.},{'Tax Substitution',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'"2"',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'84',.T.},{'GU3_CTE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Emite CT-e',.T.},{'Emite CT-e',.T.},{'Issue CT-e',.T.},{'Emite Ct-e',.T.},{'Emite Ct-e',.T.},{'Issue CT-e',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'"2"',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'85',.T.},{'GU3_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacoes',.T.},{'Observacion',.T.},{'Notes',.T.},{'Observacoes',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'86',.T.},{'GU3_CXEDI',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Cx Post EDI',.T.},{'C. Corr. EDI',.T.},{'EDI P.O. Box',.T.},{'Caixa Postal EDI',.T.},{'Casilla Corr. EDI',.T.},{'EDI P.O. Box',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'87',.T.},{'GU3_FATAUT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Gera Fat Aut',.T.},{'Gera Fat Aut',.T.},{'Gera Fat Aut',.T.},{'Gera Fatura Automatico',.T.},{'Gera Fatura Automatico',.T.},{'Gera Fatura Automatico',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'88',.T.},{'GU3_CDGRED',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Grupo EDI',.T.},{'Grupo EDI',.T.},{'Grupo EDI',.T.},{'Grupo Emitente EDI',.T.},{'Grupo Emitente EDI',.T.},{'Grupo Emitente EDI',.T.},{'',.T.},{'GFEExistC(' + DUPLAS  + 'GU1' + DUPLAS  + ',1,M->GU3_CDGRED,' + DUPLAS  + 'GU1->GU1_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU1->GU1_TPGRP==' + SIMPLES + '3' + SIMPLES + '' + DUPLAS  + ') .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GU1EDI',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'89',.T.},{'GU3_PFCALC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Por Calculo',.T.},{'Por Calculo',.T.},{'Por Calculo',.T.},{'Pre-Fatuas por Calculo',.T.},{'Pre-Fatuas por Calculo',.T.},{'Pre-Fatuas por Calculo',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'90',.T.},{'GU3_CDGRGL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Grp Gerenc',.T.},{'Grp Gerenc',.T.},{'Grp Gerenc',.T.},{'Grupo Emitente Gerencial',.T.},{'Grupo Emitente Gerencial',.T.},{'Grupo Emitente Gerencial',.T.},{'',.T.},{'GFEExistC(' + DUPLAS  + 'GU1' + DUPLAS  + ',1,M->GU3_CDGRGL,' + DUPLAS  + 'GU1->GU1_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU1->GU1_TPGRP==' + SIMPLES + '2' + SIMPLES + '' + DUPLAS  + ') .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GU1GER',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'91',.T.},{'GU3_EDICTE',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Posicao CT-e',.T.},{'',.T.},{'',.T.},{'Posição da chave CT-e no',.T.},{'',.T.},{'',.T.},{'9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'675',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GU3_TRANSP $ "1"',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'95',.T.},{'GU3_VALEP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Recebe;2=Nao recebe',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV7',.T.},{'08',.T.},{'GV7_CDTPVC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Tipo Veículo',.T.},{'Tipo Vehic.',.T.},{'Vehicle Type',.T.},{'Tipo de Veículo',.T.},{'Tipo de Vehiculo',.T.},{'Vehicle Type',.T.},{'@!',.T.},{'Vazio() .OR. GFEExistC(' + DUPLAS  + 'GV3' + DUPLAS  + ',1,M->GV7_CDTPVC,' + DUPLAS  + 'GV3->GV3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GV3',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GV9_TPLOTA $ "2;3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV7',.T.},{'13',.T.},{'GV7_QTCOTA',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Cota Minima',.T.},{'Cota Minima',.T.},{'Cota Minima',.T.},{'Qtde minima de eventos',.T.},{'Qtde minima de eventos',.T.},{'Qtde minima de eventos',.T.},{'999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE61GV7WH(1)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV7',.T.},{'14',.T.},{'GV7_VLALUG',.T.},{'N',.T.},{9,.T.},{2,.T.},{'Val Locacao',.T.},{'Tarifa Locac',.T.},{'Tarifa Locac',.T.},{'Valor da Locacao',.T.},{'Valor da Locacao',.T.},{'Valor da Locacao',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE61GV7WH(2)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV7',.T.},{'15',.T.},{'GV7_FRQKM',.T.},{'N',.T.},{6,.T.},{0,.T.},{'Franquia Km',.T.},{'Franquia',.T.},{'Franquia',.T.},{'Franquia em Quilometros',.T.},{'Franquia em Quilometros',.T.},{'Franquia em Quilometros',.T.},{'999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE61GV7WH(2)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV7',.T.},{'16',.T.},{'GV7_VLKMEX',.T.},{'N',.T.},{7,.T.},{3,.T.},{'Val Km Exced',.T.},{'Tarifa KM Ex',.T.},{'Tarifa KM Ex',.T.},{'Tarifa por KM exced franq',.T.},{'Tarifa por KM exced franq',.T.},{'Tarifa por KM exced franq',.T.},{'@E 999.999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE61GV7WH(2)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV9',.T.},{'14',.T.},{'GV9_TPLOTA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp. Lotacao',.T.},{'Tp. Asignaci',.T.},{'Assig. Tp.',.T.},{'Tipo de lotacao',.T.},{'Tipo de Asignacion',.T.},{'Assignment Type',.T.},{'@!',.T.},{'Pertence("123") .AND. GFE61GV7() .AND. GFE61GU3()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Carga Fracionada;2=Carga Fechada;3=Veiculo Dedicado',.T.},{'1=Carga Fraccionada;2=Carga Cerrada',.T.},{'1=Fractioned Load;2=Closed Load',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV9',.T.},{'42',.T.},{'GV9_CFCOTA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Comp Cota',.T.},{'Comp Cota Mi',.T.},{'Comp Cota Mi',.T.},{'Comp. para Cota Minina',.T.},{'Comp. para Cota Minina',.T.},{'Comp. para Cota Minina',.T.},{'@!',.T.},{'Empty(M->GV9_CFCOTA) .Or. ExistCpo("GV2",M->GV9_CFCOTA)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GV2FRT',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GV9_TPLOTA == "3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV9',.T.},{'43',.T.},{'GV9_CFALUG',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Comp Locacao',.T.},{'Comp Locacao',.T.},{'Comp Locacao',.T.},{'Componente para Locacao',.T.},{'Componente para Locacao',.T.},{'Componente para Locacao',.T.},{'@!',.T.},{'Empty(M->GV9_CFALUG) .Or. ExistCpo("GV2",M->GV9_CFALUG)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GV2FRT',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GV9_TPLOTA == "3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV9',.T.},{'44',.T.},{'GV9_CFEXCD',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Comp Exceden',.T.},{'Comp Exceden',.T.},{'Comp Exceden',.T.},{'Componente para Excedente',.T.},{'Componente para Excedente',.T.},{'Componente para Excedente',.T.},{'@!',.T.},{'Empty(M->GV9_CFEXCD) .Or. ExistCpo("GV2",M->GV9_CFEXCD)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GV2FRT',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->GV9_TPLOTA == "3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWF',.T.},{'13',.T.},{'GWF_ORIGEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem Valor',.T.},{'Origen Valor',.T.},{'Value Origin',.T.},{'Origem Valor Cálculo',.T.},{'Origen Valor Calculo',.T.},{'Calculation Value Origin',.T.},{'@!',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Calculado;2=Informado;3=Apuracao Periodo',.T.},{'1=Calculado;2=Informado',.T.},{'1=Calculated; 2=Entered',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'27',.T.},{'GWN_DTRET',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Retorno',.T.},{'Data Retorno',.T.},{'Data Retorno',.T.},{'Data do Retorno do Veic.',.T.},{'Data do Retorno do Veic.',.T.},{'Data do Retorno do Veic.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'28',.T.},{'GWN_HRRET',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora Retorno',.T.},{'Hora Retorno',.T.},{'Hora Retorno',.T.},{'Horario do Retorno Veic.',.T.},{'Horario do Retorno Veic.',.T.},{'Horario do Retorno Veic.',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'29',.T.},{'GWN_DISTAN',.T.},{'N',.T.},{8,.T.},{1,.T.},{'Percurso',.T.},{'Recorrido',.T.},{'Route',.T.},{'Percurso (km)',.T.},{'Recorrido (Km)',.T.},{'Route (km)',.T.},{'@E 999,999.9',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'30',.T.},{'GWN_HODSAI',.T.},{'N',.T.},{6,.T.},{0,.T.},{'Hodom Saida',.T.},{'Hod. Saida',.T.},{'Hod. Saida',.T.},{'Leitura do Hodom na Saida',.T.},{'Hodometro na Saida',.T.},{'Hodometro na Saida',.T.},{'999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'31',.T.},{'GWN_HODRET',.T.},{'N',.T.},{6,.T.},{0,.T.},{'Hodom Retorn',.T.},{'Hod. Retorno',.T.},{'Hod. Retorno',.T.},{'Leitura do Hodom no Retur',.T.},{'Hodometro no Retorno',.T.},{'Hodometro no Retorno',.T.},{'999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'U',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'32',.T.},{'GWN_DSREAL',.T.},{'N',.T.},{6,.T.},{0,.T.},{'Dist. Realiz',.T.},{'Dist. Realiz',.T.},{'Dist. Realiz',.T.},{'Distancia Realizada',.T.},{'Distancia Realizada',.T.},{'Distancia Realizada',.T.},{'999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'ABS(M->GWN_HODRET - M->GWN_HODSAI)',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'ABS(GWN->GWN_HODRET - GWN->GWN_HODSAI)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'34',.T.},{'GWN_FECHAM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Apur Periodo',.T.},{'Apurac.Perio',.T.},{'Apurac.Perio',.T.},{'Apuracao no Fechamento',.T.},{'Apuracao no Fechamento',.T.},{'Apuracao no Fechamento',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao se aplica;2=Pendente;3=Efetuada;4=Sem efeito',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'35',.T.},{'GWN_DTFECH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fecham',.T.},{'Data Fechame',.T.},{'Data Fechame',.T.},{'Data do Fechamento',.T.},{'Data do Fechamento',.T.},{'Data do Fechamento',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'U',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'36',.T.},{'GWN_NRCIDD',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Cidade Dest',.T.},{'Cuidad Dest',.T.},{'Dest City',.T.},{'Cidade Destino',.T.},{'Ciudad Destino',.T.},{'Destiny City',.T.},{'9999999',.T.},{'ALLTRIM(M->GWN_NRCIDD)==' + DUPLAS  + '' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',,M->GWN_NRCIDD,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'GU7GUA',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'053',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'37',.T.},{'GWN_NMCIDD',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Nome Cidade',.T.},{'Nombr Cuidad',.T.},{'City Name',.T.},{'Nome Cidade',.T.},{'Nombre Ciudad',.T.},{'City Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+M->GWN_NRCIDD,"GU7_NMCID"),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("GU7",1,XFILIAL("GU7")+GWN->GWN_NRCIDD,"GU7_NMCID")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'38',.T.},{'GWN_CEPD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'CEP Destino',.T.},{'CP Destino',.T.},{'Dest. Zip Cd',.T.},{'CEP Destino',.T.},{'CP Destino',.T.},{'Destin. Postal Code',.T.},{'@R 99.999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'39',.T.},{'GWN_BLOQPF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Bloq PF',.T.},{'Bloq PF',.T.},{'PI Block.',.T.},{'Bloquear para Pre-faturas',.T.},{'Bloquear para Pre-factura',.T.},{'Block for Pre-Invoice',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'"2"',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'40',.T.},{'GWN_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacoes',.T.},{'Observacion',.T.},{'Notes',.T.},{'Observacoes',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'41',.T.},{'GWN_MTCALC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacao',.T.},{'Observacao',.T.},{'Observacao do calculo',.T.},{'Observacao do calculo',.T.},{'Observacao do calculo',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'42',.T.},{'GWN_RASTR',.T.},{'C',.T.},{18,.T.},{0,.T.},{'Cod Rastream',.T.},{'',.T.},{'',.T.},{'Codigo do Rastreamento',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'43',.T.},{'GWN_VALEP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao se aplica;2=Nao conferido;3=Conferido',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'44',.T.},{'GWN_VPVAL',.T.},{'N',.T.},{8,.T.},{2,.T.},{'Valor Pedag',.T.},{'Valor Pedag',.T.},{'Valor Pedag',.T.},{'Valor Adiantament Pedagio',.T.},{'Valor Adiantament Pedagio',.T.},{'Valor Adiantament Pedagio',.T.},{'@E 99,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'0',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'45',.T.},{'GWN_VPNUM',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Comprov Peda',.T.},{'Comprov Peda',.T.},{'Comprov Peda',.T.},{'Comprovante Vale Pedagio',.T.},{'Comprovante Vale Pedagio',.T.},{'Comprovante Vale Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'46',.T.},{'GWN_VPCDOP',.T.},{'C',.T.},{14,.T.},{0,.T.},{'Op Vale Ped',.T.},{'Op Vale Ped',.T.},{'Op Vale Ped',.T.},{'Operadora do Vale Pedagio',.T.},{'Operadora do Vale Pedagio',.T.},{'Operadora do Vale Pedagio',.T.},{'@!',.T.},{'GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,M->GWN_VPCDOP,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU3->GU3_FORN == ' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GFE50CDOP()',.T.},{'GU3FOR',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'47',.T.},{'GWN_VPNMOP',.T.},{'C',.T.},{80,.T.},{0,.T.},{'Nome Op Vale',.T.},{'Nome Op Vale',.T.},{'Nome Op Vale',.T.},{'Nome Operadora Vale Pedag',.T.},{'Nome Operadora Vale Pedag',.T.},{'Nome Operadora Vale Pedag',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!EMPTY(M->GWN_VPCDOP),POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_VPCDOP,"GU3_NMEMIT")',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If aSX3[nI][nJ][2]
				If nJ <> nPosOrd  // Ordem
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
					dbCommit()
					MsUnLock()
				EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'GWN_HODRET','001','ABS(M->GWN_HODRET - M->GWN_HODSAI)','GWN_DSREAL','P','N','',0,'','U',''} )
aAdd( aSX7, {'GWN_HODSAI','001','ABS(M->GWN_HODRET - M->GWN_HODSAI)','GWN_DSREAL','P','N','',0,'','U',''} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	If SX3->( dbSeek( SX7->X7_CAMPO ) )
		RecLock( "SX3", .F. )
		SX3->X3_TRIGGER := "S"
		MsUnLock()
	EndIf

	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Ínicio da Atualização " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }
aAdd( aSX1, {'GFEA086','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEA086','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zzzzzzzzzzzz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEA086','03','Data criacao de','Data criacao de','Data criacao de','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA086','04','Data criacao ate','Data criacao ate','Data criacao ate','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA086','05','Data liberacao de','Data liberacao de','Data liberacao de','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA086','06','Data liberacao ate','Data liberacao ate','Data liberacao ate','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA086','07','Data retorno de','Data retorno de','Data retorno de','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA086','08','Data retorno ate','Data retorno ate','Data retorno ate','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER160','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER160','03','Transportador ?','','','MV_CH0','C',TamSx3("GWF_TRANSP")[1],0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER160','04','Data Criacao do Romaneio de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','05','Data Criacao do Romaneio ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','20131025','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','06','Data Saida de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','07','Data Saida ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','20131025','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','08','Data de Calculo de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','09','Data de Calculo ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','20131023','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER160','10','Tipo de Operacao ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV4','','','','',''} )
aAdd( aSX1, {'GFER161','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER161','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER161','03','Cod Transportadora ?','','','MV_CH0','C',TamSx3("GWN_CDTRP")[1],0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER161','04','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','05','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','06','Data Saida de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','07','Data Saida ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','08','Data Calculo de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','20000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','09','Data Calculo ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','10','Data Fechamento de ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','11','Data Fechamento ate ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER161','12','Tipo de Operacao ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GV4','','','','@!',''} )
aAdd( aSX1, {'GFER161','13','Apuracao Periodo ?','','','MV_CH1','N',1,0,1,'C','','MV_PAR13','Exc Nao se Apli','','','','','Pendente','','','','','Efetuado','','','','','Sem Efeito','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER162','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER162','03','Cod Transportadora ?','','','MV_CH0','C',TamSx3("GWN_CDTRP")[1],0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER162','04','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','05','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','06','Data Saida de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','07','Data Saida ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','08','Data Retorno de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','09','Data Retorno ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER162','10','Tipo Operacao ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV4','','','','@!',''} )
aAdd( aSX1, {'GFER162','11','Tipo de Proprietario ?','','','MV_CH1','C',1,0,1,'C','','MV_PAR11','Todos','','','20000101','','Somente Alugado','','','','','Somente Proprio','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','','','@!',''} )
aAdd( aSX1, {'GFER163','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','','','@!',''} )
aAdd( aSX1, {'GFER163','03','Transportador ?','','','MV_CH0','C',TamSx3("GV9_CDEMIT")[1],0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','@!',''} )
aAdd( aSX1, {'GFER163','04','Vigente em ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20131023','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','05','Data Criacao do Romaneio de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','06','Data Criacao do Romaneio ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','07','Data de Saida de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','08','Data de Saida ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','09','Data de Calculo de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','10','Data de Calculo ate ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','11','Data de Fechamento de ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','12','Data de Fechamento ate ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','21000101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER163','13','Tipo de Operacao ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','GWN','','','','',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto +=  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o Transportador admite' )
aAdd( aHlpPor, 'Negociações com veículo dedicados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_DEDIC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DEDIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição na ANTT' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in ANTT in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'la ANTT cuando sea autonomo.' )

PutHelp( "PGU3_ANTT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ANTT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição no INSS' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in INSS in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'el INSS cuando sea autonomo.' )

PutHelp( "PGU3_INSS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_INSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de dependentes para' )
aAdd( aHlpPor, 'cálculo da dedução de IRRF quando' )
aAdd( aHlpPor, 'autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of dependants for' )
aAdd( aHlpEng, 'calculation of deduction of IRRF in case' )
aAdd( aHlpEng, 'of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de dependientes para' )
aAdd( aHlpSpa, 'el calculo de la deduccion de IRRF' )
aAdd( aHlpSpa, 'cuando sea autonomo.' )

PutHelp( "PGU3_NRDEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRDEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é transportador' )
aAdd( aHlpPor, 'de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is billing carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es transportador' )
aAdd( aHlpSpa, 'de Facturacion.' )

PutHelp( "PGU3_CDEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Transportador de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of billing carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Transportador de Facturacion.' )

PutHelp( "PGU3_NMEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Nr maximo de doctos carga' )
aAdd( aHlpPor, 'para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform maximum number of documents for' )
aAdd( aHlpEng, 'issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Nº maximo de doctos carga' )
aAdd( aHlpSpa, 'para el Emisor.' )

PutHelp( "PGU3_MAXDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MAXDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Infomar se permite agrupar documentos de' )
aAdd( aHlpPor, 'carga para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it enables grouping of load' )
aAdd( aHlpEng, 'documents for Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Infomar si se permite agrupar documentos' )
aAdd( aHlpSpa, 'de carga para el Emisor.' )

PutHelp( "PGU3_AGRDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AGRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a ação que deverá ser tomada' )
aAdd( aHlpPor, 'para ocorrencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter action that must be taken for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la accion que debe tomarse para' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGU3_ACOCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACOCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite Pré-Fatura por Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si emite Factura Previa por' )
aAdd( aHlpSpa, 'Sucursal.' )

PutHelp( "PGU3_PFFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por UF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'State.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGU3_PFUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por' )
aAdd( aHlpPor, 'Classificação de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per' )
aAdd( aHlpEng, 'freight Classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Clasificacion de flete.' )

PutHelp( "PGU3_PFCLAS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCLAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por Tipo de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per type' )
aAdd( aHlpEng, 'of freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Tipo de flete.' )

PutHelp( "PGU3_PFTPFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFTPFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of normal type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Normal.' )

PutHelp( "PGU3_PFNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp Valor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of value component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp Valor.' )

PutHelp( "PGU3_PFCPVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPVL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of ICMS component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp ICMS.' )

PutHelp( "PGU3_PFCPIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Devolução.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of return type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar los' )
aAdd( aHlpSpa, 'calculos del Tipo Devolucion.' )

PutHelp( "PGU3_PFDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFDEV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redispatch type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deban considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Redespacho.' )

PutHelp( "PGU3_PFREDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Reentrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redelivery type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Reentrega.' )

PutHelp( "PGU3_PFREEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Serviço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of service type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Servicio.' )

PutHelp( "PGU3_PFSERV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFSERV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente exige entrega' )
aAdd( aHlpPor, 'obrigatória.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer required mandatory' )
aAdd( aHlpEng, 'delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor exige entrega' )
aAdd( aHlpSpa, 'obligatoria.' )

PutHelp( "PGU3_ENTOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENTOBR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o sistema deverá calcular o' )
aAdd( aHlpPor, 'vencimento da pré-fatura para o' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if system must calculate maturity' )
aAdd( aHlpEng, 'of pre-invoice for issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el sistema debe calcular el' )
aAdd( aHlpSpa, 'vencimiento de la factura previa para el' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_CALCVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CALCVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo para vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter term for maturity.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo para vencimiento.' )

PutHelp( "PGU3_PRAZO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PRAZO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tratamento para a Data de Vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Tratamento para a Data de Vencimento.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tratamiento para la Fecha de' )
aAdd( aHlpSpa, 'Vencimiento.' )

PutHelp( "PGU3_ACAOVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACAOVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frequência Dia Base' )
aAdd( aHlpPor, 'ou Dia da Semana.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of frequency of Base Dar or' )
aAdd( aHlpEng, 'Week Day.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de frecuencia Dia Base' )
aAdd( aHlpSpa, 'o Dia de la Semana.' )

PutHelp( "PGU3_TPFREQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPFREQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 1.' )

PutHelp( "PGU3_DBAS1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 2.' )

PutHelp( "PGU3_DBAS2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 3.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 3.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 3.' )

PutHelp( "PGU3_DBAS3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 4.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 4.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 4.' )

PutHelp( "PGU3_DBAS4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Seguna-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Monday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Lunes.' )

PutHelp( "PGU3_SEGUN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEGUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Terça-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Tuesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Martes.' )

PutHelp( "PGU3_TERCA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TERCA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quarta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Wednesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Miercoles.' )

PutHelp( "PGU3_QUARTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUARTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quinta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Thursday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Jueves.' )

PutHelp( "PGU3_QUINTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUINTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Sexta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Friday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Viernes.' )

PutHelp( "PGU3_SEXTA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEXTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente possui o regime' )
aAdd( aHlpPor, 'de ICMS Presumido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer has presumed ICMS' )
aAdd( aHlpEng, 'regime.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor tiene el regimen' )
aAdd( aHlpSpa, 'de ICMS Presumido.' )

PutHelp( "PGU3_ICMPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ICMPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ICMS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ICMS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ICMS del Transportador' )

PutHelp( "PGU3_APUICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ISS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ISS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ISS del Transportador' )

PutHelp( "PGU3_APUISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if calculation of ICMS of carrier' )
aAdd( aHlpEng, 'freight per tax replacement' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el calculo del ICMS del' )
aAdd( aHlpSpa, 'flete del transportador debe calcularse' )
aAdd( aHlpSpa, 'por sustitucion tributaria.' )

PutHelp( "PGU3_SBTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SBTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o codigo ONU' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the issuer issues Knowledge of' )
aAdd( aHlpEng, 'Electronic Freight, when carrying' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor, cuando es un' )
aAdd( aHlpSpa, 'transportador, emite Conocimiento de' )
aAdd( aHlpSpa, 'Flete Electronico.' )

PutHelp( "PGU3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo Observação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field Note.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo Observacion.' )

PutHelp( "PGU3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Caixa Postal EDI do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter EDI mail box of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Casilla de' )
aAdd( aHlpSpa, 'Correos EDI del Emisor.' )

PutHelp( "PGU3_CXEDI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Gerar uma pré-fatura por cálculo.' )
aAdd( aHlpPor, 'Esta condição sobrescreve as outras' )
aAdd( aHlpPor, 'opções de agrupamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_PFCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Posição da chave CT-e no arquivo EDI' )
aAdd( aHlpPor, 'ConEmb. A posição padrão caso não seja' )
aAdd( aHlpPor, 'informada é 675.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_EDICTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EDICTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Transportador recebe' )
aAdd( aHlpPor, 'adiantamento de pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_VALEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_VALEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de veículo relacionado a' )
aAdd( aHlpPor, 'tabela.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGV7_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o valor para locação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGV7_VLALUG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_VLALUG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tarifa por KM excedido franquia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGV7_VLKMEX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_VLKMEX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de lotação empregado nesta' )
aAdd( aHlpPor, 'negociação. O tipo de lotação define se' )
aAdd( aHlpPor, 'a negociação é por tipo de veículo' )
aAdd( aHlpPor, '(fechado) ou por faixa (fracionado).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGV9_TPLOTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_TPLOTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a origem dos valores do cálculo' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates origin of freight' )
aAdd( aHlpEng, 'calculation values' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el origen de los valores de' )
aAdd( aHlpSpa, 'calculo de flete.' )

PutHelp( "PGWF_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data de retorno do veículo' )
aAdd( aHlpPor, 'após realizar as entregas do Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DTRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o horário de retorno do veículo' )
aAdd( aHlpPor, 'após realizar as entregas do Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HRRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a distância (em quilômetros) a' )
aAdd( aHlpPor, 'percorrer ou percorrida' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DISTAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DISTAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o registro do hodômetro do' )
aAdd( aHlpPor, 'veículo principal antes de sua saída' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HODSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HODSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o registro do hodômetro do' )
aAdd( aHlpPor, 'veículo principal após seu retorno' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HODRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HODRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registra como o Romaneio participa da' )
aAdd( aHlpPor, 'apuração de despesas por fechamento de' )
aAdd( aHlpPor, 'período' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_FECHAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_FECHAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que foi realizada a apuração de' )
aAdd( aHlpPor, 'despesas do período que compreendeu este' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DTFECH", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTFECH" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade de destino' )
aAdd( aHlpPor, 'quando o romaneio for realizado por' )
aAdd( aHlpPor, 'autônomo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_NRCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NRCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade Destino.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_NMCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do destino quando o' )
aAdd( aHlpPor, 'romaneio for realizado por autônomo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CEPD  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CEPD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica que se o romaneio de cargas está' )
aAdd( aHlpPor, 'bloqueado para fazer parte de' )
aAdd( aHlpPor, 'pré-faturas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_BLOQPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_BLOQPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registrar quaisquer observaçoes' )
aAdd( aHlpPor, 'relevantes sobre o romaneio de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação da conciliação manual do vale' )
aAdd( aHlpPor, 'pedágio do Romaneio em relação ao' )
aAdd( aHlpPor, 'extrato da operadora de pagamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VALEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VALEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do vale pedágio pago ao' )
aAdd( aHlpPor, 'Transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do protocolo de' )
aAdd( aHlpPor, 'transação que comprova o pagamento do' )
aAdd( aHlpPor, 'vale pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPNUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPNUM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emitente da' )
aAdd( aHlpPor, 'operadora de pagamento do vale-pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPCDOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPCDOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente da operadora de' )
aAdd( aHlpPor, 'pagamento do vale-pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPNMOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPNMOP" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Inicial para Seleção' )
aAdd( aHlpPor, 'dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08601.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08601" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Final para Seleção dos' )
aAdd( aHlpPor, 'dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08602.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08602" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08603.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08603" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08604.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08604" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Liberação Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08605.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08605" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Liberação Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08606.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08606" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Retorno Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08607.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08607" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Retorno Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08608.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08608" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Inicial para seleção' )
aAdd( aHlpPor, 'dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16001.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16001" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Final' )
aAdd( aHlpPor, 'para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16002.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16002" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Transportador do' )
aAdd( aHlpPor, 'Cálculo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16003.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16003" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Inicial do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16004.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16004" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Final do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16005.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16005" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saida Inicial do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16006.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16006" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída Final do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16007.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16007" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo Inicial do' )
aAdd( aHlpPor, 'Cálculo de Frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16008.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16008" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo Final do' )
aAdd( aHlpPor, 'Cálculo de Frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16009.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16009" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Tipo de Operação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16010.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16010" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial inicial para seleção' )
aAdd( aHlpPor, 'dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16101.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16101" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial final para seleção dos' )
aAdd( aHlpPor, 'dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16102.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16102" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16103.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16103" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação inicial do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16104.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16104" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16105.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16105" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16106.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16106" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16107.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16107" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16108.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16108" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16109.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16109" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Fechamento inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16110.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16110" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Fechamento final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16111.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16111" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Operação' )
aAdd( aHlpPor, 'do Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16112.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16112" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione, entre as opções, a Situação' )
aAdd( aHlpPor, 'da Apuração do Período de Fechamento,' )
aAdd( aHlpPor, 'onde:' )
aAdd( aHlpPor, 'Pendente: Romaneios que não foram' )
aAdd( aHlpPor, 'apurados pela rotina Despesas por' )
aAdd( aHlpPor, 'Fechamento de Período' )
aAdd( aHlpPor, 'Efetuado: Romaneios que foram apurados' )
aAdd( aHlpPor, 'corretamente pela rotina' )
aAdd( aHlpPor, 'Sem Efeito: Romaneios que foram' )
aAdd( aHlpPor, 'retirados a pendência pela ação' )
aAdd( aHlpPor, 'relacionada' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16113.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16113" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Filial inicial' )
aAdd( aHlpPor, 'para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16201.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16201" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Filial final para' )
aAdd( aHlpPor, 'seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16202.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16202" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Transportador do' )
aAdd( aHlpPor, 'Romaneio, em branco para todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16203.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16203" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação inicial.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16204.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16204" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criacao final.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16205.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16205" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída inicial.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16206.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16206" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída final.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16207.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16207" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Retorno Inicial do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16208.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16208" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Retorno Final do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16209.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16209" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Operação' )
aAdd( aHlpPor, 'do Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16210.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16210" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Tipo de Proprietário do' )
aAdd( aHlpPor, 'Veículo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16211.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16211" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Inicial para seleção' )
aAdd( aHlpPor, 'dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16301" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial Final para seleção dos' )
aAdd( aHlpPor, 'dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16302" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Transportador do' )
aAdd( aHlpPor, 'Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16303.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16303" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Vigência da Negociação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16304.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16304" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16305.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16305" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16306.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16306" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Saída Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16307.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16307" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Criação Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16308.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16308" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16309.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16309" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Cálculo Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16310.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16310" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Fechamento Inicial do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16311.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16311" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Data de Fechamento Final do' )
aAdd( aHlpPor, 'Romaneio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16312.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16312" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Tipo de Operação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER16313.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER16313" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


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

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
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
@since  25/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
