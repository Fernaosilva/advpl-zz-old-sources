#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGISP

Job de integracao com a central de obrigacoes - Idade de Saldos Ativo  

@author timoteo.bega
@since 21/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGISP( cTrimestre, cAno )
Local nFor		:= 0
Local aDados	:= {}
Local dDataRef	:= dDataBase
Local lRet		:= .T.

dDataRef	:= LastDay( CtoD( IIf(cTrimestre=='1','31/03/'+cAno, IIf(cTrimestre=='2','30/06/'+cAno, IIf(cTrimestre=='3','30/09/'+cAno,'31/12/'+cAno) ) ) ) ) 

// Formato do Array de retorno da função PLSRDIQRA 
/*
A partir de 2018 com 10 posições, pois o credito de operadoras foi dividido em Pré e Pós pagamento

aDados := { .T., {;
{   0, 1, 2, 3, 4, 5, 6, 7, 8, 9,10 },;
{  30, 2, 3, 4, 5, 6, 7, 8, 9,10,11},;
{  60, 3, 4, 5, 6, 7, 8, 9,10,11,12},;
{  90, 4, 5, 6, 7, 8, 9,10,11,12,13},;
{  99, 5, 6, 7, 8, 9,10,11,12,13,14},;
{ 999, 6, 7, 8, 9,10,11,12,13,14,15},;
{1000, 8, 9,10,11,12,13,14,15,16,16} };
} 

*/
aDados := PLSDISR(dDataRef,.F.)

If aDados[1]

	// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(dbSeek(xFilial('BA0')+PlsIntPad()))

	// Prepara indice para buscar Código da Obrigação
	B3A->(dbSetOrder(2))
	B3A->(dbSeek(xFilial('B3A')+BA0->BA0_SUSEP+'3'+'1'))		// Filial + Operadora + Código Fixo da DIOPS + Registro Ativo
	
	// Prepara indice do Idade de Saldos a Receber
	B8G->(dbSetOrder(1))
	
	//Inicia Quadro - "5"//Idade de Saldos Ativo  
	If quadroIniEnvDiops( '5', BA0->BA0_SUSEP, cAno, cTrimestre, .T. )
	
		For nFor := 1 to Len(aDados[2])
			// Descarta se for o Totalizador ('999')
			If aDados[2,nFor,1] == 999
				Loop
			EndIf
			
			If !PreencheModel(aDados[2,nFor],dDataRef)
				aAdd( aErroDIOPS, '5' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
				lRet	:= .F.
			EndIf
			
			DelClassInTf()
		
		Next nFor
		
		//Termina quadro
		quadroFimEnvDiops( '5', BA0->BA0_SUSEP, cAno, cTrimestre )

	Else
		MsgAlert('Não foi possível iniciar o quadro Idade de Saldos Ativo.')
		aAdd( aErroDIOPS, '5' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.

	EndIf
	
Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Idade de Saldos - Ativo.')
	aAdd( aErroDIOPS, '5' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet := .F.
			
EndIf

Return( lRet )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PreencheModel

Preenche o model para gravacao da idade dos saldos ativo - pagar

@author timoteo.bega
@since 21/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function PreencheModel(aDados,dDataRef)
	Local nRefere		:= 0
	Local nFor			:= 0
	Local lRet			:= .F.

	//Ano do compromisso
	cAnoCmp	:= AllTrim(Str(Year(dDataRef)))

	//Trimestre do compromisso
	nRefere	:= Month(dDataRef)

	If nRefere >= 1 .And. nRefere <= 3
		cRefere := "01"
	ElseIf nRefere >= 4 .And. nRefere <= 6
		cRefere := "02"
	ElseIf nRefere >= 7 .And. nRefere <= 9
		cRefere := "03"
	Else
		cRefere := "04"
	EndIf

	//Vencimento do item da idade do saldo
	If ValType(aDados[1]) == "N"
		If aDados[1] == 0
			cVencto := "000"
		ElseIf aDados[1] == 30
			cVencto := "030"
		ElseIf aDados[1] == 60
			cVencto := "060"
		ElseIf aDados[1] == 90
			cVencto := "090"
		ElseIf aDados[1] == 99
			cVencto := "099"
		ElseIf aDados[1] == 1000		// PPSC
			cVencto := "400"
		Else
			// Se preencheu incorreto, retorna erro
			Return lRet
		EndIf
	Else
		// Se preencheu incorreto, retorna erro
		Return lRet
	EndIf

	cCdComp := PLSEXICOM( BA0->BA0_SUSEP, B3A->B3A_CODIGO, cRefere, cAnoCmp )

	oModel	:= FWLoadModel( 'PLSMVCIDSP' )
	
	If B8G->(msSeek(xFilial('B8G')+BA0->BA0_SUSEP+B3A->B3A_CODIGO+cAnoCmp+cCdComp+cVencto, .F.))
		oModel:SetOperation( MODEL_OPERATION_UPDATE )
	Else
		oModel:SetOperation( MODEL_OPERATION_INSERT )
	EndIf

	oModel:Activate()
	oModel:SetValue( 'B8GMASTER', 'B8G_FILIAL'	, xFilial('B8G') )
	oModel:SetValue( 'B8GMASTER', 'B8G_CODOPE'	, BA0->BA0_SUSEP )
	oModel:SetValue( 'B8GMASTER', 'B8G_CODOBR'	, B3A->B3A_CODIGO )
	oModel:SetValue( 'B8GMASTER', 'B8G_ANOCMP'	, cAnoCmp )
	oModel:SetValue( 'B8GMASTER', 'B8G_REFERE'	, cRefere )
	oModel:SetValue( 'B8GMASTER', 'B8G_CDCOMP'	, "000" )		// Sistema buscará o código correto na pré-validação
	oModel:SetValue( 'B8GMASTER', 'B8G_VENCTO'	, cVencto )
	oModel:SetValue( 'B8GMASTER', 'B8G_INDPRE'	, aDados[2] )
	oModel:SetValue( 'B8GMASTER', 'B8G_INDPOS'	, aDados[3] )
	oModel:SetValue( 'B8GMASTER', 'B8G_COLPRE'	, aDados[4] )
	oModel:SetValue( 'B8GMASTER', 'B8G_COLPOS'	, aDados[5] )
	oModel:SetValue( 'B8GMASTER', 'B8G_CREADM'	, aDados[6] )
	oModel:SetValue( 'B8GMASTER', 'B8G_PARBEN'	, aDados[7] )
	oModel:SetValue( 'B8GMASTER', 'B8G_OUCROP'	, aDados[8] )
	If B3D->B3D_ANO >= '2018'
		oModel:SetValue( 'B8GMASTER', 'B8G_CROPPO'	, aDados[9] )
	EndIf
	oModel:SetValue( 'B8GMASTER', 'B8G_OUCRPL'	, aDados[10] )
	oModel:SetValue( 'B8GMASTER', 'B8G_OUTCRE'	, aDados[11] )
	oModel:SetValue( 'B8GMASTER', 'B8G_STATUS'	, "1" )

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

Return lRet
