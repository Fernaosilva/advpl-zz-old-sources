#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE CODCRI         1 // Codigo da critica
#DEFINE CODANS         2 // Função de Validação da Crítica
#DEFINE FUNCAO         3 // Função de Validação da Crítica
#DEFINE DESCRI         4 // Descricao
#DEFINE SOLUCAO        5 // Solucao
#DEFINE TOTALIZA       6 // Indicacao de critica totalizadora
#DEFINE CAMPOS         7 // Campos para enviar à ANS

#DEFINE SIB_INCLUIR    "1" // Incluir
#DEFINE SIB_RETIFIC    "2" // Retificar
#DEFINE SIB_MUDCONT    "3" // Mud.Contrat
#DEFINE SIB_CANCELA    "4" // Cancelar
#DEFINE SIB_REATIVA    "5" // Reativar

#DEFINE PDTE_VALID     "1" // Pendente Validação
#DEFINE VALIDO         "2" // Valido
#DEFINE INVALIDO       "3" // Invalido
#DEFINE ENV_ANS        "4" // Enviado ANS
#DEFINE CRIT_ANS       "5" // Criticado ANS
#DEFINE ACAT_ANS       "6" // Acatado ANS
#DEFINE CANCELADO      "7" // Cancelado
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definição das opções do menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B3D e B3F

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3D 		:= FWFormStruct( 1, 'B3D' )
Local oStruB3F 		:= FWFormStruct( 1, 'B3F' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCCOMPROM' )

// Adiciona ao modelo um componente de formulario
oModel:AddFields( 'B3DMASTER', /*cOwner*/ , oStruB3D )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3FDETAIL', 'B3DMASTER', oStruB3F )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3FDETAIL',  { 	{ 'B3F_FILIAL', 'xFilial( "B3F" )' },;
											{ 'B3F_CODOPE' , 'B3D_CODOPE' },;
											{ 'B3F_CDOBRI' , 'B3D_CDOBRI' },;
											{ 'B3F_ANO' , 'B3D_ANO' },;
											{ 'B3F_CDCOMP' , 'B3D_CODIGO' };
					}, B3F->( IndexKey( 1 ) ) )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Críticas' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3DMASTER' ):SetDescription( "Compromissos" )
oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Críticas" )

oModel:SetPrimaryKey({})

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B3D e B3F

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCCRITICA' )
// Cria as estruturas a serem usadas na View
Local oStruB3D 			:= FWFormStruct( 2, 'B3D' )
Local oStruB3F 			:= FWFormStruct( 2, 'B3F' )
// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulario (antiga Enchoice)
oView:AddField( 'VIEW_B3D', oStruB3D, 'B3DMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B3F', oStruB3F, 'B3FDETAIL' )

oStruB3F:RemoveField('B3F_CODOPE')
oStruB3F:RemoveField('B3F_CDOBRI')
oStruB3F:RemoveField('B3F_ANO')
oStruB3F:RemoveField('B3F_CDCOMP')

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 30 )
oView:CreateHorizontalBox( 'INFERIOR', 70 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3D', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )


//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3D', "Compromisso" )
oView:EnableTitleView( 'VIEW_B3F', "Críticas no Processamento" )

oView:SetViewProperty( 'VIEW_B3F', "ENABLEDGRIDDETAIL", { 50 } )

oView:AddUserButton( 'Visualiza Cadastro', '', {|oView| PLCOExiCad()} )
oView:AddUserButton( 'Comparar ANS x Central', '', {|oView| PLCOComCad()} )
oView:AddUserButton( 'Enviar Alt. ANS', '', {|oView| PLSALTANS(oModel)} )

// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOExiCad

Funcao criada para exibir as telas de cadastros de beneficiario, produto ou despesa

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCOExiCad()
Local oModel	:= FWModelActive()
Local cAliasOri := oModel:GetValue( "B3FDETAIL", "B3F_ORICRI")
Local nRecno := oModel:GetValue( "B3FDETAIL", "B3F_CHVORI")
Local cRotina := ""

If Empty(cAliasOri)
	Alert("Selecione uma crítica para visualizar o cadastro de origem")
Else
	(cAliasOri)->(DbGoTo(nRecno))
	
	If cAliasOri == "B3K"
		cRotina := 'PLSMVCBENE'
	ElseIf cAliasOri == "B3X"
		B3K->(DbGoTo(B3X->B3X_BENEF))
		cRotina := 'PLSMVCBENE'
	ElseIf cAliasOri == "B3J"
		cRotina := 'PLSMVCPRO'
	ElseIf cAliasOri == "B3L"
		cRotina := 'PLSMVCDESP'
	ElseIf cAliasOri == "B3W"
		cRotina := 'PLSMVCB3W'
	EndIf
	
	If Empty(cRotina)
		Alerta("Não existe rotina para visualizar o cadastro da tabela " + cAliasOri)
	Else
		FWExecView('Visualização',cRotina,MODEL_OPERATION_VIEW)
	EndIf
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOComCad

Funcao criada para exibir as telas de cadastros de beneficiario, produto ou despesa

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCOComCad()
Local oModel	:= FWModelActive()
Local cAliasOri := oModel:GetValue( "B3FDETAIL", "B3F_ORICRI")
Local cCampo := oModel:GetValue( "B3FDETAIL", "B3F_CAMPOS")
Local cTipoVld := oModel:GetValue( "B3FDETAIL", "B3F_TIPO")
Local nRecno := oModel:GetValue( "B3FDETAIL", "B3F_CHVORI")

If cAliasOri == "B3K" .AND. cTipoVld =  '2'
	
	PLSB3KB3W(nRecno,cCampo)
	
Else
	Alert("Função disponível apenas para críticas de Comparação de Espelhos")
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLOBVLDCRI

Funcao generica de validacao de criticas 

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp		Chave do compromisso
@param aCriticas	Matriz de criticas do registro
@param cAlias		Area de trabalho corrente
@param cRecno		Numero do recno do registro
@param aAtuCob		Matriz com informacoes de cobertura
@param aCritSib		Array que retorna as críticas encontradas. Utilizado para exibir na tela para o usuario
@param cTipoVld		1=Job Validação;2=Comparação espelhos;3=Arq. Retorno
@param aCritSib
@param cChaveOri
@param cDescOri

@return lCriticado		Indica se o registro foi .T. ou nao .F. criticado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlObVldCri(cCodOpe,cCodObr,cAno,cCodComp,aCriticas,cAlias,nRecno,aAtuCob,oModel,cTipoVld,aCritSib,cChaveOri,cDescOri)
Local dDataIni		:= dDataBase
Local cHoraIni		:= Time()
Local cAuxRecno	:= ""
Local nI				:= 0
Local nLenCri		:= Iif(Valtype(aCriticas[1])=="A",Len(aCriticas),1)
Local lTotaliza	:= .T.
Local aArea			:= GetArea()
Local lCriticado	:= .F.
Local aCritica		:= {}

Private __cError		:= ""
Private __cCallStk	:= ""

Default aAtuCob		:= {}
Default aCritSib		:= {}
Default cTipoVld		:= "1" //1=Job Validação;2=Comparação espelhos; 3 =Arq. Retorno

//bBlock := ErrorBlock( { |e| ChecErro(e) } )
//BEGIN SEQUENCE

If oModel == Nil
	
	B3F->(DbSetOrder(7))
	cAuxRecno := PADL(AllTrim(Str(nRecno)),10)
		
	BEGIN TRANSACTION
	For nI:= 1 to nLenCri
		//So executo a funcao de validacao se ela nao for totalizadora
		If Valtype(aCriticas[nI]) == "A"
			aCritica := aCriticas[nI] 
		Else
			aCritica := aCriticas
		EndIf
		
		cMacro := aCritica[FUNCAO]
		lTotaliza := Iif( Len(aCritica) >= TOTALIZA .and. ValType(aCritica[TOTALIZA]) == "L", aCritica[TOTALIZA], .F. )
		cCodCri := aCritica[CODCRI]
		cDesCri := aCritica[DESCRI]
		cSolucao := aCritica[SOLUCAO]
		cCampos := Iif ( Len(aCritica) >= CAMPOS, aCritica[CAMPOS], "" )
		cCodANS := aCritica[CODANS]
	
		If !lTotaliza .And. &cMacro.(oModel,nI)
			//Corrige a critica se a validação correu bem
			PlObCorCri(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cAuxRecno,cCodCri,cTipoVld)
		Else
			//Cria uma nova critica
			PlObInCrit(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cAuxRecno,cCodCri,cDesCri,cSolucao,cCampos,cTipoVld,cCodANS,cChaveOri,cDescOri)
			aAdd(aCritSib,{cCodCri,cDesCri,cSolucao})
			lCriticado := .T.
		EndIf
		
	Next nI
	
	//Informo que o registro foi validado = Status: '1=Nao Validado;2=Valido;3=Invalido'
	TmpStaVld(Val(cAuxRecno),cAlias,dDataIni,cHoraIni,Iif(lCriticado,"3","2"),cTipoVld)
	
	//Incluo na fila apenas se ele ainda não estiver la. Apenas para o SIP
	If !lCriticado .AND. B3A->B3A_TIPO <>'2'
		If cAlias == 'B3L'
			//Inclui na fila de sintetização
			PlsIncFila(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cAuxRecno)
		Else
			//Informa que deve sintetizar os beneficiarios do compromisso
			If B3K->B3K_ATUCAR == '1'
			
				cTriInc := DataTrimestre(DTOS(B3K->B3K_DATINC)) 
				cTriBlo := IIf(Empty(B3K->B3K_DATBLO),"999999",DataTrimestre(DTOS(B3K->B3K_DATBLO)))
				
				//Atualizo o array que controla quais compromissos devem resintetizar os beneficiarios
				If Len(aAtuCob) == 0
					aAdd(aAtuCob,{cTriInc,cTriBlo})
				Else
					aAtuCob[1][1] := Iif(aAtuCob[1][1] < cTriInc, aAtuCob[1][1], cTriInc)
					aAtuCob[1][2] := Iif(aAtuCob[1][1] > cTriBlo, aAtuCob[1][1], cTriBlo)
				EndIf
				
				Reclock("B3K",.F.)		
					B3K->B3K_ATUCAR	:= '2'
				MsUnlock()
			EndIf
			
		EndIf //cAlias == 'B3L'
	
	EndIf //!lCriticado .AND. B3A->B3A_TIPO <>'2'
	
	//Verifico se o compromisso possui criticas.
	B3F->(dbSetOrder(3))//B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP+B3F_STATUS+B3F_TIPO
	If B3F->(dbSeek(xFilial('B3F')+cCodOpe+cCodObr+cAno+cCodComp+"1")) 
		cStComp := '2'
	Else
		cStComp := '3'
	EndIf
	B3D->(dbSetOrder(1))//B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP+B3F_STATUS+B3F_TIPO
	If B3D->(dbSeek(xFilial('B3D')+cCodOpe+cCodObr+cAno+cCodComp))
		If B3D->B3D_STATUS != "6" .And. B3D->B3D_STATUS <> cStComp//somente se o status for diferente de 6-finalizado e for diferente do novo status = cStComp, para evitar reclock desnecessario
			Reclock("B3D",.F.)
				//2=Criticado
				B3D->B3D_STATUS := cStComp
			MsUnlock()
		EndIf
	EndIf
	
	END TRANSACTION
	
Else
	
	For nI:= 1 to nLenCri
		//So executo a funcao de validacao se ela nao for totalizadora
		cMacro := aCriticas[nI][FUNCAO]
		If !((Len(aCriticas[nI]) == 4 .Or. !aCriticas[nI][TOTALIZA]) .And. &cMacro.(oModel,nI))
			//Cria uma nova critica
			aAdd(aCritSib,{aCriticas[nI][CODCRI],aCriticas[nI][DESCRI],aCriticas[nI][SOLUCAO]})
			lCriticado := .T.
		EndIf
		
	Next nI
	
EndIf //If oModel == Nil

//RECOVER
//		disarmTransaction()	
		//Cria um registro na tabela de log de erros
//		PObrInErro()
//END SEQUENCE
////ErrorBlock(bBlock)

MsUnlockAll()

RestArea(aArea)

Return !lCriticado

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsIncFila

Funcao criada para incluir o registro validado na fila de sintetizacao

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp		Chave do compromisso
@param cAlias		Area de trabalho
@param cRecno		Numero do recno do registro

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlsIncFila(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cRecno)

	B3H->(dbSetOrder(1))
	If !B3H->(MsSeek(xFilial("B3H")+cCodOpe+cCodObr+cAno+cCodComp+cAlias+cRecno))
		//Inclui na fila de sintetização
		
		Reclock("B3H",.T.)		
			B3H->B3H_FILIAL	:= xFilial("B3H")
			B3H->B3H_CODOPE	:= cCodOpe
			B3H->B3H_CDOBRI	:= cCodObr
			B3H->B3H_ANO 	:= cAno 
			B3H->B3H_CDCOMP := cCodComp
			B3H->B3H_ALIAS 	:= cAlias
			B3H->B3H_RECNO 	:= val(cRecno)
		B3H->(MsUnlock())
		
	EndIf

Return 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLOBINCRIT

Funcao generica de inclusao de criticas na tabela B3F

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp	Chave do compromisso
@param cAlias		Area de trabalho
@param cRecno		Numero do recno do registro
@param cCodCri		Codigo da critica
@param cDesCrit	Descricao da critica
@param cSolucao	Descricao da solucao sugerida
@param cCampos		Campos afetados pela critica
@param cTipoVld	1=Job Validação;2=Comparação espelhos; 3 =Arq. Retorno
@param cCriANS		Codigo da critica no manual da ANS
@param cChaveOri	Chave unica da tabela de origem
@param cDescOri	Descrição do registro que foi criticado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlObInCrit(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cRecno,cCodCri,cDesCrit,cSolucao,cCampos,cTipoVld,cCriANS,cChaveOri,cDescOri,cStatus)

Default cCampos		:= ""
Default cTipoVld		:= "1"
Default cChaveOri	:= ""
Default cDescOri		:= ""
Default cStatus		:= "1"

//Procuro a critica
lInclui := !B3F->(MsSeek(xFilial("B3F")+cCodOpe+cAlias+cRecno+cCodCri+cTipoVld+Subs(cChaveOri,1,50)))

Reclock("B3F",lInclui)		
	B3F->B3F_FILIAL	:= xFilial("B3F")
	B3F->B3F_CODOPE	:= cCodOpe
	B3F->B3F_CDOBRI	:= cCodObr
	B3F->B3F_ANO 		:= cAno 
	B3F->B3F_CDCOMP 	:= cCodComp
	B3F->B3F_CODCRI 	:= cCodCri
	B3F->B3F_DESCRI 	:= cDesCrit
	B3F->B3F_SOLUCA 	:= cSolucao
	B3F->B3F_ORICRI 	:= cAlias
	B3F->B3F_CHVORI 	:= val(cRecno)
	B3F->B3F_STATUS 	:= cStatus
	B3F->B3F_CAMPOS 	:= cCampos
	B3F->B3F_TIPO		:= cTipoVld 
	B3F->B3F_CRIANS 	:= cCriANS
	B3F->B3F_IDEORI 	:= cChaveOri
	B3F->B3F_DESORI 	:= cDescOri
B3F->(MsUnlock())

Return 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLOBCORCRI

Funcao generica de correcao de critica - altera status para 2

@param cAlias		Alias / tabela que originou a critica
@param cRecno		Codigo do recno do registro
@param cCodCri 	Codigo da critica
@param cTipoVld	1=Job Validação;2=Comparação espelhos; 3 =Arq. Retorno

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLOBCORCRI(cCodOpe,cCodObr,cAno,cCodComp,cAlias,cRecno,cCodCri,cTipoVld)
Default cTipoVld := '1'

lSeek := B3F->(MsSeek(xFilial("B3F")+cCodOpe+cAlias+cRecno+cCodCri+cTipoVld))
If lSeek .AND. B3F->B3F_STATUS == "1"
	Reclock("B3F",.F.)
	B3F->(DbDelete())
	B3F->(MsUnlock())
EndIf

Return 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VLDCRICEN

Funcao criada para validar as criticas de eventos x despesa na central

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function VLDCRICEN()

DbSelectArea("B3L")
B3L->(dbSetOrder(1))//B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP+B3F_ORICRI+B3F_CHVORI+B3F_CODCRI
If B3L->(MsSeek(xFilial("B3L")))

	Do While !B3L->(Eof())
	
		PLOBVLDCRI(B3L->B3L_CODOPE,B3L->B3L_CODOBR,B3L->B3L_ANOCMP,B3L->B3L_CDCOMP,aCriticas,'B3L',B3L->(Recno()))		
		B3L->(DbSkip())
		
	EndDo
	
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} NOMEFUNCTION

