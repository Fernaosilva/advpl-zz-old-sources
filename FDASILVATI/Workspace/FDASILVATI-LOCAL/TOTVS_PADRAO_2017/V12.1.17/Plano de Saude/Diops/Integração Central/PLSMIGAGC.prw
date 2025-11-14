#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGAGC

Funcao criada para migrar o AGRUPAMENTOS DE CONTRATOS para a central de obrigacoes 

@author Roger C
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGAGC( cTrimestre, cAno )

local aDados	    := {}
Local nItem			:= 0
Local lRet			:= .T.

cMes	:= IIf(cTrimestre=='1', '03', IIf(cTrimestre=='2', '06', IIf(cTrimestre=='3', '09', '12') ) )  
aDados 	:= PLSDAGRP(LastDay(CtoD('01/'+cMes+'/'+cAno)),.F.) 

If aDados[1]

	// Chama função que informa a Central de Obrigações que enviaremos o AGRUPAMENTOS DE CONTRATOS
	// quadroIniEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
	If quadroIniEnvDiops( '12', BA0->BA0_SUSEP, cAno, cTrimestre, .T. )
	
		// Posiciona Operadora
		BA0->(dbSetOrder(1))
		BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))
	
		For nItem := 1 to 2 //Len(aDados[2])
		
			// chamada da funcao de inclusão do AGRUPAMENTOS DE CONTRATOS - a função quadroIniEnvDiops() limpou os registros do periodo, se existiam
			If !IncAGCCNT(MODEL_OPERATION_INSERT, IIf(nItem==1,'1','2'), aDados[2,nItem])
				aAdd( aErroDIOPS, '12' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
				lRet := .F.
			EndIf
	
			// Destruir o objeto
			DelClassIntf()		
		
		Next				    
	
		// Função que informa a Central de Obrigações que o quadro do AGRUPAMENTOS DE CONTRATOS foi enviado.
		// quadroFimEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
		quadroFimEnvDiops( '12', BA0->BA0_SUSEP, MV_PAR02, StrZero(Val(MV_PAR01),2) )

	Else
		MsgAlert('Não foi possível inicializar o quadro Agrupamento de Contratos.')
		aAdd( aErroDIOPS, '12' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.
			
	EndIf

Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Agrupamento de Contratos.')
	aAdd( aErroDIOPS, '12' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.

EndIf		
	
Return(lRet)


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncAGCCNT

Funcao inclui AGRUPAMENTOS DE CONTRATOS no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 16/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncAGCCNT(nOpcMVC, cTipo, aDados)
Local lRet := .F.
Default nOpcMVC	:= MODEL_OPERATION_INSERT
Default cTipo	:= ''
Default aDados	:= {}

If !Empty(aDados)

	oModel:= FWLoadModel( 'PLSMVCAGCN' )
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
	oModel:SetValue( 'B8KMASTER', 'B8K_FILIAL'	, xFilial('B8K') )
	oModel:SetValue( 'B8KMASTER', 'B8K_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8KMASTER', 'B8K_CODOBR'	, "000" )
	oModel:SetValue( 'B8KMASTER', 'B8K_ANOCMP'	, MV_PAR02 )
	oModel:SetValue( 'B8KMASTER', 'B8K_CDCOMP'	, "000" )
	oModel:SetValue( 'B8KMASTER', 'B8K_REFERE'	, StrZero(Val(MV_PAR01),2) )
	oModel:SetValue( 'B8KMASTER', 'B8K_STATUS'	, "1" )

	oModel:SetValue( 'B8KMASTER', 'B8K_TIPO'	, cTipo )
	oModel:SetValue( 'B8KMASTER', 'B8K_PLACE'	, aDados[1] )
	oModel:SetValue( 'B8KMASTER', 'B8K_PLAEV'	, aDados[2] )
	oModel:SetValue( 'B8KMASTER', 'B8K_PCECE'	, aDados[3] )
	oModel:SetValue( 'B8KMASTER', 'B8K_PCEEV'	, aDados[4] )
			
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

