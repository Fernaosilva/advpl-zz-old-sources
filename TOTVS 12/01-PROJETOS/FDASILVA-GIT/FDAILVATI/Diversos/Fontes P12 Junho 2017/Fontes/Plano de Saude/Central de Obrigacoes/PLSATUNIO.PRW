#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PLSMGER.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE MVCERRCOD		5
#DEFINE MVCERRDES		6
#DEFINE MVCERRSOL		7
#DEFINE PDTE_VALID		"1" // Pendente Validacao
#DEFINE VALIDO			"2" // Valido
#DEFINE INVALIDO			"3" // Invalido
#DEFINE ENV_ANS			"4" // Enviado ANS
#DEFINE CRIT_ANS			"5" // Criticado ANS
#DEFINE ACAT_ANS			"6" // Acatado ANS
#DEFINE CANCELADO		"7" // Cancelado
#DEFINE JOB_VALID		"1" // Job Validacao
#DEFINE ESPELHO_COMP	"2" // Comparacao de Espelhos
#DEFINE ARQ_RETORNO		"3" // Arquivo Retorno
#DEFINE SIB_INCLUIR		"1" // Incluir
#DEFINE SIB_RETIFIC		"2" // Retificar
#DEFINE SIB_MUDCONT		"3" // Mud.Contrat
#DEFINE SIB_CANCELA		"4" // Cancelar
#DEFINE SIB_REATIVA		"5" // Reativar

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSAtuNIO

Realiza a atuazacao do NIO apos uma alteracao no PLS

@param cAlias		Nome da Area de trabalho ativa
@param aDados		Lista dos campos que serao atualizados
@param nOpc			Operacao que sera executada
@param dDtRef		Data de referencia recebida por parametro
@param lRotBloq	Em conjunto com lBloqueio indica se e uma operacao de bloqueio/desbloqueio
@param lBloqueio	Indicacao de bloqueio / desbloqueio do beneficiario
@param aDadCob		Matriz de cobertura do beneficiario
@param aCrit		Matriz de críticas geradas no processo
@param lTransf		Indica que e uma operacao de transferência de beneficiario
@param lOriTran	Indica que e a origem da transferência
@param lSoValid	Indica se ira somemente .T. validar ou .F. tambem gravar
@param lManCCO		Incica se mantera .T. ou nao .F. o CCO do beneficiario
@param lEnviaOpe	//TODO Everton

@return lRetorno Retorna .T. Verdadeiro para atualizacao realizada com sucesso, senao retorna .F. Falso

@author TOTVS PLS Team
@since 08/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSAtuNIO(cAlias,aDados,nOpc,dDtRef,lRotBloq,lBloqueio,aDadCob,aCrit,lTransf,lOriTran,lSoValid,lManCCO,lEnviaOpe)
Local lRetorno			:= .F.//Variavel de retorno
Private __cError 	:= ""//Variavel privada a ser atualizada com informacao de erro
Private __cCallStk	:= ""//Variavel privada a ser atualizada com informacao da pilha de chamada

Default cAlias		:= ""
Default nOpc			:= 3
Default dDtRef		:= STOD("")
Default lRotBloq		:= .F.
Default lBloqueio	:= .F.
Default lTransf 		:= .F.
Default lOriTran 	:= .F.
Default lSoValid		:= .F.
Default lManCCO		:= .F.
Default lEnviaOpe	:= .T.
Default aDados		:= {}
Default aDadCob		:= {}
Default aCrit			:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama ponto de entrada logo apos a gravacao de todas as tabelas...       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLPRENIO")
	ExecBlock("PLPRENIO",.f.,.f.,{cAlias,aDados,nOpc,dDtRef,lRotBloq,lBloqueio,aDadCob,aCrit,lTransf,lOriTran,lSoValid,lManCCO,lEnviaOpe})
Endif


//bBlock := ErrorBlock( { |e| ChecErro(e) } )
//BEGIN SEQUENCE

	BEGIN TRANSACTION

	//Prepara os dados para chamar model
	If cAlias == "B3J"
	
		lRetorno := PLAtNIOPro(cAlias,aDados,nOpc)
	
	ElseIf cAlias == "B3K"
		
		lRetorno := PLAtNIOBen(cAlias,aDados,nOpc,dDtRef,lRotBloq,lBloqueio,aDadCob,aCrit,lTransf,lOriTran,lSoValid,lManCCO,lEnviaOpe)

	ElseIf cAlias == "B3O"
				
		lRetorno := PLAtNIOCar(cAlias,aDados,nOpc,dDtRef,aDadCob)
				
	EndIf			
		
	END TRANSACTION
//	Recover
	//disarmTransaction()	
//	PObrInErro()
			
//END SEQUENCE

//ErrorBlock(bBlock)
			
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro e pilha de chamado atulizando as variaveis __cError e __cCallStk
As variaveis devem ser definidas como private nas rotinas que irao ter o controle SEQUENCE implementado

@param e objeto erro

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e)

__cError := e:Description
__cCallStk := e:ErrorStack
Break

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLNioDeSin

1 - Remove as despesas da tabela sintetica
2 - Decrementa 

@param nOpc		Operacao que esta sendo realizada 3-Inclusao, 4-Alteracao e 5-Exclusao
@param cCodOpe	Numero de registro da operadora na ANS 
@param cCodPro	Chave do cadastro de produto 
@param cMatric	Matricula do beneficiario

@return lRetorno Retorna .T. Verdadeiro para atualizacao realizada com sucesso, senao retorna .F. Falso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLNioDeSin(nOpc,cCodOpe,cCodPro,cMatric)
Local lRetorno		:= .T.	//Variavel de retorno
Local nAtuCob		:= 0	//Indice para percorrer a matriz de cobertura
Local aAtuCob		:= {}	//Matriz que ira receber as coberturas do beneficiario
DEFAULT nOpc		:= 3
DEFAULT cCodOpe	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cMatric	:= ""

If CarregaDesp(cCodOpe,cCodPro,cMatric)
	
	While !TRBDES->(Eof())

		cCodObr := TRBDES->B3D_CDOBRI
		cAno := TRBDES->B3D_ANO
		cCodComp := TRBDES->B3D_CODIGO
		cItem := IIf(Empty(alltrim(TRBDES->B3L_CLAAMB)),TRBDES->B3L_CLAINT,TRBDES->B3L_CLAAMB)
		cEstado := TRBDES->B3L_UF
		cTriRec := TRBDES->B3L_TRIREC
		cRecno := TRBDES->B3LRECNO
		cTriOco := TRBDES->B3L_TRIOCO
		nQtdEve := TRBDES->B3L_QTDEVE
		nQtdDesp := TRBDES->B3L_VLREVE
		cTipConAnt := TRBDES->B3L_FORCON
		cSegAnt := TRBDES->B3L_SEGMEN
		
		//Faco a dessintetizacao da despesa
		PLSAtuB3M(cCodOpe,cTipConAnt,cSegAnt,cEstado,cItem,cTriRec,cTriOco,nQtdEve,nQtdDesp,.F.,.T.)
	
		//Se nao for exclusao, adiciono na fila para ser sintetizado novamente
		If nOpc == K_Alterar
			PlsIncFila(cCodOpe,cCodObr,cAno,cCodComp,"B3L",cRecno)
		EndIf

		TRBDES->(DbSkip())
			
	EndDo //!TRBDES->(Eof())

EndIf //CarregaDesp(cCodOpe,cCodPro)

TRBDES->(dbCloseArea())