Funcao criada para capturar um erro que ocorreu durante o processo

@param e	Referencia ao erro encontrado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e)

__cError := e:Description
__cCallStk := e:ErrorStack
connout(__cError + CRLF + __cCallStk)
BREAK

Return
/*	VALIDACAO DE PRODUTO	-	INICIO	*/
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PSegVazia

Funcao criada para validar se a segmentacao foi informada

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PSegVazia()
Local lRetorno := .T.

If Empty(B3J->B3J_SEGMEN)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PSegValid

Funcao criada para validar se a segmentacao informado para o plano / produto e valida

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PSegValid()
Local lRetorno := .T.

If !PSegVazia() .And. !(B3J->B3J_SEGMEN $ '1,2,3,4')
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PForVazia

Funcao criada para validar se a forma de contratacao do plano / produto se encontra preenchida

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PForVazia()
Local lRetorno := .T.

If Empty(B3J->B3J_FORCON)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PForValid

Funcao criada para validar se a forma de contratacao do plano / produdo e valida

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PForValid()
Local lRetorno := .T.

If !PForVazia() .And. !(B3J->B3J_FORCON $ '1,2,3')
	lRetorno := .F.
EndIf

Return lRetorno
/*	VALIDACAO DE PRODUTO	-	TERMINO	*/
/*	VALIDACAO DE BENEFICIARIOS	-	INICIO	*/
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BDtNscVazia

Funcao criada validar se a data de nascimento do beneficiario esta preenchida - Critica B001

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BDtNscVazia()
Local lRetorno := .T.

If Empty(B3K->B3K_DATNAS)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BDtIncVazia

Funcao criada validar se a data de Inclusão/Adesão do beneficiario esta preenchida - Critica B002

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BDtIncVazia()
Local lRetorno := .T.

If Empty(B3K->B3K_DATINC)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BUFVazia

Funcao criada validar se a data de nascimento do beneficiario esta preenchida - Critica B003

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BUFVazia()
Local lRetorno := .T.

If Empty(B3K->B3K_UF)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BUFValid

Funcao criada validar se a data de nascimento do beneficiario esta preenchida - Critica B004

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BUFValid()
Local lRetorno := .T.

If BUFVazia() .AND. !(B3K->B3K_UF $ "NC,AC,AL,AM,AP,BA,CE,DF,ES,GO,MA,MG,MS,MT,PA,PB,PE,PI,PR,RJ,RN,RO,RR,RS,SC,SE,SP,TO")
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BProVazia

Funcao criada validar se a data de nascimento do beneficiario esta preenchida - Critica B005

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BProVazia()
Local lRetorno := .T.

If Empty(B3K->B3K_CODPRO)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BProValid

Funcao criada validar se a data de nascimento do beneficiario esta preenchida - Critica B006

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BProValid()
Local lRetorno := .T.

B3J->(DbSetOrder(1))
//B3J_FILIAL+B3J_CODOPE+B3J_CODIGO
If BProVazia() .AND. !B3J->(MsSeek(xFilial("B3J")+B3K->(B3K_CODOPE+B3K_CODPRO)))
	lRetorno := .F.
EndIf

Return lRetorno
/*	VALIDACAO DE BENEFICIARIOS	-	TERMINO	*/
/*	VALIDACAO DE EVENTO X DESPESA	-	INICIO	*/
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ETriRecVaz

Funcao criada para validar se o trimestre de reconhecimento foi informado no evento x despesa - Critica E001

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ETriRecVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_TRIREC)
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ETriOcoVaz

Funcao criada para validar se o trimestre de ocorrencia foi informado no evento x despesa - Critica E002

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ETriOcoVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_TRIOCO)
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EMatriVaz

Funcao criada para validar se a matricula do beneficiario se encontra preenchida  - Critica E003

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EMatriVaz()
Local lRetorno := .T.
Local lTotalizador := Empty(B3L->B3L_CDTPTB) .AND. Empty(B3L->B3L_CODEVE) .AND. Empty(B3L->B3L_CID)

If !lTotalizador .AND. Empty(B3L->B3L_MATRIC)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EChavVazia

Funcao criada para validar se a chave da despesa se encontra preenchida - Critica E004

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EChavVazia()
Local lRetorno := .T.

If Empty(B3L->B3L_EVEDES)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ETipTabVaz

Funcao criada para validar se o tipo de tabela se encontra preenchido - Critica E005

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ETipTabVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_CDTPTB) .And. B3L->B3L_EVEDES <> B3L->B3L_MATRIC 
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ECodProVaz

Funcao criada para validar se o codigo do evento se econtra preenchido  - Critica E006

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ECodProVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_CODEVE) .And. B3L->B3L_EVEDES <> B3L->B3L_MATRIC
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EDatRelVaz

Funcao criada para validar se a data de realizacao do evento se encontra preenchida - Critica E007

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EDatRelVaz() 
Local lRetorno := .T.

If Empty(B3L->B3L_DATEVE)
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EQtdRelVaz

Funcao criada para validar se a quantidade do evento realizada se encontra preenchida e eh maior que zero - Critica E008
Totalizador nao pode ter quantidade zero
Item que nao for procedimento como mat/med nao considera a quantidade entao nao deve criticar

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EQtdRelVaz()
Local lRetorno := .T.

If (Empty(B3L->B3L_QTDEVE) .Or. B3L->B3L_QTDEVE == 0) .And. ( (B3L->B3L_MATRIC == B3L->B3L_EVEDES) )
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EVlrPagVaz

Funcao criada para validar se o valor do evento se encontra preenchido e eh maior que zero - Critica E009

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EVlrPagVaz() 
Local lRetorno := .T.

//If Empty(B3L->B3L_VLREVE) .Or. B3L->B3L_VLREVE == 0
	//lRetorno := .F.
//EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EClasVazia

Funcao criada para validar se a classificacao ambulatorial e internacao se encontram preenchidas  - Critica E010

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EClasVazia() 
Local lRetorno := .T.

If Empty(B3L->B3L_CLAAMB) .And. Empty(B3L->B3L_CLAINT)
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EGrpIntVaz

Funcao criada para validar se o grupo de internacao se encontra preenchido para evento x despesa de internacao (B3L_CLAINT preenchido) - Critica E012

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EGrpIntVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_GRPINT) .And. !Empty(B3L->B3L_DATINT) .And. ( AllTrim(B3L->B3L_CLAAMB) <> 'H' .Or. AllTrim(B3L->B3L_CLAINT) <> 'H' )
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ERegAteVaz

Funcao criada para validar se o regime de internacao se encontra preenchido para evento x despesa de internacao (B3L_CLAINT preenchido) - Critica E013

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ERegAteVaz()
Local lRetorno := .T.

If Empty(B3L->B3L_REGINT) .And. !Empty(B3L->B3L_DATINT) .And. ( AllTrim(B3L->B3L_CLAAMB) <> 'H' .Or. AllTrim(B3L->B3L_CLAINT) <> 'H' )
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenValido

Funcao criada para validar se o beneficiaio informado se encontra com o status valido  - Critica E014

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenValido()
Local lRetorno := .T.

B3K->(dbSetOrder(1))

If B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC)))) .And. B3K->B3K_STATUS == "3"
	lRetorno := .F.
	ECritBene()//Incluir a critica do beneficiario para a despesa
EndIf

B3K->(dbCloseArea())

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenExiste

Funcao criada para validar se o beneficiario informado existe na tabela de beneficiarios - Critica E015

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenExiste()
Local lRetorno := .T.

B3K->(dbSetOrder(1))

If B3L->B3L_EVEDES <> B3L->B3L_MATRIC .And. !B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC))))
	lRetorno := .F.
EndIf

B3K->(dbCloseArea())
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EProValido

Funcao criada para validar se o produto do beneficiario informado no evento x despesa e valido - Critica E016

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EProValido()
Local lRetorno := .T.

B3K->(dbSetOrder(1))

If B3L->B3L_EVEDES <> B3L->B3L_MATRIC

	If !B3K->(dbSeek(xFilial("B3K")+B3L->B3L_CODOPE+AllTrim(B3L->B3L_MATRIC)))
		lRetorno := .F.
	Else

		B3J->(dbSetOrder(1))
		If !B3J->(dbSeek(xFilial("B3J")+B3K->(B3K_CODOPE+B3K_CODPRO))) .Or. B3J->B3J_STATUS != "2"
			lRetorno := .F.
		EndIf
		B3J->(dbCloseArea())

	EndIf

	B3K->(dbCloseArea())

EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EProExiste

Funcao criada para validar se o produto do beneficiario informado no evento x despesa existe - Critica E017

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EProExiste()
Local lRetorno := .T.

B3K->(dbSetOrder(1))

If B3L->B3L_EVEDES <> B3L->B3L_MATRIC

	If !B3K->(dbSeek(xFilial("B3K")+B3L->B3L_CODOPE+AllTrim(B3L->B3L_MATRIC)))
		lRetorno := .F.
	Else

		B3J->(dbSetOrder(1))
		If !B3J->(dbSeek(xFilial("B3J")+B3K->(B3K_CODOPE+B3K_CODPRO)))
			lRetorno := .F.
		EndIf
		B3J->(dbCloseArea())

	EndIf

EndIf

B3K->(dbCloseArea())
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomaItem1

Funcao criada para validar se O somatorio dos itens 1-Cons. Amb. e 2-Cons. PS nao correspondem ao total do item A-Cons. Med. - Critica E018

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomaItem1()
Local lRetorno	:= .T.
Local cSql		:= ""
Local nSomaA	:= 0 //A-Cons. Med.
Local nItensA	:= 0 //1-Cons. Amb. + 2-Cons. PS

//Total do item A
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_CLAAMB = 'A' AND B3L_CLAINT = 'A' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaA := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Total dos itens A1
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND ((B3L_CLAAMB='A1' AND B3L_CLAINT='A1') OR (B3L_CLAAMB='A2' AND B3L_CLAINT='A2')) AND D_E_L_E_T_ = ' ' " 	
//cSql += " AND B3L_CDTPTB ='' AND B3L_CODEVE=''" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensA := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nItensA <> nSomaA
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomaItemB

Funcao criada para validar se Vlr. item B-Out. Aten. Amb. nao deve se restringir a soma dos itens 1 a 5 considere outros itens B - Critica E019

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomaItemB()
Local lRetorno	:= .T.
Local cSql		:= ""
Local nSomaB	:= 0 //Out. Aten. Amb.
Local nItensB	:= 0 //Cons./Sess. 1-Fisio, 2-Fono, 3-Nutri, 4-Terap. Ocup., 5-Psic.

//Soma dos itens B1 a B5
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "'  "
cSql += "AND B3L_MATRIC=B3L_EVEDES AND B3L_CLAAMB BETWEEN 'B1' AND 'B5' AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaB := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Soma do iten B
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "'  "
cSql += "AND B3L_MATRIC=B3L_EVEDES AND B3L_CLAAMB = 'B' AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensB := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nItensB < nSomaB
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ETotalIteE

