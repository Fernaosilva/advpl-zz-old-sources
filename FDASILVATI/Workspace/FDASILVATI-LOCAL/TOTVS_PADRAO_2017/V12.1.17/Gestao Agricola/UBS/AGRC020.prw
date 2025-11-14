#INCLUDE "AGRC020.ch"
#INCLUDE "fwmvcdef.ch"
#INCLUDE "Protheus.ch"

/** {Protheus.doc} AGRC020
Consulta para impressão de termos de multiplos lotes

@param.: 	Nil
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Function AGRC020()
	Local oMark 	:= Nil
	Local aSX1Peg 	:= {}
	Local bKeyF12  	:= {|| If( Pergunte(STR0019, .T.), (oMark:SetFilterDefault(AGRC020FIL()), oMark:Refresh()), .T. ) } //"AGRC020"

	aSX1Peg := {{STR0001,"N",1,0,/*validacao*/,/*tabela*/,'C',,'',,"1=Sim","2=Não","3=Todos",,,,"@!"},;	//"Tratado"
	{STR0002,"C",TamSX3("NP9_CODSAF")[1],0,"NaoVazio()" 											,"NJU","G",		,,,,,,,,"@!"},; //"Safra:"
	{STR0003,"C",TamSX3("NP9_PROD")[1]	,0,"If(!Empty(mv_par03),ExistCpo('SB1',mv_par03),.t.)"		,"SB1","G","30"	,,,,,,,,"@!"},; //"Produto De:"
	{STR0004,"C",TamSX3("NP9_PROD")[1]	,0,"AGRATECOD('SB1',mv_par03,mv_Par04)"				  		,"SB1","G","30"	,,,,,,,,"@!",Replicate("Z",TamSX3("B1_COD")[1])},; //"Produto Até:"
	{STR0005,"C",TamSX3("NP9_LOCAL")[1] ,0,"If(!Empty(mv_par05),ExistCpo('NNR',mv_par05),.t.)"		,"NNR","G",		,,,,,,,,"@!"},; //"Local De:"
	{STR0006,"C",TamSX3("NP9_LOCAL")[1] ,0,"AGRATECOD('NNR',mv_par05,mv_Par06)"						,"NNR","G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NNR_CODIGO")[1])},; //"Local Até:"
	{STR0007,"C",TamSX3("NP9_CULTRA")[1],0,"If(!Empty(mv_par07),ExistCpo('NP3',mv_par07),.t.)"		,"NP3","G",		,,,,,,,,"@!"},; //"Cultura De:"
	{STR0008,"C",TamSX3("NP9_CULTRA")[1],0,"AGRATECOD('NP3',mv_par07,mv_Par08)"						,"NP3","G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NP3_CODIGO")[1])},; //"Cultura Até:"
	{STR0009,"C",TamSX3("NP9_CTVAR")[1] ,0,"If(!Empty(mv_par09),ExistCpo('NP4',mv_par09),.t.)"		,"NP4","G",		,,,,,,,,"@!"},; //"Cultivar De:"
	{STR0010,"C",TamSX3("NP9_CTVAR")[1] ,0,"AGRATECOD('NP4',mv_par09,mv_par10)"						,"NP4","G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NP4_CODIGO")[1])},; //"Cultivar Até":
	{STR0011,"C",TamSX3("NP9_CATEG")[1]	,0,"If(!Empty(mv_par11),ExistCpo('SX5','K1'+mv_par11),.t.)"	,"K1" ,"G",		,,,,,,,,"@!"},; //"Categoria De:"
	{STR0012,"C",TamSX3("NP9_CATEG")[1]	,0,"AGRATESX5('K1',mv_par12,mv_par11)"						,"K1" ,"G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NP9_CATEG")[1])},; //"Categoria Até:"
	{STR0013,"C",TamSX3("NP9_PENE")[1]  ,0,"If(!Empty(mv_par13),ExistCpo('NP7',mv_par13),.t.)"		,"NP7","G",		,,,,,,,,"@!"},; //"Peneira De:"
	{STR0014,"C",TamSX3("NP9_PENE")[1]  ,0,"AGRATECOD('NP7',mv_par13,mv_par14)"						,"NP7","G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NP7_CODIGO")[1])},; //"Peneira Até:"
	{STR0015,"D",8						,0,"NaoVazio()"             								,	  ,'G',		,,,,,,,,"99/99/9999"},; //"Data De:"
	{STR0016,"D",8						,0,"(MV_PAR16 >= MV_PAR15)" 								,	  ,'G',		,,,,,,,,"99/99/9999"},; //"Data Até:"
	{STR0017,"C",TamSX3("NP9_LOTE")[1]  ,0,  														,"NP9","G",		,,,,,,,,"@!"},; //"Lote De:"
	{STR0018,"C",TamSX3("NP9_LOTE")[1]  ,0, 														,"NP9","G",		,,,,,,,,"@!",Replicate("Z",TamSX3("NP9_LOTE")[1])}} //"Lote Até:"

	// Cria Pergunte
	cPerg := AGRGRUPSX1(STR0019) //"AGRC020"
	
	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	
	    AGRCRIASX1(cPerg,aSX1Peg)
	
	EndIf

	// Seta tecla F12
	SetKey( VK_F12, bKeyF12 )

	If Pergunte(cPerg, .T.)
		oMark := FWMarkBrowse():New()
		oMark:SetAlias('NP9')
		oMark:SetFieldMark("NP9_OK")
		oMark:SetDescription( STR0020 )	//"Consulta de Lotes"
		oMark:SetFilterDefault(AGRC020FIL())

		//Legendas
		AGRLEGEBROW(@oMark,{{"NP9_STATUS = '1'",STR0021	,"RED"},; 		//"Aguardando Resultado Laboratorial"
		{"NP9_STATUS = '2'",STR0022	,"GREEN"},;		//"Disponível"
		{"NP9_STATUS = '3'",STR0023	,"BLACK"}})		//"Finalizado"
		//Ativa o Browse
		oMark:Activate()
	Else
		Return
	EndIf
