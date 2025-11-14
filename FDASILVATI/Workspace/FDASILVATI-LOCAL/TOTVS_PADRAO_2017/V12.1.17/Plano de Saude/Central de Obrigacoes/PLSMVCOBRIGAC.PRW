#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definição das opções do menu

@return aRotina	Lista de opcoes do menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aRotCri := {}

ADD OPTION aRotina Title 'Incluir' 			Action 'VIEWDEF.PLSMVCOBRIGAC'	OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar' 			Action 'VIEWDEF.PLSMVCOBRIGAC'	OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Operadoras'			Action 'PLSMVCOPER()'			OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Compromissos'		Action 'PLBRWCOMPR'		OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 			Action 'VIEWDEF.PLSMVCOBRIGAC'	OPERATION 5 ACCESS 0
ADD OPTION aRotCri Title 'Analisar Criticas' 	Action 'PlCritObr(B3A->B3A_CODOPE,B3A->B3A_CODIGO)'	OPERATION 1 ACCESS 0
ADD OPTION aRotCri Title 'Exp Crít CSV' 		Action 'Processa( {||PlExpCriNIO(B3A->B3A_CODOPE,B3A->B3A_CODIGO)}, "Exportação de Críticas" , "Exportando Críticas" , .F. )'		OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Criticas'					Action aRotCri OPERATION 2 ACCESS 0

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B3A, B3U e B3C

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3A 		:= FWFormStruct( 1, 'B3A' )
Local oStruB3U 		:= FWFormStruct( 1, 'B3U' )
Local oStruB3C 		:= FWFormStruct( 1, 'B3C' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCOBRIGAC',,,{ |oModel| PLGrvComp( oModel ) } )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B3AMASTER', /*cOwner*/ , oStruB3A )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3UDETAIL', 'B3AMASTER', oStruB3U )
oModel:AddGrid( 'B3CDETAIL', 'B3AMASTER', oStruB3C )


// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3UDETAIL',  { 	{ 'B3U_FILIAL', 'xFilial( "B3U" )' },;
											{ 'B3U_CODOPE' , 'B3A_CODOPE' },;
											{ 'B3U_CDOBRI' , 'B3A_CODIGO' };
					}, B3U->( IndexKey( 1 ) ) )
					
oModel:SetRelation( 'B3CDETAIL',  { 	{ 'B3C_FILIAL', 'xFilial( "B3U" )' },;
											{ 'B3C_CODOPE' , 'B3A_CODOPE' },;
											{ 'B3C_CDOBRI' , 'B3A_CODIGO' };
					}, B3C->( IndexKey( 1 ) ) )

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Obrigações' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3AMASTER' ):SetDescription( "Obrigações" )
oModel:GetModel( 'B3UDETAIL' ):SetDescription( "Configuração de Compromissos" )
oModel:GetModel( 'B3CDETAIL' ):SetDescription( "Contatos" )

//Não permite alteração das linhas do grid de compromissos pelo usuário
oModel:GetModel('B3CDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('B3CDETAIL'):SetNoDeleteLine(.T.)

//Adiciona Dependencias entre os campos
oModel:AddRules( 'B3AMASTER', 'B3A_SZNLDD' , 'B3AMASTER', 'B3A_CODOPE'  , 3 )

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B3A, B3U e B3C

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCOBRIGAC' )
// Cria as estruturas a serem usadas na View
Local oStruB3A 			:= FWFormStruct( 2, 'B3A' )
Local oStruB3U 			:= FWFormStruct( 2, 'B3U' )
Local oStruB3C 			:= FWFormStruct( 2, 'B3C' )
// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3A', oStruB3A, 'B3AMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B3U', oStruB3U, 'B3UDETAIL' )
oView:AddGrid( 'VIEW_B3C', oStruB3C, 'B3CDETAIL' )

oStruB3U:RemoveField('B3U_CODOPE')
oStruB3U:RemoveField('B3U_CDOBRI')

oStruB3C:RemoveField('B3C_CODOPE')
oStruB3C:RemoveField('B3C_CDOBRI')

//Nao deixa duplicar o campo B7A_CAMPO
oModel:GetModel( 'B3UDETAIL' ):SetUniqueLine( { "B3U_FILIAL","B3U_CODOPE","B3U_CDOBRI","B3U_CODIGO"} )
oModel:GetModel( 'B3CDETAIL' ):SetUniqueLine( { "B3C_FILIAL","B3C_CODOPE","B3C_CDOBRI","B3C_CDCOMP"} )

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 28 )
oView:CreateHorizontalBox( 'MEIO', 40 )
oView:CreateHorizontalBox( 'INFERIOR', 32 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3A', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3C', 'MEIO' )
oView:SetOwnerView( 'VIEW_B3U', 'INFERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3C', "Configuração dos Compromissos" )
oView:EnableTitleView( 'VIEW_B3U', "Contatos da Obrigação" )

