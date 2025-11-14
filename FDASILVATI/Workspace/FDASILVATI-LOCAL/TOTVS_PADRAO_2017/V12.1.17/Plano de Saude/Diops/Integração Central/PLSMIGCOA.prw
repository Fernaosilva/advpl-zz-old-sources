#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGCOA

Funcao de importacao do COBERTURA ASSISTENCIAL do PLS para a Central de Obrigações


@author Roger C
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGCOA( cTrimestre, cAno )

Local lRet			:= .T.
local aDados	    := {}
Local nVez			:= 0
Local nItem			:= 0

aDados := PLDCOBASSI(.F.,cTrimestre,cAno)

If aDados[1]
	
	// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))

	// Chama função que informa a Central de Obrigações que enviaremos o COBERTURA ASSISTENCIAL
	// quadroIniEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
	If quadroIniEnvDiops( '9', BA0->BA0_SUSEP, cAno, cTrimestre, .T. )
	
		For nVez := 2 to Len( aDados )
	
			For nItem := 2 to Len(aDados[nVez])
			
				// chamada da funcao de inclusão do COBERTURA ASSISTENCIAL - a função quadroIniEnvDiops() limpou os registros do periodo, se existiam
				If !Empty(aDados[nVez,1]) .and. !IncCobAssi(MODEL_OPERATION_INSERT,aDados[nVez,1], aDados[nVez,nItem])
					aAdd( aErroDIOPS, '9' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
					lRet	:= .F.
				EndIf					
				
				// Destruir o objeto
				DelClassIntf()		
			
			Next				    
		Next
	
		// Função que informa a Central de Obrigações que o quadro do COBERTURA ASSISTENCIAL foi enviado.
		// quadroFimEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
		quadroFimEnvDiops( '9', BA0->BA0_SUSEP, cAno, cTrimestre )

	Else
		MsgAlert('Não foi possível inicializar o quadro Cobertura Assistencial.')
		aAdd( aErroDIOPS, '9' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.
			
	EndIf

Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Cobertura Assistencial.')
	aAdd( aErroDIOPS, '9' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.
		
EndIf		

Return(lRet)


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncCobAssi

Funcao inclui COBERTURA ASSISTENCIAL no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 16/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncCobAssi(nOpcMVC, cPlano, aDados)
Local lRet := .F.
Default nOpcMVC	:= MODEL_OPERATION_INSERT
Default cPlano	:= '1'
Default aDados	:= {}

If !Empty(aDados)

	oModel:= FWLoadModel( 'PLSMVCCOAS' )
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
	oModel:SetValue( 'B8IMASTER', 'B8I_FILIAL'	, xFilial('B8I') )
	oModel:SetValue( 'B8IMASTER', 'B8I_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8IMASTER', 'B8I_CODOBR'	, "000" )
	oModel:SetValue( 'B8IMASTER', 'B8I_ANOCMP'	, MV_PAR02 )
	oModel:SetValue( 'B8IMASTER', 'B8I_CDCOMP'	, "000" )
	oModel:SetValue( 'B8IMASTER', 'B8I_REFERE'	, StrZero(Val(MV_PAR01),2) )
	oModel:SetValue( 'B8IMASTER', 'B8I_PLANO'	, cPlano )		
	oModel:SetValue( 'B8IMASTER', 'B8I_ORIGEM'	, aDados[1] )
	oModel:SetValue( 'B8IMASTER', 'B8I_CONSUL'	, aDados[2] )
	oModel:SetValue( 'B8IMASTER', 'B8I_EXAMES'	, aDados[3] )
	oModel:SetValue( 'B8IMASTER', 'B8I_TERAPI'	, aDados[4] )
	oModel:SetValue( 'B8IMASTER', 'B8I_INTERN'	, aDados[5] )
	oModel:SetValue( 'B8IMASTER', 'B8I_OUTROS'	, aDados[6] )
	oModel:SetValue( 'B8IMASTER', 'B8I_DEMAIS'	, aDados[7] )
	oModel:SetValue( 'B8IMASTER', 'B8I_STATUS'	, "1" )
			
	If oModel:VldData()
		oModel:CommitData()
		lRet := .T.
	Else
		aErro := oModel:GetErrorMessage()
		MsgAlert('Erro na validação de dados do quadro: '+aErro[6] )
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil

EndIf
		
Return lRet
