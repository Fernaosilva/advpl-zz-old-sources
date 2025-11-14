#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE PDTE_VALID     "1" // Pendente Validação
#DEFINE VALIDO         "2" // Valido
#DEFINE INVALIDO       "3" // Inválido
#DEFINE ENV_ANS        "4" // Enviado ANS
#DEFINE CRIT_ANS       "5" // Criticado ANS
#DEFINE ACAT_ANS       "6" // Acatado ANS
#DEFINE CANCELADO      "7" // Cancelado

#DEFINE SIB_INCLUIR    "1" // Incluir
#DEFINE SIB_RETIFIC    "2" // Retificar
#DEFINE SIB_MUDCONT    "3" // Mud.Contrat
#DEFINE SIB_CANCELA    "4" // Cancelar
#DEFINE SIB_REATIVA    "5" // Reativar

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCMOVSIB

Manutencao de Produtos no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMOVSIB(cCodOpe,cCdObri,cCodComp,cAno,cTipo)

Local oBrowse	:= Nil

If cTipo == "2" //Sib
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B3X')
	oBrowse:SetDescription("Movimentações SIB") //Produtos 
	oBrowse:SetMenuDef( 'PLSMVCMOVSIB' )
	oBrowse:SetProfileID( '1' )
	oBrowse:ForceQuitButton()
	oBrowse:DisableDetails()
	oBrowse:SetWalkthru(.F.)
	oBrowse:SetAmbiente(.F.)
	dDatIni := cToD("01/" +  cCodComp + "/"+ cAno )
	dDatAte := Lastday(dDatIni)
	oBrowse:SetFilterDefault("(B3X_DATA >= '" + DTOS(dDatIni) + "' .AND. B3X_DATA <='" + DTOS(dDatAte) + "') .OR. (B3X_DATA <='" + DTOS(dDatAte) + "' .AND. B3X_STATUS $ '1,2,3' )")
	oBrowse:Activate()
Else
	Alert("Operação não disponível para este tipo de obrigação.")
EndIf

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina 	:= {}
Local cAlerta 	:= "AVISO('A validação será executada via JOB','Dentro de instantes o Status do beneficiário será atualizado')" 
Local cRotVldSib 	:= 'PLSVALOPE(B3D->B3D_CODOPE,B3X->(RECNO()))'

ADD OPTION aRotina Title 'Visulizar' 						Action 'VIEWDEF.PLSMVCMOVSIB'		OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Val. Moviment.' 				Action cAlerta + "," + cRotVldSib	OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Críticas' 						Action 'PlCenCriOpe'						OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Cancelar Mvto' 					Action "PLMVTOMF('7')"				OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Reativar Mvto' 					Action "PLMVTOMF('1'),PlCenLimArq()," + cAlerta + "," + cRotVldSib		OPERATION 4 ACCESS 0

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B3X e B3X

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3X 		:= FWFormStruct( 1, 'B3X' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCMOVSIB' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B3XMASTER', /*cOwner*/ , oStruB3X )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Compromissos' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3XMASTER' ):SetDescription( "Movimentações SIB" )

// Retorna o Modelo de dados	
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B3X e B3X

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCMOVSIB' )
// Cria as estruturas a serem usadas na View
Local oStruB3X 			:= FWFormStruct( 2, 'B3X' )

// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3X', oStruB3X, 'B3XMASTER' )

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 100 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3X', 'SUPERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3X', "Movimentações SIB" )

// Retorna o objeto de View criado
Return oView


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOMPMF

Rotina que centraliza as regras de mudanca de fase de um compromisso

@param cStatus	 Status em que quero colocar o compromisso

@return lRet	Indica se atualizou .T. ou nao .F. o status

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLMVTOMF(cSt) 
Local lRet := .F.
Local lManual := .T. //cStatus $ "4,5,6"  //Indica se o status está sendo alterado por JOB ou pela rotina da central
Local aArea	:= GetArea()

Local oDlg
Local cStatusSeg := ""
Local nOpca := 0
Local aAreaB3K := B3K->(GetArea())

DEFAULT cSt := PDTE_VALID

B4W->(DbSetOrder(1))

BEGIN TRANSACTION

cStatusSeg := cSt

cStatusAtual := B3X->B3X_STATUS
//1=Pendente Envio;2=Enviado ANS;3=Criticado;4=Acatado ANS;5=Cancelado
If cStatusSeg == "" 

	lRet := .F.
	cMensagem := "Informe o status"
	Help( ,, 'HELP',,  cMensagem, 1, 0)

