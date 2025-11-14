#INCLUDE "BIXDEFS.CH"
#INCLUDe "BIXAGENT.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtlAgent
Rotina responsável por verificar se deve ou não iniciar o AGENT no protheus.
Ela também verifica se há licença disponível.

@param cEmpAnt 	Empresa utilizada.
@param cFilAnt 	Filial utilizada.
@param lRunDirect Verifica se é para rodar direto.

@author  Helio Leal
@version P12 
@since   16/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCtlAgent( cEmpAnt, cFilAnt, lRunDirect )
	Default lRunDirect := .F.

	//-------------------------------------------------------------------
	// Verifica licença disponivel e se Agent TSA está configurado.
	//-------------------------------------------------------------------
	If BIXIsTSA( cEmpAnt )
		//-------------------------------------------------------------------
		// Efetua LOCK do processo do AGENT. ou seja, thread será executada uma só vez.
		//-------------------------------------------------------------------
		If LockByName("BIXCtlAgent",.F.,.F.,.T.)
			BIXChkHJK( cEmpAnt, cFilAnt, lRunDirect )
		EndIf
	Else
		BIXSysOut( "BIXCtlAgent", STR0001, ERROR ) // "Não existe licença disponível para TOTVS SMART ANALYTICS"
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChkHJK
Rotina responsável por verificar o status da tabela HJK para o TSA.
Quando o status da HJK estiver como OK o processo do Agent irá começar.

@param cEmpAnt 	Empresa utilizada.
@param cFilAnt 	Filial utilizada.
@param lRunDirect Verifica se é para rodar direto.

@author  Helio Leal
@version P12 
@since   02/09/2015
/*/
//-------------------------------------------------------------------
Function BIXChkHJK( cEmpAnt, cFilAnt, lRunDirect )
	Local cStatus := PARM_STATUS_RUNNING
	Local cAgent	:= AGENT_INITIALIZED
	Local lOk		:= .F.

	Default lRunDirect := .F.

	//-------------------------------------------------------------------
	// Prepara o ambiente para execução do Agent.
	//-------------------------------------------------------------------
	RpcSetType( 3 )
 	RpcSetEnv( cEmpAnt, cFilAnt )

	//-------------------------------------------------------------------
	// Conecta na Fluig Smart Area.
	//-------------------------------------------------------------------
	If ! ( BIXBELinkFSD() == 0 )
		BIXSaveParam( AGENT_PARAMETRO, cAgent )
		BIXBEUnlinkFSD()
	EndIf

	BIXSysOut("BIXChkHJK", "Smart Analytics - " + STR0002, INFO) // INICIADO

	If !lRunDirect
		//-------------------------------------------------------------------
		// Verifica o Status da HJK e segura a Thread até que o status da extração esteja como ok.
		//-------------------------------------------------------------------
		While cAgent == AGENT_INITIALIZED .Or. cStatus == PARM_STATUS_RUNNING
			//-------------------------------------------------------------------
			// Verifica se é para começar a verificar a HJK.
			//-------------------------------------------------------------------
			If cAgent == AGENT_LISTENING .Or. cStatus == PARM_STATUS_OK
				cStatus := AllTrim( BIXLoadParam(PARM_STATUS)[3] )
			Else
				cAgent := AllTrim( BIXLoadParam(AGENT_PARAMETRO)[3] )
			EndIf
			//-------------------------------------------------------------------
			// Aguarda Alguns segundos para a próxima iteração.
			//-------------------------------------------------------------------
			Sleep( AGENT_ESPERA * 1000 )
		EndDo
	EndIf

	//-------------------------------------------------------------------
	// Inicia Agent na tabela de LOG de extração.
	//-------------------------------------------------------------------  
   BIXLogAdd( EXT_ST_RUNNING,,,,,,, AGENT_TIPO )

	If cStatus == PARM_STATUS_ERROR
		BIXSysOut( "BIXChkHJK", "Smart Analytics - " + STR0003, ERROR ) // não será executado, a Extração foi finalizada com erro.

		//-------------------------------------------------------------------
		// Coloca o registro do processo Agent como erro no LOG de extração.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_ERROR,,,,,,, AGENT_TIPO  )
	Else
		//-------------------------------------------------------------------
		// Coloca STATUS do agent como RUNNNING (rodando).
		//-------------------------------------------------------------------
		BIXSaveParam( AGENT_PARAMETRO, AGENT_RUNNING )
		BIXSysOut("BIXChkHJK", "Smart Analytics - " + STR0004, INFO) // INICIANDO PROCESSO

		//-------------------------------------------------------------------
		// Geração, compressaão e envio dos CSVS.
		//-------------------------------------------------------------------
		lOk := BIXCSVProc()
		//-------------------------------------------------------------------
		// Execução do ETL no GoodData.
		//-------------------------------------------------------------------
		If lOk
			lOk := BIXRunETL()
		EndIf
		//-------------------------------------------------------------------
		// Coloca o registro do processo Agent como terminado no LOG de extração.
		//-------------------------------------------------------------------
		If lOk
			BIXLogAdd( EXT_ST_FINISH,,,,,,, AGENT_TIPO  )
		Else
			BIXLogAdd( EXT_ST_ERROR,,,,,,, AGENT_TIPO  )
		EndIf
	EndIf
	//-------------------------------------------------------------------
	// Loga o final do processo.
	//-------------------------------------------------------------------
	BIXSysOut("BIXChkHJK", "Smart Analytics - " + STR0005, INFO) // PROCESSO FINALIZADO
	//-------------------------------------------------------------------
	// Coloca STATUS do agent como parado.
	//-------------------------------------------------------------------
	BIXSaveParam( AGENT_PARAMETRO, AGENT_STOPPED )

	//-------------------------------------------------------------------
	// Libera LOCK da Rotina do Agent.
	//-------------------------------------------------------------------
	UnLockByName("BIXCtlAgent",.F.,.F.,.T.)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIsTSA
Verifica se existe licença para TOTVS SMART ANALYTITCS e verifica se
o usuário efetuará processo do Agent.

@author  Helio Leal
@version P12
@since   15/09/2015
/*/
//-------------------------------------------------------------------
Function BIXIsTSA( cEmpAnt )
	Local lRet := ( FWLSEnable(3060) .Or. FWLSEnable(3061) .Or.  FWLSEnable(3062) .Or.   FWLSEnable(3063) .Or.   FWLSEnable(3125) .Or.   (cEmpAnt = '99') )
Return lRet