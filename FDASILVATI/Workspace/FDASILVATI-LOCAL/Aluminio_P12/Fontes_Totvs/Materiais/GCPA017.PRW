#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GCPA017.CH"
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA017
Programa configurador de licitacoes

@author Alex Egydio
@since 27/03/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCPA017()
//	If !GCPValTab()
//		Return
//	EndIf    
	
	DEFINE FWMBROWSE oMBrowse ALIAS "CO0"
	ACTIVATE FWMBROWSE oMBrowse

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
			[n,1] Nome a aparecer no cabecalho
			[n,2] Nome da Rotina associada
			[n,3] Reservado
			[n,4] Tipo de Transação a ser efetuada:
				1 - Pesquisa e Posiciona em um Banco de Dados
				2 - Simplesmente Mostra os Campos
				3 - Inclui registros no Bancos de Dados
				4 - Altera o registro corrente
				5 - Remove o registro corrente do Banco de Dados
				6 - Alteração sem inclusão de registros
				7 - Cópia
			[n,5] Nivel de acesso
			[n,6] Habilita Menu Funcional

@author Alex Egydio
@since 27/03/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0001 ACTION "VIEWDEF.GCPA017"	OPERATION MODEL_OPERATION_VIEW		ACCESS 0 //"Visualizar"	
//ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.GCPA017"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0 //"Incluir"		
//ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GCPA017"	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0 //"Alterar"		
//ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GCPA017"	OPERATION MODEL_OPERATION_DELETE	ACCESS 3 //"Excluir"	

Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados

@author Alex Egydio
@since 27/03/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCO0	:= FWFormStruct(1,'CO0')
Local oStruCOD	:= FWFormStruct(1,'COD',{|cCampo| !(AllTrim(cCampo) $ "COD_FILIAL|COD_REGRA")})
Local oModel	:= NIL

oModel := MPFormModel():New('GCPA017',/*bPreValid*/,/*bPosValid*/,/*bCommit*/,/*bCancel*/)
oModel:AddFields( 'CO0MASTER', /*cOwner*/, oStruCO0,/*bPreValid*/,/*bPosValid*/,/*Carga*/)

oModel:AddGrid('CODDETAIL1','CO0MASTER'/*cOwner*/,oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CODDETAIL2','CO0MASTER'/*cOwner*/,oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:AddGrid('CODDETAIL3','CO0MASTER'/*cOwner*/,oStruCOD,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)

oModel:SetRelation( 'CODDETAIL1', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )
oModel:SetRelation( 'CODDETAIL2', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )
oModel:SetRelation( 'CODDETAIL3', { { 'COD_FILIAL', 'xFilial( "COD" )' }, { 'COD_REGRA', 'CO0_REGRA' } }, COD->( IndexKey( 1 ) ) )

//oModel:GetModel( 'CODDETAIL1' ):SetOptional( .T. )
//oModel:GetModel( 'CODDETAIL2' ):SetOptional( .T. )
oModel:GetModel( 'CODDETAIL3' ):SetOptional( .T. )

oModel:GetModel("CODDETAIL1"):SetUniqueLine({"COD_MODALI"})
oModel:GetModel("CODDETAIL2"):SetUniqueLine({"COD_MODALI"})
oModel:GetModel("CODDETAIL3"):SetUniqueLine({"COD_MODALI"})

oModel:SetPrimaryKey({"CO0_FILIAL","CO0_REGRA"})

oModel:GetModel('CODDETAIL1'):SetLoadFilter({{'COD_ESPECI',"'1'",MVC_LOADFILTER_EQUAL}})		//-- Filtra Obras e Servicos de Engenharia COD_ESPECI = "1"
oModel:GetModel('CODDETAIL2'):SetLoadFilter({{'COD_ESPECI',"'2'",MVC_LOADFILTER_EQUAL}})		//-- Filtra Compras e Outros COD_ESPECI = "2"
oModel:GetModel('CODDETAIL3'):SetLoadFilter({{'COD_ESPECI',"'3'",MVC_LOADFILTER_EQUAL}})		//-- Filtra Compras e Outros COD_ESPECI = "3"


Return oModel
//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Interface do modelo de dados

@author Alex Egydio
@since 27/03/2013
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oStruCO0	:= FWFormStruct(2,'CO0')
Local oStruCOD	:= FWFormStruct(2,'COD',{|cCampo| !(AllTrim(cCampo) $ "COD_FILIAL|COD_REGRA|COD_ESPECI")})
Local oModel	:= FWLoadModel("GCPA017")
Local oView 

//-- Monta o modelo da interface do formulário
oView:= FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_CO0', oStruCO0, 'CO0MASTER' )			//-- Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddGrid( 'VIEW_COD1', oStruCOD, 'CODDETAIL1' )		//-- Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_COD2', oStruCOD, 'CODDETAIL2' )		//-- Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_COD3', oStruCOD, 'CODDETAIL3' )		//-- Adiciona no nosso View um controle do tipo Grid (antiga Getdados)

