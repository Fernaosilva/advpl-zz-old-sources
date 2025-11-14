#include 'totvs.ch'
#include 'protheus.ch'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMIGBAL
s
Funcao criada para migrar o balancete para a central de obrigacoes, chamada a partir do fonte PLSDIOPSPL

@author Roger C
@since 16/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMIGBAL(cTrimestre,cAno)
Local lEnd			:= .F.
Local cArqTmp		:= ''	//GetNextAlias()
Local aSetOfBook	:= {}
local lImpAntLP		:= .F.
Local lVlrZerado	:= .T.
Local lImpSint		:= .T.
Local cFilUser		:= ".T."
Local lRecDesp0 	:= .F.
Local cRecDesp		:= ""
Local dDtZeraRD		:= CtoD("")
Local cMoedaDsc		:= ""
local aSelFil		:= {}
Local dDataIni		:= CtoD('')
Local dDataFim		:= CtoD('')
Local lRet			:= .T.
Local oText
Local oDlg


If Empty(mv_par01) .OR. Empty(mv_par02) 
	MsgInfo( "É necessário informar todos os parâmetros!", "Parâmetros obrigatórios" ) //"É necessário informar todos os parâmetros!"#"Parâmetros obrigatórios"
	If Select(cArqTmp) > 0 
		(cArqTmp)->(dbCloseArea())
	EndIf
	Return .F.
Endif

/*
If ! ct040Valid( mv_par03 )
	Return .F.
Else
   aSetOfBook := CTBSetOf()	//(mv_par03)
Endif
*/

aSetOfBook := CTBSetOf("")

dDataIni	:= Ctod('01/' + IIf(cTrimestre=='1','01', IIf(cTrimestre=='2','04', IIf(cTrimestre=='3', '07', '10' ) ) ) + '/' + MV_PAR02)
dDataFim	:= LastDay( Ctod('28/' + IIf(cTrimestre=='1','03', IIf(cTrimestre=='2','06', IIf(cTrimestre=='3', '09', '12' ) ) ) + '/' + MV_PAR02 ) )

	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			dDataIni,dDataFim,"CT7","","", Repl("Z", TamSx3("CT1_CONTA")[1]),,,,,,,"01","1",aSetOfBook,"","","","",;
			.F.,.F.,2,,lImpAntLP,CtoD(''),1,lVlrZerado,,,,,,,,,,,,,,lImpSint,cFilUser,lRecDesp0,;
			cRecDesp,dDtZeraRD,,,,,,,cMoedaDsc,,aSelFil)},;
			OemToAnsi(OemToAnsi('Criando Arquivo Temporário...')),;  //"Criando Arquivo Tempor rio..."
			OemToAnsi('Gerando Balancete'))  				//"Balancete Verificacao"


nCount := cArqTmp->(RecCount())

lRet := !(nCount == 0 .And. !Empty(aSetOfBook[5]))

