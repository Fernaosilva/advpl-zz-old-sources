#include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} validaDIOPS

Funcao que roda a validacao doo quadro que esta pendente validar e já foi recebido do software de gestao

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
function PLJVALDIOP( cCodOpe )

	local cNAlias := getNextAlias()
	local cLockThread := ""
	local aProc := {}
	local nx
	default cCodOpe := MV_PAR01
	
	cSql := "SELECT B8X_CODOPE, B8X_CDCOMP, B8X_CODOBR, B8X_ANOCMP, B8X_QUADRO FROM " + RetSqlName("B8X") + " WHERE B8X_FILIAL = '" + xFilial("B8X") + "' AND B8X_CODOPE = '" + cCodOpe + "' AND B8X_RECEBI = '1' AND B8X_VALIDA = '1'  AND D_E_L_E_T_ = ' ' ORDER BY B8X_CODOPE,B8X_CODOBR,B8X_ANOCMP,B8X_CDCOMP,B8X_QUADRO "

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)

	while !(cNAlias)->(Eof())

		aAdd(aProc,{.F.,{ (cNAlias)->B8X_CODOPE, (cNAlias)->B8X_CDCOMP, (cNAlias)->B8X_CODOBR, (cNAlias)->B8X_ANOCMP, (cNAlias)->B8X_QUADRO }})

		(cNAlias)->(dbSkip())
	
	end

	(cNAlias)->(dbCloseArea())

	for nx := 1 to len(aProc)

			cLockThread := "diops_"+allTrim(aProc[nx][2][1])+allTrim(aProc[nx][2][3])+allTrim(aProc[nx][2][2])+allTrim(aProc[nx][2][4])+allTrim(aProc[nx][2][5])+".lck"
		
			nHdlThread := semafControl( cLockThread )
		
			if ( nHdlThread >= 0 )
		
				semafControl( cLockThread, .T., nHdlThread )
		
				startJob("execValDIOPS",GetEnvServer(),.F.,cEmpAnt, cFilAnt, aProc[nx][2][1], aProc[nx][2][2], aProc[nx][2][3], cLockThread, aProc[nx][2][4], aProc[nx][2][5])
			
			endif
		
	next nx

return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} execValDIOPS

Faz a execução multi thread da validacao dos quadros agrupado por operadora + compromisso

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
function execValDIOPS( cEmp, cFil, cCodOpe, cComp, cObr, cLockThread, cAno, cQuadro )

	local nHdl := semafControl( cLockThread )
	local cNAlias := getNextAlias()

	If nHdl == 0
		Return
	EndIf
	
	rpcSetType(3)
	rpcSetEnv( cEmp, cFil,,,'PLS',, )

		ptInternal( 1,"Central Obrigações DIOPS: Validação [ Operadora: "+cCodOpe+" - Obrigacao: "+cObr+" - Compromisso: "+cComp+"/"+cAno+" - Quadro: "+allTrim(getDescQuadDiops( cQuadro ))+" ]" )

		validComQDIOPS( cCodOpe, cComp, cQuadro, cObr, cAno )
	
		If ( B8X->( msSeek( xFilial("B8X")+cCodOpe+cObr+cAno+cComp+cQuadro, .F. ) ) )
			RecLock("B8X",.F.)
			B8X->B8X_VALIDA := '2'
			B8X->(msUnLock())
		EndIf

	If !ExisteCritComp(cCodOpe,cObr,cComp,cAno)

		StatusCompEnvio(cCodOpe,cObr,cComp,cAno)
		
	EndIf

	semafControl( cLockThread, .T., nHdl )
	fErase( cLockThread )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} semafControl

Faz controle de execucao do semaforo

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
static function semafControl( cLock, lLibera, nHdl )
	default cLock		:= ""
	default lLibera	:= .F.
	default nHdl		:= 0

	makeDir(GetPathSemaforo())

	if ( lLibera )
		fClose( nHdl )
	else

		If file(cLock)
			nHdl := fOpen(cLock,16)
		Else
			nHdl := fCreate(cLock)
		EndIf

	endif

