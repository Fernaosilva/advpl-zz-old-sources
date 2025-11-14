#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "GPEA920.CH"  
Static aEfd := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )
Static lIntTAF	:= ((SuperGetMv("MV_RHTAF",, .F.) == .T.) .AND. Val(SuperGetMv("MV_FASESOC",/*lHelp*/,' ')) >= 1 ) 

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFuncao    	Ё GPEA920    Ё Autor Ё Glaucia M./Mauricio M.  	                Ё Data Ё 13/06/2013 Ё╠╠
╠╠цдддддддддддддеддддддддддддадддддддаддддддддддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescricao 	Ё Informacoes Exclusivas Estagio                                                    Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   	Ё GPEA920()                                                    	  		            Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       	Ё GPEA010 - Ac Relacionadas - Info Estagiario - Aca Relacionada Ag. Int. Est.       Ё╠╠
╠╠цдддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.               			            Ё╠╠
╠╠цдддддддддддддбддддддддддбддддддддддддддддбдддддддддбддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista     Ё Data     Ё FNC/Requisito  Ё Chamado Ё  Motivo da Alteracao                        Ё╠╠
╠╠цдддддддддддддеддддддддддеддддддддддддддддедддддддддеддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRaquel Hager Ё08/07/2014Ё00000020445/2014ЁTPZTHB	  ЁInclusao de fonte na versao 12(datat fonte   Ё╠╠
╠╠Ё             Ё          Ё         		Ё		  Ёversao 11 - 01/06/2014)					    Ё╠╠
╠╠ЁChristiane V Ё02/07/2015Ё00000015644/2015ЁTSMUY2   ЁAdaptaГУes para versЦo 2.0 do eSocial        Ё╠╠
╠╠ЁRaquel Hager Ё24/08/2016Ё00000029392/2016ЁTVTOQD   ЁRemoГЦo do uso do parБmetro MV_INTTAF para   Ё╠╠
╠╠Ё             Ё          Ё                Ё         Ёrelease 12.1.7.							    Ё╠╠
╠╠ЁMarcos Cout  Ё11/05/2017ЁDRHESOCP-237    Ё         ЁRealizar ajustes para geraГЦo do evento S2300Ё╠╠
╠╠Ё             Ё          Ё                Ё         Ёpara o layout do eSocial 2.2.01       	    Ё╠╠
╠╠ЁMarcos Cout  Ё20/07/2017ЁDRHESOCP-403    Ё         ЁRealizado ajustes necessАrios para que o     Ё╠╠
╠╠Ё             Ё          Ё                Ё         Ёevento S-2205 seja gerado corretamente p/    Ё╠╠
╠╠Ё             Ё          Ё                Ё         Ёpara registros de Trabalhador S Vinculos     Ё╠╠
╠╠Ё             Ё          Ё                Ё         ЁRealizadas varias correГУes de processos     Ё╠╠
╠╠|Marcos Cout  |27/10/2017|DRHESOCP-1728   |         |Realizado ajustes necessАrios para q seja    |╠╠
╠╠|             |          |                |         |gerado o XML contendo os dados do estagiario |╠╠
╠╠|             |          |                |         |corretamente.                                |╠╠
╠╠|Marcos Cout  |06/12/2017|DRHESOCP-2227   |         |Realizado ajustes necessАrios para q a rotina|╠╠
╠╠|             |          |                |         |de consistencia valide corretamente os dados |╠╠
╠╠|CecМlia Carv |08/01/2018|DRHESOCP-2682   |         |Ajuste para geraГЦo de contrato intermitente |╠╠
╠╠|             |          |                |         | - evento S-2200.                            |╠╠
╠╠ЁMarcos Cout. |16/02/2017|DRHESOCP-3618   |         |Realizando ajuste na chave de pesquisa trab  |╠╠
╠╠Ё             |          |                |         |sem vinculo (TSV)                            |╠╠
╠╠юдддддддддддддаддддддддддаддддддддддддддддадддддддддаддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function GPEA920()

	Local oMBrowse
	Local cFiltraRh

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //"Informacoes Exclusivas Estagio"

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltraRh := CHKRH("GPEA920","SRA","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	oMBrowse:SetLocate()
	GpLegMVC(@oMBrowse)

	oMBrowse:SetFilterDefault("RA_CATFUNC $ 'E*G'")
	oMBrowse:ExecuteFilter(.T.)

	oMBrowse:Activate()

Return

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Glaucia M.       Ё Data Ё04/06/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCriacao do Menu do Browse.                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function MenuDef()

	Local aRotina := {}

	aAdd( aRotina, { OemToAnsi(STR0009)	, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
	aAdd( aRotina, { OemToAnsi(STR0010)	, "VIEWDEF.GPEA920", 0, 2, 0, NIL } ) // "Visualizar"
	aAdd( aRotina, { OemToAnsi(STR0011)	, "VIEWDEF.GPEA920", 0, 4, 0, NIL } ) // "Alterar"
	aAdd( aRotina, { OemToAnsi(STR0012)	, "VIEWDEF.GPEA920", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ModelDef		ЁAutorЁ  Glaucia M.       Ё Data Ё05/06/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Modelagem da gravacao.                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁModel em uso.												Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ModelDef()

	Local oModel		:= Nil
	Local oStruSRA 		:= FWFormStruct( 1, 'SRA')
	Local oStruRFS 		:= FWFormStruct( 1, 'RFS')
	Local bMdPreVal		:= {|oModel| fG920PrVAL(oStruRFS)}
	Local bRFSposVal	:= {|oModel| fG920RFSpo()}
	Local bCommit		:= {|oModel| fG920Com(oModel)}
		
	oModel     	:= MPFormModel():New('GPEA920', bMdPreVal, ,bCommit )
	oStruSRA	:= FWFormStruct(1,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})
	oModel:AddFields( 'SRATITLE',				, oStruSRA )
	oModel:AddFields( 'RFSMASTER', 'SRATITLE'	, oStruRFS,,bRFSposVal )

	oModel:GetModel( 'RFSMASTER' ):SetDescription(OemToAnsi(STR0001)) //Informacoes Exclusivas Estagio
	oModel:SetRelation( "RFSMASTER", { { "'RFS_FILIAL", "xFilial( 'RFS' )" },  { 'RFS_MAT', 'RA_MAT' }} , RFS->(IndexKey(1)) )

	oModel:GetModel( "SRATITLE" ):SetOnlyQuery(.T.)

	oModel:SetActivate( { |oModel| fGP920RFS( oModel ) } )

Return( oModel )

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ViewDef		ЁAutorЁ  Glaucia M.       Ё Data Ё05/06/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Interface com o Usuario                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁView em uso.    											Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function ViewDef()
	Static cEFDAviso	:= If(cPaisLoc == 'BRA' .AND. Findfunction("fEFDAviso"), fEFDAviso(), "0")			//Se nao encontrar este parametro apenas emitira alertas
	Local oView		:= NIL
	Local oModel	:= FWLoadModel( 'GPEA920' )
	Local oStruSRA	:= FWFormStruct(2, 'SRA')
	Local oStruRFR	:= FWFormStruct(2, 'RFS')

	oStruSRA	:= FWFormStruct(2,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("VIEW_SRA",oStruSRA,"SRATITLE")
	oView:AddField("VIEW_RFS",oStruRFR,"RFSMASTER")

	oStruRFR:RemoveField("RFS_FILIAL")
	oStruRFR:RemoveField("RFS_MAT")
	oStruSRA:RemoveField("RA_FILIAL")

	oStruSRA:SetNoFolder()

	oView:SetOnlyView('VIEW_SRA')

	oView:CreateHorizontalBox( 'SUPERIOR', 12 )
	oView:CreateHorizontalBox( 'INFERIOR', 88 )

	oView:SetOwnerView( 'VIEW_SRA', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_RFS', 'INFERIOR' )

	oView:EnableTitleView('VIEW_SRA')
	oView:EnableTitleView('VIEW_RFS')

Return oView


/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP920RFS()	ЁAutorЁ  Glaucia M.       Ё Data Ё17/06/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁInicializa campos RFS na alteracao.                         Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNenhum														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁoModel = ModelDef em uso na rotina.	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function fGP920RFS( oModel )

	Local aArea      := GetArea()
	Local aAreaRFS   := RFS->( GetArea() )
	Local aCampos    := {}
	Local nI         := 0
	Local nOperation := oModel:GetOperation()
	Local oModelRFS
	Local xInit      := ""

	If nOperation == MODEL_OPERATION_UPDATE
		oModelRFS := oModel:GetModel( 'RFSMASTER')

		RFS->( dbSetOrder( 1 ) )
		If !RFS->( dbSeek( xFilial( 'RFS' ) + oModel:GetValue( 'SRATITLE', 'RA_MAT' )  ) )
			aCampos := oModelRFS:GetStruct():GetFields()

			For nI :=  1 to Len( aCampos )
				If aCampos[nI][MODEL_FIELD_INIT] <> NIL
					xInit := oModelRFS:InitValue( aCampos[nI][MODEL_FIELD_IDFIELD] )
					If !Empty( xInit )
						oModelRFS:LoadValue( aCampos[nI][MODEL_FIELD_IDFIELD], xInit )
					EndIf
				EndIf
			Next
		EndIf
	EndIf

	RestArea( aAreaRFS )
	RestArea( aArea )

Return NIL

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP920Ent()	ЁAutorЁ  Glaucia M.       Ё Data Ё01/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RFS_ENTIDA                Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP920Ent()                 								Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Campo RFS_ENTIDA                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum 								    					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP920Ent()

	Local lRet:=	.T.
	Local cMsg	:= ""

	cMsg:= OemtoAnsi(STR0014)+" "+ OemtoAnsi(STR0008)+", "  //"A Entidade escolhida"  ## nЦo possui todos os campos necessАrios preenchidos
	cMsg:= cMsg+OemtoAnsi(STR0016)+" "+ OemtoAnsi(STR0001)+"."+CRLF // para contemplar o cadastro ## InformaГУes Excluvisas EstАgio

	cMsg:= cMsg+OemtoAnsi(STR0036)+CRLF	//"Os campos necessАrios para Entidade, sЦo:"
	cMsg:= cMsg+OemtoAnsi(STR0019)+", "		//"CNPJ VАlido e diferente de '00000000000000'"
	cMsg:= cMsg+OemtoAnsi(STR0019)+", "		//"DescriГЦo"
	cMsg:= cMsg+OemtoAnsi(STR0020)+", "		//"EndereГo"
	cMsg:= cMsg+OemtoAnsi(STR0021)+", "		//"Estado"
	cMsg:= cMsg+OemtoAnsi(STR0023)+"."			//"CEP"


	If (RA0->RA0_CGC=='00000000000000')
		Help( ,, 'HELP',, cMsg, 1, 0 )
		Return .F.
	EndIf

	If cEFDAviso <> "2"

		If (empty(RA0->RA0_CGC) .OR. empty(RA0->RA0_ENDERE) .OR. empty(RA0->RA0_CEP) .OR. empty(RA0->RA0_ESTADO) .OR. empty(RA0->RA0_DESC))

			If cEFDAviso == "1"
				Help( ,, 'HELP',, cMsg, 1, 0 )
				lRet:= .F.
			Else
				Aviso(OemtoAnsi(STR0015),OemtoAnsi(cMsg),{OemtoAnsi(STR0017)}) //"Atencao" ## Como a categoria do Funcionario eh estagiario, apresentaremos o cadastro ## Informacoes Exclusivas do Estagio ## "OK" ##
			EndIf

		EndIf
	EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP920Coor()	ЁAutorЁ  Glaucia M.       Ё Data Ё01/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RFS_COORD                 Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP920Coor()             									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Campo RFS_COORD                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum                            	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP920Coor( )

	Local lRet	:=	.T.
	Local cMsg

	If cEFDAviso <> "2"
		cMsg:= OemtoAnsi(STR0026)+" "+ OemtoAnsi(STR0008)+", "  //"O Coordenador de Estagio escolhido"   ## nЦo possui todos os campos necessАrios preenchidos
		cMsg:= cMsg+OemtoAnsi(STR0016)+" "+ OemtoAnsi(STR0001)+"."+CRLF // para contemplar o cadastro ## InformaГУes Excluvisas EstАgio

		cMsg:= cMsg+OemtoAnsi(STR0025)+CRLF	//"Os campos necessarios para Entidade, sЦo:"
		cMsg:= cMsg+OemtoAnsi(STR0027)+" e "			//"Nome"
		cMsg:= cMsg+OemtoAnsi(STR0024)+"."			//"CPF"

		If empty(RD0->RD0_NOME) .OR. empty(RD0->RD0_CIC)
			If cEFDAviso == "1"
				lRet:= .F.
				Help( ,, 'Help',, cMsg, 1, 0 )
			Else
				Aviso(OemtoAnsi(STR0015),OemtoAnsi(cMsg),{OemtoAnsi(STR0017)}) //"Atencao" ## Como a categoria do Funcionario eh estagiario, apresentaremos o cadastro ## Informacoes Exclusivas do Estagio ## "OK" ##
			EndIF

		EndIf
	EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fGP920DtFm()	ЁAutorЁ  Glaucia M.       Ё Data Ё03/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁComplemento da validaГЦo do campo RFS_DTFIM                 Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfGP920DtFm()             									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Campo RFS_DTFIM                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum                            	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fGP920DtFm()

	Local lRet	:=	.T.

	If (SRA->RA_ADMISSA >= FwfldGet("RFS_DTFIM")  )
		lRet:= .F.
		Help( ,, 'Help',, OemtoAnsi(STR0029), 1, 0 ) //"A data prevista para o termino do estagio devera ser maior que a Data de Admissao."
	EndIf

Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fG920PrVAL()	ЁAutorЁ  Glaucia M.       Ё Data Ё11/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁPre validaГЦo RFS                                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfG920PrVAL(Struct)           								Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Verifica o parametro MV_EFDAVIS, e se necessario  Ё
Ё          Ёtornara os campos do cadastro RFS-Estagio obrigatorio       Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum                            	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function fG920PrVAL(oStruRFS)
If cEFDAviso == '1' .AND.  ((SRA->RA_CATFUNC $ 'E*G') .OR. fGP010FoiE())
	If aEfd[2] 
		oStruRFS:SetProperty('RFS_NATUR',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_NIVEL',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_ENTIDA',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_COORD',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_DTFIM',	MODEL_FIELD_OBRIGAT, .T. )
	Else
		oStruRFS:SetProperty('RFS_NATUR',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_NIVEL',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_ENTIDA',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_AGENTE',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_COORD',	MODEL_FIELD_OBRIGAT, .T. )
		oStruRFS:SetProperty('RFS_DTFIM',	MODEL_FIELD_OBRIGAT, .T. )
	Endif
Endif
Return .T.

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё fG920RFSpo()	ЁAutorЁ  Glaucia M.       Ё Data Ё11/07/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁPos validacao                                               Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁfG920RFSpo()           							         	Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Verifica o parametro MV_EFDAVIS, e se necessario  Ё
Ё          Ёemitira apenas um alerta que os campos necessarios nao      Ё
Ё          Ёforam preenchidos.                                          Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁNenhum                            	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fG920RFSpo()
	Local	oModel		:=	FWModelActive()
	Local	oModelRFS	:=	oModel:GetModel('RFSMASTER')
	Local 	cMsg		:=""

	cMsg	:=OemToAnsi(STR0034)		//"Um ou mais dos campos da Pasta ESTAGIO: Natureza, Nivel, Entidade, Agente,"
	cMsg	:= cMsg+OemToAnsi(STR0035)	//" Coordenador ou Data Prevista Final EstАgio, estА(o) vazio(s), mas a gravaГЦo da informaГЦo serА realizada normalmente."

	If cEFDAviso == '0' .AND. ((SRA->RA_CATFUNC $ 'E*G') .OR. fGP010FoiE())
		If (empty(oModelRFS:GetValue('RFS_NATUR')) .OR. empty(oModelRFS:GetValue('RFS_NIVEL'))) .OR. (empty(oModelRFS:GetValue('RFS_ENTIDA')) .OR. empty(oModelRFS:GetValue('RFS_AGENTE')) .OR. empty(oModelRFS:GetValue('RFS_COORD')) .OR. empty(oModelRFS:GetValue('RFS_DTFIM')))
			Aviso(OemtoAnsi(STR0015),OemtoAnsi(cMsg),{OemtoAnsi(STR0017)}) //"Atencao" ## Como a categoria do Funcionario eh estagiario, apresentaremos o cadastro ## Informacoes Exclusivas do Estagio ## "OK" ##
		EndIf
	EndIf
Return .T.

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё f927Comm   	ЁAutorЁ  Glaucia M.       Ё Data Ё23/07/2014Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCommit do Model para integracao com o TAF                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ёf927Comm(oModel)           						         	Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA920 - Verifica o parametro MV_INTTAF, e se necessario   Ё
Ё          Ёintegrara com o modulo TAF.                                 Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁBoolean														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁO Model para "commit" dos dados    	     					Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function fG920Com(oModel)
Local aArea			:= GetArea()
Local lRet			:= .T.
Local cCPF			:= ""
Local cCateg 		:= ""
Local cMatTemp 		:= ""
Local cTrabVincu	:= fCatTrabEFD("TCV") //"101|102|103|104|105|106|111|301|302|303|306|307|309" 
Local cTrabSemVincu	:= fCatTrabEFD("TSV") //"201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903"
Local aTpAlt		:= {.F., .F., .F., .F.}
Local lTpEst		:= .F.
Local oMdlRFS		:= oModel:GetModel("RFSMASTER")
Local cVersaoEnv	:= ""
Local cChave 		:= ""
cCPF	   := SRA->RA_CIC
cCateg	:= Iif(SRA->RA_CATEFD == "901",SRA->RA_CATEFD,"")

cMatTemp:= SRA->RA_MAT

//--------------------------------
//| Verifica se existe integraГЦo
//--------------------------------
If lIntTAF .AND. FunName() != "GPEM035"
	
	//Montando chave do trabalhador
	cChave := AllTrim( SRA->RA_CIC ) + ";" + AllTrim( SRA->RA_CATEFD ) + ";" + DTOS( SRA->RA_ADMISSA ) 
	
	If FindFunction("fVersEsoc")
		fVersEsoc( "S2300", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersaoEnv )
	Else
		cVersaoEnv := '2.2'
	EndIf
	
	If !(EMPTY(cCPF)) .and. cCateg $ "103*901"
		if empty(SRA->RA_CODUNIC)			
			Help(,,"HELP",,OemToAnsi(STR0039),1,0)
			lRet	:= .F.
		Else
			cStatus := TAFGetStat( "S-2300", cChave )
			cStat1 := "-1"

			//VerificaГЦo de qual o tipo de alteraГЦo foi realizada - RFS
			fVerAltEst(@lTpEst, oMdlRFS)
			
			//VerificaГЦo de qual o tipo de alteraГЦo foi realizada - SRA 
			lRet := fVerTpAlt(@aTpAlt,lRet,lTpEst)

			If cCateg $ cTrabSemVincu .AND. lRet
				//---------------------------------------
				//| Verifica existencia ou Status <> "4"
				//| Se status <> "4" ou nЦo existir, cria reg
				//--------------------------------------------
				If ( aTpAlt[1] .OR. aTpAlt[2] )
					lRet := fInt2300("SRA", /*lAltCad*/, 3,"S2300",/*cTFilial*/,/*aDadosXml*/,cVersaoEnv/*cVersEnvio*/,.T., oMdlRFS)
				Else
					//-----------------------------------------
					//| Registro Status == "4" e tem alteraГЦo
					//| Verifica se foi alteraГЦo cadastral ou contratual
					//| Faz uma analise dentro da SRA (Cad/Con) e RFS (Con)
					//------------------------------------------------------
					If aTpAlt[3]
						lRet := fIntAdmiss("SRA",,4,"S2205",,,)
					EndIf	
					
					If aTpAlt[4]
						lRet := fInt2306("SRA",/*lAltCad*/, 4,"S2306",/*cTFilial*/,/*dtEf*/,/*cVersEnvio*/,.T.,oMdlRFS)
						
					EndIf
				Endif
				
				If lRet
					If FindFunction("fEFDMsg")
						fEFDMsg()
					EndIf
					
					FWFormCommit(oModel)
				EndIf
				
			Endif
		Endif
	EndIf

Else
	FWFormCommit(oModel)
EndIf
		
If lIntTaf .AND. (Findfunction("fGP26SRA")) .AND. !(EMPTY(cCPF)) .AND. !(EMPTY(cCateg) )
	fGP26SRA(cCPF,cCateg,cMatTemp,3,"GPEA920")
EndIf

RestArea(aArea)
Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFuncao    Ё fVerAltEst   	ЁAutorЁ  Marcos Coutinho   Ё Data Ё20/07/2017Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддаддддддддддЁ
ЁDescricao ЁRealizar a verificacao das alteracoes do estagiario         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁSintaxe   ЁfVerAltEst( lTpEst )          						         	Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
Ё Uso      ЁGPEA920 - Verifica se houve alguma alteraГЦo no registro    Ё
Ё          Ёcorrente do estagiАrio                                      Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
Ё Retorno  ЁBoolean													            	Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁParametrosЁ Uma variavel lСgica base para retorno             			Ё
юддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fVerAltEst( lTpEst, oMdl )
Local aCpos := {"RFS_NATUR", "RFS_NIVEL", "RFS_ATUA", "RFS_APOLIC", "RFS_DTFIM", "RFS_ENTIDA", "RFS_AGENTE", "RFS_COORD"}
Local nI := 0
Local cTrabSemVinc:= fCatTrabEFD("TSV") //"201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903" //Trabalhador sem vinculo
Default lTpEst := .F.

If cPaisLoc == "BRA" 
	If SRA->RA_CATEFD $ cTrabSemVinc
		For nI := 1 To Len(aCpos)
			if &('RFS->' + aCpos[nI]) <> oMdl:GetValue(aCpos[nI])
				lTpEst := .T.	 
			Endif
		neXT nI				
	EndIf				 
EndIf
Return