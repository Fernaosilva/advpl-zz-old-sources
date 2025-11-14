#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#include 'PLSMVCBENE.CH'

#DEFINE SIB_INCLUIR "1"
#DEFINE SIB_ALTERAR "2"
#DEFINE SIB_MUDANCA "3"
#DEFINE SIB_CANCELA "4"
#DEFINE SIB_REATIVA "5"


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCB3M

Manutencao de beneficiarios no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCBENE()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B3K')
oBrowse:SetDescription(STR0001) //Beneficiarios 
oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()

Local cAlerta := "AVISO('A validação será executada via JOB','Dentro de instantes o Status do beneficiário será atualizado')" 
Local cRotVldSib := 'PLSVALSIB(B3K->B3K_CODOPE,B3K->(RECNO()))'
Local cRotVldSip := 'PLSSIPVAL(DTOS(dDataBase),B3K->B3K_CODOPE,"2",B3K->(RECNO()))' 
Local cRotCmpAns := 'PLSVALESP(DTOS(dDataBase),B3K->B3K_CODOPE,"2",B3K->(RECNO()))' 
Local aRotEnv	 := {} 
Local aRotVld	 := {} 

Private aRotina	:= {}

aAdd( aRotEnv, { "Inclusão"	, 'PLSENVANS("' + SIB_INCLUIR + '")'	, 0 , 4 , 0 , NIL } ) 
//aAdd( aRotEnv, { "Mud.Contrat"	, 'PLSENVANS("'+ SIB_MUDANCA +'")'	, 0 , 4 , 0 , NIL } ) 
aAdd( aRotEnv, { "Cancelamento"	, 'PLSENVANS("' + SIB_CANCELA + '")'	, 0 , 4 , 0 , NIL } ) 
aAdd( aRotEnv, { "Reativação"	, 'PLSENVANS("'+ SIB_REATIVA + '")'	, 0 , 4 , 0 , NIL } )

aAdd( aRotVld, { "SIB"	, cAlerta + "," + cRotVldSib	, 0 , 9 , 0 , NIL } ) //Val. Beneficiarios
aAdd( aRotVld, { "SIP"	, cAlerta + "," + cRotVldSip 	, 0 , 9 , 0 , NIL } ) //Val. Beneficiarios
aAdd( aRotVld, { "Cad. ANS"	, cAlerta + "," + cRotCmpAns 	, 0 , 9 , 0 , NIL } ) //Val. Beneficiarios


aAdd( aRotina, { STR0002	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { STR0003	, 'VIEWDEF.PLSMVCBENE'	, 0 , 2 , 0 , NIL } ) //Visualizar
aAdd( aRotina, { STR0006	, 'VIEWDEF.PLSMVCBENE'	, 0 , 5 , 0 , NIL } ) //Excluir
aAdd( aRotina, { STR0007	, 'VIEWDEF.PLSMVCBENE'	, 0 , 8 , 0 , NIL } ) //Imprimir
aAdd( aRotina, { "Inc. Movto SIB"	, aRotEnv			, 0 , 3 , 0 , NIL } ) //Inc. Movto SIB
aAdd( aRotina, { "Valid. Selec."	, aRotVld			, 0 , 3 , 0 , NIL } ) //Validações
aAdd( aRotina, { STR0008	, 'PLSCARBEN'			, 0 , 3 , 0 , NIL } ) //Imp. Beneficiarios
aAdd( aRotina, { "Visualizar Críticas"	, 'PlCenCriBen()'			, 0 , 9 , 0 , NIL } ) //Visualizar Críticas

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B3K

@return oModel	objeto model criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruB3K := FWFormStruct( 1, 'B3K')
Local oStruB3X := FWFormStruct( 1, 'B3X')

oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) 
oModel:AddFields( 'B3KMASTER', NIL, oStruB3K )
oModel:AddGrid( 'B3XDETAIL', 'B3KMASTER', oStruB3X )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3XDETAIL',  { 	{ 'B3X_FILIAL', 'xFilial( "B3K" )' },;
											{ 'B3X_BENEF' , 'B3K->(Recno())' };
					}, B3X->( IndexKey( 1 ) ) )

oModel:GetModel( 'B3KMASTER' ):SetDescription( STR0001 ) 
oModel:GetModel( 'B3XDETAIL' ):SetDescription( "Movimentações" ) 
oModel:SetDescription( STR0001 )

