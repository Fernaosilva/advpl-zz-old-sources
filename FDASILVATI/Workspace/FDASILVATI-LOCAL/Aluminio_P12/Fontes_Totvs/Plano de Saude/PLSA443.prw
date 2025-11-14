#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' //Necessita desse include quando usar MVC.
#include "dbtree.ch"
#include "plsa443.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PLSA443  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Fun็ใo De x Para das Terminologias TISS					    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSA443()
Local oBrowse

If !FWAliasInDic("BTU", .F.)
MsgAlert(STR0040) //"Para esta funcionalidade ้ necessแrio executar os procedimentos referente ao chamado: THQGIW"
Return()
EndIf

// Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()

// Defini็ใo da tabela do Browse
oBrowse:SetAlias('BTU')

// Titulo da Browse
oBrowse:SetDescription(STR0001)

// Ativa็ใo da Classe
oBrowse:Activate()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MenuDef  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o menu da aplica็ใo                                 ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*//*
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina Title 'Visualizar'	Action 'VIEWDEF.PLSA443' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir' 		Action 'VIEWDEF.PLSA443' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar' 		Action 'VIEWDEF.PLSA443' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 		Action 'VIEWDEF.PLSA443' OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 	Action 'VIEWDEF.PLSA443' OPERATION 8 ACCESS 0
//ADD OPTION aRotina Title 'Copiar' 		Action 'VIEWDEF.PLSA443' OPERATION 9 ACCESS 0
Return aRotina
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ModelDef บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruBTP := FWFormStruct( 1, 'BTP' )
Local oStruBTU := FWFormStruct( 1, 'BTU' )
Local oStruBVL := FWFormStruct( 1, 'BVL' )
Local oStrBTU2 := FWFormStruct( 1, 'BTU' )

Local oModel // Modelo de dados construํdo

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSA443', /*bPreValidacao*/, {|| PL443VLDEL(oModel, "BTUDETAIL")}/*bPosValidacao*/,{|oModel|PL443COMM(oModel,"BTUDETAIL")}/*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo um componente de formulแrio
oModel:AddFields( 'BTPMASTER', /*cOwner*/, oStruBTP )

// Adiciona ao modelo uma componente de grid
oModel:AddGrid( 'BTUDETAIL', 'BTPMASTER', oStruBTU )

oModel:AddGrid( 'BVLDETAIL', 'BTPMASTER', oStruBVL )

oModel:AddGrid( 'BTU2DETAIL', 'BVLDETAIL', oStrBTU2 )

// Faz relacionamento entre os componentes do model

//BTP x BVL
oModel:SetRelation( 'BVLDETAIL', { { 'BVL_FILIAL', 'xFilial( "BVL" )'},;
       									{ 'BVL_CODTAB', 'BTP_CODTAB' } }, BVL->( IndexKey( 1 ) ) )

//BTP x BTU
oModel:SetRelation( 'BTUDETAIL', { { 'BTU_FILIAL', 'xFilial( "BTU" )'},;
       									{ 'BTU_CODTAB', 'BTP_CODTAB' },;
       									{ 'BTU_ALIAS' , 'BTP_ALIAS' } }, BTU->( IndexKey( 1 ) ) )

//BVL x BTU/**/
oModel:SetRelation( 'BTU2DETAIL', { { 'BTU_FILIAL', 'xFilial( "BTU" )'},;
       									{ 'BTU_CODTAB', 'BVL_CODTAB' },;
       									{ 'BTU_ALIAS' , 'BVL_ALIAS' } }, BTU->( IndexKey( 1 ) ) )
// Adiciona a descri็ใo do Modelo de Dados
oModel:SetDescription( STR0002 )

// Adiciona a descri็ใo dos Componentes do Modelo de Dados
oModel:GetModel( 'BTPMASTER' ):SetDescription( STR0003 )
oModel:GetModel( 'BTUDETAIL' ):SetDescription( STR0004 )
oModel:GetModel( 'BVLDETAIL' ):SetDescription( "Alias" )
oModel:GetModel( 'BTU2DETAIL' ):SetDescription( "De x Para" )

//Permite gravar apenas a tabela BTP
oModel:GetModel('BTUDETAIL'):SetOptional(.T.)
oModel:GetModel('BVLDETAIL'):SetOptional(.T.)
oModel:GetModel('BTU2DETAIL'):SetOptional(.T.)

