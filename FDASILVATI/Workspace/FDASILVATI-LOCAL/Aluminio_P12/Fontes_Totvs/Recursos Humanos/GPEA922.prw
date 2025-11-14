#include 'Protheus.ch'
#Include 'fwmvcdef.ch'
#include 'GPEA922.CH'
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFuncao    	Ё GPEA922    Ё Autor Ё Glaucia M.			  	                Ё Data Ё 17/09/2013 Ё╠╠
╠╠цдддддддддддддеддддддддддддадддддддаддддддддддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescricao 	Ё Fatos Relevantes                                                                  Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   	Ё GPEA922()                                                    	  		            Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       	Ё Menu SIGAGPE e GPEA011                                                            Ё╠╠
╠╠цдддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.               			            Ё╠╠
╠╠цдддддддддддддбддддддддддбддддддддддддддддбдддддддддбддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista     Ё Data     Ё FNC/Requisito  Ё Chamado Ё  Motivo da Alteracao                        Ё╠╠
╠╠цдддддддддддддеддддддддддеддддддддддддддддедддддддддеддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁGlaucia M.   Ё16/09/2013Ё00000024225/2013ЁTHUXM9   Ё Inclusao rotina.                            Ё╠╠
╠╠ЁGlaucia M.   Ё08/10/2013Ё00000026196/2013ЁTHWZX9   Ё Ajuste para nao permitir linha duplicada.   Ё╠╠
╠╠юдддддддддддддаддддддддддаддддддддддддддддадддддддддаддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function GPEA922 ()
	Local oMBrowse
	Local cFiltraRh

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0014)) //Fatos relevantes

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltraRh := CHKRH("GPEA922","SRA","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	oMBrowse:SetLocate()
	GpLegMVC(@oMBrowse)

	oMBrowse:ExecuteFilter(.T.)

	oMBrowse:Activate()

Return

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCriacao do Menu do Browse.                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title OemToAnsi(STR0009)  Action 'PesqBrw'			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina Title OemToAnsi(STR0010)  Action 'VIEWDEF.GPEA922'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina Title OemToAnsi(STR0011)  Action 'VIEWDEF.GPEA922'	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina Title OemToAnsi(STR0012)  Action 'VIEWDEF.GPEA922'	OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ModelDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Modelagem da gravacao.                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁModel em uso.												Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ModelDef()

Local oModel		:= Nil
Local oStruSRA 		:= FWFormStruct( 1, 'SRA')
Local oStruRAE		:= FWFormStruct(1, 'RAE')

oModel     	:= MPFormModel():New('GPEA922')
oStruSRA	:= FWFormStruct(1,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})
oModel:AddFields( 'SRATITLE',				, oStruSRA )
oModel:AddGrid( 'RAEMASTER', 'SRATITLE', oStruRAE,,)

oModel:GetModel( 'RAEMASTER' ):SetDescription(OemToAnsi(STR0014)) //Fatos Relevantes

oModel:SetRelation('RAEMASTER', {{'RAE_FILIAL', 'xFilial("RAE")'}, {'RAE_MAT', 'RA_MAT'}}, RAE->(IndexKey(1)))

oModel:GetModel( "SRATITLE" ):SetOnlyQuery(.T.)

oModel:GetModel('RAEMASTER'):SetUniqueLine({'RAE_FILIAL','RAE_MAT', 'RAE_SEQ','RAE_DATA', 'RAE_COD'})

//Permite grid sem dados
oModel:GetModel('RAEMASTER'):SetOptional(.T.)
oModel:AddRules( 'RAEMASTER','RAE_COD' , 'RAEMASTER', 'RAE_DATA', 1 )
oModel:AddRules( 'RAEMASTER','RAE_DESC' , 'RAEMASTER', 'RAE_COD', 1 )

Return( oModel )
/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ViewDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Interface com o Usuario                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁView em uso.    											Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function ViewDef()
Local oView		:= NIL
Local oModel   := FWLoadModel('GPEA922')
Local oStruSRA	:= FWFormStruct(2, 'SRA')
Local oStruRAE := FWFormStruct(2, 'RAE')

