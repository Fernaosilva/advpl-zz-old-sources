#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'GTPA003.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA003()
Manutenção dos Trechos da Linha

@sample  	GTPA003()

@return  	oBrowse - Manutenção  dos Trechos da Linha

@author	Lucas Brustolin -  Inovação
@since	  	09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Function GTPA003()

Local oBrowse		:= Nil

Private aRotina	:= MenuDef()

oBrowse := FWMBrowse():New()

oBrowse:SetAlias('GI3')
oBrowse:SetDescription(STR0001)	//Trechos e Tarifas 
oBrowse:Activate()

Return ( oBrowse )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample  	ModelDef()

@return  	oModel - Objeto do Model

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
		
Local oModel		:= Nil
Local oStruGI3	:= FWFormStruct( 1,"GI3" )
Local oStruGI4	:= FWFormStruct( 1,"GI4" )
Local oStruGI4B	:= FWFormStruct( 1,"GI4" )

Local aRelacao	:= {}

Local bActive	:= {|oModel| TP03VldAct(oModel)}

oStruGI3:SetProperty('*',MODEL_FIELD_OBRIGAT, .F. )
oStruGI4:SetProperty('*',MODEL_FIELD_OBRIGAT, .F. )

oModel := MPFormModel():New('GTPA003', /*bPreValidacao*/, {|| A03VldMod(oModel)}, /*bCommit*/, /*bCancel*/ )

oModel:AddFields('GI3MASTER',/*cPai*/, oStruGI3)
oModel:AddGrid('GI4DETAIL','GI3MASTER', oStruGI4)
oModel:AddFields('FIELDGI4B','GI4DETAIL', oStruGI4B,/*bPreValidacao*/,/*bPosValidacao*/)

oModel:SetRelation( 'GI4DETAIL', { { 'GI4_FILIAL', 'xFilial( "GI3" )' }, { 'GI4_LINHA', 'GI3_LINHA' }, { 'GI4_SECAO', 'GI3_SECAO' } }, GI4->(IndexKey(1))) 

aAdd(aRelacao, { 'GI4_FILIAL'	, 'xFilial( "GI4" )' })
aAdd(aRelacao, { 'GI4_LINHA'	, 'GI4_LINHA' })
aAdd(aRelacao, { 'GI4_SECAO'	, 'GI4_SECAO' })
aAdd(aRelacao, { 'GI4_LOCORI'	, 'GI4_LOCORI' })
aAdd(aRelacao, { 'GI4_LOCDES'	, 'GI4_LOCDES' })
aAdd(aRelacao, { 'GI4_SENTID'	, 'GI4_SENTID' })

oModel:SetRelation( 'FIELDGI4B', aRelacao , GI4->(IndexKey(1))) 

oModel:SetPrimaryKey({"GI3_FILIAL","GI3_LINHA", "GI3_SECAO"})

oModel:GetModel( 'GI4DETAIL' ):SetMaxLine(999999)

oModel:GetModel("GI4DETAIL"):SetNoInsertLine(!INCLUI)
oModel:GetModel("GI4DETAIL"):SetNoUpdatetLine(!INCLUI)
oModel:GetModel("GI4DETAIL"):SetNoDeleteLine(!INCLUI)
								 
oModel:GetModel('FIELDGI4B'):SetOptional(.T.)

oModel:SetDescription(STR0001)	//"Trechos e Tarifas"
oModel:GetModel('GI3MASTER'):SetDescription(STR0001)	//"Trechos e Tarifas"
oModel:GetModel('GI4DETAIL'):SetDescription(STR0002) //"Trechos da Linha"
oModel:GetModel('FIELDGI4B'):SetDescription(STR0003) //"Tarifas"

oModel:SetVldActivate(bActive)
 
Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface

@sample  	ViewDef()

@return  	oView - Objeto do View

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function ViewDef()

Local oView		:= FWFormView():New()
Local oModel		:= FWLoadModel('GTPA003')
Local oStruGI3	:= FWFormStruct(2,'GI3') 
Local oStruGI4	:= FWFormStruct(2,'GI4',{|cCampo|AllTrim(cCampo) $ "GI4_ITEM,GI4_LOCORI,GI4_NLOCOR,GI4_LOCDES,GI4_NLOCDE"})
Local oStruGI4B	:= FWFormStruct(2,'GI4',{|cCampo|AllTrim(cCampo) $ "GI4_TAR,GI4_TAX,GI4_PED,GI4_SGFACU,GI4_KMPED,GI4_KMTERR,"+;
						"GI4_KMASFA,GI4_KM,GI4_STATUS,GI4_SEQ,GI4_SECLIN,GI4_CCS,GI4_CSC,GI4_SENTID,GI4_MODALI,GI4_TEMPO" })