//Permite gravar apenas a tabela BTP
oModel:GetModel('BTPMASTER'):SetOnlyView(.T.)
oModel:GetModel('BVLDETAIL'):SetOnlyView(.T.)

{||ExecView('PLSA443')}

// Retorna o Modelo de dados
Return oModel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณPL443VLDELบ Autor ณBruno Iserhardt     บ Data ณ  08/10/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Realiza a valida็ใo do BTQ_HASVIN                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443VLDEL(oMdlDetail, cDatailNam)
Local aCols   := oMdlDetail:getModel(cDatailNam):aCols
Local aHeader := oMdlDetail:getModel(cDatailNam):aHeader
Local aDelete := {}
Local nI      := 0
Local nJ	  := 0
Local nDel    := 0
Local cCodTab  := ""
Local cCdTerm  := ""
Local cAlias  := "" 
Local lRet	  := .T.
Local nExiste := 0

Local nPosVlSis:= GdFieldPos("BTU_VLRSIS" , aHeader) 
Local nPosVlBus:= GdFieldPos("BTU_VLRBUS" , aHeader)
Local nPosCdTer:= GdFieldPos("BTU_CDTERM" , aHeader) 

Local cVlSis:= ""
Local cVlBus:= ""
Local cCdTer:= ""



For nI := 1 To Len(aCols)   
	nExiste:=0
	cVlSis:= aCols[nI,nPosVlSis]
	cVlBus:= aCols[nI,nPosVlBus]
	cCdTer:= aCols[nI,nPosCdTer]
	For nJ := 1 To Len(aCols)
	    If aCols[nJ,nPosVlSis] == cVlSis .and.  aCols[nJ,nPosVlBus]==cVlBus .and.  aCols[nJ,nPosCdTer]== cCdTer
	       nExiste++ 
	       If nExiste > 1
	       		lRet:=.F.
	       		Exit	
	       Endif
	    Endif
	Next nJ     
	If !lRet
		Exit
	Endif
Next nI


If !lRet  
	MsgAlert("Item Duplicado","Aten็ใo")
Endif


If (aCols <> Nil .AND. Len(aCols) > 0)
	For nI := 1 To Len(aCols)
		//a informa็ใo se a linha foi deletada esta sempre na ultima coluna no aCols
		If (aCols[nI, Len(aCols[nI])] == .T.)
			cCodTab := aCols[nI, GdFieldPos("BTU_CODTAB" , aHeader)]
			cCdTerm := aCols[nI, GdFieldPos("BTU_CDTERM" , aHeader)]
			cAlias := aCols[nI, GdFieldPos("BTU_ALIAS" , aHeader)]
			//verifica se o item ja esta no array
			nDel := aScan(aDelete, {|x| x[1] == cCodTab .AND. x[2] == cCdTerm .AND. x[3] == cAlias})
			If (nDel > 0)
				//se ja estiver no array soma a quantidade
				aDelete[nDel, 4]++
			Else
				//adiciona o item no array
				aAdd(aDelete, {cCodTab, cCdTerm, cAlias, 1})
			EndIf
		EndIF
	Next nI
EndIf

//se algum registro foi deletado
If (aDelete <> Nil .AND. Len(aDelete) > 0)
	For nI := 1 To Len(aDelete)
		PLSAHASVIN(aDelete[nI, 1],aDelete[nI, 2],aDelete[nI, 3],aDelete[nI, 4])
	Next nI
EndIF

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ViewDef  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSA443' )

// Cria as estruturas a serem usadas na View
Local oStruBTP := FWFormStruct( 2, 'BTP' )
Local oStruBTU := FWFormStruct( 2, 'BTU' )
Local oStruBVL := FWFormStruct( 2, 'BVL' )
Local oStrBTU2 := FWFormStruct( 2, 'BTU' )

// Interface de visualiza็ใo construํda
Local oView

//Retira o campo c๓digo da tela
oStruBTU:RemoveField('BTU_CODTAB')
oStruBTU:RemoveField('BTU_ALIAS')

oStrBTU2:RemoveField('BTU_CODTAB')
oStrBTU2:RemoveField('BTU_ALIAS')

oStruBVL:RemoveField('BVL_CODTAB')

// Cria o objeto de View
oView := FWFormView():New()

// Define qual Modelo de dados serแ utilizado
oView:SetModel( oModel )