Funcao criada para validar se Total de despesa liq. (item IV) do grupo E-Int. deve corresponder a soma dos itens E1 a E5 - Critica E020

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ETotalIteE() 
Local lRetorno	:= .T.
Local cSql		:= ""
Local nSomaE	:= 0
Local nItensE	:= 0

//Soma dos itens E11 a E15
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' AND B3L_MATRIC=B3L_EVEDES "
cSql += "AND B3L_CLAAMB IN ('E11','E12','E13','E14','E15') AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaE := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Soma do iten E
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' AND B3L_MATRIC=B3L_EVEDES "
cSql += "AND B3L_CLAAMB = 'E' AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensE := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nSomaE <> nItensE
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomIteEX

Funcao criada para validar se o Total de despesa lig. (Item IV) do grupo E-Int. deve corresponder a soma dos itens E1, E2 e E3 - Critica E026

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomIteEX()
Local lRetorno := .T.
Local cSql		:= ""
Local nSomaE	:= 0
Local nItensE	:= 0

//Soma dos itens E1, E2 e E3
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' AND B3L_MATRIC=B3L_EVEDES "
cSql += "AND B3L_CLAAMB IN ('E1','E2','E3') AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaE := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Soma do iten E
cSql := "SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += "AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' AND B3L_MATRIC=B3L_EVEDES "
cSql += "AND B3L_CLAAMB = 'E' AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensE := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nSomaE <> nItensE
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenefFemi

Funcao criada para validar se Beneficiario informado p/ internacao do grupo 3-Obstetrica deve ser do sexo feminino - Critica E021

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenefFemi() 
Local lRetorno := .T.

B3K->(dbSetOrder(1))

If !B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC)))) .Or. (B3K->B3K_SEXO != "3" .And. B3L->B3L_GRPINT == '3')
	lRetorno := .F.
EndIf

B3K->(dbCloseArea())
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EGuiParObs

Funcao criada para validar se Guia com procedimento de parto (normal / cesario) nao classificada no grupo 3-Obstetrica - Critica E022

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EGuiParObs() 
Local lRetorno := .T.

If B3L->B3L_CLAINT $ "E131,E132" .And. B3L->B3L_GRPINT <> '4'
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenFemiC5

Funcao criada para validar se Beneficiario informado para evento x despesa do grupo C50, C53, D05 e D06 deve ser do sexo feminino - Critica E023

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenFemiC5()
Local lRetorno := .T.

If !B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC)))) .Or. (B3K->B3K_SEXO != "3" .And. B3L->B3L_CID $ "C50,C53,D05,D06")
	lRetorno := .F.
EndIf
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenefMasc

Funcao criada para validar se Beneficiario informado para evento x despesa do grupo C61 deve ser do sexo masculino - Critica E024

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenefMasc()
Local lRetorno := .T.

Local lTotalizador := Empty(B3L->B3L_CDTPTB) .AND. Empty(B3L->B3L_CODEVE) .AND. Empty(B3L->B3L_CID)

If (Alltrim(B3L->B3L_CLAAMB) == 'C61' .OR. Alltrim(B3L->B3L_CLAINT) == 'C61') .AND. !lTotalizador 
	B3K->(dbSetOrder(1))
	
	If !B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC)))) .Or. B3K->B3K_SEXO != "1"
		lRetorno := .F.
	EndIf
	B3K->(dbCloseArea())
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EDenRegVaz

Funcao criada para validar se Dente ou regiao nao encontrado para o evento x despesa odontologico - Critica E025

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EDenRegVaz()
Local lRetorno := .T.

/*If SubStr(B3L->B3L_CLAAMB,1,1) == "I" .And. Empty(B3L->B3L_DENREG)
	lRetorno := .F.
EndIf*/
 
Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomIteA1

Funcao criada para validar o item A1 com os subitnes A11, A12 ... A125 - Critica E027

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 01/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomIteA1()
Local cSql			:= ""
Local nSomaA 		:= 0
Local nItensA		:= 0
Local lRetorno		:= .T.

//Total do item A1
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB = 'A1' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaA := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Total dos itens A1
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB like 'A1%' and len(B3L_CLAAMB) > 2 AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensA := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nItensA > nSomaA
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomIteCs

Funcao criada para validar o item C com os subitens C1 .. C20  - Critica E028

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 01/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomIteCs()
Local cSql			:= ""
Local nSomaC 		:= 0
Local nItensC		:= 0
Local lRetorno		:= .T.

//Total do item C
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB = 'C' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaC := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Total dos itens C*
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB BETWEEN 'C1' AND 'C20' AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensC := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nItensC > nSomaC
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESomMamo

Funcao criada para validar os itens C10 e C101 de mamografia - Critica E029

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 01/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESomMamo()
Local cSql			:= ""
Local nSomaC 		:= 0
Local nItensC		:= 0
Local lRetorno		:= .T.

//Total do item C
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB = 'C10' AND B3L_UF='" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nSomaC := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

//Total dos itens C*
cSql := " SELECT SUM(B3L_VLREVE) VLREVE FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND B3L_MATRIC = B3L_EVEDES AND B3L_CLAAMB = 'C101' AND B3L_UF='" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	nItensC := TRB1->VLREVE
EndIf
TRB1->(dbCloseArea())

If nItensC > nSomaC//C101 nao pode ser maior que C10
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmpStaVld

Funcao criada para gravar o tempo gasto para validacao do registro e o novo status

@param nRecno		Recno do registro a ser atualizado
@param cAlias		Alias da tabela do registro
@param cDataIni		Data inicial da validacao
@param cHoraIni		Hora inicial da validacao
@param cStatus		Novo status do registro
@param cTipoVld	1=Job Validação;2=Comparação espelhos; 3 =Arq. Retorno

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function TmpStaVld(nRecno,cAlias,dDataIni,dHoraIni,cStatus,cTipoVld)
Default nRecno		:= 0
Default cAlias		:= ""
Default dDataIni	:= Date()
Default dHoraIni	:= Time()
Default cStatus		:= "1"
Default cTipoVld		:= "1" 

If nRecno > 0 .And. !Empty(cAlias)

	(cAlias)->(dbGoTo(nRecno))
	(cAlias)->(RecLock(cAlias,.F.))
	If (cAlias)->( FieldPos(cAlias + "_STASIB") ) > 0 .and. B3A->B3A_TIPO == '2' //SIB
		If cTipoVld == '2'
			&(cAlias + "->" + cAlias + "_STAESP") := cStatus
		Else
			&(cAlias + "->" + cAlias + "_STASIB") := cStatus
		EndIf
	ElseIf (cAlias)->( FieldPos(cAlias + "_STATUS") ) > 0	//SIB e DIOPS
		&(cAlias + "->" + cAlias + "_STATUS") := cStatus
		&(cAlias + "->" + cAlias + "_DTINVL") := dDataIni
		&(cAlias + "->" + cAlias + "_HRINVL") := dHoraIni
		&(cAlias + "->" + cAlias + "_DTTEVL") := Date()
		&(cAlias + "->" + cAlias + "_HRTEVL") := Time()
	EndIf
	(cAlias)->(MsUnLock())

EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataTrimestre

Funcao criada para transformar a data em trimestre valido para o SIP

@param cData	Data (AAAAMMDD) que sera transformata em trimestre (AAAAMM) ou AAAAMMDD inicial ou final do trimestre
@param nOpc		Tipo de retorno	
	1 - monto o retorno da data AAAAMMDD inicial
	2 - monto o retorno da data AAAAMMDD final
	3 - default - monto o retorno do trimestre AAAAMM

