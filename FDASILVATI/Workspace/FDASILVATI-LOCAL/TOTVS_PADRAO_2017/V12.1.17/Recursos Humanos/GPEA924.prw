#include 'Protheus.ch'
#Include 'fwmvcdef.ch'
#include 'GPEA924.CH'
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFuncao    	Ё GPEA924    Ё Autor Ё Glaucia M.			  	                Ё Data Ё 18/09/2013 Ё╠╠
╠╠цдддддддддддддеддддддддддддадддддддаддддддддддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescricao 	Ё Multiplos Vinculos                                                                Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   	Ё GPEA924()                                                    	  		            Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       	Ё ATENCAO: EXCLUSIVO GPEA090 e GPEM260, rotina nao pode ser colocada no MENU.       Ё╠╠
╠╠цдддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.               			            Ё╠╠
╠╠цдддддддддддддбддддддддддбддддддддддддддддбдддддддддбддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista     Ё Data     Ё FNC/Requisito  Ё Chamado Ё  Motivo da Alteracao                        Ё╠╠
╠╠цдддддддддддддеддддддддддеддддддддддддддддедддддддддеддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRaquel Hager Ё11/08/2014Ё00000026544/2014ЁTQHIID   ЁInclusao de fonte na Versao 12.				Ё╠╠
╠╠ЁEduardo.     Ё24/05/2017ЁDRHESOCP-293/273|Ajustes e Chamada de Tela de MultiVinc e inclusao de   Ё╠╠
╠╠Ё			    Ё          Ё                |  novos campos										    Ё╠╠
╠╠юдддддддддддддаддддддддддаддддддддддддддддадддддддддаддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function GPEA924()
	Local oMBrowse
	Local cFiltraRh
	Local cFOLMES	:= SuperGetMv("MV_FOLMES",,'9999999')

	If cFOLMES == '9999999' .OR. len(cFOLMES) <> 6 .OR. fVldMesAno(SUPERGETMV("MV_FOLMES"),2)
		Help( ,, 'HELP',, OemtoAnsi(STR0008)+CRLF+ OemToAnsi(STR0009) , 1, 0 )	//"O Parametro MV_FOLMES nЦo existe, ou esta com conteudo invalido." ##"и obrigatСrio que este parБmetro tenha conteЗdo vАlido, para uso rotina MЗltiplos VМnculos."
		Return .F.
	EndIf

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //"Multiplos Vinculos"

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltraRh := CHKRH("GPEA924","SRA","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	oMBrowse:SetLocate()
	GpLegMVC(@oMBrowse)

	oMBrowse:ExecuteFilter(.T.)

	oMBrowse:Activate()

Return

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Glaucia M.       Ё Data Ё19/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCriacao do Menu do Browse.                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title OemToAnsi(STR0002)  Action 'PesqBrw'			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina Title OemToAnsi(STR0003)  Action 'VIEWDEF.GPEA924'	OPERATION 2 ACCESS 0 //"Visualizar"

If ALLTRIM(FUNNAME()) $ '|GPEA090|GPEM260|GPEA580'
	ADD OPTION aRotina Title OemToAnsi(STR0018)  Action 'VIEWDEF.GPEA924'	OPERATION 3 ACCESS 0 //"Incluir"
EndIf

ADD OPTION aRotina Title OemToAnsi(STR0004)  Action 'VIEWDEF.GPEA924'	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina Title OemToAnsi(STR0005)  Action 'VIEWDEF.GPEA924'	OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ModelDef		ЁAutorЁ  Glaucia M.       Ё Data Ё19/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Modelagem da gravacao.                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁModel em uso.												Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ModelDef()

Local aArea			:= GetArea('SRA')
Local oModel		:= Nil
Local oStruSRA 		:= FWFormStruct(1, 'SRA')
Local oStruRAW		:= FWFormStruct(1, 'RAW')
Local oStruRAZ		:= FWFormStruct(1, 'RAZ')
Local cSRAFil		:= {||SRA->RA_FILIAL}
Local cSRAMat		:= {||SRA->RA_MAT}
Local cSRANome		:= {||SRA->RA_NOME}
Local cSRAAdm		:= {||SRA->RA_ADMISSA}
Local cSRYTipo		:= {|| SRY->RY_TIPO}

oModel     	:= MPFormModel():New('GPEA924',,{ |oModel| fGP924LOK('VALOR') })
oStruSRA	:= FWFormStruct(1,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})

