#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGINV

Funcao criada para migrar o quadro ativos garantidores imobiliario para a central de obrigacoes 

@author	timoteo.bega
@since	27/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGINV( cTrimestre, cAno )
Local lRet		:= .T.
local aDados	:= {}
Local nVez		:= 0
Local nItem		:= 0
Local dDataFim	:= CtOD('')

dDataFim := LastDay( CtoD( IIf(cTrimestre=='1','31/03/'+cAno, IIf(cTrimestre=='2','30/06/'+cAno, IIf(cTrimestre=='3','30/09/'+cAno,'31/12/'+cAno) ) ) ) ) 

aDados:= PLSATGARIN(dDataFim, .F., MV_PAR04)

If aDados[1]
	
	// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))

	// Chama função que informa a Central de Obrigações que enviaremos o quadro
	If quadroIniEnvDiops( '17', BA0->BA0_SUSEP, cAno, StrZero(Val(cTrimestre),2), .T. )

		// Posiciona Operadora
		BA0->(dbSetOrder(1))
		BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))
	
		For nVez := 2 to Len( aDados )
	
			If !IncAtGrInv(MODEL_OPERATION_INSERT,aDados[nVez])
				aAdd( aErroDIOPS, '17' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
				lRet	:= .F.
				Exit
			EndIf					
			
			DelClassInTf()
	
		Next nFor
	
		// FunÃ§Ã£o que informa a Central de ObrigaÃ§Ãµes que o quadro foi enviado.
		quadroFimEnvDiops( '17', BA0->BA0_SUSEP, cAno, StrZero(Val(cTrimestre),2) )

	Else
		MsgAlert('Não foi possível inicializar o quadro Ativos Garantidores - Investimento.')
		aAdd( aErroDIOPS, '17' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.
		
	EndIf

Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Ativos Garantidores - Investimento.')
	aAdd( aErroDIOPS, '17' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.

EndIf

Return( lRet )


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncAtGrInv

Funcao inclui balancete no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 07/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncAtGrInv(nOpcMVC,aReg)
Local lRet		:= .F.
Local aErro		:= {}
Default nOpcMVC	:= nOpcMVC
Default aReg	:= {}

/*
 Retorno aRet {;
        cTpCust ,;
        SEH->EH_NUMERO,;
        dtoc(SEH->EH_DATA),;
        dtoc(SEH->EH_DATVENC),;
        alltrim(SEH->EH_TPOUTR),;
        alltrim(SEH->EH_TPBEM),;
        alltrim(TRANSFORM(ROUND(nQuotas,2),"@E 999,999,999.99")),;
        alltrim(TRANSFORM(ROUND(nValLiq/nQuotas,2),"@E 999,999,999.99")),;
        alltrim(TRANSFORM(ROUND(nValLiq,2),"@E 999,999,999.99")),;
        alltrim(SEH->EH_NBANCO),;
        TRANSFORM(Posicione("SA6", 1, xFilial("SA6")+SEH->(EH_BANCO+EH_AGENCIA+EH_CONTA), "A6_CGC"),"@R 99.999.999/9999-99"),;
        cVincAns } )
*/
If Len(aReg) > 0

	oModel	:= FWLoadModel( 'PLSMVCINV' )
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
	oModel:SetValue( 'B8DMASTER', 'B8D_FILIAL'	, xFilial('B8D') )
	oModel:SetValue( 'B8DMASTER', 'B8D_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8DMASTER', 'B8D_CODOBR'	, "000" )/*000*///X3_VALID ExistCpo("B3A",M->B8D_CODOPE+M->B8D_CODOBR+"3"+"1",1)
	oModel:SetValue( 'B8DMASTER', 'B8D_REFERE'	, StrZero(Val(MV_PAR02),2) )
	oModel:SetValue( 'B8DMASTER', 'B8D_ANOCMP'	, MV_PAR01 )
	oModel:SetValue( 'B8DMASTER', 'B8D_CDCOMP'	, "000" )/*000*///ExistCpo("B3D",M->B8D_CODOPE+M->B8D_CODOBR+M->B8D_ANOCMP+M->B8D_CDCOMP+"3",1)
	oModel:SetValue( 'B8DMASTER', 'B8D_TPCUST'	, aReg[1] )
	oModel:SetValue( 'B8DMASTER', 'B8D_CODATI'	, aReg[2] )
	oModel:SetValue( 'B8DMASTER', 'B8D_DATEMI'	, aRet[3] )
	oModel:SetValue( 'B8DMASTER', 'B8D_DATVEN'	, aReg[4] )
	oModel:SetValue( 'B8DMASTER', 'B8D_OUTBEM'	, aReg[5] )
	oModel:SetValue( 'B8DMASTER', 'B8D_TIPBEM'	, aRet[6] )
	oModel:SetValue( 'B8DMASTER', 'B8D_QUANTI'	, aReg[7] )
	oModel:SetValue( 'B8DMASTER', 'B8D_VLRUNI'	, aReg[8] )
	oModel:SetValue( 'B8DMASTER', 'B8D_VLRCON'	, aReg[9] )
	oModel:SetValue( 'B8DMASTER', 'B8D_NOMEMI'	, aRet[10] )
	oModel:SetValue( 'B8DMASTER', 'B8D_CNPJEM'	, aRet[11] )
	oModel:SetValue( 'B8DMASTER', 'B8D_VINANS'	, aReg[12] )
	oModel:SetValue( 'B8DMASTER', 'B8D_STATUS'	, "1" )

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