//busco as carências deste beneficiario
If CarregaCober(cCodOpe,cCodPro)

	While !TRBCOB->(Eof())
		
		cItem := TRBCOB->B3O_ITEM
		cEstado := "FC"
		cTriRec := TRBCOB->B3D_ANO + SubStr(TRBCOB->B3D_CODIGO,2,2)
		
		//Subtraio o beneficiario do item da carencia
		B3M->(DbSetOrder(2))
		If B3M->(MsSeek(xFilial("B3M")+cCodOpe+cTipConAnt+cSegAnt+cEstado+cItem+cTriRec))
			
			RecLock("B3M",.F.)
			B3M->B3M_QTDBEN	:= MAX(B3M->B3M_QTDBEN - int(TRBBEN->QTDEZZZ),0)		
			B3M->(MsUnlock())
		
		EndIf

		//Se nao for exclusao digo que o compromisso deve sintetizar os beneficiarios
		If nOpc == K_Alterar .AND. (Len(aAtuCob)==0 .OR. aScan(aAtuCob,{|x| x[1]==cCodOpe .AND. x[2]==cCodObr .AND. x[3]==cAno .AND. x[4]==cCodComp }) > 0)
			aAdd(aAtuCob,{cCodOpe,cCodObr,cAno,cCodComp})
		EndIf
		TRBCOB->(DbSkip())
	
	EndDo //!TRBCOB->(Eof())

	//Se houve alguma atualizacao de cobertura, marco para resintetizar os beneficiarios dos compromissos
	For nAtuCob := 1 to Len(aAtuCob)
		AtuCompBen(aAtuCob[nAtuCob][1],aAtuCob[nAtuCob][2],aAtuCob[nAtuCob][3],aAtuCob[nAtuCob][4])
	Next nAtuCob

EndIf //CarregaCober()
					
TRBCOB->(dbCloseArea())

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaDesp

Cria a area de trabalho de despesas (B3L) vinculada ao compromisso (B3D) 
Pode vincular ao beneficiario (B3K) se a matricula for informada

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodPor		Chave do cadastro de produto
@param cMatric		Matricula do beneficiario

@return lRetorno	Retorna .T. verdadeiro se retornou registro na area de trabalhoa, senao retorna .F. falso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaDesp(cCodOpe,cCodPro,cMatric)
Local lRetorno		:= .T.//Variavel de retorno
Local cSql			:= ""	//Query a ser executada
DEFAULT cCodOpe	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cMatric	:= ""

cSql := "SELECT "
cSql += " B3D_CODOPE, B3D_CDOBRI, B3D_ANO, B3D_CODIGO"
cSql += " ,B3L_UF,B3L_TRIREC,B3L_TRIOCO,B3L_QTDEVE,B3L_FORCON, B3L_SEGMEN  "
cSql += " ,B3L_VLREVE," + RetSqlName("B3L") + ".R_E_C_N_O_ B3LRECNO "
cSql += " ,B3L_CLAAMB,B3L_CLAINT "
cSql += " FROM " + RetSqlName("B3L") + " " 
If Empty(cMatric)
	cSql += "	," + RetSqlName('B3K') + " "
EndIf
cSql += "	," + RetSqlName('B3D') 
cSql += "	," + RetSqlName('B3A')
cSql += " WHERE "
//Compromisso
cSql += "	B3A_FILIAL = '" + xFilial('B3A') + "' "
cSql += "	AND B3D_FILIAL = '" + xFilial('B3D') + "' "
cSql += "	AND B3A_CODIGO = B3D_CDOBRI"
cSql += "	AND B3D_CODOPE = '"+ cCodOpe +"'"
cSql += "	AND B3D_STATUS < '3' "
cSql += "	AND B3D_TIPOBR = '1' "
cSql += "	AND B3A_ATIVO = '1' "
cSql += "	AND " + RetSqlName('B3A') + ".D_E_L_E_T_ = ' ' "
cSql += "	AND " + RetSqlName('B3D') + ".D_E_L_E_T_ = ' ' "
//Beneficiario
If Empty(cMatric)
	cSql += "AND B3K_FILIAL = '" + xFilial('B3K') + "' "
	cSql += "AND B3K_CODOPE = '"+ cCodOpe +"'"
	cSql += "AND B3K_CODPRO ='" + cCodPro + "' "
	cSql += "AND B3K_STATUS = '2' "
	cSql += "AND " + RetSqlName('B3K') + ".D_E_L_E_T_ = ' ' "
	cSql += "AND B3L_MATRIC = B3K_MATRIC "
Else
	cSql += "AND B3L_MATRIC ='" + cMatric + "' "
EndIf
//Despesa
cSql += " AND B3L_FILIAL = '" + xFilial("B3L") + "' "
cSql += " AND B3L_CODOPE = '"+ cCodOpe +"'"
cSql += " AND B3L_CODOBR = B3D_CDOBRI "
cSql += " AND B3L_ANOCMP = B3D_ANO "
cSql += " AND B3L_CDCOMP = B3D_CODIGO "
cSql += " AND B3L_STATUS = '2' "
cSql += " AND " + RetSqlName('B3L') + ".D_E_L_E_T_ = ' ' "
//ordenacao
cSql += " ORDER BY "
cSql += "	B3D_CODOPE, B3D_CDOBRI, B3D_ANO, B3D_CODIGO, B3D_VCTO "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBDES",.F.,.T.)

If !TRBDES->(Eof())
	lRetorno := .T.
Else
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaCober

Cria a area de trabalho de coberturas (B3O) vinculada ao compromisso (B3D) 
Pode vincular ao beneficiario (B3K) se a matricula for informada

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodPor		Chave do cadastro de produto
@param cMatric		Matricula do beneficiario

@return lRet		Retorna .T. verdadeiro se retornou registro na area de trabalhoa, senao retorna .F. falso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaCober(cCodOpe,cCodPro,cMatric)
Local lRetorno		:= .T.//Variavel de retorno
Local cSql			:= ""//Query a ser executada
DEFAULT cCodOpe	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cMatric	:= ""

cSql := "SELECT "
cSql += "	B3O_ITEM" 
cSql += "	,B3D_CODOPE,B3D_CDOBRI,B3D_ANO,B3D_CODIGO" 
cSql += "	,SUM(B3O_DIACOB) / 90 QTDEZZZ "
cSql += "FROM "
cSql += "	 " + RetSqlName('B3O') + " "
cSql += "	," + RetSqlName('B3K') + " "
cSql += "	," + RetSqlName('B3D') 
cSql += "	," + RetSqlName('B3A')
cSql += " WHERE "
//Compromisso
cSql += "	B3A_FILIAL = '" + xFilial('B3A') + "' "
cSql += "	AND B3D_FILIAL = '" + xFilial('B3D') + "' "
cSql += "	AND B3A_CODIGO = B3D_CDOBRI"
cSql += "	AND B3D_CODOPE = '"+ cCodOpe +"'"
cSql += "	AND B3D_STATUS < '3' "
cSql += "	AND B3D_TIPOBR = '1' "
cSql += "	AND B3A_ATIVO = '1' "
cSql += "	AND " + RetSqlName('B3A') + ".D_E_L_E_T_ = ' ' "
cSql += "	AND " + RetSqlName('B3D') + ".D_E_L_E_T_ = ' ' "
//Beneficiario
If Empty(cMatric)
	cSql += "	AND B3K_FILIAL = '" + xFilial('B3K') + "' "
	cSql += "	AND B3K_CODOPE = B3D_CODOPE "
	cSql += "	AND B3K_CODPRO ='" + cCodPro + "' "
	cSql += "	AND B3K_STATUS = '2' "
	cSql += "	AND " + RetSqlName('B3K') + ".D_E_L_E_T_ = ' ' "
Else
	cSql += "AND B3L_MATRIC ='" + cMatric + "' "
EndIf
//Coberturas
cSql += "	AND B3O_FILIAL = '" + xFilial('B3O') + "' "
cSql += "	AND B3O_MATRIC = B3K_MATRIC "
cSql += "	AND B3O_CODOPE = B3D_CODOPE "
cSql += "	AND B3O_CDOBRI = B3D_CDOBRI "
cSql += "	AND B3O_ANO  = B3D_ANO "
cSql += "	AND B3O_CDCOMP = B3D_CODIGO "
cSql += "	AND " + RetSqlName('B3O') + ".D_E_L_E_T_ = ' ' "

cSql += "GROUP BY "
cSql += "	B3D_CODOPE,B3D_CDOBRI,B3D_ANO,B3D_CODIGO,B3O_ITEM "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOB",.F.,.T.)

If !TRBCOB->(Eof())
	lRetorno := .T.
Else
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuCompBen

Marca para resintetizar os beneficiarios dos compromissos

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp	Chave do compromisso

