#INCLUDE "MNTA730.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE _nVERSAO 04 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730
Programa de cadastro de Check List Padrao 

@return 	
@sample MNT730()
@author Vitor Emanuel Batista
@since 10/11/2008
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNTA730()
	
	//Guarda conteudo e declara variaveis padroes
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
	
	Local oBrowse
	
	Private lSeqFam	:= NGRETORDEM("TTE","TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_SEQFAM+TTE_ETAPA",.T.) != 0
	Private nOrd		:= If(lSeqFam,3,1)
	Private aCols	  := {}
	Private aHeader := {}
	Private lCORRET := .T. //Variavel para  filtrar apenas Serviço corretivos ( não retirar ) 
	
	Private aRotina	:= MenuDef(lSeqFam)
	
	oBrowse		:= FWMBrowse():New()
		oBrowse:SetAlias("TTD")					// Alias da tabela utilizada
		oBrowse:SetMenuDef("MNTA730")			// Nome do fonte onde esta a função MenuDef
		oBrowse:SetDescription(STR0001)			// Descrição do browse //"Cadastro de Check List padrão"
		oBrowse:Activate()
	
	//Retorna conteudo de variaveis padroes
	NGRETURNPRM(aNGBEGINPRM)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Opções de menu

@author Rodrigo Luan Backes
@since 31/07/2015
@version P12
@return aRotina - Cadastro de Check List padrão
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
		8 - Imprimir
	[n,5] Nivel de acesso
	[n,6] Habilita Menu Funcional
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
//Inicializa MenuDef com todas as opções
Return FWMVCMenu( 'MNTA730' )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Regras de modelagem da gravação

