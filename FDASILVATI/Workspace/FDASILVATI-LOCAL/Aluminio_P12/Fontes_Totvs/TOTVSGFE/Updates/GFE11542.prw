#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11542 บ Autor ณ TOTVS Protheus     บ Data ณ  25/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11542   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11542( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11542", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11542" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11542" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  25/06/2012 บฑฑ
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
                        
			If !lMan .And. !GFEUMANCAD("U_GFE11542", @cTexto)  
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
                         
			GFEUMANATU("U_GFE11542")  
			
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
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  25/06/2012 บฑฑ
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
			 "X1_DEFSPA1", "X1_DEFENG1", "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", "X1_VAR03"  , ;
			 "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_VAR04"  , "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", ;
 			 "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", "X1_DEFENG5", "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , ;
			 "X1_HELP"   , "X1_PICTURE", "X1_IDFIL" }

//
// Perguntas GFEA040
//
aAdd( aSX1, {'GFEA040','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA040','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA040','03','Data Implantacao de ?','ฟDe Fecha Implantacion ?','From Deployment Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','04','Data Implantacao ate ?','ฟA Fecha Implantacion ?','To Deployment Day ?','MV_CH0','D',8,0,0,'S','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','05','Situacao ?','ฟSituacion ?','Status ?','MV_CH0','C',1,0,0,'C','','MV_PAR05','Todas','Todas','All','','Digitado','Digitado','Entered','','Liberado','Liberado','Released','','Bloqueado','Bloqueado','Blocked','','Cancelado','Anulado','Cancelled','','S','','','',''} )