//Nao deixa duplicar o campo BTU_CAMPO
oModel:GetModel( 'BTUDETAIL' ):SetUniqueLine( { "BTU_FILIAL","BTU_CODTAB","BTU_VLRSIS","BTU_VLRBUS","BTU_CDTERM"} )
oModel:GetModel( 'BTU2DETAIL' ):SetUniqueLine( { "BTU_FILIAL","BTU_CODTAB","BTU_VLRSIS","BTU_VLRBUS","BTU_CDTERM"} )

//Monta pastas, campos, grids e box
oView:CreateHorizontalBox( 'SUPERIOR', 20 )
	oView:AddField( 'VIEW_BTP', oStruBTP, 'BTPMASTER' )
	oView:SetOwnerView( 'VIEW_BTP', 'SUPERIOR' )

oView:CreateHorizontalBox( 'INFERIOR', 80 )
	//Folders
	oView:CreateFolder( 'PASTA_INFERIOR' ,'INFERIOR' )
		//Aba
		oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_TERMO'    , 'Termos Alias Prin.' ) //'Termos'
			//Box
			oView:CreateVerticalBox( 'BOX_TERMO', 100,,, 'PASTA_INFERIOR', 'ABA_TERMO' )
				oView:AddGrid( 'VIEW_BTU', oStruBTU, 'BTUDETAIL' )
				oView:SetOwnerView( 'VIEW_BTU', 'BOX_TERMO' )
		//Aba
		oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_ALIAS'    , 'Termos Alias Secund.' ) //'Alias TISS'
			//Box
			oView:CreateHorizontalBox( 'BOX_ALIAS', 020,,, 'PASTA_INFERIOR', 'ABA_ALIAS' )
				oView:AddGrid( 'VIEW_BVL', oStruBVL, 'BVLDETAIL' )
				oView:SetOwnerView( 'VIEW_BVL', 'BOX_ALIAS' )
				//Desabilita edi็ใo
				oView:SetNoUpdateLine('VIEW_BVL')
				oView:SetNoDeleteLine('VIEW_BVL')
				oView:SetNoInsertLine('VIEW_BVL')

			//Box
			oView:CreateHorizontalBox( 'BOX_TERMO2', 080,,, 'PASTA_INFERIOR', 'ABA_ALIAS' )
				oView:AddGrid( 'VIEW_BTU2', oStrBTU2, 'BTU2DETAIL' )
				oView:SetOwnerView( 'VIEW_BTU2', 'BOX_TERMO2' )

// Criar novo botao na barra de botoes
oView:AddUserButton( 'Atalho BTU', 'BMPGROUP',  { |oView| PLSITBTU() } ) 

// Retorna o objeto de View criado
Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443XML(cErro,cDirOri)
LOCAL lValidXML	:= .T.

LOCAL nI			:= 0
LOCAL nJ			:= 0
LOCAL nLenArqs 		:= 0
LOCAL nLenArqSch 	:= 0
LOCAL nLenXML		:= 0


LOCAL cError		:= ""  			 // Erro ao ler o arquivo xml
LOCAL cWarning		:= ""  			 // Avisos ao ler o arquivo xml
LOCAL cXMLPath		:= ""
LOCAL cSchemaPath	:= ""

LOCAL cTabCab		:= SuperGetMv("MV_TISSCAB",.F.,"87")//GetMv()
LOCAL cTexto		:= ""

//Variaveis da importa็ใo
LOCAL cCode			:= ""
LOCAL cDescri		:= ""
LOCAL cDataIni		:= ""
LOCAL cDataFim		:= ""
LOCAL cDataImp		:= ""
LOCAL cTabTiss		:= ""

LOCAL aArqSch		:= {}
LOCAL aTrbItem		:= {}
LOCAL aArquivos		:= {}

LOCAL lInclui		:= .T.

Static oXml			:= NIL
Static oTrbXml		:= Nil
DEFAULT cDirOri		:= ""