@author Rodrigo Luan Backes
@since 30/07/2015
@version P12
@return oModel
/*/
//---------------------------------------------------------------------
Static Function ModelDef()
	
	// Cria a estrutura a ser usada no Modelo de Dados
	Local oStructTTD := FWFormStruct( 1, "TTD", /*bAvalCampo*/, /*lViewUsado*/)
	Local oStructTTE := FWFormStruct( 1, "TTE", /*bAvalCampo*/, /*lViewUsado*/)
	Local oModel
	
	//Remove o campo repetido em tela
	oStructTTE:RemoveField("TTE_SEQFAM")
	oStructTTE:RemoveField("TTE_CODFAM")
	oStructTTE:RemoveField("TTE_TIPMOD")
	
	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New( "MNTA730", /*{|oModel| PreValida(oModel) }*/, /*{|oModel| ValidInfo(oModel)}*/, /*{|oModel| CommitInfo(oModel) }*/, /*bCancel*/ )
	
	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields( "MNTA730_TTD", Nil, oStructTTD,/*bPre*/,/*bPost*/,/*bLoad*/)
	
	// Adiciona ao modelo uma estrutura de formulário de edição por grid
	oModel:AddGrid( 'MNTA730_TTE', 'MNTA730_TTD', oStructTTE, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	
	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation( 'MNTA730_TTE', { { 'TTE_FILIAL', 'xFilial( "TTE" )' }, { 'TTE_CODFAM', 'TTD_CODFAM' }, { "TTE_TIPMOD", "TTD_TIPMOD" }, { "TTE_SEQFAM", "TTD_SEQFAM" } }, TTE->(IndexKey(1)) )
	
	// Liga o controle de nao repeticao de linha
	oModel:GetModel( 'MNTA730_TTE' ):SetUniqueLine( { 'TTE_ETAPA' } )
	
	// Indica que é opcional ter dados informados na Grid
	oModel:GetModel( 'MNTA730_TTE' ):SetOptional(.T.)
	
	oModel:SetPrimaryKey( { "TTD_FILIAL", "TTD_CODFAM" , "TTD_TIPMOD" , "TTD_SEQFAM" } ) //TTD_FILIAL+TTD_CODFAM+TTD_TIPMOD+TTD_SEQFAM
	
	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( STR0001 ) // "Cadastro de Check List Padrão"
	
	oModel:SetVldActive( { |oModel| MNTA730ACT( oModel ) } )
	
Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Regras de Interface com o Usuário

@author Rodrigo Luan Backes
@since 30/07/2015
@version P12
@return oView
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

	// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
	Local oModel		:= FWLoadModel( "MNTA730" )
	
	// Cria a estrutura a ser usada na View
	Local oStructTTD	:= FWFormStruct( 2, 'TTD' )
	Local oStructTTE	:= FWFormStruct( 2, 'TTE' )
	
	// Cria o objeto de View
	Local oView		:= FWFormView():New()
	
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	
	//Remove o campo repetido em tela
	oStructTTE:RemoveField("TTE_SEQFAM")
	oStructTTE:RemoveField("TTE_CODFAM")
	oStructTTE:RemoveField("TTE_TIPMOD")
	
	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField( "MNTA730_TTD", FWFormStruct( 2, "TTD" ), /*cLinkID*/ )
	
	//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
	oView:AddGrid( 'MNTA730_TTE', oStructTTE, 'MNTA730_TTE' )
	
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'SUPERIOR', 40,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:CreateHorizontalBox( 'INFERIOR', 60,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	
	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView( "MNTA730_TTD", "SUPERIOR" )
	oView:SetOwnerView( "MNTA730_TTE", "INFERIOR" )

	//Inclusão de itens no Ações Relacionadas de acordo com o NGRightClick
	NGMVCUserBtn(oView)

Return oView

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730VGR
Verifica se ja existe Check List Padrao 

@return .T.	
@sample MNT730VGR()
@author Vitor Emanuel Batista
@since 13/11/2008
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MNT730VGR()
	
	If lSeqFam
		If INCLUI
			dbSelectArea("TTE")
			dbSetOrder(nOrd)
			If dbSeek(xFilial("TTD")+M->TTD_CODFAM+M->TTD_TIPMOD+TTD_SEQFAM)
				Help(" ",1,"JAGRAVADO")
				Return .F.		
			EndIf	
		EndIf
	Else
		If INCLUI
			dbSelectArea("TTE")
			dbSetOrder(nOrd)
			If dbSeek(xFilial("TTD")+M->TTD_CODFAM+M->TTD_TIPMOD)
				Help(" ",1,"JAGRAVADO")
				Return .F.		
			EndIf	
		EndIf
	EndIf
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730LINOK
Consiste Linha 

@return .T.	
@sample MNT730LINOK()
@author Vitor Emanuel Batista
@since 10/11/2008
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT730LINOK()
	Local nETAPA, nQtd, cETAPA
	Store 0 to nETAPA,nQtd
	
	nETAPA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_ETAPA" })
	nALTA  := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_ALTA" })
	nMEDIA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_MEDIA" })
	nBAIXA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_BAIXA" })
	nSERVI := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_SERVIC" })
	nSEQFA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_SEQFAM" })
	
	nMax := Len(aCols[n])
	
	cETAPA := aCols[n][nETAPA]
	aEval(aCOLS, {|x| If( (x[nETAPA] == cETAPA .And. !x[nMax]), nQtd++, NIL ) })
	
	If nQtd > 1 .And. !Empty(cETAPA)
	   Help(" ",1,"JAEXISTINF")
	   Return .F.
	Endif
	
	If ((aCols[n][nALTA] == "O") .Or. (aCols[n][nMEDIA] == "O") .Or.;
	   (aCols[n][nBAIXA] == "O") ) .And. Empty(aCols[n][nSERVI])
	   	MsgAlert(STR0004,STR0003) //"Deverá ser preenchido campo Serviço, se o evento de umas das Criticidades for Gerar O.S"###"Atenção"
	   	Return .F.
	EndIf
	
	// Adiciona numero sequencial da familia no acols
	If Empty(aCols[n][nSEQFA])
		aCols[n][nSEQFA] := M->TTD_SEQFAM
	EndIf
	
	PutFileInEof("TTE")
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730CHKSER
Consite campo servico

@return .T.	
@sample MNT730CHKSER()
@author Vitor Emanuel Batista
@since 25/11/2008
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT730CHKSER()
	Local cSerefor  := Alltrim(GETMV("MV_NGSEREF"))
	Local cSercons  := Alltrim(GETMV("MV_NGSECON"))
	
	If !ST4->(dbSeek(xFilial('ST4') + M->TTE_SERVIC))
	   Help(" ",1,"SERVICONAOEXIST")
	   Return .F.
	Else
	   If NGFUNCRPO("NGSERVBLOQ",.F.) .And. !NGSERVBLOQ(M->TTE_SERVICO)
	      Return .f.
	   EndIf
	EndIf
	
	If !STE->(dbSeek(xFilial('STE') + ST4->T4_TIPOMAN))
	   Help(" ",1,"TIPONAOEXIST")
	   Return .F.
	EndIf
	
	If STE->TE_CARACTE != "C"
		Help(" ",1,"SERVNAOCORRET")
		Return .F.
	EndIf
	
	If Alltrim(M->TTE_SERVICO) == cSerefor .OR. Alltrim(M->TTE_SERVICO) == cSercons
		MsgStop(STR0013)
		Return .F.	
	EndIf
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730SEQ
Funcao para incrementar a sequencia do check list.

@return .T.	
@sample MNT730SEQ()
@author Vitor Emanuel Batista
@since 19/03/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT730SEQ()

	Local aArea			:= getArea()
	Local aAreaTTD		:= TTD->(getArea())
	Local cSeq 			:= ""
	Local i				:= 0 , aNAO
	
	Private cGETALIAS		:= "TTE"
	   
	NGIFDBSEEK("TTD",M->TTD_CODFAM+M->TTD_TIPMOD,1)
	cSEQ := TTD->TTD_SEQFAM
	
	While !Eof() .And. TTD->TTD_FILIAL == xFILIAL("TTD") .And.;
		TTD->TTD_CODFAM == M->TTD_CODFAM .And. TTD->TTD_TIPMOD == M->TTD_TIPMOD
	
		If TTD->TTD_SEQFAM > cSEQ
	 		cSEQ := TTD->TTD_SEQFAM
		Endif
		Dbskip()
	End
	
	M->TTD_SEQFAM := If(Empty(cSEQ),"001",Soma1Old(cSEQ))
	
	restArea(aAreaTTD)
	restArea(aArea)
	
	
	dbSelectArea(cGETALIAS)
	cGETWHILE		:= If(lSeqFam,"TTE_FILIAL == xFilial('TTD') .And. TTE->TTE_CODFAM == M->TTD_CODFAM .And. TTE->TTE_TIPMOD == M->TTD_TIPMOD .And. TTE->TTE_SEQFAM == M->TTD_SEQFAM",;
							"TTE_FILIAL == xFilial('TTD') .And. TTE->TTE_CODFAM == M->TTD_CODFAM .And. TTE->TTE_TIPMOD == M->TTD_TIPMOD")
	
	If lSeqFam
		aGETNAO	:=	{	{ "TTE_CODFAM" , "M->TTD_CODFAM"},;
							{ "TTE_TIPMOD" , "M->TTD_TIPMOD"},;
							{ "TTE_SEQFAM" , "M->TTD_SEQFAM"} }
	Else
		aGETNAO	:=	{	{ "TTE_CODFAM" , "M->TTD_CODFAM"},;
							{ "TTE_TIPMOD" , "M->TTD_TIPMOD"} }
	EndIF
	cGETMAKE			:= If(lSeqFam,"TTD->TTD_CODFAM + TTD->TTD_TIPMOD + TTD->TTD_SEQFAM","TTD->TTD_CODFAM + TTD->TTD_TIPMOD")
	//Private lWalkT	:= NGWALKTHRU()
	aNAO := {}
	
	//Monta o aHEADER e o aCOLS da Getdados
	For i := 1 to Len(aGETNAO)
		AAdd(aNAO, aGETNAO[i][1])
	Next
	cKey		:= &cGETMAKE.
	//Monta o aCols
	aNoFields	:= aClone(aNAO)
	cKey		:= &cGETMAKE.
	FillGetDados(3, cGETALIAS, 1, cKEY, {|| }, {|| .T.}, aNoFields, , , , {|| NGMontaAcols(cGETALIAS, cKey, cGETWHILE)})
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA730ACT
Passa o model sem dados

@return lRet	
@sample MNTA730ACT( oModel )
@author Rodrigo Luan Backes
@since 31/07/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MNTA730ACT( oModel )  // Passa o model sem dados
	Local aArea      := GetArea()
	Local cQuery     := ''
	Local cTmp       := ''
	Local lRet       := .T.
	Local nOperation := oModel:GetOperation()
	
	RestArea( aArea )

Return lRet