If lRet

	// Posiciona Operadora
	BA0->(dbSetOrder(1))
	BA0->(MsSeek(xFilial('BA0')+PlsIntPad()))
	
	// Posiciona Obrigação - Tipo? 3 - DIOPS / Ativo? 1 - Sim
	B3A->(dbSetOrder(2))
	B3A->(MsSeek(xFilial('B3A')+PlsIntPad()+'3'+'1' ))
	
	// Posiciona Indice Conta Contábil
	CT1->(dbSetOrder(1))		// CT1_FILIAL + CT1_CONTA
	
	If quadroIniEnvDiops( '1', BA0->BA0_SUSEP, cAno, cTrimestre, .T. )

		While !cArqTmp->(Eof())
			
			If Len(AllTrim(cArqTmp->CONTA)) > 9
				cArqTmp->(dbSkip())	
				Loop	
			EndIf
			
			// Valida conta no CT1
			CT1->( MsSeek(xFilial('CT1')+cArqTmp->CONTA,.F.) )		
			If Empty(CT1->CT1_DIOPS)
				cArqTmp->(dbSkip())	
				Loop	
			EndIf
					
			// Migração da conta para o balancete
			If !ExistBalance()
				IncBalance(MODEL_OPERATION_INSERT, cArqTmp, StrZero(Val(cTrimestre),2), cAno)
			EndIf
			// Destruir o objeto
			DelClassIntf()			    
			
			cArqTmp->(dbSkip())
			
		EndDo

		// Função que informa a Central de Obrigações que o quadro do Balancete foi enviado.
		// quadroFimEnvDiops( cQuadro, cCodOpe, cAno, cRefere )
		quadroFimEnvDiops( '1', BA0->BA0_SUSEP, cAno, cTrimestre )

	Else
		MsgAlert('Não foi possível inicializar o quadro Balancete.')
		aAdd( aErroDIOPS, '1' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
		lRet	:= .F.
			
	EndIf


Else
	MsgAlert('Não foram encontrados dados para exportação do quadro Balancete.')
	aAdd( aErroDIOPS, '1' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
	lRet	:= .F.
	
EndIf

If Select(cArqTmp) > 0
	cArqTmp->(dbCloseArea())
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIf

Return(lRet)


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IncBalance

Funcao inclui balancete no nucleo de informacoes e obrigacoes

@param nOpcMVC	3-Incluir, 4-Alterar

@return lRet	Indica se concluiu .T. ou nao .F. a operacao

@author Roger C
@since 07/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IncBalance(nOpcMVC,aDados,cTrimestre,cAno,cArqTmp)
Local lRet := .F.
Default nOpcMVC	:= MODEL_OPERATION_INSERT
Default cArqTmp	:= 'TMP'

oModel	:= FWLoadModel( 'PLSMVCBLC' )
oModel:SetOperation( nOpcMVC )
oModel:Activate()
oModel:SetValue( 'B8AMASTER', 'B8A_FILIAL'	, xFilial('B8A') )
oModel:SetValue( 'B8AMASTER', 'B8A_CODOPE'	, BA0->BA0_SUSEP )
oModel:SetValue( 'B8AMASTER', 'B8A_CODOBR'	, '000' ) 	// B3A->B3A_CODIGO
oModel:SetValue( 'B8AMASTER', 'B8A_ANOCMP'	, cAno )
oModel:SetValue( 'B8AMASTER', 'B8A_REFERE'	, cTrimestre )
oModel:SetValue( 'B8AMASTER', 'B8A_CDCOMP'	, '000' )	
oModel:SetValue( 'B8AMASTER', 'B8A_CONTA'	, AllTrim(cArqTmp->CONTA) )
oModel:SetValue( 'B8AMASTER', 'B8A_SALANT'	, cArqTmp->SALDOANT )
oModel:SetValue( 'B8AMASTER', 'B8A_DEBITO'	, cArqTmp->SALDODEB )
oModel:SetValue( 'B8AMASTER', 'B8A_CREDIT'	, cArqTmp->SALDOCRD )
oModel:SetValue( 'B8AMASTER', 'B8A_SALFIN'	, cArqTmp->SALDOATU )
oModel:SetValue( 'B8AMASTER', 'B8A_STATUS'	, '1' )

If oModel:VldData()
	oModel:CommitData()
	lRet := .T.
Else
	aErro := oModel:GetErrorMessage()
	MsgAlert('Erro na validação de dados do quadro: '+aErro[6] )
	aAdd( aErroDIOPS, '1' )	// Variavel Private proveniente do fonte PLSDIOPSPL.prw
EndIf

oModel:DeActivate()
oModel:Destroy()
FreeObj(oModel)
oModel := Nil
//  DelClassIntf() - alterado para a função de chamada
			
Return lRet



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExistBalance

Verifica se conta contabil ja se encontra cadastrado na tabela da Central de Obrigacoes

@return lRet	Retorna .T. se encontrou o produto senao retorna .F.

@author Roger C
@since 07/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExistBalance(cArqTmp)
Local lRet	:= .T.
Local cSql	:= ""
Default cArqTmp := 'TMP'

cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName('B8A') + " WHERE B8A_FILIAL = '" + xFilial('B8A') + "' AND B8A_CODOPE = '" + BA0->BA0_SUSEP + "' "
cSql += " AND B8A_CODOBR = '" + B3A->B3A_CODIGO + "' AND B8A_ANOCMP = '" + STRZERO(Val(MV_PAR02),4) + "' AND B8A_REFERE = '" +STRZERO(Val(MV_PAR01),2)+ "' " 
cSql += " AND B8A_CONTA = '" + AllTrim(cArqTmp->CONTA) + "' AND B8A_STATUS = '" + "1" + "' "
cSql += " AND D_E_L_E_T_ = ' ' " 
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBT",.F.,.T.)

If !TRBT->(Eof())
	lRet := .T.
Else
	lRet := .F.
EndIf

TRBT->(dbCloseArea())

Return lRet



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir, F-Fechar
@param nArquivo Handle do arquivo no disco

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo)
Local cArquivo		:= 'imp_balancete.smf'
Default nArquivo	:= 0
Default cOpcao		:= 'A'

Do Case

Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

	nArquivo := FCreate(cArquivo)

Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

	If FClose(nArquivo)
		nArquivo := 0
	EndIf

EndCase

Return nArquivo