//
// Perguntas GFEA055
//
aAdd( aSX1, {'GFEA055','01','Tipo de Geracao ?','ฟTipo de Generacion ?','Type of Generation ?','MV_CH0','C',1,0,1,'C','','MV_PAR01','Simulacao','Simulacion','Simulation','','Geracao','Generacion','Generation','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','02','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA055','03','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA055','04','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA055','05','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA055','06','Tipo Operacao de ?','ฟDe Tipo Operacion ?','From Type of Operation ?','MV_CH0','C',10,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA055','07','Tipo Operacao ate ?','ฟA Tipo Operacion ?','To Type of Operation ?','MV_CH0','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA055','08','Classific Frete de ?','ฟDe Clasific Flete ?','From Fleet Classif. ?','MV_CH0','C',4,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA055','09','Classific Frete ate ?','ฟA Clasific Flete ?','To Fleet Classifc. ?','MV_CH0','C',4,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA055','10','Data Calculo de ?','ฟDe Fecha Calculo ?','From Calculation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','11','Data Calculo ate ?','ฟA Fecha Calculo ?','To Calculation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','12','Data Limite Ent/Sai ?','ฟFecha Limite Ent/Sal ?','Inf/Out Limit Date ?','MV_CH1','D',9,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','13','Tipo Normal ?','ฟTipo Normal ?','Type Regular ?','MV_CH1','C',1,0,1,'C','','MV_PAR13','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','14','Tipo Compl Valor ?','ฟTipo Compl Valor ?','Tp Value Compl ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','15','Tipo Compl Imposto ?','ฟTipo Compl Impuesto ?','Type Tax Compl ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','16','Tipo Reentrega ?','ฟTipo Reentrega ?','Redeliver Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','17','Tipo Devolucao ?','ฟTipo Devolucion ?','Type of Return ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','18','Tipo Redespacho ?','ฟTipo Redespacho ?','Redispatch Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','19','Tipo Servico ?','ฟTipo Servicio ?','Type of Service ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA056
//
aAdd( aSX1, {'GFEA056','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA056','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA056','03','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA056','04','Transportador ate ?','ฟDe Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA056','05','Data de Geracao de ?','ฟDe Fecha de Generacion ?','From Generation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','06','Data de Geracao ate ?','ฟA Fecha de Generacion ?','To Generation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','07','Nr Pre-fatura de ?','ฟDe Nบ Factura Previa ?','Pre-Inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA056','08','Nr Pre-fatura ate ?','ฟA Nบ Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA056','09','Tipo Docto Carga de ?','ฟDe Tipo Docto Carga ?','Type Cargo Doc from ?','MV_CH0','C',5,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA056','10','Tipo Docto Carga ate ?','ฟA Tipo Docto Carga ?','Type Cargo Doc to ?','MV_CH1','C',5,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA056','11','Tipo Normal ?','ฟTipo Normal ?','Regular Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','12','Tipo Compl Valor ?','ฟTipo Compl Valor ?','Type Compl Value ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','13','Tipo Compl Imposto ?','ฟTipo Compl Impuesto ?','Tp Compl. Tax ?','MV_CH1','C',1,0,1,'C','','MV_PAR13','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','14','Tipo Reentrega ?','ฟTipo Reentrega ?','Redeliver Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','15','Tipo Devolucao ?','ฟTipo Devolucion ?','Return Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','16','Tipo Redespacho ?','ฟTipo Redespacho ?','Redispatch Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','17','Tipo Servico ?','ฟTipo Servicio ?','Type of Service ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','18','Pendentes ?','ฟPendientes ?','Pending ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','19','Enviadas ?','ฟEnviadas ?','Issued ?','MV_CH1','C',1,0,2,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','20','Confirmadas ?','ฟConfirmadas ?','Confirmed ?','MV_CH2','C',1,0,2,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','21','Vinculadas a Fatura ?','ฟVinculadas a Factura ?','Related to Invoice ?','MV_CH2','C',1,0,2,'C','','MV_PAR21','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','22','Canceladas ?','ฟAnuladas ?','Canceled ?','MV_CH2','C',1,0,2,'C','','MV_PAR22','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','23','Enviar por e-mail ?','ฟEnviar por e-mail ?','Issue by e-mail ?','MV_CH2','C',1,0,2,'C','','MV_PAR23','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA057
//
aAdd( aSX1, {'GFEA057','01','Filial de ?','ฟDe Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA057','02','Filial ate ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA057','03','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA057','04','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA057','05','Nr Pre-fatura de ?','ฟDe Nบ Factura Previa ?','Pre-inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA057','06','Nr Pre-fatura ate ?','ฟA Nบ Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA057','07','Considerar Pendentes ?','ฟConsiderar Pendientes ?','Consider Pendings ?','MV_CH0','C',1,0,2,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','08','Considerar Enviadas ?','ฟConsiderar Enviadas ?','Consider Sent ?','MV_CH0','C',1,0,1,'C','','MV_PAR08','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','09','Consid Confirmadas ?','ฟConsid Confirmadas ?','Confirmed Consd. ?','MV_CH0','C',1,0,2,'C','','MV_PAR09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA067
//
aAdd( aSX1, {'GFEA067','01','Filial de ?','ฟDe Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA067','02','Filial ate ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA067','03','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA067','04','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA067','05','Especie Docto de ?','ฟDe Especie Docto ?','Species Doc from ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','06','Especie Docto ate ?','ฟA Especie Docto ?','Doc Species to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','07','Serie de ?','ฟDe Serie ?','Series from ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','08','Serie ate ?','ฟA Serie ?','Series To ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','09','Nr Docto de ?','ฟDe Nบ Docto ?','Doc Number From ?','MV_CH0','C',16,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','10','Nr Docto ate ?','ฟA Nบ Docto ?','Doc Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','11','Data Entrada de ?','ฟDe Fecha Entrada ?','Inflow Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','12','Data Entrada ate ?','ฟA Fecha Entrada ?','Inflow Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','13','Nr Fatura de ?','ฟDe Nบ Factura ?','Invoice Number From ?','MV_CH1','C',16,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','14','Nr Fatura ate ?','ฟA Nบ Factura ?','Invoice Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','15','Data Emissao de ?','ฟDe Fecha Emision ?','Issue Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','16','Data Emissao ate ?','ฟA Fecha Emision ?','Issue Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','17','Data Transacao ?','ฟFecha Transaccion ?','Transaction Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','18','Tipo de Integracao ?','ฟTipo de Integracion ?','Type of Integration ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Fiscal','Fiscal','Tax','','Aprop Despesa','Atrib. Gasto','Exp. Appropria.','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','19','Acao ?','ฟAccion ?','Action ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA070
//
aAdd( aSX1, {'GFEA070','01','Filial de ?','ฟDe Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA070','02','Filial ate ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA070','03','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA070','04','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA070','05','Nr Fatura de ?','ฟDe Nบ Factura ?','Invoice number from ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','06','Nr Fatura ate ?','ฟA Nบ Factura ?','Invoice number to ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','07','Serie de ?','ฟDe Serie ?','Series from ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','08','Serie ate ?','ฟA Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','09','Data Emissao de ?','ฟDe Fecha Emision ?','Issue date from ?','MV_CH0','C',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','10','Data Emissao ate ?','ฟA Fecha Emision ?','Issue date to ?','MV_CH1','C',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','11','Nao-enviados ?','ฟNo enviados ?','Not-submitted ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','12','Rejeitados ?','ฟRechazados ?','Rejected ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA094
//
aAdd( aSX1, {'GFEA094','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA094','02','At้ a Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA094','03','Da Data Referencia ?','ฟDe Fecha Referencia ?','From Reference Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','04','Ate Data Referencia ?','ฟA Fecha Referencia ?','To Reference Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','05','Todos Transport. ?','ฟTodos Transport. ?','All Carriers ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','06','Codigo Transportador ?','ฟCodigo Transportador ?','Carrier Code ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA094','07','Considerar Calculos ?','ฟConsiderar Calculos ?','Consider calculations ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Todos','Todos','All','','C/ DC sem saida','C/ DC sin salid','W DC w/o exit','','Frete realizado','Flete realizado','Freight Perf','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','08','Data de Estorno ?','ฟFecha de Reversion ?','Return Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA096
//
aAdd( aSX1, {'GFEA096','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA096','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA096','03','Data de ?','ฟDe Fecha ?','From Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','04','Data ate ?','ฟA Fecha ?','To Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','05','Resumir por conta ?','ฟResumir por cuenta ?','Sum by account ?','MV_CH0','C',1,0,2,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','06','Referencia por ?','ฟReferencia por ?','Reperence per ?','MV_CH0','C',1,0,1,'C','','MV_PAR06','Periodo','Periodo','Period','','Dia','Dia','Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','07','Considerar Provisoes ?','ฟConsiderar Provisiones ?','Consider Provisions ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','08','Acao ?','ฟAccion ?','Action ?','MV_CH0','C',1,0,1,'C','','MV_PAR08','Enviar Lotes','Enviar Lotes','Send Lots','','Reenviar Lotes','Reenviar Lotes','Resend Lots','','Eliminar Lotes','Eliminar Lotes','Exclude Lots','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','09','Cod Lote de ?','ฟDe Cod.Lote ?','Lot Code From ?','MV_CH0','C',12,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GXE086','S','','','@!',''} )
aAdd( aSX1, {'GFEA096','10','Cod Lote at้ ?','ฟA Cod.Lote ?','Lot Code to ?','MV_CH0','C',12,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GXE086','S','','','@!',''} )

//
// Perguntas GFEA097
//
aAdd( aSX1, {'GFEA097','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA097','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA097','03','Transportador De ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA097','04','Transportador Ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA097','05','Nr Fatura De ?','ฟDe Nบ Factura ?','From Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','06','Nr Fatura Ate ?','ฟA Nบ Factura ?','To Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','07','Serie De ?','ฟDe Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','08','Serie Ate ?','ฟA Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','09','Data Emissao De ?','ฟDe Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','10','Data Emissao Ate ?','ฟA Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','11','Acao ?','Acao ?','Acao ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','12','Data de transacao ?','ฟFecha de transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA098
//
aAdd( aSX1, {'GFEA098','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA098','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA098','03','Proprietario De ?','ฟDe Propietario ?','From Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA098','04','Proprietario Ate ?','ฟA Propietario ?','To Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA098','05','Nr Contrato De ?','ฟDe Nบ Contrato ?','From Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','06','Nr Contrato Ate ?','ฟA Nบ Contrato ?','To Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','07','Data Emissao De ?','ฟDe Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','08','Data Emissao Ate ?','ฟA Fecha Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','09','Acao ?','Acao ?','Acao ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','10','Data de Transacao ?','ฟFecha de Transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','11','Tipo de Integra็ใo ?','ฟTipo de Integracion ?','Integration Type ?','MV_CH1','C',1,0,0,'C','','MV_PAR11','Financeiro','Financ.','Financial','','RH','RR.HH.','HR','','Aprop Despesas','Atrib. Gastos','Expense Aprop','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA110
//
aAdd( aSX1, {'GFEA110','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','02','Filia ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','03','Nr Docto de ?','ฟDe Nบ Docto ?','From Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','04','Nr Docto ate ?','ฟA Nบ Docto ?','To Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','05','Dt Saida de ?','ฟDe Fch Salida ?','From Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','06','Dt Saida ate ?','ฟA Fecha Salida ?','To Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','07','Dt Emissao de ?','ฟDe Fch Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','08','Dt Emissao ate ?','ฟA Fch Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','09','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','10','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','11','Somente Embarcados ?','ฟSolamente Embarcados ?','Only Shipped ?','MV_CH1','C',1,0,2,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','12','Romaneio de ?','ฟDe Lista de Embarque ?','Tally from ?','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','13','Romaneio ate ?','ฟA Lista de Embarque ?','Tally to ?','MV_CH1','C',10,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','14','Enviar sem Dt Saida ?','ฟEnviar sin Fch Salida ?','Send w/o Exit Date ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','15','Enviar Itens ?','ฟEnviar Items ?','Send items ?','MV_CH1','C',1,0,2,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','16','Reenviar documentos ?','ฟReenviar documentos ?','Resend documents ?','MV_CH1','C',1,0,2,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','17','Saํda ?','ฟSalida ?','Outflow ?','MV_CH1','C',1,0,2,'C','','MV_PAR17','Arquivo','Archivo','File','','Diret๓rio','Directorio','Directory','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','18','Destino ?','ฟDestino ?','Destination ?','MV_CH1','C',50,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA111
//
aAdd( aSX1, {'GFEA111','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA111','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA111','03','Nr. Pre-Fatura de ?','ฟDe Nบ Factura Previa ?','Pre-inv number from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','04','Nr. Pre-Fatura ate ?','ฟA Nบ Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','05','Manter Data Corrente ?','ฟMantener Fecha Corriente ?','Keep Current Date ?','MV_CH0','C',1,0,2,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','06','Data de Criacao de ?','ฟDe Fecha de Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','07','Data de Criacao ate ?','ฟA Fecha de Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','08','Data Vencimento de ?','ฟDe Fecha Vencimiento ?','From Due Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','09','Data Vencimento ate ?','ฟA Fecha Vencimiento ?','To Due Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','10','Data Limite de ?','ฟDe Fecha Limite ?','From Limit Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','11','Data Limite ate ?','ฟA Fecha Limite ?','To Limit Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','12','Dt Cancelamento de ?','ฟDe Fecha Anulacion ?','From Cancellation Dt. ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','13','Dt Cancelamento ate ?','ฟA Fecha Anulacion ?','To Cancellation Dt. ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','14','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA111','15','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA111','16','Criadas ?','ฟCreadas ?','Created ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','17','Enviadas ?','ฟEnviadas ?','Sent ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','18','Aprovadas ?','ฟAprobadas ?','Approved ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','19','Canceladas ?','ฟAnuladas ?','Cancelled ?','MV_CH1','C',1,0,2,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','20','Reenviar PreFaturas ?','ฟReenviar Facturas Previas ?','Resend Pre-Inv ?','MV_CH1','C',1,0,2,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','21','Saida ?','ฟSalida ?','Outflow ?','MV_CH1','C',1,0,2,'C','','MV_PAR21','Arquivo','Archivo','File','','Diretorio','Directorio','Directory','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','22','Destino ?','ฟDestino ?','Destination ?','MV_CH1','C',50,0,0,'G','','MV_PAR22','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA116
//
aAdd( aSX1, {'GFEA116','01','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA116','02','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA116','03','Filial das Faturas ?','ฟSucursal de Facturas ?','Invoice Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA116','04','Diretorio Importacao ?','ฟDirectorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','05','Diretorio Backup OK ?','ฟDirectorio Backup OK ?','OK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','06','Diretorio Backup NOK ?','ฟDirectorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA117
//
aAdd( aSX1, {'GFEA117','01','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA117','02','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA117','03','Filial Ocorrencias ?','ฟSucursal de Ocurrencias ?','Occurrence Branch ?','MV_CH0','C',2,0,0,'G','GFEA117VLF(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA117','04','Diretorio Importacao ?','ฟDirectorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','05','Diretorio Backup ?','ฟDirectorio Backup ?','Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','06','Diretorio Backup NOK ?','ฟDirectorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEC050
//
aAdd( aSX1, {'GFEC050','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEC050','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEC050','03','Situacao ?','ฟSituacion ?','Status ?','MV_CH0','C',1,0,0,'C','','MV_PAR03','Digitado','Digitado','Entered','','Impresso','Impreso','Printed','','Liberado','Liberado','Released','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','04','Data Criacao de ?','ฟDe Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','05','Data Criacao ate ?','ฟA Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','06','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEC050','07','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )

//
// Perguntas GFEC055
//
aAdd( aSX1, {'GFEC055','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEC055','02','FIlial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEC055','03','SItuacao ?','ฟSItuacion ?','Status ?','MV_CH0','C',1,0,5,'C','','MV_PAR03','Pendente','Pendiente','Pending','','Enviada','Enviada','Sent','','Confirmada','Confirmada','Confirmed','','Cancelada','Anulada','Cancelled','','Todas','Todas','All','','S','','','',''} )
aAdd( aSX1, {'GFEC055','04','Data de Criacao de ?','ฟDe Fecha de Creacion ?','From Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','05','Data de Criacao ate ?','ฟA Fecha de Creacion ?','To Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','06','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEC055','07','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )

//
// Perguntas GFER040
//
aAdd( aSX1, {'GFER040','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER040','02','Filial at้ ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER040','03','Emissor de ?','ฟDe Emisor ?','Issuer from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3','S','052','','',''} )
aAdd( aSX1, {'GFER040','04','Emissor at้ ?','ฟA Emisor ?','Issuer to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3','S','052','','',''} )
aAdd( aSX1, {'GFER040','05','Serie de ?','ฟDe Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','06','S้rie at้ ?','ฟA Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','07','Nr Documento de ?','ฟDe Nบ Documento ?','Doc Number from ?','MV_CH0','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','08','Nr Documento at้ ?','ฟA Nr Documento ?','Document No. to ?','MV_CH0','C',10,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','09','Data Emissใo de ?','ฟDe Fecha Emision ?','Issue Date from ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','10','Data Emissใo at้ ?','ฟA Fecha Emision ?','Issue Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','11','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH1','C',14,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER040','12','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER040','13','Data de Saํda de ?','ฟDe Fecha de Salida ?','Outflow Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','14','Data de Saํda at้ ?','ฟA Fecha de Salida ?','Outflow Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','15','Data de Entrega de ?','ฟDe Fecha de Entrega ?','Delivery Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','16','Data de Entrega at้ ?','ฟA Fecha de Entrega ?','Delivery Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','17','Classif Frete de ?','ฟDe Clasif Flete ?','From Fleet Classif. ?','MV_CH1','C',5,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER040','18','Classif Frete at้ ?','ฟA Clasif. Flete ?','Freight Class. to ?','MV_CH1','C',5,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER040','19','Digitado ?','ฟDigitado ?','Entered ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','20','Bloqueado ?','ฟBloqueado ?','Blocked ?','MV_CH2','C',1,0,1,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','21','Pendente ?','ฟPendiente ?','Pending ?','MV_CH2','C',1,0,1,'C','','MV_PAR21','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','22','Embarcado ?','ฟEmbarcado ?','Shipped ?','MV_CH2','C',1,0,1,'C','','MV_PAR22','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','23','Entregue ?','ฟEntregado ?','Delivered ?','MV_CH2','C',1,0,1,'C','','MV_PAR23','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','24','Retornado ?','ฟRetornado ?','Returned ?','MV_CH2','C',1,0,1,'C','','MV_PAR24','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','25','Cancelado ?','ฟAnulado ?','Cancelled ?','MV_CH2','C',1,0,1,'C','','MV_PAR25','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','26','Item de ?','ฟDe Item ?','From Item ?','MV_CH2','C',16,0,0,'G','','MV_PAR26','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','27','Item at้ ?','ฟA Item ?','Item to ?','MV_CH2','C',16,0,0,'G','','MV_PAR27','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','28','Nr Cidade de ?','ฟDe Nบ Ciudad ?','City nmb from ?','MV_CH2','C',7,0,0,'G','','MV_PAR28','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFER040','29','Nr Cidade at้ ?','ฟA Nr Ciudad ?','City No. to ?','MV_CH2','C',7,0,0,'G','','MV_PAR29','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFER040','30','UF de ?','ฟDe UF ?','From State ?','MV_CH3','C',2,0,0,'G','','MV_PAR30','','','','','','','','','','','','','','','','','','','','12','S','','','',''} )
aAdd( aSX1, {'GFER040','31','UF at้ ?','ฟA UF ?','State to ?','MV_CH3','C',2,0,0,'G','','MV_PAR31','','','','','','','','','','','','','','','','','','','','12','S','','','',''} )

//
// Perguntas GFER050
//
aAdd( aSX1, {'GFER050','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER050','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER050','03','Numero Romaneio de ?','ฟDe Numero Lista de Embarque ?','Tally nymber from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','04','Numero Romaneio ate ?','ฟA Numero Lista de Embarque ?','Tally number to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','05','Situacao ?','ฟSituacion ?','Status ?','MV_CH0','C',1,0,4,'C','','MV_PAR05','Digitado','Digitado','Typed','','Impresso','Impreso','Printing','','Liberado','Liberado','Released','','Qualquer','Cualquier','Any','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','06','Calculado ?','ฟCalculado ?','Calculated ?','MV_CH0','C',1,0,3,'C','','MV_PAR06','Sim','Si','Yes','','Nao','No','No','','Indiferente','Indiferente','Indifferent','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','07','Data Criacao de ?','ฟDe Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','08','Data Criacao ate ?','ฟA Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','09','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER050','10','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER050','11','Tipo de Operacao de ?','ฟDe Tipo de Operacion ?','From Type of Operation ?','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER050','12','Tipo de Operacao ate ?','ฟA Tipo de Operacion ?','To Type of Operation ?','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER050','13','Data de Saida de ?','ฟDe Fecha de Salida ?','From Outflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','14','Data de Saida ate ?','ฟA Fecha de Salida ?','To Outflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','15','Classific Frete de ?','ฟDe Clasific Flete ?','From Fleet Classif. ?','MV_CH1','C',4,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER050','16','Classific Frete ate ?','ฟA Clasific Flete ?','To Fleet Classif. ?','MV_CH1','C',4,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER050','17','Tipo Veiculo de ?','ฟDe Tipo Vehiculo ?','From Type of Vehicle ?','MV_CH1','C',10,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','GV3','S','','','',''} )
aAdd( aSX1, {'GFER050','18','Tipo Veiculo ate ?','ฟA Tipo Vehiculo ?','To Type of Vehicle ?','MV_CH1','C',10,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','GV3','S','','','',''} )

//
// Perguntas GFER055
//
aAdd( aSX1, {'GFER055','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER055','02','Filial ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER055','03','Nr Pre-fatura de ?','ฟDe Nบ Factura Previa ?','Pre inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','04','Nr Pre-fatura ate ?','ฟA Nบ Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','05','Situacao ?','ฟSituacion ?','Status ?','MV_CH0','C',1,0,5,'C','','MV_PAR05','Pendente','Pendiente','Pending','','Enviada','Enviada','Sent','','Confirmada','Confirmada','Confirmed','','Cancelada','Anulada','Cancelled','','Todas','Todas','All','','S','','','',''} )
aAdd( aSX1, {'GFER055','06','Data de Criacao de ?','ฟDe Fecha de Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','07','Data de Criacao ate ?','ฟA Fecha de Creacion ?','To Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','08','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER055','09','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER055','10','Data de Envio de ?','ฟDe Fecha de Envio ?','From Sending Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','11','Data de Envio ate ?','ฟA Fecha de Envio ?','To Sending Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','12','Data de Vencto de ?','ฟDe Fecha de Vencto ?','From Due Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','13','Data de Vencto ate ?','ฟA Fecha de Vencto ?','To Due Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER070
//
aAdd( aSX1, {'GFER070','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER070','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER070','03','Serie De ?','ฟDe Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','04','Serie Ate ?','ฟA Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','05','Fatura De ?','ฟDe Factura ?','From Invoice ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','06','Fatura Ate ?','ฟA Factura ?','To Invoice ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','07','Emissor De ?','ฟDe Emisor ?','From Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER070','08','Emissor Ate ?','ฟA Emisor ?','To Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFER070','09','Data Emissao De ?','ฟDe Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','10','Data Emissao Ate ?','ฟA Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR10>=MV_PAR09)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','11','Data Entrada De ?','ฟDe Fecha Entrada ?','From Inflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','12','Data Entrada Ate ?','ฟA Fecha Entrada ?','To Inflow Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR12>=MV_PAR11)','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','13','Situacao ?','ฟSituacion ?','Status ?','MV_CH1','C',1,0,5,'C','','MV_PAR13','Recebida','Recibida','Received','','Bloqueada','Bloqueada','Blocked','','Aprov. Sistema','Aprob. Sistema','System Approv.','','Aprov. Usuario','Aprob. Usuario','User Approv.','','Todos','Todos','All','','S','','','',''} )

//
// Perguntas GFER090
//
aAdd( aSX1, {'GFER090','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER090','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER090','03','Da Data Movimento ?','ฟDe Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','04','Ate Data Movimento ?','ฟA Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','05','Da Conta Contabil ?','ฟDe Cuenta Contable ?','From Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER090','06','Ate Conta Contabil ?','ฟA Cuenta Contable ?','To Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER090','07','Situacao Envio ERP ?','ฟSituacion Envio ERP ?','Status ERP Submission ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Enviados','Enviados','Submitted','','Nao Enviados','No Enviados','Not Submitted','','Todos','Todos','All','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER091
//
aAdd( aSX1, {'GFER091','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER091','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER091','03','Da Data Movimento ?','ฟDe Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','04','Ate Data Movimento ?','ฟA Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','05','Da Conta Contabil ?','ฟDe Cuenta Contable ?','From Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER091','06','Ate Conta Contabil ?','ฟA Cuenta Contable ?','To Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER091','07','Do Centro de Custo ?','ฟDe Centro de Costo ?','From Cost Center ?','MV_CH0','C',20,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GUHCD','S','','','',''} )
aAdd( aSX1, {'GFER091','08','At้ Centro de Custo ?','ฟA Centro de Costo ?','To Cost Center ?','MV_CH0','C',20,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GUHCD','S','','','',''} )
aAdd( aSX1, {'GFER091','09','Modo de Impressao ?','ฟModo de Impresion ?','Printing Mode ?','MV_CH0','C',1,0,2,'C','','MV_PAR09','Resumido','Resumido','Summarized','','Detalhado','Detallado','Detailed','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','10','Situacao Envio ERP ?','ฟSituacion Envio ERP ?','Status ERP Submission ?','MV_CH0','C',1,0,2,'C','','MV_PAR10','Todos','Todos','All','','Nao Enviados','No Enviados','Not Submitted','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER092
//
aAdd( aSX1, {'GFER092','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER092','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER092','03','Da Data Movimento ?','ฟDe Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','04','Ate Data Movimento ?','ฟA Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','05','Todos Transport. ?','ฟTodos Transport. ?','All carriers ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','06','Codigo Transportador ?','ฟCodigo Transportador ?','Carrier Code ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )

//
// Perguntas GFER093
//
aAdd( aSX1, {'GFER093','01','Da Filial ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER093','02','Ate Filial ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFER093','03','Da Data Movimento ?','ฟDe Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','04','Ata Data Movimento ?','ฟA Fecha Movimiento ?','To Mov Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','05','Listar Provisao ?','ฟListar Provision ?','Provision List ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','06','Apenas calc s/ prov ?','ฟSolo calc s/ prov ?','Only calc w/o prov ?','MV_CH0','C',1,0,2,'C','','MV_PAR06','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','07','Apenas calc s/ cont ?','ฟSolo calc s/ cont ?','Only calc. w/o accn ?','MV_CH0','C',1,0,2,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','08','Apenas prov s/ rom ?','ฟSolo prov s/ lista embarq. ?','Only prov w/o tally ?','MV_CH0','C',1,0,2,'C','','MV_PAR08','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','09','Listar Realizacao ?','ฟListar Realizacion ?','List Executions ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','10','Apenas fat c/ dif ?','ฟSolo fact c/ dif. ?','Only inv w dif ?','MV_CH1','C',1,0,2,'C','','MV_PAR10','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','11','Lista docto frete ?','ฟLista docto flete ?','List freight doc ?','MV_CH1','C',1,0,2,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','12','Apenas docto s/ mov ?','ฟSolo docto s/ mov ?','Only doc w/o mov ?','MV_CH1','C',1,0,2,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  25/06/2012 บฑฑ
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