@return lRetorno	Retorna .T. verdadeiro se retornou registro na area de trabalhoa, senao retorna .F. falso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtuCompBen(cCodOpe,cCodObr,cAno,cCodComp)
Local lRetorno		:= .T.//Variavel de retorno
Local cSql			:= ""//Query a ser executada
Local nRet			:= 0//Retorna status da execucao Menor que 0 (Zero) indica erro
DEFAULT cCodOpe	:= ""
DEFAULT cCodObr	:= ""
DEFAULT cAno		:= ""
DEFAULT cCodComp	:= ""

cSql := " UPDATE " + RetSqlName('B3D') + " SET B3D_SNTBEN='1' "
cSql += " WHERE "
cSql += "	B3D_FILIAL = '" + xFilial('B3D') + "' "
cSql += "	AND B3D_CODOPE = '" + cCodOpe + "' "
cSql += "	AND B3D_CDOBRI = '" + cCodObr + "' "
cSql += "	AND B3D_ANO  = '" + cAno + "' "
cSql += "	AND B3D_CODIGO  ='" + cCodComp + "' "

nRet := TCSQLEXEC(cSql)
If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
	nRet := TCSQLEXEC("COMMIT")
Endif

lRetorno := nRet >= 0

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuCompBen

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

aParam := { "P","SIPSDE",,aOrdem,"" }

Return aParam

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuCompBen

Rotina que atualiza as coberturas do beneficiario quando ha bloqueio/desbloqueio

@param cCodOpe		Numero de registro da operadora na ANS
@param cDataRef	Data de referencia da atualizacao
@param cMatric		Matrícula do beneficiario
@param lBloqueio	Indica se e uma operacao de bloqueio
@param aDadCob 	Matriz com as coberturas do beneficiario
@param dDatInc		Data de inclusao do beneficiario
@param lRotBloq	Indica se e uma rotina de bloqueio

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlsAtuCob(cCodOpe,cDataRef,cMatric,lBloqueio,aDadCob,dDatInc,lRotBloq)
Local lRetorno		:= .T.
Local dDtIniTri	:= STOD(DataTrimestre(cDataRef,"1"))
Local dDtFinTri	:= STOD(DataTrimestre(cDataRef,"2"))
Local cTriRec 	:= DataTrimestre(cDataRef)
Local cCodObri		:= ""
Local cAnoComp		:= SubStr(cTriRec,1,4)
Local cSazComp		:= ""
Local cCodComp		:= ""
Local nI				:= 0
Local nDiasCob		:= 0
Local nOpcCob		:= MODEL_OPERATION_UPDATE
Local lCompFut		:= .F.

Default cCodOpe	:= DTOS("")	
Default cDataRef	:= DTOS(dDataBase)
Default cMatric	:= DTOS("")	
Default lBloqueio:= .F.	
Default aDadCob	:= {} //Recarrega cobertura
Default dDatInc	:= DTOS("")
Default lRotBloq	:= .F. //Recarrega cobertura	

	B3A->(dbSetOrder(2))//B3A_FILIAL + B3A_CODOPE + B3A_TIPO + B3A_ATIVO
	B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO
	B3O->(DbSetOrder(1))//B3O_FILIAL+B3O_CODOPE+B3O_CDOBRI+B3O_CDCOMP+B3O_ANO+B3O_MATRIC+B3O_ITEM
	If B3A->(dbSeek(xFilial("B3A")+cCodOpe+'1'+'1'))
		cCodObri := B3A->B3A_CODIGO
		cSazComp := B3A->B3A_SZNLDD
	
		If B3D->(dbSeek(xFilial('B3D')+cCodOpe+cCodObri+Left(cTriRec,4)+"0"+Right(cTriRec,2)))

			Do While !B3D->(Eof()) .AND. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI) == xFilial('B3D')+cCodOpe+cCodObri

				cAnoComp := B3D->B3D_ANO
				cCodComp := B3D->B3D_CODIGO	
				//Se o compromisso ja esta finalizado vai pro proximo
				If B3D->B3D_STATUS == '6'
					B3D->(DbSkip())
					Loop
				EndIf
				
				//Apago as coberturas antigas
				If B3O->(MsSeek(xFilial("B3O")+cCodOpe+cCodObri+cAnoComp+cCodComp+cMatric))

					Do While !B3O->(Eof()) .AND. B3O->(B3O_FILIAL+B3O_CODOPE+B3O_CDOBRI+B3O_CDCOMP+B3O_ANO+B3O_MATRIC) == xFilial("B3O")+cCodOpe+cCodObri+cCodComp+cAnoComp+cMatric
					
						nOpcCob := MODEL_OPERATION_DELETE
						If !PLSNioInCo(,,,,,,,nOpcCob)
							PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPEXP(ATUNIO): nao foi possivel incluir carencia para: " + cMatric,ARQUIVO_LOG)
						EndIf
						B3O->(DbSkip())						
					EndDo
				EndIf
				//Insiro as coberturas novas se nao for um compromisso futuro (compromisso atual) ou
				//se nao e um bloqueio no compromisso futuro (nesse caso so preciso excluir a cobertura)
				If !lCompFut .OR. (lCompFut .AND. !lBloqueio)
					nLen := Len(aDadCob)
					nOpcCob := MODEL_OPERATION_INSERT
					For nI := 1 to nLen
						cCodOpe := aDadCob[nI,1] 
						cMatric := aDadCob[nI,2]
						cItem := aDadCob[nI,3]
						
						If lRotBloq
							If lBloqueio //Se for bloqueio deixo so a cobertura ate a data de bloqueio
							
								nSubDias := DateDiffDay(dDtFinTri,STOD(cDataRef))
								nDiasCob := Max(aDadCob[nI,4] - nSubDias,0)
		
							Else //Se for desbloqueio deixo o período cheio como coberto (considerando a data de inclusao)
									
								If lCompFut
									nDiasCob := DateDiffDay(dDtFinTri,Max(dDtIniTri,dDatInc))
								Else
									nDiasCob := aDadCob[nI,4]
								EndIf
								
							EndIf
						Else
							nDiasCob := aDadCob[nI,4]
						EndIf
						
						cAno := SubStr(cTriRec,1,4)
					
						If !PLSNioInCo(cCodOpe,cMatric,cItem,nDiasCob,cCodObri,cCodComp,cAno,nOpcCob)
							PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPEXP(ATUNIO): nao foi possivel incluir carencia para: " + cMatric,ARQUIVO_LOG)
						EndIf
							
					Next nI
				EndIf
				
				B3D->(DbSkip())
				lCompFut := .T.
				//Ajustos as datas de inicio de trimestre e de referencia
				nTrim := Val(B3D->B3D_CODIGO)
				If nTrim <= 4
					nMes := nTrim + 2 * (nTrim-1) //Formula que calcula o mês inicial a partir do codigo. ex. Comprom 04 -> 4 + 2 * (4-1) ==  Mês 10 
					dDtIniTri := STOD(B3D->B3D_ANO + StrZero(nMes,2) + "01")
					dDtFinTri	:= STOD(DataTrimestre(DTOS(dDtIniTri),"2"))
				EndIf
			EndDo		
		
		EndIf
		
	EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataTrimestre

Funcao criada para transformar a data em trimestre valido para o SIP

@param cData	Data (AAAAMMDD) que sera transformata em trimestre (AAAAMM) ou AAAAMMDD inicial ou final do trimestre
@param cOpc	Controla o tipo de retorno que sera dado: 	"1" - Retorno da data AAAAMMDD inicial; Outros valores monto o retorno do trimestre AAAAMM
																
@return cTrimestre Data formatada

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------

Static Function DataTrimestre(cData,cOpc)
Local nTrimestre	:= 0
Local cTrimestre	:= ""
Local aPeriodos	:= {}
Default cData		:= DTOS(dDataBase)
Default cOpc		:= ""// "" - AAAADD, "1" - AAAAMMDD inicial, "2" - AAAAMMDD final

aAdd(aPeriodos,{"01","02","03"})
aAdd(aPeriodos,{"04","05","06"})
aAdd(aPeriodos,{"07","08","09"})
aAdd(aPeriodos,{"10","11","12"})