//Adiciona campo incremental
//oView:AddIncrementField( 'VIEW_B3A', 'B3A_CODIGO' )
oView:AddIncrementField( 'VIEW_B3U', 'B3U_CODIGO' )

//Adiciono o gatilho para preencher o grid Cfg Obrigações
oView:SetFieldAction( 'B3A_SZNLDD', { |oView, cIDView, cField, xValue| PLGridComp( oView, cIDView, cField, xValue ) } )

// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGridComp

Preenche o grid de configuracao de obrigacoes de acordo com a sazonalidade selecionada

@param oView		Objeto view
@param cIDView		Identificador do objeto view
@param cField		Campo
@param xValue		Valor

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLGridComp( oView, cIDView, cField, xValue) 
Local oModel		:=	FWModelActive()
Local oModelB3A 	:= oModel:GetModel( 'B3AMASTER' )
Local oModelB3C 	:= oModel:GetModel( 'B3CDETAIL' )
Local nLinha		:= 0
Local nI
Local nSazon
//-----------------------------------------
//AJUSTE NA ABA DOS DÉBITOS NÂO CUMULATIVOS
//-----------------------------------------
aArea	:= GetArea()

//Limpa o grid
oModelB3C:SetNoDeleteLine(.F.)
//oModelB3C:DelAllLine()
nLenGrid := oModelB3C:Length()

For nI := 1 to nLenGrid
	If !oModelB3C:IsDeleted(nI)
		oModelB3C:GoLine(nI)
		oModelB3C:DeleteLine()
	EndIf
Next nI

oModelB3C:SetNoDeleteLine(.T.)

//Carrega os compromissos de acordo com a sazonalidade
If AllTrim(xValue) <> "" 
	
	nSazon := val(xValue)
	if nSazon == 1
		nSazon := 12
	ElseIf nSazon == 2
		nSazon := 6
	ElseIf nSazon == 3
		nSazon := 4
	ElseIf nSazon == 4
		nSazon := 2
	ElseIf nSazon == 5
		nSazon := 1
	End If
	
	oModelB3C:SetNoInsertLine(.F.)
	
	For nLinha = 1 To nSazon  
		oModelB3C:AddLine(.T.)
		FwFldPut("B3C_CODOPE",M->B3A_CODOPE)
		FwFldPut("B3C_CDCOMP",AllTrim(StrZero(nLinha,3)))
		FwFldPut("B3C_DIAENV",nLinha) 
		FwFldPut("B3C_MESENV",RetMesEnvio(val(xValue)),nLinha)
		FwFldPut("B3C_ANOENV","1") 
		FwFldPut("B3C_REFERE",AllTrim(Str(nLinha)) + "º " + subStr(X3COMBO("B3A_SZNLDD",oModelB3A:GetValue("B3A_SZNLDD")),1,3) ) 
	Next nLinha
	
	oModelB3C:GoLine(oModelB3C:Length() - nSazon + 1 )
	
	oModelB3C:SetNoInsertLine(.T.)
	
End If

oview:Refresh( 'VIEW_B3C' )
oGuias	:= Nil
RestArea(aArea)

Return .T.

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetMesEnvio

Retorna o mes de envio do compromisso de acordo com a sazonalidade

@param nSazon	Sazonalidade
@param nMes		Sequencia da sazonalidade

@return nMes	Retorna o mes de envio do compromisso