If (IsInCallStack("GPEA090") .OR. IsInCallStack("GPEM260") .Or. IsInCallStack("GPEA580"))
	oModel:AddFields( 'RAWMASTER', , oStruRAW)
	oModel:AddFields( 'SRATITLE','RAWMASTER', oStruSRA)
	oModel:AddGrid	( 'RAZDETAIL', 'RAWMASTER', oStruRAZ,,)

	oStruSRA:SetProperty('*',MODEL_FIELD_VIRTUAL, .T.)
	oStruSRA:SetProperty('RA_MAT'		,MODEL_FIELD_INIT, cSRAMat)
	oStruSRA:SetProperty('RA_NOME'		,MODEL_FIELD_INIT, cSRANome)
	oStruSRA:SetProperty('RA_ADMISSA'	,MODEL_FIELD_INIT, cSRAAdm)
	
	oStruRAW:SetProperty('RAW_FILIAL'	,MODEL_FIELD_INIT, cSRAFil)
	oStruRAW:SetProperty('RAW_MAT'		,MODEL_FIELD_INIT, cSRAMat)
	oStruRAW:SetProperty('RAW_PROCES'	,MODEL_FIELD_INIT, {||cProcesso})
	oStruRAW:SetProperty('RAW_FOLMES'	,MODEL_FIELD_INIT, {||cPeriodo})
	oStruRAW:SetProperty('RAW_TPFOL'	,MODEL_FIELD_INIT, cSRYTipo)
	oStruRAW:SetProperty('RAW_SEMANA'	,MODEL_FIELD_INIT, {||cSemana})
	oStruRAW:SetProperty('RAW_ROTEIR'	,MODEL_FIELD_INIT, {||cRoteiro})
	oStruRAZ:SetProperty('RAZ_FILIAL'	,MODEL_FIELD_INIT, cSRAFil)
	oStruRAZ:SetProperty('RAZ_MAT'		,MODEL_FIELD_INIT, cSRAMat)
Else
	oModel:AddFields( 'SRATITLE', , oStruSRA)
	oModel:AddFields( 'RAWMASTER','SRATITLE', oStruRAW)
	oModel:AddGrid	( 'RAZDETAIL', 'RAWMASTER', oStruRAZ,,{ |oGrid| fGP924LOK('VALOR') })

	oModel:SetRelation('RAWMASTER', {{'RAW_FILIAL', 'xFilial("RAW")'}, {'RAW_MAT', 'RA_MAT'} }, RAW->(IndexKey(1)))
EndIf

//Permite grid sem dados
//oModel:GetModel('RAZDETAIL'):SetOptional(.T.)

oModel:GetModel( 'RAWMASTER' ):SetDescription(OemToAnsi(STR0001)) //Multiplos Vinculos

/*oModel:SetRelation('RAWMASTER', {{'RAW_FILIAL', 'xFilial("RAW")'}, {'RAW_MAT', 'RA_MAT'} }, RAW->(IndexKey(1)))*/
oModel:SetRelation('RAZDETAIL', {{'RAZ_FILIAL', 'xFilial("RAZ")'}, {'RAZ_MAT', 'RAW_MAT'}, {'RAZ_FOLMES', 'RAW_FOLMES'},{'RAZ_TPFOL','RAW_TPFOL'} }, RAZ->(IndexKey(1)))
oModel:GetModel( "RAZDETAIL" ):SetUniqueLine( { 'RAZ_FILIAL', 'RAZ_MAT','RAZ_FOLMES', 'RAZ_TPFOL', 'RAZ_INSCR' } )

oModel:GetModel( "SRATITLE" ):SetOnlyView(.T.)
oModel:GetModel( "SRATITLE" ):SetOnlyQuery(.T.)
oModel:AddRules( 'RAZDETAIL','RAZ_TPINS','RAWMASTER', 'RAW_TPREC' , 1 )
oModel:AddRules( 'RAZDETAIL','RAZ_INSCR' , 'RAZDETAIL', 'RAZ_TPINS', 1 )
oModel:AddRules( 'RAZDETAIL','RAZ_VALOR', 'RAZDETAIL',  'RAZ_INSCR', 1 )

If ALLTRIM(FUNNAME()) # '|GPEA090|GPEM260|GPEA580|'
	oModel:SetActivate( { |oModel| fGP924RAW( oModel )} )
EndIf

RestArea(aArea)
Return( oModel )
/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ViewDef		ЁAutorЁ  Glaucia M.       Ё Data Ё19/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Interface com o Usuario                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁView em uso.    											Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function ViewDef()
Local oView		:= NIL
Local oModel   := FWLoadModel('GPEA924')
Local oStruSRA	:= FWFormStruct(2, 'SRA')
Local oStruRAW := FWFormStruct(2, 'RAW')
Local oStruRAZ := FWFormStruct(2, 'RAZ')