@return cTrimestre	Retorno o trimestre identificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DataTrimestre(cData,cOpc)
Local nTrimestre	:= 0
Local cTrimestre	:= ""
Local aPeriodos		:= {}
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
/*/{Protheus.doc} SIBVLDB001

Funcao criada para validar se o código CCO esta preenchido - Critica B001 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB001(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	cCodCCO := B3K->B3K_CODCCO
Else
	cCodCCO := oModel:GetValue( 'B3KMASTER', 'B3K_CODCCO' )
EndIf

lRet := !Empty(cCodCCO) 

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB002

Funcao criada para validar se o plano de destino do beneficiario é 
igual ao de origem - Critica B002 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB002(oModel)
Local lRet := .T.

Default oModel := Nil	

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB003

Funcao criada para validar  - Critica B003

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB003()
Local lRet := .T.

 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB004

Funcao criada para validar  - Critica 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB004()
Local lRet := .T.

 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB005

Funcao criada para validar  Critica B005
Data de Inclusão é obrigatória

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB005(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_DATINC)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ))
EndIf
 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB006

Funcao criada para validar  Critica B006

Data de Reativação deve ser posterior ou igual à Data de Cancelamento 
existente no cadastro em reativação. 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB006(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := B3K->B3K_DATREA >= B3K->B3K_DATBLO
Else
	lRet := oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' ) >= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
EndIf
 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB007

Funcao criada para validar Critica B007
Data de cancelamento é obrigatória

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB007(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_DATBLO)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' ))
EndIf
 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB008

Funcao criada para validar Critica B008
Data de cancelamento posterior ou igual a data de contratação. 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB008(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := B3K->B3K_DATINC <= B3K->B3K_DATBLO
Else
	lRet := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) <= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
EndIf
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB009

Funcao criada para validar Critica B009
Código de motivo de cancelamento é obrigatório 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB009(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_MOTBLO)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_MOTBLO' ))
EndIf
 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB010

Funcao criada para validar Critica B010
Código de motivo de cancelamento não existe no sistema 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB010(oModel)
Local lRet := .T.
Local cMotBlo := ""
Default oModel := Nil	
	 
If oModel == Nil
	cMotBlo := B3K->B3K_MOTBLO
Else
	cMotBlo := oModel:GetValue( 'B3KMASTER', 'B3K_MOTBLO' )
EndIf

lRet := Empty(cMotBlo) .OR. cMotBlo $ "41,42,43,44,45,46,47,48"

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB011

Funcao criada para validar Critica B011
Código de Motivo de Cancelamento existente no cadastro não permite a reativação do registro. 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB011(oModel)
Local lRet := .T.
Local cMotBlo := ""
Default oModel := Nil	

If oModel == Nil
	cMotBlo := B3K->B3K_MOTBLO
Else
	cMotBlo := oModel:GetValue( 'B3KMASTER', 'B3K_MOTBLO' )
EndIf

lRet := Empty(cMotBlo) .OR. cMotBlo $ "41,42,43"

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB012

Funcao criada para validar Critica B012
Nome de beneficiario é obrigatório 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB012(oModel)
Local lRet := .T.
Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_NOMBEN)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_NOMBEN' ))
EndIf

Return lRet


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB013

Funcao criada para validar Critica B013
Nome de beneficiario invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 17/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB013(oModel)
Local lRet := .T.

Local cNome := ""

Default oModel := Nil	
	 
If oModel == Nil
	cNome := B3K->B3K_NOMBEN
Else
	cNome := oModel:GetValue( 'B3KMASTER', 'B3K_NOMBEN' )
EndIf

lRet := PLVlANSNome(cNome)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVlANSNome

Funcao criada para validar nomes de acordo com a regra da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------

Function PLVlANSNome(cNome)
Local lRet := .T.

Local cInicValid := "D,I,Í,Ì,Ï,O,Ó,Õ,Ô,Ö,U,Ú,Ù,Ü,Y,Ý"
Local cFimValid := "I,Í,Ì,Ï,O,Ó,Õ,Ô,Ö,U,Ú,Ù,Ü,Y,Ý"
Local cConValid := "E,É,È,Ê,Ë,Y,Ý"
Local cCaracVald := "A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z,Ã,Á,À,Â,Ä,É,È,Ê,Ë,Í,Ì,Ï,Ó,Õ,Ô,Ö,Ú,Ù,Ü,Ñ,Ç,Ý"
Local cChars := ""
Local cLetra := ""

Local nI := 0
Local nJ := 0

DEFAULT cNome := ""

cNome := Upper(Alltrim(cNome))
//Deixa o nome apenas com 1 espaço entre as palavras
while (nI := At(Space(2),cNome)) > 0
     cNome := Strtran(cNome,Space(2),Space(1))
Enddo

//Monta um array de palavras
aPalavras := StrTokArr(cNome,Space(1))

nLen := len(aPalavras)
//Valida se o nome tem apenas uma palavra
If nLen <= 1
	lRet := .F.
Else
	//Valida as palavras
	//Primeira palavra só pode ter uma letra se a letra for D,I,O,U ou Y
	If Len(aPalavras[1]) == 1 .AND. !aPalavras[1] $ cInicValid
		lRet := .F.
	Else
	
		For nI := 1 to nLen

			cPalavra := aPalavras[nI]
			
			nLenStr := Len(cPalavra)
			
			//Valida se alguma palavra do meio tem tamamnho 1 e não é um conector ('e' ou 'y')
			If nI > 1 .AND. nI < nLen .AND. nLenStr == 1 .AND. !cPalavra $ cConValid
				lRet := .F.
				Exit
			EndIf
			
			For nJ := 1 to nLenStr
				//Recupero a letra
				cLetra := SubStr(cPalavra,nJ,1)
								
				//Verifica se o caracter é valido
				If !cLetra $ cCaracVald
					lRet := .F.
					Exit
				EndIf
				
				//Valida se o caracter esta repetido mais de 3 vezes seguidas no nome. Ex.: PRRROTHEUS -- O RRR caracteríza um nome invalido.
				If !(cLetra $ cChars) 
					cChars += cLetra + ","
					If AT( Replicate(cLetra,3), cNome ) > 0 
						lRet := .F.
						Exit
					EndIf
				EndIf
	
				
			Next nJ
		
		Next nI
		
		//Ultima palavra só pode ter uma letra se a letra for I,O,U ou Y
		If Len(aPalavras[nLen]) == 1 .AND. !aPalavras[nLen] $ cFimValid
			lRet := .F.
		EndIf
		
	EndIf
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB014

Funcao criada para validar Critica B014
Data de nascimento é obrigatória

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB014(oModel)
Local lRet := .T.

Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_DATNAS)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ))
EndIf
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB015

Funcao criada para validar Critica B015
Data de nascimento deve ser posterior ou igual a 01/01/1890

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB015(oModel)
Local lRet := .T.

Local dData := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dData := B3K->B3K_DATNAS
Else
	dData := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' )
EndIf

lRet := dData >= STOD("18900101")

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB016

Funcao criada para validar Critica B016
Código de sexo do beneficiario é obrigatório

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB016(oModel)
Local lRet := .T.

Default oModel := Nil	
	 
If oModel == Nil
	lRet := !Empty(B3K->B3K_SEXO)
Else
	lRet := !Empty(oModel:GetValue( 'B3KMASTER', 'B3K_SEXO' ))
EndIf
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB017

Funcao criada para validar Critica B017
Código de sexo não existe no sistema (código invalido).

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB017(oModel)
Local lRet := .T.

Local cSexo := ""

Default oModel := Nil	
	 
If oModel == Nil
	cSexo := B3K->B3K_SEXO
Else
	cSexo := oModel:GetValue( 'B3KMASTER', 'B3K_SEXO' ) 
EndIf

lRet := cSexo $ "1,3"

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB018

Funcao criada para validar Critica B018
CPF Invalido

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB018(oModel)
Local lRet := .T.

Local cCPF := ""

Default oModel := Nil	
	 
cCPF := RetCPF(oModel)

If !Empty(cCPF)
	cCPF := PadL(AllTrim(cCPF),11,"0")
	lRet := !(cCPF $ "00000000000,11111111111,22222222222,33333333333,"+;
					 "44444444444,55555555555,66666666666,77777777777,"+;
					 "88888888888,99999999999") .AND. CGC(cCPF,"",.F.)
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB019

Funcao criada para validar Critica B019
CPF é obrigatório para beneficiario titular (independentemente de idade).

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB019(oModel)
Local lRet := .T.

Local cCPF := ""
Local cTipoDep := ""

Default oModel := Nil	
	 
If oModel == Nil
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
	cCPF := RetCPF(oModel)
Else
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
	cCPF := RetCPF(oModel) 
EndIf

lRet := cTipoDep != '01' .OR. !Empty(cCPF)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB020

Funcao criada para validar Critica B020
CPF é obrigatório para beneficiario dependente com idade igual ou superior a 18 anos.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB020(oModel)
Local lRet := .T.

Local cCPF := ""

Local nIdade := 0

Local dDatNas := STOD("")

Default oModel := Nil	

	 
If oModel == Nil
	dDatNas := B3K->B3K_DATNAS
	cCPF := RetCPF(oModel)
	nIdade	:= Calc_Idade(dDataBase,dDatNas)
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
Else
	dDatNas := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ) 
	cCPF := RetCPF(oModel)
	nIdade	:= Calc_Idade(dDataBase,dDatNas) 
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
EndIf

lRet := cTipoDep == '01' .OR. nIdade < 18 .OR. !Empty(cCPF)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB021

Funcao criada para validar Critica B021
CPF ou Nome da Mãe ou CNS ou PIS/PASEP, um deles é obrigatório para dependente menor de idade.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB021(oModel)
Local lRet := .T.

Local cCPF := ""
Local cNomeMae := ""
Local cCNS := ""
Local cPisPas := ""
Local cTipoDep := ""

Local nIdade := 0

Local dDatNas := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dDatNas := B3K->B3K_DATNAS
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
	cCPF := RetCPF(oModel)
	cNomeMae := AllTrim(B3K->B3K_NOMMAE)
	cPisPas := AllTrim(B3K->B3K_PISPAS)
	cCNS := AllTrim(B3K->B3K_CNS)
	nIdade	:= Calc_Idade(dDataBase,dDatNas)
Else
	dDatNas := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ) 
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
	cCPF := RetCPF(oModel)
	cNomeMae := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_NOMMAE' ))
	cPisPas := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_PISPAS' ))
	cCNS := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNS' ))
	nIdade	:= Calc_Idade(dDataBase,dDatNas) 
EndIf

lRet := cTipoDep == '01' .OR. nIdade >= 18 .OR. (nIdade < 18 .AND. (!Empty(cCPF) .OR. !Empty(cNomeMae) .OR. !Empty(cPisPas) .OR. !Empty(cCNS)) )

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB022

Funcao criada para validar Critica B022
Nome da Mãe ou CNS ou PIS/PASEP, um deles é obrigatório para titular e dependente maior de idade.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB022(oModel)
Local lRet := .T.

Local cNomeMae := ""
Local cCNS := ""
Local cPisPas := ""
Local cTipoDep := ""

Local nIdade := 0

Local dDatNas := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dDatNas := B3K->B3K_DATNAS
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
	cNomeMae := AllTrim(B3K->B3K_NOMMAE)
	cPisPas := AllTrim(B3K->B3K_PISPAS)
	cCNS := AllTrim(B3K->B3K_CNS)
	nIdade	:= Calc_Idade(dDataBase,dDatNas)
Else
	dDatNas := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ) 
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
	cNomeMae := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_NOMMAE' ))
	cPisPas := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_PISPAS' ))
	cCNS := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNS' ))
	nIdade	:= Calc_Idade(dDataBase,dDatNas) 
EndIf

lRet := nIdade < 18 .OR. !Empty(cNomeMae) .OR. !Empty(cPisPas) .OR. !Empty(cCNS)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB023

Funcao criada para validar Critica B023
PIS/PASEP invalido	

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB023(oModel)
Local lRet := .T.

Local cPisPas := ""

Default oModel := Nil	
	 
If oModel == Nil
	
	cPisPas := AllTrim(B3K->B3K_PISPAS)
	
Else
	
	cPisPas := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_PISPAS' ))
	 
EndIf

lRet := Empty(cPisPas) .OR. ChkPis(cPisPas)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB025

Funcao criada para validar Critica B025
Nome da Mãe Invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB025(oModel)
Local lRet := .T.

Local cNomeMae := ""

Default oModel := Nil	
	 
If oModel == Nil
	cNomeMae := B3K->B3K_NOMMAE
Else
	cNomeMae := oModel:GetValue( 'B3KMASTER', 'B3K_NOMMAE' )
EndIf

lRet := PLVlANSNome(cNomeMae)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB026

Funcao criada para validar Critica B026
CNS invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB026(oModel)
Local lRet := .T.

Local cCNS := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCNS := B3K->B3K_CNS
Else
	cCNS := oModel:GetValue( 'B3KMASTER', 'B3K_CNS' )
EndIf

lRet := Empty(cCNS) .OR. HS_VldCns(cCNS)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB027

Funcao criada para validar Critica B027
Código de Identificação do Beneficiario é obrigatório

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 18/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB027(oModel)
Local lRet := .T.

Local cCod := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCod := B3K->B3K_MATRIC
Else
	cCod := oModel:GetValue( 'B3KMASTER', 'B3K_MATRIC' )
EndIf

lRet := !Empty(cCod)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB029

Funcao criada para validar Critica B029
Código de Indicação de endereço é obrigatório para residentes no Brasi

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB029(oModel)
Local lRet := .T.     


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB030

Funcao criada para validar Critica B030
Código de Indicação de endereço não deve existir para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB030(oModel)
Local lRet := .T.

Local cTipEnd := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cTipEnd := B3K->B3K_TIPEND
	cResExt := B3K->B3K_RESEXT
Else
	cTipEnd := oModel:GetValue( 'B3KMASTER', 'B3K_TIPEND' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .Or. Empty(cTipEnd)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB031

Funcao criada para validar Critica B031
Logradouro é obrigatório para beneficiarios residentes no Brasil

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB031(oModel)
Local lRet := .T.


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB032

Funcao criada para validar Critica B032
Logradouro não deve existir para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB032(oModel)
Local lRet := .T.

Local cEnd := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cEnd  := B3K->B3K_ENDERE
	cResExt := B3K->B3K_RESEXT
Else
	cEnd  := oModel:GetValue( 'B3KMASTER', 'B3K_ENDERE' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .Or. Empty(cEnd)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB033

Funcao criada para validar Critica B033
Número do Logradouro não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB033(oModel)
Local lRet := .T.

Local cNumEnd := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cNumEnd  := B3K->B3K_NR_END
	cResExt := B3K->B3K_RESEXT
Else
	cNumEnd  := oModel:GetValue( 'B3KMASTER', 'B3K_NR_END' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .Or. Empty(cNumEnd)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB034

Funcao criada para validar Critica B034
Número do Logradouro é obrigatório para beneficiarios residentes no Brasil

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB034(oModel)
Local lRet := .T.


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB035

Funcao criada para validar Critica B035
Complemento Logradouro não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB035(oModel)
Local lRet := .T.

Local cComplem := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cComplem  := B3K->B3K_COMEND
	cResExt := B3K->B3K_RESEXT
Else
	cComplem  := oModel:GetValue( 'B3KMASTER', 'B3K_COMEND' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .OR. Empty(cComplem)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB036

Funcao criada para validar Critica B036
Bairro não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB036(oModel)
Local lRet := .T.

Local cBairro := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cBairro  := B3K->B3K_BAIRRO
	cResExt := B3K->B3K_RESEXT
Else
	cBairro  := oModel:GetValue( 'B3KMASTER', 'B3K_BAIRRO' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .OR. Empty(cBairro)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB037

Funcao criada para validar Critica B037
Código de município é obrigatório para beneficiarios residentes no Brasil

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB037(oModel)
Local lRet := .T.


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB038

Funcao criada para validar Critica B038
Código de município não existe na tabela de município do IBGE.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB038(oModel)
Local lRet := .T.

Local cSql := ""
Local cCodMun := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCodMun := B3K->B3K_CODMUN
Else
	cCodMun := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODMUN' )) 
EndIf

If !Empty(cCodMun)
	
	//BID_FILIAL+BID_CODMUN
	cSql := " SELECT BID_CODMUN FROM " + RetSqlName("BID") 
	cSql += " WHERE BID_FILIAL = '" + xFilial("BID") + "' " 
	cSql += " AND BID_CODMUN = '" + cCodMun + "' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	lRet := !TRB1->(Eof())
	TRB1->(dbCloseArea())

EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB039

Funcao criada para validar Critica B039
Código de município não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB039(oModel)
Local lRet := .T.

Local cCodMun := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCodMun  := B3K->B3K_CODMUN
	cResExt := B3K->B3K_RESEXT
Else
	cCodMun  := oModel:GetValue( 'B3KMASTER', 'B3K_CODMUN' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .OR. Empty(cCodMun)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB040

Funcao criada para validar Critica B040
CEP é obrigatório para beneficiarios residentes no Brasil

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB040(oModel)
Local lRet := .T.

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB041

Funcao criada para validar Critica B041
CEP não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB041(oModel)
Local lRet := .T.

Local cCEP := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCEP  := B3K->B3K_CEPUSR
	cResExt := B3K->B3K_RESEXT
Else
	cCEP  := oModel:GetValue( 'B3KMASTER', 'B3K_CEPUSR' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .OR. Empty(cCEP)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB042

Funcao criada para validar Critica B042
Código de município de residência não existe na tabela de município do IBGE.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB042(oModel)
Local lRet := .T.

Local cSql := ""
Local cCodMun := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCodMun := B3K->B3K_MUNICI
Else
	cCodMun := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_MUNICI' )) 
EndIf

If !Empty(cCodMun) .And. SIBVLDB081(oModel)
	
	//BID_FILIAL+BID_CODMUN
	cSql := " SELECT BID_CODMUN FROM " + RetSqlName("BID") 
	cSql += " WHERE BID_FILIAL = '" + xFilial("BID") + "' " 
	cSql += " AND BID_CODMUN = '" + cCodMun + "' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	lRet := !TRB1->(Eof())
	TRB1->(dbCloseArea())

EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB043

Funcao criada para validar Critica B043
Código de município de residência não deve existir no cadastro para beneficiarios residentes no exterior

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB043(oModel)
Local lRet := .T.

Local cMunRes := ""
Local cResExt := ""

Default oModel := Nil	
	 
If oModel == Nil
	cMunRes  := B3K->B3K_MUNICI
	cResExt := B3K->B3K_RESEXT
Else
	cMunRes  := oModel:GetValue( 'B3KMASTER', 'B3K_MUNICI' )
	cResExt := oModel:GetValue( 'B3KMASTER', 'B3K_RESEXT' )
EndIf

lRet := cResExt != '1' .OR. Empty(cMunRes)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB044

Funcao criada para validar Critica B044
Código de município de residência não deve existir no cadastro para beneficiarios com endereço residencial

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB044(oModel)
Local lRet := .T.

Local cMunRes := ""
Local cTipEnd := ""

Default oModel := Nil	
	 
If oModel == Nil
	cMunRes  := B3K->B3K_MUNICI
	cTipEnd := B3K->B3K_TIPEND
Else
	cMunRes  := oModel:GetValue( 'B3KMASTER', 'B3K_MUNICI' )
	cTipEnd := oModel:GetValue( 'B3KMASTER', 'B3K_TIPEND' )
EndIf

lRet := cTipEnd != '2' .OR. Empty(cMunRes)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB045

Funcao criada para validar Critica B045
DN não deve existir no cadastro para beneficiarios com data de nascimento anterior a 01/01/2007

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB045(oModel)
Local lRet := .T.

Local cDN := ""

Local dDatNas := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	cDN  := B3K->B3K_DN
	dDatNas := B3K->B3K_DATNAS
Else
	cDN := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_DN' )) 
	dDatNas := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ) 
EndIf

lRet := Empty(cDN) .OR. dDatNas >= STOD('20070101')

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB046

Funcao criada para validar Critica B046
Data de nascimento deve ser anterior ou igual à primeira data da contratação do plano

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB046(oModel)
Local lRet := .T.

Local dDatCon := STOD("")
Local dDatNas := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dDatCon  := B3K->B3K_DATINC
	dDatNas := B3K->B3K_DATNAS
Else
	dDatCon := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) 
	dDatNas := oModel:GetValue( 'B3KMASTER', 'B3K_DATNAS' ) 
EndIf

lRet := dDatNas <= dDatCon

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB047

Funcao criada para validar Critica B047
Ja existe registro ativo com o mesmo CPF e plano na operadora.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB047(oModel)
Local lRet := .T.

Local cSql := ""
Local cCodOpe := ""
Local cCodPro := ""
Local cMatric := ""
Local cCpf := ""
Local cForCon := ""

Local nCont := 0

Default oModel := Nil	
	 
If oModel == Nil
	cCodOpe  := B3K->B3K_CODOPE
	cCodPro := B3K->B3K_CODPRO
	cMatric := B3K->B3K_MATRIC
	cCPF := RetCPF(oModel)
Else
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
	cCodPro := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODPRO' )) 
	cMatric := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_MATRIC' )) 
	cCPF := RetCPF(oModel) 
EndIf

If !Empty(cCpf)
	
	cSql := " SELECT B3J_FORCON FROM " + RetSqlName("B3J") 
	cSql += " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' " 
	cSql += " AND B3J_CODOPE = '" + cCodOpe + "' "
	cSql += " AND B3J_CODIGO = '" + cCodPro + "' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	If !TRB1->(Eof())
		cForCon := TRB1->B3J_FORCON
	EndIf
	TRB1->(dbCloseArea())
	
	//'1=Individual/Familiar;2=Coletivo Empresarial;3=Coletivo por Adesao'
	If cForCon = '1'
	
		cSql := " SELECT COUNT(*)CONT FROM " + RetSqlName("B3K") 
		cSql += " WHERE B3K_FILIAL = '" + xFilial("B3K") + "' " 
		cSql += " AND B3K_CODOPE = '" + cCodOpe + "' "
		cSql += " AND B3K_CODPRO = '" + cCodPro + "' "
		cSql += " AND B3K_CPF = '" + cCPF + "' "
		cSql += " AND B3K_MATRIC <> '" + cMatric + "' "
		cSql += " AND B3K_DATBLO = '' "
		cSql += " AND D_E_L_E_T_ = ' '" 	
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
		
		If !TRB1->(Eof())
			nCont := TRB1->CONT
		EndIf
		TRB1->(dbCloseArea())
		
		lRet := nCont == 0
	
	EndIf
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB049

Funcao criada para validar Critica B049
Número do plano (RPS) e código do plano (SCPA) não podem ser informados simultaneamente.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB049(oModel)
Local lRet := .T.

Local cRPS := ""
Local cSCPA := ""

Default oModel := Nil	
	 
If oModel == Nil
	cRPS  := B3K->B3K_SUSEP
	cSCPA  := B3K->B3K_SCPA
Else
	cRPS := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SUSEP' )) 
	cSCPA := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SCPA' )) 
EndIf

lRet := Empty(cRPS) .OR. Empty(cSCPA)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB050

Funcao criada para validar Critica B050
Um dos planos (RPS ou SCPA) é obrigatório

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB050(oModel)
Local lRet := .T.

Local cRPS := ""
Local cSCPA := ""

Default oModel := Nil	
	 
If oModel == Nil
	cRPS  := B3K->B3K_SUSEP
	cSCPA  := B3K->B3K_SCPA
Else
	cRPS := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SUSEP' )) 
	cSCPA := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SCPA' )) 
EndIf

lRet := !Empty(cRPS) .OR. !Empty(cSCPA)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB051

Funcao criada para validar Critica B051
Data de contratação do plano é obrigatória.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB051(oModel)
Local lRet := .T.

Local dDatCon := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dDatCon  := B3K->B3K_DATINC
Else
	dDatCon := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) 
EndIf

lRet := !Empty(dDatCon)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB052

Funcao criada para validar Critica B052
Data de contratação do plano deve ser posterior ou igual a 01/01/1940

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB052(oModel)
Local lRet := .T.

Local dDatCon := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	dDatCon  := B3K->B3K_DATINC
Else
	dDatCon := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) 
EndIf

lRet := dDatCon >= STOD('19400101')

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB053

Funcao criada para validar Critica B053
Data de Contratação deve ser posterior ou igual a 01/01/1999, pois o plano informado é RPS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB053(oModel)
Local lRet := .T.

Local cRPS := STOD("")

Local dDatCon := STOD("")

Default oModel := Nil	
	 
If oModel == Nil
	cRPS  := B3K->B3K_SUSEP
	dDatCon  := B3K->B3K_DATINC
Else
	cRPS := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SUSEP' )) 
	dDatCon := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) 
EndIf

lRet := Empty(cRPS) .OR. dDatCon >= STOD('19990101')

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB054

Funcao criada para validar Critica B054
Código de relação de dependência é obrigatório

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB054(oModel)
Local lRet := .T.

Local cRelDep := ""

Default oModel := Nil	
	 
If oModel == Nil
	cRelDep  := B3K->B3K_TIPDEP
Else
	cRelDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
EndIf

lRet := !Empty(cRelDep)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB055

Funcao criada para validar Critica B055
Código de relação de dependência não existe no sistema.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB055(oModel)
Local lRet := .T.

Local cRelDep := ""

Default oModel := Nil	
	 
If oModel == Nil
	cRelDep  := B3K->B3K_TIPDEP
Else
	cRelDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
EndIf

lRet := cRelDep $ '01,03,04,06,08,10'

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB056

Funcao criada para validar Critica B056
Código de Cobertura Parcial Temporaria (CPT) é obrigatório

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB056(oModel)
Local lRet := .T.

Local cCPT := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCPT  := B3K->B3K_COBPAR
Else
	cCPT := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_COBPAR' )) 
EndIf

lRet := !Empty(cCPT)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB057

Funcao criada para validar Critica B057
Código de Cobertura Parcial Temporaria (CPT) não existe no sistema

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB057(oModel)
Local lRet := .T.

Local cCPT := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCPT  := B3K->B3K_COBPAR
Else
	cCPT := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_COBPAR' )) 
EndIf

lRet := cCPT $ "0,1"

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB058

Funcao criada para validar Critica B058
Código de itens de procedimentos excluídos da cobertura (IPEC) não existe no sistema.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB058(oModel)
Local lRet := .T.

Local cItExc := ""

Default oModel := Nil	
	 
If oModel == Nil
	cItExc  := B3K->B3K_ITEEXC
Else
	cItExc := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_ITEEXC' )) 
EndIf

lRet := cItExc $ "0,1"

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB059

Funcao criada para validar Critica B059
CNPJ e CEI da empresa contratante não podem existir no cadastro simultaneamente

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB059(oModel)
Local lRet := .T.

Local cCNPJ := ""
Local cCEI := ""

Default oModel := Nil	

If oModel == Nil
	cCNPJ  := B3K->B3K_CNPJCO
	cCEI  := B3K->B3K_CEICON
Else
	cCNPJ := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNPJCO' )) 
	cCEI := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CEICON' )) 
EndIf

lRet := Empty(cCNPJ) .OR. Empty(cCEI)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB060

Funcao criada para validar Critica B060
CNPJ ou CEI da empresa contratante, um deles deve existir para plano coletivo.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB060(oModel)
Local lRet := .T.

Local cCNPJ := ""
Local cCEI := ""
Local cCodPro := ""
Local cCodOpe := ""
Local cSql := ""
Local cForCon := ""

Default oModel := Nil	

If oModel == Nil
	cCNPJ  := B3K->B3K_CNPJCO
	cCEI  := B3K->B3K_CEICON
	cCodPro  := B3K->B3K_CODPRO
	cCodOpe  := B3K->B3K_CODOPE
Else
	cCNPJ := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNPJCO' )) 
	cCEI := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CEICON' )) 
	cCodPro := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODPRO' )) 
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
EndIf

cSql := " SELECT B3J_FORCON FROM " + RetSqlName("B3J") 
cSql += " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' " 
cSql += " AND B3J_CODOPE = '" + cCodOpe + "' "
cSql += " AND B3J_CODIGO = '" + cCodPro + "' "
cSql += " AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	cForCon := TRB1->B3J_FORCON
EndIf
TRB1->(dbCloseArea())


lRet := Empty(cForCon) .OR. (cForCon == '1' .OR. !Empty(cCNPJ) .OR. !Empty(cCEI))

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB061

Funcao criada para validar Critica B061
CNPJ ou CEI da empresa contratante não deve existir para plano individual ou familiar.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB061(oModel)
Local lRet := .T.

Local cCNPJ := ""
Local cCEI := ""
Local cCodPro := ""
Local cCodOpe := ""
Local cSql := ""
Local cForCon := ""

Default oModel := Nil	

If oModel == Nil
	cCNPJ  := B3K->B3K_CNPJCO
	cCEI  := B3K->B3K_CEICON
	cCodPro  := B3K->B3K_CODPRO
	cCodOpe  := B3K->B3K_CODOPE
Else
	cCNPJ := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNPJCO' )) 
	cCEI := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CEICON' )) 
	cCodPro := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODPRO' )) 
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
EndIf

cSql := " SELECT B3J_FORCON FROM " + RetSqlName("B3J") 
cSql += " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' " 
cSql += " AND B3J_CODOPE = '" + cCodOpe + "' "
cSql += " AND B3J_CODIGO = '" + cCodPro + "' "
cSql += " AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If !TRB1->(Eof())
	cForCon := TRB1->B3J_FORCON
EndIf
TRB1->(dbCloseArea())


lRet := Empty(cForCon) .OR. (cForCon != '1' .OR. (Empty(cCNPJ) .AND. Empty(cCEI)))

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB062

Funcao criada para validar Critica B062
CNPJ da empresa contratante invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB062(oModel)
Local lRet := .T.

Local cCNPJ := ""

Default oModel := Nil	

If oModel == Nil
	cCNPJ  := B3K->B3K_CNPJCO
Else
	cCNPJ := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNPJCO' )) 
EndIf

lRet := Empty(cCNPJ) .OR. CGC(cCNPJ,"",.F.)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB063

Funcao criada para validar Critica B063
CEI da empresa contratante invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB063(oModel)
Local lRet := .T.

Local cCEI := ""

Default oModel := Nil	

If oModel == Nil
	cCEI  := B3K->B3K_CEICON
Else
	cCEI := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CEICON' )) 
EndIf

lRet := Empty(cCEI) .OR. PlsVldCEI(cCEI)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsVldCEI

Funcao criada para validar um CEI

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------

Function PlsVldCEI(cCEI)
Local lRet := .T.

Local cPeso := '74185216374'
Local cNumero := ""
Local cDigito :=""
Local cDV := ""

Local nSoma := 0
Local nI := 0

Default cCEI := ""

If Len(cCEI) <> 12
	lRet := .F.
Else
	cNumero := SubStr(cCei,1,11)
	cDigito := SubStr(cCei,12,1)
	
	//Soma o produto dos dígitos vezes os pesos
	For nI := 1 to 11
		
		nSoma += (Val(SubStr(cNumero,nI,1)) * Val(SubStr(cPeso,nI,1)))
		
	Next nI
	
	//Recupera a dezena
	cValor := Right( Alltrim(Str(nSoma)), 2 ) 
	//Soma o digito da dezena do resultado com o dígito da unidade do resultado
	nSoma := Val(SubStr(cValor,1,1)) + Val(SubStr(cValor,2,1)) 
	
	//Subtrai de dez o digito da unidade do item anterior
	nSoma := IIf(nSoma > 9, 0,10 - nSoma)
	//Recupera o digito da unidade do resultado que é o digito verificador
	cDV := Right( Alltrim(Str(nSoma)), 1 )
	
	lRet := cDigito == cDV
	
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB064

Funcao criada para validar Critica B064
Campo de Identificação de beneficiario titular é obrigatório para beneficiario dependente.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB064(oModel)
Local lRet := .T.

Local cTipoDep := ""
Local cTitular := ""

Default oModel := Nil	

If oModel == Nil
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
	cTitular  := AllTrim(B3K->B3K_CODTIT)
Else
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
	cTitular := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODTIT' )) 
EndIf

lRet := cTipoDep == '01' .OR. !Empty(cTitular)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB065

Funcao criada para validar Critica B065
Campo de Identificação de beneficiario titular não pertence a um titular

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB065(oModel)
Local lRet := .T.

Local cSql := ""
Local cCodOpe := ""
Local cTitular := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCodOpe  := B3K->B3K_CODOPE
	cTitular := B3K->B3K_CODTIT
	cTipDep := B3K->B3K_TIPDEP
Else
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
	cTitular := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODTIT' ))
	cTipDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
EndIf
If !Empty(cTipDep) .AND. cTipDep <> '01'
	cSql := " SELECT COUNT(*)CONT FROM " + RetSqlName("B3K") 
	cSql += " WHERE B3K_FILIAL = '" + xFilial("B3K") + "' " 
	cSql += " AND B3K_CODOPE = '" + cCodOpe + "' "
	cSql += " AND (B3K_MATRIC = '" + cTitular + "' "
	cSql += " OR   B3K_MATANT = '" + cTitular + "') "
	cSql += " AND B3K_TIPDEP = '01' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	lRet := TRB1->CONT > 0
	
	TRB1->(dbCloseArea())
	
	If !lRet
		cSql := " SELECT COUNT(*)CONT FROM " + RetSqlName("B3W") 
		cSql += " WHERE B3W_FILIAL = '" + xFilial("B3W") + "' " 
		cSql += " AND B3W_MATRIC = '" + cTitular + "' "
		cSql += " AND B3W_TIPDEP = '1' "
		cSql += " AND D_E_L_E_T_ = ' '" 	
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
		
		lRet := TRB1->CONT > 0
		
		TRB1->(dbCloseArea())
	EndIf
	
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB066

Funcao criada para validar Critica B066
Campo de Identificação de beneficiario titular não deve existir no cadastro para beneficiario titular.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB066(oModel)
Local lRet := .T.

Local cTipoDep := ""
Local cTitular := ""

Default oModel := Nil	

If oModel == Nil
	cTipoDep := AllTrim(B3K->B3K_TIPDEP)
	cTitular  := AllTrim(B3K->B3K_CODTIT)
Else
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' )) 
	cTitular := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODTIT' )) 
EndIf

lRet := cTipoDep != '01' .OR. Empty(cTitular)
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSALTANS

Funcao criada para corrigir a critica e enviar a alteração para a ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSALTANS(oModel)

	Local dDtRef 	:= STOD("")

	Local nI 		:= 0
	Local nLen 		:= 0

	Local aCampos 	:= {}
	Local aArea 	:= B3K->(GetArea())

	Local lInclui 	:= .T.

	Local cMsg 		:= ""
	Local cAlias 	:= ""
	Local cMotBlo 	:= ""
	Local cVlrAnt 	:= ""
	Local cVlrNovo 	:= ""

	Local cCriEsp 	:= ""

	Local oModelB3F := oModel:GetModel( 'B3FDETAIL' )

	cAlias := oModelB3F:getValue( "B3F_ORICRI")

	If oModelB3F:getValue( "B3F_STATUS") == '1' .AND. cAlias != "B3W"
		
		If Pergunte('PLSENVANS',.T.,"Enviar dados do Beneficiario para ANS",.F.)
			
			dDtRef := If(Empty(MV_PAR01),dDataBase,MV_PAR01)
			cCampos := AllTrim(oModelB3F:getValue( "B3F_CAMPOS"))
			cCodCri := AllTrim(oModelB3F:getValue( "B3F_CODCRI"))
			cChvOri := PadL(Alltrim(str(oModelB3F:getValue( "B3F_CHVORI"))),10)
			
			nRecno := oModelB3F:getValue( "B3F_CHVORI")
			cIdeOri := oModelB3F:getValue( "B3F_IDEORI")
			cDesOri := oModelB3F:getValue( "B3F_DESORI")
			cRegANS := oModelB3F:getValue( "B3F_CODOPE")
			
			cOpe := RetOpe(cCodCri,nRecno)
			
			//Cria um registro de alteração para ser enviado à ANS
			If !Empty(cCampos) .AND. !Empty(dDtRef) .AND. !Empty(cOpe)
			
				cHoraMov := Time()

				If cOpe == SIB_RETIFIC
					posBenefAns(cRegANS)
					aCampos := StrTokArr2(cCampos,".")
					nLen := len(aCampos)
					For nI := 1 to nLen
						cCampo := aCampos[nI]
						
						cVlrAnt := &("B3W->B3W" + SubStr(cCampo,4,len(cCampo) ) )
						cVlrNovo := &("B3K->" + cCampo)

						PlAtuHisOpe(nRecno,cCampo,dDtRef,cOpe,cIdeOri,;
										cDesOri,,,cRegANS,;
										,cHoraMov,cVlrAnt,cVlrNovo)
					Next nI
				Else
					PlAtuHisOpe(nRecno,"",dDtRef,cOpe,cIdeOri,;
										cDesOri,,,cRegANS,;
										,cHoraMov,cVlrAnt,cVlrNovo)
				EndIf


				If cOpe $ SIB_CANCELA + "," + SIB_REATIVA 
					B3K->(DbGoto(nRecno))
					
					//Atualizo o histórico de cancelamentos
					PLInHisCanCO(dDtRef,cOpe==SIB_CANCELA,cIdeOri,IIf(cOpe==SIB_CANCELA,B3K->B3K_MOTBLO,""),cHoraMov)
								
				EndIf
				
				CorrigeCritica(oModel)
				
				//Coloca o Alias para ser validado novamente
				AtuStatAlias(cAlias,oModelB3F:getValue( "B3F_CHVORI"),oModelB3F:getValue( "B3F_TIPO")  )
				
			EndIf
		EndIf
	ElseIf cAlias == "B3W"
		cMsg := "Operação não disponível para este tipo de crítica"
		Alert(cMsg)
	Else
		cMsg := "A crítica ja foi corrigida."
		Alert(cMsg)
	EndIf

	RestArea(aArea)

Return cMsg

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetOpe

Funcao criada para retornar a operação que deve ser enviada para a ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016

#DEFINE SIB_INCLUIR    "1" // Incluir
#DEFINE SIB_RETIFIC    "2" // Retificar
#DEFINE SIB_MUDCONT    "3" // Mud.Contrat
#DEFINE SIB_CANCELA    "4" // Cancelar
#DEFINE SIB_REATIVA    "5" // Reativar
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetOpe(cCodCri,nRecno)
	Local cOpe := ""
	Local cCritInc := "E029"
	Local cCritBlo := "E031"
	Local aArea := B3K->(GetArea())

	If cCodCri $ cCritInc
		cOpe := SIB_INCLUIR
	ElseIf cCodCri $ cCritBlo
		B3K->(DbGoto(nRecno))
		If cCodCri == "E031" //Status diferente entre Central e ANS
			If B3K->B3K_SITANS == "A"
				cOpe := SIB_REATIVA
			ElseIf B3K->B3K_SITANS == "I"
				cOpe := SIB_CANCELA
			EndIf
		EndIf
	Else
		cOpe := SIB_RETIFIC
	EndIf

	RestArea(aArea)
Return cOpe

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} posBenefAns

Posiciona no registro da beneficiário na ANS B3W

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function posBenefAns(cRegANS)
	Local lFound := .F.
	B3W->(DbSetOrder(1)) //B3W_FILIAL+B3W_CODOPE+B3W_CODCCO
	lFound := B3W->(MsSeek(xFilial("B3W")+cRegANS+B3K->B3K_CODCCO)) 

Return lFound

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CorrigeCritica

Funcao criada para corrigir a critica

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------

Static Function CorrigeCritica(oModel)

Local cSql			:= ""	//Query a ser executada
Local lRet			:= .T. 

If oModel <> Nil

//	cSql := " UPDATE " + RetSqlName('B3F') + " SET B3F_STATUS='2'"
	cSql := " DELETE FROM " + RetSqlName('B3F') + " "
	cSql += " WHERE "
	cSql += "	B3F_FILIAL = '" + xFilial("B3F") + "' "
	cSql += " AND B3F_CODOPE = '" + oModel:getValue( "B3FDETAIL", "B3F_CODOPE") + "' "
	cSql += " AND B3F_ORICRI = '" + oModel:getValue( "B3FDETAIL", "B3F_ORICRI") + "' "
	cSql += " AND B3F_CHVORI = " + PADL(AllTrim(Str(oModel:getValue( "B3FDETAIL", "B3F_CHVORI"))),10) + " "
	cSql += " AND B3F_CODCRI = '" + oModel:getValue( "B3FDETAIL", "B3F_CODCRI") + "' "
	cSql += " AND B3F_TIPO = '"   + oModel:getValue( "B3FDETAIL", "B3F_TIPO") + "' "
	
	nRet := TCSQLEXEC(cSql)
	If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
		nRet := TCSQLEXEC("COMMIT")
	Endif
	
	lRet := nRet >= 0
EndIf
//Refresh no model para carregar a alteração
oModel:Deactivate()
oModel:Activate()

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuStatAlias

Funcao criada para atualizar o status da tabela que foi criticada

@param cAlias		Alias da tabela do registro
@param nRecno		Recno do registro a ser atualizado
@param cTipoVld	1=Job Validação;2=Comparação espelhos; 3 =Arq. Retorno

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------

Static Function AtuStatAlias(cAlias,nRecno,cTipoVld)

DEFAULT cAlias := ""
DEFAULT nRecno := 0

If !Empty (cAlias) .AND. nRecno > 0
	(cAlias)->(DbGoTo(nRecno))
	
	RecLock(cAlias,.F.)
		If cTipoVld = "2"
			&( cAlias + "->" + cAlias + "_STAESP := '1'" )
		Else	
			&( cAlias + "->" + cAlias + "_STASIB := '1'" )
		EndIf	
	(cAlias)->(MsUnlock())

EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB067

Funcao criada para validar Critica B067
Data de contratação deve ser posterior a maior data existente no cadastro: Data de Reativação ou Data de Contratação.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB067(oModel)
Local lRet := .T.
Local cCodOpe := ""
Local cMatOri := ""
Local dDatCon := STOD("")
Local dDatTran := STOD("")
Local aAreaB3K := B3K->(GetArea())
Default oModel := Nil	

If oModel == Nil
	cCodOpe  := AllTrim(B3K->B3K_CODOPE)
	cMatOri  := AllTrim(B3K->B3K_TRAORI)
	dDatTran := B3K->B3K_DATINC
	dDatRea  := B3K->B3K_DATREA
Else
	cCodOpe 	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
	cMatOri 	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TRAORI' )) 
	dDatTran 	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' )
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
EndIf

If !Empty(cMatOri)
	B3K->(DbSetOrder(1))
	If !B3K->(dbSeek(xFilial("B3K")+cCodOpe+cMatOri))
		dDatCon := B3K->B3K_DATINC
	EndIf
	
	lRet := dDatTran >= dDatCon .AND. dDatTran >= dDatRea
EndIf

RestArea(aAreaB3K)
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB068

Funcao criada para validar Critica B068
Data de Contratação deve ser anterior ou igual a menor data existente no cadastro:
	Data Histórico ou 
	Data Cancelamento ou 
	Data Reativação ou 
	Data de Inclusão. 
Se não tiver havido mudança contratual.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB068(oModel)
Local lRet := .T.

Local cMatDes := ""

Local dDatInc := STOD("")
Local dDatBlo := STOD("")
Local dDatRea := STOD("")

Default oModel := Nil	

If oModel == Nil
	cMatDes  := AllTrim(B3K->B3K_TRADES)
	dDatInc := B3K->B3K_DATINC
	dDatBlo  := B3K->B3K_DATBLO
	dDatRea  := B3K->B3K_DATREA
	
Else
	cMatDes 	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TRADES' )) 
	dDatInc 	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' )
	dDatBlo  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
EndIf

If Empty(cMatDes)
	lRet := (Empty(dDatBlo) .OR. dDatInc <= dDatBlo) .AND. (Empty(dDatRea) .OR. dDatInc <= dDatRea)
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB069

Funcao criada para validar Critica B069
Data de Contratação deve ser anterior ou igual a menor data existente no cadastro: 
	Data Histórico ou 
	Data Cancelamento ou 
	Data Reativação ou 
	Data da última mudança contratual. 
Se tiver havido mudança contratual.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB069(oModel)
Local lRet := .T.

Local cMatDes := ""

Local dDatInc := STOD("")
Local dDatBlo := STOD("")
Local dDatRea := STOD("")

Default oModel := Nil	

If oModel == Nil
	cMatDes  := AllTrim(B3K->B3K_TRADES)
	dDatInc := B3K->B3K_DATINC
	dDatBlo  := B3K->B3K_DATBLO
	dDatRea  := B3K->B3K_DATREA
	
Else
	cMatDes 	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TRADES' )) 
	dDatInc 	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' )
	dDatBlo  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
EndIf

If Empty(cMatDes)
	lRet := dDatInc <= dDatBlo .AND. dDatInc <= dDatRea
EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB070

Funcao criada para validar Critica B070
Ja existe registro ativo com o mesmo CPF, plano e empresa contratante na operadora.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB070(oModel)
Local lRet := .T.

Local cSql		:= ""
Local cCodOpe := ""
Local cCodPro := ""
Local cForCon := ""
Local cMatric := ""
Local cCpf 	:= ""
Local cCnpj 	:= ""
Local cCEI 	:= ""

Local nCont := 0

Default oModel := Nil	
	 
If oModel == Nil
	cCodOpe := B3K->B3K_CODOPE
	cCodPro := B3K->B3K_CODPRO
	cMatric := B3K->B3K_MATRIC
	cCPF := RetCPF(oModel)
	cCnpj 	 := B3K->B3K_CNPJCO
	cCEI 	 := B3K->B3K_CEICON
	dDatBlo := B3K->B3K_DATBLO
Else
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
	cCodPro := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODPRO' )) 
	cMatric := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_MATRIC' )) 
	cCPF := RetCPF(oModel) 
	cCnpj 	 := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CNPJCO' )) 
	cCEI 	 := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CEICON' )) 
	dDatBlo := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )) 
EndIf

If !Empty(cCPF) .AND. Empty(dDatBlo)
	cSql := " SELECT B3J_FORCON FROM " + RetSqlName("B3J") 
	cSql += " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' " 
	cSql += " AND B3J_CODOPE = '" + cCodOpe + "' "
	cSql += " AND B3J_CODIGO = '" + cCodPro + "' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	If !TRB1->(Eof())
		cForCon := TRB1->B3J_FORCON
	EndIf
	TRB1->(dbCloseArea())
	
	//'1=Individual/Familiar;2=Coletivo Empresarial;3=Coletivo por Adesao'
	If cForCon <> '1'
		cSql := " SELECT COUNT(*)CONT FROM " + RetSqlName("B3K") 
		cSql += " WHERE B3K_FILIAL = '" + xFilial("B3K") + "' " 
		cSql += " AND B3K_CODOPE = '" + cCodOpe + "' "
		cSql += " AND B3K_CODPRO = '" + cCodPro + "' "
		cSql += " AND B3K_CPF = '" + cCPF + "' "
		cSql += " AND B3K_MATRIC <> '" + cMatric + "' "
		cSql += " AND B3K_DATBLO = '' "
		cSql += " AND B3K_CODPRO = '" + cCodPro + "' "
		cSql += " AND "
		cSql += " ( B3K_CNPJCO = '" + cCnpj + "' "
		cSql += " OR B3K_CEICON = '" + cCEI + "' "
		cSql += " ) "
		cSql += " AND D_E_L_E_T_ = ' '" 	
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
		
		If !TRB1->(Eof())
			nCont := TRB1->CONT
		EndIf
		TRB1->(dbCloseArea())
		
		lRet := nCont == 0
			
	EndIf
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB071

Funcao criada para validar Critica B071
Data de cancelamento deve ser posterior ou igual a maior data informada ou existente no cadastro: 
Data Histórico ou 
Data de Reativação (registro estiver inativo) ou 
Data de Contratação.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB071(oModel)
Local lRet := .T.

Local dDatInc := STOD("")
Local dDatBlo := STOD("")
Local dDatRea := STOD("")

Default oModel := Nil	

If oModel == Nil
	dDatInc := B3K->B3K_DATINC
	dDatBlo  := B3X->B3X_DATA
	dDatRea  := B3K->B3K_DATREA
	cStaANS  := AllTrim(B3K->B3K_SITANS)
	
Else

	dDatInc 	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' )
	dDatBlo  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
	If Empty(dDatBlo)
		dDatBlo := oModel:GetValue( 'B3XDETAIL', 'B3X_DATA' )
	EndIf
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
	cStaANS  	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SITANS' ))
EndIf

lRet := dDatBlo >= dDatInc .AND. (cStaANS == 'A' .OR. dDatBlo >= dDatRea)

Return lRet


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB072

Funcao criada para validar Critica B072
Data de Cancelamento deve ser anterior ou igual a menor data informada ou existente no cadastro: 
	Data de Reativação (se registro estiver ativo) ou 
	Data do último cancelamento.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB072(oModel)
Local lRet := .T.

Local dDatBlo := STOD("")
Local dDatRea := STOD("")

Default oModel := Nil	

If oModel == Nil
	
	dDatBlo  := B3K->B3K_DATBLO
	dDatRea  := B3K->B3K_DATREA
	cStaANS  := AllTrim(B3K->B3K_SITANS)
	
Else

	dDatBlo  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
	cStaANS  	:= AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SITANS' ))
	
EndIf

lRet := cStaANS == 'I' .OR. Empty(dDatRea) .OR. dDatBlo <= dDatRea

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB074

Funcao criada para validar Critica B074
Data de Reativação deve ser posterior ou igual a maior data informada ou existente no cadastro: 
	Data de Cancelamento (se registro ativo) ou 
	Data Histórico (se registro estiver inativo) ou 
	Data de Contratação.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB074(oModel)
Local lRet := .T.

Local dDatInc := STOD("")
Local dDatBlo := STOD("")
Local dDatRea := STOD("")

Default oModel := Nil	

If oModel == Nil
	dDatInc := B3K->B3K_DATINC
	dDatBlo  := B3K->B3K_DATBLO
	dDatRea  := B3K->B3K_DATREA
	
Else

	dDatInc 	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' )
	dDatBlo  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATBLO' )
	dDatRea  	:= oModel:GetValue( 'B3KMASTER', 'B3K_DATREA' )
EndIf

lRet := dDatRea >= dDatInc .AND. dDatRea >= dDatBlo

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB075

Funcao criada para validar Critica B075
Data de Contratação não pode ser posterior a 01/01/1999, 
pois o beneficiario é titular e o plano existente é SCPA e
'Individual ou Familiar'.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB075(oModel)
Local lRet := .T.

Local cCodPro := ""
Local cCodOpe := ""
Local cSql := ""
Local cForCon := ""
Local cTipoDep := ""
Local cSCPA := ""

Local dDatInc := ""

Default oModel := Nil	

If oModel == Nil
	cCodPro  := B3K->B3K_CODPRO
	cCodOpe  := B3K->B3K_CODOPE
	dDatInc  := B3K->B3K_DATINC
	cTipoDep := B3K->B3K_TIPDEP	
	cSCPA := B3K->B3K_SCPA	
Else
	cCodPro := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODPRO' )) 
	cCodOpe := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODOPE' )) 
	dDatInc := oModel:GetValue( 'B3KMASTER', 'B3K_DATINC' ) 
	cTipoDep := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_TIPDEP' ))
	cSCPA := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_SCPA' ))
EndIf

If dDatInc > CTOD("19990101")

	cSql := " SELECT B3J_FORCON FROM " + RetSqlName("B3J") 
	cSql += " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' " 
	cSql += " AND B3J_CODOPE = '" + cCodOpe + "' "
	cSql += " AND B3J_CODIGO = '" + cCodPro + "' "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
	
	If !TRB1->(Eof())
		cForCon := TRB1->B3J_FORCON
	EndIf
	TRB1->(dbCloseArea())
	
	//'1=Individual/Familiar;2=Coletivo Empresarial;3=Coletivo por Adesao'
	lRet := cTipoDep != '01' .OR. Empty(cSCPA) .OR. cForCon != '1'
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB076

Funcao criada para validar Critica B076
CCO invalido

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB076(oModel)
Local lRet := .T.

Local cCCO := ""

Default oModel := Nil	

If oModel == Nil
	cCCO  := AllTrim(B3K->B3K_CODCCO)
Else
	cCCO := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CODCCO' ))
EndIf

lRet := !Empty(cCCO) .AND. Len(cCCO) == 12

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB077

Funcao criada para validar Critica B077
Código de motivo de cancelamento informado não permite retificação.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB077(oModel)
Local lRet := .T.

Local cMotBlo := ""

Default oModel := Nil	

If oModel == Nil
	cMotBlo  := AllTrim(B3K->B3K_MOTBLO)
Else
	cMotBlo := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_MOTBLO' ))
EndIf

lRet := Empty(cMotBlo) .OR. cMotBlo $ "41,42,43"


Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB078

Funcao criada para validar Critica B078
DN invalido.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB078(oModel)
Local lRet := .T.

Local cDN := ""

Default oModel := Nil	

If oModel == Nil
	cDN  := AllTrim(B3K->B3K_DN)
Else
	cDN := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_DN' ))
EndIf

lRet := Len(cDN) == 0 .OR. Len(cDN) == 11


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB079

Funcao criada para validar Critica B079
Código de Indicação de Residência (Nacional/Exterior) deve ser informado

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB079(oModel)
Local lRet := .T.


Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB080

Funcao mantida por compatibilidade. Usar esse nome para uma nova regra a ser criada.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDB080(oModel)
lRet := .T.
Return lRet                                                                                        

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDB081

Código do municipio IBGE está menor que 6.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author jose.paulo
@since 19/12/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function SIBVLDB081(oModel)
Local lRet := .T.
Local cCodIBGE := ""

Default oModel := Nil	
	 
If oModel == Nil
	cCodIBGE := B3K->B3K_MUNICI
Else
	cCodIBGE := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_MUNICI' )) 
EndIf

lRet  := LEN(cCodIBGE) > 5 .Or. LEN(cCodIBGE) == 0

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE001

O nome do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE001(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_NOMBEN) == AllTrim(TRBBEN->B3W_NOMBEN)
		lValIgual := igualHisMov("B3K_NOMBEN",AllTrim(TRBBEN->B3W_NOMBEN))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE002

A data de nascimento não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE002(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_DATNAS) == AllTrim(TRBBEN->B3W_DATNAS)
		lValIgual := igualHisMov("B3K_DATNAS",AllTrim(TRBBEN->B3W_DATNAS))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE003

O código do sexo do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE003(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_SEXO) == AllTrim(TRBBEN->B3W_SEXO)
		lValIgual := igualHisMov("B3K_SEXO",AllTrim(TRBBEN->B3W_SEXO))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE004

O CPF do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE004(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3W_CPF) $ AllTrim(TRBBEN->B3K_CPF) + "," + AllTrim(TRBBEN->B3K_CPFMAE) + "," + AllTrim(TRBBEN->B3K_CPFPRE)
		lValIgual := igualHisMov("B3K_CPF", AllTrim(TRBBEN->B3W_CPF) )
		If !lValIgual
			lValIgual := igualHisMov("B3K_CPFMAE", AllTrim(TRBBEN->B3W_CPF) )
			If !lValIgual
				lValIgual := igualHisMov("B3K_CPFPRE", AllTrim(TRBBEN->B3W_CPF) )
			EndIf
		EndIf	
	EndIf
Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE005

O PIS/PASEP do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE005(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_PISPAS) == AllTrim(TRBBEN->B3W_PISPAS)
		lValIgual := igualHisMov("B3K_PISPAS",AllTrim(TRBBEN->B3W_PISPAS))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE006

O CNS do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE006(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_CNS) == AllTrim(TRBBEN->B3W_CNS)
		lValIgual := igualHisMov("B3K_CNS",AllTrim(TRBBEN->B3W_CNS))
	EndIf

Return lValIgual
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE007

O Nome da Mãe do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE007(oModel)
Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_NOMMAE) == AllTrim(TRBBEN->B3W_NOMMAE)
		lValIgual := igualHisMov("B3K_NOMMAE",AllTrim(TRBBEN->B3W_NOMMAE))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE008

O Número da Declaração Nascido Vivo do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE008(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_DN) == AllTrim(TRBBEN->B3W_DN)
		lValIgual := igualHisMov("B3K_DN",AllTrim(TRBBEN->B3W_DN))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE009

O Logradouro do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE009()
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_ENDERE) == AllTrim(TRBBEN->B3W_ENDERE)
		lValIgual := igualHisMov("B3K_ENDERE",AllTrim(TRBBEN->B3W_ENDERE))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} igualHisMov

Diz se o valor no espelho da ANS é igual ao ultimo valor do campo antes da data base informada

@return lRet .T. pendente envio de inclusao

@author everton.mateus
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function igualHisMov(cCampo,cValorAns,cOpe)
	Local lValIgual		:= .F.
	Default cOpe := SIB_RETIFIC
	
	lValIgual := AllTrim(getHisMov(cCampo,cOpe)) == cValorAns

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getHisMov

Retorna o ultimo valor do campo antes da data base

@return cValor valor encontrado no histórico de movimentação

@author everton.mateus
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function getHisMov(cCampo,cOpe)
	Local cValor 		:= ""
	Local lB3X_VLRANT := B3X->(FieldPos("B3X_VLRANT")) > 0
	Local lB3X_VLRNOV := B3X->(FieldPos("B3X_VLRNOV")) > 0
	Default cOpe := SIB_RETIFIC

	If lB3X_VLRANT .And. lB3X_VLRNOV .And. qryHisMov(cCampo,cOpe)
		cValor := AllTrim(TRBHIS->B3X_VLRANT)
	EndIf
	TRBHIS->(DbCloseArea())

Return cValor

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} qryHisMov

Executa a query do historico de movimentação na comparação com o espelho da ANS

@return lRet .T. diz se encontrou resultado

@author everton.mateus
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function qryHisMov(cCampo,cOpera)
	Local lValIgual		:= .F.
	Local cDtReferen 	:= TRBBEN->DATA_BASE
	Local nRecno 		:= TRBBEN->R_E_C_N_O_
	Default cOpera := SIB_RETIFIC
	cSql := " SELECT "
	If !AllTrim( TCGetDB() ) == "ORACLE"
		cSql += " 	TOP 1 "
	EndIf
	cSql += " 	B3X_VLRANT "
	cSql += " FROM " + RetSqlName("B3X") + " " 
	cSql += " WHERE "
	cSql += "	B3X_FILIAL = '" + xFilial('B3X') + "' "
	cSql += "	AND B3X_BENEF = '"+ PADL(AllTrim(Str(nRecno)),10) +"' "
	cSql += "	AND B3X_OPERA = '" + cOpera + "' "
	If cOpera == SIB_RETIFIC
		cSql += "	AND B3X_CAMPO = '" + cCampo + "' "
	EndIf
	cSql += "	AND B3X_DATA > '" + cDtReferen + "'"
	cSql += "	AND B3X_STATUS <> '7'"
	cSql += "	AND D_E_L_E_T_ = ' ' "
	If AllTrim( TCGetDB() ) == "ORACLE"
		cSql += "	AND ROWNUM = 1 "
	EndIf
	cSql += "	ORDER BY B3X_DATA||B3X_HORA ASC "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBHIS",.F.,.T.)

Return  !TRBHIS->(Eof())


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE010

O Número do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE010(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_NR_END) == AllTrim(TRBBEN->B3W_NR_END)
		lValIgual := igualHisMov("B3K_NR_END",AllTrim(TRBBEN->B3W_NR_END))
	EndIf

Return lValIgual
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE011

O Complemento do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE011(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_COMEND) == AllTrim(TRBBEN->B3W_COMEND)
		lValIgual := igualHisMov("B3K_COMEND",AllTrim(TRBBEN->B3W_COMEND))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE012

O Bairro do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE012(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_BAIRRO) == AllTrim(TRBBEN->B3W_BAIRRO)
		lValIgual := igualHisMov("B3K_BAIRRO",AllTrim(TRBBEN->B3W_BAIRRO))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE013

O Código Município Residência do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE013(oModel)

	Local lValIgual := .T.

	If !SubStr(AllTrim(TRBBEN->B3K_CODMUN),1,6) == AllTrim(TRBBEN->B3W_CODMUN)
		
		cVlrHist := getHisMov("B3K_CODMUN")
		lValIgual := SubStr(AllTrim(cVlrHist),1,6) == AllTrim(TRBBEN->B3W_CODMUN)

	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE014

O CEP do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE014(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_CEPUSR) == AllTrim(TRBBEN->B3W_CEPUSR)
		lValIgual := igualHisMov("B3K_CEPUSR",AllTrim(TRBBEN->B3W_CEPUSR))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE015

O Tipo Endereço do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE015(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_TIPEND) == AllTrim(TRBBEN->B3W_TIPEND)
		lValIgual := igualHisMov("B3K_TIPEND",AllTrim(TRBBEN->B3W_TIPEND))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE016

O código Reside Exterior do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE016(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_RESEXT) == AllTrim(TRBBEN->B3W_RESEXT)
		lValIgual := igualHisMov("B3K_RESEXT",AllTrim(TRBBEN->B3W_RESEXT))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE017

O Código do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE017(oModel)
Local lRet := .T.
Default oModel := Nil	

If GetNewPar("MV_PLMATAN",.F.)
	If Empty(TRBBEN->B3K_MATANT)
		lRet := AllTrim(TRBBEN->B3K_MATRIC) == AllTrim(TRBBEN->B3W_MATRIC)
	Else
		lRet := AllTrim(TRBBEN->B3K_MATANT) == AllTrim(TRBBEN->B3W_MATRIC)
	EndIf
Else
	lRet := AllTrim(TRBBEN->B3K_MATRIC) == AllTrim(TRBBEN->B3W_MATRIC)
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE018

A Relação Dependência do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE018(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_TIPDEP) == PadL(AllTrim(TRBBEN->B3W_TIPDEP),2,"0")
		lValIgual := igualHisMov("B3K_TIPDEP",PadL(AllTrim(TRBBEN->B3W_TIPDEP),2,"0"))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE019

O Código Beneficiario Titular do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE019(oModel)
Local lRet := .T.
Default oModel := Nil	

lRet := .T.//AllTrim(TRBBEN->B3K_CODTIT) == AllTrim(TRBBEN->B3W_CODTIT)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE020

A Data Contratação do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE020(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_DATINC) == AllTrim(TRBBEN->B3W_DATINC)
		lValIgual := igualHisMov("B3K_DATINC",AllTrim(TRBBEN->B3W_DATINC))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE021

A Data Bloqueio do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE021(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_DATBLO) == AllTrim(TRBBEN->B3W_DATBLO)
		If AllTrim(TRBBEN->B3W_SITANS) == "A"
			cOpe := SIB_CANCELA
		Else
			cOpe := SIB_REATIVA
		EndIf
		lValIgual := igualHisMov("B3K_SITANS",AllTrim(TRBBEN->B3W_SITANS),cOpe)
	EndIf	

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE022

Número de Registro do Plano na ANS (SUSEP) do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE022(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_SUSEP) == AllTrim(TRBBEN->B3W_SUSEP)
		lValIgual := igualHisMov("B3K_SUSEP",AllTrim(TRBBEN->B3W_SUSEP))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE023

O Código do Cadastro do Plano na ANS (SCPA) do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE023(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_SCPA) == AllTrim(TRBBEN->B3W_SCPA)
		lValIgual := igualHisMov("B3K_SCPA",AllTrim(TRBBEN->B3W_SCPA))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE024

O Plano Origem (portabilidade) do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE024(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_PLAORI) == AllTrim(TRBBEN->B3W_PLAORI)
		lValIgual := igualHisMov("B3K_PLAORI",AllTrim(TRBBEN->B3W_PLAORI))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE025

Cobertura Parcial Temporaria do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE025(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_COBPAR) == AllTrim(TRBBEN->B3W_COBPAR)
		lValIgual := igualHisMov("B3K_COBPAR",AllTrim(TRBBEN->B3W_COBPAR))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE026

Itens CPT do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE026(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_ITEEXC) == AllTrim(TRBBEN->B3W_ITEEXC)
		lValIgual := igualHisMov("B3K_ITEEXC",AllTrim(TRBBEN->B3W_ITEEXC))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE027

O CNPJ Contratante do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE027(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_CNPJCO) == AllTrim(TRBBEN->B3W_CNPJCO)
		lValIgual := igualHisMov("B3K_CNPJCO",AllTrim(TRBBEN->B3W_CNPJCO))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE028

O CEI Contratante do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE028(oModel)

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_CEICON) == AllTrim(TRBBEN->B3W_CEICON)
		lValIgual := igualHisMov("B3K_CEICON",AllTrim(TRBBEN->B3W_CEICON))
	EndIf

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE029

O beneficiario esta cadastrado na Base da Operadora, mas não na ANS

@return lRetorno	.F. - Sempre que chamar esta validação, o beneficiario sera criticado

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE029(oModel)
Local lRet := .F.

Return lRet
 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE030

O beneficiario esta cadastrado na ANS, mas não na Base da Operadora

@return lRetorno	.F. - Sempre que chamar esta validação, o beneficiario sera criticado

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE030(oModel)
Local lRet := .F.

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetCPF

Retorna o CPF do beneficiario

@return cCPF

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------

Static Function RetCPF(oModel)
Local cCpf := ""

If oModel == Nil
	cCPF := AllTrim(B3K->B3K_CPF)
	If Empty(cCPF)
		cCPF := AllTrim(B3K->B3K_CPFMAE)
		If Empty(cCPF)
			cCPF := AllTrim(B3K->B3K_CPFPRE)
		EndIf
	EndIf
Else
	cCPF := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CPF' ))
	If Empty(cCPF)
		cCPF := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CPFMAE' ))
		If Empty(cCPF)
			cCPF := AllTrim(oModel:GetValue( 'B3KMASTER', 'B3K_CPFPRE' ))
		EndIf
	EndIf 
EndIf

Return cCpf

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE031

Situação da Central não condiz com a situação da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE031()

	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_SITANS) == AllTrim(TRBBEN->B3W_SITANS)
		If AllTrim(TRBBEN->B3W_SITANS) == "A"
			cOpe := SIB_CANCELA
		Else
			cOpe := SIB_REATIVA
		EndIf
		lValIgual := igualHisMov("B3K_SITANS",AllTrim(TRBBEN->B3W_SITANS),cOpe)
	EndIf	

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE032

A Data Reativação do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE032(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_DATREA) == AllTrim(TRBBEN->B3W_DATREA)
		If AllTrim(TRBBEN->B3W_SITANS) == "A"
			cOpe := SIB_CANCELA
		Else
			cOpe := SIB_REATIVA
		EndIf
		lValIgual := igualHisMov("B3K_SITANS",AllTrim(TRBBEN->B3W_SITANS),cOpe)
	EndIf	

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIBVLDE033

O Motivo Bloqueio do beneficiario não condiz com o cadastro da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/

//--------------------------------------------------------------------------------------------------
Static Function SIBVLDE033(oModel)
	Local lValIgual := .T.

	If !AllTrim(TRBBEN->B3K_MOTBLO) == AllTrim(TRBBEN->B3W_MOTBLO)
		If AllTrim(TRBBEN->B3W_SITANS) == "A"
			cOpe := SIB_CANCELA
		Else
			cOpe := SIB_REATIVA
		EndIf
		lValIgual := igualHisMov("B3K_SITANS",AllTrim(TRBBEN->B3W_SITANS),cOpe)
	EndIf	

Return lValIgual

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLEXVLDCEN

Função criada para rodar as validações pelo teste automatizado

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlExVldCen(cMacro,oModel)
Local lRet := .F.
Local nI := 0
Default cMacro := ""
Default oModel := Nil

If !Empty(cMacro)
	lRet := &cMacro.(oModel,nI)
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ESubSemItem

Funcao criada para validar os subitens (filho) sem seus respectivos itens (pai) E033

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 20/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ESubSemItem()
Local cSql			:= ""
Local cItem			:= AllTrim(B3L->B3L_CLAINT)
Local lRetorno		:= .T.

cItem	:= AllTrim(SubStr(cItem,1,Len(cItem)-1))

cSql := " SELECT B3L_CLAINT FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + B3D->B3D_CODOPE + "' AND B3L_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B3L_ANOCMP = '" + B3D->B3D_ANO + "' AND B3L_CDCOMP = '" + B3D->B3D_CODIGO + "' AND B3L_EVEDES = B3L_MATRIC AND B3L_CDTPTB = '' AND B3L_CODEVE = '' AND B3L_CLAAMB = B3L_CLAINT "
cSql += " AND B3L_CLAINT = '" + cItem + "' AND B3L_UF = '" + B3L->B3L_UF + "' AND B3L_TRIREC = '" + B3L->B3L_TRIREC + "' AND B3L_TRIOCO = '" + B3L->B3L_TRIOCO + "' AND D_E_L_E_T_ = ' '" 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)

If TRB1->(Eof())//Se nao encontrou o registro pai critica
	lRetorno := .F.
EndIf
TRB1->(dbCloseArea())

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EParSemInt

Funcao criada para validar se algum evento com classificacao de parto nao possui vinculo com internacao

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 20/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function EParSemInt()
Local cSql			:= ""
Local cClaPart		:= ""
Local lRetorno		:= .T. 
Local aClaPart		:= {"E131","E132","E133"}
Local nClaPart		:= 0

cClaPart := AllTrim(B3L->B3L_CLAAMB)
nClaPart := aScan(aClaPart,{ |x| x == cClaPart})
If nClaPart > 0 .And. Empty(B3L->B3L_EVDEIN)
	lRetorno := .F.
EndIf

cClaPart := AllTrim(B3L->B3L_CLAINT)
nClaPart := aScan(aClaPart,{ |x| x == cClaPart})
If nClaPart > 0 .And. Empty(B3L->B3L_EVDEIN)
	lRetorno := .F.
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIPUFInval

Funcao criada para validar se a UF da despesa e valida - E035

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIPUFInval()
Local lRetorno	:= .T.

If !(B3L->B3L_UF $ "NC,AC,AL,AM,AP,BA,CE,DF,ES,GO,MA,MG,MS,MT,PA,PB,PE,PI,PR,RJ,RN,RO,RR,RS,SC,SE,SP,TO")
	lRetorno := .F.
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIPTriInva

Funcao criada para validar se o trimestre de ocorrencia nao e maior que o de reconhecimento - E036

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIPTriInva()
Local lRetorno		:= .T.

If B3L->B3L_TRIOCO > B3L->B3L_TRIREC
	lRetorno := .F.
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EItemSVin

Funcao criada para validar se a despesa possui vinculo com internacao

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function EItemSVin()
Local lRetorno		:= .T.
Local cClaInt		:= AllTrim(Left(B3L->B3L_CLAINT,1,1))

If cClaInt == 'E' .And. ( Empty(B3L->B3L_GRPINT) .OR. Empty(B3L->B3L_REGINT) .OR. Empty(B3L->B3L_EVDEIN) )
	lRetorno := .F.
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EBenCriCad

Funcao criada para validar se o beneficiario da despesa esta validado no cadastro

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 02/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function EBenCriCad()
Local lRetorno		:= .T.

If B3L->B3L_EVEDES <> B3L->B3L_MATRIC .And. B3K->(dbSeek(xFilial("B3K")+AllTrim(B3L->(B3L_CODOPE+B3L_MATRIC)))) .And. B3K->B3K_STATUS == "1" 
	lRetorno := .F.
EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ECritBene

Funcao criada para incluir as criticas do beneficiario na despesa

@author timoteo.bega
@since 02/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ECritBene()
Local aCriBen := {}
Local cCodOpe	:= B3L->B3L_CODOPE
Local cCodObr	:= B3L->B3L_CDOBRI
Local cAno		:= B3L->B3L_ANOCMP
Local cCdComp	:= B3L->B3L_CDCOMP
Local cMatric	:= B3L->B3L_MATRIC
Local nFor		:= 0

aCriBen := RetCriBen(cCodOpe,cMatric)

If Len(aCriBen) > 0

	For nFor := 1 TO Len(aCriBen)

		PlObInCrit(cCodOpe,cCodObr,cAno,cCdComp,'B3K',aCriBen[nFor,4],aCriBen[nFor,1],aCriBen[nFor,2],aCriBen[nFor,3],"","1","",aCriBen[nFor,4],aCriBen[nFor,5],"1")

	Next nFor

EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ECritBene

Funcao criada para retornar as criticas do beneficiario a serem incluidas na despesa

@author timoteo.bega
@since 02/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetCriBen(cCodOpe,cCodObr,cAno,cCdComp,cMatric)
	Local aCriBen		:= {}
	Local cAliBen		:= GetNextAlias()
	Local cSql			:= "" 
	Default cCodOpe	:= ""
	Default cMatric	:= ""

	cSql := "SELECT B3F_CODCRI, B3F_DESCRI, B3F_SOLUCA, B3K.R_E_C_N_O_ RECNO, B3K_NOMBEN FROM " + RetSqlName("B3F") + " B3F, " + RetSqlName("B3K") + " B3K WHERE B3F_FILIAL = B3K_FILIAL AND B3F_CODOPE = B3K_CODOPE "
	cSql += "AND B3F_CODOPE = '"+cCodOpe+"' AND B3F_CDOBRI = '"+cCodObr+"' AND B3F_ANO = '"+cAno+"' AND B3F_CDCOMP = '"+cCdComp+"' AND B3F_ORICRI = 'B3K' AND B3F_CHVORI = B3K.R_E_C_N_O_ AND B3F_CODCRI LIKE 'B%' "
	cSql += "AND B3F_IDEORI = B3K_MATRIC AND B3K_MATRIC = '"+cMatric+"' AND B3K_FILIAL = '"+xFilial("B3K")+"' AND B3K.D_E_L_E_T_ = ' '  AND B3F.D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliBen,.F.,.T.)
	
	While !(cAliBen)->(Eof())

		aAdd(aCriBen,{(cAliBen)->B3F_CODCRI,(cAliBen)->B3F_DESCRI,(cAliBen)->B3F_SOLUCA,(cAliBen)->RECNO,(cAliBen)->B3K_NOMBEN})
		(cAliBen)->(dbSkip())

	EndDo
	
	(cAliBen)->(dbCloseArea())

Return aCriBen