oStruGI4B:SetProperty("GI4_SENTID" , MVC_VIEW_ORDEM, '01')
oStruGI4B:SetProperty("GI4_STATUS" , MVC_VIEW_ORDEM, '02')
oStruGI4B:SetProperty("GI4_MODALI" , MVC_VIEW_ORDEM, '03')
oStruGI4B:SetProperty("GI4_SECLIN" , MVC_VIEW_ORDEM, '04')
oStruGI4B:SetProperty("GI4_SEQ" 	, MVC_VIEW_ORDEM, '05')
oStruGI4B:SetProperty("GI4_TAR" 	, MVC_VIEW_ORDEM, '06')
oStruGI4B:SetProperty("GI4_TAX" 	, MVC_VIEW_ORDEM, '07')
oStruGI4B:SetProperty("GI4_PED" 	, MVC_VIEW_ORDEM, '08')
oStruGI4B:SetProperty("GI4_SGFACU" , MVC_VIEW_ORDEM, '09')
oStruGI4B:SetProperty("GI4_KMPED" 	, MVC_VIEW_ORDEM, '10')
oStruGI4B:SetProperty("GI4_KMTERR" , MVC_VIEW_ORDEM, '11')
oStruGI4B:SetProperty("GI4_KMASFA" , MVC_VIEW_ORDEM, '12')
oStruGI4B:SetProperty("GI4_KM" 		, MVC_VIEW_ORDEM, '13')
oStruGI4B:SetProperty("GI4_CCS" 	, MVC_VIEW_ORDEM, '14')
oStruGI4B:SetProperty("GI4_CSC" 	, MVC_VIEW_ORDEM, '15')
oStruGI4B:SetProperty("GI4_TEMPO" 	, MVC_VIEW_ORDEM, '16')

oView:SetModel(oModel)

oView:AddField('VIEW_GI3',	oStruGI3,	'GI3MASTER')
oView:AddGrid( 'VIEW_GI4',	oStruGI4,	'GI4DETAIL')
oView:AddField('VIEW_GI4B' ,oStruGI4B,	'FIELDGI4B')

oView:AddIncrementField('VIEW_GI4','GI4_ITEM')

// Criar um box horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 30 )
oView:CreateHorizontalBox( 'INFERIOR', 70 )

// Quebra em 2 "box" vertical para receber algum elemento da view
oView:CreateVerticalBox( 'EMBAIXOESQ', 60, 'INFERIOR' )
oView:CreateVerticalBox( 'EMBAIXODIR', 40, 'INFERIOR' )

oView:CreateHorizontalBox( 'FILTRO', 22, 'EMBAIXOESQ' )
oView:CreateHorizontalBox( 'DETAIL', 78, 'EMBAIXOESQ' )

oView:SetOwnerView('VIEW_GI3','SUPERIOR')
oView:SetOwnerView('VIEW_GI4','DETAIL')
oView:SetOwnerView('VIEW_GI4B','EMBAIXODIR')
oView:AddOtherObject('OTHER_PANEL1', {|oPanel| A03Pesq(oPanel,oView)})
oView:AddUserButton( STR0004, STR0004 , {|oView| A03Linha(oModel:Getvalue( 'GI3MASTER','GI3_LINHA'))} ) // "Seção da Linha"#"Seção da Linha"
oView:SetOwnerView("OTHER_PANEL1",'FILTRO')

oView:SetDescription(STR0001) //"Trechos e Tarifas"

// Define campos que terao Auto Incremento
//oView:AddIncrementField( 'VIEW_GI4', 'GI4_ITEM' )

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_GI3',STR0012)//"Manutenção dos Trechos"
oView:EnableTitleView('VIEW_GI4',STR0002)//"Trechos da Linha"
oView:EnableTitleView('VIEW_GI4B',STR0003)//"Tarifas"
oView:EnableTitleView('OTHER_PANEL1',STR0005)	//"Filtro"
	