oModel:GetModel( 'B3XDETAIL' ):SetOnlyView(.T.)
oModel:GetModel( 'B3XDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3K

@return oView	objeto view criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   := FWLoadModel( 'PLSMVCBENE' )
Local oStruB3K := FWFormStruct( 2, 'B3K' ) 
Local oStruB3X := FWFormStruct( 2, 'B3X' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_B3K' , oStruB3K, 'B3KMASTER' )
oView:AddGrid( 'VIEW_B3X', oStruB3X, 'B3XDETAIL' )
    
oView:CreateHorizontalBox( 'SUPERIOR', 60 )
oView:CreateHorizontalBox( 'INFERIOR', 40 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3K', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3X', 'INFERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3K', "Beneficiário" )
oView:EnableTitleView( 'VIEW_B3X', "Movimento SIB" )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExibeCadastro

Funcao criada para exibir as telas de cadastros de beneficiario, produto ou despesa

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenCriBen()

FWExecView('Visualização',"PLSMVCBENECRIT",MODEL_OPERATION_VIEW)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSENVANS

Força o envio de uma operação para a ANS

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSENVANS(cOpe)
Local lRet := .T.
Local cMatric := ""
Local cMotBlo := ""
Local dDtRef := CTOD("")
Local dDatInc := CTOD("")
Local dDatBlo := CTOD("")
Local dDatRea := CTOD("")


cNome 	 := B3K->B3K_NOMBEN
dDatInc := B3K->B3K_DATINC
cMatric := B3K->B3K_MATRIC
dDtRef := dDataBase
cRegANS := B3K->B3K_CODOPE

If cOpe == SIB_INCLUIR .AND. !Empty(B3K->B3K_CODCCO)

	Alert("O Beneficiário já possui CCO, não é possível enviar uma inclusão.")
	lRet := .F.
	
ElseIf cOpe == SIB_MUDANCA
	
	/*If !Empty(B3K->B3K_TRADES) //Se for a origem da transferência
		cMatric := B3K->B3K_TRADES //Passo a matricula de destino para a operação
	ElseIf !Empty(B3K->B3K_TRAORI)//Se for o destino
		cMatric := B3K->B3K_MATRIC  //Passo a matricula para a operação
	Else
		Alert("O beneficiário não possui dados de mudança contratual para enviar à ANS." + CHR(13)+CHR(10) +;
				"Realize a mudança contratual pelo sistema de origem.")
		lRet := .F.
	EndIf
	dDtRef := dDatInc*/
	
ElseIf cOpe == SIB_CANCELA

	If Empty(B3K->B3K_DATBLO) 
		Alert("O beneficiário não possui dados de bloqueio." + CHR(13)+CHR(10) +;
				"Realize o bloqueio pelo sistema de origem.")
		lRet := .F.
	Else
		DadosBloq("0",@dDtRef)
	EndIf
	
ElseIf cOpe == SIB_REATIVA
	If Empty(B3K->B3K_DATREA) 
		Alert("O beneficiário não possui dados de desbloqueio." + CHR(13)+CHR(10) +;
				"Realize o desbloqueio pelo sistema de origem.")
		lRet := .F.
	Else
		DadosBloq("1",@dDtRef)
	EndIf
		
EndIf

//Recupera valores

If lRet
	cHoraMov := Time()
		
	PlAtuHisOpe(B3K->(Recno()),"",dDtRef,cOpe,cMatric,;
						cNome,,,cRegANS,;
						,cHoraMov)
					
	If cOpe $ SIB_CANCELA + "," + SIB_REATIVA 
		
		//Atualizo o histórico de cancelamentos
		PLInHisCanCO(dDtRef,cOpe==SIB_CANCELA,cMatric,cMotBlo,cHoraMov)
		
		
	EndIf
	
	MsgInfo("Movimentação incluída.")
Else
	Alert("Esta operação não é valida para o beneficiário selecionado.")
EndIf 
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DadosBloq

Retorna o RetMatric do beneficiário

@return lRet .T. pendente envio de inclusão

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DadosBloq(cTipo,dData)
Local lRet := .T.

Default cTipo := "0" //0=Bloqueio;1=Desbloqueio
Default dData := CTOD("")

If (cTipo =='0' .AND. Empty(B3K->B3K_DATBLO) ) .OR.;
	(cTipo =='1' .AND. Empty(B3K->B3K_DATREA) )//Se o beneficiário estiver ativo
	//Busco no histórico os dados do último (des)bloqueio para reenviar

	cSql := " SELECT MAX(B4W_DATA) DATA "
	cSql += " FROM " + RetSqlName("B4W") + " " 
	cSql += " WHERE "
	cSql += "	B4W_FILIAL = '" + xFilial('B4W') + "' "
	cSql += "	AND B4W_MATRIC = '"+ B3K->B3K_MATRIC +"' "
	cSql += "	AND B4W_TIPO = '" + cTipo + "' "
	cSql += "	AND D_E_L_E_T_ = ' ' "
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBLO",.F.,.T.)
	
	If TRBBLO->(Eof())
		lRet := .F.
	Else
		dData := TRBBLO->DATA
	EndIf
	
	TRBBLO->(DbCloseArea())	
	
Else
	If cTipo == "0"
		dData := B3K->B3K_DATBLO
	Else
		dData := B3K->B3K_DATREA
	EndIf	
EndIf

Return lRet

