#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11597 บ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11597   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11597( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL
Private lMan      := lAuto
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
		If lAuto .OR. MsgNoYes( "Confirma a atualiza็ใo dos dicionแrios ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11597", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final( "Atualiza็ใo nใo Realizada.")
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11597" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11597" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
				MsgStop( "Atualiza็ใo da empresa " + aRecnoSM0[nI][2] + " nใo efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.
			
			If !lMan .And. !GFEUMANCAD("U_GFE11597", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )
			
			GFEUMANATU("U_GFE11597")
			
			RpcClearEnv()

		Next nI

		

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas GFER040
//
aAdd( aSX1, {'GFER040','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER040','02','Filial at้ ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )


//
// Perguntas GFER050
//
aAdd( aSX1, {'GFER050','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER050','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','01','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )


//
// Perguntas GFER055
//
aAdd( aSX1, {'GFER055','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER055','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )


//
// Perguntas GFER060
//
aAdd( aSX1, {'GFER060','01','Filial de','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','033','','',''} )
aAdd( aSX1, {'GFER060','02','Filial ate','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','033','','',''} )


//
// Perguntas GFER065
//
aAdd( aSX1, {'GFER065','01','Especie De ?','ฟDe Especie ?','species from ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','GVTFRT','S','','','',''} )
aAdd( aSX1, {'GFER065','02','Especie Ate ?','ฟA Especie ?','Species to ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','GVTFRT','S','','','',''} )

//
// Perguntas GFER070
//
aAdd( aSX1, {'GFER070','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER070','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )



//
// Perguntas GFER080
//
aAdd( aSX1, {'GFER080','01','Filial de','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','033','','',''} )
aAdd( aSX1, {'GFER080','02','Filial ate','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','033','','',''} )

//
// Perguntas GFER090
//
aAdd( aSX1, {'GFER090','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER090','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )

//
// Perguntas GFER092
//
aAdd( aSX1, {'GFER092','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER092','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )

//
// Perguntas GFER093
//
aAdd( aSX1, {'GFER093','01','Dados','','','MV_CH0','C',1,0,3,'C','','MV_PAR01','Provisao','','','','','Realizacao','','','','','Ambos','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','02','Filial Inicial','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','12','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER093','03','Filial Final','ฟA Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR03','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )


//
// Atualizando dicionแrio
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

cTexto += CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela GW1
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do tipo de documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do emissor do' )
aAdd( aHlpPor, 'documento de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emissor do Documento de Cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data em que o documento foi' )
aAdd( aHlpPor, 'emitido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a s้rie do documento de cargas,' )
aAdd( aHlpPor, 'se possuir' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a origem do documento em' )
aAdd( aHlpPor, 'rela็ao ao sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo que identifica o' )
aAdd( aHlpPor, 'remetente do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente da Carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo que identifica a' )
aAdd( aHlpPor, 'regiใo no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo que identifica o' )
aAdd( aHlpPor, 'destinatแrio do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do destinatแrio da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frete realizado para' )
aAdd( aHlpPor, 'a carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_TPFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do romaneio de cargas ao qual o' )
aAdd( aHlpPor, 'documento de cargas estแ vinculado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da implanta็ao do documento de' )
aAdd( aHlpPor, 'cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de implanta็ใo do Documento de' )
aAdd( aHlpPor, 'Carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o documento de cargas foi' )
aAdd( aHlpPor, 'enviado para a transportadora via EDI' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENVEDI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENVEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a finalidade de uso da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a esp้cie da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DSESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DSESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de volumes da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_QTVOL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_QTVOL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar um n๚mero de agrupamento,' )
aAdd( aHlpPor, 'quando houver a consolida็ao de mais de' )
aAdd( aHlpPor, 'um documento de cargas em um ๚nico' )
aAdd( aHlpPor, 'carregamento para cแlculo do frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CARREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CARREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a regiใo comercial a qual o' )
aAdd( aHlpPor, 'documento de cargas estแ associado, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_REGCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REGCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o representante comercial' )
aAdd( aHlpPor, 'responsแvel pelo documento de cargas, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_REPRES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REPRES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o documento de carga (e' )
aAdd( aHlpPor, 'consequentemente a mercadoria) sofre' )
aAdd( aHlpPor, 'incidencia de ICMS ou nใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ICMSDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ICMSDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do documento de' )
aAdd( aHlpPor, 'origem, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORINR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a s้rie do documento de origem,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endere็o de entrega, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTEND", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTEND" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o bairro do endere็o de' )
aAdd( aHlpPor, 'entrega, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTBAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTBAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do endere็o de entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTCEP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da cidade para' )
aAdd( aHlpPor, 'entrega, se o endere็o de entrega for' )
aAdd( aHlpPor, 'diferente do endere็o do destinatแrio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTNRC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTNRC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da cidade para entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTCID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a UF de entrega.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTUF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que realizou a implanta็ao do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de libera็ใo do documento de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTLIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que o documento de cargas' )
aAdd( aHlpPor, 'passou เ situa็ao "Liberado"' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRLIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista de saํda ou' )
aAdd( aHlpPor, 'entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horแrio previsto para saํda' )
aAdd( aHlpPor, 'ou entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de saํda ou entrada do' )
aAdd( aHlpPor, 'documento de cargas no embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horแrio da saida ou entrada' )
aAdd( aHlpPor, 'do documento de cargas no embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista para entrega,' )
aAdd( aHlpPor, 'se houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horแrio previsto da entrega.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o documento de cargas sofreu' )
aAdd( aHlpPor, 'a ๚ltima altera็ao no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio da ๚ltima altera็ao realizada no' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que realizou a ๚ltima altera็ao' )
aAdd( aHlpPor, 'do documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento do documento de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que o documento de cargas foi' )
aAdd( aHlpPor, 'cancelado no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que realizou o cancelamento do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUCAN" + CRLF

//
// Helps Tabela GW3
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o codigo/sigla que identifica a' )
aAdd( aHlpPor, 'esp้cie de documento de frete no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do emitente' )
aAdd( aHlpPor, 'responsแvel pela emissใo do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a s้rie do documento de frete' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SERDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NRDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de emissใo do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo do documento de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_TPDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de recebimento do' )
aAdd( aHlpPor, 'documento de frete no embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo CFOP do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CFOP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CFOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ใo do documento de frete no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio que criou o documento de' )
aAdd( aHlpPor, 'frete no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do remetente do' )
aAdd( aHlpPor, 'documento de frete no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Rementente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do destinatแrio do' )
aAdd( aHlpPor, 'documento de frete no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Destinatแrio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor total do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VLDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor das taxas do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_TAXAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TAXAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do frete peso' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_FRPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FRPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o frete valor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_FRVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FRVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor de pedแgio do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PEDAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PEDAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedแgio estแ' )
aAdd( aHlpPor, 'incluํdo no valor do frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PDGFRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PDGFRT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedแgio faz parte' )
aAdd( aHlpPor, 'da base de ICMS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_ICMPDG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ICMPDG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedแgio deve' )
aAdd( aHlpPor, 'compor a base de cแlculo de PIS e COFINS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PDGPIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PDGPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de documentos de' )
aAdd( aHlpPor, 'carga associados ao documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_QTDCS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_QTDCS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de volumes da' )
aAdd( aHlpPor, 'carga do documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_QTVOL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_QTVOL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o volume da carga do documento' )
aAdd( aHlpPor, 'de frete em metros c๚bicos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VOLUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VOLUM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso da carga do documento de' )
aAdd( aHlpPor, 'frete em kilogramas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PESOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso cubado da carga do' )
aAdd( aHlpPor, 'documento de frete em kilogramas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PESOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da carga do documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VLCARG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLCARG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do imposto (ICMS ou ISS) da esp้cie' )
aAdd( aHlpPor, 'de documento de frete informada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_TPIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo de tributa็๕o do' )
aAdd( aHlpPor, 'ICMS ou ISS em rela็ao ao documento de' )
aAdd( aHlpPor, 'fretes' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_TRBIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TRBIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a base de cแlculo do ICMS ou' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_BASIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a alํquota do ICMS ou ISS' )
aAdd( aHlpPor, 'conforme o caso' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PCIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PCIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do ICMS ou ISS do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VLIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do imposto a ser retido.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_IMPRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_IMPRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de reten็ใo de imposto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PCRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PCRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar quaisquer informa็๕es' )
aAdd( aHlpPor, 'relevantes para o sistema sobre o' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o ICMS do Documento de Frete' )
aAdd( aHlpPor, 'gera cr้dito.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CRDICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CRDICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a chave de valida็ao do CT-e na' )
aAdd( aHlpPor, 'SEFAZ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ao das diverg๊ncias acusadas pela' )
aAdd( aHlpPor, 'confer๊ncia efetuada pelo sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_MOTBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTBLQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a data de bloqueio do' )
aAdd( aHlpPor, 'documento de frete, quando houver o' )
aAdd( aHlpPor, 'bloqueio, ou seja quando o mesmo nใo ้' )
aAdd( aHlpPor, 'aprovado automaticamente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTBLQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTBLQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio que bloqueou o documento' )
aAdd( aHlpPor, 'de frete no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_USUBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUBLQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo de aprovacao do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_MOTAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da aprova็ใo do documento de frete' )
aAdd( aHlpPor, 'pelo usuแrio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio que aprovou o documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissao da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTEMFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTEMFA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_FILFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FILFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do consignatแrio do' )
aAdd( aHlpPor, 'documento de frete no sistema, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CDCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do consignatแrio do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NMCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o numero do documento de' )
aAdd( aHlpPor, 'origem, quando houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORINR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a s้rie do documento de origem,' )
aAdd( aHlpPor, 'quando houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de emissao do documento' )
aAdd( aHlpPor, 'de origem, quando houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_ORIDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORIDTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta qual o m๓dulo o documento de' )
aAdd( aHlpPor, 'frete foi integrado se foi com o Fiscal,' )
aAdd( aHlpPor, 'Recebedoria ou Ambos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_ACINT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ACINT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o tipo da data (entrada,' )
aAdd( aHlpPor, 'financeira ou informada) no m๓dulo OF' )
aAdd( aHlpPor, 'quando integrado com o sistema datasul.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DSOFDT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DSOFDT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a data de integra็ใo com o' )
aAdd( aHlpPor, 'Fiscal, caso o documento de frete jแ' )
aAdd( aHlpPor, 'tenha sido integrado com o m๓dulo' )
aAdd( aHlpPor, 'Fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTFIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTFIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o c๓digo do item do m๓dulo' )
aAdd( aHlpPor, 'Fiscal quando integrado com o sistema' )
aAdd( aHlpPor, 'datasul.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DSOFIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DSOFIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ใo do documento de frete no' )
aAdd( aHlpPor, 'sistema em rela็ao เ integra็ao com as' )
aAdd( aHlpPor, 'rotinas fiscais do ERP' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_SITFIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SITFIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data que o documento foi enviado para o' )
aAdd( aHlpPor, 'm๓dulo de Recebedoria.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_DTREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situa็ใo do documento de' )
aAdd( aHlpPor, 'frete na Recebedoria.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_SITREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SITREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo Item Registro de Entrada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_PRITDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PRITDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Base de cแlculo de COFINS.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_BASCOF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASCOF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente ao COFINS do' )
aAdd( aHlpPor, 'Documento de Frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VLCOF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLCOF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Base de cแlculo de PIS.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_BASPIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integra็ใo - Motivo de Rejei็ใo Fiscal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_MOTFIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTFIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente ao PIS do Documento' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o PIS e o COFINS do Documento' )
aAdd( aHlpPor, 'de Frete gera cr้dito.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_CRDPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CRDPC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integra็ใo - Mot. de Rej. Recebimento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_MOTREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'GW3_NATFRE' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_NATFRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NATFRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se o valor do documento do frete' )
aAdd( aHlpPor, 'serแ contabilizado ou serแ apropriado' )
aAdd( aHlpPor, 'como despesa.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW3_TPCTB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPCTB" + CRLF

//
// Helps Tabela GW6
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor bruto da fatura de frete, sem' )
aAdd( aHlpPor, 'descontos ou acr้scimos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLFATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLFATU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto cedido na fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS correspondente aos fretes' )
aAdd( aHlpPor, 'relacionados na fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS que serแ retido no' )
aAdd( aHlpPor, 'pagamento da fatura. Este valor ้' )
aAdd( aHlpPor, 'descontado do valor bruto da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLICRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLICRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total de ISS dos documentos de' )
aAdd( aHlpPor, 'frete associados a fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ISS retido.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLISRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLISRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de juros cobrados na fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_VLJURO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLJURO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cria็ใo da fatura de frete no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTVENC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTVENC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica de que forma a fatura de frete' )
aAdd( aHlpPor, 'foi registrada no sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que ocorreu o bloqueio da' )
aAdd( aHlpPor, 'fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTBLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTBLOQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que ocorreu o bloqueio da' )
aAdd( aHlpPor, 'fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_HRBLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRBLOQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio cuja opera็ใo gerou o' )
aAdd( aHlpPor, 'bloqueio da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_USUBLO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUBLO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo do bloqueio da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_MOTBLO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTBLO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situa็ใo da fatura de frete em' )
aAdd( aHlpPor, 'rela็ใo a sua confer๊ncia e aprova็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_SITAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SITAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a fatura de frete foi' )
aAdd( aHlpPor, 'aprovada para pagamento, ap๓s ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a fatura de frete foi' )
aAdd( aHlpPor, 'aprovada para pagamento, ap๓s ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio de aprova็ใo da fatura' )
aAdd( aHlpPor, 'de frete para pagamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo do desbloqueio da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_MOTDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situa็ใo da fatura em rela็ใo' )
aAdd( aHlpPor, 'ao Financeiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_SITFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SITFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a fatura de frete foi' )
aAdd( aHlpPor, 'enviada para o Financeiro para' )
aAdd( aHlpPor, 'pagamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a fatura de frete foi' )
aAdd( aHlpPor, 'enviada para o Financeiro, ap๓s ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_HRFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio que enviou a fatura de' )
aAdd( aHlpPor, 'frete para o Financeiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_USUFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็๕es acerca da fatura de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo Imposto ICMS Retido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DSICCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSICCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classifica็ใo Imposto ICMS Retido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DSICCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSICCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo Imposto ISS Retido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DSISCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSISCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classifica็ใo Imposto ISS Retido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DSISCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSISCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Esp้cie de Tํtulo Fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_DSESPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSESPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Natureza de Tํtulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_PRNAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_PRNAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integra็ใo - Motivo Rejei็ใo Financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW6_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTFIN" + CRLF

//
// Helps Tabela GWJ
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero de identifica็ใo ๚nica' )
aAdd( aHlpPor, 'da pr้-fatura na filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NRPF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo da transportador da' )
aAdd( aHlpPor, 'pr้-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportadora da pr้-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NMTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao da pr้-fatura no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento previsto para a' )
aAdd( aHlpPor, 'pr้-fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTVCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTVCTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a pr้-fatura foi gerada no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que foi gerada a pr้-fatura' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que gerou a pr้-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Esp้cie de Previsใo, usado na' )
aAdd( aHlpPor, 'integra็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DSEPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Aprova็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Esp้cie de Provisใo, usado na' )
aAdd( aHlpPor, 'integra็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DSEPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Aprova็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio Aprovador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Envio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que a pr้-fatura foi enviada' )
aAdd( aHlpPor, 'para o transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que enviou a pr้-fatura ao' )
aAdd( aHlpPor, 'transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUENV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento da pr้-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que a pr้-fatura foi' )
aAdd( aHlpPor, 'cancelada' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que cancelou a pr้-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo pelo qual a pre-fatura foi' )
aAdd( aHlpPor, 'cancelada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_MOTCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Serie da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Emissao da Fatura de Frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTEMFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTEMFA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da filial que emitiu a fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_FILFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo rejei็ใo ERP' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integra็ใo - Data Envio Financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTFIN" + CRLF

//
// Helps Tabela GWN
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o identificador ๚nico do' )
aAdd( aHlpPor, 'romaneio de cargas no sistema em cada' )
aAdd( aHlpPor, 'filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NRROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de opera็ao do romaneio' )
aAdd( aHlpPor, 'de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo da classifica็ao de' )
aAdd( aHlpPor, 'frete, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da classifica็ใo de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a transportadora ou o' )
aAdd( aHlpPor, 'priprietแrio aut๔nomo do romaneio de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da transportadora ou do' )
aAdd( aHlpPor, 'proprietแrio aut๔nomo do romaneio de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DSTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DSTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do motorista no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDMTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Motorista' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMMTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do segundo motorista,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDMTR2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDMTR2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Segundo Motorista' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_NMMTR2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMMTR2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do tipo de veํculo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veํculo dianteiro da' )
aAdd( aHlpPor, 'composi็ao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_PLACAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veํculo traseiro da' )
aAdd( aHlpPor, 'composi็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_PLACAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veํculo do meio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_PLACAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao do romaneio de carga no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o romaneio de carga foi' )
aAdd( aHlpPor, 'criado no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Cria็ใo do Romaneio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Romaneio de cargas foi calculado?' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CALC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data mais recente em que o romaneio foi' )
aAdd( aHlpPor, 'calculado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DTCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio em que o cแlculo mais recente do' )
aAdd( aHlpPor, 'romaneio de carga foi efetuado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuแrio que criou o romaneio de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do romaneio de carga no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_ORI   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_ORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a prioridade do romaneio de' )
aAdd( aHlpPor, 'cargas na expedi็ใo/recebimento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_PRIOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PRIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de saida/entrada da carga do' )
aAdd( aHlpPor, 'estabelecimento embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio da saida/entrada da carga no' )
aAdd( aHlpPor, 'estabelecimento embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a distโncia (em quil๔metros) a' )
aAdd( aHlpPor, 'percorrer ou percorrida' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_DISTAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DISTAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da cidade de destino' )
aAdd( aHlpPor, 'quando o romaneio for realizado por' )
aAdd( aHlpPor, 'aut๔nomo' )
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
aAdd( aHlpPor, 'romaneio for realizado por aut๔nomo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_CEPD  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CEPD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica que se o romaneio de cargas estแ' )
aAdd( aHlpPor, 'bloqueado para fazer parte de' )
aAdd( aHlpPor, 'pr้-faturas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_BLOQPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_BLOQPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registrar quaisquer observa็oes' )
aAdd( aHlpPor, 'relevantes sobre o romaneio de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o romaneio teve seus cแlculos' )
aAdd( aHlpPor, 'de frete agrupados em um ๚nico cแlculo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_AGRUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_AGRUP" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

//
// Helps Perguntas GFER040
//
//
// Helps Perguntas GFER050
//
//
// Helps Perguntas GFER055
//
//
// Helps Perguntas GFER060
//
//
// Helps Perguntas GFER065
//
//
// Helps Perguntas GFER080
//
//
// Helps Perguntas GFER090
//
//
// Helps Perguntas GFER092
//
//
// Helps Perguntas GFER093
//
aHlpPor := {}
aAdd( aHlpPor, 'Define o tipo de contabiliza็ใo que serแ' )
aAdd( aHlpPor, 'apresentado: Provisใo, Realiza็ใo ou' )
aAdd( aHlpPor, 'Ambos.' )
aAdd( aHlpPor, 'Provisใo: Apresenta o comparativo do' )
aAdd( aHlpPor, 'valor das pr้s-fatura com o valor da' )
aAdd( aHlpPor, 'contabiliza็ใo do cแlculo de frete.' )
aAdd( aHlpPor, 'Realiza็ใo: Apresenta o comparativo do' )
aAdd( aHlpPor, 'valor das faturas com o valor da' )
aAdd( aHlpPor, 'contabiliza็ใo dos documentos de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09301" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da filial dos documentos' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'origem.' )
aAdd( aHlpPor, 'Provisใo: Filial da pr้-fatura.' )
aAdd( aHlpPor, 'Realiza็ใo: Filial do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09302" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da filial dos documentos de' )
aAdd( aHlpPor, 'origem.' )
aAdd( aHlpPor, 'Provisใo: Filial da pr้-fatura.' )
aAdd( aHlpPor, 'Realiza็ใo: Filial do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09303.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09303" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial de refer๊ncia ao documento' )
aAdd( aHlpPor, 'de origem.' )
aAdd( aHlpPor, 'Provisใo: Data de implanta็ใo da' )
aAdd( aHlpPor, 'pr้-fatura.' )
aAdd( aHlpPor, 'Realiza็ใo: Data de emissใo da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09304.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09304" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data final de refer๊ncia ao documento de' )
aAdd( aHlpPor, 'origem.' )
aAdd( aHlpPor, 'Provisใo: Data de implanta็ใo da' )
aAdd( aHlpPor, 'pr้-fatura.' )
aAdd( aHlpPor, 'Realiza็ใo: Data de emissใo da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09305.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09305" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define o nํvel de informa็๕es que serใo' )
aAdd( aHlpPor, 'apresentadas.' )
aAdd( aHlpPor, 'Resumido: Apresenta valor total do' )
aAdd( aHlpPor, 'documento e o valor total contabilizado.' )
aAdd( aHlpPor, 'Detalhado: Al้m de mostrar os valores' )
aAdd( aHlpPor, 'totais, mostra o detalhamento. No caso' )
aAdd( aHlpPor, 'de Provisใo mostra todos os cแlculos' )
aAdd( aHlpPor, 'vinculados a pr้-fatura, com o valor de' )
aAdd( aHlpPor, 'cada cแlculo e o valor contabilizado.' )
aAdd( aHlpPor, 'No caso de Realiza็ใo, mostra todos os' )
aAdd( aHlpPor, 'documentos de frete da fatura, com o' )
aAdd( aHlpPor, 'valor e o valor contabilizado de cada' )
aAdd( aHlpPor, 'um.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09306.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09306" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mostra o detalhamento dos valores' )
aAdd( aHlpPor, 'contแbeis, incluindo a conta e o centro' )
aAdd( aHlpPor, 'de custo.' )
aAdd( aHlpPor, 'Caso o Tipo do Relat๓rio seja Detalhado,' )
aAdd( aHlpPor, 'mostra os movimentos contแbeis do' )
aAdd( aHlpPor, 'cแlculo, no caso de Provisใo e do' )
aAdd( aHlpPor, 'documento de frete, no caso de' )
aAdd( aHlpPor, 'Realiza็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09307.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09307" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Todos: Todos os documentos da faixa' )
aAdd( aHlpPor, 'encontrados, independente de seus' )
aAdd( aHlpPor, 'valores.' )
aAdd( aHlpPor, 'Com diferen็as: Apenas os documentos que' )
aAdd( aHlpPor, 'possuem diferen็as entre o valor e o' )
aAdd( aHlpPor, 'valor contabilizado, mas desconsidera' )
aAdd( aHlpPor, 'valores contแbeis zerados.' )
aAdd( aHlpPor, 'Sem valor: Mostra apenas os documentos' )
aAdd( aHlpPor, 'que nใo possuem valor contแbil, ou que o' )
aAdd( aHlpPor, 'valor esteja zerado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09308.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09308" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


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

oDlg:cToolTip := "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualiza็ใo"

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
Message "Inverter Sele็ใo" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Mแscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando mแscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando mแscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Sele็ใo"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Sele็ใo" Enable Of oDlg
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
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  26/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
	MsgStop( "Nใo foi possํvel a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENวรO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
