#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"


static  oBrwTab := nil

Static cAliasTab := 'XGF'
Static cAliasTabI := 'XGI'
Static aVl := {"C=Compras", "G=GFE"}

//---------------------------------
/*
/{Protheus.doc}GFEX020
A função tem GFEX020() tem como objetivo:
1) Criar o Browser para representar os dados na GRID
@param
@author Marcelo R. Ferrari
@version P11
@since 28/04/2014
@return Retorna um boolean para a validacao
*/
//---------------------------------
function GFEX020()
	Local aColsTab := {}
	Local aColsTabI := {}
	
	X020CRTB(cAliasTab, cAliasTabI, .F.)

	Aadd(aColsTab, {"Filial",				"XGF_FILIAL"    ,"C" , 100, 0, '@!' } )
	Aadd(aColsTab, {"Cod. nao Listado",	"XGF_CHAR01"    ,"C" , 10, 0, '@!' } )
	Aadd(aColsTab, {"Cod. nao Listado",	"XGF_CHAR05"    ,"C" , 10, 0, '@!' } )

	dbSelectArea( cAliasTab )
	(cAliasTab)->(dbsetorder(1))

	oBrwTab := FWMBrowse():New()
	obrwtab:settemporary(.T.)

	oBrwTab:SetAlias(cAliasTab)
	oBrwTab:SetFields(aColsTab)

	oBrwTab:SetMenuDef('GFEX020')
	oBrwTab:SetProfileID('1')
	oBrwTab:DisableDetails()

	oBrwTab:SetDescription( "Relacionar CFOP com Tipo de Integração" )
	oBrwTab:DisableDetails()

	oBrwTab:Activate()

	delTabTmp('XGF')
	delTabTmp('XGI')
	dbClearAll()
return nil

/*
{Protheus.doc}
A função tem X020CRTB() tem como objetivo:
1) Criar a tabela que vai alimentar a GRId
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 01/04/2013
@return Retorna um boolean para a validacao
*/
static Function X020CRTB(cAlias1, cAlias2, lReload)
	Local cAlias := GetNextAlias()
//	Local cAliasI := GetNextAlias()
	Local aArrayTab  := {}
	Local aCpoTab := {}

	Local aArrayTabI  := {}
	Local aCpoTabI := {}

	Local cKey := ""
	Local cDescr := "" //{"C=Compras", "G=GFE" }
	
	
	Default lReload := .F.

	cQuery	:=	" select GW0.GW0_FILIAL, " +;
				"        GW0.GW0_TABELA, " +;
				"        GW0.GW0_CHAVE,  " +;
				"        GW0.GW0_CHAR01, " +;
				"        GW0.GW0_CHAR02, " +;
				"        GW0.GW0_CHAR03, " +;
				"        GW0.GW0_CHAR04  " +;
				" from " + RetSqlName("GW0") + " GW0 " + ;
				" where GW0.GW0_TABELA = 'INTTOTVSCOLAB' "// +;
				//" and GW0.GW0_CHAVE = '001' "

	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.F.,.T.)

	dbSelectArea(cAlias)
	(cAlias)->( dbGoTop() )
	While !(cAlias)->( Eof() )
		If alltrim((cAlias)->GW0_CHAVE) == "001"
			
			If AllTrim((cAlias)->GW0_CHAR01) == "C"
				cDescr := "Compras"
			ElseIf AllTrim((cAlias)->GW0_CHAR01) == "G"
				cDescr := "GFE"
			Else
				cDescr := " "
			EndIf
			
			AAdd(aArrayTab,{alltrim((cAlias)->GW0_FILIAL),;
			                alltrim((cAlias)->GW0_TABELA),;
			                alltrim((cAlias)->GW0_CHAVE),;
			                alltrim((cAlias)->GW0_CHAR01),;
			                cDescr ;
			})
		Else
			AAdd(aArrayTabI,{alltrim((cAlias)->GW0_FILIAL), ;
				              alltrim((cAlias)->GW0_TABELA), ;
				              alltrim((cAlias)->GW0_CHAVE), ;
				              alltrim((cAlias)->GW0_CHAR02), ;
				              alltrim((cAlias)->GW0_CHAR03), ;
				              alltrim((cAlias)->GW0_CHAR04) ;
			})
		EndIf
		(cAlias)->(dbSkip())
	Enddo
	(cAlias)->( DBCloseArea())

	AAdd(aCpoTab,{'XGF_FILIAL'	,'C', 100 ,0})
	AAdd(aCpoTab,{'XGF_TABELA'	,'C', 20, 0})
	AAdd(aCpoTab,{'XGF_CHAVE'	,'C', 05, 0})
	AAdd(aCpoTab,{'XGF_CHAR01'	,'C', 10, 0})
	AAdd(aCpoTab,{'XGF_CHAR05'	,'C', 10, 0})
	
	If !lReload
	   cAlias1 := criaTabTmp(aCpoTab,{'XGF_FILIAL+XGF_TABELA+XGF_CHAVE'}, cAlias1 )
	EndIf
   	cAlias1 := MCargDad(cAlias1,aArrayTab, aCpoTab)

	AAdd(aCpoTabI,{'XGI_FILIAL'	,'C', 100 ,0})
	AAdd(aCpoTabI,{'XGI_TABELA'	,'C', 20, 0})
	AAdd(aCpoTabI,{'XGI_CHAVE'	,'C', 05, 0})
	AAdd(aCpoTabI,{'XGI_CHAR02'	,'C', 1, 0})
	AAdd(aCpoTabI,{'XGI_CHAR03'	,'C', 10, 0})
	AAdd(aCpoTabI,{'XGI_CHAR04'	,'C', 10, 0})

	If !lReload
	   cAlias2 := criaTabTmp(aCpoTabI, {'XGI_FILIAL+XGI_TABELA+XGI_CHAVE'}, cAlias2 )
	EndIf
   	cAlias2 := MCargDad(cAlias2, aArrayTabI, aCpoTabI)