Return ( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} A03Linha()
Monta tela para visualização dos trechos da linha.

@sample  	A03Linha()

@author	Enaldo Cardoso -  Inovação
@since		05/03/2015
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function A03Linha(cLinha)

Local cAliasG5I	:= GetNextAlias()
Local aDados  	:= {}
Local aInteface := FWGetDialogSize( oMainWnd )
Local oBrowse	:= Nil
Local oDlg		:= Nil
Local oCancelar	:= Nil

	BeginSql  Alias cAliasG5I
	
	 SELECT G5I_ITEM ITEM,G5I_LOCALI LOCALI,G5I_STATUS STATUS
	     	FROM %Table:G5I% G5I 
	     	WHERE G5I.G5I_CODLIN =  %Exp:cLinha% 
	     							AND G5I.%NotDel%
	EndSql
	
	While (cAliasG5I)->(!Eof())
		
			Aadd(aDados,{	(cAliasG5I)->ITEM	,;
							(cAliasG5I)->LOCALI	,;
							Posicione("GI1",1,xFilial("GI1")+(cAliasG5I)->LOCALI,"GI1_DESCRI") })		
			(cAliasG5I)->(DbSkip())
	EndDo

	Define MsDialog oDlg Title STR0004 From aInteface[1],aInteface[2] To aInteface[3],aInteface[4] Pixel	//'Seção da Linha'
		
		Define FwFormBrowse oBrowse Data Array Array aDados Line Begin 1 Of oDlg
			
			ADD COLUMN oColumns DATA &("{ || aDados[oBrowse:At()][1] }") TITLE RetTitle('G5I_ITEM')		SIZE TamSX3('G5I_ITEM')[1]		OF oBrowse
			ADD COLUMN oColumns DATA &("{ || aDados[oBrowse:At()][2] }") TITLE RetTitle('G5I_CODIGO')	SIZE TamSX3('G5I_CODIGO')[1]	OF oBrowse
			ADD COLUMN oColumns DATA &("{ || aDados[oBrowse:At()][3] }") TITLE RetTitle('G5I_DESLOC') 	SIZE TamSX3('G5I_DESLOC')[1] 	OF oBrowse
						
			ADD Button oCancelar Title STR0006 Action { || oDlg:End()} Of oBrowse // 'Sair'
			
		Activate FwFormBrowse oBrowse		
	
	Activate MSDIALOG oDlg Centered


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A03Pesq()
Função que faz a busca das localidades informadas

@sample  	A03Pesq()

@return  	Nil

@author	Enaldo Cardoso Junior -  Inovação
@since		26/02/2015
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function A03Pesq(oPanel,oView)

Local oMdlFull  := oView:GetModel()
Local oButton	  := Nil
Local oFonte	  := Nil
Local cOrigem	  := Space(6)
Local cDestino  := Space(6)
Local cDescOri  := Space(50)
Local cDescDest := Space(50)

DEFINE FONT oFonte NAME "Arial" BOLD

@ 017,005 Say STR0007 SIZE 50, 10 Of oPanel Pixel FONT oFonte	//"Origem:"
@ 015,035 MsGet cOrigem  SIZE 50, 10 Of oPanel F3 "GI1" VALID A03GetDesOri(cOrigem,@cDescOri) PIXEL WHEN .T.
@ 015,086 MsGet cDescOri SIZE 180, 10 Of oPanel PIXEL WHEN .F.

@ 032,005 Say STR0008 SIZE 50, 10 Of oPanel Pixel FONT oFonte	//"Destino:"
@ 030,035 MsGet cDestino  SIZE 50, 10 Of oPanel F3 "GI1" VALID A03GetDesDe(cDestino,@cDescDest) PIXEL WHEN .T.
@ 030,086 MsGet cDescDest SIZE 180, 10 Of oPanel PIXEL WHEN .F.

@ 015,270 Button oButton Prompt STR0009 Of oPanel Size 060, 012 Pixel	//"Pesquisar"
oButton:bAction := { || A03ExecPesq(oMdlFull,M->cOrigem,M->cDestino,oView) }

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A03GetDesOri()
Busca o nome da localidade origem.

@sample  	A03GetDesOri()

@return  	cDescOri

@author	Enaldo Cardoso Junior -  Inovação
@since		26/02/2015
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function A03GetDesOri(cLocalidade,cDescOri)

	cDescOri  := Rtrim(Posicione("GI1",1,xFilial("GI1")+cLocalidade,"GI1_DESCRI"))

