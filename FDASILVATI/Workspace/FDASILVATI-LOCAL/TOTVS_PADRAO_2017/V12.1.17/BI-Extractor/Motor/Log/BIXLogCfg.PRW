#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXLOG.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogCfg
Monta a tela de configuração do log. 

@author  Valdiney V GOMES
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Function BIXLogCfg()
	Local oDialog		:= Nil 
	Local oMail			:= Nil 
	Local oPeriod		:= Nil
	Local oRecord		:= Nil
	Local bOK  			:= {|| lSave := .T., oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	Local aConfig		:= {}
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local lAlert		:= BIXLogCfgGet( "CONFIG_ALERT"		, "L" 		)
	Local lEndAlert		:= BIXLogCfgGet( "CONFIG_FINISH"	, "L" 		)
	Local lCancelAlert	:= BIXLogCfgGet( "CONFIG_CANCEL"	, "L" 		)
	Local lDebug		:= BIXLogCfgGet( "CONFIG_DEBUG"		, "L" 		)
	Local cMail 		:= BIXLogCfgGet( "CONFIG_EMAIL"		, "C"		)
	Local nPeriodo		:= BIXLogCfgGet( "CONFIG_PERIOD"	, "N", 30	)
	Local nRecord		:= BIXLogCfgGet( "CONFIG_RECORD"	, "N", 200	)
	Local lSave			:= .F. 

	cMail := Padr( cMail, 255 )

	//-------------------------------------------------------------------
	// Monta a tela de configuração. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0027 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //Configurar
    	@ 000, 000 MSPANEL oPanel OF oDialog SIZE 000,000 
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		//-------------------------------------------------------------------
		// Campo alertar quando ouver erro na extração.
		//-------------------------------------------------------------------	
		@ 15,20 CHECKBOX lDebug PROMPT STR0081 PIXEL SIZE 400,10 OF oPanel	// "Habilitar o modo de debug ?"	
		
		//-------------------------------------------------------------------
		// Campo alertar quando ouver erro na extração.
		//-------------------------------------------------------------------	
		@ 35,20 CHECKBOX lAlert PROMPT STR0029 PIXEL SIZE 400,10 OF oPanel	// "Alertar sobre ocorrência de erro na extração de fatos e dimensões ?"

		//-------------------------------------------------------------------
		// Campo alertar quando uma extração for finalizada.
		//-------------------------------------------------------------------	
		@ 55,20 CHECKBOX lEndAlert PROMPT STR0074 PIXEL SIZE 400,10 OF oPanel // "Alertar no momento em que uma extração for finalizada ? "
		
		//-------------------------------------------------------------------
		// Campo alertar quando uma extração ficar obsoleta / Cancelada.
		//-------------------------------------------------------------------	
		@ 75,20 CHECKBOX lCancelAlert PROMPT STR0075 PIXEL SIZE 400,10 OF oPanel // "Alertar no momento em que uma extração for cancelada ?"
		
		//-------------------------------------------------------------------
		// Descrição do campo email.
		//-------------------------------------------------------------------
		@ 95,20 SAY STR0030 OF oPanel PIXEL //"Quem deve ser comunicado quando alguma das opções acima for contemplada ? Os emails devem ser separador por ponto e vírgula."
		
		//-------------------------------------------------------------------
		// Campo email.
		//-------------------------------------------------------------------
		@ 105,20 MSGET oMail VAR cMail SIZE 400,10 OF oPanel PIXEL PICTURE "@" 
		
		//-------------------------------------------------------------------
		// Descrição do campo de cancelamento de processo de extração.
		//-------------------------------------------------------------------
		@ 125,20 SAY STR0039 OF oPanel PIXEL // "Marcar como canceladas extrações não finalizadas em quantos dias?"
		
		//-------------------------------------------------------------------
		// Campo período.
		//-------------------------------------------------------------------
		oPeriod := tSpinBox():new(135, 20, oPanel, {|x| nPeriodo := x } , 35, 13)
		oPeriod:setRange(1, 30)
	   	oPeriod:setStep(1)
	   	oPeriod:setValue( nPeriodo )
	   	
	   	//-------------------------------------------------------------------
		// Descrição do campo de quantidade de registros que serão guardados na sessão de extrações.
		//-------------------------------------------------------------------
		@ 155,20 SAY STR0041 OF oPanel PIXEL // "Qual a quantidade de registros que deseja manter na sessão de extrações?"
		
		//-------------------------------------------------------------------
		// Campo Informar quantidade de registros que serão mantidos na sessão de extrações.
		//-------------------------------------------------------------------
		oRecord := tSpinBox():new(165, 20, oPanel, {|x| nRecord := x } , 35, 13)
		oRecord:setRange(1, 500)
	   	oRecord:setStep(1)
	   	oRecord:setValue( nRecord )
	ACTIVATE MSDIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.T., .F. )

	//-------------------------------------------------------------------
	// Identifica se deve gravar a configuração.
	//-------------------------------------------------------------------	
	If ( lSave )
		aAdd( aConfig, {"CONFIG_ALERT"	, lAlert 		} )
		aAdd( aConfig, {"CONFIG_FINISH"	, lEndAlert		} )
		aAdd( aConfig, {"CONFIG_CANCEL"	, lCancelAlert	} )	
		aAdd( aConfig, {"CONFIG_DEBUG"	, lDebug 		} )			
		aAdd( aConfig, {"CONFIG_EMAIL"	, cMail 		} )
		aAdd( aConfig, {"CONFIG_PERIOD"	, nPeriodo 		} )
		aAdd( aConfig, {"CONFIG_RECORD"	, nRecord 		} )	
			
		//-------------------------------------------------------------------
		// Grava as configurações.
		//-------------------------------------------------------------------		
		BIXLogCfgSet( aConfig )
		
		//-------------------------------------------------------------------
		// Realiza a limpeza do log de extração.
		//------------------------------------------------------------------- 
		BIXLogClear()
	EndIf 
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogCfgSet
Grava uma ou mais configurações. 

