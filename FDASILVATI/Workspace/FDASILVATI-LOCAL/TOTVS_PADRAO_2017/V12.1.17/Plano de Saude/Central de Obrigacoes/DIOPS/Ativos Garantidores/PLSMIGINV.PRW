#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGINV

Funcao criada para migrar o quadro ativos garantidores imobiliario para a central de obrigacoes 

@author	timoteo.bega
@since	27/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGINV()
	Local aSay     := {}
	Local aButton  := {}
	Local nOpc     := 0
	Local Titulo   := 'Migração dos Ativos Garantidores Imobibiliario'
	Local cDesc1   := 'Esta rotina fará a migração dos ativos garantidores para a Central de'
	Local cDesc2   := 'Obrigações.'
	Local cDesc3   := ''
	Local lOk      := .F.

	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )

	aAdd( aButton, { 5, .T., { || nOpc := 5, Pergunte('PLSDATIVIN',.T.,Titulo,.F.) } } )
	aAdd( aButton, { 1, .T., { || nOpc := 1,  FechaBatch() } } )
	aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

	FormBatch( Titulo, aSay, aButton )

	If nOpc == 1
		If Empty(mv_par01) .OR. Empty(mv_par02) .OR. Empty(mv_par03)
			MsgInfo( "É necessário informar todos os parâmetros!", "Parâmetros obrigatórios" ) //"É necessário informar todos os parâmetros!"#"Parâmetros obrigatórios"
			Return .F.
		Endif
		
	//Valida filial
		aSelFil := AdmGetFil()
		
		lRet := Len(aSelFil) > 0
		If lRet
			Processa( { || lOk := ImpAtvGarInv(nOpc) },'Aguarde','Consultando contas contábeis a processar...',.F.)
		EndIf
	EndIf

	MsgAlert("Rotina finalizada "+IIf(lOk, "com Sucesso.",". Verifique."))

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ImpBalancete

Funcao de importacao do quadro ativos garantidores imobiliario do PLS para a Central de Obrigações

@param nOpc		Opcao de processamento 1-Importa carga inicial, 2-Reimporta dados do período

@author Roger C
@since 07/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ImpAtvGarInv(nOpc)
	Local nRegInc	:= 0 //Contador de registros incluidos
	local aSelFil		:= {}
	local nCont 		:= 0

	Default nOpc	:= 1 //1-Importar carga incial; 2-Reimportar criticados

// Chama função que informa a Central de Obrigações que enviaremos o balancete
	quadroIniEnvDiops( '1', BA0->BA0_SUSEP, STRZERO(YEAR(MV_PAR02),4), IIf(Month(MV_PAR02)==12,'04', IIf(Month(MV_PAR02)==9,'03', IIf(Month(MV_PAR02)==6,'02', '01' ) ) ) )

// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))

// Posiciona Obrigação DIOPS (B3A_TIPO = 3)
	B3A->(dbSetOrder(2))
	B3A->(dbSeek(xFilial('B3A')+BA0->BA0_SUSEP+'3'+'1'))

	aReg := PLSATGARIN(STOD('20171231'), '001')

	If Len(aReg) > 0

		For nCont := 1 TO Len(aReg)

			IncAtvGarInv(nOpcMVC,aReg[nCont])
			DelClassInTf()

		Next nFor

	EndIf

// Função que informa a Central de Obrigações que o quadro do Balancete foi enviado.
	quadroFimEnvDiops( '1', BA0->BA0_SUSEP, STRZERO(YEAR(MV_PAR02),4), IIf(Month(MV_PAR02)==12,'04', IIf(Month(MV_PAR02)==9,'03', IIf(Month(MV_PAR02)==6,'02', '01' ) ) ) )

	MsgInfo("Processamento concluido." + Chr(13) + Chr(10) + AllTrim(Str(nRegInc,16,0)) + " contas foram incluidos / alterados.")

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncAtvGarInv

Funcao inclui balancete no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 07/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncAtvGarInv(nOpcMVC,aReg)
	Local lRet		:= .F.
	Local aErro		:= {}
	Default nOpcMVC	:= nOpcMVC
	Default aReg		:= {}

	If Len(aReg) > 0

		oModel	:= FWLoadModel( 'PLSMVCAGI' )
		oModel:SetOperation( nOpcMVC )
		oModel:Activate()
		oModel:SetValue( 'B8DMASTER', 'B8D_FILIAL'	, xFilial('B8D') )
		oModel:SetValue( 'B8DMASTER', 'B8D_CODOPE'	, BA0->BA0_SUSEP )
		oModel:SetValue( 'B8DMASTER', 'B8D_CODOBR'	, "000" )/*000*///X3_VALID ExistCpo("B3A",M->B8D_CODOPE+M->B8D_CODOBR+"3"+"1",1)
		oModel:SetValue( 'B8DMASTER', 'B8D_REFERE'	, IIf(Month(MV_PAR02)==12,'4', IIf(Month(MV_PAR02)==9,'3', IIf(Month(MV_PAR02)==6,'2', '1' ) ) ) )
		oModel:SetValue( 'B8DMASTER', 'B8D_ANOCMP'	, "2017" )
		oModel:SetValue( 'B8DMASTER', 'B8D_CDCOMP'	, "000" )/*000*///ExistCpo("B3D",M->B8D_CODOPE+M->B8D_CODOBR+M->B8D_ANOCMP+M->B8D_CDCOMP+"3",1)
		oModel:SetValue( 'B8DMASTER', 'B8D_CODATI'	, aReg[2] )
		oModel:SetValue( 'B8DMASTER', 'B8D_VINANS'	, aReg[12] )
		oModel:SetValue( 'B8DMASTER', 'B8D_DATVEN'	, aReg[4] )
		oModel:SetValue( 'B8DMASTER', 'B8D_QUANTI'	, aReg[7] )
		oModel:SetValue( 'B8DMASTER', 'B8D_VLRUNI'	, aReg[8] )
		oModel:SetValue( 'B8DMASTER', 'B8D_VLRCON'	, aReg[9] )
		oModel:SetValue( 'B8DMASTER', 'B8D_TPCUST'	, aReg[1] )
		oModel:SetValue( 'B8DMASTER', 'B8D_DATEMI'	, aRet[3] )
		oModel:SetValue( 'B8DMASTER', 'B8D_TIPBEM'	, aRet[6] )
		oModel:SetValue( 'B8DMASTER', 'B8D_OUTBEM'	, aReg[5] )
		oModel:SetValue( 'B8DMASTER', 'B8D_CNPJEM'	, aRet[14] )
		oModel:SetValue( 'B8DMASTER', 'B8D_NOMEMI'	, aRet[10] )
		oModel:SetValue( 'B8DMASTER', 'B8D_VIGINI'	, CTOD('') )
		oModel:SetValue( 'B8DMASTER', 'B8D_VIGFIN'	, CTOD('') )
		oModel:SetValue( 'B8DMASTER', 'B8D_STATUS'	, "1" )

		If oModel:VldData()
			oModel:CommitData()
			lRet := .T.
		Else
			aErro := oModel:GetErrorMessage()
		EndIf

		oModel:DeActivate()
		oModel:Destroy()
		FreeObj(oModel)
		oModel := Nil

	EndIf
			
Return lRet