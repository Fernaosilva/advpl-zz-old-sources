#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11I21
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  25/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11I21( cEmpAmb, cFilAmb )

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
				MsgStop( "Atualização Realizada.", "GFE11I21" )
				dbCloseAll()
			Else
				MsgStop( "Atualização não Realizada.", "GFE11I21" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualização Concluída." )
			Else
				Final( "Atualização não Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE11I21" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11I21" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  25/09/2013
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


			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )
			GFEUMANATU("U_GFE11I21")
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
@since  25/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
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
Local nTamC011  := TamSx3("GU3_CDEMIT")[1]
Local nTamC012  := TamSx3("GU3_CDEMIT")[1]
Local nTamC041  := TamSx3("GWU_CDTRP")[1]
Local nTamR034  := TamSx3("GU3_CDEMIT")[1]
Local nTamR051  := TamSx3("GW1_CDDEST")[1]
Local nTamR052  := TamSx3("GWN_CDTRP")[1]
Local nTamR053  := TamSx3("GW1_CDDEST")[1]
Local nTamR054  := TamSx3("GW1_CDDEST")[1]
Local nTamR058  := TamSx3("GU3_CDEMIT")[1]
Local nTamR058B := TamSx3("GW1_CDDEST")[1]
Local nTamR059 := TamSx3("GW1_CDDEST")[1]
Local nTamR085 := TamSx3("GWM_CDTRP")[1]
Local nTamR150 := TamSx3("GWN_CDTRP")[1]
Local nTamR151 := TamSx3("GWN_CDTRP")[1]
Local nTamR152 := TamSx3("GWN_CDTRP")[1]
Local nTamR153 := TamSx3("GWN_CDTRP")[1]
Local nTamR154 := TamSx3("GWN_CDTRP")[1]
Local nTamR253 := TamSx3("GWN_VPCDOP")[1]
Local nTamR253B := TamSx3("GWN_CDTRP")[1]


cTexto  += "Ínicio da Atualização " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

// Perguntas GFEC001
//
aAdd( aSX1, {'GFEC001','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC001','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC003
//
aAdd( aSX1, {'GFEC003','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC003','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC010
//
aAdd( aSX1, {'GFEC010','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC010','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC011
//
aAdd( aSX1, {'GFEC011','04','Transp de','Transp de','Transp de','MV_CH0','C',nTamC011,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )
aAdd( aSX1, {'GFEC011','05','Transp ate','Transp ate','Transp ate','MV_CH0','C',nTamC011,0,0,'G','','MV_PAR05','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFEC012
//
aAdd( aSX1, {'GFEC012','04','Transp de','Transp de','Transp de','MV_CH0','C',nTamC012,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )
aAdd( aSX1, {'GFEC012','05','Transp ate','Transp ate','Transp ate','MV_CH0','C',nTamC012,0,0,'G','','MV_PAR05','','','','ZZZZ','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFEC021
//
aAdd( aSX1, {'GFEC021','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC021','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC022
//
aAdd( aSX1, {'GFEC022','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC022','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC023
//
aAdd( aSX1, {'GFEC023','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC023','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC024
//
aAdd( aSX1, {'GFEC024','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC024','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFEC041
//
aAdd( aSX1, {'GFEC041','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC041','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFEC041','15','Transp de','Transp de','Transp de','MV_CH1','C',nTamC041,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFEC041','16','Transp ate','Transp ate','Transp ate','MV_CH1','C',nTamC041,0,0,'G','','MV_PAR16','','','','zz','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER034
//
aAdd( aSX1, {'GFER034','01','Filial de ?','¿De Sucursal ?','Branch From ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER034','02','Filial ate ?','¿A sucursal ?','Branch To ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER034','05','Transp de ?','¿De Transp ?','Transp. From ?','MV_CH0','C',nTamR034,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER034','06','Transp ate ?','¿A Transp ?','Transp. To ?','MV_CH0','C',nTamR034,0,0,'G','','MV_PAR06','','','','zz','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER051
//
aAdd( aSX1, {'GFER051','01','Filial de ?','¿De Sucursal ?','Branch From ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER051','02','Filial até ?','¿A Sucursal ?','Branch To ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER051','11','Destinatario de ?','','','MV_CH1','C',nTamR051,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )
aAdd( aSX1, {'GFER051','12','Destinatario ate ?','','','MV_CH1','C',nTamR051,0,0,'G','','MV_PAR12','','','','zz','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFER052
//
aAdd( aSX1, {'GFER052','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER052','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER052','10','Transp. Roman. de ?','','','MV_CH1','C',nTamR052,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER052','11','Transp. Roman. ate ?','','','MV_CH1','C',nTamR052,0,0,'G','','MV_PAR11','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER053
//
aAdd( aSX1, {'GFER053','01','Filial de ?','¿De Sucursal ?','Branch From ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER053','02','Filial até ?','¿A Sucursal ?','Branch To ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER053','11','Destinatario de ?','','','MV_CH1','C',nTamR053,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )
aAdd( aSX1, {'GFER053','12','Destinatario ate ?','','','MV_CH1','C',nTamR053,0,0,'G','','MV_PAR12','','','','zz','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFER054
//
aAdd( aSX1, {'GFER054','01','Filial de ?','¿De Sucursal ?','Branch From ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER054','02','Filial até ?','¿A Sucursal ?','Branch To ?','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER054','11','Destinatario de ?','','','MV_CH1','C',nTamR054,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )
aAdd( aSX1, {'GFER054','12','Destinatario ate ?','','','MV_CH1','C',nTamR054,0,0,'G','','MV_PAR12','','','','zz','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFER058
//
aAdd( aSX1, {'GFER058','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER058','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER058','10','Cod transp inicial','Cod transp inicial','Cod transp inicial','MV_CH1','C',nTamR058,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GU3GVA','','052','','@!',''} )
aAdd( aSX1, {'GFER058','11','Cod transp final','Cod transp final','Cod transp final','MV_CH1','C',nTamR058,0,0,'G','','MV_PAR11','','','','ZZZZZZZ','','','','','','','','','','','','','','','','','','','','','GU3GVA','','052','','@!',''} )
aAdd( aSX1, {'GFER058','18','Codigo destinatario','Codigo destinatario','Codigo destinatario','MV_CH1','C',nTamR058B,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','','','','','GU3','','052','','@!',''} )

// Perguntas GFER059
//
aAdd( aSX1, {'GFER059','01','Filial de','Filial de','Filial de','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER059','02','Filial ate','Filial ate','Filial ate','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER059','13','Codigo destinatario','Codigo destinatario','Codigo destinatario','MV_CH1','C',nTamR059,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','GU3GUC','','052','','@!',''} )

// Perguntas GFER083
//
aAdd( aSX1, {'GFER083','01','Filial Inicial','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER083','02','Fiial Final','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','zzzzzzzzzzzz','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFER084
//
aAdd( aSX1, {'GFER084','01','Filial Inicial','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER084','02','Filial Final','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFER085
//
aAdd( aSX1, {'GFER085','01','Filial Inicial','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER085','02','Filial Final','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER085','05','Transp. Oficial','','','MV_CH0','C',nTamR085,0,0,'G','','MV_PAR05','','','','101','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER085','06','Transp. Final','','','MV_CH0','C',nTamR085,0,0,'G','','MV_PAR06','','','','932','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER086
//
aAdd( aSX1, {'GFER086','01','Filial Inicial','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER086','02','Filial Final','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFER087
//
aAdd( aSX1, {'GFER087','01','Filial Inicial','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','01','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER087','02','Filial Final','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )

// Perguntas GFER150
//
aAdd( aSX1, {'GFER150','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER150','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER150','07','Transp. Roman. de ?','','','MV_CH0','C',nTamR150,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER150','08','Transp. Roman. ate ?','','','MV_CH0','C',nTamR150,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER151
//
aAdd( aSX1, {'GFER151','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER151','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER151','07','Transp. Roman. de ?','','','MV_CH0','C',nTamR151,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER151','08','Transp. Roman. ate ?','','','MV_CH0','C',nTamR151,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER152
//
aAdd( aSX1, {'GFER152','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER152','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER152','07','Transp. Roman. de ?','','','MV_CH0','C',nTamR152,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER152','08','Transp. Roman. ate ?','','','MV_CH0','C',nTamR152,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER153
//
aAdd( aSX1, {'GFER153','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER153','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER153','07','Transp. Roman. de ?','','','MV_CH0','C',nTamR153,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER153','08','Transp. Roman. ate ?','','','MV_CH0','C',nTamR153,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER154
//
aAdd( aSX1, {'GFER154','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER154','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER154','07','Transp. Roman. de ?','','','MV_CH0','C',nTamR154,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER154','08','Transp. Roman. ate ?','','','MV_CH0','C',nTamR154,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

// Perguntas GFER253
//
aAdd( aSX1, {'GFER253','01','Filial de ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER253','02','Filial ate ?','','','MV_CH0','C',Len(cFilAnt),0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','SM0','','033','','@!',''} )
aAdd( aSX1, {'GFER253','03','Cod Oper de ?','','','MV_CH0','C',nTamR253,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3FOR','','052','','@!',''} )
aAdd( aSX1, {'GFER253','04','Cod Oper ate ?','','','MV_CH0','C',nTamR253,0,0,'G','','MV_PAR04','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3FOR','','052','','@!',''} )
aAdd( aSX1, {'GFER253','05','Cod Transp de ?','','','MV_CH0','C',nTamR253B,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER253','06','Cod Transp ate ?','','','MV_CH0','C',nTamR253B,0,0,'G','','MV_PAR06','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )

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
@since  25/09/2013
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