If !FWAliasInDic("BTU", .F.)
MsgAlert(STR0040) //"Para esta funcionalidade ้ necessแrio executar os procedimentos referente ao chamado: THQGIW"
Return()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Selecionar arquivos xml
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
If Empty(cDirOri)
	cDirOri	  := cGetFile("Arquivos XML |*.xml|","Selecione o diretorio de arquivos XML",,"SERVIDOR\",.T.,GETF_ONLYSERVER+GETF_RETDIRECTORY)//GETF_RETDIRECTORY+GETF_OVERWRITEPROMPT + GETF_NETWORKDRIVE + GETF_LOCALHARD +
EndIf
If Empty(cDirOri) // cancelou a janela de selecao do diretorio
	Return(.F.)
EndIf

//Carrega a lista de arquivos a ser importada
aArquivos := directory(cDirOri+"*.xml")
//aArqSch   := directory(cDirOri+"*.xsd")
nLenArqs := Len(aArquivos)
//nLenArqSch := Len(aArqSch)

DbSelectArea("BTQ")
DbSelectArea("BTP")
BTQ->(DbSetOrder(2))
BTP->(DbSetOrder(1))

oProcess:setRegua1(Len(aArquivos))

If nLenArqs = 0
	cErro += Replicate( "-", 128 ) + CRLF
	cErro += "Erro na importa็ใo." + CRLF
	cErro += "Nใo existem arquivos para serem importados." + CRLF
	cErro += Replicate( "-", 128 ) + CRLF
	lValidXML := .F.
	cTexto += cErro
Else
	AjustaTabCab(aArquivos,cTabCab)
EndIf

For nI:=1 to nLenArqs
	cXMLPath :=  AllTrim(cDirOri)+AllTrim(aArquivos[ni,1])
	Conout(cXMLPath)
	//Valida o XML de acordo com o SCHEMA
	/*
	If nLenArqSch > 0
		cSchemaPath := AllTrim(cDirOri)+AllTrim(aArqSch[1,1])
		lValidXML := XmlFVldSch (cXMLPath,cSchemaPath, @cError, @cWarning )
	Else
		cErro += Replicate( "-", 128 ) + CRLF
		cErro += STR0005 + CRLF
		cErro += STR0007 + CRLF
		cErro += Replicate( "-", 128 ) + CRLF
		lValidXML := .F.
		cTexto += cErro
	EndIf*/

	//If lValidXML
		oXml	:= XmlParserFile( cXMLPath,"_",@cError,@cWarning)  //carregou o XML
		If ValType(oXml) == "U"
			lValidXML := .F.
			cErro += Replicate( "-", 128 ) + CRLF
			cErro += STR0008 + CRLF
			cErro += cError + CRLF + cWarning + CRLF
			cErro += Replicate( "-", 128 ) + CRLF
			cTexto += cErro
		Else
			//Retorna a tabela de dominio e seus itens
			cTabTiss := oXml:_DOMAINTABLE:_TABLETYPE:TEXT
			aTrbItem := XmlChildEx(oXml:_DOMAINTABLE,"_ITEM") // Carrega o objeto XML com o conteudo do arquivo

			If ValType(aTrbItem) <> "A"
				lValidXML := .F.
				cErro += Replicate( "-", 128 ) + CRLF
				cErro += STR0009 + cTabTiss  + CRLF
				cErro += cError + CRLF + cWarning + CRL
				cErro += Replicate( "-", 128 ) + CRLF
				cTexto += cErro
			Else
				//Retorna a tabela de dominio


				oProcess:IncRegua1(STR0010 + cTabTiss + "( " + aArquivos[ni,1] + " )" )

				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += STR0011 + cTabTiss + "( " + aArquivos[ni,1] + " )" + CRLF
				cTexto += Replicate( "-", 128 ) + CRLF

				nLenXML := Len(aTrbItem)
				oProcess:setRegua2(nLenXML)

				If allTrim(cTabTiss) == allTrim(cTabCab)
					For nJ := 1 to nLenXML
						//Inicia valida็๕es para inserir o item
						cCode := aTrbItem[nJ]:_CODE:TEXT
						cDescri := aTrbItem[nJ]:_DESCRIPTION:TEXT
						cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
						cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
						cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')

						//Verifica se jแ foi cadstrado o termo
						If BTP->(MsSeek(xFilial("BTP")+cCode+cDataIni))
							lInclui := .F.
						Else
							lInclui := .T.
						EndIf
						//Corre็ใo datas cabe็alho
							cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
							If cDataIni == '00010101'
								cDataIni:= ''
							EndIf

							cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
							If cDataFim == '00010101'
								cDataFim:= ''
							EndIf

							cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')
							If cDataImp == '00010101'
								cDataImp:= ''
							EndIf

						//Inclui / Altera a tabela de terminologia
						BTP->(RecLock("BTP", lInclui))
							BTP->BTP_FILIAL := xFilial("BTP")
							BTP->BTP_CODTAB := cCode
							BTP->BTP_DESCRI := cDescri
							BTP->BTP_VIGDE  := CTOD(cDataIni)
							BTP->BTP_VIGATE := CTOD(cDataFim)
							BTP->BTP_DATFIM := CTOD(cDataImp)
							BTP->BTP_TIPVIN := '0'
						BTP->(MsUnlock())
						cTexto += STR0012 + cCode + CRLF
					Next nJ
				EndIf
				//Varre o XML
				For nJ := 1 to nLenXML
					
					//Verifica se a tabela de terminologia ja estแ cadastrada
					If BTP->(MsSeek(xFilial("BTP")+cTabTiss))

						//Le os campos e libera os objetos da mem๓ria
						If XmlNodeExist(aTrbItem[nJ],"_TUSSCode" )
							cCode := aTrbItem[nJ]:_TUSSCode:TEXT
							Freeobj(aTrbItem[nJ]:_TUSSCode)
						Else
 							cCode := aTrbItem[nJ]:_CODE:TEXT
							Freeobj(aTrbItem[nJ]:_CODE)
						EndIf

						cDescri := aTrbItem[nJ]:_DESCRIPTION:TEXT
						Freeobj(aTrbItem[nJ]:_DESCRIPTION)

						cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
						If cDataIni == '00010101'
							cDataIni:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATESTARTVALIDITY)

						cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
						If cDataFim == '00010101'
							cDataFim:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATEENDVALIDITY)

						cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')
						If cDataImp == '00010101'
							cDataImp:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATEENDDEPLOYMENT)

						oProcess:IncRegua2(STR0013 + cCode)

						//Verifica se jแ foi cadastrado
						If BTQ->(MsSeek(xFilial("BTQ")+cTabTiss+PadR(cCode,len(BTQ->BTQ_CDTERM))))
							lInclui := .F.
						Else
							lInclui := .T.
						EndIf

						BTQ->(RecLock("BTQ", lInclui))
						BTQ->BTQ_FILIAL := xFilial("BTQ")
						BTQ->BTQ_CODTAB := cTabTiss
						BTQ->BTQ_DESTER := FwNoAccent(cDescri)
						BTQ->BTQ_VIGDE := CTOD(cDataIni)
						BTQ->BTQ_VIGATE := CTOD(cDataFim)
						BTQ->BTQ_DATFIM := CTOD(cDataImp)
						BTQ->BTQ_HASVIN := '0'

						If XmlNodeExist(aTrbItem[nJ],"_ReferenceManufacturer" )
							BTQ->BTQ_REFFAB := aTrbItem[nJ]:_ReferenceManufacturer:TEXT
							Freeobj(aTrbItem[nJ]:_ReferenceManufacturer)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Manufacturer" )
							BTQ->BTQ_FABRIC := aTrbItem[nJ]:_Manufacturer:TEXT
							Freeobj(aTrbItem[nJ]:_Manufacturer)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Presentation")
							BTQ->BTQ_APRESE := aTrbItem[nJ]:_Presentation:TEXT
							Freeobj(aTrbItem[nJ]:_Presentation)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Laboratory" )
							BTQ->BTQ_LABORA := aTrbItem[nJ]:_Laboratory:TEXT
							Freeobj(aTrbItem[nJ]:_Laboratory)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_DetailedDescription" )
							BTQ->BTQ_DSCDET := FwNoAccent(aTrbItem[nJ]:_DetailedDescription:TEXT)
							Freeobj(aTrbItem[nJ]:_DetailedDescription)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Acronym" )
							BTQ->BTQ_SIGLA := aTrbItem[nJ]:_Acronym:TEXT
							Freeobj(aTrbItem[nJ]:_Acronym)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_TUSSCode" )
							BTQ->BTQ_CDTERM := aTrbItem[nJ]:_TUSSCode:TEXT
							cCode += " - " + BTQ->BTQ_CDTERM
						Else
							BTQ->BTQ_CDTERM := cCode
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_ShippingMethod" )
							BTQ->BTQ_FENVIO := aTrbItem[nJ]:_ShippingMethod:TEXT
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_GroupCode" )
							BTQ->BTQ_CODGRU := aTrbItem[nJ]:_GroupCode:TEXT
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_GroupDescription" )
							BTQ->BTQ_DESGRU := aTrbItem[nJ]:_GroupDescription:TEXT
						EndIf
						BTQ->(dbCommit())
						BTQ->(MsUnlock())
						cTexto += STR0012 + cCode + CRLF
					Else

						cTexto += STR0014 + cCode + CRLF
					EndIf

				Next nJ
				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += CRLF + CRLF

			EndIf

		EndIf
		cErro += STR0015 + CRLF
		cErro += STR0016 + CRLF
	//Else
		/*cErro += Replicate( "-", 128 ) + CRLF
		cErro += STR0017 + CRLF
		cErro += cError + CRLF + cWarning + CRLF
		cErro += Replicate( "-", 128 ) + CRLF
		cTexto += cErro
	Endif*/

	//Libera os objetos da mem๓ria
	If Valtype(oXml) <> 'U'
		FreeObj(oXml)
		DelClassIntF()
	EndIf
	PLSLogFil(cTexto,aArquivos[ni,1]+".txt")
	cTexto := ""
	FErase ( cXMLPath )
