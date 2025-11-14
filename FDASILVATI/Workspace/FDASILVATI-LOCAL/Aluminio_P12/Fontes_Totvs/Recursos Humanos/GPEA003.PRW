#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA003.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    	Ё GPEA003    Ё Autor Ё Mauricio Takakura     	      Ё Data Ё 13/10/11 Ё╠╠
╠╠цдддддддддддддеддддддддддддадддддддаддддддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o 	Ё Lancamento de Co-Participacao e Reembolso                    			Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   	Ё GPEA003()                                                    			Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      	Ё Generico ( DOS e Windows )                                   			Ё╠╠
╠╠цдддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.               			Ё╠╠
╠╠цдддддддддддддбддддддддддбддддддддддддддддбддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador  Ё Data     Ё FNC			Ё  Motivo da Alteracao                      Ё╠╠
╠╠цдддддддддддддеддддддддддеддддддддддддддддеддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁLuis Ricardo Ё28/11/2011Ё00000030433/2011ЁReplica do Fonte. Inclusao de bloqueio casoЁ╠╠
╠╠ЁCinalli		Ё		   Ё				Ёnao exista a tabela RHO - Lancamento de Co-Ё╠╠
╠╠Ё				Ё		   Ё				Ёparticipacao e Reembolso.					Ё╠╠
╠╠Ё				Ё		   Ё				Ё											Ё╠╠
╠╠ЁRenan Borges	Ё06/08/2014Ё00000024312/2014ЁRemoГЦo da validaГЦo do cadastro de co-par-Ё╠╠
╠╠Ё				Ё		   Ё				ЁticipaГЦo ou reembolso, pois И possМvel o  Ё╠╠
╠╠Ё				Ё		   Ё				ЁlanГamento dos valores mesmo apСs o tИrminoЁ╠╠
╠╠Ё				Ё		   Ё				Ёdo plano de saЗde.                         Ё╠╠
╠╠ЁRenan Borges	Ё06/08/2014Ё00000024312/2014ЁValidaГЦo do cadastro de co-participaГЦo ouЁ╠╠
╠╠Ё				Ё		   Ё				Ёreembolso, pois И possМvel o lanГamento dosЁ╠╠
╠╠Ё				Ё		   Ё				Ёmesmo apСs o tИrmino do plano saЗde jА que Ё╠╠
╠╠Ё				Ё		   Ё				Ёno fechamento mensal o plano ativo que ex- Ё╠╠
╠╠Ё				Ё		   Ё				Ёpirou И colocado na tabela de historico de Ё╠╠
╠╠Ё				Ё		   Ё				ЁalteraГУes de planos de saude (RHN).       Ё╠╠
╠╠ЁCМcero Alves	Ё15/04/2015ЁTRRUIX			ЁAlteraГЦo na Consulta padrЦo para 			Ё╠╠
╠╠Ё				Ё		   Ё				ЁЁdependentes, mostrar apenas dependentes   Ё╠╠
╠╠Ё				Ё		   Ё				ЁЁcom planos ativos							Ё╠╠
╠╠ЁM. Silveira  Ё14/07/2015ЁTSTATF          ЁAjuste na RHO_LinhaOK p/ validar os campos Ё╠╠
╠╠Ё				Ё		   Ё				Ёcorretos do dependente na tabela RHN.      Ё╠╠
╠╠ЁMariana M.  	Ё04/08/2015ЁTSYQ13          ЁAjuste inclusЦo de CoparticipaГЦo/ReembolsoЁ╠╠
╠╠Ё				Ё		   Ё				Ёpara dependentes para que apareГa somente  Ё╠╠
╠╠Ё				Ё		   Ё				Ёos dependentes cadastrados nos planos e    Ё╠╠
╠╠Ё				Ё		   Ё				Ёquando selecionado o segundo dependente,   Ё╠╠
╠╠Ё				Ё		   Ё				Ёtrazer a informaГЦo correta.				Ё╠╠
╠╠ЁMariana M.  	Ё02/12/2015ЁTTQUQR          ЁAjustado filtro da CoparticipaГЦo na funГaoЁ╠╠
╠╠Ё				Ё		   Ё				ЁGPE_DEP para que seja possivel escolher so-Ё╠╠
╠╠Ё				Ё		   Ё				Ёmente os dependentes que estЦo vinculados  Ё╠╠
╠╠Ё				Ё		   Ё				Ёno determinado fornecedor					Ё╠╠
╠╠ЁRenan Borges	Ё10/10/2016ЁTVVURD 			ЁAjuste para ao lanГar uma cooparticipaГЦo, Ё╠╠
╠╠Ё				Ё		   Ё				Ёseja realizada a busca do dependente no hisЁ╠╠
╠╠Ё				Ё		   Ё				ЁtСrico dos planos, de acordo com as informaЁ╠╠
╠╠Ё				Ё		   Ё				ЁГУes geradas pelo sistema no fechamento da Ё╠╠
╠╠Ё				Ё		   Ё				Ёfolha do mes de vencimento do perМodo.     Ё╠╠
╠╠юдддддддддддддаддддддддддаддддддддддддддддаддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function GPEA003()
	Local oMBrowse
	Local cFiltraRh
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica existencia da nova tabela de Lancamento de Co-participacao e	Ё
	//Ё Reembolso - RHO. Se Nao Existir apresenta mensagem informando a neces-	Ё
	//Ё sidade da execucao do update para criacao e aborta o acesso ate que o	Ё
	//Ё update seja executado.													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty( RetTableName( "RHO" ) )
		Aviso( STR0012, STR0013, { STR0014 } ) // "AtenГЦo"## "Execute a opГЦo do compatibilizador referente ao Novo Plano de SaЗde. Para maiores informaГУes, verifique respectivo Boletim TИcnico." ## "OK"
		Return
	EndIf

	//Ajustes
	AjustaSIX()


	oMBrowse := FWMBrowse():New()
	
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //"LanГamento de Co-participaГЦo e Reembolso"

	GpLegMVC(@oMBrowse)	// Adicionar a Legenda no Browse
	
	oMBrowse:ForceQuitButton()					//"Incluir botao de sair" 
	
	/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	cFiltraRh := CHKRH("GPEA003","SRA","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	                           
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
	
Return

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Mauricio TakakuraЁ Data Ё13/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCriacao do Menu do Browse.                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE OemToAnsi(STR0002)  ACTION "PESQBRW"         		OPERATION 1 ACCESS 0 DISABLE MENU 	//'Pesquisar' 
	ADD OPTION aRotina TITLE OemToAnsi(STR0003)  ACTION "VIEWDEF.GPEA003" 		OPERATION 2 ACCESS 0 				//'Visualizar'
	ADD OPTION aRotina TITLE OemToAnsi(STR0004)  ACTION "VIEWDEF.GPEA003" 		OPERATION 4 ACCESS 0				//'LanГamentos'
	ADD OPTION aRotina TITLE OemToAnsi(STR0005)  ACTION "VIEWDEF.GPEA003" 		OPERATION 5 ACCESS 0				//'Excluir'
								
Return aRotina
	
/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ModelDef 		ЁAutorЁ  Mauricio TakakuraЁ Data Ё13/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Modelagem da gravacao.                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ModelDef()

	Local oModel
	Local oStructSRA
	Local oStructRHO	// Lancamentos de Co-participacao e Reembolso
	
	// Criacao do Objeto de Modelagem de dados //	
	oModel     := MPFormModel():New("GPEA003")
	oModel:SetDescription( OemToAnsi(STR0001) ) //"LanГamento de Co-participaГЦo e Reembolso"
    
	// Cabecalho de dados - SRA (Funcionario)//
	oStructSRA := FWFormStruct(1, "SRA",  { |cCampo| Gpa003SRAStru(cCampo) })
	oModel:AddFields("GPEA003_MSRA", NIL, oStructSRA )
	oModel:GetModel( "GPEA003_MSRA" ):SetDescription( OemToAnsi(STR0001) ) //"LanГamento de Co-participaГЦo e Reembolso"
	oModel:GetModel('GPEA003_MSRA'):SetOnlyQuery(.T.)
	oModel:GetModel('GPEA003_MSRA'):SetOnlyView(.T.)

	// Estrutura de campos do Model - RHO - "LanГamento de Co-participaГЦo e Reembolso" //
	oStructRHO := FWFormStruct(1, "RHO")
	oStructRHO:SetProperty( "RHO_CODIGO", MODEL_FIELD_WHEN, { |oModel| When_NotEdit(oModel, "GPEA003_MRHO") } )
	oModel:AddGrid("GPEA003_MRHO", "GPEA003_MSRA", oStructRHO,, { |oModel| RHO_LinhaOK(oModel) } )
	oModel:GetModel( "GPEA003_MRHO" ):SetUniqueLine( { 'RHO_DTOCOR', 'RHO_TPFORN', 'RHO_CODFOR', 'RHO_ORIGEM','RHO_CODIGO','RHO_PD','RHO_COMPPG' } )
	
	oModel:GetModel( "GPEA003_MRHO" ):SetDescription( OemToAnsi(STR0001) ) //"LanГamento de Co-participaГЦo e Reembolso" //
	oModel:GetModel( "GPEA003_MRHO" ):SetOptional( .T. )

	oModel:SetRelation( "GPEA003_MRHO", { { "RHO_FILIAL", 'xFilial( "SRA" )' }, { "RHO_MAT", 'SRA->RA_MAT' }}, RHO->( IndexKey( 1 ) ) )

Return( oModel )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ViewDef  		ЁAutorЁ  Mauricio TakakuraЁ Data Ё13/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Interface com o Usuario                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ViewDef()
	Local oView 
	Local oModel
	Local oStructSRA
	Local oStructRHO

	// Vincular o View ao Model //
	oModel := FWLoadModel("GPEA003")

	// Criacao da Interface //
	oView := FWFormView():New()
	oView:SetModel(oModel)

	// Criacao do Cabecalho - SRA (Funcionario) //
	oStructSRA := FWFormStruct(2, "SRA", { |cCampo| Gpa003SRAStru(cCampo) })
	oStructSRA:SetNoFolder()
	oView:AddField("GPEA003_VSRA", oStructSRA, "GPEA003_MSRA" )
	
	// Criacao do Cabecalho - RHO - "LanГamento de Co-participaГЦo e Reembolso" //
	oStructRHO 	:= FWFormStruct(2, "RHO")
	oStructRHO:RemoveField( "RHO_MAT" )

	oView:AddGrid("GPEA003_VRHO", oStructRHO, "GPEA003_MRHO" )

	// Desenho da Tela //
	oView:CreateHorizontalBox("SRA_HEAD", 12)
	oView:CreateHorizontalBox("RHO_LANC", 88)
	
	oView:SetOwnerView( "GPEA003_VSRA", "SRA_HEAD" )
	oView:SetOwnerView( "GPEA003_VRHO", "RHO_LANC" )
		
Return oView

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё Gpa003SRAStru	ЁAutorЁ  Mauricio TakakuraЁ Data Ё13/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁSelecionar os campos para a estrutura do SRA                Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA002                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function Gpa003SRAStru( cCampo )
	Local lRet := .F.
	
	cCampo := AllTrim( cCampo )
	If cCampo $ 'RA_MAT*RA_NOME*RA_ADMISSA' 
		lRet := .T.
	EndIf
	
Return lRet

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё When_NotEdit   ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁPermite somente digitacao em inclusao                       Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function When_NotEdit(oStruct, cModel)
	Local lRet	:= .T.
	
	cOrigem := oStruct:GetValue( "RHO_ORIGEM" )
	                                   
	If cOrigem == "1"
		lRet := .F.
	EndIf

Return( lRet )


/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё RHO_LinhaOK	ЁAutorЁ  Mauricio TakakuraЁ Data Ё16/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValidacao da Linha OK                                       Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function RHO_LinhaOK(oStruct)
	Local aArea		:= GetArea()
	
	Local cPerIni	:= ""
	Local cPerFim	:= ""
	Local cCodigo	:= "" 
	Local cDtOcor	:= ""
	Local cSvAlias := ""
	
	Local lRet 		:= .T.
	
	cOrigem	:= oStruct:GetValue( "RHO_ORIGEM" )
	cTpForn	:= oStruct:GetValue( "RHO_TPFORN" )
	cCodigo	:= oStruct:GetValue( "RHO_CODIGO" )
	cCodFor	:= oStruct:GetValue( "RHO_CODFOR" )
	cDtOcor	:= oStruct:GetValue( "RHO_DTOCOR" )
	cDtOcor	:= Substr(DTOS( cDtocor ), 1, 6 )
	
	If cOrigem == "1" 
		DbSelectArea( "RHK" )
		DbSetOrder( RetOrdem( "RHK", "RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR" ) )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor, .F. )
		If Eof() // NЦo achou o registro na RHK entЦo И necessАrio procurar na RHN (HistСrico)
			DbSelectArea( "RHN" )
			DbSetOrder( 1 )
			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
			//Ao realizar o fechamento Mensal o sistema exclui da RHK o plano cujo periodo tenha expirado e o coloca na RHN
			//Se encontrar a Filial e a Matricula na RHN irА procurar o plano correto, que tenha sido Excluido e o tipo de alteraГЦo for VigЙncia
			While !Eof() .AND.;
			RHN->(RHN_FILIAL + RHN_MAT + RHN_OPERAC + RHN_ORIGEM + RHN_TPALT + RHN_TPFORN + RHN_CODFOR) != ;
			SRA->RA_FILIAL  + SRA->RA_MAT + "2" + cOrigem + "04" + cTpForn + cCodFor 
				DbSkip()
			EndDo
			If Eof() //Se nЦo encontrar tanto na RHK quanto na RHN irА informar a mensagem abaixo
				Help(,,'HELP',,OemToAnsi(STR0009),1,0)	//"Plano nЦo cadastrado para o usuario!"
				lRet := .F.
			EndIf
		EndIf
		If !Eof() //Se encontrou ou na RHK ou na RHN irА verificar se a data de Ocorrencia estА de acordo com o periodo do plano
			cSvAlias := Alias() //Se for RHK significa que encontrou nela e nЦo teve a necessidade de procurar na RHN
			lFound := .F.
			//IrА realizar a pesquisa de acordo com a tabela corrente.
			While !Eof() .and. (If(cSvAlias == "RHK",(RHK->(RHK_FILIAL + RHK_MAT + RHK_TPFORN + RHK_CODFOR ) == SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor),;
				(RHN->(RHN_FILIAL + RHN_MAT + RHN_TPFORN + RHN_CODFOR) == SRA->RA_FILIAL  + SRA->RA_MAT + cTpForn + cCodFor))		)
				If cSvAlias == "RHK"
					cPerIni := Substr(RHK->RHK_PERINI,3,4) + Substr( RHK->RHK_PERINI,1,2)
					cPerFim	:= Substr(RHK->RHK_PERFIM,3,4) + Substr( RHK->RHK_PERFIM,1,2)
				Else
					If RHN->(RHN_OPERAC + RHN_ORIGEM + RHN_TPALT) == "2" + cOrigem + "04" 
						cPerIni := Substr(RHN->RHN_PERINI,3,4) + Substr( RHN->RHN_PERINI,1,2)
						cPerFim	:= Substr(RHN->RHN_PERFIM,3,4) + Substr( RHN->RHN_PERFIM,1,2)
					Else
						( cSvAlias )->( DbSkip() )	
						Loop
					EndIf	
				EndIf
				If (cDtOcor >= cPerIni .And. (Empty(cPerFim) .Or. cDtOcor <= cPerFim))
					lFound := .T.
					Exit
				EndIf
				( cSvAlias )->( DbSkip() )	
			EndDo
			If !lFound 
				Help(,,'HELP',,OemToAnsi(STR0010),1,0)	//"Data da OcorrЙncia esta fora do PerМodo de validade do Plano Ativo!"
				lRet := .F.
			EndIf		
		EndIf
	ElseIf cOrigem == "2"
		DbSelectArea( "RHL" )
		DbSetOrder( RetOrdem( "RHL", "RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO" ) )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor + cCodigo, .F. )
		If Eof() // NЦo achou o registro na RHL entЦo И necessАrio procurar na RHN (HistСrico)
			DbSelectArea( "RHN" )
			DbSetOrder( 1 )
			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
			//Ao realizar o fechamento Mensal o sistema exclui da RHL o plano cujo periodo tenha expirado e o coloca na RHN
			//Se encontrar a Filial e a Matricula na RHN irА procurar o plano correto, que tenha sido Excluido e o tipo de alteraГЦo for VigЙncia
			While !Eof() .AND.;
			RHN->(RHN_FILIAL + RHN_MAT + RHN_OPERAC + RHN_ORIGEM + RHN_TPALT + RHN_TPFORN + RHN_CODFOR) != ;
			SRA->RA_FILIAL  + SRA->RA_MAT + "2" + cOrigem + "04" + cTpForn + cCodFor 
				DbSkip()
			EndDo
			If Eof() //Se nЦo encontrar tanto na RHL quanto na RHN irА informar a mensagem abaixo
				Help(,,'HELP',,OemToAnsi(STR0009),1,0)	//"Plano nЦo cadastrado para o usuario!"
				lRet := .F.
			EndIf
		EndIf
		If !Eof() //Se encontrou ou na RHL ou na RHN irА verificar se a data de Ocorrencia estА de acordo com o periodo do plano
			cSvAlias := Alias() //Se for RHL significa que encontrou nela e nЦo teve a necessidade de procurar na RHN
			lFound := .F.
			//IrА realizar a pesquisa de acordo com a tabela corrente.
			While !Eof() .and. (If(cSvAlias == "RHL",(RHL->(RHL_FILIAL + RHL_MAT + RHL_TPFORN + RHL_CODFOR ) == SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor),;
				(RHN->(RHN_FILIAL + RHN_MAT + RHN_OPERAC + RHN_ORIGEM + RHN_TPALT + RHN_TPFORN + RHN_CODFOR) == SRA->RA_FILIAL  + SRA->RA_MAT + "2" + cOrigem + "04" + cTpForn + cCodFor))		)
				If cSvAlias == "RHL"
					cPerIni := Substr(RHL->RHL_PERINI,3,4) + Substr( RHL->RHL_PERINI,1,2)
					cPerFim	:= Substr(RHL->RHL_PERFIM,3,4) + Substr( RHL->RHL_PERFIM,1,2)
				Else
					If RHN->(RHN_OPERAC + RHN_ORIGEM + RHN_TPALT) == "2" + cOrigem + "04" 
						cPerIni := Substr(RHN->RHN_PERINI,3,4) + Substr( RHN->RHN_PERINI,1,2)
						cPerFim	:= Substr(RHN->RHN_PERFIM,3,4) + Substr( RHN->RHN_PERFIM,1,2)
					Else
						( cSvAlias )->( DbSkip() )	
						Loop
					EndIf	
				EndIf
				If (cDtOcor >= cPerIni .And. (Empty(cPerFim) .Or. cDtOcor <= cPerFim))
					lFound := .T.
					Exit
				EndIf
				( cSvAlias )->( DbSkip() )	
			EndDo
			If !lFound 
				Help(,,'HELP',,OemToAnsi(STR0010),1,0)	//"Data da OcorrЙncia esta fora do PerМodo de validade do Plano Ativo!"
				lRet := .F.
			EndIf		
		EndIf
	ElseIf cOrigem == "3"
		DbSelectArea( "RHM" )
		DbSetOrder( RetOrdem( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO" ) )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor + cCodigo, .F. )
		If Eof() // NЦo achou o registro na RHM entЦo И necessАrio procurar na RHN (HistСrico)
			DbSelectArea( "RHN" )
			DbSetOrder( 1 )
			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
			//Ao realizar o fechamento Mensal o sistema exclui da RHM o plano cujo periodo tenha expirado e o coloca na RHN
			//Se encontrar a Filial e a Matricula na RHN irА procurar o plano correto, que tenha sido Excluido e o tipo de alteraГЦo for VigЙncia
			While !Eof() .AND.;
			RHN->(RHN_FILIAL + RHN_MAT + RHN_OPERAC + RHN_ORIGEM + RHN_TPALT + RHN_TPFORN + RHN_CODFOR) != ;
			SRA->RA_FILIAL  + SRA->RA_MAT + "2" + cOrigem + "04" + cTpForn + cCodFor 
				DbSkip()
			EndDo
			If Eof() //Se nЦo encontrar tanto na RHM quanto na RHN irА informar a mensagem abaixo
				Help(,,'HELP',,OemToAnsi(STR0009),1,0)	//"Plano nЦo cadastrado para o usuario!"
				lRet := .F.
			EndIf
		EndIf
		If !Eof() //Se encontrou ou na RHM ou na RHN irА verificar se a data de Ocorrencia estА de acordo com o periodo do plano
			cSvAlias := Alias() //Se for RHM significa que encontrou nela e nЦo teve a necessidade de procurar na RHN
			lFound := .F.
			//IrА realizar a pesquisa de acordo com a tabela corrente.
			While !Eof() .and. (If(cSvAlias == "RHM",(RHM->(RHM_FILIAL + RHM_MAT + RHM_TPFORN + RHM_CODFOR ) == SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor),;
				(RHN->(RHN_FILIAL + RHN_MAT + RHN_OPERAC + RHN_ORIGEM + RHN_TPALT + RHN_TPFORN + RHN_CODFOR) == SRA->RA_FILIAL  + SRA->RA_MAT + "2" + cOrigem + "04" + cTpForn + cCodFor))		)
				If cSvAlias == "RHM"
					cPerIni := Substr(RHM->RHM_PERINI,3,4) + Substr( RHM->RHM_PERINI,1,2)
					cPerFim	:= Substr(RHM->RHM_PERFIM,3,4) + Substr( RHM->RHM_PERFIM,1,2)
				Else
					If RHN->(RHN_OPERAC + RHN_ORIGEM + RHN_TPALT) == "2" + cOrigem + "04" 
						cPerIni := Substr(RHN->RHN_PERINI,3,4) + Substr( RHN->RHN_PERINI,1,2)
						cPerFim	:= Substr(RHN->RHN_PERFIM,3,4) + Substr( RHN->RHN_PERFIM,1,2)
					Else
						( cSvAlias )->( DbSkip() )	
						Loop
					EndIf	
				EndIf
				If (cDtOcor >= cPerIni .And. (Empty(cPerFim) .Or. cDtOcor <= cPerFim))
					lFound := .T.
					Exit
				EndIf
				( cSvAlias )->( DbSkip() )	
			EndDo
			If !lFound 
				Help(,,'HELP',,OemToAnsi(STR0010),1,0)	//"Data da OcorrЙncia esta fora do PerМodo de validade do Plano Ativo!"
				lRet := .F.
			EndIf		
		EndIf
	EndIf	

	RestArea( aArea )

Return( lRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё GPA003_Cod	    ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValidacao do campo Codigo                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function GPA003_Cod()
	Local aArea		:= GetArea()
	
	Local cOrigem 	:= ""
	Local cTpForn	:= ""
	Local cCodFor	:= ""
	
	Local lRet		:= .F.
	
	Local oModel 		:= FWModelActive()
	Local oStruct		:= oModel:GetModel( "GPEA003_MRHO" )
	
	cOrigem := oStruct:GetValue( "RHO_ORIGEM" )
	               
	If cOrigem == "2"
		DbSelectArea( "SRB" )
		DbSetOrder( 1 )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
		While SRB->( !EOF() ) .and. SRB->RB_FILIAL + SRB->RB_MAT == SRA->RA_FILIAL + SRA->RA_MAT 
			If SRB->RB_COD == M->RHO_CODIGO
				lRet := .T.
				Exit
			EndIf
			SRB->( DbSkip() )
		EndDo
		If !lRet
			Help(,,'HELP',,OemToAnsi(STR0006),1,0)	//"Codigo informado nЦo cadastrado!"
		Else
			oStruct:SetValue("RHO_NOME", SRB->RB_NOME )
		EndIf	
	ElseIf cOrigem == "3"
		cTpForn	:= oStruct:GetValue( "RHO_TPFORN" )
		cCodFor	:= oStruct:GetValue( "RHO_CODFOR" )
		DbSelectArea( "RHM" )
		DbSetOrder( RetOrdem( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO" ) )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor + M->RHO_CODIGO, .F. )
		If Eof()
			Help(,,'HELP',,OemToAnsi(STR0006),1,0)	//"Codigo informado nЦo cadastrado!"
		Else
			oStruct:SetValue( "RHO_NOME", RHM->RHM_NOME )
			lRet := .T.
		EndIf
		
	EndIf
	
	RestArea( aArea )
	
Return( lRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё InitNome_A003  ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁInicializador Padrao Nome                                   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function InitNome_A003()
	Local aArea		:= GetArea()
	
	Local cOrigem 	:= ""
	Local cTpForn	:= ""
	Local cCodFor	:= ""
	
	Local cRet		:= ""
	
	Local lRet
	
	Local oModel 		:= FWModelActive()
	Local oStruct		:= oModel:GetModel( "GPEA003_MRHO" )
	
	If oStruct:GetLine() > 0
 
		cRet := SRA->RA_NOME
		Return( cRet )

	EndIf
	
	cOrigem := RHO->RHO_ORIGEM
		
	If cOrigem == "1" .Or. Empty( cOrigem )
		cRet := SRA->RA_NOME
	ElseIf cOrigem == "2"
		DbSelectArea( "SRB" )
		DbSetOrder( 1 )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
		While SRB->( !EOF() ) .and. SRB->RB_FILIAL + SRB->RB_MAT == SRA->RA_FILIAL + SRA->RA_MAT 
			If SRB->RB_COD == RHO->RHO_CODIGO
				lRet := .T.
				Exit
			EndIf
			SRB->( DbSkip() )
		EndDo
		If !lRet
			cRet := OemToAnsi( STR0007 ) // "CODIGO NAO CADASTRADO" 
		Else
			cRet := SRB->RB_NOME
		EndIf	
	ElseIf cOrigem == "3"
		cTpForn	:= RHO->RHO_TPFORN
		cCodFor	:= RHO->RHO_CODFOR
		DbSelectArea( "RHM" )
		DbSetOrder( RetOrdem( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO" ) )
		DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTpForn + cCodFor + RHO->RHO_CODIGO, .F. )
		If Eof()
			cRet := OemToAnsi( STR0007 ) // "CODIGO NAO CADASTRADO" 
		Else
			cRet := RHM->RHM_NOME
		EndIf
		
	EndIf
	
	RestArea( aArea )

Return( cRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё GPA003_PD	    ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValidacao do campo de Verba - Gatilho                       Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function GPA003_PD()
	Local aArea		:= GetArea()
	
	Local oModel 		:= FWModelActive()
	Local oStruct		:= oModel:GetModel( "GPEA003_MRHO" )
	Local nTamPD		:= GetSx3Cache("RV_COD", "X3_TAMANHO")
	
	lRet := ExistCpo( "SRV" )
	
	If lRet
		DbSelectArea( "SRV" )
		DbSetOrder( RetOrdem( "SRV", "RV_FILIAL+RV_COD" ) )
		DbSeek( xFilial( "SRV" ) + M->RHO_PD, .F. )
		oStruct:LoadValue("RHO_DESCPD", SRV->RV_DESC )
	Else
		oStruct:LoadValue("RHO_DESCPD", Space(nTamPD))
	EndIf
	RestArea( aArea )
	
Return( lRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё A003_COMP		ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValidacao da Competencia de Pagamento                       Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function A003_COMP()
	Local aArea		:= GetArea()
	
	Local lRet		:= .T.
	
    Local cFOLMES 	:= SuperGetMV("MV_FOLMES",.F.)//Tempo para atualizacao do painel
    
    If M->RHO_COMPPG < cFOLMES
    	Help(,,'HELP',,OemToAnsi(STR0008),1,0)	//"Competencia de Pagamento devera ser igual ou maior a Competencia da Folha!"
    	lRet := .F.
    EndIf
		
	RestArea( aArea )
	
Return( lRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё GPA003_ORIG	ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValidacao da Origem da Informacao                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function GPA003_ORIG()
	Local aArea		:= GetArea()
	
	Local lRet		:= .T.
	
	Local oModel 		:= FWModelActive()
	Local oStruct		:= oModel:GetModel( "GPEA003_MRHO" )

	oStruct:LoadValue("RHO_CODIGO", Space(GetSx3Cache("RHO_CODIGO", "X3_TAMANHO"))  )
	oStruct:LoadValue("RHO_NOME", Space(GetSx3Cache("RHO_NOME", "X3_TAMANHO")) )
	If M->RHO_ORIGEM == "1"
		oStruct:LoadValue("RHO_NOME", SRA->RA_NOME )
	EndIf

	RestArea( aArea )
	
Return( lRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё InitPD_A003    ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁInicializador Padrao Verba                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function InitPD_A003()
	Local aArea		:= GetArea()
	
	Local cRet		:= ""
	
	Local oModel 		:= FWModelActive()
	Local oStruct		:= oModel:GetModel( "GPEA003_MRHO" )
	
	If oStruct:GetLine() > 0
 
		cRet := Space(GetSx3Cache("RV_DESC", "X3_TAMANHO"))
		Return( cRet )

	EndIf

	cRet := fDesc( "SRV" , RHO->RHO_PD, "RV_DESC" )

	RestArea( aArea )

Return( cRet )

/*                                	
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё GPE_DEPAGR     ЁAutorЁ  Mauricio TakakuraЁ Data Ё14/10/2011Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁConsulta Padrao para direcionar ao Dependente ou Agregado   Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA003                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function GPE_DEPAGR()

	Local cOrigem	:= ""

	Local lRet 			:= .T.
	
	Local oModel 		:= FWModelActive()
	Local oStruct
	
	Private cTpForn	:= "" 
	Private cCodFor	:= ""
	
	If ReadVar() == "M->RHO_CODIGO"
		oStruct	:= oModel:GetModel( "GPEA003_MRHO" )
		cOrigem := oStruct:GetValue( "RHO_ORIGEM" )
		cTpForn	:= oStruct:GetValue( "RHO_TPFORN" )
		cCodFor	:= oStruct:GetValue( "RHO_CODFOR" )
	ElseIf ReadVar() == "M->RHN_CODIGO"
		oStruct	:= oModel:GetModel( "GPEA002_MRHN" )
		cOrigem := oStruct:GetValue( "RHN_ORIGEM" )
		cTpForn	:= oStruct:GetValue( "RHN_TPFORN" )
		cCodFor	:= oStruct:GetValue( "RHN_CODFOR" )
	EndIf
	If cOrigem == "2"
		lRet := GPE_DEP()
		If !lRet 
			VAR_IXB := Space(GetSx3Cache("RHL_CODIGO", "X3_TAMANHO"))
		EndIf
	Elseif cOrigem == "3"
	
		lRet := ConPad1(,,,"RHM" )
		If lRet 
			VAR_IXB := RHM->RHM_CODIGO
		Else
			VAR_IXB := Space(GetSx3Cache("RHM_CODIGO", "X3_TAMANHO"))
		EndIf
	EndIf
    
Return(lRet)


/*/{Protheus.doc}AjustaSIX
Cria indice na Tabela SRB
@Author CМcero Alves 
@Since 13/04/2015
@version P11.8
/*/
Static Function AjustaSIX()

	Local aArea 	:= GetArea()
	Local aAreaSIX	:= SIX->( GetArea() ) 
	Local aCampos 	:= {}
	Local nI
		
	SIX->( DbSetorder(1) )
		
	If SIX->( ! dbSeek( "SRB" + "2" ) )	
		aAdd( aCampos, {"SRB", "2", "RB_FILIAL+RB_MAT+RB_COD", "Matricula+Seq.Dep.", "Matricula+Sec. Depend.", "Registration+Sec. Depend.", "S", "", "", "S"})			
		
				
		For nI := 1 To Len( aCampos )
			SIX->( Reclock("SIX", .T.) )
			SIX->INDICE   := aCampos[nI, 1]
			SIX->ORDEM    := aCampos[nI, 2]
			SIX->CHAVE     := aCampos[nI, 3]
			SIX->DESCRICAO  := aCampos[nI, 4]
			SIX->DESCSPA  := aCampos[nI, 5]
			SIX->DESCENG := aCampos[nI, 6]
			SIX->PROPRI := aCampos[nI, 7]
			SIX->F3  := aCampos[nI, 8]
			SIX->NICKNAME := aCampos[nI, 9]
			SIX->SHOWPESQ := aCampos[nI, 10]
			SIX->( MsUnlock() ) 
		Next nI	
	Endif	 
		
	RestArea(aAreaSIX) 
	RestArea(aArea)

Return

/*/{Protheus.doc}GPE_DEP
Consulta padrЦo para planos ativos dos dependentes
@Author CМcero Alves
@Since 14/04/2015
@Version P11.8
/*/
Function GPE_DEP()
	
	Local aArea		:= GetArea()
	Local aObjCoords:= {}
	Local aAdvSize	:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize 	:= {}
	Local lOK     	:= .F.
	Local lPerComp	:= Empty(xFilial("RHL"))
	Local nPosLbxA	:= 0.00
	Local oDlg		:= NIL
	Local oLbxA		:= NIL
	Local nOpca		:= 0
	Local bSet15 := {|| NIL}
	Local bSet24 := {|| NIL}  
		
	Local oModel 	:= FWModelActive()
	Local oStructG
	Local oStructH
	
	Local cMat := ""
	Local cTpForn	:= "" 
	Local cCodFor	:= ""
	Local cNome := ""
	Local cCodigo := ""
	local Filial := ""
	
	aLbxA := {}
	
	VAR_IXB := ""   
		
	oStructG:= oModel:GetModel( "GPEA003_MRHO" )
	oStructH:= oModel:GetModel( "GPEA003_MSRA" )
	
	cMat := oStructH:GetValue( "RA_MAT" )
	
	cTpForn	:= oStructG:GetValue( "RHO_TPFORN" )
	cCodFor	:= oStructG:GetValue( "RHO_CODFOR" )

	
	dbSelectArea("RHL")
	RHL->(dbSetOrder(1))
		
	if RHL->(dbSeek(xFilial("RHL") + cMat + cTpForn + cCodFor))
	
		While RHL->(! EOF()).AND. RHL_MAT == cMat .and. RHL_TPFORN = cTpForn .and. RHL_CODFOR = cCodFor
			
			Filial := RHL_FILIAL
			cCodigo := RHL_CODIGO
			
			dbSelectArea("SRB")
			SRB->(dbSetOrder(2))
				If SRB->(dbSeek(xFilial("SRB") + cMat + cCodigo))
					cNome := RB_NOME
				EndIf
			SRB->(dbCloseArea())
			
				
			if lPerComp
				aAdd( aLbxA, { RHL_CODIGO,  cNome} ) 
			else
				aAdd( aLbxA, { Filial, cCodigo, cNome } ) 
			EndIf
			RHL->(dbSkip())
		EndDo
	Endif
	
	RHL->(dbCloseArea()) 
	
	dbSelectArea("RHN")
	RHN->(dbSetOrder(1))
	
	if RHN->(dbSeek(xFilial("RHN") + cMat))
	
		While RHN->(! EOF()).AND. RHN_MAT == cMat 
		
			If RHN_TPFORN = cTpForn .and. RHN_CODFOR = cCodFor .and. (RHN->RHN_OPERAC + RHN->RHN_ORIGEM + RHN->RHN_TPALT == "2"+ "2" + "04")
				 
				Filial := RHN_FILIAL
				cCodigo := RHN_CODIGO
				
				dbSelectArea("SRB")
				SRB->(dbSetOrder(2))
					If SRB->(dbSeek(xFilial("SRB") + cMat + cCodigo))
						cNome := RB_NOME
					EndIf
				SRB->(dbCloseArea())
				
					
				if lPerComp
					aAdd( aLbxA, { RHN_CODIGO,  cNome} ) 
				else
					aAdd( aLbxA, { Filial, cCodigo, cNome } ) 
				EndIf
				
			EndIf
			RHN->(dbSkip())
		EndDo
	Endif
	
	RHN->(dbCloseArea()) 
	
	If Empty(aLbxA)
		If lPerComp
			aAdd( aLbxA , {'',''} )
		Else
			aAdd( aLbxA , {'','',''} )
		EndIf
	EndIf
	
	
	aAdvSize		:= MsAdvSize( , .T., 390)
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 15 , 5 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
	
	
	//Abaixo utilizamos o tamanho da janela como na versЦo 10, pois cada objeto tem seu posicionamento especМfico, 
	//o cada qual eh realocado conforme a resoluГЦo da tela do usuАrio 
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0016 ) PIXEL		// "Planos ativos dependentes"
	    
	    If lPerComp
			@ aObjSize[1,1], aObjSize[1,2] LISTBOX oLbxA FIELDS HEADER GetSx3Cache("RHL_CODIGO", "X3_TITULO"), GetSx3Cache("RHL_NOME", "X3_TITULO"),;
			SIZE 290,130 OF oDlg PIXEL ON DBLCLICK ( lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End() )
		Else
			@ aObjSize[1,1], aObjSize[1,2] LISTBOX oLbxA FIELDS HEADER GetSx3Cache("RHL_FILIAL", "X3_TITULO"),GetSx3Cache("RHL_CODIGO", "X3_TITULO"), GetSx3Cache("RHL_NOME", "X3_TITULO"),;
			SIZE 290,130 OF oDlg PIXEL ON DBLCLICK ( lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End() )
		EndIf
		
		oLbxA:SetArray(aLbxA)
		If lPerComp
			oLbxA:bLine := { || {aLbxA[oLbxA:nAt,1],aLbxA[oLbxA:nAt,2]}}
		Else
			oLbxA:bLine := { || {aLbxA[oLbxA:nAt,1], aLbxA[oLbxA:nAt,2], aLbxA[oLbxA:nAt,3]}}
		EndIf
		
		bSet15 := { || nOpca := 1, lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End()}
		bSet24 := { || nOpca := 0, lOk := .F., oDlg:End() }
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg, bSet15, bSet24))
	
	If lOk 
		If lPerComp
			VAR_IXB	:= aLbxA[nPosLbxA,1]
		Else
			VAR_IXB	:= aLbxA[nPosLbxA,2]
		EndIf
	EndIf

	RestArea( aArea )
	
Return lOk


