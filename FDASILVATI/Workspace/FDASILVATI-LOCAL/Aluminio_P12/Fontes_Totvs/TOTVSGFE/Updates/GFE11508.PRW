#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11508 บ Autor ณ TOTVS Protheus     บ Data ณ  08/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11508   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GFE11508( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11508" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11508" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  08/06/2012 บฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11508", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de parโmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )
			
			GFEUMANATU("U_GFE11508")
			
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
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  08/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_PROPRI" , "X6_PYME" }


aAdd( aSX6, {'  ','MV_APRTAB','C','Indica se haverแ controle de aprova็ใo de tabela','Indica si habra control de aprobacion de tabla','Indicates if there is approval control of table of','de frete. 1=Sim; 2=Nใo','de flete. 1=Si; 2=No','freight. 1=Yes; 2=No','','','','S','S'} )
aAdd( aSX6, {'  ','MV_BASINS','N','Percentual sobre os rendimentos brutos que define','Porcentaje sobre los ingresos brutos que define','Percentage on gross yields that defines INSS','a base de cแlculo do INSS, parte aut๔nomo.','la base de calculo del INSS, parte autonomo.','calculation base, self-employed party.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_BASIRF','N','Percentual sobre os rendimentos brutos que define','Porcentaje sobre los ingresos brutos que define','Percentage on  gross yields that establish','a base de cแlculo do IRRF.','la base de calculo del IRRF.','IRRF calculation base.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CADERP','C','Informar a origem dos cadastros. 1=ERP; 2=SIGAGFE.','Informar el origen de los archivos.','Inform source of registration.','','El valor ๔S๖ indica que el origen de los archivos','๔S๖ value indicates registrations are originated','','sera en ERP. El valor "N" ind. que sera en FRT.','in ERP. Value "N" indicates FRT.','S','S'} )
aAdd( aSX6, {'  ','MV_CADFRO','C','Informar se integra GFE com Frotas. 1=Manuten็ใo F','Informar si integra GFE con Flotas','Enter integration between GFE and Fleets','rotas; 2=SIGAGFE.','El valor "S" indica q realiza integrac. con Flota','"Y" indicates integration with Fleet','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CADOMS','C','Cadastros de Veํculo, Tipo de Veํculo e Motorista','Archivo de Vehiculo, Tipo de Vehiculo y Conductor','Vehicle, type of vehicle and driver files','pelo SIGAOMS. 1=OMS; 2=SIGAGFE.','por el SIGAOMS.','by SIGAOMS.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALDEV','C','Indica se ้ permitido alterar o valor de frete de','Indica si se permite modificar el valor de flete','Indicates if you can change freight value of','cแlculo de devolu็ใo. 1=Permite Alterar; 2=Nใo Per',"del calculo de devolucion. 'S'-Si, 'N'-No.","return calculation. 'S'-Yes, 'N'-No.",'mite Alterar.','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALREN','C','Indica se ้ permitido alterar o valor do frete do','Indica si se permite modificar el valor del flete','Indicates if you can change freight value of','cแlculo de reentrega. 1=Permite Alterar; 2=Nใo Per',"de calculo de reentrega. 'S'-Si, 'N'-No.","redelivery calculation. 'S'-Yes, 'N'-No.",'mite Alterar.','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALSER','C','Indica se ้ permitido alterar o valor do frete do','Indica si se permite modificar el valor del flete','Indicates if you can change freight value of','cแlculo de servi็o. 1=Permite Alterar; 2=Nใo Permi',"del calculo de servicio. 'S'-Si, 'N'-No.","service calculation. 'S'-Yes, 'N'-No.",'te Alterar.','','','S','S'} )
aAdd( aSX6, {'  ','MV_CDCLFR','C','C๓digo da Classifica็ใo de Frete Padrใo usado na i','Codigo de Clasificacion de Flete Estandar usado en','Standard Freight Classification Code used in the','mporta็ใo de Documentos de Carga','importacion de Documentos de Carga','import of Cargo Documents','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFAGRUP','C','O agrupamento dos documentos de frete serแ conside','S=Indica que la agrupacion de docum. de flete','S=Indicates the group of freight documents will','rado na confer๊ncia de faturas. 1=Sim; 2=Nใo.','se considerara en la verif. de factura','be considered in invoice checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFCONPG','C','A data de vencimento ้ um crit้rio a ser considera','S=Indica que la cond. de pago es un criterio','S=Indicates the payment term is a criterion to be','do na confer๊ncia de faturas. 1=Sim; 2=Nใo.','que se considerara en la verif. de facturas.','considered in invoice checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFOFR1','C','CFOP aquisi็ใo servi็o de transporte estadual','CFOP adquisicion servicio transporte estatal','CFOP acquisition of state transport service','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFOFR2','C','CFOP aquisi็ใo servi็o de transporte interestadual','CFOP aduisicion servicio de transporte interestata','CFOP acquisition of interstate transport service','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFPCVAR','N','Varia็ใo positiva ou negativa, em percentual, que','Variac. positiva o negativa, en porcentaje, que','Positive or negative variation, in percentage, the','o valor da fatura pode sofrer sem ser bloqueada pe','el valor de la fact. puede sufrir sin que el sist.','invoice may have without being blocked','lo sistema.','lo bloquee.','by the system.','S','S'} )
aAdd( aSX6, {'  ','MV_CFVLFAT','C','O valor da fatura serแ considerado na confer๊ncia','S=Indica que el valor de la fact. se considerara','S=Indicates the invoice value will be considered','da fatura. 1=Sim; 2=Nใo.','en la verif. de la factura.','in invoice checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFVLVAR','N','Varia็ใo positiva ou negativa, em valor, que o val','Variac. positiva o negativa, en valor, que el va-','Negative or positive variance, in value, that','or da fatura pode sofrer sem ser bloqueada pelo si','lor de la factura puede sufrir sin que el sist.','invoice value may have without being blocked','stema.','lo bloquee.','by the system.','S','S'} )
aAdd( aSX6, {'  ','MV_CRIRAT','C','Indica o crit้rio de rateio dos valores nas situa็','Indica el criterio de prorr. de valores en situac.','Indicates apportionment criterion of values in','๕es onde se aplica: 1-Peso mercadoria, 2-Valor mer','donde se aplica: 1-Peso mercaderia, 2-Valor mer-','situations: 1-Goods weight; 2-Goods value,','cadoria, 3-Volume, 4-Quantidade.','caderia, 3-Volumen, 4-Cantidad.','3=Volume,4-Amount','S','S'} )
aAdd( aSX6, {'  ','MV_DCABE','C','Os valores detalhados do documento de frete devem','S=Indica que los valores detallados del doc. de','S=Indicates that detailed values of freight','ser considerados na confer๊ncia. 1=Sim; 2=Nใo.','flete deben considerarse en la verificacion.','document must be considered in checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DCNEG','C','Os valores dos documentos de frete menores calcula','S=Indica que los valores de los doc. de flete','S=Indicates that values of freight document','dos pelo sistema nใo serใo considerados como diver','menores que los valores calculados por el sist. no','smaller than values calculated by the system will','g๊ncia na confer๊ncia. 1=Aprovar; 2=Conferir.','se consideraran como divergencia en la verificac.','not be considered as divergence in checking.','S','S'} )
aAdd( aSX6, {'  ','MV_DCOUT','C','Os dados gerais do documento de frete devem ser co','S=Indica que datos general. del docum. de flete','S=Indicates that general data of freight document','nsiderados na confer๊ncia. 1=Sim; 2=Nใo.','deben considerarse en la verific.','must be considered in checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DCPERC','N','Representa qual o percentual mแximo de tolerโncia','Representa el porcentaje maximo de tolerancia','Represents maximum tolerance percentage','entre o valor calculado pelo sistema e o valor do','entre el valor calculado por el sistema y el valor','between value calculated by the system and value','documento de frete na confer๊ncia.','del documento de flete en la verif.','of freight document in checking.','S','S'} )
aAdd( aSX6, {'  ','MV_DCTOT','C','Os valores totais do documento de frete devem ser','S=Indica que los valores totales del docum. de','S=Indicates total values of document','considerados na confer๊ncia. 1=Sim; 2=Nใo.','flete deben considerarse en la verif.','of freight must be considered when checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DCVAL','N','Representa qual o valor mแximo de tolerโncia entre','Representa el valor maximo de tolerancia entre','Represents maximum tolerance value between value','o valor calculado pelo sistema e o valor do','el valor calculado por el sistema y el valor del','calculated by the system and value of','documento de frete na confer๊ncia','documento de flete en la verif.','freight document in checking.','S','S'} )
aAdd( aSX6, {'  ','MV_DEDINS','C','Indica se o INSS, parte aut๔nomo, serแ descontado','Indica si el INSS, parte autonomo, se descontara','Indicates whether INSS, self-employed party, will','da base de cแlculo do IRRF. 1=Descontar; 2=Manter.','de la base de calculo del IRRF. 1=Si;2=No','be discounted from IRRF calc. base. 1=Yes;2=No','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DEDSES','C','Indica se o SEST/SENAT serแ descontado da base de','Indica si el SEST/SENAT se descont. de la base de','Indicates whether SEST/SENAT will be discounted','cแlculo do IRRF. 1=Descontar;2=Manter.','calculo del IRRF. 1=Si;2=No','from IRRF calculation base. 1=Yes;2=No','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DRTLOG','C','Diret๓rio aonde os logs de cแlculos de frete e rat','Directorio donde logs cแlculos de flete y prorrat','Directory where freight and apportionment','eio contแbil sใo gravados.','contable se grabaran.','calculation logs are saved.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSDTAP','C','Data Integra็ใo Financeiro','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_DSDTRE','C','Data Integra็ใo Recebimento','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_DSEPRO','C','Esp้cie de Provisใo','Especie de Provision','Type of Estimation','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSESCO','C','Esp้cie do Contrato','Especie de Contrato','Type of contract','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSESCT','C','Valor da Esp้cie da Fatura Avulsa','Valor da Esp้cie da Fatura Avulsa','Valor da Esp้cie da Fatura Avulsa','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSESPF','C','Esp้cie de Tํtulo Fatura','Especie de Titulo Factura','Type of Bill Invoice','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSIACD','C','C๓digo Imposto INSS Aut๔nomo','Codigo Impuesto INSS Autonomo','Self employed INSS tax code.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSIACL','C','Classifica็ใo Imposto INSS Aut๔nomo','Clasificacion Impuesto INSS Autonomo','Self employed INSS tax classification.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSICCD','C','C๓digo Imposto ICMS Retido','Codigo Impuesto ICMS Retenido','Withheld ICMS tax Code','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSICCL','C','Classifica็ใo Imposto ICMS Retido','Clasificacion Impuesto ICMS Retenido','Withheld ICMS Tax Classification','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSINCD','C','C๓digo Imposto INSS Empresa','Codigo Impuesto INSS Empresa','Company INSS tax code.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSINCL','C','Classifica็ใo Imposto INSS Empresa','Classificacion Impuesto INSS Empresa','Company INSS tax classification.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSIRCD','C','C๓digo Imposto IRRF','Codigo Impuesto IRRF','IRRF tax code.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSISCD','C','C๓digo Imposto ISS Retido','Codigo mposto ISS Retenido','Withheld ISS Tax Code','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSISCL','C','Classifica็ใo Imposto ISS Retido','Clasificacion Impuesto ISS Retenido','Withheld ISS Tax Classification','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSOFDT','C','Informar o crit้rio para atribui็ใo da data de','Informar el criterio para atribuic. de la fecha de','Inform criterion to assign the date of fiscal','transa็ใo fiscal: 1 - Data de Entrada;','transacc. fiscal: 1 - Fecha de Entrada;','transaction: 1 - Inflow Date;','2 - Data Financeira; 3 - Data Informada','2 - Fecha Financiera; 3 - Fecha Informada','2 - Financial Date; 3 - Date Informed','S','S'} )
aAdd( aSX6, {'  ','MV_DSOFIT','C','Codigo do Item Fiscal para Integra็ใo com Datasul','Cod del Item Fiscal para Integrac. con Datasul','Fiscal Item Code for Integration with Datasul','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSSSCD','C','C๓digo Imposto SEST/SENAT','Codigo Impuesto SEST/SENAT','SEST/SENAT tax code.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DSSSCL','C','Classifica็ใo Imposto SEST/SENAT','Clasificacion Impuesto SEST/SENAT','SEST/SENAT tax classification.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_DTULFE','D','Data do ๚ltimo fechamento contแbil no Frete Embarc','Fecha del ultimo cierre contable en el Flete Embar','Date of last accounting closing in Shipper','ador','cador.','Freight.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_EAIPORT','C','','','','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_EAIURL','C','Informe a URL dos web services do TOTVS ESB','Informe la URL de los web services del TOTVS ESB','Indicate URL of web services of TOTVS ESB','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_ERPGFE','C','Indica o ERP que integra com o GFE','Indica el ERP que integra con el GFE','It indicates the ERP which integrates with GFE','(1-Datasul,2-Protheus,3-RM,4-Logix)','(1-Datasul,2-Protheus,3-RM,4-Logix)','(1-Datasul, 2-Protheus, 3-RM, 4-Logix).','','','','S','S'} )
aAdd( aSX6, {'  ','MV_ESCTAB','C','Indica o crit้rio para sele็ใo de tabelas: 1-Pelo','Indica el criterio para sel. de tablas: 1-Por el','Indicates criterion for selecting tables: 1-By','Usuแrio, 2-Menor valor de frete, 3-Menor prazo de','Usuario, 2-Menor valor de flete, 3-Menor plazo de','user, 2-Lowest freight value, 3-Smallest delivery','entrega.','entrega.','term.','S','S'} )
aAdd( aSX6, {'  ','MV_ESPDF1','C','Esp้cie do documento de frete que possui ICMS','Tipo de documento de flete que tiene ICMS','Type of freight document that has ICMS','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_ESPDF2','C','Esp้cie do documento de frete que possui ISS','Tipo de documento de flete que tiene ISS','Type of freight document that has ISS','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_GFEBI00','C','Arquivo de configura็ใo XML gerado pelo BI para a','','','exportacao dos cadastros.','','','','','','U',''} )
aAdd( aSX6, {'  ','MV_GFEBI01','C','Arquivo de configura็ใo XML gerado pelo BI para o','','','','Frete Embarcador','','','','','U',''} )
aAdd( aSX6, {'  ','MV_GFEBI02','C','Arquivo de configura็ใo XML gerado pelo BI para o','','','','Frete Embarcador','','','','','U',''} )
aAdd( aSX6, {'  ','MV_GFEBI03','C','Arquivo de configura็ใo XML gerado pelo BI para o','','','','Frete Embarcador','','','','','U',''} )
aAdd( aSX6, {'  ','MV_GFEI11','C','Integra็ใo Doc Carga','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI12','C','Integra็ใo Romaneio','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI13','C','Integra็ใo Doc. Frete Fiscal','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI14','C','Integra็ใo Doc. Frete Custo','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI15','C','Integra็ใo Pr้-fatura Financeiro','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI16','C','Integra็ใo Fatura Financeiro','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI17','C','Integra็ใo Contrato Financeiro','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI18','C','Integra็ใo Contrato Custo','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEI19','C','Integra็ใo Contrato RH','','','','','','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEPC','C','PIS/COFINS Frete','PIS/COFINS Frete','PIS/COFINS Frete','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_GFETAB1','C','Estrutura de Tabelas de Frete 1=Uma por Transporta','Estrutura de Tabelas de Frete','Estrutura de Tabelas de Frete','dor,2=Sem restri็ใo','1=Uma por Transportador,2=Sem restricao','1=Uma por Transportador,2=Sem restricao','','','','S',''} )
aAdd( aSX6, {'  ','MV_GFEVLDT','C','Informe qual o escopo de valida็ใo da reincid๊ncia','Informe qual o escopo de validacao da reincide','Informe qual o escopo de validacao da reincidencia',' de Documentos e Faturas de Frete por Emissor','de Documentos e Faturas de Frete por Emissor','de Documentos e Faturas de Frete por Emissor','','','','S',''} )
aAdd( aSX6, {'  ','MV_ISSBAPI','C','Indica se o valor calculado de ISS serแ adicionado','Indica si el valor calc. de ISS se agregara','Indicates whether ISS calculated value is added',' na base de cแlculo do PIS/COFINS. 1=Manter; 2=Re','en la base de calculo del PIS/COFINS. 1=Si. 2=No','to PIS/COFINS calculation base. 1=Yes. 2=No','tirar.','','','S','S'} )
aAdd( aSX6, {'  ','MV_MATREX','C','Valor para a matriz de tradu็ใo externa','','','','','','','','','U',''} )
aAdd( aSX6, {'  ','MV_MINIRF','N','Valor mํnimo de IRRF para desconto no contrato','Valor minimo de IRRF para descuento en el contrato','Minimum IRRF value for discount in Self-employed','com Autonomo.','con Autonomo.','contract.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_MOTCAN','C','Indica se o motivo para o cancelamento do agendame','Indica si el motivo para anulacion de la programac','Indicates if scheduling canceling reason','nto deve ser obrigatoriamente informado. 1=Obrigat','ion debe ser obligatoriamente informado. 1=SIM; 2=','must be informed. 1=YES;2=','๓rio; 2=Opcional.','No','No','S','S'} )
aAdd( aSX6, {'  ','MV_OBCOMP','C','Cแlculos de Fretes Complementares 1=Obrigat๓rio;','S=Calculos de Fletes Complementarion son Obligat','S=Complementary Freight Calculations are','2=Opcional.','orios','Compulsory','','','','S','S'} )
aAdd( aSX6, {'  ','MV_OBDEV','C','Cแlculos de Fretes de Devolu็ใo 1=Obrigat๓rio; 2=O','Calculo de Fletes de Devoluc. son Obligatorios','Return Freight Calculations are mandatory','pcional.','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_OBNENT','C','Cแlculos de Fretes Normais (de Entrega) 1=Obrigat๓','Calculo de Fletes Normales (de Entrega) son Obliga','Regular Freight Calculations (Delivery) are','rio; 2=Opcional.','torios.','Compulsory','','','','S','S'} )
aAdd( aSX6, {'  ','MV_OBREEN','C','Cแlculos de Fretes de Reentrega 1=Obrigat๓rio; 2=O','Calculo de Fletes de Reentrega son Obligatorios','Redeliver Freight Calculations are Compulsory','pcional.','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_OBSERV','C','Cแlculos de Fretes de Servi็o 1=Obrigat๓rio; 2=Opc','Calculo de Fletes de Servicio son Obligatorios','Service Freight Calculations are mandatory','ional.','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_PCCOFI','N','Percentual a ser aplicado sobre o valor do frete p','Porcent. que se aplicara sobre el valor del flete','Percentage to be applied on freight value for','ara obten็ใo do valor do COFINS.','p/ obtenc. del valor del COFINS.','obtantion of COFINS value.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_PCINAU','N','Percentual sobre a base de cแlculo de INSS, parte','Porcent. sobre la base de calculo de INSS, parte','Percentage on INSS calculation vase, self-employed','aut๔nomo, que define o valor de imposto a ser','autonomo, que define el valor de imp. que se','party, that defines tax value to be','recolhido dos contratos com aut๔nomos.','pagara de los contratos con autonomos.','paid regarding contracts with self-employed.','S','S'} )
aAdd( aSX6, {'  ','MV_PCINEM','N','Percentual sobre os rendimentos brutos que definir','Porcentaje sobre los ingresos brutos que defin.','Percentage on gross yields to define INSS value,','o  valor de INSS, parte empresa, a ser recolhido.','el  valor de INSS, parte empresa, por pagarse.','company party, to be paid.','Nใo deduz do contrato com o aut๔nomo.','No descuenta del contrato con el autonomo.','Does not retain from self-employed contract.','S','S'} )
aAdd( aSX6, {'  ','MV_PCPIS','N','Percentual a ser aplicado sobre o valor do frete p','Porcent. que se aplicara sobre el valor del frete','Percentage to be applied on freight value to','ara obten็ใo do valor do PIS.','p/obtencion del valor del PIS.','get PIS value.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_PCSEST','N','Percentual sobre os rendimentos brutos que','Porcent. sobre los ingresos brutos que','Percentage on gross yield to define SET/SENAT','definirใo o valor de SEST/SENAT a ser recolhido','definiran el valor de SEST/SENAT que se pagara','value to be paid in contracts','nos contratos com o aut๔nomo.','en los contratos con el autonomo.','with self-emplyed individual.','S','S'} )
aAdd( aSX6, {'  ','MV_PFENTR','C','Considera apenas pr้-faturas com documentos de car','S=Considera solo facturas previas con documentos','S=Only considers pre-invoices with documents','ga entregues. 1=Obrigat๓rio; 2=Opcional.','de carga que se entregaron.','of delivery cargo.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_PRITDF','C','C๓digo Item Registro de Entrada','Codigo Item Registro de Entrada','Inflow Record Item Code','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_TIPREG','C','1=Regionaliza็ใo de Terceiros: a regiใo ้ definida','1=Regionalizac. p/ terceros, cdo. la region es de-','1=Regionalization for third parties when the',' pelo Transportador. 2=Regionaliza็ใo Pr๓pria: a r','finida por el transportador. 2=Regionaliz. propia','region is defined by carrier. 2=Internal regional.','egiใo ้ definida pelo Embarcador.','cdo. la region se define por el embarcador.','when the region is defined by shipper.','S','S'} )
aAdd( aSX6, {'  ','MV_TPGERA','C','Indica o tipo de gera็ใo dos movimentos contแbeis.','Indica el tipo de gener. de movimientos contables.','Indicates type of accounting movement','1=Automแtica; 2=Sob Demanda.','1=On-line; 2=Batch','generation. 1=Online; 2=Batch.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP1','C','Info Origem Grupo Contแbil 1: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 1บ nivel','Type of accounting group of 1st level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP2','C','Info Origem Grupo Contแbil 2: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 2บ nivel','Type of accounting group of 2nd level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP3','C','Info Origem Grupo Contแbil 3: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 3บ nivel','Type of accounting group of 3rd level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP4','C','Info Origem Grupo Contแbil 4: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 4บ nivel','Type of accounting group of 4th level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP5','C','Info Origem Grupo Contแbil 5: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 5บ nivel','Type of accounting group of 5th level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP6','C','Info Origem Grupo Contแbil 6: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 6บ nivel','Type of accounting group of 6th level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPGRP7','C','Info Origem Grupo Contแbil 7: 1-Filial,2-Tipo Oper','Tipo de grupo contable de 7บ nivel','Type of accounting group of 7th level','3-Item, 4-Reg Coml,5-Grp Emit,6-S้rie,7-Clas Frete','3-Item, 4-Reg Coml,5-Grp Emit,6-Serie,7-Clas Flete','3-Item,4-Com. Area,5-Iss.Grp,6-Series,7-Frei. Clas','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tipo Calc, 9 a 13-Info Ctb1 a 5','8-Tp Calc,9 to 13-Acct Data1 to 5','S','S'} )
aAdd( aSX6, {'  ','MV_TPOPEMB','C','Tipo de Opera็ใo na sincroniza็ใo de Embarques na','Tipo de operacion en la sincroniz. de embarques en','Type of operation during synchronicity of','criacao do romaneio','creacion de embarque','shipment in packlist creation.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_UMPESO','C','Os valores do sistema relativos a peso, quando nใo','Los valores del sist. relat. a peso, cuando no','When system values referring to weight do not',' possuirem unidade de medida informada, serใo expr','tengan unidad de medida informada, se expre-','have unit of measurement informed, they will be','essos na unidade referenciada neste parametro.','saran en la unidad mencionada en este parametro.','specified in the unit defined in this parameter.','S','S'} )
aAdd( aSX6, {'  ','MV_VLMXRE','N','Valor mแximo de INSS, parte aut๔nomo, que pode ser','Valor maximo de INSS, parte autonomo, que puede','INSS maximum value, self-employed party, that can','retido do autonomo num periodo.','retenerse del autonomo en un periodo.','be withheld from self-empl individual in a period.','','','','S','S'} )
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
		cTexto += "Foi incluํdo o parโmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conte๚do [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
	Else
		lContinua := .T.
		lReclock  := .F.
		cTexto += "Foi alterado o parโmetro " + aSX6[nI][1] + aSX6[nI][2] + " de [" + ;
		AllTrim( SX6->X6_CONTEUD ) + "]" + " para [" + AllTrim( aSX6[nI][13] ) + "]" + CRLF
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

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  08/06/2012 บฑฑ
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