Return .T.


Static Function MCargDad(cAliasTab,arrayDados, arrayCampos)

	Local nCont := 0
	Local nCont1   := 0
	Local cValor := ''

	//-------------------------------------------------------------------
	// Limpa tabela temporária
	//-------------------------------------------------------------------
	dbSelectArea(cAliasTab)
	(cAliasTab)->( dbSetOrder(1) )
	ZAP

	//-------------------------------------------------------------------
	// Carga de dados
	//-------------------------------------------------------------------
	For nCont := 1 To Len(arrayDados)
		RecLock(cAliasTab,.T.)
		For nCont1 := 1 To Len(arrayCampos)
			cValor := arrayDados[nCont,nCont1]
			(cAliasTab)->&(arrayCampo[nCont1,1]) := cValor 
		Next
		MsUnLock(cAliasTab)
	Next
	dbGoTop()
Return cAliasTab

//////////////////////////////////////////////////

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Marcelo R. Ferrari
@since: 	08/06/2010
@Uso: 		
*/
Static Function ModelDef()
	Local oModel
	Local cTab := "INTTOTVSCOLAB"
	Local cSeq := '001'
	//Local oStruXG01 := FWFormStruct( 1, cAliasTab /*"XGF"*/ )
	//Local oStruXG02 := FWFormStruct( 1, cAliasTabI /*"XGI"*/ )
	
	//Model tabela temporária
	Local oStrTabXGF := FWFormModelStruct():New()
	Local oStrTabXGI := FWFormModelStruct():New()
	
	//TABELA CABEÇALO 
	oStrTabXGF:AddTable(cAliasTab /*'XGF'*/, {'XGF_FILIAL', 'XGF_TABELA', 'XGF_CHAVE'}, "CFOP x CT-e")
	oStrTabXGF:AddIndex( 1, '01','XGF_FILIAL+XGF_TABELA+XGF_CHAVE','XGF_IN01', '', 'XGF_IN01', .T.)
	
	oStrTabXGF:AddField('Filial',				'Filial',				'XGF_FILIAL',	'C' , 100 ,0 , Nil, {||.T.}, Nil, .F., , .T., .T., .F. )
	oStrTabXGF:AddField('Tabela',				'Tabela',				'XGF_TABELA',	'C' , 20 ,0 , Nil, {||.T.}, Nil, .F., , .T., .T., .F. )
	oStrTabXGF:AddField('Seq.',					'Seq.',				'XGF_CHAVE',	'C' , 05 ,0 , Nil, {||.T.}, Nil, .F., , .T., .T., .F. )
	oStrTabXGF:AddField('Cod. não listado',	'N. Listado',			'XGF_CHAR01',	'C' , 10 ,0 , Nil, {||.T.}, aVl, .F., , .F., .F., .F. )

	
	//TABELA DO GRID
	oStrTabXGI:AddTable(cAliasTabI /*'XGI'*/, {'XGI_FILIAL', 'XGI_TABELA', 'XGI_CHAVE'}, "Temp XGI")
	oStrTabXGI:AddIndex( 1, '01','XGI_FILIAL+XGI_TABELA+XGI_CHAVE','XGI_IN01', '', 'XGI_IN01', .T.)
	
	//                    CTITULO,		CTOOLTIP,		CIDFIELD,		CTIPO,NTAMANHO,NDECIMAL,BVALID,	BWHEN,		AVALUES,	LOBRIGAT,	BINIT,		LKEY,	LNOUPD,	LVIRTUAL,	CVALID 
	oStrTabXGI:AddField('Filial',		'Filial',		'XGI_FILIAL',	'C' , 100 ,		0 , 		Nil,	{||.T.}, 	Nil, 		.F., 		 , 			.F., 	.F., 		.F., 		"" )
	oStrTabXGI:AddField('Tabela',		'Tabela',		'XGI_TABELA',	'C' , 20 ,		0 , 		Nil,	{||.T.}, 	Nil, 		.F., 		{||cTab}, 	.F.,	.F., 		.F., 		"" )
	oStrTabXGI:AddField('Seq.',			'Seq.',		'XGI_CHAVE',	'C' , 05 ,		0 , 		Nil,	{||.T.}, 	Nil, 		.F., 		{||cSeq},	.F., 	.F., 		.F., 		"" )
	oStrTabXGI:AddField('CFOP De',		'CFOP De',		'XGI_CHAR03',	'C' , 10 ,		0 , 		Nil,	{||.T.}, 	Nil, 		.F., 		 , 			.F., 	.F., 		.F., 		"" )
	oStrTabXGI:AddField('CFOP Ate',		'CFOP De',		'XGI_CHAR04',	'C' , 10 ,		0 , 		Nil,	{||.T.}, 	Nil, 		.F., 		 , 			.F., 	.F., 		.F., 		"" )
	oStrTabXGI:AddField('Integra',		'Integra',		'XGI_CHAR02',	'C' , 1 ,		0 , 		Nil,	{||.T.}, 	aVl, 		.F., 		 , 			.F., 	.F., 		.F., 		"" )