oStruSRA	:= FWFormStruct(2,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_SRA",oStruSRA,"SRATITLE")
oView:AddField("VIEW_RAW", oStruRAW, 'RAWMASTER')
oView:AddGrid ("VIEW_RAZ", oStruRAZ, 'RAZDETAIL')

oStruSRA:RemoveField("RA_FILIAL")
oStruSRA:SetNoFolder()

oStruRAW:RemoveField( 'RAW_MAT' )
oStruRAW:RemoveField( 'RAW_TPFOL' )

oStruRAZ:RemoveField( 'RAZ_MAT' )
oStruRAZ:RemoveField( 'RAZ_FOLMES' )
oStruRAZ:RemoveField( 'RAZ_TPFOL' )

oView:SetOnlyView('VIEW_SRA')
oView:CreateHorizontalBox( 'SUPERIOR'	, 15 )
oView:CreateHorizontalBox( 'MEIO'		, 35 )
oView:CreateHorizontalBox( 'INFERIOR'	, 50 )

oView:SetOwnerView('VIEW_SRA', 'SUPERIOR')
oView:SetOwnerView('VIEW_RAW', 'MEIO')
oView:SetOwnerView('VIEW_RAZ', 'INFERIOR')

oView:EnableTitleView('VIEW_SRA', OemToAnsi(STR0007)) // "Funcionario"
oView:EnableTitleView('VIEW_RAW', OemToAnsi(STR0001)) // "Multiplo Vinculos"
oView:EnableTitleView('VIEW_RAZ', OemToAnsi(STR0006)) // "Detalhes Multiplos Vinculos"

Return oView

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP924RAW()	ЁAutorЁ  Glaucia M.       Ё Data Ё19/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁInicializa campos RAW na alteracao.                         Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNenhum														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁoModel = ModelDef em uso na rotina.	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function fGP924RAW( oModel )

	Local aArea      := GetArea()
	Local aAreaRAW   := RAW->( GetArea() )
	Local aCampos    := {}
	Local nI         := 0
	Local nOperation := oModel:GetOperation()
	Local oModelRAW
	Local xInit      := ""
	
	If nOperation == MODEL_OPERATION_UPDATE
		oModelRAW := oModel:GetModel( 'RAWMASTER')
	
		RAW->( dbSetOrder( 1 ) )
		If !RAW->( dbSeek( xFilial( 'RAW' ) + oModel:GetValue( 'SRATITLE', 'RA_MAT' )+ oModel:GetValue( 'RAWMASTER', 'RAW_FOLMES' )+ oModel:GetValue( 'RAWMASTER', 'RAW_TPFOL' )  ) )
			aCampos := oModelRAW:GetStruct():GetFields()

			For nI :=  1 to Len( aCampos )
				If aCampos[nI][MODEL_FIELD_INIT] <> NIL
					xInit := oModelRAW:InitValue( aCampos[nI][MODEL_FIELD_IDFIELD] )
					If !Empty( xInit )
						oModelRAW:LoadValue( aCampos[nI][MODEL_FIELD_IDFIELD], xInit )
					EndIf
				EndIf
			Next
		EndIf
	EndIf

	RestArea( aAreaRAW )
	RestArea( aArea )

Return NIL


/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP924INSC()	ЁAutorЁ  Glaucia M.       Ё Data Ё20/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RAZ_INSCR                 Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP924INSC()                 								Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924 - Campo RAZ_INSCR                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum 								    					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP924INSC()

	Local lRet		:=	.T.
	Local cTpIns	:= FwFldGet("RAZ_TPINS")
	Local aEmpr		:= FWLoadSM0(.T.,.F.)//.T.,F.)	// seleГЦo das principais informaГoes do SIGAMAT.EMP
	Local cInscr	:= Alltrim(FwFldGet("RAZ_INSCR"))

	If cTpIns =="1"
		If (cInscr =='00000000000000') .OR. (EMPTY(cInscr)) .OR. (LEN(cInscr) < 14) .OR. !(CNPJ(cInscr))
			Return .F.

		ElseIf (LEN(aEmpr)> 0 .AND. aScan(aEmpr,{ |x| x[1] ==  FWGrpCompany() .AND. SUBSTR(x[18],1,8) ==   SUBSTR(cInscr,1,8) })>0)
			lRet := .F.
			Help( ,, 'HELP',, OemToAnsi(STR0010), 1, 0 ) //"O CNPJ deverA ter a raiz diferente da raiz do CNPJ declarante."
		EndIf
	ElseIf cTpIns =="2"
		If empty(cInscr) .OR. cInscr # SRA->RA_CIC
			lRet := .F.
			Help( ,, 'HELP',,OemToAnsi(STR0011) , 1, 0 ) //"O CPF devera ser o mesmo do funcionario associado."
		EndIf
	EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP924VAL()	ЁAutorЁ  Glaucia M.       Ё Data Ё23/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RAZ_INSCR                 Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP924VAL()                 								Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924 - Campo RAZ_VALOR                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum 								    					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP924VAL(cOrigem)

	Local lRet		:=	.T.
	Local oModel	:= FwModelActive()
	Local oGridRAZ 	:= oModel:GetModel( 'RAZDETAIL' )
	Local cTpRecolh	:= FwFldGet('RAW_TPREC')
	Local nValor	:= FwFldGet('RAZ_VALOR')

	If !oGridRAZ:IsDeleted()
		If (cTpRecolh $'3' .AND. nValor < 0)
			lRet:= .F.
		ElseIf (cTpRecolh $ '1|2') .AND. !(nValor > 0) .AND. (fGP924LOK(cOrigem ))
			lRet:= .F.
			Help( ,, 'HELP',, OemToAnsi(STR0012), 1, 0 ) //"O 'Valor Remun' deverA ser diferente de ZERO, pois o campo 'Tp Recolhim.' e diferente de '3'."
		EndIf
	EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP924LOK()	ЁAutorЁ  Glaucia M.       Ё Data Ё23/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁLinhaok oGrid RAZ                                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP924LOK()                 								Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA924 - Linha OK                                          Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum 								    					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function fGP924LOK(cOrigem )

Local oModel	:= FwModelActive()
Local oGridRAZ 	:= oModel:GetModel( 'RAZDETAIL' )
Local lRet		:= .T.
Local cTpRec	:= FwFldGet("RAW_TPREC")
Local nI		:= 0
Local aSaveLine	:= FWSaveRows()
Local nLinhaRAZ	:= oGridRAZ:GetQtdLine()
Local cMsg		:= " "+OemToAnsi(STR0012) //"O 'Valor Remun' deverA ser diferente de ZERO, pois o campo 'Tp Recolhim.' e diferente de '3'."
Local nLinhaDel	:= 0

DEFAULT cOrigem:='VALOR'

If EMPTY(cTpRec)
	Help( ,, 'HELP',,OemToAnsi(STR0013) , 1, 0 ) //"E necessArio preencher primeiramente o campo 'Tp Recolhim.', para validaCAo adequada do campo 'Valor Remun'."
	Return .F.
ElseIf nLinhaRaz > 0
	For nI := 1 To oGridRAZ:GetQtdLine()
		oGridRAZ:GoLine( nI )
		If !oGridRAZ:IsDeleted()
			If lRet .AND. (Empty(oGridRAZ:GetValue('RAZ_TPINS')) .OR. Empty(oGridRAZ:GetValue('RAZ_INSCR')))
				lRet := .F.
				Help( ,, 'HELP',, OemToAnsi(STR0017)+" "+CVALTOCHAR(nI)+OemtoAnsi(STR0022), 1, 0 )	//"Na linha " ### "O campo 'Tp Inscr.' ou 'Nr InscriГЦo' estЦo vazios, e sЦo campo obrigatСrios."
			ElseIf lRet .AND. (((cTpRec # '3') .AND. oGridRAZ:GetValue( 'RAZ_VALOR' )== 0))
				lRet := .F.
				If cOrigem == 'TPREC'
					cMsg:= cMsg + CRLF+CRLF+ OemToAnsi(STR0014)+","+CRLF+OemToAnsi(STR0015)+", "+CRLF+OemToAnsi(STR0016) //"Alternativa: NЦo altere o campo 'Tp Recolhim'." ##" e na linha indicada, altere o 'Valor Remun' (diferente ZERO) ##"e depois altere o campo 'Tp Recolhim.'. "
				EndIf
				Help( ,, 'HELP',, OemToAnsi(STR0017)+CVALTOCHAR(nI)+cMsg, 1, 0 )	//"Na linha "
			EndIf
		Else
			nLinhaDel:=nLinhaDel+1
		EndIf

	Next nI

	If lRet .AND. ((nLinhaRAZ - nLinhaDel) > 10)
		lRet:= .F.
		Help( ,, 'HELP',, OemToAnsi(STR0020)+" "+OemToAnsi(STR0021), 1, 0 )	//"Em Detalhes de MЗltiplos VМnculos existem mais de 10 lanГamentos. ### O limite mАximo И de 10 lanГamentos, serА necessАrio excluir lanГamentos."
	EndIf
EndIf

FWRestRows( aSaveLine )

Return lRet