return nHdl

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} validComQDIOPS

Faz a execucao da validacao do quadro do DIOPS de acordo com a operadora e compromisso

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
function validComQDIOPS( cCodOpe, cComp, cQuadro, cObr, cAno )

	local aRegras := {}
	aRegras := getRegras( cQuadro )
	
	B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO+B3D_TIPOBR
	B3D->(dbSeek(xFilial("B3D")+cCodOpe+cObr+cAno+cComp))

	if ( !empty( aRegras[2] ) )
		execRegraAll( cCodOpe, cComp, cQuadro, cObr, aRegras[1], aRegras[2], cAno )
	endif

	if ( !empty( aRegras[3] ) )
		execRegraBl( cCodOpe, cComp, cQuadro, cObr, aRegras[1], aRegras[3], cAno )
	endif

return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegras

Retorna array de regras a serem validadas

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
static function getRegras( cQuadro )

	local aRegras := {"",{},{}}
	cQuadro	:= AllTrim(cQuadro)
	Do Case
	
		Case cQuadro == "1"//Balancete
			aRegras := getRegBal()
//		Case cQuadro == "2"//Dados cadastrais
//			aRegras := aRegras
		Case cQuadro == "3"//Ativos garantidores Imobiliario
			aRegras := GetRegAgi()
		Case cQuadro == "4"//Fluxo de Caixa Trimestral
			aRegras := getRegFlx()
		Case cQuadro == "5"//Idade de Saldos - Ativo
			aRegras := GetRegIDSP()
		Case cQuadro == "6"//Lucros e Prejuízos
			aRegras := GetRegLCR()
//		Case cQuadro == "7"//Contratos Estipulados
//			aRegras := aRegras
//		Case cQuadro == "8"//Segregação do Montante de Contraprestações a Repassar
//			aRegras := aRegras
		Case cQuadro == "9"//Cobertura Assistencial
			aRegras := getRegCoA()
		Case cQuadro == "10"//Intercâmbio Eventual
			aRegras := getRegInEv()
		Case cQuadro == "11"//Movimentação de Eventos Indenizáveis
			aRegras := getRegEvIn()
		Case cQuadro == "12"//Agrupamento de Contratos
			aRegras := getRegAGC()
		Case cQuadro == "13"//Saldo da Provisão de Eventos Sinistros a Liquidar
			aRegras := getRegPES()
		Case cQuadro == "14"//Conta-Corrente Cooperado
			aRegras := GetRegCCC()
		Case cQuadro == "15"//Conta Tributo Passivo
			aRegras := GetRegCTP()
		Case cQuadro == "16"//Idade de Saldos Passivo
			aRegras := GetRegIDSA()
		Case cQuadro == "17"//Ativos Garantidores Investimento
			aRegras := GetRegInv()
		Case cQuadro == "18"//Eventos Corresponsabilidade
			aRegras := GetRegEVC()
		Case cQuadro == "19"//Fundos Comuns
			aRegras := GetRegFUC()
	EndCase

return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} execRegraAll