Return cDescOri

//-------------------------------------------------------------------
/*/{Protheus.doc} A03GetDesDe()
Busca o nome da localidade destino.

@sample  	A03GetDesDe()

@return  	cDescDest

@author	Enaldo Cardoso Junior -  Inovação
@since		26/02/2015
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function A03GetDesDe(cLocalidade,cDescDest)

	cDescDest := Rtrim(Posicione("GI1",1,xFilial("GI1")+cLocalidade,"GI1_DESCRI"))

Return cDescDest

//-------------------------------------------------------------------
/*/{Protheus.doc} A03ExecPesq()
Executa busca e posiciona na grid de acordo com os
parametros informados.

@sample  	A03ExecPesq()

@return  	Nil

@author	Enaldo Cardoso Junior -  Inovação
@since		26/02/2015
@version 	P12
/*/
//-------------------------------------------------------------------

Static Function A03ExecPesq(oMdlFull,cOrigem,cDestino,oView)

Local oModel := oMdlFull:GetModel("GI4DETAIL")
Local nX	   := 0
Local nLinha  := 0

If oModel:SeekLine({{ "GI4_LOCORI", cOrigem }, { "GI4_LOCDES", cDestino }})
	oView:Refresh("VIEW_GI4")
Else
	Help( ,, 'Help',"GTPA003", STR0010, 1, 0 )	//"O Trecho informado não existe."
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu

@sample  	MenuDef()

@return  	aRotina -  Retorna as opções do Menu

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0011 ACTION 'VIEWDEF.GTPA003'	OPERATION 2 ACCESS 0 	//Visualizar
ADD OPTION aRotina TITLE STR0012 ACTION 'VIEWDEF.GTPA003' 	OPERATION 4 ACCESS 0  	//"Manutenção dos Trechos"
ADD OPTION aRotina TITLE STR0013 ACTION 'VIEWDEF.GTPA003A' OPERATION 4 ACCESS 0  	//Perfil de Alocação

Return ( aRotina )

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A03VldMod(oModel)
Validação do Modelo de dados. Impede a exclusão da localidade se a 
mesma estiver amarrada a linha. 
@sample	A03VldMod(oModel)
 
@param		oModel  Modelo de Dados
@return	lRet  Retorna a validação do Modelo
 
@author	Enaldo Cardoso -  Inovação
@since		20/02/2015
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function A03VldMod(oModel)

Local nOperation	:= oModel:GetOperation()
Local aArea		:= GetArea()
Local lRet			:= .T.

// Valida Alteração
If nOperation == MODEL_OPERATION_UPDATE
	oModel:SetValue('GI3MASTER','GI3_DTALT',DDATABASE)	
EndIf

RestArea(aArea)

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TP003MdlAct
Validação de ativação do Model. 

@sample	TP003MdlAct(oModel)
 
@param		oModel  Modelo de Dados
@return		lRet  	Retorna a validação do Modelo
 
@author		Cristiane Nishizaka
@since		07/07/2015
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TP03VldAct(oModel)

Local aArea     := GetArea()                             
Local aAreaGI2  := GI2->(GetArea())
Local nOper 	:= oModel:GetOperation()
Local cLinha	:= ""
Local lRet		:= .T.

//Valida se quem está tentando alterar o registro é alguma alteração no cadastro de linhas
If !IsInCallStack("GTPA002")
	If nOper == MODEL_OPERATION_UPDATE
		cLinha := GI3->GI3_LINHA
		
		If !Empty(cLinha)
		
			DbSelectArea("GI2")
			GI2->(DbSetOrder(1)) //GI2_FILIAL+GI2_COD
			
			//Se a linha estiver inativa, não ativa o model
			If GI2->(DbSeek(xFilial("GI2")+AllTrim(cLinha)))
				If GI2->GI2_MSBLQL == "1"
					Help( ,, 'Help',"GTPA003", STR0014+cLinha+STR0015, 1, 0 ) //"Não é possível realizar a manutenção dos trechos da linha inativa " //". Visualize os trechos ou altere o status da linha para possibilitar a manutenção."
					lRet :=  .F.
				EndIf
			EndIf
			
		EndIf
		
	EndIf
EndIf

RestArea(aAreaGI2) 
RestArea(aArea)


Return lRet