Next nI


Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443IMP(cDir)
LOCAL cErro := " "
Private oProcess	:= nil
PRIVATE _lEnd		:= .f.
DEFAULT cDir		:= ''
oProcess := msNewProcess():new( {|_lEnd| PL443XML(@cErro,cDir) },STR0018,STR0019,.T.)
oProcess:activate()
PL443RET(@cErro)
Return ()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PL443RET(cErro)
LOCAL cAux 	:= ""
LOCAL aInfo	:= {}
LOCAL nPos		:= 0
LOCAL cFile	:= ""
LOCAL cFileLog:= ""
LOCAL oMemo	:= Nil
LOCAL oDlg		:= Nil
LOCAL oFonte	:= Nil
LOCAL cTexto	:= ""

	cAux += Replicate( "-", 128 ) + CRLF
	cAux += Replicate( " ", 128 ) + CRLF
	cAux += STR0020 + CRLF
	cAux += Replicate( " ", 128 ) + CRLF
	cAux += Replicate( "-", 128 ) + CRLF
	cAux += CRLF
	cAux += STR0021  + CRLF
	cAux += STR0022 + DtoC( dDataBase )  + CRLF
	cAux += STR0023 + DtoC( Date() )  + " / " + Time()  + CRLF
	cAux += STR0024 + GetEnvServer()  + CRLF
	cAux += STR0025 + GetSrvProfString( "StartPath", "" )  + CRLF
	cAux += STR0026 + GetSrvProfString( "RootPath" , "" )  + CRLF
	cAux += STR0027 + GetVersao(.T.)  + CRLF
	cAux += STR0028 + __cUserId + " " +  cUserName + CRLF
	cAux += STR0029 + GetComputerName() + CRLF

	aInfo   := GetUserInfo()
	If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
		cAux += " "  + CRLF
		cAux += STR0030 + CRLF
		cAux += STR0021  + CRLF
		cAux += STR0031 + aInfo[nPos][1] + CRLF
		cAux += STR0032 + aInfo[nPos][2] + CRLF
		cAux += STR0033 + aInfo[nPos][5] + CRLF
		cAux += STR0024 + aInfo[nPos][6] + CRLF
		cAux += STR0034 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
	EndIf
	cAux += Replicate( "-", 128 ) + CRLF
	cAux += CRLF

	cTexto := cAux + cTexto + CRLF

	cTexto += Replicate( "-", 128 ) + CRLF
	cTexto +=STR0035 + DtoC( Date() ) + " / " + Time()  + CRLF
	cTexto += Replicate( "-", 128 ) + CRLF

	cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

	Define Font oFont Name "Mono AS" Size 5, 12

	Define MsDialog oDlg Title STR0036 From 3, 0 to 340, 417 Pixel

	@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
	oMemo:bRClicked := { || AllwaysTrue() }
	oMemo:oFont     := oFont

	Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
	Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( "*.txt", "" ), If( cFile == "", .T., ;
	MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

	Activate MsDialog oDlg Center

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณPLSTISSVERบ Autor ณ Everton M. Fernandes  บ Data ณ 07/08/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a versใo da TISS utilizada pela operadora           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSTISSVER(cCodRda)
Local cRet		:= ""
Local aArea 	:= GetArea()
DEFAULT cCodRda := Space(6)

If (FunName() == "RPC" .OR. (Type("nModulo") <> "U" .AND. nModulo == 33)) //PLS
	If !FWAliasInDic("BTU", .F.)
		If FunName() == "RPC" //PORTAL RETORNA A VERSรO ANTIGA
			CoNout(STR0040)
			Return("2.02.03")
		Else
			//AVISO( <cTํtulo>, <cTexto>, <aBot๕es>, <nTamanho> )
			Aviso(STR0040,STR0041,{STR0042},2) //"Verifique a versใo da TISS no Cad. Operadora corrente!"###"Caso nใo exista o campo: Versใo TISS (BA0_TISVER), execute os compatibilizadores UPDPLSBC, UPDPLSBH do pacote TISS 3.0 conforme boletim t้cnico."###"Sair"
			Return(cRet) 
			
		EndIf
	EndIf
                       
	If BAU->(FieldPos("BAU_TISVER")) > 0  
		nRecBAU := BAU->(Recno())
		nOrdBAU := BAU->(IndexOrd())
	 	BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
		If BAU->(MsSeek(xFilial("BAU")+cCodRda,.T.))
	 		cRet := BAU->BAU_TISVER
	   	EndIf
	    BAU->(DbSetOrder(nOrdBAU))  
	    BAU->(DbGoTo(nRecBAU))  
	EndIf 
	   		
	DbSelectArea("BA0")
	BA0->(dbSetOrder(1))
	If Empty(cRet) .and. BA0->(dbSeek(xFilial("BA0")+PLSIntPad())) .AND. BA0->(FieldPos("BA0_TISVER")) > 0
		cRet := AllTrim(BA0->BA0_TISVER)
	EndIf
ElseIf nModulo == 51 //GH
	cRet := GetNewPar("MV_TISSVER", "2.02.03")
EndIf

RestArea(aArea)

Return cRet
                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณPL443COMM บ Autor ณ                    บ Data ณ  23/09/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Realiza a valida็ใo do BTQ_HASVIN                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443COMM(oMdlDetail,cDatailNam)
Local aCols   := oMdlDetail:getModel(cDatailNam):aCols
Local aHeader := oMdlDetail:getModel(cDatailNam):aHeader
Local aNovo := {}
Local nI      := 0
Local nCount    := 0
Local cCodTab  := ""
Local cCdTerm  := ""
Local cAlias  := ""

FWFORMCOMMIT(oMdlDetail)

If (aCols <> Nil .AND. Len(aCols) > 0)
	For nI := 1 To Len(aCols)
		//a informa็ใo se a linha foi deletada esta sempre na ultima coluna no aCols
		If !(aCols[nI, Len(aCols[nI])] == .T.)
			cCodTab := M->BTP_CODTAB//aCols[nI, GdFieldPos("BTU_CODTAB" , aHeader)]
			cCdTerm := aCols[nI, GdFieldPos("BTU_CDTERM" , aHeader)]
			cAlias := M->BTP_ALIAS // aCols[nI, GdFieldPos("BTU_ALIAS" , aHeader)]
			//verifica se o item ja esta no array
			nCount := aScan(aNovo, {|x| x[1] == cCodTab .AND. x[2] == cCdTerm .AND. x[3] == cAlias})
			If (nCount > 0)
				//se ja estiver no array soma a quantidade
				aNovo[nCount, 4]++
			Else
				//adiciona o item no array
				aAdd(aNovo, {cCodTab, cCdTerm, cAlias, 0})
			EndIf
		EndIF
	Next nI
EndIf

//se algum registro foi deletado
If (aNovo <> Nil .AND. Len(aNovo) > 0)
	For nI := 1 To Len(aNovo)
		PLSAHASVIN(aNovo[nI, 1],aNovo[nI, 2],aNovo[nI, 3],aNovo[nI, 4])
	Next nI
EndIF



Return .T.

//+-------------------------------------+
/*/{Protheus.doc} AjustaTabCab 
Coloca o XML das terminologias como primeiro item do Array
@author  Lucas Nonato 
@version P11 
@since   22/06/2016
/*/
//+-------------------------------------+

Function AjustaTabCab(aArquivos, cTab)
Local aAux := {}
Local nPos 

nPos := aScan(aArquivos,{|x| 'ITEM'+Alltrim(cTab) $ UPPER(x[1])}) 
If nPos > 0 
	aAux := aArquivos[1]
	aArquivos[1] := aArquivos[nPos] 
	aArquivos[nPos] := aAux
EndIf

Return