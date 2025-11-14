#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include 'LOJA807.CH'
#Include 'TOPCONN.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA807
Rotina para inclusao de De/Para Tributação RMS  X TES

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LOJA807()

Local oBrowse := Nil //Objeto browse 

Private aRotina := MenuDef() //Rotinas do MVC
                                                               
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('MG5')
oBrowse:SetDescription(STR0001) //De/Para Tributação RMS  X TES
oBrowse:Activate()

Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao para definicao das rotinas da tela

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {} //Rotinas MVC

ADD OPTION aRotina TITLE STR0002 	ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.LOJA807'	OPERATION 2	ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 	ACTION 'VIEWDEF.LOJA807'	OPERATION 3	ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.LOJA807'	OPERATION 4	ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.LOJA807'	OPERATION 5	ACCESS 0 //"Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definicao do model

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel 		:= Nil //Objeto model
Local oStruMG5	:= FWFormStruct(1,'MG5',/*bAvalCampo*/,/*lViewUsado*/) //Estrutura da tabela

oModel := MPFormModel():New('LOJA807',/*bPreValidacao*/,/*bPosValidacao*/,{|oModel| MsgRun(STR0007,STR0008,{|| LjAtlzProd(oModel) } ), .T. },/*bCancel*/) //"Atualizando TES nos produtos..." # "Aguarde..."
oModel:AddFields('MASTER',/*cOwner*/,oStruMG5,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel :SetDescription(STR0001) //'De/Para Tributação RMS  X TES'

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definicao da view

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView		:= Nil //Objeto de tela
Local oModel   := FWLoadModel('LOJA807') //Captura do model
Local oStruMG5 := FWFormStruct(2,'MG5') //Estrutura da tabebla

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_MG5', oStruMG5,'MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_MG5','TELA')

Return oView

   	 	 	
//-------------------------------------------------------------------
/*/{Protheus.doc} LjAtlzProd
Atualiza a TES no cadastro do produto.

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------   	 	 	
Function LjAtlzProd(oModel)

Local lRet := .F. //Retorno da gravação do model
Local aAreaSb1 := GetArea("SB1") //Salva area
Local cQuery := "" //Query
Local cUpd := "" //Query
Local cAlias := GetNextAlias() 	//Alias para query

Default oModel := Nil

lRet := FwFormCommit(oModel)

If lRet .AND. !Empty(MG5->MG5_CODTES)

	cQuery := " SELECT      	"+CRLF 
	cQuery += " B0_COD      	"+CRLF
	cQuery += " FROM "+RetSqlName("SB0")+" B0 "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' 		"+CRLF
	cQuery += " AND B0_TIPOTRI = " + "'" + MG5->MG5_TIPOTR + "'"
	
	If Select(cAlias) >0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())

		cUpd := ""
		cUpd := " UPDATE "+RetSqlName("SB1")+CRLF
		cUpd += " SET B1_TS = "+ "'" + MG5->MG5_CODTES + "'" +CRLF
		cUpd += " WHERE D_E_L_E_T_ = ' ' 		"+CRLF
		cUpd += " AND B1_COD = " + "'" + (cAlias)->(B0_COD) + "'"
		
		nStatus := TCSQLEXEC(cUpd) 
		
		If nStatus < 0
			CoNout(STR0009) //"Nao foi possivel atualizar a TES no produto!"
		EndIf
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

EndIf

RestArea(aAreaSb1)

Return .T.