@author timoteo.bega
@since 22/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetMesEnvio(nSazon,nMes)
	Default nSazon	:= 1
	Default nMes	:= 1

	If nSazon == 2//Bimestral

		If nMes == 2
			nMes := 3
		ElseIf nMes == 3
			nMes := 5
		ElseIf nMes == 4
			nMes := 7
		ElseIf nMes == 5
			nMes := 9
		ElseIf nMes == 6
			nMes := 11
		Else
			nMes := 1
		EndIf

	ElseIf nSazon == 3//Trimestral

		If nMes == 2
			nMes := 4
		ElseIf nMes == 3
			nMes := 7
		ElseIf nMes == 4
			nMes := 10
		Else
			nMes := 1
		EndIf

	ElseIf nSazon == 4//Semestral

		If nMes == 2
			nMes := 7
		Else
			nMes := 1
		EndIf

	EndIf

Return nMes
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGrvComp

Grava as alterações na obrigação e cria os compromissos do ano

@param oModel	Objeto model

@return lRet	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLGrvComp( oModel ) 
Local oModelB3U 	:= oModel:GetModel( 'B3UDETAIL' )
Local oModelB3C 	:= oModel:GetModel( 'B3CDETAIL' )
Local oModelB3A	:= oModel:GetModel( 'B3AMASTER' )
Local lRet := .F.
Local nOperation	:= oModel:GetOperation()

aArea	:= GetArea()

BEGIN TRANSACTION

cAno := AllTrim(Str(Year(dDataBase)))
cOpe := oModelB3A:GetValue("B3A_CODOPE")

If(nOperation == MODEL_OPERATION_INSERT)
	//Verifica se ja existe obrigacao ativa
	lRet := ObrigacaoAtiva(oModel:GetValue('B3AMASTER','B3A_CODOPE'),oModel:GetValue('B3AMASTER','B3A_TIPO'))
	//Grava os dados do model
	If lRet
		lRet := FWFormCommit( oModel )
	EndIf
	If lRet
		//Inclui os compromissos para o ano	
		PlInComMVC( oModelB3A,oModelB3U,oModelB3C, cAno) 	
	EndIf
ElseIf (nOperation == MODEL_OPERATION_UPDATE)
	lRet := ObrigacaoAtiva(oModel:GetValue('B3AMASTER','B3A_CODOPE'),oModel:GetValue('B3AMASTER','B3A_TIPO'))
	//lRet := .T.
	//Verifico se a ultima linha foi inserida nessa atualização. 
	//Isso indica que o usuário mexeu na sazonalidade
	oModelB3C:GoLine(oModelB3C:Length())
	lNovaSazon := oModelB3C:isInserted()
	
	If lNovaSazon
		//Perguntar ao usuario se deseja continuar
		If ApMsgNoYes ("A sazonalidade foi alterada, deseja gerar novamente os compromissos?","Central de Obrigações") 
			
			lRet := ExcluiComp(oModelB3A:GetValue("B3A_CODOPE"),oModelB3A:GetValue("B3A_CODIGO"), cAno,;
					'Não permite alterar a sazonalidade de obrigações com compromissos concluidos.' )
					
			If lRet
				//Recria os compromissos do ano.
				PlInComMVC( oModelB3A,oModelB3U,oModelB3C,cAno)
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	If lRet
		lRet := FWFormCommit( oModel )
	EndIf
	
ElseIf (nOperation == MODEL_OPERATION_DELETE)
	
	lRet := ExcluiComp(oModelB3A:GetValue("B3A_CODOPE"),oModelB3A:GetValue("B3A_CODIGO"), "",;
			'Não permite excluir obrigações com compromissos concluidos.' ) 
	
	If lRet
		//Commit da exlusão da obrigação
		lRet := FWFormCommit( oModel )
	End If
	
EndIf

If !lRet
	DisarmTransaction()
EndIf

END TRANSACTION

MsUnlockAll()

RestArea(aArea)

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExcluiComp

Funcao generica para excluir os compromissos de uma obrigacao em um determinado ano

