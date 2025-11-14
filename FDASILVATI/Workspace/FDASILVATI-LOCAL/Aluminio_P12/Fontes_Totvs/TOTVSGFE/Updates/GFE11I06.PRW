#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11I06 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11I06   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11I06( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( "Atualiza็ใo Realizada.", "GFE11I06" )
				dbCloseAll()
			Else
				MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11I06" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			Final( "Atualiza็ใo nใo Realizada." )

		EndIf

	Else
		Final( "Atualiza็ใo nใo Realizada." )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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
			FSAtuHlpX1( @cTexto )
			
			GFEUMANATU("U_GFE11I06")
			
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
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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
// Perguntas GFER058
//
aAdd( aSX1, {'GFER058','01','Filial de','Filial de','Filial de','MV_CH0','C',4,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',4,0,0,'G','','MV_PAR02','','','','ZZZZ','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','03','Dt emissao inicial','Dt emis inicial','Dt emis inicial','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','04','Dt emissao final','Dt emis final','Dt emis final','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','05','Tipo documento carga','Tipo documento carga','Tipo documento carga','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','GV5','','','','',''} )
aAdd( aSX1, {'GFER058','06','Data saida inicial','Data saida inicial','Data saida inicial','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','07','Data saida final','Data saida final','Data saida final','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','08','Data entrega inicial','Data entrega inicial','Data entrega inicial','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','09','Data entrega final','Data entrega final','Data entrega final','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER058','10','Cod transp inicial','Cod transp inicial','Cod transp inicial','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GU3GVA','','','','',''} )
aAdd( aSX1, {'GFER058','11','Cod transp final','Cod transp final','Cod transp final','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','ZZZZZZZ','','','','','','','','','','','','','','','','','','','','','GU3GVA','','','','',''} )
aAdd( aSX1, {'GFER058','12','Grupo transportador','Grupo transportador','Grupo transportador','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GU1GER','','','','',''} )
aAdd( aSX1, {'GFER058','13','UF destinatario','UF Dest','UF Dest','MV_CH1','C',2,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER058','14','Regiao Gerencial','Regiao Gerencial','Regiao Gerencial','MV_CH1','C',20,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER058','15','Codigo Cidade','Codigo Cidade','Codigo Cidade','MV_CH1','C',7,0,0,'G','','MV_PAR15','','','','100002','','','','','','','','','','','','','','','','','','','','','GU7GUA','','','','9999999',''} )
aAdd( aSX1, {'GFER058','16','CEP inicial','CEP inicial','CEP inicial','MV_CH1','C',9,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@R 99.999-999',''} )
aAdd( aSX1, {'GFER058','17','CEP final','CEP final','CEP final','MV_CH1','C',9,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@R 99.999-999',''} )
aAdd( aSX1, {'GFER058','18','Codigo destinatario','Codigo destinatario','Codigo destinatario','MV_CH1','C',14,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','','','',''} )
aAdd( aSX1, {'GFER058','19','Grupo cliente','Grp cliente gerenc','Grp cliente gerenc','MV_CH1','C',10,0,0,'G','','MV_PAR19','','','','','','','','','','','','','','','','','','','','','','','','','GU1GER','','','','',''} )
aAdd( aSX1, {'GFER058','20','Ent s/ data prevista','Ent s/ dt prevista','Ent s/ dt prevista','MV_CH2','C',1,0,2,'C','','MV_PAR20','Desconsiderar','Desconsiderar','Desconsiderar','','','No prazo','No prazo','No prazo','','','','','','','','','','','','','','','','','','','','','',''} )

//
// Perguntas GFER059
//
aAdd( aSX1, {'GFER059','01','Filial de','Filial de','Filial de','MV_CH0','C',4,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',4,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','03','Dt emissao inicial','Dt emis inicial','Dt emis inicial','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','04','Dt emissao final','Dt emis final','Dt emis final','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','05','Tipo documento de carga','Tipo documento de carga','Tipo documento de carga','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','GV5','','','','',''} )
aAdd( aSX1, {'GFER059','06','Data saida inicial','Dt sainda inicial','Dt saida inicial','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20080101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','07','Data saida final','Dt saida final','Dt saida final','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','20140101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER059','08','UF destinatario','UF Dest','UF Dest','MV_CH0','C',2,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER059','09','Regiao Gerencial','Regiao Gerencial','Regiao Gerencial','MV_CH0','C',20,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER059','10','Codigo cidade','Codigo cidade','Codigo cidade','MV_CH1','C',7,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GU7GUA','','','','9999999',''} )
aAdd( aSX1, {'GFER059','11','CEP Inicial','CEP Inicial','CEP Inicial','MV_CH1','C',9,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@R 99.999-999',''} )
aAdd( aSX1, {'GFER059','12','CEP Final','CEP Final','CEP Final','MV_CH1','C',9,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@R 99.999-999',''} )
aAdd( aSX1, {'GFER059','13','Codigo destinatario','Codigo destinatario','Codigo destinatario','MV_CH1','C',14,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','GU3GUC','','','','',''} )
aAdd( aSX1, {'GFER059','14','Grupo cliente','Grp cliente gerenc','Grp cliente gerenc','MV_CH1','C',10,0,0,'G','','MV_PAR14','','','','GER','','','','','','','','','','','','','','','','','','','','','GU1GER','','','','',''} )
aAdd( aSX1, {'GFER059','15','Ent s/ data prevista','Ent s/ dt prevista','Ent s/ dt prevista','MV_CH1','C',1,0,2,'C','','MV_PAR15','Desconsiderar','Desconsiderar','Desconsiderar','','','No prazo','No prazo','No prazo','','','','','','','','','','','','','','','','','','','','','',''} )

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
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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
// Helps Perguntas GFER058
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05801.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05801" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo final da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05802.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05802" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Data de Emissใo do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05803.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05803" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da faixa de sele็ใo' )
aAdd( aHlpPor, 'por Data de Emissใo do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05804.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05804" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo de documento de carga' )
aAdd( aHlpPor, 'para sele็ใo. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05805.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05805" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Data de Saํda do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05806.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05806" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da faixa de sele็ใo' )
aAdd( aHlpPor, 'por Data de Saํda do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05807.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05807" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Data de Entrega do' )
aAdd( aHlpPor, 'Documento. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05808.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05808" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da faixa de sele็ใo' )
aAdd( aHlpPor, 'por Data de Entrega do Documento. Deixe' )
aAdd( aHlpPor, 'em branco para considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05809.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05809" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por C๓digo de transportadora' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05810.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05810" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo final da faixa de' )
aAdd( aHlpPor, 'sele็ใo por C๓digo de transportadora' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05811.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05811" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Grupo Gerencial de Emitentes' )
aAdd( aHlpPor, 'para sele็ใo. Se informado, nใo serแ' )
aAdd( aHlpPor, 'utilizada a faixa de sele็ใo por c๓digo' )
aAdd( aHlpPor, 'de transportadora' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05812.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05812" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a UF do destinatแrio. Deixe em' )
aAdd( aHlpPor, 'branco para considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05813.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05813" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Regiใo Gerencial do' )
aAdd( aHlpPor, 'destinatแrio. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05814.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05814" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo da cidade do' )
aAdd( aHlpPor, 'destinatแrio. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05815.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05815" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o CEP inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo. Deixe em branco para considerar' )
aAdd( aHlpPor, 'todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05816.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05816" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o CEP final da faixa de sele็ใo.' )
aAdd( aHlpPor, 'Deixe em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05817.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05817" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do destinatแrio. Deixe' )
aAdd( aHlpPor, 'em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05818.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05818" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do Grupo Gerencial de' )
aAdd( aHlpPor, 'Emitentes (clientes) para sele็ใo. Deixe' )
aAdd( aHlpPor, 'em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05819.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05819" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a a็ใo para trechos sem data de' )
aAdd( aHlpPor, 'entrega prevista.' )
aAdd( aHlpPor, '- Desconsiderar:  relat๓rio nใo conterแ' )
aAdd( aHlpPor, 'o trecho.' )
aAdd( aHlpPor, '- No prazo: considera cumprimento de' )
aAdd( aHlpPor, 'prazo do trecho como "no prazo".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05820.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05820" + CRLF

//
// Helps Perguntas GFER059
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05901.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05901" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo final da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05902.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05902" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Data de Emissใo do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05903.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05903" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da faixa de sele็ใo' )
aAdd( aHlpPor, 'por Data de Emissใo do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05904.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05904" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo de documento de carga' )
aAdd( aHlpPor, 'para sele็ใo. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05905.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05905" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo por Data de Saํda do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05906.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05906" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da faixa de sele็ใo' )
aAdd( aHlpPor, 'por Data de Saํda do Documento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05907.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05907" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a UF do destinatแrio. Deixe em' )
aAdd( aHlpPor, 'branco para considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05908.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05908" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Regiใo Gerencial do' )
aAdd( aHlpPor, 'destinatแrio. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05909.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05909" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo da cidade do' )
aAdd( aHlpPor, 'destinatแrio. Deixe em branco para' )
aAdd( aHlpPor, 'considerar todas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05910.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05910" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o CEP inicial da faixa de' )
aAdd( aHlpPor, 'sele็ใo. Deixe em branco para considerar' )
aAdd( aHlpPor, 'todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05911.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05911" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o CEP final da faixa de sele็ใo.' )
aAdd( aHlpPor, 'Deixe em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05912.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05912" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do destinatแrio. Deixe' )
aAdd( aHlpPor, 'em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05913.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05913" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do Grupo Gerencial de' )
aAdd( aHlpPor, 'Emitentes (clientes) para sele็ใo. Deixe' )
aAdd( aHlpPor, 'em branco para considerar todos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05914.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05914" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a a็ใo para documentos de carga' )
aAdd( aHlpPor, 'sem data de entrega prevista.' )
aAdd( aHlpPor, '- Desconsiderar:  relat๓rio nใo conterแ' )
aAdd( aHlpPor, 'o documento.' )
aAdd( aHlpPor, '- No prazo: considera cumprimento de' )
aAdd( aHlpPor, 'prazo do  documento como "no prazo".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER05915.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER05915" + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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