Return()

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param.: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Static Function MenuDef()
	Local aRotina := {}
	Local iniOP := 7
	lOCAL nx
	aAdd( aRotina, { STR0026 , "PesqBrw"	, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0027 , "AC020PROC"	, 0, 4, 0, Nil } ) //"Imprime Termo"

	//ponto de Entrada para Adição de opções no menu
	If ExistBlock('AGC020MEN')
		aRetM := ExecBlock('AGC020MEN',.F.,.F.)
		If Type("aRetM") == 'A'
			For nx := 1 To Len(aRetM)
				iniOP ++
				aAdd( aRotina, { aRetM[nx,1] , aRetM[nx,2]	, 0, iniOP, 0, Nil } )
			Next nx
		EndIf
	EndIf

Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Static Function ModelDef()
	Local oModel   	:= Nil
	Local oStruNP9 	:= FwFormStruct( 1, "NP9" )//Cadastro de Culturas

	// Instancia o modelo de dados
	oModel := MpFormModel():New( 'AGRA840')
	//NPTMASTER é o identificador (ID) dado ao componente.
	oModel:AddFields("NP9MASTER",Nil,oStruNP9)
	//Adicionamos a descrição dos componentes do modelo de dados: NPTMASTER
	oModel:GetModel('NP9MASTER'):SetDescription(STR0020)
Return( oModel )

Function AC020PROC()

	if (__FWLibVersion() >='20160304.2' .and. GetBuild() >= '7.00.131227A-20160331' .and. GetBuild(.T.) >= '7.00.131227A-20160331')
		Processa({||AC020IMP()})
	else
		Alert("Build/Lib desatualizada, poderao ocorrer erros dependendo da versao do seu Microsoft Word")
		Processa({||AC020IMP()})
	endif
Return