//Identifico o trimestre que pertence a data
nTrimestre := Ascan( aPeriodos,{|x| x[1] == Substr(cData,5,2) .Or. x[2] == Substr(cData,5,2) .Or. x[3] == Substr(cData,5,2)})

If cOpc == "1"//monto o retorno da data AAAAMMDD inicial

	cTrimestre := SubStr(cData,1,4)
	cTrimestre += aPeriodos[nTrimestre,1]
	cTrimestre += "01"

ElseIf cOpc == "2"//monto o retorno da data AAAAMMDD final

	cTrimestre := SubStr(cData,1,4)
	cTrimestre += aPeriodos[nTrimestre,3]
	If nTrimestre == 1
		If SubStr(cTrimestre,5,2) == "02"
			If Val(SubStr(cTrimestre,1,4)) % 4 == 0
				cTrimestre += "29"
			Else
				cTrimestre += "28"
			EndIf
		Else
			cTrimestre += "31"
		EndIf
	Else 
		If SubStr(cTrimestre,5,2) $ "04,06,09,10"
			cTrimestre += "30"
		Else
			cTrimestre += "31"
		EndIf
	EndIf

Else//monto o retorno do trimestre AAAAMM
	cTrimestre := Substr(cData,1,4)+PADL(Alltrim(Str(nTrimestre)),2,"0")
EndIf

Return cTrimestre

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuCompBen

Funcao criada para Controlar a atualizacao dos Produtos no NIO

@param cAlias	area de trabalho ativa
@param aDados	Matriz com os dados do produto que sera atualizado
@param nOpc		Operacao que sera executada	
																
@return lRet Indica se a operacao foi executada com sucesso

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLAtNIOPro(cAlias,aDados,nOpc)
Local lRetorno		:= .T.
Local lExist		:= .F.
Local lMudaCon		:= .F.
Local lMudaSeg		:= .F.
Local cModel 		:= "PLSMVCPRO"
Local cStruct		:= "B3JMASTER"
Local cCodOpe		:= ""
Local cCodPro		:= ""
Local cTipConAnt	:= ""
Local cSegAnt		:= ""
Local nI 			:= 0

Local oModel		:= Nil

	//Verifico se a Segmentacao foi alterada. Caso tenha sido, preciso mover os dados sinteticos do produto para a nova segmentacao
	If !Empty(RetValor('B3J_SEGMEN', aDados))
		lMudaSeg := .T.
		//Recupero a segmentacao antiga se o chamado vier do cadastro de segmentacao
		cSegAnt := RetValor('B3J_SEGMEN_ANT', aDados)
	EndIf
	//Verifico se a Forma de Contratacao foi alterada. Caso tenha sido, preciso mover os dados sinteticos do produto para a nova segmentacao
	If !Empty(RetValor('B3J_FORCON', aDados))
		lMudaCon := .T.
	EndIf
	cCodPro := RetValor('B3J_CODIGO', aDados)
	cCodOpe := RetValor('B3J_CODOPE', aDados)
		
	//Posiciono no produto do SIP 
	If !Empty(cCodOpe+cCodPro)
		
		B3J->(DbSetOrder(1)) //B3J_FILIAL+B3J_CODOPE+B3J_CODIGO
		lExist := B3J->(MsSeek(xFilial("B3J")+cCodOpe+cCodPro))
	
		//Ativa model
		oModel	:= FWLoadModel( cModel )
	
			If !lExist
				nOpc := K_Incluir
				nOpcMVC := MODEL_OPERATION_INSERT
			ElseIf nOpc == K_Incluir 
				nOpcMVC := MODEL_OPERATION_INSERT
			ElseIf nOpc == K_Excluir 
				nOpcMVC := MODEL_OPERATION_DELETE
			ElseIf nOpc == K_Alterar
				nOpcMVC := MODEL_OPERATION_UPDATE
			EndIf 
				
			oModel:SetOperation( nOpcMVC )
			oModel:Activate()
	
			//Condicoes para atualizar os dados sinteticos
			// Mudanca de Segmentacao
			// Mudanca de Forma de contratacao
			lAtuSint := nOpc != K_Incluir .AND. (lMudaSeg .OR. lMudaCon)
			
			If lAtuSint
				//Guardo o segmento atual antes de altera-lo
				cCodOpe := oModel:GetValue( cStruct, "B3J_CODOPE")
				cCodPro := oModel:GetValue( cStruct, "B3J_CODIGO")
				cSegAnt := oModel:GetValue( cStruct, "B3J_SEGMEN")
				cTipConAnt := oModel:GetValue( cStruct, "B3J_FORCON")
			EndIf
			
			//Atualizo o Produto no NIO
			//Preencho o model com os dados que vieram da rotina
			If nOpc != K_Excluir
				nLen := Len(aDados)
				For nI := 1 to nLen
					//Verifico se o campo e desse model. Em alguns casos, como Beneficiario, tem campos do produto no array que nao devem ser gravados.
					If cAlias == SubStr(aDados[nI,1],1,3)

						oModel:SetValue( cStruct, aDados[nI,1], aDados[nI,2] )

					EndIf
				Next nI
			EndIf
			
			If oModel:VldData()
				oModel:CommitData()
				lRetorno := .T.
			Else
				aErro := oModel:GetErrorMessage()
			EndIf
		
			oModel:DeActivate()
			oModel:Destroy()
			FreeObj(oModel)
			oModel := Nil
			DelClassInf()
			
			If lRetorno .AND. lAtuSint
				lRetorno := PLNioDeSin(nOpc,cCodOpe,cCodPro,cTipConAnt,cSegAnt)
			EndIf
	
	EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetValor

Funcao criada para retornar o valor de um campo que esta dentro do array

@param cCampo		Campo que esta contido na posicao 1 do array
@param aValores	Matriz que contem [Nome_campo][Valor_campo]
																
@return xValor Retorna o valor do campo

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetValor(cCampo, aValores)
Local xValor 	:= ""

Local nPos 	:= 0

Default cCampo 	:= ""
Default aValores := {}

If Len(aValores) > 0 
	nPos := aScan(aValores,{|x|x[1] == cCampo })
	If nPos > 0
		xValor := aValores[nPos][2] 
	EndIf
EndIf

Return xValor

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SetValor

Funcao criada para atualizar o valor de um campo que esta dentro do array

@param cCampo		Campo que esta contido na posicao 1 do array
@param aValores	Matriz que contem [Nome_campo][Valor_campo]
@param xValor		Novo valor a ser atribuido

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SetValor(cCampo, aValores, xValor)
Local nPos	:= 0

Default cCampo 	:= ""
Default aValores	:= {}
Default xValor 	:= ""

If Len(aValores) > 0 
	nPos := aScan(aValores,{|x|x[1] == cCampo })
	If nPos > 0
		aValores[nPos][2] := xValor
	Else
		aAdd(aValores,{cCampo,xValor})
	EndIf
EndIf

Return

/*
Funcao criada para Controlar a atualizacao dos Produtos no NIO

Parametro

*/
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLAtNIOBen

Funcao criada para Controlar a atualizacao dos Beneficiarios no NIO

@param cAlias		Alias da tabela de beneficiarios B3K
@param aDados		Matriz com dados que serao gravados
@param nOpc			Operacao (Inclusao, alteracao ou exclusao)
@param dDtRef		Data de referência da operacao
@param lRotBloq 	Indica se o processo veio da rotina de Bloqueio/Desbloqueio
@param lBloqueio	Indica se e Bloqueio (.T.) ou Desbloqueio (.F.)
@param aDadCob		Dados da cobertura do beneficiario
@param aCrit		Array com as críticas geradas durante o processo de validacao e gravacao
@param lTransf		Indica se o processo veio da rotina de transferência
@param lOriTran	Indica se e a origem da transferência
@param lSoValid	Indica se a rotina foi chamada so para validar os dados.

