#INCLUDE "TURA004.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA004()

CADASTRO DE CARTÃO TURISMO - SIGATUR

@sample 	TURA004()
@return                             
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
@return	.T.
/*/
//------------------------------------------------------------------------------------------

Function TURA004()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G3D')
oBrowse:AddLegend	( "G3D_STATUS=='1'", "GREEN" , STR0007 ) // "Ativo"
oBrowse:AddLegend	( "G3D_STATUS=='2'", "GRAY" , STR0008 ) // "Bloqueado"
oBrowse:AddLegend	( "G3D_STATUS=='3'", "RED" , STR0009 ) // "Vencido"
oBrowse:SetDescription(STR0001) // Cadastro de Cartões Turismo
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

CADASTRO DE CARTÃO TURISMO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA004()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
@return	oModel
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel		:= Nil
Local oStruG3D	:= FWFormStruct(1,'G3D',/*bAvalCampo*/,/*lViewUsado*/)
Local bPosValid	:= 	{ |oMdl| PosVldMdl( oMdl ) }


oModel:= MPFormModel():New('TURA004',/*bPreValidacao*/, bPosValid ,/*bCommit*/,/*bCancel*/)
oModel:AddFields('G3DMASTER',/*cOwner*/,oStruG3D,/*Criptog()/,/*bPosValidacao*/,/*bCancel*/,{ |oMdl| BLoadG3D( oMdl ) })

oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // Cadastro de Cartões Turismo

Return(oModel)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

CADASTRO DE CARTÃO TURISMO - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA004()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
@return	oView
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA004')
Local oStruG3D := FWFormStruct(2,'G3D')

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G3D', oStruG3D,'G3DMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G3D','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

CADASTRO DE CARTÃO TURISMO - DEFINE AROTINA (MVC) 

@sample 	TURA004()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
@return 	aRotina
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // Buscar
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA004'	OPERATION 2	ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA004'	OPERATION 3	ACCESS 0 // Incluir 
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA004'	OPERATION 4	ACCESS 0 // Modificar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA004'	OPERATION 5	ACCESS 0 // Excluir
ADD OPTION aRotina TITLE STR0013 ACTION 'TURA004Leg()'		OPERATION 5 	ACCESS 0 //Legenda	

Return(aRotina)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PosVldMdl(oModel)

Criptografa o campo

@sample 	TURA004()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
@param		oModel
@return	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function PosVldMdl(oModel)

Local aAreaG3D  	:= G3D->( GetArea() )
Local nOperation	:= oModel:GetOperation()
Local oFields		:= oModel:GetModel("G3DMASTER")
Local cPassWd		:= ""
Local cNCard		:= ""
Local cNResum		:= ""
Local cChave		:= FWFLDGET("G3D_CODIGO")
Local cCripCod	:= ""
Local cCripCard	:= ""
Local lRet       	:= .T.

cPassWd	:= FwFldGet("G3D_CODSEG")
cNCard 	:= FwFldGet("G3D_NCARD")
cNResum 	:= RIGHT(cNCard, 4 )

cCripCod  := rc4crypt( cPassWd ,cChave , .F.)
cCripCard := rc4crypt( cNCard  ,cChave , .F.)


IF nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
	// -----------------------------------------------------------+
	// Chama validação para ver se algum segmento foi selecionado |
	// -----------------------------------------------------------+	
	lRet:= TR4VLSEG(oFields) 
	// ----------------------------------------------------------------------------+
	// Caso a conciliacao igual sim avalia o preenchimento dos campos relacionados |
	// ----------------------------------------------------------------------------+
	If lRet .And. FwFldGet("G3D_CONC") == '1' .And. ( Empty(FwFldGet("G3D_DCONC")) .Or. Empty(FwFldGet("G3D_PCONC")) )
		HELP(" ",1,"TURA004",,STR0014,1,0) // "Os campos da conciliação deverão ser preenchidos."
   		lRet := .F.
	EndIf

EndIf

IF lRet .And. nOperation == MODEL_OPERATION_INSERT 
	
		lRet := TR4VALCHAV()// Chama função que valida a chave da tabela Filial/Nr Cartão/Tipo
	
		If lRet
			// Salva informações no campo - Criptografado
			oFields:SetValue("G3D_CODSEG",cCripCod)
			oFields:SetValue("G3D_NCARD",cCripCard)
			oFields:SetValue("G3D_NRESU",cNResum)
		EndIf	
	
ElseIf lRet .And. nOperation == MODEL_OPERATION_UPDATE .OR. nOperation == MODEL_OPERATION_VIEW 

	oFields:LoadValue("G3D_NCARD",cCripCard)
	oFields:LoadValue("G3D_CODSEG",cCripCod)

EndIf

RestArea(aAreaG3D)

Return lRet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR4VALCHAV(oModel)

VALIDA CHAVE DOS CAMPOS NA TABELA G3F

@sample 	TURA004()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	17/03/2015
@version  	P12
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function TR4VALCHAV()

Local lRet 		:= .T.
Local nX			:= 0
Local cAliasQry:= GetNextAlias()
Local aArea    := GetArea()
Local cCodigo  := FWFLDGET('G3D_CODIGO')
Local cTipo    := FWFLDGET('G3D_TIPO')
Local cNCard   := FWFLDGET('G3D_NCARD')