/** {Protheus.doc} ViewDef
@param: 	Nil
@return:	oView
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Static Function ViewDef()
	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA840" )
	Local oStruNPE  := FwFormStruct( 2, "NP9" ) // Amostra do Lote de Sementes

	// Instancia a View
	oView := FwFormView():New()
	// Seta o modelo de dados
	oView:SetModel( oModel )
	// Adiciona os atributos da estrutura da view
	oView:AddField( 'VIEW_NP9', oStruNPE, 'NP9MASTER' )
	// Monta o box horizontal
	oView:CreateHorizontalBox( 'TOTAL', 100 )
	// Seta Owner da Interface
	oView:SetOwnerView( 'VIEW_NP9', 'TOTAL' )
Return oView

/** {Protheus.doc} AGRC020FIL
@param: 	Nil
@return:	cFiltro
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Function AGRC020FIL()
	Local cFiltro   := ""

	cFiltro := "NP9_FILIAL = '" + xFilial("NP9") + "'"
	//Tratado
	If mv_par01 != 3
		cFiltro += " .AND. NP9_TRATO = '"+ Alltrim(STR(mv_par01)) + "'"
	EndIf
	// Safra
	cFiltro += " .AND. NP9_CODSAF = '" + mv_par02 + "'"
	//Produto
	cFiltro += " .AND. NP9_PROD  >= '"+ mv_par03 + "' .AND. NP9_PROD <= '"+ mv_par04 + "'"
	//Local
	cFiltro += " .AND. NP9_LOCAL >= '"+ mv_par05 + "' .AND. NP9_LOCAL <= '"+ mv_par06 + "'"
	//Cultura
	cFiltro += " .AND. NP9_CULTRA >= '"+ mv_par07 + "' .AND. NP9_CULTRA <= '"+ mv_par08 + "'"
	//Cultivares/Variedade
	cFiltro += " .AND. NP9_CTVAR >= '"+ mv_par09 + "' .AND. NP9_CTVAR <= '"+ mv_par10 + "'"
	//Categoria
	cFiltro += " .AND. NP9_CATEG >= '"+ mv_par11 + "' .AND. NP9_CATEG <= '"+ mv_par12 + "'"
	//Peneira
	cFiltro += " .AND. NP9_PENE >= '"+ mv_par13 + "' .AND. NP9_PENE <= '"+ mv_par14 + "'"
	//Data Produção
	cFiltro += " .AND. DTOS(NP9_DATA) >= '"+ DTOS(mv_par15) + "' .AND. DTOS(NP9_DATA) <= '"+ DTOS(mv_par16) + "'"
	//Lote
	cFiltro += " .AND. NP9_LOTE >= '"+ mv_par17 + "' .AND. NP9_LOTE <= '"+ mv_par18 + "'"

Return cFiltro

/** {Protheus.doc} AC020IMP
@param: 	Nil
@return:	Nil
@author: 	Ana Laura Olegini
@since.: 	16/11/2015
@Uso...: 	UBS - Unidade de Beneficiamento de Sementes
*/
Function AC020IMP()
	Local aArea  := GetArea()
	Local cMarca := oMark:Mark()
	Local nMark	 := 0
	Local nCt    := 0

	NP9->( dbGoTop() )
	While !NP9->( EOF() )
		nMark += If(oMark:IsMark(cMarca),1,0)
		NP9->( dbSkip() )
	EndDo

	NP9->( dbGoTop() )
	ProcRegua(nMark)
	While !NP9->( EOF() )
		If oMark:IsMark(cMarca)
			nCt++
			IncProc(STR0028+" "+Alltrim(Str(nCt,7))+" / "+Alltrim(Str(nMark,7))) //"Imprimindo"

			If Empty(NP9->NP9_NUMTC)
				//Grava numero de termo conforme numeração SXE/SXF
				RecLock("NP9",.F.)
				NP9->NP9_NUMTC := GetSxeNum("NP9","NP9_NUMTC")
				MsUnlock()
				ConfirmSX8()
				// Impressão de termos de multiplos lotes
				AGRR920(NP9->NP9_CODSAF,NP9->NP9_LOTE)
			Else
				// Impressão de termos de multiplos lotes
				AGRR920(NP9->NP9_CODSAF,NP9->NP9_LOTE)
			EndIf
		EndIf
		NP9->( dbSkip() )
	End

	//ApMsgInfo( 'Foram impressos ' + AllTrim( Str( nCt ) ) + ' termos de conformidade.' )
	RestArea( aArea )
Return