oView:CreateHorizontalBox( 'SUPERIOR' , 15 )			//-- box superior
oView:CreateHorizontalBox( 'INFERIOR' , 85 )			//-- box inferior

oView:CreateFolder("FOLDER","INFERIOR")					//-- cria uma pasta no box inferior
oView:AddSheet("FOLDER","FLDCOD1",STR0005)				//"Obras e Servicos de Engenharia"
oView:AddSheet("FOLDER","FLDCOD2",STR0006)				//"Compras e Demais Serviços"
oView:AddSheet("FOLDER","FLDCOD3",STR0007)				//"Alienações de Bens"

oView:CreateHorizontalBox('OBRAS',100,,,"FOLDER","FLDCOD1")
oView:CreateHorizontalBox('COMPR',100,,,"FOLDER","FLDCOD2")
oView:CreateHorizontalBox('ALIEN',100,,,"FOLDER","FLDCOD3")

oView:AddIncrementField("VIEW_COD1","COD_ITEM")
oView:AddIncrementField("VIEW_COD2","COD_ITEM")
oView:AddIncrementField("VIEW_COD3","COD_ITEM")

oView:SetOwnerView( 'VIEW_CO0', 'SUPERIOR' )			//-- Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView("VIEW_COD1" ,"OBRAS")
oView:SetOwnerView("VIEW_COD2" ,"COMPR")
oView:SetOwnerView("VIEW_COD3" ,"ALIEN")

Return oView
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA017Ini
Inicializador padrao executado pelo x3_relacao do campo COD_ESPECI

@author Alex Egydio
@since 27/03/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCPA017Ini(oModel,cField,xConteudo)
Local cRet := "0"

If	oModel:GetId()=='CODDETAIL1'
	cRet:="1"
ElseIf oModel:GetId()=='CODDETAIL2'
	cRet:="2"
ElseIf oModel:GetId()=='CODDETAIL3'
	cRet:="3"
EndIf

Return(cRet)
//-------------------------------------------------------------------
/*{Protheus.doc} GCPA017Lim
Valida os limites das modalidades conforme a Lei

@author Alex Egydio
@since 27/03/2013
@version P11.80
*/
//-------------------------------------------------------------------
Function GCPA017Lim(cRegra,cEspeci,cModali,nVlrEdt)
Local aAreaAnt	:= GetArea()
Local aVldMdl	:= {}
Local cAliasCOD := ""
Local cMsg		:= "" 
Local lRet := .T.

//-- ATENCAO: Apenas as modalidades relacionadas no vetor aVldMdl serao limitadas
//-- 8.666
If	cRegra=="001"
	aVldMdl:={"DL","CV","TP","CC"}
//-- Sistema "S"
ElseIf cRegra=="002"
	If	cEspeci<>"3"
		aVldMdl:={"DL","CV","CC"}
	Else
		aVldMdl:={"DL","CC","LL"}
	EndIf
EndIf	

If	AScan(aVldMdl,cModali)>0
	
	cAliasCOD := GetNextAlias()

	BeginSQL Alias cAliasCOD
	
	SELECT COD.COD_MODALI
		
	FROM %table:COD% COD
		
	WHERE COD.COD_FILIAL = %xfilial:COD%
		AND COD.COD_REGRA = %exp:cRegra%
		AND COD.COD_ESPECI = %exp:cEspeci%
		AND ((%exp:nVlrEdt% BETWEEN COD.COD_FXINI AND COD.COD_FXFIM) OR (COD.COD_FXEXC>0 AND COD.COD_FXEXC = %exp:nVlrEdt%))  
		AND COD.%NotDel%
	ORDER BY %Order:COD%
			
	EndSql

	While !(cAliasCOD)->(EOF())
		If Empty(cMsg)
			lRet := .F.
			cMsg := STR0008 +cModali +" - " +AllTrim(Tabela("LF",cModali,.F.)) +STR0009 +CRLF	//"A modalidade "###" não é vãlido para o valor total desse edital."
			cMsg += STR0010 +CRLF //"Utilize uma das seguintes modalidades:"
		EndIf
		If (cAliasCOD)->COD_MODALI # cModali
			cMsg += (cAliasCOD)->COD_MODALI + " - " + AllTrim(Tabela("LF",(cAliasCOD)->COD_MODALI,.F.)) +CRLF
		Else
			lRet := .T.
			Exit
		EndIf
		(cAliasCOD)->(dbSkip())
		
		If (cAliasCOD)->(EOF())
			cMsg += CRLF +STR0011 + Iif(cRegra=="001",STR0012,STR0013)	//"Conforme "###"Lei 8.666 Art. 23 inciso I e II."###"Regulamento de Licitações e Contratos Art. 6 inciso I, II e III."
			Aviso(STR0014,cMsg,{"OK"},3)	// Atenção
		EndIf
	End

	(cAliasCOD)->(DbCloseArea())