@param cCodOpe		Numero do registro da operadora na ANS
@param cCodObri		Chave da obrigacao
@param cAno			Ano do compromisso
@param cMsgErro		Mensagem de erro da exclusao

@return lRet		.T. se encontrou o registro e foi excluiso .F. se nao consegui excluir o registro

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExcluiComp( cCodOpe, cCodObri, cAno, cMsgErro ) 
Local lRet := .T.
Default cAno := ""
Default cMsgErro := "Não permite excluir obrigações com compromissos concluidos."

B3D->(dbSetOrder(2))
If B3D->(MsSeek(xFilial("B3D")+cCodOpe+cCodObri+"6"))
	lRet := .F.
	Help( ,, 'HELP',, cMsgErro, 1, 0)
Else
	B3D->(dbSetOrder(1))
	B3H->(dbSetOrder(1))
	If B3D->(MsSeek(xFilial("B3D")+cCodOpe+cCodObri+cAno))
		
		Do While !Eof() .And. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI) ==;
				xFilial("B3D")+cCodOpe+cCodObri .and. (B3D->B3D_ANO == cAno .OR. cAno == "")
		
			//Apagar contatos
			If B3E->(MsSeek(xFilial("B3E")+B3D->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO)))
		
				Do While B3E->(!Eof()) .And. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO) ==;
						B3E->(B3E_FILIAL+B3E_CODOPE+B3E_CDOBRI+B3E_ANO+B3E_CDCOMP)
				
					Reclock("B3E",.F.)
						B3E->(dbDelete())				
					MsUnlock()
					B3E->(dbSkip())
				EndDo
			EndIf
			
			//Excluir as criticas geradas
			If B3F->(MsSeek(xFilial("B3F")+B3D->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO)))
		
				Do While B3F->(!Eof()) .And. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO) ==;
						B3F->(B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP)
				
					Reclock("B3F",.F.)
						B3F->(dbDelete())				
					MsUnlock()
					B3F->(dbSkip())
				EndDo
			EndIf
		
			//Apagar todos os processamentos do compromisso
			
			//Subtrair dos sitetizadores todos os valores validados
			
			//Retirar da fila de sintetização registros do compromisso
			If B3H->(MsSeek(xFilial("B3H")+B3D->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO)))
		
				Do While B3H->(!Eof()) .And. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO) ==;
						B3H->(B3H_FILIAL+B3H_CODOPE+B3H_CDOBRI+B3H_ANO+B3H_CDCOMP)
				
					Reclock("B3H",.F.)
						B3H->(dbDelete())				
					MsUnlock()
					B3H->(dbSkip())
				EndDo
			EndIf
			
			Reclock("B3D",.F.)
				B3D->(dbDelete())				
			MsUnlock()
			B3D->(dbSkip())
		EndDo
		
	EndIf
EndIf
	

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlInComMVC

Função generica para incluir os compromissos de uma obrigacao em um determinado ano utilizando estruturas MVC

@param oModelB3A	Modelo de dados da tabela B3A
@param oModelB3U	Modelo de dados da tabela B3U
@param oModelB3C	Modelo de dados da tabela B3C
@param cAno			Ano do compromisso

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlInComMVC( oModelB3A,oModelB3U,oModelB3C, cAno) 
Local nI
Local nJ
Local nLen := oModelB3C:Length()
Local nLen2 := oModelB3U:Length()
Local cDia
Local cMes