ElseIf (cStatusSeg == CANCELADO .AND. (!(cStatusAtual $ PDTE_VALID+","+VALIDO+","+INVALIDO+","+CRIT_ANS) /*.OR. !Empty(B3X->B3X_ARQUIV)*/ ) ) .OR.; 
	(cStatusSeg $ PDTE_VALID+","+VALIDO+","+INVALIDO .AND. !(cStatusAtual $ CANCELADO ) ) 
	
	lRet := .F.
	cMensagem := "Não é permitido passar do Status " + X3COMBO("B3X_STATUS",cStatusAtual) ;
				+ " para o Status " + X3COMBO("B3X_STATUS",cStatusSeg)
	Help( ,, 'HELP',,  cMensagem, 1, 0)

Else	
	//Perguntar ao usuario se deseja continuar
	If !lManual .OR. ApMsgNoYes ("Deseja mudar a fase de " + X3COMBO("B3X_STATUS",cStatusAtual) + ;
									" para " + X3COMBO("B3X_STATUS",cStatusSeg) ,"Central de Obrigações")
	
		If B3X->B3X_OPERA == SIB_CANCELA .OR. B3X->B3X_OPERA == SIB_REATIVA
			cTipo := IIf(B3X->B3X_OPERA == SIB_CANCELA,"0","1") //0=Bloqueio;1=Desbloqueio
			cStHist := IIf(cStatusSeg == CANCELADO,"0","1") //0=Cancelado;1=Ativo
			
			B3K->(DbGoto(B3X->(B3X_BENEF)))
			
			If B4W->(MsSeek(xFilial("B4W")+B3K->B3K_MATRIC+DTOS(B3X->B3X_DATA)+cTipo+B3X->B3X_HORA ) )  
				RecLock("B4W",.F.)
					B4W->B4W_STATUS = cStHist 
				B4W->(MsUnlock())
			EndIf

			AjusData(B3K->B3K_MATRIC, cTipo)

		EndIf
	
		Reclock("B3X",.F.)
			B3X->B3X_STATUS := cStatusSeg 
		MsUnlock()
		
	EndIf
	
EndIf
	
END TRANSACTION

RestArea(aArea)
RestArea(aAreaB3K)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AjusData

Funcao criada para ajustar a data de bloqueio ou desbloqueio quando cancela-se uma operação

@param cMatric	 Matricula do beneficiário
@param cTipo	 0-Bloqueio;1-Desbloqueio

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AjusData(cMatric, cTipo)
Local cSql := ""

//B4W_FILIAL+B4W_MATRIC+B4W_TIPO
cSql := " SELECT B4W_DATA "
cSql += " FROM " + RetSqlName("B4W") + " " 
cSql += " WHERE "
cSql += "	B4W_FILIAL = '" + xFilial('B4W') + "' "
cSql += "	AND B4W_MATRIC = '" + cMatric + "' "
cSql += "	AND B4W_TIPO = '" + cTipo + "' "
cSql += "	AND B4W_STATUS = '1'"
cSql += "	AND D_E_L_E_T_ = ' ' "
cSql += "	ORDER BY "
cSql += "	B4W_DATA DESC "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBDTA",.F.,.T.)
RecLock("B3K",.F.)
If TRBDTA->(Eof())
	If cTipo == '0'
		B3K->B3K_DATBLO := STOD("")
	Else
		B3K->B3K_DATREA := STOD("")
	EndIf
Else	
	If cTipo == '0'
		B3K->B3K_DATBLO = STOD(TRBDTA->B4W_DATA)
	Else
		B3K->B3K_DATREA = STOD(TRBDTA->B4W_DATA)
	EndIf
EndIf

B3K->(MsUnlock())

TRBDTA->(DbCloseArea())	

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExibeCadastro

Funcao criada para exibir as telas de cadastros de beneficiario, produto ou despesa

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenCriOpe()

FWExecView('Visualização',"PLSMVCMOVSIBCRIT",MODEL_OPERATION_VIEW)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCenLimArq

Limpa o nome do arquivo da movimentação SIB

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenLimArq()

Reclock("B3X",.F.)
	B3X->B3X_ARQUIV := "" 
MsUnlock()
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCenLimArq

Limpa o nome do arquivo da movimentação SIB

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenLimArq()

Reclock("B3X",.F.)
	B3X->B3X_ARQUIV := "" 
MsUnlock()
Return