EndIf

RestArea(aAreaAnt)
Return(lRet)
/*{Protheus.doc} GCP017Carga
Efetua carga inicial nas tabelas CO0 e COD

@author Alex Egydio
@since 27/03/2013
@version P11.80
*/
Function GCP017Carga()

Begin Transaction
CO0->(DbSetOrder(1))
If	CO0->( ! DbSeek(xFilial("CO0")+"001") )
	//-- Regras para Licitacoes (Header)
	RecLock("CO0",.T.)
	CO0->CO0_REGRA:="001"
	CO0->CO0_DSCRGR:='NORMAS GERAIS PARA LICITACOES E CONTRATOS 8.666/93'
	MsUnLock()	
	//-- Item
	//-- Obras e Servicos de Engenharia
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0001"
	COD->COD_MODALI:="DL"
	COD->COD_FXINI:=0.01
	COD->COD_FXFIM:=15000
	COD->COD_FXEXC:=30000
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0002"
	COD->COD_MODALI:="CV"
	COD->COD_FXINI:=15000.01
	COD->COD_FXFIM:=150000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0003"
	COD->COD_MODALI:="TP"
	COD->COD_FXINI:=150000.01
	COD->COD_FXFIM:=1500000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0004"
	COD->COD_MODALI:="CC"
	COD->COD_FXINI:=1500000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
	
	//-- Compras e Demais Servicos
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0001"
	COD->COD_MODALI:="DL"
	COD->COD_FXINI:=0.01
	COD->COD_FXFIM=8000
	COD->COD_FXEXC:=16000
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0002"
	COD->COD_MODALI:="CV"
	COD->COD_FXINI:=8000.01
	COD->COD_FXFIM:=80000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0003"
	COD->COD_MODALI:="TP"
	COD->COD_FXINI:=80000.01
	COD->COD_FXFIM:=650000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="001"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0004"
	COD->COD_MODALI:="CC"
	COD->COD_FXINI:=650000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
EndIf	


If	CO0->( ! DbSeek(xFilial("CO0")+"002") )
	//-- Regras para Licitacoes (Header)
	RecLock("CO0",.T.)
	CO0->CO0_REGRA:="002"
	CO0->CO0_DSCRGR:='REGULAMENTO DE LICITACOES E CONTRATOS "SISTEMA S"'
	MsUnLock()
		
	//-- Item
	//-- Obras e Servicos de Engenharia
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0001"
	COD->COD_MODALI:="DL"
	COD->COD_FXINI:=0.01
	COD->COD_FXFIM:=79000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0002"
	COD->COD_MODALI:="CV"
	COD->COD_FXINI:=79000.01
	COD->COD_FXFIM:=1179000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="1"
	COD->COD_ITEM:="0003"
	COD->COD_MODALI:="CC"
	COD->COD_FXINI:=1179000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
		
		
	//-- Compras e Demais Servicos
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0001"
	COD->COD_MODALI:="DL"
	COD->COD_FXINI:=0.01
	COD->COD_FXFIM:=44000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0002"
	COD->COD_MODALI:="CV"
	COD->COD_FXINI:=44000.01
	COD->COD_FXFIM:=395000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="2"
	COD->COD_ITEM:="0003"
	COD->COD_MODALI:="CC"
	COD->COD_FXINI:=395000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
	
	//-- Alienacoes de Bens
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="3"
	COD->COD_ITEM:="0001"
	COD->COD_MODALI:="DL"
	COD->COD_FXINI:=0.01
	COD->COD_FXFIM:=44000
	COD->COD_FXEXC:=0
	MsUnLock()
	
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="3"
	COD->COD_ITEM:="0002"
	COD->COD_MODALI:="CC"
	COD->COD_FXINI:=44000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
		
	RecLock("COD",.T.)
	COD->COD_REGRA:="002"
	COD->COD_ESPECI:="3"
	COD->COD_ITEM:="0003"
	COD->COD_MODALI:="LL"
	COD->COD_FXINI:=44000.01
	COD->COD_FXFIM:=999999999.99
	COD->COD_FXEXC:=0
	MsUnLock()
EndIf
End Transaction
	
Return