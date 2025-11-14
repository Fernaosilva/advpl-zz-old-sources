#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGAGI

Funcao criada para migrar o quadro ativos garantidores imobiliario para a central de obrigacoes 

@author	timoteo.bega
@since	27/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGAGI( cTrimestre, cAno )
Local lRet		:= .T.
local aDados	:= {}
Local nVez		:= 0
Local dDataFim	:= CtoD('')

dDataFim:= LastDay( CtoD( IIf(cTrimestre=='1','31/03/'+cAno, IIf(cTrimestre=='2','30/06/'+cAno, IIf(cTrimestre=='3','30/09/'+cAno,'31/12/'+cAno) ) ) ) ) 

aDados:= PLSATGARIM(dDataFim, .F., MV_PAR05)

If aDados[1]
	
	// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))

	// Chama função que informa a Central de Obrigações que enviaremos o quadro
	If quadroIniEnvDiops( '3', BA0->BA0_SUSEP, cAno, StrZero(Val(cTrimestre),2), .T. )
	
		// Posiciona Operadora
		BA0->(dbSetOrder(1))
		BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))
	
		For nVez := 2 to Len( aDados )
	
			If !IncAtGrImo(MODEL_OPERATION_INSERT,aDados[nVez])
				aAdd( aErroDIOPS, '3' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
				lRet	:= .F.
				Exit
			EndIf					
			
			DelClassInTf()
	
		Next nFor
	
		// FunÃ§Ã£o que informa a Central de ObrigaÃ§Ãµes que o quadro foi enviado.
		quadroFimEnvDiops( '3', BA0->BA0_SUSEP, cAno, StrZero(Val(cTrimestre),2) )

	Else
		MsgAlert('Não foi possível inicializar o quadro Ativos Garantidores - Imobiliário.')
		aAdd( aErroDIOPS, '3' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.
			
	EndIf

Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Ativos Garantidores - Imobiliário.')
	aAdd( aErroDIOPS, '3' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.

EndIf

Return( lRet )


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncAtGrImo

Funcao inclui balancete no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author timoteo.bega
@since 27/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncAtGrImo(nOpcMVC,aReg)
Local lRet		:= .F.
Local aErro		:= {}
Default nOpcMVC	:= nOpcMVC
Default aReg	:= {}
// Retorno[2] PLSATGARIM:	{ (cATIMO)->N1_CODRGI, (cATIMO)->N1_REDE, ''/* ASSISTENCIAL AONDE BUSCAR??? */, nResidual } 		

If Len(aReg) > 0

	oModel	:= FWLoadModel( 'PLSMVCAGI' )
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
	oModel:SetValue( 'B8CMASTER', 'B8C_FILIAL'	, xFilial('B8C') )
	oModel:SetValue( 'B8CMASTER', 'B8C_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8CMASTER', 'B8C_CODOBR'	, "000" )/*000*///X3_VALID ExistCpo("B3A",M->B8C_CODOPE+M->B8C_CODOBR+"3"+"1",1)
	oModel:SetValue( 'B8CMASTER', 'B8C_ANOCMP'	, MV_PAR01 )
	oModel:SetValue( 'B8CMASTER', 'B8C_REFERE'	, StrZero(Val(MV_PAR02),2) )
	oModel:SetValue( 'B8CMASTER', 'B8C_CDCOMP'	, "000" )/*000*///ExistCpo("B3D",M->B8C_CODOPE+M->B8C_CODOBR+M->B8C_ANOCMP+M->B8C_CDCOMP+"3",1)
	oModel:SetValue( 'B8CMASTER', 'B8C_CODRGI'	, aReg[1] )
	oModel:SetValue( 'B8CMASTER', 'B8C_REDPRO'	, IIf(aReg[2]=='S','1','0') )
	oModel:SetValue( 'B8CMASTER', 'B8C_ASSIST'	, aReg[3] )
	oModel:SetValue( 'B8CMASTER', 'B8C_VLRCON'	, aReg[4] )
	oModel:SetValue( 'B8CMASTER', 'B8C_VIGINI'	, CTOD('') )
	oModel:SetValue( 'B8CMASTER', 'B8C_VIGFIN'	, CTOD('') )
	oModel:SetValue( 'B8CMASTER', 'B8C_STATUS'	, "1" )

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