Executa as regras para todos registros de um compromisso do quadro

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
static function execRegraAll( cCodOpe, cComp, cQuadro, cObr, cTable, aRegras, cAno )

	local cNAlias := getNextAlias()
	local cDescQdr := ""

	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName(cTable) + " WHERE "+allTrim(cTable)+"_FILIAL = '" + xFilial(cTable) + "' AND "+allTrim(cTable)+"_CODOPE = '" + cCodOpe + ;
		"' AND "+allTrim(cTable)+"_CODOBR = '" + cObr + "' AND "+allTrim(cTable)+"_ANOCMP = '" + cAno + "' AND "+allTrim(cTable)+"_CDCOMP = '" + cComp + ;
		"' AND "+allTrim(cTable)+"_STATUS <> '2' AND D_E_L_E_T_ = ' ' "

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)

	cDescQdr := allTrim(getDescQuadDiops( cQuadro ))

	ptInternal( 1,"Central Obrigações DIOPS: Validando Regras Registro a Registro [ Operadora: "+allTrim(cCodOpe)+" - Obrigacao: "+allTrim(cObr)+" - Compromisso: "+allTrim(cComp)+"/"+allTrim(cAno)+" - Quadro: "+cDescQdr+" ]" )

	while !(cNAlias)->(Eof())
	
		(cTable)->(dbGoTo( (cNAlias)->R_E_C_N_O_ ))
	
		lRet := plObVldCri( cCodOpe, cObr, cAno, cComp, aRegras, cTable, (cNAlias)->R_E_C_N_O_, Nil, Nil, "1", {}, cDescQdr,"")

		(cNAlias)->(dbSkip())
	
	end

	ptInternal( 1,"Central Obrigações DIOPS: Fim Validacao Regras Registro a Registro [ Operadora: "+allTrim(cCodOpe)+" - Obrigacao: "+allTrim(cObr)+" - Compromisso: "+allTrim(cComp)+"/"+allTrim(cAno)+" - Quadro: "+cDescQdr+" ]" )

	(cNAlias)->(dbCloseArea())

return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} execRegraBl

Executa as regras para um bloco de registros de um compromisso do quadro

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
static function execRegraBl( cCodOpe, cComp, cQuadro, cObr, cTable, aRegras, cAno )

	local cNAlias := getNextAlias()
	local nx
	local lRet := .F.
	local cSqlRecno := ""
	local cDescQdr := allTrim(getDescQuadDiops( cQuadro ))

	ptInternal( 1,"Central Obrigações DIOPS: Validando Regras Registro em Bloco [ Operadora: "+allTrim(cCodOpe)+" - Obrigacao: "+allTrim(cObr)+" - Compromisso: "+allTrim(cComp)+"/"+allTrim(cAno)+" - Quadro: "+cDescQdr+" ]" )

	// Já posicionado no B3D
	for nx := 1 to len( aRegras )

		cMacro := aRegras[nx][3]
		lRet := &cMacro		
		cSqlRecno := "SELECT R_E_C_N_O_ FROM " + RetSqlName(cTable) + " WHERE "+allTrim(cTable)+"_FILIAL = '" + xFilial(cTable) + "' AND "+allTrim(cTable)+"_CODOPE = '" + cCodOpe +;
			"' AND "+allTrim(cTable)+"_CODOBR = '" + cObr + "' AND "+allTrim(cTable)+"_ANOCMP = '" + cAno + "' AND "+allTrim(cTable)+"_CDCOMP = '" + cComp + "' "+aRegras[nx][6]+;
			" AND D_E_L_E_T_ = ' ' "

		if ( !lRet )
		
			B3F->(dbSetOrder(7))
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlRecno),cNAlias,.F.,.T.)

			while !(cNAlias)->(Eof())

				PlObInCrit(cCodOpe,cObr,cAno,cComp,cTable,PADL(AllTrim(Str((cNAlias)->R_E_C_N_O_)),10),aRegras[nx,1],aRegras[nx,4],aRegras[nx,5],'','1','', cDescQdr )

				//Informo que o registro foi validado = Status: '1=Nao Validado;2=Valido;3=Invalido'
				TmpStaVld((cNAlias)->R_E_C_N_O_,cTable,dDataBase,Time(),Iif(!lRet,"3","2"),'1')

				(cNAlias)->(dbSkip())
			
			end
		
			(cNAlias)->(dbCloseArea())
					
		Else
			RegistroValido(cTable,cSqlRecno,aRegras[nx][1])
		
		Endif

	Next nx

	ptInternal( 1,"Central Obrigações DIOPS: Fim Validacao Regras Registro em Bloco [ Operadora: "+allTrim(cCodOpe)+" - Obrigacao: "+allTrim(cObr)+" - Compromisso: "+allTrim(cComp)+"/"+allTrim(cAno)+" - Quadro: "+cDescQdr+" ]" )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Funcao criada para definir o pergunte do schedule 