@param aConfig		Lista no formato {CONFIG, CONTENT}. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXLogCfgSet( aConfig )
	Local nConfig 	:= 0
	Local lConfig	:= .F. 
	
	Default aConfig := {}
	
	For nConfig := 1 To Len( aConfig )
		//-------------------------------------------------------------------
		// Identifica se é para incluir ou atualizar a configuração.
		//-------------------------------------------------------------------	
		lConfig := HY4->( DBSeek( aConfig[nConfig][1] ) )		
		
		//-------------------------------------------------------------------
		// Incluir ou atualizar a configuração.
		//-------------------------------------------------------------------	
		If( RecLock( "HY4", ! lConfig  ) )
			HY4->HY4_CONFIG	:= aConfig[nConfig][1]
			HY4->HY4_MEMO 	:= cBIStr( aConfig[nConfig][2] )
			HY4->( MsUnlock() )
		EndIf 
	Next aConfig
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogCfgGet
Retorna o conteúdo de uma configuração do log. 

@param cConfig		Identificador da configuração. 
@param cType		Tipo de retorno. 

@return xValue		Configuração convertida para o tipo informado. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogCfgGet( cConfig, cType, xDefault )
	Local xValue 		:= Nil 
	
	Default cConfig 	:= ""	
	Default cType 		:= ""
	Default xDefault	:= Nil 

	//-------------------------------------------------------------------
	// Retorna a configuração convertida para o tipo correto.
	//-------------------------------------------------------------------
	If ( HY4->( DBSeek( cConfig ) ) )	
		xValue := xBIConvTo( cType, HY4->HY4_MEMO )
	EndIf 
	
	//-------------------------------------------------------------------
	// Verifica se deve assumir o valor padrão.
	//-------------------------------------------------------------------	
	If ( xValue == Nil .And. ! ( xDefault == Nil ) )
		xValue := xBIConvTo( cType, xDefault )
	EndIf	
Return xValue