/*
	oStruXG02:SetProperty( "XGI_CHAVE", MODEL_FIELD_TAMANHO, 05 )
	oStruXG02:SetProperty( "XGI_CHAR03", MODEL_FIELD_TAMANHO, 10 )
	oStruXG02:SetProperty( "XGI_CHAR04", MODEL_FIELD_TAMANHO, 10 )
	oStruXG02:SetProperty( "XGI_CHAR02", MODEL_FIELD_TAMANHO, 10 )
*/	
	oModel	:= MPFormModel():New( "GFEX020", {| oModel | GFEX020PRE( oModel ) }  , {| oModel | GFEX020POS( oModel ) }, {| oModel | GFEX020CMT( oModel ) } )
	oModel:SetDescription( "Cadastro de CFOP por tipo de integracao" ) //"Entidade"
   
	oModel:AddFields("GFEX020", Nil, oStrTabXGF,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:AddGrid("GFEX020_XGI","GFEX020",oStrTabXGI,   /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	
    //Define a chave primaria utilizada pelo modelo                                                                                                                                                                      
	oModel:SetPrimaryKey({'XGF_FILIAL', 'XGF_TABELA', 'XGF_CHAVE' })  

	oModel:SetRelation("GFEX020_XGI",;
	                   { {"XGI_FILIAL","XGF_FILIAL"},;
	                   	{"XGI_TABELA","XGF_TABELA"};
	                   },"XGI_FILIAL+XGI_TABELA+XGI_CHAVE")

	//Model:SetActivate({|oModel|????LOAD(oModel)})

Return( oModel )


/*
/{Protheus.doc}
ViewDef MVC
@author Fernando da Cruz Pinheiro
@version P12
@Since    02/01/2014
@obs Contrução da Interface
/*/
Static Function ViewDef()
   Local oModel := FWLoadModel('GFEX020')
   Local oStrTabXGF := FWFormViewStruct():New()
   Local oStrTabXGI := FWFormViewStruct():New()
   
   Local oView      := Nil

   oStrTABXGF:AddGroup('GrpNL','Não Listado','',2)
   
   //                  CIDFIELD,		CORDEM,	CTITULO,					CDESCRIC,					AHELP,	CTYPE,	CPICTURE,	BPICTVAR,	CLOOKUP,	LCANCHANGE,	CFOLDER,	CGROUP,	ACOMBOVALUES,	NMAXLENCOMBO,	CINIBROW,	LVIRTUAL,	CPICTVAR,	LINSERTLINE
   oStrTabXGF:AddField('XGF_FILIAL',	'01' ,		'Filial',					'Filial',					Nil,	'GET',	"@!",		Nil,		'SM0',		.T.,			Nil,		'GrpNL',	Nil,			Nil,			Nil,		.F.,		Nil,		.F.)
   oStrTabXGF:AddField('XGF_CHAR01',	'04',		'Cod. nao listado',		'Cod. nao listado',		Nil,	'GET',	"@!",		Nil,		Nil,		.T.,			Nil,		'GrpNL',	aVl,			Nil,			Nil,		.F.,		Nil,		.T.)

   // ITENS
   //                  CIDFIELD,		CORDEM,	CTITULO,	CDESCRIC,			AHELP,	CTYPE,	CPICTURE,	BPICTVAR,	CLOOKUP,	LCANCHANGE,	CFOLDER,	CGROUP,	ACOMBOVALUES,	NMAXLENCOMBO,	CINIBROW,	LVIRTUAL,	CPICTVAR,	LINSERTLINE
   oStrTabXGI:AddField('XGI_CHAR03',	'04','CFOP De',		'CFOP De',			Nil,	'GET',	"@!",		Nil,		'13',		.T.,			Nil, 		Nil, 		Nil, 			Nil, 			Nil, 		.F., 		Nil,		.F.)
   oStrTabXGI:AddField('XGI_CHAR04',	'05','CFOP Ate',		'CFOP Ate',		Nil,	'GET',	"@!",		Nil,		'13',		.T.,			Nil, 		Nil, 		Nil, 			Nil, 			Nil, 		.F., 		Nil,		.F.)
   oStrTabXGI:AddField('XGI_CHAR02',	'06','Integrar',		'Integrar',		Nil,	'COMBO',	"@!",		Nil,		Nil,		.T.,			Nil, 		Nil, 		aVl, 			Nil, 			Nil, 		.F., 		Nil,		.F.)
   
//	oStrTabXGI:SetProperty( "XGI_CHAR02", MVC_VIEW_COMBOBOX, aVl )
	
   /*****VIEW*****/
   //CRIAÇÃO
   oView := FWFormView():New()
   oView:SetModel(oModel)
   oView:SetUseCursor(.F.)

	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 30, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 50, "TELANOVA" )	
   
	oView:AddField( "GFEX020" , oStrTabXGF )
	oView:AddGrid( "GFEX020_XGI" , oStrTabXGI )

	oView:CreateFolder("IDFOLDER", "INFERIOR")
	oView:AddSheet("IDFOLDER", "IDSHEET01", "Faixa CFOPs")

	oView:CreateHorizontalBox("DETAIL_XGI", 100,,, "IDFOLDER", "IDSHEET01" )
	
	oView:SetOwnerView( "GFEX020", "SUPERIOR" )
	oView:SetOwnerView( "GFEX020_XGI", "DETAIL_XGI" )
	
	oView:SetCloseOnOk( {||.t.} )


Return oView


///////////////////////////////////////////////////////

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Marcelo R. Ferrari
@since: 	08/06/2010
@Uso: 		
*/
Static Function MenuDef()
Local aRotina	:= {}

	ADD OPTION aRotina TITLE "Visualizar"	ACTION "VIEWDEF.GFEX020" 	OPERATION 2  ACCESS 0  	//"Visualizar"
	ADD OPTION aRotina TITLE "Incluir"		ACTION "VIEWDEF.GFEX020" 	OPERATION 3  ACCESS 0  	//"Incluir"
	ADD OPTION aRotina TITLE "Alterar"		ACTION "VIEWDEF.GFEX020" 	OPERATION 4  ACCESS 0  	//"Alterar"
	ADD OPTION aRotina TITLE "Excluir"		ACTION "VIEWDEF.GFEX020" 	OPERATION 5  ACCESS 0  	//"Excluir"
	
Return( aRotina )

/*
{Protheus.doc}
A função tem GFEX020PRE() tem como objetivo:
@param
@author Marcelo Ferrari
@version P11
@since 05/12/2013
@return Retorna um boolean para dizer se foi bem sucedido a operacao ou nao.
*/
static function GFEX020PRE(oModel)
	Local lRetorno		:= .T.
	Local olModel 		:= oModel
	Local oModelXG01  	:= oModel:GetModel("GFEX020") //Recebe o model do Grid
	Local nOperation		:= olModel:GetOperation()
	
	
	If nOperation == MODEL_OPERATION_INSERT
		oModelXG01:LoadValue("XGF_CHAR01", "C")
		Return .T.
	EndIf
Return( lRetorno )


/*
{Protheus.doc}
A função tem GFEX020POS() tem como objetivo:
1) Realizar a verificacao de todas as regras de negocio no momento em que o usuário realizar uma operacao(apertar o botao confirma da tela de Cadastro).
2) Dentre as validacoes estao : a)Nome do usuario tenha mais que 5 caracteres
								b)Data de validade da habilitação seja obrigatório caso o usuario tenha funcao de MOTORISTA e a data de habilitacao esteja vazio e o valor do parametro seja S
									c)O CPF/CIC esteja Inválido.
@param
@author Marcelo Ferrari
@version P11
@since 01/04/2013
@return Retorna um boolean para dizer se foi bem sucedido a operacao ou nao.
*/
static function GFEX020POS(oModel)
	Local lRetorno		:= .T.
	Local aAreaAtu		:= GetArea()
	Local aAreaGW0		:= GW0->( GetArea() )
	Local olModel 		:= oModel
	Local oModelXG01  	:= oModel:GetModel("GFEX020") //Recebe o model do Grid
	Local oModelXG02  	:= oModel:GetModel("GFEX020_XGI") //Recebe o model do Grid
	Local nOperation		:= olModel:GetOperation()
	
	Local nI := 0

	Local cFil			:= ""
	Local cNListado	:= ""
	Local cListado 	:= ""
	Local cFaixaIni	:= ""
	Local cFaixafim	:= ""
	Local cFaixaCFOP := ""
	Local cChaveI		:= ""
	
	Local cAlias := GetNextAlias()
	Local nMax := 0
	Local nSeq := 0
	Local cQuery := ""	
	Local nLin := 0	
	
	If nOperation == 5
		Return .T.
	EndIf
	
	
	cFil		:= oModelXG01:GetValue( "XGF_FILIAL" )
	cNListado	:= oModelXG01:GetValue( "XGF_CHAR01" )
	
	If nOperation == MODEL_OPERATION_INSERT
		//Validar se a filial já foi cadastrada
		cQuery	:= "Select Count( * ) Total "
		cQuery +=	" From " + RetSqlName("GW0") + " GW0 "
		cQuery +=	" Where GW0.GW0_FILIAL = '" + cFil + "' " 
		cQuery +=	" And GW0.GW0_TABELA = 'INTTOTVSCOLAB' "

		cQuery := ChangeQuery(cQuery)
		DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	
		dbSelectArea(cAlias)
		(cAlias)->( dbGoTop() )
		While !(cAlias)->( Eof() )
			nMax := (cAlias)->Total 
			dbSkip()
		Enddo
		(cAlias)->( DBCloseArea() )
		
		If nMax > 0
			MsgAlert("Já existe Faixa de CFOP cadastrada para esta filial" )
			lRetorno := .f.
			Return lRetorno
		EndIf
	EndIf 

	If Empty(cNListado) .OR. (AllTrim(cNListado) == "0" )
		Alert( "É necessário selecionar um valor válido para o campo Não Listado." )
		lRetorno := .F.
		Return lRetorno 
	EndIf

	nLin	:= oModelXG02:getQtdLine()
	For nI := 1 to nLin

		oModelXG02:GoLine( nI )
		If oModelXG02:IsDeleted()
			cSeq := oModelXG02:GetValue( "XGI_CHAVE" )
			If AllTrim(cSeq) != ""
			   //Deleta linha pré-existente marcada para deleção no form
			   //para evitar duplicidade de intervalo
			   GFEX020DEL(cFil, "C", cSeq )
			EndIf
		EndIf
	Next nI

	For nI := 1 to nLin

		oModelXG02:GoLine( nI )
		If !oModelXG02:IsDeleted()
			
			cListado 	:= oModelXG02:GetValue( "XGI_CHAR02" )
			cFaixaIni	:= oModelXG02:GetValue( "XGI_CHAR03" )
			cFaixafim	:= oModelXG02:GetValue( "XGI_CHAR04" )
			cChaveI	:= AllTrim(oModelXG02:GetValue( "XGI_CHAVE" ))

			cFaixaCFOP := AllTrim(cListado) + AllTrim(cFaixaIni) + AllTrim(cFaixafim)
			
			If (nOperation == MODEL_OPERATION_INSERT) .Or. (nOperation == MODEL_OPERATION_UPDATE)
				//Validar se a faixa de CFOP já estpa informada
				If (.Not.(Empty(cListado)))
		   			If (.Not.(Empty( cFaixaIni ))) .AND. (.Not.(Empty( cFaixafim )))

						cQuery	:= "Select Count( * ) Total "
						cQuery +=	" From " + RetSqlName("GW0") + " GW0 "
						cQuery +=	" Where GW0.GW0_FILIAL = '" + cFil + "' " 
						cQuery +=	" And GW0.GW0_TABELA = 'INTTOTVSCOLAB' " 
						cQuery +=	" And  ( '" + AllTrim(cFaixaIni) + "' BETWEEN GW0.GW0_CHAR03 And GW0.GW0_CHAR04"
						cQuery += " OR '" + AllTrim(cFaixaFim) + "' BETWEEN GW0.GW0_CHAR03 And GW0.GW0_CHAR04 )" 
						If cChaveI != ""
						   cQuery += " And GW0.GW0_CHAVE <> '" + AllTrim(cChaveI) + "' "
						Else
						   cQuery += " And GW0.GW0_CHAR03 >= '" + AllTrim(cFaixaIni) + "' "  
						   cQuery += " And GW0.GW0_CHAR04 <= '" + AllTrim(cFaixaFim) + "' "						
						EndIf
					
						cQuery := ChangeQuery(cQuery)
						DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.F.,.T.)
					
						dbSelectArea(cAlias)
						(cAlias)->( dbGoTop() )
						While !(cAlias)->( Eof() )
							nMax := (cAlias)->Total 
							dbSkip()
						Enddo
						(cAlias)->( DBCloseArea() )
						
						If nMax > 0
							MsgAlert("A Faixa de CFOP ínformada no intervalo já está cadastrada. - Linha:" + Str(nI) )
							lRetorno := .f.
						EndIf

					Else
						Alert( "Os campos Faixa Inicial e Faixa Final devem ser informados" )
						lRetorno := .f.
					End If
					
				Else
					MsgAlert( "Uma opção para o campo 'Integrado' deve ser selecionada" ) //"Não pode haver duas entidades representando a mesma empresa, unidade de negocio e filial!"
				EndIf
			EndIf
		End If
	Next nI
	
