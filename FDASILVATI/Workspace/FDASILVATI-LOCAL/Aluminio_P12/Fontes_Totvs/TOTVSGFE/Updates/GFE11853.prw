#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11853
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  31/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.8 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11853( cEmpAmb, cFilAmb )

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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11853", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					MsgStop( "Atualização não Realizada.", "GFE11853" )
					dbCloseAll()
				EndIf
			Else
				If lOk
					dbCloseAll()
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE11853" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11853" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  31/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.8 EFS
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11853", @cTexto) 
				RpcClearEnv()
				Final(cTexto)
			EndIf
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )


			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )


			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlpX1( @cTexto )
			GFEUMANATU("U_GFE11853")
			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  31/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.8 EFS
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
             "X1_IDFIL" }
aAdd( aSX1, {'GFEA110','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','02','Filia ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','99','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','03','Serie de ?','¿Serie de ?','Serie de ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','04','Serie ate ?','¿Serie ate ?','Serie ate ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','99999','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','05','Nr Docto de ?','¿De Nº Docto ?','From Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','06','Nr Docto ate ?','¿A Nº Docto ?','To Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','9999999999999999','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','07','Dt Saida de ?','¿De Fch Salida ?','From Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','20010327','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','08','Dt Saida ate ?','¿A Fecha Salida ?','To Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','20140326','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','09','Dt Emissao de ?','¿De Fch Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','20010327','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','10','Dt Emissao ate ?','¿A Fch Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','20140326','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','11','Grupo Emitente ?','Grupo Emitente ?','Grupo Emitente ?','MV_CH1','C',4,0,0,'G','GFEA110GRP()','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','GU1EDI','S','','','',''} )
aAdd( aSX1, {'GFEA110','12','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH1','C',14,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','13','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR13','','','','99999999999999','','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','14','Somente Embarcados ?','¿Solamente Embarcados ?','Only Shipped ?','MV_CH1','C',1,0,2,'C','','MV_PAR14','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','15','Romaneio de ?','¿De Lista de Embarque ?','Tally from ?','MV_CH1','C',10,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','16','Romaneio ate ?','¿A Lista de Embarque ?','Tally to ?','MV_CH1','C',10,0,0,'G','','MV_PAR16','','','','9999999999','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','17','Enviar sem Dt Saida ?','¿Enviar sin Fch Salida ?','Send w/o Exit Date ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','18','Enviar Itens ?','¿Enviar Items ?','Send items ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Envia itens','Envia itens','Envia itens','','','Nao envia Itens','Nao envia Itens','Nao envia Itens','','','Agrupar Cl. Frt','Agrupar Cl. Frt','Agrupar Cl. Frt','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','19','Reenviar documentos ?','¿Reenviar documentos ?','Resend documents ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','20','Saída ?','¿Salida ?','Outflow ?','MV_CH2','C',1,0,2,'C','','MV_PAR20','Arquivo','Archivo','File','','','Diretório','Directorio','Directory','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','21','Destino ?','¿Destino ?','Destination ?','MV_CH2','C',50,0,0,'G','','MV_PAR21','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA110','22','Deseja agrupar Destinatário?','','','MV_CH2','C',1,0,1,'C','','MV_PAR22','Sim','','','','','Nao','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA110','23','Enviar email ao transportador?','','','MV_CH2','C',1,0,2,'C','','MV_PAR23','Sim','','','','','Nao','','','','','','','','','','','','','','','','','','','','','','','',''} )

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
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  31/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.8 EFS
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
aAdd( aHlpPor, 'Faixa inicial da filial do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11001.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11001" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da filial do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11002.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11002" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da série do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11003.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11003" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da série do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11004.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11004" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do código do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11005.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11005" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do código do documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11006.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11006" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da data de saída do' )
aAdd( aHlpPor, 'documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11007.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11007" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da data de saída do' )
aAdd( aHlpPor, 'documento de' )
aAdd( aHlpPor, 'carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11008.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11008" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da data de emissão do' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11009.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11009" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da data de emissão do' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11010.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11010" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de emitentes do transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11011.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11011" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do transportador do' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11012.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11012" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do transportador do' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11013.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11013" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Verifica se devem ser considerados' )
aAdd( aHlpPor, 'apenas documentos de carga associados a' )
aAdd( aHlpPor, 'romaneios.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11014.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11014" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do romaneio de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11015.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11015" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do romaneio de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11016.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11016" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Verifica se considera na exportação' )
aAdd( aHlpPor, 'documentos de carga sem data de saída.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11017.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11017" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Verifica se serão enviados os dados dos' )
aAdd( aHlpPor, 'itens do documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11018.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11018" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Verifica se os documentos de carga já' )
aAdd( aHlpPor, 'enviados devem ser exportados novamente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11019.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11019" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define onde serão gerados os dados dos' )
aAdd( aHlpPor, 'documentos. 1 Arquivo: Os documentos de' )
aAdd( aHlpPor, 'carga serão gerados em um único arquivo' )
aAdd( aHlpPor, 'texto. 2 Diretório: Será gerado um' )
aAdd( aHlpPor, 'arquivo por transportador, com as notas' )
aAdd( aHlpPor, 'fiscais correspondentes.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11020.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11020" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Definição do local onde serão gerados os' )
aAdd( aHlpPor, 'dados.' )
aAdd( aHlpPor, 'Caso seja escolhida a opção de destino' )
aAdd( aHlpPor, '"Arquivo", deve ser informado o destino' )
aAdd( aHlpPor, 'completo, juntamente com o nome do' )
aAdd( aHlpPor, 'arquivo e extensão, que armazenará as' )
aAdd( aHlpPor, 'informações. Ex.: /Local/arquivo.txt.' )
aAdd( aHlpPor, '"Diretório", deve ser informado o' )
aAdd( aHlpPor, 'destino' )
aAdd( aHlpPor, 'do diretório apenas. /Local/arquivo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11021.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11021" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Definirá se os documentos de carga serão' )
aAdd( aHlpPor, 'agrupados por destinatário de nota' )
aAdd( aHlpPor, 'fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11022.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11022" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informa se deverão ser enviados para o' )
aAdd( aHlpPor, 'email dos transportadores, os' )
aAdd( aHlpPor, 'correspondentes arquivos, gerados na' )
aAdd( aHlpPor, 'exportação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11023.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11023" + CRLF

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
@since  31/03/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.8 EFS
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