@return	aParam
				"P"		Processo
				"SIPSDE"	Nome do pergunte
				""			Alias para o relatorio
				aOrdem	Array de ordem para relatorio
				""			Titulo para relatorio
@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SchedDef()

	Local aOrdem := {}
	Local aParam := {}

	aParam := { "P","DIOPSCE",,aOrdem,"" }

Return aParam

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteCritComp

Verifica se existe alguma critica para o compromisso

@author timoteo.bega
@since 01/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteCritComp(cCodOpe,cObr,cComp,cAno)
	Local lRet			:= .T.
	Local cSql			:= ""
	Local cNAlias		:= GetNextAlias()
	Default cCodOpe	:= ""
	Default cObr		:= ""
	Default cComp		:= ""
	Default cAno		:= ""
	
	cSql := "SELECT B3F.R_E_C_N_O_ REC FROM " + RetSqlName("B3F") + " B3F " 
	cSql += "WHERE B3F_FILIAL='" + xFilial("B3F") + "' AND B3F_CODOPE='" + cCodOpe + "' AND B3F_CDOBRI='" + cObr + "' AND B3F_ANO='" + cAno + "' AND B3F_CDCOMP='" + cComp + "' AND B3F_STATUS='1' AND B3F.D_E_L_E_T_=' '"
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	If !(cNAlias)->(Eof())
	
		lRet := .T.

	EndIf	

	(cNAlias)->(dbCloseArea())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} StatusCompEnvio

Atualiza o status do compromisso como 3-Pronto para Envio

@author timoteo.bega
@since 01/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function StatusCompEnvio(cCodOpe,cObr,cComp,cAno)
	Default cCodOpe	:= ""
	Default cObr		:= ""
	Default cComp		:= ""
	Default cCano		:= ""

	B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO+B3D_TIPOBR
	If B3D->(dbSeek(xFilial("B3D")+cCodOpe+cObr+cAno+cComp+"3"))//3-DIOPS

		RecLock("B3D",.F.)
		B3D->B3D_STATUS := "3"//1=Pendente Envio;2=Criticado;[3]=Pronto para o Envio;4=Em processamento ANS;5=Criticado pela ANS;6=Finalizado
		msUnLock()

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RegistroValido

Funcao criara para marcar o registro como valido (status=2) para validacao em bloco

@author timoteo.bega
@since 17/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RegistroValido(cTable,cSql,cCodCri)
	Local cNAlias		:= GetNextAlias()
	Local cCampo		:= ""
	Local cCampo2		:= ""
	Local cCampo3		:= ""
	Local cCampo4		:= ""
	Local cCampo5		:= ""
	Default cTable		:= ""
	Default cSql		:= ""
	Default cCodCri		:= ""

	B3F->(dbSetOrder(7))
	
	If !Empty(cTable) .And. !Empty(cSql)
	
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
		cCampo := cTable + "->" + cTable + "_STATUS"
		cCampo2:= cTable + "->" + cTable + "_DTINVL"
		cCampo3:= cTable + "->" + cTable + "_HRINVL"
		cCampo4:= cTable + "->" + cTable + "_DTTEVL"
		cCampo5:= cTable + "->" + cTable + "_HRTEVL"

		While !(cNAlias)->(Eof())

			nRec	:= (cNAlias)->R_E_C_N_O_
			(cTable)->(dbGoTo(nRec))

			If &cCampo <> '3'
				RecLock(cTable,.F.)
				&cCampo := "2"
				&cCampo2:= dDataBase 
				&cCampo3:= Time()
				&cCampo4:= dDataBase
				&cCampo5:= Time()
				msUnLock()			

				// Limpa crítica do B3D
				PLOBCORCRI(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cTable,PADL(AllTrim(Str(nRec)),10),cCodCri,'1')

			EndIf
			
			(cNAlias)->(dbSkip())

		EndDo
		
		(cNAlias)->(dbCloseArea())
	
	EndIf
	
Return
