#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGEVI

Funcao criada para migrar o MOV EVENTOS INDENIZAVEIS para a central de obrigacoes 

@author Roger C
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGEVI(cTrimestre, cAno)

Local cArqTmp		:= GetNextAlias()
local aDados	    := {}
Local nVez			:= 0
Local lRet			:= .T.
Local aMesesTrim	:= {}

Default cTrimestre	:= MV_PAR01
Default cAno		:= MV_PAR02

aDados := PLDMOVPDAD(cTrimestre, cAno, .F.) 

If aDados[1]

	// Chama função que informa a Central de Obrigações que enviaremos o MOV EVENTOS INDENIZAVEIS
	// quadroIniEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
	If quadroIniEnvDiops( '11', BA0->BA0_SUSEP, cAno, cTrimestre, .T. )
	
		// Posiciona Operadora
		BA0->(dbSetOrder(1))
		BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))
	
		For nVez := 1 to Len( aDados[2] )
			// chamada da funcao de inclusão do MOV EVENTOS INDENIZAVEIS - a função quadroIniEnvDiops() limpou os registros do periodo, se existiam
			If !IncMovInd(MODEL_OPERATION_INSERT,aDados[2,nVez])
				aAdd( aErroDIOPS, '11' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
				lRet	:= .F.
			EndIf
	
			// Destruir o objeto
			DelClassIntf()		
		Next
	
		// Função que informa a Central de Obrigações que o quadro do MOV EVENTOS INDENIZAVEIS foi enviado.
		// quadroFimEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
		quadroFimEnvDiops( '11', BA0->BA0_SUSEP, MV_PAR02, StrZero(Val(MV_PAR01),2) )

	Else
		MsgAlert('Não foi possível inicializar o quadro Movimentação de Eventos Indenizáveis.')
		aAdd( aErroDIOPS, '11' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.

	EndIf
	
Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Movimentação de Eventos Indenizáveis.')
	aAdd( aErroDIOPS, '11' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.
		
EndIf		
	
If Select(cArqTmp) > 0
	cArqTmp->(dbCloseArea())
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF

Return(lRet)


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncMovInd

Funcao inclui MOV EVENTOS INDENIZAVEIS no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 16/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncMovInd(nOpcMVC, aDados)
Local lRet := .T.
Default nOpcMVC	:= MODEL_OPERATION_INSERT
Default aDados	:= {}

If !Empty(aDados)

	oModel:= FWLoadModel( 'PLSMVCEVIN' )
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
	oModel:SetValue( 'B8LMASTER', 'B8L_FILIAL'	, xFilial('B8L') )
	oModel:SetValue( 'B8LMASTER', 'B8L_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8LMASTER', 'B8L_CODOBR'	, "000" )
	oModel:SetValue( 'B8LMASTER', 'B8L_ANOCMP'	, MV_PAR02 )
	oModel:SetValue( 'B8LMASTER', 'B8L_CDCOMP'	, "000" )
	oModel:SetValue( 'B8LMASTER', 'B8L_REFERE'	, StrZero(Val(MV_PAR01),2) )
	oModel:SetValue( 'B8LMASTER', 'B8L_CODIGO'	, aDados[1] )
	oModel:SetValue( 'B8LMASTER', 'B8L_VLMES1'	, aDados[2] )
	oModel:SetValue( 'B8LMASTER', 'B8L_VLMES2'	, aDados[3] )
	oModel:SetValue( 'B8LMASTER', 'B8L_VLMES3'	, aDados[4] )
	oModel:SetValue( 'B8LMASTER', 'B8L_STATUS'	, "1" )
			
	If oModel:VldData()
		oModel:CommitData()
	Else
		aErro := oModel:GetErrorMessage()
		MsgAlert('Erro na validação de dados do quadro: '+aErro[6] )
		lRet := .F.
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil

EndIf
		
Return lRet
