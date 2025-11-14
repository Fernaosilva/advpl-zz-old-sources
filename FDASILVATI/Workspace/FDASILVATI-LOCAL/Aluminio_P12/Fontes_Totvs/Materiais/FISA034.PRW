#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISA034.CH"
#INCLUDE 'FWMVCDEF.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  FISA034  ³ Autor ³ Luccas Curcio             ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Créditos Fiscais - SPED Fiscal                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Programa responsável por controlar os registros de          ³±±
±±³          ³ recebimento e utilização de créditos fiscais.			  ³±±
±±³			 ³ Programa desenvolvido na estrutura MVC.		      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FISA034

Local aCoors	:=	FWGetDialogSize( oMainWnd )
Local oPanelUp, oFWLayer, oPanelDown, oBrowseUp, oBrowseDown, oRelacCE6
Private oDlgPrinc

DEFINE MSDIALOG oDlgPrinc TITLE STR0001 FROM aCoors[1], aCoors[2] TO aCoors[3], aCoors[4] PIXEL

oFWLayer	:=	FWLayer():New()
oFWLayer:Init(oDlgPrinc, .F., .T.)

oFWLayer:AddLine('UP', 70, .F.)
oFWLayer:AddCollumn('ALLUP', 100, .T., 'UP')
oPanelUp	:=	oFWLayer:GetColPanel('ALLUP', 'UP')

oFWLayer:AddLine('DOWN', 30, .F.)
oFWLayer:AddCollumn('ALLDOWN', 100, .T., 'DOWN')
oPanelDown	:=	oFWLayer:GetColPanel('ALLDOWN', 'DOWN')

oBrowseUp	:=	FWMBrowse():New()
oBrowseUp:SetOwner(oPanelUp)
oBrowseUp:SetDescription(STR0001)//"Controle de Créditos Fiscais"
oBrowseUp:SetAlias("CE5")
oBrowseUp:SetMenuDef("FISA034")
oBrowseUp:DisableDetails()
oBrowseUp:SetProfileID( '1' )
oBrowseUp:ForceQuitButton()
oBrowseUp:Activate()

oBrowseDown	:=	FWMBrowse():New()
oBrowseDown:SetOwner(oPanelDown)
oBrowseDown:SetDescription(STR0007)//"Saldo de Créditos Fiscais"
oBrowseDown:SetMenuDef('')
oBrowseDown:DisableDetails()
oBrowseDown:SetAlias("CE6")
oBrowseDown:SetProfileID( '2' )
oBrowseDown:Activate()

oRelacCE6	:=	FWBrwRelation():New()
oRelacCE6:AddRelation (oBrowseUp, oBrowseDown, { {"CE6_FILIAL","CE5_FILIAL"} , {"CE6_CODLAN","CE5_CODLAN"}, {"CE6_PERIOD","CE5_PERIOD"} } )
oRelacCE6:Activate()

Activate MsDialog oDlgPrinc Center

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  MenuDef  ³ Autor ³ Luccas Curcio             ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o menu com as opções da rotina                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Desenvolvido na estrutura MVC                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³FWMVCMenu (Programa) -> Menu com as opções básicas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()

Return FWMVCMenu ("FISA034")

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ModelDef ³ Autor ³ Luccas Curcio             ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define o Modelo da Rotina (oModel)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Desenvolvido na estrutura MVC                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oModel -> Objeto que contém as funcionalidades da rotina    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ModelDef()

Local oStruCE5 	:=	FWFormStruct (1, "CE5")
Local oModel
Local cQryCE6	:=	"CE6"

oModel	:=	MPFormModel():New('CE5MODEL', ,{ |oModel| ValidForm(oModel,@cQryCE6) }  ,{ |oModel| GravaForm(oModel,cQryCE6) } )

oModel:AddFields('CE5MODEL',,oStruCE5)
oModel:SetDescription(STR0001) //"Controle de Créditos Fiscais"
oModel:GetModel('CE5MODEL'):SetDescription(STR0001) //"Controle de Créditos Fiscais"
oModel:SetPrimaryKey( { "CE5_CODIGO" } )
                                                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