BeginSql Alias cAliasQry
	SELECT G3D_FILIAL, G3D_CODIGO, G3D_TIPO, G3D_NCARD
	FROM %table:G3D% 
	WHERE G3D_FILIAL = %xFilial:G3D% 
	AND G3D_TIPO     = %Exp:cTipo%
	AND %Exp:RC4CRYPT( G3D_NCARD, G3D_CODIGO, .F. )% = %Exp:cNCard%
  	AND %notDel%
EndSql

(cAliasQry)->( DbGoTop() )

If !Eof()
	Help( ,, STR0010,, STR0012, 1, 0 ) // "Atenção" - "Número de Cartão/Tipo já cadastrado."
	lRet:= .F.
EndIf	

(cAliasQry)->( DbCloseArea() )

RestArea( aArea )
                    
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR4VLSEG(oG3FMASTER)

VALIDA SE FOI SELECIONADO ALGUM SEGMENTO PARA ESTA ENTIDADE

@sample 	TURA004()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	18/03/2015
@version  	P12
@param		oG3DMASTER
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function TR4VLSEG(oG3DMASTER)

Local nOperation	:= 0
Local lLazer		:= ""
Local lCorpor		:= ""
Local lEvento		:= ""
Local cValid 		:= ""
Local lRet 		:= .T.



// VERIFICAR QUAL O TIPO DE OPERAÇÃO ESTA SENDO REALIZADA
nOperation 	:= oG3DMASTER:GetOperation()

lCorpor 	:= FwFldGet("G3D_CORP")
lEvento 	:= FwFldGet("G3D_EVENTO")
lLazer 	:= FwFldGet("G3D_LAZER")

// VERIFICA SE É INCLUSÃO OU ALTERAÇÃO?
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// VALIDA SE NENHUM SEGMENTO FOI SELECIONADO PARA ESTA ENTIDADE
	IF !lCorpor .AND. !lEvento .AND. !lLazer 
		Help( "TR4VLSEG", 1, STR0010, , STR0011, 1, 0) // "Atenção" - "É necessário selecionar pelo menos um segmento para esta Entidade."
		lRet:= .F.
	ENDIF
ENDIF

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} BLoadG3D( oMdl )

CARREGA INFORMAÇÕES DA TABELA NA TELA E NUMERO DO CARTÃO DESCRIPTOGRAFADO

@sample 	TURA004()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	18/03/2015
@version  	P12
@param		oG3DMASTER
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function BLoadG3D( oMdl )

Local oStructG3D 	:= oMdl:GetStruct()
Local aCampos    	:= oStructG3D:GetFields()
Local aArea	   	:= GetArea()
Local nX			:= 0
Local aLoad		:= {}
Local cCripCod	:= ""
Local aDados		:= {}
Local uValor 		:= Nil
Local cChave		:= G3D->G3D_CODIGO


For nX := 1 To Len(aCampos)
	If !(aCampos[nX][MODEL_FIELD_VIRTUAL])
		uValor := G3D->&(aCampos[nX][MODEL_FIELD_IDFIELD])
		Do Case
			Case aCampos[nX][MODEL_FIELD_IDFIELD] == "G3D_CODSEG"
				uValor	:= rc4crypt( uValor ,cChave, .F.)
			Case aCampos[nX][MODEL_FIELD_IDFIELD] == "G3D_NCARD" 
				If oMdl:GetOperation() = MODEL_OPERATION_VIEW
					uValor := CriaVar(aCampos[nX][MODEL_FIELD_IDFIELD],.F.)
				Else
					uValor	:= rc4crypt( uValor ,cChave, .F.)
				EndIf
		EndCase
	Else
		uValor := CriaVar(aCampos[nX][MODEL_FIELD_IDFIELD],.F.)
	EndIf
	aAdd(aLoad,uValor)
Next nX     

aDados:= { aLoad, G3D->( Recno() ) }

Return aDados

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldDtTura004( cAno )

Valida se o mês/ano informado é menor que a mes/ano corrente.

@sample 	VldDtTura004()
@return  	lRet - .T. Se a validacao estiver OK                       
@author  	Lucas.Brustolin
@since   	13/05/2015
@version  	P12
@param		cAno - Ano Informado pelo usuario
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Function VldDtTura004(cAno)

Local cMes := STRZERO(Val(FwFldGet("G3D_MVALID")),2)
Local lRet := .T.

	If !Empty(cMes) .And. !Empty(cAno)
		
		If Val(AnoMes(Date())) > Val( cAno+cMes ) 
			lRet := .F.
		EndIf
			
	EndIf


Return(lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA004Leg( )

Exibe a tela de Legenda.

@sample 	TURA004Leg()             
@author  	Lucas.Brustolin
@since   	13/05/2015
@version  	P12
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Function TURA004Leg()

BrwLegenda(STR0001,"Legenda",{	{"BR_VERDE"	, STR0007  },; // "Ativo"
									{"BR_CINZA"	, STR0008  },; // "Bloqueado"
									{"BR_VERMELHO", STR0009 }} )  // "Vencido"    

Return(.T.)