Return( lRetorno )


/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OGA010 - Entidades
*/
Static Function GFEX020CMT( oModel )
	Local lRetorno		:= .T.
	Local aAreaAtu		:= GetArea()
	Local olModel 		:= oModel
	Local oModelXG01  	:= oModel:GetModel("GFEX020") //Recebe o model do Grid
	Local oModelXG02  	:= oModel:GetModel("GFEX020_XGI") //Recebe o model do Grid
	Local nOperation		:= olModel:GetOperation()
	
	Local nI		:= 0
	Local cFil		:= ""
	Local nMax		:= 0
	Local cSeq		:= ""
	Local cTabela := "INTTOTVSCOLAB"
	Local nLin		:= 0	
	
	cFil 		:= oModelXG01:GetValue( "XGF_FILIAL" )

	If nOperation == 5
		GFEX020DEL(cFil, "C")
		GFEX020DEL(cFil, "I" )
		X020CRTB(cAliasTab, cAliasTabI, .T. ) //Carrega os dados do Array Novamente
		oBrwTab:Refresh()
		Return .T.
	EndIf

	oModel:LoadValue("GFEX020", "XGF_FILIAL", cFil)
	oModel:LoadValue("GFEX020", "XGF_TABELA", "INTTOTVSCOLAB")
	oModel:LoadValue("GFEX020", "XGF_CHAVE", "001" )	

	cNListado	:= oModelXG01:GetValue( "XGF_CHAR01" )

	GFEX020DEL(cFil, "C")
	//Atualiza dados do cabeçalho
	RecLock("GW0", .T.)
		GW0->GW0_FILIAL := cFil
		GW0->GW0_TABELA := "INTTOTVSCOLAB"
		GW0->GW0_CHAVE  := "001" 
		GW0->GW0_CHAR01 := cNListado
		GW0->GW0_CHAR02 := ""
		GW0->GW0_CHAR03 := ""
		GW0->GW0_CHAR04 := ""
	MsUnlock("GW0")

	//lRetorno := FWFormCommit(oModel)
	nLin	:= oModelXG02:getQtdLine()		
	if nLin >= 1
		GFEX020DEL(cFil, "I" )  //FAZ A DELEÇÃO DOS REGISTROS EXISTENTES PARA INCLUIR OS NOVOS
		For nI := 1 to nLin
			oModelXG02:GoLine( nI )
			
			oModel:LoadValue("GFEX020_XGI", "XGI_FILIAL", cFil)
			oModel:LoadValue("GFEX020_XGI", "XGI_TABELA", "INTTOTVSCOLAB")
			oModel:LoadValue("GFEX020_XGI", "XGI_CHAVE", STRZERO((nI + 1) , 3 ) )
			
			If !oModelXG02:IsDeleted()
				//Grava o Registro na Tabela
				RecLock("GW0", .T.)
					GW0->GW0_FILIAL := cFil
					GW0->GW0_TABELA := "INTTOTVSCOLAB"
					GW0->GW0_CHAVE  := STRZERO((nI + 1) , 3 ) 
					GW0->GW0_CHAR01 := ""
					GW0->GW0_CHAR02 := oModelXG02:GetValue("XGI_CHAR02")
					GW0->GW0_CHAR03 := oModelXG02:GetValue("XGI_CHAR03")
					GW0->GW0_CHAR04 := oModelXG02:GetValue("XGI_CHAR04")
				MsUnlock("GW0")
			EndIf
		Next nI
	EndIf
	
	lRetorno := FWFormCommit(oModel)
	
	DbCloseArea(cAliasTab)
	DbSelectArea(cAliasTab)
	X020CRTB(cAliasTab, cAliasTabI, .T. ) //Carrega os dados do Array Novamente
	oBrwTab:Refresh()
	oModel:DeActivate()
	oModel:Activate()
	
	