For nI = 1 To nLen 

	oModelB3C:GoLine( nI )
	If !oModelB3C:IsDeleted()
		
		cDia		:= AllTrim(Str(oModelB3C:GetValue("B3C_DIAENV"))) 
		cMes		:= AllTrim(Str(oModelB3C:GetValue("B3C_MESENV")))
		
		cAnoEnv :=  oModelB3C:GetValue("B3C_ANOENV")
		cAnoAux := IIf(cAnoEnv == "2",AllTrim(Str(val(cAno)+1)), cAno)
		
		Reclock("B3D",.T.)		
			B3D->B3D_FILIAL := xFilial("B3D")
			B3D->B3D_CODOPE := oModelB3A:GetValue("B3A_CODOPE") 
			B3D->B3D_CDOBRI := oModelB3A:GetValue("B3A_CODIGO")
			B3D->B3D_CODIGO := oModelB3C:GetValue("B3C_CDCOMP") 
			B3D->B3D_VCTO	:= CtoD(cDia + "/" + cMes + "/" + cAnoAux )
			B3D->B3D_REFERE := AllTrim(oModelB3C:GetValue("B3C_REFERE")) + "/" + subStr(cAno,3,2)
			B3D->B3D_TIPOBR := oModelB3A:GetValue("B3A_TIPO")
			B3D->B3D_AVVCTO := oModelB3A:GetValue("B3A_AVVCTO")
			B3D->B3D_ANO := cAno
			B3D->B3D_STATUS := "1"
		MsUnlock()
		
		For nJ = 1 To nLen2 
		
			oModelB3U:GoLine( nJ )
			If !oModelB3U:IsDeleted()
		
				Reclock("B3E",.T.)		
					B3E->B3E_FILIAL 	:= xFilial("B3D")
					B3E->B3E_CODOPE 	:= oModelB3A:GetValue("B3A_CODOPE") 
					B3E->B3E_CDOBRI 	:= oModelB3A:GetValue("B3A_CODIGO")
					B3E->B3E_ANO 		:= cAno
					B3E->B3E_CDCOMP 	:= oModelB3C:GetValue("B3C_CDCOMP") 
					B3E->B3E_CODIGO 	:= oModelB3U:GetValue("B3U_CODIGO") 
					B3E->B3E_NOME		:= oModelB3U:GetValue("B3U_NOME")
					B3E->B3E_EMAIL 	:= oModelB3U:GetValue("B3U_EMAIL")
				MsUnlock()
									
			EndIf
			 
		Next nJ

	EndIf
	 
Next nI

Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlInComPad

Função generica para incluir os compromissos de uma obrigacao em um determinado ano utilizando Seeks

@param cAno			Ano do compromisso

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlInComPad( cAno ) 
Local cDia
Local cMes
Default cAno := AllTrim(Str(Year(dDataBase)))

B3U->(dbSetOrder(1))
B3C->(dbSetOrder(1))

If B3C->(MsSeek(xFilial("B3U")+B3A->(B3A_CODOPE+B3A_CODIGO) ))
	Do While !B3C->(Eof()) .AND. xFilial("B3C")+B3A->(B3A_CODOPE+B3A_CODIGO) == B3C->(B3C_FILIAL+B3C_CODOPE+B3C_CDOBRI) 

		cDia		:= AllTrim(Str(B3C->B3C_DIAENV)) 
		cMes		:= AllTrim(Str(B3C->B3C_MESENV))
		
		cAnoEnv :=  B3C->B3C_ANOENV
		cAnoAux := IIf(cAnoEnv == "2",AllTrim(Str(val(cAno)+1)), cAno)
		
		Reclock("B3D",.T.)		
			B3D->B3D_FILIAL := xFilial("B3D")
			B3D->B3D_CODOPE := B3C->B3C_CODOPE
			B3D->B3D_CDOBRI := B3C->B3C_CDOBRI
			B3D->B3D_CODIGO := B3C->B3C_CDCOMP 
			B3D->B3D_VCTO	:= CtoD(cDia + "/" + cMes + "/" + cAnoAux )
			B3D->B3D_REFERE := AllTrim(B3C->B3C_REFERE) + "/" + subStr(cAno,3,2)
			B3D->B3D_AVVCTO := B3A->B3A_AVVCTO
			B3D->B3D_TIPOBR := B3A->B3A_TIPO
			B3D->B3D_ANO := cAno
			B3D->B3D_STATUS := "1"
		MsUnlock()
		
		If B3U->(MsSeek(xFilial("B3U")+B3A->(B3A_CODOPE+B3A_CODIGO)))
			Do While !B3U->(Eof()) .AND. xFilial("B3U")+B3A->(B3A_CODOPE+B3A_CODIGO) == B3U->(B3U_FILIAL+B3U_CODOPE+B3U_CDOBRI)
		
				Reclock("B3E",.T.)		
					B3E->B3E_FILIAL 	:= xFilial("B3E")
					B3E->B3E_CODOPE 	:= B3U->B3U_CODOPE 
					B3E->B3E_CDOBRI 	:= B3U->B3U_CDOBRI
					B3E->B3E_ANO 		:= cAno
					B3E->B3E_CDCOMP 	:= B3C->B3C_CDCOMP
					B3E->B3E_CODIGO 	:= B3U->B3U_CODIGO 
					B3E->B3E_NOME		:= B3U->B3U_NOME
					B3E->B3E_EMAIL 	:= B3U->B3U_EMAIL
				MsUnlock()
										
			 	B3U->(DbSkip())
			EndDo
		EndIf
		B3C->(DbSkip())
	EndDo