@return lRet		Retorna .T. se a gravacao foi executada e .F. se houve erro na gravacao.

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLAtNIOBen(cAlias,aDados,nOpc,dDtRef,lRotBloq,lBloqueio,aDadCob,aCrit,lTransf,lOriTran,lSoValid,lManCCO,lEnviaOpe)
Local lRetorno			:= .F.
Local lExist			:= .F.
Local lAtuCob 		:= .F.
Local cModel 			:= "PLSMVCBENE"
Local cRegAns			:= ""
Local cCodPro			:= ""
Local cDesOpe			:= ""
Local cCampos			:= ""
Local cHoraMov			:= Time() 
Local nI 				:= 0
Local nOpcMVC 		:= MODEL_OPERATION_UPDATE
Local lUsaSIB			:= "2" $ GetNewPar("MV_PLSTIPO","") 
Local lSIBSincrono	:= "2" $ GetNewPar("MV_PLOBRSI","1,2") 
//So valido sincrono qndo o parâmetro manda e a gravacao tbm e sincrona.
Local lVldSibSin		:= "2" $ GetNewPar("MV_PLVLDSI","2") .AND. lSIBSincrono 
Local lGrvCritic		:= GetNewPar("MV_PLGRCRI",.T.) //Indica se pode gravar o registro mesmo com críticas.
Local lAltCancel		:= GetNewPar("MV_PLATCAN",.F.) //Indica se beneficiarios inativos enviarao retificacoes para a ANS
Local lBenVld			:= .F.
Local lVld				:= .T.
Local aDadosAlt		:= {}