Return( lRetorno )

Static function GFEX020VMSG(cMsg)
	Local nIni := At('Server]', cMsg)
	Local nFim := At('( From', cMsg)

return SubStr(cMsg, nIni + 7, (nFim - nIni - 7))

Static Function GFEX020DEL(cFil, lOp, cSeq)
	Local cQuery := ""

	
	cQuery	:=	"DELETE FROM " + RetSqlName("GW0") + " " + ;
	          " WHERE GW0_FILIAL = '" + cFil + "' " + ;
	          " AND GW0_TABELA = 'INTTOTVSCOLAB' "
	          
	If lOp == "C"
		cQuery	+= " AND GW0_CHAVE = '001' "
	Else
		cQuery	+= " AND GW0_CHAVE <> '001' "
		If AllTrim(cSeq) != ""
		   cQuery	+= " AND GW0_CHAVE = '" + cSeq + "' "
		EndIf
	EndIf
	
	TcSqlExec(cQuery)

Return .T.

 Static Function Ret1ValSql(cQuery, cCampo)
 
  	local cRet := ""
	Local cAlias := GetNextAlias()
	
 	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.F.,.T.)

	dbSelectArea(cAlias)
	(cAlias)->( dbGoTop() )
	While !(cAlias)->( Eof() )
		cRet := (cAlias)->&(cCampo) 
		dbSkip()
	Enddo
	(cAlias)->( DBCloseArea() )
	
Return cRet