EndIf

Return .T.

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCritObr
Funcao criada para verificar se o número de criticas não ultrapassa o limite do grid do MVC

@param cAlias		Area de trabalho corrente

@return lRetorno	retorno logico indicando se foi .T. ou nao .F. encontrado registros

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------

Function PlCritObr(cOpe,cObri,cAno,cComp)

Default cOpe	:= ""
Default cObri	:= ""
Default cAno	:= ""
Default cComp	:= ""

	
	If PlLimitGrid(cOpe,cObri)
		If ApMsgNoYes ("Existem mais criticas do que é possível exibir em tela. Deseja exportar as críticas para CSV?","Central de Obrigações")
			Processa( {||PlExpCriNIO(cOpe,cObri,cAno,cComp)}, "Exportação de Críticas" , "Exportando Críticas" , .F. )
		EndIf
	Else
		FWExecView('Vizualizar'	,'PLSMVCOBRCRIT', MODEL_OPERATION_VIEW	,, { || .T. } )
	EndIf
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlLimitGrid
Funcao criada para verificar se o número de criticas não ultrapassa o limite do grid do MVC

@param cAlias		Area de trabalho corrente

@return lRetorno	retorno logico indicando se foi .T. ou nao .F. encontrado registros

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlLimitGrid(cOpe,cObri,cAno,cComp)
Local cSql			:= ""
Local lRetorno	:= .F.
Local cAlias		:= "TRBCRI"


cSql := " SELECT Count(1) Qtd " 
cSql += " FROM " + RetSqlName("B3F") + " B3F "  

cSql += " WHERE B3F_FILIAL = '" + xFilial("B3F") + "' "
cSql += " AND B3F_CODOPE = '"+ cOpe +	"'"
cSql += " AND B3F_CDOBRI = '"+ cObri +	"'"
If !Empty(cComp)
	cSql += " AND B3F_ANO = '"+ cAno + "'"
	cSql += " AND B3F_CDCOMP = '"+ cComp + "'"
EndIf	
cSql += " AND B3F.D_E_L_E_T_ = ' ' "


cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias,.F.,.T.)

If !(cAlias)->(Eof()) .AND. (cAlias)->Qtd > 65000
	lRetorno := .T.
Else
	lRetorno := .F.
EndIf

(cAlias)->(DbCloseArea())

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ObrigacaoAtiva

Função criada para verificar se já existe obrigação ativa e não permite cadastrar uma nova caso já exista

@author timoteo.bega
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ObrigacaoAtiva(cCodOpe,cTipo)
Local lRetorno		:= .T.
Local cSql			:= ""
Local cAliSql		:= GetNextAlias()
Local cMsgErro		:= "Ja existe uma obrigacao Ativa cadastrada. Exclua ou desative a obrigacao para cadastrar / ativar."
Default cCodOpe	:= ""
Default cTipo		:= ""

cSql := "SELECT B3A_CODIGO FROM " + RetSqlName("B3A") + " WHERE B3A_FILIAL='" + xFilial("B3A") + "' AND B3A_CODOPE='"+cCodOpe+"' AND B3A_TIPO='"+cTipo+"' AND B3A_ATIVO='1' AND D_E_L_E_T_=' '"
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliSql,.F.,.T.)

If !(cAliSql)->(Eof())
	lRetorno := .F.
	Help( ,, 'HELP',, cMsgErro, 1, 0)
EndIf

(cAliSql)->(dbCloseArea())

Return lRetorno