Default cAlias 		:= ""
Default nOpc 			:= 1
Default dDtRef 		:= STOD("")
Default lRotBloq 	:= .F.
Default lBloqueio	:= .F.
Default lTransf 		:= .F.
Default lOriTran 	:= .F.
Default lSoValid		:= .F.
Default lManCCO		:= .F.
Default lEnviaOpe	:= .T.
Default aDados 		:= {}
Default aDadCob 		:= {}
Default aCrit 		:= {}

	lGrava := !lSoValid
	
	B3X->(DbSetOrder(1)) //B3X_FILIAL+B3X_BENEF+B3X_CAMPO
	
	//Recupera valores
	cMatric	:= RetValor('B3K_MATRIC', aDados)  
	cMatAnt	:= RetValor('B3K_MATANT', aDados)  
	cNome		:= RetValor('B3K_NOMBEN', aDados)  
	cRegAns	:= RetValor('B3K_CODOPE', aDados)   
	cCodPro	:= RetValor('B3K_CODPRO', aDados)  
	cMotBlo	:= RetValor('B3K_MOTBLO', aDados)  
	dDatInc	:= RetValor('B3K_DATINC', aDados)  
	dDatBlo	:= RetValor('B3K_DATBLO', aDados)  
	dDatRea	:= RetValor('B3K_DATREA', aDados)  
	cTraDes	:= RetValor('B3K_TRADES', aDados)  
	cTraOri	:= RetValor('B3K_TRAORI', aDados)  
	cSitAns	:= RetValor('B3K_SITANS', aDados)  
	
	//Posiciono no beneficiario da Central (no destino do desmembramento eu uso a matrícula de origem)
	B3K->(DbSetOrder(1)) //B3K_FILIAL+B3K_CODOPE+B3K_MATRIC
	lExist := B3K->(MsSeek(xFilial("B3K")+cRegAns+IIf(lManCCO .AND. !lOriTran,cTraOri,cMatric) ))
	
	//Ativa model
	oModel	:= FWLoadModel( cModel )

	If nOpc == K_Excluir 
		nOpcMVC := MODEL_OPERATION_DELETE
	ElseIf lExist 
		nOpcMVC := MODEL_OPERATION_UPDATE		
	Else
		nOpc := K_Incluir
		nOpcMVC := MODEL_OPERATION_INSERT
	EndIf 
		
	oModel:SetOperation( nOpcMVC )
	oModel:Activate()
		
	//Preencho o model com os dados que vieram da rotina
	If nOpc != K_Excluir
		
		PreencheModel(cAlias,@oModel,aDados,aDadosAlt)
		
	EndIf

	//Verifico a operacao e chamo a validacao do SIB se necessario
	If lUsaSib .AND. lEnviaOpe
		
		lBenNaAns := PlBenNaANS(oModel)
		//Opcao de criticas que serao validadas
		cDesOpe := RetOpeSIB(lTransf,lOriTran,lRotBloq,lBloqueio,nOpc,lManCCO,lBenNaAns)
		
		//Incluo a alteracao de matricula qndo e desmembramento
		If lManCCO .AND. !lOriTran
			aDadosAlt := {{"B3K_MATRIC",cMatric}}
		EndIf
					
		// Se eu nao posso gravar criticados, eu valido antes de gravar.
		If lVldSibSin .AND. (lSoValid .OR.  !lGrvCritic) .AND. nOpc != K_Excluir
			
			If cDesOpe == "Alterar" 

				If B3K->B3K_SITANS == 'A' .OR. lAltCancel
				
					nLen := Len(aDadosAlt)
					lBenVld := .T.
					
					For nI := 1 to nLen
						cCampos += aDadosAlt[nI,1] + IIf(nI == nLen,"",".") 					
					Next nI

				Else
					lVld	:= .F.
				EndIf
				
			EndIf
			
			If lVld
				lBenVld := PLSIBVLOP(cEmpAnt,cFilAnt,{},DTOS(dDataBase),cRegAns,cEmpAnt,oModel,JOB_VALID,aCrit,,,,cCampos,cDesOpe)
			EndIf

		EndIf //If lVldSibSin
		
	EndIf //If lUsaSib
	
	If lGrava
		
		//Se nao tiver crítica ou Se permite gravar mesmo criticado ou a Validacao e assincrona (Schedulada)
		If lBenVld .OR. lGrvCritic .OR. !lVldSibSin 
	
			If oModel:VldData()
					
				If oModel:CommitData()
				
					If nOpc != K_Excluir
						
						//Atualizo a tabela de historico de operacoes do SIB
						If lUsaSib .AND. lEnviaOpe
											
							If cDesOpe == "Incluir" .OR. (cDesOpe == "Alterar" .AND. !lBenNaAns )
							
								If (B3K->B3K_SITANS == 'A' .OR. lAltCancel)
									
									PlAtuHisOpe(B3K->(Recno()),"",IIf(Empty(dDatInc),dDtRef,dDatInc),SIB_INCLUIR,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
									//Se o beneficiario nao esta na ANS e veio bloqueado, eu gero um bloqueio pra ele

									If GetNewPar("MV_PLINBLS",.F.) .AND. !Empty(dDatBlo) .AND. !Empty(cMotBlo) .AND. cSitAns="I"
										
										B3X->(DbSetOrder(3)) //B3X_FILIAL+B3X_BENEF+B3X_CAMPO+B3X_OPERA+B3X_ARQUIV+DTOS(B3X_DATA)
										If  !B3X->(MsSeek(xFilial("B3X")+PADL(AllTrim(Str(B3K->(Recno()))),10)+PADR("",tamSX3("B3X_CAMPO")[1])+SIB_CANCELA)) 
											
											PlAtuHisOpe(B3K->(Recno()),"",dDtRef,SIB_CANCELA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
											
											//Atualizo o historico de cancelamentos
											PLInHisCanCO(dDatBlo,.T.,cMatric,cMotBlo,cHoraMov)
										
										EndIf
									EndIf							

								EndIf //(B3K->B3K_SITANS == 'A' .OR. lAltCancel)
							
							ElseIf cDesOpe == "Cancelar"
								
								If !lBenNaAns
									PlAtuHisOpe(B3K->(Recno()),"",IIf(Empty(dDatInc),dDtRef,dDatInc),SIB_INCLUIR,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
								EndIf
								
								PlAtuHisOpe(B3K->(Recno()),"",dDtRef,SIB_CANCELA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
								//Atualizo o historico de cancelamentos
								PLInHisCanCO(dDatBlo,.T.,cMatric,cMotBlo,cHoraMov)
								
							ElseIf cDesOpe == "Reativar"
								
								PlAtuHisOpe(B3K->(Recno()),"",dDtRef,SIB_REATIVA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
								//Atualizo o historico de cancelamentos
								PLInHisCanCO(dDatRea,.F.,cMatric,cMotBlo,cHoraMov)
								
							ElseIf cDesOpe == "Transferir"
			
								PlAtuHisOpe(B3K->(Recno()),"",dDtRef,SIB_MUDCONT,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
							
							ElseIf lBenNaAns //As opeacoes abaixo so podem ser incluídas se o beneficiario ja esta na base da ANS.
								
								If cDesOpe == "Alterar" .AND. (B3K->B3K_SITANS == 'A' .OR. lAltCancel)
									
									nLen := Len(aDadosAlt)
								
									For nI := 1 to nLen
										PlAtuHisOpe(B3K->(Recno()),aDadosAlt[nI,1],dDtRef,SIB_RETIFIC,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHoraMov)
									Next nI
								
								EndIf //If cDesOpe == "Alterar"
							
							EndIf //If cDesOpe == "Incluir"
						
						EndIf //If lUsaSib
						
					EndIf
				Else

					lRetorno := .F.
					aErro := oModel:GetErrorMessage()
					//Registro o erro que ocorreu no valid do MVC
					If !Empty(aErro[MVCERRCOD])
						aAdd(aCrit,{aErro[MVCERRCOD],aErro[MVCERRDES],aErro[MVCERRSOL]})
					EndIf

				EndIf //oModel:CommitData()

			Else //If oModel:VldData()
	
				lRetorno := .F.
				aErro := oModel:GetErrorMessage()
				//Registro o erro que ocorreu no valid do MVC
				If !Empty(aErro[MVCERRCOD])
					aAdd(aCrit,{aErro[MVCERRCOD],aErro[MVCERRDES],aErro[MVCERRSOL]})
				EndIf
	
			EndIf //If oModel:VldData()
		
		EndIf //If lBenVld .OR. lGrvCritic
	
		oModel:DeActivate()
		oModel:Destroy()
		FreeObj(oModel)
		oModel := Nil
		DelClassInf()
		
		//Condicoes para mexer nas coberturas
		//Inclusao de novo beneficiario
		//Rotina de bloqueio/desbloqueio
		//Exclusao de beneficiario
		//Mudou a data de inclusao do beneficiario
		lAtuCob := lRotBloq .OR. nOpc == K_Incluir .OR. nOpc == K_Excluir .OR. (!Empty(dDatInc) .And. dDatInc <> B3K->B3K_DATINC)
		if lAtuCob
			PlsAtuCob(cRegAns,If(lBloqueio,DTOS(dDatBlo),DTOS(dDtRef)),cMatric,lBloqueio,aDadCob,dDatInc,lRotBloq)
		EndIf
		//Condicoes para atualizar os dados sinteticos
		// Exclusao
		lAtuSint := nOpc == K_Excluir
		
		If lRetorno .AND. lAtuSint
			lRetorno := PLNioDeSin(nOpc,cRegAns,cCodPro,cMatric)
		EndIf
	
	EndIf //If lGrava

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLInHisCanCO

Inclui um item no historio de Cancelamento da Central de Obrigacoes

@param dDtRef		Data de referencia do processamento
@param lBloqueio	Indica se esta bloqueando .T. ou desbloqueando .F. o beneificario
@param cMatric		Matricula do beneficiario
@param cMotBlo		Motivo de bloqueio informado
@param cHora		Hora da realizacao do bloqueio

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLInHisCanCO(dDtRef,lBloqueio,cMatric,cMotBlo,cHora)
Local cTipo := IIf(lBloqueio,"0","1")
B4W->(DbSetOrder(1)) //B4W_FILIAL+B4W_MATRIC+DTOS(B4W_DATA)+B4W_TIPO

RecLock("B4W",.T.)
	
	B4W->B4W_FILIAL	:= xFilial("B4W")
	B4W->B4W_MATRIC	:= cMatric
	B4W->B4W_TIPO 		:= cTipo
	B4W->B4W_DATA		:= dDtRef
	B4W->B4W_HORA		:= cHora
	B4W->B4W_STATUS	:= "1"
	If !Empty(cMotBlo)
		B4W->B4W_MOTBLO	:= cMotBlo
	EndIf

B4W->(MsUnlock())

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetOpeSIB

Retorna a rotina que esta sendo executada no SIB

@param lTransf		Indica se o processo veio da rotina de transferência
@param lOriTran	Indica se e a origem da transferência
@param lRotBloq 	Indica se o processo veio da rotina de Bloqueio/Desbloqueio
@param lBloqueio	Indica se e Bloqueio (.T.) ou Desbloqueio (.F.)
@param nOpc			Operacao (Inclusao, alteracao ou exclusao)
@param lManCCO		Indica se deve manter .T. ou nao .F. o CCO do beneficiario
@param lBenNaAns	Indica se o beneficiario esta .T. ou nao .F. na ANS

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetOpeSIB(lTransf,lOriTran,lRotBloq,lBloqueio,nOpc,lManCCO,lBenNaAns)
Local cDesOpe := "Incluir"

If lRotBloq

	If lBloqueio
		cDesOpe := "Cancelar"
	Else
		cDesOpe := "Reativar"
	EndIf
	
ElseIf lTransf

	If lManCCO .AND. !lOriTran
		cDesOpe := "Alterar"
	ElseIf lOriTran
		cDesOpe := "Cancelar"
	Else
		cDesOpe := "Incluir"
	EndIf
	
ElseIf nOpc == K_Incluir 

	If lBenNaAns
		cDesOpe := "Alterar"
	Else
		cDesOpe := "Incluir"
	EndIf
	
ElseIf nOpc == K_Alterar

	cDesOpe := "Alterar"

EndIf

Return cDesOpe

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PreencheModel

Verifico se o beneficiario ja foi incluído na base da ANS

@param cAlias		Area de trabalho corrente
@param oModel		Objeto do model de beneficiarios
@param aDados		Dados que vieram do ERP
@param aDadosAlt	Campos que serao enviados para a ANS

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PreencheModel(cAlias,oModel,aDados,aDadosAlt)

Local cNaoEnvia	:= "B3K_TRADES,B3K_TRAORI,B3K_SITANS,B3K_MATANT,B3K_STASIB,B3K_DATREA,B3K_STAESP,B3K_STATUS,B3K_DATBLO,B3K_MOTBLO,B3K_UF,B3K_CODCCO"
Local cCampo		:= ""
Local cValorAnt	:= ""
Local cValorNovo	:= ""

Local nI 			:= 0
Local nLen 		:= 0

Local lVlrMudou	:= 0
Local lCmpHistor	:= 0

Default oModel 	:= nil
Default aDados 	:= {}
Default aDadosAlt:= {}
Default cAlias	:= ""

If oModel <> nil

	nLen := Len(aDados)
	For nI := 1 to nLen
	
		cCampo := aDados[nI,1]
		//Verifico se o campo e desse model. Em alguns casos, como Beneficiario, tem campos do produto no array que nao devem ser gravados.
		If cAlias == SubStr(cCampo,1,3)
			//So grava valores que foram alterados
			cValorAnt := oModel:GetValue( "B3KMASTER", cCampo)
			cValorNovo := aDados[nI,2]
			
			If ValType(cValorAnt) == 'C'
				cValorAnt := AllTrim(cValorAnt)
				cValorNovo := AllTrim(cValorNovo)
			EndIf
			
			//Para evitar atualizacoes desnecessarias, so atualizo se o valor mudou
			lVlrMudou := cValorNovo != Nil .AND. !(cValorNovo == cValorAnt)
			
			lCmpHistor := cCampo $ "B3K_DATBLO,B3K_MOTBLO,B3K_DATREA,B3K_SITANS"
			
			//Regra para saber se deve atualizar o valor no NIO
			If lVlrMudou .AND. (!lCmpHistor .OR. ( lCmpHistor .AND. ( Empty(cValorAnt) .OR. !Empty(cValorNovo) ) ) )
				oModel:SetValue( "B3KMASTER", cCampo, cValorNovo )
				If !(cCampo $ cNaoEnvia) //Verifica se deve enviar o campo para a ANS
					aAdd(aDadosAlt,aDados[nI])
				EndIf
			EndIf
			
		EndIf //If cAlias == SubStr(cCampo,1,3)

	Next nI

EndIf //If oModel <> nil

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlBenNaANS

Verifico se o beneficiario ja foi incluído na base da ANS

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLBenNaANS(oModel)
Local lRetorno	:= .T.
Local cCodCCO	:= ""
Local cMatric	:= ""
Local cCodOpe	:= ""

If oModel == Nil
	cCodCCO := B3K->B3K_CODCCO
	cCodOpe := B3K->B3K_CODOPE
Else
	cCodCCO := oModel:GetValue( "B3KMASTER", "B3K_CODCCO")
	cCodOpe := oModel:GetValue( "B3KMASTER", "B3K_CODOPE")
EndIf

If Empty(cCodCCO)
	If PdteEnvioInclusao()
		lRetorno := .F.
	Else //Verifico se o beneficiario esta na base de espelho da ANS.
		B3W->(DbSetOrder(2)) //B3W_FILIAL+B3W_CODOPE+B3W_MATRIC
		cMatric := RetMatric(oModel)
		lRetorno := B3W->(MsSeek(xFilial("B3W")+cCodOpe+cMatric))
	EndIf
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PdteEnvioInclusao

Retorna o RetMatric do beneficiario

@return lRet .T. pendente envio de inclusao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PdteEnvioInclusao(nRecno)
Local lRetorno		:= .F.

Default nRecno := B3K->(Recno())

B3X->(DbSetOrder(3)) //B3X_FILIAL+B3X_BENEF+B3X_CAMPO+B3X_OPERA+B3X_ARQUIV+DTOS(B3X_DATA)

cSql := " SELECT 1 "
cSql += " FROM " + RetSqlName("B3X") + " " 
cSql += " WHERE "
cSql += "	B3X_FILIAL = '" + xFilial('B3X') + "' "
cSql += "	AND B3X_BENEF = '"+ PADL(AllTrim(Str(nRecno)),10) +"' "
cSql += "	AND B3X_OPERA = '1' "
cSql += "	AND B3X_STATUS IN  ('"+PDTE_VALID+"','"+VALIDO+"','"+INVALIDO+"','"+ENV_ANS+"','"+CRIT_ANS+"')"
cSql += "	AND D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBPTE",.F.,.T.)

lRetorno := !TRBPTE->(Eof())

TRBPTE->(DbCloseArea())	

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetMatric

Retorna o RetMatric do beneficiario

@param oModel	Model MVC

@return cMatric

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------

Static Function RetMatric(oModel)
Local cMatric := ""
Local cMatAnt := ""

If oModel == Nil
	cMatric := B3K->B3K_MATRIC
	cMatAnt := B3K->B3K_MATANT
Else
	cMatric := oModel:GetValue( "B3KMASTER", "B3K_MATRIC")
	cMatAnt := oModel:GetValue( "B3KMASTER", "B3K_MATANT")
EndIf

If GetNewPar("MV_PLMATAN",.F.)
	If !Empty(cMatAnt)
		cMatric := cMatAnt
	EndIf
EndIf

Return cMatric

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlAtuHisOpe

Funcao criada para atualizar o historico de operacoes do SIB

@param nRecno		Recno do beneficiario
@param cCampo		Campo afetado (se a operacao envolve um campo específico)
@param dDtRef		Data de referência da operacao
@param cOpe			Operacao (1=Incluir;2=Retificar;3=Mud.Contrat;4=Cancelar;5=Reativar)
@param cChaveOri	Chave da origem da movimentacao		
@param cDescOri	Descricao da movimentacao
@param lVldSibSin	Indica se deve validar a sintetizacao do SIB
@param lGrvCritic	Indica se grava .T. ou nao .F. criticados
@param cRegAns		Numero de registro da operadora na ANS
@param aCrit		Matriz de criticas
@param cHora		Hora da transacao

@return nRet		Recno do registro gravado na B3X

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlAtuHisOpe(nRecno,cCampos,dDtRef,cOpe,cChaveOri,cDescOri,lVldSibSin,lGrvCritic,cRegAns,aCrit,cHora)

Local lInclui	:= .T.
Local nRet		:= 0

Default lVldSibSin	:= "2" $ GetNewPar("MV_PLVLDSI","2") .AND. "2" $ GetNewPar("MV_PLOBRSI","1,2")  
Default lGrvCritic	:= GetNewPar("MV_PLGRCRI",.T.) //Indica se pode gravar o registro mesmo com críticas.

B3X->(DbSetOrder(3)) //B3X_FILIAL+B3X_BENEF+B3X_CAMPO+B3X_OPERA+B3X_ARQUIV+DTOS(B3X_DATA)
If cOpe $ "4,5"
	lInclui := .T.
Else
	lInclui := !B3X->(MsSeek(xFilial("B3X")+PADL(AllTrim(Str(B3K->(Recno()))),10)+PADR(cCampos,tamSX3("B3X_CAMPO")[1])+cOpe+PADR("",tamSX3("B3X_ARQUIV")[1]))) 
EndIf
RecLock("B3X",lInclui)
	B3X->B3X_FILIAL := xFilial("B3X")
	B3X->B3X_BENEF := nRecno
	B3X->B3X_CAMPO := cCampos
	If lInclui .OR. B3X->B3X_STATUS <> INVALIDO //Entendo que se o status e invalido, essa alteracao e para corrigir o erro. Entao eu mantenho a data da alteracao original.
		B3X->B3X_DATA := dDtRef
		B3X->B3X_HORA := cHora
	EndIf
	B3X->B3X_OPERA := cOpe
	B3X->B3X_IDEORI 	:= cChaveOri
	B3X->B3X_DESORI 	:= cDescOri
	B3X->B3X_STATUS 	:= PDTE_VALID
	B3X->B3X_DATOPE 	:= dDataBase
	B3X->B3X_USUARI 	:= cUserName
B3X->(MsUnlock())

nRet := B3X->(Recno())

// Eu so valido depois da gravacao se for permitido gravar criticados
If lVldSibSin .AND. lGrvCritic
	lBenVld := PLSIBVLOP(cEmpAnt,cFilAnt,{},DTOS(dDataBase),cRegAns,cEmpAnt,Nil,JOB_VALID,aCrit,,,B3K->(Recno()),cCampos)
EndIf
If cOpe == '1'

	PlCOExcAltPd(nRecno)

EndIf

Return nRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCOExcAltPd

Funcao criada para excluir as alteracoes pendentes. 

Na inclusao, eu verifico se ha alguma operacao de alteracao pendente. 
Caso haja, eu as desconsidero e deixo apenas a inclusao. Pois no envio da inclusao, todas as alteracoes tambem serao enviadas.

@param nRecno		Recno do beneficiario

@return nRet		Retorno da instrucao delete, se menor que zero nao executou

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCOExcAltPd(nRecno)

Local cSql := ""
Local nRet := 0

	cSql := " DELETE FROM " + RetSqlName('B3X') 
	cSql += " WHERE "
	cSql += "	B3X_FILIAL = '" + xFilial('B3X') + "' "
	cSql += "	AND B3X_BENEF = '" + PADL(AllTrim(Str(B3K->(Recno()))),10) + "' "
	cSql += "	AND B3X_STATUS IN  ('"+PDTE_VALID+"','"+VALIDO+"','"+INVALIDO+"')"
	cSql += "	AND B3X_OPERA  = '2' "
	
	nRet := TCSQLEXEC(cSql)
	If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
		nRet := TCSQLEXEC("COMMIT")
	Endif

Return nRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLAtNIOCar

Funcao criada para controlar a gravacao das coberturas dos beneficiarios

@param cAlias		Alias da tabela de beneficiarios B3K
@param aDados		Matriz com dados que serao gravados
@param nOpc			Operacao (Inclusao, alteracao ou exclusao)
@param dDtRef		Data de referência da operacao
@param aDadCob		Dados da cobertura do beneficiario

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLAtNIOCar(cAlias,aDados,nOpc,dDtRef,aDadCob)
Local cMatric	:= ""
Local cCodOpe	:= ""
Local dDatInc	:= STOD("")

Default cAlias	:= ""
Default aDados	:= {}
Default nOpc		:= 0
Default dDtRef	:= STOD("")
Default aDadCob	:= {}

	cMatric := RetValor('B3K_MATRIC', aDados) 
	cCodOpe := RetValor('B3K_CODOPE', aDados) 
	dDatInc := RetValor('B3K_DATINC', aDados)
	
	//Atualiza as coberturas
	PlsAtuCob(cCodOpe,DTOS(dDtRef),cMatric,/*lBloqueio*/,aDadCob,dDatInc,/*lRotBloq*/)

Return

/*/{Protheus.doc} PLJOBNIO

Job de atualizacao do produto no NIO apos uma alteracao no PLS

@paramc cEmp		Empresa que iniciouo JOB
@paramc cFil		Filial que iniciouo JOB
@paramc cAlias		Nome da tabela que sera atualizada no NIO
@paramc aDados		Lista dos campos que serao atualizados
@paramc nOpcx		Operacao que sera executada
@paramc lMult		Indica se o JOB recebeu mais de um registro para atualizar
@paramc aOpc		Array com a operacao a executar para cada registro
@paramc dDataRef	Data de referencia recebida por parametro
@paramc lRotBloq	Em conjunto com lBloqueio indica se e uma operacao de bloqueio/desbloqueio
@paramc lBloqueio	Indicacao de bloqueio / desbloqueio do beneficiario
@paramc aDadCob	Matriz de cobertura do beneficiario
@paramc lTransf	Indica que e uma operacao de transferência de beneficiario
@paramc lManCCO	Indica que deve ser mantido o CCO e enviar apenas uma alteracao

@return lRet Retorna .T. Verdadeiro para atualizacao realizada com sucesso, senao retorna .F. Falso

@author TOTVS PLS Team
@since 08/01/2016
/*/
Function PLJOBNIO(cEmp,cFil,cAlias,aDados,nOpcx,lMult,aOpc,dDataRef,lRotBloq,lBloqueio,aDadCob,lTransf,lManCCO)

Local lRetorno		:= .T.
Local nLen			:= 0
Local nI				:= 0
Local aCrit			:= {}

Default aDados		:= {}
Default nOpcx			:= K_Alterar
Default aOpc			:= {}
Default lMult			:= .F.
Default dDataRef		:= dDataBase
Default lRotBloq		:= .F.
Default lBloqueio	:= .F.
Default aDadCob		:= {}
Default lTransf		:= .F.
Default lManCCO		:= .F.


PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLJOBNIO",ARQUIVO_LOG)

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')

PlsAtuMonitor(1,"PLJOBNIO")

If lMult
	
	nLen := len(aDados)
	
	For nI := 1 to nLen
		PLSAtuNIO(cAlias,aDados[nI],aOpc[nI],dDataRef,lRotBloq,lBloqueio,aDadCob[nI],aCrit,lTransf,lManCCO)
	Next nI
	
Else
	lRetorno := PLSAtuNIO(cAlias,aDados,nOpcx,dDataRef,lRotBloq,lBloqueio,aDadCob,aCrit,lTransf,lManCCO)
EndIf


PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Fim PLJOBNIO",ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nTerminal		
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
Default nTerminal	:= 0
Default cMsg			:= ""

	If nTerminal % 1 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EstaCancelANS

Funcao criada para verificar se o beneficiario esta com status Inativo na ANS

@param cRegANS	Numero de registro da operadora na ANS
@param cMatric	Matricula do beneficiario
@param nRecno	Recno a ser consultado
@param cMatAnt	Matricula antiga do beneficiario

@return lCancel	Indica se o beneficiario esta .T. ou nao .F. cancelado na ANS

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EstaCancelANS(cRegANS,cMatric,nRecno,cMatAnt)
Local lCancel := .F.
Local cSql 	:= ""

//B3W_FILIAL+B3W_CODOPE+B3W_MATRIC
cSql := " SELECT B3W_SITANS "
cSql += " FROM " + RetSqlName("B3W") + " " 
cSql += " WHERE "
cSql += "	B3W_FILIAL = '" + xFilial('B3W') + "' "
cSql += "	AND B3W_CODOPE = '"+ cRegAns +"' "
If GetNewPar("MV_PLMATAN",.F.) .AND. !Empty(cMatAnt)
	cSql += "	AND B3W_MATRIC = '"+ cMatAnt +"' "
Else
	cSql += "	AND B3W_MATRIC = '"+ cMatric +"' "
EndIf

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBANS",.F.,.T.)

If !TRBANS->(Eof())
	
	lCancel := TRBANS->B3W_SITANS == "I"

EndIf

If lCancel //Se o status e Inativo, verifico se nao tem uma reativacao pendente.
	
	cSql := " SELECT 1 "
	cSql += " FROM " + RetSqlName("B3X") + " " 
	cSql += " WHERE "
	cSql += "	B3X_FILIAL = '" + xFilial('B3X') + "' "
	cSql += "	AND B3X_BENEF = '"+ PADL(AllTrim(Str(nRecno)),10) +"' "
	cSql += "	AND B3X_CAMPO = '"+ space(tamSX3("B3X_CAMPO")[1]) +"' "
	cSql += "	AND B3X_OPERA in ('1','5') "
	cSql += "	AND B3X_STATUS IN  ('"+PDTE_VALID+"','"+VALIDO+"','"+INVALIDO+"','"+ENV_ANS+"')"
	cSql += "	AND D_E_L_E_T_ = ' ' "
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBPTE",.F.,.T.)
	
	lCancel := TRBPTE->(Eof())
	
	TRBPTE->(DbCloseArea())	
EndIf

TRBANS->(DbCloseArea())

Return lCancel

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EstaAtivoANS

Funcao criada para verificar se o beneficiario esta com status Ativo na ANS

@param cRegANS	Numero de registro da operadora na ANS
@param cMatric	Matricula do beneficiario
@param nRecno	Recno a ser consultado
@param cMatAnt	Matricula antiga do beneficiario

@return lAtivo	Indica se o beneficiario esta .T. ou nao .F. ativo na ANS 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EstaAtivoANS(cRegANS,cMatric,nRecno,cMatAnt)
Local lAtivo	:= .F.
Local cSql 	:= ""

//B3W_FILIAL+B3W_CODOPE+B3W_MATRIC
cSql := " SELECT B3W_SITANS "
cSql += " FROM " + RetSqlName("B3W") + " " 
cSql += " WHERE "
cSql += "	B3W_FILIAL = '" + xFilial('B3W') + "' "
cSql += "	AND B3W_CODOPE = '"+ cRegAns +"' "
If GetNewPar("MV_PLMATAN",.F.) .AND. !Empty(cMatAnt)
	cSql += "	AND B3W_MATRIC = '"+ cMatAnt +"' "
Else
	cSql += "	AND B3W_MATRIC = '"+ cMatric +"' "
EndIf

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBANS",.F.,.T.)

If !TRBANS->(Eof())
	
	lAtivo := TRBANS->B3W_SITANS == "A"

EndIf

If lAtivo //Se o status e Ativo, verifico se nao tem um cancelamento pendente.
	
	cSql := " SELECT 1 "
	cSql += " FROM " + RetSqlName("B3X") + " " 
	cSql += " WHERE "
	cSql += "	B3X_FILIAL = '" + xFilial('B3X') + "' "
	cSql += "	AND B3X_BENEF = '"+ PADL(AllTrim(Str(nRecno)),10) +"' "
	cSql += "	AND B3X_CAMPO = '"+ space(tamSX3("B3X_CAMPO")[1]) +"' "
	cSql += "	AND B3X_OPERA = '4' "
	cSql += "	AND B3X_STATUS IN  ('"+PDTE_VALID+"','"+VALIDO+"','"+INVALIDO+"','"+ENV_ANS+"')"
	cSql += "	AND D_E_L_E_T_ = ' ' "
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBPTE",.F.,.T.)
	
	lAtivo := TRBPTE->(Eof())
	
	TRBPTE->(DbCloseArea())	
EndIf

TRBANS->(DbCloseArea())

Return lAtivo

/*
Chamada de funcoes para retirada de warnings de compilacao
*/
SchedDef()
ChecErro()
EstaAtivoAns()
EstaCancelAns()
SetValor()