//³Define que os campos podem ser editados apenas em uma operação de inclusão       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
oStruCE5:SetProperty( 'CE5_CODIGO' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
oStruCE5:SetProperty( 'CE5_CODLAN' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
oStruCE5:SetProperty( 'CE5_DATA' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
oStruCE5:SetProperty( 'CE5_TPMOV' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
oStruCE5:SetProperty( 'CE5_CODUTI' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
oStruCE5:SetProperty( 'CE5_CODCDH' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
              
Return oModel                                        

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ViewDef  ³ Autor ³ Luccas Curcio             ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define a visualização de telas da rotina                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Desenvolvido na estrutura MVC                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oView -> Objeto responsável pela exibição dos dados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ViewDef()

Local oModel	:=	FWLoadModel ("FISA034")
Local oStruCE5	:=	FWFormStruct (2, "CE5")
Local oView

oView	:=	FWFormView():New()

oView:SetModel(oModel)
oView:AddField("View_CE5",oStruCE5,"CE5MODEL")
oView:CreateHorizontalBox("TELA",100)
oView:SetOwnerView("View_CE5","TELA")

Return oView

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ValidForm  ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida as informações contidas no formulário                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao responsável por validar o conteúdo do formulário.    ³±±
±±³          ³ Os dados são obtidos através do objeto que contém as       ³±±
±±³          ³ funcionalidades.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> Indica se o formulário é válido (.T) ou não (.F.)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oModel -> Objeto que contém as funcionalidades da rotina    ³±±
±±³          ³cQryCE6 -> Alias que contém o conteúdo da query CE6         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidForm(oModel,cQryCE6)

Local lRet		:=	.T.

Local nOperation:=	oModel:GetOperation()

Local cIndex	:=	""
Local cQuery	:=	""
Local cPeriodo	:=	""
Local nValorAlt	:=	0
Local aVldModel	:=	{oModel:GetValue ('CE5MODEL','CE5_TPMOV' ),;
					 oModel:GetValue ('CE5MODEL','CE5_CODLAN'),;
					 oModel:GetValue ('CE5MODEL','CE5_DATA'  ),;
			 		 oModel:GetValue ('CE5MODEL','CE5_VALOR' )}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
//³Reseta variável que recebe a query da tabela CE6 para próximos processamentos    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
cQryCE6	:=	"CE6"
                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
//³Converte a data para formato período    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
cPeriodo	:=	Substr(DTOS(aVldModel[3]),1,6)

DbSelectArea(cQryCE6)
#IFDEF TOP
	If TcSrvType()<>"AS/400"
		cQryCE6 := GetNextAlias()
		
		BeginSql alias cQryCE6
			SELECT 	* 
			FROM 	%table:CE6% CE6
			WHERE   CE6.CE6_FILIAL	= %xfilial:CE5%		AND
					CE6.CE6_CODLAN	= %Exp:aVldModel[2]%AND
					CE6.%notDel%
			ORDER BY CE6_PERIOD DESC
		EndSql
	Else
#ENDIF
	cIndex  :=  CriaTrab (NIL,.F.)
	cQuery  :=  "CE6_FILIAL='"+xFilial("CE5")+"' AND CE6_CODLAN=='"+aVldModel[2]+"' AND CE6.D_E_L_E_T_  = ' '"
    IndRegua (cQryCE6, cIndex, CE6->(IndexKey ()),, cQuery)
    nIndex  :=  RetIndex(cQryCE6)
    
    #IFNDEF TOP
		DbSetIndex (cIndex+OrdBagExt ())
	#ENDIF
	
	DbSelectArea (cQryCE6)
	DbSetOrder (nIndex+1)
#IFDEF TOP
	Endif
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono no saldo do último período calculado (o ORDER BY foi invertido, por isso utiliza-se DbGoTop()) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
(cQryCE6)->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se já existe saldo em período posteior à operação que está sendo feita ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If (cQryCE6)->CE6_PERIOD > cPeriodo 
	Help(,,"A034POST",,STR0002,1,0)//"Já existe saldo para um período posterior utilizando este código de ajuste!"
	lRet	:= 	.F.
Endif

If nOperation == 3 //Inclusão 
	DbSelectArea ("CE5")
	CE5->(DbSetOrder (1))
	If CE5->(DbSeek(xFilial("CE5")+oModel:GetValue ('CE5MODEL','CE5_CODIGO')+oModel:GetValue ('CE5MODEL','CE5_CODLAN')+oModel:GetValue ('CE5MODEL','CE5_TPMOV' )))
		Help("",1,"Help","Help",STR0008,1,0) //"Controle de Créditos já cadastrado"
		lRet := .F.
	EndIf
	
	//Alteração para não permitir que seja gravado um registro do tipo = "Utilização do Credito" sem ter a tabela (CE6) cadastrada, para verificar se tem credito disponivel ou não.
	If (cQryCE6)->(Eof()) .And. aVldModel[1] == "U"
		Help(,,"A034REFC",,STR0003,1,0)//"Não existe crédito referente a este código de ajuste!" 
		lRet	:= 	.F.		 
	EndIF
EndIf

If lRet

	While !(cQryCE6)->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se não contiver erro no período atual, não é necessário varrer cQryCE6 inteiro. ³
		//³Os registros serão utilizados para verificação de saldo na função de gravação   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		If cPeriodo < (cQryCE6)->CE6_PERIOD
			Exit
		Endif
	
		If nOperation == 3 //Inclusão

		
			If aVldModel[1] == "U"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe crédito referente ao código para que possa utilizar          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				If cPeriodo == (cQryCE6)->CE6_PERIOD
					If (cQryCE6)->CE6_SALDO <= 0
						Help(,,"A034REFC",,STR0003,1,0)//"Não existe crédito referente a este código de ajuste!" 
						lRet	:= 	.F.
						Exit 
					Elseif (cQryCE6)->CE6_SALDO - aVldModel[4] < 0 
						Help(,,"A034SUFC",,STR0005,1,0) //"Não existe crédito suficiente para esta operação!"
						lRet	:=	.F.
						Exit
					Endif
				Endif
			Endif
		
		Elseif nOperation == 5 //Exclusão
			If aVldModel[1] == "R" 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se já utilizou crédito com referência ao Código de Ajuste informado    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				If (cQryCE6)->CE6_TOTUTI > 0
					Help(,,"A034NEXC",,STR0004,1,0)//"Já se utilizou de crédito referente a este código de ajuste! Não será excluído."
					lRet	:=	.F.
					Exit
				Endif
			Endif
		
		Elseif nOperation == 4 //Alteração
			nValorAlt	:= CE5->CE5_VALOR - aVldModel[4]
			If aVldModel[1] == "U" .And. nValorAlt < 0 .And. (cQryCE6)->CE6_SALDO + nValorAlt < 0
				lRet	:=	.F.
				Exit
			Elseif aVldModel[1] == "R" .And. nValorAlt > 0 .And. (cQryCE6)->CE6_SALDO - nValorAlt < 0
				lRet	:=	.F.
				Exit
			Endif
			If !lRet
				Help(,,"A034ANEG",,STR0006,1,0) //"Após essa alteração, o saldo do período ficará negativo! Não será alterado."
			Endif			
		Endif
		
		(cQryCE6)->(DbSkip())
	End
Endif
		 
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  GravaForm  ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as informações contidas no formulário                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao responsável por gravar o conteúdo do formulário.     ³±±
±±³          ³ Os dados são obtidos através do objeto que contém as       ³±±
±±³          ³ funcionalidades.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> Indica se a gravaçãofoi feita (.T) ou não (.F.)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oModel -> Objeto que contém as funcionalidades da rotina    ³±±
±±³          ³cQryCE6 -> Alias que contém o conteúdo da query CE6         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaForm(oModel,cQryCE6)

Local lRet		:=	.T.
Local nOperation:=	oModel:GetOperation()
Local nSaldoAnt	:=	0
Local aModel	:=	{}
Local dData		:=	oModel:GetValue ('CE5MODEL','CE5_DATA'  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
//³Converte a data para formato período e atribui o conteúdo ao campo CE5_PERIOD    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
If nOperation == 3
	oModel:SetValue('CE5MODEL','CE5_PERIOD',Substr(DTOS(dData),1,6))
Endif

aModel	:=	{oModel:GetValue ('CE5MODEL','CE5_TPMOV' ),;
			 oModel:GetValue ('CE5MODEL','CE5_CODLAN'),;
			 oModel:GetValue ('CE5MODEL','CE5_PERIOD'),;
			 oModel:GetValue ('CE5MODEL','CE5_VALOR' ),;
			 oModel:GetValue ('CE5MODEL','CE5_CODIGO'),;
			 oModel:GetValue ('CE5MODEL','CE5_TRANSF')}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono no saldo do último período calculado (o ORDER BY foi invertido, por isso utiliza-se DbGoTop()) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cQryCE6)->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atribui último valor de Saldo à variável nSaldoAnt ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim((cQryCE6)->CE6_PERIOD) <> ''
	nSaldoAnt	:=	(cQryCE6)->CE6_SALDO
Endif

If nOperation == 3 //Inclusão                                   
	IncSaldo(aModel,nSaldoAnt)
Elseif nOperation == 5 //Exclusão                         
	ExcSaldo(aModel)
Elseif nOperation == 4 //Alteração
	AltSaldo(aModel)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
//³Efetua gravação/exclusão do registro CE5 e fecha o Alias da query CE6   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
FWFormCommit( oModel )
(cQryCE6)->(DbCloseArea())
                                     
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  AltSaldo   ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza tabela de Saldo através de uma alteração           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Função responsável por atualizar os registros contidos na   ³±±
±±³          ³ tabela de Saldo de Créditos (CE6) através de uma alteração ³±±
±±³          ³ no Controle (CE5)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil													      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aModel -> Array com o conteúdo dos campos necessários       ³±±
±±³          ³													          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AltSaldo(aModel)

Local nValorAlt	:=	0
Local nTotTran	:=	0
Local nTotCred	:=	0
Local nTotUtil	:=	0
Local nSaldo	:=	0

If aModel[1] == "R" //³Recebimento de Crédito 
	
	If CE5->(DbSeek(xFilial("CE5")+aModel[5]+aModel[2]+aModel[1]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
		//³nValorAlt recebe a diferença entre o valor antigo e o alterado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
		nValorAlt	:=	CE5->CE5_VALOR - aModel[4]
		
		If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
			//³Calcula a diferença do Saldo e Total de Crédito atual  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù	
			nTotCred	:=	CE6->CE6_TOTCRE - nValorAlt	
			nSaldo		:=	CE6->CE6_SALDO - nValorAlt
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
			//³Se transferencia, calcula a diferença do valor de transferencia ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
			If CE5->CE5_TRANSF == "1"
				nTotTran	:=	CE6->CE6_TOTTRA - nValorAlt
	   		Endif
			
			Begin Transaction
				RecLock("CE6",.F.)
				CE6->CE6_TOTCRE	:=	nTotCred
				CE6->CE6_SALDO	:=	nSaldo
				CE6->CE6_TOTTRA	:=	nTotTran
				CE6->(FKCommit())
				MsUnLock()
			End Transaction
		Endif
	Endif

Else //³Utilização de Crédito

	If CE5->(DbSeek(xFilial("CE5")+aModel[5]+aModel[2]+aModel[1]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
		//³nValorAlt recebe a diferença entre o valor antigo e o alterado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
		nValorAlt	:=	CE5->CE5_VALOR - aModel[4]
		
		If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
			//³Calcula a diferença do Saldo e Total Utilizado atual   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù	
			nTotUtil	:=	CE6->CE6_TOTUTI - nValorAlt
			nSaldo		:=	CE6->CE6_SALDO + nValorAlt
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
			//³Se transferencia, calcula a diferença do valor de transferencia ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
			If CE5->CE5_TRANSF == "1"
				nTotTran	:=	CE6->CE6_TOTTRA + nValorAlt
	   		Endif
	   		
	   		Begin Transaction
				RecLock("CE6",.F.)
				CE6->CE6_TOTUTI	:=	nTotUtil
				CE6->CE6_SALDO	:=	nSaldo
				CE6->CE6_TOTTRA	:=	nTotTran
				CE6->(FKCommit())
				MsUnLock()
			End Transaction
		Endif				
	Endif	
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ExcSaldo   ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza tabela de Saldo através de uma exclusão            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Função responsável por atualizar os registros contidos na   ³±±
±±³          ³ tabela de Saldo de Créditos (CE6) através de uma exclusão  ³±±
±±³          ³ no Controle (CE5)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil													      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aModel -> Array com o conteúdo dos campos necessários       ³±±
±±³          ³													          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ExcSaldo(aModel)

Local nSaldo	:=	0
Local nTotCred	:=	0
Local nTotUtil	:=	0
Local nTotTran	:=	0

If aModel[1] == "R" //³Recebimento de Crédito

	nTotCred	:=	aModel[4]
	nSaldo		:=	aModel[4]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o recebimento do crédito foi através de Transferência³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CE5->CE5_TRANSF == "1"
		nTotTran	:=	aModel[4]
	Endif
	
	DbSelectArea("CE6")
	If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
		Begin Transaction
			RecLock("CE6",.F.)
			CE6->CE6_TOTCRE	-=	nTotCred
			CE6->CE6_SALDO	-=	nSaldo
			CE6->CE6_TOTTRA	-=	nTotTran
			CE6->(FKCommit())
			MsUnLock()
		End Transaction					
	Endif
		
Else //³Utilização de Crédito
	
   nTotUtil	:=	aModel[4]
	nSaldo		:=	aModel[4]
			
	DbSelectArea("CE6")
	If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
		Begin Transaction
			RecLock("CE6",.F.)
			CE6->CE6_TOTUTI	-=	nTotUtil
			CE6->CE6_SALDO	+=	nSaldo
			CE6->(FKCommit())
			MsUnLock()
		End Transaction
	Endif
Endif

// Se após a exclusao a linha de saldo não possuir valores de debitos e creditos
// significa que todas as movimentacoes (CE5) foram excluidas. Desta forma tambem
// excluo o saldo para que nao fique um registro "fantasma" de saldo, que impediria
// a exclusao de outros lancamentos.
DbSelectArea("CE6")
If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))	
	If CE6->CE6_TOTUTI == 0 .And. CE6->CE6_TOTCRE == 0   
		Begin Transaction
			RecLock("CE6",.F.)
			DbDelete()
			MsUnLock()
		End Transaction
	EndIf	
Endif

("CE6")->(DbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  IncSaldo   ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza tabela de Saldo através de uma inclusão            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Função responsável por atualizar os registros contidos na   ³±±
±±³          ³ tabela de Saldo de Créditos (CE6) através de uma inclusão  ³±±
±±³          ³ no Controle (CE5)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil													      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aModel -> Array com o conteúdo dos campos necessários       ³±±
±±³          ³nSaldoAnt -> Variável com o valor do último saldo válido    ³±±
±±³			 ³			   calculado para o período						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IncSaldo(aModel,nSaldoAnt)

Local nSaldo	:=	0
Local nTotCred	:=	0
Local nTotUtil	:=	0
Local nTotTran	:=	0

If aModel[1] == "R" //³Recebimento de Crédito

	nTotCred	:=	aModel[4]
	nSaldo		:=	aModel[4]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o recebimento do crédito foi através de Transferência³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aModel[6] == "1"
		nTotTran	:=	aModel[4]
		nTotCred	:=	0
	Endif
		
	DbSelectArea("CE6")
	If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
		Begin Transaction
			RecLock("CE6",.F.)
			CE6->CE6_TOTCRE	+=	nTotCred
			CE6->CE6_SALDO	+=	nSaldo
			CE6->CE6_TOTTRA	+=	nTotTran
			CE6->(FKCommit())
			MsUnlock()
		End Transaction
	Else
		Begin Transaction
			RecLock("CE6",.T.)
			CE6->CE6_FILIAL	:=	xFilial("CE5")
			CE6->CE6_PERIOD	:=	aModel[3]
			CE6->CE6_CODLAN	:=	aModel[2]
			CE6->CE6_TOTCRE	:=	nTotCred
			CE6->CE6_TOTUTI	:=	nTotUtil
			CE6->CE6_SALDO	:=	nSaldoAnt + nSaldo
			CE6->CE6_TOTTRA	:=	nTotTran
			CE6->(FKCommit())
			MsUnlock()
		End Transaction
	Endif
	
Else //³Utilização de Crédito

	nTotUtil	:=	aModel[4]
	nSaldo		:=	aModel[4]	
				
	DbSelectArea("CE6")
	If CE6->(DbSeek(xFilial("CE6")+aModel[2]+aModel[3]))
		Begin Transaction
			RecLock("CE6",.F.)
			CE6->CE6_TOTUTI	+=	nTotUtil
			CE6->CE6_SALDO	-=	nSaldo
			CE6->(FKCommit())
			MsUnlock()
		End Transaction
	Else
		Begin Transaction
			RecLock("CE6",.T.)
			CE6->CE6_FILIAL	:=	xFilial("CE5")
			CE6->CE6_PERIOD	:=	aModel[3]
			CE6->CE6_CODLAN	:=	aModel[2]
			CE6->CE6_TOTCRE	:=	nTotCred
			CE6->CE6_TOTUTI	:=	nTotUtil
			CE6->CE6_SALDO	:=	nSaldoAnt - nSaldo
			CE6->(FKCommit())
			MsUnlock()
		End Transaction
	Endif
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  UFCodLan   ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica a UF do Código de Lançamento a ser gravado         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Função responsável verificar a UF do Código de Lançamento   ³±±
±±³          ³ que foi incluído na Apuração de ICMS. Também verifica se   ³±±
±±³          ³ existe registro para o mesmo código no período. Se houver, ³±±
±±³			 ³ não efetua a gravação									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil													      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aLancApur -> Array contendo as informações do lançamento na ³±±
±±³			 ³ 			  apuração de icms.                               ³±±
±±³          ³dData -> Variável que contém a data do processamento        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function UFCodLan (aLancApur,dData)

Local lOk		:=	.F.

Local cPeriodo	:=	Substr(DTOS(dData),1,6)

DbSelectArea("CE5")
DbSetOrder(3)

If !dbSeek(xFilial("CE5")+aLancApur[7]+cPeriodo)
	If Substr(aLancApur[7],1,2) == "GO"
		lOk := VldCodLan(aLancApur)
	Endif
Endif
	 
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  VldCodLan   ³ Autor ³Luccas Curcio            ³ 22.08.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida e converte o Código de Lançamento para gravação no   ³±±
±±³			  Controle de Créditos Fiscais						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³  Valida o código trazido da Apuração de ICMS, verifica      ±±
±±º          ³  se enquadra o Controle de Crédito e verifica se o código   ±±
±±º			 ³  corresponde a recebimento ou utilização de crédito.        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> Informa se é válido (.T.) ou não (.F.)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aLancApur -> Array contendo as informações do lançamento na ³±±
±±³			 ³ 			  apuração de icms.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldCodLan(aLancApur)

Local aCampos	:=	{}

Local lRet		:=	.T.		
Local lCampsCDO	:=	CDO->(FieldPos("CDO_CODUTI")) > 0 .And. CDO->(FieldPos("CDO_CODCRE")) > 0

Local cCodLan	:=	Alltrim(aLancApur[7])
Local cCodUtil	:=	""
Local cCodCred	:=	""

DbSelectArea("CDO")
If DbSeek(xFilial("CDO")+aLancApur[7])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o código é usado para recebimento de crédito ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CDO->CDO_UTILI == "2" // Outros Créditos
		aAdd(aCampos,{"CE5_FILIAL"	,xFilial("CDH")		})
		aAdd(aCampos,{"CE5_CODIGO"	,GetSXENum("CE5")	})
		aAdd(aCampos,{"CE5_CODLAN"	,cCodLan			})
		aAdd(aCampos,{"CE5_VALOR"	,aLancApur[4]		})
		aAdd(aCampos,{"CE5_DATA"	,dDataBase			})
		aAdd(aCampos,{"CE5_TPMOV"	,"R"				})
		
		If !AutoCred("CE5",aCampos)
			lRet	:=	.F.
		Endif
	Else
		If lCampsCDO
			If !Empty(CDO->CDO_CODUTI) .And. !Empty(CDO->CDO_CODCRE)
		
				cCodUtil	:=	CDO->CDO_CODUTI
				cCodCred	:=	CDO->CDO_CODCRE
			
				aAdd(aCampos,{"CE5_FILIAL"	,xFilial("CDH")		})
				aAdd(aCampos,{"CE5_CODIGO"	,GetSXENum("CE5")	})
				aAdd(aCampos,{"CE5_CODLAN"	,cCodCred			})
				aAdd(aCampos,{"CE5_VALOR"	,aLancApur[4]		})
				aAdd(aCampos,{"CE5_DATA"	,dDataBase			})
				aAdd(aCampos,{"CE5_TPMOV"	,"U"				})
				aAdd(aCampos,{"CE5_CODCDH"	,cCodLan			})
				aAdd(aCampos,{"CE5_CODUTI"	,cCodUtil			})
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Lançamentos automáticos (10 posições) sempre são de transferência de crédito		    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(cCodLan) == 10
					aAdd(aCampos,{"CE5_TRANSF"	,"1"})
				Endif
			
				If !AutoCred("CE5",aCampos)
					lRet	:=	.F.
				Endif
			Endif
		Endif
	Endif
Endif	

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  AutoCred   ³ Autor ³Luccas Curcio            ³ 22.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina Automática de gravação do modelo pré-definido        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Rotina automática - Valida as informações trazidas da       º±±
±±º          ³Apuração para executar a rotina FISA034 e gravar os registros±±
±±º			 ³de recebimento e utilização de crédito automaticamente      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil													      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aCampos -> Array contendo os campos e informações que serão ³±±
±±³			 ³			validados e posteriormente gravados               ³±±
±±³          ³cAlias -> Variável que contém o Alias da tabela para        ³±±
±±³			 ³			gravação do modelo de dados  			          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AutoCred(cAlias,aCampos)

Local oModel, oAux, oStruCE5

Local nI		:= 0
Local nPos		:= 0

Local lRet		:= .T.

Local aAux		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre a tabela CE5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAlias )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega e ativa o modelo original do programa FISA034 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel	:=	FWLoadModel("FISA034")
oModel:SetOperation(3)
oModel:Activate()

oAux		:=	oModel:GetModel("CE5MODEL")
oStruCE5	:=	oAux:GetStruct()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atribui os campos da tabela CE5 ao array aAux para validar a existência dos campos do array aCampos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAux	:=	oStruCE5:GetFields()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os campos do array aCampos existem na tabela    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
For nI := 1 To Len(aCampos)
	If (nPos := aScan(aAux,{|x| Alltrim(x[3]) == Alltrim(aCampos[nI,1]) } ) ) > 0
		If !(lAux := oModel:SetValue("CE5MODEL", aCampos[nI,1], aCampos[nI,2] ) )
			lRet := .F.
			Exit
		Endif
	Endif
Next
                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida as informações trazidas da Apuração. Se estiver tudo certo, processa  ³ 
//³ o Modelo original e executa a rotina de Controle de Créditos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If lRet
	If (lRet := oModel:VldData() )
		oModel:CommitData()
	Endif
Endif

oModel:DeActivate()

Return lRet