oStruSRA	:= FWFormStruct(2,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_SRA",oStruSRA,"SRATITLE")
oView:AddGrid("VIEW_RAE", oStruRAE, 'RAEMASTER')

oStruSRA:RemoveField("RA_FILIAL")
oStruRAE:RemoveField( 'RAE_MAT' )
oStruSRA:SetNoFolder()

oView:SetOnlyView('VIEW_SRA')
oView:CreateHorizontalBox( 'SUPERIOR', 12 )
oView:CreateHorizontalBox( 'INFERIOR', 88 )

oView:SetOwnerView('VIEW_SRA', 'SUPERIOR')
oView:SetOwnerView('VIEW_RAE', 'INFERIOR')

oView:EnableTitleView('VIEW_SRA', OemToAnsi(STR0013)) // "FuncionАrio"
oView:EnableTitleView('VIEW_RAE', OemToAnsi(STR0014)) // "Fatos Relevantes"

Return oView

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP922FaVl()	ЁAutorЁ  Equipe RH        Ё Data Ё11/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RAE_DATA                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP922FaVl()             									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922 - Campo RAE_DATA                                    Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum                            	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP922FaVl()
Local lRet	:=	.T.
Local dDataFato	:= FwfldGet("RAE_DATA")


If (SRA->RA_ADMISSA > dDataFato	  )
	lRet:= .F.
	Help( ,, 'Help',, OemtoAnsi(STR0015), 1, 0 ) //A data do fato relevante devera ser maior que a data de admissao do funcionario.
ElseIf (dDataFato > dDataBase )
	lRet:= .F.
	Help( ,, 'Help',, OemtoAnsi(STR0016), 1, 0 ) //"A data do fato relevante devera ser anterior ou igual a data sistema."
ElseIf !Empty(SRA->RA_DEMISSA) .AND. dDataFato > SRA->RA_DEMISSA
	lRet:= .F.
	Help( ,, 'Help',, OemtoAnsi(STR0017+"("+DTOC(SRA->RA_DEMISSA)+")"), 1, 0 ) //"A data do fato relevante devera ser anterior ou igual a data demissЦo."
EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP922PosL()	ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGatilho Inicializa campo RAE_SEQ, ao digitar o campo        Ё
Ё          ЁRAE_DATA e RAE_COD, onde remonta as sequencias com mesma    Ё
Ё          Ёdata, ao incluir e/ou alterar RAE_DATA e RAE_COD            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNenhum														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNao se aplica.                   	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP922PosL()
local aArea			:= GetArea()
local oMdl			:= FWModelActive()
Local oGridRAE		:= oMdl:GetModel('RAEMASTER')
Local nLinRAE		:= oGridRAE:nLine
Local nOperation	:= oMdl:GetOperation()
Local dData			:= FwfldGet('RAE_DATA')
Local cCod			:= FwFldGet('RAE_COD')
Local aLines
Local cSeq			:= ''
Local nX			:= 0
Local nCount		:= 0
Local cCount		:= ''
Local nPos			:= 0
Local aS051			:= {}

If len(aS051) == 0
	dbSelectArea( "RCC" )
	dbSetOrder(1)
	MsSeek(xFilial("RCC")+ 'S051')
	While !Eof() .AND. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+'S051'
		If RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+'S051'
			Aadd(aS051,{Substr(RCC->RCC_CONTEU,1,2),0})
		EndIf
		dBSkip()
	EndDo
EndIf

If  (!EMPTY(cCod) .AND. !EMPTY(dData) .AND. (nOperation # MODEL_OPERATION_DELETE) .AND. oGridRAE:GetQtdLine() >= 1)
	aLines		:= FwSaveRows()
	For nX := 1 to oGridRAE:GetQtdLine()
		oGridRAE:GoLine( nX )
		If	(!oGridRAE:IsDeleted() .AND. oGridRAE:GetValue("RAE_DATA", nX) == dData)
			nPos := aScan( aS051, {|X| X[1] == oGridRAE:GetValue("RAE_COD", nX)})
			aS051[nPos][2] := aS051[nPos][2] + 1
			cCount := STRZERO(aS051[nPos][2],2)
		 	If oGridRAE:GetValue("RAE_SEQ", nX) != cCount
				FwFldPut('RAE_SEQ',cCount,nX,oMdl,.F.,.T.)
			EndIf
		EndIf
	Next nX

	cSeq := IIf (EMPTY(oGridRAE:GetValue("RAE_SEQ", nLinRAE)),"01",oGridRAE:GetValue("RAE_SEQ", nLinRAE))
	FwRestRows(aLines)
	oGridRAE:GoLine( nLinRAE )
EndIf

cSeq:= IIf(EMPTY(cSeq),'01',cSeq)

RestArea(aArea)
Return (cSeq)